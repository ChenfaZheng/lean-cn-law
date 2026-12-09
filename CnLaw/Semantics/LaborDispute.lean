import CnLaw.Generated.LaborDisputeInterp1
import CnLaw.Generated.LaborDisputeInterp2
import CnLaw.Generated.PublicInstitutionServiceReply
import CnLaw.Generated.WorkInjuryAdminInterp

/-!
# 劳动争议司法解释：小范围文字规则

本模块只把已认定事实连接到特定条款的规则分支；`outsideModeledRule` 不是否定
请求。日历、证明力、案件时际适用和裁量均由调用者认定。本模块不认定劳动关系，
不判断案件胜负。法条原文见对应 corpus 文档。
-/

namespace CnLaw.Semantics.LaborDispute

open CnLaw

/-- 仅作规范快照的有效状态；`day` 是有效日历日期的 YYYYMMDD 表示，
不是案件发生日、受理日或裁判日的选择器。 -/
def interp1Article32ParagraphStatus (paragraph day : Nat) : Option Status :=
  if paragraph != 1 && paragraph != 2 then none
  else if day < 20210101 then some .reserved
  else if paragraph == 1 && day ≥ 20250901 then some .repealed
  else some .inForce

theorem repeal_boundary :
    interp1Article32ParagraphStatus 1 20250831 = some .inForce ∧
    interp1Article32ParagraphStatus 1 20250901 = some .repealed ∧
    interp1Article32ParagraphStatus 2 20250901 = some .inForce := by decide

theorem repeal_preserves_paragraph_two (day : Nat) (h : day ≥ 20250901) :
    interp1Article32ParagraphStatus 2 day = some .inForce := by
  have h' : ¬day < 20210101 := by omega
  simp [interp1Article32ParagraphStatus, h']

theorem release_snapshot_marks_only_repealed_paragraph :
    CnLaw.Generated.LaborDisputeInterp1.sec_32.live "" = true ∧
    CnLaw.Generated.LaborDisputeInterp1.sec_32.live "1" = false ∧
    CnLaw.Generated.LaborDisputeInterp1.sec_32.live "2" = true := by decide

inductive TextOutcome where
  | supportsSpecifiedRequest
  | rejectsSpecifiedGround
  | judicialAssessment
  | outsideModeledRule
  deriving DecidableEq, Repr

/-- 解释（二）第十八条：已认定可继续履行、已请求支付且双方过错
需分别承担时不计算最终金额。否则仅按外部已核定期间的正常工资明细求和，
不在此计算日历、扣减、折算系数或双方过错比例。 -/
def continuationWagesFen (unlawful canContinue wageRequested bothAtFault : Bool)
    (normalWagesForPeriodFen : List Nat) : Option Nat :=
  if unlawful && canContinue && wageRequested && !bothAtFault
  then some normalWagesForPeriodFen.sum
  else none

theorem continuation_does_not_apportion_mutual_fault (wages : List Nat) :
    continuationWagesFen true true true true wages = none := by rfl

theorem continuation_wages_example :
    continuationWagesFen true true true false [41000, 39000, 42000] = some 122000 ∧
    continuationWagesFen true false true false [41000] = none := by decide

/-- 解释（二）第十九条：以已认定存在约定/承诺或补缴等为输入，分开输出
约定效力、经济补偿请求和补缴后的已付社保费补偿返还请求。 -/
structure SocialInsuranceFacts where
  waiverAgreementOrPromise : Bool
  employerUnlawfullyUnpaid : Bool
  employeeInvokes38_1_3AndRequestsCompensation : Bool
  employerLawfullyPaidArrears : Bool
  employerRequestsPreviouslyPaidContributionCompensationBack : Bool

def socialWaiverInvalid (f : SocialInsuranceFacts) : Bool :=
  f.waiverAgreementOrPromise

def socialTerminationCompensation (f : SocialInsuranceFacts) : TextOutcome :=
  if f.employerUnlawfullyUnpaid && f.employeeInvokes38_1_3AndRequestsCompensation
  then .supportsSpecifiedRequest else .outsideModeledRule

def socialContributionCompensationReturn (f : SocialInsuranceFacts) : TextOutcome :=
  if f.waiverAgreementOrPromise && f.employerUnlawfullyUnpaid &&
      f.employerLawfullyPaidArrears &&
      f.employerRequestsPreviouslyPaidContributionCompensationBack
  then .supportsSpecifiedRequest else .outsideModeledRule

theorem social_waiver_alone_does_not_grant_return :
    socialWaiverInvalid ⟨true, false, false, false, false⟩ = true ∧
    socialTerminationCompensation ⟨true, false, false, false, false⟩ = .outsideModeledRule ∧
    socialContributionCompensationReturn ⟨true, true, true, false, true⟩ =
      .outsideModeledRule := by decide

theorem social_compensation_and_return_are_separate :
    socialTerminationCompensation ⟨false, true, true, false, false⟩ =
      .supportsSpecifiedRequest ∧
    socialContributionCompensationReturn ⟨true, true, false, true, true⟩ =
      .supportsSpecifiedRequest := by decide

inductive DefenseForum where
  | firstOrSecondInstance
  | retrial
  deriving DecidableEq, Repr

/-- 解释（二）第二十条。事实字段分别表示仲裁未提出是自身原因、新证据足以
证明期间届满、以及再审前已经按第一款提出。调用者须确定当前确实提出了
本条所指抗辩、再审申请或再审抗辩；这里不计算仲裁期间。 -/
def limitationDefense (forum : DefenseForum)
    (dueToOwnOmission newEvidenceProvesExpiry previouslyRaisedAsProvided : Bool) :
    TextOutcome :=
  match forum with
  | .firstOrSecondInstance =>
    if !dueToOwnOmission then .outsideModeledRule
    else if newEvidenceProvesExpiry then .supportsSpecifiedRequest else .rejectsSpecifiedGround
  | .retrial =>
    if previouslyRaisedAsProvided then .outsideModeledRule else .rejectsSpecifiedGround

theorem limitation_new_evidence_changes_trial_rule :
    limitationDefense .firstOrSecondInstance true false false = .rejectsSpecifiedGround ∧
    limitationDefense .firstOrSecondInstance true true false = .supportsSpecifiedRequest ∧
    limitationDefense .firstOrSecondInstance false false false = .outsideModeledRule := by decide

theorem limitation_retrial_has_no_automatic_new_evidence_exception :
    limitationDefense .retrial true true false = .rejectsSpecifiedGround ∧
    limitationDefense .retrial true true true = .outsideModeledRule := by decide

inductive ServiceIssue where
  | invalidSolelyUnderLaborContract22Or25
  | unreasonableTermExcess
  | institutionRequestsAgreedLiabilityAfterBreach
  | clearlyDisproportionatePenaltyReduction
  | educationIsTrainingWithArticle22FeeCap
  deriving DecidableEq, Repr

/-- 法释〔2026〕14号的一、二。调用者先确认是事业单位工作人员
脱产参加全日制学历教育、约定服务期且满足相应请求所列前提。
第九十六条关于特殊规定及补充适用的选择不是此布尔开关推导的。
-/
def publicEducationService (withinSpecifiedScope : Bool) (issue : ServiceIssue) : TextOutcome :=
  if !withinSpecifiedScope then .outsideModeledRule
  else match issue with
  | .invalidSolelyUnderLaborContract22Or25 | .educationIsTrainingWithArticle22FeeCap =>
    .rejectsSpecifiedGround
  | .unreasonableTermExcess | .clearlyDisproportionatePenaltyReduction =>
    .judicialAssessment
  | .institutionRequestsAgreedLiabilityAfterBreach =>
    .supportsSpecifiedRequest

theorem education_service_keeps_scope_and_discretion :
    publicEducationService false .educationIsTrainingWithArticle22FeeCap = .outsideModeledRule ∧
    publicEducationService true .educationIsTrainingWithArticle22FeeCap = .rejectsSpecifiedGround ∧
    publicEducationService true .unreasonableTermExcess = .judicialAssessment ∧
    publicEducationService true .clearlyDisproportionatePenaltyReduction = .judicialAssessment := by decide

inductive WorkInjuryPath where
  | unlawfulTransferToIneligibleParty
  | individualUsingAnotherUnitsName
  deriving DecidableEq, Repr

inductive WorkInjuryResponsible where
  | transferringHiringUnit
  | nameLendingUnit
  deriving DecidableEq, Repr

/-- 工伤保险行政案件规定第三条第一款（四）（五）及第二款。
路径表示法律条件已满足并且发生规定所述因工伤亡；不是工伤认定器。
返还/追偿另需已发生该条规定的负责单位承担赔偿或工伤保险基金给付。
-/
def workInjuryResponsibility (path : WorkInjuryPath) : WorkInjuryResponsible :=
  match path with
  | .unlawfulTransferToIneligibleParty => .transferringHiringUnit
  | .individualUsingAnotherUnitsName => .nameLendingUnit

inductive WorkInjuryPotentialRecoveryClaimant where
  | payingUnit (unit : WorkInjuryResponsible)
  | socialInsuranceAgency
  deriving DecidableEq, Repr

/-- Separate the possible claimants for portions they actually paid; this does
not grant duplicate recovery or decide the liable third party or exact amount. -/
def workInjuryRecovery (path : WorkInjuryPath) (unitBoreLiability fundPaid : Bool) :
    List WorkInjuryPotentialRecoveryClaimant :=
  (if unitBoreLiability then [.payingUnit (workInjuryResponsibility path)] else []) ++
  (if fundPaid then [.socialInsuranceAgency] else [])

theorem work_injury_liability_does_not_imply_automatic_recovery :
    workInjuryRecovery .unlawfulTransferToIneligibleParty false false = [] ∧
    workInjuryRecovery .unlawfulTransferToIneligibleParty true false =
      [.payingUnit .transferringHiringUnit] ∧
    workInjuryResponsibility .individualUsingAnotherUnitsName = .nameLendingUnit ∧
    workInjuryRecovery .individualUsingAnotherUnitsName false true =
      [.socialInsuranceAgency] := by decide

end CnLaw.Semantics.LaborDispute
