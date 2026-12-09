import CnLaw

open CnLaw
open CnLaw.Generated
open CnLaw.Semantics.LaborContract
open CnLaw.Semantics.IncomeTax
open CnLaw.Semantics.Succession
open CnLaw.Semantics.CivilProcedureAndCompensation

private def formatFen (fen : Nat) : String :=
  let yuan := fen / 100
  let cents := fen % 100
  let centStr := if cents < 10 then s!"0{cents}" else s!"{cents}"
  s!"{yuan}.{centStr} 元"

private def formatFrac (f : Frac) : String :=
  let g := Nat.gcd f.num f.den
  if g == 0 then s!"{f.num}/{f.den}" else s!"{f.num / g}/{f.den / g}"

def main : IO Unit := do
  IO.println "======================================================================"
  IO.println "  lean-cn-law 中国法律 Lean 4 形式化核验与立法漏洞审计报告"
  IO.println "======================================================================"

  let allSections := allStatutes.flatMap (·.sections)
  let numbered := allSections.filter (·.articleNo > 0)
  let unnumbered := allSections.filter (·.articleNo == 0)
  let totalArts := numbered.length
  let totalOpenTex := countOpenTextureSections numbered
  IO.println s!"[1] 规范骨架覆盖与内核证明（Skeleton Layer）"
  IO.println s!"    - 收录法规/解释数量: {allStatutes.length} 部"
  IO.println s!"    - 条文总数: {totalArts} 条；无条号正文: {unnumbered.length} 个"
  IO.println s!"    - 快照有效、可定位的交叉引用: {resolvedRefs.length} 处（allRefsOk = {allRefsOk resolvedRefs}）"
  IO.println s!"    - 可定位但涉及已废止条款的历史引用: {historicalRefs.length} 处"
  IO.println s!"    - 开放纹理/人类裁量条款数: {totalOpenTex} / {totalArts} 条"
  for st in allStatutes do
    let ot := countOpenTextureSections st.sections
    if st.expectedStartArticle == 0 then
      IO.println s!"      * {st.titleZh}（{st.level.labelZh}）: {st.sections.length} 个无条号正文，含开放纹理节点 {ot} 个"
    else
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
  IO.println "[5] 民事司法解释：过渡与赔偿示例（限定场景）"
  IO.println s!"    - 2026-06-29 已受理的建工一审，建工（二）过渡条款匹配：{constructionIIArt23 20260629}；道交（二）尚未终审的案件匹配：{trafficIIArt12 none}"
  IO.println s!"    - 建工价款优先范围 80 元、抵押 60 元，同一财产可分配 100 元（两项权利均已认定）：{repr (constructionMortgagePayments 10000 8000 6000)} 分"
  IO.println s!"    - 道交受偿损失上限 100 元、已收到 60 元，新的 70 元给付请求：尚可计入受偿 {formatFen (remainingCappedPayment 10000 6000 7000)}"
  IO.println s!"    - 人身损害赔偿年限：60 岁 {personalInjuryYears 60} 年，61 岁 {personalInjuryYears 61} 年，75 岁 {personalInjuryYears 75} 年"
  IO.println "======================================================================"
