import CnLaw

/-!
# CnLaw.AxiomAudit — 全量核心定理公理依赖审计

运行 `lake env lean CnLaw/AxiomAudit.lean` 以确认所有核心定理仅依赖标准逻辑公理
（如 `propext`、`Classical.choice`、`Quot.sound` 等），绝对不包含 `sorryAx` 或自定义公理。
-/

#print axioms CnLaw.Generated.labor_contract_law_numbering_ok
#print axioms CnLaw.Generated.income_tax_law_numbering_ok
#print axioms CnLaw.Generated.civil_code_succession_numbering_ok
#print axioms CnLaw.Generated.all_resolved_refs_sound
#print axioms CnLaw.Generated.labor_hierarchy_ok
#print axioms CnLaw.Generated.tax_hierarchy_ok
#print axioms CnLaw.Generated.succession_hierarchy_ok

#print axioms CnLaw.Semantics.LaborContract.probation_cliff_at_36_months
#print axioms CnLaw.Semantics.LaborContract.severance_monotone_when_tenure_le_12y
#print axioms CnLaw.Semantics.LaborContract.severance_non_monotone_cliff
#print axioms CnLaw.Semantics.LaborContract.severance_cliff_concrete_20y
#print axioms CnLaw.Semantics.LaborContract.severance_patched_monotone_wage
#print axioms CnLaw.Semantics.LaborContract.severance_patched_monotone_tenure
#print axioms CnLaw.Semantics.LaborContract.notice_pay_base_divergence
#print axioms CnLaw.Semantics.LaborContract.art14_interpretation_divergence

#print axioms CnLaw.Semantics.IncomeTax.comprehensive_quick_eq_bracket_sum
#print axioms CnLaw.Semantics.IncomeTax.comprehensive_net_monotone
#print axioms CnLaw.Semantics.IncomeTax.comprehensive_net_strictly_monotone_yuan
#print axioms CnLaw.Semantics.IncomeTax.bonus_all_six_cliffs
#print axioms CnLaw.Semantics.IncomeTax.bonus_patched_monotone
#print axioms CnLaw.Semantics.IncomeTax.bonus_patched_strictly_monotone_yuan
#print axioms CnLaw.Semantics.IncomeTax.separate_tax_negative_base_trap

#print axioms CnLaw.Semantics.Succession.statutory_shares_conserved
#print axioms CnLaw.Semantics.Succession.second_order_zero_when_first_order_present
#print axioms CnLaw.Semantics.Succession.subrogation_per_stirpes_conserved
#print axioms CnLaw.Semantics.Succession.absolute_cannot_be_forgiven
#print axioms CnLaw.Semantics.Succession.relative_forgiven_restores
#print axioms CnLaw.Semantics.Succession.art1121_both_no_other_heirs_contradiction
#print axioms CnLaw.Semantics.Succession.art1121_kinship_not_transitive
#print axioms CnLaw.Semantics.Succession.art1121_patched_asymmetric
#print axioms CnLaw.Semantics.Succession.art1142_same_day_wills_no_unique_latest
#print axioms CnLaw.Semantics.Succession.art1142_patched_strict_later_wins
#print axioms CnLaw.Semantics.Succession.art1142_patched_same_day_conflict_symmetric
#print axioms CnLaw.Semantics.Succession.art1124_silence_asymmetry
#print axioms CnLaw.Semantics.Succession.art1128_subrogation_depth_asymmetry
