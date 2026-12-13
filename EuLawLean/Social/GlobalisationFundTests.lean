import EuLawLean.Social.GlobalisationFund

/-! # Cases for Regulation (EU) 2021/691, as amended by Regulation (EU) 2026/1139. -/

namespace EuLaw.Social.GlobalisationFund.Tests

open EuLaw.Time

-- Art. 3(1), (1a), (2) to (4) and (6). Two establishments cannot simply be pooled.
#guard displaced true false true
#guard !displaced false true true
#guard selfEmployed true 9
#guard !selfEmployed true 10
#guard !selfEmployed false 1
#guard !beneficiary true false
#guard beneficiary true true
#guard irregularity true false true
#guard !irregularity true false false
#guard !irregularity false true true
#guard restructuring .thirtyDays [⟨1, 50, 0⟩]
  (List.replicate 10 ⟨1, ⟨2026, 6, 1⟩, .redundancy⟩)
#guard !restructuring .thirtyDays [⟨1, 50, 0⟩, ⟨2, 50, 0⟩]
  (List.replicate 5 ⟨1, ⟨2026, 6, 1⟩, .redundancy⟩ ++
    List.replicate 5 ⟨2, ⟨2026, 6, 1⟩, .redundancy⟩)
#guard imminent true true true {}
#guard !imminent true true true { numberAndCategoriesRedundant := false }
#guard !imminent false true true {}

-- Art. 4(1) and (2). The reference period, sector and geographic perimeter all matter.
#guard applicationRequired .imminent true
#guard !applicationRequired .cessation true
#guard intervention (.enterprise 4 165 25 10) true false
#guard !intervention (.enterprise 6 165 25 10) true false
#guard intervention (.sector 6 true false [200]) true false
#guard !intervention (.sector 6 true false [100, 100]) true false
#guard intervention (.sector 6 true true [100, 100]) true false
#guard !intervention (.sector 6 true true [100, 70, 30]) true false
#guard intervention (.sector 6 true true [80, 10, 120]) true false
#guard !intervention (.sector 6 false true [80, 10, 120]) true false
#guard intervention (.region 4 200) true false
#guard !intervention (.region 4 199) true false
#guard !intervention (.region 4 200) false false
#guard !intervention (.projected 199 true true) true false
#guard !intervention (.projected 200 true false) true false
#guard !intervention (.projected 200 false true) true false
#guard intervention (.projected 200 true true) true false

/-- Art. 4(3) and (4). Enterprise substantiation in a non-small labour market. -/
private def exceptionCase : Derogation :=
  ⟨false, true, true, true, true, false, true, 200_000_000, 250_000_000, 3_000_000_000⟩

#guard intervention (.projected 180 true true) true false (some exceptionCase)
#guard !intervention (.projected 180 false true) true false (some exceptionCase)
#guard !intervention (.region 4 180) true false (some exceptionCase)
#guard !intervention (.projected 180 true true) true false
  (some { exceptionCase with proposed := 250_000_001 })
#guard intervention (.projected 180 true true) true false
  (some { exceptionCase with smallMarket := true, exceptional := false, proposed := 250_000_001 })
#guard !intervention (.projected 180 true true) true true (some exceptionCase)
#guard !intervention (.projected 180 true true) true false
  (some { exceptionCase with seriousEmploymentImpact := false })

/-- Art. 5 and Art. 6. Example assessment completion on Monday, 1 June. -/
private def june : Date := ⟨2026, 6, 1⟩

#guard !calculationReported true [] none june
#guard calculationReported true [.individualNotice ⟨2026, 1, 2⟩] none june
#guard !calculationReported true [.authorityNotice ⟨2026, 1, 2⟩] (some june) june
#guard calculationReported true [.assignmentEnd ⟨2026, 2, 1⟩, .authorityNotice ⟨2026, 1, 2⟩]
  (some ⟨2026, 5, 31⟩) june
#guard projectionReported [[101, 102], [102, 103]] (some 3)
#guard !projectionReported [[101, 102], [102, 103]] (some 4)
#guard !projectionReported [] (some 0)
#guard sixMonthsBefore ⟨2024, 8, 31⟩ == ⟨2024, 2, 29⟩
#guard cessationWindow (.selfEmployedCessation ⟨2026, 1, 1⟩) ⟨2026, 1, 1⟩ ⟨2026, 4, 30⟩ june false
#guard cessationWindow (.terminationOrExpiry ⟨2025, 7, 1⟩) ⟨2026, 1, 1⟩ ⟨2026, 4, 30⟩ june true
#guard !cessationWindow (.terminationOrExpiry ⟨2025, 6, 30⟩) ⟨2026, 1, 1⟩ ⟨2026, 4, 30⟩ june true
#guard !cessationWindow (.assignmentEnd ⟨2026, 5, 1⟩) ⟨2026, 1, 1⟩ ⟨2026, 4, 30⟩ june false
#guard cessationWindow (.assignmentEnd ⟨2026, 5, 31⟩) ⟨2026, 1, 1⟩ ⟨2026, 4, 30⟩ june true
#guard !cessationWindow (.assignmentEnd june) ⟨2026, 1, 1⟩ ⟨2026, 4, 30⟩ june true
#guard includedImminent .requesting true false false false ⟨2026, 5, 31⟩ june
#guard includedImminent .directSupplier true true true true ⟨2026, 5, 31⟩ june
#guard !includedImminent .directSupplier true true false true ⟨2026, 5, 31⟩ june
#guard !includedImminent .downstream true true true false ⟨2026, 5, 31⟩ june
#guard !includedImminent .downstream true false true true ⟨2026, 5, 31⟩ june
#guard !includedImminent .downstream true true true true june june
#guard !includedImminent .other true true true true ⟨2026, 5, 31⟩ june

/-- Art. 7 and Art. 9. Conditional allowances at exactly 35 percent of EUR 100 000. -/
private def packageExample : Package :=
  ⟨true, true, true, false, false, true, true, true, false, false, true, false,
    10_000_000, 3_500_000, true, [2_200_000, 2_100_000]⟩

#guard packageExample.passes .cessation
#guard !packageExample.passes .cessation .allPackages
#guard !packageExample.passes .imminent
#guard !Package.passes { packageExample with limited := 3_500_001 } .cessation
#guard !Package.passes { packageExample with activeParticipationRequired := false } .cessation
#guard !Package.passes { packageExample with investments := [100, 2_200_001] } .cessation
#guard !Package.passes { packageExample with otherUnionFundingForSameMeasure := true } .cessation
#guard !Package.passes { packageExample with replacesEmployerDuty := true } .cessation
#guard Package.passes { packageExample with allowances := false, limited := 0, investments := [] }
  .imminent

-- Art. 8 and Art. 8a. Suspension, separate request and submission clocks, translation
-- and working-day extension. No holidays unless supplied in the test.
#guard cessationFilingDue [] ⟨2021, 2, 1⟩ == ⟨2021, 7, 26⟩
#guard cessationFilingDue [] june == ⟨2026, 8, 24⟩
#guard enterpriseRequest [] june ⟨2026, 9, 7⟩ true true true
#guard !enterpriseRequest [] june ⟨2026, 9, 8⟩ true true true
#guard !enterpriseRequest [] june ⟨2026, 9, 7⟩ true false true
#guard submissionDue [] june == ⟨2026, 6, 22⟩
#guard acknowledgementDue [⟨2026, 6, 15⟩] june none == ⟨2026, 6, 16⟩
#guard acknowledgementDue [] june (some ⟨2026, 6, 3⟩) == ⟨2026, 6, 17⟩
#guard replyDue [] june false == ⟨2026, 6, 22⟩
#guard replyDue [] june true == ⟨2026, 7, 6⟩
#guard assessmentDue [] june none == ⟨2026, 8, 10⟩
#guard assessmentDue [] june (some ⟨2026, 6, 3⟩) == ⟨2026, 8, 12⟩
#guard assessmentExtension [] ⟨2026, 8, 10⟩ ⟨2026, 8, 7⟩ ⟨2026, 9, 7⟩ true true
#guard !assessmentExtension [] ⟨2026, 8, 10⟩ ⟨2026, 8, 10⟩ ⟨2026, 9, 7⟩ true true
#guard !assessmentExtension [] ⟨2026, 8, 10⟩ ⟨2026, 8, 7⟩ ⟨2026, 9, 8⟩ true true
#guard nationalFunding 40_000 30_000 10_000 0 0 true
#guard !nationalFunding 40_000 30_000 10_000 0 0 false
#guard !nationalFunding 40_000 30_000 0 10_000 0 true

-- Art. 11 and Art. 13. Include amounts previously used, at cent precision.
#guard technicalAssistance 3_000_000_000 40_000_000 5_000_000
#guard !technicalAssistance 3_000_000_000 40_000_000 5_000_001
#guard rate .cessation false 5_000 == 6_000
#guard rate .imminent false 8_500 == 8_500
#guard rate .imminent true 8_500 == 10_000
#guard rate .cessation true 8_500 == 8_500
#guard reserveAdequate 3_000_000_000 1_200_000_000
#guard !reserveAdequate 3_000_000_000 1_199_999_999
#guard releasable ⟨2026, 6, 30⟩ 1_200_000_000 900_000_000 == 0
#guard releasable ⟨2026, 7, 1⟩ 1_200_000_000 900_000_000 == 300_000_000
#guard enterpriseCap 399_000_000 1_000_000
#guard !enterpriseCap 399_000_000 1_000_001

-- Art. 14, Art. 15, Art. 20. The sixth month ends on Sunday 31 December 2028.
#guard mobilisationDue [] june == ⟨2026, 7, 13⟩
#guard implementationEnd [] (financialDecisionEffective june) == ⟨2028, 6, 1⟩
#guard reportDue [] ⟨2028, 6, 1⟩ true == ⟨2029, 1, 1⟩
#guard reportDue [] ⟨2028, 6, 1⟩ false == ⟨2029, 1, 31⟩
#guard expenditureWindow [] june june june ⟨2028, 6, 1⟩ .services
#guard !expenditureWindow [] june june june ⟨2028, 6, 2⟩ .services
#guard !expenditureWindow [] june june june ⟨2028, 6, 2⟩ (.educationOrTraining 23 june)
#guard expenditureWindow [] june june june ⟨2029, 1, 30⟩ (.educationOrTraining 24 june)
#guard !expenditureWindow [] june june june ⟨2029, 1, 31⟩ (.educationOrTraining 24 june)
#guard expenditureWindow [] june june june ⟨2029, 1, 30⟩ (.educationOrTraining 24 ⟨2028, 6, 1⟩)
#guard !expenditureWindow [] june june june ⟨2029, 1, 30⟩ (.educationOrTraining 24 ⟨2028, 6, 2⟩)
#guard !expenditureWindow [] june ⟨2028, 7, 1⟩ june ⟨2028, 7, 2⟩
  (.educationOrTraining 24 ⟨2028, 7, 1⟩)
#guard expenditureWindow [] june june june ⟨2029, 1, 31⟩ .administration
#guard !expenditureWindow [] june june ⟨2026, 6, 2⟩ june .administration

-- Art. 16 to Art. 18. Insufficiency, pre-financing, prior notice and currencies.
#guard postponement june ⟨2027, 1, 15⟩ 9 10 true true true
#guard !postponement june ⟨2028, 1, 15⟩ 9 10 true true true
#guard !postponement june ⟨2027, 1, 15⟩ 10 10 true true true
#guard ordinaryPrefinancing [] june ⟨2026, 6, 22⟩ 1_000_000 [1_000_000]
#guard !ordinaryPrefinancing [] june ⟨2026, 6, 22⟩ 1_000_000 [500_000, 500_000]
#guard !advanceNoticeNeeded [(10_000, 12_000), (10_000, 8_000)]
#guard advanceNoticeNeeded [(10_000, 12_001), (10_000, 7_999)]
#guard enterprisePayment [] june ⟨2026, 6, 15⟩ true true true false
#guard !enterprisePayment [] june ⟨2026, 6, 16⟩ true true true false
#guard !enterprisePayment [] june ⟨2026, 6, 15⟩ true true true true
#guard expressedInEuro ["EUR", "EUR"]
#guard !expressedInEuro ["EUR", "PLN"]

-- Art. 20, Art. 24 and Art. 27 to Art. 29. Legacy cases and accumulated costs.
#guard closureDue [] june == ⟨2026, 12, 1⟩
#guard shortfall 500_000 490_000 == 10_000
#guard shortfall 500_000 501_000 == 0
#guard correctionDue [] june == ⟨2027, 6, 1⟩
#guard predecessorApplies june true false
#guard predecessorApplies june false true
#guard !predecessorApplies ⟨2021, 1, 1⟩ false false
#guard transitionFunding true true
#guard followUpAppropriation 2028 true true true
#guard !followUpAppropriation 2028 true false true
#guard appliesFrom true == ⟨2021, 5, 3⟩
#guard routeAvailable .cessation ⟨2021, 1, 1⟩
#guard !routeAvailable .imminent ⟨2026, 5, 20⟩
#guard routeAvailable .imminent ⟨2026, 5, 21⟩

-- Art. 21 to Art. 26. The sixth month is not a six-month anniversary deadline.
#guard activityReportDue 3 == ⟨2027, 8, 1⟩
#guard evaluationDue true == ⟨2029, 12, 31⟩
#guard surveyPeriod [] ⟨2025, 12, 29⟩ june ⟨2026, 6, 29⟩
#guard !surveyPeriod [] ⟨2025, 12, 29⟩ june ⟨2026, 6, 28⟩
#guard !surveyPeriod [] ⟨2025, 11, 30⟩ june ⟨2026, 6, 29⟩
#guard surveyDistribution true true true 1 true false
#guard !surveyDistribution true true false 1 true false
#guard !surveyDistribution false true false 0 false true
#guard surveyDistribution false true false 1 false true
#guard earliestCheck [] june == ⟨2026, 6, 18⟩
#guard keepThrough [] june == ⟨2029, 6, 1⟩
#guard !defaultInterestDue 15_000 15_000
#guard defaultInterestDue 15_000 14_999
#guard revocationEffective june none == ⟨2026, 6, 2⟩
#guard revocationEffective june (some ⟨2026, 7, 1⟩) == ⟨2026, 7, 1⟩
#guard objectionEnd [] june false false == ⟨2026, 8, 3⟩
#guard objectionEnd [] june false true == ⟨2026, 10, 1⟩
#guard objectionEnd [] june true true == ⟨2026, 10, 1⟩
#guard !scrutinyCleared june june false false true false
#guard scrutinyCleared june june false false true true
#guard scrutinyCleared ⟨2026, 6, 2⟩ june false false false false
#guard !scrutinyCleared ⟨2026, 6, 2⟩ june false true true false
#guard implementingProcedure [(1, .against), (1, .against), (3, .inFavour)] ==
  (.negative, .mayAdopt)

end EuLaw.Social.GlobalisationFund.Tests
