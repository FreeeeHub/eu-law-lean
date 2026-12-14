import EuLawLean.Regional.EuroBudgetManagement

/-! Tests for Regulation (EC) No 643/2000 on the use of the euro for the Structural Funds. -/

namespace EuLaw.Regional.EuroBudgetManagement

open EuLaw.Time

-- Art. 1: submission in euro.
#guard submittedInEuro true == true
#guard submittedInEuro false == false
#guard amountsConsistent 100 100 == true
#guard amountsConsistent 100 99 == false

-- Art. 2: conversion reference day and continuation.
#guard precedingMonth 3 == 2
#guard lastButOneWorkingDay 22 == 21
#guard continuesAfterAdoption true == true
#guard continuesAfterAdoption false == false

-- Art. 3: repeal.
#guard repealedRegulation == "1866/90"
#guard transitionalRulesPreserved == true

-- Art. 4: entry into force.
#guard entryIntoForceDays == 3
#guard entryIntoForce [] ⟨2026, 1, 5⟩ == (⟨2026, 1, 8⟩ : Date).toDays

end EuLaw.Regional.EuroBudgetManagement
