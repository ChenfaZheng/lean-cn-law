# Project Status & Documentation Map

**Snapshot Date**: 11 December 2026 · **Current Stage**: Stage II (`v0.2`) · [Verified `main` Snapshot `1978c2e`](https://github.com/YinkaiYu/lean-cn-law/tree/1978c2e51878441e4c2e5d0f1aec7be61055548d) · [中文](../STATUS.md)

---

## 1. Verified `main` Snapshot

| Metric | Count | Source of Truth |
|---|---:|---|
| Official normative texts | **43** | `corpus/manifest.json` |
| Numbered articles / unnumbered reply | **2,422 + 1 reply** | `reports/skeleton_audit.json` |
| Live in-corpus refs / historical location | **594 + 1** | `CnLaw/Generated/SkeletonProofs.lean` |
| Lean 4 files / audited public theorems | **68 files / 460 theorems** | `CnLaw/AxiomAudit.lean` (zero `sorry`, zero `maxRecDepth`) |
| Registered findings (`results/faults.json`) | **22** | [Phase-2 Research Report](../../site/en/research/phase-2.html) |

This batch added [labor-contract renewal conditions](https://github.com/YinkaiYu/lean-cn-law/pull/33), [corrections to individual income tax deductions](https://github.com/YinkaiYu/lean-cn-law/pull/26), [interest ceilings for private lending](https://github.com/YinkaiYu/lean-cn-law/pull/28), and [combined sentencing ranges for previously undiscovered and new crimes](https://github.com/YinkaiYu/lean-cn-law/pull/32).

## 2. Active Work Under Review

| Focus Area | Discussions & PRs |
|---|---|
| Revising the *Civil Code* Art. 1121 simultaneous-death presumption model | [Doctrinal review #19](https://github.com/YinkaiYu/lean-cn-law/issues/19) · [Model revision #25](https://github.com/YinkaiYu/lean-cn-law/pull/25) |
| Restoring both income tax rate schedules and reviewing the bankruptcy findings against the relevant judicial interpretations | [Four review points #27](https://github.com/YinkaiYu/lean-cn-law/issues/27) · [Joint JI review #21](https://github.com/YinkaiYu/lean-cn-law/issues/21) |
| Bankruptcy reorganization voting, cramdown conditions, and security-interest priority | [Reorganization #22](https://github.com/YinkaiYu/lean-cn-law/pull/22) · [Cramdown #23](https://github.com/YinkaiYu/lean-cn-law/pull/23) · [Priority topics #34](https://github.com/YinkaiYu/lean-cn-law/issues/34) |
| Beneficial ownership measures: corpus and structural checks under review. Next, prove when an eligible entity qualifies for the Article 3 filing exemption after making the required declaration. Check all conditions together and compare capital of exactly RMB 10 million with one fen above, holding the other facts fixed. | [Corpus #30](https://github.com/YinkaiYu/lean-cn-law/pull/30) · [Ministry of Justice text](https://www.moj.gov.cn/pub/sfbgw/flfggz/flfggzbmgz/202412/t20241224_511771.html) |

For real-time ownership and progress, see the live [GitHub Issues](https://github.com/YinkaiYu/lean-cn-law/issues) and [PR Queue](https://github.com/YinkaiYu/lean-cn-law/pulls).

## 3. Documentation Architecture (Separation of Concerns)

To keep long-term standards cleanly separated from fast-moving milestone counts, each document has one clear role:

| Document | Role & Update Cadence |
|---|---|
| [`AGENTS.md`](../../AGENTS.md) | **Supreme Constitution & Red Lines** (timeless; no volatile counts) |
| [`README.md`](../../README.md) / [`README_EN.md`](../../README_EN.md) | **Public Front Door, Flagship Example & Q&A** (for all readers) |
| [`CONTRIBUTING_EN.md`](../../CONTRIBUTING_EN.md) / [`developer-guide.md`](developer-guide.md) / [`maintainer-playbook.md`](maintainer-playbook.md) | **Long-Term Operating Manuals** (contributing, architecture, review & release) |
| [`ROADMAP.md`](ROADMAP.md) | **Four-Stage Vision & Claimable Backlog** (checked off as milestones land) |
| [`STATUS.md`](STATUS.md) (this page) | **Living Status Snapshot** (refreshed on milestones, errata, or releases) |
| [`docs/decisions.md`](../decisions.md) | **Maintainer Decision Log** (recorded human governance & compatibility choices) |
| `site/en/research/phase-1.html` / [`audit-log.md`](audit-log.md) | **Archived Research & Audit History** (immutable historical record) |

## 4. Release Tagging & Reproducibility

- **Versioning**: Group milestone deliverables in GitHub Milestones and tag verified `main` commits with semantic versions—`v0.x.0` for new statutory domains or capabilities, `v0.x.y` for doctrinal errata or model fixes, leading to `v1.0.0` once the core foundation matures (initial tag and compatibility guarantees are decided by human maintainers).
- **Academic Reproducibility**: Cite both the exact Git commit hash and pinned corpus edition when reproducing or referencing results.
