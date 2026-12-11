import shlex
import sys
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import verify
import tax_schedules


class JudgmentReplayTests(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root = Path(temp.name)
        self.directory = self.root / "scripts" / "judgments"
        patched = patch.object(verify, "ROOT", self.root)
        patched.start()
        self.addCleanup(patched.stop)

    def test_discovers_direct_files_and_stops_on_failure(self):
        self.assertEqual(verify.judgment_replays(), [])
        self.directory.mkdir(parents=True)
        self.assertEqual(verify.judgment_replays(), [])
        (self.directory / "subdir.lean").mkdir()
        (self.directory / "subdir.lean" / "nested.lean").touch()
        for name in ("third.lean", "second's case.lean", "first.lean", "source.md"):
            (self.directory / name).touch()
        replays = verify.judgment_replays()
        self.assertEqual([p.name for p in replays], ["first.lean", "second's case.lean", "third.lean"])
        with patch.object(verify, "lean_cmd", side_effect=shlex.split), patch.object(
            verify, "run_cmd", side_effect=[None, RuntimeError("replay failed")]
        ) as run:
            with self.assertRaisesRegex(RuntimeError, "replay failed"):
                verify.run_judgment_replays(replays)
        self.assertEqual([c.args[0] for c in run.call_args_list], [
            ["lake", "env", "lean", "--run", "scripts/judgments/first.lean"],
            ["lake", "env", "lean", "--run", "scripts/judgments/second's case.lean"],
        ])

    def test_scans_replay_proofs_without_exporting_script_declarations(self):
        (self.root / "CnLaw.lean").touch()
        (self.root / "Main.lean").touch()
        self.directory.mkdir(parents=True)
        case = self.directory / "case.lean"
        case.write_text("theorem witness : True := True.intro\n", encoding="utf-8")
        public, mapped = verify.check_no_sorry_or_custom_axiom([case])
        self.assertNotIn("witness", public)
        self.assertNotIn("scripts/judgments/case.lean", mapped)
        for forbidden in ("sorry", "admit", "native_decide", "axiom unverified : True"):
            with self.subTest(forbidden=forbidden):
                case.write_text(forbidden, encoding="utf-8")
                with self.assertRaisesRegex(RuntimeError, "case.lean"):
                    verify.check_no_sorry_or_custom_axiom([case])

    def test_full_verifier_reaches_failing_replay(self):
        (self.root / "CnLaw.lean").touch()
        (self.root / "Main.lean").touch()
        (self.root / "corpus").mkdir()
        (self.root / "corpus" / "income_tax_law.md").touch()
        self.directory.mkdir(parents=True)
        (self.directory / "disagreement.lean").write_text("def main : IO UInt32 := pure 1\n")

        def commands(args, **kwargs):
            if args == ["lake", "env", "lean", "--run", "scripts/judgments/disagreement.lean"]:
                raise RuntimeError("judgment disagrees")
            return ""

        with (
            patch.object(verify, "verify_corpus_checksums"),
            patch.object(verify, "verify_axiom_audit_and_fault_decls"),
            patch.object(tax_schedules, "comprehensive_schedule_check", return_value=""),
            patch.object(verify, "lean_cmd", side_effect=shlex.split),
            patch.object(verify, "run_cmd", side_effect=commands),
        ):
            with self.assertRaisesRegex(RuntimeError, "judgment disagrees"):
                verify.main()


if __name__ == "__main__":
    unittest.main()
