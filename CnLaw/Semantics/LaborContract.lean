/-!
# CnLaw.Semantics.LaborContract — 《劳动合同法》及《实施条例》语义建模与漏洞证明

本模块对《中华人民共和国劳动合同法》（2012修正）及《劳动合同法实施条例》（2008）中
高度确定性的核心规则进行形式化建模（统一以 **分** 为货币计量单位，`1 元 = 100 分`）：

1. **试用期上限与阶梯跳变**（第19条、第70条）：证明 35 个月 vs 36 个月合同的 2→6 个月跳变；
2. **经济补偿金“双封顶”非单调悬崖**（第47条第1款、第2款）：
   - 对一般工龄（≤ 12年）证明补偿金关于月工资单调不减；
   - **普遍性反例定理**：对任意当地社平工资 `avg > 0` 和任意超过 12 年的工龄，
     月薪恰好跨越 3 倍社平（`3 * avg + 1` 分 vs `3 * avg` 分）必然触发补偿金暴跌；
   - **20年工龄具体算例**：月薪 30,000 元补偿 60 万元（违法解除 2N = 120 万元），
     月薪 30,001 元暴跌至 36 万元（2N = 72 万元），多赚 1 元反亏 24 万元（2N 亏 48 万元）；
   - **修法补丁定理**：解除“双封顶”耦合（保留三倍社平基数封顶、取消十二年截断）后，
     经证明对工资与工龄均全局单调不减，彻底消除断崖；
3. **代通知金 vs 经济补偿金基数分裂**（《实施条例》第20条 vs 《劳动合同法》第47条第3款）；
4. **两次固定期限后无固定期限合同的司法分歧**（第14条第2款第(三)项：北京口径 vs 上海口径）。
-/

namespace CnLaw.Semantics.LaborContract

/-- 劳动合同类型（《劳动合同法》第12条、第19条、第70条）。 -/
inductive ContractKind where
  | fixedTerm (months : Nat)  -- 固定期限（月数）
  | openEnded                 -- 无固定期限
  | projectBased              -- 以完成一定工作任务为期限
  | partTime                  -- 非全日制用工
  deriving DecidableEq, Repr

/--
法定最长试用期月数（《劳动合同法》第19条第1款、第3款，第70条）。
- 3个月以上不满1年：≤ 1个月
- 1年以上不满3年：≤ 2个月
- 3年以上固定期限和无固定期限：≤ 6个月
- 不满3个月、以完成一定工作任务为期限、非全日制用工：不得约定试用期（0个月）
-/
def maxProbationMonths : ContractKind → Nat
  | .fixedTerm m =>
      if m < 3 then 0
      else if m < 12 then 1
      else if m < 36 then 2
      else 6
  | .openEnded => 6
  | .projectBased => 0
  | .partTime => 0

/-- 发现1（边界跳变）：35个月固定期限合同最长试用期 2 个月，36个月骤增至 6 个月。 -/
theorem probation_cliff_at_36_months :
    maxProbationMonths (.fixedTerm 35) = 2 ∧
    maxProbationMonths (.fixedTerm 36) = 6 := by
  decide

/-- 试用期工资下限（单位：分）。
对应《劳动合同法》第20条及《劳动合同法实施条例》第15条：
不得低于本单位相同岗位最低档工资的80%或者劳动合同约定工资的80%，并不得低于所在地最低工资标准。
-/
def minProbationWageFen (agreedWageFen samePostMinFen localMinWageFen : Nat) : Nat :=
  let eightyAgreed := (agreedWageFen * 80) / 100
  let eightySamePost := (samePostMinFen * 80) / 100
  max (min eightyAgreed eightySamePost) localMinWageFen

/--
试用期工资底线的四种规范与解释口径（《劳动合同法》第20条 vs 《实施条例》第15条）：
- 上位法《劳动合同法》第20条：“不得低于本单位相同岗位最低档工资或者劳动合同约定工资的百分之八十……”
  在句法上存在“百分之八十”仅修饰“劳动合同约定工资”的解读（同岗位最低档按 100% 计）；
- 下位法《实施条例》第15条：“不得低于本单位相同岗位最低档工资的80%或者不得低于劳动合同约定工资的80%……”
  将“相同岗位最低档工资”同步折算为 80%；
- 同时，“不得低于 A 或者 B”在逻辑连接词上存在“就低满足其一（`min`）”与“就高同时不低于二者（`max`）”之分歧。
-/
inductive ProbationWageRegime where
  | statuteArt20Min  -- 上位法第20条（100%同岗 vs 80%约定）+ “或者”取就低（min）
  | statuteArt20Max  -- 上位法第20条（100%同岗 vs 80%约定）+ “或者”取就高（max）
  | implArt15Min     -- 下位法实施条例第15条（80%同岗 vs 80%约定）+ “或者”取就低（min）
  | implArt15Max     -- 下位法实施条例第15条（80%同岗 vs 80%约定）+ “或者”取就高（max）
  deriving DecidableEq, Repr

/-- 按指定规范与解释口径计算试用期法定最低工资（单位：分）。 -/
def probationWageFloorFen
    (regime : ProbationWageRegime)
    (agreedWageFen samePostMinFen localMinWageFen : Nat) : Nat :=
  let eightyAgreed := (agreedWageFen * 80) / 100
  let eightySamePost := (samePostMinFen * 80) / 100
  let statutoryFloor :=
    match regime with
    | .statuteArt20Min => min samePostMinFen eightyAgreed
    | .statuteArt20Max => max samePostMinFen eightyAgreed
    | .implArt15Min    => min eightySamePost eightyAgreed
    | .implArt15Max    => max eightySamePost eightyAgreed
  max statutoryFloor localMinWageFen

/-- 性质证明（一）：无论采就低还是就高口径，下位《实施条例》第15条底线恒不高于上位《劳动合同法》第20条。 -/
theorem probation_wage_impl_le_statute (a s l : Nat) :
    probationWageFloorFen .implArt15Min a s l ≤ probationWageFloorFen .statuteArt20Min a s l ∧
    probationWageFloorFen .implArt15Max a s l ≤ probationWageFloorFen .statuteArt20Max a s l := by
  unfold probationWageFloorFen
  dsimp only
  omega

/--
**核心边界定理（上下位法降格冲突）**：
只要同岗位最低档工资不高于约定工资的 80%（`s ≤ (a * 80) / 100`）且高于当地最低工资（`l < s`），
则在“就低”口径下，下位行政法规《实施条例》第15条产出的底线**严格低于**上位法律《劳动合同法》第20条字面底线。
-/
theorem probation_wage_hierarchy_downgrade
    (a s l : Nat)
    (hsa : s ≤ (a * 80) / 100)
    (hl : l < s) :
    probationWageFloorFen .implArt15Min a s l < probationWageFloorFen .statuteArt20Min a s l := by
  unfold probationWageFloorFen
  dsimp only
  omega

/--
**具体公众算例定理（第20条 vs 实施条例第15条与“或者”歧义）**：
同岗位最低档工资 10,000 元、合同约定转正工资 15,000 元、当地最低工资 2,500 元：
- 下位法就低口径（`implArt15Min`）：8,000 元；
- 上位法就低口径（`statuteArt20Min`）：10,000 元；
- 就高口径（`implArt15Max` / `statuteArt20Max`）：12,000 元。
同一份合同因规范位阶与“或者”歧义产生 8,000 / 10,000 / 12,000 元三档分裂（极差 4,000 元/月）。
-/
theorem probation_wage_or_ambiguity_concrete :
    let agreed := 1_500_000    -- 15,000.00 元
    let samePost := 1_000_000  -- 10,000.00 元
    let localMin := 250_000    -- 2,500.00 元
    probationWageFloorFen .implArt15Min agreed samePost localMin = 800_000 ∧
    probationWageFloorFen .statuteArt20Min agreed samePost localMin = 1_000_000 ∧
    probationWageFloorFen .implArt15Max agreed samePost localMin = 1_200_000 ∧
    probationWageFloorFen .statuteArt20Max agreed samePost localMin = 1_200_000 := by
  decide

/--
**修法建议草案模型（消除上下位法分裂与“或者”歧义）**：
修订《劳动合同法》第20条并同步对齐《实施条例》第15条，明确采用“就高保底”规则：
试用期工资不得低于劳动合同约定工资的 80%，本单位存在相同岗位的亦不得低于相同岗位最低档工资的 80%，
并不得低于用人单位所在地最低工资标准。
-/
def probationWagePatchedFen (agreedWageFen samePostMinFen localMinWageFen : Nat) : Nat :=
  let eightyAgreed := (agreedWageFen * 80) / 100
  let eightySamePost := (samePostMinFen * 80) / 100
  max (max eightyAgreed eightySamePost) localMinWageFen

/-- 修法补丁证明（一）：同时满足约定工资 80%、同岗位最低档 80% 与当地最低工资三重底线。 -/
theorem probation_wage_patched_bounds (a s l : Nat) :
    (a * 80) / 100 ≤ probationWagePatchedFen a s l ∧
    (s * 80) / 100 ≤ probationWagePatchedFen a s l ∧
    l ≤ probationWagePatchedFen a s l := by
  unfold probationWagePatchedFen
  dsimp only
  omega

/-- 修法补丁证明（二）：关于约定工资、同岗位最低档工资与当地最低工资均全局单调不减。 -/
theorem probation_wage_patched_monotone
    (a₁ a₂ s₁ s₂ l₁ l₂ : Nat)
    (ha : a₁ ≤ a₂) (hs : s₁ ≤ s₂) (hl : l₁ ≤ l₂) :
    probationWagePatchedFen a₁ s₁ l₁ ≤ probationWagePatchedFen a₂ s₂ l₂ := by
  unfold probationWagePatchedFen
  dsimp only
  omega

/-- 工作年限结构体（完整年度 + 余下未满一年月数）。 -/
structure Tenure where
  fullYears : Nat
  extraMonths : Nat  -- 0 ≤ extraMonths < 12
  deriving DecidableEq, Repr

/--
将工作年限折算为经济补偿金“半月数”（《劳动合同法》第47条第1款）。
使用“半月”为单位可以精确避免 `0.5` 带来的小数舍入，并将 `extraMonths ≥ 12` 规范换算为 `totalMonths = fullYears * 12 + extraMonths`：
- 每满 1 年 = 2 个半月；
- 余数 6 个月以上不满 1 年按 1 年计算（+2 个半月）；
- 余数不满 6 个月且大于 0 个月支付半个月工资（+1 个半月）；
- 若总月数为 0，按整月口径记为 0（注：实际用工不满 1 个月的零工情形在实务上亦计半个月，此处 `Tenure` 建模针对 `≥ 1` 整月或未用工 `0`）。
-/
def countedHalfMonths (t : Tenure) : Nat :=
  let totalMonths := t.fullYears * 12 + t.extraMonths
  let yrs := totalMonths / 12
  let rem := totalMonths % 12
  if totalMonths == 0 then 0
  else if rem == 0 then yrs * 2
  else if rem ≥ 6 then (yrs + 1) * 2
  else yrs * 2 + 1

/--
现行《劳动合同法》第47条第1款、第2款经济补偿金计算函数（单位：分）。
当 `wageFen > 3 * localAvgWageFen` 时，同时触发：
1. 计算基数封顶于 `3 * localAvgWageFen`；
2. 计付年限封顶于 `12 年`（即 `24 个半月`）。
-/
def severanceFen (t : Tenure) (wageFen localAvgWageFen : Nat) : Nat :=
  let threeTimesAvg := 3 * localAvgWageFen
  let halfMonths := countedHalfMonths t
  if wageFen ≤ threeTimesAvg then
    (halfMonths * wageFen) / 2
  else
    let cappedHalfMonths := min halfMonths 24
    (cappedHalfMonths * threeTimesAvg) / 2

/-- 当折算年限不超过 12 年（`countedHalfMonths t ≤ 24`）时，经济补偿金关于工资单调不减。 -/
theorem severance_monotone_when_tenure_le_12y
    (t : Tenure) (avg w₁ w₂ : Nat)
    (hle : countedHalfMonths t ≤ 24) (hw : w₁ ≤ w₂) :
    severanceFen t w₁ avg ≤ severanceFen t w₂ avg := by
  unfold severanceFen
  dsimp only
  have hmin : min (countedHalfMonths t) 24 = countedHalfMonths t := Nat.min_eq_left hle
  split
  · split
    · exact Nat.div_le_div_right (Nat.mul_le_mul_left _ hw)
    · next h1 h2 =>
      rw [hmin]
      exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h1)
  · split
    · next h1 h2 => omega
    · exact Nat.le_refl _

/--
**核心缺陷定理（《劳动合同法》第47条第2款非单调悬崖）**：
对于任意当地职工月平均工资 `avg > 0`，只要劳动者工龄超过 12 年（`countedHalfMonths t ≥ 25`），
其月工资从 `3 * avg` 涨到 `3 * avg + 1`（哪怕只多 1 分钱）时，
法定经济补偿金必定**严格减少**！
-/
theorem severance_non_monotone_cliff
    (t : Tenure) (avg : Nat) (havg : 0 < avg) (ht : 25 ≤ countedHalfMonths t) :
    severanceFen t (3 * avg + 1) avg < severanceFen t (3 * avg) avg := by
  unfold severanceFen
  have h1 : 3 * avg ≤ 3 * avg := Nat.le_refl _
  have h2 : ¬ (3 * avg + 1 ≤ 3 * avg) := by omega
  simp only [h1, ↓reduceIte, h2]
  have hmin : min (countedHalfMonths t) 24 = 24 := Nat.min_eq_right (by omega)
  rw [hmin]
  have hmul : 24 * (3 * avg) + 2 ≤ countedHalfMonths t * (3 * avg) := by
    have hstep : 25 * (3 * avg) ≤ countedHalfMonths t * (3 * avg) :=
      Nat.mul_le_mul_right (3 * avg) ht
    omega
  omega

/-- 违法解除/终止劳动合同赔偿金（《劳动合同法》第87条、实施条例第25条）：经济补偿标准的二倍。 -/
def unlawfulTerminationDamagesFen (t : Tenure) (wageFen localAvgWageFen : Nat) : Nat :=
  2 * severanceFen t wageFen localAvgWageFen

theorem unlawful_damages_eq_two_times_severance (t : Tenure) (w avg : Nat) :
    unlawfulTerminationDamagesFen t w avg = 2 * severanceFen t w avg := rfl

/--
**具体公众算例定理（20年工龄、社平工资 10,000 元）**：
- 月薪 30,000 元（3,000,000 分）：N = 600,000 元，违法解除赔偿金 2N = 1,200,000 元；
- 月薪 30,001 元（3,000,100 分）：N = 360,000 元，违法解除赔偿金 2N = 720,000 元；
多赚 1 元月薪，合法补偿暴跌 240,000 元，违法赔偿暴跌 480,000 元！
-/
theorem severance_cliff_concrete_20y :
    let t : Tenure := { fullYears := 20, extraMonths := 0 }
    let avgFen := 1_000_000        -- 10,000.00 元
    let wageBefore := 3_000_000    -- 30,000.00 元
    let wageAfter := 3_000_100     -- 30,001.00 元
    severanceFen t wageBefore avgFen = 60_000_000 ∧
    severanceFen t wageAfter avgFen = 36_000_000 ∧
    unlawfulTerminationDamagesFen t wageBefore avgFen = 120_000_000 ∧
    unlawfulTerminationDamagesFen t wageAfter avgFen = 72_000_000 := by
  decide

/--
**修法建议草案模型（解除“双封顶”耦合）**：
修改《劳动合同法》第47条第2款，仅保留“月工资高于三倍社平工资时按三倍社平工资作为基数封顶”，
废除对高薪长工龄人群额外施加的“最高不超过十二年”突变截断。
-/
def severancePatchedFen (t : Tenure) (wageFen localAvgWageFen : Nat) : Nat :=
  let cappedBase := min wageFen (3 * localAvgWageFen)
  (countedHalfMonths t * cappedBase) / 2

/-- 修法补丁证明（一）：关于工资单调不减（彻底消灭多赚1元少拿24万的悬崖）。 -/
theorem severance_patched_monotone_wage (t : Tenure) (avg w₁ w₂ : Nat) (hw : w₁ ≤ w₂) :
    severancePatchedFen t w₁ avg ≤ severancePatchedFen t w₂ avg := by
  unfold severancePatchedFen
  have hbase : min w₁ (3 * avg) ≤ min w₂ (3 * avg) := by omega
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ hbase)

/-- 修法补丁证明（二）：关于工龄单调不减（工龄越长，补偿不低于工龄较短者）。 -/
theorem severance_patched_monotone_tenure (t₁ t₂ : Tenure) (w avg : Nat)
    (ht : countedHalfMonths t₁ ≤ countedHalfMonths t₂) :
    severancePatchedFen t₁ w avg ≤ severancePatchedFen t₂ w avg := by
  unfold severancePatchedFen
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ ht)

/--
**修法备选方案 B（保留 36 倍社平总额上限，消除跨越 3 倍线骤降断崖）**：
若立法政策仍希望控制高薪长期员工总封顶成本，应直接设置统一的总额上限 `12 × (3 * avg) = 36 * avg`，
而非仅在 `wage > 3 * avg` 时突然截断年限。该方案同样满足对工资与工龄的全局单调性。
-/
def severancePatchedTotalCapFen (t : Tenure) (wageFen localAvgWageFen : Nat) : Nat :=
  min (severancePatchedFen t wageFen localAvgWageFen) (36 * localAvgWageFen)

theorem severance_total_cap_monotone_wage (t : Tenure) (avg w₁ w₂ : Nat) (hw : w₁ ≤ w₂) :
    severancePatchedTotalCapFen t w₁ avg ≤ severancePatchedTotalCapFen t w₂ avg := by
  unfold severancePatchedTotalCapFen
  have h1 := severance_patched_monotone_wage t avg w₁ w₂ hw
  omega

theorem severance_total_cap_monotone_tenure (t₁ t₂ : Tenure) (w avg : Nat)
    (ht : countedHalfMonths t₁ ≤ countedHalfMonths t₂) :
    severancePatchedTotalCapFen t₁ w avg ≤ severancePatchedTotalCapFen t₂ w avg := by
  unfold severancePatchedTotalCapFen
  have h1 := severance_patched_monotone_tenure t₁ t₂ w avg ht
  omega

/--
**口径分裂（代通知金 vs 经济补偿金）**：
- 《劳动合同法实施条例》第20条：代通知金按“该劳动者**上一个月**的工资标准确定”；
- 《劳动合同法》第47条第3款：经济补偿月工资按“解除或者终止前**十二个月的平均工资**”确定。
当绩效/年终奖波动或临近离职前调薪时，二者在同一法律事实下产出截然不同的支付基数。
-/
def noticePayFen (lastMonthWageFen : Nat) : Nat := lastMonthWageFen

def avg12MonthWageFen (last12MonthsTotalFen : Nat) : Nat := last12MonthsTotalFen / 12

theorem notice_pay_base_divergence :
    let lastMonth := 800_000           -- 上一个月工资 8,000 元
    let prev11Total := 11 * 1_600_000  -- 前11个月含奖金均薪 16,000 元
    noticePayFen lastMonth < avg12MonthWageFen (prev11Total + lastMonth) := by
  decide

/-- 《实施条例》第20条修法建议补丁：将代通知金基数统一锚定至第47条第3款前十二个月平均工资。 -/
def noticePayPatchedFen (last12MonthsTotalFen : Nat) : Nat :=
  avg12MonthWageFen last12MonthsTotalFen

theorem notice_pay_patched_eq_severance_base (last12MonthsTotalFen : Nat) :
    noticePayPatchedFen last12MonthsTotalFen = avg12MonthWageFen last12MonthsTotalFen :=
  rfl

/--
**司法解释待填补空白（《劳动合同法》第14条第2款第(三)项）**：
“连续订立二次固定期限劳动合同……续订劳动合同的”：
- `employeeUnilateral`（北京等多数高院口径）：只要劳动者没有第39条过错及第40条第1/2项非过错解除情形并提出续订，用人单位必须订立无固定期限合同；
- `mutualConsentOnly`（上海传统口径）：需用人单位亦同意续订，方产生订立无固定期限合同义务；否则用人单位可依据第44条第(一)项到期终止。
-/
inductive Art14SecondTermInterpretation where
  | employeeUnilateral
  | mutualConsentOnly
  deriving DecidableEq, Repr

structure SecondTermCase where
  consecutiveFixedContracts : Nat
  noArt39Or40Exclusion : Bool  -- 第39条（过失性辞退）及第40条第1/2项（医疗期满/不能胜任等无过失性辞退）排除情形均不存在
  employeeRequestsRenewal : Bool
  employerConsentsRenewal : Bool
  deriving DecidableEq, Repr

def mustSignOpenEnded (interp : Art14SecondTermInterpretation) (c : SecondTermCase) : Bool :=
  c.consecutiveFixedContracts ≥ 2 &&
  c.noArt39Or40Exclusion &&
  c.employeeRequestsRenewal &&
  match interp with
  | .employeeUnilateral => true
  | .mutualConsentOnly => c.employerConsentsRenewal

/-- 证明两地司法口径在同一客观案情下输出完全相反的法律结论。 -/
theorem art14_interpretation_divergence :
    let caseFact : SecondTermCase :=
      { consecutiveFixedContracts := 2
        noArt39Or40Exclusion := true
        employeeRequestsRenewal := true
        employerConsentsRenewal := false }
    mustSignOpenEnded .employeeUnilateral caseFact = true ∧
    mustSignOpenEnded .mutualConsentOnly caseFact = false := by
  decide

/-- 未签书面劳动合同双倍工资差额封顶月数（第82条第1款 + 实施条例第6条、第7条：最多11个月）。 -/
def doubleWagePenaltyMonths (monthsWithoutContract : Nat) : Nat :=
  if monthsWithoutContract ≤ 1 then 0
  else min (monthsWithoutContract - 1) 11

theorem double_wage_max_11_months (m : Nat) : doubleWagePenaltyMonths m ≤ 11 := by
  unfold doubleWagePenaltyMonths
  split <;> omega

end CnLaw.Semantics.LaborContract
