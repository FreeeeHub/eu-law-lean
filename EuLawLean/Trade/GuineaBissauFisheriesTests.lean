import EuLawLean.Trade.GuineaBissauFisheries

/-! Tests for Regulation (EEC) No 2213/80 on the EEC-Guinea Bissau fisheries Agreement. -/

namespace EuLaw.Trade.GuineaBissauFisheries

open EuLaw.Time

-- Art. 1: the approved instruments.
#guard instruments.length == 3
#guard instruments.contains .agreement == true
#guard instruments.contains .secondExchange == true
#guard instrumentsAnnexed == true

-- Art. 2: notification under Art. 18 and publication of the date.
#guard notificationArticle == 18
#guard mayNotify true == true
#guard mayNotify false == false
#guard datePublished true == true

-- Art. 3: repeal of Decision 80/255/EEC.
#guard isRepealed "80/255/EEC" == true
#guard isRepealed "2015/2446" == false

-- Art. 4: entry into force and direct applicability.
#guard entryIntoForceDays == 3
#guard entryIntoForce [] ⟨2026, 1, 5⟩ == (⟨2026, 1, 8⟩ : Date).toDays
#guard needsTransposition "France" == false
#guard directlyApplicable "France" == true

end EuLaw.Trade.GuineaBissauFisheries
