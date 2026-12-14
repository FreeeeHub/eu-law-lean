import EuLawLean.Trade.YemenAgreement

/-! Tests for Regulation (EEC) No 226/85 on the EEC-Yemen Arab Republic Cooperation
    Agreement. -/

namespace EuLaw.Trade.YemenAgreement

open EuLaw.Time

-- Art. 1: approval and attached text.
#guard agreementApproved == true
#guard textAttached == true

-- Art. 2: notification under Art. 7 and publication of the date.
#guard notificationArticle == 7
#guard mayNotify true == true
#guard mayNotify false == false
#guard datePublished true == true

-- Art. 3: Joint Committee under Art. 5 and representation.
#guard jointCommitteeArticle == 5
#guard representationValid ⟨true, 1⟩ == true
#guard representationValid ⟨true, 0⟩ == false
#guard representationValid ⟨false, 5⟩ == false

-- Art. 4: entry into force and direct applicability.
#guard entryIntoForceDays == 3
#guard entryIntoForce [] ⟨2026, 1, 5⟩ == (⟨2026, 1, 8⟩ : Date).toDays
#guard needsTransposition "France" == false
#guard directlyApplicable "France" == true

end EuLaw.Trade.YemenAgreement
