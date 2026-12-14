import EuLawLean.Social.SocialSecurity

/-!
# Miscellaneous provisions: Title V (Arts. 76 to 85) of Regulation (EC) No 883/2004

Cooperation between authorities and institutions, personal data, electronic documents, funding,
exemptions, claims submitted in another Member State, medical examinations, Annex XI, collection
of contributions and recovery of benefits, and the rights of institutions against liable third
parties.

Source: Regulation (EC) No 883/2004 on the coordination of social security systems,
<https://eur-lex.europa.eu/eli/reg/2004/883/oj>, Title V, in the consolidated text
`02004R0883-20261101` retrieved from CELLAR on 12 December 2026, compared with the previous
consolidated text `02004R0883-20190731`. Arts. 76 to 85 were not amended by Regulation (EU)
2026/2359; the only change in Title V is the deletion of Art. 86 (bilateral agreements with
Luxembourg), which is not modelled here. The words "the European Commission" in Arts. 78(1) and
79 come from Regulation (EU) No 465/2012 and change nothing of substance. No version is therefore
selected by date in this module, except for Art. 87(6) of Regulation (EC) No 987/2009 (refund of
the cost of medical examinations and administrative checks), whose second sentence applies from
1 November 2026 (Art. 97, second paragraph, point (1)(l), of Regulation 987/2009 as amended,
consolidated text `02009R0987-20261101`).

## What is modelled

1. Art. 76: free administrative assistance and the reimbursable expenses (para. 2), measures for
   a failure to inform (paras 4 and 5), the dialogue between institutions and the referral to
   the Administrative Commission (para. 6), languages (para. 7).
2. Art. 77: the data protection law governing each stage of a transmission of personal data.
3. Art. 78(3) and (4): electronic documents.
4. Art. 79: Commission funding, at most the cost of the activity.
5. Art. 80: exemptions from fees for documents and from consular authentication.
6. Art. 81: claims, declarations and appeals submitted within the time limit to a corresponding
   body of another Member State.
7. Art. 82, with Art. 87(1), (2) and (6) of Regulation 987/2009: medical examinations in another
   Member State, the binding findings and the refund of their cost.
8. Art. 83: the version of Annex XI applicable on a date, and the Annex XI entries applied to the
   outcome of the general rules (the entries are Annex data).
9. Art. 84: recovery with the guarantees and privileges of the Member State where it takes place,
   recognition of enforceable decisions, and the rank of a foreign institution's claim in
   enforcement, bankruptcy or settlement proceedings (non-discrimination proved on a
   distribution of assets).
10. Art. 85: subrogation and direct rights of institutions against liable third parties, the
    exclusion of the civil liability of employers and their employees, and the rights of the
    institution of residence or stay under a waiver agreement.

## Case law

Fetched from CELLAR and read in their operative parts. Both interpret Art. 93(1) of Regulation
(EEC) No 1408/71, the predecessor of Art. 85(1), in substantially the same words:
* C-428/92 Deutsche Angestellten-Krankenkasse, 2 June 1994 (CELEX `61992CJ0428`): the
  conditions and extent of the institution's right of recoupment are determined by the law of
  the Member State to which the institution is subject; provisions of the State where the injury
  occurred that exclude recoupment by social security institutions do not apply to it. The
  benefits concerned include costs incurred in the State of the injury, such as hospital and
  transport costs (para. 20); Art. 93(1) does not alter the rules determining whether and to
  what extent the third party is liable, in principle those of the State of the injury
  (para. 21).
* C-397/96 Kordel, 21 September 1999 (CELEX `61996CJ0397`): the victim's rights against the
  person who caused the injury, and the conditions of an action for damages, are determined by
  the law of the State where the injury was sustained, including its rules of private
  international law (point 1); the subrogation and its extent are determined by the law of the
  institution's Member State, but cannot exceed the rights of the victim under the law of the
  State of the injury (point 2); the court applies the institution's law even where it excludes
  or limits the subrogation (point 3).

## Assumptions (also stated at each definition)

* Art. 76(2): once an expense of a reimbursable nature exceeds the limit set by the
  Administrative Commission, the whole expense is reimbursed. The other reading (only the part
  above the limit) is `RefundReading.excess`; `excess_le_whole` compares them.
* Art. 76(5): "equivalent to those applicable to similar situations under domestic law" is read
  as no more severe than the domestic measure, severity being a number (for example an amount).
* Art. 76(6): the reasonable period is not fixed by the text and is an input. The one-month and
  six-month periods of Arts. 5(5) and 6(3) of Regulation 987/2009 belong to those provisions and
  are not used here.
* Art. 76(7): which languages are official languages of the Member States and of the Union
  institutions is an input (Art. 342 TFEU and Regulation No 1, not in this text).
* Art. 81: the time limit is set by the legislation of the first Member State and is an input;
  it is not computed under Regulation (EEC, Euratom) No 1182/71, which governs only time limits
  of Union acts.
* Art. 87(6) of Regulation 987/2009: the version is chosen by the date on which the examination
  or check is carried out.
* Art. 84(3): national insolvency law is replaced by a simplified ranking with two classes
  (privileged claims paid first, then ordinary claims, each pro rata and rounded down), enough to
  compare a domestic and a foreign institution; which claims of its own institutions the law of
  the proceedings privileges is an input.
* Art. 85(1): the direct right is capped, like the subrogation, by the third party's liability
  under the law of the State of the injury (DAK, para. 21: Art. 93(1) did not alter the rules
  on whether and to what extent the third party is liable). Kordel decides the cap only for
  subrogation.
* Art. 85(3): outside the case of point (a) (injury in the territory of the Member State of
  residence or stay, benefits covered by the waiver), the competent institution is taken as the
  institution responsible for providing benefits under paragraph 1.
* Art. 85(2): only the exclusion of liability under the legislation of the Member State whose
  institution provides the benefits is modelled; whether the law of the State of the injury also
  excludes it is part of the third party's liability (an input).

## Not modelled

Art. 76(1) (communication of implementing measures and legislative changes), Art. 76(3)
(direct communication), Art. 76(4), first and second subparagraphs (mutual information and
replies within a reasonable period), Art. 77(2) (transmission under Union data protection law)
and Art. 78(1) and (2) (progressive use of new technologies, each Member State managing its own
part) state duties without a computation and are not modelled. The content of Annex XI, the
procedures for recovery in Regulation 987/2009 (Arts. 71 to 86), the medical examination
procedure beyond Art. 87(1), (2) and (6) of that Regulation, the waiver agreements themselves
(Arts. 35(3) and 41(2) of Regulation 883/2004) and national liability law are inputs or are not
modelled.
-/

namespace EuLaw.Social.CoordinationCooperation

open EuLaw.Time EuLaw.Social.SocialSecurity

/-! ## Administrative assistance (Art. 76(2)) -/

/-- An expense incurred by an authority or institution in giving administrative assistance to
    another Member State. -/
structure AssistanceExpense where
  amount : Nat
  /-- The Administrative Commission has established that expenses of this nature are
      reimbursable. -/
  reimbursableNature : Bool
  /-- The limit set by the Administrative Commission above which reimbursement is due. -/
  limit : Nat
  deriving DecidableEq, Repr

/-- The two readings of "the limits above which their reimbursement is due". -/
inductive RefundReading where
  /-- The default: above the limit, the whole expense is reimbursed. -/
  | whole
  /-- Only the part of the expense above the limit is reimbursed. -/
  | excess
  deriving DecidableEq, Repr

/-- Art. 76(2): the assistance is, as a rule, free of charge; expenses of a reimbursable nature
    above the limit are reimbursed. -/
def assistanceRefund (e : AssistanceExpense) (r : RefundReading := .whole) : Nat :=
  if e.reimbursableNature && decide (e.limit < e.amount) then
    match r with
    | .whole => e.amount
    | .excess => e.amount - e.limit
  else 0

/-- Art. 76(2): an expense that the Administrative Commission has not classed as reimbursable is
    never reimbursed, whatever its amount. -/
theorem free_of_charge (e : AssistanceExpense) (r : RefundReading)
    (h : e.reimbursableNature = false) : assistanceRefund e r = 0 := by
  simp [assistanceRefund, h]

/-- Art. 76(2): an expense up to the limit is never reimbursed. -/
theorem below_limit_free (e : AssistanceExpense) (r : RefundReading) (h : e.amount ≤ e.limit) :
    assistanceRefund e r = 0 := by
  have : ¬ e.limit < e.amount := by omega
  simp [assistanceRefund, this]

/-- Art. 76(2): the reimbursement never exceeds the expense, and the reading "excess only" never
    gives more than the reading "whole". -/
theorem excess_le_whole (e : AssistanceExpense) :
    assistanceRefund e .excess ≤ assistanceRefund e .whole ∧
      assistanceRefund e .whole ≤ e.amount := by
  unfold assistanceRefund
  split
  · exact ⟨Nat.sub_le _ _, Nat.le_refl _⟩
  · exact ⟨Nat.le_refl _, Nat.zero_le _⟩

/-- The date from which the second sentence of Art. 87(6) of Regulation 987/2009 applies
    (Art. 97, second paragraph, point (1)(l), of that Regulation): 1 November 2026. -/
def checkRefundAmendment : Date := ⟨2026, 11, 1⟩

/-- Art. 87(6) of Regulation 987/2009, an exception to Art. 76(2): the debtor institution that
    requested a medical examination or administrative check refunds its effective cost to the
    institution that carried it out. From 1 November 2026 nothing is claimed if that institution
    also uses the findings to grant benefits for its own account to the person concerned. -/
def checkRefund (carriedOut : Date) (cost : Nat) (usedForOwnBenefits : Bool) : Nat :=
  if checkRefundAmendment ≤ carriedOut && usedForOwnBenefits then 0 else cost

/-- Art. 87(6) of Regulation 987/2009, former text: the cost was always refunded. -/
theorem checkRefund_before (d : Date) (cost : Nat) (u : Bool) (h : d < checkRefundAmendment) :
    checkRefund d cost u = cost := by
  have : ¬ checkRefundAmendment ≤ d := fun h' => absurd (Nat.lt_of_lt_of_le h h') (Nat.lt_irrefl _)
  simp [checkRefund, this]

/-! ## Information duties and measures (Art. 76(4) and (5)) -/

/-- A measure taken under national law against a person concerned. -/
structure InformationMeasure where
  /-- The person failed to inform the institutions as soon as possible of a change in personal
      or family situation affecting the right to benefits (Art. 76(4), third subparagraph). -/
  failedToInform : Bool
  /-- The measure is proportionate. -/
  proportionate : Bool
  /-- Its severity (for example the amount of a penalty or the months of suspension). -/
  severity : Nat
  /-- The severity of the measure applicable to similar situations under domestic law. -/
  domesticSeverity : Nat
  /-- The measure makes it impossible or excessively difficult in practice to exercise the
      rights conferred by the Regulation. -/
  excessivelyDifficult : Bool
  deriving DecidableEq, Repr

/-- Art. 76(5): a measure may be applied only for a failure to inform, if it is proportionate,
    equivalent to (assumption: no more severe than) the domestic measure, and does not make the
    exercise of the rights impossible or excessively difficult. -/
def measureAllowed (m : InformationMeasure) : Bool :=
  m.failedToInform && m.proportionate && decide (m.severity ≤ m.domesticSeverity) &&
    !m.excessivelyDifficult

/-- Art. 76(5): a measure more severe than the one applicable to a similar domestic situation is
    never allowed, however proportionate. -/
theorem harsher_than_domestic (m : InformationMeasure) (h : m.domesticSeverity < m.severity) :
    measureAllowed m = false := by
  have : ¬ m.severity ≤ m.domesticSeverity := by omega
  simp [measureAllowed, this]

/-- Art. 76(5): a person who informed the institutions in time cannot be subject to such a
    measure. -/
theorem no_measure_without_failure (m : InformationMeasure) (h : m.failedToInform = false) :
    measureAllowed m = false := by
  simp [measureAllowed, h]

/-! ## Dialogue and the Administrative Commission (Art. 76(6)) -/

/-- Who calls on the Administrative Commission. -/
inductive Actor where
  /-- A competent authority (Art. 1(m)). -/
  | authority
  /-- An institution (Art. 1(p)). -/
  | institution
  /-- The person concerned. -/
  | person
  deriving DecidableEq, Repr

/-- A difficulty in the interpretation or application of the Regulation. -/
structure Difficulty where
  /-- The difficulty could jeopardise the rights of a person covered by the Regulation. -/
  jeopardisesRights : Bool
  /-- The competent Member State and the Member State of residence of the person. -/
  competent : MemberState
  residence : MemberState
  /-- The Member State whose institution contacted the institutions of the Member States
      concerned, if any. -/
  contactedBy : Option MemberState
  /-- A solution has been found. -/
  solved : Bool
  /-- A reasonable period has elapsed since the contact (input: the text fixes no period). -/
  reasonablePeriodElapsed : Bool
  deriving DecidableEq, Repr

/-- Art. 76(6): the institution of the competent Member State or of the Member State of residence
    contacted the institutions concerned. -/
def Difficulty.contactMade (d : Difficulty) : Bool :=
  match d.contactedBy with
  | some m => m == d.competent || m == d.residence
  | none => false

/-- Art. 76(6): the actor may call on the Administrative Commission to intervene: the
    authorities concerned, once contact was made and no solution was found within a reasonable
    period. -/
def mayCallOnCommission (a : Actor) (d : Difficulty) : Bool :=
  a == .authority && d.jeopardisesRights && d.contactMade && !d.solved &&
    d.reasonablePeriodElapsed

/-- Art. 76(6): the person concerned cannot call on the Administrative Commission under this
    provision; it is for the authorities. -/
theorem person_cannot_refer (d : Difficulty) : mayCallOnCommission .person d = false := rfl

/-- Art. 76(6): no referral before the institutions have tried to find a solution for a
    reasonable period. -/
theorem dialogue_first (a : Actor) (d : Difficulty) (h : d.reasonablePeriodElapsed = false) :
    mayCallOnCommission a d = false := by
  simp [mayCallOnCommission, h]

/-- Art. 76(6): contact by the institution of a third Member State (neither competent nor of
    residence) does not open the referral. -/
theorem third_state_contact (a : Actor) (d : Difficulty) (m : MemberState)
    (hc : d.contactedBy = some m) (h1 : m ≠ d.competent) (h2 : m ≠ d.residence) :
    mayCallOnCommission a d = false := by
  simp [mayCallOnCommission, Difficulty.contactMade, hc, h1, h2]

/-! ## Languages (Art. 76(7)) -/

/-- The language of an application or document, as the input needs it. -/
structure Language where
  /-- An official language of another Member State. -/
  officialInAnotherState : Bool
  /-- Recognised as an official language of the institutions of the Union (Art. 290 EC, now
      Art. 342 TFEU). -/
  officialOfUnion : Bool
  deriving DecidableEq, Repr

/-- Art. 76(7): an authority, institution or tribunal may reject an application or document on
    the ground of its language only if the language is not an official language of another
    Member State recognised as an official language of the Union institutions. -/
def mayRejectForLanguage (l : Language) : Bool := !(l.officialInAnotherState && l.officialOfUnion)

/-- Art. 76(7): a document in an official language of another Member State that is an official
    language of the Union is never rejected for its language. -/
theorem official_language_accepted (l : Language) (h1 : l.officialInAnotherState = true)
    (h2 : l.officialOfUnion = true) : mayRejectForLanguage l = false := by
  simp [mayRejectForLanguage, h1, h2]

/-- Art. 76(7) protects only languages of the Union institutions: a language that is official in
    a Member State but not an official language of the Union is not protected. -/
theorem regional_language_unprotected (l : Language) (h : l.officialOfUnion = false) :
    mayRejectForLanguage l = true := by
  simp [mayRejectForLanguage, h]

/-! ## Personal data (Art. 77) -/

/-- What is done with personal data communicated under the Regulations. -/
inductive DataStage where
  /-- The communication by the transmitting Member State. -/
  | transmission
  /-- Any communication from the authority or institution of the receiving Member State. -/
  | onwardCommunication
  | storage
  | alteration
  | destruction
  deriving DecidableEq, Repr

/-- Art. 77(1): the Member State whose data protection legislation governs the stage. -/
def dataLaw (transmitting receiving : MemberState) : DataStage → MemberState
  | .transmission => transmitting
  | _ => receiving

/-- Art. 77(1): once received, every use of the data is governed by the law of the receiving
    Member State, never by that of the transmitting one (when they differ). -/
theorem after_receipt_receiving_law (t r : MemberState) (s : DataStage)
    (h : s ≠ .transmission) : dataLaw t r s = r := by
  cases s <;> simp_all [dataLaw]

/-- Art. 77(1): the transmission itself is governed by the law of the transmitting State. -/
theorem transmission_transmitting_law (t r : MemberState) : dataLaw t r .transmission = t := rfl

/-! ## Electronic documents (Art. 78(3) and (4)) -/

/-- An electronic document sent or issued by an institution. -/
structure ElectronicDocument where
  /-- Sent or issued in conformity with the Regulation and the Implementing Regulation. -/
  inConformity : Bool
  /-- The receiving institution has declared that it can receive electronic documents. -/
  receiverDeclared : Bool
  /-- The computer system has the safeguards necessary to prevent any alteration, disclosure or
      unauthorised access to the recording. -/
  safeguards : Bool
  /-- The recorded information can at any time be reproduced in an immediately readable
      form. -/
  reproducible : Bool
  deriving DecidableEq, Repr

/-- Art. 78(3): the document may be rejected on the ground that it was received by electronic
    means. -/
def ElectronicDocument.mayRejectAsElectronic (d : ElectronicDocument) : Bool :=
  !(d.inConformity && d.receiverDeclared)

/-- Art. 78(4): the electronic document is valid. -/
def ElectronicDocument.valid (d : ElectronicDocument) : Bool := d.safeguards && d.reproducible

/-- Art. 78(3), second sentence: a reproduction or recording is presumed correct and accurate
    unless there is proof to the contrary. -/
def presumedAccurate (proofToContrary : Bool) : Bool := !proofToContrary

/-- Art. 78(3): before the receiving institution has declared that it can receive electronic
    documents, it may still insist on another means. -/
theorem undeclared_may_reject (d : ElectronicDocument) (h : d.receiverDeclared = false) :
    d.mayRejectAsElectronic = true := by
  simp [ElectronicDocument.mayRejectAsElectronic, h]

/-- Art. 78(3): the presumption of accuracy is rebuttable. -/
theorem presumption_rebuttable : presumedAccurate false = true ∧ presumedAccurate true = false :=
  ⟨rfl, rfl⟩

/-! ## Funding (Art. 79) -/

/-- The activities that the Commission may fund. -/
inductive FundedActivity where
  /-- (a) improving exchanges of information between authorities and institutions, in
      particular electronic exchange of data. -/
  | informationExchange
  /-- (b) informing the persons covered and their representatives of their rights and
      obligations. -/
  | informingPersons
  deriving DecidableEq, Repr

/-- Art. 79: the Commission may fund an activity "in full or in part": the amount for a share in
    basis points of the cost, rounded down; a share above 100 % is capped at the full cost. -/
def funding (cost shareBp : Nat) : Nat := cost * min shareBp 10000 / 10000

/-- Art. 79: funding never exceeds the cost of the activity. -/
theorem funding_le_cost (cost shareBp : Nat) : funding cost shareBp ≤ cost := by
  unfold funding
  apply Nat.div_le_of_le_mul
  have : min shareBp 10000 ≤ 10000 := Nat.min_le_right _ _
  rw [Nat.mul_comm 10000 cost]
  exact Nat.mul_le_mul_left cost this

/-- Art. 79: funding in full is the whole cost. -/
theorem funding_full (cost : Nat) : funding cost 10000 = cost := by
  simp [funding]

/-! ## Exemptions (Art. 80) -/

/-- The legislation under which a certificate or document must be produced. -/
inductive RequiredUnder where
  /-- The legislation of the Member State charging the fee. -/
  | ownLegislation
  /-- The legislation of another Member State. -/
  | otherState
  /-- The Regulation itself. -/
  | regulation
  deriving DecidableEq, Repr

/-- Art. 80(1): the taxes, stamp duty, notarial or registration fees charged by a Member State for
    a certificate. `ordinaryFee` is the fee without any exemption or reduction, `domesticFee` the
    fee its legislation charges, after exemption or reduction, for a similar certificate required
    under its own legislation. The exemption or reduction is extended to certificates required
    under the legislation of another Member State or under the Regulation. -/
def certificateFee (_ : RequiredUnder) (ordinaryFee domesticFee : Nat) : Nat :=
  min ordinaryFee domesticFee

/-- Art. 80(1): a certificate exempt from fees when required by the Member State's own
    legislation is also exempt when required by another Member State's legislation or by the
    Regulation. -/
theorem exemption_extended (r : RequiredUnder) (o : Nat) : certificateFee r o 0 = 0 := by
  simp [certificateFee]

/-- Art. 80(2): no statement, document or certificate required under the Regulation needs to be
    authenticated by diplomatic or consular authorities. -/
def consularAuthenticationRequired (_ : RequiredUnder) : Bool := false

/-! ## Claims, declarations and appeals (Art. 81) -/

/-- A claim, declaration or appeal which the legislation of one Member State requires to be
    submitted within a specified period to one of its authorities, institutions or tribunals. -/
structure Submission where
  /-- The Member State whose legislation sets the time limit. -/
  competent : MemberState
  /-- The last day of the time limit under that legislation (input). -/
  deadline : Date
  /-- The Member State whose authority, institution or tribunal received it. -/
  receivedIn : MemberState
  /-- The body that received it corresponds to the competent one (Art. 81). -/
  corresponding : Bool := true
  /-- The date of submission to that body. -/
  submitted : Date
  /-- The date on which it reached the competent body after forwarding. -/
  forwarded : Date
  deriving DecidableEq, Repr

/-- Art. 81, third sentence: the date of submission to the body of the second Member State counts
    as the date of submission to the competent body. -/
def Submission.deemedDate (s : Submission) : Date := s.submitted

/-- Art. 81: the submission is admissible: made to the competent body or to a corresponding body
    of another Member State, within the same period. -/
def Submission.admissible (s : Submission) : Bool :=
  (s.receivedIn == s.competent || s.corresponding) && decide (s.submitted ≤ s.deadline)

/-- Art. 81: the deemed date of submission is the date at the body of the second Member State,
    whenever the claim is forwarded. -/
theorem deemed_date_not_forwarding (s : Submission) (d : Date) :
    ({ s with forwarded := d } : Submission).deemedDate = s.deemedDate := rfl

/-- Art. 81: the time taken to forward the claim never affects its admissibility. -/
theorem forwarding_irrelevant (s : Submission) (d : Date) :
    ({ s with forwarded := d } : Submission).admissible = s.admissible := rfl

/-- Art. 81: a claim submitted in time to a corresponding body of another Member State is
    admissible even if it reaches the competent body after the time limit. -/
theorem in_time_abroad (s : Submission) (hc : s.corresponding = true)
    (h : s.submitted ≤ s.deadline) : s.admissible = true := by
  simp [Submission.admissible, hc, h]

/-- Art. 81 does not extend the period: a claim submitted abroad after the time limit is no more
    admissible than one submitted late in the competent State. -/
theorem late_abroad (s : Submission) (h : s.deadline < s.submitted) : s.admissible = false := by
  have : ¬ s.submitted ≤ s.deadline := fun h' => absurd (Nat.lt_of_lt_of_le h h') (Nat.lt_irrefl _)
  simp [Submission.admissible, this]

/-! ## Medical examinations (Art. 82; Art. 87 of Regulation 987/2009) -/

/-- A medical examination provided for by the legislation of the competent Member State. -/
structure Examination where
  /-- The Member State of the competent (debtor) institution. -/
  competent : MemberState
  /-- The Member State where the claimant or beneficiary resides or stays. -/
  personIn : MemberState
  /-- The competent institution has requested the institution of the place of residence or stay
      to carry it out. -/
  requested : Bool
  deriving DecidableEq, Repr

/-- Art. 82 and Art. 87(1) of Regulation 987/2009: the Member State whose institution carries
    out the examination: that of residence or stay, at the request of the competent
    institution. -/
def Examination.examiningState (e : Examination) : MemberState :=
  if e.requested && e.personIn != e.competent then e.personIn else e.competent

/-- Art. 87(2) of Regulation 987/2009: the debtor institution may ask the person to return to
    its Member State for an examination by a doctor of its choice only if the person can make the
    journey without prejudice to his or her health and the debtor institution pays the cost of
    travel and accommodation. -/
def mayRequireReturn (fitToTravel costsPaid : Bool) : Bool := fitToTravel && costsPaid

/-- Art. 82: on request, the institution of the place of residence or stay examines the person
    there; the person need not travel to the competent State. -/
theorem examined_where_resident (e : Examination) (hr : e.requested = true)
    (h : e.personIn ≠ e.competent) : e.examiningState = e.personIn := by
  simp [Examination.examiningState, hr, h]

/-- Art. 87(2) of Regulation 987/2009: a person unfit to travel can never be required to return
    to the competent State. -/
theorem unfit_no_return (c : Bool) : mayRequireReturn false c = false := rfl

/-! ## Annex XI (Art. 83) -/

/-- Art. 91, third paragraph, point (1)(g): the amended Annex XI applies from
    1 November 2026. -/
def annexXIAmendment : Date := ⟨2026, 11, 1⟩

/-- Art. 83: the version of Annex XI to apply on a date: `true` for the version as amended by
    Regulation (EU) 2026/2359. Its content is not modelled. -/
def annexXIAmended (d : Date) : Bool := decide (annexXIAmendment ≤ d)

/-- On 12 December 2026 the amended Annex XI applies. -/
theorem annexXI_amended_now : annexXIAmended ⟨2026, 12, 12⟩ = true := by decide

/-- Art. 83: the legislation of a Member State is implemented with the special provisions of
    Annex XI for that State, where there are any, applied to the outcome of the general rules;
    for a State with no entry in Annex XI the general rules apply unchanged. The entries
    themselves are Annex data, passed as a function. -/
def implement {α : Type} (general : α) (annexXIEntry : Option (α → α)) : α :=
  match annexXIEntry with
  | some f => f general
  | none => general

/-- Art. 83: no Annex XI entry, no special provision. -/
theorem implement_none {α : Type} (g : α) : implement g none = g := rfl

/-- Art. 83: an Annex XI entry displaces the general outcome for that State. -/
theorem implement_some {α : Type} (g : α) (f : α → α) : implement g (some f) = f g := rfl

/-! ## Collection of contributions and recovery of benefits (Art. 84) -/

/-- What a claim is for (Art. 84(1) and (2)). -/
inductive ClaimKind where
  | contributions
  /-- Interest and any other charges on contributions. -/
  | charges
  /-- Benefits provided but not due. -/
  | undueBenefits
  deriving DecidableEq, Repr

/-- The creditor in enforcement, bankruptcy or settlement proceedings in a Member State. -/
inductive Creditor where
  /-- An institution of the Member State where the proceedings take place. -/
  | domesticInstitution
  /-- An institution of another Member State. -/
  | foreignInstitution (state : MemberState)
  /-- Any other creditor, with its rank under the law of the proceedings. -/
  | other (privileged : Bool)
  deriving DecidableEq, Repr

/-- A claim in the proceedings. -/
structure Claim where
  creditor : Creditor
  kind : ClaimKind
  amount : Nat
  deriving DecidableEq, Repr

/-- Art. 84(3): whether the claim is privileged. `hostPrivilege k` says whether the law of the
    Member State of the proceedings privileges claims of kind `k` of its own institutions (an
    input); claims of the institutions of the other Member States enjoy the same privileges. -/
def privileged (hostPrivilege : ClaimKind → Bool) (c : Claim) : Bool :=
  match c.creditor with
  | .domesticInstitution | .foreignInstitution _ => hostPrivilege c.kind
  | .other p => p

/-- The privileged and the ordinary claims of the proceedings. -/
def privilegedTotal (hp : ClaimKind → Bool) (cs : List Claim) : Nat :=
  total (cs.map fun c => if privileged hp c then c.amount else 0)

def ordinaryTotal (hp : ClaimKind → Bool) (cs : List Claim) : Nat :=
  total (cs.map fun c => if privileged hp c then 0 else c.amount)

/-- The amount paid on claim `c` out of `assets` in proceedings with the claims `cs` (which
    include `c`): privileged claims are paid first, then ordinary claims, each class pro rata and
    rounded down. A simplified ranking with two classes, enough to compare a domestic and a
    foreign institution. -/
def payout (hp : ClaimKind → Bool) (assets : Nat) (cs : List Claim) (c : Claim) : Nat :=
  let p := privilegedTotal hp cs
  let o := ordinaryTotal hp cs
  if privileged hp c then
    if p ≤ assets then c.amount else c.amount * assets / p
  else
    let rest := assets - p
    if o ≤ rest then c.amount else c.amount * rest / o

/-- Art. 84(3): a claim of an institution of another Member State has the same rank as the same
    claim of an institution of the Member State of the proceedings. -/
theorem foreign_same_rank (hp : ClaimKind → Bool) (s : MemberState) (k : ClaimKind) (a : Nat) :
    privileged hp ⟨.foreignInstitution s, k, a⟩ = privileged hp ⟨.domesticInstitution, k, a⟩ :=
  rfl

/-- Art. 84(3): in the proceedings, a foreign institution receives exactly what a domestic
    institution would receive for the same claim against the same debtor. -/
theorem foreign_same_payout (hp : ClaimKind → Bool) (assets : Nat) (rest : List Claim)
    (s : MemberState) (k : ClaimKind) (a : Nat) :
    payout hp assets (⟨.foreignInstitution s, k, a⟩ :: rest) ⟨.foreignInstitution s, k, a⟩ =
      payout hp assets (⟨.domesticInstitution, k, a⟩ :: rest) ⟨.domesticInstitution, k, a⟩ :=
  rfl

/-- A privileged claim is paid in full when the assets cover the privileged claims. -/
theorem privileged_paid_in_full (hp : ClaimKind → Bool) (assets : Nat) (cs : List Claim)
    (c : Claim) (h : privileged hp c = true) (ha : privilegedTotal hp cs ≤ assets) :
    payout hp assets cs c = c.amount := by
  simp [payout, h, ha]

/-- Art. 84(2): an enforceable decision of another Member State relating to the collection of
    contributions or the recovery of benefits is enforced in a Member State if that State's
    legislation does not require a declaration of enforceability, or once it is declared
    enforceable. -/
def enforceable (declarationRequired declared : Bool) : Bool := !declarationRequired || declared

/-! ## Rights of institutions against liable third parties (Art. 85) -/

/-- The right that the institution responsible for providing benefits has against the third
    party under the legislation it applies (Art. 85(1); DAK and Kordel: that law decides). -/
inductive InstitutionRight where
  /-- (a) subrogation to the rights of the beneficiary against the third party. -/
  | subrogation
  /-- (b) a direct right against the third party. -/
  | direct
  /-- The institution's legislation gives no right, or excludes it. -/
  | none
  deriving DecidableEq, Repr

/-- Who caused the injury. -/
inductive ThirdParty where
  /-- The employer of the injured person or one of its employees. -/
  | employerOrEmployee
  | other
  deriving DecidableEq, Repr

/-- An injury giving rise to benefits under the legislation of one Member State. -/
structure Injury where
  /-- The Member State whose legislation the institution responsible for benefits applies. -/
  institutionState : MemberState
  /-- The Member State where the events causing the injury occurred. -/
  eventState : MemberState
  /-- The benefits provided in respect of the injury (including costs incurred in the State of
      the injury, such as hospital and transport costs: DAK, para. 20). -/
  benefits : Nat
  /-- The right of the institution under its own legislation. -/
  right : InstitutionRight
  /-- The amount that right reaches under the institution's legislation (Kordel, point 2; DAK:
      conditions and extent), for example the benefits provided, or less if its law limits
      it. -/
  extent : Nat
  /-- The liability of the third party under the law of the State of the injury, including its
      rules of private international law (Kordel, point 1; DAK, para. 21): what the victim can
      claim. -/
  liability : Nat
  thirdParty : ThirdParty := .other
  /-- Art. 85(2): the legislation of the institution's Member State excludes the civil liability
      of employers or their employees in this case. -/
  employerLiabilityExcluded : Bool := false
  deriving DecidableEq, Repr

/-- Art. 85(1): it concerns injuries resulting from events occurring in another Member State
    than the one whose legislation provides the benefits. -/
def Injury.crossBorder (i : Injury) : Bool := i.institutionState != i.eventState

/-- Art. 85(2): the employer's or employees' liability is excluded under the legislation of the
    institution's Member State, for the person and for the institution. -/
def Injury.excluded (i : Injury) : Bool :=
  i.thirdParty == .employerOrEmployee && i.employerLiabilityExcluded

/-- Art. 85(1) and (2): what the institution can recover from the third party, recognised by
    every Member State; `none` when Art. 85 does not apply (the events occurred in the
    institution's own State). The extent follows the institution's law, capped by the third
    party's liability under the law of the State of the injury (Kordel, point 2; for the direct
    right, assumption based on DAK, para. 21). -/
def Injury.recovery (i : Injury) : Option Nat :=
  if !i.crossBorder then none
  else if i.excluded then some 0
  else match i.right with
    | .subrogation | .direct => some (min i.extent i.liability)
    | .none => some 0

/-- Art. 85(1), Kordel point 2: the institution never recovers more than the victim could claim
    under the law of the State of the injury. -/
theorem recovery_le_liability (i : Injury) (r : Nat) (h : i.recovery = some r) :
    r ≤ i.liability := by
  unfold Injury.recovery at h
  split at h
  · simp at h
  · split at h
    · simp at h; omega
    · split at h <;> simp at h <;> omega

/-- Art. 85(1), DAK and Kordel point 3: the extent set by the institution's own law also bounds
    the recovery, even where it is lower than the third party's liability. -/
theorem recovery_le_extent (i : Injury) (r : Nat) (h : i.recovery = some r) : r ≤ i.extent := by
  unfold Injury.recovery at h
  split at h
  · simp at h
  · split at h
    · simp at h; omega
    · split at h <;> simp at h <;> omega

/-- Art. 85(1), DAK: a rule of the State of the injury excluding recoupment by social security
    institutions plays no part; with a right under its own law and a liable third party, the
    institution recovers. -/
theorem foreign_exclusion_irrelevant (i : Injury) (hc : i.crossBorder = true)
    (hx : i.excluded = false) (hr : i.right = .subrogation) :
    i.recovery = some (min i.extent i.liability) := by
  simp [Injury.recovery, hc, hx, hr]

/-- Art. 85(2): where the institution's legislation excludes the liability of the employer or its
    employees, nothing is recovered from them, whatever the law of the State of the injury
    says. -/
theorem employer_exclusion (i : Injury) (hc : i.crossBorder = true)
    (ht : i.thirdParty = .employerOrEmployee) (he : i.employerLiabilityExcluded = true) :
    i.recovery = some 0 := by
  simp [Injury.recovery, Injury.excluded, hc, ht, he]

/-- Art. 85(2), second subparagraph: where their liability is not excluded, the rights against
    the employer or employees follow paragraph 1. -/
theorem employer_not_excluded (i : Injury) (hc : i.crossBorder = true)
    (he : i.employerLiabilityExcluded = false) (hr : i.right = .direct) :
    i.recovery = some (min i.extent i.liability) := by
  simp [Injury.recovery, Injury.excluded, hc, he, hr]

/-- Art. 85(1) concerns only events occurring in another Member State. -/
theorem domestic_injury_outside (i : Injury) (h : i.institutionState = i.eventState) :
    i.recovery = none := by
  simp [Injury.recovery, Injury.crossBorder, h]

/-- An injury under Art. 85(3): a waiver agreement under Art. 35(3) or Art. 41(2), or
    reimbursement that does not depend on the amount of benefits actually provided. -/
structure WaiverCase where
  /-- The competent Member State. -/
  competent : MemberState
  /-- The Member State of residence or stay of the person. -/
  residenceOrStay : MemberState
  /-- The Member State in whose territory the injury was sustained. -/
  injuryState : MemberState
  /-- A waiver agreement between the two States or their authorities, or a reimbursement that
      does not depend on the amount of benefits actually provided. -/
  waiverOrFixed : Bool
  /-- The benefit is covered by the waiver agreement or the fixed reimbursement. -/
  covered : Bool
  /-- The institution of residence or stay accorded the benefit. -/
  accordedByResidence : Bool
  deriving DecidableEq, Repr

/-- Art. 85(3)(a) and (b): the institution of residence or stay exercises the right of
    subrogation or direct action, under the legislation it applies, for benefits it accorded in
    respect of an injury sustained in its territory; the person is deemed insured with it and it
    is deemed the institution responsible. Art. 85(3)(c): for benefits not covered, paragraphs 1
    and 2 remain applicable, so the competent institution acts. The result is the Member State
    whose institution holds the right and whose legislation governs it. Assumption: in any other
    case (for example an injury sustained in a third Member State), paragraph 1 applies with the
    competent institution as the institution responsible for providing benefits. -/
def WaiverCase.rightHolder (w : WaiverCase) : MemberState :=
  if w.waiverOrFixed && w.covered && w.accordedByResidence &&
      w.injuryState == w.residenceOrStay then w.residenceOrStay
  else w.competent

/-- Art. 85(3)(a): in the case of a waiver agreement, the institution that acts applies the
    legislation of the State where the injury was sustained: no cross-border conflict of laws
    remains. -/
theorem waiver_same_law (w : WaiverCase) (h : w.rightHolder ≠ w.competent) :
    w.rightHolder = w.injuryState := by
  unfold WaiverCase.rightHolder at h ⊢
  split
  · rename_i hc
    simp only [Bool.and_eq_true, beq_iff_eq] at hc
    exact hc.2.symm
  · rename_i hc
    simp [hc] at h

/-- Art. 85(3)(c): a benefit not covered by the waiver stays with the competent institution under
    paragraphs 1 and 2. -/
theorem uncovered_competent (w : WaiverCase) (h : w.covered = false) :
    w.rightHolder = w.competent := by
  simp [WaiverCase.rightHolder, h]

end EuLaw.Social.CoordinationCooperation
