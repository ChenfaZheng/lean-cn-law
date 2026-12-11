import CnLaw.Kernel.TextPosition
import CnLaw.Generated.EditionHistory
import CnLaw.Generated.CorpusDigests
import CnLaw.Generated.SkeletonProofs
import CnLaw.Generated.DatedReferenceData

namespace CnLaw.CorpusPosition

/-- All current and archived statutes verified in this checkout. -/
def allCheckedStatutes : List Statute :=
  Generated.allStatutes ++ Generated.EditionHistory.archivedStatutes

/-- Pin a location in this checkout. Look up the section in the generated
corpus before validating its paragraph, including for supplied or stale Locs. -/
def pin (l : Loc) : Option TextPosition := do
  let statute ← Generated.allStatutes.find? (fun s => s.id == l.sec.lawId)
  let sec ← statute.sections.find? (fun s => s.articleId == l.sec.articleId)
  TextPosition.ofLoc? Generated.corpusDigest? { l with sec := sec }

/-- Pin an article, paragraph, item, subitem or deeper node in a current or archived source. -/
def pinPath (corpusId : String) (article : ArticleId) (path : StructuralPath) : Option TextPosition := do
  let statute ← allCheckedStatutes.find? (fun s => s.id == corpusId)
  let sec ← statute.sections.find? (fun s => s.articleId == article)
  TextPosition.ofPath? Generated.corpusDigest? sec path

/-- Resolve a dated edition first, then check the actual article and path in that source. -/
def pinAt (instrument : String) (day : Edition.Day) (article : ArticleId) (path : StructuralPath) :
    Option TextPosition := do
  let .unique v := Edition.lookup Generated.EditionHistory.versions instrument day | none
  pinPath v.corpusId article path

/-- Query text validity for any pinned position (article, paragraph, item, subitem or deeper)
on a calendar day. Verifies the snapshot digest and structural existence first, then applies
explicit inheritance from enclosing scopes and local partial-repeal/commencement overrides.
Text validity is kept separate from case-specific intertemporal applicability. -/
def resolveAt (p : TextPosition) (d : DatedReference.Day) : DatedReference.ValidityAnswer :=
  p.resolveValidity Generated.corpusDigest? allCheckedStatutes
    DatedReference.Generated.provisionWindows d

/-- Legacy article/paragraph-only window lookup adapter, retained for migration compatibility. -/
def resolveLegacyAt (p : TextPosition) (d : DatedReference.Day) : DatedReference.Answer :=
  match p.datedTarget? Generated.corpusDigest? with
  | some target => DatedReference.resolve DatedReference.Generated.windows target d
  | none => .unknownTarget

/-- Every determined answer from `resolveAt` is backed by digest verification, structural
existence in `allCheckedStatutes`, a matching window in `provisionWindows`, matching
interval status, and accurate direct-vs-inherited provenance. -/
theorem resolveAt_determined_sound
    {p : TextPosition} {d : DatedReference.Day}
    {st : DatedReference.ValidityStatus} {basis : DatedReference.ValidityBasis}
    (h : resolveAt p d = .determined st basis) :
    Generated.corpusDigest? p.corpusId = some p.sha256 ∧
    (∃ statute ∈ allCheckedStatutes, statute.id = p.corpusId ∧
      ∃ sec ∈ statute.sections, sec.articleId = p.article ∧ sec.hasPath p.path = true) ∧
    basis.window ∈ DatedReference.Generated.provisionWindows ∧
    basis.window.scope.covers p.corpusId p.article p.path = true ∧
    basis.window.statusAt d = st ∧
    basis.isDirect = basis.window.scope.isExact p.corpusId p.article p.path :=
  TextPosition.resolveValidity_determined_sound h

/-- Article 17-1 is an article in its own right; Article 17 paragraph 1 has a
different article identifier and a one-step paragraph path. -/
theorem criminal_inserted_article_and_paragraph :
    (pin ⟨Generated.CriminalLawGeneral.sec_17_1, "", none⟩).map
        (fun p => (p.article, p.path)) = some (⟨17, 1⟩, []) ∧
    (pin ⟨Generated.CriminalLawGeneral.sec_17, "1", some 0⟩).map
        (fun p => (p.article, p.path)) = some (⟨17, 0⟩, [1]) := by decide

/-- Article 32(1) of Labor Disputes Interpretation I is partially repealed starting
1 September 2025 (direct provision override), while Article 32(2) and the article
root continue in force by explicit inheritance from the instrument window. -/
theorem labor_partial_repeal :
    let query := fun path index day =>
      (pin ⟨Generated.LaborDisputeInterp1.sec_32, path, some index⟩).map
        (fun p => resolveAt p day)
    let rootQuery := fun day =>
      (pin ⟨Generated.LaborDisputeInterp1.sec_32, "", none⟩).map
        (fun p => resolveAt p day)
    let first : DatedReference.ProvisionWindow :=
      ⟨.provision "labor_dispute_interp1" ⟨32, 0⟩ [1], 20210101, some (20250901, .repealed)⟩
    let corpus : DatedReference.ProvisionWindow :=
      ⟨.corpus "labor_dispute_interp1", 20210101, none⟩
    query "1" 0 20201231 = some (.determined .notYetInForce (.direct first)) ∧
    query "1" 0 20250831 = some (.determined .inForce (.direct first)) ∧
    query "1" 0 20250901 = some (.determined .repealed (.direct first)) ∧
    query "2" 1 20250901 = some (.determined .inForce (.inherited corpus)) ∧
    rootQuery 20250901 = some (.determined .inForce (.inherited corpus)) := by decide

/-- The four printed subitems of Income Tax Implementation Regulations Art. 6(1)(5)
include subitem four. A fifth subitem and a nonexistent item are absent. -/
theorem income_tax_subitem_path :
    (pinPath "income_tax_impl" ⟨6, 0⟩ [1, 5, 4]).map TextPosition.path = some [1, 5, 4] ∧
    pinPath "income_tax_impl" ⟨6, 0⟩ [1, 5, 5] = none ∧
    pinPath "income_tax_impl" ⟨6, 0⟩ [1, 10] = none := by decide

/-- Deep structural path `[1, 5, 4]` in Income Tax Implementation Regulations Art. 6
resolves cleanly via explicit corpus-level inheritance rather than returning unknownTarget
or silently fabricating subitem-level evidence; nonexistent paths and mismatched digests
are explicitly rejected. -/
theorem income_tax_subitem_validity :
    let corpusWin : DatedReference.ProvisionWindow :=
      ⟨.corpus "income_tax_impl", 20190101, none⟩
    let forgedMissing : TextPosition :=
      ⟨"income_tax_impl",
        "a446e421817436caf81febc10edf2b320f9a74a7c30779f57624f47803003b43",
        ⟨6, 0⟩, [1, 5, 5]⟩
    let forgedDigest : TextPosition :=
      ⟨"income_tax_impl", "0000", ⟨6, 0⟩, [1, 5, 4]⟩
    (pinPath "income_tax_impl" ⟨6, 0⟩ [1, 5, 4]).map (fun p => resolveAt p 20181231) =
      some (.determined .notYetInForce (.inherited corpusWin)) ∧
    (pinPath "income_tax_impl" ⟨6, 0⟩ [1, 5, 4]).map (fun p => resolveAt p 20190101) =
      some (.determined .inForce (.inherited corpusWin)) ∧
    (pinPath "income_tax_impl" ⟨6, 0⟩ [1, 5, 4]).map (fun p => resolveAt p 20261210) =
      some (.determined .inForce (.inherited corpusWin)) ∧
    resolveAt forgedMissing 20261210 = .unknown .nonexistentPosition ∧
    resolveAt forgedDigest 20261210 = .unknown .unverifiedDigest := by decide

/-- Article 57 in the law of 2007 applies as a text version until 30 June 2013.
Its successor contains four new items. Contract-specific transitions are separate. -/
theorem labor_amendment_cutover :
    (pinAt "labor_contract_law" 20121228 ⟨57, 0⟩ []).map TextPosition.corpusId =
      some "labor_contract_law_2007" ∧
    (pinAt "labor_contract_law" 20130630 ⟨57, 0⟩ []).map TextPosition.corpusId =
      some "labor_contract_law_2007" ∧
    pinAt "labor_contract_law" 20130630 ⟨57, 0⟩ [1, 1] = none ∧
    (pinAt "labor_contract_law" 20130701 ⟨57, 0⟩ [1, 4]).map TextPosition.corpusId =
      some "labor_contract_law" := by decide

/-- Historical edition validity distinguishes notYetInForce, inForce, and superseded
across the 2007 -> 2012 Labor Contract Law cutover, including deep item paths. -/
theorem labor_2007_superseded_validity :
    let w2007 : DatedReference.ProvisionWindow :=
      ⟨.corpus "labor_contract_law_2007", 20080101, some (20130701, .superseded)⟩
    let w2012 : DatedReference.ProvisionWindow :=
      ⟨.corpus "labor_contract_law", 20130701, none⟩
    (pinPath "labor_contract_law_2007" ⟨57, 0⟩ []).map (fun p => resolveAt p 20071231) =
      some (.determined .notYetInForce (.inherited w2007)) ∧
    (pinPath "labor_contract_law_2007" ⟨57, 0⟩ []).map (fun p => resolveAt p 20130630) =
      some (.determined .inForce (.inherited w2007)) ∧
    (pinPath "labor_contract_law_2007" ⟨57, 0⟩ []).map (fun p => resolveAt p 20130701) =
      some (.determined .superseded (.inherited w2007)) ∧
    (pinPath "labor_contract_law" ⟨57, 0⟩ [1, 4]).map (fun p => resolveAt p 20130630) =
      some (.determined .notYetInForce (.inherited w2012)) ∧
    (pinPath "labor_contract_law" ⟨57, 0⟩ [1, 4]).map (fun p => resolveAt p 20130701) =
      some (.determined .inForce (.inherited w2012)) := by decide

/-- Arbitrary-depth child nodes can serve as verified citation targets via `PinnedRef`. -/
theorem pinned_deep_citation_example :
    (do
      let site ← pinPath "income_tax_law" ⟨2, 0⟩ [1]
      let target ← pinPath "income_tax_impl" ⟨6, 0⟩ [1, 5, 4]
      let ref : PinnedRef := ⟨site, target, "个人所得税法实施条例第六条第一款第五项第四目"⟩
      pure (ref.validIn Generated.corpusDigest? allCheckedStatutes)) = some true := by decide

/-- Provision-level resolution distinguishes expired rules, partial delayed commencement,
deep child inheritance of a paragraph repeal, missing validity data, and conflicts. -/
theorem provision_validity_cases :
    let corpus : DatedReference.ProvisionWindow :=
      ⟨.corpus "demo_law", 20210101, none⟩
    let delayed : DatedReference.ProvisionWindow :=
      ⟨.provision "demo_law" ⟨5, 0⟩ [1], 20210701, none⟩
    let expiring : DatedReference.ProvisionWindow :=
      ⟨.provision "demo_law" ⟨6, 0⟩ [1], 20210101, some (20240701, .expired)⟩
    let rows := [corpus, delayed, expiring]
    DatedReference.resolveProvision rows "demo_law" ⟨5, 0⟩ [1] 20210301 =
      .determined .notYetInForce (.direct delayed) ∧
    DatedReference.resolveProvision rows "demo_law" ⟨5, 0⟩ [2] 20210301 =
      .determined .inForce (.inherited corpus) ∧
    DatedReference.resolveProvision rows "demo_law" ⟨6, 0⟩ [1, 2] 20240701 =
      .determined .expired (.inherited expiring) ∧
    DatedReference.resolveProvision rows "unknown_law" ⟨1, 0⟩ [] 20240701 =
      .unknown .missingValidityData ∧
    DatedReference.resolveProvision [corpus, corpus] "demo_law" ⟨1, 0⟩ [] 20240701 =
      .conflict := by decide

end CnLaw.CorpusPosition
