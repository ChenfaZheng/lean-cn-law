import CnLaw.Kernel.TextPosition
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

end CnLaw.CorpusPosition
