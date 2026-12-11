import CnLaw.Kernel.TextPosition
import CnLaw.Generated.EditionHistory
import CnLaw.Generated.CorpusDigests
import CnLaw.Generated.SkeletonProofs
import CnLaw.Generated.DatedReferenceData

namespace CnLaw.CorpusPosition

/-- Pin a location in this checkout. Look up the section in the generated
corpus before validating its paragraph, including for supplied or stale Locs. -/
def pin (l : Loc) : Option TextPosition := do
  let statute ← Generated.allStatutes.find? (fun s => s.id == l.sec.lawId)
  let sec ← statute.sections.find? (fun s => s.articleId == l.sec.articleId)
  TextPosition.ofLoc? Generated.corpusDigest? { l with sec := sec }

/-- Pin an article, paragraph, item or subitem in a current or archived source. -/
def pinPath (corpusId : String) (article : ArticleId) (path : List Nat) : Option TextPosition := do
  let statute ← (Generated.allStatutes ++ Generated.EditionHistory.archivedStatutes).find?
    (fun s => s.id == corpusId)
  let sec ← statute.sections.find? (fun s => s.articleId == article)
  TextPosition.ofPath? Generated.corpusDigest? sec path

/-- Resolve a dated edition first, then check the actual article and path in that source. -/
def pinAt (instrument : String) (day : Edition.Day) (article : ArticleId) (path : List Nat) :
    Option TextPosition := do
  let .unique v := Edition.lookup Generated.EditionHistory.versions instrument day | none
  pinPath v.corpusId article path

/-- Every returned position comes from the unique recorded edition and an existing
path in that edition. This selects text, not a case-specific applicable rule. -/
theorem pinAt_some_iff (instrument : String) (day : Edition.Day) (article : ArticleId)
    (path : List Nat) (position : TextPosition) :
    pinAt instrument day article path = some position ↔
      ∃ version, Edition.lookup Generated.EditionHistory.versions instrument day =
        .unique version ∧ pinPath version.corpusId article path = some position := by
  cases h : Edition.lookup Generated.EditionHistory.versions instrument day <;>
    simp [pinAt, h]

/-- Unknown instruments, dates outside recorded periods, conflicting editions,
and absent structural paths cannot produce a pinned position. -/
theorem pinAt_none_iff (instrument : String) (day : Edition.Day) (article : ArticleId)
    (path : List Nat) :
    pinAt instrument day article path = none ↔
      ∀ version, Edition.lookup Generated.EditionHistory.versions instrument day =
        .unique version → pinPath version.corpusId article path = none := by
  cases h : Edition.lookup Generated.EditionHistory.versions instrument day <;>
    simp [pinAt, h]

/-- Every current corpus has an edition record, including texts whose legislative
events have not been ingested. Historical intervals remain separately recorded. -/
theorem current_editions_registered (statute : Statute) (h : statute ∈ Generated.allStatutes) :
    ∃ version ∈ Generated.EditionHistory.versions,
      version.instrument = statute.id ∧ version.corpusId = statute.id := by
  have covered : Generated.allStatutes.all (fun s =>
      Generated.EditionHistory.versions.any (fun v =>
        v.instrument == s.id && v.corpusId == s.id)) = true := by decide
  have present := (List.all_eq_true.mp covered) statute h
  simpa only [List.any_eq_true, Bool.and_eq_true, beq_iff_eq] using present

/-- Query recorded time windows for the pinned text. A known position can still
have no window in the current corpus. -/
def resolveAt (p : TextPosition) (d : DatedReference.Day) : DatedReference.Answer :=
  match p.datedTarget? Generated.corpusDigest? with
  | some target => DatedReference.resolve DatedReference.Generated.windows target d
  | none => .unknownTarget

/-- Article 17-1 is an article in its own right; Article 17 paragraph 1 has a
different article identifier and a one-step paragraph path. -/
theorem criminal_inserted_article_and_paragraph :
    (pin ⟨Generated.CriminalLawGeneral.sec_17_1, "", none⟩).map
        (fun p => (p.article, p.path)) = some (⟨17, 1⟩, []) ∧
    (pin ⟨Generated.CriminalLawGeneral.sec_17, "1", some 0⟩).map
        (fun p => (p.article, p.path)) = some (⟨17, 0⟩, [1]) := by decide

/-- Article 32(1) expires at the start of 1 September 2025 while Article 32(2)
continues. Both positions come from the same generated skeleton. -/
theorem labor_partial_repeal :
    let query := fun path index day =>
      (pin ⟨Generated.LaborDisputeInterp1.sec_32, path, some index⟩).map
        (fun p => resolveAt p day)
    let first : DatedReference.Window := ⟨⟨"labor_dispute_interp1", 32, 0, 1⟩, 20210101, some 20250901⟩
    let second : DatedReference.Window := ⟨⟨"labor_dispute_interp1", 32, 0, 2⟩, 20210101, none⟩
    query "1" 0 20250831 = some (.unique first) ∧
    query "1" 0 20250901 = some .outsideKnownWindows ∧
    query "2" 1 20250901 = some (.unique second) := by decide

/-- The four printed subitems of Income Tax Implementation Regulations Art. 6(1)(5)
include subitem four. A fifth subitem and a nonexistent item are absent. -/
theorem income_tax_subitem_path :
    (pinPath "income_tax_impl" ⟨6, 0⟩ [1, 5, 4]).map TextPosition.path = some [1, 5, 4] ∧
    pinPath "income_tax_impl" ⟨6, 0⟩ [1, 5, 5] = none ∧
    pinPath "income_tax_impl" ⟨6, 0⟩ [1, 10] = none := by decide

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

/-- A current edition starts at its recorded commencement, without requiring a
separate amendment event. Unrecorded earlier editions are not substituted. -/
theorem current_edition_commencement_boundaries :
    pinAt "company_law" 20240630 ⟨1, 0⟩ [] = none ∧
    (pinAt "company_law" 20240701 ⟨1, 0⟩ []).map TextPosition.corpusId =
      some "company_law" ∧
    pinAt "income_tax_impl" 20181231 ⟨6, 0⟩ [1, 5, 4] = none ∧
    (pinAt "income_tax_impl" 20190101 ⟨6, 0⟩ [1, 5, 4]).map TextPosition.path =
      some [1, 5, 4] ∧
    pinAt "income_tax_impl" 20190101 ⟨6, 0⟩ [1, 5, 5] = none ∧
    pinAt "unknown_law" 20240701 ⟨1, 0⟩ [] = none := by decide

/-- The three paragraphs preceding printed subdivision headings have no item
below them. No item number or deeper suffix can turn a heading into a provision. -/
theorem security_section_headings_not_item_paths (item : Nat) (rest : List Nat) :
    pinPath "civil_code_security_interp" ⟨36, 0⟩ (4 :: item :: rest) = none ∧
    pinPath "civil_code_security_interp" ⟨45, 0⟩ (3 :: item :: rest) = none ∧
    pinPath "civil_code_security_interp" ⟨52, 0⟩ (2 :: item :: rest) = none := by
  change TextPosition.ofPath? Generated.corpusDigest? Generated.CivilCodeSecurityInterp.sec_36
      (4 :: item :: rest) = none ∧
    TextPosition.ofPath? Generated.corpusDigest? Generated.CivilCodeSecurityInterp.sec_45
      (3 :: item :: rest) = none ∧
    TextPosition.ofPath? Generated.corpusDigest? Generated.CivilCodeSecurityInterp.sec_52
      (2 :: item :: rest) = none
  simp [TextPosition.ofPath?, Generated.corpusDigest?, Generated.CivilCodeSecurityInterp.sec_36,
    Generated.CivilCodeSecurityInterp.sec_45, Generated.CivilCodeSecurityInterp.sec_52, guard]

/-- The affected paragraphs and nearby genuine items remain addressable after
subdivision headings are removed from the item inventory. -/
theorem security_section_heading_boundaries :
    (pinPath "civil_code_security_interp" ⟨36, 0⟩ [4]).map TextPosition.path = some [4] ∧
    (pinPath "civil_code_security_interp" ⟨45, 0⟩ [3]).map TextPosition.path = some [3] ∧
    (pinPath "civil_code_security_interp" ⟨52, 0⟩ [2]).map TextPosition.path = some [2] ∧
    (pinPath "civil_code_security_interp" ⟨45, 0⟩ [2, 3]).map TextPosition.path = some [2, 3] ∧
    (pinPath "civil_code_security_interp" ⟨54, 0⟩ [1, 4]).map TextPosition.path = some [1, 4] := by
  decide

private def legislationAmendment : Option Edition.Event :=
  Generated.EditionHistory.events.find? (·.id == "legislation_law_2023_amendment")

private def successorsInLegislationAmendment (position : Option TextPosition) :
    List (Nat × List Nat) :=
  ((legislationAmendment.map fun event =>
    position.toList.flatMap event.successors).getD []).map (fun pos => (pos.article.base, pos.path))

private def predecessorsInLegislationAmendment (position : Option TextPosition) :
    List (Nat × List Nat) :=
  ((legislationAmendment.map fun event =>
    position.toList.flatMap event.predecessors).getD []).map (fun pos => (pos.article.base, pos.path))

theorem legislation_edition_switch :
    pinAt "legislation_law" 20150314 ⟨61, 0⟩ [] = none ∧
    (pinAt "legislation_law" 20150315 ⟨61, 0⟩ []).map TextPosition.corpusId =
      some "legislation_law_2015" ∧
    (pinAt "legislation_law" 20230314 ⟨61, 0⟩ []).map TextPosition.corpusId =
      some "legislation_law_2015" ∧
    (pinAt "legislation_law" 20230315 ⟨65, 0⟩ []).map TextPosition.corpusId =
      some "legislation_law" := by decide

theorem legislation_renumbering_and_split :
    successorsInLegislationAmendment (pinPath "legislation_law_2015" ⟨61, 0⟩ []) =
      [(65, [])] ∧
    predecessorsInLegislationAmendment (pinPath "legislation_law" ⟨65, 0⟩ []) =
      [(61, [])] ∧
    successorsInLegislationAmendment (pinPath "legislation_law_2015" ⟨3, 0⟩ []) =
      [(3, []), (4, [])] ∧
    successorsInLegislationAmendment (pinPath "legislation_law_2015" ⟨72, 0⟩ []) =
      [(80, []), (81, [])] ∧
    successorsInLegislationAmendment (pinPath "legislation_law_2015" ⟨72, 0⟩ [1]) =
      [(80, [])] ∧
    predecessorsInLegislationAmendment (pinPath "legislation_law" ⟨81, 0⟩ [1]) =
      [(72, [2])] ∧
    predecessorsInLegislationAmendment (pinPath "legislation_law" ⟨81, 0⟩ [5]) =
      [(72, [6])] := by decide

end CnLaw.CorpusPosition
