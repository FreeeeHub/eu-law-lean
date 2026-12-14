import EuLawLean.Agriculture.PDORegistration

/-! Tests for Commission Implementing Regulation (EU) 2015/39. -/

namespace EuLaw.Agriculture.PDORegistration

open EuLaw.Time

-- Art. 1: the registered name.
#guard focaccia.pgi == true
#guard focaccia.productClass == "2.3"
#guard inRegister focaccia [focaccia] == true
#guard inRegister ⟨"Other product", false, "1.1"⟩ [focaccia] == false
#guard mayUseName true == true
#guard mayUseName false == false

-- Recital 2: oppositions.
#guard admissible ⟨true⟩ == true
#guard admissible ⟨false⟩ == false

-- Art. 2: entry into force.
#guard published == (⟨2015, 1, 14⟩ : Date)
#guard entryIntoForce == (⟨2015, 2, 3⟩ : Date)

end EuLaw.Agriculture.PDORegistration
