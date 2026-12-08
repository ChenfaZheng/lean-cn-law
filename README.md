<h1><img src="site/assets/logo.svg" width="32" height="32" align="absmiddle" alt="法衡 logo">&nbsp;法衡（lean-cn-law）：中国法律体系形式化建模与立法验证</h1>

[**在线阅读门户**](https://www.yykspace.com/lean-cn-law/) | [**第一期专题报告**](https://www.yykspace.com/lean-cn-law/reports/phase-1.html) | [**形式化验证白皮书**](https://www.yykspace.com/lean-cn-law/docs/findings.html) | [**修法建议草案对照表**](https://www.yykspace.com/lean-cn-law/docs/amendments.html) | [**English**](README_EN.md)

[![CI](https://img.shields.io/github/actions/workflow/status/YinkaiYu/lean-cn-law/ci.yml?branch=main&label=CI)](https://github.com/YinkaiYu/lean-cn-law/actions/workflows/ci.yml)
[![Pages](https://img.shields.io/github/actions/workflow/status/YinkaiYu/lean-cn-law/pages.yml?branch=main&label=Pages)](https://www.yykspace.com/lean-cn-law/)
[![Lean 4.36.0](https://img.shields.io/badge/Lean-4.36.0-14234B.svg)](lean-toolchain)
[![License: Apache 2.0](https://img.shields.io/badge/License-Apache_2.0-1E63E9.svg)](LICENSE)

`lean-cn-law` 是一项面向中国法律体系的长期开源形式化工程，旨在逐步为现行法律、行政法规与司法解释建立可机检的逻辑与数学模型，在法律适用与修订前发现隐蔽的计算断崖、条文盲区与逻辑冲突，并检验修法草案的完备性。

目前已完成第一期试点（v0.1），覆盖《劳动合同法》《个人所得税法》《中华人民共和国民法典（继承编）》及配套行政法规、司法解释共 **6 部权威文本、284 条**；长期全法典扩展路线见 [`docs/ROADMAP.md`](docs/ROADMAP.md)。

---

## 一、第一期试点核心发现（6 部官方文本 / 284 条）

作为全法律体系工程的第一期试点，我们逐字收录并核对了上述 **6 部权威法律、行政法规与司法解释**（共 **284 条、410 款、199 项**），用计算机数学证明器（Lean 4）对全部 **90 处**体内交叉引用做了有效性检验，同时将 **85 条**包含“合理期限”“情节严重”“可以酌情”等字样的条文诚实标记为**需要法官结合生活情理作判断的弹性条款**，不强行替代人工裁量。

为了防止把立法者有意保留的弹性设计误报为“漏洞”，我们对核验出的 **11 项重点发现**作了严格甄别：**5 项立法技术瑕疵**、**3 项待明确补充的规范空白**、**3 项立法刻意设定的阶梯与不对称规则**：

| 序号 | 涉及法规与条文 | 性质甄别 | 通俗算例或生活矛盾 | 修法或解释建议与验证结论 |
|---:|---|---|---|---|
| **1** | **《劳动合同法》第47条第2款** | 立法技术瑕疵 | 20年工龄、当地社平工资 1 万元：月薪 **30,000 元**合法补偿 **60 万元**（违法辞退双倍赔 120 万）；月薪 **30,001 元**骤降至 **36 万元**（双倍赔 72 万）。**多赚 1 元反亏 24 万（双倍少拿 48 万）** | 给出两种通过数学检验的平稳方案：解除 12 年限制，或改为不与月薪挂钩的 36 倍统一总额封顶，彻底消灭断崖 |
| **2** | **个税年终奖单独计税政策**（财税〔2018〕164号 & 2023年第30号公告） | 立法技术瑕疵 | 用“年终奖 ÷ 12”查税率却只减 **1 个月** 速算扣除数：在 3.6万、14.4万、30万、42万、66万、96万元 6 个节点**多发 1 元税后反亏 2,309.10 元至 87,999.45 元** | 对比 2027 年底到期后并入综合所得（已证本身完全无断崖）与改采年度速算扣除数两种路径 |
| **3** | **《民法典》第1121条第2款（两人盲区）** | 立法技术瑕疵 | “推定没有其他继承人的人先死亡。都有其他继承人……”——若一对孤寡老夫妻**双方均无其他继承人**且同时遇难，后句漏掉，照搬前句会互相推出对方先死 | 改用涵盖多人的清晰措辞补齐“均无其他继承人”情形，并对比“同时死亡”与“按辈份推定”两案 |
| **4** | **《民法典》第1121条第2款（三人非传递）** | 司法解释空白 | 三人以上遇难（如丈夫—妻子—岳母），“相互有继承关系”不会自动传递（丈夫与岳母通常无直接互继关系），局部推定如何拼成全局顺位缺少细则 | 建议最高法司法解释补充多人局部顺位协调规则 |
| **5** | **《民法典》第1142条第3款**（配合第1134–1137条） | 立法技术瑕疵 | 遗嘱只需写明“**年、月、日**”，同一天立两份内容冲突且无法判别先后的有效遗嘱，“以最后的遗嘱为准”无唯一解 | 穷尽时序证据仍无法判定时，冲突部分依第1154条按法定继承办理，严禁变相复活公证遗嘱特权，且不复活已撤回旧遗嘱 |
| **6** | **《劳动合同法》第14条第2款第(三)项** | 司法解释空白 | 连续两次固定期限合同到期后“续订劳动合同的”长期分裂为北京（员工提出即必签无固定期限）与上海传统（需双方合意）两大口径 | 建议修法删除句末歧义字眼或写明协商一致，衔接《实施条例》第11条与 2025 年司法解释（二） |
| **7** | **《劳动合同法实施条例》第20条 vs 第47条第3款** | 立法技术瑕疵 | 解除合同时“代通知金”按上一个月工资，“经济补偿”按前 12 个月均薪，浮动奖金人群两笔钱基数打架 | 建议直接引致第 47 条第 3 款及条例第 27 条，并保护医疗期病假低薪等特殊人群 |
| **8** | **《个税法》第6条第1款第(一)项 vs 年终奖单独计税** | 征管细则空白 | 年薪 5 万、专项附加等扣除 8.4 万、年终奖 3 万：选“单独计税”白白浪费免税额度多交 **900 元**，选“合并计税”只需 **0 元** | 建议汇算系统默认预填较低税额并显著提示纳税人核对确认 |
| **9–11** | 《劳动合同法》第19条（35 vs 36月试用期跳三倍）、《民法典》第1124条（遗产处理前 vs 60日沉默后果相反）、第1128条（直系无限代位 vs 旁系只到侄甥） | 有意留白 / 制度阶梯与不对称设计 | 虽非计算漏洞，却是普通家庭与职场最常踩中的暗礁（例如非继承人的保姆/朋友不知 60 天期限而失去遗赠） | 已在白皮书与修法对照表中附实务避坑提醒与告知责任建议 |

> 同样经过严格证明的**正面结论**：在现行法没有问题的地方，我们也用数学证明了现行《个人所得税法》综合所得常规税率表**自身完全没有断崖**，且《民法典》继承编按第 1130 条第 1 款一般均等分配基准时，**无论家谱多深、多少代孙辈或胎儿预留，所有人分得份额之和永远恰好等于 100%**（法条与验证细节见 [`docs/legal-mapping.md`](docs/legal-mapping.md)）。

---

## 二、阅读导览

- **在线阅读门户**：[**https://www.yykspace.com/lean-cn-law/**](https://www.yykspace.com/lean-cn-law/)（汇总各期专题报告与全部面向公众、法学界的研究文档，支持电脑与手机在线阅读）
- **第一期专题报告**：[《劳动合同法、个人所得税法与民法典继承编的形式化验证与立法技术检视》](https://www.yykspace.com/lean-cn-law/reports/phase-1.html)
- **全部在线研究文档**：
  - [《中国现行法律形式化验证白皮书》](https://www.yykspace.com/lean-cn-law/docs/findings.html)（[Markdown 原稿](docs/findings-for-public.md)）
  - [《修法与司法解释建议草案对照表》](https://www.yykspace.com/lean-cn-law/docs/amendments.html)（[Markdown 原稿](docs/amendment-proposals.md)）
  - [《法条与形式化声明映射索引》](https://www.yykspace.com/lean-cn-law/docs/legal-mapping.html)（[Markdown 原稿](docs/legal-mapping.md)）
  - [《独立交叉核验与收敛记录》](https://www.yykspace.com/lean-cn-law/docs/audit-log.html)（[Markdown 原稿](docs/audit-log.md)）
  - [《中国法律体系全量形式化演进路线图》](https://www.yykspace.com/lean-cn-law/docs/roadmap.html)（[Markdown 原稿](docs/ROADMAP.md)）
  - [《参与共建与线索提交指南》](https://www.yykspace.com/lean-cn-law/docs/contributing.html)（[Markdown 原稿](CONTRIBUTING.md)）

> 与其他开源项目的关系：[`lexifina/china-law`](https://github.com/lexifina/china-law) 高质量保存了中国法律的历史版本，但其漏洞检测目录至今标注“尚未运行”；`lexifina/lean-us-law` 聚焦美国法律。**`lean-cn-law`** 弥补了中国现行法律形式化漏洞核验与修法推演的空白，并在底层数据格式上同时兼容上述两套生态，方便未来扩展到《公司法》《破产法》《刑法》与《民法典》全编。

---

## 三、参与共建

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

## 四、版权协议与重要免责声明

- **开源协议**：本项目代码、验证模型与研究文档采用 **Apache License 2.0**（详见 [`LICENSE`](LICENSE)）；`corpus/` 目录内收录的中国法律法规与司法解释原文依据《中华人民共和国著作权法》第五条第（一）项属于公有领域文件（详见 [`NOTICE`](NOTICE)）。
- **重要声明**：本项目全部内容仅用于立法技术研究、法学教育交流与公共讨论，**不构成任何具体案件、劳动争议、遗产分配或税务申报的正式法律意见、律师建议、税务筹划方案或司法裁判依据**。现实个案请结合全部证据材料、最新有效规定与专业律师、税务师意见处理。
