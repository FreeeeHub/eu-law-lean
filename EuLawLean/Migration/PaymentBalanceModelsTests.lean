import EuLawLean.Migration.PaymentBalanceModels

/-! Tests for Commission Implementing Regulation (EU) 2015/377. -/

namespace EuLaw.Migration.PaymentBalanceModels

open EuLaw.Time

-- Art. 1: the four Annexes.
#guard annexes.length == 4
#guard complete ⟨true, true, true, true⟩ == true
#guard complete ⟨true, true, false, true⟩ == false
#guard complete ⟨false, true, true, true⟩ == false

-- Art. 2: entry into force.
#guard published == (⟨2015, 3, 7⟩ : Date)
#guard entryIntoForce == (⟨2015, 3, 8⟩ : Date)

end EuLaw.Migration.PaymentBalanceModels
