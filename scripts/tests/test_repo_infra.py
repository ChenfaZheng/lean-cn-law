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

    def test_phase2_reports_match_current_criminal_and_total_coverage(self) -> None:
        metrics = build_site.compute_repo_metrics()
        for lang, render in (
            ("zh", build_site.render_phase2_research_zh),
            ("en", build_site.render_phase2_research_en),
        ):
            with self.subTest(lang=lang):
                page = render()
                skeleton = page.split('<section id="skeleton">', 1)[1].split("</section>", 1)[0]
                total = f'{metrics["total_articles"]:,} (+{metrics["total_unnumbered"]} 批复)'
                self.assertIn(f"<strong>{total}</strong>", skeleton)
                count = metrics["criminal_articles"]
                self.assertIn(f"{count} 个条号", page)
                if metrics["criminal_semantic"]:
                    theorems = metrics["criminal_semantic"]
                    self.assertIn(f"{theorems} 条刑法语义定理", page)
                    findings = page.split('<section id="findings">', 1)[1].split("</section>", 1)[0]
                    self.assertIn("15 至 20 年", findings)
                    self.assertIn("15 至 25 年", findings)

    def test_bilingual_governance_and_dev_docs_generated(self) -> None:
        for rel in (
            "docs/developer-guide.md",
            "docs/en/developer-guide.md",
            "site/docs/developer-guide.html",
            "site/en/docs/developer-guide.html",
            "docs/maintainer-playbook.md",
            "docs/en/maintainer-playbook.md",
            "site/docs/maintainer-playbook.html",
            "site/en/docs/maintainer-playbook.html",
        ):
            p = ROOT / rel
            self.assertTrue(p.exists(), f"Missing {rel}")
            self.assertNotIn(b"\r\n", p.read_bytes(), f"Unexpected CRLF in {rel}")

    def test_agents_md_remains_timeless_constitution(self) -> None:
        agents = (ROOT / "AGENTS.md").read_text(encoding="utf-8")
        # AGENTS.md should not embed volatile corpus milestone counts or local untracked paths
        self.assertNotIn("1,269", agents)
        self.assertNotIn("xhs_promo", agents)
        self.assertIn("docs/developer-guide.md", agents)
        self.assertIn("docs/maintainer-playbook.md", agents)


if __name__ == "__main__":
    unittest.main()
