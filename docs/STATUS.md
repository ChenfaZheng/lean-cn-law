# 项目状态与文档分工

**快照日期**：2026 年 12 月 11 日 · **当前阶段**：第二阶段（v0.2） · [已核验主干快照 `71e161e`](https://github.com/YinkaiYu/lean-cn-law/tree/71e161e194c4b35f0a51675b1affca14294f3f35) · [English](en/STATUS.md)

---

## 一、主干核验快照

| 指标 | 数值 | 数据源 |
|---|---:|---|
| 官方规范文本 | **43 部** | `corpus/manifest.json` |
| 编号条文 / 无条号批复 | **2,422 条 + 1 份批复** | `reports/skeleton_audit.json` |
| 体内有效互引 / 历史定位 | **594 处 + 1 处** | `CnLaw/Generated/SkeletonProofs.lean` |
| Lean 4 源码文件 / 公开定理 | **66 个文件 / 418 条定理** | `CnLaw/AxiomAudit.lean`（零 `sorry`、零 `maxRecDepth`） |
| 登记发现（`results/faults.json`） | **22 项** | [第二期研究报告](../site/research/phase-2.html) |

## 二、正在推进的重点工作

| 工作方向 | 关联讨论与 PR |
|---|---|
| 复核并修订《民法典》第 1121 条同时死亡推定模型 | [法学复核 #19](https://github.com/YinkaiYu/lean-cn-law/issues/19) · [模型修订 #25](https://github.com/YinkaiYu/lean-cn-law/pull/25) |
| 对照最新司法解释复核个税附表与破产法发现 | [四项复核意见 #27](https://github.com/YinkaiYu/lean-cn-law/issues/27) · [配套解释联核 #21](https://github.com/YinkaiYu/lean-cn-law/issues/21) |
| 破产重整分组表决、强制批准与担保物权清偿顺位 | [重整表决 #22](https://github.com/YinkaiYu/lean-cn-law/pull/22) · [强批条件 #23](https://github.com/YinkaiYu/lean-cn-law/pull/23) · [顺位选题 #34](https://github.com/YinkaiYu/lean-cn-law/issues/34) |
| 刑法数罪并罚扩展与劳动合同续订规则核验 | [数罪并罚 #32](https://github.com/YinkaiYu/lean-cn-law/pull/32) · [劳动合同续订 #33](https://github.com/YinkaiYu/lean-cn-law/pull/33) |

最新认领与进度以 [GitHub Issues](https://github.com/YinkaiYu/lean-cn-law/issues) 与 [PR 队列](https://github.com/YinkaiYu/lean-cn-law/pulls) 为准。

## 三、仓库文档体系分工

为避免长期规范与阶段性数字混杂，仓库文档按职责严格分层：

| 文档 | 定位与更新频率 |
|---|---|
| [`AGENTS.md`](../AGENTS.md) | **最高宪法与红线**（长期稳定，不写临时数字） |
| [`README.md`](../README.md) / [`README_EN.md`](../README_EN.md) | **公众门户、核心示范与 Q&A**（面向所有读者） |
| [`CONTRIBUTING.md`](../CONTRIBUTING.md) / [`docs/developer-guide.md`](developer-guide.md) / [`docs/maintainer-playbook.md`](maintainer-playbook.md) | **长期操作手册**（贡献流程、架构开发、审查与发版） |
| [`docs/ROADMAP.md`](ROADMAP.md) | **四阶段愿景与可认领任务清单**（随里程碑推进勾选） |
| [`docs/STATUS.md`](STATUS.md)（本页） | **阶段状态快照**（在里程碑交付、勘误或发版时刷新） |
| [`docs/decisions.md`](decisions.md) | **人类维护者决策记录**（沉淀架构、定性与兼容性取舍） |
| `site/research/phase-1.html` / [`docs/audit-log.md`](audit-log.md) | **已归档研究报告与历史审查日志**（归档快照不可篡改） |

## 四、版本发布与复现说明

- **版本控制**：里程碑交付使用 GitHub Milestone 聚合验收项，在已核验的 `main` 提交上打语义化标签——`v0.x.0` 标记新法域或新能力增量，`v0.x.y` 标记勘误或模型修正，待底座成熟后发布 `v1.0.0`（首个正式标签与兼容性承诺由人类维护者决定）。
- **学术复现**：引用或复现研究结论时，请同时注明对应的 Git 提交哈希与语料版本。
