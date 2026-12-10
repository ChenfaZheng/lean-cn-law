# Roadmap for formalizing PRC written law

The goal is to cover the full body of PRC written law. Researchers should be able to compare a statute, its implementing interpretations and a proposed amendment, then trace each result to its text and proof. Work proceeds in parallel by provision, tool or research question. See the [current research report](../../site/en/research/phase-2.html) for merged results and the [pilot archive](../../site/en/research/phase-1.html) for the original study.

## Claim a contribution

Search [open issues](https://github.com/YinkaiYu/lean-cn-law/issues) and [pull requests](https://github.com/YinkaiYu/lean-cn-law/pulls) by statute, article or finding ID. Describe your deliverable, dependencies and acceptance example in the existing discussion, or open an issue for unclaimed work. Claim one provision within a row below. Contributors working on the same provision can divide source verification, Lean modeling and doctrinal review. Link the implementation PR to track progress.

## Parallel work

| Work | First deliverable to claim | Acceptance evidence |
|---|---|---|
| Corpus coverage | Restore the income tax schedules. Independently ingest the remaining Civil Code books, starting with targets of existing cross-book references. [#27](https://github.com/YinkaiYu/lean-cn-law/issues/27) | Check tables, numbering and effective dates against the official edition. Update fingerprints and locate the source from the regenerated skeleton. Report textual and semantic coverage separately. |
| Findings and corrections | Check one finding against current interpretations or review premises in an existing implementation. [Succession correction](https://github.com/YinkaiYu/lean-cn-law/pull/25) · [Employment renewal PR](https://github.com/YinkaiYu/lean-cn-law/pull/33) · [#19](https://github.com/YinkaiYu/lean-cn-law/issues/19) · [#21](https://github.com/YinkaiYu/lean-cn-law/issues/21) | Map the provision to model assumptions, theorem and applicable interpretation. Explain why the finding stands, narrows or is withdrawn. Link the current record and bilingual account. |
| Civil, commercial and criminal rules | Claim a boundary review of existing work. How do the two Article 87 proposals distinguish a missing roster from confirmed absence of claims? Which inputs distinguish competing mortgage-priority or sentencing calculations? [Other reorganization conditions](https://github.com/YinkaiYu/lean-cn-law/pull/23) · [Reorganization](https://github.com/YinkaiYu/lean-cn-law/pull/22) · [Mortgages](https://github.com/YinkaiYu/lean-cn-law/pull/31) · [Sentencing](https://github.com/YinkaiYu/lean-cn-law/pull/32) | Identify factual inputs, applicable edition and discretionary judgments. Supply a universal property and a boundary example distinguishing two possible calculations. |
| References and temporal validity | Prototype a versioned locator using an inserted article and a partial repeal, then extend to legislative authority and conflict rules. [Architecture issue #14](https://github.com/YinkaiYu/lean-cn-law/issues/14) | Locate the provision on both sides of an amendment. Demonstrate separately a date query and applicability to a case. Agree on the interface before migrating the generator. |
| Data exchange | Submit one real finding and a field mapping between the [local schema](../../results/SCHEMA.md) and the [Lexifina schema](https://github.com/lexifina/lean-us-law/blob/07d1dc154aefdea4e156a0fdb794ed8ac71d43cc/results/SCHEMA.md). | Check id, provision_id, basis and lean_decl. Document how Chinese citations, legal classifications, upstream-only fields and missing values survive exchange. Show what a reader can recover from the sample. |
| Amendment testing and legal AI | Select an official draft edition or an attributed research proposal. Reuse the current rule’s inputs and properties. Give a legal AI client a query example that returns the edition, premises and theorem reference. | Reproduce both versions on identical inputs. Identify conclusions changed or preserved by the amendment and judgments supplied by the caller. |

Extend from the Civil Code to national statutes, administrative regulations and judicial interpretations using the same units of work. An official, addressable text can land before its cross-references and semantic proofs. Candidate counterexamples from boundary searches should be checked in Lean and submitted for doctrinal review.

## First research cycle (11–24 December 2026)

- **Week one: assemble the sample.** Corpus contributors and legal reviewers work in parallel on one official schedule and one existing finding. Formalization contributors select a positive property and a suspected counterexample and record editions, inputs and proof locations. Paper authors can draft the research questions, selection method and related work.
- **Week two: reproduce and write.** A second contributor runs the examples at a pinned commit. Count provisions ingested, properties proved and findings reviewed as separate measures, including narrowed or withdrawn findings. Deliver methods, results, limitations, reproduction commands and a dataset revision. Once these are ready, a human maintainer can decide on submission while domain coverage continues.

## Tracking work and versions

Issues identify owners, scope and acceptance criteria. PRs record implementation, review and merge. Research reports retain their original series and links. A reproducible experiment identifies the Git commit, Lean toolchain and corpus editions.

**Release proposal for maintainer confirmation.** Group an independently usable increment in a GitHub milestone. Once accepted, tag the verified commit vX.Y.Z and publish a Release. Use patch increments for corrections and compatible fixes, minor increments for compatible additions to coverage, models or exports, and major increments for incompatible changes to a promised interface. Release notes identify corpus editions, changed public findings and migration steps. The first tag and the list of stable interfaces are decisions for the release proposal.
