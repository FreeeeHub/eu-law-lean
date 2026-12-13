import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Migration.AsylumProcedure

/-!
# Council Directive 2005/85/EC: the first Asylum Procedures Directive

Council Directive 2005/85/EC of 1 December 2005 on minimum standards on procedures in Member
States for granting and withdrawing refugee status, OJ L 326, 13.12.2005, p. 13,
ELI <http://data.europa.eu/eli/dir/2005/85/oj>, CELEX 32005L0085.

## Version used and legal status

Original text 32005L0085 (CELLAR); CELLAR records no consolidated version and no amending act.
The recitals and Annexes I to III were read.

* C-133/06 Parliament v Council (6 May 2008) annulled Art. 29(1) and (2) and Art. 36(3): the
  Council's power to adopt and amend the minimum common list of safe countries of origin and
  the common list of European safe third countries by qualified majority after consulting the
  Parliament. No list was ever adopted (`commonListsExist`). The annulled provisions are still
  printed in the CELLAR text.
* Directive 2013/32/EU (the recast) repealed the Directive "for the Member States bound by this
  Directive with effect from 21 July 2015" (Art. 53 of the recast); applications lodged before
  20 July 2015 stay governed by the law adopted under this Directive (Art. 52 of the recast).
  Ireland and the United Kingdom did not take part in the recast (its recital 58).
* Regulation (EU) 2024/1348, Art. 78(3): "To the extent that Council Directive 2005/85/EC
  continued to be binding upon Member States not bound by Directive 2013/32/EU, Directive
  2005/85/EC is repealed with effect from the date on which those Member States are bound by
  this Regulation"; Art. 79(3) and (4): applications lodged before that date stay under this
  Directive. Ireland is not bound by the Regulation at adoption (its recital 106, Art. 4a(1) of
  Protocol No 21, "without prejudice to Article 4 of that Protocol"); whether and when it becomes
  bound is a parameter (`irelandBound`).
* The United Kingdom took part (recital 32). Under Arts. 126 and 127 of the Withdrawal Agreement
  Union law applied to it until 31 December 2020; the model stops the Directive for it on
  1 January 2021 (applications lodged from that day).
* Denmark is not bound (recital 34).

Pending proposals were not checked: Regulation 2024/1348, modelled in
`EuLaw.Migration.AsylumProcedure`, replaces the Directive.

## Case law read and modelled

The operative parts of these judgments of the Court of Justice were read (CELLAR texts):

* C-133/06 Parliament v Council (6 May 2008): annulment of Arts. 29(1), (2) and 36(3).
* C-69/10 Samba Diouf (28 July 2011): Art. 39 does not require a separate action against the
  decision to use an accelerated procedure, provided its reasons can be reviewed in the action
  against the final decision (`separateActionNeeded`).
* C-175/11 H.I.D. and B.A. (31 January 2013): Art. 23(3) and (4) allow prioritising or
  accelerating categories defined by nationality or country of origin; the Irish system of
  appeals before the Refugee Appeals Tribunal or the High Court satisfies Art. 39
  (`accelerationGroundOk`).
* C-239/14 Tall (17 December 2015): Art. 39, read with Arts. 19(2) and 47 of the Charter, does
  not require suspensive effect for an appeal against a decision not to further examine a
  subsequent application (`suspensiveEffectRequired`).

## Assumptions

* Qualitative assessments are Boolean inputs meaning "established by the competent authority".
* Art. 44 "after 1 December 2007": applications lodged from 2 December 2007. Art. 52 of the
  recast leaves 20 July 2015 itself between "before 20 July 2015" and "after 20 July 2015 or an
  earlier date"; the model applies the recast from 20 July 2015, its transposition date
  (Art. 51(1) of the recast). The later rules of Art. 51(2) of the recast (Art. 31(3) to (5),
  from 20 July 2018) are not modelled.
* Art. 35(4) "four weeks" and Art. 23(2) "six months" are computed with Regulation 1182/71 from
  the day the application was made (that day not counted).
* An application "lodged" before a Member State is bound by Regulation 2024/1348 is one lodged
  before the binding date given as parameter.

Not modelled: Art. 1 (purpose), Art. 4 (responsible authorities), Art. 5 (more favourable
provisions), Art. 24 (specific procedures, a list of options), Art. 40 (challenge by public
authorities), Art. 41 (confidentiality); Arts. 2, 10, 11, 13, 14, 16, 21, 22 and 34 only in part.
-/

namespace EuLaw.Migration.AsylumProcedureDirective2005

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Arts. 42 to 45) -/

/-- Art. 45 (title of the act): adopted on 1 December 2005. -/
def adoptionDate : Date := ⟨2005, 12, 1⟩

/-- Art. 45: published in OJ L 326 of 13 December 2005. -/
def publicationDate : Date := ⟨2005, 12, 13⟩

/-- Art. 45: entry into force on the twentieth day following publication. -/
def entryIntoForceDate : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publicationDate none

/-- Art. 45: the Directive entered into force on 2 January 2006. -/
theorem entryIntoForceDate_eq : entryIntoForceDate = ⟨2006, 1, 2⟩ := by decide

/-- Art. 43, first paragraph, first sentence: transposition by 1 December 2007. -/
def transpositionDate : Date := ⟨2007, 12, 1⟩

/-- Art. 43, first paragraph, second sentence: transposition of Art. 15 by 1 December 2008. -/
def article15TranspositionDate : Date := ⟨2008, 12, 1⟩

/-- Art. 43: the deadline for Art. 15 (legal assistance) is twelve months later. -/
theorem article15_one_year_later : transpositionDate.addMonths 12 = article15TranspositionDate := by
  decide

/-- Art. 44: the national measures apply to applications lodged, and withdrawal procedures
    started, after 1 December 2007. -/
def appliesTo (lodgedOrStarted : Date) : Bool := decide (transpositionDate < lodgedOrStarted)

/-- Art. 42: the Commission's first report is due by 1 December 2009. -/
def firstReportDue : Date := ⟨2009, 12, 1⟩

/-- Art. 42: later reports follow at least every two years: an interval of `months` after the
    previous report complies if `months ≤ 24`. -/
def reportIntervalOk (months : Nat) : Bool := decide (months ≤ 24)

/-! ## The instrument governing an application (Arts. 44 and 46) -/

/-- Art. 53 of Directive 2013/32/EU: repeal for the Member States bound by the recast. -/
def recastRepealDate : Date := ⟨2015, 7, 21⟩

/-- Art. 52 of Directive 2013/32/EU: the recast applies to applications lodged from its
    transposition date, 20 July 2015 (see the assumptions). -/
def recastFirstApplication : Date := ⟨2015, 7, 20⟩

/-- Art. 79(2) and (3) of Regulation 2024/1348: application from 12 June 2026. -/
def regulationDate : Date := EuLaw.Migration.AsylumProcedure.applicationDate

/-- Arts. 126 and 127 of the Withdrawal Agreement: the first day after the transition period. -/
def ukEndDate : Date := ⟨2021, 1, 1⟩

/-- Art. 46 and recitals 32 to 34: the position of a State. -/
inductive Position where
  /-- Denmark: not bound (recital 34). -/
  | denmark
  /-- Ireland: took part (recital 33) and stayed out of the recast. -/
  | ireland
  /-- The United Kingdom: took part (recital 32), stayed out of the recast, left the Union. -/
  | unitedKingdom
  /-- Every other Member State: bound by the recast. -/
  | other
  deriving DecidableEq, Repr

/-- The instrument governing the procedure on an application. -/
inductive Instrument where
  /-- No Union instrument: Denmark, the United Kingdom after the transition period, or
      national law in force before Art. 44 applies. -/
  | none
  /-- National law adopted under this Directive. -/
  | dir2005_85
  /-- Directive 2013/32/EU. -/
  | dir2013_32
  /-- Regulation (EU) 2024/1348. -/
  | reg2024_1348
  deriving DecidableEq, Repr

/-- Art. 44, Art. 52 of Directive 2013/32/EU and Art. 79(3) and (4) of Regulation 2024/1348: the
    instrument governing an application lodged on `d` (or a withdrawal procedure started on
    `d`). `irelandBound` is the day Ireland becomes bound by the Regulation, if any. -/
def instrumentFor (irelandBound : Option Date) (p : Position) (d : Date) : Instrument :=
  if !appliesTo d then .none
  else match p with
    | .denmark => .none
    | .unitedKingdom => if d < ukEndDate then .dir2005_85 else .none
    | .ireland =>
      match irelandBound with
      | some b => if d < b then .dir2005_85 else .reg2024_1348
      | none => .dir2005_85
    | .other =>
      if d < recastFirstApplication then .dir2005_85
      else if d < regulationDate then .dir2013_32 else .reg2024_1348

/-- Art. 78(3) and 79(4) of Regulation 2024/1348: as long as Ireland is not bound by the
    Regulation, any application lodged there after 1 December 2007 follows this Directive. -/
theorem ireland_still_governed (d : Date) (h : appliesTo d = true) :
    instrumentFor none .ireland d = .dir2005_85 := by
  simp [instrumentFor, h]

/-- Recital 34: Denmark is never governed by the Directive. -/
theorem denmark_never (b : Option Date) (d : Date) : instrumentFor b .denmark d = .none := by
  unfold instrumentFor
  split <;> rfl

/-- Art. 52 of Directive 2013/32/EU: an application lodged in another Member State from
    20 July 2015 never follows this Directive. -/
theorem other_after_recast (b : Option Date) (d : Date) (h : recastFirstApplication ≤ d) :
    instrumentFor b .other d ≠ .dir2005_85 := by
  have h2 : ¬ d < recastFirstApplication := fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h' h)
  unfold instrumentFor
  by_cases ha : appliesTo d = true
  · simp only [ha, Bool.not_true, Bool.false_eq_true, ite_false, h2]
    split <;> simp
  · simp [ha]

/-- Art. 52 of Directive 2013/32/EU and Art. 53: the recast's first applications come one day
    before the repeal takes effect. -/
theorem recast_dates : recastFirstApplication.addDays 1 = recastRepealDate := by decide

/-! ## Access, right to remain and examination (Arts. 3 and 6 to 9) -/

/-- Art. 3(1) and (2): where an application is made. -/
inductive Place where
  /-- Art. 3(1): in the territory. -/
  | territory
  /-- Art. 3(1): at the border or in a transit zone. -/
  | borderOrTransit
  /-- Art. 3(2): diplomatic or territorial asylum at a representation of a Member State. -/
  | representation
  deriving DecidableEq, Repr

/-- Art. 3(1) and (2): the Directive applies to applications made in the territory, at the
    border or in transit zones, not to requests at representations. -/
def inScope : Place → Bool
  | .representation => false
  | _ => true

/-- Art. 6(2) and (3): an adult with legal capacity may apply on his or her own behalf; a
    dependant adult included in an application must consent, failing which he or she may apply
    separately. -/
def dependantIncluded (consent : Bool) : Bool := consent

/-- Art. 7(2): the exceptions to the right to remain. -/
inductive RemainException where
  /-- Arts. 32 and 34: a subsequent application will not be further examined. -/
  | subsequentNotExamined
  /-- Surrender to another Member State (European arrest warrant or otherwise). -/
  | surrenderToMemberState
  /-- Extradition to a third country. -/
  | extraditionToThirdCountry
  /-- Surrender to an international criminal court or tribunal. -/
  | internationalCourt
  deriving DecidableEq, Repr

/-- Art. 7(1) and (2): the applicant may remain until the first-instance decision, unless an
    exception applies (the right is not a residence permit). -/
def mayRemain (firstInstanceDecided : Bool) (exception : Option RemainException) : Bool :=
  !firstInstanceDecided && exception.isNone

/-- Art. 8(1): an application may not be rejected or excluded from examination solely because
    it was not made as soon as possible; Art. 23(4)(i) may still accelerate it. -/
def lateOnlyRejectionAllowed : Bool := false

/-- Art. 9(2): the facts on the written decision. -/
structure Decision where
  /-- Art. 9(1): given in writing. -/
  written : Bool := true
  /-- Art. 9(2): the application is rejected. -/
  rejected : Bool := false
  /-- Art. 9(2), second subparagraph: a status with the same rights as refugee status is
      granted. -/
  equivalentStatus : Bool := false
  /-- Art. 9(2), first subparagraph: reasons in fact and in law stated. -/
  reasonsStated : Bool := false
  /-- Art. 9(2): information on how to challenge given in writing. -/
  challengeInfo : Bool := false
  /-- Art. 9(2), third subparagraph: that information was provided at an earlier stage. -/
  challengeInfoEarlier : Bool := false
  deriving DecidableEq, Repr

/-- Art. 9(1) and (2): the decision meets the form requirements. -/
def Decision.formOk (d : Decision) : Bool :=
  d.written &&
    (!d.rejected ||
      ((d.reasonsStated || d.equivalentStatus) && (d.challengeInfo || d.challengeInfoEarlier)))

/-! ## Guarantees (Arts. 10 to 17) -/

/-- Art. 10(1)(b): interpreting is paid from public funds at least when the determining
    authority calls the applicant to an interview and communication needs it. -/
def interpreterPublicFunds (calledByAuthority communicationNeedsIt : Bool) : Bool :=
  calledByAuthority && communicationNeedsIt

/-- Art. 10(2): the guarantees of Art. 10(1) that apply equivalently in appeal procedures. -/
def appealGuarantees : List Char := ['b', 'c', 'd']

/-- Art. 12(2) and (3): the grounds on which the personal interview may be omitted. -/
inductive InterviewOmission where
  /-- Art. 12(2)(a): a positive decision is possible on the evidence. -/
  | positiveDecision
  /-- Art. 12(2)(b): a prior meeting to help complete the application. -/
  | priorMeeting
  /-- Art. 12(2)(c): unfounded after a complete examination, in an Art. 23(4)(a), (c), (g), (h)
      or (j) case. -/
  | unfoundedListedCase
  /-- Art. 12(3): not reasonably practicable, in particular unfit or unable to be interviewed. -/
  | notPracticable
  deriving DecidableEq, Repr

/-- Art. 12(5): the absence of the interview may not adversely affect the decision on the
    grounds of Art. 12(2)(b), (2)(c) and (3). -/
def InterviewOmission.noAdverseEffect : InterviewOmission → Bool
  | .positiveDecision => false
  | _ => true

/-- Art. 12(1): an interview opportunity is due before the decision unless an omission ground
    applies. -/
def interviewDue (omission : Option InterviewOmission) : Bool := omission.isNone

/-- Art. 15(3)(a) to (d): the limits national law may put on free legal assistance. -/
inductive LegalAidLimit where
  /-- Art. 15(3)(a): only before a court or tribunal at first appeal. -/
  | firstAppealOnly
  /-- Art. 15(3)(b): only for those lacking sufficient resources. -/
  | meansTest
  /-- Art. 15(3)(c): only through designated advisers. -/
  | designatedAdvisers
  /-- Art. 15(3)(d): only if the appeal is likely to succeed (not arbitrarily restricted). -/
  | meritsTest
  deriving DecidableEq, Repr

/-- Art. 15(2) and (3): the facts on a request for free legal assistance. -/
structure LegalAidRequest where
  /-- Art. 15(2): a negative decision by the determining authority. -/
  negativeDecision : Bool := true
  /-- Art. 15(2): requested. -/
  requested : Bool := true
  /-- Art. 15(3)(a): the procedure is an onward appeal or review. -/
  onwardAppeal : Bool := false
  /-- Art. 15(3)(b): the applicant has sufficient resources. -/
  sufficientResources : Bool := false
  /-- Art. 15(3)(c): the adviser chosen is not designated. -/
  nonDesignatedAdviser : Bool := false
  /-- Art. 15(3)(d): the appeal is not likely to succeed. -/
  unlikelyToSucceed : Bool := false
  deriving DecidableEq, Repr

/-- Art. 15(3): whether a national limit blocks the request. -/
def LegalAidRequest.blockedBy (r : LegalAidRequest) : LegalAidLimit → Bool
  | .firstAppealOnly => r.onwardAppeal
  | .meansTest => r.sufficientResources
  | .designatedAdvisers => r.nonDesignatedAdviser
  | .meritsTest => r.unlikelyToSucceed

/-- Art. 15(2) and (3): free legal assistance or representation is due on request after a
    negative decision, unless a limit adopted in national law (`limits`) blocks it. -/
def LegalAidRequest.due (r : LegalAidRequest) (limits : List LegalAidLimit) : Bool :=
  r.negativeDecision && r.requested && !limits.any r.blockedBy

/-- Art. 15(2): without national limits, a request after a negative decision always succeeds. -/
theorem legalAid_no_limits (r : LegalAidRequest) (h1 : r.negativeDecision = true)
    (h2 : r.requested = true) : r.due [] = true := by
  simp [LegalAidRequest.due, h1, h2]

/-- Art. 15(2) and (3): adding limits never creates a right. -/
theorem legalAid_limits_antitone (r : LegalAidRequest) (l : LegalAidLimit)
    (ls : List LegalAidLimit) (h : r.due (l :: ls) = true) : r.due ls = true := by
  simp only [LegalAidRequest.due, List.any_cons, Bool.and_eq_true, Bool.not_eq_true',
    Bool.or_eq_false_iff] at h ⊢
  exact ⟨h.1, h.2.2⟩

/-- Art. 17(2) and (3): the facts on an unaccompanied minor. -/
structure MinorFacts where
  /-- Art. 17(2)(a): will in all likelihood reach majority before the first-instance decision. -/
  majorityBeforeDecision : Bool := false
  /-- Art. 17(2)(b): has a free legal adviser able to fulfil the representative's tasks. -/
  freeAdviser : Bool := false
  /-- Art. 17(2)(c): is or has been married. -/
  married : Bool := false
  /-- Art. 17(3): age. -/
  age : Nat := 15
  /-- Art. 17(3): national law in force on 1 December 2005 allowed the exception for 16 and 17. -/
  law2005Exception : Bool := false
  /-- Art. 17(3): unable to pursue the application without a representative. -/
  unableAlone : Bool := false
  deriving DecidableEq, Repr

/-- Art. 17(1)(a), (2) and (3): a representative must be appointed. -/
def MinorFacts.representativeRequired (m : MinorFacts) : Bool :=
  !(m.majorityBeforeDecision || m.freeAdviser || m.married ||
    (m.law2005Exception && decide (16 ≤ m.age) && !m.unableAlone))

/-- Art. 17(5): the conditions of a medical age examination. -/
structure AgeExamination where
  /-- Art. 17(5)(a): informed beforehand, in a language understood, of method and
      consequences. -/
  informed : Bool := false
  /-- Art. 17(5)(b): consent of the minor or the representative. -/
  consent : Bool := false
  deriving DecidableEq, Repr

/-- Art. 17(5)(a) and (b): the examination may be used. -/
def AgeExamination.allowed (a : AgeExamination) : Bool := a.informed && a.consent

/-- Art. 17(5)(c): a rejection may not rest solely on a refusal of the examination. -/
def rejectionSolelyOnRefusalAllowed : Bool := false

/-! ## Other guarantees (Arts. 2, 11, 13, 14, 16, 21 and 22) -/

/-- Art. 2(c): an applicant is a person whose application has no final decision yet; Art. 2(d):
    a decision is final once no remedy under Chapter V lies against it. -/
def isApplicant (applied finalDecision : Bool) : Bool := applied && !finalDecision

/-- Art. 2(h): an unaccompanied minor is below 18 and not effectively in the care of a
    responsible adult. -/
def isUnaccompaniedMinor (age : Nat) (inCare : Bool) : Bool := decide (age < 18) && !inCare

/-- Art. 11(2)(a) to (f): the cooperation duties a Member State may impose. -/
inductive Duty where
  /-- Art. 11(2)(a): report or appear in person. -/
  | report
  /-- Art. 11(2)(b): hand over relevant documents such as passports. -/
  | handOverDocuments
  /-- Art. 11(2)(c): inform of the address and its changes. -/
  | address
  /-- Art. 11(2)(d): search of the person and items carried. -/
  | search
  /-- Art. 11(2)(e): photograph. -/
  | photograph
  /-- Art. 11(2)(f): recording of oral statements, after prior information. -/
  | recording
  deriving DecidableEq, Repr

/-- Art. 11(1) and (2)(f): a duty is allowed if necessary for processing; recording needs prior
    information of the applicant. -/
def Duty.allowed (necessary informedBeforehand : Bool) : Duty → Bool
  | .recording => necessary && informedBeforehand
  | _ => necessary

/-- Art. 13(1): family members are normally absent from the interview unless the determining
    authority considers their presence necessary. -/
def familyPresent (consideredNecessary : Bool) : Bool := consideredNecessary

/-- Art. 13(3)(b): the interview language need not be the preferred one if the applicant may
    reasonably be supposed to understand and communicate in another. -/
def interviewLanguageOk (preferred understoodAndCommunicates : Bool) : Bool :=
  preferred || understoodAndCommunicates

/-- Art. 14(3), third subparagraph: a refusal to approve the report does not prevent a
    decision. -/
def decisionPossibleAfterRefusal : Bool := true

/-- Art. 16(1): the adviser has access to the file information relevant to the appeal, unless
    disclosure would jeopardise national security, the security of sources or persons,
    investigative interests or international relations. -/
def adviserFileAccess (relevant jeopardises : Bool) : Bool := relevant && !jeopardises

/-- Art. 21(1)(b): UNHCR has access to information on an individual application only with the
    applicant's agreement; Art. 21(1)(a) and (c) apply without it. -/
def unhcrInfoAccess (applicantAgrees : Bool) : Bool := applicantAgrees

/-- Art. 22(a) and (b): information may not be disclosed to, or obtained from, the alleged
    actors of persecution in a way revealing the application. -/
def contactWithPersecutorAllowed (revealsApplication : Bool) : Bool := !revealsApplication

/-! ## Detention, withdrawal and abandonment (Arts. 18 to 20) -/

/-- Art. 18(1): detention for the sole reason of being an applicant is excluded. -/
def detentionAllowed (soleReasonIsApplication : Bool) : Bool := !soleReasonIsApplication

/-- Art. 18(2): a detained applicant has a speedy judicial review. -/
def speedyReviewRequired (detained : Bool) : Bool := detained

/-- Arts. 19 and 20(1): the outcomes after withdrawal or abandonment. -/
inductive WithdrawalOutcome where
  /-- Discontinue the examination. -/
  | discontinue
  /-- Reject the application. -/
  | reject
  /-- Art. 19(2): discontinue without a decision, with a notice in the file. -/
  | discontinueWithoutDecision
  deriving DecidableEq, Repr

/-- Art. 19(1) and (2): the outcome is allowed after an explicit withdrawal
    (`noDecisionOption`: the Member State uses Art. 19(2)). -/
def explicitOutcomeAllowed (noDecisionOption : Bool) : WithdrawalOutcome → Bool
  | .discontinueWithoutDecision => noDecisionOption
  | _ => true

/-- Art. 20(1)(a) and (b): the facts that may found an implicit withdrawal. -/
structure AbandonmentFacts where
  /-- Art. 20(1)(a): failed to give essential information or to attend the interview. -/
  failedToCooperate : Bool := false
  /-- Art. 20(1)(a): showed within a reasonable time that it was beyond his or her control. -/
  beyondControl : Bool := false
  /-- Art. 20(1)(b): absconded, or did not report or communicate within a reasonable time. -/
  absconded : Bool := false
  deriving DecidableEq, Repr

/-- Art. 20(1), second subparagraph: the Member State may assume implicit withdrawal. -/
def AbandonmentFacts.mayAssume (f : AbandonmentFacts) : Bool :=
  (f.failedToCooperate && !f.beyondControl) || f.absconded

/-- Art. 20(2): an applicant who reports again after a discontinuation may ask for the case to
    be reopened, unless the request is handled as a subsequent application (Arts. 32 and 34) or
    a national time limit for reopening has expired. -/
def reopeningRight (handledAsSubsequent timeLimitExpired : Bool) : Bool :=
  !handledAsSubsequent && !timeLimitExpired

/-! ## Examination procedure (Art. 23) -/

/-- Art. 23(2): the six-month mark, from the day the application was lodged (Regulation
    1182/71). -/
def sixMonthMark (hol : List Date) (lodged : Date) : Nat := periodEnd hol lodged (.months 6)

/-- Art. 23(2), second subparagraph: where no decision is taken within six months, the applicant
    is informed of the delay or, on request, of the expected time frame. -/
def delayInformationDue (hol : List Date) (lodged : Date) (decided : Option Date) : Bool :=
  match decided with
  | none => true
  | some d => decide (sixMonthMark hol lodged < d.toDays)

/-- Art. 23(4)(a) to (o): the grounds for prioritising or accelerating an examination. -/
inductive AccelerationGround where
  /-- Art. 23(4)(a): only irrelevant or minimally relevant issues. -/
  | irrelevantIssues
  /-- Art. 23(4)(b): clearly does not qualify. -/
  | clearlyNotRefugee
  /-- Art. 23(4)(c)(i): safe country of origin. -/
  | safeCountryOfOrigin
  /-- Art. 23(4)(c)(ii): safe third country. -/
  | safeThirdCountry
  /-- Art. 23(4)(d): misled the authorities on identity or nationality. -/
  | misled
  /-- Art. 23(4)(e): another application with other personal data. -/
  | otherPersonalData
  /-- Art. 23(4)(f): no identity established, or documents destroyed in bad faith. -/
  | noIdentity
  /-- Art. 23(4)(g): inconsistent, contradictory, improbable or insufficient representations. -/
  | unconvincing
  /-- Art. 23(4)(h): subsequent application without relevant new elements. -/
  | subsequentNoNewElements
  /-- Art. 23(4)(i): failed without reasonable cause to apply earlier. -/
  | late
  /-- Art. 23(4)(j): applied merely to delay or frustrate removal. -/
  | delayRemoval
  /-- Art. 23(4)(k): failed to comply with obligations. -/
  | obligations
  /-- Art. 23(4)(l): unlawful entry or stay without presenting himself or herself. -/
  | unlawfulEntry
  /-- Art. 23(4)(m): danger to national security or public order, or forcibly expelled. -/
  | danger
  /-- Art. 23(4)(n): refuses fingerprinting. -/
  | fingerprints
  /-- Art. 23(4)(o): unmarried minor after the parents' rejection without new elements. -/
  | minorAfterParents
  deriving DecidableEq, Repr

/-- Art. 12(2)(c): the Art. 23(4) points on which the interview may be omitted for an
    unfounded application. -/
def AccelerationGround.interviewOmissible : AccelerationGround → Bool
  | .irrelevantIssues => true
  | .safeCountryOfOrigin => true
  | .safeThirdCountry => true
  | .unconvincing => true
  | .subsequentNoNewElements => true
  | .delayRemoval => true
  | _ => false

/-- Art. 28(2): the points on which an unfounded application may be manifestly unfounded:
    Art. 23(4)(b) and the unfounded cases with points (a) and (c) to (o), that is every point. -/
def AccelerationGround.manifestlyUnfoundedBasis : AccelerationGround → Bool
  | _ => true

/-- Art. 23(3) and (4) with C-175/11 H.I.D. (operative part 1): Member States may prioritise or
    accelerate, in compliance with Chapter II, on the listed grounds, on likely well-founded or
    special needs cases, or for categories defined by nationality or country of origin. -/
def accelerationGroundOk (chapterIIRespected : Bool) (ground : Option AccelerationGround)
    (likelyWellFounded specialNeeds nationalityCategory : Bool) : Bool :=
  chapterIIRespected &&
    (ground.isSome || likelyWellFounded || specialNeeds || nationalityCategory)

/-! ## Inadmissibility and safe countries (Arts. 25 to 31 and 36) -/

/-- Art. 25(2)(a) to (g): the grounds of inadmissibility. -/
inductive Inadmissibility where
  /-- Art. 25(2)(a): another Member State granted refugee status. -/
  | statusElsewhere
  /-- Art. 25(2)(b): first country of asylum (Art. 26). -/
  | firstCountryOfAsylum
  /-- Art. 25(2)(c): safe third country (Art. 27). -/
  | safeThirdCountry
  /-- Art. 25(2)(d): an equivalent status granted on other grounds. -/
  | equivalentStatus
  /-- Art. 25(2)(e): allowed to remain on other grounds protecting against refoulement pending
      a status determination under point (d). -/
  | protectedPending
  /-- Art. 25(2)(f): an identical application after a final decision. -/
  | identicalApplication
  /-- Art. 25(2)(g): a dependant who consented under Art. 6(3) without separate facts. -/
  | dependantNoSeparateFacts
  deriving DecidableEq, Repr

/-- Art. 26: the facts on a first country of asylum. -/
structure FirstCountryFacts where
  /-- Art. 26(a): recognised there as a refugee and can still avail himself of that
      protection. -/
  recognised : Bool := false
  /-- Art. 26(b): otherwise sufficient protection, including non-refoulement. -/
  sufficientProtection : Bool := false
  /-- Art. 26, last subparagraph: will be re-admitted. -/
  readmitted : Bool := false
  deriving DecidableEq, Repr

/-- Art. 26: the country is a first country of asylum for the applicant. -/
def FirstCountryFacts.applies (f : FirstCountryFacts) : Bool :=
  (f.recognised || f.sufficientProtection) && f.readmitted

/-- Art. 27(1) and (2): the facts on a safe third country. -/
structure SafeThirdFacts where
  /-- Art. 27(1)(a): life and liberty not threatened for a Convention reason. -/
  noThreat : Bool := false
  /-- Art. 27(1)(b): non-refoulement respected. -/
  nonRefoulement : Bool := false
  /-- Art. 27(1)(c): prohibition of removal to torture or ill-treatment respected. -/
  noRemovalToTorture : Bool := false
  /-- Art. 27(1)(d): refugee status can be requested and protection received. -/
  canRequestStatus : Bool := false
  /-- Art. 27(2)(a): a connection making it reasonable to go there. -/
  connection : Bool := false
  /-- Art. 27(4): the third country admits the applicant. -/
  admitted : Bool := true
  deriving DecidableEq, Repr

/-- Art. 27(1) and (2)(a): the concept may be applied to the applicant. -/
def SafeThirdFacts.applies (s : SafeThirdFacts) : Bool :=
  s.noThreat && s.nonRefoulement && s.noRemovalToTorture && s.canRequestStatus && s.connection

/-- Art. 27(4): if the third country refuses entry, the applicant gets access to a procedure
    under Chapter II. -/
def SafeThirdFacts.accessToProcedure (s : SafeThirdFacts) : Bool := !s.admitted

/-- Art. 27(1): one missing principle prevents the concept. -/
theorem safeThird_needs_nonRefoulement (s : SafeThirdFacts) (h : s.nonRefoulement = false) :
    s.applies = false := by
  simp [SafeThirdFacts.applies, h]

/-- Arts. 29(1), (2) and 36(3), annulled by C-133/06: no minimum common list of safe countries
    of origin and no common list of European safe third countries exists. -/
def commonListsExist : Bool := false

/-- Art. 29(4), (5) and (7): a suspension of the Art. 31(2) obligation starts on the day after
    the Council decision or the notification and ends after three months unless the Commission
    proposes the withdrawal first. Without a common list (C-133/06) it has no object; the rule is
    kept for completeness. -/
def suspensionEnd (requested : Date) : Date := (requested.addDays 1).addMonths 3

/-- Art. 30(2) and (3): the national designation methods. -/
inductive Designation where
  /-- Art. 30(1): designation of a country in accordance with Annex II. -/
  | annexII
  /-- Art. 30(2): legislation in force on 1 December 2005 with the lower test of Art. 30(2). -/
  | legacyCountry
  /-- Art. 30(3): legacy designation of part of a country or for a group. -/
  | legacyPartOrGroup
  deriving DecidableEq, Repr

/-- Art. 30(2) and (3): legacy designations need national legislation in force on
    1 December 2005. -/
def Designation.allowed (lawOn1Dec2005 : Bool) : Designation → Bool
  | .annexII => true
  | _ => lawOn1Dec2005

/-- Art. 31(1): the facts on a safe country of origin for a particular applicant. -/
structure SafeOriginFacts where
  /-- Art. 31(1): the country is designated (Art. 30; Art. 29 annulled). -/
  designated : Bool := false
  /-- Art. 31(1)(a): national of that country. -/
  national : Bool := false
  /-- Art. 31(1)(b): stateless and formerly habitually resident there. -/
  statelessResident : Bool := false
  /-- Art. 31(1), last subparagraph: serious grounds submitted against safety. -/
  seriousGrounds : Bool := false
  deriving DecidableEq, Repr

/-- Art. 31(1): after an individual examination, the country is safe for the applicant. -/
def SafeOriginFacts.safeFor (s : SafeOriginFacts) : Bool :=
  s.designated && (s.national || s.statelessResident) && !s.seriousGrounds

/-- Art. 31(2): the duty to consider the application unfounded concerns countries on the Art. 29
    list; with that list annulled, it never arises. -/
def mustBeUnfounded (s : SafeOriginFacts) : Bool := commonListsExist && s.safeFor

/-- Art. 31(2) with C-133/06: the obligation is void without a common list. -/
theorem no_mandatory_unfounded (s : SafeOriginFacts) : mustBeUnfounded s = false := rfl

/-- Art. 36(2): the criteria of a European safe third country. -/
structure EuropeanSafeThirdFacts where
  /-- Art. 36(2)(a): ratified and observes the Geneva Convention without geographical
      limitation. -/
  geneva : Bool := false
  /-- Art. 36(2)(b): an asylum procedure prescribed by law. -/
  asylumProcedure : Bool := false
  /-- Art. 36(2)(c): ratified and observes the ECHR, including effective remedies. -/
  echr : Bool := false
  /-- Art. 36(7): designated by national legislation in force on 1 December 2005. -/
  legacyNationalDesignation : Bool := false
  deriving DecidableEq, Repr

/-- Art. 36(2) and (7): the concept may be applied. Art. 36(2)(d) (Council designation) cannot be
    met, as Art. 36(3) was annulled; Art. 36(7) applies "until the Council has adopted the
    common list", that is without end. -/
def EuropeanSafeThirdFacts.applies (e : EuropeanSafeThirdFacts) : Bool :=
  e.geneva && e.asylumProcedure && e.echr && (commonListsExist || e.legacyNationalDesignation)

/-- Art. 36(2)(d) and (7) with C-133/06: without a national designation of 1 December 2005, the
    European safe third country concept never applies. -/
theorem european_needs_legacy (e : EuropeanSafeThirdFacts)
    (h : e.legacyNationalDesignation = false) : e.applies = false := by
  simp [EuropeanSafeThirdFacts.applies, commonListsExist, h]

/-- Art. 28(1) and (2): the outcome of a merits examination. -/
inductive MeritsOutcome where
  /-- Art. 28(1): established that the applicant does not qualify. -/
  | unfounded
  /-- Art. 28(2): manifestly unfounded, where defined in national legislation. -/
  | manifestlyUnfounded
  /-- The applicant qualifies. -/
  | founded
  deriving DecidableEq, Repr

/-- Art. 28(1) and (2): the outcome given whether the applicant qualifies, whether an Art. 23(4)
    circumstance applies, and whether national law defines manifestly unfounded applications. -/
def meritsOutcome (qualifies : Bool) (ground : Option AccelerationGround)
    (nationalDefinition : Bool) : MeritsOutcome :=
  if qualifies then .founded
  else if ground.isSome && nationalDefinition then .manifestlyUnfounded
  else .unfounded

/-- Art. 28(1): an applicant who qualifies is never found unfounded. -/
theorem qualifies_founded (g : Option AccelerationGround) (n : Bool) :
    meritsOutcome true g n = .founded := rfl

/-! ## Subsequent applications (Arts. 32 to 34) -/

/-- Art. 32(3) to (6): the facts on a subsequent application in the specific procedure. -/
structure SubsequentFacts where
  /-- Art. 32(3): new elements or findings arose or were presented. -/
  newElements : Bool := false
  /-- Art. 32(4): they significantly add to the likelihood of qualifying. -/
  significantlyAdd : Bool := false
  /-- Art. 32(5): other national reasons to reopen. -/
  otherReasons : Bool := false
  /-- Art. 32(6): the Member State uses the no-fault condition. -/
  noFaultCondition : Bool := false
  /-- Art. 32(6): the applicant could not, through no fault of his own, raise them earlier. -/
  noFault : Bool := true
  deriving DecidableEq, Repr

/-- Art. 32(3) to (6): the subsequent application is further examined under Chapter II. -/
def SubsequentFacts.furtherExamined (s : SubsequentFacts) : Bool :=
  ((s.newElements && s.significantlyAdd) || s.otherReasons) && (!s.noFaultCondition || s.noFault)

/-- Art. 32(4): new elements that do not significantly add are not enough (absent other
    reasons). -/
theorem not_significant_not_examined (s : SubsequentFacts) (h1 : s.significantlyAdd = false)
    (h2 : s.otherReasons = false) : s.furtherExamined = false := by
  simp [SubsequentFacts.furtherExamined, h1, h2]

/-- Art. 33: the specific procedure may be used for a later application of an applicant who,
    intentionally or through gross negligence, failed to go to a reception centre or to appear. -/
def failureToAppearProcedure (intentionalOrGrossNegligence : Bool) : Bool :=
  intentionalOrGrossNegligence

/-- Art. 34(1): the guarantees of Art. 10(1) apply in the preliminary examination. -/
def preliminaryGuarantees : List Char := ['a', 'b', 'c', 'd', 'e']

/-! ## Border procedures (Art. 35) -/

/-- Art. 35(4): the end of the four weeks from the application at the border (Regulation
    1182/71). -/
def borderDeadline (hol : List Date) (made : Date) : Nat := periodEnd hol made (.weeks 4)

/-- Art. 35(4): without a decision within four weeks, the applicant is granted entry to have
    the application processed under the other provisions. -/
def entryGranted (hol : List Date) (made : Date) (decided : Option Date) : Bool :=
  match decided with
  | none => true
  | some d => decide (borderDeadline hol made < d.toDays)

/-- Art. 35(4): the four weeks are at least 28 days. -/
theorem borderDeadline_ge (hol : List Date) (made : Date) :
    made.toDays + 28 ≤ borderDeadline hol made :=
  lastDay_le_periodEnd hol made (.weeks 4)

/-- Art. 35(2): the derogating border procedure is allowed only where no Art. 35(1) procedure
    exists and the laws in force on 1 December 2005 provided for it. -/
def derogatingBorderAllowed (article35_1Exists lawOn1Dec2005 : Bool) : Bool :=
  !article35_1Exists && lawOn1Dec2005

/-- Art. 35(3)(a) to (f): the guarantees in the derogating border procedure. -/
structure BorderGuarantees where
  /-- Art. 35(3)(a): allowed to remain at the border or in the transit zone. -/
  remain : Bool := false
  /-- Art. 35(3)(b): immediately informed of rights and obligations. -/
  informed : Bool := false
  /-- Art. 35(3)(c): an interpreter where necessary. -/
  interpreter : Bool := false
  /-- Art. 35(3)(d): interviewed before the decision. -/
  interviewed : Bool := false
  /-- Art. 35(3)(e): can consult a legal adviser. -/
  legalAdviser : Bool := false
  /-- Art. 35(3)(f): a representative for an unaccompanied minor, unless Art. 17(2) or (3). -/
  minorRepresented : Bool := false
  deriving DecidableEq, Repr

/-- Art. 35(3): all guarantees are met. -/
def BorderGuarantees.ok (g : BorderGuarantees) : Bool :=
  g.remain && g.informed && g.interpreter && g.interviewed && g.legalAdviser && g.minorRepresented

/-! ## Withdrawal of refugee status (Arts. 37 and 38) -/

/-- Art. 37: an examination to withdraw may start when new elements or findings give reasons
    to reconsider. -/
def withdrawalMayStart (newElements : Bool) : Bool := newElements

/-- Art. 38(4): the status may lapse by law, without the guarantees of Art. 38(1) to (3), on
    cessation under Art. 11(1)(a) to (d) of Directive 2004/83/EC or on unequivocal
    renunciation. -/
inductive LapseGround where
  /-- Art. 11(1)(a) to (d) of Directive 2004/83/EC: re-availment, re-acquisition, new
      nationality, re-establishment. -/
  | voluntaryCessation
  /-- Art. 11(1)(e) or (f) of Directive 2004/83/EC: change of circumstances. -/
  | changeOfCircumstances
  /-- Unequivocal renunciation. -/
  | renunciation
  /-- Art. 14(3) or (4) of Directive 2004/83/EC: exclusion, misrepresentation, danger. -/
  | otherWithdrawal
  deriving DecidableEq, Repr

/-- Art. 38(4): whether a Member State may let the status lapse by law. -/
def LapseGround.mayLapse : LapseGround → Bool
  | .voluntaryCessation => true
  | .renunciation => true
  | _ => false

/-- Art. 38(1) to (3): the guarantees apply unless the status lapses by law under Art. 38(4)
    (`lapseUsed`: the Member State uses that option). -/
def withdrawalGuaranteesApply (g : LapseGround) (lapseUsed : Bool) : Bool :=
  !(lapseUsed && g.mayLapse)

/-- Art. 38(4) and recital 26: a withdrawal for a change of circumstances always carries the
    guarantees. -/
theorem change_keeps_guarantees (u : Bool) :
    withdrawalGuaranteesApply .changeOfCircumstances u = true := by
  simp [withdrawalGuaranteesApply, LapseGround.mayLapse]

/-! ## The right to an effective remedy (Art. 39) -/

/-- Art. 39(1)(a) to (e): the decisions open to a remedy before a court or tribunal. -/
inductive Contested where
  /-- Art. 39(1)(a): a decision on the application, including on merits. -/
  | decisionOnApplication
  /-- Art. 39(1)(a)(i): inadmissibility under Art. 25(2). -/
  | inadmissibility
  /-- Art. 39(1)(a)(ii): a decision at the border under Art. 35(1). -/
  | borderDecision
  /-- Art. 39(1)(a)(iii): no examination under Art. 36. -/
  | noExaminationArt36
  /-- Art. 39(1)(b): refusal to reopen after discontinuation (Arts. 19 and 20). -/
  | refusalToReopen
  /-- Art. 39(1)(c): no further examination of a subsequent application (Arts. 32 and 34). -/
  | subsequentNotExamined
  /-- Art. 39(1)(d): refusal of entry under Art. 35(2). -/
  | entryRefused
  /-- Art. 39(1)(e): withdrawal of refugee status under Art. 38. -/
  | statusWithdrawn
  /-- C-69/10 Samba Diouf: the choice to use an accelerated procedure. -/
  | accelerationChoice
  deriving DecidableEq, Repr

/-- Art. 39(1): the contested decision falls under the list. -/
def Contested.listed : Contested → Bool
  | .accelerationChoice => false
  | _ => true

/-- Art. 39 with C-69/10 Samba Diouf: no separate action is needed against the choice of the
    accelerated procedure if its reasons are reviewable in the action against the final
    decision. -/
def separateActionNeeded (c : Contested) (reviewableInFinal : Bool) : Bool :=
  c.listed || !reviewableInFinal

/-- Art. 39(3)(a) with C-239/14 Tall: suspensive effect is not required for an appeal against a
    decision not to further examine a subsequent application; for other decisions, it depends on
    national rules in line with international obligations (an input). -/
def suspensiveEffectRequired (c : Contested) (requiredByNationalRules : Bool) : Bool :=
  match c with
  | .subsequentNotExamined => false
  | _ => requiredByNationalRules

/-- Art. 39(5): an applicant with a status equivalent to refugee status has an effective remedy
    even where the court finds the remedy inadmissible or unlikely to succeed for insufficient
    interest. -/
def insufficientInterestOk (equivalentStatus : Bool) : Bool := equivalentStatus

/-- Art. 39(1) with C-69/10: every listed decision needs its own remedy. -/
theorem listed_needs_remedy (c : Contested) (h : c.listed = true) (r : Bool) :
    separateActionNeeded c r = true := by
  simp [separateActionNeeded, h]

/-- Art. 39 with C-239/14 Tall: never required for a refusal to examine a subsequent
    application. -/
theorem tall (r : Bool) : suspensiveEffectRequired .subsequentNotExamined r = false := rfl

end EuLaw.Migration.AsylumProcedureDirective2005
