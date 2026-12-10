<p><img src="site/assets/logo.svg" height="40" alt="LEAN-CHINA-LAW — 谕示裁定枢机"></p>

# Formal Verification and Legislative Analysis of PRC Law

[**Online Portal (EN)**](https://www.yykspace.com/lean-cn-law/en/) | [**About Lean (Primer)**](https://www.yykspace.com/lean-cn-law/en/docs/about-lean.html) | [**Phase-1 Public Report**](https://www.yykspace.com/lean-cn-law/en/public/phase-1.html) | [**Phase-1 Research Report**](https://www.yykspace.com/lean-cn-law/en/research/phase-1.html) | [**Phase-2 Research Report**](https://www.yykspace.com/lean-cn-law/en/research/phase-2.html) | [**Roadmap**](https://www.yykspace.com/lean-cn-law/en/docs/roadmap.html) | [**简体中文**](README.md)

[![CI](https://img.shields.io/github/actions/workflow/status/YinkaiYu/lean-cn-law/ci.yml?branch=main&label=CI)](https://github.com/YinkaiYu/lean-cn-law/actions/workflows/ci.yml)
[![Pages](https://img.shields.io/github/actions/workflow/status/YinkaiYu/lean-cn-law/pages.yml?branch=main&label=Pages)](https://www.yykspace.com/lean-cn-law/en/)
[![Lean 4.36.0](https://img.shields.io/badge/Lean-4.36.0-181830.svg)](lean-toolchain)
[![License: Apache 2.0](https://img.shields.io/badge/License-Apache_2.0-1854C0.svg)](LICENSE)

LEAN-CHINA-LAW is **China's first open-source initiative to formalize statutory law in Lean 4 with machine-checked verification**, progressively building executable logical and mathematical models across PRC statutes, administrative regulations, and judicial interpretations to uncover hidden arithmetic cliffs, textual blind spots, and unintended traps, and to test legislative amendments before they take effect.

Following the completed Phase-1 pilot (`v0.1`: 6 texts, 284 articles), Stage II is rapidly expanding across the Books of the *Civil Code*, the *Company Law*, the *Enterprise Bankruptcy Law*, the *Criminal Law* General Provisions, and 32 SPC labor and civil judicial interpretations. Cumulative repository coverage now stands at **43 official texts, 2,422 numbered articles plus 1 unnumbered reply, 594 live in-corpus cross-references plus 1 historical location, 66 `.lean` files, 418 public theorems, and 22 cataloged findings**—see [Project Status & Active Queue](docs/en/STATUS.md) for the live snapshot, the [Evolution Roadmap](docs/en/ROADMAP.md) for claimable milestones, and the [Phase-2 Research Report](https://www.yykspace.com/lean-cn-law/en/research/phase-2.html) for full module details.

---

## 1. What Is Lean & Legal Formalization—and Why Now?

- **What Lean 4 Is**: Lean 4 is an **interactive theorem prover** at the frontier of mathematics and verification—vividly demonstrated in late 2026 when mathematician Levent Alpöge and Claude produced a ~17-million-line Lean 4 formal proof of the **Riemann Hypothesis and Generalized Riemann Hypothesis** independently machine-verified within days, before pushing AI-assisted formalization toward the **abc conjecture** (with formal statements released ahead of full proof verification). Unlike conventional testing (which only checks samples) or standalone LLMs (which remain prone to hallucination), Lean's incorruptible kernel proves properties across **infinitely many inputs**—or pinpoints exact counterexamples hiding at a 1 RMB boundary.
- **Legal Formalization with Jurisprudential Restraint**: We translate rigid statutory mechanics (formulas, caps, tax schedules, succession tiers, cross-references) into unambiguous Lean types and functions, while explicitly flagging **open-textured clauses** (such as "serious circumstances" or "reasonable period") as human-discretion preserves—never usurping judicial equity.
- **Four-Layer Zero-Trust Architecture**: (1) **Verbatim Corpus & SHA-256 Anchoring** pinned to official PRC repositories; (2) **Normative Skeleton Proofs** verifying contiguous numbering and live internal cross-references (Phase-1 baseline: 284 articles / 90 refs; cumulative: 2,422 articles + 1 reply / 594 live in-corpus refs); (3) **Exact Arithmetic Semantics** banning floating-point math in favor of integer fen/months (`Nat`) and exact rationals (`Frac`), proving defects, positive invariants, and pre-enactment amendment patches; and (4) **Pure Lean 4.36.0 Axiom Audit** with zero Mathlib, zero `sorry`, and `#print axioms` across all 91 Phase-1 baseline and 418 cumulative public theorems.
- **Why Now (LLMs × Lean 4)**: Large language models finally break the centuries-old manual cost barrier of formalizing national codes, while Lean 4's kernel eliminates AI hallucination with mathematical certainty—unlocking **Legislative Pre-Flight Verification** and a **deterministic backbone for trustworthy Legal AI**. Read the full interactive guide: [**What Is Lean: Principles, Architecture & Vision**](https://www.yykspace.com/lean-cn-law/en/docs/about-lean.html).

---

## 2. What Can This Project Do? Exposing Hidden Logical Blind Spots

Conventional software only checks concrete numbers on sampled inputs. Encoding statutory rules in Lean 4 lets us audit the **logical structure of the law itself**: Do a provision's stated branches actually exhaust every case it purports to govern? Can two concurrent rules derive contradictory outcomes? And if lawmakers propose a one-sentence patch, does it close the gap across *all* possible inputs without disturbing settled cases?

**Consider a pure-logic example: two conflicting wills executed on the same day—which one is "the last will"?**

Under Article 1134 of the PRC *Civil Code*, a handwritten will only needs to state the **year, month, and day** (no hour or minute). Under Article 1142(3), when multiple valid wills conflict, "the last will shall prevail." Now suppose a testator leaves two formally valid handwritten wills bearing the **exact same date**—one leaving an apartment to the elder daughter, the other to the younger son—and no external evidence can establish which was written later. Under the statutory "later date" partial order, neither will is later than the other: **"the last will" has no unique maximum**. A naive program simply picks whichever document was read last, letting file order decide who inherits the house ([Official text in corpus](corpus/civil_code_succession.md)).

In Lean 4, we formally exhibit this structural blind spot and **universally prove** two properties for a candidate fallback rule (reverting only the conflicting portion to statutory succession when chronological order cannot be proved, without reviving abolished notarized-will supremacy):
- **Order-independence on ties**: For **any** two modeled valid wills with the same date and conflicting beneficiaries, swapping their input order always lands cleanly in the same statutory-succession fallback.
- **Zero collateral impact**: Whenever one will carries a strictly later date, the revised rule selects that will identically to the existing statute.

That is the essential difference between formal theorem proving and an ordinary numerical script: it lays bare structural edge cases across infinitely many inputs and stress-tests candidate amendments before enactment. Whether a given evidentiary gap calls for statutory amendment or judicial interpretation remains a question for legal scholars and lawmakers ([Lean counterexample & patch proofs](CnLaw/Semantics/Succession.lean#L782) · [Doctrinal review #27](https://github.com/YinkaiYu/lean-cn-law/issues/27)).

---

## 3. Reading Guide (From Foundations to Full Proofs)

- **Online Portal (Bilingual EN / ZH)**: [**https://www.yykspace.com/lean-cn-law/en/**](https://www.yykspace.com/lean-cn-law/en/)
- **Start Here (Zero-Prerequisite Primer)**: [What Is Lean: Principles, Architecture & Vision](https://www.yykspace.com/lean-cn-law/en/docs/about-lean.html)
- **Public Reports Series** (accessible, illustrated, example-driven essays for general readers):
  - [Phase-1 Public Report: *When Mathematical Proof Enters Statutory Law*](https://www.yykspace.com/lean-cn-law/en/public/phase-1.html)
- **Research Reports Series** (comprehensive formal audits, amendment drafts, policy trade-offs, and article-to-theorem mapping):
  - [Phase-1 Research Report: *Formal Verification and Legislative Proposals for Three Everyday PRC Statutes*](https://www.yykspace.com/lean-cn-law/en/research/phase-1.html) ([Whitepaper MD](docs/en/findings-for-public.md) | [Amendment Proposals MD](docs/en/amendment-proposals.md) | [Legal Mapping MD](docs/en/legal-mapping.md))
  - [Phase-2 Research Report (v0.2 In Progress): *Enterprise Bankruptcy Law, Company Law, Criminal Law General Provisions & Judicial Interpretations*](https://www.yykspace.com/lean-cn-law/en/research/phase-2.html) (covering the *Enterprise Bankruptcy Law*, 2023 *Company Law*, *Criminal Law* General Provisions, 6 labor JIs, 26 civil JIs, and the *Labor Contract Law* Art. 20 supplement)
- **Roadmap, Status & Governance**:
  - [Project Status & Active Queue](docs/en/STATUS.md) · [Project Decisions](docs/decisions.md)
  - [Evolution Roadmap](https://www.yykspace.com/lean-cn-law/en/docs/roadmap.html) ([Markdown](docs/en/ROADMAP.md))
  - [Multi-Round Independent Audit Log](https://www.yykspace.com/lean-cn-law/en/docs/audit-log.html) ([Markdown](docs/en/audit-log.md))
  - [Contributing Guide](https://www.yykspace.com/lean-cn-law/en/docs/contributing.html) ([Markdown](CONTRIBUTING_EN.md))

---

## 4. How to Contribute

Legal scholars, lawmakers, practitioners, and interested readers can contribute in two ways:

1. **Submit a Legal Lead or Doctrinal Review**: Open an issue using our [Legal Loophole Template](https://github.com/YinkaiYu/lean-cn-law/issues/new?template=legal-loophole.md), [Legal Review Template](https://github.com/YinkaiYu/lean-cn-law/issues/new?template=legal-review.md), or [New Statute Proposal Template](https://github.com/YinkaiYu/lean-cn-law/issues/new?template=new-statute.md).
2. **Contribute via an AI Assistant**: Copy and paste the prompt below to your AI assistant (e.g., Qwen Office / 千问办公, Workbuddy, Doubao, DeepSeek Harness, Claude Code, Codex, or Cursor)—if you already have a specific statute or idea in mind, just append it at the end:

```text
Please help me contribute to https://github.com/YinkaiYu/lean-cn-law. Clone the repository and read AGENTS.md, docs/en/STATUS.md, and docs/en/ROADMAP.md first. Avoid overlapping with work already under review, pick one high-value, concrete incremental contribution from the roadmap (such as formalizing a new statute, checking a provision's boundary logic, or reviewing an existing finding), confirm the choice with me briefly, then implement it following repository standards, pass all verification checks, and open a PR.
```

---

## 5. Related Open-Source Projects

- **[`lexifina/china-law`](https://github.com/lexifina/china-law)**: Preserves historical revisions of PRC statutes in Git, with its bug-detection directory still marked unrun.
- **[`lexifina/lean-us-law`](https://github.com/lexifina/lean-us-law)**: Formalizes U.S. federal statutory law in Lean 4.
- **[`laubeing-droid/legal-math-modeling`](https://github.com/laubeing-droid/legal-math-modeling)**: Focuses on abstract mathematical jurisprudence built on Mathlib alongside legal-practice AI tooling.
- **LEAN-CHINA-LAW (this project)**: Focuses on **lightweight pure Lean 4 (zero Mathlib) verbatim auditing of active PRC statutes, concrete defect and pre-enactment amendment proofs, and dual-track Public & Research Reports**, while remaining data-compatible with `china-law` for expansion across the full Civil Code, Company Law, Bankruptcy Law, and Criminal Law.

---

## 6. Frequently Asked Questions (Q&A)

**Q1: How can you formalize open-ended legal standards like "public order and good morals" or "serious circumstances"—and doesn't even an ordinary word become ambiguous in borderline cases?**

We neither try nor want a machine to decide what violates "public order and good morals." In Lean 4, indeterminate standards are modeled as **abstract external decision interfaces**: human judges make the case-by-case factual and normative call, while Lean verifies the rigid downstream consequences (such as invalidity, restitution, or interaction with other articles) once that determination is supplied.

We also take H. L. A. Hart's insight on **open texture** seriously: any everyday term can turn ambiguous in an unforeseen borderline case (like the classic dispute over whether a tomato counts as a vegetable for tariff purposes), so no static keyword list can ever be exhaustive. Our open-texture word list serves strictly as a **lower-bound indicator** of explicitly flexible clauses; in the Lean models themselves, real-world classification stays an external input, and the prover checks the logical and arithmetic reasoning that follows ([Open-texture discussion #20](https://github.com/YinkaiYu/lean-cn-law/issues/20)).

**Q2: Statutes are intentionally abstract and read alongside judicial interpretations and legislative intent—how do you guard against false positives caused by overly literal coding?**

That is a real and ongoing challenge. Statutory prose often omits obvious branches, and translating text too literally into Lean can produce overly pedantic warnings—for instance, legal readers rightly flagged that our initial encoding of *Civil Code* Article 1121's simultaneous-death presumption was too rigid, and we are actively revising it in [#19](https://github.com/YinkaiYu/lean-cn-law/issues/19).

Accordingly, this project is best understood as a **high-throughput statutory boundary scanner and reproducible proof engine**, not an automated oracle: it surfaces textual ambiguities, arithmetic cliffs, and cross-reference bugs at scale, while legal scholars and practitioners help distinguish genuine legislative defects from settled interpretive conventions.

**Q3: Can this project automatically decide cases or audit past court judgments?**

**No, and that is outside our scope.** Real adjudication involves evidence evaluation, fact-finding, equity, and judicial discretion that cannot and should not be reduced to mechanical code. This project focuses exclusively on the **statutory text itself**—checking internal logical consistency, branch completeness, arithmetic monotonicity, and citation validity to support scientific lawmaking, legal scholarship, and a deterministic rule layer for future Legal AI.

**Q4: Does this approach only work for civil-law systems like China, or can it apply to common-law systems too?**

Wherever there are **written statutes**, formal verification applies—only the relative scope differs. Legal reasoning splits into two distinct questions: **(1) Does this rule apply to the present case?** and **(2) If it applies, what conclusions follow?** In common-law jurisdictions, the first question depends heavily on precedent, but the second remains fully checkable by a theorem prover for detecting statutory contradictions and arithmetic bugs. Indeed, this repository was directly inspired by [`lexifina/lean-us-law`](https://github.com/lexifina/lean-us-law) for U.S. federal law.

**Q5: Can hierarchy conflicts among the Constitution, national laws, administrative regulations, and local legislation be formalized too?**

Yes—remarkably well. The normative hierarchy established by China's *Legislation Law* is mathematically a clean **finite partial order**, an ideal fit for Lean 4. Basic hierarchy checks already exist in our kernel, and full *Legislation Law* modeling across multi-tier statutory networks is a core pillar of Stage III.

**Q6: Can I contribute even if I don't know Lean (or don't have a legal background)?**

Absolutely. Legal and practitioner contributors are invaluable for doctrinal review, spotting false positives, and nominating high-impact statutes; engineers and mathematicians can build parsers, proofs, and automated counterexample search; and anyone can copy the AI-assistant prompt in Section 4 to turn a legal lead into a verified pull request.

---

## 7. Contributors, License & Disclaimer

This project is co-built equally by the open-source community. We sincerely thank every contributor to formal modeling, doctrinal review, issue reporting, and statutory curation (automatically synced in alphabetical order by GitHub username; see [GitHub Contributors](https://github.com/YinkaiYu/lean-cn-law/graphs/contributors) for the live graph):

<!-- contributors:start -->
<table>
  <tr>
    <td align="center" width="145">
      <a href="https://github.com/alan-yahya">
        <img src="https://avatars.githubusercontent.com/u/67372285?v=4&amp;s=96" width="64" height="64" alt="alan-yahya" /><br />
        <sub><b>@alan-yahya</b></sub>
      </a>
    </td>
    <td align="center" width="145">
      <a href="https://github.com/alexfanzong">
        <img src="https://avatars.githubusercontent.com/u/252719942?v=4&amp;s=96" width="64" height="64" alt="alexfanzong" /><br />
        <sub><b>@alexfanzong</b></sub>
      </a>
    </td>
    <td align="center" width="145">
      <a href="https://github.com/asecond001">
        <img src="https://avatars.githubusercontent.com/u/45568874?v=4&amp;s=96" width="64" height="64" alt="asecond001" /><br />
        <sub><b>@asecond001</b></sub>
      </a>
    </td>
    <td align="center" width="145">
      <a href="https://github.com/congwen-dotcom">
        <img src="https://avatars.githubusercontent.com/u/319395646?v=4&amp;s=96" width="64" height="64" alt="congwen-dotcom" /><br />
        <sub><b>@congwen-dotcom</b></sub>
      </a>
    </td>
    <td align="center" width="145">
      <a href="https://github.com/crazywoola">
        <img src="https://avatars.githubusercontent.com/u/100913391?v=4&amp;s=96" width="64" height="64" alt="crazywoola" /><br />
        <sub><b>@crazywoola</b></sub>
      </a>
    </td>
  </tr>
  <tr>
    <td align="center" width="145">
      <a href="https://github.com/LianghongMo">
        <img src="https://avatars.githubusercontent.com/u/119024240?v=4&amp;s=96" width="64" height="64" alt="LianghongMo" /><br />
        <sub><b>@LianghongMo</b></sub>
      </a>
    </td>
    <td align="center" width="145">
      <a href="https://github.com/maix00">
        <img src="https://avatars.githubusercontent.com/u/59402841?v=4&amp;s=96" width="64" height="64" alt="maix00" /><br />
        <sub><b>@maix00</b></sub>
      </a>
    </td>
    <td align="center" width="145">
      <a href="https://github.com/messyqokee">
        <img src="https://avatars.githubusercontent.com/u/59786486?v=4&amp;s=96" width="64" height="64" alt="messyqokee" /><br />
        <sub><b>@messyqokee</b></sub>
      </a>
    </td>
    <td align="center" width="145">
      <a href="https://github.com/picasso250">
        <img src="https://avatars.githubusercontent.com/u/1884104?v=4&amp;s=96" width="64" height="64" alt="picasso250" /><br />
        <sub><b>@picasso250</b></sub>
      </a>
    </td>
    <td align="center" width="145">
      <a href="https://github.com/scruple2026">
        <img src="https://avatars.githubusercontent.com/u/281195729?v=4&amp;s=96" width="64" height="64" alt="scruple2026" /><br />
        <sub><b>@scruple2026</b></sub>
      </a>
    </td>
  </tr>
  <tr>
    <td align="center" width="145">
      <a href="https://github.com/taohuang1998th-droid">
        <img src="https://avatars.githubusercontent.com/u/269095561?v=4&amp;s=96" width="64" height="64" alt="taohuang1998th-droid" /><br />
        <sub><b>@taohuang1998th-droid</b></sub>
      </a>
    </td>
    <td align="center" width="145">
      <a href="https://github.com/weartem13">
        <img src="https://avatars.githubusercontent.com/u/146886523?v=4&amp;s=96" width="64" height="64" alt="weartem13" /><br />
        <sub><b>@weartem13</b></sub>
      </a>
    </td>
    <td align="center" width="145">
      <a href="https://github.com/WenjieChenfromChina">
        <img src="https://avatars.githubusercontent.com/u/159882841?v=4&amp;s=96" width="64" height="64" alt="WenjieChenfromChina" /><br />
        <sub><b>@WenjieChenfromChina</b></sub>
      </a>
    </td>
    <td align="center" width="145">
      <a href="https://github.com/YinkaiYu">
        <img src="https://avatars.githubusercontent.com/u/104674783?v=4&amp;s=96" width="64" height="64" alt="YinkaiYu" /><br />
        <sub><b>@YinkaiYu</b></sub>
      </a>
    </td>
    <td align="center" width="145">
      <a href="https://github.com/Zhen1999">
        <img src="https://avatars.githubusercontent.com/u/64884652?v=4&amp;s=96" width="64" height="64" alt="Zhen1999" /><br />
        <sub><b>@Zhen1999</b></sub>
      </a>
    </td>
  </tr>
</table>
<!-- contributors:end -->

- **License**: Code, formalizations, and documentation are licensed under **Apache License 2.0** ([`LICENSE`](LICENSE)). Verbatim PRC statutory and judicial texts in `corpus/` are public-domain state-organ documents under Article 5(1) of the PRC Copyright Law ([`NOTICE`](NOTICE)).
- **Disclaimer**: This repository is strictly for legislative research, legal scholarship, and educational purposes; it does not constitute formal legal, tax, or HR advice for any specific case.

## 8. Star History

[![GitHub stars over time](https://api.star-history.com/svg?repos=YinkaiYu/lean-cn-law&type=Date)](https://www.star-history.com/#YinkaiYu/lean-cn-law&Date)
