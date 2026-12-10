import Init.Omega

/-!
# 混合共同担保清偿、担保人分担与保证期间

法源为《民法典》第392、692、693条及《担保制度解释》第13、14条。
实现顺序无约定或约定不明确，已具备实现担保的条件。第13条的金额和分摊比例、
第692条的法定六个月届满日及第693条的首次有效行权记录均须依据事实核定。
第694条诉讼时效起算及解释第18条对债务人的追偿留待后续核验。
-/

namespace CnLaw.Semantics.MixedJointGuarantee

/-- 第 392 条混合共同担保实现结果（单位：分）。 -/
structure EnforcementSplit where
  fromDebtorCollateralFen : Nat
  fromThirdPartyFen : Nat
  unpaidFen : Nat
  deriving Repr, DecidableEq

/-- 《民法典》第 392 条无约定/约定不明时的混合共同担保实现顺序计算。

建模前提与边界：
- `debtorCollateralFen : Option Nat`：`some v` 表示债务人自己提供物的担保且可变现价值为 `v` 分，
  `none` 表示不存在债务人自有物保；
- `thirdPartyCapFen : Nat` 表示第三人担保（保证人或第三人物保）可承担的责任上限；
- 仅在无实现顺序约定时适用；存在债务人自有物保时必须先足额就该物保受偿，不足部分再向第三人主张。
-/
def art392Enforce (debtFen : Nat) (debtorCollateralFen : Option Nat) (thirdPartyCapFen : Nat) :
    EnforcementSplit :=
  match debtorCollateralFen with
  | none =>
      let tp := min debtFen thirdPartyCapFen
      ⟨0, tp, debtFen - tp⟩
  | some col =>
      let dc := min debtFen col
      let rem := debtFen - dc
      let tp := min rem thirdPartyCapFen
      ⟨dc, tp, rem - tp⟩

/-- 第392条：有债务人物保时三项之和等于债权额，向第三人受偿须先耗尽债务人物保。 -/
theorem art392_conserved_and_debtor_collateral_first
    (debt col tpCap : Nat) :
    let res := art392Enforce debt (some col) tpCap
    res.fromDebtorCollateralFen + res.fromThirdPartyFen + res.unpaidFen = debt ∧
    res.fromDebtorCollateralFen ≤ col ∧
    res.fromThirdPartyFen ≤ tpCap ∧
    (res.fromThirdPartyFen > 0 → res.fromDebtorCollateralFen = col) := by
  dsimp only [art392Enforce]
  refine ⟨by omega, by omega, by omega, ?_⟩
  intro htp
  omega

/-- 无债务人物保时，第三人受偿额与未付额之和等于债权额。 -/
theorem art392_none_debtor_collateral_conserved (debt tpCap : Nat) :
    let res := art392Enforce debt none tpCap
    res.fromDebtorCollateralFen = 0 ∧
    res.fromThirdPartyFen + res.unpaidFen = debt := by
  dsimp only [art392Enforce]
  exact ⟨rfl, by omega⟩

/-- 已经核定的分摊比例，范围为零到一。 -/
structure Share where
  numerator : Nat
  denominator : Nat
  positive : 0 < denominator
  atMostOne : numerator ≤ denominator
  deriving Repr, DecidableEq

/-- 分子/分母表示精确分数，单位为分。 -/
structure ExactFen where
  numerator : Nat
  denominator : Nat
  positive : 0 < denominator
  deriving Repr, DecidableEq

def Share.ofAmount (share : Share) (baseFen : Nat) : ExactFen :=
  ⟨baseFen * share.numerator, share.denominator, share.positive⟩

/-- 两名第三人担保同一债务，以下事实及适用比例已经查明。
第一项覆盖明定按实付金额分担的约定；第二项覆盖连带共同担保、约定相互追偿但未定份额、
或符合第13条第2款同一份合同书签章等条件的情形。 -/
inductive ContributionBasis where
  | agreedPaymentShare (share : Share)
  | proportionalLoss (share : Share)
  | noContributionRight
  deriving Repr, DecidableEq

inductive ContributionDecision where
  | awarded (amount : ExactFen)
  | rejected
  | undetermined
  deriving Repr, DecidableEq

/-- 一名担保人已承担责任。双方尚无会造成重复受偿的后续分配。
`uncollectibleFen` 是已查明向债务人不能追偿的数额，和单纯尚未收回的余额分别核定。 -/
def art13Contribution (paidFen : Nat) (basis : ContributionBasis)
    (uncollectibleFen : Option Nat) : ContributionDecision :=
  match basis with
  | .agreedPaymentShare share => .awarded (share.ofAmount paidFen)
  | .noContributionRight => .rejected
  | .proportionalLoss share =>
    match uncollectibleFen with
    | none => .undetermined
    | some loss =>
      if loss ≤ paidFen then .awarded (share.ofAmount loss) else .undetermined

/-- 第14条将受让债权视为承担担保责任。受让人以债权人身份主张与其以担保人身份请求
第13条分担是两个不同的请求。 -/
inductive AssignmentRequest where
  | enforceAsCreditor
  | shareAsGuarantor
  deriving Repr, DecidableEq

def art14AssignedClaim (request : AssignmentRequest) (paidFen : Nat)
    (basis : ContributionBasis) (uncollectibleFen : Option Nat) : ContributionDecision :=
  match request with
  | .enforceAsCreditor => .rejected
  | .shareAsGuarantor => art13Contribution paidFen basis uncollectibleFen

theorem art13_share_within_base (share : Share) (base : Nat) :
    (share.ofAmount base).numerator ≤ base * (share.ofAmount base).denominator :=
  Nat.mul_le_mul_left base share.atMostOne

theorem art13_distinct_bases (paid loss : Nat) (share : Share) (h : loss ≤ paid) :
    art13Contribution paid (.agreedPaymentShare share) (some loss) =
      .awarded (share.ofAmount paid) ∧
    art13Contribution paid (.proportionalLoss share) (some loss) =
      .awarded (share.ofAmount loss) := by
  simp [art13Contribution, h]

theorem art13_loss_evidence (paid : Nat) (share : Share) (loss : Nat) :
    art13Contribution paid (.proportionalLoss share) none = .undetermined ∧
    (art13Contribution paid (.proportionalLoss share) (some loss) = .undetermined ↔
      paid < loss) := by
  by_cases h : loss ≤ paid <;> simp [art13Contribution, h] <;> omega

theorem art14_claim_assignment_cannot_bypass_art13 (paid : Nat) (basis : ContributionBasis)
    (loss : Option Nat) :
    art14AssignedClaim .enforceAsCreditor paid basis loss = .rejected ∧
    art14AssignedClaim .shareAsGuarantor paid basis loss = art13Contribution paid basis loss ∧
    art14AssignedClaim .shareAsGuarantor paid .noContributionRight loss = .rejected :=
  ⟨rfl, rfl, rfl⟩

/-- 第692条第2款。按日比较，`sixMonthEndDay` 仅在需要法定期间时使用，输入应为按
历月及适用的期间计算规则核实的届满日。主债务期限应明确；如适用第3款，先查明宽限期。
约定期限为 none 表示已确认无约定或约定不明，日期均为自然日序号。 -/
def effectiveGuaranteeEndDay (dueDay : Nat) (agreedEndDay sixMonthEndDay : Option Nat) :
    Option Nat :=
  let statutory := sixMonthEndDay.filter (fun last => dueDay < last)
  match agreedEndDay with
  | some agreed => if dueDay < agreed then some agreed else statutory
  | none => statutory

theorem art692_early_or_equal_resets_to_six_months (due agreed statutory : Nat)
    (h : agreed ≤ due) (hs : due < statutory) :
    effectiveGuaranteeEndDay due (some agreed) (some statutory) = some statutory ∧
    effectiveGuaranteeEndDay due none (some statutory) = some statutory := by
  have hn : ¬ due < agreed := by omega
  simp [effectiveGuaranteeEndDay, hn, hs, Option.filter]

theorem art692_later_agreement_preserved (due agreed : Nat) (statutory : Option Nat)
    (h : due < agreed) : effectiveGuaranteeEndDay due (some agreed) statutory = some agreed := by
  simp [effectiveGuaranteeEndDay, h]

inductive GuaranteeKind where | general | jointAndSeveral
  deriving Repr, DecidableEq

/-- 每项记录须覆盖所有可能合格的行为。`absentThrough` 表示查明至该日结束仍未发生，
`first` 表示已查明的首次有效行为。证据不全使用 `unknown`。 -/
inductive ActionEvidence where
  | unknown
  | absentThrough (day : Nat)
  | first (day : Nat)
  deriving Repr, DecidableEq

structure EnforcementHistory where
  proceedingsAgainstDebtor : ActionEvidence
  demandOnGuarantor : ActionEvidence
  deriving Repr, DecidableEq

/-- 只判断第693条的期间要件。两种行为分别为对债务人起诉或申请仲裁、向保证人请求
承担保证责任。行为的效力及起算日已另行核定。起算日前或当日的行为留待核实。 -/
def art693Timely (kind : GuaranteeKind) (dueDay : Nat) (endDay : Option Nat)
    (history : EnforcementHistory) : Option Bool := do
  let last ← endDay
  if last ≤ dueDay then none
  else
    let evidence := match kind with
      | .general => history.proceedingsAgainstDebtor
      | .jointAndSeveral => history.demandOnGuarantor
    match evidence with
    | .unknown => none
    | .absentThrough day => if last ≤ day then some false else none
    | .first day => if dueDay < day then some (decide (day ≤ last)) else none

theorem art693_general_only_uses_debtor_proceedings (due : Nat) (last : Option Nat)
    (firstSuit demand otherDemand : ActionEvidence) :
    art693Timely .general due last ⟨firstSuit, demand⟩ =
      art693Timely .general due last ⟨firstSuit, otherDemand⟩ := rfl

theorem art693_joint_only_uses_demand (due : Nat) (last : Option Nat)
    (suit otherSuit firstDemand : ActionEvidence) :
    art693Timely .jointAndSeveral due last ⟨suit, firstDemand⟩ =
      art693Timely .jointAndSeveral due last ⟨otherSuit, firstDemand⟩ := rfl

theorem art693_first_action_boundary (kind : GuaranteeKind) (due last day : Nat)
    (valid : due < last) (afterDue : due < day) :
    art693Timely kind due (some last) ⟨.first day, .first day⟩ =
      some (decide (day ≤ last)) := by
  have hn : ¬ last ≤ due := by omega
  cases kind <;> simp [art693Timely, hn, afterDue]

theorem art693_absence_and_unknown (kind : GuaranteeKind) (due last checked : Nat)
    (valid : due < last) :
    art693Timely kind due (some last) ⟨.unknown, .unknown⟩ = none ∧
    art693Timely kind due (some last) ⟨.absentThrough checked, .absentThrough checked⟩ =
      (if last ≤ checked then some false else none) := by
  have hn : ¬ last ≤ due := by omega
  cases kind <;> simp [art693Timely, hn]

private def half : Share := ⟨1, 2, by decide, by decide⟩

/-- 40万元实付、其中10万元已查明不能追偿。两个半额分担分支分别为20万和5万元。
另验不能追偿数额为奇数分时保留半分。 -/
theorem art392_art13_art14_concrete :
    art392Enforce 100_000_000 (some 60_000_000) 100_000_000 = ⟨60_000_000, 40_000_000, 0⟩ ∧
    art13Contribution 40_000_000 (.agreedPaymentShare half) (some 10_000_000) =
      .awarded ⟨40_000_000, 2, by decide⟩ ∧
    art14AssignedClaim .shareAsGuarantor 40_000_000 (.proportionalLoss half) (some 10_000_000) =
      .awarded ⟨10_000_000, 2, by decide⟩ ∧
    art13Contribution 5 (.proportionalLoss half) (some 3) = .awarded ⟨3, 2, by decide⟩ := by
  decide

/-- 平年内第152、180、181日分别为6月1日、6月29日、6月30日。
同月内约定和主张仍逐日区分；若法定届满日未核实，等待补证。 -/
theorem art692_art693_period_concrete :
    effectiveGuaranteeEndDay 152 (some 180) none = some 180 ∧
    effectiveGuaranteeEndDay 152 (some 152) none = none ∧
    effectiveGuaranteeEndDay 152 (some 152) (some 335) = some 335 ∧
    art693Timely .general 152 (some 180) ⟨.first 180, .first 181⟩ = some true ∧
    art693Timely .jointAndSeveral 152 (some 180) ⟨.first 180, .first 181⟩ = some false ∧
    art693Timely .general 152 (some 180) ⟨.unknown, .first 170⟩ = none ∧
    art693Timely .jointAndSeveral 152 (some 180) ⟨.unknown, .absentThrough 179⟩ = none ∧
    art693Timely .jointAndSeveral 152 (some 180) ⟨.unknown, .absentThrough 180⟩ = some false := by
  decide

end CnLaw.Semantics.MixedJointGuarantee
