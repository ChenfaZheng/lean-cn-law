import Std

/-!
# 《民法典》第1064条与婚姻家庭编解释（一）第34条

模型判断第三人主张夫妻共同债务的依据。意思表示、婚姻存续期间、家庭日常
生活需要的范围、用途、举证结果以及第34条情形均来自外部认定。
`basisNotEstablished` 记录共同债务依据未获证明，债务本身的效力及清偿责任须另行判断。
-/

namespace CnLaw.Semantics.SpousalJointDebt

/-- 已认定为共同意思表示的三类事实。 -/
inductive CommonIntent where
  | jointSignature
  | subsequentRatification
  | otherEstablishedIntent
  deriving DecidableEq

/-- 第1064条第2款中经审查由债权人证明的事由。每一字段独立。 -/
structure CreditorProof where
  jointLifeProven : Bool
  jointBusinessProven : Bool
  commonIntentProven : Bool
  deriving DecidableEq

/-- 个人名义分支均以婚姻关系存续期间举债为前提。 -/
inductive Article1064Facts where
  | commonIntent (intent : CommonIntent)
  | individualDailyNeeds
  | individualBeyondDailyNeeds (proof : CreditorProof)
  | individualNeedsScopeUnresolved
  deriving DecidableEq

inductive Article34Ground where
  | collusiveFabrication
  | debtFromIllegalOrCriminalActivity
  deriving DecidableEq

inductive Article34Review where
  | noExclusion
  | unresolved
  | applies (ground : Article34Ground)
  deriving DecidableEq

inductive ClaimAssessment where
  | supported
  | basisNotEstablished
  | needsScopeUnresolved
  | article34Unresolved
  | excluded (ground : Article34Ground)
  deriving DecidableEq

/-- 第34条的审查状态先于第1064条的积极认定。 -/
def assess (facts : Article1064Facts) (review : Article34Review) : ClaimAssessment :=
  match review with
  | .applies ground => .excluded ground
  | .unresolved => .article34Unresolved
  | .noExclusion =>
    match facts with
    | .commonIntent _ | .individualDailyNeeds => .supported
    | .individualBeyondDailyNeeds proof =>
      if proof.jointLifeProven || proof.jointBusinessProven || proof.commonIntentProven then
        .supported
      else
        .basisNotEstablished
    | .individualNeedsScopeUnresolved => .needsScopeUnresolved

theorem art1064_common_intent (intent : CommonIntent) :
    assess (.commonIntent intent) .noExclusion = .supported := rfl

theorem art1064_daily_needs :
    assess .individualDailyNeeds .noExclusion = .supported := rfl

theorem art1064_beyond_daily_supported_iff (proof : CreditorProof) :
    assess (.individualBeyondDailyNeeds proof) .noExclusion = .supported ↔
      proof.jointLifeProven = true ∨ proof.jointBusinessProven = true ∨
        proof.commonIntentProven = true := by
  rcases proof with ⟨life, business, intent⟩
  cases life <;> cases business <;> cases intent <;> decide

theorem art1064_beyond_daily_not_established_iff (proof : CreditorProof) :
    assess (.individualBeyondDailyNeeds proof) .noExclusion = .basisNotEstablished ↔
      proof.jointLifeProven = false ∧ proof.jointBusinessProven = false ∧
        proof.commonIntentProven = false := by
  rcases proof with ⟨life, business, intent⟩
  cases life <;> cases business <;> cases intent <;> decide

theorem art1064_needs_scope_unresolved :
    assess .individualNeedsScopeUnresolved .noExclusion = .needsScopeUnresolved := rfl

theorem art34_ground_controls (facts : Article1064Facts) (ground : Article34Ground) :
    assess facts (.applies ground) = .excluded ground := rfl

theorem art34_review_unresolved (facts : Article1064Facts) :
    assess facts .unresolved = .article34Unresolved := rfl

/-- 同一笔超出日常生活需要的债务，仅改变共同生产经营的举证结果。 -/
theorem joint_business_evidence_boundary :
    assess (.individualBeyondDailyNeeds ⟨false, false, false⟩) .noExclusion =
      .basisNotEstablished ∧
    assess (.individualBeyondDailyNeeds ⟨false, true, false⟩) .noExclusion =
      .supported := by
  decide

end CnLaw.Semantics.SpousalJointDebt
