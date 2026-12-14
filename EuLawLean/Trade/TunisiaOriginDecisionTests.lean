import EuLawLean.Trade.TunisiaOriginDecision

/-! Tests for Regulation (EEC) No 561/79 on the EEC-Tunisia Cooperation Council Decision. -/

namespace EuLaw.Trade.TunisiaOriginDecision

open EuLaw.Time

-- Art. 1: application of the Decision.
#guard decisionNumber == "3/78"
#guard applies true == true
#guard applies false == false

-- Art. 2: dates.
#guard applicationDate == ⟨1979, 1, 1⟩
#guard publication == ⟨1979, 3, 31⟩
#guard applicationDate.toDays < publication.toDays

end EuLaw.Trade.TunisiaOriginDecision
