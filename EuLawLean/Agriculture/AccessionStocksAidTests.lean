import EuLawLean.Agriculture.AccessionStocksAid

/-! Tests for Regulation (EC) No 3095/94 on aid on stocks held at accession. -/

namespace EuLaw.Agriculture.AccessionStocksAid

open EuLaw.Time

-- Arts. 1 to 3: aid limits.
#guard aidWithin 10 10 == true
#guard aidWithin 11 10 == false
#guard processedMaximum 5 2 == 10
#guard freeCirculationAid true == true
#guard duplication true true == true
#guard duplication true false == false
#guard mayGrant true == false
#guard mayGrant false == true

-- Art. 4: inventory and notification.
#guard mayInventory true == true
#guard qualityComparable true == true
#guard notifiedBy ⟨1995, 3, 31⟩ == true
#guard notifiedBy ⟨1995, 4, 1⟩ == false

-- Art. 5: approval of national measures.
#guard observationMonths == 1
#guard mayImplement false false false == false
#guard mayImplement false true true == false
#guard mayImplement false false true == true
#guard mayImplement true false false == true

-- Art. 6: entry into force.
#guard entryDate ⟨1995, 1, 1⟩ == ⟨1995, 1, 1⟩

end EuLaw.Agriculture.AccessionStocksAid
