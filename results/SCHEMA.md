# `results/` 数据表字段说明（对齐 `lexifina/lean-us-law` `results/SCHEMA.md`）

本目录的 CSV / JSONL / JSON 表格由 `scripts/build_skeleton.py` 自动生成并经 `--check` 校验同步。

| 列名 | 含义 |
|---|---|
| `id` | 缺陷稳定 ID（由 seed 生成的 12 位 SHA-1 十六进制前缀） |
| `family` | 五大缺陷家族：`reference` / `numbering` / `wording` / `logic` / `outdated` |
| `kind` | 缺陷细分类型（如 `non-monotone-cliff`、`ambiguity-or-gap`、`judicial-split` 等） |
| `basis` | 证据基础：`proved`（Lean 4 内核定理证明）、`mechanical`（结构扫描）、`reading`（法条精读复核） |
| `taxonomy` | 法学实用甄别：`legislativeDefect`（立法技术瑕疵）、`interpretiveGap`（司法解释待填补空白）、`constructiveLeave`（有意留白） |
| `citation_zh` | 中文法定条文引用（如《劳动合同法》第四十七条第二款） |
| `provision_id` | 规范化条文路径（如 `/cn/law/labor_contract_law/art47/p2`） |
| `words` | 所依据的官方条文原文摘录 |
| `target_citation` | 关联条文引用（若无则为空） |
| `explanation_zh` | 面向中国法律界与公众的一句话问题说明 |
| `explanation_en` | 英文简要说明 |
| `lean_decl` | 对应的 Lean 4 定理声明全名 |
| `lean_file` | 对应的 Lean 4 源码路径 |
| `featured` | 是否为重点展示案例（`true` / `false`） |
