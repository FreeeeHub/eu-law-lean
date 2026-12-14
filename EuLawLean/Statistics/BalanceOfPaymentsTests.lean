import EuLawLean.Statistics.BalanceOfPayments

/-! Tests for Regulation (EC) No 184/2005 on balance of payments statistics. -/

namespace EuLaw.Statistics.BalanceOfPayments

open EuLaw.Time

-- Arts. 2 to 4: domains and quality.
#guard domains.length == 3
#guard submitted true == true
#guard sourceAllowed "business register" == true
#guard qualityCriteriaMet true == true
#guard qualityReportSubmitted true == true

-- Arts. 6 and 7: periodicity.
#guard periodicities.length == 3
#guard periodsPerYear .monthly == 12
#guard periodsPerYear .annual == 1
#guard transmissionConforms true == true

-- Art. 8: confidential data.
#guard exchangeEurostatEcb true == true
#guard exchangeMemberStates true == true
#guard treatedConfidentially "x" == true

-- Art. 9: dissemination.
#guard published "bop" == true
#guard metadataPublished false == true
#guard metadataPublished true == false

-- Arts. 11, 12 and 12a.
#guard examinationArticle == 5
#guard voteCount 10 3 == 10
#guard firstReportDate == ⟨2018, 2, 28⟩
#guard reportYear 1 == 2023
#guard reportYear 2 == 2028
#guard cmfbOpinionRequested true == true

end EuLaw.Statistics.BalanceOfPayments
