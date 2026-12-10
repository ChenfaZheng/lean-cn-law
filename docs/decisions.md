# 项目决策记录 · Project Decisions

本文件沉淀由**人类维护者**正式拍板、对后续架构、审查流程、公开定性或外部兼容性具有约束力的关键决定。每条记录写明**日期、决定内容、核心理由、适用范围与讨论出处**；后续新决定取代旧决定时互相链接。尚未拍板的方案继续留在对应 Issue 或 PR 中讨论。

This log records confirmed choices made by **human maintainers** that shape architecture, review workflow, public classifications, or external compatibility. Each entry states the **date, decision, rationale, scope, and source discussion**; superseding decisions link back to prior entries. Open proposals remain in their respective Issues or PRs.

---

## 2026-12-11 · 单审三维独立审查与人类维护者决策机制 / Single-Reviewer 3D Audit & Human Maintainer Decisions

- **决定（ZH）**：将实质性 PR 的对抗性审查由“三路独立子智能体并行”调整为**一名独立只读审查者（或单个独立子智能体）同步覆盖法定原文忠实度、形式化与工程严谨性、立法技术与双语表达三个维度**，迭代整改至 `VERDICT: CONVERGED` 后合入；同时明确凡涉及项目方向、公开发现定性、稳定接口/生态兼容及发版投稿的重大取舍，必须向人类维护者提问并在此沉淀理由。
- **Decision (EN)**: Streamline substantive PR audits from three separate parallel reviewers to **one independent read-only reviewer (or single subagent) covering all three dimensions**—statutory fidelity, formalization & engineering rigor, and legislative technique & bilingual communication—iterating to `VERDICT: CONVERGED`; escalate project-scope, public-classification, interface/ecosystem-compatibility, and release/publication choices to human maintainers and log confirmed rationale here.
- **理由 / Rationale**：显著加快高并发社区 PR 的合入节奏并降低协作开销，同时保持全量核验与三个维度的完整审查覆盖；将人类维护者的方向性判断持久化，方便跨会话与多协作者保持一致。
- **适用范围 / Scope**：自 PR #35 合入起生效，具体执行细则见 [`docs/maintainer-playbook.md`](maintainer-playbook.md)（[English](en/maintainer-playbook.md)）；既有历史审计日志保持原貌。
