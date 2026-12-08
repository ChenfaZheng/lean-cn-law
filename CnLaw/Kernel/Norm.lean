import CnLaw.Kernel.Basic

/-!
# CnLaw.Kernel.Norm — 霍菲尔德规范语义层（Hohfeldian Normative Layer）

对标 `lexifina/lean-us-law` 的 `UsLaw/Kernel/Norm.lean`：
将法律条文抽象为“行为主体 × 规范类型 × 行为内容 × 前提条件 × 但书例外 × 数量标准 × 原文引证”。
`Coverage` 用于证明所抽取的规则均精确锚定到真实存在的条/款节点。
-/

namespace CnLaw

/-- 法律规范的霍菲尔德基本模态。 -/
inductive NKind where
  | duty          -- 应当/必须（义务）
  | prohibition   -- 不得/禁止（禁令）
  | permission    -- 可以（允许/裁量）
  | power         -- 有权/授权（权力）
  | right         -- 享有权利（权利）
  | exemption     -- 免除/不适用（豁免）
  | definition    -- 界定（定义性规范）
  | penalty       -- 法律责任/罚则
  | effect        -- 法律效力（无效/效力待定/推定）
  | procedure     -- 程序与期限
  | purpose       -- 立法目的与原则
  | other         -- 其他规范
  deriving DecidableEq, Repr, Inhabited

/-- 一条精确锚定到法条原文的规范命题。 -/
structure Norm where
  kind : NKind
  who : String
  what : String
  cond : List String := []
  exc : List String := []
  when : String := ""
  amt : String := ""
  scope : String := ""
  refs : List Loc := []
  quote : String
  deriving DecidableEq, Repr, Inhabited

/-- 单款文本与其承载的规范列表。 -/
structure Item where
  loc : Loc
  rules : List Norm
  read : Bool := true
  deriving DecidableEq, Repr, Inhabited

def subseq : List (Option Nat) → List (Option Nat) → Bool
  | [], _ => true
  | _ :: _, [] => false
  | a :: as, b :: bs => if a == b then subseq as bs else subseq (a :: as) bs

/-- 一条法律条文的规范覆盖率账本。 -/
structure Coverage where
  sec : Sec
  items : List Item
  worded : List (Option Nat)
  deriving DecidableEq, Repr, Inhabited

def Coverage.ok (c : Coverage) : Bool :=
  c.items.all (fun it =>
    it.loc.sec.id == c.sec.id && it.loc.valid && it.rules.all (fun n => n.refs.all Loc.valid))

def Coverage.complete (c : Coverage) : Bool :=
  subseq c.worded (c.items.map (fun it => it.loc.idx))

end CnLaw
