#!/usr/bin/env python3
"""Unified end-to-end verification script for lean-cn-law.

Runs:
1. Skeleton & results/ synchronization check (`build_skeleton.py --check`)
2. Full Lean 4.36.0 build (`lake build`)
3. Executable audit run (`lake exe cnlaw-audit`)
4. Source scan for zero `sorry` / `admit` / custom `axiom ` declarations
5. Kernel axiom audit (`lake env lean CnLaw/AxiomAudit.lean`) asserting no `sorryAx`
"""

from __future__ import annotations

import os
import pathlib
import re
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent


def run_cmd(cmd: list[str], cwd: pathlib.Path = ROOT) -> str:
    print(f"+ {' '.join(cmd)}")
    proc = subprocess.run(
        cmd,
        cwd=cwd,
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        text=True,
        encoding="utf-8",
        errors="replace",
    )
    print(proc.stdout, end="" if proc.stdout.endswith("\n") else "\n")
    if proc.returncode != 0:
        raise RuntimeError(f"Command failed with exit code {proc.returncode}: {' '.join(cmd)}")
    return proc.stdout


def lean_cmd(inner: str) -> list[str]:
    if os.name == "nt":
        wsl_root = "/mnt/" + ROOT.drive[0].lower() + ROOT.as_posix()[2:]
        return [
            "wsl",
            "bash",
            "-lc",
            f'export PATH="$HOME/.elan/bin:$PATH"; cd "{wsl_root}" && {inner}',
        ]
    return ["bash", "-lc", inner]


def check_no_sorry_or_custom_axiom() -> None:
    lean_files = sorted((ROOT / "CnLaw").rglob("*.lean")) + [ROOT / "CnLaw.lean", ROOT / "Main.lean"]
    bad_hits: list[str] = []
    sorry_pat = re.compile(r"\b(sorry|admit)\b")
    axiom_pat = re.compile(r"^\s*axiom\s+", re.MULTILINE)
    for f in lean_files:
        text = f.read_text(encoding="utf-8")
        # Strip line comments and block comments before scanning
        no_block = re.sub(r"/-.*?-/", "", text, flags=re.DOTALL)
        no_comments = re.sub(r"--.*$", "", no_block, flags=re.MULTILINE)
        if sorry_pat.search(no_comments):
            bad_hits.append(f"{f.relative_to(ROOT)}: contains sorry/admit")
        if axiom_pat.search(no_comments):
            bad_hits.append(f"{f.relative_to(ROOT)}: contains custom axiom declaration")
    if bad_hits:
        raise RuntimeError("Forbidden proof placeholders found:\n  " + "\n  ".join(bad_hits))
    print(f"Verified {len(lean_files)} Lean files: 0 sorry/admit, 0 custom axiom declarations.")


def main() -> int:
    run_cmd([sys.executable, "scripts/build_skeleton.py", "--check"])
    check_no_sorry_or_custom_axiom()
    run_cmd(lean_cmd("lake build"))
    run_cmd(lean_cmd("lake exe cnlaw-audit"))
    audit_out = run_cmd(lean_cmd("lake env lean CnLaw/AxiomAudit.lean"))
    if "sorryAx" in audit_out:
        raise RuntimeError("Axiom audit detected sorryAx!")
    if "error:" in audit_out:
        raise RuntimeError("Axiom audit reported errors!")
    print("\nALL VERIFICATION CHECKS PASSED SUCCESSFULLY.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
