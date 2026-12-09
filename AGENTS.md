# AGENTS.md — AI Agent 协作与仓库维护指南

本仓库 **`lean-cn-law`** 致力于长期构建**覆盖中国完整法律体系的形式化核验基础设施**，并以**现行法律的实用缺陷发现、修法建议验证与科学立法服务**为最高目标；Lean 4 形式化核验是支撑该目标的确定性逻辑引擎（已完成 **v0.1 第一期试点**：6 部文本、284 条；正在推进 **v0.2 第二阶段增量**，现已纳入《企业破产法》、6 份劳动与人事争议司法解释/批复及 26 件民法典配套及相关民事司法解释，全库累计 39 部文本、1,269 条编号条文 + 1 份无条号批复）。任何 AI Agent 或自动化工作流在本仓库工作时，必须严格遵守以下规范。

---

## 一、核心原则（不可妥协）

1. **实用法律价值优先**：所有新增语义模块或缺陷报告，均须面向中国法学界、立法工作者、司法人员及公众讲清楚“哪一条、什么场景、出了什么算术或逻辑问题、修法草案如何修改、Lean 4 如何证明补丁消除隐患”。
2. **禁止编造、篡改、删改官方条文**：`corpus/*.md` 必须原字保存来自国家法律法规数据库（`flk.npc.gov.cn` / `LawRefBook/Laws` / `lexifina/china-law`）的官方规范文本；在文档与注释中引用法条原文时，必须逐字核对 `corpus/*.md` 并注明法律名称与条款项号。
3. **绝对零 `sorry` / 零自定义 `axiom`**：`CnLaw/` 与 `Main.lean` 中不得出现任何 `sorry`、`admit` 或自定义 `axiom` 声明。所有定理必须通过 `CnLaw/AxiomAudit.lean` 审计（不得出现 `sorryAx`）。
4. **保持骨架与报表百分百同步**：修改 `corpus/` 或 `scripts/build_skeleton.py` 后，必须重新运行 `python scripts/build_skeleton.py` 并通过 `--check` 检查，确保 `CnLaw/Generated/`、`reports/skeleton_audit.json` 与 `results/` 完全一致。
5. **诚实区分三类现象**：不得将立法者“有意留白”（如“合理期限”“情节严重”）误报为逻辑漏洞；必须在 `results/` 与文档中严格标明：
   - `legislativeDefect`：立法技术瑕疵 / 非单调断崖 / 条文盲区
   - `interpretiveGap`：有待司法解释、行政解释或征管细则填补的规范空白或口径分裂
   - `constructiveLeave`：有意留白 / 制度性阶梯与不对称设计

---

## 二、目录结构与变更边界

```text
lean-cn-law/
├── corpus/                 # 官方规范性文本逐字原文 + manifest.json（仅通过 fetch_corpus.py 更新）
├── CnLaw/
│   ├── Kernel/             # 手写核心原语（Basic, Fault, Norm, Index），对齐 lexifina/lean-us-law
│   ├── Generated/          # scripts/build_skeleton.py 自动生成，严禁手改！
│   ├── Semantics/          # 手写深度语义建模与修法补丁定理（LaborContract, IncomeTax, Succession, Bankruptcy, LaborDispute, CivilProcedureAndCompensation）
│   └── AxiomAudit.lean     # 全量核心定理 #print axioms 审计文件
├── scripts/
│   ├── civil_source_specs.json # 26 件民法典及民事司法解释来源、文号、版本与 SHA-256 锁定配置
│   ├── civil_sources.py    # 26 件民事司法解释规格加载与 fail-closed 完整性校验
│   ├── court_sources.py    # 最高法/政府官网限定正文抓取与 SHA-256 锁定器
│   ├── fetch_corpus.py     # 拉取官方条文并生成 SHA-256 清单
│   ├── parsers.py          # 多格式解析器（单文件、逐条目录及无条号批复）
│   ├── build_skeleton.py   # 生成 Lean 骨架、证明、reports/ 与 results/（含 --check）
│   ├── build_site.py       # 合成研究报告（site/research/）与在线项目文档（site/docs/）（含 --check）
│   ├── test_labor_corpus.py # 官网抓取范围及局部废止回归测试
│   ├── tests/              # 官网正文抽取与民事语料防篡改单元测试（test_court_sources.py）
│   └── verify.py           # 一键全量校验脚本
├── reports/                # 骨架审计统计 JSON（自动生成）
├── results/                # 对齐 lexifina/lean-us-law SCHEMA.md 的结构化缺陷表（自动生成）
├── docs/                   # 中英双语研究文档（docs/*.md 与 docs/en/*.md）
├── site/                   # 中英双语在线门户（index.html 与 en/）、分期公众报告、分期研究报告、互动科普页（about-lean.html）与插画图表
├── Main.lean               # 可执行审计入口（lake exe cnlaw-audit）
├── LICENSE                 # Apache License 2.0
├── NOTICE                  # 官方规范性文本公有领域版权说明（著作权法第5条第1项）
├── .gitattributes          # 统一 LF 换行（防止 Windows CRLF 破坏 --check 与 lean-toolchain）
├── lakefile.toml           # Lake 构建清单（纯 Lean 4，无外部包依赖）
├── lake-manifest.json      # 锁定零外部包依赖清单
└── .github/                # CI 验证工作流、Pages 部署工作流（pages.yml）与双轨 Issue/PR 模板
```

**严禁手改文件**：`CnLaw/Generated/*.lean`、`reports/skeleton_audit.json`、`results/*`。

---

## 三、环境与一键校验命令

- **Pinned Lean 工具链**：`leanprover/lean4:v4.36.0`（纯 Lean 4，无 Mathlib 依赖；`lean-toolchain` 必须保持 UTF-8 无 BOM + LF `\n` 换行）。
- **Windows / WSL 环境注意**：在 Windows 开发机上，Lean 工具链位于 WSL（`~/.elan/bin`），请通过 `python scripts/verify.py` 统一调用，切勿并发启动多个 `lake build` 进程以免触发 Lake 文件锁冲突。

标准校验流水线（每次修改后必跑）：

```sh
python scripts/build_skeleton.py --check
python scripts/verify.py
```

`scripts/verify.py` 会依次执行：
1. 语料 SHA-256 完整性核验（对比 `corpus/manifest.json`）；
2. `build_skeleton.py --check`（校验生成代码与 `results/` 同步）；
3. 平衡词法注释剥离后的全量源码扫描（确认 0 `sorry` / `admit` / 自定义 `axiom`）；
4. 核对所有公开 `theorem` 与 `SEMANTIC_FAULTS` 声明均已在 `CnLaw/AxiomAudit.lean` 中完成注册审计；
5. `lake build`（全项目编译）；
6. `lake exe cnlaw-audit`（运行实务算例演示与结构核验输出）；
7. `lake env lean CnLaw/AxiomAudit.lean`（断言仅依赖 `{propext, Classical.choice, Quot.sound}`，零 `sorryAx` 与 `Lean.ofReduceBool`）。

---

## 四、新增一部中国法律的标准流程（5 步 Recipe）

1. **收录原文**：在 `scripts/fetch_corpus.py` 的 `SPECS` 中注册新法律元数据（含 `norm_level`、`china_law_path`、生效日期），运行 `python scripts/fetch_corpus.py`。
2. **生成骨架**：在 `scripts/build_skeleton.py` 的 `MODULE_NAMES` 添加映射并运行 `python scripts/build_skeleton.py`，自动完成条号连续性、括号配对、开放纹理统计及交叉引用证明。
3. **语义精装（如适用）**：在 `CnLaw/Semantics/<LawName>.lean` 中编写可计算模型、性质定理、发现的漏洞定理以及**经证明消除漏洞的修法草案补丁定理**；用“分（1元=100分）”或自包含 `Frac` 保证 `omega` / `decide` 精确无舍入误差。
4. **注册报表与入口**：将该模块引入 `CnLaw.lean`、`Main.lean` 与 `CnLaw/AxiomAudit.lean`；若发现了可证明的漏洞，将其加入 `scripts/build_skeleton.py` 的 `SEMANTIC_FAULTS` 后重跑生成器。
5. **法学化文档与全量核验**：同步更新 `docs/findings-for-public.md`、`docs/amendment-proposals.md`、`docs/legal-mapping.md` 与 `site/public/`（其中第二阶段 v0.2 增量内容统一置于 `docs/*.md` 与 `docs/en/*.md` 中 `<!-- phase:v0.2 -->` 标记之后，以便 `scripts/build_site.py` 将其渲染至 `site/research/phase-2.html` 并保持 `site/research/phase-1.html` 作为第一期归档快照；运行 `python scripts/build_site.py` 同步 `site/research/` 与 `site/docs/`；注意 `README.md`/`README_EN.md` 保持面向人类读者的无代码可读性，勿填入调试命令），最后运行 `python scripts/verify.py` 与 `python scripts/build_site.py --check`。
