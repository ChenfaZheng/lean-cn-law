# 参与贡献指南（Contributing to `lean-cn-law`）

无论您是**法学研究者、立法工作者、法官、律师、财税/HR 从业者**，还是 **Lean 4 形式化工程师 / Python 开发者**，都非常欢迎参与共建！
本仓库采用**双轨并行贡献机制**——**法律人完全不需要会写一行代码，也可以做出最核心的贡献**。

---

## 轨道 A：法律 / 法学 / 实务界贡献指南（零代码门槛）

法律形式化的上限，取决于法学界对条文语义、司法解释与立法本意的准确把握。您可以通过提交 Issue 或编辑 Markdown 文档参与：

1. **提交疑似法律逻辑漏洞或条文冲突线索**
   - 使用 [法律漏洞 / 冲突线索模板](.github/ISSUE_TEMPLATE/legal-loophole.md) 提交 Issue；
   - 只需写明：**相关法条原文 + 触发场景（具体数字或亲属/合同情形）+ 实务影响 + 您的修法/司法解释建议**；
   - 形式化工程师会将其编码进 Lean 4 并尝试构造数学反例或全称补丁证明。
2. **对现有模型做“法条忠实性”对抗性审核**
   - 审阅 [`docs/findings-for-public.md`](docs/findings-for-public.md) 与 [`docs/amendment-proposals.md`](docs/amendment-proposals.md)；
   - 使用 [法条核对与法学复核模板](.github/ISSUE_TEMPLATE/legal-review.md) 指出：
     - 哪些问题其实已被最高法司法解释/会议纪要填补；
     - 哪些属于立法者刻意保留的自由裁量“有意留白”，不应标为缺陷；
     - 修法建议草案是否符合我国立法技术规范与体系自洽。
3. **提议下一批待形式化的中国法律**
   - 使用 [新增法规建议模板](.github/ISSUE_TEMPLATE/new-statute.md)，优先推荐强计算型（税收、社保、金融合规）或强结构型（《公司法》《企业破产法》《民法典》担保顺位、《刑法》总则）法律法规。

---

## 轨道 B：Lean 4 / 工程开发者贡献指南

### 1. 环境准备

- Python 3.10+
- [elan](https://github.com/leanprover/elan)（本仓库自动锁定 `leanprover/lean4:v4.36.0`）
- Windows 用户建议在 **WSL2 (Ubuntu)** 中安装 `elan` 并编译（仓库脚本 `scripts/verify.py` 会自动桥接 WSL）。

### 2. 开发与提交流程

```sh
git clone https://github.com/YinkaiYu/lean-cn-law.git
cd lean-cn-law
python scripts/verify.py
```

提交 PR 前请确认满足以下清单（详见 `.github/PULL_REQUEST_TEMPLATE.md`）：
- 新增或修改法条引用时，必须对照 `corpus/*.md` 逐字核对；
- `CnLaw/` 与 `Main.lean` 不包含任何 `sorry`、`admit` 或自定义 `axiom`；
- 已重新运行 `python scripts/build_skeleton.py` 并通过 `--check`；
- `python scripts/verify.py` 全量通过（含 `lake build`、`lake exe cnlaw-audit` 与 `AxiomAudit.lean`）；
- 若涉及实务结论或新发现，请同步更新 `docs/findings-for-public.md` 与 `docs/amendment-proposals.md`。
