import EuLawLean.Environment.CetaceanImports

/-! Tests for Regulation (EEC) No 348/81 on imports of cetacean products. -/

namespace EuLaw.Environment.CetaceanImports

open EuLaw.Time

-- Art. 1: licences and dates.
#guard licenceRequiredFrom true ⟨1982, 1, 1⟩ == true
#guard licenceRequiredFrom true ⟨1981, 12, 31⟩ == false
#guard licenceRequiredFrom false ⟨1995, 1, 1⟩ == false
#guard licenceIssued true false == true
#guard licenceIssued true true == false
#guard licenceIssued false false == false
#guard authorityNotificationLimit.toDays < licenceFrom.toDays
#guard commissionInforms true == true

-- Art. 2: the Committee and its procedure.
#guard committeeValid ⟨5, true⟩ == true
#guard committeeValid ⟨5, false⟩ == false
#guard committeeValid ⟨0, true⟩ == false
#guard majorityVotes == 62
#guard isMajority 62 == true
#guard isMajority 61 == false
#guard voteCount 50 9 == 50
#guard commissionAdopts .inFavour == true
#guard commissionAdopts .against == false
#guard commissionAdopts .noOpinion == false
#guard commissionAdoptsAfterCouncil true == false
#guard commissionAdoptsAfterCouncil false == true
#guard councilMonths == 3

-- Art. 3: extension and protection.
#guard reportDuty true == true
#guard mayExtend true true == true
#guard mayExtend true false == false
#guard mayProtect true true == true
#guard mayProtect false true == false

end EuLaw.Environment.CetaceanImports
