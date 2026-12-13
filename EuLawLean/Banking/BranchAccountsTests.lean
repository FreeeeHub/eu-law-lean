import EuLawLean.Banking.BranchAccounts

/-! Tests for Directive 89/117/EEC on the accounting documents of bank branches. -/

namespace EuLaw.Banking.BranchAccounts

open EuLaw.Time

-- Art. 1: scope.
#guard inScope .sameMemberState == false
#guard inScope .otherMemberState == true
#guard inScope .thirdCountry == true
#guard institutionDocumentsRequired .otherMemberState == true
#guard institutionDocumentsRequired .thirdCountry == true
#guard institutionDocumentsRequired .sameMemberState == false

-- Arts. 2(3), 3(2) and 3(3): branch accounts.
#guard branchAccountsMayBeRequired .otherMemberState true true == false
#guard branchAccountsMayBeRequired .otherMemberState false false == false
#guard branchAccountsMayBeRequired .thirdCountry true true == false
#guard branchAccountsMayBeRequired .thirdCountry true false == true
#guard branchAccountsMayBeRequired .thirdCountry false true == true
#guard branchAccountsMayBeRequired .thirdCountry false false == true

-- Arts. 2(4) and 3(4): additional information and endowment capital.
#guard additionalInformationMayBeRequired .otherMemberState == true
#guard additionalInformationMayBeRequired .sameMemberState == false
#guard endowmentCapitalMayBeRequired .thirdCountry == true
#guard endowmentCapitalMayBeRequired .otherMemberState == false
#guard additionalInformationAudited false false == true
#guard additionalInformationAudited true true == true
#guard additionalInformationAudited true false == false

-- Art. 4: language.
#guard languageMayBeRequired == true

-- Art. 5: two tasks.
#guard contactTasks.length == 2
#guard contactTasks.contains .harmonisedApplication == true
#guard contactTasks.contains .adviseCommission == true

-- Arts. 6 and 7: dates.
#guard transpositionDate == (⟨1991, 1, 1⟩ : Date)
#guard firstApplicationDate == (⟨1993, 1, 1⟩ : Date)
#guard reviewDate == (⟨1998, 1, 1⟩ : Date)

-- Art. 8: addressees.
#guard addressed "Member States" == true
#guard addressed "Third countries" == false

end EuLaw.Banking.BranchAccounts
