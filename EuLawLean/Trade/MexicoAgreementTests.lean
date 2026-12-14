import EuLawLean.Trade.MexicoAgreement

/-! Tests for Regulation (EEC) No 2411/75 on the EEC-Mexico Agreement. -/

namespace EuLaw.Trade.MexicoAgreement

open EuLaw.Time

-- Art. 1: conclusion and annexed text.
#guard agreementConcluded == true
#guard textAnnexed == true

-- Art. 2: notification under Art. 12.
#guard notificationArticle == 12
#guard mayNotify true == true
#guard mayNotify false == false

-- Art. 3: Joint Committee under Art. 6 and representation.
#guard jointCommitteeArticle == 6
#guard representationValid ⟨true, 1⟩ == true
#guard representationValid ⟨true, 0⟩ == false
#guard representationValid ⟨false, 5⟩ == false

-- Art. 4: entry into force and direct applicability.
#guard entryIntoForceDays == 3
#guard entryIntoForce [] ⟨2026, 1, 5⟩ == (⟨2026, 1, 8⟩ : Date).toDays
#guard needsTransposition "France" == false
#guard directlyApplicable "France" == true

end EuLaw.Trade.MexicoAgreement
