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

/-- A recorded half-open interval `[begins, stop)` is well-formed when `begins < stop`
(or open-ended). -/
def validInterval (w : ProvisionWindow) : Bool :=
  match w.ending with
  | some (stop, _) => decide (w.begins < stop)
  | none => true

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

theorem not_inForce_cases {w : ProvisionWindow} {d : Day} (h : w.statusAt d ≠ .inForce) :
    d < w.begins ∨ w.isEndedAt d = true := by
  by_cases hlt : d < w.begins
  · exact Or.inl hlt
  · right
    have hge : w.begins ≤ d := Nat.le_of_not_lt hlt
    cases he : w.ending with
    | none =>
      exfalso
      apply h
      simp [statusAt, hlt, he]
    | some pair =>
      rcases pair with ⟨stop, reason⟩
      by_cases hstop : d < stop
      · exfalso
        apply h
        simp [statusAt, hlt, he, hstop]
      · have hle : stop ≤ d := Nat.le_of_not_lt hstop
        simp [isEndedAt, he, hge, hle]

end ProvisionWindow

/-- Kind of verified text-validity boundary exception:
- `earlyCommencement`: a narrower provision enters into force as text before an ancestor;
- `retainedValidity`: a narrower provision remains in force as text after an ancestor ends
  (strictly distinct from case-specific intertemporal applicability of repealed text to past facts). -/
inductive BoundaryExceptionKind where
  | earlyCommencement
  | retainedValidity
  deriving DecidableEq, Repr, Inhabited

/-- Record of a text-validity boundary exception.
The kernel NEVER treats `authorityRef` as self-certifying authorization: an independent
rule/authority verification layer must supply the `verify` predicate certifying that the
exception is legally authorized for its scope and period. -/
structure BoundaryException where
  kind : BoundaryExceptionKind
  ancestorScope : ValidityScope
  targetScope : ValidityScope
  begins : Day
  ending : Option Day
  authorityRef : String
  deriving DecidableEq, Repr

namespace BoundaryException

/-- Whether `ex` is certified by `verify` and authorizes position `(cid, art, path)` on day `d`
to depart from the boundary of enclosing ancestor `anc`. -/
def authorizes (verify : BoundaryException → Bool) (ex : BoundaryException)
    (anc : ProvisionWindow) (cid : String) (art : ArticleId)
    (path : StructuralPath) (d : Day) : Bool :=
  verify ex &&
  (ex.ancestorScope == anc.scope) &&
  ex.targetScope.covers cid art path &&
  decide (anc.scope.specificity < ex.targetScope.specificity) &&
  decide (ex.begins ≤ d) &&
  (ex.ending.isNone || decide (d < ex.ending.getD 0)) &&
  match ex.kind with
  | .earlyCommencement => decide (d < anc.begins)
  | .retainedValidity => anc.isEndedAt d

/-- Whether `ex` is certified by `verify` and covers the full early-commencement protrusion
`[childBegins, anc.begins)` for `(anc, cid, art, path)`. -/
def coversEarlySpan (verify : BoundaryException → Bool) (ex : BoundaryException)
    (anc : ProvisionWindow) (childBegins : Day)
    (cid : String) (art : ArticleId) (path : StructuralPath) : Bool :=
  verify ex &&
  (ex.kind == .earlyCommencement) &&
  (ex.ancestorScope == anc.scope) &&
  ex.targetScope.covers cid art path &&
  decide (anc.scope.specificity < ex.targetScope.specificity) &&
  decide (ex.begins ≤ childBegins) &&
  (ex.ending.isNone || decide (anc.begins ≤ ex.ending.getD 0))

/-- Whether `ex` is certified by `verify` and covers the full retained-validity protrusion
`[ancStop, childStop)` past a terminated ancestor for `(anc, cid, art, path)`. -/
def coversRetainedSpan (verify : BoundaryException → Bool) (ex : BoundaryException)
    (anc : ProvisionWindow) (ancStop childStop : Day)
    (cid : String) (art : ArticleId) (path : StructuralPath) : Bool :=
  verify ex &&
  (ex.kind == .retainedValidity) &&
  (ex.ancestorScope == anc.scope) &&
  ex.targetScope.covers cid art path &&
  decide (anc.scope.specificity < ex.targetScope.specificity) &&
  decide (ex.begins ≤ ancStop) &&
  (ex.ending.isNone || decide (childStop ≤ ex.ending.getD 0))

/-- Whether `ex` is certified by `verify` for an open-ended retained provision starting
at or after a terminated ancestor's stop day. -/
def coversOpenRetained (verify : BoundaryException → Bool) (ex : BoundaryException)
    (anc : ProvisionWindow) (childBegins : Day)
    (cid : String) (art : ArticleId) (path : StructuralPath) : Bool :=
  verify ex &&
  (ex.kind == .retainedValidity) &&
  (ex.ancestorScope == anc.scope) &&
  ex.targetScope.covers cid art path &&
  decide (anc.scope.specificity < ex.targetScope.specificity) &&
  decide (ex.begins ≤ childBegins) &&
  ex.ending.isNone

end BoundaryException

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

private theorem specificity_le_maxSpecificity : ∀ {rows : List ProvisionWindow} {w : ProvisionWindow},
    w ∈ rows → w.scope.specificity ≤ maxSpecificity rows
  | [], _, h => nomatch h
  | _ :: us, w, h => by
    simp only [List.mem_cons] at h
    unfold maxSpecificity
    rcases h with rfl | hmem
    · exact Nat.le_max_left _ _
    · exact Nat.le_trans (specificity_le_maxSpecificity hmem) (Nat.le_max_right _ _)

def basisFor (w : ProvisionWindow) (corpusId : String) (article : ArticleId)
    (path : StructuralPath) : ValidityBasis :=
  if w.scope.isExact corpusId article path then .direct w else .inherited w

/-- Check whether `child` protrudes outside its strictly enclosing ancestor `anc`'s
validity interval without a certified `BoundaryException` covering that protrusion. -/
def pairBoundaryConflict (verify : BoundaryException → Bool)
    (exceptions : List BoundaryException) (cid : String) (art : ArticleId)
    (path : StructuralPath) (anc child : ProvisionWindow) : Bool :=
  if decide (anc.scope.specificity < child.scope.specificity) then
    let earlyViol :=
      decide (child.begins < anc.begins) &&
      !(exceptions.any (fun ex => ex.coversEarlySpan verify anc child.begins cid art path))
    let lateViol :=
      match anc.ending, child.ending with
      | some (ancStop, _), some (childStop, _) =>
        decide (ancStop < childStop) &&
        !(exceptions.any (fun ex => ex.coversRetainedSpan verify anc ancStop childStop cid art path))
      | some (ancStop, _), none =>
        decide (ancStop ≤ child.begins) &&
        !(exceptions.any (fun ex => ex.coversOpenRetained verify anc child.begins cid art path))
      | none, _ => false
    earlyViol || lateViol
  else
    false

def hasBoundaryConflict (verify : BoundaryException → Bool)
    (exceptions : List BoundaryException) (cid : String) (art : ArticleId)
    (path : StructuralPath) (matched : List ProvisionWindow) : Bool :=
  matched.any (fun anc =>
    matched.any (fun child => pairBoundaryConflict verify exceptions cid art path anc child))

/-- Internal resolver on an already-filtered list of matching windows, enforcing
parent-child interval containment unless backed by a verified `BoundaryException`. -/
private def resolveMatchedWith (verify : BoundaryException → Bool)
    (exceptions : List BoundaryException) (matched : List ProvisionWindow)
    (corpusId : String) (article : ArticleId) (path : StructuralPath) (d : Day) : ValidityAnswer :=
  if matched.isEmpty then
    .unknown .missingValidityData
  else if !(matched.all ProvisionWindow.validInterval) then
    .conflict
  else if hasScopeConflict matched then
    .conflict
  else if hasBoundaryConflict verify exceptions corpusId article path matched then
    .conflict
  else
    let top := matched.filter (fun w => w.scope.specificity == maxSpecificity matched)
    match top with
    | [w] =>
      let st := w.statusAt d
      if st == .inForce then
        let unexcusedNotStarted := matched.filter (fun u =>
          decide (u.scope.specificity < w.scope.specificity) &&
          decide (d < u.begins) &&
          !(exceptions.any (fun ex => ex.authorizes verify u corpusId article path d)))
        let unexcusedEnded := matched.filter (fun u =>
          decide (u.scope.specificity < w.scope.specificity) &&
          u.isEndedAt d &&
          !(exceptions.any (fun ex => ex.authorizes verify u corpusId article path d)))
        if !unexcusedNotStarted.isEmpty then
          .conflict
        else if !unexcusedEnded.isEmpty then
          if w.ending.isNone then
            match unexcusedEnded.filter (fun u => u.scope.specificity == maxSpecificity unexcusedEnded) with
            | [a] => .determined (a.statusAt d) (.inherited a)
            | _ => .conflict
          else
            .conflict
        else
          .determined st (basisFor w corpusId article path)
      else
        .determined st (basisFor w corpusId article path)
    | _ => .conflict

/-- Resolve text validity for `(corpusId, article, path)` on `d` with an explicit,
independently verified boundary-exception layer (`verify`, `exceptions`). -/
def resolveProvisionWith (verify : BoundaryException → Bool)
    (exceptions : List BoundaryException) (rows : List ProvisionWindow)
    (corpusId : String) (article : ArticleId) (path : StructuralPath) (d : Day) : ValidityAnswer :=
  resolveMatchedWith verify exceptions
    (rows.filter (fun w => w.scope.covers corpusId article path))
    corpusId article path d

/-- Default text-validity resolution with no boundary exceptions: child validity intervals
are strictly contained within their enclosing ancestors' intervals. -/
def resolveProvision (rows : List ProvisionWindow) (corpusId : String)
    (article : ArticleId) (path : StructuralPath) (d : Day) : ValidityAnswer :=
  resolveProvisionWith (fun _ => false) [] rows corpusId article path d

private theorem basisFor_window (w : ProvisionWindow) (cid : String) (art : ArticleId)
    (path : StructuralPath) : (basisFor w cid art path).window = w := by
  unfold basisFor
  split <;> rfl

private theorem basisFor_isDirect (w : ProvisionWindow) (cid : String) (art : ArticleId)
    (path : StructuralPath) :
    (basisFor w cid art path).isDirect = w.scope.isExact cid art path := by
  unfold basisFor
  cases h : w.scope.isExact cid art path <;> simp [ValidityBasis.isDirect]

private theorem resolveMatchedWith_determined_sound
    {verify : BoundaryException → Bool} {exceptions : List BoundaryException}
    {matched : List ProvisionWindow} {cid : String} {art : ArticleId}
    {path : StructuralPath} {d : Day} {st : ValidityStatus} {basis : ValidityBasis}
    (hall : ∀ w ∈ matched, w.scope.covers cid art path = true)
    (h : resolveMatchedWith verify exceptions matched cid art path d = .determined st basis) :
    basis.window ∈ matched ∧
    basis.window.statusAt d = st ∧
    basis.isDirect = basis.window.scope.isExact cid art path := by
  unfold resolveMatchedWith at h
  dsimp only at h
  split at h
  · cases h
  · split at h
    · cases h
    · split at h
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
              · split at h
                · split at h
                  · split at h
                    · rename_i a ha_eq
                      cases h
                      let unexcusedEnded := matched.filter (fun u =>
                        decide (u.scope.specificity < w.scope.specificity) &&
                        u.isEndedAt d &&
                        !(exceptions.any (fun ex => ex.authorizes verify u cid art path d)))
                      have ha_mem_top : a ∈ unexcusedEnded.filter
                          (fun u => u.scope.specificity == maxSpecificity unexcusedEnded) := by
                        rw [ha_eq]; simp
                      have ha_ended : a ∈ unexcusedEnded := (List.mem_filter.mp ha_mem_top).1
                      have ha_pair := List.mem_filter.mp ha_ended
                      have ha_lt : a.scope.specificity < w.scope.specificity := by
                        have h1 := (Bool.and_eq_true_iff.mp ha_pair.2).1
                        have h2 := (Bool.and_eq_true_iff.mp h1).1
                        exact of_decide_eq_true h2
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
                · cases h
                  exact ⟨by simpa [basisFor_window] using hw_matched,
                    by simp [basisFor_window],
                    by simp [basisFor_isDirect, basisFor_window]⟩
            · cases h
              exact ⟨by simpa [basisFor_window] using hw_matched,
                by simp [basisFor_window],
                by simp [basisFor_isDirect, basisFor_window]⟩
          · cases h

theorem resolveProvisionWith_determined_sound
    {verify : BoundaryException → Bool} {exceptions : List BoundaryException}
    {rows : List ProvisionWindow} {cid : String} {art : ArticleId}
    {path : StructuralPath} {d : Day} {st : ValidityStatus} {basis : ValidityBasis}
    (h : resolveProvisionWith verify exceptions rows cid art path d = .determined st basis) :
    basis.window ∈ rows ∧
    basis.window.scope.covers cid art path = true ∧
    basis.window.statusAt d = st ∧
    basis.isDirect = basis.window.scope.isExact cid art path := by
  unfold resolveProvisionWith at h
  have hall : ∀ w ∈ rows.filter (fun u => u.scope.covers cid art path),
      w.scope.covers cid art path = true := fun w hw => (List.mem_filter.mp hw).2
  obtain ⟨hmem, hst, hdir⟩ := resolveMatchedWith_determined_sound hall h
  obtain ⟨hrow, hcov⟩ := List.mem_filter.mp hmem
  exact ⟨hrow, hcov, hst, hdir⟩

theorem resolveProvision_determined_sound
    {rows : List ProvisionWindow} {cid : String} {art : ArticleId}
    {path : StructuralPath} {d : Day} {st : ValidityStatus} {basis : ValidityBasis}
    (h : resolveProvision rows cid art path d = .determined st basis) :
    basis.window ∈ rows ∧
    basis.window.scope.covers cid art path = true ∧
    basis.window.statusAt d = st ∧
    basis.isDirect = basis.window.scope.isExact cid art path :=
  resolveProvisionWith_determined_sound h

private theorem resolveMatchedWith_inForce_ancestors_authorized
    {verify : BoundaryException → Bool} {exceptions : List BoundaryException}
    {matched : List ProvisionWindow} {cid : String} {art : ArticleId}
    {path : StructuralPath} {d : Day} {basis : ValidityBasis}
    (h : resolveMatchedWith verify exceptions matched cid art path d = .determined .inForce basis) :
    ∀ anc ∈ matched, anc.statusAt d ≠ .inForce →
      ∃ ex ∈ exceptions, ex.authorizes verify anc cid art path d = true := by
  unfold resolveMatchedWith at h
  dsimp only at h
  split at h
  · cases h
  · split at h
    · cases h
    · split at h
      · cases h
      · split at h
        · cases h
        · split at h
          · rename_i w htop
            have hw_mem_top : w ∈ matched.filter (fun u => u.scope.specificity == maxSpecificity matched) := by
              rw [htop]; simp
            have hw_spec : w.scope.specificity = maxSpecificity matched :=
              beq_iff_eq.mp (List.mem_filter.mp hw_mem_top).2
            split at h
            · rename_i hw_inForce_beq
              have hw_inForce : w.statusAt d = .inForce := beq_iff_eq.mp hw_inForce_beq
              split at h
              · cases h
              · rename_i hns_not_nonempty
                split at h
                · split at h
                  · split at h
                    · rename_i a ha_eq
                      injection h with hst_eq _
                      let unexcusedEnded := matched.filter (fun u =>
                        decide (u.scope.specificity < w.scope.specificity) &&
                        u.isEndedAt d &&
                        !(exceptions.any (fun ex => ex.authorizes verify u cid art path d)))
                      have ha_mem_top : a ∈ unexcusedEnded.filter
                          (fun u => u.scope.specificity == maxSpecificity unexcusedEnded) := by
                        rw [ha_eq]; simp
                      have ha_ended : a ∈ unexcusedEnded := (List.mem_filter.mp ha_mem_top).1
                      have ha_isEnded : a.isEndedAt d = true := by
                        have h1 := (Bool.and_eq_true_iff.mp (List.mem_filter.mp ha_ended).2).1
                        exact (Bool.and_eq_true_iff.mp h1).2
                      -- Contradiction: an ended window cannot have statusAt d = inForce.
                      exfalso
                      unfold ProvisionWindow.isEndedAt at ha_isEnded
                      cases he : a.ending with
                      | none => simp [he] at ha_isEnded
                      | some pair =>
                        rcases pair with ⟨stop, reason⟩
                        simp [he] at ha_isEnded
                        have hst := ProvisionWindow.statusAt_ended a d stop reason ha_isEnded.1 he ha_isEnded.2
                        rw [hst_eq] at hst
                        cases reason <;> simp [ValidityStatus.ofEndReason] at hst
                    · cases h
                  · cases h
                · rename_i he_not_nonempty
                  have hns_empty : (matched.filter (fun u =>
                      decide (u.scope.specificity < w.scope.specificity) &&
                      decide (d < u.begins) &&
                      !(exceptions.any (fun ex => ex.authorizes verify u cid art path d)))).isEmpty = true := by
                    cases hc : (matched.filter (fun u =>
                        decide (u.scope.specificity < w.scope.specificity) &&
                        decide (d < u.begins) &&
                        !(exceptions.any (fun ex => ex.authorizes verify u cid art path d)))).isEmpty
                    · exact absurd (by simp [hc]) hns_not_nonempty
                    · rfl
                  have he_empty : (matched.filter (fun u =>
                      decide (u.scope.specificity < w.scope.specificity) &&
                      u.isEndedAt d &&
                      !(exceptions.any (fun ex => ex.authorizes verify u cid art path d)))).isEmpty = true := by
                    cases hc : (matched.filter (fun u =>
                        decide (u.scope.specificity < w.scope.specificity) &&
                        u.isEndedAt d &&
                        !(exceptions.any (fun ex => ex.authorizes verify u cid art path d)))).isEmpty
                    · exact absurd (by simp [hc]) he_not_nonempty
                    · rfl
                  have hns_nil := List.isEmpty_iff.mp hns_empty
                  have he_nil := List.isEmpty_iff.mp he_empty
                  intro anc hanc_mem hanc_ne
                  have hanc_le : anc.scope.specificity ≤ w.scope.specificity := by
                    rw [hw_spec]
                    exact specificity_le_maxSpecificity hanc_mem
                  have hanc_lt : anc.scope.specificity < w.scope.specificity := by
                    rcases Nat.lt_or_eq_of_le hanc_le with hlt | heq
                    · exact hlt
                    · exfalso
                      have hanc_top : anc ∈ matched.filter (fun u => u.scope.specificity == maxSpecificity matched) := by
                        apply List.mem_filter.mpr
                        exact ⟨hanc_mem, beq_iff_eq.mpr (heq.trans hw_spec)⟩
                      rw [htop] at hanc_top
                      simp only [List.mem_singleton] at hanc_top
                      subst hanc_top
                      exact hanc_ne hw_inForce
                  rcases ProvisionWindow.not_inForce_cases hanc_ne with hlt | hended
                  · cases hany : exceptions.any (fun ex => ex.authorizes verify anc cid art path d) with
                    | true => exact List.any_eq_true.mp hany
                    | false =>
                      exfalso
                      have hmem_ns : anc ∈ matched.filter (fun u =>
                          decide (u.scope.specificity < w.scope.specificity) &&
                          decide (d < u.begins) &&
                          !(exceptions.any (fun ex => ex.authorizes verify u cid art path d))) := by
                        apply List.mem_filter.mpr
                        exact ⟨hanc_mem, by simp [hanc_lt, hlt, hany]⟩
                      rw [hns_nil] at hmem_ns
                      cases hmem_ns
                  · cases hany : exceptions.any (fun ex => ex.authorizes verify anc cid art path d) with
                    | true => exact List.any_eq_true.mp hany
                    | false =>
                      exfalso
                      have hmem_e : anc ∈ matched.filter (fun u =>
                          decide (u.scope.specificity < w.scope.specificity) &&
                          u.isEndedAt d &&
                          !(exceptions.any (fun ex => ex.authorizes verify u cid art path d))) := by
                        apply List.mem_filter.mpr
                        exact ⟨hanc_mem, by simp [hanc_lt, hended, hany]⟩
                      rw [he_nil] at hmem_e
                      cases hmem_e
            · rename_i hw_not_inForce
              injection h with hst_eq _
              exact absurd hst_eq (by simpa using hw_not_inForce)
          · cases h

/-- Substantive cross-window invariant: whenever resolution returns a determined `inForce`,
every covering ancestor window in `rows` that is not itself `inForce` on day `d`
(whether not yet in force or already ended) MUST have a verified `BoundaryException`
in `exceptions` authorizing this exact position and day. -/
theorem resolveProvisionWith_inForce_ancestors_authorized
    {verify : BoundaryException → Bool} {exceptions : List BoundaryException}
    {rows : List ProvisionWindow} {cid : String} {art : ArticleId}
    {path : StructuralPath} {d : Day} {basis : ValidityBasis}
    (h : resolveProvisionWith verify exceptions rows cid art path d = .determined .inForce basis) :
    ∀ anc ∈ rows, anc.scope.covers cid art path = true →
      anc.statusAt d ≠ .inForce →
      ∃ ex ∈ exceptions, ex.authorizes verify anc cid art path d = true := by
  unfold resolveProvisionWith at h
  intro anc hrow hcov hne
  exact resolveMatchedWith_inForce_ancestors_authorized h anc (List.mem_filter.mpr ⟨hrow, hcov⟩) hne

/-- Default cross-window containment invariant: without verified boundary exceptions,
a provision can be determined `inForce` on day `d` ONLY if every covering ancestor
window in `rows` is also `inForce` on day `d`. -/
theorem resolveProvision_inForce_all_ancestors_inForce
    {rows : List ProvisionWindow} {cid : String} {art : ArticleId}
    {path : StructuralPath} {d : Day} {basis : ValidityBasis}
    (h : resolveProvision rows cid art path d = .determined .inForce basis) :
    ∀ anc ∈ rows, anc.scope.covers cid art path = true → anc.statusAt d = .inForce := by
  intro anc hrow hcov
  by_cases hst : anc.statusAt d = .inForce
  · exact hst
  · exfalso
    obtain ⟨ex, hmem, _⟩ :=
      resolveProvisionWith_inForce_ancestors_authorized h anc hrow hcov hst
    cases hmem

private theorem resolveMatchedWith_unknown_iff_nil
    {verify : BoundaryException → Bool} {exceptions : List BoundaryException}
    {matched : List ProvisionWindow} {cid : String} {art : ArticleId}
    {path : StructuralPath} {d : Day} :
    resolveMatchedWith verify exceptions matched cid art path d = .unknown .missingValidityData ↔
      matched = [] := by
  unfold resolveMatchedWith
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
        · cases h
        · split at h
          · cases h
          · split at h
            · split at h
              · split at h
                · cases h
                · split at h
                  · split at h
                    · split at h <;> cases h
                    · cases h
                  · cases h
              · cases h
            · cases h
    · intro h; cases h

theorem resolveProvision_unknown_iff_no_match
    {rows : List ProvisionWindow} {cid : String} {art : ArticleId}
    {path : StructuralPath} {d : Day} :
    resolveProvision rows cid art path d = .unknown .missingValidityData ↔
      ∀ w ∈ rows, w.scope.covers cid art path = false := by
  unfold resolveProvision resolveProvisionWith
  rw [resolveMatchedWith_unknown_iff_nil, List.filter_eq_nil_iff]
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
    (hvalid : (ProvisionWindow.mk (.corpus cid) begins ending).validInterval = true)
    (hno : override.scope.covers cid art path = false) :
    let cw : ProvisionWindow := ⟨.corpus cid, begins, ending⟩
    resolveProvision [cw, override] cid art path d = .determined (cw.statusAt d) (.inherited cw) := by
  intro cw
  have hcm : cw.scope.covers cid art path = true := by simp [cw, ValidityScope.covers]
  have hce : cw.scope.isExact cid art path = false := by simp [cw, ValidityScope.isExact]
  unfold resolveProvision resolveProvisionWith resolveMatchedWith
  simp [hcm, hno, hvalid, hasScopeConflict, hasBoundaryConflict, pairBoundaryConflict,
    maxSpecificity, basisFor, hce, cw]

/-- A direct provision window within its corpus bounds overrides the corpus window
(e.g., partial delayed commencement or earlier partial repeal/expiry) whenever it is
not claiming `inForce` after the corpus has ended. -/
theorem resolveProvision_direct_overrides_corpus
    (cid : String) (cBegins : Day) (cEnding : Option (Day × EndReason))
    (art : ArticleId) (path : StructuralPath)
    (oBegins : Day) (oEnding : Option (Day × EndReason)) (d : Day)
    (hcValid : (ProvisionWindow.mk (.corpus cid) cBegins cEnding).validInterval = true)
    (hoValid : (ProvisionWindow.mk (.provision cid art path) oBegins oEnding).validInterval = true)
    (hStart : cBegins ≤ oBegins)
    (hEnd : ∀ cStop cReason, cEnding = some (cStop, cReason) →
      oBegins < cStop ∧ ∀ oStop oReason, oEnding = some (oStop, oReason) → oStop ≤ cStop)
    (hNotPastEnd : (ProvisionWindow.mk (.provision cid art path) oBegins oEnding).statusAt d ≠ .inForce ∨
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
  have hnoEarly : ¬ oBegins < cBegins := Nat.not_lt.mpr hStart
  have hnoPair : pairBoundaryConflict (fun _ => false) [] cid art path cw ow = false := by
    unfold pairBoundaryConflict
    simp only [ValidityScope.specificity, Nat.zero_lt_succ, decide_true, ↓reduceIte,
      List.any_nil, Bool.not_false, Bool.and_true, hnoEarly, decide_false, Bool.false_or, cw, ow]
    cases hc : cEnding with
    | none => rfl
    | some cpair =>
      rcases cpair with ⟨cStop, cReason⟩
      obtain ⟨hLt, hLe⟩ := hEnd cStop cReason hc
      cases ho : oEnding with
      | none =>
        have hnot : ¬ cStop ≤ oBegins := Nat.not_le.mpr hLt
        simp [hnot]
      | some opair =>
        rcases opair with ⟨oStop, oReason⟩
        have hnot : ¬ cStop < oStop := Nat.not_lt.mpr (hLe oStop oReason ho)
        simp [hnot]
  have hnoPairSelfC : pairBoundaryConflict (fun _ => false) [] cid art path cw cw = false := by
    simp [pairBoundaryConflict]
  have hnoPairSelfO : pairBoundaryConflict (fun _ => false) [] cid art path ow ow = false := by
    simp [pairBoundaryConflict]
  have hnoPairRev : pairBoundaryConflict (fun _ => false) [] cid art path ow cw = false := by
    simp [pairBoundaryConflict, ValidityScope.specificity, cw, ow]
  have hnoBound : hasBoundaryConflict (fun _ => false) [] cid art path [cw, ow] = false := by
    simp only [hasBoundaryConflict, List.any_cons, List.any_nil,
      hnoPairSelfC, hnoPair, hnoPairRev, hnoPairSelfO, Bool.or_false]
  unfold resolveProvision resolveProvisionWith resolveMatchedWith
  simp only [List.filter, hcm, hom, List.isEmpty, Bool.false_eq_true, ↓reduceIte,
    List.all_cons, List.all_nil, hcValid, hoValid, Bool.and_true, Bool.not_true,
    hasScopeConflict, List.any, Bool.or_self, hnoBound,
    hmax, ValidityScope.specificity, cw, ow]
  have h0ne : (0 == path.length + 1) = false := by simp
  simp only [h0ne, beq_self_eq_true, basisFor, hoe, ↓reduceIte]
  rcases hNotPastEnd with hst | hnotended
  · have hbeq : (ow.statusAt d == ValidityStatus.inForce) = false := beq_false_of_ne hst
    simp [ow, hbeq]
  · cases hst : (ow.statusAt d == ValidityStatus.inForce) with
    | false => simp
    | true =>
      have hoInForce : ow.statusAt d = .inForce := beq_iff_eq.mp hst
      have hdGeO : oBegins ≤ d := (ProvisionWindow.statusAt_inForce_iff ow d).mp hoInForce |>.1
      have hnotLtC : ¬ d < cBegins := Nat.not_lt.mpr (Nat.le_trans hStart hdGeO)
      simp [hnotLtC, hnotended]

/-- Unverified child window ending strictly later than its terminated corpus window is
rejected as `conflict` on every calendar day (never returning `inForce`). -/
theorem resolveProvision_conflict_of_late_child_end
    (cid : String) (cBegins cStop : Day) (cReason : EndReason)
    (art : ArticleId) (path : StructuralPath)
    (oBegins oStop : Day) (oReason : EndReason) (d : Day)
    (hLate : cStop < oStop) :
    let cw : ProvisionWindow := ⟨.corpus cid, cBegins, some (cStop, cReason)⟩
    let ow : ProvisionWindow := ⟨.provision cid art path, oBegins, some (oStop, oReason)⟩
    resolveProvision [cw, ow] cid art path d = .conflict := by
  intro cw ow
  have hcm : cw.scope.covers cid art path = true := by simp [cw, ValidityScope.covers]
  have hom : ow.scope.covers cid art path = true := by
    simp [ow, ValidityScope.covers, pathPrefix_refl]
  have hpair : pairBoundaryConflict (fun _ => false) [] cid art path cw ow = true := by
    simp [pairBoundaryConflict, ValidityScope.specificity, hLate, cw, ow]
  have hbound : hasBoundaryConflict (fun _ => false) [] cid art path [cw, ow] = true := by
    unfold hasBoundaryConflict
    simp [hpair]
  unfold resolveProvision resolveProvisionWith resolveMatchedWith
  simp only [List.filter, hcm, hom, List.isEmpty, Bool.false_eq_true, ↓reduceIte, hbound]
  split
  · rfl
  · split
    · rfl
    · simp

/-- Unverified child window commencing strictly earlier than its corpus window is
rejected as `conflict` on every calendar day (never returning `inForce`). -/
theorem resolveProvision_conflict_of_early_child_start
    (cid : String) (cBegins : Day) (cEnding : Option (Day × EndReason))
    (art : ArticleId) (path : StructuralPath)
    (oBegins : Day) (oEnding : Option (Day × EndReason)) (d : Day)
    (hEarly : oBegins < cBegins) :
    let cw : ProvisionWindow := ⟨.corpus cid, cBegins, cEnding⟩
    let ow : ProvisionWindow := ⟨.provision cid art path, oBegins, oEnding⟩
    resolveProvision [cw, ow] cid art path d = .conflict := by
  intro cw ow
  have hcm : cw.scope.covers cid art path = true := by simp [cw, ValidityScope.covers]
  have hom : ow.scope.covers cid art path = true := by
    simp [ow, ValidityScope.covers, pathPrefix_refl]
  have hpair : pairBoundaryConflict (fun _ => false) [] cid art path cw ow = true := by
    simp [pairBoundaryConflict, ValidityScope.specificity, hEarly, cw, ow]
  have hbound : hasBoundaryConflict (fun _ => false) [] cid art path [cw, ow] = true := by
    unfold hasBoundaryConflict
    simp [hpair]
  unfold resolveProvision resolveProvisionWith resolveMatchedWith
  simp only [List.filter, hcm, hom, List.isEmpty, Bool.false_eq_true, ↓reduceIte, hbound]
  split
  · rfl
  · split
    · rfl
    · simp

theorem resolveProvision_inherits_corpus_end
    (cid : String) (cBegins : Day) (cStop : Day) (cReason : EndReason)
    (art : ArticleId) (path : StructuralPath) (oBegins : Day) (d : Day)
    (hOrder : cBegins ≤ oBegins) (hBeforeStop : oBegins < cStop)
    (hcStop : cStop ≤ d) :
    let cw : ProvisionWindow := ⟨.corpus cid, cBegins, some (cStop, cReason)⟩
    let ow : ProvisionWindow := ⟨.provision cid art path, oBegins, none⟩
    resolveProvision [cw, ow] cid art path d =
      .determined (ValidityStatus.ofEndReason cReason) (.inherited cw) := by
  intro cw ow
  have hcLtStop : cBegins < cStop := Nat.lt_of_le_of_lt hOrder hBeforeStop
  have hcStart : cBegins ≤ d := Nat.le_trans (Nat.le_of_lt hcLtStop) hcStop
  have hoStart : oBegins ≤ d := Nat.le_trans (Nat.le_of_lt hBeforeStop) hcStop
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
  have hnoEarly : ¬ oBegins < cBegins := Nat.not_lt.mpr hOrder
  have hnoLate : ¬ cStop ≤ oBegins := Nat.not_le.mpr hBeforeStop
  have hnotLtC : ¬ d < cBegins := Nat.not_lt.mpr hcStart
  unfold resolveProvision resolveProvisionWith resolveMatchedWith
  simp [List.filter, hcm, hom, ProvisionWindow.validInterval, hcLtStop,
    hasScopeConflict, hasBoundaryConflict, pairBoundaryConflict,
    hnoEarly, hnoLate, maxSpecificity, ValidityScope.specificity,
    cw, ow, host, hnotLtC, hcend, hcst]

end CnLaw.DatedReference
