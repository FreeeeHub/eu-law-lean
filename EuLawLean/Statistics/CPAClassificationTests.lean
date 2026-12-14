import EuLawLean.Statistics.CPAClassification

/-! Tests for Regulation (EC) No 451/2008 on the CPA classification. -/

namespace EuLaw.Statistics.CPAClassification

open EuLaw.Time

-- Art. 2: levels and codes.
#guard levels.length == 5
#guard codeWidth .subcategory == 5
#guard codeWidth .division == 2
#guard levelOrder .section < levelOrder .subcategory

-- Arts. 1 and 3: scope.
#guard isProduct .good == true
#guard isProduct .service == true
#guard commissionUses "CPA" == true

-- Art. 4: aggregation.
#guard aggregateValid 1 == true
#guard aggregateValid 0 == false
#guard adapted true == true

-- Arts. 5, 6, 6a and 7: acts and committee.
#guard explanatoryNotes.length == 3
#guard byDelegatedAct "amendment" == true
#guard delegationFrom == ⟨2019, 7, 26⟩
#guard delegationYears == 5
#guard reportMonthsBeforeEnd == 9
#guard objectionMonths false == 2
#guard objectionMonths true == 4
#guard committeeMonths == 3

-- Arts. 8 and 9: repeal and entry into force.
#guard repealDate == applicationDate

end EuLaw.Statistics.CPAClassification
