/-!
# 民间借贷司法解释：利率保护上限、砍头息还原与复利双约束核验

本模块依据《最高人民法院关于审理民间借贷案件适用法律若干问题的规定》
（2020年12月29日第二次修正，法释〔2020〕17号，2021年1月1日施行，逐字语料见
`corpus/private_lending_interp.md`）第 25、26、27、29 条构建精确整数模型：

- 金额统一以**分**（`1 元 = 100 分`）计量，年化利率统一以**基点**（万分率 `bps`，`1% = 100 bps`，
  `100% = 10,000 bps`）计量；
- 所有关键边界与不等式均采用精确整数交叉相乘或同分母分子表达，杜绝除法截断误差；
- 未建模事项：2020年8月20日前受理案件的新旧司法解释分段衔接（第31条）、第28条未约定利率的区分处理、
  第30条提前还款例外、多期部分还款的本息冲抵顺序，以及职业放贷人/合同效力等事实裁量问题。
-/

namespace CnLaw.Semantics.PrivateLending

/-- 利率分母常量：100% = 10,000 基点（bps）。 -/
def bpsScale : Nat := 10_000

/-- 法定利率保护上限：合同成立时一年期贷款市场报价利率（LPR）的四倍（第25条第1款）。 -/
def lprCapBps (lprBps : Nat) : Nat := 4 * lprBps

/-- 第25条第1款：受人民法院保护的借期内年化利率（基点）。 -/
def art25ProtectedRateBps (agreedBps lprBps : Nat) : Nat :=
  min agreedBps (lprCapBps lprBps)

theorem art25_protected_le_bounds (agreedBps lprBps : Nat) :
    art25ProtectedRateBps agreedBps lprBps ≤ agreedBps ∧
    art25ProtectedRateBps agreedBps lprBps ≤ lprCapBps lprBps := by
  unfold art25ProtectedRateBps
  omega

theorem art25_protected_eq_agreed_iff (agreedBps lprBps : Nat) :
    art25ProtectedRateBps agreedBps lprBps = agreedBps ↔
      agreedBps ≤ lprCapBps lprBps := by
  unfold art25ProtectedRateBps
  omega

/--
第26条：预先在本金中扣除利息（“砍头息”）时，应当将实际出借的金额认定为本金。
若预扣额不小于借据载明金额（无有效正实付本金），返回 `none`。
-/
def art26ActualPrincipalFen (facePrincipalFen preDeductedFen : Nat) : Option Nat :=
  if preDeductedFen < facePrincipalFen then
    some (facePrincipalFen - preDeductedFen)
  else
    none

theorem art26_actual_principal_some_iff (facePrincipalFen preDeductedFen : Nat) :
    (art26ActualPrincipalFen facePrincipalFen preDeductedFen).isSome = true ↔
      preDeductedFen < facePrincipalFen := by
  unfold art26ActualPrincipalFen
  split <;> simp_all

/--
**第26条精确边界定理（砍头息导致名义计息严格超限）**：
只要存在正预扣额（`0 < preDeductedFen < facePrincipalFen`）与正名义利率（`0 < nominalRateBps`），
按借据名义本金计算的利息分子（`facePrincipalFen * nominalRateBps`）必然**严格大于**
按第26条还原后的实际本金以同一利率计算的利息分子；特别地，当名义利率卡线等于 `4 * lprBps > 0` 时，
砍头息必然导致真实利率严格突破 4 倍 LPR 法定保护上限。
-/
theorem art26_pre_deduction_strictly_inflates_effective_rate
    {facePrincipalFen preDeductedFen actualFen nominalRateBps : Nat}
    (hactual : art26ActualPrincipalFen facePrincipalFen preDeductedFen = some actualFen)
    (hpre : 0 < preDeductedFen)
    (hrate : 0 < nominalRateBps) :
    actualFen * nominalRateBps < facePrincipalFen * nominalRateBps := by
  unfold art26ActualPrincipalFen at hactual
  split at hactual
  · cases hactual
    have hlt : facePrincipalFen - preDeductedFen < facePrincipalFen := by omega
    exact Nat.mul_lt_mul_of_pos_right hlt hrate
  · contradiction

/--
第27条第1款按每期等额利率复利滚动 `periods` 期后的本息和精确分子
（统一以 `bpsScale ^ periods` 为分母，零舍入误差）：
`principal * (10_000 + rateBps) ^ periods`。
-/
def compoundAmountNum (principal rateBps periods : Nat) : Nat :=
  principal * (bpsScale + rateBps) ^ periods

/--
第27条第2款全程单利封顶本息和的同分母精确分子（适用于 `periods ≥ 1`，分母同样为 `bpsScale ^ periods`）：
`principal * (10_000 + periods * capRateBps) * 10_000 ^ (periods - 1)`。
当 `periods = 0` 时退化为最初本金 `principal`。
-/
def simpleCapAmountNum (principal capRateBps periods : Nat) : Nat :=
  if periods = 0 then principal
  else principal * (bpsScale + periods * capRateBps) * bpsScale ^ (periods - 1)

/--
第27条第1款与第2款双重约束下受保护的期末本息和精确分子（分母为 `bpsScale ^ periods`）：
先依第1款将单期计入本金的利率封顶于 `art25ProtectedRateBps agreedBps lprBps`，
再依第2款将最终本息和封顶于最初本金按 4 倍 LPR 计算的全程单利本息和。
-/
def art27SupportedAmountNum (principal agreedBps lprBps periods : Nat) : Nat :=
  let periodRate := art25ProtectedRateBps agreedBps lprBps
  min (compoundAmountNum principal periodRate periods)
      (simpleCapAmountNum principal (lprCapBps lprBps) periods)

/-- 单期借款（`periods = 1`）不产生复利滚算，第27条第1款与第2款封顶分子严格相等。 -/
theorem art27_single_period_no_gap (principal rateBps : Nat) :
    compoundAmountNum principal rateBps 1 = simpleCapAmountNum principal rateBps 1 := by
  unfold compoundAmountNum simpleCapAmountNum
  simp

private theorem bernoulli_strict (r : Nat) (hr : 0 < r) :
    ∀ k : Nat, (bpsScale + (k + 2) * r) * bpsScale ^ (k + 1) < (bpsScale + r) ^ (k + 2)
  | 0 => by
      simp only [Nat.zero_add, Nat.pow_one]
      have hsq : (bpsScale + r) ^ 2 = bpsScale * bpsScale + 2 * r * bpsScale + r * r := by
        rw [Nat.pow_succ, Nat.pow_one]
        rw [Nat.mul_add, Nat.add_mul, Nat.add_mul]
        have h1 : bpsScale * r = r * bpsScale := Nat.mul_comm _ _
        have h2 : 2 * r * bpsScale = r * bpsScale + r * bpsScale := by
          rw [Nat.two_mul, Nat.add_mul]
        omega
      have hlhs : (bpsScale + 2 * r) * bpsScale = bpsScale * bpsScale + 2 * r * bpsScale := by
        rw [Nat.add_mul]
      have hrr : 0 < r * r := Nat.mul_pos hr hr
      omega
  | k + 1 => by
      have ih := bernoulli_strict r hr k
      have hpos : 0 < bpsScale + r := by unfold bpsScale; omega
      have hstep :
          (bpsScale + (k + 2) * r) * bpsScale ^ (k + 1) * (bpsScale + r) <
            (bpsScale + r) ^ (k + 2) * (bpsScale + r) :=
        Nat.mul_lt_mul_of_pos_right ih hpos
      have hpow : (bpsScale + r) ^ (k + 2) * (bpsScale + r) = (bpsScale + r) ^ (k + 3) := rfl
      rw [hpow] at hstep
      have hle :
          (bpsScale + (k + 3) * r) * bpsScale ^ (k + 2) ≤
            (bpsScale + (k + 2) * r) * bpsScale ^ (k + 1) * (bpsScale + r) := by
        have h1 : bpsScale ^ (k + 2) = bpsScale ^ (k + 1) * bpsScale := by
          rw [Nat.pow_succ]
        rw [h1]
        have hleft :
            (bpsScale + (k + 3) * r) * (bpsScale ^ (k + 1) * bpsScale) =
              ((bpsScale + (k + 3) * r) * bpsScale) * bpsScale ^ (k + 1) := by
          rw [← Nat.mul_assoc, Nat.mul_right_comm]
        have hright :
            (bpsScale + (k + 2) * r) * bpsScale ^ (k + 1) * (bpsScale + r) =
              ((bpsScale + (k + 2) * r) * (bpsScale + r)) * bpsScale ^ (k + 1) := by
          rw [Nat.mul_right_comm]
        rw [hleft, hright]
        apply Nat.mul_le_mul_right
        have hexp :
            (bpsScale + (k + 3) * r) * bpsScale ≤
              (bpsScale + (k + 2) * r) * (bpsScale + r) := by
          have h3 : (k + 3) * r = (k + 2) * r + r := by
            rw [show k + 3 = (k + 2) + 1 by omega, Nat.add_mul, Nat.one_mul]
          rw [h3]
          simp only [Nat.add_mul, Nat.mul_add]
          have hcomm : bpsScale * r = r * bpsScale := Nat.mul_comm _ _
          omega
        exact hexp
      exact Nat.lt_of_le_of_lt hle hstep

/--
**第27条核心全称定理（满额合法复利在任意 `periods ≥ 2` 期必然触发第2款单利总封顶）**：
只要最初本金 `principal > 0`、单期合法利率 `rateBps > 0`（例如恰好等于 4 倍 LPR）且滚动期数 `periods ≥ 2`，
仅按第27条第1款复利滚算的期末本息和**严格超过**以同一利率按最初本金计算的全程单利上限。
因此满额卡线 4 倍 LPR 的复利转本在两期及以上必然触发第27条第2款的二次削平。
-/
theorem art27_compound_strictly_exceeds_simple_cap
    (principal rateBps periods : Nat)
    (hp : 0 < principal)
    (hr : 0 < rateBps)
    (hn : 2 ≤ periods) :
    simpleCapAmountNum principal rateBps periods <
      compoundAmountNum principal rateBps periods := by
  obtain ⟨k, rfl⟩ : ∃ k, periods = k + 2 := ⟨periods - 2, by omega⟩
  unfold simpleCapAmountNum compoundAmountNum
  have hne : k + 2 ≠ 0 := by omega
  simp only [hne, ↓reduceIte]
  have hlt := bernoulli_strict rateBps hr k
  have hmul :
      principal * ((bpsScale + (k + 2) * rateBps) * bpsScale ^ (k + 1)) <
        principal * (bpsScale + rateBps) ^ (k + 2) :=
    Nat.mul_lt_mul_of_pos_left hlt hp
  simpa [Nat.mul_assoc] using hmul

/-- 第27条双重约束守恒定理：受保护期末本息和恒不超过第2款全程 4 倍 LPR 单利上限。 -/
theorem art27_supported_le_simple_cap
    (principal agreedBps lprBps periods : Nat) :
    art27SupportedAmountNum principal agreedBps lprBps periods ≤
      simpleCapAmountNum principal (lprCapBps lprBps) periods := by
  unfold art27SupportedAmountNum
  exact Nat.min_le_right _ _

/--
**第27条具体公众算例定理（10 万元本金、1 年期 LPR 3.45%、4 倍上限 13.80%、复利 2 期）**：
- 仅按第27条第1款合法转本滚算：期末本息和为 **129,504.40 元**（分子 `12_950_440_000_000_00` / `10_000^2`）；
- 按第27条第2款全程单利封顶：最高支持 **127,600.00 元**（分子 `12_760_000_000_000_00` / `10_000^2`）；
- 复利多出的 **1,904.40 元**依法不予支持，`art27SupportedAmountNum` 精确截断至单利封顶线。
-/
theorem art27_two_period_concrete_100k :
    let principalFen := 10_000_000  -- 100,000.00 元
    let lprBps := 345               -- 3.45%（4 倍 LPR = 13.80% = 1380 bps）
    let capBps := lprCapBps lprBps
    compoundAmountNum principalFen capBps 2 = 1_295_044_000_000_000 ∧
    simpleCapAmountNum principalFen capBps 2 = 1_276_000_000_000_000 ∧
    art27SupportedAmountNum principalFen capBps lprBps 2 = 1_276_000_000_000_000 := by
  decide

/--
第29条：逾期利率、违约金与其他费用一并主张时，受保护总年化费率以合同成立时 4 倍 LPR 为限（基点）。
-/
def art29ProtectedTotalBps (overdueBps penaltyBps otherFeeBps lprBps : Nat) : Nat :=
  min (overdueBps + penaltyBps + otherFeeBps) (lprCapBps lprBps)

/-- 第29条抗拆单封顶定理：无论如何拆分为逾期利息、违约金或其他费用，总受保护费率恒不超过 4 倍 LPR。 -/
theorem art29_total_capped_at_four_lpr
    (overdueBps penaltyBps otherFeeBps lprBps : Nat) :
    art29ProtectedTotalBps overdueBps penaltyBps otherFeeBps lprBps ≤ lprCapBps lprBps ∧
    art29ProtectedTotalBps overdueBps penaltyBps otherFeeBps lprBps ≤
      overdueBps + penaltyBps + otherFeeBps := by
  unfold art29ProtectedTotalBps
  omega

/-- 第29条单调性定理：总受保护费率关于逾期利率、违约金、其他费用与 LPR 基准均单调不减。 -/
theorem art29_monotone
    (o₁ o₂ p₁ p₂ f₁ f₂ l₁ l₂ : Nat)
    (ho : o₁ ≤ o₂) (hp : p₁ ≤ p₂) (hf : f₁ ≤ f₂) (hl : l₁ ≤ l₂) :
    art29ProtectedTotalBps o₁ p₁ f₁ l₁ ≤ art29ProtectedTotalBps o₂ p₂ f₂ l₂ := by
  unfold art29ProtectedTotalBps lprCapBps
  omega

end CnLaw.Semantics.PrivateLending
