import EuLawLean.Trade.CentralAmericaAgreement

/-! Tests for Regulation (EEC) No 2009/86 on the EEC-Central America Cooperation Agreement. -/

namespace EuLaw.Trade.CentralAmericaAgreement

open EuLaw.Time

-- Art. 1: the partner countries and the approval.
#guard partnerCountries.length == 6
#guard partnerCountries.contains "Panama" == true
#guard partnerCountries.contains "Costa Rica" == true
#guard agreementApproved == true
#guard textAttached == true

-- Art. 2: notification under Art. 11 and publication of the date.
#guard notificationArticle == 11
#guard mayNotify true == true
#guard mayNotify false == false
#guard datePublished true == true

-- Art. 3: Joint Cooperation Committee under Art. 7 and representation.
#guard jointCommitteeArticle == 7
#guard representationValid ⟨true, 1⟩ == true
#guard representationValid ⟨true, 0⟩ == false
#guard representationValid ⟨false, 5⟩ == false

-- Art. 4: entry into force and direct applicability.
#guard entryIntoForceDays == 3
#guard entryIntoForce [] ⟨2026, 1, 5⟩ == (⟨2026, 1, 8⟩ : Date).toDays
#guard needsTransposition "France" == false
#guard directlyApplicable "France" == true

end EuLaw.Trade.CentralAmericaAgreement
