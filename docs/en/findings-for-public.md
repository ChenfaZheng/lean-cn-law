# Formal Verification Audit of Contemporary Chinese Law: A White Paper on Logical Defects, Computational Cliffs, and Practical Risks

> **For Legal Practitioners, Legislators, and the Public**: Every numerical counterexample and logical contradiction in this report is derived from the official, currently effective statutory texts in China's National Database of Laws and Regulations and has been mathematically proved within the kernel of the **Lean 4.36.0** formal theorem prover (zero `sorry`, zero custom axioms). We translate formal symbols back into **statutory text + everyday worked examples + doctrinal classification**, so that each finding can directly support legislative research, legal education, compliance analysis, and practical reference.
>
> **Scope of Application and Disclaimer**: All computational examples presented in this report are static baseline models operating under **explicitly stated assumptions** (for example, assuming no pre-2008 segmented calculation under the *Labor Contract Law*, no jurisdiction-specific social insurance or individual income tax variations, and no local arbitral or judicial calibration divergences). They **do not constitute formal legal advice, tax planning recommendations, or judicial authority** for any specific case, tax filing, or workforce management decision. Concrete cases should be assessed in light of all factual evidence, the latest judicial interpretations, and the advice of qualified legal or tax counsel.

---

## I. Corpus-Wide Structural "Compiler Audit" Findings

We first ran a corpus-wide structural check akin to static compiler analysis across 6 pilot normative texts totaling **284 articles, 410 paragraphs, and 199 items** (see [`reports/skeleton_audit.json`](../../reports/skeleton_audit.json) and [`CnLaw/Generated/SkeletonProofs.lean`](../../CnLaw/Generated/SkeletonProofs.lean)):

| Statute / Regulation / Judicial Interpretation | Legal Tier | Articles | Paragraphs | Items | Open-Textured Articles | Bracket / Numbering Errors |
|---|---|---:|---:|---:|---:|---:|
| *Labor Contract Law of the People's Republic of China* (2012 Amendment) | National Law | 98 | 152 | 80 | 31 (31.6%) | 0 |
| *Regulation on the Implementation of the Labor Contract Law of the People's Republic of China* (2008) | Administrative Regulation | 38 | 40 | 32 | 6 (15.8%) | 0 |
| *Individual Income Tax Law of the People's Republic of China* (2018 Amendment) | National Law | 22 | 43 | 40 | 6 (27.3%) | 0 |
| *Regulation on the Implementation of the Individual Income Tax Law of the People's Republic of China* (2018) | Administrative Regulation | 36 | 52 | 26 | 9 (25.0%) | 0 |
| *Civil Code of the People's Republic of China*, Book VI: Succession (2020) | National Law | 45 | 71 | 21 | 16 (35.6%) | 0 |
| *Interpretation (I) of the Supreme People's Court on the Application of Book VI (Succession) of the Civil Code* (2020) | Judicial Interpretation | 45 | 52 | 0 | 17 (37.8%) | 0 |
| **Total** | — | **284** | **410** | **199** | **85 (29.9%)** | **0** |

- **Cross-Reference Integrity**: Across the pilot corpus, we extracted **90** unique, deduplicated internal and cross-statute cross-references (plus 1 external cross-Book reference to Article 48 of Book I [General Provisions] of the *Civil Code*). **All 90 in-corpus references are proved by the Lean 4 kernel theorem `all_resolved_refs_sound` to exist and remain currently effective**, with zero broken references, duplicate numbers, or skipped article numbers.
- **Honest Marking of "Open Texture"**: Approximately **29.9%** (85 / 284 articles) contain open-textured terms such as "reasonable period," "serious circumstances," "may," or "material misunderstanding" that require case-by-case discretion by human judges. Rather than forcing artificial binarization, the system attaches an `OpenTextureTag` to preserve human adjudicative judgment.

---

## II. What Did We Find? 11 Formally Proved Key Findings in Lean 4 (with Worked Examples)

To avoid misclassifying deliberate legislative flexibility or policy design as a "bug," we conducted a strict doctrinal taxonomy of the **11** machine-verified findings exported in [`results/faults.json`](../../results/faults.json):
- **5 genuine legislative technical defects / computational discontinuities (`legislativeDefect`)**;
- **3 normative gaps awaiting judicial interpretation, administrative interpretation, or tax-administration implementing rules (`interpretiveGap`)**;
- **3 instances of deliberate legislative flexibility, institutional step thresholds, or asymmetric structural design (`constructiveLeave`)**.

---

### Topic 1: The *Labor Contract Law* and Its *Implementing Regulation*

#### 1. [Legislative Technical Defect] Article 47(2) "Dual-Cap" Non-Monotone Cliff: Earn 1 RMB More, Lose 240,000 RMB in Severance
- **Statutory Text** (*Labor Contract Law*, Article 47, Paragraph 2):
  > "Where an employee's monthly wage is higher than three times the local average monthly wage of employees for the previous year published by the people's government of the municipality directly under the Central Government or city divided into districts where the employer is located, economic compensation shall be paid at the rate of three times the average monthly wage of employees, and the maximum period for paying economic compensation shall not exceed twelve years."
- **Where the Defect Lies**: This paragraph imposes both a **"3× local average wage base cap"** and a **"12-year tenure cap,"** yet **both caps switch on abruptly at the exact same threshold**. Whenever an employee's tenure exceeds 12 years (and no pre-2008 segmented calculation under Article 97(3) applies), raising the monthly wage from "exactly 3× the local average wage" to "3× the local average wage + 1 RMB (or even + 0.01 RMB / 1 fen)" instantaneously truncates compensated service from N years to 12 years, creating a severe **non-monotone cliff**.
- **Worked Example** (an employee hired after 2008 with **20 years** of service, where the local previous-year average monthly wage is **10,000 RMB/month** and the 3× cap threshold is **30,000 RMB/month**):
  - **Monthly wage of 30,000 RMB** (not exceeding 3×): Article 47(2) is not triggered; lawful severance is 20 × 30,000 = **600,000 RMB** (and damages for unlawful termination under Article 87 at 2N = **1,200,000 RMB**);
  - **Monthly wage of 30,001 RMB** (just 1 RMB higher): the dual cap triggers; lawful severance drops to 12 × 30,000 = **360,000 RMB** (2N = **720,000 RMB**).
  - **Result**: **An extra 1 RMB in monthly salary slashes lawful severance pay by 240,000 RMB and unlawful termination damages by 480,000 RMB!**
- **Lean 4 Proofs**: [`severance_non_monotone_cliff`](../../CnLaw/Semantics/LaborContract.lean) (a universal theorem holding for **any** `avg > 0` and **any** tenure exceeding 12 years) and [`severance_cliff_concrete_20y`](../../CnLaw/Semantics/LaborContract.lean).

#### 2. [Interpretive Gap Awaiting Judicial Clarification] Article 14(2)(3) Jurisdictional Split on Renewal After Two Consecutive Fixed-Term Contracts
- **Statutory Text** (*Labor Contract Law*, Article 14, Paragraph 2, Item (3)):
  > "Under any of the following circumstances, if the employee proposes or agrees to renew or conclude an employment contract, an open-ended employment contract shall be concluded unless the employee proposes to conclude a fixed-term employment contract: ... (3) two consecutive fixed-term employment contracts have been concluded, the employee does not fall under the circumstances specified in Article 39 or Article 40, Items (1) and (2) of this Law, and the employment contract is to be renewed."
- **Where the Gap Lies**: The trailing phrase **"and the employment contract is to be renewed"** has long split Chinese judicial practice into two competing lines: the Beijing and majority High People's Court position (as long as the employee requests renewal—supported by the renewal-triggers-contracting logic of Article 11 of the *Implementing Regulation*—the employer must conclude an open-ended contract) versus the traditional Shanghai position (presupposing that the employer also consents to renew, failing which the employer may simply terminate upon expiration under Article 44(1)). This ambiguity has produced persistent inconsistent judgments on identical facts. (Note: While the Supreme People's Court's *Interpretation (II) on the Application of Law in the Trial of Labor Dispute Cases*, effective September 2025, further curtails disguised evasion of "two consecutive fixed-term contracts," the syntactic ambiguity at the end of the statute itself still awaits thorough clarification when the *Labor Contract Law* is amended.)
- **Lean 4 Proof**: [`art14_interpretation_divergence`](../../CnLaw/Semantics/LaborContract.lean).

#### 3. [Legislative Technical Defect] Divergent Wage Bases for "Pay in Lieu of Notice" vs. "Economic Compensation"
- **Statutory Text**: Article 20 of the *Implementing Regulation* prescribes that pay in lieu of notice shall be "**determined according to the employee's wage standard for the preceding month**"; by contrast, Article 47(3) of the *Labor Contract Law* defines the monthly wage for economic compensation as "**the employee's average monthly wage for the twelve months prior to termination or expiration**."
- **Practical Risks and Policy Trade-Offs**: For employees with substantial year-end bonuses or quarterly performance pay, a no-fault termination under Article 40 during a low-salary or non-bonus month may cut pay in lieu of notice to half of average monthly earnings, and can even tempt certain employers to suppress performance pay right before dismissal. Conversely, for an employee dismissed under Article 40(1) upon expiration of the statutory medical treatment period—whose preceding month or even preceding 12 months may consist solely of sick-leave pay—or for an employee who recently received a large raise, either single baseline entails trade-offs (see the Comparative Amendment Proposals Table).
- **Lean 4 Proof**: [`notice_pay_base_divergence`](../../CnLaw/Semantics/LaborContract.lean).

#### 4. [Institutional Step Design] Article 19(1) Probationary Period Jump: 35 Months vs. 36 Months
- **Statutory Text** (*Labor Contract Law*, Article 19, Paragraph 1): For a fixed-term contract of at least 1 year but less than 3 years, the probationary period shall not exceed 2 months; for a fixed-term contract of 3 years or more, the probationary period shall not exceed 6 months.
- **Worked Example**: Signing a **35-month** contract permits a maximum probation of **2 months**; extending the term by 1 month to **36 months** instantaneously triples the maximum probationary period to **6 months** (3×). In practice, this step threshold widely incentivizes employers to issue uniform "3-year contracts" even for positions intended to last 1–2 years solely to maximize the 6-month probation cap.
- **Lean 4 Proof**: [`probation_cliff_at_36_months`](../../CnLaw/Semantics/LaborContract.lean).

> 💡 **Historical Side Note: A Real-World Instance of an Administrative Regulation Patching a Statutory Defect**  
> The statutory text of Article 20 of the *Labor Contract Law* originally provided that probationary wages "shall not be lower than the lowest wage grade for the same position in the employer or 80 percent of the wage stipulated in the employment contract," leaving a Chinese syntactic ambiguity as to whether "80 percent" also modified the first clause ("the lowest wage grade for the same position"). The State Council subsequently closed this gap in Article 15 of the *Implementing Regulation*, specifying "not lower than 80% of the lowest wage grade for the same position in the employer or not lower than 80% of the wage stipulated in the employment contract." Systematically tracking this pattern—where **implementing regulations patch ambiguities in primary statutes**—is a central focus of this repository.

---

### Topic 2: The *Individual Income Tax Law* and the Annual One-Time Bonus Preferential Policy

#### 5. [Legislative Technical Defect] The "Six Cliffs" of Separate Annual Bonus Taxation: Pay 1 RMB More, Lose Up to 88,000 RMB After Tax
- **Regulatory Basis**: Circular Cai Shui [2018] No. 164 and the *Announcement of the Ministry of Finance and the State Taxation Administration on Continuing the Implementation of the Individual Income Tax Policy for Annual One-Time Bonuses* (MOF/STA Announcement [2023] No. 30, extended through **December 31, 2027**). Provided each taxpayer uses the method at most once per tax year, the annual one-time bonus is **divided by 12** and matched against the *Monthly-Converted Comprehensive Income Tax Rate Table* to determine the applicable tax rate and monthly quick deduction, using the formula `Tax Payable = Annual One-Time Bonus Income × Applicable Tax Rate - Quick Deduction (1 month)`.
- **Mathematical Root Cause**: Originally introduced in 2005 to prevent annual bonuses from enjoying a second full cycle of low annual comprehensive-income brackets, the shortcut rule—looking up the rate via the 1/12 monthly quotient while deducting only **1 month's** (rather than 12 months') quick deduction—mathematically destroys the quick deduction's role in smoothing bracket transitions. At every threshold, it effectively applies the higher marginal tax rate retroactively to the entire prior bonus amount.
- **All 6 Thresholds Verified (all exact values verified by Lean 4's kernel via `decide`)**:

| Bonus Threshold Crossing | After-Tax Net Before Threshold | After-Tax Net After Threshold (+1 RMB) | **Net Loss from +1 RMB Bonus** | Lean 4 Theorem |
|---|---:|---:|---:|---|
| 36,000 → 36,001 RMB | 34,920.00 RMB | 32,610.90 RMB | **-2,309.10 RMB** | [`bonus_cliff_36k`](../../CnLaw/Semantics/IncomeTax.lean) |
| 144,000 → 144,001 RMB | 129,810.00 RMB | 116,610.80 RMB | **-13,199.20 RMB** | [`bonus_cliff_144k`](../../CnLaw/Semantics/IncomeTax.lean) |
| 300,000 → 300,001 RMB | 241,410.00 RMB | 227,660.75 RMB | **-13,749.25 RMB** | [`bonus_cliff_300k`](../../CnLaw/Semantics/IncomeTax.lean) |
| 420,000 → 420,001 RMB | 317,660.00 RMB | 298,410.70 RMB | **-19,249.30 RMB** | [`bonus_cliff_420k`](../../CnLaw/Semantics/IncomeTax.lean) |
| 660,000 → 660,001 RMB | 466,410.00 RMB | 436,160.65 RMB | **-30,249.35 RMB** | [`bonus_cliff_660k`](../../CnLaw/Semantics/IncomeTax.lean) |
| 960,000 → 960,001 RMB | 631,160.00 RMB | 543,160.55 RMB | **-87,999.45 RMB** | [`bonus_cliff_960k`](../../CnLaw/Semantics/IncomeTax.lean) |

- **Comparative Proof**: We simultaneously proved in Lean 4 that the **7-bracket progressive schedule for comprehensive income** in the *Individual Income Tax Law* itself is completely free of cliffs for every fen-level and yuan-level increase in income ([`comprehensive_quick_eq_bracket_sum`](../../CnLaw/Semantics/IncomeTax.lean) and [`comprehensive_net_strictly_monotone_yuan`](../../CnLaw/Semantics/IncomeTax.lean)), cleanly isolating the sound statutory progressive table from the missing 11-month quick-deduction offset in the bonus shortcut formula.

#### 6. [Tax-Administration Implementing & Filing Guidance Gap] The "Negative Tax-Base Trap" for Lower-Wage Earners (Project Descriptive Term)
- **Statutory & Regulatory Basis**: Article 6, Paragraph 1, Item (1) of the *Individual Income Tax Law* (annual basic standard deduction of 60,000 RMB + special deductions + special additional deductions) and Article 2 of MOF/STA Announcement [2023] No. 30 (permitting taxpayers to elect consolidation into comprehensive income).
- **Worked Example** (assuming 0 RMB in special deductions such as mandatory social insurance and housing provident fund, and 1 child qualifying for the 2,000 RMB/month = 24,000 RMB/year child education deduction as raised under State Council Circular Guo Fa [2023] No. 13): Suppose a taxpayer earns **50,000 RMB** in annual wages, has **84,000 RMB** in total annual deductions (leaving 34,000 RMB of unused tax-free allowance), and receives a **30,000 RMB** annual bonus:
  - Blindly electing "separate taxation" wastes the 34,000 RMB unused deduction allowance and produces tax payable of `30,000 × 3% = 900.00 RMB`;
  - Electing "combined taxation" yields `(50,000 + 30,000) - 84,000 ≤ 0`, resulting in **0.00 RMB** in tax payable!
- **Lean 4 Proofs**: [`separate_tax_negative_base_trap`](../../CnLaw/Semantics/IncomeTax.lean), the universal dominance theorem [`combined_zero_when_total_le_deduction`](../../CnLaw/Semantics/IncomeTax.lean), and the automatic election theorem [`optimalBonusChoice_spec`](../../CnLaw/Semantics/IncomeTax.lean).

---

### Topic 3: Book VI (Succession) of the *Civil Code* and Supreme People's Court *Interpretation (I)*

#### 7. [Legislative Technical Defect] Article 1121(2) Simultaneous Death Presumption Omits the "Neither Has Other Heirs" Case, Creating a Logical Deadlock
- **Statutory Text** (*Civil Code*, Article 1121, Paragraph 2):
  > "Where multiple persons having mutual rights of succession die in the same incident and the time of death is difficult to determine, the person who has no other heirs is presumed to have died first. Where they all have other heirs and are of different generations, the elder generation is presumed to have died first; where they are of the same generation, they are presumed to have died simultaneously and no succession occurs between them."
- **Where the Defect Lies**: The first sentence states only "the person who has no other heirs is presumed to have died first," while the second sentence jumps directly to "**Where they all have other heirs**..."—leaving out the case where **neither party has any other heirs**! If a couple with no other surviving heirs perish in the same accident, the second sentence does not cover them; meanwhile, mechanically applying the first sentence entails a **logical deadlock in which "A is presumed to have died before B" and "B is presumed to have died before A" hold simultaneously**.
- **Lean 4 Proof**: [`art1121_both_no_other_heirs_contradiction`](../../CnLaw/Semantics/Succession.lean).

#### 8. [Interpretive Gap Awaiting Judicial Clarification] Article 1121(2) Ordering Gap from Non-Transitivity of Succession Relations Among Three or More Decedents
- **Where the Gap Lies**: When **three or more persons** die in the same incident (for instance, husband `H`, wife `W`, and mother-in-law `M` die together in a car crash), the relation "having mutual rights of succession" is mathematically non-transitive: `H` and `W` are mutual first-order heirs, and `W` and `M` are mutual first-order heirs, yet `H` and `M` have no direct statutory mutual succession relationship (note: Article 1129 requires prior widowhood plus fulfillment of primary support obligations, granting `H` only a unilateral right to inherit from `M` rather than establishing mutual statutory succession between them). Neither the statute nor the judicial interpretation currently specifies how to guarantee global consistency across multiple local pairwise death-order presumptions.
- **Lean 4 Proof**: [`art1121_kinship_not_transitive`](../../CnLaw/Semantics/Succession.lean).

#### 9. [Legislative Technical Defect] Article 1142(3) Deadlock When Multiple Conflicting Same-Day Wills Lack a Unique Latest Will
- **Statutory Text**: Article 1142, Paragraph 3 of the *Civil Code* stipulates that "**where several wills have been made and their contents conflict, the last will shall prevail**" (formally abolishing the supreme priority formerly given to notarized wills under the repealed *Succession Law*). Yet Articles 1134 through 1137 require holographic, substitute-written, printed, and audio-visual recorded wills to specify only the "**year, month, and day**," without requiring hour, minute, or second precision.
- **Consequence**: If a testator executes two formally valid, mutually conflicting wills on the **same day** (for instance, while critically ill) and no chronological proof such as eyewitness testimony or audio-visual metadata exists, total-order comparison yields no unique "last will," deadlocking adjudication.
- **Lean 4 Proof**: [`art1142_same_day_wills_no_unique_latest`](../../CnLaw/Semantics/Succession.lean).

#### 10. [Institutional Asymmetric Design] Practical Risk of Opposite Silence Presumptions Under Article 1124(1) vs. Article 1124(2)
- **Statutory Text**: Article 1124, Paragraph 1 provides that an heir who makes no written declaration of renunciation before estate settlement "**is deemed to accept the succession**"; Paragraph 2 provides that a legatee who makes no declaration within 60 days after learning of the legacy "**is deemed to renounce the legacy**."
- **Practical Warning**: Although this reflects an intentional legislative differentiation in rights-protection defaults, the exact same conduct—"silence"—upon expiration of each statutory window triggers diametrically opposite legal effects ([`art1124_silence_asymmetry`](../../CnLaw/Semantics/Succession.lean)). Lay legatees without legal training (for example, caregivers, unmarried partners, or friends **outside the statutory heir classes**) can easily assume that "saying nothing means default acceptance" and let the 60-day peremptory period lapse (which under Article 199 of the *Civil Code* is generally not subject to suspension, interruption, or extension), forfeiting the entire legacy.

#### 11. [Institutional Asymmetric Design] Structural Depth Asymmetry Between Lineal and Collateral Subrogation Under Article 1128
- **Statutory Text**: Article 1128, Paragraph 1 provides that when a child predeceases the decedent, "**lineal blood descendants**" inherit by subrogation (supporting unbounded recursion across grandchildren, great-grandchildren, and further generations ≥ 2); Paragraph 2 provides that when a sibling predeceases the decedent, only "**the sibling's children**" inherit by subrogation (strictly truncated at generation 1, excluding grandnieces and grandnephews).
- **Lean 4 Proof**: [`art1128_subrogation_depth_asymmetry`](../../CnLaw/Semantics/Succession.lean).

> ✅ **Core Positive Theorem Also Proved (Article 1130(1) Equal-Division Baseline)**: Where statutory logic is internally sound, we proved via [`statutory_shares_conserved`](../../CnLaw/Semantics/Succession.lean) and [`subrogation_branch_sum_eq_share`](../../CnLaw/Semantics/Succession.lean) that for **any depth and any number of family members** (under the general equal-division baseline of Article 1130(1) of the *Civil Code*, covering the spouse, unbounded lineal subrogation trees of children, parents, widowed daughters-in-law/sons-in-law fulfilling primary support duties under Article 1129, reserved shares for conceived fetuses under Article 1155, and escheat to the state or collective under Article 1160; excluding discretionary unequal division under Article 1130(2)–(5) or case-specific adjustments under Articles 1131 and 1141), the sum of all statutory distributive shares **identically equals `1/1`**, and the shares received by subrogating descendants in each predeceased child's branch identically sum to that branch's entitlement—never over-distributing or omitting any share.

---

**Next Reading**: Consult our companion document, [*Comparative Table of Proposed Statutory Amendments and Judicial Interpretations*](amendment-proposals.md), where quantitative defects and partial-order deadlocks are paired with universal Lean 4 patch-verification proofs and policy-option comparisons.
