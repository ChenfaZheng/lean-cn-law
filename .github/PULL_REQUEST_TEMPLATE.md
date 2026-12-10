## 变更摘要 / Summary
请简要说明本 PR 的目标与涉及的法规条款或基建范围（如新增法规骨架、某条款 Lean 4 边界建模、法学复核修订或基建改进）。
Briefly describe the scope of this PR (e.g., statute skeleton addition, bounded Lean 4 rule model, doctrinal fix, or infrastructure update).

关联 issue 与验收例 / Linked issue and acceptance example

## PR 类型 / PR Category
- [ ] 新增法规 / 司法解释语料骨架（Corpus & Skeleton）
- [ ] Lean 4 语义建模与全称定理证明（Formal Semantics & Proofs）
- [ ] 法学复核、立法技术与双语研究文档（Doctrinal Review & Bilingual Docs）
- [ ] 仓库基建、自动化脚本与测试（Tooling, CI & Tests）

## 合入前核查清单 / Pre-Review Checklist
- [ ] **法条原文逐字核对**：所有法条引文均逐字核对自 `corpus/*.md` 或权威官方数据源，无编造或篡改；诚实区分立法瑕疵（`legislativeDefect`）、解释空白（`interpretiveGap`）与有意留白（`constructiveLeave`）
- [ ] **生成文件与第一期归档隔离**：未手动修改 `CnLaw/Generated/`、`reports/`、`results/`；第二阶段增量严格位于 `<!-- phase:v0.2 -->` 下方且保持第一期研究报告归档零预期外改动
- [ ] **职责分离（Dev vs Public）**：若为工程/形式化开发 PR，**未混入**图文公众报告（`site/public/`）
- [ ] **纯内核与公理审计**：`CnLaw/` 与 `Main.lean` 不包含 `sorry`、`admit`、`native_decide`、自定义 `axiom` 或全局 `maxRecDepth`；全部公开定理均已登记至 `CnLaw/AxiomAudit.lean`
- [ ] **换行与本地全量核验（LF）**：文件均为 LF (`\n`) 换行；以下命令已在本地全部通过：
  - `python scripts/build_skeleton.py --check`
  - `python scripts/build_site.py --check`
  - `python scripts/sync_contributors.py --check`
  - `python scripts/verify.py`
- [ ] **文档与审计日志同步**：涉及新增模型或规则边界时，已同步更新 `docs/findings-for-public.md`、`docs/legal-mapping.md`（及 `docs/en/` 英文版）并重新运行 `python scripts/build_site.py`（审查收敛后将一并计入 `docs/audit-log.md`）

## 维护者审查 / Maintainer review

由一名独立审查者在 PR 记录三个维度的发现、所审提交及复核结论。涉及项目取舍时，链接人类维护者的决定。
One independent reviewer records findings across the three dimensions, the reviewed commit and the verdict. Link the human maintainer’s decision for project-level choices.
