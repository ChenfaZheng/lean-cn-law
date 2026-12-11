import CnLaw.Kernel.Basic

namespace CnLaw.DatedReference

/-- Chronologically sortable, already validated YYYYMMDD keys. -/
abbrev Day := Nat
structure Target where
  instrument : String
  article : Nat
  suffix : Nat := 0
  paragraph : Nat
  deriving DecidableEq, Repr

structure Window where
  target : Target
  begins : Day
  ends : Option Day
  deriving DecidableEq, Repr

def Window.covers (w : Window) (q : Target) (d : Day) : Bool :=
  decide (q = w.target ∧ w.begins ≤ d ∧ (w.ends.isNone ∨ d < w.ends.getD 0))

inductive Answer where
  | unknownTarget | outsideKnownWindows | unique (w : Window) | conflict
  deriving Repr, DecidableEq

def resolve (rows : List Window) (q : Target) (d : Day) : Answer :=
  match rows.filter (·.covers q d) with
  | [] => if rows.any (fun w => w.target == q) then .outsideKnownWindows else .unknownTarget
  | [w] => .unique w
  | _ => .conflict

theorem unique_sound {rows : List Window} {q : Target} {d : Day} {w : Window}
    (h : resolve rows q d = .unique w) : w ∈ rows ∧ w.covers q d = true := by
  have hf : rows.filter (·.covers q d) = [w] := by
    unfold resolve at h
    split at h
    · split at h <;> contradiction
    · rename_i v he
      cases h
      exact he
    · contradiction
  have hm : w ∈ rows.filter (·.covers q d) := by rw [hf]; simp
  exact List.mem_filter.mp hm

theorem exactEndExcluded (w : Window) (d : Day) (h : w.ends = some d) :
    w.covers w.target d = false := by
  simp [Window.covers, h]

structure RepealEvent where
  authority : Target
  target : Target
  date : Day
  deriving Repr, DecidableEq

/-- Reason why an edition or provision ceased to be in force as a text. -/
inductive EndReason where
  | superseded
  | repealed
  | expired
  deriving DecidableEq, Repr, Inhabited

/-- Text validity status on a calendar day.
Text validity is strictly separate from case-specific intertemporal applicability. -/
inductive ValidityStatus where
  | notYetInForce
  | inForce
  | superseded
  | repealed
  | expired
  deriving DecidableEq, Repr, Inhabited

def ValidityStatus.ofEndReason : EndReason → ValidityStatus
  | .superseded => .superseded
  | .repealed => .repealed
  | .expired => .expired

/-- Structural scope to which a validity window attaches within one corpus edition. -/
inductive ValidityScope where
  | corpus (corpusId : String)
  | provision (corpusId : String) (article : ArticleId) (path : StructuralPath)
  deriving DecidableEq, Repr, Inhabited

/-- Prefix test on arbitrary-depth structural paths (`[]` prefixes every path). -/
def pathPrefix : StructuralPath → StructuralPath → Bool
  | [], _ => true
  | _ :: _, [] => false
  | a :: as, b :: bs => a == b && pathPrefix as bs

theorem pathPrefix_refl : ∀ (p : StructuralPath), pathPrefix p p = true
  | [] => rfl
  | a :: as => by simp [pathPrefix, pathPrefix_refl as]

theorem pathPrefix_length_le : ∀ {p q : StructuralPath},
    pathPrefix p q = true → p.length ≤ q.length
  | [], _, _ => Nat.zero_le _
  | _ :: _, [], h => by simp [pathPrefix] at h
  | a :: as, b :: bs, h => by
    simp only [pathPrefix, Bool.and_eq_true] at h
    exact Nat.succ_le_succ (pathPrefix_length_le h.2)

theorem pathPrefix_same_length_eq : ∀ {p₁ p₂ q : StructuralPath},
    pathPrefix p₁ q = true → pathPrefix p₂ q = true → p₁.length = p₂.length → p₁ = p₂
  | [], [], _, _, _, _ => rfl
  | [], _ :: _, _, _, _, hl => by simp at hl
  | _ :: _, [], _, _, _, hl => by simp at hl
  | _ :: _, _ :: _, [], h₁, _, _ => by simp [pathPrefix] at h₁
  | a :: as, b :: bs, c :: cs, h₁, h₂, hl => by
    simp only [pathPrefix, Bool.and_eq_true, beq_iff_eq] at h₁ h₂
    have htail : as = bs := pathPrefix_same_length_eq h₁.2 h₂.2 (Nat.succ.inj hl)
    rw [h₁.1, h₂.1, htail]

namespace ValidityScope

def covers (s : ValidityScope) (corpusId : String) (article : ArticleId)
    (path : StructuralPath) : Bool :=
  match s with
  | .corpus cid => cid == corpusId
  | .provision cid art p => cid == corpusId && art == article && pathPrefix p path

def isExact (s : ValidityScope) (corpusId : String) (article : ArticleId)
    (path : StructuralPath) : Bool :=
  match s with
  | .corpus _ => false
  | .provision cid art p => cid == corpusId && art == article && p == path

def specificity : ValidityScope → Nat
  | .corpus _ => 0
  | .provision _ _ p => p.length + 1

theorem isExact_covers {s : ValidityScope} {cid : String} {art : ArticleId}
    {path : StructuralPath} (h : s.isExact cid art path = true) :
    s.covers cid art path = true := by
  cases s with
  | corpus _ => simp [isExact] at h
  | provision c a p =>
    simp only [isExact, Bool.and_eq_true, beq_iff_eq] at h
    rcases h with ⟨⟨hc, ha⟩, hp⟩
    subst hc ha hp
    simp [covers, pathPrefix_refl]

theorem covers_specificity_le {s : ValidityScope} {cid : String} {art : ArticleId}
    {path : StructuralPath} (h : s.covers cid art path = true) :
    s.specificity ≤ path.length + 1 := by
  cases s with
  | corpus _ => exact Nat.zero_le _
  | provision _ _ p =>
    simp only [covers, Bool.and_eq_true] at h
    exact Nat.succ_le_succ (pathPrefix_length_le h.2)

theorem isExact_specificity {s : ValidityScope} {cid : String} {art : ArticleId}
    {path : StructuralPath} (h : s.isExact cid art path = true) :
    s.specificity = path.length + 1 := by
  cases s with
  | corpus _ => simp [isExact] at h
  | provision _ _ p =>
    simp only [isExact, Bool.and_eq_true, beq_iff_eq] at h
    rw [specificity, h.2]

theorem covers_same_specificity_eq {s₁ s₂ : ValidityScope} {cid : String}
    {art : ArticleId} {path : StructuralPath}
    (h₁ : s₁.covers cid art path = true) (h₂ : s₂.covers cid art path = true)
    (hsp : s₁.specificity = s₂.specificity) : s₁ = s₂ := by
  cases s₁ with
  | corpus c₁ =>
    cases s₂ with
    | corpus c₂ =>
      simp only [covers, beq_iff_eq] at h₁ h₂
      rw [h₁, h₂]
    | provision _ _ _ => simp [specificity] at hsp
  | provision c₁ a₁ p₁ =>
    cases s₂ with
    | corpus _ => simp [specificity] at hsp
    | provision c₂ a₂ p₂ =>
      simp only [covers, Bool.and_eq_true, beq_iff_eq] at h₁ h₂
      simp only [specificity] at hsp
      have hp : p₁ = p₂ := pathPrefix_same_length_eq h₁.2 h₂.2 (Nat.succ.inj hsp)
      rw [h₁.1.1, h₂.1.1, h₁.1.2, h₂.1.2, hp]

end ValidityScope

/-- A half-open validity interval `[begins, stop)` attached to a corpus or any structural path. -/
structure ProvisionWindow where
  scope : ValidityScope
  begins : Day
  ending : Option (Day × EndReason)
  deriving DecidableEq, Repr

namespace ProvisionWindow

def statusAt (w : ProvisionWindow) (d : Day) : ValidityStatus :=
  if d < w.begins then .notYetInForce
  else match w.ending with
  | some (stop, reason) => if d < stop then .inForce else ValidityStatus.ofEndReason reason
  | none => .inForce

def isEndedAt (w : ProvisionWindow) (d : Day) : Bool :=
  match w.ending with
  | some (stop, _) => decide (w.begins ≤ d ∧ stop ≤ d)
  | none => false

theorem statusAt_before_begins (w : ProvisionWindow) (d : Day) (h : d < w.begins) :
    w.statusAt d = .notYetInForce := by
  simp [statusAt, h]

theorem statusAt_inForce_iff (w : ProvisionWindow) (d : Day) :
    w.statusAt d = .inForce ↔
      w.begins ≤ d ∧ ∀ stop reason, w.ending = some (stop, reason) → d < stop := by
  unfold statusAt
  by_cases hlt : d < w.begins
  · constructor
    · intro h; simp [hlt] at h
    · intro h; exact absurd h.1 (Nat.not_le.mpr hlt)
  · have hge : w.begins ≤ d := Nat.le_of_not_lt hlt
    cases he : w.ending with
    | none => simp [hlt, hge]
    | some pair =>
      rcases pair with ⟨stop, reason⟩
      by_cases hstop : d < stop
      · simp [hlt, hge, hstop]
      · cases reason <;> simp [hlt, hstop, ValidityStatus.ofEndReason]

theorem statusAt_ended (w : ProvisionWindow) (d stop : Day) (reason : EndReason)
    (hstart : w.begins ≤ d) (hend : w.ending = some (stop, reason)) (hstop : stop ≤ d) :
    w.statusAt d = ValidityStatus.ofEndReason reason := by
  have h1 : ¬ d < w.begins := Nat.not_lt.mpr hstart
  have h2 : ¬ d < stop := Nat.not_lt.mpr hstop
  simp [statusAt, h1, hend, h2]

end ProvisionWindow

/-- Provenance of a determined validity status: either directly recorded on the exact
structural position, or explicitly inherited from an enclosing ancestor scope. -/
inductive ValidityBasis where
  | direct (window : ProvisionWindow)
  | inherited (window : ProvisionWindow)
  deriving DecidableEq, Repr

namespace ValidityBasis

def window : ValidityBasis → ProvisionWindow
  | .direct w => w
  | .inherited w => w

def isDirect : ValidityBasis → Bool
  | .direct _ => true
  | .inherited _ => false

end ValidityBasis

/-- Reason why text validity cannot be determined for a query. -/
inductive UnknownReason where
  | unverifiedDigest
  | nonexistentPosition
  | missingValidityData
  deriving DecidableEq, Repr, Inhabited

/-- Result of querying text validity at an arbitrary-depth position on a calendar day. -/
inductive ValidityAnswer where
  | unknown (reason : UnknownReason)
  | determined (status : ValidityStatus) (basis : ValidityBasis)
  | conflict
  deriving DecidableEq, Repr

def hasScopeConflict : List ProvisionWindow → Bool
  | [] => false
  | w :: ws => ws.any (fun u => u.scope == w.scope) || hasScopeConflict ws

def maxSpecificity : List ProvisionWindow → Nat
  | [] => 0
  | w :: ws => Nat.max w.scope.specificity (maxSpecificity ws)

def basisFor (w : ProvisionWindow) (corpusId : String) (article : ArticleId)
    (path : StructuralPath) : ValidityBasis :=
  if w.scope.isExact corpusId article path then .direct w else .inherited w

/-- Internal resolver on an already-filtered list of matching windows. -/
private def resolveMatched (matched : List ProvisionWindow) (corpusId : String)
    (article : ArticleId) (path : StructuralPath) (d : Day) : ValidityAnswer :=
  if matched.isEmpty then
    .unknown .missingValidityData
  else if hasScopeConflict matched then
    .conflict
  else
    let top := matched.filter (fun w => w.scope.specificity == maxSpecificity matched)
    match top with
    | [w] =>
      let st := w.statusAt d
      if st == .inForce && w.ending.isNone then
        let endedAnc := matched.filter (fun u =>
          decide (u.scope.specificity < w.scope.specificity) && u.isEndedAt d)
        if endedAnc.isEmpty then
          .determined st (basisFor w corpusId article path)
        else
          match endedAnc.filter (fun u => u.scope.specificity == maxSpecificity endedAnc) with
          | [a] => .determined (a.statusAt d) (.inherited a)
          | _ => .conflict
      else
        .determined st (basisFor w corpusId article path)
    | _ => .conflict

/-- Resolve text validity for `(corpusId, article, path)` on `d` using most-specific
matching scope, with explicit inheritance and ancestor-termination propagation. -/
def resolveProvision (rows : List ProvisionWindow) (corpusId : String)
    (article : ArticleId) (path : StructuralPath) (d : Day) : ValidityAnswer :=
  resolveMatched (rows.filter (fun w => w.scope.covers corpusId article path))
    corpusId article path d

private theorem basisFor_window (w : ProvisionWindow) (cid : String) (art : ArticleId)
    (path : StructuralPath) : (basisFor w cid art path).window = w := by
  unfold basisFor
  split <;> rfl

private theorem basisFor_isDirect (w : ProvisionWindow) (cid : String) (art : ArticleId)
    (path : StructuralPath) :
    (basisFor w cid art path).isDirect = w.scope.isExact cid art path := by
  unfold basisFor
  cases h : w.scope.isExact cid art path <;> simp [ValidityBasis.isDirect]

private theorem resolveMatched_determined_sound
    {matched : List ProvisionWindow} {cid : String} {art : ArticleId}
    {path : StructuralPath} {d : Day} {st : ValidityStatus} {basis : ValidityBasis}
    (hall : ∀ w ∈ matched, w.scope.covers cid art path = true)
    (h : resolveMatched matched cid art path d = .determined st basis) :
    basis.window ∈ matched ∧
    basis.window.statusAt d = st ∧
    basis.isDirect = basis.window.scope.isExact cid art path := by
  unfold resolveMatched at h
  dsimp only at h
  split at h
  · cases h
  · split at h
    · cases h
    · split at h
      · rename_i w htop
        have hw_mem_top : w ∈ matched.filter (fun u => u.scope.specificity == maxSpecificity matched) := by
          rw [htop]; simp
        have hw_matched : w ∈ matched := (List.mem_filter.mp hw_mem_top).1
        split at h
        · split at h
          · cases h
            exact ⟨by simpa [basisFor_window] using hw_matched,
              by simp [basisFor_window],
              by simp [basisFor_isDirect, basisFor_window]⟩
          · split at h
            · rename_i a ha_eq
              cases h
              have ha_mem_top : a ∈ (matched.filter (fun u =>
                  decide (u.scope.specificity < w.scope.specificity) && u.isEndedAt d)).filter
                  (fun u => u.scope.specificity == maxSpecificity (matched.filter (fun u =>
                    decide (u.scope.specificity < w.scope.specificity) && u.isEndedAt d))) := by
                rw [ha_eq]; simp
              have ha_ended : a ∈ matched.filter (fun u =>
                  decide (u.scope.specificity < w.scope.specificity) && u.isEndedAt d) :=
                (List.mem_filter.mp ha_mem_top).1
              have ha_pair := List.mem_filter.mp ha_ended
              have ha_lt : a.scope.specificity < w.scope.specificity := by
                have hcond := Bool.and_eq_true_iff.mp ha_pair.2
                exact of_decide_eq_true hcond.1
              have hw_le : w.scope.specificity ≤ path.length + 1 :=
                ValidityScope.covers_specificity_le (hall w hw_matched)
              have ha_not_exact : a.scope.isExact cid art path = false := by
                cases hex : a.scope.isExact cid art path
                · rfl
                · have heq := ValidityScope.isExact_specificity hex
                  omega
              exact ⟨ha_pair.1, rfl,
                by simp [ValidityBasis.isDirect, ValidityBasis.window, ha_not_exact]⟩
            · cases h
        · cases h
          exact ⟨by simpa [basisFor_window] using hw_matched,
            by simp [basisFor_window],
            by simp [basisFor_isDirect, basisFor_window]⟩
      · cases h

theorem resolveProvision_determined_sound
    {rows : List ProvisionWindow} {cid : String} {art : ArticleId}
    {path : StructuralPath} {d : Day} {st : ValidityStatus} {basis : ValidityBasis}
    (h : resolveProvision rows cid art path d = .determined st basis) :
    basis.window ∈ rows ∧
    basis.window.scope.covers cid art path = true ∧
    basis.window.statusAt d = st ∧
    basis.isDirect = basis.window.scope.isExact cid art path := by
  unfold resolveProvision at h
  have hall : ∀ w ∈ rows.filter (fun u => u.scope.covers cid art path),
      w.scope.covers cid art path = true := fun w hw => (List.mem_filter.mp hw).2
  obtain ⟨hmem, hst, hdir⟩ := resolveMatched_determined_sound hall h
  obtain ⟨hrow, hcov⟩ := List.mem_filter.mp hmem
  exact ⟨hrow, hcov, hst, hdir⟩

private theorem resolveMatched_unknown_iff_nil
    {matched : List ProvisionWindow} {cid : String} {art : ArticleId}
    {path : StructuralPath} {d : Day} :
    resolveMatched matched cid art path d = .unknown .missingValidityData ↔ matched = [] := by
  unfold resolveMatched
  cases matched with
  | nil => simp
  | cons w ws =>
    constructor
    · intro h
      have hne : (w :: ws).isEmpty = false := rfl
      rw [hne] at h
      simp only [Bool.false_eq_true, ↓reduceIte] at h
      split at h
      · cases h
      · split at h
        · split at h
          · split at h
            · cases h
            · split at h <;> cases h
          · cases h
        · cases h
    · intro h; cases h

theorem resolveProvision_unknown_iff_no_match
    {rows : List ProvisionWindow} {cid : String} {art : ArticleId}
    {path : StructuralPath} {d : Day} :
    resolveProvision rows cid art path d = .unknown .missingValidityData ↔
      ∀ w ∈ rows, w.scope.covers cid art path = false := by
  unfold resolveProvision
  rw [resolveMatched_unknown_iff_nil, List.filter_eq_nil_iff]
  constructor
  · intro h w hw
    cases hm : w.scope.covers cid art path
    · rfl
    · exact absurd hm (h w hw)
  · intro h w hw
    simp [h w hw]

theorem resolveProvision_sibling_isolation
    (cid : String) (begins : Day) (ending : Option (Day × EndReason))
    (override : ProvisionWindow) (art : ArticleId) (path : StructuralPath) (d : Day)
    (hno : override.scope.covers cid art path = false) :
    let cw : ProvisionWindow := ⟨.corpus cid, begins, ending⟩
    resolveProvision [cw, override] cid art path d = .determined (cw.statusAt d) (.inherited cw) := by
  intro cw
  have hcm : cw.scope.covers cid art path = true := by simp [cw, ValidityScope.covers]
  have hce : cw.scope.isExact cid art path = false := by simp [cw, ValidityScope.isExact]
  unfold resolveProvision resolveMatched
  simp [hcm, hno, hasScopeConflict, maxSpecificity, basisFor, hce, cw]

theorem resolveProvision_direct_overrides_corpus
    (cid : String) (cBegins : Day) (cEnding : Option (Day × EndReason))
    (art : ArticleId) (path : StructuralPath)
    (oBegins : Day) (oEnding : Option (Day × EndReason)) (d : Day)
    (hsurv : (ProvisionWindow.mk (.provision cid art path) oBegins oEnding).statusAt d ≠ .inForce ∨
      oEnding.isSome = true ∨
      (ProvisionWindow.mk (.corpus cid) cBegins cEnding).isEndedAt d = false) :
    let cw : ProvisionWindow := ⟨.corpus cid, cBegins, cEnding⟩
    let ow : ProvisionWindow := ⟨.provision cid art path, oBegins, oEnding⟩
    resolveProvision [cw, ow] cid art path d = .determined (ow.statusAt d) (.direct ow) := by
  intro cw ow
  have hcm : cw.scope.covers cid art path = true := by simp [cw, ValidityScope.covers]
  have hom : ow.scope.covers cid art path = true := by
    simp [ow, ValidityScope.covers, pathPrefix_refl]
  have hoe : (ValidityScope.provision cid art path).isExact cid art path = true := by
    simp [ValidityScope.isExact]
  have hmax : maxSpecificity [cw, ow] = path.length + 1 := by
    simp [maxSpecificity, ValidityScope.specificity, cw, ow]
  unfold resolveProvision resolveMatched
  simp only [List.filter, hcm, hom, List.isEmpty, Bool.false_eq_true, ↓reduceIte,
    hasScopeConflict, List.any, Bool.or_self, hmax, ValidityScope.specificity, cw, ow]
  have h0ne : (0 == path.length + 1) = false := by simp
  simp only [h0ne, beq_self_eq_true, basisFor, hoe, ↓reduceIte]
  rcases hsurv with hst | hsome | hnotended
  · have hbeq : (ow.statusAt d == ValidityStatus.inForce) = false := beq_false_of_ne hst
    simp [ow, hbeq]
  · cases ho : oEnding with
    | none => simp [ho] at hsome
    | some _ => simp
  · simp [hnotended]

theorem resolveProvision_inherits_corpus_end
    (cid : String) (cBegins : Day) (cStop : Day) (cReason : EndReason)
    (art : ArticleId) (path : StructuralPath) (oBegins : Day) (d : Day)
    (hcStart : cBegins ≤ d) (hcStop : cStop ≤ d) (hoStart : oBegins ≤ d) :
    let cw : ProvisionWindow := ⟨.corpus cid, cBegins, some (cStop, cReason)⟩
    let ow : ProvisionWindow := ⟨.provision cid art path, oBegins, none⟩
    resolveProvision [cw, ow] cid art path d =
      .determined (ValidityStatus.ofEndReason cReason) (.inherited cw) := by
  intro cw ow
  have hcm : cw.scope.covers cid art path = true := by simp [cw, ValidityScope.covers]
  have hom : ow.scope.covers cid art path = true := by
    simp [ow, ValidityScope.covers, pathPrefix_refl]
  have host : ow.statusAt d = .inForce := by
    have hnot : ¬ d < oBegins := Nat.not_lt.mpr hoStart
    simp [ow, ProvisionWindow.statusAt, hnot]
  have hcend : cw.isEndedAt d = true := by
    simp [cw, ProvisionWindow.isEndedAt, hcStart, hcStop]
  have hcst : cw.statusAt d = ValidityStatus.ofEndReason cReason :=
    ProvisionWindow.statusAt_ended cw d cStop cReason hcStart rfl hcStop
  unfold resolveProvision resolveMatched
  simp [List.filter, hcm, hom, hasScopeConflict, maxSpecificity,
    ValidityScope.specificity, cw, ow, host, hcend, hcst]

end CnLaw.DatedReference
