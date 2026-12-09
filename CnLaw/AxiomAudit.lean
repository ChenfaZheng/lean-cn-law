import CnLaw

/-!
# CnLaw.AxiomAudit — 全量核心定理公理依赖审计

运行 `lake env lean CnLaw/AxiomAudit.lean` 以确认项目中全部公开定理仅依赖标准逻辑公理
（如 `propext`、`Classical.choice`、`Quot.sound` 等），绝对不包含 `sorryAx` 或自定义公理。
-/

-- Kernel invariants
#print axioms CnLaw.NormLevel.outranks_irrefl
#print axioms CnLaw.NormLevel.outranks_trans
#print axioms CnLaw.Sec.live_has
#print axioms CnLaw.nth_mem
#print axioms CnLaw.Loc.valid_has
#print axioms CnLaw.Loc.inForce_live
#print axioms CnLaw.Ref.ok_sound
#print axioms CnLaw.allRefsOk_sound

-- Generated skeleton & citation proofs
#print axioms CnLaw.Generated.labor_contract_law_numbering_ok
#print axioms CnLaw.Generated.labor_contract_law_increasing_ok
#print axioms CnLaw.Generated.labor_contract_law_impl_numbering_ok
#print axioms CnLaw.Generated.labor_contract_law_impl_increasing_ok
#print axioms CnLaw.Generated.income_tax_law_numbering_ok
#print axioms CnLaw.Generated.income_tax_law_increasing_ok
#print axioms CnLaw.Generated.income_tax_impl_numbering_ok
#print axioms CnLaw.Generated.income_tax_impl_increasing_ok
#print axioms CnLaw.Generated.civil_code_succession_numbering_ok
#print axioms CnLaw.Generated.civil_code_succession_increasing_ok
#print axioms CnLaw.Generated.civil_code_succession_interp1_numbering_ok
#print axioms CnLaw.Generated.civil_code_succession_interp1_increasing_ok
#print axioms CnLaw.Generated.labor_dispute_interp1_numbering_ok
#print axioms CnLaw.Generated.labor_dispute_interp1_increasing_ok
#print axioms CnLaw.Generated.labor_dispute_interp2_numbering_ok
#print axioms CnLaw.Generated.labor_dispute_interp2_increasing_ok
#print axioms CnLaw.Generated.public_institution_service_reply_numbering_ok
#print axioms CnLaw.Generated.public_institution_service_reply_increasing_ok
#print axioms CnLaw.Generated.trade_union_law_interp_numbering_ok
#print axioms CnLaw.Generated.trade_union_law_interp_increasing_ok
#print axioms CnLaw.Generated.work_injury_admin_interp_numbering_ok
#print axioms CnLaw.Generated.work_injury_admin_interp_increasing_ok
#print axioms CnLaw.Generated.public_institution_personnel_interp_numbering_ok
#print axioms CnLaw.Generated.public_institution_personnel_interp_increasing_ok
#print axioms CnLaw.Generated.civil_code_time_effect_numbering_ok
#print axioms CnLaw.Generated.civil_code_time_effect_increasing_ok
#print axioms CnLaw.Generated.civil_code_general_interp_numbering_ok
#print axioms CnLaw.Generated.civil_code_general_interp_increasing_ok
#print axioms CnLaw.Generated.civil_code_property_interp1_numbering_ok
#print axioms CnLaw.Generated.civil_code_property_interp1_increasing_ok
#print axioms CnLaw.Generated.civil_code_security_interp_numbering_ok
#print axioms CnLaw.Generated.civil_code_security_interp_increasing_ok
#print axioms CnLaw.Generated.civil_code_contract_general_interp_numbering_ok
#print axioms CnLaw.Generated.civil_code_contract_general_interp_increasing_ok
#print axioms CnLaw.Generated.civil_code_family_interp2_numbering_ok
#print axioms CnLaw.Generated.civil_code_family_interp2_increasing_ok
#print axioms CnLaw.Generated.civil_code_family_interp1_numbering_ok
#print axioms CnLaw.Generated.civil_code_family_interp1_increasing_ok
#print axioms CnLaw.Generated.civil_code_tort_interp1_numbering_ok
#print axioms CnLaw.Generated.civil_code_tort_interp1_increasing_ok
#print axioms CnLaw.Generated.civil_criminal_overlap_numbering_ok
#print axioms CnLaw.Generated.civil_criminal_overlap_increasing_ok
#print axioms CnLaw.Generated.ecological_tort_interp_numbering_ok
#print axioms CnLaw.Generated.ecological_tort_interp_increasing_ok
#print axioms CnLaw.Generated.ecological_punitive_interp_numbering_ok
#print axioms CnLaw.Generated.ecological_punitive_interp_increasing_ok
#print axioms CnLaw.Generated.construction_contract_interp2_numbering_ok
#print axioms CnLaw.Generated.construction_contract_interp2_increasing_ok
#print axioms CnLaw.Generated.traffic_accident_interp2_numbering_ok
#print axioms CnLaw.Generated.traffic_accident_interp2_increasing_ok
#print axioms CnLaw.Generated.ip_punitive_interp_numbering_ok
#print axioms CnLaw.Generated.ip_punitive_interp_increasing_ok
#print axioms CnLaw.Generated.mineral_resources_interp_numbering_ok
#print axioms CnLaw.Generated.mineral_resources_interp_increasing_ok
#print axioms CnLaw.Generated.bride_price_rules_numbering_ok
#print axioms CnLaw.Generated.bride_price_rules_increasing_ok
#print axioms CnLaw.Generated.personal_injury_interp_numbering_ok
#print axioms CnLaw.Generated.personal_injury_interp_increasing_ok
#print axioms CnLaw.Generated.online_consumer_interp1_numbering_ok
#print axioms CnLaw.Generated.online_consumer_interp1_increasing_ok
#print axioms CnLaw.Generated.facial_recognition_rules_numbering_ok
#print axioms CnLaw.Generated.facial_recognition_rules_increasing_ok
#print axioms CnLaw.Generated.construction_contract_interp1_numbering_ok
#print axioms CnLaw.Generated.construction_contract_interp1_increasing_ok
#print axioms CnLaw.Generated.civil_limitation_interp_numbering_ok
#print axioms CnLaw.Generated.civil_limitation_interp_increasing_ok
#print axioms CnLaw.Generated.sale_contract_interp_numbering_ok
#print axioms CnLaw.Generated.sale_contract_interp_increasing_ok
#print axioms CnLaw.Generated.private_lending_interp_numbering_ok
#print axioms CnLaw.Generated.private_lending_interp_increasing_ok
#print axioms CnLaw.Generated.condominium_ownership_interp_numbering_ok
#print axioms CnLaw.Generated.condominium_ownership_interp_increasing_ok
#print axioms CnLaw.Generated.property_service_interp_numbering_ok
#print axioms CnLaw.Generated.property_service_interp_increasing_ok
#print axioms CnLaw.Generated.traffic_accident_interp1_numbering_ok
#print axioms CnLaw.Generated.traffic_accident_interp1_increasing_ok
#print axioms CnLaw.Generated.all_historical_refs_locate
#print axioms CnLaw.Generated.all_resolved_refs_ok
#print axioms CnLaw.Generated.all_resolved_refs_sound
#print axioms CnLaw.Generated.labor_hierarchy_ok
#print axioms CnLaw.Generated.tax_hierarchy_ok
#print axioms CnLaw.Generated.succession_hierarchy_ok

-- Labor Contract Law semantics & patch theorems
#print axioms CnLaw.Semantics.LaborContract.probation_cliff_at_36_months
#print axioms CnLaw.Semantics.LaborContract.severance_monotone_when_tenure_le_12y
#print axioms CnLaw.Semantics.LaborContract.severance_non_monotone_cliff
#print axioms CnLaw.Semantics.LaborContract.unlawful_damages_eq_two_times_severance
#print axioms CnLaw.Semantics.LaborContract.severance_cliff_concrete_20y
#print axioms CnLaw.Semantics.LaborContract.severance_patched_monotone_wage
#print axioms CnLaw.Semantics.LaborContract.severance_patched_monotone_tenure
#print axioms CnLaw.Semantics.LaborContract.severance_total_cap_monotone_wage
#print axioms CnLaw.Semantics.LaborContract.severance_total_cap_monotone_tenure
#print axioms CnLaw.Semantics.LaborContract.notice_pay_base_divergence
#print axioms CnLaw.Semantics.LaborContract.notice_pay_patched_eq_severance_base
#print axioms CnLaw.Semantics.LaborContract.art14_interpretation_divergence
#print axioms CnLaw.Semantics.LaborContract.double_wage_max_11_months

-- Individual Income Tax Law semantics & patch theorems
#print axioms CnLaw.Semantics.IncomeTax.comprehensive_quick_eq_bracket_sum
#print axioms CnLaw.Semantics.IncomeTax.comprehensiveTaxQuickFen_le
#print axioms CnLaw.Semantics.IncomeTax.comprehensive_net_monotone
#print axioms CnLaw.Semantics.IncomeTax.comprehensive_net_strictly_monotone_yuan
#print axioms CnLaw.Semantics.IncomeTax.bonus_cliff_36k
#print axioms CnLaw.Semantics.IncomeTax.bonus_cliff_144k
#print axioms CnLaw.Semantics.IncomeTax.bonus_cliff_300k
#print axioms CnLaw.Semantics.IncomeTax.bonus_cliff_420k
#print axioms CnLaw.Semantics.IncomeTax.bonus_cliff_660k
#print axioms CnLaw.Semantics.IncomeTax.bonus_cliff_960k
#print axioms CnLaw.Semantics.IncomeTax.bonus_all_six_cliffs
#print axioms CnLaw.Semantics.IncomeTax.bonus_patched_monotone
#print axioms CnLaw.Semantics.IncomeTax.bonus_patched_strictly_monotone_yuan
#print axioms CnLaw.Semantics.IncomeTax.optimalBonusChoice_spec
#print axioms CnLaw.Semantics.IncomeTax.combined_zero_when_total_le_deduction
#print axioms CnLaw.Semantics.IncomeTax.separate_tax_negative_base_trap

-- Civil Code Succession semantics & patch theorems
#print axioms CnLaw.Semantics.Succession.Frac.eqv_refl
#print axioms CnLaw.Semantics.Succession.Frac.eqv_symm
#print axioms CnLaw.Semantics.Succession.Frac.eqv_trans
#print axioms CnLaw.Semantics.Succession.Frac.zero_add_eqv
#print axioms CnLaw.Semantics.Succession.Frac.add_zero_right
#print axioms CnLaw.Semantics.Succession.Frac.add_assoc_eqv
#print axioms CnLaw.Semantics.Succession.Frac.add_eqv_add
#print axioms CnLaw.Semantics.Succession.Frac.mul_eqv_mul
#print axioms CnLaw.Semantics.Succession.Frac.mul_one_right
#print axioms CnLaw.Semantics.Succession.Frac.mul_comm
#print axioms CnLaw.Semantics.Succession.Frac.mul_add_left
#print axioms CnLaw.Semantics.Succession.Frac.mul_add_right
#print axioms CnLaw.Semantics.Succession.Frac.mul_sum
#print axioms CnLaw.Semantics.Succession.Frac.divNat_eq_mul
#print axioms CnLaw.Semantics.Succession.Frac.sum_replicate_one
#print axioms CnLaw.Semantics.Succession.Frac.ofNat_mul_divNat
#print axioms CnLaw.Semantics.Succession.Frac.sum_append
#print axioms CnLaw.Semantics.Succession.Frac.sum_replicate_divNat
#print axioms CnLaw.Semantics.Succession.mode_priority_agreement
#print axioms CnLaw.Semantics.Succession.absolute_cannot_be_forgiven
#print axioms CnLaw.Semantics.Succession.relative_forgiven_restores
#print axioms CnLaw.Semantics.Succession.distributeLinealWeights_conserved
#print axioms CnLaw.Semantics.Succession.distributeLinealListWeights_conserved
#print axioms CnLaw.Semantics.Succession.distributeLinealList_conserved
#print axioms CnLaw.Semantics.Succession.distributeSibling_conserved
#print axioms CnLaw.Semantics.Succession.statutory_shares_conserved
#print axioms CnLaw.Semantics.Succession.second_order_zero_when_first_order_present
#print axioms CnLaw.Semantics.Succession.subrogation_branch_sum_eq_share
#print axioms CnLaw.Semantics.Succession.subrogation_per_stirpes_conserved
#print axioms CnLaw.Semantics.Succession.art1121_both_no_other_heirs_contradiction
#print axioms CnLaw.Semantics.Succession.art1121_kinship_not_transitive
#print axioms CnLaw.Semantics.Succession.art1121_patched_asymmetric
#print axioms CnLaw.Semantics.Succession.art1142_same_day_wills_no_unique_latest
#print axioms CnLaw.Semantics.Succession.art1142_patched_strict_later_wins
#print axioms CnLaw.Semantics.Succession.art1142_patched_same_day_conflict_symmetric
#print axioms CnLaw.Semantics.Succession.art1124_silence_asymmetry
#print axioms CnLaw.Semantics.Succession.art1128_subrogation_depth_asymmetry

-- Labor dispute judicial interpretations: bounded rule cases
#print axioms CnLaw.Semantics.LaborDispute.repeal_boundary
#print axioms CnLaw.Semantics.LaborDispute.repeal_preserves_paragraph_two
#print axioms CnLaw.Semantics.LaborDispute.release_snapshot_marks_only_repealed_paragraph
#print axioms CnLaw.Semantics.LaborDispute.continuation_does_not_apportion_mutual_fault
#print axioms CnLaw.Semantics.LaborDispute.continuation_wages_example
#print axioms CnLaw.Semantics.LaborDispute.social_waiver_alone_does_not_grant_return
#print axioms CnLaw.Semantics.LaborDispute.social_compensation_and_return_are_separate
#print axioms CnLaw.Semantics.LaborDispute.limitation_new_evidence_changes_trial_rule
#print axioms CnLaw.Semantics.LaborDispute.limitation_retrial_has_no_automatic_new_evidence_exception
#print axioms CnLaw.Semantics.LaborDispute.education_service_keeps_scope_and_discretion
#print axioms CnLaw.Semantics.LaborDispute.work_injury_liability_does_not_imply_automatic_recovery
-- Selected civil judicial interpretation rules
#print axioms CnLaw.Semantics.CivilProcedureAndCompensation.earlyAcceptPendingTrafficDiffers
#print axioms CnLaw.Semantics.CivilProcedureAndCompensation.cutoffFirstInstanceAndFinality
#print axioms CnLaw.Semantics.CivilProcedureAndCompensation.temporalFactsAndRetrialBoundaries
#print axioms CnLaw.Semantics.CivilProcedureAndCompensation.injuryRevisionUsesTortDate
#print axioms CnLaw.Semantics.CivilProcedureAndCompensation.alternateConstructionStarts
#print axioms CnLaw.Semantics.CivilProcedureAndCompensation.constructionMortgageDoesNotExceedPool
#print axioms CnLaw.Semantics.CivilProcedureAndCompensation.exhaustedPoolLeavesMortgageUnpaid
#print axioms CnLaw.Semantics.CivilProcedureAndCompensation.purchaseMoneyRegistrationBoundaries
#print axioms CnLaw.Semantics.CivilProcedureAndCompensation.earlierPriceRegistrationFirst
#print axioms CnLaw.Semantics.CivilProcedureAndCompensation.trafficReceiptsRespectCap
#print axioms CnLaw.Semantics.CivilProcedureAndCompensation.trafficRecourseOnlyForExcess
#print axioms CnLaw.Semantics.CivilProcedureAndCompensation.personalInjuryYearsBounded
#print axioms CnLaw.Semantics.CivilProcedureAndCompensation.personalInjuryAgeCutoffs
