import EuLawLean.Tax.AlcoholDenaturing

/-! Tests for Regulation (EC) No 3199/93 on alcohol denaturing. -/

namespace EuLaw.Tax.AlcoholDenaturing

open EuLaw.Time

-- Art. 1: the denaturants of the Annex.
#guard denaturants.length == 16
#guard denaturants.contains "Acetone" == true
#guard authorised "Methanol" == true
#guard authorised "Water" == false
#guard casNumbers.length == 16
#guard casNumbers[9]? == some "67-56-1"
#guard dyeMayBeAdded == true

-- Common procedure.
#guard commonProcedureStates.length == 25
#guard followsCommon "Germany" == true
#guard followsCommon "Sweden" == false

end EuLaw.Tax.AlcoholDenaturing
