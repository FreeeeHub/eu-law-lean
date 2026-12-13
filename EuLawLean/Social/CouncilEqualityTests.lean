import EuLawLean.Social.CouncilEquality

/-! # Council Directive 2024/1499. Mandates, complaint timelines and reporting boundaries -/

namespace EuLaw.Social.CouncilEquality.Tests

open EuLaw.Time EqualityBodies

-- Art. 1, Art. 5(2) and Art. 6(1). The companion act cannot trigger the Council test.
#guard mandates.length == 4
#guard !combinedGrounds []
#guard !combinedGrounds [.nationality, .sex, .sex]
#guard combinedGrounds [.racialOrEthnicOrigin, .age]
#guard combinedGrounds [.sex, .religionOrBelief]
#guard combinedGrounds [.nationality, .disability, .sexualOrientation]
#guard !victim true []
#guard victim true [⟨.dir79_7, 4⟩]
#guard victim true [⟨.dir2000_43, 2⟩]
#guard victim true [⟨.dir2000_78, 2⟩]
#guard victim true [⟨.dir2004_113, 4⟩]
#guard !victim true [⟨.dir2004_113, 2⟩, ⟨.dir2000_43, 4⟩]
#guard !victim true [⟨.dir2010_41, 4⟩, ⟨.dir2006_54, 4⟩]
#guard !victim false [⟨.dir2000_43, 2⟩]
#guard victim true [⟨.dir2010_41, 4⟩, ⟨.dir2000_78, 2⟩]

-- Art. 6(2)-(4). The 14 days here are a factual assumption for this case.
private def handling : ComplaintHandling :=
  ⟨true, InfoItem.all, ⟨2026, 6, 23⟩, some ⟨2026, 7, 7⟩⟩
#guard assisted handling 14
#guard !assisted handling 13
#guard !assisted { handling with outcomeNotified := some ⟨2026, 6, 22⟩ } 14
#guard !assisted { handling with outcomeNotified := none } 14
#guard !assisted { handling with information := InfoItem.all.erase .otherSupport } 14
#guard !assisted { handling with received := false } 14

-- Arts. 2 to 4, Art. 8 and Arts. 10 to 13. One missing mandate defeats the common standard.
private def onlyEmploymentGap (d : UnderlyingDirective) : Framework :=
  if d == .dir2000_78 then
    { exampleFramework with system := ⟨[], false, false⟩ }
  else exampleFramework
#guard allMandatesMet (fun _ => exampleFramework)
#guard !allMandatesMet onlyEmploymentGap
#guard allMandatesMet (fun d => if d == .dir2006_54 then onlyEmploymentGap .dir2000_78
  else exampleFramework)
#guard !allMandatesMet (fun _ => { exampleFramework with forms := [.decision] })
#guard allMandatesMet (fun _ => { exampleFramework with
  forms := [.decision]
  litigation := { exampleFramework.litigation with partyOnDecisions := true } })
#guard !allMandatesMet (fun _ => { exampleFramework with
  access := { exampleFramework.access with feeCents := 1 } })
#guard !allMandatesMet (fun _ => { exampleFramework with
  inquiry := { exampleFramework.inquiry with accessToInformation := false } })

-- Art. 7. A national 30-day limitation period, ten days of unsuccessful mediation.
#guard !courtAfterFailedADR ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ 30 10 false
#guard courtAfterFailedADR ⟨2027, 1, 1⟩ ⟨2027, 2, 10⟩ 30 10 true
#guard !courtAfterFailedADR ⟨2027, 1, 1⟩ ⟨2027, 2, 11⟩ 30 10 true

-- Art. 8(4), Art. 9 and Art. 11. Opinions and decisions require different safeguards.
private def opinion : Assessment := ⟨.opinion, true, true, true, true, true, true, true⟩
private def binding : Assessment := { opinion with form := .decision }
#guard assessmentAllowed [.opinion] opinion true false true false false
#guard !assessmentAllowed [.opinion] opinion true true true false false
#guard !assessmentAllowed [.opinion] opinion false false false true true
#guard !assessmentAllowed [.decision] opinion false false true true true
#guard !assessmentAllowed [.opinion] { opinion with summaryPublished := false }
  false false true false false
#guard assessmentAllowed [.decision] binding false false false true true
#guard !assessmentAllowed [.decision] binding false false true true false
#guard !assessmentAllowed [.decision] binding false false true false true

-- Art. 14, Art. 15 and Art. 20. A right to publish alone is not enough.
private def measures : NationalMeasures :=
  ⟨true, true, true, true, true, true, true, true, true, true, ⟨true, false⟩⟩
#guard measures.met
#guard !{ measures with cooperationMechanisms := false }.met
#guard !{ measures with canRequestFollowUp := false }.met
#guard !{ measures with protection := ⟨true, true⟩ }.met

-- Art. 16 and Art. 21. The special-category and de-identification tests are cumulative.
#guard activityDataAllowed .pseudonymised false true true true
#guard !activityDataAllowed .pseudonymised true true true true
#guard !activityDataAllowed .anonymised true true true false
#guard !activityDataAllowed .anonymised true false false false
#guard !activityDataAllowed .identifiable false true false true
private def data : DataMandate := ⟨true, true, true, true, false, false, true⟩
#guard data.met
#guard !{ data with statisticsNeeded := true }.met
#guard { data with statisticsNeeded := true, canAccessStatistics := true }.met

-- Art. 17. Start a four-year cycle at a previous report on leap day.
private def cycle : Date := ⟨2028, 2, 29⟩
private def onTime : Reporting := ⟨true, [2028, 2029, 2030, 2031], [⟨2032, 2, 29⟩]⟩
#guard stateReportWindow cycle ⟨2032, 2, 28⟩ []
#guard !stateReportWindow cycle ⟨2032, 2, 29⟩ []
#guard reportsMet onTime 2028 2031 cycle ⟨2032, 2, 29⟩
#guard !reportsMet onTime 2028 2031 cycle ⟨2032, 2, 28⟩
#guard !reportsMet { onTime with annualReports := [2028, 2029, 2031] }
  2028 2031 cycle ⟨2032, 2, 29⟩
#guard !stateReportWindow cycle ⟨2032, 3, 1⟩ [⟨2032, 3, 1⟩]
#guard !stateReportWindow cycle ⟨2032, 3, 1⟩ [⟨2032, 2, 28⟩, ⟨2031, 3, 1⟩]

-- Art. 18, Art. 19 and Art. 22. Neither a ranking nor the advisory procedure qualifies.
private def listOfIndicators : Indicators :=
  ⟨⟨2026, 6, 19⟩, .examination, true, true, false, false⟩
#guard listOfIndicators.met
#guard !{ listOfIndicators with adopted := ⟨2026, 6, 20⟩ }.met
#guard !{ listOfIndicators with procedure := .advisory }.met
#guard !{ listOfIndicators with rankingPurpose := true }.met
#guard !{ listOfIndicators with countryRecommendations := true }.met
#guard stateInformation 0 ⟨2031, 6, 19⟩ true true true
#guard !stateInformation 0 ⟨2031, 6, 20⟩ true true true
#guard stateInformation 1 ⟨2036, 6, 19⟩ true true true
#guard !stateInformation 1 ⟨2036, 6, 19⟩ true false true
private def report : CommissionReport := ⟨true, true, true, false, false, false, false⟩
#guard report.met
#guard !{ report with relevantResolution := true }.met
#guard { report with relevantResolution := true, consideredResolution := true }.met

-- Art. 23, Art. 24 and Art. 25. Distinguish entry into force from deletion.
#guard !refersToNewBody ⟨2024, 6, 18⟩ .race
#guard !refersToNewBody ⟨2026, 6, 18⟩ .goodsAndServices
#guard refersToNewBody ⟨2026, 6, 19⟩ .race
#guard refersToNewBody ⟨2026, 6, 19⟩ .goodsAndServices
#guard transposed ⟨2026, 6, 19⟩ true false true true
#guard transposed ⟨2026, 6, 19⟩ true true false true
#guard !transposed ⟨2026, 6, 20⟩ true true true true
#guard !transposed ⟨2026, 6, 19⟩ true false false true
#guard !transposed ⟨2026, 6, 19⟩ true true false false

end EuLaw.Social.CouncilEquality.Tests
