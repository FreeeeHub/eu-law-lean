import EuLawLean.Agriculture.OrganicThirdCountryControl

/-! Tests for Delegated Regulation (EU) 2021/1698 on control bodies for organic imports. -/

namespace EuLaw.Agriculture.OrganicThirdCountryControl

open EuLaw.Time

-- Arts. 1 and 2: requests and extensions.
#guard requestConsidered true == true
#guard requestConsidered false == false
#guard scopeExtended true == true

-- Arts. 3 to 8: supervision.
#guard witnessCountriesStep == 10
#guard witnessDeadlineYears == 4
#guard additionalWitnessAudits 20 == 2
#guard additionalWitnessAudits 9 == 0
#guard reportOnTime 2026 ⟨2026, 2, 28⟩ == true
#guard reportOnTime 2026 ⟨2026, 3, 1⟩ == false
#guard reportOnTime 2028 ⟨2028, 2, 29⟩ == false
#guard traceable true == true
#guard adHocRequest true == true
#guard highRisk true == true

-- Arts. 10 to 16: controls.
#guard certificationChecksSufficient 0 == false
#guard certificationChecksSufficient 1 == true
#guard mapsProvided true == true
#guard labAnalysis true == true
#guard procedureDocumented true true == true
#guard procedureDocumented false true == false
#guard recordsYears == 5
#guard conversionStart true == true
#guard mayImport true == true

-- Arts. 17 to 21: information.
#guard listPublic true == true
#guard databaseUpdated true == true
#guard notificationOnTime 30 == true
#guard notificationOnTime 31 == false
#guard usesOFIS true == true
#guard replyOnTime 31 == false

-- Arts. 22 to 29: non-compliance and derogations.
#guard investigationOpened true == true
#guard measuresTaken true == true
#guard retroactiveAllowed true == true
#guard assessed true == true
#guard justificationRequired true == true
#guard notifyImmediately true == true
#guard catastropheGrounds.length == 3
#guard derogationValid 12 == true
#guard derogationValid 13 == false

-- Arts. 30 and 31: references and entry into force.
#guard readsAsControlBody "competent authority" == true
#guard applies ⟨2021, 12, 31⟩ == false
#guard applies ⟨2022, 1, 1⟩ == true

end EuLaw.Agriculture.OrganicThirdCountryControl
