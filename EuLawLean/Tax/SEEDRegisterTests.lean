import EuLawLean.Tax.SEEDRegister

/-! Tests for Implementing Regulation (EU) No 612/2013 on the excise registers. -/

namespace EuLaw.Tax.SEEDRegister

open EuLaw.Time

-- Art. 2: modifications.
#guard modifications.length == 3
#guard modifications.contains .update == true

-- Arts. 4 to 6: maintenance and consultation.
#guard operationsPerDay == 2
#guard enoughOperations 3 == true
#guard enoughOperations 1 == false
#guard verified true == true
#guard extractRecord true == true

-- Art. 7: statistics.
#guard statisticalItems.length == 3

-- Arts. 8 to 10: deadlines, availability and excuses.
#guard processingHours == 2
#guard inTime 2 == true
#guard inTime 3 == false
#guard available 365 == true
#guard excuses.length == 2
#guard excused .networkProblem == true

end EuLaw.Tax.SEEDRegister
