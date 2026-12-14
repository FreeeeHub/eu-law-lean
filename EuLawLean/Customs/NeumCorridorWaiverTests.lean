import EuLawLean.Customs.NeumCorridorWaiver

/-! Tests for Regulation (EU) No 479/2013 on the Neum corridor waiver. -/

namespace EuLaw.Customs.NeumCorridorWaiver

open EuLaw.Time

-- Arts. 2 and 3: territory and waiver.
#guard corridorIsThirdTerritory == true
#guard isDubrovnik true != isMainland true
#guard waiver true == true
#guard waiver false == false

-- Art. 4: conditions.
#guard valueThresholdEur == 15000
#guard withinThreshold 15000 == true
#guard withinThreshold 15001 == false
#guard documentsOk true true true == true
#guard documentsOk true true false == false
#guard conditionsMet 10000 true true true == true
#guard conditionsMet 15001 true true true == false

-- Arts. 5 to 7: controls and dates.
#guard timeLimitDays == 1
#guard notifiedBy ⟨2014, 3, 1⟩ == true
#guard notifiedBy ⟨2014, 3, 2⟩ == false
#guard reportLate 2 == false
#guard reportLate 3 == true

end EuLaw.Customs.NeumCorridorWaiver
