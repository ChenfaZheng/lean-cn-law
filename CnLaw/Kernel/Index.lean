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
    | a :: b :: rest => a.articleId.before b.articleId && go (b :: rest)

/-- 检查条文序号是否从 `expectedStart` 起逐条连续（无跳号）。 -/
def articlesContiguousFrom (expected : Nat) : List Sec → Bool
  | [] => true
  | s :: rest => s.articleId == ⟨expected, 0⟩ && go s.articleId rest
where
  go (previous : ArticleId) : List Sec → Bool
    | [] => true
    | s :: rest => previous.followedBy s.articleId && go s.articleId rest

/-- 校验一部法律非空且条文编号既连续又严格递增。 -/
def statuteNumberingOk (st : Statute) : Bool :=
  !st.sections.isEmpty && articlesContiguousFrom st.expectedStartArticle st.sections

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
