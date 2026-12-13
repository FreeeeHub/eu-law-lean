import EuLawLean.Social.SocialSecurity
import EuLawLean.Social.SicknessProcedure
import EuLawLean.Time.Reg1182_71

/-!
# Accidents at work and occupational diseases: Title III, Chapters II and III of Regulation
# (EC) No 987/2009

Procedure for benefits in respect of accidents at work and occupational diseases, and claims for
death grants, under the implementing Regulation.

Source: Regulation (EC) No 987/2009 laying down the procedure for implementing Regulation (EC)
No 883/2004 (the implementing Regulation), <https://eur-lex.europa.eu/eli/reg/2009/987/oj>,
Arts. 33 to 42 and Annex 2, Part C, in the consolidated text `02009R0987-20261101` retrieved
from CELLAR on 12 December 2026. Regulation (EU) 2026/2359 did not amend Arts. 33 to 42 nor
Annex 2: their text is the same in the previous consolidated version `02009R0987-20180101`.
"Basic Regulation" means Regulation (EC) No 883/2004 (consolidated text `02004R0883-20261101`),
whose Arts. 36 to 43 these articles implement.

Three provisions to which these articles refer were amended by Regulation (EU) 2026/2359 with a
later date of application (Art. 97, second paragraph):
* Art. 33(1) applies Arts. 24 to 27 mutatis mutandis; the new Art. 26(4) applies from
  1 November 2026 (point (1)(e)), the new Art. 25(1) and (3) from 2 November 2028
  (point (2)(g)). Those procedures are modelled in `EuLawLean/Social/SicknessProcedure.lean`,
  which this module imports; the version is selected by the date of the situation.
* Art. 37(2) settles the advance payments "in accordance with the procedure provided for in
  Articles 72 and 73". The new Art. 72(1) and Art. 73 apply from 2 November 2028 (points (2)(q)
  and (r)). Until then Art. 73(1) in the version of `02009R0987-20180101` (unchanged since 2010)
  applies: the statement of the amount paid is sent "at the latest three months" after the
  institution responsible has been identified; the new Art. 73(1) gives "six months". Both
  versions are modelled and selected by `versionOn`.

This module extends `EuLawLean/Social/SocialSecurity.lean` and reuses its `MemberState`,
`Version`, `versionOn` and `dedup`. Time limits under Regulation (EEC, Euratom) No 1182/71 come
from `EuLawLean/Time/Reg1182_71.lean`.

## What is modelled

1. Art. 33: the procedure of Arts. 24 to 27 that applies to each rule of the basic Regulation
   extended to accidents at work by its Art. 36(1) and (3), linked to the functions of
   `SicknessProcedure` that model those procedures, with the stay (Art. 25(3)) and the examiner
   (Art. 26(4)) by date; the information on special benefits in kind (para. 2).
2. Art. 34: the legislation governing the declaration of an accident or disease that occurs in
   another Member State and its addressee, the notices between institutions, the inquiry after an
   accident while travelling to or from work, the report and who pays and bears its fees.
3. Art. 35: the character (sickness or accident benefit) of each benefit in kind provided while
   the occupational nature is disputed and after the final decision, and which institution
   finally bears its cost.
4. Art. 36: the chain of institutions where the person was exposed to the risk of the disease in
   several Member States; it stops at the Member State designated by Art. 38 of the basic
   Regulation, and goes back to the first Member State of exposure if none is.
5. Art. 37: the institution informed of an appeal against a refusal, the advance payments, their
   ceiling, their reimbursement when the appeal succeeds, the deduction from the benefits due to
   the person (arrears first, then ongoing payments, Art. 73) and the time limit for the
   statement of the amount advanced (Art. 73(1), both versions).
6. Art. 38: the information on earlier benefits in a claim based on the aggravation of a disease
   and the institutions that may be contacted.
7. Art. 39: the duties of the institution of a Member State whose legislation makes no
   distinction according to the origin of the incapacity.
8. Arts. 40 and 42: where a claim for a pension, supplementary allowance or death grant may be
   submitted, the institution that receives it and the legislation that governs its content.
9. Art. 41 and Annex 2, Part C: benefits in kind under special schemes for civil servants, with
   Art. 32(2), second subparagraph, and (3) applied mutatis mutandis.

Arithmetic: amounts are natural numbers (for example cents); degrees of incapacity are whole
percentages.

Assumptions (also stated at each definition):
* Arts. 33 to 42 fix no time limit in days or months: every one of their time limits is
  "without delay", "upon request" or left to national legislation. The only figure comes from
  Art. 73(1), applied by Art. 37(2); the period runs from the final decision on the appeal (the
  identification of the institution responsible) and the version is the one applicable on that
  date. Its end is computed under Regulation No 1182/71, Art. 3.
* Art. 34(4) does not name the sender of the report; it is read as the institution of the place
  of residence or stay, which pays the fees.
* Art. 35: the benefits provided during the dispute keep the character of sickness benefits given
  by para. 1 when the occupational nature is finally not established, even if the person is not
  entitled to sickness benefits; para. 2, second subparagraph, governs only the benefits provided
  after the final decision.
* Art. 36: the history of exposure is a chronological list in which a Member State may appear
  more than once. The Member States are taken in the order of their last exposure, so that an
  institution that has refused is not seized again.
* Art. 37(1): "the institution to which the declaration or notification was sent, in accordance
  with the procedure provided for in Article 36(2)" is read as the institution that holds the
  declaration at the end of the procedure of Art. 36(2) and (3), the last one seized, which is
  the one that grants the benefits (`informed_is_art38`). Only under that reading can the
  institution informed of the appeal be one under whose legislation the person is entitled, as
  para. 2 requires. The other reading, the institution to which the refusing institution itself
  forwarded the declaration (`informedNext`), agrees in a chain of two institutions and differs
  in longer chains (`readings_differ`).
* Art. 37(2): "in such a way that overpayments are avoided" is read as a ceiling: the advance does
  not exceed the benefit under the legislation of the advancing institution nor the benefit that
  the refusing institution would probably owe.
* Art. 39(b): the way the degrees of incapacity are combined is that of the applicable national
  legislation, an input; the degrees are never simply added here.
* Art. 41(2), with Art. 32(3): which Member States grant benefits in kind without conditions of
  insurance or activity is national law, an input.

Not modelled: the conditions of
entitlement and the amounts under national legislation; the rules of the basic Regulation that
these articles apply (Arts. 36 to 43, in particular the Member State designated by Art. 38 and
the supplement of Art. 39(b)), which are inputs; cash benefits while the occupational nature is
disputed (Art. 35 concerns benefits in kind only; Art. 6(2) is not modelled); the fate of the
advance payments when the appeal fails (the text says nothing); the reimbursement of benefits in
kind between institutions under Art. 6(5), second subparagraph, and Title IV (Arts. 35(3) and
37(3)); the conditions and limits of national law on deductions from ongoing payments; the date
of a claim under Art. 81 of the basic Regulation.
-/

namespace EuLaw.Social.AccidentsProcedure

open EuLaw.Time EuLaw.Social.SocialSecurity

/-! ## Procedures applied mutatis mutandis (Art. 33) -/

/-- The rules of the basic Regulation that its Art. 36(1) and (3) extend to benefits for
    accidents at work and occupational diseases. -/
inductive BasicRule where
  /-- Art. 17: residence in a Member State other than the competent Member State. -/
  | art17
  /-- Art. 18(1): stay in the competent Member State when residence is elsewhere. -/
  | art18_1
  /-- Art. 19(1): stay outside the competent Member State. -/
  | art19_1
  /-- Art. 20(1): travel to obtain benefits in kind, with authorisation. -/
  | art20_1
  /-- Art. 21: cash benefits. -/
  | art21
  deriving DecidableEq, Repr

/-- The procedures of the implementing Regulation that Art. 33(1) applies mutatis mutandis. -/
inductive Procedure where
  /-- Art. 24: registration with the institution of the place of residence. -/
  | art24
  /-- Art. 25: stay; amended paras. 1 and 3 apply from 2 November 2028. -/
  | art25
  /-- Art. 26: scheduled treatment; amended para. 4 applies from 1 November 2026. -/
  | art26
  /-- Art. 27: cash benefits relating to incapacity for work. -/
  | art27
  deriving DecidableEq, Repr

/-- Art. 33(1): the procedure of Arts. 24 to 27 that applies, mutatis mutandis, to a rule of the
    basic Regulation. Each of Arts. 24 to 27 names the rule it implements (Arts. 17, 19, 20(1)
    and 21(1)); none implements Art. 18(1): `none`. -/
def procedureFor : BasicRule → Option Procedure
  | .art17 => some .art24
  | .art18_1 => none
  | .art19_1 => some .art25
  | .art20_1 => some .art26
  | .art21 => some .art27

/-- Art. 33(1): no two rules of the basic Regulation share a procedure. -/
theorem procedureFor_injective (a b : BasicRule) (p : Procedure)
    (ha : procedureFor a = some p) (hb : procedureFor b = some p) : a = b := by
  cases a <;> cases b <;> simp only [procedureFor, Option.some.injEq, reduceCtorEq] at ha hb <;>
    subst ha <;> first | rfl | cases hb

/-! ### The procedures applied (Art. 33(1)) -/

/-! The procedures of Arts. 24 to 27 are modelled in `EuLawLean/Social/SicknessProcedure.lean`;
Art. 33(1) applies them to benefits for accidents at work and occupational diseases. The
functions there apply unchanged: `SicknessProcedure.documentValid` (Art. 24(2)),
`SicknessProcedure.lawfulRoute` and `SicknessProcedure.stayReimbursement` (Art. 25(4) to (8)),
`SicknessProcedure.mayRefuse` and `SicknessProcedure.authorised` (Art. 26(2)),
`SicknessProcedure.certificateIssuer`, `SicknessProcedure.cashPayer`,
`SicknessProcedure.examinations` and `SicknessProcedure.recognisedIncapacityDays` (Art. 27). The
definitions below are those where "mutatis mutandis" or a date of application matters. The
versions follow the date of the situation (`versionOn`): Art. 87b(5) of the basic Regulation,
which keeps the earlier text for long-term care benefits applied for before 2 November 2028
(`SicknessBenefits.chapterVersion`), concerns Title III, Chapter 1, not accidents at work. -/

/-- Art. 33(1) with Art. 25(3): during a stay, benefits in kind for an accident at work or an
    occupational disease are covered by Art. 19(1) of the basic Regulation (applied by its
    Art. 36(1)) when they become necessary on medical grounds, to prevent a forced return to the
    competent Member State before the end of the planned stay. Assumption: the need for long-term
    care, added to Art. 25(3) from 2 November 2028, has no counterpart for accidents at work
    (Art. 36 of the basic Regulation concerns benefits in kind, not long-term care). -/
def accidentStayCovered (d : Date) (avoidsForcedReturn : Bool) : Bool :=
  SicknessProcedure.coveredDuringStay (versionOn d) .medical avoidsForcedReturn

/-- Art. 33(1) with Art. 25(3): the amendment applicable from 2 November 2028 changes nothing for
    accidents at work: the same benefits are covered on every date. -/
theorem accidentStay_same_every_date (d d' : Date) (b : Bool) :
    accidentStayCovered d b = accidentStayCovered d' b := by
  cases b <;> simp [accidentStayCovered, SicknessProcedure.coveredDuringStay]

/-- Art. 33(1) with Art. 25(1): the document of the competent institution is presented to the
    health care provider in the Member State of stay, under either version. -/
theorem accident_document_to_health_care (d : Date) :
    SicknessProcedure.presentsDocumentTo (versionOn d) .healthCare = true := rfl

/-- Art. 33(1) with Art. 26(4), in the version applicable from 1 November 2026 (Art. 97, second
    paragraph, point (1)(e)): who may examine a person requesting authorisation for scheduled
    treatment of the consequences of an accident at work. -/
def accidentExaminerAllowed (d : Date) (nationalLawAllowsQualified : Bool)
    (e : SicknessProcedure.Examiner) : Bool :=
  SicknessProcedure.examinerAllowed d nationalLawAllowsQualified e

/-- Art. 33(1) with Art. 26(4): before 1 November 2026 only a doctor could examine an accident
    victim requesting authorisation; from that date also a qualified person where national law or
    practice allows it. -/
theorem accident_qualified_examiner (b : Bool) :
    accidentExaminerAllowed ⟨2026, 10, 31⟩ b .qualifiedPerson = false ∧
      accidentExaminerAllowed ⟨2026, 11, 1⟩ b .qualifiedPerson = b := by
  cases b <;> decide

/-- Art. 33(1) with Art. 27(8) and Case C-45/90 Paletta I: the incapacity for work caused by an
    accident at work, certified in the Member State of residence or stay, binds the competent
    institution for accidents at work unless it has the person examined by a doctor of its choice
    or abuse is found. -/
theorem accident_certificate_binds (e : SicknessProcedure.IncapacityEvidence)
    (ho : e.ownExaminationDays = none) (ha : e.abuseFound = false) :
    SicknessProcedure.recognisedIncapacityDays e = e.certifiedDays :=
  SicknessProcedure.bound_by_certificate e ho ha

/-! ## Notices between institutions (Arts. 33(2), 34 and 35) -/

/-- The institutions and persons acting in Arts. 33 to 35. -/
inductive Party where
  /-- The competent institution for accidents at work and occupational diseases. -/
  | competent
  /-- The institution of the place of residence or stay. -/
  | residenceOrStay
  /-- The institution of the Member State in which the accident occurred or the disease was
      first diagnosed (Art. 34(2)). -/
  | occurrence
  /-- The authorities of the Member State in which an accident while travelling to or from work
      occurred (Art. 34(3)). -/
  | occurrenceAuthorities
  /-- Whoever makes the declaration or notification under the competent legislation. -/
  | declarant
  deriving DecidableEq, Repr

/-- When a notice is due. -/
inductive Timing where
  | withoutDelay
  /-- Upon request of the recipient. -/
  | onRequest
  /-- As provided by the legislation of the competent Member State (Art. 34(1)). -/
  | competentLegislation
  /-- The text fixes no time. -/
  | unspecified
  deriving DecidableEq, Repr

/-- What is sent. -/
inductive Content where
  /-- Art. 33(2): special benefits in kind provided under the national legislation of the
      Member State of stay or residence. -/
  | specialBenefits
  /-- Art. 34(1): the declaration or notification of the accident or disease. -/
  | declaration
  /-- Art. 34(2): the medical certificates drawn up in the Member State of occurrence. -/
  | medicalCertificates
  /-- Art. 34(3): the appointment of a person to conduct an inquiry. -/
  | inquiryAppointment
  /-- Art. 34(4): the detailed report on the permanent consequences, with medical
      certificates. -/
  | detailedReport
  /-- Art. 34(5): the decision setting the date of recovery or stabilisation and, where
      appropriate, the decision on a pension. -/
  | stabilisationDecision
  /-- Art. 35(1): the competent institution disputes the occupational nature. -/
  | dispute
  /-- Art. 35(2): the final decision on the occupational nature. -/
  | finalDecision
  deriving DecidableEq, Repr

/-- A notice from one party to another. -/
structure Notice where
  sender : Party
  recipient : Party
  content : Content
  timing : Timing
  deriving DecidableEq, Repr

/-- The occupational nature of the accident or disease, as treated by the competent institution
    (Art. 35). -/
inductive Nature where
  /-- Not disputed: Art. 36(2) of the basic Regulation applies. -/
  | undisputed
  /-- Art. 35(1): disputed, no final decision yet. -/
  | disputed
  /-- Art. 35(2), third subparagraph: final decision, the accident at work or occupational
      disease is established. -/
  | established
  /-- Art. 35(2), second subparagraph: final decision, it is not established. -/
  | notEstablished
  deriving DecidableEq, Repr

/-- An accident at work or occupational disease and the facts that trigger the notices of
    Arts. 33(2) to 35. -/
structure Case where
  competent : MemberState
  /-- The Member State of residence or stay of the person. -/
  residenceOrStay : MemberState
  /-- The Member State in which the accident occurred or the disease was first diagnosed. -/
  occurredIn : MemberState
  /-- Art. 34(1): a declaration or notification exists under national legislation. -/
  declarationExists : Bool
  /-- Art. 34(3): an accident while travelling to or from work. -/
  commuting : Bool
  /-- Art. 34(3): an inquiry is necessary in the Member State of occurrence. -/
  inquiryNecessary : Bool
  /-- Art. 34(3): the competent institution appoints a person for that inquiry. -/
  inquiryAppointed : Bool
  /-- Art. 33(2): special benefits in kind provided under the legislation of the Member State of
      stay or residence. -/
  specialBenefitsProvided : Bool
  /-- Art. 34(4): the competent institution requests the detailed report. -/
  reportRequested : Bool
  /-- Art. 34(5): the institution of the place of residence or stay requests the decisions. -/
  decisionsRequested : Bool
  nature : Nature
  deriving DecidableEq, Repr

/-- Art. 34: the procedure applies where the accident occurs, or the disease is first
    diagnosed, in a Member State other than the competent Member State. -/
def occursElsewhere (c : Case) : Bool := c.occurredIn != c.competent

/-- Art. 34(1): the legislation under which the declaration or notification is carried out: that
    of the competent Member State, where the declaration or notification exists under national
    legislation. The provisions in force in the Member State of occurrence remain applicable
    where appropriate. -/
def declarationLegislation (c : Case) : Option MemberState :=
  if c.declarationExists then some c.competent else none

/-- Art. 34(3): a person may be appointed by the competent institution to conduct an inquiry in
    the Member State of an accident while travelling to or from work, where an inquiry is
    necessary there to determine any entitlement to benefits. -/
def inquiryMayBeAppointed (c : Case) : Bool :=
  occursElsewhere c && c.commuting && c.inquiryNecessary

/-- Art. 33(2): notice of special benefits in kind. -/
def art33Notices (c : Case) : List Notice :=
  if c.specialBenefitsProvided && c.residenceOrStay != c.competent then
    [⟨.residenceOrStay, .competent, .specialBenefits, .withoutDelay⟩]
  else []

/-- Art. 34(1) to (5): the declaration is addressed to the competent institution; the
    institution of the Member State of occurrence notifies the medical certificates; the
    competent institution informs the authorities of that Member State of an inquiry agent; the
    detailed report is sent upon request of the competent institution; the competent institution
    notifies the decisions upon request of the institution of the place of residence or stay. -/
def art34Notices (c : Case) : List Notice :=
  if !occursElsewhere c then [] else
    (if c.declarationExists then [⟨.declarant, .competent, .declaration, .competentLegislation⟩]
      else []) ++
    [⟨.occurrence, .competent, .medicalCertificates, .unspecified⟩] ++
    (if inquiryMayBeAppointed c && c.inquiryAppointed then
      [⟨.competent, .occurrenceAuthorities, .inquiryAppointment, .unspecified⟩] else []) ++
    (if c.reportRequested then [⟨.residenceOrStay, .competent, .detailedReport, .onRequest⟩]
      else []) ++
    (if c.decisionsRequested then
      [⟨.competent, .residenceOrStay, .stabilisationDecision, .onRequest⟩] else [])

/-- Art. 35(1) and (2), first subparagraph: the competent institution informs, without delay, the
    institution of the place of residence or stay that provided the benefits in kind of the
    dispute and then of the final decision. -/
def art35Notices (c : Case) : List Notice :=
  match c.nature with
  | .undisputed => []
  | .disputed => [⟨.competent, .residenceOrStay, .dispute, .withoutDelay⟩]
  | .established | .notEstablished =>
    [⟨.competent, .residenceOrStay, .dispute, .withoutDelay⟩,
     ⟨.competent, .residenceOrStay, .finalDecision, .withoutDelay⟩]

/-- Art. 34(4): the fees of the report. They are paid by the institution of the place of
    residence or stay, at the rate it applies, to the charge of the competent institution. -/
structure ReportFees where
  paidBy : Party
  rateOf : Party
  chargedTo : Party
  deriving DecidableEq, Repr

/-- Art. 34(4), second sentence: the fees are paid at the rate of the institution of the place of
    residence or stay, whatever the competent institution would pay, and that institution is not
    the one that bears them. -/
def reportFees : ReportFees :=
  { paidBy := .residenceOrStay, rateOf := .residenceOrStay, chargedTo := .competent }

/-- Art. 34(1): the declaration follows the competent legislation and is addressed to the
    competent institution, wherever the accident occurs. -/
theorem declaration_to_competent (c : Case) (h : occursElsewhere c = true)
    (hd : c.declarationExists = true) :
    (⟨.declarant, .competent, .declaration, .competentLegislation⟩ : Notice) ∈ art34Notices c ∧
      declarationLegislation c = some c.competent := by
  simp [art34Notices, declarationLegislation, h, hd]

/-- Art. 34: an accident in the competent Member State gives rise to none of these notices. -/
theorem no_art34_at_home (c : Case) (h : c.occurredIn = c.competent) : art34Notices c = [] := by
  simp [art34Notices, occursElsewhere, h]

/-- Art. 34(3): no inquiry agent for an accident that did not occur while travelling to or from
    work. -/
theorem inquiry_only_commuting (c : Case) (h : c.commuting = false) :
    inquiryMayBeAppointed c = false := by
  simp [inquiryMayBeAppointed, h]

/-- Art. 35: every notice it requires is due without delay and goes from the competent
    institution to the institution that provided the benefits in kind. -/
theorem art35_without_delay (c : Case) (n : Notice) (h : n ∈ art35Notices c) :
    n.timing = .withoutDelay ∧ n.sender = .competent ∧ n.recipient = .residenceOrStay := by
  unfold art35Notices at h
  cases hn : c.nature <;> rw [hn] at h <;> simp at h
  · subst h
    simp
  · rcases h with h | h <;> subst h <;> simp
  · rcases h with h | h <;> subst h <;> simp

/-! ## Disputes about the occupational nature (Art. 35) -/

/-- The character of a benefit in kind. -/
inductive Character where
  /-- A benefit for an accident at work or occupational disease. -/
  | accident
  /-- A sickness benefit. -/
  | sickness
  deriving DecidableEq, Repr

/-- Art. 35: the character of a benefit in kind provided on `providedOn` by the institution of
    the place of residence or stay.
    * Not disputed: an accident benefit (Art. 36(2) of the basic Regulation).
    * Para. 1: while disputed, a sickness benefit.
    * Para. 2, third subparagraph: once established, an accident benefit from the date on which
      the accident occurred or the disease was first medically diagnosed (`occurredOn`); a benefit
      provided before that date stays a sickness benefit.
    * Para. 2, second subparagraph: once not established, benefits continue to be provided as
      sickness benefits if the person is entitled to them; `none`: provided after the final
      decision (`decidedOn`) to a person who is not, so not due under this Article. Benefits
      provided before the decision keep the character given by para. 1 (assumption). -/
def character (n : Nature) (occurredOn decidedOn : Date) (sicknessEntitled : Bool)
    (providedOn : Date) : Option Character :=
  match n with
  | .undisputed => some .accident
  | .disputed => some .sickness
  | .established => if occurredOn ≤ providedOn then some .accident else some .sickness
  | .notEstablished =>
    if decide (providedOn < decidedOn) || sicknessEntitled then some .sickness else none

/-- The institution that finally bears the cost of a benefit in kind: the institution competent
    for accidents at work (Art. 36(2) and Art. 41 of the basic Regulation, reimbursement under
    Art. 35(3) with Art. 6(5), second subparagraph) or the institution competent for sickness
    benefits in kind (Art. 35 of the basic Regulation). They may be in different Member States. -/
inductive Bearer where
  | accidentInstitution
  | sicknessInstitution
  deriving DecidableEq, Repr

/-- The bearer of a benefit of a given character. -/
def bearerOf : Character → Bearer
  | .accident => .accidentInstitution
  | .sickness => .sicknessInstitution

/-- A benefit in kind provided by the institution of the place of residence or stay. -/
structure InKind where
  providedOn : Date
  amount : Nat
  deriving DecidableEq, Repr

/-- The facts on which Art. 35 classifies the benefits. -/
structure Dispute where
  nature : Nature
  /-- The date on which the accident occurred or the disease was first medically diagnosed. -/
  occurredOn : Date
  /-- The date of the final decision (unused while undisputed or disputed). -/
  decidedOn : Date
  /-- The person is entitled to sickness benefits in kind. -/
  sicknessEntitled : Bool
  deriving DecidableEq, Repr

/-- Art. 35: the character of one benefit in a dispute. -/
def characterIn (d : Dispute) (b : InKind) : Option Character :=
  character d.nature d.occurredOn d.decidedOn d.sicknessEntitled b.providedOn

/-- The total cost finally borne by one institution. -/
def borneBy (w : Bearer) (d : Dispute) : List InKind → Nat
  | [] => 0
  | b :: bs =>
    (if (characterIn d b).map bearerOf = some w then b.amount else 0) + borneBy w d bs

/-- The total amount of benefits provided. -/
def provided : List InKind → Nat
  | [] => 0
  | b :: bs => b.amount + provided bs

/-- The same dispute after a different decision. -/
def Dispute.withNature (d : Dispute) (n : Nature) : Dispute := { d with nature := n }

/-- Art. 35(2), third subparagraph: once established, a benefit provided from the date of the
    accident or of the first diagnosis is an accident benefit. -/
theorem established_reclassified (o e : Date) (s : Bool) (p : Date) (h : o ≤ p) :
    character .established o e s p = some .accident := by
  simp [character, h]

/-- Art. 35(2), third subparagraph: a benefit provided before that date is never reclassified. -/
theorem before_occurrence_stays_sickness (o e : Date) (s : Bool) (p : Date) (h : p < o) :
    character .established o e s p = some .sickness := by
  have : ¬ o ≤ p := fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h')
  simp [character, this]

/-- Art. 35(1): while the dispute lasts, the institution competent for accidents bears
    nothing. -/
theorem disputed_accident_bears_nothing (d : Dispute) (h : d.nature = .disputed)
    (bs : List InKind) : borneBy .accidentInstitution d bs = 0 := by
  induction bs with
  | nil => rfl
  | cons b bs ih => simp [borneBy, characterIn, character, h, bearerOf, ih]

/-- Art. 35(2), second subparagraph: if the occupational nature is not established, the
    institution competent for accidents bears nothing. -/
theorem notEstablished_accident_bears_nothing (d : Dispute) (h : d.nature = .notEstablished)
    (bs : List InKind) : borneBy .accidentInstitution d bs = 0 := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    simp only [borneBy, characterIn, character, h, ih]
    split <;> simp [bearerOf]

/-- Art. 35: except after a decision that the occupational nature is not established, every
    benefit in kind has a character. -/
theorem character_total (n : Nature) (h : n ≠ .notEstablished) (o e : Date) (s : Bool)
    (p : Date) : character n o e s p = some .accident ∨ character n o e s p = some .sickness := by
  cases n with
  | undisputed => simp [character]
  | disputed => simp [character]
  | established => by_cases hp : o ≤ p <;> simp [character, hp]
  | notEstablished => exact absurd rfl h

/-- Art. 35: whatever the stage of the dispute, except after a decision that leaves a benefit
    undue, every benefit provided is borne by exactly one of the two institutions. -/
theorem nothing_lost (d : Dispute) (h : d.nature ≠ .notEstablished) (bs : List InKind) :
    borneBy .accidentInstitution d bs + borneBy .sicknessInstitution d bs = provided bs := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    have hc : characterIn d b = some .accident ∨ characterIn d b = some .sickness :=
      character_total _ h _ _ _ _
    simp only [borneBy, provided]
    rcases hc with hc | hc <;> simp [hc, bearerOf] <;> omega

/-- Art. 35(2), third subparagraph: once established, the institution competent for accidents
    bears what it would have borne without a dispute, for all benefits provided from the date of
    the accident or of the first diagnosis. -/
theorem established_as_undisputed (d : Dispute) (bs : List InKind)
    (h : ∀ b ∈ bs, d.occurredOn ≤ b.providedOn) :
    borneBy .accidentInstitution (d.withNature .established) bs =
      borneBy .accidentInstitution (d.withNature .undisputed) bs := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    have hb := h b (by simp)
    have ih' := ih fun x hx => h x (by simp [hx])
    simp only [borneBy]
    rw [ih']
    simp [characterIn, character, Dispute.withNature, hb]

/-! ## Exposure in several Member States (Art. 36) -/

/-- A Member State appears in the result of `dedup` if and only if it appears in the list. -/
theorem mem_dedup {s : MemberState} : ∀ {l : List MemberState}, s ∈ dedup l ↔ s ∈ l
  | [] => by simp [dedup]
  | t :: l => by
    have ih : s ∈ dedup l ↔ s ∈ l := mem_dedup
    by_cases ht : t ∈ dedup l
    · simp only [dedup, ht, ↓reduceIte, ih, List.mem_cons]
      constructor
      · exact Or.inr
      · intro hs
        rcases hs with hs | hs
        · subst hs
          exact ih.mp ht
        · exact hs
    · simp only [dedup, ht, ↓reduceIte, List.mem_cons, ih]

/-- `dedup` keeps the last occurrence of each Member State, so the last element is kept. -/
theorem getLast?_dedup : ∀ l : List MemberState, (dedup l).getLast? = l.getLast?
  | [] => rfl
  | t :: l => by
    have ih := getLast?_dedup l
    by_cases hl : l = []
    · subst hl
      simp [dedup]
    · obtain ⟨x, hx⟩ : ∃ x, l.getLast? = some x := by
        cases h : l.getLast? with
        | none => simp at h; exact absurd h hl
        | some x => exact ⟨x, rfl⟩
      by_cases ht : t ∈ dedup l
      · simp only [dedup, ht, ↓reduceIte, ih, List.getLast?_cons, hx, Option.getD_some]
      · simp only [dedup, ht, ↓reduceIte, List.getLast?_cons, ih, hx, Option.getD_some]

/-- `dedup` commutes with a filter. -/
theorem filter_dedup (p : MemberState → Bool) :
    ∀ l : List MemberState, (dedup l).filter p = dedup (l.filter p)
  | [] => rfl
  | t :: l => by
    have ih := filter_dedup p l
    by_cases ht : t ∈ dedup l
    · by_cases hp : p t = true
      · have hm : t ∈ dedup (l.filter p) :=
          mem_dedup.mpr (List.mem_filter.mpr ⟨mem_dedup.mp ht, hp⟩)
        simp only [dedup, ht, ↓reduceIte, List.filter_cons, hp, hm, ih]
      · simp only [dedup, ht, ↓reduceIte, List.filter_cons, hp, ih]
        simp
    · by_cases hp : p t = true
      · have hm : t ∉ dedup (l.filter p) := fun hm =>
          ht (mem_dedup.mpr (List.mem_filter.mp (mem_dedup.mp hm)).1)
        simp only [dedup, ht, ↓reduceIte, List.filter_cons, hp, hm, ih]
      · simp only [dedup, ht, ↓reduceIte, List.filter_cons, hp, ih]
        simp

/-- Art. 38 of the basic Regulation, an input to Art. 36: the benefits are provided exclusively
    under the legislation of the last of the Member States of exposure whose conditions are
    satisfied. `history` lists, in chronological order, the Member States under whose legislation
    the person pursued an activity likely to cause the disease; `satisfied` says whether the
    conditions of each legislation are met (national law, including the grounds of Art. 36(2):
    no activity that caused the disease there, occupational nature not recognised). Art. 38 of
    the basic Regulation is not modelled here; this one-line restatement serves only to compare
    the procedure of Art. 36 with it. -/
def art38State (history : List MemberState) (satisfied : MemberState → Bool) :
    Option MemberState :=
  (history.filter satisfied).getLast?

/-- Art. 36(2) and (3): the order in which the institutions are seized, from the last Member
    State of exposure back to the first, each Member State once, at the place of its last
    exposure (assumption). -/
def backwardOrder (history : List MemberState) : List MemberState := (dedup history).reverse

/-- The elements of a list up to and including the first one that satisfies `p`. -/
def takeThrough (p : MemberState → Bool) : List MemberState → List MemberState
  | [] => []
  | s :: l => if p s then [s] else s :: takeThrough p l

/-- Art. 36: the institutions seized in turn. Para. 1: the declaration or notification goes to
    the institution of the last Member State of exposure. Para. 2: an institution that
    establishes that the conditions of its legislation are not met forwards it without delay,
    with all certificates and the findings of its medical examinations, to the institution of the
    previous Member State of exposure. Para. 3: the procedure is reiterated as far back as the
    first Member State of exposure. -/
def chain (history : List MemberState) (satisfied : MemberState → Bool) : List MemberState :=
  takeThrough satisfied (backwardOrder history)

/-- Art. 36(1), second subparagraph: the institutions seized when the declaration is first sent to
    the institution of `sentTo`. If that institution establishes that an activity likely to
    cause the disease was last pursued under the legislation of another Member State, it sends
    the declaration and all certificates to the equivalent institution there. -/
def routing (sentTo : MemberState) (history : List MemberState) (satisfied : MemberState → Bool) :
    List MemberState :=
  if history.getLast? = some sentTo then chain history satisfied
  else sentTo :: chain history satisfied

/-- The institution with which the chain stops: the first one under whose legislation the
    conditions are satisfied, if any. -/
def stopsAt (history : List MemberState) (satisfied : MemberState → Bool) : Option MemberState :=
  (backwardOrder history).find? satisfied

theorem takeThrough_head (p : MemberState → Bool) (l : List MemberState) :
    (takeThrough p l).head? = l.head? := by
  cases l with
  | nil => rfl
  | cons s l => unfold takeThrough; split <;> rfl

theorem takeThrough_getLast (p : MemberState → Bool) :
    ∀ (l : List MemberState) (s : MemberState), l.find? p = some s →
      (takeThrough p l).getLast? = some s
  | [], _, h => by simp at h
  | t :: l, s, h => by
    by_cases ht : p t = true
    · simp [ht] at h
      subst h
      simp [takeThrough, ht]
    · have hf : l.find? p = some s := by simpa [List.find?_cons, ht] using h
      have ih := takeThrough_getLast p l s hf
      have hne : takeThrough p l ≠ [] := by
        intro he
        simp [he] at ih
      simp only [takeThrough, ht, Bool.false_eq_true, ↓reduceIte, List.getLast?_cons, ih]
      rfl

theorem takeThrough_satisfied (p : MemberState → Bool) :
    ∀ (l : List MemberState) (s : MemberState), s ∈ takeThrough p l → p s = true →
      l.find? p = some s
  | [], _, h, _ => by simp [takeThrough] at h
  | t :: l, s, h, hs => by
    by_cases ht : p t = true
    · simp [takeThrough, ht] at h
      subst h
      simp [ht]
    · simp only [takeThrough, ht, Bool.false_eq_true, ↓reduceIte, List.mem_cons] at h
      rcases h with h | h
      · subst h
        simp_all
      · simpa [List.find?_cons, ht] using takeThrough_satisfied p l s h hs

theorem takeThrough_none (p : MemberState → Bool) :
    ∀ l : List MemberState, l.find? p = none → takeThrough p l = l
  | [], _ => rfl
  | t :: l, h => by
    have ht : p t = false := by
      cases hp : p t
      · rfl
      · simp [hp] at h
    have hl : l.find? p = none := by simpa [List.find?_cons, ht] using h
    simp [takeThrough, ht, takeThrough_none p l hl]

/-- Art. 36 and Art. 38 of the basic Regulation: the chain of institutions stops exactly at the
    Member State that Art. 38 designates. -/
theorem stopsAt_eq_art38 (history : List MemberState) (satisfied : MemberState → Bool) :
    stopsAt history satisfied = art38State history satisfied := by
  unfold stopsAt art38State backwardOrder
  rw [← List.getLast?_filter, filter_dedup, getLast?_dedup]

/-- Art. 36(1): the first institution seized is that of the last Member State of exposure. -/
theorem chain_starts_last (history : List MemberState) (satisfied : MemberState → Bool) :
    (chain history satisfied).head? = history.getLast? := by
  unfold chain backwardOrder
  rw [takeThrough_head, List.head?_reverse, getLast?_dedup]

/-- Art. 36(2) and (3): the last institution seized is that of the Member State designated by
    Art. 38 of the basic Regulation. -/
theorem chain_ends_art38 (history : List MemberState) (satisfied : MemberState → Bool)
    (s : MemberState) (h : art38State history satisfied = some s) :
    (chain history satisfied).getLast? = some s := by
  rw [← stopsAt_eq_art38] at h
  exact takeThrough_getLast satisfied _ s h

/-- Art. 36(2): an institution seized under whose legislation the conditions are satisfied is
    the one of the Member State designated by Art. 38 of the basic Regulation: no two
    institutions grant the benefits. -/
theorem seized_and_satisfied (history : List MemberState) (satisfied : MemberState → Bool)
    (s : MemberState) (hs : s ∈ chain history satisfied) (hsat : satisfied s = true) :
    art38State history satisfied = some s := by
  rw [← stopsAt_eq_art38]
  exact takeThrough_satisfied satisfied _ s hs hsat

/-- Art. 36(3): where the conditions are satisfied nowhere, the procedure goes back to every
    Member State of exposure, the first included. -/
theorem chain_back_to_first (history : List MemberState) (satisfied : MemberState → Bool)
    (h : art38State history satisfied = none) (s : MemberState) (hs : s ∈ history) :
    s ∈ chain history satisfied := by
  rw [← stopsAt_eq_art38] at h
  unfold chain
  rw [takeThrough_none satisfied _ h]
  simp [backwardOrder, mem_dedup, hs]

/-- Art. 36(1), second subparagraph: wherever the declaration is first sent, the chain ends at
    the Member State designated by Art. 38 of the basic Regulation. -/
theorem routing_ends_art38 (sentTo : MemberState) (history : List MemberState)
    (satisfied : MemberState → Bool) (s : MemberState)
    (h : art38State history satisfied = some s) :
    (routing sentTo history satisfied).getLast? = some s := by
  have hc := chain_ends_art38 history satisfied s h
  unfold routing
  split
  · exact hc
  · rw [List.getLast?_cons, hc]
    rfl

/-! ## Appeal against a refusal and advance payments (Art. 37) -/

/-- The element that follows `r` in a list. -/
def nextAfter : List MemberState → MemberState → Option MemberState
  | a :: b :: l, r => if a = r then some b else nextAfter (b :: l) r
  | _, _ => none

/-- Art. 37(1): in the event of an appeal against a decision to refuse benefits taken by the
    institution of `refusing`, one of the institutions seized under Art. 36 that refused, the
    institution that it informs of the appeal, and later of the final decision: the institution
    that holds the declaration at the end of the procedure of Art. 36(2) and (3), the last one
    seized (assumption). `none`: `refusing` is not an institution of the chain other than the
    last one. -/
def informedOfAppeal (chain : List MemberState) (refusing : MemberState) :
    Option MemberState :=
  if refusing ∈ chain.dropLast then chain.getLast? else none

/-- Art. 37(1), the other reading: the institution to which the refusing institution itself
    forwarded the declaration under Art. 36(2), the next one in the chain. -/
def informedNext (chain : List MemberState) (refusing : MemberState) : Option MemberState :=
  nextAfter chain refusing

/-- Art. 37(2): the institution that makes the advance payments: the informed institution, where
    the person is entitled to benefits under the legislation it applies. -/
def advancingInstitution (chain : List MemberState) (refusing : MemberState)
    (entitled : MemberState → Bool) : Option MemberState :=
  match informedOfAppeal chain refusing with
  | some i => if entitled i then some i else none
  | none => none

/-- Art. 37(2): the ceiling of the advance payments: overpayments are avoided, so the advance
    does not exceed the benefit under the legislation of the advancing institution (`own`) nor
    the benefit that the institution whose decision is appealed would probably owe, as it says
    when consulted (`probableOfRefusing`) (assumption). -/
def advanceCeiling (own probableOfRefusing : Nat) : Nat := min own probableOfRefusing

/-- Art. 37(2), second and third sentences, with Art. 73: the settlement when, as a result of the
    appeal, the institution whose decision was appealed is obliged to provide the benefits. -/
structure Settlement where
  /-- Reimbursed by that institution to the advancing institution. -/
  reimbursed : Nat
  /-- Deducted from the arrears that institution owes the person. -/
  fromArrears : Nat
  /-- Still to be deducted from ongoing payments, subject to the conditions and limits of the
      legislation it applies (Art. 73). -/
  fromOngoing : Nat
  /-- Arrears paid to the person after deduction. -/
  arrearsPaid : Nat
  deriving DecidableEq, Repr

/-- Art. 37(2): the institution whose decision was appealed reimburses the advance payments in
    full; the amount is deducted from the benefits due to the person (`arrearsDue`), from the
    arrears first and, for the excess, from ongoing payments (Art. 73(1), second and third
    subparagraphs, in the version applicable until 1 November 2028; Art. 73(3) in the version
    applicable from 2 November 2028). -/
def settleUpheld (advances arrearsDue : Nat) : Settlement :=
  { reimbursed := advances
    fromArrears := min advances arrearsDue
    fromOngoing := advances - arrearsDue
    arrearsPaid := arrearsDue - advances }

/-- Art. 73(1), applied by Art. 37(2): the period for the statement of the amount advanced, sent
    by the advancing institution to the institution identified as competent: "at the latest three
    months" in the version applicable until 1 November 2028, "within six months" in the version
    applicable from 2 November 2028 (Art. 97, second paragraph, point (2)(r)). -/
def statementPeriod : Version → Reg1182_71.Period
  | .current => .months 3
  | .reformed => .months 6

/-- The day number at whose end the period for the statement expires, counted under Art. 3 of
    Regulation No 1182/71 from the final decision on the appeal (`identified`), in the version
    applicable on that date (assumption). `hol` lists the public holidays. -/
def statementDeadline (hol : List Date) (identified : Date) : Nat :=
  Reg1182_71.periodEnd hol identified (statementPeriod (versionOn identified))

/-- The statement is sent in time. -/
def statementInTime (hol : List Date) (identified sent : Date) : Bool :=
  decide (sent.toDays ≤ statementDeadline hol identified)

theorem nextAfter_mem : ∀ (l : List MemberState) (r s : MemberState),
    nextAfter l r = some s → s ∈ l
  | [], _, _, h => by simp [nextAfter] at h
  | [_], _, _, h => by simp [nextAfter] at h
  | a :: b :: l, r, s, h => by
    unfold nextAfter at h
    split at h
    · simp at h
      simp [h]
    · exact List.mem_cons_of_mem a (nextAfter_mem (b :: l) r s h)

/-- Art. 37(1): the institution informed of the appeal is the last one seized under Art. 36. -/
theorem informed_is_last (c : List MemberState) (r s : MemberState)
    (h : informedOfAppeal c r = some s) : c.getLast? = some s := by
  unfold informedOfAppeal at h
  split at h
  · exact h
  · simp at h

/-- Art. 37(1) with Art. 36 and Art. 38 of the basic Regulation: the institution informed of the
    appeal is the institution of the Member State designated by Art. 38, the one that grants the
    benefits. -/
theorem informed_is_art38 (history : List MemberState) (satisfied : MemberState → Bool)
    (r s t : MemberState) (hi : informedOfAppeal (chain history satisfied) r = some s)
    (ht : art38State history satisfied = some t) : s = t := by
  have h1 := informed_is_last _ r s hi
  rw [chain_ends_art38 history satisfied t ht] at h1
  exact (Option.some.inj h1).symm

/-- Art. 37(1), under the other reading, the institution informed is also one of those seized. -/
theorem informedNext_in_chain (c : List MemberState) (r s : MemberState)
    (h : informedNext c r = some s) : s ∈ c :=
  nextAfter_mem c r s h

/-- Art. 37(1): in a chain of two institutions, both readings designate the second one. -/
theorem readings_agree_two (a b : MemberState) :
    informedOfAppeal [a, b] a = some b ∧ informedNext [a, b] a = some b := by
  simp [informedOfAppeal, informedNext, nextAfter]

/-- Art. 37(1): in a longer chain the readings differ. Exposure in Italy, then Germany, then
    France, with the conditions satisfied only in Italy: the declaration goes from France to
    Germany to Italy. On an appeal against the French refusal, the default reading informs Italy,
    which grants the benefits; the other informs Germany, which refused, so that no advance
    payments could be made under para. 2. -/
theorem readings_differ :
    chain [.IT, .DE, .FR] (fun s => s == .IT) = [.FR, .DE, .IT] ∧
      informedOfAppeal [.FR, .DE, .IT] .FR = some .IT ∧
      informedNext [.FR, .DE, .IT] .FR = some .DE := by
  decide

/-- Art. 37(2): no advance payments where the person is not entitled under the legislation of
    the informed institution. -/
theorem no_advance_without_entitlement (c : List MemberState) (r i : MemberState)
    (entitled : MemberState → Bool) (hi : informedOfAppeal c r = some i)
    (he : entitled i = false) : advancingInstitution c r entitled = none := by
  simp [advancingInstitution, hi, he]

/-- Art. 37(2): the advancing institution is fully reimbursed and bears nothing in the end. -/
theorem advancing_bears_nothing (a d : Nat) : a - (settleUpheld a d).reimbursed = 0 := by
  simp [settleUpheld]

/-- Art. 37(2): the advance and the deductions add up: the person ends up with exactly the
    benefits due from the institution whose decision was appealed. -/
theorem person_gets_due (a d : Nat) :
    a + (settleUpheld a d).arrearsPaid = d + (settleUpheld a d).fromOngoing := by
  simp only [settleUpheld]
  omega

/-- Art. 37(2): the whole advance is deducted, from arrears or from ongoing payments. -/
theorem fully_deducted (a d : Nat) :
    (settleUpheld a d).fromArrears + (settleUpheld a d).fromOngoing = a := by
  simp only [settleUpheld]
  omega

/-- Art. 37(2): an advance within the ceiling, where the probable amount given on consultation is
    not above the arrears finally due, leaves nothing to deduct from ongoing payments: no
    overpayment. -/
theorem ceiling_avoids_overpayment (a own p d : Nat) (ha : a ≤ advanceCeiling own p)
    (hp : p ≤ d) : (settleUpheld a d).fromOngoing = 0 := by
  simp only [settleUpheld, advanceCeiling] at *
  have := Nat.min_le_right own p
  omega

/-- Art. 73(1) with Art. 97, second paragraph, point (2)(r): a statement whose period starts
    before 2 November 2028 has three months. -/
theorem statement_three_months (d : Date) (h : d < reformDate) :
    statementPeriod (versionOn d) = .months 3 := by
  have : ¬ reformDate ≤ d := fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h')
  simp [versionOn, this, statementPeriod]

/-- From 2 November 2028 it has six months. -/
theorem statement_six_months (d : Date) (h : reformDate ≤ d) :
    statementPeriod (versionOn d) = .months 6 := by
  simp [versionOn, h, statementPeriod]

/-- Art. 73(1) and Regulation No 1182/71, Art. 3(4): the period never expires on a Saturday, a
    Sunday or a public holiday. -/
theorem statementDeadline_working (hol : List Date) (d : Date) :
    Reg1182_71.isWorkingDay hol (statementDeadline hol d) = true :=
  Reg1182_71.periodEnd_isWorking hol d _

/-! ## Aggravation (Art. 38) and earlier or later incapacity (Art. 39) -/

/-- A claim based on the aggravation of an occupational disease (Art. 39 of the basic
    Regulation). -/
structure AggravationClaim where
  /-- The Member State from which the claimant claims entitlement to benefits. -/
  claimedFrom : MemberState
  /-- The Member States whose institutions previously granted benefits for the disease. -/
  previouslyCompetent : List MemberState
  /-- The claimant provides details of the benefits previously granted for the disease. -/
  detailsProvided : Bool
  deriving DecidableEq, Repr

/-- Art. 38, first sentence: the claimant must provide the institution with details of the
    benefits previously granted for the disease. -/
def aggravationClaimComplete (c : AggravationClaim) : Bool := c.detailsProvided

/-- Art. 38, second sentence: the institutions that the institution of `claimedFrom` may contact
    to obtain the information it considers necessary: every other previously competent
    institution. -/
def mayContact (c : AggravationClaim) : List MemberState :=
  (dedup c.previouslyCompetent).filter (· != c.claimedFrom)

/-- Art. 38: the institution only contacts previously competent institutions, never itself. -/
theorem mayContact_spec (c : AggravationClaim) (s : MemberState) :
    s ∈ mayContact c ↔ s ∈ c.previouslyCompetent ∧ s ≠ c.claimedFrom := by
  simp [mayContact, mem_dedup]

/-- An earlier or later incapacity for work caused by an accident that occurred while the person
    was subject to the legislation of a Member State (Art. 39). -/
structure OtherIncapacity where
  state : MemberState
  /-- The legislation of that Member State makes no distinction according to the origin of the
      incapacity for work. -/
  noDistinction : Bool
  /-- The degree of that incapacity, in percent. -/
  degree : Nat
  /-- Whether the incapacity results from an accident at work within the meaning of the
      legislation of the requesting institution, where it is possible to say. -/
  accidentAtWork : Option Bool
  deriving DecidableEq, Repr

/-- Art. 39(a): the information that the institution of that Member State provides upon request
    by the competent institution of another Member State: the degree and, where possible,
    whether it is an accident at work within the meaning of the other legislation. `none`: no
    duty under Art. 39 (the legislation distinguishes according to origin, or no request). -/
def art39Information (o : OtherIncapacity) (requested : Bool) : Option (Nat × Option Bool) :=
  if o.noDistinction && requested then some (o.degree, o.accidentAtWork) else none

/-- Art. 39(b): the degree of incapacity used by that institution to determine the right to
    benefits and their amount: its own assessment combined, in accordance with the applicable
    legislation (`combine`, an input), with the degrees caused by the earlier or later accidents
    or diseases. Where its legislation distinguishes according to origin, Art. 39 does not
    apply and its own degree is used. -/
def art39Degree (combine : Nat → List Nat → Nat) (noDistinction : Bool) (own : Nat)
    (others : List Nat) : Nat :=
  if noDistinction then combine own others else own

/-- Art. 39: a legislation that distinguishes according to origin owes neither information nor
    a combined assessment under this Article. -/
theorem art39_needs_noDistinction (o : OtherIncapacity) (r : Bool) (h : o.noDistinction = false)
    (combine : Nat → List Nat → Nat) (own : Nat) (others : List Nat) :
    art39Information o r = none ∧ art39Degree combine false own others = own := by
  simp [art39Information, art39Degree, h]

/-! ## Claims for pensions, supplementary allowances and death grants (Arts. 40 and 42) -/

/-- The benefit claimed. -/
inductive ClaimKind where
  /-- Art. 40: a pension or supplementary allowance. -/
  | pension
  /-- Art. 42: a death grant (Arts. 42 and 43 of the basic Regulation). -/
  | deathGrant
  deriving DecidableEq, Repr

/-- A claim. -/
structure BenefitClaim where
  kind : ClaimKind
  /-- The Member State of the competent institution. -/
  competent : MemberState
  /-- The Member State of residence of the claimant (the person concerned or the survivors). -/
  residence : MemberState
  /-- The Member State of the institution to which the claim is submitted. -/
  submittedTo : MemberState
  deriving DecidableEq, Repr

/-- Art. 40, first paragraph: it concerns a person or survivors residing in a Member State other
    than that of the legislation. Art. 42 applies to every claim for death grants. -/
def claimArticleApplies (c : BenefitClaim) : Bool :=
  match c.kind with
  | .pension => c.residence != c.competent
  | .deathGrant => true

/-- Arts. 40 and 42, first paragraph: the claim is submitted either to the competent institution
    or to the institution of the place of residence, which sends it to the competent institution.
    The result is the institution that decides on it; `none`: submitted elsewhere. -/
def claimReceivedBy (c : BenefitClaim) : Option MemberState :=
  if c.submittedTo == c.competent || c.submittedTo == c.residence then some c.competent else none

/-- Arts. 40 and 42: the institution of the place of residence sends the claim on. -/
def forwardingDue (c : BenefitClaim) : Bool :=
  c.submittedTo == c.residence && c.submittedTo != c.competent

/-- Arts. 40 and 42, second paragraph: the claim contains the information required under the
    legislation applied by the competent institution. -/
def claimContentLegislation (c : BenefitClaim) : MemberState := c.competent

/-- Arts. 40 and 42: whichever of the two institutions receives the claim, the competent
    institution decides on it. -/
theorem claim_reaches_competent (c : BenefitClaim) (s : MemberState)
    (h : claimReceivedBy c = some s) : s = c.competent := by
  unfold claimReceivedBy at h
  split at h
  · simp at h
    exact h.symm
  · simp at h

/-- Arts. 40 and 42: a claim submitted to the institution of the place of residence is
    admissible and is sent on to the competent institution. -/
theorem residence_route (c : BenefitClaim) (h : c.submittedTo = c.residence)
    (hne : c.residence ≠ c.competent) :
    claimReceivedBy c = some c.competent ∧ forwardingDue c = true := by
  simp [claimReceivedBy, forwardingDue, h, hne]

/-! ## Special schemes for civil servants (Art. 41 and Annex 2, Part C) -/

/-- Annex 2, Part C: the special schemes for civil servants that are not covered by Title III,
    Chapter 2, of the basic Regulation concerning benefits in kind. Germany: special accident
    scheme for civil servants. -/
def annex2C : List MemberState := [.DE]

/-- The cover of a person for benefits in kind in respect of accidents at work. -/
structure CivilServantCover where
  state : MemberState
  /-- The person is entitled to benefits in kind solely on the basis of a special scheme for
      civil servants of that Member State. -/
  solelySpecialScheme : Bool
  /-- The Member State of residence. -/
  residence : MemberState
  /-- The right to receive benefits in kind in the Member State of residence is not subject to
      conditions of insurance or of activity (national law, an input). -/
  residenceUnconditional : Bool
  deriving DecidableEq, Repr

/-- Art. 41(1): the provisions of Title III, Chapter 2, of the basic Regulation on benefits in
    kind apply to such a person only to the extent specified in Annex 2; Part C, which lists the
    scheme as not covered, leaves none of them applicable. Art. 41(2) with Art. 32(2), second
    subparagraph: the institution of another Member State does not, on those grounds alone,
    become responsible for bearing the costs of benefits in kind or in cash provided to the person
    or the family members. -/
def chapter2InKindApplies (c : CivilServantCover) : Bool :=
  !(c.solelySpecialScheme && annex2C.contains c.state)

/-- Art. 41(2) with Art. 32(3): such a person residing in a Member State where the right to
    benefits in kind is not subject to conditions of insurance or activity is liable to pay the
    full costs of the benefits in kind provided in the country of residence. -/
def liableForFullCosts (c : CivilServantCover) : Bool :=
  !chapter2InKindApplies c && c.residenceUnconditional

/-- Art. 41(1): outside the scheme listed in Annex 2, Part C, Chapter 2 applies as usual. -/
theorem chapter2_applies_outside_annex (c : CivilServantCover) (h : c.state ≠ .DE) :
    chapter2InKindApplies c = true := by
  simp [chapter2InKindApplies, annex2C, h]

/-- Art. 41(2) with Art. 32(3): the liability for full costs concerns only persons covered solely
    by the German special accident scheme for civil servants. -/
theorem full_costs_only_annex (c : CivilServantCover) (h : liableForFullCosts c = true) :
    c.state = .DE ∧ c.solelySpecialScheme = true := by
  simp only [liableForFullCosts, chapter2InKindApplies, annex2C, Bool.and_eq_true,
    Bool.not_eq_true', Bool.not_eq_false'] at h
  obtain ⟨⟨h1, h2⟩, _⟩ := h
  simp at h2
  exact ⟨h2, h1⟩

end EuLaw.Social.AccidentsProcedure
