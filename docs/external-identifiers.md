# 跨库定位与发现表交换 / Cross-repository lookup and exchange

### 从发现定位到具体条文

以 `abea91320860` 为例，本库的 `/cn/law/labor_contract_law/art47/p2` 指向劳动合同法第 47 条第 2 款。取 [manifest](../corpus/manifest.json) 中该文本的 SHA-256、`ArticleId` 的普通条号 47 与路径 `[2]`，即可给出本库的版本化位置。其对应的整部本地 Markdown 文本摘要为 `cb6a849c083e0464424b755966ed0f9e1d1e2838b7a6a403de567d6987101428`。

在 lexifina/china-law 的固定提交中，以 manifest 的 `china_law_path` 定位法律，再打开条文文件。劳动合同法版本目录列出 2008-01-01、2013-07-01 两个施行节点。本例对应后者。对第 47 条去掉 Markdown 标题、条号与排版空白后，逐字比较两库的三款正文，相同的 208 个字符按 UTF-8 计算 SHA-256 得 `5638480c99670064fd0b7d6c669fc64b574122e2277b3c8f2ebcc8f2face92b1`。条文快照再配上第二款位置，即可反向找到本库该项发现。增设条、重编号或段落层级不同的文本须另行核对对应条目。[固定版本目录](https://github.com/lexifina/china-law/blob/8cfb75cfc5f3fb8a27e225d57c8d5203f5c9c90f/法律/劳动合同法/README.md) · [上游第 47 条](https://github.com/lexifina/china-law/blob/8cfb75cfc5f3fb8a27e225d57c8d5203f5c9c90f/法律/劳动合同法/第047条.md) · [本库原文](../corpus/labor_contract_law.md)

For the 2013-07-01 edition, all three paragraphs of Labor Contract Law Art. 47 match the pinned upstream article after excluding headings and layout whitespace. The corpus digest identifies the local document. The upstream commit and article path identify the external snapshot. Paragraph 2 selects the cited text within it.

### 两条真实记录如何读取

| 比对字段 | lean-cn-law | lean-us-law |
|---|---|---|
| 数据集内标识 `id` | `abea91320860` | `eb43df64fbc3` |
| `family` / `kind` / `basis` | `logic` / `non-monotone-cliff` / `proved` | `reference` / `danglingRef` / `proved` |
| `provision_id` | `/cn/law/labor_contract_law/art47/p2` | `/us/cfr/t1/s21.45` |
| 可读引注 | `citation_zh`，劳动合同法第47条第2款 | `citation`，1 CFR 21.45 |
| `lean_decl` | `CnLaw.Semantics.LaborContract.severance_non_monotone_cliff` | `UsLaw.Faults.Cfr.DanglingRef.F174.f_eb43df64fbc3` |

合并读取时以“仓库、提交、ID”作为定位键，保留原行。两边共享 `id`、`family`、`kind`、`basis`、`provision_id`、`words` 与证明位置。展示引注和说明时，分别取中方的 `citation_zh` 与 `explanation_zh` / `explanation_en`，美方的 `citation` 与 `explanation`。中方的 `taxonomy`、`reviewStatus` 保留原值，美方无这些字段，在这两个维度留空。以原始键和值回写到相应数据集，才能保留本国特有字段。[本库 JSONL](../results/faults.jsonl) · [美方固定版字段表](https://github.com/lexifina/lean-us-law/blob/07d1dc154aefdea4e156a0fdb794ed8ac71d43cc/results/SCHEMA.md) · [美方同版 JSONL](https://github.com/lexifina/lean-us-law/blob/07d1dc154aefdea4e156a0fdb794ed8ac71d43cc/results/faults.jsonl)

Read both rows using their original keys. Preserve the full source row and record its repository and revision. An imported US finding carries its own evidence basis. The Chinese legal taxonomy and review status apply only where the source supplies them.

### 国家标准编码的接入位置

GB/T 47277-2026《数字化法律法规库 编码规则及数据元》于 2026-10-01 实施。全国标准信息公共服务平台的项目说明区分文件码、内容码与组合码，分别定位文件及其内容。取得外部数据库提供的标准码后，按“标准及版本、外部码、本库文本摘要与条文路径、出处”登记关联。第 47 条例子实际核对到的外部标识是 Git 提交和条文路径，两个库都未为这次比对提供可核实的国标码。[现行国家标准](https://openstd.samr.gov.cn/bzgk/std/newGbInfo?hcno=1268B4207AA570B873C65A92448DB830) · [标准项目的编码与数据元说明](https://std.samr.gov.cn/gb/search/gbDetailed?id=0484C1C2FB8F6AD2E06397BE0A0A3835)

GB/T 47277-2026 took effect on 1 October 2026. An external identifier can be associated with a local version and structural path once the issuing database, standard edition and code are known. Legal effect and case applicability continue to depend on the relevant enactments and facts.
