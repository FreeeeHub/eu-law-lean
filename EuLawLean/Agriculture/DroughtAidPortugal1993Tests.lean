import EuLawLean.Agriculture.DroughtAidPortugal1993

/-! Tests for Regulation (EC) No 787/94 on drought aid to farmers in Portugal (1992/93). -/

namespace EuLaw.Agriculture.DroughtAidPortugal1993

open EuLaw.Time

-- Arts. 1 and 3: cereals.
#guard belowThreshold 999 wheatThreshold == true
#guard belowThreshold 1000 wheatThreshold == false
#guard noProductionAid == 215
#guard otherAid == 170
#guard afterDeduction 170 0 == 170
#guard afterDeduction 170 100 == 70
#guard afterDeduction 170 170 == 0
#guard afterDeduction 170 300 == 0

-- Arts. 5 to 8: livestock.
#guard keepingUntil == ⟨1993, 12, 31⟩
#guard dairyEligible 120000 == true
#guard dairyEligible 120001 == false
#guard dairyCowsMax == 17

-- Art. 9: amounts and proration.
#guard particularlyCow == 1450
#guard severelyCow == 600
#guard dairyCowAid == 750
#guard prorated 1450 0 120 == 0
#guard prorated 1450 120 120 == 1450
#guard prorated 1450 60 120 == 725

-- Arts. 11 to 14.
#guard horseAid == 110
#guard conversionDate == ⟨1993, 7, 1⟩
#guard penalty true == true

end EuLaw.Agriculture.DroughtAidPortugal1993
