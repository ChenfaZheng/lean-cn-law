import CnLaw.Semantics.CivilTimeLimits

/-! Civil Code Arts. 570–574. For a single homogeneous obligation, measure the
original performance in indivisible units. Monetary proceeds of a lawful sale
have a different unit and never stand in for the quantity of goods. -/
namespace CnLaw.Semantics.StatutoryDeposit

inductive Ground where
  | refuses (justified : Bool)
  | missingCreditor
  | creditorDied (successorOrAdministratorIdentified : Bool)
  | lacksCapacity (guardianIdentified : Bool)
  | otherLegalGround | none
  deriving DecidableEq, Repr

def mayDeposit (difficult : Bool) (g : Ground) : Bool :=
  difficult && match g with
    | .refuses justified => !justified
    | .missingCreditor | .otherLegalGround => true
    | .creditorDied found | .lacksCapacity found => !found
    | .none => false

inductive Delivery where
  | onlyOffered
  | original (receivedUnits : Nat)
  | sale (originalUnits : Nat) (unsuitable excessiveCost lawfulSale priceReceived : Bool)
  deriving DecidableEq, Repr

/-- Art. 571. 'received' always refers to receipt by the deposit authority.
For a sale, the whole price for the specified part must have been delivered.
Zero or excess quantities are outside this bounded single-obligation inquiry. -/
def establish (permitted : Bool) (delivery : Delivery) (owed : Nat) : Option Nat := do
  if !permitted then none else
    let units ← match delivery with
      | .onlyOffered => none
      | .original n => some n
      | .sale n unsuitable costly lawful received =>
          if (unsuitable || costly) && lawful && received then some n else none
    if 0 < units ∧ units ≤ owed then some units else none

inductive Recipient where
  | creditor | heir | estateAdministrator | guardian | propertyCustodian
  deriving DecidableEq, Repr

inductive Party where | creditor | debtor
  deriving DecidableEq, Repr

structure Consequences where
  delivered : Nat
  outstanding : Nat
  notifyPromptly : Option Recipient
  risk : Party
  fruits : Party
  depositFees : Party
  deriving DecidableEq, Repr

/-- A valid deposit always carries the duty of timely notice. Its present
addressee may be unknown; a deceased creditor cannot personally receive it. -/
def addressee (g : Ground) (verified : Option Recipient) : Option Recipient :=
  match g, verified with
  | .creditorDied _, some .creditor => none
  | _, recipient => recipient

/-- Conformity includes entitlement to tender this part under Art. 531.
Risk, fruits and ordinary fees under Art. 573 concern the deposited part only. -/
def effects (difficult conforms : Bool) (g : Ground) (d : Delivery) (owed : Nat)
    (notify : Option Recipient) :
    Option Consequences := do
  let delivered ← establish (mayDeposit difficult g && conforms) d owed
  return ⟨delivered, owed - delivered, addressee g notify, .creditor, .creditor, .creditor⟩

/-- Art. 574(1). An existing right to collect; a mature reciprocal debt held
by the debtor; the debtor's actual request. Performance or security lifts the bar. -/
def mayCollect (liveRight matureDebt debtorRequests performed secured : Bool) : Bool :=
  liveRight && !(matureDebt && debtorRequests && !performed && !secured)

inductive Destination where
  | noExpiryDisposition | stateNetOfFees | debtorMayRecoverAfterFees
  deriving DecidableEq, Repr

/-- Art. 574(2), destination at the five-year unexercised-right endpoint.
Before this point the function makes no determination about a separate right to recover. -/
def unclaimedDestination (expiredUnexercised unpaidMatureDebt writtenWaiver : Bool) : Destination :=
  if !expiredUnexercised then .noExpiryDisposition
  else if unpaidMatureDebt || writtenWaiver then .debtorMayRecoverAfterFees
  else .stateNetOfFees

/-- Written waiver to the authority is an independent basis for recovery of a
still-held deposit upon bearing the fees (Art. 574(2); Notarial Deposit Rules Art. 26). -/
def canRecoverOnWaiver (stillHeld waivedToAuthorityInWriting feesBorne : Bool) : Bool :=
  stillHeld && waivedToAuthorityInWriting && feesBorne

/-- Compare Gregorian day ordinals to the certified last eligible calendar day.
On that day the caller establishes whether the Art. 203 closing instant has
already passed (24:00 or the end of business). The cutoff itself is in time. -/
def expiredUnexercised (cal : CivilTimeLimits.Calendar) (depositDay today : Nat)
    (exercisedInTime : Bool) (pastCutoffToday : Option Bool) : Option Bool := do
  let last ← CivilTimeLimits.lastDay cal depositDay .fiveYears
  if today < depositDay ∨ last ≤ depositDay then none
  else if exercisedInTime then some false
  else if today = last then pastCutoffToday else some (decide (last < today))

/-- Minute of day, including 24:00. Use the certified local cutoff. -/
def pastClosing (minute cutoff : Nat) : Option Bool :=
  if minute ≤ 1440 ∧ cutoff ≤ 1440 then some (decide (cutoff < minute)) else none

theorem difficulty_required (g : Ground) : mayDeposit false g = false := rfl

theorem listed_grounds (d found : Bool) :
    mayDeposit d (.refuses found) = (d && !found) ∧
    mayDeposit d (.creditorDied found) = (d && !found) ∧
    mayDeposit d (.lacksCapacity found) = (d && !found) ∧
    mayDeposit d .missingCreditor = d ∧ mayDeposit d .otherLegalGround = d ∧
    mayDeposit d .none = false := by
  cases d <;> cases found <;> decide

theorem original_iff (p : Bool) (n owed qty : Nat) :
    establish p (.original n) owed = some qty ↔ p = true ∧ 0 < n ∧ n ≤ owed ∧ n = qty := by
  cases p <;> simp [establish, and_assoc]

theorem sale_iff (p u c legal received : Bool) (n owed qty : Nat) :
    establish p (.sale n u c legal received) owed = some qty ↔
    p = true ∧ (u = true ∨ c = true) ∧ legal = true ∧ received = true ∧
      0 < n ∧ n ≤ owed ∧ n = qty := by
  cases p <;> cases u <;> cases c <;> cases legal <;> cases received <;> simp [establish, and_assoc]

theorem original_effects (n owed : Nat) (recipient : Option Recipient)
    (pos : 0 < n) (bounded : n ≤ owed) :
    effects true true .missingCreditor (.original n) owed recipient =
      some ⟨n, owed - n, recipient, .creditor, .creditor, .creditor⟩ ∧
    n + (owed - n) = owed := by
  simp [effects, establish, mayDeposit, addressee, pos, bounded]

theorem offer_is_insufficient (p : Bool) (owed : Nat) :
    establish p .onlyOffered owed = none := by cases p <;> rfl

theorem nonconforming_rejected (difficult : Bool) (g : Ground) (d : Delivery) (owed : Nat)
    (who : Option Recipient) : effects difficult false g d owed who = none := by
  simp [effects, establish]

theorem death_does_not_cancel_notice (n owed : Nat) (pos : 0 < n) (bounded : n ≤ owed) :
    effects true true (.creditorDied false) (.original n) owed (some .creditor) =
      some ⟨n, owed - n, none, .creditor, .creditor, .creditor⟩ := by
  simp [effects, establish, mayDeposit, addressee, pos, bounded]

theorem collection_iff (live mature requests done security : Bool) :
    mayCollect live mature requests done security = true ↔
      live = true ∧ (mature = false ∨ requests = false ∨ done = true ∨ security = true) := by
  cases live <;> cases mature <;> cases requests <;> cases done <;> cases security <;> decide

theorem state_destination_iff (expired unpaid waiver : Bool) :
    unclaimedDestination expired unpaid waiver = .stateNetOfFees ↔
      expired = true ∧ unpaid = false ∧ waiver = false := by
  cases expired <;> cases unpaid <;> cases waiver <;> decide

theorem expiry_recovery_iff (expired unpaid waiver : Bool) :
    unclaimedDestination expired unpaid waiver = .debtorMayRecoverAfterFees ↔
      expired = true ∧ (unpaid = true ∨ waiver = true) := by
  cases expired <;> cases unpaid <;> cases waiver <;> decide

theorem waiver_recovery_iff (held waived fees : Bool) :
    canRecoverOnWaiver held waived fees = true ↔ held = true ∧ waived = true ∧ fees = true := by
  simp [canRecoverOnWaiver, and_assoc]

theorem expiry_boundary (cal : CivilTimeLimits.Calendar) (start last : Nat)
    (known : CivilTimeLimits.lastDay cal start .fiveYears = some last) (h : start < last) :
    expiredUnexercised cal start last false (pastClosing 1020 1020) = some false ∧
    expiredUnexercised cal start last false (pastClosing 1021 1020) = some true ∧
    expiredUnexercised cal start last false none = none ∧
    expiredUnexercised cal start (last + 1) false none = some true ∧
    expiredUnexercised cal start (last + 1) true none = some false := by
  simp [expiredUnexercised, known, Nat.not_le.mpr h, Nat.not_lt.mpr (Nat.le_of_lt h),
    pastClosing, show ¬last + 1 < start by omega]

theorem timely_exercise_prevents_disposition (unpaid waived : Bool) :
    unclaimedDestination false unpaid waived = .noExpiryDisposition := rfl

theorem missing_calendar (cal : CivilTimeLimits.Calendar) (start today : Nat) (used : Bool)
    (cutoff : Option Bool) (h : CivilTimeLimits.lastDay cal start .fiveYears = none) :
    expiredUnexercised cal start today used cutoff = none := by simp [expiredUnexercised, h]

theorem invalid_date_order (cal : CivilTimeLimits.Calendar) (start today last : Nat)
    (used : Bool) (cutoff : Option Bool) (h : CivilTimeLimits.lastDay cal start .fiveYears = some last)
    (bad : today < start ∨ last ≤ start) :
    expiredUnexercised cal start today used cutoff = none := by simp [expiredUnexercised, h, bad]

theorem hundred_units :
    effects true true (.refuses false) (.original 40) 100 (some .creditor) =
      some ⟨40, 60, some .creditor, .creditor, .creditor, .creditor⟩ ∧
    establish true (.sale 40 true false true false) 100 = none ∧
    establish true (.sale 40 true false true true) 100 = some 40 ∧
    establish true (.original 101) 100 = none := by decide

end CnLaw.Semantics.StatutoryDeposit
