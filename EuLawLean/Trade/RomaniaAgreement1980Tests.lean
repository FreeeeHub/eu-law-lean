import EuLawLean.Trade.RomaniaAgreement1980

/-! Tests for Regulation (EEC) No 3338/80 on the Agreements with Romania. -/

namespace EuLaw.Trade.RomaniaAgreement1980

open EuLaw.Time

-- Art. 1: the approved Agreements.
#guard approvedAgreements.length == 2
#guard approvedAgreements.contains .jointCommittee == true
#guard textsAnnexed == true

-- Art. 2: notifications.
#guard notificationArticles.contains 5 == true
#guard notificationArticles.contains 13 == true
#guard mayNotify true == true
#guard mayNotify false == false

-- Art. 3: the Joint Committee.
#guard representationValid ⟨true, 1⟩ == true
#guard representationValid ⟨true, 0⟩ == false
#guard representationValid ⟨false, 3⟩ == false

-- Art. 4: entry into force.
#guard entryIntoForce [] ⟨2026, 1, 5⟩ == (⟨2026, 1, 8⟩ : Date).toDays
#guard needsTransposition "France" == false

end EuLaw.Trade.RomaniaAgreement1980
