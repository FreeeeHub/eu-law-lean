import EuLawLean.Trade.CapeVerdeFisheries

/-! Tests for Regulation (EEC) No 2321/90 on the EEC-Cape Verde fisheries Agreement. -/

namespace EuLaw.Trade.CapeVerdeFisheries

open EuLaw.Time

-- Art. 1: approval and attached text.
#guard agreementApproved == true
#guard textAttached == true

-- Art. 2: Canary Islands vessels.
#guard canaryVesselCovered true true true == true
#guard canaryVesselCovered true false true == false
#guard canaryVesselCovered false true true == false
#guard canaryVesselCovered true true false == false
#guard conservationApplies true == true

-- Art. 3: notification under Art. 14.
#guard notificationArticle == 14
#guard mayNotify true == true
#guard mayNotify false == false
#guard datePublished true == true

-- Art. 4: entry into force.
#guard entryIntoForceDays == 3
#guard entryIntoForce [] ⟨2026, 1, 5⟩ == (⟨2026, 1, 8⟩ : Date).toDays
#guard needsTransposition "France" == false

end EuLaw.Trade.CapeVerdeFisheries
