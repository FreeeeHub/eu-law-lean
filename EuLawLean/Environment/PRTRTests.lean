import EuLawLean.Environment.PRTR

/-! Tests for Regulation (EC) No 166/2006 on the European Pollutant Release and Transfer
    Register. -/

namespace EuLaw.Environment.PRTR

open EuLaw.Time

-- Art. 5: waste thresholds in kilograms.
#guard hazardousWasteThresholdKg == 2000
#guard nonHazardousWasteThresholdKg == 2000000
#guard wasteReportable true 2000 == false
#guard wasteReportable true 2001 == true
#guard wasteReportable false 2000000 == false
#guard wasteReportable false 2000001 == true
#guard wasteReportable true 5000 == true
#guard wasteReportable false 5000 == false

-- Art. 5: pollutant thresholds and data basis.
#guard pollutantExceeds 100 100 == false
#guard pollutantExceeds 100 101 == true
#guard basisIndicated .estimation == true
#guard methodReported .measurement == true
#guard methodReported .calculation == true
#guard methodReported .estimation == false

-- Art. 5: five-year records.
#guard recordsYears == 5
#guard recordsUntil 2026 == 2031

-- Arts. 3, 4, 7 and 10: register content, retention, reporting and access.
#guard included .releases == true
#guard included .diffuseReleases == true
#guard keptYears == 10
#guard keptUntil 2026 == 2036
#guard reportMonths == 11
#guard incorporationMonths == 1
#guard freeAccess 0 == true

-- Arts. 11, 12 and 18a: confidentiality, participation and delegation.
#guard confidentialityIndicated true == true
#guard confidentialityIndicated false == false
#guard publicComments 30 == true
#guard objectionMonths false == 2
#guard objectionMonths true == 4
#guard tacitlyExtended false == true
#guard tacitlyExtended true == false

-- Arts. 19 to 22: committee, penalties, amendments and entry into force.
#guard committeeMonths == 3
#guard validPenalty ⟨true, true, true⟩ == true
#guard validPenalty ⟨false, true, true⟩ == false
#guard isAmended "91/689/EEC" == true
#guard isAmended "96/61/EC" == false
#guard (entryIntoForceDate ⟨2006, 2, 4⟩).toDays == (⟨2006, 2, 4⟩ : Date).toDays + 20

end EuLaw.Environment.PRTR
