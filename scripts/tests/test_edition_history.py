"""Regression checks for the published article cutover and many-to-many event data."""

from copy import deepcopy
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

    def test_duplicate_position_in_either_side_is_rejected(self):
        for side in ("from", "to"):
            event = deepcopy(self.event)
            event["changes"][0][side].append(deepcopy(event["changes"][0][side][0]))
            with self.subTest(side=side), self.assertRaisesRegex(
                ValueError,
                rf"Duplicate provision position in {event['event_id']} at changes\[0\]\.{side}\[1\]",
            ):
                self.build(event)

    def test_duplicate_change_is_rejected(self):
        event = deepcopy(self.event)
        event["changes"].append(deepcopy(event["changes"][0]))
        with self.assertRaisesRegex(
            ValueError,
            rf"Duplicate provision link in {event['event_id']} at changes\[4\].*changes\[0\]",
        ):
            self.build(event)

    def test_reordered_and_partially_overlapping_changes_are_rejected(self):
        old, new = self.old["id"], self.current["id"]
        before = [[old, 57, 0, []], [old, 63, 0, []]]
        after = [[new, 57, 0, [1, 1]], [new, 57, 0, [1, 4]]]
        first = {"from": before, "to": after}
        repeats = (
            {"from": list(reversed(before)), "to": list(reversed(after))},
            {"from": [before[0]], "to": [after[1], [new, 63, 0, []]]},
            {"from": [before[1], [old, 66, 0, []]], "to": [after[0]]},
        )
        for second in repeats:
            with self.subTest(second=second), self.assertRaisesRegex(ValueError, "Duplicate provision link"):
                self.build(dict(self.event, changes=[first, second]))

    def test_duplicate_insertions_and_removals_are_rejected(self):
        for empty_side, populated_side in (("from", "to"), ("to", "from")):
            positions = [deepcopy(change[populated_side][0]) for change in self.event["changes"][:2]]
            first = {empty_side: [], populated_side: positions}
            second = {empty_side: [], populated_side: [deepcopy(positions[1])]}
            with self.subTest(empty_side=empty_side), self.assertRaisesRegex(
                ValueError, "Duplicate provision link"
            ):
                self.build(dict(self.event, changes=[first, second]))

    def test_shared_endpoints_in_split_and_merge_rows_are_preserved(self):
        old, new = self.old["id"], self.current["id"]
        source, other_source = [old, 57, 0, []], [old, 63, 0, []]
        target, other_target = [new, 57, 0, [1, 1]], [new, 57, 0, [1, 4]]
        changes = [
            {"from": [source], "to": [target]},
            {"from": [source], "to": [other_target]},
            {"from": [other_source], "to": [target]},
        ]
        output = self.build(dict(self.event, changes=changes))
        # All three arcs remain, with the same source/destination repeated only
        # for genuinely different links. Input ordering is not rewritten.
        old57 = f'⟨"{old}", "{self.old["sha256"]}", ⟨57, 0⟩, []⟩'
        new5711 = f'⟨"{new}", "{self.current["sha256"]}", ⟨57, 0⟩, [1, 1]⟩'
        self.assertEqual(output.count(old57), 2)
        self.assertEqual(output.count(new5711), 2)

    def test_distinct_insertions_and_removals_are_preserved(self):
        changes = [
            {"from": [], "to": deepcopy(change["to"])} for change in self.event["changes"][:2]
        ] + [
            {"from": deepcopy(change["from"]), "to": []} for change in self.event["changes"][2:]
        ]
        output = self.build(dict(self.event, changes=changes))
        self.assertEqual(output.count("⟨[], ["), 2)
        self.assertEqual(output.count("], []⟩"), 2)

    def test_empty_event_changes_remain_distinct_from_an_empty_change(self):
        # Empty events may describe edition-level changes with no numbered
        # provision mapping. Their completeness is outside duplicate validation.
        self.assertIn("changes := []", self.build(dict(self.event, changes=[])))
        with self.assertRaisesRegex(ValueError, "Empty provision change"):
            self.build(dict(self.event, changes=[{"from": [], "to": []}]))

    def test_article_id_and_kernel_dependency_direction(self):
        self.assertEqual(parse_article_identity("第十七条"), ArticleId(17))
        self.assertLess(ArticleId(17), parse_article_identity("第十七条之一"))
        for module in (ROOT / "CnLaw/Kernel").rglob("*.lean"):
            for line in module.read_text(encoding="utf8").splitlines():
                if line.startswith("import CnLaw."):
                    self.assertTrue(line.startswith("import CnLaw.Kernel."), f"{module}: {line}")
