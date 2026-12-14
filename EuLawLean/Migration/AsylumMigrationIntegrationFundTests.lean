import EuLawLean.Migration.AsylumMigrationIntegrationFund

/-! Tests for Regulation (EU) No 516/2014 on the Asylum, Migration and Integration Fund,
consolidated 12 April 2022. -/

namespace EuLaw.Migration.AsylumMigrationIntegrationFund

open EuLaw.Time

-- Arts. 1 and 3: period and objectives.
#guard programmeStart == (⟨2014, 1, 1⟩ : Date)
#guard programmeEnd == (⟨2020, 12, 31⟩ : Date)
#guard specificObjectives.length == 4
#guard specificObjectives.contains .return == true
#guard charterRespected true == true
#guard charterRespected false == false

-- Art. 14: resources and the 30 % share.
#guard totalResources == 3137
#guard nationalProgrammesAmount == 2752
#guard otherActionsAmount == 385
#guard nationalProgrammesAmount + otherActionsAmount == totalResources
#guard unionActionsShareOk 116 == true
#guard unionActionsShareOk 115 == false
#guard unionActionsShareOk 200 == true

-- Arts. 28 to 32: review, repeal and dates.
#guard reviewDate == (⟨2020, 6, 30⟩ : Date)
#guard horizontalRegulationApplies == true
#guard oldDecisionsApply false == true
#guard oldDecisionsApply true == false
#guard published == (⟨2014, 5, 20⟩ : Date)
#guard entryIntoForce == (⟨2014, 5, 21⟩ : Date)

end EuLaw.Migration.AsylumMigrationIntegrationFund
