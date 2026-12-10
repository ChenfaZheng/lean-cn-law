/-!
# 《中华人民共和国民法典》违约金酌减与定金/损失补足联动规则核验

本模块基于现行《中华人民共和国民法典》第五百八十五条、第五百八十六条、第五百八十八条及
《最高人民法院关于适用〈中华人民共和国民法典〉合同编通则若干问题的解释》第六十四条、第六十五条，
形式化违约金“超过实际损失 30%”认定过高标准、不得调整约定无效规则、恶意违约不得请求酌减规则，
以及违约金与定金择一适用、定金不足弥补损失时请求补足的净救济联动边界。

- 语料来源：`corpus/civil_code_contracts.md`、`corpus/civil_code_contract_general_interp.md`。
- 定位：现行规则正面实现核验，不新增 `SEMANTIC_FAULTS`，不修改 `ContractDeposit.lean` 或第一期报告。
- 独立于既有 `ContractDeposit.lean`（定金 20% 限额本身），聚焦合同编通则解释第 64–65 条介入后的
  违约金调整上限与第 588 条救济择一联动。
- 未建模范围：法官在 100%–130% 区间内结合履约情况/过错程度的个案自由裁量（本模型仅计算 130% 一般基准上限）、
  迟延履行违约金与继续履行并行（第 585 条第 3 款）、定金本身过高时的司法酌减争议及非金钱违约责任。
-/

namespace CnLaw.Semantics.LiquidatedDamagesAdjustment

/-- 当事人对违约金提出的调整请求类型（《民法典》第 585 条第 2 款）。 -/
inductive AdjustmentRequest where
  | none : AdjustmentRequest
  | increase : AdjustmentRequest
  | decrease : AdjustmentRequest
  deriving Repr, DecidableEq

/-- 守约方在第 588 条下择一主张的救济路径。 -/
inductive RemedyChoice where
  | depositClause : RemedyChoice
  | liquidatedDamages : RemedyChoice
  deriving Repr, DecidableEq

/-- 违约金调整核验输入参数（金额单位：分）。
- `agreedLdFen : Option Nat`：合同约定的违约金数额；`none` 表示未约定违约金条款；
- `actualLossFen : Nat`：经认定的违约造成实际损失（第 584 条基础）；
- `request : AdjustmentRequest`：当事人提出的增减请求；
- `noAdjustmentClause : Bool`：合同中是否写有“不得对违约金进行调整”的排除条款（解释第 64 条第 3 款）；
- `maliciousBreach : Bool`：违约方是否构成恶意违约（解释第 65 条第 3 款）。
-/
structure LdAdjustmentInput where
  agreedLdFen : Option Nat
  actualLossFen : Nat
  request : AdjustmentRequest
  noAdjustmentClause : Bool
  maliciousBreach : Bool
  deriving Repr, DecidableEq

/-- 精确整数判定约定的违约金是否“超过造成损失的百分之三十”（无浮点/整除截断误差）。

法条原文（`corpus/civil_code_contract_general_interp.md` 第六十五条第二款）：
“约定的违约金超过造成损失的百分之三十的，人民法院一般可以认定为过分高于造成的损失。”

建模前提：
- 以交叉乘法 `10 * agreedFen > 13 * actualLossFen` 精确判定“严格超过 130%”；
- 恰好等于 130%（`10 * agreedFen = 13 * actualLossFen`）不触发过高认定。
-/
def isExcessiveLd (agreedFen actualLossFen : Nat) : Bool :=
  10 * agreedFen > 13 * actualLossFen

/-- 130% 一般过高参考基准上限（整分向下取整，满足 `10 * baseline ≤ 13 * actualLossFen`）。 -/
def baselineCap130Fen (actualLossFen : Nat) : Nat :=
  (13 * actualLossFen) / 10

/-- 在《民法典》第 585 条第 2 款及《合同编通则解释》第 64、65 条一般基准下，
计算违约金条款的参考支持数额（单位：分）。

法条原文：
- 《民法典》第五百八十五条第二款：“约定的违约金低于造成的损失的，人民法院或者仲裁机构可以根据
  当事人的请求予以增加；约定的违约金过分高于造成的损失的，人民法院或者仲裁机构可以根据当事人的请求
  予以适当减少。”
- 《合同编通则解释》第六十四条第三款：“当事人仅以合同约定不得对违约金进行调整为由主张不予调整
  违约金的，人民法院不予支持。”
- 《合同编通则解释》第六十五条第三款：“恶意违约的当事人一方请求减少违约金的，人民法院一般不予支持。”

建模前提与边界：
- 若 `agreedLdFen = none`（未约定违约金），返回 `none`；
- `noAdjustmentClause` 依法不产生阻却调整的效力；
- 仅在 `request = .decrease`、非恶意违约且满足 `isExcessiveLd` 时，按一般基准下调至 `baselineCap130Fen`；
- 仅在 `request = .increase` 且 `agreed < actualLossFen` 时，上调至 `actualLossFen`。
-/
def adjustedLdReferenceFen (inp : LdAdjustmentInput) : Option Nat :=
  match inp.agreedLdFen with
  | none => none
  | some agreed =>
      match inp.request with
      | .none => some agreed
      | .increase => some (max agreed inp.actualLossFen)
      | .decrease =>
          if inp.maliciousBreach then some agreed
          else if isExcessiveLd agreed inp.actualLossFen then some (baselineCap130Fen inp.actualLossFen)
          else some agreed

/-- 《民法典》第 586 条第 2 款定金 20% 限额（整分向下取整）与第 588 条第 2 款定金净救济（含不足补足，不含本金返还）。

法条原文：
- 《民法典》第五百八十六条第二款：“定金的数额由当事人约定；但是，不得超过主合同标的额的百分之二十，
  超过部分不产生定金的效力。实际交付的定金数额多于或者少于约定数额的，视为变更约定的定金数额。”
- 《民法典》第五百八十八条：“当事人既约定违约金，又约定定金的，一方违约时，对方可以选择适用违约金或者
  定金条款。定金不足以弥补一方违约造成的损失的，对方可以请求赔偿超过定金数额的损失。”
-/
def effectiveDepositFen (contractValueFen deliveredDepositFen : Nat) : Nat :=
  min deliveredDepositFen (contractValueFen / 5)

/-- 选择定金条款时的守约方净救济额（有效定金罚则部分 + 超过定金数额的损失补足，不含返还本金）。 -/
def depositClauseNetReliefFen (contractValueFen deliveredDepositFen actualLossFen : Nat) : Nat :=
  let eff := effectiveDepositFen contractValueFen deliveredDepositFen
  let topUp := actualLossFen - eff
  eff + topUp

/-- 第 588 条择一适用下的净救济计算结果。
- 选择 `.depositClause`：返回 `some (depositClauseNetReliefFen ...)`；
- 选择 `.liquidatedDamages`：调用 `adjustedLdReferenceFen`（未约定违约金时返回 `none`）；
- 二者严禁叠加。
-/
def chosenRemedyNetReliefFen
    (choice : RemedyChoice)
    (contractValueFen deliveredDepositFen : Nat)
    (ldInput : LdAdjustmentInput) : Option Nat :=
  match choice with
  | .depositClause => some (depositClauseNetReliefFen contractValueFen deliveredDepositFen ldInput.actualLossFen)
  | .liquidatedDamages => adjustedLdReferenceFen ldInput

/-! ## 一、实质性核心锚定理（模型逻辑写错则证明必然失败） -/

/-- 【锚定理 1】《合同编通则解释》第 64 条第 3 款不变性：合同中是否约定“不得调整违约金”
（`noAdjustmentClause = true` vs `false`）对违约金调整结果完全不产生任何影响。 -/
theorem art64_no_adjustment_clause_has_no_effect
    (agreed : Option Nat) (loss : Nat) (req : AdjustmentRequest) (mal : Bool) :
    adjustedLdReferenceFen ⟨agreed, loss, req, true, mal⟩ =
    adjustedLdReferenceFen ⟨agreed, loss, req, false, mal⟩ := by
  cases agreed <;> cases req <;> rfl

/-- 【锚定理 2】《合同编通则解释》第 65 条第 3 款恶意违约阻却酌减：
当违约方构成恶意违约时，即使约定违约金远超实际损失 130%，其请求减少违约金亦不予支持，
维持原约定数额 `some agreed`。 -/
theorem art65_malicious_breach_blocks_reduction
    (agreed loss : Nat) (noAdj : Bool) :
    adjustedLdReferenceFen ⟨some agreed, loss, .decrease, noAdj, true⟩ = some agreed := by
  rfl

/-- 【锚定理 3】非恶意违约下请求酌减的 130% 精确上界：
对任意非恶意违约的减额请求，调整后的参考违约金 `res` 恒满足精确不等式 `10 * res ≤ 13 * actualLossFen`。 -/
theorem art65_ordinary_decrease_respects_130_cap
    (agreed loss res : Nat) (noAdj : Bool)
    (h : adjustedLdReferenceFen ⟨some agreed, loss, .decrease, noAdj, false⟩ = some res) :
    10 * res ≤ 13 * loss := by
  simp only [adjustedLdReferenceFen, Bool.false_eq_true, ↓reduceIte, isExcessiveLd,
    baselineCap130Fen] at h
  by_cases hgt : 10 * agreed > 13 * loss
  · simp [hgt] at h
    subst h
    omega
  · simp [hgt] at h
    subst h
    omega

/-- 【锚定理 4】第 588 条第 2 款定金补足守恒性：选择定金条款时的净救济额恒精确等于
`max (effectiveDepositFen contractValueFen deliveredDepositFen) actualLossFen`——
损失未超有效定金时仅获有效定金，损失超出时补足差额至恰好覆盖全部实际损失，绝不重复获利。 -/
theorem art588_deposit_topup_eq_max
    (contractValueFen deliveredDepositFen actualLossFen : Nat) :
    depositClauseNetReliefFen contractValueFen deliveredDepositFen actualLossFen =
    max (effectiveDepositFen contractValueFen deliveredDepositFen) actualLossFen := by
  unfold depositClauseNetReliefFen
  dsimp only
  omega

/-- 【锚定理 5】跨条文最优救济翻转（非恶意 vs 恶意违约）：
在合同标的 100 万元、实交定金 20 万元（恰满 20% 限额）、实际损失 10 万元、约定违约金 25 万元下：
- 普通违约（`maliciousBreach = false`）且违约方请求酌减：违约金被 130% 基准压降至 **13 万元**，
  而定金条款净救济为 **20 万元**（反超违约金 7 万元，此时选定金条款更优）；
- 恶意违约（`maliciousBreach = true`）：依法不支持违约方减额请求，违约金维持 **25 万元**，
  反超定金条款 5 万元，最优救济路径发生翻转；
- 同时核验 10 万元损失下 130,000.00 元不构成过高、130,000.01 元（多 1 分钱）即触发过高认定的 1 分钱边界。 -/
theorem art588_art65_optimal_remedy_flip_concrete :
    let contractVal := 100_000_000
    let deliveredDep := 20_000_000
    let loss := 10_000_000
    let agreedLd := 25_000_000
    let ordInput : LdAdjustmentInput := ⟨some agreedLd, loss, .decrease, true, false⟩
    let malInput : LdAdjustmentInput := ⟨some agreedLd, loss, .decrease, true, true⟩
    isExcessiveLd 13_000_000 loss = false ∧
    isExcessiveLd 13_000_001 loss = true ∧
    chosenRemedyNetReliefFen .liquidatedDamages contractVal deliveredDep ordInput = some 13_000_000 ∧
    chosenRemedyNetReliefFen .depositClause contractVal deliveredDep ordInput = some 20_000_000 ∧
    chosenRemedyNetReliefFen .liquidatedDamages contractVal deliveredDep malInput = some 25_000_000 := by
  decide

/-- 【锚定理 6】定金超额交付与损失超定金补足具体算例：
合同标的 100 万元，实交定金 30 万元（有效定金截断为 20 万元）；
若实际损失 26 万元（超过有效定金 20 万元），选择定金条款净救济为 26 万元（有效定金 20 万 + 补足 6 万）；
若实际损失仅 15 万元，净救济为 20 万元（有效定金罚则，不退减）。 -/
theorem art586_art588_deposit_cap_and_topup_concrete :
    effectiveDepositFen 100_000_000 30_000_000 = 20_000_000 ∧
    depositClauseNetReliefFen 100_000_000 30_000_000 26_000_000 = 26_000_000 ∧
    depositClauseNetReliefFen 100_000_000 30_000_000 15_000_000 = 20_000_000 := by
  decide

/-! ## 二、边界与规格刻画定理（覆盖 `Option.none` 与增额分支，不包装为独立缺陷） -/

/-- 未约定违约金条款（`agreedLdFen = none`）时，请求违约金救济恒返回 `none`，不按 0 元误算。 -/
theorem ld_none_when_not_agreed
    (contractVal dep loss : Nat) (req : AdjustmentRequest) (noAdj mal : Bool) :
    chosenRemedyNetReliefFen .liquidatedDamages contractVal dep ⟨none, loss, req, noAdj, mal⟩ = none := by
  rfl

/-- 约定违约金低于实际损失时，守约方请求增加（`request = .increase`）可将支持额上调至不少于实际损失。 -/
theorem art585_increase_covers_actual_loss
    (agreed loss : Nat) (noAdj mal : Bool) :
    adjustedLdReferenceFen ⟨some agreed, loss, .increase, noAdj, mal⟩ = some (max agreed loss) := by
  rfl

/-- 无人提出调整请求（`request = .none`）时，模型不主动干预合同约定违约金。 -/
theorem art585_no_request_preserves_agreed
    (agreed loss : Nat) (noAdj mal : Bool) :
    adjustedLdReferenceFen ⟨some agreed, loss, .none, noAdj, mal⟩ = some agreed := by
  rfl

/-- 有效定金恒不超过主合同标的额的 20% 且不超过实交定金数额。 -/
theorem effectiveDepositFen_bounds (contractVal delivered : Nat) :
    effectiveDepositFen contractVal delivered ≤ delivered ∧
    5 * effectiveDepositFen contractVal delivered ≤ contractVal := by
  unfold effectiveDepositFen
  omega

end CnLaw.Semantics.LiquidatedDamagesAdjustment
