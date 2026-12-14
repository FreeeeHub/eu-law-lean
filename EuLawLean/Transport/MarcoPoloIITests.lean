import EuLawLean.Transport.MarcoPoloII

/-! Tests for Regulation (EC) No 1692/2006 on the second Marco Polo programme. -/

namespace EuLaw.Transport.MarcoPoloII

open EuLaw.Time

-- Arts. 1 to 3: programme and scope.
#guard startDate == ⟨2007, 1, 1⟩
#guard endDate == ⟨2013, 12, 31⟩
#guard isAction true false == true
#guard isAction false false == false
#guard inScope 2 false == true
#guard inScope 1 true == true
#guard inScope 1 false == false
#guard inScope 0 true == false

-- Arts. 4 and 5: applicants and actions.
#guard applicantEligible true == true
#guard actionKinds.length == 3
#guard eligible true true == true
#guard eligible true false == false

-- Arts. 6 to 10: rules, State aid, submission, selection and committee.
#guard stateAidAllowed false == true
#guard completeSubmission true == true
#guard selected true true == true
#guard selected true false == false
#guard committeeMonths == 3

-- Arts. 11 and 12: budget and reserve.
#guard envelopeMillion == 450
#guard reserveBp == 500
#guard reserveAmount 4500 == 225
#guard reserveAmount 1000 == 50

-- Arts. 13 to 16: protection, evaluation, repeal and entry into force.
#guard recovered true == true
#guard evaluations.length == 2
#guard informationSufficient 1 == false
#guard informationSufficient 2 == true
#guard repealDate == entryDate
#guard entryDate.toDays < startDate.toDays

end EuLaw.Transport.MarcoPoloII
