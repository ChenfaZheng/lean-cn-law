import CnLaw.Kernel.Index
import CnLaw.Kernel.Fault
import CnLaw.Generated.LaborContractLaw
import CnLaw.Generated.LaborContractLawImpl
import CnLaw.Generated.IncomeTaxLaw
import CnLaw.Generated.IncomeTaxImpl
import CnLaw.Generated.CivilCodeSuccession
import CnLaw.Generated.CivilCodeSuccessionInterp1

/-!
# CnLaw.Generated.SkeletonProofs — 全量语料内核级结构与引用证明

由 `scripts/build_skeleton.py` 自动生成，所有定理均由 Lean 4 内核通过 `by decide` 严格验证。
-/

namespace CnLaw.Generated
open CnLaw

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
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_45, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_42, path := "", idx := none }, words := "本法第四十二条" },
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_46, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_38, path := "", idx := none }, words := "本法第三十八条" },
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_46, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_36, path := "", idx := none }, words := "本法第三十六条" },
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_46, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_40, path := "", idx := none }, words := "本法第四十条" },
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_46, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_41, path := "1", idx := some 0 }, words := "本法第四十一条第一款" },
  { site := { sec := CnLaw.Generated.LaborContractLaw.sec_46, path := "1", idx := some 0 }, target := { sec := CnLaw.Generated.LaborContractLaw.sec_44, path := "", idx := none }, words := "本法第四十四条" },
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
  { site := { sec := CnLaw.Generated.IncomeTaxLaw.sec_2, path := "2", idx := some 1 }, target := { sec := CnLaw.Generated.IncomeTaxLaw.sec_2, path := "1", idx := some 0 }, words := "前款" },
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
]

def allStatutes : List Statute := [
  CnLaw.Generated.LaborContractLaw.statute, CnLaw.Generated.LaborContractLawImpl.statute, CnLaw.Generated.IncomeTaxLaw.statute, CnLaw.Generated.IncomeTaxImpl.statute, CnLaw.Generated.CivilCodeSuccession.statute, CnLaw.Generated.CivilCodeSuccessionInterp1.statute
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
