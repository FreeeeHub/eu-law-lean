import EuLawLean.CivilJustice.DecentralisedITSystemEvidence

/-! Tests for Commission Implementing Regulation (EU) 2022/422. -/

namespace EuLaw.CivilJustice.DecentralisedITSystemEvidence

open EuLaw.Time

-- Annex, point 5: six security measures.
#guard securityMeasures.length == 6
#guard securityMeasures.contains .authentication == true

-- Annex, point 6: availability and notice.
#guard minAvailabilityPct == 98
#guard available 98 == true
#guard available 97 == false
#guard maintenanceNotice 4 == 5
#guard maintenanceNotice 12 == 10
#guard maintenanceNotice 144 == 30

-- Art. 2: entry into force.
#guard published == (⟨2022, 3, 15⟩ : Date)
#guard entryIntoForce == (⟨2022, 4, 4⟩ : Date)

end EuLaw.CivilJustice.DecentralisedITSystemEvidence
