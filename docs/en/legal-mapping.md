# Mapping Table Between Statutory Provisions and Lean 4 Formal Declarations (Legal Mapping)

This index provides bidirectional lookup between currently effective PRC statutory texts (`corpus/*.md`) and the Lean 4 modules, structured representations, executable functions, and proved theorems in this repository, enabling legal reviewers to verify exactly which statutory provision corresponds to which piece of code and theorem.

The table here records the original Phase-1 pilot. The [labor and public-institution judicial interpretation supplement](labor-judicial-interpretations.md) lists the additional sources, version boundaries and bounded Lean rules.

---

See the [provision-to-model mapping for civil judicial interpretations](civil-judicial-interpretations.md#scope-of-the-lean-models).

## I. Corpus-Wide Structural Skeleton Layer (Automated Extraction & Kernel Verification)

| Official Text File | `lexifina/china-law` Source Path | Lean 4 Skeleton Module | Articles | Paragraphs | Numbering Continuity Theorem |
|---|---|---|---:|---:|---|
| [`corpus/labor_contract_law.md`](../../corpus/labor_contract_law.md) | `法律/劳动合同法` | `CnLaw.Generated.LaborContractLaw` | 98 | 152 | `labor_contract_law_numbering_ok` |
| [`corpus/labor_contract_law_impl.md`](../../corpus/labor_contract_law_impl.md) | `行政法规/中华人民共和国劳动合同法实施条例` | `CnLaw.Generated.LaborContractLawImpl` | 38 | 40 | `labor_contract_law_impl_numbering_ok` |
| [`corpus/income_tax_law.md`](../../corpus/income_tax_law.md) | `法律/个人所得税法` | `CnLaw.Generated.IncomeTaxLaw` | 22 | 43 | `income_tax_law_numbering_ok` |
| [`corpus/income_tax_impl.md`](../../corpus/income_tax_impl.md) | `行政法规/中华人民共和国个人所得税法实施条例` | `CnLaw.Generated.IncomeTaxImpl` | 36 | 52 | `income_tax_impl_numbering_ok` |
| [`corpus/civil_code_succession.md`](../../corpus/civil_code_succession.md) | `法律/民法典` (Arts. 1119–1163) | `CnLaw.Generated.CivilCodeSuccession` | 45 | 71 | `civil_code_succession_numbering_ok` |
| [`corpus/civil_code_succession_interp1.md`](../../corpus/civil_code_succession_interp1.md) | `司法解释/最高人民法院关于适用《中华人民共和国民法典》继承编的解释（一）` | `CnLaw.Generated.CivilCodeSuccessionInterp1` | 45 | 52 | `civil_code_succession_interp1_numbering_ok` |

Cross-text structural proofs reside in [`CnLaw/Generated/SkeletonProofs.lean`](../../CnLaw/Generated/SkeletonProofs.lean):
- `all_resolved_refs_sound` (proves that all 90 unique, deduplicated in-corpus cross-reference targets exist and are currently effective)
- `labor_hierarchy_ok`, `tax_hierarchy_ok`, `succession_hierarchy_ok` (proves consistency of upper- and lower-tier legal hierarchy)

---

## II. Semantic Mapping for the *Labor Contract Law* and Its *Implementing Regulation* (`CnLaw/Semantics/LaborContract.lean`)

| Statutory Provision | Normative Subject | Lean 4 Modeling Symbols | Core Proved Theorems |
|---|---|---|---|
| *Labor Contract Law* Arts. 12, 19(1), 19(3), 70 | Contract categories and maximum probationary periods (1/2/6 months; 0 months for part-time and task-based contracts) | `ContractKind`, `maxProbationMonths` | `probation_cliff_at_36_months` |
| *Labor Contract Law* Art. 20 + *Implementing Regulation* Art. 15 | Probationary wage floor (80% threshold and local minimum wage) | `minProbationWageFen` | — |
| *Labor Contract Law* Art. 14(2)(3) + Art. 44(1) | Beijing vs. Shanghai interpretive split on open-ended contract renewal after two consecutive fixed-term contracts | `Art14SecondTermInterpretation`, `mustSignOpenEnded` | `art14_interpretation_divergence` |
| *Labor Contract Law* Art. 47(1), Art. 47(2) | Severance pay calculation (half-month conversion, 3× local average wage cap & 12-year dual cap) | `Tenure`, `countedHalfMonths`, `severanceFen` | `severance_monotone_when_tenure_le_12y`, `severance_non_monotone_cliff`, `severance_cliff_concrete_20y` |
| *Labor Contract Law* Art. 47(2) (Proposed Amendment Patches) | Option A (decoupling the 12-year cap) and Option B (uniform 36× local average wage total ceiling) | `severancePatchedFen`, `severancePatchedTotalCapFen` | `severance_patched_monotone_wage`, `severance_patched_monotone_tenure`, `severance_total_cap_monotone_wage`, `severance_total_cap_monotone_tenure` |
| *Labor Contract Law* Art. 87 + *Implementing Regulation* Art. 25 | Damages for unlawful termination or expiration (2N) | `unlawfulTerminationDamagesFen` | `unlawful_damages_eq_two_times_severance` |
| *Labor Contract Law* Arts. 40, 47(3) + *Implementing Regulation* Art. 20 | Pay in lieu of notice (preceding month's wage) vs. economic compensation (12-month average wage) divergence and unification patch | `noticePayFen`, `avg12MonthWageFen`, `noticePayPatchedFen` | `notice_pay_base_divergence`, `notice_pay_patched_eq_severance_base` |
| *Labor Contract Law* Art. 82(1) + *Implementing Regulation* Arts. 6, 7 | Maximum duration for double-wage differential penalty without a written contract (11 months) | `doubleWagePenaltyMonths` | `double_wage_max_11_months` |

---

## III. Semantic Mapping for the *Individual Income Tax Law* and Annual Bonus Policy (`CnLaw/Semantics/IncomeTax.lean`)

| Statutory Provision | Normative Subject | Lean 4 Modeling Symbols | Core Proved Theorems |
|---|---|---|---|
| *Individual Income Tax Law* Art. 2(1)(1)–(4), Art. 6(2) | Comprehensive income (wages 100%, labor services 80%, royalties 80%, author's remuneration 56%) | `ComprehensiveGross`, `comprehensiveIncomeAmountFen` | — |
| *Interim Measures* (as raised by Guo Fa [2023] No. 13) Art. 20 | Seven special additional deductions and mutual exclusivity between housing loan interest and housing rent | `SpecialAdditionalDeductions`, `specialAdditionalTotalFen` | — |
| *Individual Income Tax Law* Art. 3(1), Art. 6(1)(1) & Tax Rate Table I | 7-bracket progressive quick-deduction formula vs. bracket-by-bracket summation | `comprehensiveTaxQuickFen`, `comprehensiveTaxBracketSumFen`, `comprehensiveNetFen` | `comprehensive_quick_eq_bracket_sum`, `comprehensive_net_monotone`, `comprehensive_net_strictly_monotone_yuan` |
| Circular Cai Shui [2018] No. 164 & MOF/STA Announcement [2023] No. 30 | Separate annual bonus taxation formula and its 6 bracket-jump cliffs | `bonusSeparateTaxFen`, `bonusSeparateNetFen` | `bonus_cliff_36k` .. `bonus_cliff_960k`, `bonus_all_six_cliffs` |
| Annual Bonus Policy Alignment Amendment Proposal | Correcting the monthly quick deduction to `12 × monthly quick deduction` | `bonusPatchedTaxFen`, `bonusPatchedNetFen` | `bonus_patched_monotone`, `bonus_patched_strictly_monotone_yuan` |
| *Individual Income Tax Law* Art. 6(1)(1) vs. MOF/STA Announcement [2023] No. 30 Art. 2 | Low-wage "negative tax-base trap" and automatic optimal election | `totalTaxSeparateFen`, `totalTaxCombinedFen`, `optimalBonusChoice` | `optimalBonusChoice_spec`, `combined_zero_when_total_le_deduction`, `separate_tax_negative_base_trap` |

---

## IV. Semantic Mapping for Book VI (Succession) of the *Civil Code* and *Interpretation (I)* (`CnLaw/Semantics/Succession.lean`)

| Statutory Provision | Normative Subject | Lean 4 Modeling Symbols | Core Proved Theorems |
|---|---|---|---|
| *Civil Code* Art. 1123 | Legacy-support agreement > will/legacy > statutory succession | `SuccessionMode`, `resolveSuccessionMode` | `mode_priority_agreement` |
| *Civil Code* Art. 1125(1)–(2) | Absolute disqualification from succession (Items 1–2) and restoration upon forgiveness (Items 3–5) | `DisqualifyReason`, `retainsRight` | `absolute_cannot_be_forgiven`, `relative_forgiven_restores` |
| *Civil Code* Arts. 1127, 1128, 1129, 1130(1), 1155, 1160 | Full statutory succession equal-division baseline (unbounded lineal subrogation, 1-generation collateral subrogation, widowed daughter-in-law/son-in-law, fetus reserved share, escheat to state/collective; excluding discretionary unequal adjustments) | `LinealDescendant`, `SiblingBranch`, `FamilyCase`, `statutoryDistribute` | `statutory_shares_conserved`, `second_order_zero_when_first_order_present`, `subrogation_branch_sum_eq_share`, `subrogation_per_stirpes_conserved` |
| *Civil Code* Art. 1121(2) (and Patch Draft) | Simultaneous-death presumption defect ("neither has other heirs" deadlock + non-transitivity) | `diesBeforeLiteral`, `mutuallyEligible`, `resolveDeathOrderPatched` | `art1121_both_no_other_heirs_contradiction`, `art1121_kinship_not_transitive`, `art1121_patched_asymmetric` |
| *Civil Code* Arts. 1134–1137, Art. 1142(3) (and Patch) | Will date granularity limited to "year, month, and day," leaving multiple conflicting same-day wills without a unique maximum | `FormalWill`, `dateLater`, `resolveConflictingWillsPatched` | `art1142_same_day_wills_no_unique_latest`, `art1142_patched_strict_later_wins`, `art1142_patched_same_day_conflict_symmetric` |
| *Civil Code* Art. 1124(1) vs. Art. 1124(2) | Opposite silence deadlines and presumptions: no written renunciation before estate settlement deemed acceptance vs. no declaration within 60 days of knowledge deemed renunciation | `silenceOutcomeAfterDeadline` | `art1124_silence_asymmetry` |
| *Civil Code* Art. 1128(1) vs. Art. 1128(2) | Unbounded lineal subrogation depth vs. collateral subrogation truncated at generation 1 | `canSubrogateAtDepth` | `art1128_subrogation_depth_asymmetry` |
