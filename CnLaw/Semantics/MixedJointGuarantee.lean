/-!
# 《中华人民共和国民法典》混合共同担保实现顺序、内部追偿分担与保证期间核验

本模块基于现行《中华人民共和国民法典》第三百九十二条、第六百九十二条、第六百九十三条、
第六百九十四条及《最高人民法院关于适用〈中华人民共和国民法典〉有关担保制度的解释》
第十三条、第十四条、第十八条，形式化：
1. 混合共同担保中“债务人自己提供物的担保必须先执行”的清偿顺序与守恒性（第 392 条）；
2. 共同担保人内部追偿前提及“受让债权不能绕开第 13 条追偿限制”的反套利不变性（解释第 13、14 条）；
3. 保证期间“早于或与主债务履行期同时届满视为没有约定（自动适用 6 个月）”及过期免责边界（第 692、693 条）。

- 语料来源：`corpus/civil_code_property.md`、`corpus/civil_code_contracts.md`、`corpus/civil_code_security_interp.md`。
- 定位：现行规则正面实现核验，不新增 `SEMANTIC_FAULTS`，不修改第一期报告。
- 未建模范围：当事人对实现顺序另有明确约定时的个案解释、三方以上不等额抵押物评估折价比例、
  一般保证先诉抗辩权诉讼/仲裁后执行不能的事实认定，以及诉讼时效中断/中止的具体事由。
-/

namespace CnLaw.Semantics.MixedJointGuarantee

/-- 第 392 条混合共同担保实现结果（单位：分）。 -/
structure EnforcementSplit where
  fromDebtorCollateralFen : Nat
  fromThirdPartyFen : Nat
  unpaidFen : Nat
  deriving Repr, DecidableEq

/-- 《民法典》第 392 条无约定/约定不明时的混合共同担保实现顺序计算。

法条原文（`corpus/civil_code_property.md` 第三百九十二条）：
“被担保的债权既有物的担保又有人的担保的，债务人不履行到期债务或者发生当事人约定的实现担保物权的情形，
债权人应当按照约定实现债权；没有约定或者约定不明确，债务人自己提供物的担保的，债权人应当先就该物的担保
实现债权；第三人提供物的担保的，债权人可以就物的担保实现债权，也可以请求保证人承担保证责任。”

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

/-- 《担保制度解释》第 13 条共同担保人之间内部追偿的法定依据类型。 -/
inductive JointGuarantorBasis where
  | agreedEqualShare : JointGuarantorBasis
  | jointOrSameContract : JointGuarantorBasis
  | independentNoAgreement : JointGuarantorBasis
  deriving Repr, DecidableEq

/-- 承担担保责任的担保人向其他共同担保人主张权利的路径（《担保制度解释》第 14 条）。
- `directContribution`：直接依据第 13 条请求分担；
- `assignedClaimAttempt`：通过受让债权人债权，试图以债权人名义向其他担保人主张全部担保责任。
-/
inductive ClaimChannel where
  | directContribution : ClaimChannel
  | assignedClaimAttempt : ClaimChannel
  deriving Repr, DecidableEq

/-- 《担保制度解释》第 13、14 条：两名等额第三人共同担保时，已代偿担保人可向另一担保人
追偿的法定最高分担额（单位：分，向下取整至分以防超额追偿）。

法条原文：
- 《担保制度解释》第十三条：“同一债务有两个以上第三人提供担保，担保人之间约定相互追偿及分担份额……
  担保人之间约定承担连带共同担保，或者约定相互追偿但是未约定分担份额的，各担保人按照比例分担向债务人
  不能追偿的部分。同一债务有两个以上第三人提供担保，担保人之间未对相互追偿作出约定且未约定承担连带
  共同担保，但是各担保人在同一份合同书上签字、盖章或者按指印，承担了担保责任的担保人请求其他担保人
  按照比例分担向债务人不能追偿部分的，人民法院应予支持。除前两款规定的情形外，承担了担保责任的担保人
  请求其他担保人分担向债务人不能追偿部分的，人民法院不予支持。”
- 《担保制度解释》第十四条：“同一债务有两个以上第三人提供担保，担保人受让债权的，人民法院应当认定
  该行为系承担担保责任。受让债权的担保人作为债权人请求其他担保人承担担保责任的，人民法院不予支持；
  该担保人请求其他担保人分担相应份额的，依照本解释第十三条的规定处理。”

建模前提与边界：
- 仅就“向债务人不能追偿的部分”（`unrecovered = paidFen - recoveredFromDebtorFen`）计算内部追偿；
- 无论经由直接追偿还是受让债权路径，均严格适用第 13 条分担规则（`independentNoAgreement` 恒为 0）。
-/
def coGuarantorContributionFen
    (paidFen recoveredFromDebtorFen : Nat)
    (basis : JointGuarantorBasis)
    (_channel : ClaimChannel) : Nat :=
  let unrecovered := paidFen - recoveredFromDebtorFen
  match basis with
  | .agreedEqualShare => unrecovered / 2
  | .jointOrSameContract => unrecovered / 2
  | .independentNoAgreement => 0

/-- 《民法典》第 692 条第 2 款：计算法定有效保证期间届满月序号。

法条原文（`corpus/civil_code_contracts.md` 第六百九十二条第二款）：
“债权人与保证人可以约定保证期间，但是约定的保证期间早于主债务履行期限或者与主债务履行期限同时届满的，
视为没有约定；没有约定或者约定不明确的，保证期间为主债务履行期限届满之日起六个月。”

建模前提与边界：
- `dueMonth` 为主债务履行期限届满月序号；
- `agreedEndMonth : Option Nat`：`none` 表示没有约定或约定不明，`some e` 表示约定届满月；
- 当 `e ≤ dueMonth` 时依法视为没有约定，重置为 `dueMonth + 6`。
-/
def effectiveGuaranteeEndMonth (dueMonth : Nat) (agreedEndMonth : Option Nat) : Nat :=
  match agreedEndMonth with
  | none => dueMonth + 6
  | some e => if e ≤ dueMonth then dueMonth + 6 else e

/-- 《民法典》第 693 条：债权人于 `claimMonth` 依法主张权利时，保证人是否仍承担保证责任。

法条原文（`corpus/civil_code_contracts.md` 第六百九十三条）：
“一般保证的债权人未在保证期间对债务人提起诉讼或者申请仲裁的，保证人不再承担保证责任。
连带责任保证的债权人未在保证期间请求保证人承担保证责任的，保证人不再承担保证责任。”
-/
def guarantorRemainsLiable (dueMonth : Nat) (agreedEndMonth : Option Nat)
    (claimMonth : Option Nat) : Option Bool :=
  match claimMonth with
  | none => none
  | some c => some (c ≤ effectiveGuaranteeEndMonth dueMonth agreedEndMonth)

/-! ## 一、实质性核心锚定理（模型逻辑写错则证明必然失败） -/

/-- 【锚定理 1】第 392 条混合共同担保实现守恒与债务人自有物保优先受偿：
1. 债务人物保受偿额 + 第三人担保受偿额 + 未获清偿额恒等于主债权额；
2. 存在债务人自有物保时，只要第三人承担了任何担保责任（`fromThirdPartyFen > 0`），
   债务人自有物保必然已经全部变现受偿完毕（`fromDebtorCollateralFen = col`），绝不可跳过债务人物保先找第三人。 -/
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

/-- 【锚定理 2】《担保制度解释》第 14 条反套利不变性：
承担担保责任的担保人通过受让债权试图绕开第 13 条追偿限制时，其可获支持的追偿金额与直接追偿完全一致；
特别是各担保人独立担保且无相互追偿约定时，即使受让债权，向其他担保人追偿额仍恒为 0。 -/
theorem art14_claim_assignment_cannot_bypass_art13
    (paid rec : Nat) (basis : JointGuarantorBasis) :
    coGuarantorContributionFen paid rec basis .assignedClaimAttempt =
    coGuarantorContributionFen paid rec basis .directContribution ∧
    coGuarantorContributionFen paid rec .independentNoAgreement .assignedClaimAttempt = 0 := by
  exact ⟨rfl, rfl⟩

/-- 【锚定理 3】第 692 条第 2 款早于或同时届满自动重置为 6 个月：
无论约定保证期间早于还是恰好等于主债务履行期届满日（`e ≤ dueMonth`），
均依法视为没有约定，保证期间恒严格长于主债务履行期且等于 `dueMonth + 6`。 -/
theorem art692_early_or_equal_resets_to_six_months
    (dueMonth e : Nat) (hle : e ≤ dueMonth) :
    effectiveGuaranteeEndMonth dueMonth (some e) = dueMonth + 6 ∧
    effectiveGuaranteeEndMonth dueMonth (some e) = effectiveGuaranteeEndMonth dueMonth none := by
  simp [effectiveGuaranteeEndMonth, hle]

/-- 【锚定理 4】第 693 条逾期主张保证责任绝对消灭：
凡主张时间严格晚于有效保证期间届满日（`c > effectiveGuaranteeEndMonth ...`），
保证人依法不再承担保证责任（返回 `some false`）。 -/
theorem art693_late_claim_discharges_guarantor
    (dueMonth c : Nat) (agreed : Option Nat)
    (hLate : c > effectiveGuaranteeEndMonth dueMonth agreed) :
    guarantorRemainsLiable dueMonth agreed (some c) = some false := by
  have hnot : ¬ c ≤ effectiveGuaranteeEndMonth dueMonth agreed := by omega
  simp [guarantorRemainsLiable, hnot]

/-- 【锚定理 5（零公理 `decide` 数字锚）】混合共同担保清偿与第 13/14 条内部追偿反套利具体算例：
主债权 100 万元，债务人自有抵押物变价 60 万元，第三人担保上限 100 万元：
- 第 392 条：债务人物保先清偿 60 万元，第三人仅需承担余债 **40 万元**（无债务人物保时第三人须承担 100 万元）；
- 第 13/14 条：第三人代偿 40 万元且向债务人追偿无果（0 元）时，若两人同签一份合同或约定连带共同担保，
  直接追偿与受让债权追偿均仅得 **20 万元**；若两份独立合同无相互追偿约定，即使受让债权也只能向另一担保人追偿 **0 元**。 -/
theorem art392_art13_art14_concrete :
    art392Enforce 100_000_000 (some 60_000_000) 100_000_000 = ⟨60_000_000, 40_000_000, 0⟩ ∧
    art392Enforce 100_000_000 none 100_000_000 = ⟨0, 100_000_000, 0⟩ ∧
    coGuarantorContributionFen 40_000_000 0 .jointOrSameContract .directContribution = 20_000_000 ∧
    coGuarantorContributionFen 40_000_000 0 .jointOrSameContract .assignedClaimAttempt = 20_000_000 ∧
    coGuarantorContributionFen 40_000_000 0 .independentNoAgreement .assignedClaimAttempt = 0 := by
  decide

/-- 【锚定理 6（零公理 `decide` 数字锚）】第 692、693 条保证期间重置与过期免责具体算例：
主债务于第 12 月届满：
- 约定保证期间至第 10 月（早于届满）或第 12 月（同时届满）或未约定（`none`），均统一重置为第 **18 月**；
- 约定至第 24 月（晚于届满）则尊重约定维持第 **24 月**；
- 重置为第 18 月时，第 18 月主张仍承担责任（`some true`），第 19 月主张保证责任消灭（`some false`）。 -/
theorem art692_art693_period_concrete :
    effectiveGuaranteeEndMonth 12 (some 10) = 18 ∧
    effectiveGuaranteeEndMonth 12 (some 12) = 18 ∧
    effectiveGuaranteeEndMonth 12 none = 18 ∧
    effectiveGuaranteeEndMonth 12 (some 24) = 24 ∧
    guarantorRemainsLiable 12 (some 12) (some 18) = some true ∧
    guarantorRemainsLiable 12 (some 12) (some 19) = some false := by
  decide

/-! ## 二、边界与规格刻画定理（覆盖 `Option.none` 与分担上限，不包装为独立缺陷） -/

/-- 无债务人自有物保（`debtorCollateralFen = none`）时，第 392 条不凭空扣除债务人物保额，
第三人担保额与未清偿额之和恒等于主债权额。 -/
theorem art392_none_debtor_collateral_conserved (debt tpCap : Nat) :
    let res := art392Enforce debt none tpCap
    res.fromDebtorCollateralFen = 0 ∧
    res.fromThirdPartyFen + res.unpaidFen = debt := by
  dsimp only [art392Enforce]
  exact ⟨rfl, by omega⟩

/-- 未提供债权人主张时间（`claimMonth = none`）时，保证责任存续判定返回 `none`，不按第 0 月误判。 -/
theorem art693_none_when_claim_month_missing (dueMonth : Nat) (agreed : Option Nat) :
    guarantorRemainsLiable dueMonth agreed none = none := by
  rfl

/-- 共同担保人内部追偿额恒不超过向债务人不能追偿部分的一半（且 2 倍追偿额不超过不能追偿部分）。 -/
theorem art13_contribution_never_exceeds_half_unrecovered
    (paid rec : Nat) (basis : JointGuarantorBasis) (ch : ClaimChannel) :
    2 * coGuarantorContributionFen paid rec basis ch ≤ paid - rec := by
  cases basis <;> simp [coGuarantorContributionFen] <;> omega

/-- 约定保证期间严格晚于主债务履行期届满日（`e > dueMonth`）时，依法尊重当事人约定。 -/
theorem art692_valid_longer_agreed_period_preserved
    (dueMonth e : Nat) (hgt : e > dueMonth) :
    effectiveGuaranteeEndMonth dueMonth (some e) = e := by
  have hnot : ¬ e ≤ dueMonth := by omega
  simp [effectiveGuaranteeEndMonth, hnot]

end CnLaw.Semantics.MixedJointGuarantee
