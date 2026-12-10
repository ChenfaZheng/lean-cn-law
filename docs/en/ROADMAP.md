# Formalization Roadmap for the PRC Legal System

Bridges undergo structural simulation before ground is broken. Microchips undergo formal circuit verification before tape-out. Spacecraft undergo wind-tunnel and digital-twin trials before launch. Yet the statutory legal system governing workplace contracts, annual taxes, family succession, corporate governance, and personal liberty for 1.4 billion people has long lacked an open, rigorous, machine-verified pre-enactment safeguard.

As China's first open-source initiative to formalize statutory law in Lean 4 with machine-checked verification, **LEAN-CHINA-LAW** is building that infrastructure from the ground up. This is not a distant blueprint on paper—**Phase I has already proven the entire pipeline end to end**: we ingested 6 verbatim authoritative texts (284 articles), proved 91 strict theorems inside a pure mathematical theorem prover, pinpointed deep hidden traps ("earn 1 RMB more in monthly salary and lose 240,000 RMB in severance" and "receive 1 RMB more in annual bonus and lose up to 87,999.45 RMB after tax"), and mathematically verified ahead of time that concrete draft amendments eliminate every cliff completely.

That is only the prologue. Across four clear, pragmatic, and ambitious stages, we will extend this battle-tested methodology across the broader edifice of PRC statutory law.

![Watercolor architectural panorama progressing from three everyday-law cornerstones to the full statutory edifice of PRC law](../../site/figures/roadmap-horizon.jpg)

> **Collaboration Cadence & Versioning**: With modern LLM and AI-agent collaboration, statutory formalization that once required years can move at a **weekly or even daily** parallel pace. This roadmap preserves our **four-stage strategic horizon** while pairing it with **GitHub Milestones and semantic release tags (`v0.x.y` → `v1.0.0`)** (`v0.x.0` for new statutory domains or capabilities, `v0.x.y` for doctrinal errata and model refinements). See [Project Status](STATUS.md) for the live verified snapshot and active PR queue; to claim any item, comment on the linked issue with the target provision and one concrete acceptance example.

---

## I. Four-Stage Evolution Blueprint

![Four-stage roadmap milestone overview for formalizing the PRC legal system](../../site/figures/en/roadmap-timeline.svg)

| Stage | Core Coverage | Key Capability Leap | Societal & Rule-of-Law Value |
|---|---|---|---|
| **Stage I (`v0.1`, Completed)** | *Labor Contract Law*, *Individual Income Tax Law*, *Civil Code* Book VI (Succession), plus implementing regulations and judicial interpretation (6 texts, 284 articles) | Closed the full loop: verbatim corpus checks, exact modeling, defect proofs, and amendment re-verification | Published Phase-1 Public and Research Reports, proving the methodology is rigorous and practical |
| **Stage II (`v0.2`, Completed)** | The seven *Civil Code* books and supplementary provisions (1,260 articles), plus the *Company Law*, *Enterprise Bankruptcy Law*, and *Criminal Law* General Provisions | Horizontal unification of core civil, commercial, and criminal codes, paired with automated boundary counterexample search | Covers high-risk zones in business operations, secured-creditor priority, corporate governance, and criminal sentencing |
| **Stage III (`v0.3`, Mid-Term)** | Nationwide active statutes, major administrative regulations, and the SPC/SPP judicial-interpretation network | Historical amendment timelines and system-wide cross-statute reference health checks | Traces any textual flaw to its exact historical amendment and systematically exposes dormant clauses and inter-statute conflicts |
| **Stage IV (`v1.0`, Long-Term Vision)** | An open, formally verified public foundation spanning the complete PRC statutory system | Legislative Pre-Flight stress testing for draft bills and a deterministic kernel for trustworthy Legal AI | Shifts legal error-correction ahead of enactment and ends arithmetic and citation hallucinations in Legal AI |

---

## II. Stage I (`v0.1`, Completed): Closing the Loop on Three Everyday Laws

Phase I set out to answer one foundational question using the three statutory domains closest to everyday life: **can formal mathematical theorem proving genuinely comprehend PRC statutory law and deliver results that withstand scrutiny from both legal scholars and frontline practitioners?**

Our answer is an unambiguous yes:

- **Completed**: Verbatim ingestion and cryptographic fingerprinting of 6 authoritative texts (284 articles, 410 paragraphs, 199 items). All 90 in-corpus cross-references are machine-proved live and valid, while 85 articles (29.9%) containing open-texture phrases such as "reasonable period" or "serious circumstances" are transparently reserved for human judicial discretion without mechanical overreach.
- **Completed**: 91 mathematical theorems proved in a zero-dependency pure Lean 4 kernel, with the Phase I report originally registering 5 technical legislative defects, 3 interpretive and regulatory gaps, and 3 trap-prone institutional asymmetries—accompanied by formally verified candidate amendments for the dual-cap severance cliff, the six annual-bonus cliffs, the simultaneous-death presumption blind spot, and same-day conflicting wills. Later legal reviews are recorded below.
- **Completed**: Published the accessible [Phase-1 Public Report](../../site/en/public/phase-1.html) for general readers alongside the technical [Phase-1 Research Report](../../site/en/research/phase-1.html) for legal scholars and lawmakers, achieving unanimous convergence across four independent multi-perspective audit rounds.

### Stage I Deliverables & Doctrinal Follow-Up

- [x] Phase-1 worked examples, statute-to-theorem mappings, and amendment comparisons are archived in the [Phase-1 Research Report](../../site/en/research/phase-1.html).
- [x] **Doctrinal errata**. The revised Civil Code Article 1121 model compares both parties and identifies the branch where neither has other heirs. The original classifications for the simultaneous-death presumption, notice pay and conflicting same-day wills are under review. [Simultaneous death](https://github.com/lean-cn-law/lean-cn-law/pull/25) · [Notice pay and same-day wills](https://github.com/lean-cn-law/lean-cn-law/pull/49)

---

## III. Stage II (`v0.2`, Completed): Unifying the Full Civil Code and Core Commercial & Criminal Law

Stage II extended verification from employment and family estates to transactions, corporate governance and sentencing. All seven Civil Code books and the supplementary provisions can be traced by article. Representative rules in each book and the commercial and criminal topics below can be checked in Lean. [GitHub milestone](https://github.com/lean-cn-law/lean-cn-law/milestone/1) · [Phase 2 research report](../../site/en/research/phase-2.html)

- **All seven books and the supplementary provisions of the Civil Code (Articles 1–1260)**
  - **General Provisions and Succession.** Book I's 204 articles and Book VI's 45 articles are linked. Article 1 of SPC Succession Interpretation I now resolves to Article 48 in the repository. Actual death and a declaration of death have distinct rules for the date succession opens. For a holder with an ordinary receivable and a power to revoke a separate transaction, a timely payment demand can restart the former's limitation period while the latter's one-year period expires. [Death and succession](https://github.com/lean-cn-law/lean-cn-law/pull/69) · [Limitation and revocation](https://github.com/lean-cn-law/lean-cn-law/pull/75)
  - **Real Rights and Contracts.** Articles 205–462 and 463–988 are in the corpus. Article 278 checks area and headcount separately for participation and approval in owners' votes. Article 414 distinguishes registration order, registered interests and proportional recovery on unregistered interests. Articles 560–561 check designation and ranking of payments. Articles 586–588 check the 20% deposit ceiling, double return and the choice of liquidated damages. Cross-provision proofs also cover movable security and guarantee periods. [Four topics and their scope](https://github.com/lean-cn-law/lean-cn-law/issues/34#issuecomment-7601532743) · [Statute-to-theorem mapping](legal-mapping.md)
  - **Personality Rights and Marriage and Family.** The corpus contains Articles 989–1039 and 1040–1118. Articles 1022–1023 cover termination of a portrait licence, reasonable notice, attribution and compensation. Articles 1076–1078 distinguish the written divorce agreement, withdrawal during the cooling-off period and the subsequent joint application for the certificate. Articles 1096 and 1113 refer back to Book I on guardianship and civil juristic acts. [Personality Rights](https://github.com/lean-cn-law/lean-cn-law/pull/72) · [Marriage and Family](https://github.com/lean-cn-law/lean-cn-law/pull/74)
  - **Tort Liability and supplementary provisions.** Articles 1164–1258 form Book VII. The supplementary provisions, Articles 1259–1260, check inclusion of the endpoint for seven statutory expressions and the date of commencement and concurrent repeal of nine earlier laws. For several actors causing the same harm, Articles 1168 and 1170–1172 distinguish joint and several liability, liability of identified tortfeasors, individual shares and equal shares. The result depends on joint action, identification and the sufficiency of each actor's conduct to cause the entire harm. [Tort liability model](../../CnLaw/Semantics/MultipleTortfeasors.lean) · [Supplement and full-code verification](https://github.com/lean-cn-law/lean-cn-law/pull/77)
- **Priority topics in three commercial and criminal statutes**
  - **Company Law (2023 revision).** The 266-article structural audit is accompanied by work on capital, reserves, shareholder calls and forfeiture, controlling shareholders, authorized capital and shareholder resolutions. Six registered boundary findings retain their existing records. Article 162 distinguishes six repurchase grounds, approvals, holding caps and disposal periods. Article 266 incorporates State Council Order 784 and SAMR Order 95 for existing companies. Articles 116 and 146 check a capital reduction separately at the general meeting and for every affected share class. [Share capital and repurchases](commercial-rules.md)
  - **Enterprise Bankruptcy Law.** The 136 articles of the law in force are in the corpus. Article 113 checks payment priority, and Article 84 checks both headcount and claim amount. Article 87 applies all six criteria to one verified cash plan and distinguishes standing to apply, a second vote and court review, including each objector's recovery. Equity fairness and business feasibility require case-specific evidence. The baseline is the 2006 law. A separate comparison covers the 2026 second-reading draft. Any future enacted text will be tracked by its promulgation and effective dates. [Reorganization approval](commercial-rules.md) · [Draft comparison](amendment-proposals.md)
  - **Criminal Law General Provisions.** The 103 official article identifiers include Articles 17-1 and 37-1. Articles 17 and 17-1 check age thresholds and leniency. Article 12 covers the more lenient law and prior final judgments. Articles 69–71 cover the 35-year bracket for fixed terms, absorption or successive execution of different principal penalties, and combination of additional penalties. Articles 87–89 distinguish prosecution periods, starting dates, interruption and exceptions. The prosecutor's approval, factual classification and sentencing discretion enter separately where required. [Criminal law topics and limits](https://github.com/lean-cn-law/lean-cn-law/pull/71)
- **Automated boundary search.** A pinned Z3 version finds candidate facts. CI repeats the search and Lean checks the generated theorems with their version and inputs. Examples include the smallest vote separating two Legislation Law denominators under the stated attendance constraints, all six one-fen net-pay reversals for the separate annual-bonus schedule, and the two exception and conflict examples below. [Reproduction guide](developer-guide.md) · [Generated proofs](../../CnLaw/Generated/BoundaryWitnesses.lean)

### Stage II parallel work and acceptance checklist

- [x] **Real Rights and Contracts.** Verified security ranking, owners' votes, deposits and payment allocation. [Phase 2 research report](../../site/en/research/phase-2.html)
- [x] **Four remaining books and supplementary provisions.** General Provisions, Personality Rights, Marriage and Family, and Tort Liability were ingested separately. The seven books and supplementary provisions have 1,260 consecutive article numbers. Numbered article references resolve to their books, and numbered division references in the Code yield 15 targets. In five judicial interpretations, 12 citations expand to 23 division targets. These division checks are reported separately from article-number references. [Structural audit](../../reports/skeleton_audit.json) · [Division reference records](../../reports/civil_structure_refs.json)
- [x] **Joint judicial-interpretation review.** Cross-checked 32 judicial texts against all 22 registered findings, then verified the priority of claims for specified returned wages and the starting dates of bankruptcy avoidance periods. Both statutory income tax schedules have also been restored and compared with the model. [Two-way cross-check](interpretation-crosscheck.md) · [Bankruptcy interpretations](https://github.com/lean-cn-law/lean-cn-law/pull/55) · [Tax schedules](https://github.com/lean-cn-law/lean-cn-law/pull/43)
- [x] **Commercial and criminal boundaries.** Models and boundary proofs cover share capital and repurchases, all six reorganization conditions, age of criminal responsibility, prosecution, combined sentences and temporal application. [Company and bankruptcy law](commercial-rules.md) · [Criminal law verification](https://github.com/lean-cn-law/lean-cn-law/pull/71)
- [x] **Automated counterexample search.** Z3 candidates, traceable inputs, Lean certificates and CI replay are available. [Search engine](https://github.com/lean-cn-law/lean-cn-law/pull/68)

---

## IV. Stage III (`v0.3`, Mid-Term): Full Historical Amendment Genealogy & Cross-Statute Diagnostics

PRC law is not a collection of static islands; it is an evolving web of statutes, administrative regulations, and thousands of judicial interpretations woven over decades. Stage III lifts our perspective from individual enactments to the entire normative network across time:

- **Planned: Connecting Full Historical Version Lineages for Legislative Archaeology**
  - Integrate deeply with [`lexifina/china-law`](https://github.com/lexifina/china-law) (an article-level historical repository of PRC statutes) and the [`lexifina/lean-us-law`](https://github.com/lexifina/lean-us-law) ecosystem, turning every historical amendment into a machine-checkable timeline.
  - Whenever a logical conflict or arithmetic cliff is discovered, the system will trace its provenance with version-control precision: **"In which year and amendment was this flaw introduced? What earlier problem was it solving, and what unintended edge case did it leave behind?"**
- **Planned: Compiler-Grade Cross-Code and Judicial-Interpretation Health Checks**
  - Run large-scale normative-hierarchy verification and cross-reference scans across national statutes, State Council administrative regulations, and Supreme People's Court / Supreme People's Procuratorate judicial interpretations to expose broken citations, dormant clauses, and silent definitional clashes across legal domains—filling the long-standing gap in open-source Chinese legal infrastructure between archiving raw text and verifying legal logic.

### Stage III Infrastructure Milestones

- [x] **First historical edition pair**. Verified effective-date selection for the 2007 and 2012 editions of the Labor Contract Law, with paragraph, item and subitem positions and amendment-event mappings. The article index covers all 120 articles of the 2023 Legislation Law and identifies the source, applicable rules and matters requiring an authority’s judgment. [Article index](legislation-law.md). [Edition history](https://github.com/lean-cn-law/lean-cn-law/pull/54) · [Legislation Law model](https://github.com/lean-cn-law/lean-cn-law/pull/57)
- [ ] **Historical amendment and effective-date timeline**. Extend the verified cross-edition and partial-repeal rules to additional laws, keeping text-level validity distinct from applicability to a particular case. [Architecture discussion #14](https://github.com/lean-cn-law/lean-cn-law/issues/14)
- [x] **Cross-provision conflict examples.** Labour Contract Law Article 45, read with Article 42(4), blocks Article 44's ordinary expiry rule and independently requires extension. A deliberately unlinked translation produces mutually exclusive consequences at the same expiry date. The archived Civil Code Article 1121 model yields both strict orders of death on the same facts. Z3 reproduces the witnesses and Lean checks them. The corrected pair model excludes mutual predecease. [Reproduction and proofs](rule-pairs.md) · [Athanasy-uni’s proposal in #14](https://github.com/lean-cn-law/lean-cn-law/issues/14#issuecomment-7601123280)
- [ ] **Lexifina Ecosystem Interoperability**: Demonstrate round-trip findings exchange with the [`lexifina/lean-us-law` findings schema](https://github.com/lexifina/lean-us-law/blob/07d1dc154aefdea4e156a0fdb794ed8ac71d43cc/results/SCHEMA.md) and alignment with `lexifina/china-law` historical revisions while preserving Chinese statutory paths and three-tier legal classifications. A [cross-repository lookup and findings-field example](../external-identifiers.md) is available for one Labor Contract Law provision.

### National Statutory Coverage Matrix (15 Parallel Tracks Across All 7 PRC Legal Branches)

Anchored to the [NPC Catalogue of Laws in Force (12 March 2026 snapshot)](https://www.npc.gov.cn/c2/c30834/202603/P020260316580245162685.pdf), Stage III scales systematically across all seven branches of PRC national law (Constitutional & Related, Civil & Commercial, Administrative, Economic, Social, Criminal, and Litigation & Non-Litigation Procedure), linking State Council administrative regulations, SPC/SPP judicial interpretations, and local legislation by issuing authority, territory, and effective date:

| Parallel Domain Track | Core Statutes (Short Names) | First High-Value Verification Targets |
|---|---|---|
| **1. Constitution, State Organs & Legislation** | Constitution, Legislation Law, NPC Organic Law, Election Law, Court & Procuratorate Organic Laws | Formalize the *Legislation Law* normative hierarchy partial order, legislative competence boundaries, and ultra vires conflict checks |
| **2. Civil Capacity, Personality & Family** | *Civil Code* General Provisions / Personality / Marriage & Family / Succession, Minors & Elderly Protection | Guardianship order, kinship changes across succession branches, limitation vs. peremptory period boundaries |
| **3. Corporate Governance & Insolvency** | Company Law, Partnership Enterprise Law, Enterprise Bankruptcy Law, Securities Law | Class-voting double-majority thresholds, liquidation priority conservation, multi-class share conflicts |
| **4. Market Transactions & Consumer Finance** | *Civil Code* Property / Contracts, Consumer Protection, E-Commerce, Insurance, Negotiable Instruments | Purchase-money super-priority vs. competing security interests, liquidated damages vs. deposits, competing claims |
| **5. Intellectual Property** | Patent, Trademark, Copyright, and Anti-Unfair Competition Laws | Acquisition, renewal, and expiry timelines; cross-edition date queries |
| **6. Labor & Social Security** | Labor Law, Labor Contract Law, Social Insurance Law, Trade Union Law, Employment Promotion, Labor Arbitration | Tenure & contribution steps, severance/damages interaction, arbitration limitation start dates |
| **7. Tax & Public Finance** | Budget, Audit, Individual Income Tax, Enterprise Income Tax, VAT, and Tax Collection Administration Laws | Tax-bracket monotonicity scans, preferential vs. standard rate interplay, late-fee and collection limits |
| **8. Financial Regulation & Competition** | PBOC, Commercial Banking, Banking Supervision, Anti-Monopoly, and Pricing Laws | Merger-filing thresholds, financial approval/exemption gates, overlapping regulatory duties |
| **9. Administrative Enforcement & Remedies** | Administrative Licensing, Penalties, Compulsion, Reconsideration, Litigation, and State Compensation Laws | Mandatory reconsideration prerequisites, filing deadlines and tolling, double-jeopardy boundaries |
| **10. Land, Resources & Ecology** | Land Administration, Urban & Rural Planning, Water, Forest, and Ecological-Environment Codification | Tiered territorial permit authority and cross-codification article lineage tracing |
| **11. Data & Digital Governance** | Personal Information Protection, Data Security, Cybersecurity, and Electronic Signature Laws | Lawful processing bases, notice-and-consent exceptions, cross-border transfer preconditions |
| **12. Public Safety & Health** | Work Safety, Fire Protection, Food Safety, Drug Administration, and Occupational Disease Prevention Laws | Multi-party statutory reporting chains, trigger timelines, concurrent administrative/civil duties |
| **13. Criminal Law & Procedure** | Criminal Law & Amendments, Criminal Procedure, Supervision, and Legal Aid Laws | Criminal-responsibility age steps, combined sentencing (Arts. 69–71), limitation interruption, *lex mitior* |
| **14. Civil Procedure & Dispute Resolution** | Civil Procedure, Arbitration, People's Mediation, and Choice of Law for Foreign-Related Civil Relations | Exclusive vs. agreed jurisdiction priority, appeal/retrial deadlines, conflict-of-laws rules |
| **15. Local Implementation & Cross-Region Audits** | Local legislative regulations and paired provincial measures implementing one national statute | Compare two jurisdictions on identical facts and date against their national enabling authority |

**Atomic Contribution Units**: Each track splits cleanly into three independently mergeable PR types: (1) official text ingestion + skeleton/reference verification, (2) a bounded Lean 4 semantic proof paired with its implementing interpretation, and (3) a cross-version or cross-statute regression audit. Open an issue with the official source, target article, and acceptance example to spin up any track.

---

## V. Stage IV (`v1.0`, Long-Term Vision): Legislative Pre-Flight & a Deterministic Legal AI Kernel

Once an open, formally verified foundation spans the core of PRC statutory law, it unlocks two transformative applications for both governance and technology:

- **Planned: "Legislative Pre-Flight" Stress Testing for Evidence-Based Lawmaking**
  - Envision future public-consultation drafts: the NPC Legislative Affairs Commission, State Council ministries, or university drafting teams feed a proposed statutory amendment or revised tax schedule into an open verification engine and receive an objective mathematical diagnostic report within minutes—**Does this draft accidentally create a new "earn more, net less" cliff at some income or tenure threshold? Which dozens of downstream regulations and judicial interpretations will its edits affect? Is it strictly monotone and smooth across real-world demographic and income distributions?**
  - This moves legal error-correction from years of post-enactment disputes and patchwork judicial interpretations to rigorous pre-enactment verification before a bill ever takes effect.
- **Planned: A Deterministic Normative Kernel Ending Legal AI Hallucinations**
  - Large language models read rapidly and write fluently, yet on exact tax computation, complex subrogated estate shares, bankruptcy waterfalls, and cumulative sentencing—where being off by a single cent or a single day is unacceptable—pure probabilistic generation carries inherent hallucination risk.
  - An open, transparent, theorem-prover-verified PRC legal foundation provides the **deterministic reasoning kernel** for next-generation trustworthy Legal AI: language models interpret real-world facts and retrieve context, while the formal kernel strictly enforces every statutory formula and logical boundary—empowering citizens, enterprises, and courts with accessible rule-of-law tools that are always grounded in statutory text and exact in arithmetic.

### Stage IV Rapid Prototypes & Parallel Paper Track

With AI-assisted parallel development, Stage IV prototypes and academic publications do not need to wait for full-code completion—they sprint **in parallel** with Stage II and III coverage:

- [x] **First pre-enactment stress test**. Compared the same votes and claim amounts under the enacted Enterprise Bankruptcy Law and Article 81 of the August 2026 second-reading draft. Also checked the premises of three other registered findings. The official draft, file hash, inputs and proofs are public. [Four-provision comparison and verification](https://github.com/lean-cn-law/lean-cn-law/pull/52)
- [ ] **Deterministic Legal AI Query Interface**: Ship a callable client/agent example (factual inputs → applicable statutory edition, exact computed output, open-texture disclaimers, and supporting Lean 4 theorem ID) enabling zero-hallucination verification.
- [ ] **Parallel Academic Paper Sprint (1–2 Week Cadence)**: Prepare our flagship research manuscript alongside domain expansion—combining representative positive conservation laws, logical/arithmetic counterexamples, and lessons from doctrinal false-positive reviews, all reproduced at a pinned semantic release tag; human maintainers select the target venue once the artifact and draft are complete.

---

## VI. Why Now Is the Best Moment to Join

Public infrastructure spanning an entire national legal system cannot be built alone. Today we have lit the first beacon, and every contribution from diverse disciplines helps shape the foundational DNA of this open platform:

- **Legal scholars, faculty, and students**: Turn your doctrinal insights and hard-case analyses into permanently open, independently reproducible formal proofs and high-impact legislative reform proposals.
- **Lawyers, judges, tax specialists, and HR practitioners**: The statutory reefs you encounter firsthand in litigation, arbitration, and annual tax filings are the single most valuable source of real-world leads.
- **Mathematicians, computer scientists, and formal-verification enthusiasts**: Help refine Chinese statutory parsers, Lean 4 domain-modeling patterns, and automated counterexample search tools at the frontier of computational law.
- **Every citizen who cares about fairness and the rule of law**: Simply nominating the next statute you care about, sharing an anonymized real-world calculation, or pasting a single prompt for your AI assistant to file a lead moves this public project forward.

See how easily you can get involved today: [Contributing & Lead Submission Guide](../../CONTRIBUTING_EN.md).
