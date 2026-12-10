import CnLaw.Kernel.Index
import CnLaw.Kernel.Fault
import CnLaw.Generated.LaborContractLaw
import CnLaw.Generated.LaborContractLawImpl
import CnLaw.Generated.IncomeTaxLaw
import CnLaw.Generated.IncomeTaxImpl
import CnLaw.Generated.CivilCodeSuccession
import CnLaw.Generated.CivilCodeSuccessionInterp1
import CnLaw.Generated.EnterpriseBankruptcyLaw
import CnLaw.Generated.CompanyLaw
import CnLaw.Generated.LaborDisputeInterp1
import CnLaw.Generated.LaborDisputeInterp2
import CnLaw.Generated.PublicInstitutionServiceReply
import CnLaw.Generated.TradeUnionLawInterp
import CnLaw.Generated.WorkInjuryAdminInterp
import CnLaw.Generated.PublicInstitutionPersonnelInterp
import CnLaw.Generated.CivilCodeTimeEffect
import CnLaw.Generated.CivilCodeGeneralInterp
import CnLaw.Generated.CivilCodePropertyInterp1
import CnLaw.Generated.CivilCodeSecurityInterp
import CnLaw.Generated.CivilCodeContractGeneralInterp
import CnLaw.Generated.CivilCodeFamilyInterp2
import CnLaw.Generated.CivilCodeFamilyInterp1
import CnLaw.Generated.CivilCodeTortInterp1
import CnLaw.Generated.CivilCriminalOverlap
import CnLaw.Generated.EcologicalTortInterp
import CnLaw.Generated.EcologicalPunitiveInterp
import CnLaw.Generated.ConstructionContractInterp2
import CnLaw.Generated.TrafficAccidentInterp2
import CnLaw.Generated.IpPunitiveInterp
import CnLaw.Generated.MineralResourcesInterp
import CnLaw.Generated.BridePriceRules
import CnLaw.Generated.PersonalInjuryInterp
import CnLaw.Generated.OnlineConsumerInterp1
import CnLaw.Generated.FacialRecognitionRules
import CnLaw.Generated.ConstructionContractInterp1
import CnLaw.Generated.CivilLimitationInterp
import CnLaw.Generated.SaleContractInterp
import CnLaw.Generated.PrivateLendingInterp
import CnLaw.Generated.CondominiumOwnershipInterp
import CnLaw.Generated.PropertyServiceInterp
import CnLaw.Generated.TrafficAccidentInterp1
import CnLaw.Generated.CriminalLawGeneral

/-!
# CnLaw.Generated.SkeletonProofs — 全量语料内核级结构与引用证明

由 `scripts/build_skeleton.py` 自动生成，所有定理均由 Lean 4 内核通过 `by decide` 严格验证。
-/

namespace CnLaw.Generated
open CnLaw

def resolvedRefs_chunk_0 : List Ref := [
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_14, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_39, path := "", idx := none }, words := "本法第三十九条和第四十条" },
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_14, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_40, path := "", idx := none }, words := "本法第三十九条和第四十条" },
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_17, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_17, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_21, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_39, path := "", idx := none }, words := "本法第三十九条和第四十条" },
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_21, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_40, path := "", idx := none }, words := "本法第三十九条和第四十条" },
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_24, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_24, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_25, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_22, path := "", idx := none }, words := "本法第二十二条和第二十三条" },
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_25, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_23, path := "", idx := none }, words := "本法第二十二条和第二十三条" },
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_38, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_26, path := "1", idx := some 0 }, words := "本法第二十六条第一款" },
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_39, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_26, path := "1", idx := some 0 }, words := "本法第二十六条第一款" },
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_41, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_41, path := "1", idx := some 0 }, words := "本条第一款" },
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_42, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_40, path := "", idx := none }, words := "本法第四十条、第四十一条" },
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_42, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_41, path := "", idx := none }, words := "本法第四十条、第四十一条" },
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_45, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_42, path := "", idx := none }, words := "本法第四十二条" },
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_46, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_38, path := "", idx := none }, words := "本法第三十八条" },
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_46, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_36, path := "", idx := none }, words := "本法第三十六条" },
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_46, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_40, path := "", idx := none }, words := "本法第四十条" },
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_46, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_41, path := "1", idx := some 0 }, words := "本法第四十一条第一款" },
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_46, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_44, path := "", idx := none }, words := "本法第四十四条" },
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_48, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_87, path := "", idx := none }, words := "本法第八十七条" },
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_58, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_17, path := "", idx := none }, words := "本法第十七条" },
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_63, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_63, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_65, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_36, path := "", idx := none }, words := "本法第三十六条、第三十八条" },
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_65, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_38, path := "", idx := none }, words := "本法第三十六条、第三十八条" },
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_65, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_39, path := "", idx := none }, words := "本法第三十九条和第四十条" },
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_65, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_40, path := "", idx := none }, words := "本法第三十九条和第四十条" },
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_66, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_66, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_84, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_84, path := "2", idx := some 1 }, words := "前款" },
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_86, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_26, path := "", idx := none }, words := "本法第二十六条" },
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_87, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_47, path := "", idx := none }, words := "本法第四十七条" },
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_97, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_14, path := "2", idx := some 1 }, words := "本法第十四条第二款" },
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_97, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_46, path := "", idx := none }, words := "本法第四十六条" },
  { site := { sec := CnLaw.Generated.LaborContractLawImpl.sec_6, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_82, path := "", idx := none }, words := "劳动合同法第八十二条" },
  { site := { sec := CnLaw.Generated.LaborContractLawImpl.sec_6, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_47, path := "", idx := none }, words := "劳动合同法第四十七条" },
  { site := { sec := CnLaw.Generated.LaborContractLawImpl.sec_6, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.LaborContractLawImpl.sec_6, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.LaborContractLawImpl.sec_7, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_82, path := "", idx := none }, words := "劳动合同法第八十二条" },
  { site := { sec := CnLaw.Generated.LaborContractLawImpl.sec_8, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_7, path := "", idx := none }, words := "劳动合同法第七条" },
  { site := { sec := CnLaw.Generated.LaborContractLawImpl.sec_9, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_14, path := "2", idx := some 1 }, words := "劳动合同法第十四条第二款" },
  { site := { sec := CnLaw.Generated.LaborContractLawImpl.sec_11, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_14, path := "2", idx := some 1 }, words := "劳动合同法第十四条第二款" },
  { site := { sec := CnLaw.Generated.LaborContractLawImpl.sec_11, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_18, path := "", idx := none }, words := "劳动合同法第十八条" },
  { site := { sec := CnLaw.Generated.LaborContractLawImpl.sec_13, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_44, path := "", idx := none }, words := "劳动合同法第四十四条" },
  { site := { sec := CnLaw.Generated.LaborContractLawImpl.sec_16, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_22, path := "2", idx := some 1 }, words := "劳动合同法第二十二条第二款" },
  { site := { sec := CnLaw.Generated.LaborContractLawImpl.sec_17, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_22, path := "", idx := none }, words := "劳动合同法第二十二条" },
  { site := { sec := CnLaw.Generated.LaborContractLawImpl.sec_20, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_40, path := "", idx := none }, words := "劳动合同法第四十条" },
  { site := { sec := CnLaw.Generated.LaborContractLawImpl.sec_22, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_47, path := "", idx := none }, words := "劳动合同法第四十七条" },
  { site := { sec := CnLaw.Generated.LaborContractLawImpl.sec_23, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_47, path := "", idx := none }, words := "劳动合同法第四十七条" },
  { site := { sec := CnLaw.Generated.LaborContractLawImpl.sec_25, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_87, path := "", idx := none }, words := "劳动合同法第八十七条" },
  { site := { sec := CnLaw.Generated.LaborContractLawImpl.sec_26, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_38, path := "", idx := none }, words := "劳动合同法第三十八条" },
  { site := { sec := CnLaw.Generated.LaborContractLawImpl.sec_27, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_47, path := "", idx := none }, words := "劳动合同法第四十七条" },
  { site := { sec := CnLaw.Generated.LaborContractLawImpl.sec_28, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_67, path := "", idx := none }, words := "劳动合同法第六十七条" },
  { site := { sec := CnLaw.Generated.LaborContractLawImpl.sec_29, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_62, path := "", idx := none }, words := "劳动合同法第六十二条" },
  { site := { sec := CnLaw.Generated.LaborContractLawImpl.sec_31, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_46, path := "", idx := none }, words := "劳动合同法第四十六条、第四十七条" },
  { site := { sec := CnLaw.Generated.LaborContractLawImpl.sec_31, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_47, path := "", idx := none }, words := "劳动合同法第四十六条、第四十七条" },
  { site := { sec := CnLaw.Generated.LaborContractLawImpl.sec_32, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_48, path := "", idx := none }, words := "劳动合同法第四十八条" },
  { site := { sec := CnLaw.Generated.IncomeTaxLaw.sec_2, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.IncomeTaxLaw.sec_2, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.IncomeTaxLaw.sec_4, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.IncomeTaxLaw.sec_4, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.IncomeTaxLaw.sec_6, path := "4", idx := some 3 }, target := { sec := CnLaw.Generated.IncomeTaxLaw.sec_6, path := "1", idx := some 0 }, words := "本条第一款" },
  { site := { sec := CnLaw.Generated.IncomeTaxLaw.sec_8, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.IncomeTaxLaw.sec_8, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.IncomeTaxImpl.sec_9, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.IncomeTaxLaw.sec_4, path := "1", idx := some 0 }, words := "个人所得税法第四条第一款" },
  { site := { sec := CnLaw.Generated.IncomeTaxImpl.sec_10, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.IncomeTaxLaw.sec_4, path := "1", idx := some 0 }, words := "个人所得税法第四条第一款" },
  { site := { sec := CnLaw.Generated.IncomeTaxImpl.sec_11, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.IncomeTaxLaw.sec_4, path := "1", idx := some 0 }, words := "个人所得税法第四条第一款" },
  { site := { sec := CnLaw.Generated.IncomeTaxImpl.sec_12, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.IncomeTaxLaw.sec_4, path := "1", idx := some 0 }, words := "个人所得税法第四条第一款" },
  { site := { sec := CnLaw.Generated.IncomeTaxImpl.sec_13, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.IncomeTaxLaw.sec_6, path := "1", idx := some 0 }, words := "个人所得税法第六条第一款" },
  { site := { sec := CnLaw.Generated.IncomeTaxImpl.sec_14, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.IncomeTaxLaw.sec_6, path := "1", idx := some 0 }, words := "个人所得税法第六条第一款" },
]

def resolvedRefs_chunk_1 : List Ref := [
  { site := { sec := CnLaw.Generated.IncomeTaxImpl.sec_15, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.IncomeTaxLaw.sec_6, path := "1", idx := some 0 }, words := "个人所得税法第六条第一款" },
  { site := { sec := CnLaw.Generated.IncomeTaxImpl.sec_16, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.IncomeTaxLaw.sec_6, path := "1", idx := some 0 }, words := "个人所得税法第六条第一款" },
  { site := { sec := CnLaw.Generated.IncomeTaxImpl.sec_16, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.IncomeTaxImpl.sec_16, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.IncomeTaxImpl.sec_16, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.IncomeTaxImpl.sec_16, path := "1", idx := some 0 }, words := "本条第一款" },
  { site := { sec := CnLaw.Generated.IncomeTaxImpl.sec_16, path := "4", idx := some 3 }, target := { sec := CnLaw.Generated.IncomeTaxLaw.sec_6, path := "1", idx := some 0 }, words := "个人所得税法第六条第一款" },
  { site := { sec := CnLaw.Generated.IncomeTaxImpl.sec_19, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.IncomeTaxLaw.sec_6, path := "3", idx := some 2 }, words := "个人所得税法第六条第三款" },
  { site := { sec := CnLaw.Generated.IncomeTaxImpl.sec_21, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.IncomeTaxLaw.sec_7, path := "", idx := none }, words := "个人所得税法第七条" },
  { site := { sec := CnLaw.Generated.IncomeTaxImpl.sec_21, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.IncomeTaxLaw.sec_7, path := "", idx := none }, words := "个人所得税法第七条" },
  { site := { sec := CnLaw.Generated.IncomeTaxImpl.sec_21, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.IncomeTaxImpl.sec_21, path := "2", idx := some 1 }, words := "前款" },
  { site := { sec := CnLaw.Generated.IncomeTaxImpl.sec_23, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.IncomeTaxLaw.sec_8, path := "2", idx := some 1 }, words := "个人所得税法第八条第二款" },
  { site := { sec := CnLaw.Generated.IncomeTaxImpl.sec_24, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.IncomeTaxImpl.sec_24, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.IncomeTaxImpl.sec_26, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.IncomeTaxLaw.sec_10, path := "2", idx := some 1 }, words := "个人所得税法第十条第二款" },
  { site := { sec := CnLaw.Generated.IncomeTaxImpl.sec_33, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.IncomeTaxLaw.sec_17, path := "", idx := none }, words := "个人所得税法第十七条" },
  { site := { sec := CnLaw.Generated.CivilCodeSuccession.sec_1125, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeSuccession.sec_1125, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeSuccession.sec_1125, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.CivilCodeSuccession.sec_1125, path := "1", idx := some 0 }, words := "本条第一款" },
  { site := { sec := CnLaw.Generated.CivilCodeSuccessionInterp1.sec_4, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeSuccession.sec_1130, path := "", idx := none }, words := "民法典第一千一百三十条" },
  { site := { sec := CnLaw.Generated.CivilCodeSuccessionInterp1.sec_5, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeSuccession.sec_1125, path := "", idx := none }, words := "民法典第一千一百二十五条" },
  { site := { sec := CnLaw.Generated.CivilCodeSuccessionInterp1.sec_6, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeSuccession.sec_1125, path := "1", idx := some 0 }, words := "民法典第一千一百二十五条第一款" },
  { site := { sec := CnLaw.Generated.CivilCodeSuccessionInterp1.sec_8, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeSuccession.sec_1125, path := "1", idx := some 0 }, words := "民法典第一千一百二十五条第一款" },
  { site := { sec := CnLaw.Generated.CivilCodeSuccessionInterp1.sec_9, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeSuccession.sec_1125, path := "1", idx := some 0 }, words := "民法典第一千一百二十五条第一款" },
  { site := { sec := CnLaw.Generated.CivilCodeSuccessionInterp1.sec_10, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeSuccession.sec_1127, path := "", idx := none }, words := "民法典第一千一百二十七条" },
  { site := { sec := CnLaw.Generated.CivilCodeSuccessionInterp1.sec_10, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeSuccession.sec_1131, path := "", idx := none }, words := "民法典第一千一百三十一条" },
  { site := { sec := CnLaw.Generated.CivilCodeSuccessionInterp1.sec_18, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeSuccession.sec_1129, path := "", idx := none }, words := "民法典第一千一百二十九条" },
  { site := { sec := CnLaw.Generated.CivilCodeSuccessionInterp1.sec_20, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeSuccession.sec_1131, path := "", idx := none }, words := "民法典第一千一百三十一条" },
  { site := { sec := CnLaw.Generated.CivilCodeSuccessionInterp1.sec_21, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeSuccession.sec_1131, path := "", idx := none }, words := "民法典第一千一百三十一条" },
  { site := { sec := CnLaw.Generated.CivilCodeSuccessionInterp1.sec_41, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeSuccession.sec_1131, path := "", idx := none }, words := "民法典第一千一百三十一条" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_2, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_2, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_7, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_2, path := "", idx := none }, words := "本法第二条" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_10, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_10, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_12, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_2, path := "", idx := none }, words := "本法第二条" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_15, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_15, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_17, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_17, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_26, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_69, path := "", idx := none }, words := "本法第六十九条" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_32, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_2, path := "1", idx := some 0 }, words := "本法第二条第一款" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_34, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_31, path := "", idx := none }, words := "本法第三十一条、第三十二条或者第三十三条" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_34, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_32, path := "", idx := none }, words := "本法第三十一条、第三十二条或者第三十三条" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_34, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_33, path := "", idx := none }, words := "本法第三十一条、第三十二条或者第三十三条" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_37, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_37, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_58, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_57, path := "", idx := none }, words := "本法第五十七条" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_59, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_61, path := "1", idx := some 0 }, words := "本法第六十一条第一款" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_65, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_61, path := "1", idx := some 0 }, words := "本法第六十一条第一款" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_65, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_61, path := "1", idx := some 0 }, words := "本法第六十一条第一款" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_66, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_65, path := "1", idx := some 0 }, words := "本法第六十五条第一款" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_66, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_65, path := "2", idx := some 1 }, words := "本法第六十五条第二款" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_69, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_69, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_73, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_73, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_79, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_79, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_83, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_82, path := "1", idx := some 0 }, words := "本法第八十二条第一款" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_87, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_82, path := "1", idx := some 0 }, words := "本法第八十二条第一款" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_87, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_113, path := "", idx := none }, words := "本法第一百一十三条" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_87, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_87, path := "2", idx := some 1 }, words := "前款" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_88, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_87, path := "", idx := none }, words := "本法第八十七条" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_93, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_93, path := "2", idx := some 1 }, words := "前款" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_93, path := "4", idx := some 3 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_93, path := "1", idx := some 0 }, words := "本条第一款" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_103, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_103, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_104, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_104, path := "2", idx := some 1 }, words := "前款" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_104, path := "4", idx := some 3 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_104, path := "1", idx := some 0 }, words := "本条第一款" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_110, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_109, path := "", idx := none }, words := "本法第一百零九条" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_111, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_65, path := "1", idx := some 0 }, words := "本法第六十五条第一款" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_116, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_117, path := "2", idx := some 1 }, words := "本法第一百一十七条第二款" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_117, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_117, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_123, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_43, path := "4", idx := some 3 }, words := "本法第四十三条第四款或者第一百二十条" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_123, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_120, path := "", idx := none }, words := "本法第四十三条第四款或者第一百二十条" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_123, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_31, path := "", idx := none }, words := "本法第三十一条、第三十二条、第三十三条、第三十六条" },
]

def resolvedRefs_chunk_2 : List Ref := [
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_123, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_32, path := "", idx := none }, words := "本法第三十一条、第三十二条、第三十三条、第三十六条" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_123, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_33, path := "", idx := none }, words := "本法第三十一条、第三十二条、第三十三条、第三十六条" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_123, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_36, path := "", idx := none }, words := "本法第三十一条、第三十二条、第三十三条、第三十六条" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_123, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_123, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_125, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_125, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_128, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_31, path := "", idx := none }, words := "本法第三十一条、第三十二条、第三十三条" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_128, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_32, path := "", idx := none }, words := "本法第三十一条、第三十二条、第三十三条" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_128, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_33, path := "", idx := none }, words := "本法第三十一条、第三十二条、第三十三条" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_132, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_113, path := "", idx := none }, words := "本法第一百一十三条" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_132, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_109, path := "", idx := none }, words := "本法第一百零九条" },
  { site := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_134, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.EnterpriseBankruptcyLaw.sec_2, path := "", idx := none }, words := "本法第二条" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_15, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_15, path := "2", idx := some 1 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_22, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_22, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_23, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_23, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_32, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_32, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_40, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_40, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_51, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_51, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_52, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_51, path := "1", idx := some 0 }, words := "前条第一款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_52, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_52, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_53, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_53, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_57, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_57, path := "2", idx := some 1 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_59, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_59, path := "1", idx := some 0 }, words := "本条第一款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_60, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_59, path := "1", idx := some 0 }, words := "前条第一款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_67, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_75, path := "", idx := none }, words := "本法第七十五条" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_70, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_70, path := "2", idx := some 1 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_76, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_69, path := "", idx := none }, words := "本法第六十九条、第八十三条" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_76, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_83, path := "", idx := none }, words := "本法第六十九条、第八十三条" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_78, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_189, path := "", idx := none }, words := "本法第一百八十九条" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_89, path := "4", idx := some 3 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_89, path := "1", idx := some 0 }, words := "本条第一款、第三款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_89, path := "4", idx := some 3 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_89, path := "3", idx := some 2 }, words := "本条第一款、第三款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_98, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_48, path := "", idx := none }, words := "本法第四十八条、第四十九条第二款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_98, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_49, path := "2", idx := some 1 }, words := "本法第四十八条、第四十九条第二款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_100, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_154, path := "2", idx := some 1 }, words := "本法第一百五十四条第二款、第三款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_100, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_154, path := "3", idx := some 2 }, words := "本法第一百五十四条第二款、第三款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_104, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_104, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_107, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_44, path := "", idx := none }, words := "本法第四十四条、第四十九条第三款、第五十一条、第五十二条、第五十三条" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_107, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_49, path := "3", idx := some 2 }, words := "本法第四十四条、第四十九条第三款、第五十一条、第五十二条、第五十三条" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_107, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_51, path := "", idx := none }, words := "本法第四十四条、第四十九条第三款、第五十一条、第五十二条、第五十三条" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_107, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_52, path := "", idx := none }, words := "本法第四十四条、第四十九条第三款、第五十一条、第五十二条、第五十三条" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_107, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_53, path := "", idx := none }, words := "本法第四十四条、第四十九条第三款、第五十一条、第五十二条、第五十三条" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_110, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_57, path := "2", idx := some 1 }, words := "本法第五十七条第二款、第三款、第四款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_110, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_57, path := "3", idx := some 2 }, words := "本法第五十七条第二款、第三款、第四款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_110, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_57, path := "4", idx := some 3 }, words := "本法第五十七条第二款、第三款、第四款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_112, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_59, path := "1", idx := some 0 }, words := "本法第五十九条第一款、第二款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_112, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_59, path := "2", idx := some 1 }, words := "本法第五十九条第一款、第二款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_112, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_60, path := "", idx := none }, words := "本法第六十条" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_120, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_128, path := "", idx := none }, words := "本法第一百二十八条" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_120, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_67, path := "", idx := none }, words := "本法第六十七条、第六十八条第一款、第七十条、第七十一条" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_120, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_68, path := "1", idx := some 0 }, words := "本法第六十七条、第六十八条第一款、第七十条、第七十一条" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_120, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_70, path := "", idx := none }, words := "本法第六十七条、第六十八条第一款、第七十条、第七十一条" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_120, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_71, path := "", idx := none }, words := "本法第六十七条、第六十八条第一款、第七十条、第七十一条" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_130, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_121, path := "1", idx := some 0 }, words := "本法第一百二十一条第一款、第一百三十三条" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_130, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_133, path := "", idx := none }, words := "本法第一百二十一条第一款、第一百三十三条" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_130, path := "5", idx := some 4 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_77, path := "", idx := none }, words := "本法第七十七条" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_131, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_78, path := "", idx := none }, words := "本法第七十八条至第八十条" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_131, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_79, path := "", idx := none }, words := "本法第七十八条至第八十条" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_131, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_80, path := "", idx := none }, words := "本法第七十八条至第八十条" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_136, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_95, path := "", idx := none }, words := "本法第九十五条" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_144, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_144, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_144, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_144, path := "1", idx := some 0 }, words := "本条第一款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_146, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_116, path := "3", idx := some 2 }, words := "本法第一百一十六条第三款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_152, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_152, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_161, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_161, path := "1", idx := some 0 }, words := "本条第一款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_162, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_162, path := "1", idx := some 0 }, words := "前款" },
]

def resolvedRefs_chunk_3 : List Ref := [
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_162, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_162, path := "1", idx := some 0 }, words := "本条第一款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_162, path := "4", idx := some 3 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_162, path := "1", idx := some 0 }, words := "本条第一款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_178, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_178, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_178, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_178, path := "1", idx := some 0 }, words := "本条第一款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_182, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_182, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_185, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_182, path := "", idx := none }, words := "本法第一百八十二条至第一百八十四条" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_185, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_183, path := "", idx := none }, words := "本法第一百八十二条至第一百八十四条" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_185, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_184, path := "", idx := none }, words := "本法第一百八十二条至第一百八十四条" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_186, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_181, path := "", idx := none }, words := "本法第一百八十一条至第一百八十四条" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_186, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_182, path := "", idx := none }, words := "本法第一百八十一条至第一百八十四条" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_186, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_183, path := "", idx := none }, words := "本法第一百八十一条至第一百八十四条" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_186, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_184, path := "", idx := none }, words := "本法第一百八十一条至第一百八十四条" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_189, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_188, path := "", idx := none }, words := "前条" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_189, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_189, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_189, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_189, path := "1", idx := some 0 }, words := "本条第一款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_189, path := "4", idx := some 3 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_188, path := "", idx := none }, words := "前条" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_210, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_210, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_225, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_214, path := "2", idx := some 1 }, words := "本法第二百一十四条第二款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_225, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_225, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_225, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_224, path := "2", idx := some 1 }, words := "前条第二款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_229, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_231, path := "", idx := none }, words := "本法第二百三十一条" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_229, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_229, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_230, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_229, path := "1", idx := some 0 }, words := "前条第一款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_230, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_230, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_232, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_229, path := "1", idx := some 0 }, words := "本法第二百二十九条第一款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_233, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_232, path := "1", idx := some 0 }, words := "前条第一款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_233, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_229, path := "1", idx := some 0 }, words := "本法第二百二十九条第一款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_236, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_236, path := "2", idx := some 1 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_240, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_240, path := "1", idx := some 0 }, words := "本条第一款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_241, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_241, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CompanyLaw.sec_251, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_40, path := "", idx := none }, words := "本法第四十条" },
  { site := { sec := CnLaw.Generated.LaborDisputeInterp1.sec_1, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_85, path := "", idx := none }, words := "劳动合同法第八十五条" },
  { site := { sec := CnLaw.Generated.LaborDisputeInterp1.sec_13, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_30, path := "2", idx := some 1 }, words := "劳动合同法第三十条第二款" },
  { site := { sec := CnLaw.Generated.LaborDisputeInterp1.sec_13, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_30, path := "2", idx := some 1 }, words := "劳动合同法第三十条第二款" },
  { site := { sec := CnLaw.Generated.LaborDisputeInterp1.sec_34, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_14, path := "", idx := none }, words := "劳动合同法第十四条" },
  { site := { sec := CnLaw.Generated.LaborDisputeInterp1.sec_35, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.LaborDisputeInterp1.sec_35, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.LaborDisputeInterp1.sec_36, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.LaborDisputeInterp1.sec_36, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.LaborDisputeInterp1.sec_41, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_28, path := "", idx := none }, words := "劳动合同法第二十八条、第四十六条、第四十七条" },
  { site := { sec := CnLaw.Generated.LaborDisputeInterp1.sec_41, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_46, path := "", idx := none }, words := "劳动合同法第二十八条、第四十六条、第四十七条" },
  { site := { sec := CnLaw.Generated.LaborDisputeInterp1.sec_41, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_47, path := "", idx := none }, words := "劳动合同法第二十八条、第四十六条、第四十七条" },
  { site := { sec := CnLaw.Generated.LaborDisputeInterp1.sec_46, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_38, path := "", idx := none }, words := "劳动合同法第三十八条" },
  { site := { sec := CnLaw.Generated.LaborDisputeInterp1.sec_47, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_39, path := "", idx := none }, words := "劳动合同法第三十九条、第四十条" },
  { site := { sec := CnLaw.Generated.LaborDisputeInterp1.sec_47, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_40, path := "", idx := none }, words := "劳动合同法第三十九条、第四十条" },
  { site := { sec := CnLaw.Generated.LaborDisputeInterp1.sec_47, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_43, path := "", idx := none }, words := "劳动合同法第四十三条" },
  { site := { sec := CnLaw.Generated.LaborDisputeInterp1.sec_50, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_4, path := "", idx := none }, words := "劳动合同法第四条" },
  { site := { sec := CnLaw.Generated.LaborDisputeInterp2.sec_3, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.LaborDisputeInterp2.sec_3, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.LaborDisputeInterp2.sec_8, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_42, path := "", idx := none }, words := "劳动合同法第四十二条" },
  { site := { sec := CnLaw.Generated.LaborDisputeInterp2.sec_8, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLawImpl.sec_17, path := "", idx := none }, words := "劳动合同法实施条例第十七条" },
  { site := { sec := CnLaw.Generated.LaborDisputeInterp2.sec_9, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_14, path := "3", idx := some 2 }, words := "劳动合同法第十四条第三款" },
  { site := { sec := CnLaw.Generated.LaborDisputeInterp2.sec_10, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_14, path := "2", idx := some 1 }, words := "劳动合同法第十四条第二款" },
  { site := { sec := CnLaw.Generated.LaborDisputeInterp2.sec_12, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_38, path := "", idx := none }, words := "劳动合同法第三十八条" },
  { site := { sec := CnLaw.Generated.LaborDisputeInterp2.sec_16, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_48, path := "", idx := none }, words := "劳动合同法第四十八条" },
  { site := { sec := CnLaw.Generated.LaborDisputeInterp2.sec_19, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_38, path := "1", idx := some 0 }, words := "劳动合同法第三十八条第一款" },
  { site := { sec := CnLaw.Generated.LaborDisputeInterp2.sec_19, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.LaborDisputeInterp2.sec_19, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.LaborDisputeInterp2.sec_20, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.LaborDisputeInterp2.sec_20, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.PublicInstitutionServiceReply.sec_0, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_22, path := "", idx := none }, words := "劳动合同法第二十二条、第二十五条" },
  { site := { sec := CnLaw.Generated.PublicInstitutionServiceReply.sec_0, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_25, path := "", idx := none }, words := "劳动合同法第二十二条、第二十五条" },
  { site := { sec := CnLaw.Generated.PublicInstitutionServiceReply.sec_0, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_22, path := "", idx := none }, words := "劳动合同法第二十二条" },
  { site := { sec := CnLaw.Generated.PublicInstitutionServiceReply.sec_0, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_22, path := "2", idx := some 1 }, words := "劳动合同法第二十二条第二款" },
  { site := { sec := CnLaw.Generated.TradeUnionLawInterp.sec_6, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_46, path := "", idx := none }, words := "劳动合同法第四十六条、第四十七条" },
  { site := { sec := CnLaw.Generated.TradeUnionLawInterp.sec_6, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_47, path := "", idx := none }, words := "劳动合同法第四十六条、第四十七条" },
  { site := { sec := CnLaw.Generated.WorkInjuryAdminInterp.sec_1, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.WorkInjuryAdminInterp.sec_1, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.WorkInjuryAdminInterp.sec_3, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.WorkInjuryAdminInterp.sec_3, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeTimeEffect.sec_13, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeSuccession.sec_1125, path := "1", idx := some 0 }, words := "民法典第一千一百二十五条第一款" },
]

def resolvedRefs_chunk_4 : List Ref := [
  { site := { sec := CnLaw.Generated.CivilCodeTimeEffect.sec_13, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeSuccession.sec_1125, path := "2", idx := some 1 }, words := "民法典第一千一百二十五条第一款和第二款" },
  { site := { sec := CnLaw.Generated.CivilCodeTimeEffect.sec_13, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeSuccession.sec_1125, path := "1", idx := some 0 }, words := "民法典第一千一百二十五条第一款" },
  { site := { sec := CnLaw.Generated.CivilCodeTimeEffect.sec_13, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeSuccession.sec_1125, path := "3", idx := some 2 }, words := "民法典第一千一百二十五条第一款和第三款" },
  { site := { sec := CnLaw.Generated.CivilCodeTimeEffect.sec_14, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeSuccession.sec_1128, path := "2", idx := some 1 }, words := "民法典第一千一百二十八条第二款和第三款" },
  { site := { sec := CnLaw.Generated.CivilCodeTimeEffect.sec_14, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeSuccession.sec_1128, path := "3", idx := some 2 }, words := "民法典第一千一百二十八条第二款和第三款" },
  { site := { sec := CnLaw.Generated.CivilCodeTimeEffect.sec_15, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeSuccession.sec_1136, path := "", idx := none }, words := "民法典第一千一百三十六条" },
  { site := { sec := CnLaw.Generated.CivilCodeTimeEffect.sec_23, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeSuccession.sec_1142, path := "3", idx := some 2 }, words := "民法典第一千一百四十二条第三款" },
  { site := { sec := CnLaw.Generated.CivilCodeGeneralInterp.sec_14, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeSuccession.sec_1128, path := "", idx := none }, words := "民法典第一千一百二十八条、第一千一百二十九条" },
  { site := { sec := CnLaw.Generated.CivilCodeGeneralInterp.sec_14, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeSuccession.sec_1129, path := "", idx := none }, words := "民法典第一千一百二十八条、第一千一百二十九条" },
  { site := { sec := CnLaw.Generated.CivilCodeGeneralInterp.sec_16, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeSuccession.sec_1129, path := "", idx := none }, words := "民法典第一千一百二十九条" },
  { site := { sec := CnLaw.Generated.CivilCodeGeneralInterp.sec_16, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeSuccession.sec_1128, path := "", idx := none }, words := "民法典第一千一百二十八条" },
  { site := { sec := CnLaw.Generated.CivilCodeGeneralInterp.sec_20, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeGeneralInterp.sec_19, path := "", idx := none }, words := "本解释第十九条" },
  { site := { sec := CnLaw.Generated.CivilCodeGeneralInterp.sec_28, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeGeneralInterp.sec_28, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeGeneralInterp.sec_37, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeGeneralInterp.sec_36, path := "", idx := none }, words := "本解释第三十六条" },
  { site := { sec := CnLaw.Generated.CivilCodePropertyInterp1.sec_12, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodePropertyInterp1.sec_11, path := "", idx := none }, words := "本解释第十一条" },
  { site := { sec := CnLaw.Generated.CivilCodeSecurityInterp.sec_7, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeSecurityInterp.sec_17, path := "", idx := none }, words := "本解释第十七条" },
  { site := { sec := CnLaw.Generated.CivilCodeSecurityInterp.sec_8, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeSecurityInterp.sec_8, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeSecurityInterp.sec_11, path := "4", idx := some 3 }, target := { sec := CnLaw.Generated.CivilCodeSecurityInterp.sec_17, path := "", idx := none }, words := "本解释第十七条" },
  { site := { sec := CnLaw.Generated.CivilCodeSecurityInterp.sec_14, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeSecurityInterp.sec_13, path := "", idx := none }, words := "本解释第十三条" },
  { site := { sec := CnLaw.Generated.CivilCodeSecurityInterp.sec_19, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeSecurityInterp.sec_17, path := "", idx := none }, words := "本解释第十七条" },
  { site := { sec := CnLaw.Generated.CivilCodeSecurityInterp.sec_30, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.CivilCodeSecurityInterp.sec_30, path := "2", idx := some 1 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeSecurityInterp.sec_37, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.CivilCodeSecurityInterp.sec_37, path := "2", idx := some 1 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeSecurityInterp.sec_49, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeSecurityInterp.sec_17, path := "", idx := none }, words := "本解释第十七条" },
  { site := { sec := CnLaw.Generated.CivilCodeSecurityInterp.sec_50, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeSecurityInterp.sec_50, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeSecurityInterp.sec_55, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeSecurityInterp.sec_55, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeSecurityInterp.sec_56, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeSecurityInterp.sec_56, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeSecurityInterp.sec_57, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeSecurityInterp.sec_57, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeSecurityInterp.sec_67, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeSecurityInterp.sec_54, path := "", idx := none }, words := "本解释第五十四条" },
  { site := { sec := CnLaw.Generated.CivilCodeSecurityInterp.sec_70, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeSecurityInterp.sec_70, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeContractGeneralInterp.sec_3, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeContractGeneralInterp.sec_3, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeContractGeneralInterp.sec_6, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.CivilCodeContractGeneralInterp.sec_3, path := "1", idx := some 0 }, words := "本解释第三条第一款" },
  { site := { sec := CnLaw.Generated.CivilCodeContractGeneralInterp.sec_8, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeContractGeneralInterp.sec_8, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeContractGeneralInterp.sec_14, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeContractGeneralInterp.sec_14, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeContractGeneralInterp.sec_19, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeContractGeneralInterp.sec_19, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeContractGeneralInterp.sec_21, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.CivilCodeContractGeneralInterp.sec_21, path := "2", idx := some 1 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeContractGeneralInterp.sec_24, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeContractGeneralInterp.sec_24, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeContractGeneralInterp.sec_27, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.CivilCodeContractGeneralInterp.sec_27, path := "2", idx := some 1 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeContractGeneralInterp.sec_27, path := "4", idx := some 3 }, target := { sec := CnLaw.Generated.CivilCodeContractGeneralInterp.sec_19, path := "", idx := none }, words := "本解释第十九条" },
  { site := { sec := CnLaw.Generated.CivilCodeContractGeneralInterp.sec_28, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.CivilCodeSecurityInterp.sec_68, path := "", idx := none }, words := "《最高人民法院关于适用〈中华人民共和国民法典〉有关担保制度的解释》第六十八条" },
  { site := { sec := CnLaw.Generated.CivilCodeContractGeneralInterp.sec_28, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.CivilCodeContractGeneralInterp.sec_28, path := "2", idx := some 1 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeContractGeneralInterp.sec_30, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.CivilCodeSecurityInterp.sec_13, path := "", idx := none }, words := "《最高人民法院关于适用〈中华人民共和国民法典〉有关担保制度的解释》第十三条、第十四条、第十八条第二款" },
  { site := { sec := CnLaw.Generated.CivilCodeContractGeneralInterp.sec_30, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.CivilCodeSecurityInterp.sec_14, path := "", idx := none }, words := "《最高人民法院关于适用〈中华人民共和国民法典〉有关担保制度的解释》第十三条、第十四条、第十八条第二款" },
  { site := { sec := CnLaw.Generated.CivilCodeContractGeneralInterp.sec_30, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.CivilCodeSecurityInterp.sec_18, path := "2", idx := some 1 }, words := "《最高人民法院关于适用〈中华人民共和国民法典〉有关担保制度的解释》第十三条、第十四条、第十八条第二款" },
  { site := { sec := CnLaw.Generated.CivilCodeContractGeneralInterp.sec_42, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.CivilCodeContractGeneralInterp.sec_42, path := "2", idx := some 1 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeContractGeneralInterp.sec_50, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeContractGeneralInterp.sec_50, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeContractGeneralInterp.sec_62, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContractGeneralInterp.sec_60, path := "", idx := none }, words := "本解释第六十条、第六十一条" },
  { site := { sec := CnLaw.Generated.CivilCodeContractGeneralInterp.sec_62, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContractGeneralInterp.sec_61, path := "", idx := none }, words := "本解释第六十条、第六十一条" },
  { site := { sec := CnLaw.Generated.CivilCodeFamilyInterp2.sec_7, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeFamilyInterp2.sec_7, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeFamilyInterp2.sec_12, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeFamilyInterp2.sec_12, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeFamilyInterp2.sec_16, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeFamilyInterp2.sec_16, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeFamilyInterp2.sec_17, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeFamilyInterp2.sec_17, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeFamilyInterp2.sec_20, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeFamilyInterp2.sec_20, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeFamilyInterp2.sec_20, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.CivilCodeFamilyInterp2.sec_20, path := "1", idx := some 0 }, words := "本条第一款" },
  { site := { sec := CnLaw.Generated.CivilCodeFamilyInterp1.sec_5, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeFamilyInterp1.sec_5, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeFamilyInterp1.sec_7, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeFamilyInterp1.sec_3, path := "", idx := none }, words := "本解释第三条" },
  { site := { sec := CnLaw.Generated.CivilCodeFamilyInterp1.sec_8, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeFamilyInterp1.sec_7, path := "", idx := none }, words := "本解释第七条" },
  { site := { sec := CnLaw.Generated.CivilCodeFamilyInterp1.sec_71, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeFamilyInterp1.sec_71, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeFamilyInterp1.sec_73, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeFamilyInterp1.sec_73, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeFamilyInterp1.sec_77, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeFamilyInterp1.sec_77, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeFamilyInterp1.sec_78, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeFamilyInterp1.sec_78, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeTortInterp1.sec_6, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeTortInterp1.sec_6, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeTortInterp1.sec_9, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeTortInterp1.sec_8, path := "", idx := none }, words := "本解释第八条" },
  { site := { sec := CnLaw.Generated.CivilCodeTortInterp1.sec_13, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeTortInterp1.sec_10, path := "", idx := none }, words := "本解释第十条、第十二条" },
  { site := { sec := CnLaw.Generated.CivilCodeTortInterp1.sec_13, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeTortInterp1.sec_12, path := "", idx := none }, words := "本解释第十条、第十二条" },
]

def resolvedRefs_chunk_5 : List Ref := [
  { site := { sec := CnLaw.Generated.CivilCriminalOverlap.sec_4, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCriminalOverlap.sec_3, path := "", idx := none }, words := "本规定第三条" },
  { site := { sec := CnLaw.Generated.CivilCriminalOverlap.sec_5, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCriminalOverlap.sec_4, path := "1", idx := some 0 }, words := "本规定第四条第一款" },
  { site := { sec := CnLaw.Generated.CivilCriminalOverlap.sec_6, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.CivilCriminalOverlap.sec_6, path := "2", idx := some 1 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCriminalOverlap.sec_9, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCriminalOverlap.sec_3, path := "", idx := none }, words := "本规定第三条" },
  { site := { sec := CnLaw.Generated.CivilCriminalOverlap.sec_15, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCriminalOverlap.sec_15, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCriminalOverlap.sec_18, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCriminalOverlap.sec_18, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCriminalOverlap.sec_19, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCriminalOverlap.sec_19, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.EcologicalTortInterp.sec_2, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.EcologicalTortInterp.sec_2, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.EcologicalTortInterp.sec_7, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.EcologicalTortInterp.sec_7, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.EcologicalTortInterp.sec_11, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.EcologicalTortInterp.sec_10, path := "", idx := none }, words := "本解释第十条" },
  { site := { sec := CnLaw.Generated.EcologicalTortInterp.sec_11, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.EcologicalTortInterp.sec_11, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.EcologicalTortInterp.sec_12, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.EcologicalTortInterp.sec_12, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.EcologicalTortInterp.sec_14, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CompanyLaw.sec_21, path := "", idx := none }, words := "公司法第二十一条" },
  { site := { sec := CnLaw.Generated.EcologicalTortInterp.sec_24, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.EcologicalTortInterp.sec_24, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.EcologicalPunitiveInterp.sec_8, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.EcologicalPunitiveInterp.sec_8, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.ConstructionContractInterp2.sec_12, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.ConstructionContractInterp2.sec_12, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.ConstructionContractInterp2.sec_13, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.ConstructionContractInterp2.sec_13, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.TrafficAccidentInterp2.sec_3, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.TrafficAccidentInterp2.sec_3, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.TrafficAccidentInterp2.sec_5, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.TrafficAccidentInterp2.sec_5, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.TrafficAccidentInterp2.sec_7, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.PersonalInjuryInterp.sec_12, path := "", idx := none }, words := "《最高人民法院关于审理人身损害赔偿案件适用法律若干问题的解释》第十二条" },
  { site := { sec := CnLaw.Generated.MineralResourcesInterp.sec_14, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.MineralResourcesInterp.sec_14, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.PersonalInjuryInterp.sec_18, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.PersonalInjuryInterp.sec_18, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.OnlineConsumerInterp1.sec_12, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.OnlineConsumerInterp1.sec_12, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.FacialRecognitionRules.sec_6, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.FacialRecognitionRules.sec_5, path := "", idx := none }, words := "本规定第五条" },
  { site := { sec := CnLaw.Generated.FacialRecognitionRules.sec_10, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.FacialRecognitionRules.sec_2, path := "", idx := none }, words := "本规定第二条" },
  { site := { sec := CnLaw.Generated.CivilLimitationInterp.sec_3, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilLimitationInterp.sec_3, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilLimitationInterp.sec_8, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilLimitationInterp.sec_8, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.SaleContractInterp.sec_22, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.SaleContractInterp.sec_23, path := "", idx := none }, words := "本解释第二十三条" },
  { site := { sec := CnLaw.Generated.PrivateLendingInterp.sec_10, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.PrivateLendingInterp.sec_13, path := "", idx := none }, words := "本规定第十三条" },
  { site := { sec := CnLaw.Generated.PrivateLendingInterp.sec_11, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.PrivateLendingInterp.sec_13, path := "", idx := none }, words := "本规定第十三条" },
  { site := { sec := CnLaw.Generated.PrivateLendingInterp.sec_12, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.PrivateLendingInterp.sec_13, path := "", idx := none }, words := "本规定第十三条" },
  { site := { sec := CnLaw.Generated.PrivateLendingInterp.sec_14, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.PrivateLendingInterp.sec_14, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.PrivateLendingInterp.sec_25, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.PrivateLendingInterp.sec_25, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.PrivateLendingInterp.sec_27, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.PrivateLendingInterp.sec_27, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CondominiumOwnershipInterp.sec_2, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CondominiumOwnershipInterp.sec_2, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CondominiumOwnershipInterp.sec_2, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.CondominiumOwnershipInterp.sec_2, path := "1", idx := some 0 }, words := "本条第一款" },
  { site := { sec := CnLaw.Generated.CondominiumOwnershipInterp.sec_5, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CondominiumOwnershipInterp.sec_5, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CondominiumOwnershipInterp.sec_14, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CondominiumOwnershipInterp.sec_14, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.TrafficAccidentInterp1.sec_20, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.TrafficAccidentInterp1.sec_20, path := "2", idx := some 1 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CriminalLawGeneral.sec_37_1, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CriminalLawGeneral.sec_37_1, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CriminalLawGeneral.sec_45, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CriminalLawGeneral.sec_50, path := "", idx := none }, words := "本法第五十条、第六十九条" },
  { site := { sec := CnLaw.Generated.CriminalLawGeneral.sec_45, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CriminalLawGeneral.sec_69, path := "", idx := none }, words := "本法第五十条、第六十九条" },
  { site := { sec := CnLaw.Generated.CriminalLawGeneral.sec_55, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CriminalLawGeneral.sec_57, path := "", idx := none }, words := "本法第五十七条" },
  { site := { sec := CnLaw.Generated.CriminalLawGeneral.sec_58, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CriminalLawGeneral.sec_54, path := "", idx := none }, words := "本法第五十四条" },
  { site := { sec := CnLaw.Generated.CriminalLawGeneral.sec_65, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CriminalLawGeneral.sec_65, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CriminalLawGeneral.sec_70, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CriminalLawGeneral.sec_69, path := "", idx := none }, words := "本法第六十九条" },
  { site := { sec := CnLaw.Generated.CriminalLawGeneral.sec_71, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CriminalLawGeneral.sec_69, path := "", idx := none }, words := "本法第六十九条" },
  { site := { sec := CnLaw.Generated.CriminalLawGeneral.sec_76, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CriminalLawGeneral.sec_77, path := "", idx := none }, words := "本法第七十七条" },
  { site := { sec := CnLaw.Generated.CriminalLawGeneral.sec_77, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CriminalLawGeneral.sec_69, path := "", idx := none }, words := "本法第六十九条" },
  { site := { sec := CnLaw.Generated.CriminalLawGeneral.sec_78, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CriminalLawGeneral.sec_50, path := "2", idx := some 1 }, words := "本法第五十条第二款" },
  { site := { sec := CnLaw.Generated.CriminalLawGeneral.sec_82, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CriminalLawGeneral.sec_79, path := "", idx := none }, words := "本法第七十九条" },
  { site := { sec := CnLaw.Generated.CriminalLawGeneral.sec_85, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CriminalLawGeneral.sec_86, path := "", idx := none }, words := "本法第八十六条" },
  { site := { sec := CnLaw.Generated.CriminalLawGeneral.sec_86, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CriminalLawGeneral.sec_71, path := "", idx := none }, words := "本法第七十一条" },
  { site := { sec := CnLaw.Generated.CriminalLawGeneral.sec_86, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CriminalLawGeneral.sec_70, path := "", idx := none }, words := "本法第七十条" },
  { site := { sec := CnLaw.Generated.CriminalLawGeneral.sec_100, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CriminalLawGeneral.sec_100, path := "1", idx := some 0 }, words := "前款" },
]

def resolvedRefs : List Ref := resolvedRefs_chunk_0 ++ (resolvedRefs_chunk_1 ++ (resolvedRefs_chunk_2 ++ (resolvedRefs_chunk_3 ++ (resolvedRefs_chunk_4 ++ resolvedRefs_chunk_5))))

def historicalRefs : List Ref := [
  { site := { sec := CnLaw.Generated.LaborDisputeInterp2.sec_21, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborDisputeInterp1.sec_32, path := "1", idx := some 0 }, words := "《最高人民法院关于审理劳动争议案件适用法律问题的解释（一）》（法释〔2020〕26号）第三十二条第一款" },
]

def allStatutes : List Statute := [
  CnLaw.Generated.LaborContractLaw.statute, CnLaw.Generated.LaborContractLawImpl.statute, CnLaw.Generated.IncomeTaxLaw.statute, CnLaw.Generated.IncomeTaxImpl.statute, CnLaw.Generated.CivilCodeSuccession.statute, CnLaw.Generated.CivilCodeSuccessionInterp1.statute, CnLaw.Generated.EnterpriseBankruptcyLaw.statute, CnLaw.Generated.CompanyLaw.statute, CnLaw.Generated.LaborDisputeInterp1.statute, CnLaw.Generated.LaborDisputeInterp2.statute, CnLaw.Generated.PublicInstitutionServiceReply.statute, CnLaw.Generated.TradeUnionLawInterp.statute, CnLaw.Generated.WorkInjuryAdminInterp.statute, CnLaw.Generated.PublicInstitutionPersonnelInterp.statute, CnLaw.Generated.CivilCodeTimeEffect.statute, CnLaw.Generated.CivilCodeGeneralInterp.statute, CnLaw.Generated.CivilCodePropertyInterp1.statute, CnLaw.Generated.CivilCodeSecurityInterp.statute, CnLaw.Generated.CivilCodeContractGeneralInterp.statute, CnLaw.Generated.CivilCodeFamilyInterp2.statute, CnLaw.Generated.CivilCodeFamilyInterp1.statute, CnLaw.Generated.CivilCodeTortInterp1.statute, CnLaw.Generated.CivilCriminalOverlap.statute, CnLaw.Generated.EcologicalTortInterp.statute, CnLaw.Generated.EcologicalPunitiveInterp.statute, CnLaw.Generated.ConstructionContractInterp2.statute, CnLaw.Generated.TrafficAccidentInterp2.statute, CnLaw.Generated.IpPunitiveInterp.statute, CnLaw.Generated.MineralResourcesInterp.statute, CnLaw.Generated.BridePriceRules.statute, CnLaw.Generated.PersonalInjuryInterp.statute, CnLaw.Generated.OnlineConsumerInterp1.statute, CnLaw.Generated.FacialRecognitionRules.statute, CnLaw.Generated.ConstructionContractInterp1.statute, CnLaw.Generated.CivilLimitationInterp.statute, CnLaw.Generated.SaleContractInterp.statute, CnLaw.Generated.PrivateLendingInterp.statute, CnLaw.Generated.CondominiumOwnershipInterp.statute, CnLaw.Generated.PropertyServiceInterp.statute, CnLaw.Generated.TrafficAccidentInterp1.statute, CnLaw.Generated.CriminalLawGeneral.statute
]

theorem labor_contract_law_numbering_ok :
    statuteNumberingOk CnLaw.Generated.LaborContractLaw.statute = true := by decide

theorem labor_contract_law_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.LaborContractLaw.sections = true := by decide

theorem labor_contract_law_impl_numbering_ok :
    statuteNumberingOk CnLaw.Generated.LaborContractLawImpl.statute = true := by decide

theorem labor_contract_law_impl_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.LaborContractLawImpl.sections = true := by decide

theorem income_tax_law_numbering_ok :
    statuteNumberingOk CnLaw.Generated.IncomeTaxLaw.statute = true := by decide

theorem income_tax_law_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.IncomeTaxLaw.sections = true := by decide

theorem income_tax_impl_numbering_ok :
    statuteNumberingOk CnLaw.Generated.IncomeTaxImpl.statute = true := by decide

theorem income_tax_impl_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.IncomeTaxImpl.sections = true := by decide

theorem civil_code_succession_numbering_ok :
    statuteNumberingOk CnLaw.Generated.CivilCodeSuccession.statute = true := by decide

theorem civil_code_succession_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.CivilCodeSuccession.sections = true := by decide

theorem civil_code_succession_interp1_numbering_ok :
    statuteNumberingOk CnLaw.Generated.CivilCodeSuccessionInterp1.statute = true := by decide

theorem civil_code_succession_interp1_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.CivilCodeSuccessionInterp1.sections = true := by decide

theorem enterprise_bankruptcy_law_numbering_ok :
    statuteNumberingOk CnLaw.Generated.EnterpriseBankruptcyLaw.statute = true := by decide

theorem enterprise_bankruptcy_law_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.EnterpriseBankruptcyLaw.sections = true := by decide

theorem company_law_numbering_ok :
    statuteNumberingOk CnLaw.Generated.CompanyLaw.statute = true := by
  unfold statuteNumberingOk CnLaw.Generated.CompanyLaw.statute CnLaw.Generated.CompanyLaw.sections
  dsimp only
  have hne : !CnLaw.Generated.CompanyLaw.sections_chunk_0.isEmpty = true := by decide
  have h0 : articlesContiguousFrom 1 CnLaw.Generated.CompanyLaw.sections_chunk_0 = true := by decide
  have hlast0 : CnLaw.Generated.CompanyLaw.sections_chunk_0.getLast?.map Sec.articleId = some ⟨64, 0⟩ := by decide
  have h1 : articlesContiguousFrom.go ⟨64, 0⟩ CnLaw.Generated.CompanyLaw.sections_chunk_1 = true := by decide
  have hlast1 : CnLaw.Generated.CompanyLaw.sections_chunk_1.getLast?.map Sec.articleId = some ⟨128, 0⟩ := by decide
  have h2 : articlesContiguousFrom.go ⟨128, 0⟩ CnLaw.Generated.CompanyLaw.sections_chunk_2 = true := by decide
  have hlast2 : CnLaw.Generated.CompanyLaw.sections_chunk_2.getLast?.map Sec.articleId = some ⟨192, 0⟩ := by decide
  have h3 : articlesContiguousFrom.go ⟨192, 0⟩ CnLaw.Generated.CompanyLaw.sections_chunk_3 = true := by decide
  have hlast3 : CnLaw.Generated.CompanyLaw.sections_chunk_3.getLast?.map Sec.articleId = some ⟨256, 0⟩ := by decide
  have h4 : articlesContiguousFrom.go ⟨256, 0⟩ CnLaw.Generated.CompanyLaw.sections_chunk_4 = true := by decide
  have hcont : articlesContiguousFrom 1 CnLaw.Generated.CompanyLaw.sections = true := by
    unfold CnLaw.Generated.CompanyLaw.sections
    exact articlesContiguousFrom_append hlast0 h0 (articlesContiguousFrom_go_append hlast1 h1 (articlesContiguousFrom_go_append hlast2 h2 (articlesContiguousFrom_go_append hlast3 h3 (h4))))
  unfold CnLaw.Generated.CompanyLaw.sections at hcont
  have hne_full : !CnLaw.Generated.CompanyLaw.sections.isEmpty = true := by
    unfold CnLaw.Generated.CompanyLaw.sections
    cases hc0 : CnLaw.Generated.CompanyLaw.sections_chunk_0 with
    | nil => simp [hc0] at hne
    | cons _ _ => rfl
  simp only [Bool.and_eq_true]
  exact ⟨hne_full, hcont⟩

theorem company_law_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.CompanyLaw.sections = true :=
  articlesStrictlyIncreasing_of_numbering_ok CnLaw.Generated.CompanyLaw.statute CnLaw.Generated.CompanyLaw.sections rfl company_law_numbering_ok

theorem labor_dispute_interp1_numbering_ok :
    statuteNumberingOk CnLaw.Generated.LaborDisputeInterp1.statute = true := by decide

theorem labor_dispute_interp1_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.LaborDisputeInterp1.sections = true := by decide

theorem labor_dispute_interp2_numbering_ok :
    statuteNumberingOk CnLaw.Generated.LaborDisputeInterp2.statute = true := by decide

theorem labor_dispute_interp2_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.LaborDisputeInterp2.sections = true := by decide

theorem public_institution_service_reply_numbering_ok :
    statuteNumberingOk CnLaw.Generated.PublicInstitutionServiceReply.statute = true := by decide

theorem public_institution_service_reply_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.PublicInstitutionServiceReply.sections = true := by decide

theorem trade_union_law_interp_numbering_ok :
    statuteNumberingOk CnLaw.Generated.TradeUnionLawInterp.statute = true := by decide

theorem trade_union_law_interp_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.TradeUnionLawInterp.sections = true := by decide

theorem work_injury_admin_interp_numbering_ok :
    statuteNumberingOk CnLaw.Generated.WorkInjuryAdminInterp.statute = true := by decide

theorem work_injury_admin_interp_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.WorkInjuryAdminInterp.sections = true := by decide

theorem public_institution_personnel_interp_numbering_ok :
    statuteNumberingOk CnLaw.Generated.PublicInstitutionPersonnelInterp.statute = true := by decide

theorem public_institution_personnel_interp_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.PublicInstitutionPersonnelInterp.sections = true := by decide

theorem civil_code_time_effect_numbering_ok :
    statuteNumberingOk CnLaw.Generated.CivilCodeTimeEffect.statute = true := by decide

theorem civil_code_time_effect_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.CivilCodeTimeEffect.sections = true := by decide

theorem civil_code_general_interp_numbering_ok :
    statuteNumberingOk CnLaw.Generated.CivilCodeGeneralInterp.statute = true := by decide

theorem civil_code_general_interp_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.CivilCodeGeneralInterp.sections = true := by decide

theorem civil_code_property_interp1_numbering_ok :
    statuteNumberingOk CnLaw.Generated.CivilCodePropertyInterp1.statute = true := by decide

theorem civil_code_property_interp1_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.CivilCodePropertyInterp1.sections = true := by decide

theorem civil_code_security_interp_numbering_ok :
    statuteNumberingOk CnLaw.Generated.CivilCodeSecurityInterp.statute = true := by decide

theorem civil_code_security_interp_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.CivilCodeSecurityInterp.sections = true := by decide

theorem civil_code_contract_general_interp_numbering_ok :
    statuteNumberingOk CnLaw.Generated.CivilCodeContractGeneralInterp.statute = true := by decide

theorem civil_code_contract_general_interp_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.CivilCodeContractGeneralInterp.sections = true := by decide

theorem civil_code_family_interp2_numbering_ok :
    statuteNumberingOk CnLaw.Generated.CivilCodeFamilyInterp2.statute = true := by decide

theorem civil_code_family_interp2_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.CivilCodeFamilyInterp2.sections = true := by decide

theorem civil_code_family_interp1_numbering_ok :
    statuteNumberingOk CnLaw.Generated.CivilCodeFamilyInterp1.statute = true := by decide

theorem civil_code_family_interp1_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.CivilCodeFamilyInterp1.sections = true := by decide

theorem civil_code_tort_interp1_numbering_ok :
    statuteNumberingOk CnLaw.Generated.CivilCodeTortInterp1.statute = true := by decide

theorem civil_code_tort_interp1_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.CivilCodeTortInterp1.sections = true := by decide

theorem civil_criminal_overlap_numbering_ok :
    statuteNumberingOk CnLaw.Generated.CivilCriminalOverlap.statute = true := by decide

theorem civil_criminal_overlap_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.CivilCriminalOverlap.sections = true := by decide

theorem ecological_tort_interp_numbering_ok :
    statuteNumberingOk CnLaw.Generated.EcologicalTortInterp.statute = true := by decide

theorem ecological_tort_interp_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.EcologicalTortInterp.sections = true := by decide

theorem ecological_punitive_interp_numbering_ok :
    statuteNumberingOk CnLaw.Generated.EcologicalPunitiveInterp.statute = true := by decide

theorem ecological_punitive_interp_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.EcologicalPunitiveInterp.sections = true := by decide

theorem construction_contract_interp2_numbering_ok :
    statuteNumberingOk CnLaw.Generated.ConstructionContractInterp2.statute = true := by decide

theorem construction_contract_interp2_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.ConstructionContractInterp2.sections = true := by decide

theorem traffic_accident_interp2_numbering_ok :
    statuteNumberingOk CnLaw.Generated.TrafficAccidentInterp2.statute = true := by decide

theorem traffic_accident_interp2_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.TrafficAccidentInterp2.sections = true := by decide

theorem ip_punitive_interp_numbering_ok :
    statuteNumberingOk CnLaw.Generated.IpPunitiveInterp.statute = true := by decide

theorem ip_punitive_interp_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.IpPunitiveInterp.sections = true := by decide

theorem mineral_resources_interp_numbering_ok :
    statuteNumberingOk CnLaw.Generated.MineralResourcesInterp.statute = true := by decide

theorem mineral_resources_interp_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.MineralResourcesInterp.sections = true := by decide

theorem bride_price_rules_numbering_ok :
    statuteNumberingOk CnLaw.Generated.BridePriceRules.statute = true := by decide

theorem bride_price_rules_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.BridePriceRules.sections = true := by decide

theorem personal_injury_interp_numbering_ok :
    statuteNumberingOk CnLaw.Generated.PersonalInjuryInterp.statute = true := by decide

theorem personal_injury_interp_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.PersonalInjuryInterp.sections = true := by decide

theorem online_consumer_interp1_numbering_ok :
    statuteNumberingOk CnLaw.Generated.OnlineConsumerInterp1.statute = true := by decide

theorem online_consumer_interp1_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.OnlineConsumerInterp1.sections = true := by decide

theorem facial_recognition_rules_numbering_ok :
    statuteNumberingOk CnLaw.Generated.FacialRecognitionRules.statute = true := by decide

theorem facial_recognition_rules_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.FacialRecognitionRules.sections = true := by decide

theorem construction_contract_interp1_numbering_ok :
    statuteNumberingOk CnLaw.Generated.ConstructionContractInterp1.statute = true := by decide

theorem construction_contract_interp1_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.ConstructionContractInterp1.sections = true := by decide

theorem civil_limitation_interp_numbering_ok :
    statuteNumberingOk CnLaw.Generated.CivilLimitationInterp.statute = true := by decide

theorem civil_limitation_interp_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.CivilLimitationInterp.sections = true := by decide

theorem sale_contract_interp_numbering_ok :
    statuteNumberingOk CnLaw.Generated.SaleContractInterp.statute = true := by decide

theorem sale_contract_interp_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.SaleContractInterp.sections = true := by decide

theorem private_lending_interp_numbering_ok :
    statuteNumberingOk CnLaw.Generated.PrivateLendingInterp.statute = true := by decide

theorem private_lending_interp_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.PrivateLendingInterp.sections = true := by decide

theorem condominium_ownership_interp_numbering_ok :
    statuteNumberingOk CnLaw.Generated.CondominiumOwnershipInterp.statute = true := by decide

theorem condominium_ownership_interp_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.CondominiumOwnershipInterp.sections = true := by decide

theorem property_service_interp_numbering_ok :
    statuteNumberingOk CnLaw.Generated.PropertyServiceInterp.statute = true := by decide

theorem property_service_interp_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.PropertyServiceInterp.sections = true := by decide

theorem traffic_accident_interp1_numbering_ok :
    statuteNumberingOk CnLaw.Generated.TrafficAccidentInterp1.statute = true := by decide

theorem traffic_accident_interp1_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.TrafficAccidentInterp1.sections = true := by decide

theorem criminal_law_general_numbering_ok :
    statuteNumberingOk CnLaw.Generated.CriminalLawGeneral.statute = true := by decide

theorem criminal_law_general_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.CriminalLawGeneral.sections = true := by decide

theorem all_historical_refs_locate :
    historicalRefs.all (fun r => r.site.valid && r.target.valid && !r.ok) = true := by decide

theorem all_historical_refs_sound :
    ∀ r ∈ historicalRefs, r.site.sec.has r.site.path = true ∧ r.target.sec.has r.target.path = true ∧ r.ok = false := by
  intro r hr
  have hall := List.all_eq_true.mp all_historical_refs_locate r hr
  simp only [Bool.and_eq_true, Bool.not_eq_true'] at hall
  exact ⟨Loc.valid_has hall.1.1, Loc.valid_has hall.1.2, hall.2⟩

theorem all_resolved_refs_ok : allRefsOk resolvedRefs = true := by
  unfold resolvedRefs
  have h0 : allRefsOk resolvedRefs_chunk_0 = true := by decide
  have h1 : allRefsOk resolvedRefs_chunk_1 = true := by decide
  have h2 : allRefsOk resolvedRefs_chunk_2 = true := by decide
  have h3 : allRefsOk resolvedRefs_chunk_3 = true := by decide
  have h4 : allRefsOk resolvedRefs_chunk_4 = true := by decide
  have h5 : allRefsOk resolvedRefs_chunk_5 = true := by decide
  exact allRefsOk_append h0 (allRefsOk_append h1 (allRefsOk_append h2 (allRefsOk_append h3 (allRefsOk_append h4 (h5)))))

theorem all_resolved_refs_sound :
    ∀ r ∈ resolvedRefs, r.site.sec.live r.site.path = true ∧ r.target.sec.live r.target.path = true :=
  allRefsOk_sound all_resolved_refs_ok

theorem labor_hierarchy_ok :
    hierarchyConsistent CnLaw.Generated.LaborContractLaw.statute CnLaw.Generated.LaborContractLawImpl.statute = true := by decide

theorem labor_interp1_hierarchy_ok :
    hierarchyConsistent CnLaw.Generated.LaborContractLaw.statute CnLaw.Generated.LaborDisputeInterp1.statute = true := by decide

theorem labor_interp2_hierarchy_ok :
    hierarchyConsistent CnLaw.Generated.LaborContractLaw.statute CnLaw.Generated.LaborDisputeInterp2.statute = true := by decide

theorem tax_hierarchy_ok :
    hierarchyConsistent CnLaw.Generated.IncomeTaxLaw.statute CnLaw.Generated.IncomeTaxImpl.statute = true := by decide

theorem succession_hierarchy_ok :
    hierarchyConsistent CnLaw.Generated.CivilCodeSuccession.statute CnLaw.Generated.CivilCodeSuccessionInterp1.statute = true := by decide

end CnLaw.Generated
