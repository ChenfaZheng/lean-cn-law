<p><img src="site/assets/logo.svg" height="40" alt="LEAN-CHINA-LAW 谕示裁定枢机"></p>

# 中国法律体系形式化建模与立法验证

[**在线阅读门户**](https://www.yykspace.com/lean-cn-law/) | [**认识 Lean（原理导读）**](https://www.yykspace.com/lean-cn-law/docs/about-lean.html) | [**第一期公众报告**](https://www.yykspace.com/lean-cn-law/public/phase-1.html) | [**第一期研究报告**](https://www.yykspace.com/lean-cn-law/research/phase-1.html) | [**第二期研究报告**](https://www.yykspace.com/lean-cn-law/research/phase-2.html) | [**演进路线图**](https://www.yykspace.com/lean-cn-law/docs/roadmap.html) | [**English**](README_EN.md)

[![CI](https://img.shields.io/github/actions/workflow/status/YinkaiYu/lean-cn-law/ci.yml?branch=main&label=CI)](https://github.com/YinkaiYu/lean-cn-law/actions/workflows/ci.yml)
[![Pages](https://img.shields.io/github/actions/workflow/status/YinkaiYu/lean-cn-law/pages.yml?branch=main&label=Pages)](https://www.yykspace.com/lean-cn-law/)
[![Lean 4.36.0](https://img.shields.io/badge/Lean-4.36.0-181830.svg)](lean-toolchain)
[![License: Apache 2.0](https://img.shields.io/badge/License-Apache_2.0-1854C0.svg)](LICENSE)

LEAN-CHINA-LAW 是**中国首个面向成文法体系的开源 Lean 4 形式化与机器验证项目**，旨在逐步为现行法律、行政法规与司法解释建立可机检的逻辑与数学模型，在法律适用与修订前发现隐蔽的计算断崖、条文盲区与逻辑冲突，并检验修法草案的完备性。

目前已完成第一期试点（v0.1，6 部权威文本、284 条）；第二阶段正加速扩展至《民法典》各分编、《公司法》《企业破产法》《刑法》总则及 32 件劳动与民事司法解释。全库现已覆盖 **43 部官方规范文本、2,422 条编号条文 + 1 份无条号批复、594 处体内有效互引 + 1 处历史废止定位、66 个 `.lean` 文件、418 条公开定理与 22 项登记发现**——最新进展与在审工作见 [项目现状与在审队列](docs/STATUS.md)，长期规划见 [演进路线图](docs/ROADMAP.md) 与 [第二期研究报告](https://www.yykspace.com/lean-cn-law/research/phase-2.html)。

---

## 一、什么是 Lean 与法律形式化？为什么这件事至关重要？

- **什么是 Lean 4**：Lean 4 是数学与计算机科学前沿的**交互式定理证明器**（2026 年底，数学家 Levent Alpöge 与 Claude 基于 Lean 4 给出了约 1,700 万行、数日内即获社区机器验真的**黎曼猜想与广义黎曼猜想**完整形式化证明，并进一步推进 **abc 猜想**等数论难题的形式化）。普通软件测试只能检查抽样样例，大语言模型则存在概率幻觉；而 Lean 内核能从底层公理出发，一次性证明一条规则对**无穷多种输入永远成立**，或将藏在极窄临界缝隙（如“月薪多 1 元”）中的反例精准逼出。
- **什么是法律形式化与边界克制**：将官方成文法中的刚性算式、门槛、顺位与引用关系转译为精确的类型与函数，同时恪守法学“开放纹理（Open Texture）”边界——凡“情节严重”“合理期限”等需要法官衡平裁量的条文，显式标记为保留区，绝不让机器越界替代人工裁量。
- **LEAN-CHINA-LAW 的四层零信任架构**：① **权威语料防篡改层**（逐字收录国家法律法规数据库等官方原文 + SHA-256 指纹锁定）→ ② **规范骨架层**（内核证明全库编号连续与体内交叉引用全部有效：第一期基线 284 条 / 90 处互引，全库累计已达 2,422 条 + 1 份批复 / 594 处体内有效互引）→ ③ **精确算术语义层**（禁用浮点数，纯整数“分”/“月”与精确分数 `Frac` 建模，同时证明漏洞反例、正面守恒律与修法草案补丁）→ ④ **零依赖公理审计层**（纯 Lean 4.36.0、零 Mathlib、零 `sorry`/自定义公理，第一期 91 条基线及全库 418 条公开定理全部通过 `#print axioms` 审计）。
- **为什么是今天（大模型 × Lean 4 的历史窗口）**：大语言模型打破了过去三百年手工形式化法典的人力瓶颈，Lean 4 内核则以 100% 确定性消灭大模型幻觉。两者结合，首次让“为中国成文法体系建立立法事前风洞与可信法律 AI 确定性底座”成为可落地的开源基础设施。完整原理与三组交互演示详见 [**《认识 Lean：原理、架构与前景》**](https://www.yykspace.com/lean-cn-law/docs/about-lean.html)。

---

## 二、这个项目能做什么？

把中国现行成文法逐字纳入 Lean 4 形式化底座后，这个项目主要做四件事：

- **全网法条静态体检**：自动核验官方条文编号、跨法典与司法解释的交叉引用、局部废止生效时间窗以及上下位法效力位阶，及时暴露过时引用与规范冲突。
- **排查逻辑漏洞与算术断崖**：将法条中的适用条件、清偿顺位、表决门槛与税费补偿公式写进定理证明器，在无穷多种输入下精准发现跨法条程序死锁、逻辑盲区和“多赚反亏”断崖。
- **修法与司法解释“事前压力测试”**：在修订草案或司法解释正式落地前，用全称数学证明检验拟定补丁是否真正堵住漏洞，且不会误伤原本清晰的既有情形。
- **构建可信法律 AI 的确定性底座**：把可机检的刚性规则与留给人类法官裁量的“开放纹理”清晰分层，为下一代法律 AI 提供零幻觉、可追溯、可独立复算的推理内核。

**下面来看一个现行新法中的具体例子：大股东拒不出资被“失权”，守约股东却永远凑不够减资表决票。**

- 2023 年修订《公司法》**第 52 条第 2 款**创设了著名的股东失权制度：股东逾期未出资、经催缴失权后，该股权应当依法转让，或者**“相应减少注册资本并注销该股权”**；六个月内未转让或注销的，由公司其他股东按出资比例补缴。
- 同法**第 66 条第 3 款**则规定：有限责任公司作出**减少注册资本**的决议，必须经代表**三分之二以上表决权**的股东通过。

单独读第 52 条或第 66 条，两条都天衣无缝。但把它们放进同一个逻辑系统，问题立刻浮现：**法条没有写明表决权分母是否扣减已经失权的股权。** 设想一名大股东认缴 40% 股权却拒不出资，被公司依法通知失权，剩下的守约股东合计只有 60% 表决权。只要按字面以原表决权总数为分母，**哪怕全部守约股东 100% 投赞成票（60% < 2/3），减资注销决议在逻辑上也永远无法通过**——如果六个月内找不到接盘方，这笔本该由违约大股东承担的出资，反而会倒逼无辜的守约小股东去按比例兜底（见[《公司法》第 52 条、第 66 条原文](corpus/company_law.md#L259)）。

在 Lean 4 中，我们不仅构造了这一反例，更给出了两条**全称数学证明**：
- **死锁必然性**：对**任意**注册资本结构，只要失权股权超过总表决权的 1/3 且未从分母中扣减，守约股东全票赞成仍必然无法通过减资决议（`art52_art66_reduction_deadlock_if_unadjusted`）；
- **补丁完备性**：一旦司法解释或修法明确“表决权总数扣减已失权股权”，对**任意**尚存守约股东的股权结构，全体守约股东一致同意必能顺利通过减资决议，彻底解除程序死锁（`art52_art66_patched_unanimous_passes`）。

这正是形式化验证的独特价值：它不只在单个数字上做算术检查，而是能把藏在**跨法条联动**里的结构性死锁精准逼出来，并在司法解释或修法落地前用数学验证补丁是否真正自洽（[Lean 死锁与补丁证明](CnLaw/Semantics/CompanyLaw.lean#L444) · [更多核验发现见第二期研究报告](https://www.yykspace.com/lean-cn-law/research/phase-2.html)）。

---

## 三、从入门到深入：在线阅读导览

- **在线阅读门户**：[**https://www.yykspace.com/lean-cn-law/**](https://www.yykspace.com/lean-cn-law/)（支持中英双语切换及电脑、手机端阅读）
- **零基础入门**：[认识 Lean：什么是 Lean、法律形式化原理与系统架构](https://www.yykspace.com/lean-cn-law/docs/about-lean.html)
- **公众报告系列**（面向广泛读者，通俗直观、图文并茂、多举生活算例）：
  - [第一期公众报告：《当数学证明走进成文法：三部民生法律的边界检视》](https://www.yykspace.com/lean-cn-law/public/phase-1.html)
- **研究报告系列**（面向法学、立法与司法实务界，完整呈现形式化验证、修法建议草案对照与法条声明映射）：
  - [第一期研究报告：《劳动合同法、个人所得税法与民法典继承编的形式化验证与立法建议》](https://www.yykspace.com/lean-cn-law/research/phase-1.html)（含[白皮书原稿](docs/findings-for-public.md)、[修法草案对照表](docs/amendment-proposals.md)、[法条映射索引](docs/legal-mapping.md)）
  - [第二期研究报告（v0.2 进行中）：《企业破产法、公司法、刑法总则与司法解释形式化验证》](https://www.yykspace.com/lean-cn-law/research/phase-2.html)（涵盖现行《企业破产法》、2023 修订《公司法》、《刑法》总则、6 份劳动司法解释、26 件民事司法解释与《劳动合同法》第20条增补）
- **演进规划与治理档案**：
  - [项目现状与在审工作](docs/STATUS.md) · [项目决策记录](docs/decisions.md)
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

### 方式二：借助 AI 助手参与共建
直接复制下方提示词发给您的 AI 助手（如千问办公、Workbuddy、豆包、DeepSeek Harness、Claude Code、Codex 或 Cursor）即可；如果您已有想补充的具体法条或想法，直接附在后面就行：

```text
请帮我参与开源项目 https://github.com/YinkaiYu/lean-cn-law 的共建。请先拉取仓库并阅读 AGENTS.md、docs/STATUS.md 和 docs/ROADMAP.md，避开已在审的工作，结合路线图主动为我挑一个高价值、可落地的增量贡献方向（例如补齐一部新法规的形式化验证、排查某条法条的边界逻辑，或复核已有发现），向我简单确认后按仓库规范完成修改、跑通全部核验并帮我提交 PR。
```

---

## 五、与其他开源项目的关系

- **[`lexifina/china-law`](https://github.com/lexifina/china-law)**：高质量保存了中国法律法规的历史修订版本，但其漏洞检测目录至今标注“尚未运行”。
- **[`lexifina/lean-us-law`](https://github.com/lexifina/lean-us-law)**：聚焦美国联邦法律体系的 Lean 4 形式化与漏洞分析。
- **[`laubeing-droid/legal-math-modeling`](https://github.com/laubeing-droid/legal-math-modeling)**：侧重基于 Mathlib 的抽象法理数学理论与律师办案 AI 工具栈。
- **本项目（LEAN-CHINA-LAW）**：聚焦**轻量纯 Lean 4（零 Mathlib）的现行中国成文法逐字原文核验、具体漏洞证明、修法草案事前验证与面向公众和立法界的双轨报告**，并在底层数据格式上兼容 `china-law` 生态，便于向《民法典》全编、《公司法》《破产法》《刑法》持续扩展。

---

## 六、常见问题（Q&A）

**Q1：像“公序良俗”“情节严重”这类模糊概念怎么形式化？甚至日常词汇在新案件里也可能变模糊，机器怎么处理？**

在 Lean 4 里，我们不会也不应该让机器替法官划定“什么是公序良俗”。这些不确定法律概念在模型中会被抽象成**外部判定接口**：现实案件中究竟算不算“违背公序良俗”或“情节严重”，一律留给人类法官作个案认定；但只要认定结果作为输入给出，下游触发的法律后果（如行为无效、返还规则、与其他条文的衔接）依然可以接受严密的逻辑自洽检验。

我们也充分认同法理学中“开放结构（Open Texture）”的深层含义——任何日常概念在边际新案下都可能变得模糊（就像历史上著名的“番茄算蔬菜还是水果”之争），不可能靠一张封闭词表事前穷举。因此，仓库中的开放纹理词表只作为显性模糊条款的**下界提示**；在建模层，所有涉及现实定性的判断都保持开放接口，机器只负责检验定性之后的刚性推演与计算本身（详见 [开放纹理讨论 #20](https://github.com/YinkaiYu/lean-cn-law/issues/20)）。

**Q2：法条高度抽象，实务中还要结合司法解释和立法原意——怎么防止“把代码写得太死”而误报漏洞？**

这是一个非常真实、也是我们持续改进的核心挑战。法条原文有时会自然省略显而易见的分支，如果机械照字面转译成 Lean 代码，确实可能扫出偏“钻牛角尖”的假阳性（例如社区法学读者就曾指出我们第一期对《民法典》第 1121 条同时死亡推定的初版编码过严，目前已在 [#19](https://github.com/YinkaiYu/lean-cn-law/issues/19) 展开复核与修正）。

因此，本项目最准确的定位不是“代替法学家的终极裁判”，而是一台**高通量的法条边界扫描器与可复现证明引擎**：它能批量把条文表述、算式门槛与跨法引用中的潜在边界问题精准逼出来，但这些问题究竟属于值得修法的真瑕疵、已有司法解释填补的空白，还是立法有意留白，非常需要法学专业人士共同把关和筛选。

**Q3：这个项目能用来“自动判案”，或者拿来检验历史判决书对不对吗？**

**不能，也不在本项目的定位之内。** 真实的司法裁判涉及复杂的证据采信、事实认定、情理衡平与法官自由裁量，绝不应该也不可能被简化成纯机械的代码判定。本项目聚焦于**成文法条文本身**——检查法条内部的逻辑自洽性、分支完备性、算术单调性与跨条文引用是否过时，服务于科学立法、法学研究以及未来可信法律 AI 的确定性规则底座。

**Q4：这套方法只适用于中国这样的大陆法系吗？普通法系（英美法系）行不行？**

只要存在成文法，就可以做形式化验证，区别只是适用的比重不同。法律推理可以拆成两个问题：**第一，这条规则是否适用于眼前的案子？第二，如果适用这条规则，能推导出什么结论？** 在普通法系里，第一个问题高度依赖过往判例；但第二个问题依然可以交由定理证明器做严密核查，用来筛查成文法的逻辑冲突与算术漏洞——事实上，本项目最初正是受到美国联邦法律形式化项目 [`lexifina/lean-us-law`](https://github.com/lexifina/lean-us-law) 的直接启发。

**Q5：宪法、法律、行政法规、地方性法规之间的效力位阶冲突，也能用 Lean 形式化吗？**

非常适合。中国《立法法》确立的上下位法效力体系，在数学上正是一个清晰的**有限偏序关系**，特别适合用离散逻辑严格表达。我们在内核层已建立基础位阶校验，并计划在第三阶段全面纳入《立法法》及多层级法规网络，实现全网跨法冲突扫描。

**Q6：我既不懂 Lean 也不懂编程（或者我不懂法律），能参与吗？**

完全可以。这个项目天然是跨学科协作：法学与实务背景的贡献者最适合帮我们做**法条忠实性复核、识别假阳性、提名高价值法条**；数学与工程背景的贡献者可以打磨解析器、Lean 证明与自动反例搜索；即便完全不会写代码，你也可以直接复制上方“参与共建”中的提示词，让自己的 AI 助手协助完成修改并提交 PR。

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
