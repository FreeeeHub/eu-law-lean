import EuLawLean.Trade.PakistanCooperationAgreement

/-! Tests for Regulation (EEC) No 1196/86 on the EEC-Pakistan cooperation Agreement. -/

namespace EuLaw.Trade.PakistanCooperationAgreement

open EuLaw.Time

-- Art. 1: approval and attached text.
#guard agreementApproved == true
#guard textAttached == true

-- Art. 2: notification under Art. 10 and publication of the date.
#guard notificationArticle == 10
#guard mayNotify true == true
#guard mayNotify false == false
#guard datePublished true == true

-- Art. 3: Joint Commission under Art. 8 and representation.
#guard jointCommissionArticle == 8
#guard representationValid ⟨true, 1⟩ == true
#guard representationValid ⟨true, 0⟩ == false
#guard representationValid ⟨false, 5⟩ == false

-- Art. 4: entry into force on the day following publication.
#guard regulationEntry ⟨1986, 4, 25⟩ == ⟨1986, 4, 26⟩
#guard needsTransposition "France" == false
#guard directlyApplicable "France" == true

end EuLaw.Trade.PakistanCooperationAgreement
