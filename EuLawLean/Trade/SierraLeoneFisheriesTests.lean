import EuLawLean.Trade.SierraLeoneFisheries

/-! Tests for Regulation (EEC) No 1237/90 on the EEC-Sierra Leone fisheries Agreement. -/

namespace EuLaw.Trade.SierraLeoneFisheries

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
#guard conservationApplies false == false

-- Art. 3: signature.
#guard maySign true == true
#guard maySign false == false

-- Art. 4: entry into force.
#guard entryIntoForceDays == 3
#guard entryIntoForce [] ⟨2026, 1, 5⟩ == (⟨2026, 1, 8⟩ : Date).toDays
#guard needsTransposition "France" == false

end EuLaw.Trade.SierraLeoneFisheries
