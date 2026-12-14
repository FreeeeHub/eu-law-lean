import EuLawLean.Trade.SeychellesFisheries

/-! Tests for Regulation (EEC) No 1554/85 on fishing off Seychelles. -/

namespace EuLaw.Trade.SeychellesFisheries

open EuLaw.Time

-- Art. 1: approval.
#guard agreementApproved == true
#guard textAttached == true

-- Art. 2: notification under Art. 14.
#guard notificationArticle == 14
#guard mayNotify true == true
#guard mayNotify false == false
#guard datePublished true == true

-- Art. 3: entry into force.
#guard entryIntoForceDays == 3
#guard entryIntoForce [] ⟨2026, 1, 5⟩ == (⟨2026, 1, 8⟩ : Date).toDays
#guard needsTransposition "France" == false

end EuLaw.Trade.SeychellesFisheries
