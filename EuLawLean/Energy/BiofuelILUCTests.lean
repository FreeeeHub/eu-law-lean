import EuLawLean.Energy.BiofuelILUC

/-! Tests for Delegated Regulation (EU) 2019/807 on ILUC risk of biofuels. -/

namespace EuLaw.Energy.BiofuelILUC

open EuLaw.Time

-- Art. 2: definitions.
#guard isOilCrop false false == true
#guard isOilCrop true false == false
#guard isUnused 5 == true
#guard isUnused 4 == false

-- Art. 3: thresholds, cumulation and productivity factors.
#guard expansionAbove 101 == true
#guard expansionAbove 100 == false
#guard areaAbove 100001 == true
#guard areaAbove 100000 == false
#guard highCarbonAbove 1001 == true
#guard highCarbonAbove 1000 == false
#guard highILUCRisk true true true == true
#guard highILUCRisk true true false == false
#guard productivityFactor "palm oil" == 25
#guard productivityFactor "wheat" == 10

-- Arts. 4 to 6: certification.
#guard certifiable true true true == true
#guard certifiable true false true == false
#guard additionality 1 == true
#guard additionality 0 == false
#guard audited true == true

-- Arts. 7 and 8: review and entry into force.
#guard reviewOnTime ⟨2021, 6, 30⟩ == true
#guard reviewOnTime ⟨2021, 7, 1⟩ == false

end EuLaw.Energy.BiofuelILUC
