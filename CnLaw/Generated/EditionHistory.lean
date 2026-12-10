-- Generated from corpus/manifest.json and corpus/edition_events.json.
import CnLaw.Kernel.Edition
import CnLaw.Generated.LaborContractLaw2007

namespace CnLaw.Generated.EditionHistory
open CnLaw.Edition

def versions : List Version := [
  ⟨"labor_contract_law", "labor_contract_law", "cb6a849c083e0464424b755966ed0f9e1d1e2838b7a6a403de567d6987101428", 20130701, none⟩,
  ⟨"labor_contract_law", "labor_contract_law_2007", "18dc985add806fafb1735bc636b449324ce06e6082fe3cf093f426e6096c97d0", 20080101, some (20130701, .superseded)⟩]

def events : List Event := [
  { id := "labor_contract_law_2012_amendment", kind := .amendment, decided := 20121228, effective := 20130701,
    source := "https://www.beijing.gov.cn/zhengce/zhengcefagui/qtwj/201307/t20130701_780700.html", authority := none,
    oldEditions := ["labor_contract_law_2007"], newEditions := ["labor_contract_law"],
    changes := [⟨[⟨"labor_contract_law_2007", "18dc985add806fafb1735bc636b449324ce06e6082fe3cf093f426e6096c97d0", ⟨57, 0⟩, []⟩], [⟨"labor_contract_law", "cb6a849c083e0464424b755966ed0f9e1d1e2838b7a6a403de567d6987101428", ⟨57, 0⟩, []⟩]⟩, ⟨[⟨"labor_contract_law_2007", "18dc985add806fafb1735bc636b449324ce06e6082fe3cf093f426e6096c97d0", ⟨63, 0⟩, []⟩], [⟨"labor_contract_law", "cb6a849c083e0464424b755966ed0f9e1d1e2838b7a6a403de567d6987101428", ⟨63, 0⟩, []⟩]⟩, ⟨[⟨"labor_contract_law_2007", "18dc985add806fafb1735bc636b449324ce06e6082fe3cf093f426e6096c97d0", ⟨66, 0⟩, []⟩], [⟨"labor_contract_law", "cb6a849c083e0464424b755966ed0f9e1d1e2838b7a6a403de567d6987101428", ⟨66, 0⟩, []⟩]⟩, ⟨[⟨"labor_contract_law_2007", "18dc985add806fafb1735bc636b449324ce06e6082fe3cf093f426e6096c97d0", ⟨92, 0⟩, []⟩], [⟨"labor_contract_law", "cb6a849c083e0464424b755966ed0f9e1d1e2838b7a6a403de567d6987101428", ⟨92, 0⟩, []⟩]⟩] }]

def archivedStatutes : List Statute :=
  [CnLaw.Generated.LaborContractLaw2007.statute]

end CnLaw.Generated.EditionHistory
