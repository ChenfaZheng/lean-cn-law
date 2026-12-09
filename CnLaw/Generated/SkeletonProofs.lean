import CnLaw.Kernel.Index
import CnLaw.Kernel.Fault
import CnLaw.Generated.LaborContractLaw
import CnLaw.Generated.LaborContractLawImpl
import CnLaw.Generated.IncomeTaxLaw
import CnLaw.Generated.IncomeTaxImpl
import CnLaw.Generated.CivilCodeProperty
import CnLaw.Generated.CivilCodeContracts
import CnLaw.Generated.CivilCodeSuccession
import CnLaw.Generated.CivilCodeSuccessionInterp1
import CnLaw.Generated.EnterpriseBankruptcyLaw

/-!
# CnLaw.Generated.SkeletonProofs — 全量语料内核级结构与引用证明

由 `scripts/build_skeleton.py` 自动生成，所有定理均由 Lean 4 内核通过 `by decide` 严格验证。
-/

namespace CnLaw.Generated
open CnLaw

-- 合同编等长篇法典的列表归约超过默认递归深度；仍使用内核 decide 验证。
set_option maxRecDepth 4096

def resolvedRefs : List Ref := [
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
  { site := { sec := CnLaw.Generated.CivilCodeProperty.sec_278, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeProperty.sec_278, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeProperty.sec_311, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeProperty.sec_311, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeProperty.sec_327, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeProperty.sec_243, path := "", idx := none }, words := "本法第二百四十三条、第二百四十五条" },
  { site := { sec := CnLaw.Generated.CivilCodeProperty.sec_327, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeProperty.sec_245, path := "", idx := none }, words := "本法第二百四十三条、第二百四十五条" },
  { site := { sec := CnLaw.Generated.CivilCodeProperty.sec_332, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeProperty.sec_332, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeProperty.sec_338, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeProperty.sec_243, path := "", idx := none }, words := "本法第二百四十三条" },
  { site := { sec := CnLaw.Generated.CivilCodeProperty.sec_358, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeProperty.sec_243, path := "", idx := none }, words := "本法第二百四十三条" },
  { site := { sec := CnLaw.Generated.CivilCodeProperty.sec_372, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeProperty.sec_372, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeProperty.sec_394, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeProperty.sec_394, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeProperty.sec_395, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeProperty.sec_395, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeProperty.sec_397, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeProperty.sec_397, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeProperty.sec_402, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeProperty.sec_395, path := "1", idx := some 0 }, words := "本法第三百九十五条第一款" },
  { site := { sec := CnLaw.Generated.CivilCodeProperty.sec_411, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeProperty.sec_396, path := "", idx := none }, words := "本法第三百九十六条" },
  { site := { sec := CnLaw.Generated.CivilCodeProperty.sec_412, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeProperty.sec_412, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeProperty.sec_414, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeProperty.sec_414, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeProperty.sec_425, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeProperty.sec_425, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeProperty.sec_430, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeProperty.sec_430, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeProperty.sec_447, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeProperty.sec_447, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeProperty.sec_452, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeProperty.sec_452, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_497, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_506, path := "", idx := none }, words := "本法第五百零六条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_502, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_502, path := "2", idx := some 1 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_511, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_510, path := "", idx := none }, words := "前条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_520, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_519, path := "", idx := none }, words := "前条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_528, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_527, path := "", idx := none }, words := "前条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_580, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_580, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_582, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_510, path := "", idx := none }, words := "本法第五百一十条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_602, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_510, path := "", idx := none }, words := "本法第五百一十条、第五百一十一条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_602, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_511, path := "", idx := none }, words := "本法第五百一十条、第五百一十一条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_603, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_510, path := "", idx := none }, words := "本法第五百一十条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_607, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_603, path := "2", idx := some 1 }, words := "本法第六百零三条第二款" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_608, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_603, path := "2", idx := some 1 }, words := "本法第六百零三条第二款" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_613, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_612, path := "", idx := none }, words := "前条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_616, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_510, path := "", idx := none }, words := "本法第五百一十条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_616, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_511, path := "", idx := none }, words := "本法第五百一十一条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_617, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_582, path := "", idx := none }, words := "本法第五百八十二条至第五百八十四条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_617, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_583, path := "", idx := none }, words := "本法第五百八十二条至第五百八十四条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_617, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_584, path := "", idx := none }, words := "本法第五百八十二条至第五百八十四条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_619, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_510, path := "", idx := none }, words := "本法第五百一十条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_626, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_510, path := "", idx := none }, words := "本法第五百一十条、第五百一十一条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_626, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_511, path := "", idx := none }, words := "本法第五百一十条、第五百一十一条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_627, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_510, path := "", idx := none }, words := "本法第五百一十条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_628, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_510, path := "", idx := none }, words := "本法第五百一十条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_637, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_510, path := "", idx := none }, words := "本法第五百一十条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_643, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_642, path := "1", idx := some 0 }, words := "前条第一款" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_654, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_654, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_658, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_658, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_660, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_660, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_674, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_510, path := "", idx := none }, words := "本法第五百一十条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_675, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_510, path := "", idx := none }, words := "本法第五百一十条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_709, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_510, path := "", idx := none }, words := "本法第五百一十条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_713, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_713, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_721, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_510, path := "", idx := none }, words := "本法第五百一十条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_730, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_510, path := "", idx := none }, words := "本法第五百一十条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_757, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_510, path := "", idx := none }, words := "本法第五百一十条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_782, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_510, path := "", idx := none }, words := "本法第五百一十条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_806, path := "3", idx := some 2 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_793, path := "", idx := none }, words := "本法第七百九十三条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_818, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_818, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_823, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_823, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_827, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_619, path := "", idx := none }, words := "本法第六百一十九条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_827, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_827, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_828, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_828, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_831, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_510, path := "", idx := none }, words := "本法第五百一十条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_833, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_510, path := "", idx := none }, words := "本法第五百一十条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_858, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_510, path := "", idx := none }, words := "本法第五百一十条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_858, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_858, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_861, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_510, path := "", idx := none }, words := "本法第五百一十条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_868, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_868, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_872, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_872, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_873, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_873, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_875, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_510, path := "", idx := none }, words := "本法第五百一十条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_889, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_510, path := "", idx := none }, words := "本法第五百一十条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_894, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_894, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_902, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_510, path := "", idx := none }, words := "本法第五百一十条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_906, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_906, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_946, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_946, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_949, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_949, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_955, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_510, path := "", idx := none }, words := "本法第五百一十条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_956, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_956, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_963, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_510, path := "", idx := none }, words := "本法第五百一十条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_976, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_510, path := "", idx := none }, words := "本法第五百一十条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_978, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_972, path := "", idx := none }, words := "本法第九百七十二条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_979, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_979, path := "1", idx := some 0 }, words := "前款" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_980, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_979, path := "", idx := none }, words := "前条" },
  { site := { sec := CnLaw.Generated.CivilCodeContracts.sec_980, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.CivilCodeContracts.sec_979, path := "1", idx := some 0 }, words := "前条第一款" },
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
]

def allStatutes : List Statute := [
  CnLaw.Generated.LaborContractLaw.statute, CnLaw.Generated.LaborContractLawImpl.statute, CnLaw.Generated.IncomeTaxLaw.statute, CnLaw.Generated.IncomeTaxImpl.statute, CnLaw.Generated.CivilCodeProperty.statute, CnLaw.Generated.CivilCodeContracts.statute, CnLaw.Generated.CivilCodeSuccession.statute, CnLaw.Generated.CivilCodeSuccessionInterp1.statute, CnLaw.Generated.EnterpriseBankruptcyLaw.statute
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

theorem civil_code_property_numbering_ok :
    statuteNumberingOk CnLaw.Generated.CivilCodeProperty.statute = true := by decide

theorem civil_code_property_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.CivilCodeProperty.sections = true := by decide

theorem civil_code_contracts_numbering_ok :
    statuteNumberingOk CnLaw.Generated.CivilCodeContracts.statute = true := by decide

theorem civil_code_contracts_increasing_ok :
    articlesStrictlyIncreasing CnLaw.Generated.CivilCodeContracts.sections = true := by decide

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

theorem all_resolved_refs_ok : allRefsOk resolvedRefs = true := by decide

theorem all_resolved_refs_sound :
    ∀ r ∈ resolvedRefs, r.site.sec.live r.site.path = true ∧ r.target.sec.live r.target.path = true :=
  allRefsOk_sound all_resolved_refs_ok

theorem labor_hierarchy_ok :
    hierarchyConsistent CnLaw.Generated.LaborContractLaw.statute CnLaw.Generated.LaborContractLawImpl.statute = true := by decide

theorem tax_hierarchy_ok :
    hierarchyConsistent CnLaw.Generated.IncomeTaxLaw.statute CnLaw.Generated.IncomeTaxImpl.statute = true := by decide

theorem succession_hierarchy_ok :
    hierarchyConsistent CnLaw.Generated.CivilCodeSuccession.statute CnLaw.Generated.CivilCodeSuccessionInterp1.statute = true := by decide

end CnLaw.Generated
