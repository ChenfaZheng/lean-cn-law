from copy import deepcopy
import json
from pathlib import Path
import sys
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from norm_batch import CorpusIndex, compile_lines, render_lean
from norm_sources import Position, Rejection


FIXTURE = Path(__file__).with_name("fixtures") / "norm_candidates.jsonl"


class NormBatchTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.index = CorpusIndex()
        cls.lines = FIXTURE.read_bytes().splitlines()
        cls.rows = [json.loads(line) for line in cls.lines]

    def first(self):
        return deepcopy(self.rows[0])

    def check(self, row):
        return compile_lines([json.dumps(row)], self.index)

    def rejected(self, row, code, field):
        self.assertEqual(self.check(row)["rejected"], [dict(line=1, field=field, code=code)])

    def test_mixed_batch_and_reproducible_lean(self):
        result = compile_lines(self.lines, self.index)
        self.assertEqual([x["line"] for x in result["accepted"]], [1, 2])
        self.assertEqual([x["semantic_review"] for x in result["accepted"]], ["pending", "pending"])
        self.assertEqual(result["accepted"][0]["validity_bases"], ["provision"])
        self.assertEqual(result["accepted"][1]["validity_bases"], ["edition"] * 4)
        self.assertEqual(result["counts"]["by_reason"], {"quote_mismatch": 1, "no_longer_effective": 1})
        self.assertEqual(result["rejected"][1], dict(line=4, code="no_longer_effective", field="refs[0]"))
        lean = render_lean(result, self.index)
        self.assertEqual(lean, render_lean(compile_lines(self.lines, self.index), self.index))
        self.assertIn("def record_2", lean)
        self.assertNotIn("def record_3", lean)
        self.assertIn("CorpusPosition.resolveAt", lean)
        self.assertIn("Edition.lookup", lean)

    def test_provenance_rejections(self):
        for key in ("model", "prompt", "schema"):
            row = self.first()
            del row[key]
            with self.subTest(key=key):
                self.rejected(row, "missing_field", "rule." + key)
        row = self.first()
        row["schema"] = "future-version"
        self.rejected(row, "unsupported_schema", "schema")
        row = self.first()
        row["source"]["sha256"] = "0" * 64
        self.rejected(row, "wrong_snapshot", "source")

    def test_wrong_scoped_quote_even_when_real_elsewhere(self):
        row = self.first()
        row["quote"] = "人民法院应当按劳务关系处理。"
        self.assertIn(row["quote"], self.index.raw[row["source"]["corpus"]])
        self.rejected(row, "quote_mismatch", "quote")
        row["quote"] = "应当 按劳动关系处理。"
        self.rejected(row, "quote_mismatch", "quote")

    def test_nested_path_and_wrong_parent(self):
        row = deepcopy(self.rows[1])
        row["source"]["path"] = [2, 30]
        self.rejected(row, "missing_path", "source")
        row["source"]["path"] = [2, 1]
        self.rejected(row, "quote_mismatch", "quote")
        row["source"]["path"] = [True]
        self.rejected(row, "invalid_integer", "source.path")

    def test_effective_day_excludes_repealed_sibling(self):
        row = deepcopy(self.rows[3])
        row["as_of"] = "2025-08-31"
        self.assertEqual(self.check(row)["counts"]["accepted"], 1)
        row["as_of"] = "2025-09-01"
        self.rejected(row, "no_longer_effective", "refs[0]")
        row["as_of"] = "2020-12-31"
        self.rejected(row, "not_yet_effective", "source")
        row["as_of"] = "2025-02-29"
        self.rejected(row, "invalid_date", "as_of")

    def test_dated_and_undated_targets(self):
        row = self.first()
        p = row["source"].copy()
        row["refs"] = [p]
        p["article"] = 999
        self.rejected(row, "missing_path", "refs[0]")
        p.update(article=33, path=[1])
        self.rejected(row, "unknown_validity", "refs[0]")
        p.update(article=32, path=[])
        self.rejected(row, "unknown_validity", "refs[0]")

    def test_historical_version_cutover(self):
        row = deepcopy(self.rows[1])
        old = self.index.meta["labor_contract_law_2007"]
        row["source"].update(corpus=old["id"], sha256=old["sha256"])
        row["refs"] = []
        row["as_of"] = "2013-06-30"
        self.assertEqual(self.check(row)["counts"]["accepted"], 1)
        row["as_of"] = "2013-07-01"
        self.rejected(row, "no_longer_effective", "source")

    def test_literal_whitespace_and_excluded_heading(self):
        row = deepcopy(self.rows[1])
        row["source"]["path"] = [2]
        exact = "（一）劳动者在该用人单位连续工作满十年的；\n\n（二）"
        row["quote"] = exact
        self.assertEqual(self.check(row)["counts"]["accepted"], 1)
        row["quote"] = exact.replace("\n\n", "\n")
        self.rejected(row, "quote_mismatch", "quote")
        law = "civil_code_security_interp"
        p = Position(law, self.index.meta[law]["sha256"], 36, 0, (4, 1))
        with self.assertRaises(Rejection) as catch:
            self.index.locate(p, "source")
        self.assertEqual(catch.exception.code, "missing_path")

    def test_bad_input_does_not_drop_good_neighbour(self):
        result = compile_lines([b"  ", b"{", b'{"schema":"a","schema":"b"}', self.lines[0]], self.index)
        self.assertEqual([x["code"] for x in result["rejected"]], ["invalid_json", "duplicate_key"])
        self.assertEqual([x["line"] for x in result["accepted"]], [4])
        row = self.first()
        row["what"] = 'An actual quotation: "example", a \\ and a tab\t.'
        lean = render_lean(self.check(row), self.index)
        self.assertIn('\\"example\\"', lean)
        self.assertIn('a \\\\ and a tab\\t', lean)
        self.assertEqual(compile_lines([], self.index)["counts"], dict(accepted=0, rejected=0, by_reason={}))
