"""Check the article ranges of the Civil Code's printed structural references."""
import sys
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "scripts"))

from civil_structure import structural_references
from parsers import CIVIL_CODE_BOOK_RANGES, parse_single_markdown


class CivilStructureTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.books = {}
        for key in CIVIL_CODE_BOOK_RANGES:
            path = f"corpus/{key}.md"
            cls.books[key] = parse_single_markdown(key, ROOT / path, path)

    def test_all_printed_numbered_divisions(self):
        refs = structural_references(ROOT, self.books)
        for r in refs:
            printed = (ROOT / f"corpus/{r['source_corpus']}.md").read_text(encoding="utf-8").splitlines()
            self.assertIn(r["citation"], printed[r["source_line"] - 1])
        actual = [(r["source_article"], r["source_paragraph"], *r["article_range"]) for r in refs]
        self.assertEqual(actual, [
            (53, 1, 1119, 1163), (108, 1, 57, 75), (285, 1, 463, 988),
            (424, 1, 394, 419), (439, 2, 420, 424), (446, 1, 425, 439),
            (497, 1, 143, 157), (505, 1, 143, 157), (508, 1, 133, 160),
            (690, 2, 205, 462), (769, 1, 543, 556), (1001, 1, 1, 204),
            (1001, 1, 1040, 1118), (1096, 1, 1, 204), (1113, 1, 1, 204),
        ])

    def test_named_code_ranges_and_coordinated_chapters_in_interpretations(self):
        books = dict(self.books)
        for key in ("civil_code_general_interp", "civil_code_time_effect", "condominium_ownership_interp",
                    "traffic_accident_interp1", "traffic_accident_interp2"):
            path = f"corpus/{key}.md"
            books[key] = parse_single_markdown(key, ROOT / path, path)
        refs = [r for r in structural_references(ROOT, books) if r["source_corpus"] not in self.books]
        self.assertEqual(len(refs), 23)
        self.assertEqual(
            [(r["occurrence_in_paragraph"], r["division"]) for r in refs
             if r["source_corpus"] == "civil_code_general_interp" and r["source_article"] == 1],
            [(1, [b]) for b in range(2, 8)] + [(2, [b]) for b in range(2, 8)] + [(3, [1])],
        )
        self.assertEqual(
            [r["article_range"] for r in refs if r["source_corpus"] == "civil_code_time_effect"],
            [[761, 769], [509, 534], [535, 542]],
        )

    def test_missing_end_cannot_shrink_a_book_reference(self):
        for articles in (self.books["civil_code_general"][1:], self.books["civil_code_general"][:-1]):
            with self.subTest(first=articles[0].article_no):
                altered = dict(self.books, civil_code_general=articles)
                with self.assertRaisesRegex(ValueError, "Incomplete book"):
                    structural_references(ROOT, altered)
