import EuLawLean.Trade.AndeanAgreement

/-! Tests for Regulation (EEC) No 1591/84 on the EEC-Cartagena Agreement. -/

namespace EuLaw.Trade.AndeanAgreement

open EuLaw.Time

-- Art. 1: member countries and approval.
#guard memberCountries.length == 5
#guard memberCountries.contains "Venezuela" == true
#guard memberCountries.contains "Bolivia" == true
#guard agreementApproved == true
#guard textAttached == true

-- Art. 2: notification under Art. 10.
#guard notificationArticle == 10
#guard mayNotify true == true
#guard mayNotify false == false
#guard datePublished true == true

-- Art. 3: Joint Cooperation Committee under Art. 5.
#guard jointCommitteeArticle == 5
#guard representationValid ⟨true, 1⟩ == true
#guard representationValid ⟨true, 0⟩ == false
#guard representationValid ⟨false, 3⟩ == false

-- Art. 4: entry into force.
#guard entryIntoForceDays == 3
#guard entryIntoForce [] ⟨2026, 1, 5⟩ == (⟨2026, 1, 8⟩ : Date).toDays
#guard needsTransposition "France" == false

end EuLaw.Trade.AndeanAgreement
