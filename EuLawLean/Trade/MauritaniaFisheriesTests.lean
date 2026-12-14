import EuLawLean.Trade.MauritaniaFisheries

/-! Tests for Regulation (EEC) No 4143/87 on fishing off Mauritania. -/

namespace EuLaw.Trade.MauritaniaFisheries

open EuLaw.Time

-- Art. 1: approval.
#guard agreementApproved == true
#guard textAnnexed == true

-- Art. 2: Canary Islands vessels.
#guard canaryVesselCovered true true true == true
#guard canaryVesselCovered true false true == false
#guard canaryVesselCovered false true true == false
#guard conservationApplies true == true

-- Art. 3: signature.
#guard maySign true == true
#guard maySign false == false

-- Art. 4: entry into force.
#guard entryIntoForceDays == 3
#guard entryIntoForce [] ⟨2026, 1, 5⟩ == (⟨2026, 1, 8⟩ : Date).toDays
#guard needsTransposition "France" == false

end EuLaw.Trade.MauritaniaFisheries
