import EuLawLean.Social.AccidentsProcedure

/-!
# Tests: accidents at work and occupational diseases under Regulation (EC) No 987/2009
# (Arts. 33 to 42)

Concrete cases checked at build time. Amounts are illustrative amounts in euros, not actual
national figures, and the conditions of national legislation (entitlement, how degrees of
incapacity are combined, benefits in kind without conditions of insurance) are illustrative
inputs, not statements about any Member State's law. "Basic Regulation" means Regulation (EC)
No 883/2004.
-/

namespace EuLaw.Social.AccidentsProcedureTests

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social.AccidentsProcedure

/-! ## Art. 33(1): procedures applied mutatis mutandis -/

-- Benefits in kind for a victim residing outside the competent Member State follow the
-- registration procedure of Art. 24; cash benefits follow Art. 27.
#guard procedureFor .art17 == some .art24
#guard procedureFor .art21 == some .art27
-- Scheduled treatment (Art. 20(1) of the basic Regulation, with its Art. 36(2a)): Art. 26.
#guard procedureFor .art20_1 == some .art26
-- Arts. 24 to 27 contain no procedure for a stay in the competent Member State.
#guard procedureFor .art18_1 == none

-- Art. 33(1) with Art. 25(3): a worker injured at work, on a business stay abroad, needs
-- physiotherapy before the planned end of the stay: covered on 12 December 2026 and in 2029
-- alike.
#guard accidentStayCovered ⟨2026, 12, 12⟩ true
#guard accidentStayCovered ⟨2029, 3, 1⟩ true
#guard !accidentStayCovered ⟨2029, 3, 1⟩ false
-- Art. 33(1) with Art. 26(4): an occupational therapist may examine a person asking for
-- scheduled treatment of an occupational disease from 1 November 2026, if national law allows.
#guard accidentExaminerAllowed ⟨2027, 1, 4⟩ true .qualifiedPerson
#guard !accidentExaminerAllowed ⟨2026, 6, 1⟩ true .qualifiedPerson
-- Art. 33(1) with Art. 27: the certificate of a French doctor on 30 days of incapacity after a
-- fall on a building site in France binds the German accident insurer that did not send its own
-- doctor.
#guard SicknessProcedure.recognisedIncapacityDays { issuedIn := .FR, certifiedDays := 30 } == 30
-- Art. 33(1) with Art. 24(2): a residence document issued on 1 March 2027 for an occupational
-- disease pension holder stays valid until its cancellation is notified on 1 June 2027.
#guard SicknessProcedure.documentValid ⟨⟨2027, 3, 1⟩, some ⟨2027, 6, 1⟩⟩ ⟨2027, 5, 31⟩
#guard !SicknessProcedure.documentValid ⟨⟨2027, 3, 1⟩, some ⟨2027, 6, 1⟩⟩ ⟨2027, 6, 1⟩

/-! ## Arts. 33(2) and 34: notices -/

-- A worker insured in France, living in Belgium, has an accident in Belgium on the way to
-- work. France requires a declaration; an inquiry is needed in Belgium and the French
-- institution appoints someone; it later asks for the detailed report, and the Belgian
-- institution asks for the decision on stabilisation. The Belgian institution provides special
-- benefits in kind of its accident scheme.
def commute : Case :=
  { competent := .FR, residenceOrStay := .BE, occurredIn := .BE, declarationExists := true,
    commuting := true, inquiryNecessary := true, inquiryAppointed := true,
    specialBenefitsProvided := true, reportRequested := true, decisionsRequested := true,
    nature := .undisputed }

-- Art. 34(1): the declaration follows French legislation and goes to the French institution.
#guard declarationLegislation commute == some .FR
#guard art34Notices commute ==
  [⟨.declarant, .competent, .declaration, .competentLegislation⟩,
   ⟨.occurrence, .competent, .medicalCertificates, .unspecified⟩,
   ⟨.competent, .occurrenceAuthorities, .inquiryAppointment, .unspecified⟩,
   ⟨.residenceOrStay, .competent, .detailedReport, .onRequest⟩,
   ⟨.competent, .residenceOrStay, .stabilisationDecision, .onRequest⟩]
-- Art. 34(3): an inquiry agent may be appointed for this commuting accident.
#guard inquiryMayBeAppointed commute
-- Not for an accident on the premises of the employer.
#guard !inquiryMayBeAppointed { commute with commuting := false }
-- Art. 33(2): the Belgian institution informs the French institution without delay.
#guard art33Notices commute == [⟨.residenceOrStay, .competent, .specialBenefits, .withoutDelay⟩]
-- The same accident in France: Art. 34 does not apply.
#guard art34Notices { commute with occurredIn := .FR } == []
-- Art. 34(4): the Belgian institution pays the fees of the report at its own rate and the
-- French institution bears them.
#guard reportFees.paidBy == .residenceOrStay && reportFees.rateOf == .residenceOrStay
#guard reportFees.chargedTo == .competent

/-! ## Art. 35: dispute about the occupational nature -/

-- The French institution disputes that the accident of 10 March 2027 was an accident at work:
-- it informs the Belgian institution without delay.
#guard art35Notices { commute with nature := .disputed } ==
  [⟨.competent, .residenceOrStay, .dispute, .withoutDelay⟩]
#guard (art35Notices { commute with nature := .established }).length == 2

-- Benefits in kind provided in Belgium: 400 on 2 March 2027 (before the accident, for an
-- unrelated illness), 1200 on 12 March and 900 on 20 April. The final decision is taken on
-- 1 June 2027; 300 more are provided on 15 June.
def care : List InKind :=
  [⟨⟨2027, 3, 2⟩, 400⟩, ⟨⟨2027, 3, 12⟩, 1200⟩, ⟨⟨2027, 4, 20⟩, 900⟩, ⟨⟨2027, 6, 15⟩, 300⟩]

def dispute (n : Nature) (entitled : Bool) : Dispute :=
  { nature := n, occurredOn := ⟨2027, 3, 10⟩, decidedOn := ⟨2027, 6, 1⟩,
    sicknessEntitled := entitled }

-- Para. 1: while disputed, all 2800 are sickness benefits.
#guard borneBy .sicknessInstitution (dispute .disputed true) care == 2800
#guard borneBy .accidentInstitution (dispute .disputed true) care == 0
-- Para. 2, third subparagraph: established, the 2400 provided from 10 March become accident
-- benefits; the 400 of 2 March stay sickness benefits.
#guard borneBy .accidentInstitution (dispute .established true) care == 2400
#guard borneBy .sicknessInstitution (dispute .established true) care == 400
-- Para. 2, second subparagraph: not established, a person entitled to sickness benefits keeps
-- receiving them as such.
#guard borneBy .sicknessInstitution (dispute .notEstablished true) care == 2800
-- A person not entitled to sickness benefits: the 300 of 15 June are not due under Art. 35.
#guard borneBy .sicknessInstitution (dispute .notEstablished false) care == 2500
#guard characterIn (dispute .notEstablished false) ⟨⟨2027, 6, 15⟩, 300⟩ == none

/-! ## Art. 36: exposure in several Member States -/

-- A miner worked in Italy, then in Germany, then in France (chronological order).
def miner : List MemberState := [.IT, .DE, .FR]

-- France does not recognise the disease as occupational; Germany and Italy do.
def deIt : MemberState → Bool := fun s => s == .DE || s == .IT

-- Art. 36(1) and (2): the French institution is seized first, refuses and forwards the file to
-- Germany, which grants the benefits: the last State whose conditions are satisfied, as in
-- Art. 38 of the basic Regulation.
#guard chain miner deIt == [.FR, .DE]
#guard art38State miner deIt == some .DE
#guard stopsAt miner deIt == some .DE
-- Art. 36(3): if no legislation is satisfied, the file goes back to Italy.
#guard chain miner (fun _ => false) == [.FR, .DE, .IT]
#guard art38State miner (fun _ => false) == none
-- Art. 36(1), second subparagraph: sent by mistake to the German institution, the declaration
-- goes first to France, the last State of exposure.
#guard routing .DE miner deIt == [.DE, .FR, .DE]
#guard routing .FR miner deIt == [.FR, .DE]
-- Belgium, then the Netherlands, then Belgium again: the Netherlands is the previous State;
-- the Belgian institution, which has refused, is not seized a second time.
#guard chain [.BE, .NL, .BE] (fun _ => false) == [.BE, .NL]

/-! ## Art. 37: appeal against a refusal, advance payments -/

-- The person appeals against the French refusal. France informs Germany, to which it sent the
-- declaration; the person is entitled under German legislation, so Germany pays advances.
#guard informedOfAppeal (chain miner deIt) .FR == some .DE
#guard advancingInstitution (chain miner deIt) .FR deIt == some .DE
-- Only Italy recognises the disease: France and Germany refuse, Italy grants. On an appeal
-- against the French refusal, France informs Italy, which pays the advances.
#guard chain miner (fun s => s == .IT) == [.FR, .DE, .IT]
#guard informedOfAppeal [.FR, .DE, .IT] .FR == some .IT
#guard advancingInstitution [.FR, .DE, .IT] .FR (fun s => s == .IT) == some .IT
-- The other reading of para. 1 would inform Germany, which refused: no advances.
#guard informedNext [.FR, .DE, .IT] .FR == some .DE
-- No appeal procedure against the institution that grants the benefits.
#guard informedOfAppeal [.FR, .DE] .DE == none
-- No advances where the person is not entitled under the legislation of the informed
-- institution (here no legislation is satisfied and the chain ends in Italy).
#guard advancingInstitution [.FR, .DE, .IT] .FR (fun _ => false) == none
-- Ceiling: German benefit 1500, probable French benefit 1300 after consultation: at most 1300.
#guard advanceCeiling 1500 1300 == 1300
-- The appeal succeeds: France owes 4500 of arrears. Germany advanced 3000 and is reimbursed in
-- full; the 3000 are deducted from the arrears and the person receives 1500 more.
#guard settleUpheld 3000 4500 ==
  { reimbursed := 3000, fromArrears := 3000, fromOngoing := 0, arrearsPaid := 1500 }
-- Advances of 3000 against arrears of 2000: 1000 remain to be deducted from ongoing payments.
#guard settleUpheld 3000 2000 ==
  { reimbursed := 3000, fromArrears := 2000, fromOngoing := 1000, arrearsPaid := 0 }

-- Art. 73(1): appeal decided on Monday 30 October 2028, before 2 November 2028: three months,
-- until Tuesday 30 January 2029.
#guard statementPeriod (versionOn ⟨2028, 10, 30⟩) == .months 3
#guard statementDeadline [] ⟨2028, 10, 30⟩ == (⟨2029, 1, 30⟩ : Date).toDays
-- Decided on Thursday 2 November 2028: six months, until Wednesday 2 May 2029.
#guard statementDeadline [] ⟨2028, 11, 2⟩ == (⟨2029, 5, 2⟩ : Date).toDays
-- Decided on 15 January 2029: six months end on Sunday 15 July 2029, so on Monday 16 July.
#guard statementDeadline [] ⟨2029, 1, 15⟩ == (⟨2029, 7, 16⟩ : Date).toDays
#guard statementInTime [] ⟨2029, 1, 15⟩ ⟨2029, 7, 16⟩
#guard !statementInTime [] ⟨2029, 1, 15⟩ ⟨2029, 7, 17⟩

/-! ## Art. 38: aggravation -/

-- Benefits were granted for the disease in Germany and Italy; the person now claims in France.
def aggravation : AggravationClaim :=
  { claimedFrom := .FR, previouslyCompetent := [.IT, .DE, .IT], detailsProvided := true }

#guard aggravationClaimComplete aggravation
#guard mayContact aggravation == [.DE, .IT]
#guard mayContact { aggravation with claimedFrom := .DE } == [.IT]

/-! ## Art. 39: earlier or later incapacity -/

-- An earlier incapacity of 30 % under a legislation that makes no distinction according to
-- origin; whether it is an accident at work under the other legislation is unknown.
def earlier : OtherIncapacity :=
  { state := .NL, noDistinction := true, degree := 30, accidentAtWork := none }

#guard art39Information earlier true == some (30, none)
#guard art39Information earlier false == none
#guard art39Information { earlier with noDistinction := false } true == none
-- Illustrative national rule: the highest degree counts.
def highest (own : Nat) (others : List Nat) : Nat := others.foldl max own

#guard art39Degree highest true 20 [30] == 30
#guard art39Degree highest false 20 [30] == 20

/-! ## Arts. 40 and 42: claims -/

-- The widow of a worker insured in Germany lives in Austria and submits her claim for a
-- survivor's pension to the Austrian institution, which sends it to the German institution.
def widow : BenefitClaim :=
  { kind := .pension, competent := .DE, residence := .AT, submittedTo := .AT }

#guard claimArticleApplies widow
#guard claimReceivedBy widow == some .DE
#guard forwardingDue widow
#guard claimContentLegislation widow == .DE
-- Submitted directly to the German institution: nothing to forward.
#guard !forwardingDue { widow with submittedTo := .DE }
-- Submitted to a Polish institution: not a route provided by Art. 40.
#guard claimReceivedBy { widow with submittedTo := .PL } == none
-- Art. 40 concerns claimants residing in another Member State; Art. 42 every death grant.
#guard !claimArticleApplies { widow with residence := .DE }
#guard claimArticleApplies { widow with kind := .deathGrant, residence := .DE }

/-! ## Art. 41: special schemes for civil servants -/

-- A German civil servant covered solely by the special accident scheme lives in a Member State
-- where benefits in kind are granted without conditions of insurance (illustrative input).
def beamter : CivilServantCover :=
  { state := .DE, solelySpecialScheme := true, residence := .DK, residenceUnconditional := true }

#guard !chapter2InKindApplies beamter
#guard liableForFullCosts beamter
-- Also covered by the general scheme: Chapter 2 applies.
#guard chapter2InKindApplies { beamter with solelySpecialScheme := false }
-- A Spanish civil servant: Annex 2, Part C lists no Spanish scheme.
#guard chapter2InKindApplies { beamter with state := .ES }

end EuLaw.Social.AccidentsProcedureTests
