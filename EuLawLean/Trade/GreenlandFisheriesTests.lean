import EuLawLean.Trade.GreenlandFisheries

/-! Tests for Regulation (EEC) No 223/85 on the fisheries Agreement with Greenland. -/

namespace EuLaw.Trade.GreenlandFisheries

open EuLaw.Time

-- Arts. 1 and 2: approval.
#guard agreementApproved == true
#guard textAttached == true
#guard protocolsApproved true == true
#guard protocolsApproved false == false
#guard treatyArticle == 43

-- Art. 3: notification under Art. 13.
#guard notificationArticle == 13
#guard mayNotify true == true
#guard mayNotify false == false

-- Art. 4: entry into force tied to the Greenland Treaty.
#guard inForce true == true
#guard inForce false == false

end EuLaw.Trade.GreenlandFisheries
