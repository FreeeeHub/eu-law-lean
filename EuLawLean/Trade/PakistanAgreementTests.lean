import EuLawLean.Trade.PakistanAgreement

/-! Tests for Regulation (EEC) No 1503/76 on the EEC-Pakistan Commercial Cooperation
    Agreement. -/

namespace EuLaw.Trade.PakistanAgreement

open EuLaw.Time

-- Art. 1: conclusion and annexed text.
#guard agreementConcluded == true
#guard textAnnexed == true

-- Art. 2: notification under Art. 15.
#guard notificationArticle == 15
#guard mayNotify true == true
#guard mayNotify false == false

-- Art. 3: Joint Commission under Art. 8 and representation.
#guard jointCommissionArticle == 8
#guard representationValid ⟨true, 1⟩ == true
#guard representationValid ⟨true, 0⟩ == false
#guard representationValid ⟨false, 5⟩ == false

-- Art. 4 and the footnote dates.
#guard entryIntoForceDays == 3
#guard entryIntoForce [] ⟨2026, 1, 5⟩ == (⟨2026, 1, 8⟩ : Date).toDays
#guard exchangeOfInstruments.toDays < agreementEntryIntoForce.toDays
#guard entryIntoForce [] ⟨1976, 6, 28⟩ == agreementEntryIntoForce.toDays
#guard needsTransposition "France" == false
#guard directlyApplicable "France" == true

end EuLaw.Trade.PakistanAgreement
