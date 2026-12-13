import EuLawLean.Social.ImplementingGeneralProvisions

/-!
# Tests: general provisions of Regulation (EC) No 987/2009 (Arts. 1 to 11, 12(1), (2))

Concrete cases checked at build time. Amounts are illustrative monthly amounts in euros, not
actual national figures; periods are in months. Weekdays: 15 January 2027 is a Friday,
1 March 2027 a Monday, 6 November 2028 a Monday. No public holidays unless stated.
-/

namespace EuLaw.Social.ImplementingGeneralProvisionsTests

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social.ImplementingGeneralProvisions

/-! ## Dates of application -/

-- Art. 97, second paragraph, point (1): the first stage applies from 1 November 2026.
#guard firstStageApplies ⟨2026, 10, 31⟩ == false
#guard firstStageApplies ⟨2026, 11, 1⟩ == true
-- Point (2): the second stage from 2 November 2028; on 12 December 2026 the old text applies.
#guard versionOn ⟨2026, 12, 12⟩ == .current
#guard versionOn ⟨2028, 11, 2⟩ == .reformed

/-! ## Art. 1(2)(ea) and (eb): fraud and business trip -/

def falseDeclaration : Conduct := { intentional := true, aim := .obtainBenefits, unlawful := true }

-- A deliberately false declaration of residence to obtain family benefits, after 1 November
-- 2026: fraud.
#guard isFraud ⟨2026, 12, 12⟩ falseDeclaration == some true
-- The same act in 2025: no definition in the implementing Regulation yet.
#guard isFraud ⟨2025, 6, 1⟩ falseDeclaration == none
-- An honest mistake in the same declaration is not fraud.
#guard isFraud ⟨2026, 12, 12⟩ { falseDeclaration with intentional := false } == some false
-- Deliberately under-declaring pay to avoid contributions is fraud.
#guard isFraud ⟨2027, 3, 1⟩ { falseDeclaration with aim := .avoidContributions } == some true

def conference : Trip :=
  { limitedInTime := true, businessInterest := true, purpose := .eventOrConference }

-- A researcher attends a three-day conference abroad: a business trip.
#guard isBusinessTrip ⟨2027, 5, 10⟩ conference == true
-- Training at the parent company: a business trip.
#guard isBusinessTrip ⟨2027, 5, 10⟩ { conference with purpose := .training } == true
-- Installing machines sold to a client is a provision of services: not a business trip.
#guard isBusinessTrip ⟨2027, 5, 10⟩ { conference with purpose := .services } == false
-- Delivering goods: not a business trip.
#guard isBusinessTrip ⟨2027, 5, 10⟩ { conference with purpose := .goodsDelivery } == false
-- Before 1 November 2026 the notion did not exist.
#guard isBusinessTrip ⟨2026, 10, 1⟩ conference == false

/-! ## Art. 1(1) and (2)(a) to (f): the other definitions -/

-- Art. 1(1): "basic Regulation" is Regulation 883/2004; "member of the family" keeps the
-- definition of the basic Regulation; "liaison body" is defined in the implementing Regulation.
#guard CoordinationRegulation.basic.yearNumber == (2004, 883)
#guard Art1Term.basicTerm.definedIn == .basic
#guard Art1Term.liaisonBody.definedIn == .implementing

-- A national gateway with an electronic contact point, address routing and software routing
-- with human checks: an access point. Without the intelligent routing it is not one.
def gateway : RoutingEntity :=
  { electronicContactPoint := true, addressRouting := true, intelligentRouting := true }
#guard isAccessPoint gateway == true
#guard isAccessPoint { gateway with intelligentRouting := false } == false

-- A pension fund designated by the ministry for old-age benefits, answering requests and doing
-- the Title IV tasks: a liaison body. Not designated by the competent authority: not one.
def fund : CandidateBody :=
  { designatedByCompetentAuthority := true, branches := 1, answersRequests := true,
    titleIVTasks := true }
#guard isLiaisonBody fund == true
#guard isLiaisonBody { fund with designatedByCompetentAuthority := false } == false
#guard isLiaisonBody { fund with branches := 0 } == false

-- A structured certificate of periods on paper is a document; once in the electronic
-- exchange format between Member States it is a Structured Electronic Document.
def periodsCertificate : DataSet :=
  { structuredForExchange := true, requiredForOperation := true, interStateFormat := false,
    electronicMedium := false }
#guard isDocument periodsCertificate == true
#guard isStructuredElectronicDocument periodsCertificate == false
#guard isStructuredElectronicDocument { periodsCertificate with interStateFormat := true } == true
-- A free-text letter that cannot be exchanged electronically as structured data: no document.
#guard isDocument { periodsCertificate with structuredForExchange := false } == false

-- Data sent over a fibre network by a server: transmission by electronic means; a scanned
-- file mailed on a USB stick by post: not.
#guard isElectronicTransmission ⟨true, .optical⟩ == true
#guard isElectronicTransmission ⟨true, .physical⟩ == false
#guard auditBoardArticle == 74

/-! ## Art. 2: exchanges between institutions -/

-- A pensioner living in France files a claim on 3 March 2027 with the French institution,
-- whereas the institution designated is German; Germany receives it on 2 May 2027. The claim is
-- forwarded, and its date for the German institution is 3 March 2027.
def wrongPlace : Submission :=
  { submittedIn := .FR, designatedIn := .DE, submittedOn := ⟨2027, 3, 3⟩,
    receivedOn := ⟨2027, 5, 2⟩ }
#guard mustForward wrongPlace == true
#guard bindingDate wrongPlace == ⟨2027, 3, 3⟩
#guard mustForward { wrongPlace with designatedIn := .FR } == false
-- Art. 2(3), last sentence: a national rule treating silence as a refusal does not apply when the
-- delay comes from the late forwarding.
#guard deemedDecision true true == false
#guard deemedDecision true false == true
-- Art. 2(4): via the liaison body, the time limit runs from its receipt.
#guard responseLimitStart true ⟨2027, 4, 1⟩ ⟨2027, 4, 9⟩ == ⟨2027, 4, 1⟩
#guard responseLimitStart false ⟨2027, 4, 1⟩ ⟨2027, 4, 9⟩ == ⟨2027, 4, 9⟩
-- Art. 2(2a): from 1 November 2026, bulk comparison of pension records to detect deaths, if
-- necessary and proportionate.
#guard verificationExchangeAllowed ⟨2026, 12, 12⟩ true true == true
#guard verificationExchangeAllowed ⟨2026, 12, 12⟩ true false == false
#guard verificationExchangeAllowed ⟨2026, 9, 1⟩ true true == false
-- Art. 2(6): a suspension based on a data match alone, with no remedy, is not lawful.
#guard exchangeDecisionLawful true false == false

/-! ## Art. 3: persons concerned and institutions -/

#guard oldArt3_3Applies ⟨2026, 10, 31⟩ == true
#guard oldArt3_3Applies ⟨2026, 11, 1⟩ == false
-- A refusal that does not state the time limit for appeal is incomplete.
def refusal : DecisionNotice :=
  { refusal := true, statesReasons := true, statesRemedies := true, statesAppealPeriods := false,
    notifiedDirectlyOrViaLiaison := true, copyToOtherInstitutions := true }
#guard noticeComplete refusal == false
#guard noticeComplete { refusal with statesAppealPeriods := true } == true
-- An award need not state remedies under Art. 3(4).
#guard noticeComplete { refusal with refusal := false } == true

-- Art. 3(1): a Member State that publishes information on the changes but offers no user
-- friendly service has not met its duty.
#guard art3_1Met ⟨true, false⟩ == false
#guard art3_1Met ⟨true, true⟩ == true
-- Art. 3(2): a frontier worker must send the payslips needed to determine the applicable
-- legislation; nothing is required for a purpose outside the list.
#guard personMustForward .applicableLegislation true == true
#guard personMustForward .other true == false
-- Art. 3(4), first subparagraph: national law sets 30 days, ending on 14 April 2027. A
-- certificate issued on 14 April is in time, on 15 April it is late.
#guard issuedInTime (some ⟨2027, 4, 14⟩) ⟨2027, 4, 14⟩ == true
#guard issuedInTime (some ⟨2027, 4, 14⟩) ⟨2027, 4, 15⟩ == false

/-! ## Art. 4: format and method of exchanging data -/

-- Two institutions exchange a Structured Electronic Document over the secure network, through
-- the national access point: compliant.
def viaGateway : DataExchange :=
  { sender := .institution, receiver := .liaisonBody, transmission := ⟨true, .wires⟩,
    route := .viaAccessPoint gateway, secureFramework := true }
#guard art4_2Compliant viaGateway == true
-- The same exchange through a plain mailbox that is not an access point: not compliant.
#guard art4_2Compliant
  { viaGateway with route := .viaAccessPoint { gateway with intelligentRouting := false } }
  == false
-- By ordinary e-mail outside the secure framework: not compliant.
#guard art4_2Compliant { viaGateway with secureFramework := false } == false
-- By post between institutions: not compliant.
#guard art4_2Compliant { viaGateway with transmission := ⟨false, .physical⟩ } == false
-- A letter by post to the insured person is outside Art. 4(2).
#guard art4_2Compliant { viaGateway with receiver := .person, transmission := ⟨false, .physical⟩ }
  == true
-- Art. 4(3): electronic means where possible, otherwise another appropriate means.
#guard personMeans true == .electronic
#guard personMeans false == .other

/-! ## Art. 5: legal value of documents -/

-- An A1 issued in Hungary for a worker posted to Austria.
def a1 : Certificate := { doc := { issuer := .HU, applicableLegislation := true } }
#guard bindsHostState a1 == true
-- Alpenrind: the Administrative Commission found it wrongly issued; it still binds.
#guard bindsHostState { a1 with adminCommissionAgainst := true } == true
-- A-Rosa: the conditions are clearly not met; it still binds.
#guard bindsHostState { a1 with clearlyWrong := true } == true
-- Withdrawn by Hungary: it no longer binds.
#guard bindsHostState { a1 with doc := { a1.doc with withdrawn := true } } == false
-- Altun and Vueling: fraud found, review promptly requested, no reaction in reasonable time.
#guard bindsHostState { a1 with fraud := ⟨true, true, true⟩ } == false
-- Fraud found by the court, but the issuing institution was never asked: it still binds.
#guard bindsHostState { a1 with fraud := ⟨true, false, true⟩ } == true

-- Art. 5(2) (new): mandatory information missing, issuer notified on Monday 6 November 2028;
-- 30 working days end on Monday 18 December 2028.
def missing : MissingInformation := { notifiedOn := ⟨2028, 11, 6⟩, providedOn := none }
#guard missingInformationEnd missing == (⟨2028, 12, 18⟩ : Date).toDays
#guard mayTreatAsNeverIssued missing (⟨2028, 12, 18⟩ : Date).toDays == false
#guard mayTreatAsNeverIssued missing (⟨2028, 12, 19⟩ : Date).toDays == true
-- The document is then no longer accepted from 19 December 2028.
#guard acceptedOn a1.doc (some missing) (⟨2028, 12, 1⟩ : Date).toDays == true
#guard acceptedOn a1.doc (some missing) (⟨2028, 12, 19⟩ : Date).toDays == false
-- Information provided on 15 December 2028: in time.
#guard mayTreatAsNeverIssued { missing with providedOn := some ⟨2028, 12, 15⟩ }
  (⟨2029, 1, 10⟩ : Date).toDays == false
-- The same facts in 2027: no such rule yet.
#guard mayTreatAsNeverIssued { missing with notifiedOn := ⟨2027, 11, 8⟩ }
  (⟨2028, 3, 1⟩ : Date).toDays == false

-- Which procedure for a doubt: Art. 5 until 1 November 2028, Art. 19a afterwards for an A1.
#guard doubtProcedure (versionOn ⟨2026, 12, 12⟩) a1.doc == .art5
#guard doubtProcedure (versionOn ⟨2029, 1, 8⟩) a1.doc == .art19a
#guard doubtProcedure (versionOn ⟨2029, 1, 8⟩) { issuer := .HU } == .art5
#guard verifier .current == .placeOfStayOrResidence
#guard mayAskRectification .reformed == true

-- Art. 5(4) (old): request on Friday 15 January 2027; the month ends on Monday 15 February;
-- the authorities may refer the matter from 16 February.
#guard earliestReferral [] ⟨2027, 1, 15⟩ == (⟨2027, 2, 16⟩ : Date).toDays
#guard documentReferralAllowed [] ⟨2027, 1, 15⟩ (⟨2027, 2, 15⟩ : Date).toDays == false
#guard documentReferralAllowed [] ⟨2027, 1, 15⟩ (⟨2027, 2, 16⟩ : Date).toDays == true
-- With 15 February a public holiday, the month ends on 16 February (Reg 1182/71 Art. 3(4)).
#guard earliestReferral [⟨2027, 2, 15⟩] ⟨2027, 1, 15⟩ == (⟨2027, 2, 17⟩ : Date).toDays
-- Referred on Monday 1 March 2027: the Commission endeavours to reconcile by Wednesday
-- 1 September 2027.
#guard reconciliationEnd [] ⟨2027, 3, 1⟩ == (⟨2027, 9, 1⟩ : Date).toDays

/-! ## Art. 6: provisional application and provisional benefits -/

-- (a) A person living in France and working only in Luxembourg: Luxembourg.
#guard provisionalLegislation ⟨[.FR, .LU], .FR, [.LU], .FR⟩ == .LU
-- (b) Working in Belgium and the Netherlands, living in Belgium: Belgium.
#guard provisionalLegislation ⟨[.BE, .NL], .BE, [.BE, .NL, .NL], .NL⟩ == .BE
-- (b) Neither employed nor self-employed, living in Austria: Austria.
#guard provisionalLegislation ⟨[.AT, .DE], .AT, [], .DE⟩ == .AT
-- (c) Working in Germany and the Netherlands, living in Belgium, Dutch legislation first
-- requested: the Netherlands.
#guard provisionalLegislation ⟨[.DE, .NL], .BE, [.DE, .NL], .NL⟩ == .NL

-- Art. 6(2): a person living in Poland, Germany and Poland disagreeing: Polish benefits.
#guard provisionalBenefits ⟨[.DE, .PL], .PL, .DE, true⟩ == some .PL
-- Living in Switzerland, Germany and Austria disagreeing, request first made in Austria.
#guard provisionalBenefits ⟨[.DE, .AT], .CH, .AT, true⟩ == some .AT
-- No entitlement even without the dispute: nothing.
#guard provisionalBenefits ⟨[.DE, .AT], .CH, .AT, false⟩ == none
-- Art. 6(3): difference of views arising on 15 January 2027.
#guard disputeReferralAllowed [] ⟨2027, 1, 15⟩ (⟨2027, 2, 16⟩ : Date).toDays == true
-- Art. 6(4): provisional membership from 1 March 2027; absent the dispute the institution would
-- have been competent from 1 January 2027: retroactively from 1 January.
#guard deemedCompetentFrom ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ == ⟨2027, 1, 1⟩
-- It would only have become competent on 1 May 2027: at the latest from 1 March.
#guard deemedCompetentFrom ⟨2027, 5, 1⟩ ⟨2027, 3, 1⟩ == ⟨2027, 3, 1⟩
-- Art. 6(5): hospital care of 4,200 provided provisionally in Poland, Germany competent.
#guard inKindReimbursement .PL .DE 4200 == 4200
#guard inKindReimbursement .DE .DE 4200 == 0

/-! ## Art. 7: provisional calculation -/

def awaitingFrance : ProvisionalCase :=
  { eligibleOrLiable := true, requested := true, calculable := true, provisionalAmount := 640 }
-- The Belgian institution lacks French periods; on request it pays 640 provisionally.
#guard provisionalAward awaitingFrance == some 640
#guard provisionalAward { awaitingFrance with requested := false } == none
#guard provisionalAward { awaitingFrance with calculable := false } == none
-- Recalculated at 700: 60 still due; at 600: 40 paid in excess.
#guard balanceDue 640 700 == 60 && excess 640 700 == 0
#guard balanceDue 640 600 == 0 && excess 640 600 == 40

/-! ## Arts. 8 and 9 -/

#guard arrangementContinues true true == true
#guard arrangementContinues false true == false
#guard newArrangementAllowed false true == true
#guard newArrangementAllowed true true == false
#guard otherProcedureAllowed false == true && agreementRecorded true false == false
-- An agreement in force since 1999 and listed in both Annexes continues; one from 2011 does
-- not fall under Art. 9(3).
#guard oldAgreementContinues ⟨1999, 1, 1⟩ true true == true
#guard oldAgreementContinues ⟨2011, 1, 1⟩ true true == false

/-! ## Art. 10: prevention of overlapping -/

-- Two survivors' benefits, each reduced because of the other: Germany would withhold 300 of
-- 1,000, Austria 200 of 800. Each institution withholds half: 150 and 100.
#guard art10Reductions [300, 200] == [150, 100]
#guard art10Paid 2 1000 300 == 850
#guard art10Paid 2 800 200 == 700
-- Total withheld 250 instead of 500; pooling would have withheld 250 from each (500 in all).
#guard total (art10Reductions [300, 200]) == 250
#guard pooledReduction [300, 200] == 250
-- Rounding down: 301 / 2 gives 150 withheld.
#guard art10Reduction 2 301 == 150

/-! ## Art. 11: residence -/

-- Both institutions place the centre of interests in Germany.
#guard residence [.DE, .DE] .IE == .DE
-- They disagree: the person's intention, Ireland, decides (C-255/13 I).
#guard residence [.DE, .IE] .IE == .IE

/-! ## Art. 12(1) and (2): aggregation -/

-- A French institution contacts Germany and Italy, not itself.
#guard institutionsToContact .FR [.DE, .FR, .IT, .DE] == [.IT, .DE]

-- 120 months in Germany (months 0 to 119), 60 months in France (100 to 159), overlapping for
-- 20 months: 160 months, not 180.
def career : List Period := [⟨.DE, 0, 120⟩, ⟨.FR, 100, 160⟩]
#guard aggregatedMonths career == 160
#guard total (career.map (·.length)) == 180
-- Without overlap, the periods simply add up.
#guard aggregatedMonths [⟨.DE, 0, 120⟩, ⟨.FR, 130, 190⟩] == 180
-- A national condition of 150 months: met only with aggregation; 180 months: not met.
#guard qualifies 150 .DE career == true
#guard qualifies 100 .DE career == true
#guard qualifies 180 .DE career == false

end EuLaw.Social.ImplementingGeneralProvisionsTests
