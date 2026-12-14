import EuLawLean.Transport.RailMarketCOVID

/-! Tests for Regulation (EU) 2020/1429 on rail market measures during COVID-19. -/

namespace EuLaw.Transport.RailMarketCOVID

open EuLaw.Time

-- Arts. 1 and 5: reference period and extension.
#guard referenceStart == ⟨2020, 3, 1⟩
#guard referenceEnd == ⟨2022, 12, 31⟩
#guard extensionValid 6 == true
#guard extensionValid 7 == false
#guard withinLimit ⟨2023, 12, 31⟩ == true
#guard withinLimit ⟨2024, 1, 1⟩ == false
#guard dataDate == ⟨2020, 11, 1⟩

-- Art. 2: charge measures.
#guard conditionsMet true true true == true
#guard conditionsMet true true false == false
#guard reliefs.length == 3
#guard stateAidCompliant true == true
#guard unusedCapacityCharged true == false
#guard compensationDate == ⟨2020, 12, 31⟩

-- Arts. 3, 4, 7 and 8.
#guard amendedWithoutDelay true == true
#guard regulatoryBodyApplies "national" == true
#guard urgentEntry true == true
#guard repealed true == true

end EuLaw.Transport.RailMarketCOVID
