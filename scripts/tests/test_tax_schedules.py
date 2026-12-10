"""The statutory appendices are outside the numbered articles parsed by the skeleton."""
from pathlib import Path
import sys
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from tax_schedules import SCHEDULE_TITLES, comprehensive_schedule_check, schedule_brackets

CORPUS = (Path(__file__).resolve().parents[2] / "corpus" / "income_tax_law.md").read_text(encoding="utf-8")


class IncomeTaxScheduleTests(unittest.TestCase):
    def test_rows_and_derived_quick_deductions(self):
        brackets = schedule_brackets(CORPUS, SCHEDULE_TITLES[1], 5)
        self.assertEqual(brackets[-2:], [(500000, 30), (None, 35)])
        proof = comprehensive_schedule_check(CORPUS)
        self.assertIn("if x ≤ 14400000 then (x * 10) / 100 - 252000 else", proof)
        self.assertIn("(x * 45) / 100 - 18192000", proof)

    def test_incomplete_or_discontinuous_table_is_rejected(self):
        bad_inputs = [
            CORPUS.replace("| 7 | 超过960000元的部分 | 45 |", ""),
            CORPUS.replace("超过90000元至300000元的部分", "超过90001元至300000元的部分"),
        ]
        for corpus in bad_inputs:
            with self.subTest(corpus=corpus[-300:]), self.assertRaises(ValueError):
                comprehensive_schedule_check(corpus)
