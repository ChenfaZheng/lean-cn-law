import Lean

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
end CnLaw.DatedReference
