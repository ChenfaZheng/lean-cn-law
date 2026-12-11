#!/usr/bin/env python3
"""Unit tests for repository scalability & governance infrastructure."""

from __future__ import annotations

import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent.parent
sys.path.insert(0, str(ROOT / "scripts"))

import build_site  # noqa: E402


class RepoInfraTests(unittest.TestCase):
    def test_phase2_section_stops_at_next_phase(self) -> None:
        with tempfile.TemporaryDirectory() as folder:
            source = Path(folder) / "section.md"
            phase2 = "## Archived result\nA literal `<!-- phase:v0.3 -->` is part of this paragraph.\nStill archived."
            source.write_text("# Record\n<!-- phase:v0.2 -->\n" + phase2, encoding="utf-8")
            self.assertEqual(build_site.read_phase2_markdown(source), phase2)
            with source.open("a", encoding="utf-8") as page:
                page.write("\n<!-- phase:v0.3 -->\n## Later result")
            self.assertEqual(build_site.read_phase2_markdown(source), phase2)

    def test_compute_repo_metrics_consistent(self) -> None:
        m = build_site.compute_repo_metrics()
        self.assertGreaterEqual(m["total_corpora"], 39)
        self.assertGreaterEqual(m["total_theorems"], 246)
        self.assertEqual(m["v02_theorems"], m["total_theorems"] - build_site.PHASE1_THEOREMS)
        self.assertEqual(m["v02_corpora"], m["total_corpora"] - build_site.PHASE1_CORPORA)
        self.assertEqual(m["v02_articles"], m["total_articles"] - build_site.PHASE1_ARTICLES)
        self.assertEqual(m["v02_refs"], m["live_refs"] - build_site.PHASE1_REFS)
        self.assertEqual(m["bankruptcy_total"], m["bankruptcy_semantic"] + m["bankruptcy_structure"])
        self.assertEqual(m["bankruptcy_structure"], 6)
        self.assertGreaterEqual(m["lean_files"], 53)

    def test_skeleton_proofs_chunked_without_max_rec_depth(self) -> None:
        skel = (ROOT / "CnLaw" / "Generated" / "SkeletonProofs.lean").read_text(encoding="utf-8")
        self.assertNotIn("maxRecDepth", skel)
        self.assertIn("resolvedRefs_chunk_0", skel)
        self.assertIn("allRefsOk_append", skel)
        self.assertIn("sections_chunk_0", skel)
        self.assertIn("articlesContiguousFrom_append", skel)
        self.assertIn("articlesContiguousFrom_go_append", skel)

    def test_company_law_cross_statute_ref_extracted(self) -> None:
        skel = (ROOT / "CnLaw" / "Generated" / "SkeletonProofs.lean").read_text(encoding="utf-8")
        self.assertTrue(
            any(
                "sec := CnLaw.Generated.EcologicalTortInterp.sec_14," in line
                and "sec := CnLaw.Generated.CompanyLaw.sec_21," in line
                for line in skel.splitlines()
            ),
            "Missing EcologicalTortInterp.sec_14 -> CompanyLaw.sec_21 edge in SkeletonProofs.lean",
        )

    def test_phase2_reports_match_archived_criminal_and_total_coverage(self) -> None:
        metrics = build_site.load_phase2_metrics()
        zh = build_site.render_phase2_research_zh()
        zh_skel = zh.split('<section id="skeleton">', 1)[1].split("</section>", 1)[0]
        self.assertIn(f'<strong>{metrics["total_articles"]:,} (+{metrics["total_unnumbered"]} 批复)</strong>', zh_skel)
        self.assertIn(f'{metrics["criminal_articles"]} 个条号', zh)
        self.assertIn(f'{metrics["criminal_semantic"]} 条刑法语义定理', zh)
        zh_findings = zh.split('<section id="findings">', 1)[1].split("</section>", 1)[0]
        self.assertIn("15 至 20 年", zh_findings)
        self.assertIn("15 至 25 年", zh_findings)

        en = build_site.render_phase2_research_en()
        en_skel = en.split('<section id="skeleton">', 1)[1].split("</section>", 1)[0]
        self.assertIn(f'<strong>{metrics["total_articles"]:,} (+{metrics["total_unnumbered"]} reply)</strong>', en_skel)
        self.assertIn(f'{metrics["criminal_articles"]} official article numbers', en)
        self.assertIn(f'{metrics["criminal_semantic"]} semantic theorems', en)
        en_findings = en.split('<section id="findings">', 1)[1].split("</section>", 1)[0]
        self.assertIn("15 to 20 years", en_findings)
        self.assertIn("15 to 25 years", en_findings)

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
