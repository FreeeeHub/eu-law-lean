import EuLawLean.Trade.GATTConcessions

/-! Tests for Regulation (EC) No 1095/96 on the implementation of Schedule CXL concessions. -/

namespace EuLaw.Trade.GATTConcessions

open EuLaw.Time

-- Art. 1: dates and procedures.
#guard measuresFrom == ⟨1996, 1, 1⟩
#guard customsTerritoryAsAt == ⟨1995, 1, 1⟩
#guard publication == ⟨1996, 6, 20⟩
#guard committeeProcedure true == true
#guard cerealsCommitteeArticle == 23
#guard potatoesCommitteeArticle == 33
#guard afterAmendment true == true
#guard inAgriculture "cereals" == true

-- Art. 2: entry into force.
#guard entryOn publication == publication

end EuLaw.Trade.GATTConcessions
