#!/usr/bin/env python3
"""Unit tests for repository scalability & governance infrastructure."""

from __future__ import annotations

import sys
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent.parent
sys.path.insert(0, str(ROOT / "scripts"))

import build_site  # noqa: E402


class RepoInfraTests(unittest.TestCase):
    def test_compute_repo_metrics_consistent(self) -> None:
        m = build_site.compute_repo_metrics()
        self.assertGreaterEqual(m["total_corpora"], 39)
        self.assertGreaterEqual(m["total_theorems"], 246)
        self.assertEqual(m["v02_theorems"], m["total_theorems"] - build_site.PHASE1_THEOREMS)
        self.assertEqual(m["v02_corpora"], m["total_corpora"] - build_site.PHASE1_CORPORA)
        self.assertEqual(m["v02_articles"], m["total_articles"] - build_site.PHASE1_ARTICLES)
        self.assertEqual(m["v02_refs"], m["live_refs"] - build_site.PHASE1_REFS)
        self.assertEqual(m["bankruptcy_total"], m["bankruptcy_semantic"] + 2)
        self.assertGreaterEqual(m["lean_files"], 53)

    def test_skeleton_proofs_chunked_without_max_rec_depth(self) -> None:
        skel = (ROOT / "CnLaw" / "Generated" / "SkeletonProofs.lean").read_text(encoding="utf-8")
        self.assertNotIn("maxRecDepth", skel)
        self.assertIn("resolvedRefs_chunk_0", skel)
        self.assertIn("allRefsOk_append", skel)

    def test_bilingual_maintainer_playbook_generated(self) -> None:
        for rel in (
            "docs/maintainer-playbook.md",
            "docs/en/maintainer-playbook.md",
            "site/docs/maintainer-playbook.html",
            "site/en/docs/maintainer-playbook.html",
        ):
            p = ROOT / rel
            self.assertTrue(p.exists(), f"Missing {rel}")
            self.assertNotIn(b"\r\n", p.read_bytes(), f"Unexpected CRLF in {rel}")


if __name__ == "__main__":
    unittest.main()
