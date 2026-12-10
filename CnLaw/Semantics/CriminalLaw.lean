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

end CnLaw.Semantics.CriminalLaw
