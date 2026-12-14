import EuLawLean.Trade.IsraelProtocol1978

/-! Tests for Regulation (EEC) No 2217/78 on the EEC-Israel Additional Protocol and Financial
    Protocol. -/

namespace EuLaw.Trade.IsraelProtocol1978

open EuLaw.Time

-- Art. 1: the approved instruments.
#guard instruments.length == 2
#guard instruments.contains .financialProtocol == true
#guard textsAnnexed == true

-- Art. 2: notifications.
#guard notificationArticles.length == 2
#guard notificationArticles.contains 16 == true
#guard notificationArticles.contains 13 == true
#guard mayNotify true == true
#guard mayNotify false == false
#guard datesPublished true == true

-- Art. 3: entry into force.
#guard regulationEntry ⟨1978, 9, 27⟩ == ⟨1978, 9, 28⟩
#guard needsTransposition "France" == false

end EuLaw.Trade.IsraelProtocol1978
