import EuLawLean.Statistics.ConfidentialDataAccess

/-! Tests for Regulation (EU) No 557/2013 on access to confidential data for scientific
    purposes. -/

namespace EuLaw.Statistics.ConfidentialDataAccess

open EuLaw.Time

-- Art. 3: the five conditions.
#guard accessGranted ⟨true, true, true, true, true⟩ == true
#guard accessGranted ⟨true, true, true, true, false⟩ == false
#guard accessGranted ⟨false, true, true, true, true⟩ == false

-- Arts. 4 and 5: entities and proposals.
#guard entityRecognised true true == true
#guard entityRecognised false true == false
#guard proposalElements.length == 7
#guard proposalComplete 6 == false
#guard proposalComplete 7 == true

-- Art. 6: authority position.
#guard positionWeeks == 4
#guard positionDays == 28
#guard authorityApproved true == true

-- Arts. 7 and 8: files and facilities.
#guard mayRelease true == true
#guard facilityAllowed false false == false
#guard facilityAllowed false true == true
#guard facilityAllowed true false == true

-- Arts. 9 to 11.
#guard committeeInformed true == true
#guard guidelinesPublished == true
#guard repealedRegulation == "831/2002"

end EuLaw.Statistics.ConfidentialDataAccess
