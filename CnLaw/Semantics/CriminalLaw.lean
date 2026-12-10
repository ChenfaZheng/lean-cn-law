import Init.Data.List.Perm

/-!
# 刑法总则：数项有期徒刑的并罚区间

第六十九条第一款，结合第四十五条、第九十九条。输入是一次判决所处理的数罪
各自宣告的普通有期徒刑，以整月计。适用本条的案件事实及各罪宣告刑由外部确定。
死刑与无期徒刑吸收、同种拘役/管制并罚上限及异种主刑并罚（第 69 条第 1–2 款）、
死缓/无期徒刑减刑（第 50、78、80 条）、附加刑（第 69 条第 3 款）、漏罪与新罪
（第 70、71 条）以及判决执行前先行羁押折抵（第 47 条）均在本模型范围外。
-/

namespace CnLaw.Semantics.CriminalLaw

/-- 决定执行有期徒刑时的闭区间，单位为月。 -/
structure SentenceRange where
  lowerMonths : Nat
  upperMonths : Nat
  deriving Repr, DecidableEq

private def ordinaryFixedTerm (months : Nat) : Bool :=
  decide (6 ≤ months ∧ months ≤ 180)

/-- 第六十九条第一款的分档上限：原始宣告刑合计满 35 年时由 20 年变为 25 年。 -/
def art69CapMonths (totalMonths : Nat) : Nat :=
  if totalMonths < 420 then 240 else 300

/-- 数项普通有期徒刑的执行区间。输入为空、仅有一项或单项不在第四十五条
普通有期徒刑范围时返回 `none`。此函数只计算区间，法院在区间内酌定刑期。 -/
def art69FixedTermRange (terms : List Nat) : Option SentenceRange :=
  if 2 ≤ terms.length ∧ terms.all ordinaryFixedTerm = true then
    some ⟨terms.foldr Nat.max 0, min terms.sum (art69CapMonths terms.sum)⟩
  else none

theorem art69_supported_iff (terms : List Nat) :
    (art69FixedTermRange terms).isSome = true ↔
      2 ≤ terms.length ∧ ∀ m ∈ terms, 6 ≤ m ∧ m ≤ 180 := by
  unfold art69FixedTermRange
  split <;> simp_all [ordinaryFixedTerm]

private theorem longest_le_iff (terms : List Nat) (n : Nat) :
    terms.foldr Nat.max 0 ≤ n ↔ ∀ m ∈ terms, m ≤ n := by
  induction terms with
  | nil => simp
  | cons m rest ih => simp [List.foldr, Nat.max_le, ih]

private theorem longest_le_sum (terms : List Nat) : terms.foldr Nat.max 0 ≤ terms.sum := by
  induction terms with
  | nil => decide
  | cons m rest ih =>
    simp only [List.foldr_cons, List.sum_cons, Nat.max_le]
    omega

/-- 对已返回的区间，任意候选刑期在其内，当且仅当其不低于各单项宣告刑、
不超过总和且不超过分档上限。 -/
theorem art69_range_spec {terms : List Nat} {r : SentenceRange}
    (h : art69FixedTermRange terms = some r) (months : Nat) :
    (r.lowerMonths ≤ months ∧ months ≤ r.upperMonths) ↔
      (∀ m ∈ terms, m ≤ months) ∧ months ≤ terms.sum ∧ months ≤ art69CapMonths terms.sum := by
  unfold art69FixedTermRange at h
  split at h
  · cases h
    simp only [longest_le_iff, Nat.le_min]
  · contradiction

theorem art69_range_nonempty {terms : List Nat} {r : SentenceRange}
    (h : art69FixedTermRange terms = some r) : r.lowerMonths ≤ r.upperMonths := by
  unfold art69FixedTermRange at h
  split at h
  · rename_i hvalid
    cases h
    have hm : ∀ m ∈ terms, 6 ≤ m ∧ m ≤ 180 := by
      simpa [ordinaryFixedTerm] using hvalid.2
    have hmax := (longest_le_iff terms 180).2 (fun m hmem => (hm m hmem).2)
    change terms.foldr Nat.max 0 ≤ min terms.sum (art69CapMonths terms.sum)
    apply Nat.le_min.mpr
    refine ⟨longest_le_sum terms, ?_⟩
    unfold art69CapMonths
    split <;> omega
  · contradiction

/-- 改变各罪输入顺序，只要保留所有原始宣告刑，结果相同。 -/
theorem art69_range_perm {xs ys : List Nat} (h : xs.Perm ys) :
    art69FixedTermRange xs = art69FixedTermRange ys := by
  have hmax : xs.foldr Nat.max 0 = ys.foldr Nat.max 0 := by
    apply h.foldr_eq'
    intro x _ y _ z
    exact Nat.max_left_comm y x z
  simp only [art69FixedTermRange, h.length_eq, h.all_eq (f := ordinaryFixedTerm),
    h.sum_nat, hmax]

/-- 三项宣告刑总和从 34 年 11 个月增至 35 年，上限增加五年，下限相同。 -/
theorem art69_35_year_boundary :
    art69FixedTermRange [180, 120, 119] = some ⟨180, 240⟩ ∧
    art69FixedTermRange [180, 120, 120] = some ⟨180, 300⟩ := by decide

/-- 软件回归反例：若仅保存每一对子组的上限，原始总和会丢失。
这里的中间数是计算摘要，而非另一罪的宣告刑。 -/
theorem art69_pairwise_cap_loses_total :
    let mergeUpper := fun (a b : Nat) => min (a + b) (art69CapMonths (a + b))
    mergeUpper (mergeUpper 180 120) 120 = 240 ∧
    mergeUpper 180 (mergeUpper 120 120) = 300 ∧
    art69FixedTermRange [180, 120, 120] = some ⟨180, 300⟩ := by decide

/-! ### 第87条、第89条：追诉时效期限、起算与中断

以“日序号”表示时间，按本仓库既有约定 **1 年 = 365 日**；具体期间的日历计算规则
（闰年、按月计算等）不在模型内。第87条按法定最高刑分档，第89条第1款区分一般犯罪
与连续/继续状态犯罪的起算点，第89条第2款把“期限以内又犯罪”建模为重新起算。

第88条“逃避侦查或者审判”“应当立案而不予立案”导致不受追诉期限限制，以及第87条
第（四）项“二十年以后认为必须追诉”是否报请核准，均属有权机关认定；模型只把核准
结果作为外部布尔输入，不代替机关判断。法定最高刑仅有拘役、管制而未达有期徒刑的
情形不在本分档模型内。
-/

/-- 第87条分档所用的法定最高刑；有期徒刑以整月计（第45条：6 个月以上 15 年以下）。 -/
inductive StatutoryMax where
  | fixedTerm (months : Nat)
  | life
  | death
  deriving DecidableEq, Repr

/--
第87条各档追诉期限（单位：年）。有期徒刑月数不在 6–180 的合法区间时返回 `none`；
“不满五年 / 五年以上不满十年 / 十年以上”三档的边界分别为 60、120 个月。
-/
def art87LimitYears (m : StatutoryMax) : Option Nat :=
  match m with
  | .fixedTerm months =>
      if months < 6 ∨ 180 < months then none
      else if months < 60 then some 5
      else if months < 120 then some 10
      else some 15
  | .life => some 20
  | .death => some 20

/-- 返回 `none` 恰为有期徒刑最高刑月数越界。 -/
theorem art87_limit_none_iff (m : StatutoryMax) :
    art87LimitYears m = none ↔
      ∃ months, m = .fixedTerm months ∧ (months < 6 ∨ 180 < months) := by
  cases m with
  | fixedTerm months =>
      by_cases hbad : months < 6 ∨ 180 < months
      · simp [art87LimitYears, hbad]
      · by_cases h5 : months < 60
        · simp [art87LimitYears, hbad, h5]
        · by_cases h12 : months < 120
          · simp [art87LimitYears, hbad, h5, h12]
          · simp [art87LimitYears, hbad, h5, h12]
  | life => simp [art87LimitYears]
  | death => simp [art87LimitYears]

/-- 分档临界：59 个月为 5 年档，满 60 个月升为 10 年档；满 120 个月升为 15 年档；无期与死刑为 20 年档。 -/
theorem art87_limit_boundaries :
    art87LimitYears (.fixedTerm 59) = some 5 ∧
    art87LimitYears (.fixedTerm 60) = some 10 ∧
    art87LimitYears (.fixedTerm 119) = some 10 ∧
    art87LimitYears (.fixedTerm 120) = some 15 ∧
    art87LimitYears (.fixedTerm 180) = some 15 ∧
    art87LimitYears .life = some 20 ∧
    art87LimitYears .death = some 20 := by
  decide

/--
第87条时效核验：在截止日前（含当日）均可追诉；20 年档期满后是否继续追诉，
由外部布尔输入 `sppApproval` 表示最高人民检察院核准结果。
日期早于犯罪日视为非法输入，返回 `none`。
-/
def art87AllowsProsecution (m : StatutoryMax) (startDay currentDay : Nat)
    (sppApproval : Bool) : Option Bool :=
  if currentDay < startDay then none else
  match art87LimitYears m with
  | none => none
  | some years =>
      let deadline := startDay + years * 365
      if currentDay ≤ deadline then some true
      else if decide (m = .life ∨ m = .death) && sppApproval then some true
      else some false

/-- 返回 `none` 恰为日期倒挂或法定最高刑输入越界。 -/
theorem art87_allows_none_iff (m : StatutoryMax) (startDay currentDay : Nat)
    (sppApproval : Bool) :
    art87AllowsProsecution m startDay currentDay sppApproval = none ↔
      currentDay < startDay ∨
        (∃ months, m = .fixedTerm months ∧ (months < 6 ∨ 180 < months)) := by
  unfold art87AllowsProsecution
  by_cases hcur : currentDay < startDay
  · simp [hcur]
  · cases hlim : art87LimitYears m with
    | none =>
        have hex : ∃ months, m = .fixedTerm months ∧ (months < 6 ∨ 180 < months) :=
          (art87_limit_none_iff m).1 hlim
        simp [hcur, hex]
    | some years =>
        have hnot : ¬ (∃ months, m = .fixedTerm months ∧ (months < 6 ∨ 180 < months)) := by
          intro hex
          have hn := (art87_limit_none_iff m).2 hex
          simp [hlim] at hn
        by_cases hdl : currentDay ≤ startDay + years * 365
        · simp [hcur, hdl, hnot]
        · by_cases hsp : (m = .life ∨ m = .death) ∧ sppApproval = true
          · simp [hcur, hdl, hnot, hsp]
          · simp [hcur, hdl, hnot, hsp]

/-- 在追诉期限截止日及以前，任何档位均可追诉，与最高检核准输入无关。 -/
theorem art87_within_limit_allows (m : StatutoryMax) (startDay currentDay : Nat)
    (sppApproval : Bool) (years : Nat) (hlim : art87LimitYears m = some years)
    (hstartle : startDay ≤ currentDay) (h : currentDay ≤ startDay + years * 365) :
    art87AllowsProsecution m startDay currentDay sppApproval = some true := by
  have hstart : ¬ currentDay < startDay := by omega
  simp [art87AllowsProsecution, hstart, hlim, h]

/-- 有期徒刑各档期满后不再追诉，即使输入了核准标志也不改变结论。 -/
theorem art87_expired_fixed_term_rejected (months startDay currentDay years : Nat)
    (hlim : art87LimitYears (.fixedTerm months) = some years)
    (h : startDay + years * 365 < currentDay) (sppApproval : Bool) :
    art87AllowsProsecution (.fixedTerm months) startDay currentDay sppApproval = some false := by
  have hstart : ¬ currentDay < startDay := by omega
  have hnot : ¬ currentDay ≤ startDay + years * 365 := by omega
  simp [art87AllowsProsecution, hstart, hlim, hnot]

/-- 无期徒刑、死刑档期满后，是否仍可追诉完全取决于最高检核准这一外部输入。 -/
theorem art87_expired_life_death_depends_spp (m : StatutoryMax) (startDay currentDay : Nat)
    (hm : m = .life ∨ m = .death) (sppApproval : Bool)
    (h : startDay + 20 * 365 < currentDay) :
    art87AllowsProsecution m startDay currentDay sppApproval = some sppApproval := by
  have hstart : ¬ currentDay < startDay := by omega
  have hnot : ¬ currentDay ≤ startDay + 20 * 365 := by omega
  rcases hm with rfl | rfl <;>
    by_cases hs : sppApproval <;>
    simp [art87AllowsProsecution, art87LimitYears, hstart, hnot, hs]

/--
第89条第1款：追诉期限从犯罪之日起计算；犯罪行为有连续或者继续状态的，
从犯罪行为终了之日起计算。连续状态却给出早于犯罪日的终了日时返回 `none`。
-/
def art89StartDate (crimeDay : Nat) (continuing : Bool) (endDay : Nat) : Option Nat :=
  if continuing && endDay < crimeDay then none
  else some (if continuing then endDay else crimeDay)

/-- 第89条第1款返回 `none` 恰为连续/继续状态且终了日早于犯罪日。 -/
theorem art89_start_none_iff (crimeDay : Nat) (continuing : Bool) (endDay : Nat) :
    art89StartDate crimeDay continuing endDay = none ↔
      continuing = true ∧ endDay < crimeDay := by
  cases continuing <;> simp [art89StartDate]

/-- 输入合法时，第89条第1款的起算点恰好是犯罪日或连续/继续行为的终了日。 -/
theorem art89_start_spec (crimeDay : Nat) (continuing : Bool) (endDay : Nat)
    (hvalid : ¬(continuing = true ∧ endDay < crimeDay)) :
    (art89StartDate crimeDay continuing endDay).getD crimeDay =
      (if continuing then endDay else crimeDay) := by
  cases continuing with
  | false => simp [art89StartDate]
  | true =>
      simp [art89StartDate] at hvalid ⊢
      have hnot : ¬ endDay < crimeDay := by omega
      simp [hnot]

/--
第89条第2款：在追诉期限以内又犯罪的，前罪追诉期限从犯后罪之日起计算。
以“当前起算锚点 + 完整期限”为窗口；后罪发生在锚点当日到截止日（含本数）时
把锚点改为后罪日，否则不变。列表无需有序，早于当前锚点或晚于截止日的日期被忽略。
-/
def art89InterruptionAnchor (startDay limitYears : Nat) (laterCrimes : List Nat) : Nat :=
  laterCrimes.foldl
    (fun anchor d => if anchor ≤ d ∧ d ≤ anchor + limitYears * 365 then d else anchor)
    startDay

/-- 由当前锚点推出的前罪追诉截止日（含当日）。 -/
def art89Deadline (startDay limitYears : Nat) (laterCrimes : List Nat) : Nat :=
  art89InterruptionAnchor startDay limitYears laterCrimes + limitYears * 365

/-- 任意后罪日期序列都不会把起算锚点前移到犯罪日之前。 -/
theorem art89_anchor_ge_start (startDay limitYears : Nat) (laterCrimes : List Nat) :
    startDay ≤ art89InterruptionAnchor startDay limitYears laterCrimes := by
  induction laterCrimes generalizing startDay with
  | nil => simp [art89InterruptionAnchor]
  | cons d ds ih =>
      unfold art89InterruptionAnchor
      simp only [List.foldl_cons]
      by_cases h : startDay ≤ d ∧ d ≤ startDay + limitYears * 365
      · simp [h]
        exact Nat.le_trans h.1 (ih d)
      · simp [h]
        exact ih startDay

/-- “期限以内”包含截止日当天：恰在截止日又犯罪，前罪期限从该日后罪日起重新计算。 -/
theorem art89_reset_at_deadline_inclusive (startDay limitYears : Nat) :
    art89InterruptionAnchor startDay limitYears [startDay + limitYears * 365] =
      startDay + limitYears * 365 := by
  simp [art89InterruptionAnchor]

/-- 晚于截止日一天再犯罪，不再触发前罪期限重新计算。 -/
theorem art89_no_reset_one_day_later (startDay limitYears : Nat) :
    art89InterruptionAnchor startDay limitYears [startDay + limitYears * 365 + 1] = startDay := by
  unfold art89InterruptionAnchor
  simp only [List.foldl_cons, List.foldl_nil]
  have hnot : ¬ startDay + limitYears * 365 + 1 ≤ startDay + limitYears * 365 := by omega
  simp [hnot]

/-- 向日期链末端追加一个后罪时，锚点只由追加日与旧锚点决定。 -/
private theorem art89InterruptionAnchor_snoc (startDay limitYears d : Nat)
    (laterCrimes : List Nat) :
    art89InterruptionAnchor startDay limitYears (laterCrimes ++ [d]) =
      (if art89InterruptionAnchor startDay limitYears laterCrimes ≤ d ∧
         d ≤ art89InterruptionAnchor startDay limitYears laterCrimes + limitYears * 365
       then d else art89InterruptionAnchor startDay limitYears laterCrimes) := by
  unfold art89InterruptionAnchor
  rw [List.foldl_append]
  rfl

/-- 以完整期限（年）为间隔生成有限次“又犯罪”日期链：第 n 次发生在起点后第 n 个完整期限日。 -/
def crimeChain (startDay limitYears : Nat) : Nat → List Nat
  | 0 => []
  | n + 1 => crimeChain startDay limitYears n ++ [startDay + (n + 1) * (limitYears * 365)]

/-- 若每次“又犯罪”都恰落在当前截止日，锚点每次前移一个完整期限。 -/
theorem art89_anchor_chain (startDay limitYears n : Nat) (hpos : 0 < limitYears) :
    art89InterruptionAnchor startDay limitYears (crimeChain startDay limitYears n) =
      startDay + n * (limitYears * 365) := by
  induction n with
  | zero => simp [crimeChain, art89InterruptionAnchor]
  | succ n ih =>
      rw [crimeChain, art89InterruptionAnchor_snoc, ih]
      have hanch : startDay + n * (limitYears * 365) ≤
          startDay + (n + 1) * (limitYears * 365) := by
        rw [Nat.succ_mul]
        omega
      have hwin : startDay + (n + 1) * (limitYears * 365) ≤
          startDay + n * (limitYears * 365) + limitYears * 365 := by
        rw [Nat.succ_mul]
        omega
      simp [hanch, hwin]

/-- 有限次链条下，前罪追诉截止日为起点加上 (n+1) 个完整期限。 -/
theorem art89_deadline_chain (startDay limitYears n : Nat) (hpos : 0 < limitYears) :
    art89Deadline startDay limitYears (crimeChain startDay limitYears n) =
      startDay + (n + 1) * (limitYears * 365) := by
  unfold art89Deadline
  rw [art89_anchor_chain startDay limitYears n hpos]
  rw [Nat.succ_mul]
  omega

/--
**制度性阶梯（不计入缺陷表）**：只要每次“又犯罪”落在当前截止日当天，
有限多起后罪即可把前罪截止日推过任意给定日期；这是第89条第2款“从后罪日起重新计算”
自带的结构，不是期限计算错误。是否调整属于立法政策，模型不替立法机关判断。
-/
theorem art89_deadline_unbounded (startDay limitYears bound : Nat) (hpos : 0 < limitYears) :
    ∃ n, bound < art89Deadline startDay limitYears (crimeChain startDay limitYears n) := by
  refine ⟨bound + 1, ?_⟩
  rw [art89_deadline_chain startDay limitYears (bound + 1) hpos]
  have h365 : 1 ≤ limitYears * 365 := by omega
  have hmul := Nat.mul_le_mul_left (bound + 1) h365
  have hmono := Nat.mul_le_mul_right (limitYears * 365) (show bound + 1 ≤ bound + 1 + 1 by omega)
  omega

end CnLaw.Semantics.CriminalLaw
