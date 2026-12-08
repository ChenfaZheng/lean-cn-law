# lean-cn-law：以实用漏洞发现与科学修法为导向的中国法律 Lean 4 形式化项目

[**English**](README_EN.md) · [**公众与法学界漏洞白皮书**](docs/findings-for-public.md) · [**修法与司法解释建议草案对照表**](docs/amendment-proposals.md) · [**法条映射索引**](docs/legal-mapping.md) · [**多轮独立审计日志**](docs/audit-log.md) · [**技术架构**](docs/architecture.md)

[![Lean 4.36.0](https://img.shields.io/badge/Lean-4.36.0-blue.svg)](https://lean-lang.org/)
[![License: Apache 2.0](https://img.shields.io/badge/License-Apache_2.0-green.svg)](LICENSE)

> **核心定位**：形式化核验只是手段，**发现现行法律的边界漏洞、辅助精准修法与司法解释、提升立法与合规质量**才是最终目的。  
> 本仓库对标 [`lexifina/lean-us-law`](https://github.com/lexifina/lean-us-law) 的五类缺陷模型与机器核验规范，兼容 [`lexifina/china-law`](https://github.com/lexifina/china-law)（中国法律全史 Git 仓），用 **Lean 4.36.0** 形式化核验中国《劳动合同法》《个人所得税法》《中华人民共和国民法典（继承编）》及配套行政法规、司法解释。

---

## 一、核心实用发现：Lean 4 在现行法中证明了什么？

截至 v0.1，我们对 6 部官方规范性文本（**284 条、410 款、199 项**）完成结构体检与语义验证，在**零 `sorry`、零自定义公理**下严格证明了 **90 处**唯一去重交叉引用有效性（另加 1 处指向《民法典》总则编第48条的跨编外部引用）及 **11 项**法律边界/逻辑发现（全部导出至 [`results/`](results/SCHEMA.md)）；对其中具备明确数值或形式偏序结构的缺陷提供了**经 Lean 4 证明消除隐患的修法草案补丁**，并对语义歧义与程序配套项提供了清晰的条文建议：

| 序号 | 涉及法规与条文 | 性质甄别 | 公众直观算例 / 逻辑矛盾 | 建议修法方向 & 补丁验证结论 |
|---:|---|---|---|---|
| **1** | **《劳动合同法》第47条第2款** | 立法技术瑕疵 | 20年工龄、社平1万元：月薪 **30,000元** 赔 **60万元**（2N=120万）；月薪 **30,001元** 暴跌至 **36万元**（2N=72万）。**多赚 1 元反亏 24 万（2N 亏 48 万）** | 解除双封顶耦合（`severance_patched_monotone_wage`）或改设统一36倍总额封顶（`severance_total_cap_monotone_wage`） |
| **2** | **个税年终奖单独计税政策**（财税〔2018〕164号 & 2023年第30号公告） | 立法技术瑕疵 | 用“奖金 ÷ 12”确定税率却只减 **1 个月** 速算扣除数：在 3.6万、14.4万、30万、42万、66万、96万元 6 个节点**多发 1 元反亏 2,309.10 元至 87,999.45 元** | 2027年后并入综合所得（`comprehensive_net_strictly_monotone_yuan`）或修正为年度扣除（`bonus_patched_strictly_monotone_yuan`） |
| **3** | **《民法典》第1121条第2款（两人盲区）** | 立法技术瑕疵 | “相互有继承关系的数人在同一事件中死亡……推定没有其他继承人的人先死亡。都有其他继承人……”——**遗漏“均无其他继承人”**，字面套用会互推甲先死且乙先死 | 补齐多人表述与“均无其他继承人”情形，并对比“同时死亡/辈份推定”两案（`art1121_patched_asymmetric`） |
| **4** | **《民法典》第1121条第2款（三人非传递）** | 司法解释空白 | 三人以上遇难时（如夫—妻—岳母），“相互有继承关系”不具传递性，缺乏全局排序一致性规则（`art1121_kinship_not_transitive`） | 司法解释明确先按互斥继承组顺位推演并禁止跨组冲突（规则建议） |
| **5** | **《民法典》第1142条第3款**（配合第1134–1137条） | 立法技术瑕疵 | 遗嘱仅要求注明“**年、月、日**”，同一天立两份抵触遗嘱时，“以最后的遗嘱为准”**无唯一最大值** | 明确同日无法查明时序时的法定兜底与互不复活前序已撤回遗嘱规则（`art1142_patched_same_day_conflict_symmetric`） |
| **6** | **《劳动合同法》第14条第2款第(三)项** | 司法解释空白 | 连续两次固定期限合同到期后“续订劳动合同的”长期分裂为北京（单方必签）与上海传统口径（合意续订）两大口径（注：最高法2025年《劳动争议司法解释（二）》已规制变相规避） | 语义消解建议：删除句末“，续订劳动合同的”或写明协商一致（`art14_interpretation_divergence`） |
| **7** | **《劳动合同法实施条例》第20条 vs 第47条第3款** | 立法技术瑕疵 | 代通知金按“上一个月工资”，经济补偿按“前12个月均薪”，同一解除事件出现双重工资基数 | 统一引致第47条第3款及条例第27条，并兼顾病假医疗期特例（`notice_pay_patched_eq_severance_base`） |
| **8** | **《个税法》第6条第1款第(一)项 vs 年终奖单独计税** | 征管细则空白 | 平时工资低于基本及专项附加扣除之和时，选用单独计税白白浪费免税额度（年薪5万+扣除8.4万+奖金3万多交900元） | 汇算清缴系统默认预填较低税额并提示纳税人确认（`optimalBonusChoice_spec`、`combined_zero_when_total_le_deduction`） |
| **9–11** | 《劳动合同法》第19条（35 vs 36月试用期跳变）、《民法典》第1124条（遗产处理前 vs 60日沉默推定相反）、第1128条（直系无限 vs 旁系1代代位） | 有意留白 / 制度阶梯与不对称 | 在模型中显式区分立法政策选择与真实漏洞，并附实务合规提示（如受遗赠人 60 日除斥期间与管理人告知） | 详见 [白皮书](docs/findings-for-public.md) 与 [修法草案对照表](docs/amendment-proposals.md) |

> 同时，我们在 `Succession.lean` 中严格证明了《民法典》继承编的**核心正命题**：依据第 1130 条第 1 款一般均等分配基准，对任意深度家庭树（含配偶、直系代位、第 1129 条丧偶儿媳/女婿、第 1155 条胎儿保留份、第 1160 条归国家/集体，不含第 1130 条第 2–5 款等酌情裁量调整），法定分配份额之和**恒等于 $1/1$**（`statutory_shares_conserved`）。

---

## 二、为什么在 `lexifina/china-law` 之外还需要本仓库？

- [`lexifina/china-law`](https://github.com/lexifina/china-law) 已经以 Git 提交历史形式高质量整理了中国法律法规文本（173,430 次提交），但其漏洞核查目录 `vulnerabilities/` 目前明确标注 **“尚未运行”**；
- Lexifina 已发布 `lean-us-law`、`lean-brazil-law`、`lean-romania-law` 与 `lean-tax-models`，尚未涵盖中国法律；
- **`lean-cn-law`** 填补了中国法律在 Lean 4 形式化与漏洞验证上的空白：内置同时兼容 `LawRefBook/Laws` 与 `lexifina/china-law` 目录结构的双格式解析器，采用与 `lean-us-law` 一致的 5×3 缺陷结构与 `results/SCHEMA.md` 导出标准，可无缝对接后续全法典扩展。

---

## 三、系统架构

```mermaid
flowchart TB
  C["官方规范性文本语料 corpus/<br/>劳动合同法+条例 | 个税法+条例 | 民法典继承编+解释(一)"] --> P["双格式解析器与骨架生成器 scripts/<br/>条文/款项/交叉引用/开放纹理抽取"]
  P --> K["CnLaw/Kernel + CnLaw/Generated/<br/>位阶一致性 + 90处引用有效性 + 284条编号连续性（by decide）"]
  P --> S["CnLaw/Semantics/<br/>可执行规则引擎 + 漏洞反例定理 + 修法补丁消除证明"]
  K --> R["outputs: cnlaw-audit CLI · results/(CSV/JSONL) · 修法草案对照表"]
  S --> R
```

---

## 四、快速开始（运行核验与演示）

### 环境要求
- Python 3.10+
- [elan](https://github.com/leanprover/elan)（本仓库通过 [`lean-toolchain`](lean-toolchain) 自动锁定 `leanprover/lean4:v4.36.0`，纯 Lean 4 构建无需下载 Mathlib；Windows 用户请在 WSL2 下运行 `lake`）

### 一键构建、核验与输出审计报告

```sh
# 1. 运行全量同步检查、编译、实务算例演示与公理审计（Windows 会自动桥接 WSL）
python scripts/verify.py

# 2. 或在 Linux / WSL 中直接编译并运行审计 CLI
lake build
lake exe cnlaw-audit
```

---

## 五、参与共建（法律人与开发者双轨欢迎）

我们把贡献门槛拆为两条轨道，**法律学者、律师、立法研究者无需会写代码**即可参与核心贡献：
- **法律/法学轨**：提交实务漏洞线索（[模板](.github/ISSUE_TEMPLATE/legal-loophole.md)）、对模型做忠实性与“有意留白”复核（[模板](.github/ISSUE_TEMPLATE/legal-review.md)）、完善[《修法建议草案对照表》](docs/amendment-proposals.md)。
- **形式化/工程轨**：按 [`AGENTS.md`](AGENTS.md) 与 [`CONTRIBUTING.md`](CONTRIBUTING.md) 新增《公司法》《破产法》《民法典》全编与《刑法》总则模块。

---

## 六、开源协议与免责声明

- 代码、形式化模型与文档采用 **Apache License 2.0** 开源；`corpus/` 内中国官方法律法规文本依据《中华人民共和国著作权法》第五条第（一）项属于公有领域文件。
- **重要声明**：本项目用于立法质量研究、法学教学与技术验证，**不构成任何具体案件的正式法律意见、税务筹划建议或司法裁判依据**。具体个案请结合最新司法解释、地方裁判规范与专业律师/税务师意见处理。
