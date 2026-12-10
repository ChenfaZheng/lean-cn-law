import CnLaw

open CnLaw
open CnLaw.Generated
open CnLaw.Semantics.LaborContract
open CnLaw.Semantics.IncomeTax
open CnLaw.Semantics.Succession
open CnLaw.Semantics.Bankruptcy
open CnLaw.Semantics.ContractDeposit

private def formatFen (fen : Nat) : String :=
  let yuan := fen / 100
  let cents := fen % 100
  let centStr := if cents < 10 then s!"0{cents}" else s!"{cents}"
  s!"{yuan}.{centStr} 元"

private def formatFrac (f : Frac) : String :=
  let g := Nat.gcd f.num f.den
  if g == 0 then s!"{f.num}/{f.den}" else s!"{f.num / g}/{f.den / g}"

/-- 五分之一分 = 千分之二元，保留三位小数，不截断不足一分的金额。 -/
private def formatFifthFen (amount : Nat) : String :=
  let mills := amount % 500 * 2
  let digits := if mills < 10 then s!"00{mills}" else if mills < 100 then s!"0{mills}" else s!"{mills}"
  s!"{amount / 500}.{digits} 元"

/-- 分母来自已证明正值的精确分配；仅在可整除时转成整数分。 -/
private def formatExactFen (num den : Nat) : String :=
  if num % den == 0 then formatFen (num / den)
  else
    let g := Nat.gcd num den
    s!"{num / g}/{den / g} 分"

def main : IO Unit := do
  IO.println "======================================================================"
  IO.println "  lean-cn-law 中国法律 Lean 4 形式化核验与立法漏洞审计报告"
  IO.println "======================================================================"

  let totalArts := allStatutes.foldl (fun acc st => acc + st.sections.length) 0
  let totalOpenTex := allStatutes.foldl (fun acc st => acc + countOpenTextureSections st.sections) 0
  IO.println s!"[1] 规范骨架覆盖与内核证明（Skeleton Layer）"
  IO.println s!"    - 收录法规/解释数量: {allStatutes.length} 部"
  IO.println s!"    - 收录并验证条文总数: {totalArts} 条"
  IO.println s!"    - 内核已证明有效的交叉引用: {resolvedRefs.length} 处（allRefsOk = {allRefsOk resolvedRefs}）"
  IO.println s!"    - 开放纹理/人类裁量条款数: {totalOpenTex} / {totalArts} 条"
  for st in allStatutes do
    let ot := countOpenTextureSections st.sections
    IO.println s!"      * {st.titleZh}（{st.level.labelZh}）: {st.sections.length} 条, 编号连续={statuteNumberingOk st}, 开放纹理={ot} 条"

  IO.println ""
  IO.println "[2] 专题一：《劳动合同法》现行计算与修法补丁对比"
  let t20 : Tenure := { fullYears := 20, extraMonths := 0 }
  let avg := 1_000_000 -- 社平 10,000 元
  let wBefore := 3_000_000 -- 30,000 元
  let wAfter := 3_000_100  -- 30,001 元
  IO.println s!"    - 第47条第2款“双封顶”非单调悬崖（20年工龄，社平 {formatFen avg}）:"
  IO.println s!"      * 现行法 | 月薪 30,000 元 -> N = {formatFen (severanceFen t20 wBefore avg)}, 2N = {formatFen (unlawfulTerminationDamagesFen t20 wBefore avg)}"
  IO.println s!"      * 现行法 | 月薪 30,001 元 -> N = {formatFen (severanceFen t20 wAfter avg)}, 2N = {formatFen (unlawfulTerminationDamagesFen t20 wAfter avg)}"
  IO.println s!"      * 修法补丁 | 月薪 30,000 元 -> N = {formatFen (severancePatchedFen t20 wBefore avg)}"
  IO.println s!"      * 修法补丁 | 月薪 30,001 元 -> N = {formatFen (severancePatchedFen t20 wAfter avg)} （已证明全局单调，悬崖消除）"
  IO.println s!"    - 第19条试用期阶梯跳变: 35个月合同上限 = {maxProbationMonths (.fixedTerm 35)} 个月 vs 36个月合同上限 = {maxProbationMonths (.fixedTerm 36)} 个月"

  IO.println ""
  IO.println "[3] 专题二：《个人所得税法》年终奖六大悬崖与补丁对比"
  let cliffs : List (Nat × Nat) :=
    [ (3_600_000, 3_600_100)
    , (14_400_000, 14_400_100)
    , (30_000_000, 30_000_100)
    , (42_000_000, 42_000_100)
    , (66_000_000, 66_000_100)
    , (96_000_000, 96_000_100) ]
  for (b1, b2) in cliffs do
    let n1 := bonusSeparateNetFen b1
    let n2 := bonusSeparateNetFen b2
    let p1 := bonusPatchedNetFen b1
    let p2 := bonusPatchedNetFen b2
    IO.println s!"    - 奖金 {formatFen b1} -> {formatFen b2}:"
    IO.println s!"      * 现行单独计税净得: {formatFen n1} -> {formatFen n2} (倒挂损失: {formatFen (n1 - n2)})"
    IO.println s!"      * 修法补丁(12x扣除)净得: {formatFen p1} -> {formatFen p2} (净增: {formatFen (p2 - p1)})"
  let taxSep := totalTaxSeparateFen 5_000_000 8_400_000 3_000_000
  let taxComb := totalTaxCombinedFen 5_000_000 8_400_000 3_000_000
  IO.println s!"    - 低薪“负税基陷阱”（年薪5万、扣除8.4万、年终奖3万）: 单独计税={formatFen taxSep} vs 合并计税={formatFen taxComb}"

  IO.println ""
  IO.println "[4] 专题三：《民法典》继承编（第1119–1163条）漏洞与守恒验证"
  let pA : DisasterPerson := { id := "甲", hasOtherHeirs := false, generation := 1 }
  let pB : DisasterPerson := { id := "乙", hasOtherHeirs := false, generation := 1 }
  IO.println s!"    - 第1121条第2款“均无其他继承人”字面死锁: coveredByClause2={coveredByClause2 pA pB}, 甲先死={diesBeforeLiteral pA pB}, 乙先死={diesBeforeLiteral pB pA}"
  IO.println s!"    - 第1121条补丁裁决结果: {repr (resolveDeathOrderPatched pA pB)}（严格反对称、全覆盖）"
  let fam : FamilyCase :=
    { spouseId := some "配偶"
      children :=
        [ LinealDescendant.mk "长子" true []
        , LinealDescendant.mk "先亡次子" false
            [ LinealDescendant.mk "孙甲" true []
            , LinealDescendant.mk "孙乙" true [] ] ]
      livingParentIds := []
      widowedInLawIds := []
      hasFetus := false
      siblings := []
      grandparentIds := [] }
  let out := statutoryDistribute fam
  IO.println "    - 代位继承份额守恒示例（配偶 + 长子 + 先亡次子之二孙）:"
  for (who, sh) in out.firstOrderShares do
    IO.println s!"      * {who}: {formatFrac sh}"
  IO.println s!"      * 分配总和: {formatFrac (Frac.sum (out.firstOrderShares.map Prod.snd))}（Lean 4 已证对任意家庭结构恒等于 1/1）"

  IO.println ""
  IO.println "[5] 专题四：《企业破产法》清偿顺位守恒与表决门槛核验"
  let classes : ClaimClasses :=
    { feesFen := 50_000_000, commonBenefitFen := 30_000_000, employeeFen := 120_000_000
      taxSocialFen := 80_000_000, ordinaryFen := 1_000_000_000 }
  let estate := 400_000_000
  let dist := liquidate estate classes
  IO.println s!"    - 第113条清偿顺位（破产财产 {formatFen estate}，债权总额 {formatFen classes.totalFen}）:"
  IO.println s!"      * 破产费用 {formatFen dist.feesFen} / 共益债务 {formatFen dist.commonBenefitFen} / 职工债权 {formatFen dist.employeeFen} / 社保与税款 {formatFen dist.taxSocialFen} / 普通债权 {formatFen dist.ordinaryFen}"
  IO.println s!"      * 分配总额: {formatFen dist.totalFen}（Lean 4 已证恒等于 min(破产财产, 债权总额)，且无清偿倒挂）"
  let cb : ExpenseEvent := { kind := .commonBenefit, amountFen := 60_000_000 }
  let fee : ExpenseEvent := { kind := .fee, amountFen := 80_000_000 }
  let paidGo := payAsYouGo 100_000_000 [cb, fee]
  let paidRank := expensesByPriority 100_000_000 [cb, fee]
  IO.println s!"    - 第43条路径依赖（财产 100 万元，共益债务 60 万元先到期，破产费用 80 万元后到期）:"
  IO.println s!"      * 随时清偿 | 破产费用 {formatFen paidGo.feesFen}, 共益债务 {formatFen paidGo.commonBenefitFen}"
  IO.println s!"      * 静态顺位 | 破产费用 {formatFen paidRank.feesFen}, 共益债务 {formatFen paidRank.commonBenefitFen}"
  let voters : List Voter :=
    [ { claimFen := 500_000_000, secured := true, attends := true, votesYes := true }
    , { claimFen := 500_000_000, secured := true, attends := true, votesYes := true }
    , { claimFen := 500_000_000, secured := true, attends := true, votesYes := true }
    , { claimFen := 600_000_000, secured := false, attends := true, votesYes := false }
    , { claimFen := 400_000_000, secured := false, attends := true, votesYes := false } ]
  IO.println s!"    - 第64条第1款分子口径分裂（3 户担保债权人同意、2 户无担保债权人反对）:"
  IO.println s!"      * 字面口径通过={art64Passes .allYesVoters voters}, 限缩口径通过={art64Passes .unsecuredYesOnly voters}, 同口径补丁通过={art64PatchedPasses voters}"
  IO.println s!"    - 第113条第3款（职工监事月薪 4,000 元、平均工资 6,000 元、欠薪 6 个月）: 实欠 {formatFen (6 * 400_000)}, 字面口径 {formatFen (execWageLiteralFen 6 600_000)}, 补丁口径 {formatFen (execWagePriorityFen 6 400_000 600_000)}"
  IO.println s!"    - 第31条临界期（行为后第 350 日申请）: 第 360 日受理可撤销={withinAvoidanceWindow 365 0 360}, 第 370 日受理可撤销={withinAvoidanceWindow 365 0 370}"
  IO.println ""
  IO.println "[6] 专题五：《民法典》定金限额与救济择一核验（适用条件由外部法律判断确定）"
  let deposit := effectiveDepositFifthFen 1_000_000 300_000
  IO.println s!"    - 标的1万元、实际交付3000元: 有效定金 {formatFifthFen deposit}, 超额交付款 {formatFifthFen (excessFifthFen 1_000_000 300_000)}"
  IO.println s!"      * 收受方违约时有效定金部分双倍返还 {formatFifthFen (receiverDefaultReturnFifthFen 1_000_000 300_000)}，其中本金 {formatFifthFen deposit}；超额款另行处理"
  IO.println s!"    - 可赔损失2500元、可支持违约金3000元，分别选择的净救济（不含本金返还）:"
  IO.println s!"      * 定金条款 {formatFifthFen (chosenNetReliefFifthFen .deposit deposit 250_000 300_000)} / 违约金条款 {formatFifthFen (chosenNetReliefFifthFen .liquidatedDamages deposit 250_000 300_000)}，二者不得叠加"
  IO.println s!"    - 标的100.01元、交付20.01元: 精确有效定金 {formatFifthFen (effectiveDepositFifthFen 10_001 2_001)}（不规定不足一分的结算方法）"
  IO.println ""
  IO.println "[7] 专题六：《民法典》普通还款抵充核验（适用条件与合法余额已确认）"
  let debt : CnLaw.Semantics.ContractPayment.DebtAmounts := ⟨10_000, 20_000, 1_000_000⟩
  let some paid := CnLaw.Semantics.ContractPayment.statutoryAllocation true 100_000 debt
    | throw (IO.userError "第561条不足额给付算例应当适用")
  let left := CnLaw.Semantics.ContractPayment.remaining 100_000 debt
  IO.println "    - 第561条：费用100元、利息200元、本金1万元，还款1000元:"
  IO.println s!"      * 抵充费用 {formatFen paid.feesFen} / 利息 {formatFen paid.interestFen} / 本金 {formatFen paid.principalFen}"
  IO.println s!"      * 剩余本金 {formatFen left.principalFen}（静态余额下分次与合并付款的结果相同）"
  IO.println s!"    - 多付一分时，本笔未抵充余额 {formatFen (CnLaw.Semantics.ContractPayment.unappliedFen 1_030_001 debt)}；返还或其他抵充依据另行确定"
  let proportional := CnLaw.Semantics.ContractDebtAllocation.allocate .proportional 300_000 600_000 400_000
  IO.println s!"    - 第560条：两笔同顺位债务6000元、4000元，付3000元: {formatExactFen proportional.firstNum proportional.denominator} / {formatExactFen proportional.secondNum proportional.denominator}"
  let fractional := CnLaw.Semantics.ContractDebtAllocation.allocate .proportional 1 1 2
  IO.println s!"      * 余额1分、2分，付1分: {formatExactFen fractional.firstNum fractional.denominator} / {formatExactFen fractional.secondNum fractional.denominator}（不擅自舍入或分派尾差）"
  let designated := CnLaw.Semantics.ContractDebtAllocation.allocationFor true .designatedSecond false ⟨0, 0, 0⟩ ⟨1, 0, 0⟩ 100 100 100
  let unknown := CnLaw.Semantics.ContractDebtAllocation.allocationFor true .unspecified false ⟨0, 0, 0⟩ ⟨1, 0, 0⟩ 100 100 100
  let excess := CnLaw.Semantics.ContractDebtAllocation.allocationFor true .designatedSecond false ⟨0, 0, 0⟩ ⟨1, 0, 0⟩ 101 100 100
  IO.println s!"    - 合法指定第二债优先: {repr designated}；顺位未确认: {repr unknown}；指定超额: {repr excess}（none 表示待判断）"
  IO.println "======================================================================"
