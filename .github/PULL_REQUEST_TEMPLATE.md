## 变更摘要
请简要说明本 PR 的实用目的（如新增法律骨架、形式化新漏洞、补充法学审核或修法草案）。

## 核查清单（Checklist）
- [ ] 所有法条引文均逐字核对自 `corpus/*.md` 或权威官方数据源，未编造或篡改条文
- [ ] 未手动编辑 `CnLaw/Generated/`、`reports/` 或 `results/`，如已更新则已重新运行 `python scripts/build_skeleton.py`
- [ ] `CnLaw/` 与 `Main.lean` 不包含 `sorry`、`admit` 或自定义 `axiom`
- [ ] 已在本地运行 `python scripts/verify.py` 且全部通过（包含 `lake build`、`cnlaw-audit` 与 `AxiomAudit.lean`）
- [ ] 如涉及新漏洞或修法建议，已同步更新 `docs/findings-for-public.md` 与 `docs/amendment-proposals.md`
