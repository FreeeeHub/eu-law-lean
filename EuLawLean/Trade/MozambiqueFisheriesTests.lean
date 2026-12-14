import EuLawLean.Trade.MozambiqueFisheries

/-! Tests for Regulation (EEC) No 2143/87 on fisheries relations with Mozambique. -/

namespace EuLaw.Trade.MozambiqueFisheries

open EuLaw.Time

-- Art. 1: approval.
#guard agreementApproved == true
#guard textAttached == true

-- Art. 2: signature.
#guard maySign true == true
#guard maySign false == false

-- Art. 3: entry into force.
#guard entryIntoForceDays == 3
#guard entryIntoForce [] ⟨2026, 1, 5⟩ == (⟨2026, 1, 8⟩ : Date).toDays
#guard needsTransposition "France" == false

end EuLaw.Trade.MozambiqueFisheries
