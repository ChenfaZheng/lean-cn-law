"""Regression checks for the published article cutover and many-to-many event data."""

import json
from pathlib import Path
import sys
import unittest

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "scripts"))
from edition_history import render_history
from parsers import ArticleId, article_parts, child_paths, parse_article_identity, parse_single_markdown


class EditionHistoryTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        manifest = json.loads((ROOT / "corpus/manifest.json").read_text(encoding="utf8"))
        cls.old = next(row for row in manifest["historical_editions"] if row["id"] == "labor_contract_law_2007")
        cls.current = next(row for row in manifest["corpora"] if row["id"] == "labor_contract_law")
        cls.texts = {
            row["id"]: parse_single_markdown(row["id"], ROOT / row["local_file"], row["local_file"])
            for row in (cls.old, cls.current)
        }
        cls.event = json.loads((ROOT / "corpus/edition_events.json").read_text(encoding="utf8"))[0]

    def build(self, event):
        return render_history([self.old, self.current], [self.old], self.texts, [event],
                              {self.old["id"]: "LaborContractLaw2007"})

    def test_real_change_set_and_new_item_labels(self):
        old, new = (self.texts[r["id"]] for r in (self.old, self.current))
        self.assertEqual([article_parts(a.article_no) for a in old], [(i, 0) for i in range(1, 99)])
        self.assertIn("五十万元", old[56].full_text)
        self.assertIn("二百万元", new[56].full_text)
        self.assertEqual(child_paths(old[56]), [])
        self.assertEqual(child_paths(new[56]), [[1, n] for n in range(1, 5)])
        # Article 98's date and the enactment recital apply to the original law,
        # while the amending decision supplies the cutover for this edition.
        amended = {a.article_no for a, b in zip(old, new)
                   if "".join(a.full_text.split()) != "".join(b.full_text.split())}
        self.assertEqual(amended, {57, 63, 66, 92})
        self.assertEqual({ch["from"][0][1] for ch in self.event["changes"]}, amended)
        self.assertEqual(self.event["effective"], self.current["effective_date"])
        self.assertNotEqual(self.old["sha256"], self.current["sha256"])

    def test_amendment_requires_both_ends_and_unique_origin(self):
        for missing in ("old_editions", "new_editions"):
            with self.subTest(missing=missing), self.assertRaisesRegex(ValueError, "edition sets"):
                self.build(dict(self.event, **{missing: []}, changes=[]))
        extra = dict(self.event, event_id="second_enactment", kind="enactment", old_editions=[], changes=[])
        with self.assertRaisesRegex(ValueError, "multiple events"):
            render_history([self.old, self.current], [self.old], self.texts, [self.event, extra],
                           {self.old["id"]: "LaborContractLaw2007"})

    def test_split_merge_and_missing_location(self):
        old, new = self.old["id"], self.current["id"]
        change = {"from": [[old, 57, 0, []], [old, 63, 0, []]],
                  "to": [[new, 57, 0, [1, 1]], [new, 57, 0, [1, 4]]]}
        self.assertIn(self.old["sha256"], self.build(dict(self.event, changes=[change])))
        change["to"][0][3] = [1, 5]
        with self.assertRaisesRegex(ValueError, "Unknown path"):
            self.build(dict(self.event, changes=[change]))
        with self.assertRaisesRegex(ValueError, "effective date"):
            self.build(dict(self.event, effective="2013-06-30"))

    def test_article_id_and_kernel_dependency_direction(self):
        self.assertEqual(parse_article_identity("第十七条"), ArticleId(17))
        self.assertLess(ArticleId(17), parse_article_identity("第十七条之一"))
        for module in (ROOT / "CnLaw/Kernel").rglob("*.lean"):
            for line in module.read_text(encoding="utf8").splitlines():
                if line.startswith("import CnLaw."):
                    self.assertTrue(line.startswith("import CnLaw.Kernel."), f"{module}: {line}")
