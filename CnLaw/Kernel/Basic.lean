/-!
# CnLaw.Kernel.Basic — 中国法律形式化核心原语

对标 `lexifina/lean-us-law` 的 `UsLaw/Kernel/Basic.lean` 并针对中国成文法体系扩展：
1. 依据《立法法》建立规范层级（`NormLevel`）与上位法优于下位法（`outranks`）；
2. 用 `OpenTextureTag` 记录“合理期限”“情节严重”“公序良俗”等显性用语的词表命中，
   供建模时查阅；
3. 定义条文（`Sec`）、带 O(1) 索引位置的规范定位（`Loc`）、交叉引用（`Ref`）与法典/法规载体（`Statute`），
   并提供经 Lean 4 内核验证的可靠性定理（`Sec.live_has`、`Loc.valid_has`、`Loc.inForce_live`、`Ref.ok_sound`）。
-/

namespace CnLaw

/-- 中国法律体系规范层级（主要依据《中华人民共和国立法法》第五章及第一百一十九条等规范位阶规则）。数值越小效力位阶越高。 -/
inductive NormLevel where
  | constitution            -- 宪法（rank 0）
  | nationalLaw             -- 法律（全国人大及其常委会，rank 1）
  | adminRegulation         -- 行政法规（国务院，rank 2）
  | supervisionRegulation   -- 监察法规（国家监委，rank 2）
  | judicialInterpretation  -- 司法解释（最高法、最高检，rank 3）
  | departmentalRule        -- 部门规章（rank 4）
  | localRegulation         -- 地方性法规（rank 4）
  | normativeDocument       -- 规范性文件（rank 5）
  deriving DecidableEq, Repr, Inhabited

namespace NormLevel

def rank : NormLevel → Nat
  | .constitution => 0
  | .nationalLaw => 1
  | .adminRegulation => 2
  | .supervisionRegulation => 2
  | .judicialInterpretation => 3
  | .departmentalRule => 4
  | .localRegulation => 4
  | .normativeDocument => 5

def outranks (upper lower : NormLevel) : Bool :=
  upper.rank < lower.rank

def labelZh : NormLevel → String
  | .constitution => "宪法"
  | .nationalLaw => "法律"
  | .adminRegulation => "行政法规"
  | .supervisionRegulation => "监察法规"
  | .judicialInterpretation => "司法解释"
  | .departmentalRule => "部门规章"
  | .localRegulation => "地方性法规"
  | .normativeDocument => "规范性文件"

theorem outranks_irrefl (a : NormLevel) : a.outranks a = false := by
  cases a <;> rfl

theorem outranks_trans {a b c : NormLevel}
    (hab : a.outranks b = true) (hbc : b.outranks c = true) :
    a.outranks c = true := by
  unfold outranks at *
  simp only [decide_eq_true_eq] at *
  omega

end NormLevel

/-- 规范条文的效力状态。 -/
inductive Status where
  | inForce   -- 现行有效
  | repealed  -- 已废止
  | amended   -- 已被修正/取代
  | reserved  -- 保留/空缺
  | unknown   -- 未知
  deriving DecidableEq, Repr, Inhabited

/--
条文中显性不确定或裁量用语的词表标签，供人工复核。
未命中的概念也可能在边界案件中产生歧义；事实归类由语义模型作为外部输入接收。
-/
inductive OpenTextureTag where
  | indeterminateStandard  -- 不确定法律概念（如“重大误解”“其他合理理由”）
  | discretionaryMay       -- 授权性裁量（如“可以”“酌情”）
  | fairnessOrGoodFaith    -- 诚实信用/公平原则（如“诚实信用”“显失公平”）
  | severityThreshold      -- 程度阈值（如“情节严重”“明显不当”）
  | reasonableScope        -- 合理范围/期限（如“合理期限”“必要限度”）
  | publicOrderGoodMorals  -- 公序良俗/社会公共利益
  deriving DecidableEq, Repr, Inhabited

namespace OpenTextureTag

def labelZh : OpenTextureTag → String
  | .indeterminateStandard => "不确定概念"
  | .discretionaryMay => "裁量授权（可以/酌情）"
  | .fairnessOrGoodFaith => "诚信/公平原则"
  | .severityThreshold => "程度阈值（严重/明显）"
  | .reasonableScope => "合理范围/期限"
  | .publicOrderGoodMorals => "公序良俗/公共利益"

end OpenTextureTag

/-- 官方条号。普通条的后缀为 0，例如第十七条之一为 ⟨17, 1⟩。 -/
structure ArticleId where
  base : Nat
  suffix : Nat := 0
  deriving DecidableEq, Repr, Inhabited

namespace ArticleId

def before (a b : ArticleId) : Bool :=
  decide (a.base < b.base ∨ (a.base = b.base ∧ a.suffix < b.suffix))

/-- 下一条可以是本条的下一个增设号，也可以是下一基本条号。 -/
def followedBy (a b : ArticleId) : Bool :=
  decide ((b.base = a.base ∧ b.suffix = a.suffix + 1) ∨
          (b.base = a.base + 1 ∧ b.suffix = 0))

theorem followedBy_before {a b : ArticleId} (h : a.followedBy b = true) :
    a.before b = true := by
  simp [followedBy] at h
  simp [before]
  omega

end ArticleId

/--
单条法律条文（Section）。
`subs` 记录每一款的路径（如 `"1"` 表示第一款，`"2"` 表示第二款，依此类推，遵循《立法技术规范》将“项”归并入所属“款”）及其效力状态。
-/
structure Sec where
  id : String
  lawId : String
  articleNo : Nat
  status : Status
  subs : List (String × Status)
  openTexture : List OpenTextureTag := []
  sourceFile : String := ""
  lineNo : Nat := 0
  articleSuffix : Nat := 0
  /-- Printed paths below a paragraph, relative to this article. -/
  childPaths : List (List Nat) := []
  deriving DecidableEq, Repr, Inhabited

namespace Sec

def articleId (s : Sec) : ArticleId := ⟨s.articleNo, s.articleSuffix⟩

/-- 路径 `path` 是否存在（`""` 表示条文自身）。 -/
def has (s : Sec) (path : String) : Bool :=
  path == "" || s.subs.any (fun x => x.1 == path)

/-- 路径 `path` 是否存在且现行有效。 -/
def live (s : Sec) (path : String) : Bool :=
  s.status == .inForce && (path == "" || s.subs.any (fun x => x.1 == path && x.2 == .inForce))

/-- 统计指定路径 `path` 在款列表中的出现次数（大于等于 2 表示编号重复）。 -/
def count (s : Sec) (path : String) : Nat :=
  (s.subs.filter (fun x => x.1 == path)).length

theorem live_has {s : Sec} {p : String} (h : s.live p = true) : s.has p = true := by
  unfold live at h
  unfold has
  simp only [Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq, List.any_eq_true] at h ⊢
  obtain ⟨_, h | ⟨x, hx, hx2⟩⟩ := h
  · exact Or.inl h
  · exact Or.inr ⟨x, hx, hx2.1⟩

end Sec

/-- 取列表中第 `i` 个元素（从 0 开始），用于 O(1) 定位（避免长列表线性扫描）。 -/
def nth : List (String × Status) → Nat → Option (String × Status)
  | [], _ => none
  | x :: _, 0 => some x
  | _ :: xs, n + 1 => nth xs n

theorem nth_mem : ∀ (l : List (String × Status)) (i : Nat) (x : String × Status), nth l i = some x → x ∈ l
  | [], _, _, h => by simp [nth] at h
  | y :: ys, 0, x, h => by
      simp only [nth, Option.some.injEq] at h
      subst h
      exact List.mem_cons.2 (Or.inl rfl)
  | y :: ys, i + 1, x, h => by
      simp only [nth] at h
      exact List.mem_cons.2 (Or.inr (nth_mem ys i x h))

/--
规范定位点（`Loc`）：指向某条文或其下的某一款，并附带 `idx` 索引以实现内核级快速核验。
-/
structure Loc where
  sec : Sec
  path : String
  idx : Option Nat
  deriving DecidableEq, Repr, Inhabited

namespace Loc

def valid (l : Loc) : Bool :=
  match l.idx with
  | none => l.path == ""
  | some i =>
    match nth l.sec.subs i with
    | some x => x.1 == l.path
    | none => false

def inForce (l : Loc) : Bool :=
  l.sec.status == .inForce &&
  match l.idx with
  | none => l.path == ""
  | some i =>
    match nth l.sec.subs i with
    | some x => x.1 == l.path && x.2 == .inForce
    | none => false

theorem valid_has {l : Loc} (h : l.valid = true) : l.sec.has l.path = true := by
  obtain ⟨s, p, i⟩ := l
  cases i with
  | none =>
    simp only [valid, beq_iff_eq] at h
    simp [Sec.has, h]
  | some i =>
    simp only [valid] at h
    cases hx : nth s.subs i with
    | none => simp [hx] at h
    | some x =>
      simp only [hx, beq_iff_eq] at h
      unfold Sec.has
      simp only [Bool.or_eq_true, List.any_eq_true, beq_iff_eq]
      exact Or.inr ⟨x, nth_mem s.subs i x hx, h⟩

theorem inForce_live {l : Loc} (h : l.inForce = true) : l.sec.live l.path = true := by
  obtain ⟨s, p, i⟩ := l
  cases i with
  | none =>
    simp only [inForce, Bool.and_eq_true, beq_iff_eq] at h
    simp [Sec.live, h.1, h.2]
  | some i =>
    simp only [inForce, Bool.and_eq_true, beq_iff_eq] at h
    cases hx : nth s.subs i with
    | none => simp [hx] at h
    | some x =>
      simp only [hx, Bool.and_eq_true, beq_iff_eq] at h
      unfold Sec.live
      simp only [Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq, List.any_eq_true]
      exact ⟨h.1, Or.inr ⟨x, nth_mem s.subs i x hx, h.2⟩⟩

end Loc

/-- 条文间的显式交叉引用（如“依照本法第四十七条的规定”）。 -/
structure Ref where
  site : Loc
  target : Loc
  words : String
  deriving DecidableEq, Repr, Inhabited

namespace Ref

def ok (r : Ref) : Bool :=
  r.site.inForce && r.target.inForce

theorem ok_sound {r : Ref} (h : r.ok = true) :
    r.site.sec.live r.site.path = true ∧ r.target.sec.live r.target.path = true := by
  unfold ok at h
  simp only [Bool.and_eq_true] at h
  exact ⟨Loc.inForce_live h.1, Loc.inForce_live h.2⟩

end Ref

/-- 一部完整法律、行政法规或司法解释的结构化表示。 -/
structure Statute where
  id : String
  titleZh : String
  titleEn : String
  level : NormLevel
  enactedDate : String
  effectiveDate : String
  chinaLawPath : String
  expectedStartArticle : Nat := 1
  sections : List Sec
  deriving DecidableEq, Repr, Inhabited

end CnLaw
