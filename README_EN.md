<p><img src="site/assets/logo.svg" height="40" alt="LEAN-CHINA-LAW — 谕示裁定枢机"></p>

# Formal Verification and Legislative Analysis of PRC Law

[**Online Portal (EN)**](https://www.yykspace.com/lean-cn-law/en/) | [**About Lean (Primer)**](https://www.yykspace.com/lean-cn-law/en/docs/about-lean.html) | [**Phase-1 Public Report**](https://www.yykspace.com/lean-cn-law/en/public/phase-1.html) | [**Phase-1 Research Report**](https://www.yykspace.com/lean-cn-law/en/research/phase-1.html) | [**Phase-2 Research Report**](https://www.yykspace.com/lean-cn-law/en/research/phase-2.html) | [**Roadmap**](https://www.yykspace.com/lean-cn-law/en/docs/roadmap.html) | [**简体中文**](README.md)

[![CI](https://img.shields.io/github/actions/workflow/status/YinkaiYu/lean-cn-law/ci.yml?branch=main&label=CI)](https://github.com/YinkaiYu/lean-cn-law/actions/workflows/ci.yml)
[![Pages](https://img.shields.io/github/actions/workflow/status/YinkaiYu/lean-cn-law/pages.yml?branch=main&label=Pages)](https://www.yykspace.com/lean-cn-law/en/)
[![Lean 4.36.0](https://img.shields.io/badge/Lean-4.36.0-181830.svg)](lean-toolchain)
[![License: Apache 2.0](https://img.shields.io/badge/License-Apache_2.0-1854C0.svg)](LICENSE)

LEAN-CHINA-LAW is **China's first open-source initiative to formalize statutory law in Lean 4 with machine-checked verification**, progressively building executable logical and mathematical models across PRC statutes, administrative regulations, and judicial interpretations to uncover hidden arithmetic cliffs, textual blind spots, and unintended traps, and to test legislative amendments before they take effect.

The Phase-1 pilot (`v0.1`) covers **6 official texts (284 articles)**: the *Labor Contract Law*, the *Individual Income Tax Law*, and *Book VI (Succession) of the Civil Code*, together with their implementing regulations and judicial interpretation. See the [Evolution Roadmap](https://www.yykspace.com/lean-cn-law/en/docs/roadmap.html) ([Markdown](docs/en/ROADMAP.md)) for the full-system expansion plan.

Stage II (`v0.2`, in progress) has merged the *Enterprise Bankruptcy Law* (136 articles), [six judicial interpretations on labor and public-institution disputes](docs/en/labor-judicial-interpretations.md), [twenty-six *Civil Code* and related civil judicial interpretations](docs/en/civil-judicial-interpretations.md), the *Labor Contract Law* Art. 20 probationary wage-floor supplement, the 2023 revised *Company Law* (266 articles), Part I (General Provisions) of the 2023 amended *Criminal Law* (103 official article numbers including inserted Articles 17-1 and 37-1) with Article 69 combined-punishment range proofs, dated reference windows for explicit partial-repeal clauses, and [Book III (Contracts) of the Civil Code](corpus/civil_code_contracts.md) (526 articles), with proofs of the earnest-money rules in Articles 586–588 and ordinary payment allocation in Articles 560–561, and [Book II (Real Rights)](corpus/civil_code_property.md) (258 articles), with proofs of the voting thresholds in Article 278. Cumulative repository coverage now stands at **43 official texts, 2,422 numbered articles plus 1 unnumbered reply, 594 live in-corpus cross-references plus 1 historical location, 66 `.lean` files, 418 public theorems, and 22 cataloged findings** (see the [Phase-2 Research Report](https://www.yykspace.com/lean-cn-law/en/research/phase-2.html)).

---

## 1. What Is Lean & Legal Formalization—and Why Now?

- **What Lean 4 Is**: Lean 4 is an **interactive theorem prover** at the frontier of mathematics and verification—vividly demonstrated in late 2026 when mathematician Levent Alpöge and Claude produced a ~17-million-line Lean 4 formal proof of the **Riemann Hypothesis and Generalized Riemann Hypothesis** independently machine-verified within days, before pushing AI-assisted formalization toward the **abc conjecture** (with formal statements released ahead of full proof verification). Unlike conventional testing (which only checks samples) or standalone LLMs (which remain prone to hallucination), Lean's incorruptible kernel proves properties across **infinitely many inputs**—or pinpoints exact counterexamples hiding at a 1 RMB boundary.
- **Legal Formalization with Jurisprudential Restraint**: We translate rigid statutory mechanics (formulas, caps, tax schedules, succession tiers, cross-references) into unambiguous Lean types and functions, while explicitly flagging **open-textured clauses** (such as "serious circumstances" or "reasonable period") as human-discretion preserves—never usurping judicial equity.
- **Four-Layer Zero-Trust Architecture**: (1) **Verbatim Corpus & SHA-256 Anchoring** pinned to official PRC repositories; (2) **Normative Skeleton Proofs** verifying contiguous numbering and live internal cross-references (Phase-1 baseline: 284 articles / 90 refs; cumulative: 2,422 articles + 1 reply / 594 live in-corpus refs); (3) **Exact Arithmetic Semantics** banning floating-point math in favor of integer fen/months (`Nat`) and exact rationals (`Frac`), proving defects, positive invariants, and pre-enactment amendment patches; and (4) **Pure Lean 4.36.0 Axiom Audit** with zero Mathlib, zero `sorry`, and `#print axioms` across all 91 Phase-1 baseline and 418 cumulative public theorems.
- **Why Now (LLMs × Lean 4)**: Large language models finally break the centuries-old manual cost barrier of formalizing national codes, while Lean 4's kernel eliminates AI hallucination with mathematical certainty—unlocking **Legislative Pre-Flight Verification** and a **deterministic backbone for trustworthy Legal AI**. Read the full interactive guide: [**What Is Lean: Principles, Architecture & Vision**](https://www.yykspace.com/lean-cn-law/en/docs/about-lean.html).

---

## 2. What can this project do?

We turn a provision into a precise question. Do its conditions cover every case it is meant to cover? Can two applicable rules give conflicting answers? If we propose a revision, does it resolve the conflict while preserving the cases the original rule settled? A counterexample exposes a missing premise. A proof can then establish what follows for every input satisfying the stated conditions.

**Take two conflicting wills. Which one is the last?** Article 1142(3) of the PRC Civil Code, effective 1 January 2021, gives priority to the last will where several wills conflict. Suppose two otherwise valid handwritten wills leave the same house to different children. Both record the same day, and no further evidence establishes their order. Comparing the dates in either direction gives the same answer: neither date is later. Choosing whichever document happens to be read last would let the order of the files decide who inherits. [Official text, Articles 1134 and 1142](https://www.samr.gov.cn/zw/zfxxgk/fdzdgknr/bgt/art/2023/art_60fb3863b7364b759123a42d1df568ca.html)

The repository checks this counterexample and tests a proposed fallback to statutory succession for the disputed part. Lean proves that **for any two modeled wills with the same date and different beneficiaries**, exchanging their input order still selects that fallback. It also proves that when the first input has the strictly later date, the rule selects that will. These properties explain what the proposal would accomplish. Whether the evidentiary difficulty calls for a change in the law is a question for legal review. [Lean counterexample and proofs](CnLaw/Semantics/Succession.lean#L782) · [Legal review](https://github.com/YinkaiYu/lean-cn-law/issues/27)

---

## 3. Reading Guide (From Foundations to Full Proofs)

- **Online Portal (Bilingual EN / ZH)**: [**https://www.yykspace.com/lean-cn-law/en/**](https://www.yykspace.com/lean-cn-law/en/)
- **Start Here (Zero-Prerequisite Primer)**: [What Is Lean: Principles, Architecture & Vision](https://www.yykspace.com/lean-cn-law/en/docs/about-lean.html)
- **Public Reports Series** (accessible, illustrated, example-driven essays for general readers):
  - [Phase-1 Public Report: *When Mathematical Proof Enters Statutory Law*](https://www.yykspace.com/lean-cn-law/en/public/phase-1.html)
- **Research Reports Series** (comprehensive formal audits, amendment drafts, policy trade-offs, and article-to-theorem mapping):
  - [Phase-1 Research Report: *Formal Verification and Legislative Proposals for Three Everyday PRC Statutes*](https://www.yykspace.com/lean-cn-law/en/research/phase-1.html) ([Whitepaper MD](docs/en/findings-for-public.md) | [Amendment Proposals MD](docs/en/amendment-proposals.md) | [Legal Mapping MD](docs/en/legal-mapping.md))
  - [Phase-2 Research Report (v0.2 In Progress): *Enterprise Bankruptcy Law, Company Law, Criminal Law General Provisions & Judicial Interpretations*](https://www.yykspace.com/lean-cn-law/en/research/phase-2.html) (covering the *Enterprise Bankruptcy Law*, 2023 *Company Law*, *Criminal Law* General Provisions, 6 labor JIs, 26 civil JIs, and the *Labor Contract Law* Art. 20 supplement)
- **Roadmap, Audit Archive & Contributing**:
  - [Project status](docs/en/STATUS.md)
  - [Evolution Roadmap](https://www.yykspace.com/lean-cn-law/en/docs/roadmap.html) ([Markdown](docs/en/ROADMAP.md))
  - [Multi-Round Independent Audit Log](https://www.yykspace.com/lean-cn-law/en/docs/audit-log.html) ([Markdown](docs/en/audit-log.md))
  - [Contributing Guide](https://www.yykspace.com/lean-cn-law/en/docs/contributing.html) ([Markdown](CONTRIBUTING_EN.md))

---

## 4. How to Contribute

Legal scholars, lawmakers, practitioners, and interested readers can contribute in two ways:

1. **Submit a Legal Lead or Doctrinal Review**: Open an issue using our [Legal Loophole Template](https://github.com/YinkaiYu/lean-cn-law/issues/new?template=legal-loophole.md), [Legal Review Template](https://github.com/YinkaiYu/lean-cn-law/issues/new?template=legal-review.md), or [New Statute Proposal Template](https://github.com/YinkaiYu/lean-cn-law/issues/new?template=new-statute.md).
2. **Contribute via an AI Assistant**: Replace the bracketed note below and send it to your AI assistant (e.g., Qwen Office / 千问办公, Workbuddy, Doubao, DeepSeek Harness, Claude Code, Cursor):

```text
Please help me contribute to https://github.com/YinkaiYu/lean-cn-law: [describe the PRC statute, loophole example, or review fix]. Please clone the repository, read its AGENTS.md first, follow its workflow and checks, and prepare a PR.
```

---

## 5. Related Open-Source Projects

- **[`lexifina/china-law`](https://github.com/lexifina/china-law)**: Preserves historical revisions of PRC statutes in Git, with its bug-detection directory still marked unrun.
- **[`lexifina/lean-us-law`](https://github.com/lexifina/lean-us-law)**: Formalizes U.S. federal statutory law in Lean 4.
- **[`laubeing-droid/legal-math-modeling`](https://github.com/laubeing-droid/legal-math-modeling)**: Focuses on abstract mathematical jurisprudence built on Mathlib alongside legal-practice AI tooling.
- **LEAN-CHINA-LAW (this project)**: Focuses on **lightweight pure Lean 4 (zero Mathlib) verbatim auditing of active PRC statutes, concrete defect and pre-enactment amendment proofs, and dual-track Public & Research Reports**, while remaining data-compatible with `china-law` for expansion across the full Civil Code, Company Law, Bankruptcy Law, and Criminal Law.

---

## 6. Frequently asked questions

**How would you formalize a term like “public order and good morals”? Could even an ordinary word become ambiguous in a new case?**

Our word list flags explicit phrases, including “reasonable” and “serious circumstances.” A familiar word can still become difficult in a new case. My current thinking is to leave the classification of the facts as an input, then check the reasoning and arithmetic once someone has made that determination. [Discussion](https://github.com/YinkaiYu/lean-cn-law/issues/20)

**What if the problem lies in our translation into Lean?**

A reader asked us to look again at the presumption of who died first under Civil Code Article 1121. I checked the code and found that we had encoded it too rigidly. The tool can bring up many boundary cases in wording or arithmetic. Whether they actually matter for legislative revision is where we really need legal scholars and practitioners to help us review them. [Succession review](https://github.com/YinkaiYu/lean-cn-law/issues/19)

**Could you run past judgments through it?**

For now we’re starting with the statutory text and asking whether its rules are internally consistent. A judgment involves evidence, fact-finding and discretion. I’m still thinking about how best to use interpretations and actual cases to check whether we read a provision correctly.

**Would this also work in a common-law system?**

My understanding is that wherever there are written rules, you can formalize them. Two questions come up: does this rule apply to this case, and if it does, what follows? Precedent matters to the first. The second is something a machine can check. The US project was our starting point. [lexifina/lean-us-law](https://github.com/lexifina/lean-us-law)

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
