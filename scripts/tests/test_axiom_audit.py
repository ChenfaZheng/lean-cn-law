#!/usr/bin/env python3
"""Regression tests for complete, fail-closed Lean axiom auditing."""

from __future__ import annotations

import contextlib
import io
import sys
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

ROOT = Path(__file__).resolve().parent.parent.parent
sys.path.insert(0, str(ROOT / "scripts"))

import verify  # noqa: E402


class AxiomAuditSourceTests(unittest.TestCase):
    def check_source(self, source: str, public: list[str]) -> set[str]:
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            (root / "CnLaw").mkdir()
            (root / "CnLaw" / "AxiomAudit.lean").write_text(source, encoding="utf-8")
            with (
                patch.object(verify, "ROOT", root),
                patch("build_skeleton.SEMANTIC_FAULTS", []),
                contextlib.redirect_stdout(io.StringIO()),
            ):
                return verify.verify_axiom_audit_and_fault_decls(public, {})

    def test_commented_commands_do_not_satisfy_coverage(self) -> None:
        sources = (
            "-- #print axioms Example.required\n",
            "/-\n#print axioms Example.required\n-/\n",
            "/- outer\n/- nested -/\n#print axioms Example.required\n-/\n",
        )
        for source in sources:
            with self.subTest(source=source), self.assertRaisesRegex(RuntimeError, "missing"):
                self.check_source(source, ["Example.required"])

    def test_string_contents_do_not_satisfy_coverage(self) -> None:
        source = 'def hint : String := "\n#print axioms Example.required\n"\n'
        with self.assertRaisesRegex(RuntimeError, "missing"):
            self.check_source(source, ["Example.required"])

    def test_returns_all_active_commands_for_runtime_check(self) -> None:
        source = """import CnLaw
/-
#print axioms Example.commented
-/
def hint : String := "
#print axioms Example.string
"
#print axioms Example.required -- trailing comment
#print /- explanation -/ axioms Example.extra
"""
        self.assertEqual(
            self.check_source(source, ["Example.required"]),
            {"Example.required", "Example.extra"},
        )

    def test_repository_coverage_retains_every_public_theorem(self) -> None:
        with contextlib.redirect_stdout(io.StringIO()):
            public, by_file = verify.check_no_sorry_or_custom_axiom()
            audited = verify.verify_axiom_audit_and_fault_decls(public, by_file)
        self.assertTrue(public)
        self.assertTrue(set(public) <= audited)


class AxiomAuditOutputTests(unittest.TestCase):
    def test_accepts_complete_mixed_records_and_multiline_axioms(self) -> None:
        output = """
'Example.empty' does not depend on any axioms
'Example.logical' depends on axioms: [propext,
 Classical.choice, Quot.sound]
'Example.primed'' depends on axioms: []
"""
        verify.verify_axiom_output_allowlist(
            output, {"Example.empty", "Example.logical", "Example.primed'"}
        )

    def test_accepts_wrapped_list_after_header(self) -> None:
        verify.verify_axiom_output_allowlist(
            "'Example.t' depends on axioms:\n [propext,\n Quot.sound]\n", {"Example.t"}
        )

    def test_empty_or_whitespace_output_is_rejected(self) -> None:
        for output in ("", " \n\t"):
            with self.subTest(output=output), self.assertRaisesRegex(RuntimeError, "missing"):
                verify.verify_axiom_output_allowlist(output, {"Example.required"})

    def test_empty_expected_set_is_rejected(self) -> None:
        with self.assertRaisesRegex(RuntimeError, "no expected declarations"):
            verify.verify_axiom_output_allowlist("", set())

    def test_partial_output_cannot_satisfy_coverage(self) -> None:
        with self.assertRaisesRegex(RuntimeError, "Example.missing"):
            verify.verify_axiom_output_allowlist(
                "'Example.present' does not depend on any axioms\n",
                {"Example.present", "Example.missing"},
            )

    def test_duplicating_one_record_cannot_replace_another(self) -> None:
        with self.assertRaisesRegex(RuntimeError, "Duplicate declaration"):
            verify.verify_axiom_output_allowlist(
                "'Example.present' depends on axioms: [propext]\n" * 2,
                {"Example.present", "Example.missing"},
            )

    def test_wrong_declaration_cannot_replace_expected_one(self) -> None:
        with self.assertRaisesRegex(RuntimeError, "Unexpected declaration"):
            verify.verify_axiom_output_allowlist(
                "'Example.wrong' depends on axioms: [propext]\n", {"Example.required"}
            )

    def test_truncated_and_malformed_records_are_rejected(self) -> None:
        outputs = (
            "'Example.t' depends on axioms: [propext",
            "'Example.t' depends on axioms:",
            "'Example.t' depends on axioms: propext",
            "'Example.t' does not depend on any axiom",
            "'Example.t' depends on axioms: [propext]garbage",
            "'Example.t' depends on axioms: [propext,]",
            "'Example.t' depends on axioms: [,propext]",
            "'Example.t' depends on axioms: [propext,,Quot.sound]",
        )
        for output in outputs:
            with self.subTest(output=output), self.assertRaisesRegex(RuntimeError, "Malformed"):
                verify.verify_axiom_output_allowlist(output, {"Example.t"})

    def test_malformed_tail_cannot_hide_after_complete_coverage(self) -> None:
        output = "'Example.t' does not depend on any axioms\nunrecognized audit record\n"
        with self.assertRaisesRegex(RuntimeError, "Malformed"):
            verify.verify_axiom_output_allowlist(output, {"Example.t"})

    def test_forbidden_axioms_are_rejected_even_in_wrapped_lists(self) -> None:
        for axiom in ("sorryAx", "Lean.ofReduceBool", "Example.customAxiom"):
            with self.subTest(axiom=axiom), self.assertRaisesRegex(RuntimeError, "Disallowed axioms"):
                verify.verify_axiom_output_allowlist(
                    f"'Example.t' depends on axioms: [propext,\n {axiom}, Quot.sound]\n",
                    {"Example.t"},
                )

    def test_active_extra_command_requires_its_own_output(self) -> None:
        with self.assertRaisesRegex(RuntimeError, "Example.extra"):
            verify.verify_axiom_output_allowlist(
                "'Example.public' does not depend on any axioms\n",
                {"Example.public", "Example.extra"},
            )


if __name__ == "__main__":
    unittest.main()
