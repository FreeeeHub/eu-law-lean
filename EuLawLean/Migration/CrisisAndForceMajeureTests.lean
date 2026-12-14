import EuLawLean.Migration.CrisisAndForceMajeure

/-! Tests for Regulation (EU) 2024/1359 on crisis and force majeure in migration and
asylum. -/

namespace EuLaw.Migration.CrisisAndForceMajeure

open EuLaw.Time

-- Art. 5: duration.
#guard maxDurationMonths == 12
#guard periodWithinLimit 3 == true
#guard periodWithinLimit 4 == false
#guard durationWithinLimit 12 == true
#guard durationWithinLimit 13 == false
#guard durationWithinLimit 0 == true

-- Art. 15: information.
#guard infoGiven ⟨true, true, true, true⟩ == true
#guard infoGiven ⟨false, true, true, true⟩ == false
#guard infoGiven ⟨true, false, true, true⟩ == false
#guard infoGiven ⟨true, true, false, true⟩ == false
#guard infoGiven ⟨true, true, true, false⟩ == false

-- Art. 20: dates.
#guard published == (⟨2024, 5, 22⟩ : Date)
#guard entryIntoForce == (⟨2024, 6, 11⟩ : Date)
#guard applicationDate == (⟨2026, 6, 12⟩ : Date)

end EuLaw.Migration.CrisisAndForceMajeure
