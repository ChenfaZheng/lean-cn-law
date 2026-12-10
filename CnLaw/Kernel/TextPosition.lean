import CnLaw.Kernel.Basic
import CnLaw.Kernel.DatedReference

namespace CnLaw

/-- A reference into a particular corpus snapshot. The digest is the SHA-256
recorded by the corpus manifest. The empty path denotes the article itself;
a component is the one-based ordinal of a child in its source structure. -/
structure TextPosition where
  corpusId : String
  sha256 : String
  article : ArticleId
  path : List Nat
  deriving DecidableEq, Repr

namespace TextPosition

/-- Pin a valid article or numbered paragraph from the skeleton loaded with
this digest index. Historical (repealed) paragraphs have valid locations too. -/
def ofLoc? (digestFor : String → Option String) (l : Loc) : Option TextPosition := do
  guard l.valid
  let digest ← digestFor l.sec.lawId
  let path ← match l.idx with
    | none => pure []
    | some i => do
      guard (toString (i + 1) == l.path)
      pure [i + 1]
  return ⟨l.sec.lawId, digest, l.sec.articleId, path⟩

/-- Validate an article-relative path against the edition's actual source structure. -/
def ofPath? (digestFor : String → Option String) (sec : Sec) (path : List Nat) :
    Option TextPosition := do
  let digest ← digestFor sec.lawId
  let present : Bool := match path with
    | [] => true
    | [n + 1] => sec.has (toString (n + 1))
    | _ => sec.childPaths.contains path
  guard present
  return ⟨sec.lawId, digest, sec.articleId, path⟩

/-- Adapt a position to the existing article/paragraph window lookup.
A different text, a deeper path, and an invalid paragraph cannot fall back
to a nearby row. A legacy target uses paragraph zero for the article root. -/
def datedTarget? (digestFor : String → Option String) (p : TextPosition) :
    Option DatedReference.Target := do
  guard (digestFor p.corpusId == some p.sha256)
  let paragraph ← match p.path with
    | [] => some 0
    | [n + 1] => some (n + 1)
    | _ => none
  return ⟨p.corpusId, p.article.base, p.article.suffix, paragraph⟩

theorem other_snapshot_not_resolved (digestFor : String → Option String) (p : TextPosition)
    (h : digestFor p.corpusId ≠ some p.sha256) : datedTarget? digestFor p = none := by
  simp [datedTarget?, h, guard]

end TextPosition
end CnLaw
