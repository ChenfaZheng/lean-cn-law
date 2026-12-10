/-! Applicability and consequences of two rules for one established case.
The caller supplies the effect relation and any legally established priority. -/
namespace CnLaw.RulePair

structure Rule (Facts Effect : Type) where
  applies : Facts → Bool
  blocked : Facts → Bool
  effect : Effect

def Rule.active (r : Rule Facts Effect) (f : Facts) : Bool :=
  r.applies f && !r.blocked f

inductive Priority where | neither | left | right
  deriving DecidableEq, Repr

inductive Result where | noEffect | onlyLeft | onlyRight | compatible | conflict
  deriving DecidableEq, Repr

def assess (left right : Rule Facts Effect) (facts : Facts)
    (exclusive : Effect → Effect → Bool) (priority : Priority) : Result :=
  match left.active facts, right.active facts with
  | false, false => .noEffect
  | true, false => .onlyLeft
  | false, true => .onlyRight
  | true, true =>
    if exclusive left.effect right.effect then
      match priority with
      | .left => .onlyLeft
      | .right => .onlyRight
      | .neither => .conflict
    else .compatible

theorem conflict_iff (l r : Rule Facts Effect) (f : Facts)
    (ex : Effect → Effect → Bool) (p : Priority) :
    assess l r f ex p = .conflict ↔ l.active f = true ∧ r.active f = true ∧
      ex l.effect r.effect = true ∧ p = .neither := by
  cases hl : l.active f <;> cases hr : r.active f <;>
    cases he : ex l.effect r.effect <;> cases p <;> simp [assess, hl, hr, he]

theorem blocked_has_no_effect (r : Rule Facts Effect) (f : Facts)
    (blocked : r.blocked f = true) : r.active f = false := by
  simp [Rule.active, blocked]

end CnLaw.RulePair
