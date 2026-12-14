import EuLawLean.Trade.IsraelAgreement

/-! Tests for Regulation (EEC) No 1274/75 on the EEC-Israel Agreement. -/

namespace EuLaw.Trade.IsraelAgreement

open EuLaw.Time

-- Art. 1: the concluded texts.
#guard textsConcluded.length == 3
#guard textsConcluded.contains .agreement == true
#guard textsAnnexed == true

-- Art. 2: the derogation and the product list.
#guard derogationProducts.length == 5
#guard tariffCutDateDecided true true == true
#guard tariffCutDateDecided true false == false
#guard tariffCutDateDecided false true == false
#guard derogationArticle == 30

-- Art. 3: the notification.
#guard notificationArticle == 30
#guard mayNotify true == true
#guard mayNotify false == false

-- Art. 4: the Joint Committee and the representation.
#guard jointCommitteeArticle == 19
#guard representationValid ⟨true, 1⟩ == true
#guard representationValid ⟨true, 0⟩ == false
#guard representationValid ⟨false, 3⟩ == false

-- Art. 5: entry into force on the day following publication.
#guard regulationEntry ⟨1975, 5, 28⟩ == ⟨1975, 5, 29⟩
#guard needsTransposition "France" == false
#guard directlyApplicable "France" == true

end EuLaw.Trade.IsraelAgreement
