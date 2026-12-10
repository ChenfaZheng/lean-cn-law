import CnLaw.Kernel.Basic

/-!
# CnLaw.Kernel.Index — 全法典结构一致性与开放纹理统计函数

提供可判定（`Decidable`）的法典级核验函数，供自动生成的 `SkeletonProofs.lean`
通过 `by decide` 在 Lean 4 内核中直接证明。
-/

namespace CnLaw

/-- 检查条文序号是否严格单调递增（无重复、无乱序，且非空）。 -/
def articlesStrictlyIncreasing (secs : List Sec) : Bool :=
  !secs.isEmpty && go secs
where
  go : List Sec → Bool
    | [] => true
    | [_] => true
    | a :: b :: rest => (a.articleNo < b.articleNo) && go (b :: rest)

/-- 检查条文序号是否从 `expectedStart` 起逐条连续（无跳号）。 -/
def articlesContiguousFrom (expected : Nat) : List Sec → Bool
  | [] => true
  | s :: rest => (s.articleNo == expected) && articlesContiguousFrom (expected + 1) rest

/-- 校验一部法律非空且条文编号既连续又严格递增。 -/
def statuteNumberingOk (st : Statute) : Bool :=
  !st.sections.isEmpty && articlesContiguousFrom st.expectedStartArticle st.sections

/-- 两个相邻且序号连续的条文分段列表拼接后仍保持从 `start` 起的连续性（用于大部法律分块核验）。 -/
theorem articlesContiguousFrom_append {start : Nat} {xs ys : List Sec}
    (hx : articlesContiguousFrom start xs = true)
    (hy : articlesContiguousFrom (start + xs.length) ys = true) :
    articlesContiguousFrom start (xs ++ ys) = true := by
  induction xs generalizing start with
  | nil => simpa using hy
  | cons x rest ih =>
    simp only [List.cons_append, articlesContiguousFrom, Bool.and_eq_true] at hx ⊢
    rcases hx with ⟨heq, hrest⟩
    refine ⟨heq, ih hrest ?_⟩
    simpa [List.length_cons, Nat.add_right_comm, Nat.add_assoc] using hy

private theorem articlesStrictlyIncreasing_go_of_contiguous (expected : Nat) (secs : List Sec)
    (h : articlesContiguousFrom expected secs = true) :
    articlesStrictlyIncreasing.go secs = true := by
  induction secs generalizing expected with
  | nil => rfl
  | cons a rest ih =>
    cases rest with
    | nil => rfl
    | cons b tail =>
      simp only [articlesContiguousFrom, Bool.and_eq_true, beq_iff_eq] at h
      rcases h with ⟨ha, hb, htail⟩
      simp only [articlesStrictlyIncreasing.go, Bool.and_eq_true, decide_eq_true_eq]
      refine ⟨by omega, ?_⟩
      exact ih (expected + 1) (by simp [articlesContiguousFrom, hb, htail])

/-- 只要一部法律通过编号连续性校验（`statuteNumberingOk`），其条文序号必然严格递增。 -/
theorem articlesStrictlyIncreasing_of_numbering_ok (st : Statute) (secs : List Sec)
    (hsecs : st.sections = secs) (h : statuteNumberingOk st = true) :
    articlesStrictlyIncreasing secs = true := by
  subst hsecs
  unfold statuteNumberingOk at h
  unfold articlesStrictlyIncreasing
  simp only [Bool.and_eq_true] at h ⊢
  exact ⟨h.1, articlesStrictlyIncreasing_go_of_contiguous st.expectedStartArticle st.sections h.2⟩

/-- 批量校验交叉引用列表中每一条引用均指向真实且现行有效的条/款。 -/
def allRefsOk (refs : List Ref) : Bool :=
  refs.all Ref.ok

theorem allRefsOk_sound {refs : List Ref} (h : allRefsOk refs = true) :
    ∀ r ∈ refs, r.site.sec.live r.site.path = true ∧ r.target.sec.live r.target.path = true := by
  intro r hr
  unfold allRefsOk at h
  rw [List.all_eq_true] at h
  exact Ref.ok_sound (h r hr)

/-- 两个已通过引用校验的列表拼接后仍整体通过（用于分块核验，避免单块递归深度膨胀）。 -/
theorem allRefsOk_append {xs ys : List Ref}
    (hx : allRefsOk xs = true) (hy : allRefsOk ys = true) :
    allRefsOk (xs ++ ys) = true := by
  unfold allRefsOk at hx hy ⊢
  simp [List.all_append, hx, hy]

/-- 校验下位法（如实施条例、司法解释）的效力位阶严格低于上位法。 -/
def hierarchyConsistent (upper lower : Statute) : Bool :=
  upper.level.outranks lower.level

/-- 统计一部法律中带有“开放纹理”（需要人类价值判断/裁量）标记的条文数。 -/
def countOpenTextureSections (secs : List Sec) : Nat :=
  (secs.filter (fun s => !s.openTexture.isEmpty)).length

end CnLaw
