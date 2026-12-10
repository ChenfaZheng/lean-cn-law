<p><img src="site/assets/logo.svg" height="40" alt="LEAN-CHINA-LAW 谕示裁定枢机"></p>

# 中国法律体系形式化建模与立法验证

[**在线阅读门户**](https://www.yykspace.com/lean-cn-law/) | [**认识 Lean（原理导读）**](https://www.yykspace.com/lean-cn-law/docs/about-lean.html) | [**第一期公众报告**](https://www.yykspace.com/lean-cn-law/public/phase-1.html) | [**第一期研究报告**](https://www.yykspace.com/lean-cn-law/research/phase-1.html) | [**第二期研究报告**](https://www.yykspace.com/lean-cn-law/research/phase-2.html) | [**演进路线图**](https://www.yykspace.com/lean-cn-law/docs/roadmap.html) | [**English**](README_EN.md)

[![CI](https://img.shields.io/github/actions/workflow/status/YinkaiYu/lean-cn-law/ci.yml?branch=main&label=CI)](https://github.com/YinkaiYu/lean-cn-law/actions/workflows/ci.yml)
[![Pages](https://img.shields.io/github/actions/workflow/status/YinkaiYu/lean-cn-law/pages.yml?branch=main&label=Pages)](https://www.yykspace.com/lean-cn-law/)
[![Lean 4.36.0](https://img.shields.io/badge/Lean-4.36.0-181830.svg)](lean-toolchain)
[![License: Apache 2.0](https://img.shields.io/badge/License-Apache_2.0-1854C0.svg)](LICENSE)

LEAN-CHINA-LAW 是**中国首个面向成文法体系的开源 Lean 4 形式化与机器验证项目**，旨在逐步为现行法律、行政法规与司法解释建立可机检的逻辑与数学模型，在法律适用与修订前发现隐蔽的计算断崖、条文盲区与逻辑冲突，并检验修法草案的完备性。

目前已完成第一期试点（v0.1），覆盖《劳动合同法》《个人所得税法》《中华人民共和国民法典（继承编）》及配套行政法规、司法解释共 **6 部权威文本、284 条**；长期全法典扩展路线见 [`docs/ROADMAP.md`](docs/ROADMAP.md)。

第二阶段（v0.2 进行中）已陆续合入现行《企业破产法》（136 条）、[劳动与人事争议相关六份司法解释](docs/labor-judicial-interpretations.md)、[26 件民法典配套及相关司法解释](docs/civil-judicial-interpretations.md)、《劳动合同法》第20条试用期工资底线增补、2023 修订《公司法》（266 条）、2023 修正本《刑法》第一编总则（103 个官方条号含增设的第 17 条之一与第 37 条之一）与第 69 条数罪并罚区间核验、部分废止条款按日期引用时间窗核验，以及[《民法典》合同编](corpus/civil_code_contracts.md)（526 条）、第 586—588 条定金规则及第 560—561 条普通还款抵充核验，以及[物权编](corpus/civil_code_property.md)（258 条）和第278条业主共同决定表决门槛核验；全库现累计覆盖 **43 部官方规范文本、2,422 条编号条文 + 1 份无条号批复、594 处体内有效互引 + 1 处历史废止定位、66 个 `.lean` 文件、418 条公开定理与 22 项登记发现**（详见[第二期研究报告](https://www.yykspace.com/lean-cn-law/research/phase-2.html)）。

---

## 一、什么是 Lean 与法律形式化？为什么这件事至关重要？

- **什么是 Lean 4**：Lean 4 是数学与计算机科学前沿的**交互式定理证明器**（2026 年底，数学家 Levent Alpöge 与 Claude 基于 Lean 4 给出了约 1,700 万行、数日内即获社区机器验真的**黎曼猜想与广义黎曼猜想**完整形式化证明，并进一步推进 **abc 猜想**等数论难题的形式化）。普通软件测试只能检查抽样样例，大语言模型则存在概率幻觉；而 Lean 内核能从底层公理出发，一次性证明一条规则对**无穷多种输入永远成立**，或将藏在极窄临界缝隙（如“月薪多 1 元”）中的反例精准逼出。
- **什么是法律形式化与边界克制**：将官方成文法中的刚性算式、门槛、顺位与引用关系转译为精确的类型与函数，同时恪守法学“开放纹理（Open Texture）”边界——凡“情节严重”“合理期限”等需要法官衡平裁量的条文，显式标记为保留区，绝不让机器越界替代人工裁量。
- **LEAN-CHINA-LAW 的四层零信任架构**：① **权威语料防篡改层**（逐字收录国家法律法规数据库等官方原文 + SHA-256 指纹锁定）→ ② **规范骨架层**（内核证明全库编号连续与体内交叉引用全部有效：第一期基线 284 条 / 90 处互引，全库累计已达 2,422 条 + 1 份批复 / 594 处体内有效互引）→ ③ **精确算术语义层**（禁用浮点数，纯整数“分”/“月”与精确分数 `Frac` 建模，同时证明漏洞反例、正面守恒律与修法草案补丁）→ ④ **零依赖公理审计层**（纯 Lean 4.36.0、零 Mathlib、零 `sorry`/自定义公理，第一期 91 条基线及全库 418 条公开定理全部通过 `#print axioms` 审计）。
- **为什么是今天（大模型 × Lean 4 的历史窗口）**：大语言模型打破了过去三百年手工形式化法典的人力瓶颈，Lean 4 内核则以 100% 确定性消灭大模型幻觉。两者结合，首次让“为中国成文法体系建立立法事前风洞与可信法律 AI 确定性底座”成为可落地的开源基础设施。完整原理与三组交互演示详见 [**《认识 Lean：原理、架构与前景》**](https://www.yykspace.com/lean-cn-law/docs/about-lean.html)。

---

## 二、这个项目能做什么？怎样帮助我们发现和检验立法问题？

把一条法律规则写进 Lean，就可以追问：条文列出的条件能覆盖它要处理的情形吗？两条同时适用的规则会推出冲突的结论吗？如果改一句话，原先有争议的情形能得到明确结果吗，原先已经明确的情形又会不会受影响？我们用反例找出问题出现的条件，再用证明检验修改方案。

**举个例子：两份遗嘱内容抵触，哪一份算“最后的遗嘱”？** 2021 年 1 月 1 日起施行的《民法典》第 1142 条第 3 款规定，数份遗嘱内容相抵触时，以最后的遗嘱为准。假设两份自书遗嘱都符合形式要求，一份把同一套房留给大女儿，另一份留给二儿子。两份都写了同一天的年月日，其他证据也无法确定先后。只比较落款日期，甲不晚于乙，乙也不晚于甲。如果程序直接取最后读入的那份，只要交换文件顺序，房子就会判给另一个人。[《民法典》第 1134 条、第 1142 条](https://www.samr.gov.cn/zw/zfxxgk/fdzdgknr/bgt/art/2023/art_60fb3863b7364b759123a42d1df568ca.html)

仓库用 Lean 核验了这个反例，还检验了一种供讨论的补充方案：先后确实无法查明时，将抵触部分转入法定继承。Lean 证明了两件事：**对模型中任意两份同日、受益人不同的遗嘱**，交换输入顺序都会进入同一个兜底分支；把日期较晚的遗嘱作为第一份输入时，方案仍选中这份遗嘱。读者由此可以看清现行规则要用到什么证据，也能检验补充方案究竟改变了哪些情形。这个举证难题是否值得修法，仍需法学复核。[Lean 反例与证明](CnLaw/Semantics/Succession.lean#L782) · [法学复核讨论](https://github.com/YinkaiYu/lean-cn-law/issues/27)

---

## 三、从入门到深入：在线阅读导览

- **在线阅读门户**：[**https://www.yykspace.com/lean-cn-law/**](https://www.yykspace.com/lean-cn-law/)（支持中英双语切换及电脑、手机端阅读）
- **零基础入门**：[认识 Lean：什么是 Lean、法律形式化原理与系统架构](https://www.yykspace.com/lean-cn-law/docs/about-lean.html)
- **公众报告系列**（面向广泛读者，通俗直观、图文并茂、多举生活算例）：
  - [第一期公众报告：《当数学证明走进成文法：三部民生法律的边界检视》](https://www.yykspace.com/lean-cn-law/public/phase-1.html)
- **研究报告系列**（面向法学、立法与司法实务界，完整呈现形式化验证、修法建议草案对照与法条声明映射）：
  - [第一期研究报告：《劳动合同法、个人所得税法与民法典继承编的形式化验证与立法建议》](https://www.yykspace.com/lean-cn-law/research/phase-1.html)（含[白皮书原稿](docs/findings-for-public.md)、[修法草案对照表](docs/amendment-proposals.md)、[法条映射索引](docs/legal-mapping.md)）
  - [第二期研究报告（v0.2 进行中）：《企业破产法、公司法、刑法总则与司法解释形式化验证》](https://www.yykspace.com/lean-cn-law/research/phase-2.html)（涵盖现行《企业破产法》、2023 修订《公司法》、《刑法》总则、6 份劳动司法解释、26 件民事司法解释与《劳动合同法》第20条增补）
- **演进规划与复核档案**：
  - [项目现状与在审工作](docs/STATUS.md)
  - [演进路线图](https://www.yykspace.com/lean-cn-law/docs/roadmap.html)（[Markdown 原稿](docs/ROADMAP.md)）
  - [多轮独立复核与收敛记录](https://www.yykspace.com/lean-cn-law/docs/audit-log.html)（[Markdown 原稿](docs/audit-log.md)）
  - [参与共建与线索提交指南](https://www.yykspace.com/lean-cn-law/docs/contributing.html)（[Markdown 原稿](CONTRIBUTING.md)）

---

## 四、参与共建

欢迎法学研究者、立法工作者、实务律师、财税与人力从业者，以及关注法律细节的读者通过以下方式参与：

### 方式一：提交线索与法学复核意见
- **发现法条漏洞或算例冲突**：使用[「法律漏洞线索模板」](https://github.com/YinkaiYu/lean-cn-law/issues/new?template=legal-loophole.md)，写下涉及的法条、具体数字例子与修改建议即可（如涉及真实案件，请先匿名脱敏）。
- **对现有结论做“法学把关”**：如果某个问题已有最新司法解释回应，或属于立法有意留白，欢迎通过[「法条忠实性复核模板」](https://github.com/YinkaiYu/lean-cn-law/issues/new?template=legal-review.md)指正。
- **推荐下一部纳入核验的法律**：通过[「新增法规提名模板」](https://github.com/YinkaiYu/lean-cn-law/issues/new?template=new-statute.md)提名下一批法规。

### 方式二：借助 AI 助手参与补充
把下方括号里的内容换成您的想法，直接发给您的 AI 助手（如千问办公、Workbuddy、豆包、DeepSeek Harness、Claude Code 等）即可：

```text
请帮我向开源项目 https://github.com/YinkaiYu/lean-cn-law 贡献以下内容：【填写想补充的法律法规、漏洞线索或修改意见】。请先拉取仓库并阅读其中的 AGENTS.md，按规范完成修改、核验并帮我提交贡献（PR）。
```

---

## 五、与其他开源项目的关系

- **[`lexifina/china-law`](https://github.com/lexifina/china-law)**：高质量保存了中国法律法规的历史修订版本，但其漏洞检测目录至今标注“尚未运行”。
- **[`lexifina/lean-us-law`](https://github.com/lexifina/lean-us-law)**：聚焦美国联邦法律体系的 Lean 4 形式化与漏洞分析。
- **[`laubeing-droid/legal-math-modeling`](https://github.com/laubeing-droid/legal-math-modeling)**：侧重基于 Mathlib 的抽象法理数学理论与律师办案 AI 工具栈。
- **本项目（LEAN-CHINA-LAW）**：聚焦**轻量纯 Lean 4（零 Mathlib）的现行中国成文法逐字原文核验、具体漏洞证明、修法草案事前验证与面向公众和立法界的双轨报告**，并在底层数据格式上兼容 `china-law` 生态，便于向《民法典》全编、《公司法》《破产法》《刑法》持续扩展。

---

## 六、常见问题

**问：怎样处理“公序良俗”这样的概念？普通词在新案件里也可能有歧义吗？**

答：项目目前用词表把“公序良俗”“情节严重”“合理”这些显性的用语标出来。日常概念在新案子里也可能变得模糊。我的想法是，现实中到底算不算这一类，留作外部输入；等人给出认定之后，机器来验证后面的推演和计算。[关于开放纹理的讨论](https://github.com/YinkaiYu/lean-cn-law/issues/20)

**问：怎么解决法律描述和形式化代码之间的差距？比如继承里“谁先死亡”，会不会是编码出了问题？**

答：有读者指出《民法典》第 1121 条的例子，我也回去检查了代码，确实是我们把“推定先死亡”编码得太严了。我目前对这个项目的理解是，它可以批量找出很多条文表述或算式上的边界问题，但是否真的对修法有参考价值，非常需要法学专业人士来做筛选和审查。[同时死亡推定的复核](https://github.com/YinkaiYu/lean-cn-law/issues/19)

**问：能用这个项目检验过去的判决吗？**

答：我们只是先从法条文本的角度来分析有没有刚性的逻辑不自洽。真正的判决涉及证据、事实认定，还有很多需要法官裁量的地方。至于怎么结合司法解释和实务案例，来检查我们对条文的理解对不对，我还没有完全想清楚。

**问：普通法系的成文法也可以这样验证吗？**

答：我的理解是，只要是成文法，就可以做形式化，只不过起到的作用大小不同。这里有两个问题：这条规则适用于这个案子吗？如果适用，能推出什么结论？前者很依赖过往判例，后者仍然可以做机器验证。我们这个项目一开始就参考了美国的这个项目。[lexifina/lean-us-law](https://github.com/lexifina/lean-us-law)

---

## 七、贡献者、版权协议与免责声明

本项目由开源社区平等共建，衷心感谢每一位参与形式化建模、法学复核、问题反馈与法规清单核对的贡献者（以下按 GitHub 用户名顺序自动同步，完整动态名单见 [GitHub Contributors](https://github.com/YinkaiYu/lean-cn-law/graphs/contributors)）：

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

- **开源协议**：本项目代码、验证模型与研究文档采用 **Apache License 2.0**（详见 [`LICENSE`](LICENSE)）；`corpus/` 目录内收录的中国法律法规与司法解释原文依据《中华人民共和国著作权法》第五条第（一）项属于公有领域文件（详见 [`NOTICE`](NOTICE)）。
- **免责声明**：本项目全部内容仅用于立法技术研究、法学教育交流与公共讨论，**不构成任何具体案件、劳动争议、遗产分配或税务申报的正式法律意见、律师建议、税务筹划方案或司法裁判依据**。现实个案请结合全部证据材料、最新有效规定与专业律师、税务师意见处理。

## 八、Star History

[![GitHub Star 数量随时间的变化](https://api.star-history.com/svg?repos=YinkaiYu/lean-cn-law&type=Date)](https://www.star-history.com/#YinkaiYu/lean-cn-law&Date)
