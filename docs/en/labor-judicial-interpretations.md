# Labor and public-institution disputes: additional judicial interpretations

This extension follows the Phase-1 pilot and does not change the published historical pilot totals. It adds 96 numbered articles plus one document containing two numbered sections (“一、” and “二、”), neither of which is an article. That document uses a single internal `#body` node and two section locations.

## Documents and provenance

| Instrument | Version and effective date | Official source | Corpus |
|---|---|---|---|
| Labor Dispute Interpretation (I) | SPC Interpretation [2020] No. 26, effective 2021-01-01; preserves the promulgated historical wording | [SPC](https://www.court.gov.cn/zixun/xiangqing/282121.html) | [54 articles](../../corpus/labor_dispute_interp1.md) |
| Labor Dispute Interpretation (II) | SPC Interpretation [2025] No. 12, effective 2025-09-01 | [SPC](https://www.court.gov.cn/fabu/xiangqing/472691.html) | [21 articles](../../corpus/labor_dispute_interp2.md) |
| Public-Institution Full-time Study Service Period Reply | SPC Interpretation [2026] No. 14, effective 2026-07-30 | [SPC](https://www.court.gov.cn/fabu/xiangqing/507301.html) | [Unnumbered body with two sections](../../corpus/public_institution_service_reply.md) |
| Civil-Trial Trade Union Law Interpretation | SPC Interpretation [2003] No. 11, as republished under [2020] No. 17, revision effective 2021-01-01 | [SPC republication](https://www.court.gov.cn/zixun/xiangqing/282621.html) | [8 articles](../../corpus/trade_union_law_interp.md) |
| Provisions on Work Injury Insurance Administrative Cases | SPC Interpretation [2014] No. 9, effective 2014-09-01 | [SPC](https://www.court.gov.cn/fabu/xiangqing/6775.html) | [10 articles](../../corpus/work_injury_admin_interp.md) |
| Provisions on Public-Institution Personnel Disputes | SPC Interpretation [2003] No. 13, effective 2003-09-05 | [Jilin human resources department republication](https://hrss.jl.gov.cn/ldgx/tjzc/201608/t20160823_2400001.html), [official gazette scan](https://wb.flk.npc.gov.cn/sfjs/PDF/6b998f9a96c6466692ce4a76e1f7002d.pdf) | [3 articles](../../corpus/public_institution_personnel_interp.md) |

The trade-union interpretation retains its printed references. For an independent human crosswalk, the topics in old Articles 18, 42, 43 and 52 appear in Articles 19, 43, 44 and 53 of the [2021-revised Trade Union Law](https://www.sdcourt.gov.cn/jningweisfy/385991/385992/8091677/index.html). This does not resolve applicability or bind old citations to later numbers.

## What the executable rules verify

- **Version status:** Interpretation (II), Art. 21 repeals only Interpretation (I), Art. 32(1) on 2025-09-01. The original text remains locatable, and that express repeal is classified separately from references proved live in the current corpus snapshot. The second paragraph is not included in the express repeal. These dates describe the instruments, not which rule governs a particular pending case.
- **Wages on continued performance:** Art. 18 tests a total in fen from normal wages independently supplied for the legally determined period. It computes no final amount for shared fault, and neither decides the period nor treats no amount as denial of wages.
- **Social insurance:** Art. 19 distinguishes invalidity of a waiver from termination compensation on the statutory ground and from return of contribution compensation after lawful back payment. It does not infer entitlement from the mere existence of a waiver.
- **Limitation defense:** Art. 20 separates the late first- or second-instance defense, the exception where new evidence proves expiry, and the bar on an unpreserved retrial defense. The evaluator does not calculate limitation periods or weigh evidence.
- **Public-institution service period:** The 2026 reply does not allow the modeled challenges solely under Labor Contract Law Arts. 22 and 25 or an automatic training-cost cap. An unreasonable period or clearly disproportionate penalty still requires assessment. Art. 96's special-rule/fallback selection is distinct; the model requires the scope of the reply to have already been established.
- **Work injury liability and recovery:** Art. 3(1)(iv)–(v) distinguishes the transferring hiring unit and the name-lending unit. Art. 3(2) distinguishes possible recovery by the paying unit or social insurance agency. The model does not identify the final debtor or amount, infer an employment relationship, or decide whether an injury qualifies.

See the [Lean model](../../CnLaw/Semantics/LaborDispute.lean) and [axiom audit](../../CnLaw/AxiomAudit.lean). These narrow conditional rules make no new legislative-defect claim.

## Reproducibility and cross-check

The extractor scopes the official normative wording, excluding news releases, unrelated instruments in omnibus republished texts, web footers and linked cases. It preserves non-whitespace characters and their order. Independent hashes pin the official body in the source specification and the repository file in the corpus manifest. Four available mirrors agree on normalized article wording; the work-injury mirror folds the last article into the preceding article, so the explicitly numbered SPC original controls. The original official reply ends after “二、”, before the page's related-links section.
