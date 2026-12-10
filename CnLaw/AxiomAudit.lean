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
#print axioms CnLaw.Generated.civil_code_contracts_numbering_ok
#print axioms CnLaw.Generated.civil_code_contracts_increasing_ok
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
#print axioms CnLaw.Generated.enterprise_bankruptcy_law_numbering_ok
#print axioms CnLaw.Generated.enterprise_bankruptcy_law_increasing_ok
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

-- Enterprise Bankruptcy Law semantics & patch theorems
#print axioms CnLaw.Semantics.Bankruptcy.div_add_div_le_add_div
#print axioms CnLaw.Semantics.Bankruptcy.secured_claim_split_conserved
#print axioms CnLaw.Semantics.Bankruptcy.collateral_value_split_conserved
#print axioms CnLaw.Semantics.Bankruptcy.waterfall_conserved
#print axioms CnLaw.Semantics.Bankruptcy.waterfall_strict_priority
#print axioms CnLaw.Semantics.Bankruptcy.liquidate_conserved
#print axioms CnLaw.Semantics.Bankruptcy.liquidate_no_overpayment
#print axioms CnLaw.Semantics.Bankruptcy.liquidate_ordinary_paid_implies_senior_full
#print axioms CnLaw.Semantics.Bankruptcy.liquidate_tax_paid_implies_employee_full
#print axioms CnLaw.Semantics.Bankruptcy.liquidate_monotone_assets
#print axioms CnLaw.Semantics.Bankruptcy.proRata_le_claim
#print axioms CnLaw.Semantics.Bankruptcy.proRata_monotone_claim
#print axioms CnLaw.Semantics.Bankruptcy.proRata_sum_le_div
#print axioms CnLaw.Semantics.Bankruptcy.proRata_total_le_pool
#print axioms CnLaw.Semantics.Bankruptcy.art43_pay_as_you_go_path_dependence
#print axioms CnLaw.Semantics.Bankruptcy.art43_patched_order_independent
#print axioms CnLaw.Semantics.Bankruptcy.art43_patched_fees_first
#print axioms CnLaw.Semantics.Bankruptcy.amountWhere_mono
#print axioms CnLaw.Semantics.Bankruptcy.amountWhere_congr
#print axioms CnLaw.Semantics.Bankruptcy.art64_secured_voter_amount_divergence
#print axioms CnLaw.Semantics.Bankruptcy.art64_unsecured_only_ratio_le_one
#print axioms CnLaw.Semantics.Bankruptcy.art64_patched_ratio_le_one
#print axioms CnLaw.Semantics.Bankruptcy.art64_patched_agrees_when_no_secured
#print axioms CnLaw.Semantics.Bankruptcy.art84_fails_when_attendance_below_two_thirds
#print axioms CnLaw.Semantics.Bankruptcy.art84_unanimous_attendees_still_fail
#print axioms CnLaw.Semantics.Bankruptcy.art113_exec_wage_literal_exceeds_actual_debt
#print axioms CnLaw.Semantics.Bankruptcy.art113_exec_wage_concrete_supervisor
#print axioms CnLaw.Semantics.Bankruptcy.exec_wage_patched_le_actual
#print axioms CnLaw.Semantics.Bankruptcy.exec_wage_patched_split_conserved
#print axioms CnLaw.Semantics.Bankruptcy.exec_wage_patched_eq_literal_when_high
#print axioms CnLaw.Semantics.Bankruptcy.exec_wage_patched_monotone
#print axioms CnLaw.Semantics.Bankruptcy.avoidance_window_antitone_in_acceptance
#print axioms CnLaw.Semantics.Bankruptcy.avoidance_lost_by_acceptance_delay
#print axioms CnLaw.Semantics.Bankruptcy.art31_window_concrete_acceptance_delay
#print axioms CnLaw.Semantics.Bankruptcy.avoidance_patched_independent_of_acceptance
#print axioms CnLaw.Semantics.Bankruptcy.avoidance_patched_covers_review_period

-- Civil Code contractual deposit: exact cap, principal split and alternative remedies
#print axioms CnLaw.Semantics.ContractDeposit.deposit_split_conserved
#print axioms CnLaw.Semantics.ContractDeposit.effective_deposit_bounds
#print axioms CnLaw.Semantics.ContractDeposit.effective_deposit_below_cap
#print axioms CnLaw.Semantics.ContractDeposit.effective_deposit_saturated
#print axioms CnLaw.Semantics.ContractDeposit.effective_deposit_monotone
#print axioms CnLaw.Semantics.ContractDeposit.effective_deposit_zero_delivery
#print axioms CnLaw.Semantics.ContractDeposit.receiver_return_principal_split
#print axioms CnLaw.Semantics.ContractDeposit.deposit_net_relief_eq_max
#print axioms CnLaw.Semantics.ContractDeposit.deposit_net_relief_when_loss_covered
#print axioms CnLaw.Semantics.ContractDeposit.deposit_net_relief_when_loss_exceeds
#print axioms CnLaw.Semantics.ContractDeposit.remedy_choice_no_stacking
#print axioms CnLaw.Semantics.ContractDeposit.liquidated_damages_choice
#print axioms CnLaw.Semantics.ContractDeposit.actual_delivery_changes_agreed_amount
#print axioms CnLaw.Semantics.ContractDeposit.deposit_cap_one_cent_boundaries
#print axioms CnLaw.Semantics.ContractDeposit.deposit_fractional_cent_preserved
#print axioms CnLaw.Semantics.ContractDeposit.excess_not_doubled
#print axioms CnLaw.Semantics.ContractDeposit.relief_comparison_excludes_principal

-- Civil Code ordinary payment allocation: separate Articles 560 and 561 models
#print axioms CnLaw.Semantics.ContractDebtAllocation.allocationFor_supported_iff
#print axioms CnLaw.Semantics.ContractDebtAllocation.agreement_requires_review
#print axioms CnLaw.Semantics.ContractDebtAllocation.unconfirmed_case_requires_review
#print axioms CnLaw.Semantics.ContractDebtAllocation.unconfirmed_statutory_order_requires_review
#print axioms CnLaw.Semantics.ContractDebtAllocation.designation_overrides_statutory_order
#print axioms CnLaw.Semantics.ContractDebtAllocation.designation_excess_requires_review
#print axioms CnLaw.Semantics.ContractDebtAllocation.less_security_first
#print axioms CnLaw.Semantics.ContractDebtAllocation.heavier_burden_first
#print axioms CnLaw.Semantics.ContractDebtAllocation.earlier_due_first
#print axioms CnLaw.Semantics.ContractDebtAllocation.equal_priority_is_proportional
#print axioms CnLaw.Semantics.ContractDebtAllocation.confirmed_statutory_route
#print axioms CnLaw.Semantics.ContractDebtAllocation.allocation_denominator_positive
#print axioms CnLaw.Semantics.ContractDebtAllocation.zero_balances_leave_payment_unapplied
#print axioms CnLaw.Semantics.ContractDebtAllocation.allocation_conserved
#print axioms CnLaw.Semantics.ContractDebtAllocation.payment_accounted_for
#print axioms CnLaw.Semantics.ContractDebtAllocation.allocation_no_overpayment
#print axioms CnLaw.Semantics.ContractDebtAllocation.first_priority_not_bypassed
#print axioms CnLaw.Semantics.ContractDebtAllocation.second_priority_not_bypassed
#print axioms CnLaw.Semantics.ContractDebtAllocation.allocation_monotone_payment
#print axioms CnLaw.Semantics.ContractDebtAllocation.proportional_swap
#print axioms CnLaw.Semantics.ContractDebtAllocation.proportional_ratio
#print axioms CnLaw.Semantics.ContractDebtAllocation.proportional_ordinary_example
#print axioms CnLaw.Semantics.ContractDebtAllocation.fractional_fen_preserved
#print axioms CnLaw.Semantics.ContractDebtAllocation.priority_dimension_examples
#print axioms CnLaw.Semantics.ContractDebtAllocation.designation_and_review_examples
#print axioms CnLaw.Semantics.ContractPayment.statutoryAllocation_iff
#print axioms CnLaw.Semantics.ContractPayment.statutoryAllocation_none_iff
#print axioms CnLaw.Semantics.ContractPayment.allocation_total
#print axioms CnLaw.Semantics.ContractPayment.allocation_bounds
#print axioms CnLaw.Semantics.ContractPayment.component_conservation
#print axioms CnLaw.Semantics.ContractPayment.payment_conservation
#print axioms CnLaw.Semantics.ContractPayment.remaining_total
#print axioms CnLaw.Semantics.ContractPayment.fees_before_interest_and_principal
#print axioms CnLaw.Semantics.ContractPayment.interest_before_principal
#print axioms CnLaw.Semantics.ContractPayment.principal_payment_iff
#print axioms CnLaw.Semantics.ContractPayment.allocation_monotone
#print axioms CnLaw.Semantics.ContractPayment.remaining_antitone
#print axioms CnLaw.Semantics.ContractPayment.remaining_after_split_payment
#print axioms CnLaw.Semantics.ContractPayment.allocation_after_split_payment
#print axioms CnLaw.Semantics.ContractPayment.unapplied_after_split_payment
#print axioms CnLaw.Semantics.ContractPayment.zero_payment
#print axioms CnLaw.Semantics.ContractPayment.full_payment
#print axioms CnLaw.Semantics.ContractPayment.payment_example
#print axioms CnLaw.Semantics.ContractPayment.priority_one_cent_boundaries
#print axioms CnLaw.Semantics.ContractPayment.payoff_one_cent_boundary
