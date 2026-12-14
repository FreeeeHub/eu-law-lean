import EuLawLean.Trade.GambiaFisheries

/-! Tests for Regulation (EEC) No 1580/87 on the EEC-Gambia fisheries Agreement. -/

namespace EuLaw.Trade.GambiaFisheries

open EuLaw.Time

-- Art. 1: approval and annexed text.
#guard agreementApproved == true
#guard textAnnexed == true

-- Art. 2: Canary Islands vessels.
#guard canaryVesselCovered true true true == true
#guard canaryVesselCovered true false true == false
#guard canaryVesselCovered false true true == false
#guard canaryVesselCovered true true false == false
#guard conservationApplies true == true
#guard conservationApplies false == false

-- Art. 3: notification under Art. 17.
#guard notificationArticle == 17
#guard mayNotify true == true
#guard mayNotify false == false

-- Art. 4: entry into force.
#guard entryIntoForceDays == 3
#guard entryIntoForce [] ⟨2026, 1, 5⟩ == (⟨2026, 1, 8⟩ : Date).toDays
#guard needsTransposition "France" == false

end EuLaw.Trade.GambiaFisheries
