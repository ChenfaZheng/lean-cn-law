# 法条与 Lean 4 形式化声明映射表（Legal Mapping）

本索引提供中国现行法律条文（`corpus/*.md`）与仓库内 Lean 4 模块、结构化数据、可执行函数及证明定理的双向检索，方便法学审阅者核对“哪一条法条对应哪一段代码与定理”。

---

## 一、全量骨架层（自动抽取与内核校验）

| 官方文本文件 | `lexifina/china-law` 对应路径 | Lean 4 骨架模块 | 条文数 | 款数 | 编号连续性定理 |
|---|---|---|---:|---:|---|
| [`corpus/labor_contract_law.md`](../corpus/labor_contract_law.md) | `法律/劳动合同法` | `CnLaw.Generated.LaborContractLaw` | 98 | 152 | `labor_contract_law_numbering_ok` |
| [`corpus/labor_contract_law_impl.md`](../corpus/labor_contract_law_impl.md) | `行政法规/中华人民共和国劳动合同法实施条例` | `CnLaw.Generated.LaborContractLawImpl` | 38 | 40 | `labor_contract_law_impl_numbering_ok` |
| [`corpus/income_tax_law.md`](../corpus/income_tax_law.md) | `法律/个人所得税法` | `CnLaw.Generated.IncomeTaxLaw` | 22 | 43 | `income_tax_law_numbering_ok` |
| [`corpus/income_tax_impl.md`](../corpus/income_tax_impl.md) | `行政法规/中华人民共和国个人所得税法实施条例` | `CnLaw.Generated.IncomeTaxImpl` | 36 | 52 | `income_tax_impl_numbering_ok` |
| [`corpus/civil_code_succession.md`](../corpus/civil_code_succession.md) | `法律/民法典`（第1119–1163条） | `CnLaw.Generated.CivilCodeSuccession` | 45 | 71 | `civil_code_succession_numbering_ok` |
| [`corpus/civil_code_succession_interp1.md`](../corpus/civil_code_succession_interp1.md) | `司法解释/最高人民法院关于适用《中华人民共和国民法典》继承编的解释（一）` | `CnLaw.Generated.CivilCodeSuccessionInterp1` | 45 | 52 | `civil_code_succession_interp1_numbering_ok` |

跨文本结构证明位于 [`CnLaw/Generated/SkeletonProofs.lean`](../CnLaw/Generated/SkeletonProofs.lean)：
- `all_resolved_refs_sound`（证明全部 90 处体内唯一去重交叉引用目标真实存在且现行有效）
- `labor_hierarchy_ok`、`tax_hierarchy_ok`、`succession_hierarchy_ok`（证明上下位法效力位阶一致）

---

## 二、《劳动合同法》及《实施条例》语义映射（`CnLaw/Semantics/LaborContract.lean`）

| 法定条款项 | 规范主题 | Lean 4 建模符号 | 核心证明定理 |
|---|---|---|---|
| 《劳动合同法》第12条、第19条第1/3款、第70条 | 合同类型与最长试用期上限（1/2/6个月、非全日制与任务型0个月） | `ContractKind`, `maxProbationMonths` | `probation_cliff_at_36_months` |
| 《劳动合同法》第20条 + 《实施条例》第15条 | 试用期工资底线（80%与当地最低工资） | `minProbationWageFen` | — |
| 《劳动合同法》第14条第2款第(三)项 + 第44条第(一)项 | 连续两次固定期限合同续订无固定期限的北京/上海口径分歧 | `Art14SecondTermInterpretation`, `mustSignOpenEnded` | `art14_interpretation_divergence` |
| 《劳动合同法》第47条第1款、第2款 | 经济补偿计算（半月折算、3倍社平与12年双封顶） | `Tenure`, `countedHalfMonths`, `severanceFen` | `severance_monotone_when_tenure_le_12y`, `severance_non_monotone_cliff`, `severance_cliff_concrete_20y` |
| 《劳动合同法》第47条第2款（修法草案补丁） | 方案 A（解除12年耦合）与方案 B（统一36倍社平总额上限） | `severancePatchedFen`, `severancePatchedTotalCapFen` | `severance_patched_monotone_wage`, `severance_patched_monotone_tenure`, `severance_total_cap_monotone_wage`, `severance_total_cap_monotone_tenure` |
| 《劳动合同法》第87条 + 《实施条例》第25条 | 违法解除/终止赔偿金（2N） | `unlawfulTerminationDamagesFen` | `unlawful_damages_eq_two_times_severance` |
| 《劳动合同法》第40条、第47条第3款 + 《实施条例》第20条 | 代通知金（上月工资）vs 经济补偿（12个月均薪）口径对比及统一补丁 | `noticePayFen`, `avg12MonthWageFen`, `noticePayPatchedFen` | `notice_pay_base_divergence`, `notice_pay_patched_eq_severance_base` |
| 《劳动合同法》第82条第1款 + 《实施条例》第6条、第7条 | 未签书面合同双倍工资差额月数上限（11个月） | `doubleWagePenaltyMonths` | `double_wage_max_11_months` |

---

## 三、《个人所得税法》及年终奖政策映射（`CnLaw/Semantics/IncomeTax.lean`）

| 法定条款项 | 规范主题 | Lean 4 建模符号 | 核心证明定理 |
|---|---|---|---|
| 《个人所得税法》第2条第1款第1–4项、第6条第2款 | 综合所得（工资100%、劳务80%、特许权80%、稿酬56%） | `ComprehensiveGross`, `comprehensiveIncomeAmountFen` | — |
| 《暂行办法》（国发〔2023〕13号提高标准后）第20条 | 七项专项附加扣除与房贷/房租互斥 | `SpecialAdditionalDeductions`, `specialAdditionalTotalFen` | — |
| 《个人所得税法》第3条第(一)项、第6条第1款第(一)项及税率表一 | 7级超额累进速算扣除法 vs 逐级分段累加法 | `comprehensiveTaxQuickFen`, `comprehensiveTaxBracketSumFen`, `comprehensiveNetFen` | `comprehensive_quick_eq_bracket_sum`, `comprehensive_net_monotone`, `comprehensive_net_strictly_monotone_yuan` |
| 财税〔2018〕164号 & 财政部 税务总局公告2023年第30号 | 年终奖单独计税公式与6大跳档悬崖 | `bonusSeparateTaxFen`, `bonusSeparateNetFen` | `bonus_cliff_36k` .. `bonus_cliff_960k`, `bonus_all_six_cliffs` |
| 年终奖政策衔接修法草案 | 将月速算扣除数修正为 `12 × 月速算扣除数` | `bonusPatchedTaxFen`, `bonusPatchedNetFen` | `bonus_patched_monotone`, `bonus_patched_strictly_monotone_yuan` |
| 《个人所得税法》第6条第1款第(一)项 vs 2023年第30号公告第2条 | 低薪“负税基陷阱”与自动择优 | `totalTaxSeparateFen`, `totalTaxCombinedFen`, `optimalBonusChoice` | `optimalBonusChoice_spec`, `combined_zero_when_total_le_deduction`, `separate_tax_negative_base_trap` |

---

## 四、《民法典》第六编（继承）及司法解释（一）映射（`CnLaw/Semantics/Succession.lean`）

| 法定条款项 | 规范主题 | Lean 4 建模符号 | 核心证明定理 |
|---|---|---|---|
| 《民法典》第1123条 | 遗赠扶养协议 > 遗嘱/遗赠 > 法定继承 | `SuccessionMode`, `resolveSuccessionMode` | `mode_priority_agreement` |
| 《民法典》第1125条第1–2款 | 继承权绝对丧失（1-2项）与宽恕恢复（3-5项） | `DisqualifyReason`, `retainsRight` | `absolute_cannot_be_forgiven`, `relative_forgiven_restores` |
| 《民法典》第1127、1128、1129、1130(1)、1155、1160条 | 法定继承均等基准全量分配（直系无限代位、旁系1代代位、丧偶儿媳/女婿、胎儿保留份、收归国有/集体；不含酌情增减分产） | `LinealDescendant`, `SiblingBranch`, `FamilyCase`, `statutoryDistribute` | `statutory_shares_conserved`, `second_order_zero_when_first_order_present`, `subrogation_branch_sum_eq_share`, `subrogation_per_stirpes_conserved` |
| 《民法典》第1121条第2款（及补丁草案） | 同一事件死亡先后推定漏洞（均无其他继承人死锁 + 非传递性） | `diesBeforeLiteral`, `mutuallyEligible`, `resolveDeathOrderPatched` | `art1121_both_no_other_heirs_contradiction`, `art1121_kinship_not_transitive`, `art1121_patched_asymmetric` |
| 《民法典》第1134–1137条、第1142条第3款（及补丁） | 遗嘱日期仅到“年、月、日”导致同日多份抵触遗嘱无唯一最大值 | `FormalWill`, `dateLater`, `resolveConflictingWillsPatched` | `art1142_same_day_wills_no_unique_latest`, `art1142_patched_strict_later_wins`, `art1142_patched_same_day_conflict_symmetric` |
| 《民法典》第1124条第1款 vs 第2款 | 沉默期限与推定相反：遗产处理前未书面放弃视为接受 vs 知悉后60日未表示视为放弃 | `silenceOutcomeAfterDeadline` | `art1124_silence_asymmetry` |
| 《民法典》第1128条第1款 vs 第2款 | 直系代位无限深度 vs 旁系代位截断于第1代 | `canSubrogateAtDepth` | `art1128_subrogation_depth_asymmetry` |

---

<!-- phase:v0.2 -->

## 五、《企业破产法》骨架与语义映射（`CnLaw/Semantics/Bankruptcy.lean`，第二阶段 v0.2 增量）

### 1. 语料骨架与交叉引用验证

| 官方文本文件 | `lexifina/china-law` 对应路径 | Lean 4 骨架模块 | 条文数 | 款数 | 编号连续性定理 |
|---|---|---|---:|---:|---|
| [`corpus/enterprise_bankruptcy_law.md`](../corpus/enterprise_bankruptcy_law.md) | `法律/企业破产法` | `CnLaw.Generated.EnterpriseBankruptcyLaw` | 136 | 231 | `enterprise_bankruptcy_law_numbering_ok` |

- `all_resolved_refs_sound`（在第一期 90 处基础上新增《企业破产法》49 处体内交叉引用，该次增量后全库累计 139 处唯一去重目标经证明全部真实存在且现行有效）。

### 2. 语义建模与证明映射

| 法定条款项 | 规范主题 | Lean 4 建模符号 | 核心证明定理 |
|---|---|---|---|
| 《企业破产法》第109条、第110条 | 别除权优先受偿与不足额转普通债权 | `securedRecoveryFen`, `securedDeficiencyFen`, `collateralSurplusFen` | `secured_claim_split_conserved`, `collateral_value_split_conserved` |
| 《企业破产法》第43条第1–2款、第113条第1款 | 破产费用 → 共益债务 → 职工债权 → 社保与税款 → 普通破产债权的清偿顺位 | `waterfall`, `ClaimClasses`, `Distribution`, `liquidate` | `waterfall_conserved`, `waterfall_strict_priority`, `liquidate_conserved`, `liquidate_no_overpayment`, `liquidate_ordinary_paid_implies_senior_full`, `liquidate_tax_paid_implies_employee_full`, `liquidate_monotone_assets` |
| 《企业破产法》第43条第3款、第113条第2款 | 同一顺序按比例分配（向下取整到分） | `proRataFen`, `proRataAll` | `proRata_le_claim`, `proRata_monotone_claim`, `proRata_sum_le_div`, `proRata_total_le_pool`, `div_add_div_le_add_div` |
| 《企业破产法》第41条、第42条、第43条第1款 vs 第2款（及补丁） | “随时清偿”与“先行清偿破产费用”的到期先后依赖 | `ExpenseEvent`, `payAsYouGo`, `expensesByPriority` | `art43_pay_as_you_go_path_dependence`, `art43_patched_order_independent`, `art43_patched_fees_first` |
| 《企业破产法》第59条第3款、第61条第1款、第64条第1款（及补丁） | 一般决议双重门槛与债权额分子口径分裂 | `Voter`, `Art64AmountReading`, `art64Passes`, `art64PatchedPasses` | `art64_secured_voter_amount_divergence`, `art64_unsecured_only_ratio_le_one`, `art64_patched_ratio_le_one`, `art64_patched_agrees_when_no_secured`, `amountWhere_mono`, `amountWhere_congr` |
| 《企业破产法》第84条第2款 | 重整计划草案分组表决（出席人数过半 + 该组债权总额三分之二）与隐含出席门槛 | `art84GroupPasses` | `art84_fails_when_attendance_below_two_thirds`, `art84_unanimous_attendees_still_fail` |
| 《企业破产法》第113条第3款（及补丁） | 董事、监事和高级管理人员工资“按照平均工资计算”的字面替换与封顶补丁 | `execWageLiteralFen`, `execWagePriorityFen`, `execWageOrdinaryFen` | `art113_exec_wage_literal_exceeds_actual_debt`, `art113_exec_wage_concrete_supervisor`, `exec_wage_patched_le_actual`, `exec_wage_patched_split_conserved`, `exec_wage_patched_eq_literal_when_high`, `exec_wage_patched_monotone` |
| 《企业破产法》第31条、第32条（及政策备选） | 撤销权临界期以受理日为锚 | `withinAvoidanceWindow`, `withinAvoidanceWindowPatched` | `avoidance_window_antitone_in_acceptance`, `avoidance_lost_by_acceptance_delay`, `art31_window_concrete_acceptance_delay`, `avoidance_patched_independent_of_acceptance`, `avoidance_patched_covers_review_period` |

未建模事项：第132条历史过渡规则、第87条强制批准的实质条件、第18条待履行合同的解除期限，以及一切需要人民法院个案裁量的事项。


## 六、《民法典》合同编骨架与定金语义映射（第二阶段 v0.2 增量）

### 1. 语料骨架

[`corpus/civil_code_contracts.md`](../corpus/civil_code_contracts.md) 对应 `lexifina/china-law` 的 `法律/民法典` 与骨架模块 `CnLaw.Generated.CivilCodeContracts`，收录第463—988条共526条、727款、101项。条号连续性由 `civil_code_contracts_numbering_ok` 证明。合同编与继承编之间的已收录目标按条号分流；未收录的总则编目标保留为外部引用，不冒充已核验目标。合同编增量完成时全库累计204处已解析体内引用、6处外部引用，编号与括号问题为零；当前统计见下方物权编增量。

### 2. 语义与证明（`CnLaw/Semantics/ContractDeposit.lean`）

金额输入单位为分；`FifthFen` 返回值单位为五分之一分。后缀用于保留20%上限的精确值，不规定不足一分的结算方式。

| 法定条款项 | 规范主题 | Lean 4 建模符号 | 核心证明定理 |
|---|---|---|---|
| 《民法典》第586条第1、2款 | 实交额与20%上限；超额部分不具定金效力 | `effectiveDepositFifthFen`, `excessFifthFen` | `deposit_split_conserved`, `effective_deposit_bounds`, `effective_deposit_below_cap`, `effective_deposit_saturated`, `effective_deposit_monotone`, `effective_deposit_zero_delivery` |
| 《民法典》第586条第2款 | 实交额高于约定、上限前后各一分及不足一分的精确边界 | `effectiveDepositFifthFen`, `excessFifthFen` | `actual_delivery_changes_agreed_amount`, `deposit_cap_one_cent_boundaries`, `deposit_fractional_cent_preserved` |
| 《民法典》第587条 | 收受方违约时有效定金的双倍返还：本金加同额罚则 | `receiverDefaultReturnFifthFen` | `receiver_return_principal_split`, `excess_not_doubled` |
| 《民法典》第588条第2款 | 定金不足以弥补损失时仅补差额；净救济不含本金 | `depositNetReliefFifthFen` | `deposit_net_relief_eq_max`, `deposit_net_relief_when_loss_covered`, `deposit_net_relief_when_loss_exceeds` |
| 《民法典》第588条第1款（违约金可支持数额依第585条外部确定） | 违约金与定金救济择一，比较时分离本金 | `RemedyChoice`, `chosenNetReliefFifthFen` | `remedy_choice_no_stacking`, `liquidated_damages_choice`, `relief_comparison_excludes_principal` |

**适用边界**：以上17条定理是算术与选择结构证明，前提为有效主合同、普通违约定金性质及整体适用罚则已依法确认。未建模特殊定金、一般部分履行、双方均有根本违约、不可抗力、损失认定、违约金调整及超额款的返还依据。[最高人民法院合同编通则解释第67—68条](https://www.court.gov.cn/zixun/xiangqing/419382.html)仅作为法律适用边界参照。本专题不注册新的 `SEMANTIC_FAULTS`。


## 七、《民法典》物权编骨架与业主表决数量门槛（第二阶段 v0.2 增量）

### 1. 语料与现行法依据

[`corpus/civil_code_property.md`](../corpus/civil_code_property.md) 通过规定的获取脚本从 LawRefBook/Laws 镜像收录，保留第205—462条正文，共258条、333款、97项。对应 `法律/民法典`、`CnLaw.Generated.CivilCodeProperty`；`civil_code_property_numbering_ok` 与 `civil_code_property_increasing_ok` 核验条号连续及严格递增。物权编81条开放纹理仅作标记。当前全库9份文本、1204条、1701款、502项、449条开放纹理，223处已解析引用、6处外部引用；编号、括号及已抽取范围内未解析引用均为零。结构解析不是对每一条规范含义或所有文字引用的语义证明。

第278条第1款列举九类共同决定事项，第2款区分参与与同意门槛。正文已与[官方《民法典》](https://www.samr.gov.cn/zw/zfxxgk/fdzdgknr/bgt/art/2023/art_60fb3863b7364b759123a42d1df568ca.html)核对；[建筑物区分所有权司法解释（2020年修正）第8—9条](https://www.court.gov.cn/zixun/xiangqing/282621.html)用于界定面积与人数输入，不在此重复收录或自动执行该解释。面积依据为登记簿、未登记时实测面积、未实测时买卖合同面积；总面积为专有部分面积之和。人数按专有部分计算，但建设单位尚未出售、已出售未交付部分及同一买受人拥有一个以上专有部分等须依法合并计数，不能简单数房屋套数。

### 2. 数量模型与19条语义定理（`CnLaw/Semantics/OwnersVoting.lean`）

`Measure` 保存总量、有效参与量、同意量；`Ballot` 同时保存面积与人数。面积三项分别是全体、参与、同意业主的专有部分面积之和，采用同一个精确整数单位，不另加共有部分面积。两个维度的数字有效性要求总量正且同意量≤参与量≤总量；这些检查不代替外部确认两个维度来自同一群业主及其有效表决。`numericalResult` 对无效数字输入返回 `none`；`some true` / `some false` 仅表示数量门槛满足 / 不满足。参与比例用 `2 × 总量 ≤ 3 × 参与量`，普通同意用 `参与量 < 2 × 同意量`，较高同意用 `3 × 参与量 ≤ 4 × 同意量`，不以整数除法或浮点舍入改变边界。

| 法定条款项 / 核验目的 | 建模符号 | 证明定理 |
|---|---|---|
| 第278条第1款第（六）至（八）项采用较高同意门槛，其余普通 | `Matter`, `Matter.consentKind` | `enhanced_matters_iff` |
| 第278条第2款两层双指标及数字输入有效性 | `numericalResult`, `MeetsThresholds` | `numerical_result_true_iff`, `invalid_input_returns_none`, `invalid_input_examples`, `acceptance_requires_both_quorums` |
| 总量正且参与达标时，参与分母必为正 | `Measure.Valid`, `Measure.HasQuorum` | `quorum_requires_positive_participation` |
| 第2款三分之二、四分之三含等号，过半不含等号 | `HasQuorum`, `OrdinaryConsent`, `EnhancedConsent` | `quorum_includes_two_thirds`, `ordinary_excludes_one_half`, `enhanced_includes_three_quarters`, `consent_boundary_examples`, `participation_boundary_examples` |
| 较高门槛蕴含普通门槛；固定参与者增加同意不会丧失达标 | `MeetsThresholds` | `enhanced_consent_implies_ordinary`, `enhanced_thresholds_imply_ordinary`, `approvals_monotone` |
| 第1款第（五）、（六）项：120名等面积业主、80参与、45同意时，使用与筹集资金数量结论不同 | `uniformBallot`, `numericalResult` | `use_and_raise_funds_differ` |
| 以全体替代参与者作为同意分母的实现错误 | `MeetsThresholds` | `total_denominator_rejects_eligible_votes` |
| 遗漏任一面积或人数条件的实现错误 | `numericalResult` | `owners_only_check_is_insufficient`, `area_only_check_is_insufficient` |
| 同意不变、参与者增加可能降低同意比例；属于制度效果 | `uniformBallot`, `numericalResult` | `increased_participation_can_change_result` |

**法律边界：**业主资格、去重、面积来源、表决范围、代理和票效力、有效参与（不等于通知送达）、事项分类、程序、地方规定与少数业主权利均由外部法律适用和事实认定确认。未确认时，不能调用算术模型推断决议效力。第279条有利害关系业主一致同意、第281条第2款紧急维修程序不在本模型范围内；第280条第2款撤销权仍须独立审查。[最高法2026年12月4日第二批涉物业纠纷典型案例五](https://www.court.gov.cn/zixun/xiangqing/519391.html)说明多数决定仍可能侵害少数业主权益，不是修改比例的新司法解释。本次核对未发现改变上述比例的已公布修订；未主张不存在未来修订。本专题核验现行规则实现，不新增 `SEMANTIC_FAULTS` 或修法草案，既有15项发现不变。
