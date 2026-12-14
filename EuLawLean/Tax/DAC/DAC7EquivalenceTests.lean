import EuLawLean.Tax.DAC.DAC7Equivalence

/-! Tests for Implementing Regulation (EU) 2023/823 on DAC7 equivalence. -/

namespace EuLaw.Tax.DAC.DAC7Equivalence

open EuLaw.Time

-- Arts. 2 to 7: the six criteria.
#guard elements.length == 6
#guard elements.contains .dueDiligence == true
#guard assessed [true, true, true, true, true, true] == true
#guard assessed [true, true, true, true, true, false] == false
#guard operatorCovered true == true
#guard missingActivities 2 3 == 1
#guard dueDiligenceCompared "x" == true
#guard implementationSection.length == 4

-- Art. 8: determination.
#guard equivalent [true, true, true, true, true, true] == true
#guard equivalent [true, true, true, true, true, false] == false

end EuLaw.Tax.DAC.DAC7Equivalence
