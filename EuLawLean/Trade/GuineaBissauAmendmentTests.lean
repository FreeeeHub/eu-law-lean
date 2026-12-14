import EuLawLean.Trade.GuineaBissauAmendment

/-! Tests for Regulation (EEC) No 707/83 amending the EEC-Guinea Bissau fisheries Agreement. -/

namespace EuLaw.Trade.GuineaBissauAmendment

open EuLaw.Time

-- Arts. 1 to 3: the Regulation.
#guard agreementApproved == true
#guard textAttached == true
#guard notificationArticle == 2
#guard mayNotify true == true
#guard mayNotify false == false
#guard entryIntoForce [] ⟨2026, 1, 5⟩ == (⟨2026, 1, 8⟩ : Date).toDays
#guard needsTransposition "France" == false
#guard directlyApplicable "France" == true

-- Protocol figures.
#guard protocolYears == 3
#guard protocolLimits.bottomTrawlerGRT == 7500
#guard bottomTrawlerAverage == 3500
#guard tunaGRT protocolLimits == 25750
#guard yearlyCompensation * 3 == totalCompensation
#guard instalmentAmount == 1425000

end EuLaw.Trade.GuineaBissauAmendment
