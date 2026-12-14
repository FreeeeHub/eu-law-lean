import EuLawLean.CivilJustice.DecentralisedITSystem

/-! Tests for Commission Implementing Regulation (EU) 2022/423, consolidated 25 June 2024. -/

namespace EuLaw.CivilJustice.DecentralisedITSystem

open EuLaw.Time

-- Annex, point 5: six security measures.
#guard securityMeasures.length == 6
#guard securityMeasures.contains .nonRepudiation == true
#guard securityMeasures.contains .dataProtection == true

-- Annex, point 6: availability and maintenance notice.
#guard minAvailabilityPct == 98
#guard available 98 == true
#guard available 99 == true
#guard available 97 == false
#guard maintenanceNotice 4 == 5
#guard maintenanceNotice 12 == 10
#guard maintenanceNotice 144 == 30

-- Art. 2: entry into force.
#guard published == (⟨2022, 3, 15⟩ : Date)
#guard entryIntoForce == (⟨2022, 4, 4⟩ : Date)

end EuLaw.CivilJustice.DecentralisedITSystem
