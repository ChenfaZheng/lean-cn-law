# lean-cn-law: Practical Verification, Loophole Discovery & Legislative Patching for PRC Law in Lean 4

[**简体中文**](README.md) · [**Public Findings Whitepaper (ZH)**](docs/findings-for-public.md) · [**Legislative Amendment Proposals (ZH)**](docs/amendment-proposals.md) · [**Legal Mapping**](docs/legal-mapping.md) · [**Multi-Round Audit Log**](docs/audit-log.md) · [**Architecture**](docs/architecture.md)

[![Lean 4.36.0](https://img.shields.io/badge/Lean-4.36.0-blue.svg)](https://lean-lang.org/)
[![License: Apache 2.0](https://img.shields.io/badge/License-Apache_2.0-green.svg)](LICENSE)

> **Core Mission**: Formal verification is the engine, not the end goal. **Discovering statutory loopholes, testing legislative amendments, and supporting clearer lawmaking and compliance** is the primary objective.

`lean-cn-law` brings `lexifina/lean-us-law`-grade formal structural verification and deep executable semantics to the laws of the People's Republic of China using pure **Lean 4.36.0** (zero external dependencies, zero `sorry`, zero custom axioms).

---

## Scope in v0.1

Across 6 authoritative statutory and interpretive texts (**284 articles, 410 paragraphs, 199 items**), the kernel-verified skeleton + semantic engines establish:

1. **Structural & Citation Integrity (`CnLaw/Generated/SkeletonProofs.lean`)**:
   - Contiguous article numbering and uniqueness across all 6 texts;
   - Kernel-checked validity (`all_resolved_refs_sound`) of all **90** unique in-corpus internal and cross-statute citations (plus explicit separation of 1 out-of-scope reference to Civil Code Art. 48);
   - Strict normative hierarchy consistency under the PRC Legislation Law (`NormLevel.outranks`);
   - Automated flagging of Hartian **open-texture** discretion in **85 / 284 (29.9%)** articles (`OpenTextureTag`) so discretionary standards are never falsely binarized.

2. **Proved Defects, Edge-Case Cliffs & Verified Legislative Patches (`CnLaw/Semantics/`)**:
   - **Labor Contract Law (`LaborContract.lean`)**: Proves the Art. 47(2) dual-cap non-monotonicity cliff (`severance_non_monotone_cliff`: at 20 years tenure & 10,000 RMB avg wage, earning **30,001 RMB** cuts statutory severance from **600,000 RMB** to **360,000 RMB**—a 240,000 RMB drop, or 480,000 RMB for unlawful termination 2N), the Art. 19 35-vs-36-month probation jump, Art. 40 vs. Implementing Reg. Art. 20 wage-base divergence, and Art. 14(2)(iii) Beijing/Shanghai split—together with two patched options proved globally monotone (`severance_patched_monotone_wage` removing the 12-year cap, and `severance_total_cap_monotone_wage` enforcing a uniform 36x total payout cap).
   - **Individual Income Tax Law & Year-End Bonus Policy (`IncomeTax.lean`)**: Proves exact equivalence between the 7-bracket quick-deduction formula and progressive bracket summation (`comprehensive_quick_eq_bracket_sum`) with global strict monotonicity (`comprehensive_net_strictly_monotone_yuan`), then proves all **6 bonus cliffs** at 36k / 144k / 300k / 420k / 660k / 960k RMB (`bonus_all_six_cliffs`, up to **-87,999.45 RMB** for +1 RMB gross) plus the low-income "negative base trap" (`separate_tax_negative_base_trap`, `combined_zero_when_total_le_deduction`), and proves both post-2027 integration (`comprehensive_net_strictly_monotone_yuan`) and the 12x-deduction patch (`bonus_patched_strictly_monotone_yuan`) eliminate all 6 cliffs while `optimalBonusChoice_spec` guarantees minimum tax selection.
   - **Civil Code Book VI: Succession & SPC Interpretation I (`Succession.lean`)**: Proves universal **1/1 estate share conservation** under the Art. 1130(1) equal-share baseline (`statutory_shares_conserved`, plus `subrogation_branch_sum_eq_share`) across arbitrary recursive lineal subrogation trees, Art. 1129 widowed in-laws, Art. 1155 fetus reserves, and Art. 1160 escheat; proves the Art. 1121(2) mutual-predecease contradiction when neither party has other heirs (`art1121_both_no_other_heirs_contradiction`), kinship non-transitivity, and the Art. 1142(3) same-day will tie (`art1142_same_day_wills_no_unique_latest`), together with verified asymmetric/symmetric-fallback legislative patches.

---

## Alignment with `lexifina/china-law` & `lexifina/lean-us-law`

- Mirrors `lexifina/lean-us-law`'s `Sec` / `Loc` (O(1) `idx` proofs) / `Ref.ok_sound` / 5-family × 3-basis `Fault` taxonomy and `results/SCHEMA.md` export pipeline.
- Includes a dual-format parser supporting both `LawRefBook/Laws` single-file Markdown and `lexifina/china-law`'s per-article `第XXX条.md` directory tree for smooth scaling to the full Civil Code (1,260 articles), Company Law, and Criminal Law General Part.

---

## Quick Start

```sh
python scripts/verify.py
```

Or on Linux / WSL2 directly:

```sh
lake build
lake exe cnlaw-audit
```

*Disclaimer: This project is for legislative research, legal scholarship, and technical verification only; it does not constitute formal legal or tax advice.*
