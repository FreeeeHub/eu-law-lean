import EuLawLean.Customs.FrontierControls

/-! Tests for Regulation (EEC) No 1262/84 on the Harmonization of Frontier Controls of Goods. -/

namespace EuLaw.Customs.FrontierControls

-- Art. 1: application to external frontiers only.
#guard appliesTo .external == true
#guard appliesTo .internal == false
#guard applicationArticle == 15
#guard textAttached == true

-- Art. 2: ratification and direct applicability.
#guard mayDeposit true == true
#guard mayDeposit false == false
#guard ratificationArticle == 16
#guard needsTransposition "France" == false
#guard directlyApplicable "France" == true

end EuLaw.Customs.FrontierControls
