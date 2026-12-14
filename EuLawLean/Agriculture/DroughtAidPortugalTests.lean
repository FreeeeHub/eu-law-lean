import EuLawLean.Agriculture.DroughtAidPortugal

/-! Tests for Regulation (EEC) No 3311/92 on drought aid to farmers in Portugal. -/

namespace EuLaw.Agriculture.DroughtAidPortugal

open EuLaw.Time

-- Arts. 1 and 3: yields and aid per hectare.
#guard belowThreshold 999 wheatThreshold == true
#guard belowThreshold 1000 wheatThreshold == false
#guard belowThreshold 649 ryeThreshold == true
#guard aidPerHectare "common wheat" == 215
#guard aidPerHectare "rye" == 120
#guard proportionalWithin 215 500 1000 == true

-- Arts. 5 to 8: livestock.
#guard keepingUntil == ⟨1992, 12, 31⟩
#guard dairyEligible 60000 == true
#guard dairyEligible 60001 == false
#guard cowCounts 17 == true
#guard cowCounts 18 == false

-- Art. 9: the amounts and the 32 % reduction.
#guard particularlyCow == 1450
#guard verySeverelyCow == 1100
#guard severelyWithin 748 == true
#guard severelyWithin 749 == false
#guard dairyCowAid == 750

-- Arts. 11 to 14.
#guard horseAid == 110
#guard horseEligible 13 == true
#guard horseEligible 12 == false
#guard conversionDate == ⟨1992, 7, 1⟩
#guard penaltyForFalseInformation true == true

end EuLaw.Agriculture.DroughtAidPortugal
