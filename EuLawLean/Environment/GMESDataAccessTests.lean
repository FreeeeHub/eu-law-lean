import EuLawLean.Environment.GMESDataAccess

/-! Tests for Delegated Regulation (EU) No 1159/2013 on GMES data access. -/

namespace EuLaw.Environment.GMESDataAccess

open EuLaw.Time

-- Arts. 3 to 6: open dissemination.
#guard accessGranted false == true
#guard accessGranted true == false
#guard freeAccess 100 == true
#guard atLeastOneFormat 0 == false
#guard atLeastOneFormat 1 == true
#guard viaPlatform "x" == true

-- Arts. 7 to 9: conditions of use.
#guard uses.length == 5
#guard uses.contains .combination == true
#guard useLawful true == true
#guard sourceStated true == true
#guard noEndorsement false == true
#guard noEndorsement true == false
#guard warranty "quality" == false

-- Arts. 10 to 16: restrictions.
#guard registerRequired true == true
#guard conflictLimits true == true
#guard mayRestrictForSecurity true == true
#guard dataSensitivityCriteria.length == 4
#guard serviceSensitivityCriteria.length == 4
#guard reassessment true == true
#guard disseminationPrevails ⟨3, 3⟩ == true
#guard disseminationPrevails ⟨4, 3⟩ == false

-- Arts. 17 to 19: capacity, registration and entry into force.
#guard reservationNeeded 11 10 == true
#guard reservationNeeded 10 10 == false
#guard registrationFree 10 == true
#guard alreadyRegistered true == true

end EuLaw.Environment.GMESDataAccess
