import EuLawLean.Social.UnemploymentFamilyProcedure

/-!
# Tests: unemployment and family benefits procedure of Regulation (EC) No 987/2009
  (Arts. 54 to 61, former Art. 70)

Concrete cases checked at build time. Amounts are illustrative monthly amounts in euros, not
actual national figures; the public holidays are assumed for the examples. "Basic Regulation"
means Regulation (EC) No 883/2004.
-/

namespace EuLaw.Social.UnemploymentFamilyProcedureTests

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social.UnemploymentFamilyProcedure

/-! ## Versions (Art. 94a(1), Art. 97) -/

-- On 12 December 2026 the earlier text applies everywhere.
#guard versionOn ⟨2026, 12, 12⟩ == .current
#guard transitionalVersion ⟨2026, 11, 20⟩ ⟨2026, 12, 12⟩ .FR false == .current
-- Art. 94a(1): an application made in France on 10 October 2028 keeps the earlier Art. 56 in
-- December 2029.
#guard transitionalVersion ⟨2028, 10, 10⟩ ⟨2029, 12, 1⟩ .FR false == .current
-- An application made on 5 November 2028 falls under the new text.
#guard transitionalVersion ⟨2028, 11, 5⟩ ⟨2028, 12, 1⟩ .FR false == .reformed
-- The boundary: an application on 1 November 2028 is still "before" 2 November 2028.
#guard transitionalVersion ⟨2028, 11, 1⟩ ⟨2030, 1, 1⟩ .DE false == .current
#guard transitionalVersion ⟨2028, 11, 2⟩ ⟨2028, 11, 2⟩ .DE false == .reformed
-- Art. 97, third paragraph: Luxembourg as last competent Member State keeps the earlier text.
#guard transitionalVersion ⟨2028, 11, 5⟩ ⟨2028, 12, 1⟩ .LU false == .current
#guard transitionalVersion ⟨2031, 11, 10⟩ ⟨2031, 11, 10⟩ .LU false == .reformed
-- Fourth paragraph: with a notified prolongation, until 2 November 2033.
#guard transitionalVersion ⟨2031, 11, 10⟩ ⟨2031, 11, 10⟩ .LU true == .current
-- Art. 56a: not yet on 12 December 2026; from 2 November 2028, but not for Luxembourg.
#guard art56aBinds ⟨2026, 12, 12⟩ .FR false == false
#guard art56aBinds ⟨2028, 12, 1⟩ .FR false == true
#guard art56aBinds ⟨2028, 12, 1⟩ .LU false == false
#guard art56aBinds ⟨2031, 11, 3⟩ .LU false == true
-- Art. 56a(1): a frontier worker residing in Belgium, last employed in France, unemployed in
-- 2029: the French and Belgian authorities cooperate on the follow-up. In 2027 Art. 56a does not
-- apply yet. With Luxembourg as competent State in 2029, no cooperation under Art. 56a.
def beFr : Art56aCase := { residence := .BE, competent := .FR, underArt65 := true }
#guard art56aCooperatingStates ⟨2029, 2, 1⟩ false beFr == [.FR, .BE]
#guard art56aCooperatingStates ⟨2027, 2, 1⟩ false beFr == []
#guard art56aCooperatingStates ⟨2029, 2, 1⟩ false { beFr with competent := .LU } == []
-- Art. 56a(2): the person has access to EURES in France and in Belgium; access to the
-- cross-border support services where they exist, here in Belgium only.
#guard euresAccessStates ⟨2029, 2, 1⟩ false beFr == [.FR, .BE]
#guard crossBorderSupportDue ⟨2029, 2, 1⟩ false beFr (· == .BE) .BE
#guard !crossBorderSupportDue ⟨2029, 2, 1⟩ false beFr (· == .BE) .FR
-- A person not covered by Art. 65 of the basic Regulation: no duty under Art. 56a(2).
#guard euresAccessStates ⟨2029, 2, 1⟩ false { beFr with underArt65 := false } == []

/-! ## Art. 54 -/

-- Para. 1: Art. 12(1) applies to Art. 61 of the basic Regulation today, to Art. 60a later.
#guard aggregationProvision (versionOn ⟨2026, 12, 12⟩) == .art61
#guard aggregationProvision (versionOn ⟨2028, 11, 2⟩) == .art60a
-- A career in Poland, Germany, Poland, then France (competent): France contacts Germany and
-- Poland once each.
#guard institutionsToContact .FR [.PL, .DE, .PL, .FR] == [.DE, .PL]
-- Para. 2: a frontier worker received 3200 in Luxembourg; the institution of residence takes it
-- into account, here under an assumed ceiling of 3000 of its legislation.
#guard referenceIncome 3200 none == 3200
#guard referenceIncome 3200 (some 3000) == 3000
-- Para. 3: competent France, spouse in France, two children in Poland: three members count...
#guard familyMembersCounted .FR [.FR, .PL, .PL] (fun _ => false) == 3
-- ...unless another person in Poland receives unemployment benefits calculated on the family.
#guard familyMembersCounted .FR [.FR, .PL, .PL] (fun s => s == .PL) == 1

/-! ## Art. 54a (from 2 November 2028) -/

-- Not applicable on 12 December 2026.
#guard art54aInvestigatingState (versionOn ⟨2026, 12, 12⟩) .NL == none
-- A person whose most recent period (two weeks) was in the Netherlands, before that in Belgium:
-- the Dutch institution investigates; a claim made in Belgium is forwarded.
#guard art54aInvestigatingState .reformed .NL == some .NL
#guard art54aForwarded .reformed .NL .BE == true
#guard art54aForwarded .reformed .NL .NL == false
-- The initial date of 3 December 2028 applies, though forwarded on 10 December.
#guard art54aClaimDate ⟨2028, 12, 3⟩ (some ⟨2028, 12, 10⟩) == ⟨2028, 12, 3⟩
-- Para. 2: the Belgian month is evident: document sent; otherwise Belgium is contacted first.
#guard art54aStep false true == .sendDocument
#guard art54aStep false false == .contactThenSend
#guard art54aStep true false == .conditionsMet

/-! ## Art. 55 -/

-- Para. 1: today the document is required for Art. 64 or Art. 65a of the basic Regulation.
#guard documentRequiredFor (versionOn ⟨2026, 12, 12⟩) == [.art64, .art65a]
#guard documentRequiredFor .reformed == [.art64, .art64a_2, .art65_4]
#guard mutatisMutandis .current == .art65a_3
#guard mutatisMutandis .reformed == .art64a_1
#guard (documentContents .current).contains .registrationPeriod
#guard !(documentContents .reformed).contains .registrationPeriod

-- A person stops being available to the French employment services on Thursday 3 December 2026
-- and goes to Belgium; retention of three months (Art. 64(1)(c) in its version applicable until
-- 1 November 2028).
def toBelgium : Departure :=
  { ceasedAvailable := ⟨2026, 12, 3⟩, informedBefore := true, retentionMonths := 3,
    registeredOn := some ⟨2026, 12, 10⟩, documentProvided := true }

-- Seven days: Thursday 10 December 2026.
#guard registrationDeadline toBelgium == ⟨2026, 12, 10⟩
#guard registeredInTime toBelgium
-- Registered in time: covered from 3 December.
#guard coveredFrom toBelgium == some ⟨2026, 12, 3⟩
-- Registered on 11 December: late, covered only from 11 December.
#guard coveredFrom { toBelgium with registeredOn := some ⟨2026, 12, 11⟩ } == some ⟨2026, 12, 11⟩
-- An extension of the period to ten days in an exceptional case covers the late registration.
#guard coveredFrom { toBelgium with registeredOn := some ⟨2026, 12, 11⟩, registrationDays := 10 }
  == some ⟨2026, 12, 3⟩
-- Not informed before departure: not covered at all.
#guard coveredFrom { toBelgium with informedBefore := false } == none
-- The retention period ends on 3 March 2027.
#guard retentionEnd toBelgium == ⟨2027, 3, 3⟩

-- Christmas: ceased on Friday 18 December 2026; the seventh day, Friday 25 December, is an
-- (assumed) public holiday, followed by the weekend: the time limit ends on Monday 28 December.
def christmas : Departure :=
  { toBelgium with
    ceasedAvailable := ⟨2026, 12, 18⟩, holidays := [⟨2026, 12, 25⟩]
    registeredOn := some ⟨2026, 12, 28⟩ }
#guard registrationDeadline christmas == ⟨2026, 12, 28⟩
#guard registeredInTime christmas

-- Para. 2: informed but without the document: the Belgian institution contacts the French one.
#guard destinationContactsCompetent { toBelgium with documentProvided := false }
#guard !destinationContactsCompetent toBelgium
-- Para. 4: monthly follow-up on request today, always from 2 November 2028.
#guard monthlyFollowUpDue (versionOn ⟨2026, 12, 12⟩) false == false
#guard monthlyFollowUpDue (versionOn ⟨2026, 12, 12⟩) true == true
#guard monthlyFollowUpDue (versionOn ⟨2028, 12, 1⟩) false == true

/-! ## Arts. 56 and 57 -/

-- Earlier version, person registered in both States.
#guard art56Duties .current true ==
  [.personInformsPayingState, .payingServicesSendOnRequest, .lastStateInformsOnArt64]
-- New version, person registered only in the Member State providing the benefits.
#guard art56Duties .reformed false ==
  [.competentInformsPerson, .institutionsExchange, .residenceReportsOnRequest]
-- Para. 2: missing an appointment in the other State does not affect the benefits.
#guard failureAffectsBenefits false true == false
#guard failureAffectsBenefits true false == true

-- Art. 57(2): a frontier worker living in Belgium and wholly unemployed after working in France.
def frontier : UnemployedPerson :=
  { date := ⟨2026, 12, 12⟩, residence := .BE, competent := .FR, kind := .wholly,
    frontierWorker := true }
-- Under Art. 65 of the basic Regulation Belgium pays; under a special scheme for civil servants
-- France pays.
#guard unemploymentPayer false frontier == .BE
#guard unemploymentPayer true frontier == .FR
#guard art56Applies true == false

/-! ## Former Art. 70 -/

-- Today a request can be made, unless France and Belgium agreed otherwise (Art. 65(8)).
#guard reimbursementRequestable
  (transitionalVersion ⟨2026, 11, 20⟩ ⟨2026, 12, 12⟩ .FR false) false
#guard !reimbursementRequestable .current true
-- Last payment on 10 March 2027: half-year ends on 30 June 2027, request by Thursday
-- 30 December 2027; on the other reading, by 31 December 2027.
#guard requestDeadline [] ⟨2027, 3, 10⟩ == ⟨2027, 12, 30⟩
#guard requestDeadlineNextHalfYear ⟨2027, 3, 10⟩ == ⟨2027, 12, 31⟩
-- Second half-year: both readings give Wednesday 30 June 2027.
#guard requestDeadline [] ⟨2026, 10, 20⟩ == ⟨2027, 6, 30⟩
#guard requestDeadlineNextHalfYear ⟨2026, 10, 20⟩ == ⟨2027, 6, 30⟩
#guard mustBeConsidered [] ⟨2027, 3, 10⟩ ⟨2027, 12, 30⟩
#guard !mustBeConsidered [] ⟨2027, 3, 10⟩ ⟨2028, 1, 3⟩
-- A claim introduced on 15 January 2027 is paid by Monday 31 July 2028; interest from 1 August.
#guard paymentDeadline [] ⟨2027, 1, 15⟩ == ⟨2028, 7, 31⟩
#guard interestFrom [] ⟨2027, 1, 15⟩ == ⟨2028, 8, 1⟩
-- Maximum: Belgium and the Netherlands are both in Annex 5 (average); France is not.
#guard maximumReimbursement .BE .NL 4500 3900 == 3900
#guard maximumReimbursement .FR .BE 4500 3900 == 4500
-- Belgium paid 4800 over three months, the maximum is 3900.
#guard reimbursed 4800 3900 == 3900

/-! ## Art. 58 -/

-- Germany 510, Austria 420 for the family, priority not established by the children's
-- residence, both on the basis of an activity: Germany pays 510 and receives 255 from Austria.
#guard art58Payer (.DE, 510) (.AT, 420) == (.DE, 510)
#guard art58Reimbursement .activity 510 420 == 255
#guard art58NetCost .activity 510 420 == 255
-- Austria's share is capped at its own amount: 600 against 200.
#guard art58Reimbursement .activity 600 200 == 200
-- Rights based on pensions: no sharing.
#guard art58Reimbursement .pension 600 200 == 0

/-! ## Art. 59 -/

-- The competence moves from Germany to France on 15 March 2027: Germany pays March, France from
-- 1 April.
#guard familyPayerOn ⟨2027, 3, 15⟩ .DE .FR ⟨2027, 3, 31⟩ == .DE
#guard familyPayerOn ⟨2027, 3, 15⟩ .DE .FR ⟨2027, 4, 1⟩ == .FR
#guard cessationDate ⟨2027, 3, 15⟩ == ⟨2027, 4, 1⟩
-- A change on 1 March: France pays the whole of March.
#guard familyPayerOn ⟨2027, 3, 1⟩ .DE .FR ⟨2027, 3, 1⟩ == .FR
#guard cessationDate ⟨2027, 3, 1⟩ == ⟨2027, 3, 1⟩
-- A change in December: payment by the other institution from 1 January.
#guard cessationDate ⟨2026, 12, 15⟩ == ⟨2027, 1, 1⟩

/-! ## Art. 60 -/

-- One parent works in Luxembourg, the other in France where the children live. The application
-- is made in Luxembourg on 1 February 2027; Luxembourg is applicable but not by priority
-- (Art. 68(1)(b)(i)), takes a provisional decision and forwards the application, received in
-- France on Monday 8 February 2027. Family amounts: Luxembourg 600, France 250.
def lu : FamilyApplication :=
  { first := .LU, other := .FR, submitted := ⟨2027, 2, 1⟩, assessment := .notPriority,
    received := ⟨2027, 2, 8⟩, childrenResidence := .FR, firstAmount := 600, otherAmount := 250 }

-- France must take a position by Thursday 8 April 2027 (two months from the receipt, not from
-- the date of the application, which counts as its date of claim under Art. 68(3)(b)).
#guard positionDeadline lu == ⟨2027, 4, 8⟩
-- While the time limit runs, Luxembourg pays the differential supplement 350, France nothing
-- (Art. 68(3)(a) of the basic Regulation; stated reading).
#guard stage lu ⟨2027, 3, 1⟩ == .awaitingPosition
#guard payments lu ⟨2027, 3, 1⟩ == ⟨350, 0⟩
-- Silence on 8 April: still running. On 9 April the provisional decision applies: France pays
-- 250, Luxembourg the supplement of 350; the family receives 600.
#guard stage lu ⟨2027, 4, 8⟩ == .awaitingPosition
#guard stage lu ⟨2027, 4, 9⟩ == .provisionalDecisionApplies
#guard payments lu ⟨2027, 4, 9⟩ == ⟨350, 250⟩
-- France agrees on 1 March: the decision applies from then.
#guard stage { lu with position := some (.agrees, ⟨2027, 3, 1⟩) } ⟨2027, 3, 2⟩
  == .provisionalDecisionApplies
-- France disagrees on 1 March: difference of views; the institution of the children's residence
-- (France) pays its benefits provisionally (Art. 6(2)); Luxembourg pays nothing meanwhile (stated
-- reading).
#guard stage { lu with position := some (.disagrees, ⟨2027, 3, 1⟩) } ⟨2027, 3, 2⟩
  == .differenceOfViews
#guard payments { lu with position := some (.disagrees, ⟨2027, 3, 1⟩) } ⟨2027, 3, 2⟩ == ⟨0, 250⟩
-- A disagreement on 12 April comes too late.
#guard stage { lu with position := some (.disagrees, ⟨2027, 4, 12⟩) } ⟨2027, 4, 15⟩
  == .provisionalDecisionApplies
-- Children living in Luxembourg: the Luxembourg institution pays 600 provisionally.
#guard payments { lu with position := some (.disagrees, ⟨2027, 3, 1⟩), childrenResidence := .LU }
  ⟨2027, 3, 2⟩ == ⟨600, 0⟩
-- Para. 2: the application is made in France, which has priority: France pays 250 and, after
-- forwarding, Luxembourg the supplement of 350.
def fr : FamilyApplication :=
  { lu with
    first := .FR, other := .LU, assessment := .priority
    firstAmount := 250, otherAmount := 600 }
#guard payments fr ⟨2027, 3, 1⟩ == ⟨250, 350⟩
-- No supplement where it is not due (Art. 68(2), last sentence, of the basic Regulation).
#guard payments { lu with supplementDue := false } ⟨2027, 4, 9⟩ == ⟨0, 250⟩

-- Para. 4 with Art. 6(3): a difference of views arising on 31 January 2027 may go to the
-- Administrative Commission from 28 February 2027 (stated reading; otherwise 1 March);
-- referred on 1 March, it seeks reconciliation by
-- Wednesday 1 September 2027.
#guard earliestReferral ⟨2027, 1, 31⟩ == ⟨2027, 2, 28⟩
#guard reconciliationDeadline [] ⟨2027, 3, 1⟩ == ⟨2027, 9, 1⟩
-- Para. 5: Luxembourg paid 600 a month provisionally but finally owes only its supplement of 350:
-- it reclaims 250 a month from France.
#guard ultimatelyResponsible false true 600 250 == 350
#guard excessToReclaim 600 (ultimatelyResponsible false true 600 250) == 250
-- Art. 73: identified on 15 March 2027, settlement started in 2027: statement by Tuesday 15 June
-- 2027 (three months); for a settlement started on 2 December 2028, six months, by Monday
-- 4 June 2029.
#guard statementDeadline [] ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ == ⟨2027, 6, 15⟩
#guard statementDeadline [] ⟨2028, 12, 2⟩ ⟨2028, 12, 4⟩ == ⟨2029, 6, 4⟩
-- Para. 1: the other parent applies because the entitled parent does not. For a child born on
-- 3 March 2029, not for a child-raising benefit of Annex XIII, Part I (Art. 68b of the basic
-- Regulation); for a child born on 20 May 2027 the earlier Chapter 8 still applies (Art. 87b(7)).
#guard applicationTakenIntoAccount ⟨2027, 5, 20⟩ .otherParent false true
#guard !applicationTakenIntoAccount ⟨2029, 3, 3⟩ .otherParent false true
#guard applicationTakenIntoAccount ⟨2029, 3, 3⟩ .otherParent false false
#guard !applicationTakenIntoAccount ⟨2027, 5, 20⟩ .guardian true false

/-! ## Art. 61 -/

-- The deceased worked 200 months in Austria, 120 in Germany, 60 in France, 300 in Italy; the
-- legislation with priority (Belgium) gives no orphans' benefit. Italy is assumed not to provide
-- such a benefit. Forwarding order: Austria, Germany, France.
def career : List OrphanLegislation :=
  [ { state := .DE, periods := 120, providesOrphanBenefits := true, rightAcquired := false },
    { state := .AT, periods := 200, providesOrphanBenefits := true, rightAcquired := false },
    { state := .FR, periods := 60, providesOrphanBenefits := true, rightAcquired := true },
    { state := .IT, periods := 300, providesOrphanBenefits := false, rightAcquired := false } ]
#guard (forwardingOrder career).map (·.state) == [.AT, .DE, .FR]
-- The right is acquired only in France, the shortest: referral back down to France.
#guard orphanBenefitState .BE false career == some .FR
-- If the right is also acquired in Austria, Austria pays.
#guard orphanBenefitState .BE false (career.map fun l =>
  if l.state == .AT then { l with rightAcquired := true } else l) == some .AT
-- Belgium itself grants the benefit: no forwarding.
#guard orphanBenefitState .BE true career == some .BE

end EuLaw.Social.UnemploymentFamilyProcedureTests
