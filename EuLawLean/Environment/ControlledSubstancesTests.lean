import EuLawLean.Environment.ControlledSubstances

/-! Tests for Commission Regulation (EU) No 537/2011 on the allocation of controlled
substances for laboratory uses. -/

namespace EuLaw.Environment.ControlledSubstances

open EuLaw.Time

-- Quantities.
#guard totalCapTonnes == 110
#guard kgPerTonne == 1000
#guard existingQuantityMilliKg + newUndertakingsQuantityMilliKg == 110000000
#guard existingCap 100 == 130
#guard existingCap 0 == 0

-- Art. 1: eligibility.
#guard isNewUndertaking true == false
#guard isNewUndertaking false == true

-- Annex: pro rata shares in basis points.
#guard proRataShare 0 == 0
#guard proRataShare 1 == 10000
#guard proRataShare 2 == 5000
#guard proRataShare 4 == 2500
#guard proRataShare 101 == 99

-- Annex, point 4: stop below one ODP tonne.
#guard stillAllocating 1000000 == true
#guard stillAllocating 999999 == false

-- Art. 2: application from 1 January 2011, before publication.
#guard applicationDate == (⟨2011, 1, 1⟩ : Date)
#guard published == (⟨2011, 6, 2⟩ : Date)

end EuLaw.Environment.ControlledSubstances
