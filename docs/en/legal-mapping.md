# Mapping Table Between Statutory Provisions and Lean 4 Formal Declarations (Legal Mapping)

This index provides bidirectional lookup between currently effective PRC statutory texts (`corpus/*.md`) and the Lean 4 modules, structured representations, executable functions, and proved theorems in this repository, enabling legal reviewers to verify exactly which statutory provision corresponds to which piece of code and theorem.

---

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

---

<!-- phase:v0.2 -->

## V. *Enterprise Bankruptcy Law* Skeleton & Semantic Mapping (`CnLaw/Semantics/Bankruptcy.lean`, Stage II v0.2 Increment)

### 1. Corpus Skeleton & Cross-Reference Verification

| Official Text File | `lexifina/china-law` Source Path | Lean 4 Skeleton Module | Articles | Paragraphs | Numbering Continuity Theorem |
|---|---|---|---:|---:|---|
| [`corpus/enterprise_bankruptcy_law.md`](../../corpus/enterprise_bankruptcy_law.md) | `法律/企业破产法` | `CnLaw.Generated.EnterpriseBankruptcyLaw` | 136 | 231 | `enterprise_bankruptcy_law_numbering_ok` |

- `all_resolved_refs_sound` (adds 49 verified in-corpus cross-references from the *Enterprise Bankruptcy Law* to the 90 from Phase 1, bringing the repository cumulative total to 139 unique, deduplicated targets proved live and valid).

### 2. Semantic Modeling & Proof Mapping

| Statutory Provision | Normative Subject | Lean 4 Modeling Symbols | Core Theorems |
|---|---|---|---|
| *Enterprise Bankruptcy Law* Arts. 109, 110 | Priority recovery from collateral and conversion of the deficiency into an ordinary claim | `securedRecoveryFen`, `securedDeficiencyFen`, `collateralSurplusFen` | `secured_claim_split_conserved`, `collateral_value_split_conserved` |
| *Enterprise Bankruptcy Law* Art. 43(1)–(2), Art. 113(1) | Distribution priority: bankruptcy expenses → common-benefit debts → employee claims → social insurance and taxes → ordinary bankruptcy claims | `waterfall`, `ClaimClasses`, `Distribution`, `liquidate` | `waterfall_conserved`, `waterfall_strict_priority`, `liquidate_conserved`, `liquidate_no_overpayment`, `liquidate_ordinary_paid_implies_senior_full`, `liquidate_tax_paid_implies_employee_full`, `liquidate_monotone_assets` |
| *Enterprise Bankruptcy Law* Art. 43(3), Art. 113(2) | Pro rata distribution within one rank (rounded down to the fen) | `proRataFen`, `proRataAll` | `proRata_le_claim`, `proRata_monotone_claim`, `proRata_sum_le_div`, `proRata_total_le_pool`, `div_add_div_le_add_div` |
| *Enterprise Bankruptcy Law* Arts. 41, 42, Art. 43(1) vs. Art. 43(2) (and Patch) | Due-date order dependence between "paid as they fall due" and "bankruptcy expenses first" | `ExpenseEvent`, `payAsYouGo`, `expensesByPriority` | `art43_pay_as_you_go_path_dependence`, `art43_patched_order_independent`, `art43_patched_fees_first` |
| *Enterprise Bankruptcy Law* Art. 59(3), Art. 61(1), Art. 64(1) (and Patch) | Dual threshold for ordinary resolutions and the split over the amount numerator | `Voter`, `Art64AmountReading`, `art64Passes`, `art64PatchedPasses` | `art64_secured_voter_amount_divergence`, `art64_unsecured_only_ratio_le_one`, `art64_patched_ratio_le_one`, `art64_patched_agrees_when_no_secured`, `amountWhere_mono`, `amountWhere_congr` |
| *Enterprise Bankruptcy Law* Art. 84(2) | Group voting on a draft reorganization plan (more than half of attendees + two thirds of the group's total claims) and the implicit attendance threshold | `art84GroupPasses` | `art84_fails_when_attendance_below_two_thirds`, `art84_unanimous_attendees_still_fail` |
| *Enterprise Bankruptcy Law* Art. 113(3) (and Patch) | Literal replacement of executive wages by the average wage, and the cap patch | `execWageLiteralFen`, `execWagePriorityFen`, `execWageOrdinaryFen` | `art113_exec_wage_literal_exceeds_actual_debt`, `art113_exec_wage_concrete_supervisor`, `exec_wage_patched_le_actual`, `exec_wage_patched_split_conserved`, `exec_wage_patched_eq_literal_when_high`, `exec_wage_patched_monotone` |
| *Enterprise Bankruptcy Law* Arts. 31, 32 (and Policy Alternative) | Avoidance look-back periods anchored on the acceptance date | `withinAvoidanceWindow`, `withinAvoidanceWindowPatched` | `avoidance_window_antitone_in_acceptance`, `avoidance_lost_by_acceptance_delay`, `art31_window_concrete_acceptance_delay`, `avoidance_patched_independent_of_acceptance`, `avoidance_patched_covers_review_period` |

Not modeled: the transitional rule in Article 132, the substantive conditions for court-imposed approval under Article 87, the rescission deadlines for executory contracts under Article 18, and every matter requiring case-by-case discretion by the people's court.


## VI. Civil Code Contracts Skeleton and Deposit Semantics (Stage II v0.2)

### 1. Corpus Skeleton

[`corpus/civil_code_contracts.md`](../../corpus/civil_code_contracts.md) maps to `法律/民法典` in `lexifina/china-law` and to `CnLaw.Generated.CivilCodeContracts`. It contains Articles 463–988: 526 articles, 727 paragraphs and 101 items. `civil_code_contracts_numbering_ok` proves continuous article numbering. Ingested targets in the Contracts and Succession Books are routed by article number; targets in the uncollected General Provisions Book remain external rather than being presented as verified. Repository totals are 204 resolved in-corpus references and 6 external references, with no numbering or bracket errors.

### 2. Semantics and Proofs (`CnLaw/Semantics/ContractDeposit.lean`)

Inputs are in fen; return values named `FifthFen` are in fifths of a fen. This preserves the 20% cap exactly and does not prescribe settlement of sub-fen amounts.

| Provision | Subject | Lean 4 Symbols | Core Theorems |
|---|---|---|---|
| *Civil Code* Art. 586(1)–(2) | Actual delivery and the 20% cap; excess lacks deposit effect | `effectiveDepositFifthFen`, `excessFifthFen` | `deposit_split_conserved`, `effective_deposit_bounds`, `effective_deposit_below_cap`, `effective_deposit_saturated`, `effective_deposit_monotone`, `effective_deposit_zero_delivery` |
| *Civil Code* Art. 586(2) | Delivery above the agreement, one-fen boundaries around the cap, and exact sub-fen values | `effectiveDepositFifthFen`, `excessFifthFen` | `actual_delivery_changes_agreed_amount`, `deposit_cap_one_cent_boundaries`, `deposit_fractional_cent_preserved` |
| *Civil Code* Art. 587 | Double return upon recipient default: effective-deposit principal plus an equal penalty | `receiverDefaultReturnFifthFen` | `receiver_return_principal_split`, `excess_not_doubled` |
| *Civil Code* Art. 588(2) | Supplement only the loss beyond the deposit; net relief excludes principal | `depositNetReliefFifthFen` | `deposit_net_relief_eq_max`, `deposit_net_relief_when_loss_covered`, `deposit_net_relief_when_loss_exceeds` |
| *Civil Code* Art. 588(1), with supportable liquidated damages externally determined under Art. 585 | Choose deposit relief or liquidated damages; separate principal when comparing remedies | `RemedyChoice`, `chosenNetReliefFifthFen` | `remedy_choice_no_stacking`, `liquidated_damages_choice`, `relief_comparison_excludes_principal` |

**Scope:** These 17 theorems prove arithmetic and choice structure, assuming a valid principal contract, ordinary default earnest money, and legally established applicability of the whole-contract penalty. Special deposit types, ordinary partial performance, purpose-defeating breaches by both parties, force majeure, assessment of loss, adjustment of liquidated damages, and the restitution basis for excess payments are not modeled. [Articles 67–68 of the Supreme People's Court interpretation](https://www.court.gov.cn/zixun/xiangqing/419382.html) provide scope guidance only. This topic registers no new `SEMANTIC_FAULTS`.


## VII. Civil Code Payment Allocation, Articles 560–561 (Stage II v0.2)

This topic reuses [`corpus/civil_code_contracts.md`](../../corpus/civil_code_contracts.md), without adding a corpus text or defect record. Legal applicability to voluntary payment, the effect of agreements and designations, and lawful balances are established externally. The two-debt Article 560 model and the single-debt Article 561 model are independent, not a verified combined algorithm for every case.

### 1. Costs, Interest and Principal Within One Debt (`CnLaw/Semantics/ContractPayment.lean`)

All fields of `DebtAmounts` and the inputs and outputs of `allocate`, `remaining` and `unappliedFen` use integer fen. The statutory entry point `statutoryAllocation` requires an insufficient payment and verified ordinary terms, including no different agreement and legally payable balances. `statutoryAllocation_iff` and `statutoryAllocation_none_iff` characterize all accepted and rejected cases. Restitution or another application of unapplied payment requires a separate basis.

| Provision | Rule and boundary | Lean 4 symbols | Theorems |
|---|---|---|---|
| Art. 561, Items (1)–(3) | Allocation total, per-component bounds, and payment/debt conservation | `DebtAmounts.totalFen`, `allocate`, `remaining`, `unappliedFen` | `allocation_total`, `allocation_bounds`, `component_conservation`, `payment_conservation`, `remaining_total` |
| Art. 561, Items (1)–(3) | No payment to a junior component before a senior one is paid; condition for reducing principal | `allocate` | `fees_before_interest_and_principal`, `interest_before_principal`, `principal_payment_iff` |
| Art. 561, fixed balances | A larger payment cannot reduce any allocation or increase any remaining balance | `allocate`, `remaining` | `allocation_monotone`, `remaining_antitone` |
| Art. 561, repeated payments on static balances | Splitting and combining payments agree only with no intervening accrual, costs or balance adjustments | `allocate`, `remaining`, `unappliedFen` | `remaining_after_split_payment`, `allocation_after_split_payment`, `unapplied_after_split_payment` |
| Art. 561, computational boundaries | Zero/full payment; RMB 1,000 reduces principal by RMB 700; one-fen priority and overpayment boundaries | `allocate`, `remaining`, `unappliedFen` | `zero_payment`, `full_payment`, `payment_example`, `priority_one_cent_boundaries`, `payoff_one_cent_boundary` |


### 2. Selection and Exact Proportions Between Two Debts (`CnLaw/Semantics/ContractDebtAllocation.lean`)

`PriorityKey` records independently confirmed relative priorities: a smaller `securityOrder` means less security, a smaller `burdenOrder` means a heavier burden, and a smaller `dueOrder` means earlier maturity. Arbitrary identifiers cannot replace equal priority. The statutory branch requires both debts to be due; a valid designation also requires payment not to exceed the designated balance. The caller-facing entry point is `allocationFor`, which returns `none` for assessment when premises are missing, including the whole request when a designated balance is exceeded. The underlying `allocate` only verifies arithmetic after an order has been selected.

`allocationFor_supported_iff` characterizes the public entry point, including the insufficient-payment condition. Outputs are `firstNum / denominator` and `secondNum / denominator` fen. `unappliedFen` separately records payment exceeding the two debts' combined balance in the arithmetic layer. Full and excess payments do not trigger the statutory priority of Article 560. The denominator is proved positive, including a denominator of one for zero balances. No floating-point calculation or sub-fen rounding is used.

| Provision | Rule and boundary | Lean 4 symbols | Theorems |
|---|---|---|---|
| Art. 560(1) | Refer different agreements or unconfirmed premises/ranks for assessment; a valid designation takes priority; no automatic spillover of excess designated payment | `Instruction`, `route`, `allocationFor` | `agreement_requires_review`, `unconfirmed_case_requires_review`, `unconfirmed_statutory_order_requires_review`, `designation_overrides_statutory_order`, `designation_excess_requires_review` |
| Art. 560(2) | Compare two due debts by security, burden, then maturity; allocate proportionally on a tie | `PriorityKey`, `statutoryOrder`, `route` | `less_security_first`, `heavier_burden_first`, `earlier_due_first`, `equal_priority_is_proportional`, `confirmed_statutory_route` |
| Art. 560, amount properties | Positive denominator, zero balances, conservation of allocations and total payment, and per-debt caps | `ExactAllocation`, `allocate` | `allocation_denominator_positive`, `zero_balances_leave_payment_unapplied`, `allocation_conserved`, `payment_accounted_for`, `allocation_no_overpayment` |
| Art. 560(2), fixed priorities | No junior allocation before the senior debt is paid; a larger payment cannot lower either exact allocation | `allocate` | `first_priority_not_bypassed`, `second_priority_not_bypassed`, `allocation_monotone_payment` |
| Art. 560(2), equal priority | Preserve the debt ratio; exchanging debts only exchanges outputs | `allocate` | `proportional_swap`, `proportional_ratio` |
| Art. 560, boundary examples | RMB 3,000 against 6,000/4,000; one fen at 1:2; ranking dimensions, designation and assessment gates | `statutoryOrder`, `allocate`, `allocationFor` | `proportional_ordinary_example`, `fractional_fen_preserved`, `priority_dimension_examples`, `designation_and_review_examples` |

The two modules add 45 public theorems, all registered in `CnLaw/AxiomAudit.lean`. Split-payment properties concern only Article 561's static single-debt balances; they do not assert invariance when Article 560 priorities change. [Article 56 of the Contracts General Provisions Interpretation](https://www.court.gov.cn/zixun/xiangqing/419382.html) is cited only to delimit scope. Set-off, comprehensive ordering of unmatured debts and compulsory enforcement are not automatically modeled. No `SEMANTIC_FAULTS` are added.
