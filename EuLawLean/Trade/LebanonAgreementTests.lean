import EuLawLean.Trade.LebanonAgreement

/-! Tests for Regulation (EEC) No 152/74 on the EEC-Lebanon Agreement. -/

namespace EuLaw.Trade.LebanonAgreement

open EuLaw.Time

-- Art. 1: the concluded texts.
#guard textsConcluded.length == 3
#guard textsConcluded.contains .agreement == true
#guard textsConcluded.contains .finalActDeclarations == true
#guard textsAnnexed == true

-- Art. 2: the notification.
#guard mayNotify true == true
#guard mayNotify false == false
#guard notificationArticle == 21

-- Art. 3: the Joint Committee and the representation.
#guard jointCommitteeArticle == 14
#guard representationValid ⟨true, 1⟩ == true
#guard representationValid ⟨true, 0⟩ == false
#guard representationValid ⟨false, 5⟩ == false

-- Art. 4: entry into force and direct applicability.
#guard entryIntoForceDays == 3
#guard entryIntoForce [] ⟨2026, 1, 5⟩ == (⟨2026, 1, 8⟩ : Date).toDays
#guard needsTransposition "France" == false
#guard directlyApplicable "France" == true

end EuLaw.Trade.LebanonAgreement
