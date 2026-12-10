<p><img src="site/assets/logo.svg" height="40" alt="LEAN-CHINA-LAW — 谕示裁定枢机"></p>

# Formal Verification and Legislative Analysis of PRC Law

[**Online Portal (EN)**](https://www.yykspace.com/lean-cn-law/en/) | [**About Lean (Primer)**](https://www.yykspace.com/lean-cn-law/en/docs/about-lean.html) | [**Phase-1 Public Report**](https://www.yykspace.com/lean-cn-law/en/public/phase-1.html) | [**Phase-1 Research Report**](https://www.yykspace.com/lean-cn-law/en/research/phase-1.html) | [**Phase-2 Research Report**](https://www.yykspace.com/lean-cn-law/en/research/phase-2.html) | [**Roadmap**](https://www.yykspace.com/lean-cn-law/en/docs/roadmap.html) | [**简体中文**](README.md)

[![CI](https://img.shields.io/github/actions/workflow/status/YinkaiYu/lean-cn-law/ci.yml?branch=main&label=CI)](https://github.com/YinkaiYu/lean-cn-law/actions/workflows/ci.yml)
[![Pages](https://img.shields.io/github/actions/workflow/status/YinkaiYu/lean-cn-law/pages.yml?branch=main&label=Pages)](https://www.yykspace.com/lean-cn-law/en/)
[![Lean 4.36.0](https://img.shields.io/badge/Lean-4.36.0-181830.svg)](lean-toolchain)
[![License: Apache 2.0](https://img.shields.io/badge/License-Apache_2.0-1854C0.svg)](LICENSE)

We model amounts, deadlines, priorities and references in Chinese written law in Lean 4. Our aim is to cover the full body of PRC written law, help legislators test draft amendments, and let readers trace a worked example to a provision, a text edition and a proof.

## Frequently asked questions

**What can the checker actually answer?**

Suppose 60 of 90 owners take part in electing an owners’ committee, representing 6,000 of 9,000 square metres of exclusive floor area. Both participation thresholds are met exactly. If 30 owners representing 3,100 square metres vote in favour, approval exceeds half the participating area but reaches only half the participating headcount. The approval threshold for this matter is missed. Both steps can be checked separately. [Civil Code Article 278(1)(3) and (2)](corpus/civil_code_property.md) · [Lean model](CnLaw/Semantics/OwnersVoting.lean)

**How do you handle open-ended terms such as public order and good morals?**

Keyword scanning flags some explicit grants of discretion. Even ordinary words can become contested in a new case. Model authors identify the disputed classification as an input and check the consequences under each assumption. See the [open-texture discussion](https://github.com/YinkaiYu/lean-cn-law/issues/20).

**Who checks the translation from law into code?**

Lean checks what follows from the premises in the model. People compare those premises with the official text and applicable interpretations. A reader reviewing the succession model noticed that a function for presumed order of death ignored the other person, changing how its apparent deadlock should be understood. Follow the [review and example](https://github.com/YinkaiYu/lean-cn-law/issues/19) back to the code.

**Does a boundary case justify an amendment? Can you check a judgment?**

A counterexample establishes an outcome under stated assumptions. Legal review distinguishes a drafting defect, a question left for interpretation and an intentional policy threshold. Published judgments can reveal a missing condition or a competing interpretation. Evidence, procedure and the exercise of discretion require separate assessment. Start with the [illustrated pilot report](https://www.yykspace.com/lean-cn-law/en/public/phase-1.html) and consult the [review record](docs/en/audit-log.md).

**How does this relate to Lexifina and to common-law systems?**

[lexifina/lean-us-law](https://github.com/lexifina/lean-us-law) inspired this project. Written rules in either system can be tested under explicit premises. Each jurisdiction needs its own account of legal authority, provision structure and applicability. Our [findings schema](results/SCHEMA.md) shares several fields with Lexifina and adds Chinese citations, bilingual explanations and a legal classification.

**Can I contribute without knowing Lean?**

Bring an official provision with its edition, a worked example with competing outcomes, or a judicial interpretation that addresses a finding. Developers can claim one acceptance criterion in the linked issue and submit a focused PR. See [Contributing](CONTRIBUTING_EN.md).

## Find the right document

| Question | Starting point |
|---|---|
| Which principles govern the project? | [Repository principles](AGENTS.md) |
| What can I take on and how will it be accepted? | [Roadmap](docs/en/ROADMAP.md) · [Open issues](https://github.com/YinkaiYu/lean-cn-law/issues) · [Pull requests](https://github.com/YinkaiYu/lean-cn-law/pulls) |
| How do I build, verify, review or raise a decision? | [Developer guide](docs/en/developer-guide.md) · [Maintainer playbook](docs/en/maintainer-playbook.md) |
| Which results can I reproduce? | [Current report](https://www.yykspace.com/lean-cn-law/en/research/phase-2.html) · [Provision mapping](docs/en/legal-mapping.md) · [Findings data](results/) · [Pilot archive](https://www.yykspace.com/lean-cn-law/en/research/phase-1.html) |

## Contributors and license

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

## Star History

[![GitHub stars over time](https://api.star-history.com/svg?repos=YinkaiYu/lean-cn-law&type=Date)](https://www.star-history.com/#YinkaiYu/lean-cn-law&Date)
