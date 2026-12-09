import Init.Omega

/-!
Bounded models of selected civil judicial interpretations (issue #3).
Dates are order-preserving YYYYMMDD keys supplied by a caller that has already
validated calendar dates; these models do not decide disputed facts or exceptions.
-/
namespace CnLaw.Semantics.CivilProcedureAndCompensation

def codeEffective : Nat := 20210101
def june2026Effective : Nat := 20260630
def personalInjuryRevisionEffective : Nat := 20220501

inductive TimeBasis where
  | civilCode | priorLaw | needsReview
  deriving DecidableEq, Repr

/-- Civil Code temporal effect, art. 1 and art. 5 only. Set otherRule when a
    separate provision/exception may control (including arts. 2–4 and specific
    retroactivity). A date of final judgment here indicates a retrial case. -/
def ordinaryTimeBasis (factStart factEnd : Nat) (retrialFinal : Option Nat)
    (otherRule : Bool) : TimeBasis :=
  if factEnd < factStart then .needsReview
  else if (retrialFinal.map (fun d => decide (d < codeEffective))).getD false then .priorLaw
  else if otherRule then .needsReview
  else if factEnd < codeEffective then .priorLaw
  else .civilCode

/-- Construction II art. 23(2): only qualifying newly accepted first-instance
    construction contract cases from the effective date; a pre-effective first
    instance does not qualify just because an appeal remained pending. -/
def constructionIIArt23 (acceptedFirstInstance : Nat) : Bool :=
  decide (june2026Effective ≤ acceptedFirstInstance)

/-- Traffic II art. 12: no pre-effective final judgment. `none` means the case
    is not yet finally decided. For historical use the caller must verify the
    interpretation has taken effect, case type and the relevant finality facts. -/
def trafficIIArt12 (finalJudgmentDate : Option Nat) : Bool :=
  (finalJudgmentDate.map (fun d => decide (june2026Effective ≤ d))).getD true

/-- Personal injury 2022 revision, art. 24(1): the relevant date is the tort,
    not its case filing date. -/
def personalInjury2022Art24 (tortDate : Nat) : Bool :=
  decide (personalInjuryRevisionEffective ≤ tortDate)

theorem earlyAcceptPendingTrafficDiffers :
    constructionIIArt23 20260629 = false ∧ trafficIIArt12 none = true := by decide

theorem cutoffFirstInstanceAndFinality :
    constructionIIArt23 20260630 = true ∧
    trafficIIArt12 (some 20260629) = false ∧ trafficIIArt12 (some 20260630) = true := by
  decide

theorem temporalFactsAndRetrialBoundaries :
    ordinaryTimeBasis 20201230 20201231 none false = .priorLaw ∧
    ordinaryTimeBasis 20201230 20210101 none false = .civilCode ∧
    ordinaryTimeBasis 20210101 20210101 none false = .civilCode ∧
    ordinaryTimeBasis 20201230 20201230 (some 20201231) true = .priorLaw ∧
    ordinaryTimeBasis 20201230 20201231 none true = .needsReview ∧
    ordinaryTimeBasis 20210102 20210101 none false = .needsReview := by decide

theorem injuryRevisionUsesTortDate :
    personalInjury2022Art24 20220430 = false ∧
    personalInjury2022Art24 20220501 = true := by decide

/-- Construction II art. 21: only these two supported alternatives are encoded.
    Unverified reasons/agreement or a missing settlement date yield `none`;
    other origin rules and the finding of reasonableness remain outside scope. -/
inductive ConstructionStart where
  | agreedChangeDueToObjectiveReason (newDue : Nat)
  | unspecifiedInContractAndExplicitInSettlement (settlementDue : Nat)
  | unverified
  deriving DecidableEq, Repr

def confirmedPriorityStart : ConstructionStart → Option Nat
  | .agreedChangeDueToObjectiveReason newDue => some newDue
  | .unspecifiedInContractAndExplicitInSettlement settlementDue => some settlementDue
  | .unverified => none

theorem alternateConstructionStarts :
    confirmedPriorityStart (.agreedChangeDueToObjectiveReason 20260803) = some 20260803 ∧
    confirmedPriorityStart (.unspecifiedInContractAndExplicitInSettlement 20260719) = some 20260719 ∧
    confirmedPriorityStart .unverified = none := by decide

/-- Construction I arts. 36 and 40; Construction II art. 17: scenario with a
    court-verified eligible construction-price claim on the same proceeds and
    one otherwise admissible mortgage. No other rank, consumer exception or
    several mortgages are resolved here. Input `construction` excludes amounts
    that are not entitled to construction-price priority. Units: fen. -/
def constructionMortgagePayments (pool construction mortgage : Nat) : Nat × Nat :=
  let first := min pool construction
  (first, min (pool - first) mortgage)

theorem constructionMortgageDoesNotExceedPool (pool construction mortgage : Nat) :
    (constructionMortgagePayments pool construction mortgage).1 +
    (constructionMortgagePayments pool construction mortgage).2 ≤ pool := by
  simp [constructionMortgagePayments]
  omega

theorem exhaustedPoolLeavesMortgageUnpaid (pool construction mortgage : Nat)
    (h : pool ≤ construction) :
    constructionMortgagePayments pool construction mortgage = (pool, 0) := by
  simp [constructionMortgagePayments, Nat.min_eq_left h]

/-- Security Interpretation art. 57(1)–(2): a bounded registration gate for a
    qualifying purchase-price or lease creditor on the same movable. The
    underlying transaction, registration and qualifying competing interest
    are independently established. Day count is supplied under the applicable
    legal calendar/counting rules, not by subtracting YYYYMMDD keys. -/
def pricePriorityRegistrationGate (qualifyingCreditor securityAgreed competingInterest : Bool)
    (daysAfterDelivery : Option Nat) : Bool :=
  qualifyingCreditor && securityAgreed && competingInterest &&
    (daysAfterDelivery.map (fun days => decide (days ≤ 10))).getD false

theorem purchaseMoneyRegistrationBoundaries :
    pricePriorityRegistrationGate true true true (some 10) = true ∧
    pricePriorityRegistrationGate true true true (some 11) = false ∧
    pricePriorityRegistrationGate true true true none = false ∧
    pricePriorityRegistrationGate true true false (some 3) = false := by decide

/-- Security Interpretation art. 57(3): for two already-qualified price
    priorities on the same movable, with verified registration order keys.
    Identical order keys are not used to invent a tiebreaker. -/
inductive PriorityFirst where
  | claimant1 | claimant2
  deriving DecidableEq, Repr

def pricePriorityOrder (registration1 registration2 : Nat) : Option PriorityFirst :=
  if registration1 < registration2 then some .claimant1
  else if registration2 < registration1 then some .claimant2
  else none

theorem earlierPriceRegistrationFirst :
    pricePriorityOrder 10 11 = some .claimant1 ∧ pricePriorityOrder 11 10 = some .claimant2 ∧
    pricePriorityOrder 10 10 = none := by decide

/-- Road Traffic II art. 1(1): model the ceiling on total actual receipts,
    given court-determined loss and a verified already-paid amount. This is
    bookkeeping only, not a mandated order for potential payers. Units: fen. -/
def remainingCappedPayment (loss alreadyPaid proposed : Nat) : Nat :=
  min (loss - alreadyPaid) proposed

theorem trafficReceiptsRespectCap (loss alreadyPaid proposed : Nat)
    (h : alreadyPaid ≤ loss) : alreadyPaid + remainingCappedPayment loss alreadyPaid proposed ≤ loss := by
  unfold remainingCappedPayment
  omega

/-- Road Traffic II art. 1(2), excess only under its premises; independent of
    computing the fault share or determining civil liability. Units: fen. -/
def trafficRecourse (ownerAdvance ownAdjudicatedShare : Nat) : Nat :=
  ownerAdvance - ownAdjudicatedShare

theorem trafficRecourseOnlyForExcess (advance share : Nat) :
    trafficRecourse advance share > 0 ↔ share < advance := by
  unfold trafficRecourse
  omega

/-- Personal injury 2022 arts. 12, 15: compensation years at completed age.
    The applicable annual standard, disability level, statutory adjustments,
    entitlement and factual proof are external inputs, not inferred here. -/
def personalInjuryYears (completedAge : Nat) : Nat :=
  max 5 (20 - (completedAge - 60))

def deathCompensationBaseline (annualStandardFen completedAge : Nat) : Nat :=
  annualStandardFen * personalInjuryYears completedAge

theorem personalInjuryYearsBounded (age : Nat) :
    5 ≤ personalInjuryYears age ∧ personalInjuryYears age ≤ 20 := by
  unfold personalInjuryYears
  omega

theorem personalInjuryAgeCutoffs :
    personalInjuryYears 59 = 20 ∧ personalInjuryYears 60 = 20 ∧
    personalInjuryYears 61 = 19 ∧ personalInjuryYears 74 = 6 ∧
    personalInjuryYears 75 = 5 ∧ personalInjuryYears 76 = 5 := by decide

end CnLaw.Semantics.CivilProcedureAndCompensation
