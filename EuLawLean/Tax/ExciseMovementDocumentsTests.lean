import EuLawLean.Tax.ExciseMovementDocuments

/-! Tests for Delegated Regulation (EU) 2022/1636 on excise movement documents. -/

namespace EuLaw.Tax.ExciseMovementDocuments

open EuLaw.Time

-- Art. 1: the tobacco loss threshold.
#guard tobaccoLossThresholdBp == 0
#guard lossAllowed 0 == true
#guard lossAllowed 1 == false

-- Arts. 2 to 8: message tables.
#guard tables "electronic administrative document" == [1]
#guard tables "change of destination" == [3, 4]
#guard tables "end of movement" == [6]
#guard tables "export under suspension" == [7, 8]
#guard tables "unknown" == []
#guard usedTables.length == 8
#guard tableValid "electronic administrative document" 1 == true
#guard tableValid "electronic administrative document" 6 == false

-- Art. 9: fallback documents.
#guard fallbackTitles.length == 3
#guard fallbackColumns.length == 2

-- Arts. 10 and 11: repeal and application.
#guard repealedRegulations.length == 2
#guard repealEffective == ⟨2023, 2, 13⟩
#guard oldRegimeEnd == ⟨2023, 12, 31⟩
#guard applicationDate == repealEffective

end EuLaw.Tax.ExciseMovementDocuments
