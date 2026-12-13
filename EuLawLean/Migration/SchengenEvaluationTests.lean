import EuLawLean.Migration.SchengenEvaluation

/-!
# Tests: Council Regulation (EU) 2022/922 (Schengen evaluation and monitoring)

A periodic evaluation visit ending on Friday 6 March 2026, followed through the ordinary
(Art. 20 and 21) and serious-deficiency (Art. 22) tracks, without holidays unless stated.
-/

namespace EuLaw.Migration.SchengenEvaluation.Tests

open EuLaw.Time EuLaw.Migration.SchengenEvaluation

/-! ## Dates (Arts. 31 to 33) -/

#guard entryIntoForceDate == ⟨2022, 7, 5⟩
#guard decide (entryIntoForceDate < applicationDate)
#guard reportRules ⟨2023, 1, 31⟩ == .reg1053_2013
#guard reportRules ⟨2023, 2, 1⟩ == .reg2022_922
#guard followUpRules ⟨2022, 11, 30⟩ == .reg2022_922
#guard firstProgrammesDue.addMonths 2 == firstProgrammesStart

/-! ## Forms and adopters (Arts. 3(3), 4) -/

#guard !Form.unannounced.programmed
#guard Form.periodic.programmed && Form.thematic.programmed
#guard adopter .periodic false false == .commission
#guard adopter .unannounced false false == .commission
#guard adopter .periodic false true == .council
#guard adopter .firstTime false false == .council
#guard adopter .thematic false false == .council
#guard adopter .unannounced true false == .council

/-! ## Programming (Arts. 8, 12 to 14) -/

#guard riskAnalysisDue 2026 == ⟨2026, 8, 31⟩
#guard unannouncedRecommendationsOk 10 10 10
#guard !unannouncedRecommendationsOk 10 9 12
#guard cycleYears == 7
#guard multiannualInTime ⟨2022, 12, 1⟩ ⟨2023, 8, 1⟩
#guard !multiannualInTime ⟨2022, 12, 2⟩ ⟨2023, 8, 1⟩
#guard periodicCountOk 1 && !periodicCountOk 2 && !periodicCountOk 0
#guard annualProgrammeDue 2027 == ⟨2026, 11, 15⟩
#guard questionnaireSentBy 2027 == ⟨2026, 7, 1⟩
#guard questionnaireRepliesBy 2027 == ⟨2026, 10, 31⟩

/-! ## Experts and teams (Arts. 16 to 18) -/

#guard Date.ofDays (designationDeadline [] ⟨2026, 1, 12⟩) == ⟨2026, 2, 23⟩
#guard Date.ofDays (selectionDeadline [] ⟨2026, 2, 23⟩) == ⟨2026, 3, 2⟩
#guard Date.ofDays (selectionInfoDeadline [] ⟨2026, 3, 2⟩) == ⟨2026, 4, 2⟩

#guard Team.ok ⟨2, 3, 0, 1⟩ true true
#guard !Team.ok ⟨3, 3, 0, 0⟩ true true
#guard !Team.ok ⟨2, 2, 0, 0⟩ true true
#guard Team.ok ⟨1, 1, 0, 0⟩ false false
#guard !Team.ok ⟨2, 4, 1, 0⟩ true true
#guard !Team.ok ⟨2, 3, 0, 1⟩ true false
#guard continuityTargetMet 2 4 && !continuityTargetMet 1 4

#guard invitationInTime false ⟨2026, 1, 12⟩ ⟨2026, 3, 23⟩
#guard !invitationInTime false ⟨2026, 1, 13⟩ ⟨2026, 3, 23⟩
#guard invitationInTime true ⟨2026, 3, 9⟩ ⟨2026, 3, 23⟩
#guard replyInTime true 72 && !replyInTime true 73
#guard replyInTime false 168 && !replyInTime false 169
#guard traineeInTime ⟨2026, 2, 9⟩ ⟨2026, 3, 23⟩
#guard !traineeInTime ⟨2026, 2, 10⟩ ⟨2026, 3, 23⟩
#guard outsidePoolCallDue false 2 3 ⟨2026, 2, 9⟩ ⟨2026, 3, 23⟩
#guard !outsidePoolCallDue false 2 3 ⟨2026, 2, 8⟩ ⟨2026, 3, 23⟩
#guard !outsidePoolCallDue false 3 3 ⟨2026, 3, 1⟩ ⟨2026, 3, 23⟩
#guard outsidePoolCallDue true 2 3 ⟨2026, 3, 16⟩ ⟨2026, 3, 23⟩

/-! ## Notice of visits (Art. 19) -/

#guard Visit.announced.noticeOk (some 1008)
#guard !Visit.announced.noticeOk (some 1007)
#guard !Visit.announced.noticeOk none
#guard Visit.unannounced.noticeOk (some 24)
#guard !Visit.unannounced.noticeOk none
#guard !Visit.unannouncedInternalBorders.noticeOk (some 24)
#guard Visit.unannouncedFundamentalRights.noticeOk none
#guard Visit.verification.noticeOk none && Visit.verification.noticeOk (some 48)

/-! ## Reports (Art. 20) -/

/-- Arts. 20(1) and 22(2): the last day of the evaluation activity. -/
def activity : Date := ⟨2026, 3, 6⟩

#guard Date.ofDays (draftDeadline [] ⟨activity, false⟩) == ⟨2026, 4, 3⟩
#guard Date.ofDays (commentsDeadline [] false ⟨2026, 4, 3⟩) == ⟨2026, 4, 17⟩
#guard Date.ofDays (draftingMeetingDeadline [] ⟨2026, 4, 17⟩) == ⟨2026, 4, 24⟩
#guard Date.ofDays (contestationDeadline [] ⟨2026, 4, 24⟩) == ⟨2026, 5, 8⟩
-- 1 May 2026 (Friday) as a holiday pushes the contestation deadline by one working day.
#guard Date.ofDays (contestationDeadline [⟨2026, 5, 1⟩] ⟨2026, 4, 24⟩) == ⟨2026, 5, 11⟩
-- 4 months after 6 March 2026: Monday 6 July 2026.
#guard Date.ofDays (adoptionDeadline [] activity false) == ⟨2026, 7, 6⟩
#guard Date.ofDays (transmissionDeadline [] ⟨2026, 7, 6⟩) == ⟨2026, 7, 20⟩
#guard reportHasRecommendations false && !reportHasRecommendations true

#guard seriousDeficiency [.bestPractice, .nonCompliant] true
#guard !seriousDeficiency [.bestPractice, .nonCompliant] false
#guard !seriousDeficiency [.improvementNecessary] true

/-! ## Follow-up, ordinary track (Art. 21) -/

-- 2 months after 6 July 2026 is Sunday 6 September: Monday 7 September.
#guard (actionPlanDeadline [] .periodic false ⟨2026, 7, 6⟩).map Date.ofDays == some ⟨2026, 9, 7⟩
#guard actionPlanDeadline [] .firstTime false ⟨2026, 7, 6⟩ == none
#guard Date.ofDays (reviewDeadline [] false ⟨2026, 9, 7⟩) == ⟨2026, 10, 7⟩
#guard Date.ofDays (revisedPlanDeadline [] false ⟨2026, 10, 7⟩) == ⟨2026, 11, 9⟩
#guard progressReportDue ⟨2026, 10, 7⟩ 2 == ⟨2027, 10, 7⟩
#guard !closureNeedsCouncil .periodic false

/-! ## Serious deficiency (Art. 22) -/

#guard Date.ofDays (draftDeadline [] ⟨activity, true⟩) == ⟨2026, 3, 20⟩
#guard Date.ofDays (commentsDeadline [] true ⟨2026, 3, 20⟩) == ⟨2026, 4, 3⟩
-- Imperative urgency: adoption within 6 weeks of 6 March 2026.
#guard Date.ofDays (adoptionDeadline [] activity true) == ⟨2026, 4, 17⟩
#guard Date.ofDays (seriousProposalDeadline [] ⟨2026, 4, 17⟩) == ⟨2026, 5, 29⟩
#guard Date.ofDays (councilDeadline [] ⟨2026, 5, 4⟩ false) == ⟨2026, 6, 4⟩
#guard Date.ofDays (councilDeadline [] ⟨2026, 5, 4⟩ true) == ⟨2026, 5, 18⟩
#guard (actionPlanDeadline [] .periodic true ⟨2026, 7, 6⟩).map Date.ofDays == some ⟨2026, 8, 6⟩
#guard Date.ofDays (reviewDeadline [] true ⟨2026, 9, 7⟩) == ⟨2026, 9, 21⟩
#guard Date.ofDays (revisedPlanDeadline [] true ⟨2026, 9, 21⟩) == ⟨2026, 10, 5⟩
#guard revisitDue activity == ⟨2027, 3, 6⟩
#guard closureNeedsCouncil .periodic true && closureNeedsCouncil .firstTime false

/-! ## First-time and thematic evaluations (Arts. 23, 24) -/

#guard postAccessionEvaluationDue ⟨2025, 1, 1⟩ == ⟨2026, 1, 1⟩
#guard track .thematic false == .thematic
#guard track .thematic true == .seriousDeficiency
#guard track .unannounced false == .ordinary
#guard Track.firstTime.usesArt23Paragraphs4to6 && !Track.thematic.usesArt23Paragraphs4to6

end EuLaw.Migration.SchengenEvaluation.Tests
