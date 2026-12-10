# `results/` 数据表字段说明（对齐 `lexifina/lean-us-law` `results/SCHEMA.md`）

本目录的 CSV / JSONL / JSON 表格由 `scripts/build_skeleton.py` 自动生成并经 `--check` 校验同步。

[跨库定位与发现表交换 / Cross-repository lookup and exchange](../docs/external-identifiers.md)

## 1. `faults.csv` / `faults.json` / `faults.jsonl` 与 `by-family/*.csv`

| 列名 | 类型（JSON） | 含义 |
|---|---|---|
| `id` | `string` | 缺陷稳定 ID（由 seed 生成的 12 位 SHA-1 十六进制前缀） |
| `family` | `string` | 五大缺陷家族：`reference` / `numbering` / `wording` / `logic` / `outdated` |
| `kind` | `string` | 缺陷细分类型：`non-monotone-cliff`、`step-jump`、`option-trap`、`ambiguity-or-gap`、`boundary-gap`、`penalty-inversion`、`asymmetric-default`、`partial-order-deadlock`、`cross-statute-mismatch`、`judicial-split`、`dangling-ref` 等 |
| `basis` | `string` | 模型或结构命题的证据基础：`proved`（Lean 4 内核定理证明）、`mechanical`（结构扫描）、`reading`（法条精读复核） |
| `taxonomy` | `string` | 原登记法学定性：`legislativeDefect`（立法技术瑕疵）、`interpretiveGap`（司法解释、行政解释或征管细则待填补空白）、`constructiveLeave`（有意留白 / 制度性阶梯与不对称设计） |
| `reviewStatus` | `string` | 法学复核状态。confirmed 表示沿用已确认的定性，underReview 表示该定性待复核。 |
| `citation_zh` | `string` | 中文法定条文/政策引用（如《劳动合同法》第四十七条第二款） |
| `provision_id` | `string` | 规范化条文路径（如 `/cn/law/labor_contract_law/art47/p2` 或 `/cn/norm/...`） |
| `words` | `string` | 所依据的官方条文原文摘录 |
| `target_citation` | `string` | 关联条文引用（若无则为空） |
| `explanation_zh` | `string` | 面向中国法律界与公众的一句话问题说明 |
| `explanation_en` | `string` | 英文简要说明 |
| `lean_decl` | `string` | 对应的 Lean 4 定理声明全名 |
| `lean_file` | `string` | 对应的 Lean 4 源码路径 |
| `featured` | `boolean`（CSV 中为 `"true"`/`"false"`） | 是否为重点展示案例 |

旧版本缺少 `reviewStatus` 时按当时的已登记定性（`confirmed`）读取。当前展示与按类别筛选应先选择 `confirmed`，再按 `taxonomy` 分类；`underReview` 单列待复核。完整登记表保留两类记录和稳定 ID，按家族导出及汇总只含已确认定性。

For older exports, treat a missing `reviewStatus` as `confirmed` for that historical snapshot. Filter on `confirmed` before grouping by `taxonomy`. `underReview` preserves the original classification and proof while the legal assessment is reconsidered.

## 2. `summary.csv` 与 `summary.json`

- `summary.csv`：按 `(family, kind, basis)` 分组统计的缺陷计数表，含 `family`、`kind`、`basis`、`count` 四列。
- `summary.json`：全量登记数见 `total_registered`，待复核数见 `under_review`。其余字段统计已确认定性的记录，包括 `total_faults`、`proved`、`mechanical`、`reading`，`by_taxonomy`（含 `legislativeDefect`、`interpretiveGap`、`constructiveLeave` 整数计数），以及 `breakdown`（与 `summary.csv` 对应的分组对象数组，`count` 为整数）。
