import EuLawLean.Trade.BangladeshAgreement

/-! Tests for Regulation (EEC) No 2785/76 on the EEC-Bangladesh Commercial Cooperation
    Agreement. -/

namespace EuLaw.Trade.BangladeshAgreement

open EuLaw.Time

-- Art. 1: conclusion and annexed text.
#guard agreementConcluded == true
#guard textAnnexed == true

-- Art. 2: notification under Art. 15 and publication of the date.
#guard notificationArticle == 15
#guard mayNotify true == true
#guard mayNotify false == false
#guard agreementDatePublished true == true

-- Art. 3: Joint Commission under Art. 8 and representation.
#guard jointCommissionArticle == 8
#guard representationValid ⟨true, 1⟩ == true
#guard representationValid ⟨true, 0⟩ == false
#guard representationValid ⟨false, 5⟩ == false

-- Art. 4: entry into force and direct applicability.
#guard entryIntoForceDays == 3
#guard entryIntoForce [] ⟨2026, 1, 5⟩ == (⟨2026, 1, 8⟩ : Date).toDays
#guard needsTransposition "France" == false
#guard directlyApplicable "France" == true

end EuLaw.Trade.BangladeshAgreement
