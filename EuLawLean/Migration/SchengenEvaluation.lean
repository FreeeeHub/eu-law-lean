import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Migration.AsylumProcedure

/-!
# Council Regulation (EU) 2022/922: the Schengen evaluation and monitoring mechanism

Council Regulation (EU) 2022/922 of 9 June 2022 on the establishment and operation of an
evaluation and monitoring mechanism to verify the application of the Schengen acquis, and
repealing Regulation (EU) No 1053/2013, OJ L 160, 15.6.2022, p. 1,
ELI <http://data.europa.eu/eli/reg/2022/922/oj>, CELEX 32022R0922.

## Version used

Original text 32022R0922 (CELLAR); CELLAR records no consolidated version and no amending act.
Recitals 37 to 43 (territorial position) were read. Pending proposals were not checked; none is
modelled. No judgment of the Court of Justice on the Regulation was searched for.

## Checked figures and rules

* Art. 8: Frontex risk analyses by 31 August; recommendations for unannounced evaluations list at
  least 10 sections of the external borders, 10 border crossing points and 10 return sites.
* Art. 12(1): a 7-year multiannual programme established at least 8 months before the period; one
  periodic evaluation per Member State per cycle.
* Art. 13(1): the annual programme by 15 November of the preceding year.
* Art. 14(3): the questionnaire sent by 1 July, replies by 31 October of the same year.
* Art. 17(4) and (8): experts designated within 6 weeks of the invitation; selection confirmed
  within 1 week; Member States informed within 1 month.
* Art. 18(1) and (2): at most two Commission representatives and at least three Member State
  experts on a visit; no expert from the evaluated Member State. Art. 18(3), (4), (6) and (8):
  invitations no later than 10 weeks (announced) or 2 weeks (unannounced) before the activity,
  replies within 1 week or 72 hours, trainee experts announced 6 weeks before, experts from outside
  the pool sought when confirmation is missing 6 weeks (1 week) before, replies within 72 hours.
* Art. 19(3) and (4): announced visits notified at least 6 weeks before; unannounced visits with
  at least 24 hours' notice, without notice at internal borders, for substantiated serious
  fundamental rights violations, and for verification visits.
* Art. 20: draft report within 4 weeks of the end of the activity, comments within 2 weeks,
  drafting meeting within 5 working days, contestation within 10 working days of that meeting,
  adoption no later than 4 months after the activity, transmission within 14 days of adoption.
* Art. 21: action plan within 2 months of the report or Council recommendations, review within
  1 month, revised plan within 1 month, reporting every 6 months.
* Art. 22: serious deficiency: draft within 2 weeks, comments within 10 working days, drafting
  meeting within 5 working days, urgent adoption within 6 weeks, proposal to the Council within
  6 weeks of adoption, Council recommendations within 1 month (within 2 weeks for a serious
  threat, Art. 22(5)), action plan within 1 month, review within 2 weeks, revised plan within
  2 weeks, revisit no later than 1 year after the evaluation activity.
* Art. 23: first-time evaluations: proposal within 4 months, review within 1 month, reporting
  every 6 months; evaluation within 1 year of full application of the acquis (Art. 23(6)).
* Art. 29: Ireland takes part only for the part of the acquis it applies (not modelled).
* Arts. 31 to 33: first programmes by 1 December 2022, starting 1 February 2023; reports on
  evaluations before 1 February 2023 adopted under Regulation 1053/2013; repeal of that
  Regulation and application from 1 October 2022; entry into force on 5 July 2022.

## Assumptions

* Periods "within" a number of days, weeks or months after an event are computed with
  Regulation 1182/71 (the day of the event not counted, end moved to the next working day).
  Working days use `EuLaw.Institutions.AccessToDocuments.addWorkingDays`. Holiday lists are
  inputs.
* Time limits counted backwards ("no later than 10 weeks before", "at least 6 weeks before") are
  checked on the calendar: the act on day `a` is in time for an activity starting on `s` if
  `a + 7n ≤ s` (weeks) or `a.addMonths n ≤ s` (months); Regulation 1182/71 has no rule for
  backward periods.
* Periods in hours (Arts. 18(4), 18(8), 19(4)) are inputs in hours.

Not modelled: Arts. 1, 2 (definitions used in docstrings only), 3(1), (2), (4) to (6), 6, 7, 9
to 11, 15, 16(1) and (3), 26 (guidelines), 27 to 30.
-/

namespace EuLaw.Migration.SchengenEvaluation

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.AccessToDocuments (addWorkingDays)

/-! ## Dates (Arts. 31 to 33) -/

/-- Art. 33: published in OJ L 160 of 15 June 2022. -/
def publicationDate : Date := ⟨2022, 6, 15⟩

/-- Art. 33, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForceDate : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publicationDate none

/-- Art. 33, first paragraph: 5 July 2022. -/
theorem entryIntoForceDate_eq : entryIntoForceDate = ⟨2022, 7, 5⟩ := by decide

/-- Art. 33, second paragraph, and Art. 32: application, and repeal of Regulation 1053/2013,
    from 1 October 2022. -/
def applicationDate : Date := ⟨2022, 10, 1⟩

/-- Art. 31(1): the first programmes are established by 1 December 2022. -/
def firstProgrammesDue : Date := ⟨2022, 12, 1⟩

/-- Art. 31(1): the first programmes start on 1 February 2023. -/
def firstProgrammesStart : Date := ⟨2023, 2, 1⟩

/-- Art. 31(3) and Art. 32: the rules governing a stage of an evaluation. -/
inductive Rules where
  /-- Regulation (EU) No 1053/2013. -/
  | reg1053_2013
  /-- This Regulation. -/
  | reg2022_922
  deriving DecidableEq, Repr

/-- Art. 31(3), first sentence: the adoption of reports and recommendations for an evaluation
    carried out on `d` follows Regulation 1053/2013 if `d` is before 1 February 2023. -/
def reportRules (d : Date) : Rules :=
  if d < firstProgrammesStart then .reg1053_2013 else .reg2022_922

/-- Art. 31(3), second sentence: follow-up and monitoring, from the action plan on, always
    follow this Regulation. -/
def followUpRules (_d : Date) : Rules := .reg2022_922

/-- Art. 31(1): the first programmes start two months after their deadline. -/
theorem first_programmes_gap : firstProgrammesDue.addMonths 2 = firstProgrammesStart := by decide

/-! ## Forms of evaluation and monitoring (Arts. 3(3), 4 and 5) -/

/-- Art. 4(1)(a) to (d): the forms of evaluation. -/
inductive Form where
  /-- Art. 4(1)(a) and 2(2): first-time evaluation. -/
  | firstTime
  /-- Art. 4(1)(b) and 2(3): periodic evaluation. -/
  | periodic
  /-- Art. 4(1)(c) and 2(4): unannounced evaluation. -/
  | unannounced
  /-- Art. 4(1)(d) and 2(5): thematic evaluation. -/
  | thematic
  deriving DecidableEq, Repr

/-- Arts. 2(3) to (5), 12 and 13: whether the form is in the programmes. -/
def Form.programmed : Form → Bool
  | .unannounced => false
  | _ => true

/-- Art. 5(a) to (c): the monitoring activities. -/
inductive Monitoring where
  /-- Art. 5(a): review of action plans and follow-up reports. -/
  | reviewOfPlans
  /-- Art. 5(b) and 2(7): revisit. -/
  | revisit
  /-- Art. 5(c) and 2(8): verification visit. -/
  | verificationVisit
  deriving DecidableEq, Repr

/-- Art. 4(3)(a) to (c): grounds for an unannounced evaluation ("in particular"). -/
inductive UnannouncedGround where
  /-- Art. 4(3)(a): the acquis applicable at internal borders. -/
  | internalBorders
  /-- Art. 4(3)(b): emerging or systemic problems. -/
  | systemicProblems
  /-- Art. 4(3)(c): serious neglect, including serious fundamental rights violations. -/
  | seriousNeglect
  deriving DecidableEq, Repr

/-- Art. 3(3), first subparagraph: who adopts the recommendations. -/
inductive Adopter where
  /-- The Commission, in its implementing act adopting the report (Art. 20(4)). -/
  | commission
  /-- The Council, by implementing decision. -/
  | council
  deriving DecidableEq, Repr

/-- Arts. 3(3), 20(4) and (5), 22(4), 23(1) and 24: the Council adopts recommendations for
    serious deficiencies, first-time and thematic evaluations, and contested reports; otherwise
    the Commission's report carries them. -/
def adopter (f : Form) (seriousDeficiency contested : Bool) : Adopter :=
  if seriousDeficiency || contested then .council
  else match f with
    | .firstTime => .council
    | .thematic => .council
    | _ => .commission

/-- Art. 3(3): a serious deficiency always goes to the Council. -/
theorem serious_to_council (f : Form) (c : Bool) : adopter f true c = .council := rfl

/-! ## Programming (Arts. 8, 12, 13 and 14) -/

/-- Art. 8(1) and (2): the Frontex risk analyses for year `y + 1` are due by 31 August of
    year `y`. -/
def riskAnalysisDue (y : Nat) : Date := ⟨y, 8, 31⟩

/-- Art. 8(2), second subparagraph: at least 10 border sections, 10 crossing points and 10 return
    sites. -/
def unannouncedRecommendationsOk (sections crossingPoints returnSites : Nat) : Bool :=
  decide (10 ≤ sections) && decide (10 ≤ crossingPoints) && decide (10 ≤ returnSites)

/-- Art. 12(1): the multiannual programme covers 7 years. -/
def cycleYears : Nat := 7

/-- Art. 12(1): established on `established`, it is in time for a period starting on `start` if at
    least 8 months before. -/
def multiannualInTime (established start : Date) : Bool :=
  decide (established.addMonths 8 ≤ start)

/-- Art. 12(1), second subparagraph: each Member State undergoes exactly one periodic evaluation
    per cycle. -/
def periodicCountOk (periodicEvaluations : Nat) : Bool := periodicEvaluations == 1

/-- Art. 13(1): the annual programme for year `y` is due by 15 November of year `y - 1`. -/
def annualProgrammeDue (y : Nat) : Date := ⟨y - 1, 11, 15⟩

/-- Art. 14(3): the questionnaire for evaluations in year `y` is sent by 1 July of `y - 1`. -/
def questionnaireSentBy (y : Nat) : Date := ⟨y - 1, 7, 1⟩

/-- Art. 14(3), second subparagraph: replies by 31 October of the same year. -/
def questionnaireRepliesBy (y : Nat) : Date := ⟨y - 1, 10, 31⟩

/-- Arts. 8, 13 and 14: for any year, the risk analysis precedes the annual programme, and the
    replies precede it too (compared on the calendar key). -/
theorem programming_order (y : Nat) :
    (riskAnalysisDue (y - 1)).key < (annualProgrammeDue y).key ∧
      (questionnaireRepliesBy y).key < (annualProgrammeDue y).key ∧
      (questionnaireSentBy y).key < (questionnaireRepliesBy y).key := by
  simp only [riskAnalysisDue, annualProgrammeDue, questionnaireRepliesBy, questionnaireSentBy,
    Date.key]
  omega

/-! ## Experts and teams (Arts. 16 to 18 and 29) -/

/-- Art. 17(4): the end of the 6 weeks to designate experts, from the invitation. -/
def designationDeadline (hol : List Date) (invited : Date) : Nat :=
  periodEnd hol invited (.weeks 6)

/-- Art. 17(8): the Commission confirms the selection within 1 week of the designation. -/
def selectionDeadline (hol : List Date) (designated : Date) : Nat :=
  periodEnd hol designated (.weeks 1)

/-- Art. 17(8): Member States are informed of the selection within 1 month of the pool's
    establishment. -/
def selectionInfoDeadline (hol : List Date) (poolEstablished : Date) : Nat :=
  periodEnd hol poolEstablished (.months 1)

/-- Art. 18(1) and (2), Art. 16(2): the composition of a team. -/
structure Team where
  /-- Art. 18(1): Commission representatives. -/
  commissionReps : Nat
  /-- Art. 18(1): Member State experts. -/
  memberStateExperts : Nat
  /-- Art. 18(2): the number of experts employed by the evaluated Member State. -/
  expertsFromEvaluatedState : Nat := 0
  /-- Art. 16(2): trainee experts. -/
  trainees : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 18(1) and (2), Art. 16(2): the team complies: at most two Commission representatives, at
    least three Member State experts for a visit, no expert of the evaluated Member State, at most
    one trainee expert (only in a periodic evaluation). -/
def Team.ok (t : Team) (visit periodic : Bool) : Bool :=
  decide (t.commissionReps ≤ 2) && (!visit || decide (3 ≤ t.memberStateExperts)) &&
    t.expertsFromEvaluatedState == 0 && decide (t.trainees ≤ (if periodic then 1 else 0))

/-- Art. 18(1): a valid visiting team has at least five members only if it has two Commission
    representatives; in any case at least three. -/
theorem team_at_least_three (t : Team) (p : Bool) (h : t.ok true p = true) :
    3 ≤ t.commissionReps + t.memberStateExperts := by
  simp only [Team.ok, Bool.and_eq_true, decide_eq_true_eq, Bool.not_true, Bool.false_or] at h
  omega

/-- Art. 18(2): an expert from the evaluated Member State always makes the team non-compliant. -/
theorem no_own_expert (t : Team) (v p : Bool) (h : 0 < t.expertsFromEvaluatedState) :
    t.ok v p = false := by
  simp only [Team.ok]
  have : (t.expertsFromEvaluatedState == 0) = false := by
    cases hx : t.expertsFromEvaluatedState with
    | zero => omega
    | succ n => rfl
  simp [this]

/-- Art. 18(1), second subparagraph: for revisits and verification visits, the Commission and
    Member States strive for at least half of the Member State experts to be the same. -/
def continuityTargetMet (sameExperts memberStateExperts : Nat) : Bool :=
  decide (memberStateExperts ≤ 2 * sameExperts)

/-- Art. 18(3) and (4): the invitation on `invited` is in time for an activity starting on `start`:
    no later than 10 weeks before (announced) or 2 weeks before (unannounced). -/
def invitationInTime (unannounced : Bool) (invited start : Date) : Bool :=
  decide (invited.addDays (if unannounced then 14 else 70) ≤ start)

/-- Art. 18(3) and (4): the reply is in time: within 1 week (as hours, 168) or 72 hours. -/
def replyInTime (unannounced : Bool) (hoursAfterInvitation : Nat) : Bool :=
  decide (hoursAfterInvitation ≤ (if unannounced then 72 else 168))

/-- Art. 18(6): a trainee expert is announced at least 6 weeks before the evaluation. -/
def traineeInTime (announced start : Date) : Bool := decide (announced.addDays 42 ≤ start)

/-- Art. 18(8): the Commission must seek experts from outside the pool when, on `d`, fewer
    experts than required are confirmed and `d` is 6 weeks (1 week for unannounced visits) or
    less before the start. -/
def outsidePoolCallDue (unannounced : Bool) (confirmed required : Nat) (d start : Date) : Bool :=
  decide (confirmed < required) &&
    decide (start ≤ d.addDays (if unannounced then 7 else 42))

/-! ## Notice of visits (Art. 19) -/

/-- Art. 19(3) and (4): the kind of visit. -/
inductive Visit where
  /-- Art. 19(3): announced visit. -/
  | announced
  /-- Art. 19(4), first sentence: unannounced visit (24 hours' notice). -/
  | unannounced
  /-- Art. 19(4), second sentence: unannounced visit to the internal borders. -/
  | unannouncedInternalBorders
  /-- Art. 19(4), third sentence: unannounced, substantiated serious fundamental rights
      violations. -/
  | unannouncedFundamentalRights
  /-- Art. 19(4), fourth sentence: verification visit. -/
  | verification
  deriving DecidableEq, Repr

/-- Art. 19(3) and (4): the minimum notice in hours (0: no notice needed). An announced visit
    needs 6 weeks (1008 hours). -/
def Visit.minNoticeHours : Visit → Nat
  | .announced => 6 * 7 * 24
  | .unannounced => 24
  | _ => 0

/-- Art. 19(4), second sentence: unannounced visits to the internal borders take place without
    prior notification (a notice is not given). -/
def Visit.noticeForbidden : Visit → Bool
  | .unannouncedInternalBorders => true
  | _ => false

/-- Art. 19(3) and (4): the notice given complies. -/
def Visit.noticeOk (v : Visit) (noticeHours : Option Nat) : Bool :=
  match noticeHours with
  | none => v.minNoticeHours == 0
  | some h => !v.noticeForbidden && decide (v.minNoticeHours ≤ h)

/-- Art. 19(4): an unannounced visit to the internal borders without notice complies. -/
theorem internal_borders_no_notice : Visit.unannouncedInternalBorders.noticeOk none = true := rfl

/-! ## Reports and recommendations (Art. 20) -/

/-- Art. 20(1) and 22(2): the facts about the reporting stage. -/
structure ReportFacts where
  /-- The last day of the evaluation activity. -/
  activityEnd : Date
  /-- Art. 22: a serious deficiency was identified. -/
  seriousDeficiency : Bool := false
  deriving DecidableEq, Repr

/-- Art. 20(1), fourth subparagraph, and Art. 22(2): the draft report is due within 4 weeks of the
    end of the activity, or 2 weeks for a serious deficiency. -/
def draftDeadline (hol : List Date) (r : ReportFacts) : Nat :=
  periodEnd hol r.activityEnd (.days (if r.seriousDeficiency then 14 else 28))

/-- Art. 20(1) and 22(2): the evaluated Member State comments within 2 weeks of receipt, or 10
    working days for a serious deficiency. -/
def commentsDeadline (hol : List Date) (serious : Bool) (received : Date) : Nat :=
  if serious then addWorkingDays hol received.toDays 10
  else periodEnd hol received (.weeks 2)

/-- Arts. 20(1) and 22(2): a requested drafting meeting is held within 5 working days of the
    receipt of the comments. -/
def draftingMeetingDeadline (hol : List Date) (commentsReceived : Date) : Nat :=
  addWorkingDays hol commentsReceived.toDays 5

/-- Art. 20(5): a contestation is in time within 10 working days from the drafting meeting. -/
def contestationDeadline (hol : List Date) (meeting : Date) : Nat :=
  addWorkingDays hol meeting.toDays 10

/-- Art. 20(4) and (5), Art. 23(1): the report (or the separate proposal to the Council) is
    adopted no later than 4 months after the end of the activity. Art. 22(3): for a serious
    deficiency with imperative urgency, no later than 6 weeks. -/
def adoptionDeadline (hol : List Date) (activityEnd : Date) (urgentSerious : Bool) : Nat :=
  if urgentSerious then periodEnd hol activityEnd (.weeks 6)
  else periodEnd hol activityEnd (.months 4)

/-- Art. 20(4), third subparagraph: transmission to the Parliament and the Council within 14
    days of adoption. -/
def transmissionDeadline (hol : List Date) (adopted : Date) : Nat :=
  periodEnd hol adopted (.days 14)

/-- Art. 20(3)(a) to (c): the assessment of a finding. -/
inductive Finding where
  /-- Art. 20(3)(a). -/
  | bestPractice
  /-- Art. 20(3)(b). -/
  | improvementNecessary
  /-- Art. 20(3)(c) and 2(9). -/
  | nonCompliant
  deriving DecidableEq, Repr

/-- Art. 2(10): a serious deficiency rests on at least one non-compliant finding, with a risk to
    fundamental rights or a significant negative impact (an input). -/
def seriousDeficiency (findings : List Finding) (fundamentalRightsOrImpact : Bool) : Bool :=
  findings.contains .nonCompliant && fundamentalRightsOrImpact

/-- Art. 2(10): without a non-compliant finding there is no serious deficiency. -/
theorem no_serious_without_noncompliant (fs : List Finding) (b : Bool)
    (h : fs.contains .nonCompliant = false) : seriousDeficiency fs b = false := by
  simp only [seriousDeficiency, h, Bool.false_and]

/-- Art. 20(5): a timely contestation strips the Commission's report of its recommendations. -/
def reportHasRecommendations (contestedInTime : Bool) : Bool := !contestedInTime

/-! ## Action plans and follow-up (Arts. 21 to 23) -/

/-- Arts. 21(1), 22(6) and 23(3): the action plan is due within 2 months of the report or the
    Council recommendations (ordinary track), within 1 month of the Council recommendations
    (serious deficiency); for a first-time evaluation no period is set (`none`). -/
def actionPlanDeadline (hol : List Date) (f : Form) (serious : Bool) (adopted : Date) :
    Option Nat :=
  if serious then some (periodEnd hol adopted (.months 1))
  else match f with
    | .firstTime => none
    | _ => some (periodEnd hol adopted (.months 2))

/-- Arts. 21(2), 22(6) and 23(3): the Commission reviews the plan within 1 month of submission
    (2 weeks for a serious deficiency). -/
def reviewDeadline (hol : List Date) (serious : Bool) (submitted : Date) : Nat :=
  if serious then periodEnd hol submitted (.weeks 2)
  else periodEnd hol submitted (.months 1)

/-- Arts. 21(2) and 22(6): a revised plan is due within 1 month of the review (2 weeks for a
    serious deficiency). -/
def revisedPlanDeadline (hol : List Date) (serious : Bool) (reviewReceived : Date) : Nat :=
  if serious then periodEnd hol reviewReceived (.weeks 2)
  else periodEnd hol reviewReceived (.months 1)

/-- Arts. 21(3) and 23(3): the `n`-th progress report is due `6n` months after the notice of
    receipt of the review (another frequency may be required, and for a serious deficiency the
    Council sets it, Art. 22(4)). -/
def progressReportDue (reviewReceived : Date) (n : Nat) : Date := reviewReceived.addMonths (6 * n)

/-- Art. 22(4): the Commission presents its proposal within 6 weeks of the report's adoption;
    the Council adopts recommendations within 1 month of receipt. Art. 22(5): for a serious threat
    to public policy or internal security, or a systematic fundamental rights risk, the Council
    strives to adopt within 2 weeks. -/
def councilDeadline (hol : List Date) (proposalReceived : Date) (seriousThreat : Bool) : Nat :=
  if seriousThreat then periodEnd hol proposalReceived (.weeks 2)
  else periodEnd hol proposalReceived (.months 1)

/-- Art. 22(4), second subparagraph: the Commission's proposal after a serious deficiency. -/
def seriousProposalDeadline (hol : List Date) (reportAdopted : Date) : Nat :=
  periodEnd hol reportAdopted (.weeks 6)

/-- Art. 22(7): the revisit after a serious deficiency takes place no later than 1 year from
    the evaluation activity. -/
def revisitDue (activity : Date) : Date := activity.addMonths 12

/-- Art. 23(6): a Member State applying the acquis in full is evaluated within 1 year of full
    application. -/
def postAccessionEvaluationDue (fullApplication : Date) : Date := fullApplication.addMonths 12

/-- Arts. 22(9) and 23(5): closure of the action plan after a serious deficiency or a first-time
    evaluation needs a verification visit and a Council implementing decision; otherwise the
    Commission closes it (Art. 21(3)). -/
def closureNeedsCouncil (f : Form) (serious : Bool) : Bool :=
  serious || f == .firstTime

/-- Arts. 21 to 24: the follow-up track of an evaluation. -/
inductive Track where
  /-- Art. 21: ordinary follow-up of periodic and unannounced evaluations. -/
  | ordinary
  /-- Art. 22: serious deficiency. -/
  | seriousDeficiency
  /-- Art. 23(1) to (6): first-time evaluation. -/
  | firstTime
  /-- Art. 24: thematic evaluation, following Art. 23(1) to (3) only. -/
  | thematic
  deriving DecidableEq, Repr

/-- Arts. 21 to 24: Art. 22 overrides the other tracks when a serious deficiency is found
    (Art. 24, second sentence, for thematic evaluations; Art. 22(1) in general). -/
def track (f : Form) (serious : Bool) : Track :=
  if serious then .seriousDeficiency
  else match f with
    | .firstTime => .firstTime
    | .thematic => .thematic
    | _ => .ordinary

/-- Art. 24: a thematic evaluation does not use Art. 23(4) to (6) (revisits on conditions and the
    post-accession evaluation). -/
def Track.usesArt23Paragraphs4to6 : Track → Bool
  | .firstTime => true
  | _ => false

/-- Arts. 22 and 24: a serious deficiency found in any evaluation puts it on the Art. 22 track. -/
theorem serious_track (f : Form) : track f true = .seriousDeficiency := rfl

/-! ## Comparison of the two tracks -/

/-- Art. 22(2): the draft report after a serious deficiency is never due later than the ordinary
    one. -/
theorem serious_draft_not_later (hol : List Date) (e : Date) :
    draftDeadline hol ⟨e, true⟩ ≤ draftDeadline hol ⟨e, false⟩ :=
  EuLaw.Migration.AsylumProcedure.periodEnd_days_le hol e (by simp)

end EuLaw.Migration.SchengenEvaluation
