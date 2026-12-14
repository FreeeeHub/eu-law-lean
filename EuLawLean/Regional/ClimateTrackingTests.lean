import EuLawLean.Regional.ClimateTracking

/-! Tests for Implementing Regulation (EU) No 215/2014 on climate tracking and the performance
    framework. -/

namespace EuLaw.Regional.ClimateTracking

open EuLaw.Time

-- Arts. 1 to 3: coefficients and totals.
#guard trackedNumerator 0 500 == 0
#guard trackedNumerator 10000 7 == 70000
#guard trackedNumerator 4000 5 == 20000
#guard trackedTotal [] == 0
#guard trackedTotal [(4000, 10)] == 40000
#guard trackedTotal [(0, 10), (4000, 10)] == 40000

-- Arts. 5 and 6: milestones and targets.
#guard moreThanHalf 5001 10000 == true
#guard moreThanHalf 5000 10000 == false
#guard reached 85 100 == true
#guard reached 84 100 == false
#guard milestoneEnd == ⟨2018, 12, 31⟩
#guard targetEnd == ⟨2023, 12, 31⟩
#guard allButOneReached 3 2 == true
#guard allButOneReached 3 1 == false
#guard exceptionApplies 2 == false
#guard exceptionApplies 3 == true

-- Arts. 4, 7 and 8.
#guard methodologyRecorded true == true
#guard verifiable false == false
#guard byFund true == true
#guard nomenclatureTables.length == 8

-- Art. 9.
#guard (entryDate ⟨2014, 3, 8⟩).toDays == (⟨2014, 3, 8⟩ : Date).toDays + 1

end EuLaw.Regional.ClimateTracking
