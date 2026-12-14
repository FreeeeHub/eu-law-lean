import EuLawLean.Regional.CPRDelegatedRules

/-! Tests for Delegated Regulation (EU) No 480/2014 supplementing the Common Provisions
    Regulation. -/

namespace EuLaw.Regional.CPRDelegatedRules

open EuLaw.Time

-- Art. 3: the financial-correction scale.
#guard flatRate 6499 == 500
#guard flatRate 6500 == 0
#guard flatRate 6000 == 500
#guard flatRate 5999 == 1000
#guard flatRate 5000 == 1000
#guard flatRate 4999 == 2500
#guard reduced 2500 5000 == 1250
#guard reduced 2500 0 == 2500

-- Arts. 4 to 19: instruments, thresholds, discounting.
#guard selectedBody true == true
#guard withinThreshold 10 10 == true
#guard withinThreshold 11 10 == false
#guard netRevenue 100 150 == 0
#guard netRevenue 200 150 == 50
#guard cashFlowRelevant true == true

-- Arts. 20 to 23: flat rates and experts.
#guard indirectCosts 1000 0 == 0
#guard indirectCosts 1000 700 == 70
#guard expertQualified true true == true
#guard expertQualified true false == false
#guard qualityReview "criteria" == true

-- Arts. 24 to 31: data, audits, corrections.
#guard recorded 105 105 == true
#guard recorded 104 105 == false
#guard auditTrail true == true
#guard auditsPerYear 2026 == true
#guard sampleMethod true == true
#guard seriousDeficiency true == true
#guard correctionKinds.length == 2

-- Art. 32: entry into force and data deadlines.
#guard dataFirstDate == ⟨2014, 12, 1⟩
#guard dataSecondDate == ⟨2015, 7, 1⟩

end EuLaw.Regional.CPRDelegatedRules
