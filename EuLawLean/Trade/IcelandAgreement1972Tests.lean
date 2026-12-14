import EuLawLean.Trade.IcelandAgreement1972

/-! Tests for Regulation (EEC) No 2842/72 on the EEC-Iceland Agreement. -/

namespace EuLaw.Trade.IcelandAgreement1972

open EuLaw.Time

-- Art. 1: the concluded texts.
#guard textsConcluded.length == 3
#guard textsConcluded.contains .agreement == true
#guard textsAnnexed == true

-- Art. 2: notification under Art. 37.
#guard notificationArticle == 37
#guard mayNotify true == true
#guard mayNotify false == false

-- Art. 3: the Joint Committee of Art. 30.
#guard jointCommitteeArticle == 30
#guard representationValid ⟨true, 1⟩ == true
#guard representationValid ⟨true, 0⟩ == false
#guard representationValid ⟨false, 3⟩ == false

-- Art. 4: entry into force.
#guard entryIntoForceDays == 3
#guard entryIntoForce [] ⟨2026, 1, 5⟩ == (⟨2026, 1, 8⟩ : Date).toDays
#guard needsTransposition "France" == false

end EuLaw.Trade.IcelandAgreement1972
