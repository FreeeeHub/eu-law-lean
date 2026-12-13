import EuLawLean.Social.ImplementingGeneralProvisions

/-!
# Procedures for the applicable legislation: Title II of Regulation (EC) No 987/2009

Prior information and A1 attestations, the procedure for persons active in two or more Member
States, the option of contract staff, requests for exceptions, doubts about attestations,
cooperation between institutions and obligations of the employer.

Source: Regulation (EC) No 987/2009 laying down the procedure for implementing Regulation (EC)
No 883/2004 (the implementing Regulation), <https://eur-lex.europa.eu/eli/reg/2009/987/oj>,
Arts. 15 to 21 (Title II, with Art. 19a), in the consolidated text `02009R0987-20261101`
retrieved from CELLAR on 12 December 2026, and the previous consolidated text
`02009R0987-20180101` for the provisions whose amended version does not apply yet. "Basic
Regulation" means Regulation (EC) No 883/2004; its Arts. 11 to 16 (Title II) determine the
legislation applicable and are modelled in `EuLawLean/Social/SocialSecurity.lean`.

## Versions

Regulation (EU) 2026/2359 amended Title II with two dates of application (Art. 97, second
paragraph, of the implementing Regulation as amended):

* from 1 November 2026 (point (1)(d)): Art. 19(2) (standardised format) and (3) (proper
  assessment);
* from 2 November 2028 (point (2)(c) to (f)): Art. 15 as a whole; Art. 16(1), (2), (3) and (5);
  Art. 19a; Art. 20(3) and (4);
* not amended by Regulation 2026/2359: Art. 16(4) and (6), Arts. 17 and 18, Art. 19(1),
  Art. 20(1) and (2), Art. 21.

So on 12 December 2026 the old Art. 15 (information "whenever possible in advance", no
exemption) and the old Art. 16 (every initial determination provisional) still apply, Art. 19a
and the 35 working days of Art. 20 do not, and doubts about an A1 attestation follow Art. 5. The
version is selected with `versionOn` (2 November 2028) of `EuLawLean/Social/SocialSecurity.lean`
and, for Art. 19, with `firstStageApplies` (1 November 2026) of
`EuLawLean/Social/ImplementingGeneralProvisions.lean`.

## What is modelled

1. Art. 15: who informs which institution and when, for postings (Art. 12 of the basic
   Regulation), civil servants and persons called up (Art. 11(3)(b) and (d)) and workers on
   vessels (Art. 11(4)); the request for an attestation and the automatic acknowledgement of
   receipt (para. 1a); the exemptions for business trips and for activities of no more than three
   consecutive days of work within 30 consecutive days outside the construction sector
   (para. 1b); the evidence that answers a request of the host institution (para. 1c).
2. Art. 16: the determination by the institution of the place of residence, provisional or not,
   the two-month period after which a provisional determination becomes definitive, timely and
   late objections, the common agreement of para. 4, who is informed (paras. 2, 3 and 5), the
   employer informing on the person's behalf (para. 1) and the institution acting on its own
   initiative (para. 6).
3. Art. 17: the option of contract staff of the European Communities exercised when the
   employment contract is concluded, among the legislations of Art. 15 of the basic Regulation.
4. Art. 18: the authority to which a request for an exception under Art. 16 of the basic
   Regulation is submitted.
5. Art. 19: the attestation of the applicable legislation, due on request, with the standardised
   format and the proper assessment required from 1 November 2026.
6. Art. 19a: the time limits of the issuing institution (30 working days to withdraw or rectify,
   or to forward the evidence; ten working days in urgent cases; without delay for fraud), the
   retroactive effect, the further request and the referral to the Administrative Commission.
7. Art. 20: the information on the start of the legislation sent to the previous Member State,
   the 35 working days for replies and the host institution proceeding as if no attestation had
   been issued.
8. Art. 21: the obligations of an employer established outside the competent Member State and the
   payment of contributions by the employee on its behalf.

Time limits: Regulation (EEC, Euratom) No 1182/71 as in the general provisions module
(`monthsEnd`, `workingDaysEnd`); public holidays are an input.

Assumptions (also stated at each definition):
* The version of Arts. 15, 16, 19a and 20 is that of the date of the event that starts the
  procedure: the start of the activity (Art. 15), the information of the institutions concerned
  (Art. 16), the receipt of the request (Arts. 19a and 20). Regulation (EU) 2026/2359 has no
  transitional rule for procedures pending on 2 November 2028.
* Art. 15(1b): "activities with a total duration of no more than three consecutive days of work
  within a period of 30 consecutive days" is read as: the days of work in the host Member State
  within any 30 consecutive days are at most three and consecutive (`daysOfWork`,
  `consecutive`). Whether an activity is in the construction sector as defined in Annex 6 is an
  input.
* Art. 16(2) and (3) (new): a determination that the legislation of the Member State of residence
  applies is not provisional and is not subject to the two-month period.
* Art. 16(3): the two months run from the day on which the institutions concerned were informed
  (the last of them, if on different days), and an objection is in time if it reaches the
  institution of the place of residence by the end of the period.
* Art. 16(4): a common agreement prevails in both versions (the old para. 3 said so expressly).
  During a dispute, the provisional determination of para. 2 is kept as the provisional
  legislation; Art. 16(4) also refers to Art. 6, whose order of priority can give another State
  (`dispute_readings_differ`).
* Art. 17: the option is exercised on the day the employment contract is concluded.
* Art. 20(2): no information is sent when the previous legislation is that of the same Member
  State.

Not modelled: the content of the attestation and of the information exchanged (laid down by the
Administrative Commission); Art. 19(1) (information and assistance, a general duty); the duty of
the requesting institution to substantiate its request with supporting documentation
(Art. 19a(1)); the consideration by the Member States of Art. 16 of the basic Regulation where a
retroactive withdrawal risks a disproportionate outcome (Art. 19a(2), third sentence); the decision
under Art. 16 of the basic Regulation itself, which is a common agreement of the authorities;
whether a missing prior information or notice under Art. 21(2) has consequences under national
law. Art. 14 of the implementing Regulation is in `EuLawLean/Social/SocialSecurity.lean`.
-/

namespace EuLaw.Social.ApplicableLegislationProcedure

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social.ImplementingGeneralProvisions
open EuLaw.Institutions.AccessToDocuments (addWorkingDays_mono)

/-! ## Art. 15: information to the institutions concerned -/

/-- The provision of the basic Regulation under which a person works in a Member State other than
    the competent one (heading of Art. 15). -/
inductive Basis where
  /-- Art. 12 (posting, temporary self-employed activity): Art. 15(1) to (1d). -/
  | posting
  /-- Art. 11(3)(b), civil servants: Art. 15(2) (new), Art. 15(1) (old). -/
  | civilServant
  /-- Art. 11(3)(d), persons called up for military or civilian service: Art. 15(2). -/
  | calledUp
  /-- Art. 11(4), an employee on board a vessel flying the flag of another Member State:
      Art. 15(3). -/
  | vessel
  deriving DecidableEq, Repr

/-- An activity in a Member State other than the competent one. -/
structure CrossBorderActivity where
  basis : Basis
  start : Date
  /-- The activity, for Art. 1(2)(eb) (business trip). -/
  trip : Trip
  /-- The construction sector as defined in Annex 6 (input). -/
  construction : Bool := false
  /-- Days of work in the host Member State within 30 consecutive days. -/
  daysOfWork : Nat
  /-- Those days are consecutive. -/
  consecutive : Bool := true
  deriving DecidableEq, Repr

/-- Art. 15(1b), second subparagraph (from 2 November 2028): outside the construction sector, an
    activity of no more than three consecutive days of work within 30 consecutive days
    (assumption on the reading). -/
def shortActivity (a : CrossBorderActivity) : Bool :=
  !a.construction && a.consecutive && decide (a.daysOfWork ≤ 3)

/-- Art. 15(1b): the activity is exempt from paras. 1 and 1a: a business trip (Art. 1(2)(eb)), or
    a short activity. -/
def exempt (a : CrossBorderActivity) : Bool := isBusinessTrip a.start a.trip || shortActivity a

/-- When the employer (or the person who is not employed) must inform the competent institution
    of the Member State whose legislation is applicable. -/
inductive Timing where
  /-- Before the start of the activity (Art. 15(1), new). -/
  | beforeStart
  /-- Whenever possible in advance, or before the start (Art. 15(1) (old), (2) and (3)). -/
  | wheneverPossible
  /-- No prior information (Art. 15(1b), new). -/
  | notRequired
  deriving DecidableEq, Repr

/-- Art. 15 in the version applicable at the start of the activity (assumption). Old version:
    information whenever possible in advance in every case (old paras. 1 to 3). New version:
    postings before the start (para. 1), civil servants and persons called up whenever possible
    before the start (para. 2), both unless exempt under para. 1b (applied to para. 2 mutatis
    mutandis); vessels whenever possible in advance (para. 3), with no exemption. -/
def informationTiming (a : CrossBorderActivity) : Timing :=
  match versionOn a.start, a.basis with
  | .current, _ => .wheneverPossible
  | .reformed, .posting => if exempt a then .notRequired else .beforeStart
  | .reformed, .civilServant | .reformed, .calledUp =>
    if exempt a then .notRequired else .wheneverPossible
  | .reformed, .vessel => .wheneverPossible

/-- Art. 15(1) (new): the employer or the person must also request the attestation of
    Art. 19(2). Under the old Art. 15(1) the institution issued it once informed, without a
    request. -/
def mustRequestAttestation (a : CrossBorderActivity) : Bool :=
  versionOn a.start == .reformed && a.basis == .posting && !exempt a

/-- What the competent institution issues on receiving the request. -/
inductive Response where
  | attestation
  /-- Art. 15(1a): an automatic acknowledgement of receipt, evidence that the institution has
      been informed. -/
  | acknowledgement
  deriving DecidableEq, Repr

/-- Art. 15(1a) (new): the attestation, or an automatic acknowledgement of receipt where the
    attestation is not issued immediately. Old Art. 15(1): the attestation. -/
def response (v : Version) (immediate : Bool) : Response :=
  match v with
  | .reformed => if immediate then .attestation else .acknowledgement
  | .current => .attestation

/-- Evidence produced at the request of the institution of the Member State where the activity is
    pursued. -/
inductive Evidence where
  | attestation
  | acknowledgement
  /-- Evidence that the activity falls under an exemption of Art. 15(1b). -/
  | exemption
  | nothing
  deriving DecidableEq, Repr

/-- Art. 15(1c) (new): in a situation under Art. 12 of the basic Regulation, the employer or the
    self-employed person answers the request with the attestation or, where none was issued, the
    acknowledgement of receipt or evidence of an exemption. -/
def evidenceSuffices (a : CrossBorderActivity) : Evidence → Bool
  | .attestation | .acknowledgement => true
  | .exemption => exempt a
  | .nothing => false

/-- Before 2 November 2028 a business trip, however short, must still be notified whenever
    possible in advance (old Art. 15(1)): the definition of Art. 1(2)(eb), applicable from
    1 November 2026, has no effect on the information duty until the new Art. 15(1b) applies. -/
theorem business_trip_notified_until_2028 (a : CrossBorderActivity)
    (h : versionOn a.start = .current) : informationTiming a = .wheneverPossible := by
  simp [informationTiming, h]

/-- From 2 November 2028 a posting that is a business trip needs no prior information. -/
theorem business_trip_exempt_from_2028 (a : CrossBorderActivity)
    (h : versionOn a.start = .reformed) (hb : a.basis = .posting)
    (ht : isBusinessTrip a.start a.trip = true) : informationTiming a = .notRequired := by
  simp [informationTiming, h, hb, exempt, ht]

/-- Art. 15(1b): in the construction sector only business trips are exempt; a posting of one
    day of work must be notified before it starts. -/
theorem construction_not_short (a : CrossBorderActivity) (h : versionOn a.start = .reformed)
    (hb : a.basis = .posting) (hc : a.construction = true)
    (ht : isBusinessTrip a.start a.trip = false) : informationTiming a = .beforeStart := by
  simp [informationTiming, h, hb, exempt, ht, shortActivity, hc]

/-- Art. 15(3): the employer of a worker on a vessel informs whenever possible in advance, in
    both versions; the exemptions of para. 1b do not apply to it. -/
theorem vessel_always_informs (a : CrossBorderActivity) (hb : a.basis = .vessel) :
    informationTiming a = .wheneverPossible := by
  unfold informationTiming; rw [hb]; split <;> simp_all

/-! ## Art. 16: activity in two or more Member States -/

/-- Art. 16: a person pursuing activities in two or more Member States. -/
structure MultiStateCase where
  residence : MemberState
  activityStates : List MemberState
  /-- The Member States in which the employers are situated (new Art. 16(2) and (3)). -/
  employerStates : List MemberState
  /-- The legislation determined by the designated institution of the place of residence
      (Art. 16(2), having regard to Art. 13 of the basic Regulation and Art. 14). -/
  determined : MemberState
  /-- The day the designated institutions concerned were informed of the determination (the last
      of them, if on different days). -/
  informedOn : Date
  /-- Public holidays at the institution of the place of residence. -/
  holidays : List Date := []
  /-- The day an institution concerned informed the institution of the place of residence that
      it cannot yet accept the provisional determination or takes a different view. -/
  objectionOn : Option Date := none
  /-- A determination by common agreement under Art. 16(4). -/
  agreement : Option MemberState := none
  /-- The Member State whose legislation's application was first requested (Art. 6(1)(c)). -/
  firstRequested : MemberState
  deriving DecidableEq, Repr

/-- The status of the legislation on a given day. -/
inductive Status where
  | provisional (m : MemberState)
  | definitive (m : MemberState)
  /-- A timely objection: the institutions seek agreement (Art. 16(4)); the legislation given
      applies provisionally meanwhile. -/
  | disputed (m : MemberState)
  deriving DecidableEq, Repr

/-- Art. 16(3): the day at whose end the two-month period expires. -/
def acceptanceEnd (c : MultiStateCase) : Nat := monthsEnd c.holidays c.informedOn 2

/-- Art. 16(2) (new): the determination is provisional unless the legislation of the Member State
    of residence applies; old Art. 16(2): every initial determination is provisional. -/
def isProvisional (v : Version) (determined residence : MemberState) : Bool :=
  match v with
  | .current => true
  | .reformed => determined != residence

/-- Art. 16(2) to (4) in the version applicable on the day the institutions were informed
    (assumption): the status of the legislation on day `day` (a day number, from the day of the
    information). A common agreement prevails; a determination that is not provisional is
    definitive at once; a provisional determination becomes definitive after the two months
    unless an institution objected by their end, in which case it remains applicable
    provisionally while the institutions seek agreement (assumption). -/
def status (c : MultiStateCase) (day : Nat) : Status :=
  match c.agreement with
  | some m => .definitive m
  | none =>
    if !isProvisional (versionOn c.informedOn) c.determined c.residence then
      .definitive c.determined
    else
      match c.objectionOn with
      | some o =>
        if o.toDays ≤ acceptanceEnd c then
          if day < o.toDays then .provisional c.determined else .disputed c.determined
        else if acceptanceEnd c < day then .definitive c.determined
        else .provisional c.determined
      | none =>
        if acceptanceEnd c < day then .definitive c.determined else .provisional c.determined

/-- The other reading of Art. 16(4), second subparagraph: during the dispute, the order of
    priority of Art. 6(1). -/
def disputeLegislationArt6 (c : MultiStateCase) : MemberState :=
  provisionalLegislation ⟨dedup (c.residence :: c.activityStates), c.residence, c.activityStates,
    c.firstRequested⟩

/-- New Art. 16(2): a determination that the legislation of the Member State of residence applies
    is definitive from the outset. -/
theorem reformed_residence_definitive (c : MultiStateCase) (day : Nat)
    (hv : versionOn c.informedOn = .reformed) (hr : c.determined = c.residence)
    (ha : c.agreement = none) : status c day = .definitive c.residence := by
  simp [status, ha, isProvisional, hv, hr]

/-- Old Art. 16(2): the same determination is only provisional until the two months have run. -/
theorem current_residence_provisional (c : MultiStateCase) (day : Nat)
    (hv : versionOn c.informedOn = .current) (ha : c.agreement = none)
    (ho : c.objectionOn = none) (hd : day ≤ acceptanceEnd c) :
    status c day = .provisional c.determined := by
  simp [status, ha, isProvisional, hv, ho, Nat.not_lt.mpr hd]

/-- Art. 16(3): without objection, the provisional determination becomes definitive once the two
    months have run. -/
theorem deemed_acceptance (c : MultiStateCase) (day : Nat) (ha : c.agreement = none)
    (ho : c.objectionOn = none) (hd : acceptanceEnd c < day) :
    status c day = .definitive c.determined := by
  unfold status; rw [ha]; simp only
  split
  · rfl
  · simp [ho]

/-- Art. 16(3): an objection made after the end of the two months has no effect. -/
theorem late_objection (c : MultiStateCase) (o : Date) (day : Nat)
    (hl : acceptanceEnd c < o.toDays) :
    status { c with objectionOn := some o } day = status { c with objectionOn := none } day := by
  cases c with
  | mk r a e d i h ob ag f =>
    simp only [status, acceptanceEnd] at hl ⊢
    cases ag with
    | some m => rfl
    | none =>
      simp only [Nat.not_le.mpr hl, ↓reduceIte]
      split <;> rfl

/-- Art. 16(3): a provisional determination is never definitive before two calendar months
    after the information. -/
theorem definitive_after_two_months (c : MultiStateCase) (day : Nat) (ha : c.agreement = none)
    (hp : isProvisional (versionOn c.informedOn) c.determined c.residence = true)
    (hs : status c day = .definitive c.determined) :
    (c.informedOn.addMonths 2).toDays < day := by
  have hl := EuLaw.Time.Reg1182_71.lastDay_le_periodEnd c.holidays c.informedOn (.months 2)
  simp only [EuLaw.Time.Reg1182_71.Period.lastDay] at hl
  have hl' : (c.informedOn.addMonths 2).toDays ≤ acceptanceEnd c := hl
  simp only [status, ha, hp, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hs
  split at hs
  · split at hs
    · split at hs <;> simp at hs
    · split at hs
      · omega
      · simp at hs
  · split at hs
    · omega
    · simp at hs

/-- The two readings of Art. 16(4) differ: a person resident in Belgium working in Belgium and
    Luxembourg, determined provisionally under Luxembourg legislation, Belgium objecting. -/
theorem dispute_readings_differ :
    ∃ c : MultiStateCase, disputeLegislationArt6 c ≠ c.determined :=
  ⟨{ residence := .BE, activityStates := [.BE, .LU], employerStates := [.LU],
     determined := .LU, informedOn := ⟨2026, 12, 1⟩, firstRequested := .LU }, by decide⟩

/-- Art. 16(2) and (3): the Member States whose designated institutions are informed of the
    determination: those where an activity is pursued and, from 2 November 2028, those where an
    employer is situated. -/
def informedStates (v : Version) (c : MultiStateCase) : List MemberState :=
  match v with
  | .current => dedup c.activityStates
  | .reformed => dedup (c.activityStates ++ c.employerStates)

/-- Art. 16(5): the competent institution informs the person and, from 2 November 2028, also the
    employer of the determination. -/
def employerInformed : Version → Bool
  | .current => false
  | .reformed => true

/-- Art. 16(1), second sentence (new): the employer may inform on the person's behalf. -/
def employerMayInform : Version → Bool
  | .current => false
  | .reformed => true

/-- Art. 16(6): if the person does not inform the institution of the place of residence, the
    procedure starts on its own initiative when it learns of the situation, possibly via another
    institution. The day the procedure starts. -/
def procedureStart (personInformed : Option Date) (institutionAware : Date) : Date :=
  personInformed.getD institutionAware

/-! ## Arts. 17 and 18: contract staff and exceptions -/

/-- A member of the contract staff of the European Communities (Art. 15 of the basic
    Regulation). -/
structure ContractStaff where
  employedIn : MemberState
  lastSubject : Option MemberState
  nationalities : List MemberState
  contractConcluded : Date
  /-- The legislation opted for and the day of the option. -/
  option : Option (MemberState × Date)
  deriving DecidableEq, Repr

/-- Art. 15 of the basic Regulation: the legislations open to the option (State of employment,
    State last subject, State of nationality; family allowances excluded). -/
def optionChoices (c : ContractStaff) : List MemberState :=
  c.employedIn :: (c.lastSubject.toList ++ c.nationalities)

/-- Art. 17: the right of option is exercised when the employment contract is concluded
    (assumption: on that day), for one of the legislations of Art. 15 of the basic Regulation.
    The authority empowered to conclude the contract informs the designated institution of the
    Member State chosen. -/
def validOption (c : ContractStaff) : Bool :=
  match c.option with
  | none => false
  | some (m, d) => d == c.contractConcluded && (optionChoices c).contains m

/-- Art. 17: an option exercised after the contract was concluded is not valid. -/
theorem late_option_invalid (c : ContractStaff) (m : MemberState) (d : Date)
    (h : d ≠ c.contractConcluded) : validOption { c with option := some (m, d) } = false := by
  simp [validOption, h]

/-- Art. 18: a request by the employer or the person for an exception under Art. 16 of the basic
    Regulation. -/
structure ExceptionRequest where
  /-- The Member State whose legislation the person asks to be applied. -/
  requested : MemberState
  /-- The Member State of the competent authority or designated body that receives it. -/
  addressedTo : MemberState
  submittedOn : Date
  activityStart : Date
  deriving DecidableEq, Repr

/-- Art. 18: the request goes to the authority (or designated body) of the Member State whose
    legislation is requested. -/
def properlyAddressed (r : ExceptionRequest) : Bool := r.addressedTo == r.requested

/-- Art. 18: "whenever possible in advance"; a late request is not excluded by the text. -/
def inAdvance (r : ExceptionRequest) : Bool := decide (r.submittedOn < r.activityStart)

/-! ## Art. 19: the attestation of the applicable legislation -/

/-- An attestation under Art. 19(2) (the portable document A1), which the competent institution
    of the Member State whose legislation is applicable provides at the request of the person
    concerned or of the employer. -/
structure Attestation where
  state : MemberState
  issuedOn : Date
  /-- Until what date and under what conditions, where appropriate. -/
  validUntil : Option Date
  /-- Issued in a standardised format (Art. 19(2), second sentence, new). -/
  standardised : Bool
  /-- The institution carried out a proper assessment of the facts and confirmed that the
      information is correct (Art. 19(3), new). -/
  assessed : Bool
  deriving DecidableEq, Repr

/-- Art. 19(2) and (3), in the version applicable from 1 November 2026 (Art. 97, second
    paragraph, point (1)(d)): standardised format and proper assessment. Before that date
    neither was required. -/
def attestationCompliant (a : Attestation) : Bool :=
  !firstStageApplies a.issuedOn || (a.standardised && a.assessed)

/-- Art. 19(3): from 1 November 2026 an attestation issued without a proper assessment of the
    facts does not comply. -/
theorem unassessed_noncompliant (a : Attestation) (hd : firstStageApplies a.issuedOn = true)
    (h : a.assessed = false) : attestationCompliant a = false := by
  simp [attestationCompliant, hd, h]

/-! ## Art. 19a: doubts about documents on the applicable legislation -/

/-- A request by the receiving institution to the issuing institution (Art. 19a(1)). -/
structure DoubtRequest where
  receivedOn : Date
  /-- The reasons for urgency are clearly indicated and substantiated (Art. 19a(3)). -/
  urgent : Bool := false
  /-- Public holidays at the issuing institution (assumption). -/
  holidays : List Date := []
  deriving DecidableEq, Repr

/-- Art. 19a applies to requests received from 2 November 2028 (assumption on the version); before
    that, the doubt follows Art. 5 (`doubtProcedure`). -/
def art19aApplies (r : DoubtRequest) : Bool := versionOn r.receivedOn == .reformed

/-- Art. 19a(2): where an error is detected, the document is withdrawn or rectified within 30
    working days of receipt of the request. -/
def correctionEnd (r : DoubtRequest) : Nat := workingDaysEnd r.holidays r.receivedOn 30

/-- Art. 19a(3): where no error is detected, all available evidence is forwarded within 30
    working days, or ten in urgent cases (even if the deliberations under para. 2 are not
    complete). -/
def evidenceEnd (r : DoubtRequest) : Nat :=
  workingDaysEnd r.holidays r.receivedOn (if r.urgent then 10 else 30)

/-- What the issuing institution finds on reconsidering the grounds. -/
inductive Finding where
  | error
  /-- On the available evidence, no doubt that the applicant committed fraud. -/
  | fraud
  | noError
  deriving DecidableEq, Repr

/-- Art. 19a(2) and (3): the day by whose end the issuing institution must act; `none` for fraud,
    where it withdraws or rectifies "without delay" (no number of days). -/
def issuerDeadline (r : DoubtRequest) : Finding → Option Nat
  | .error => some (correctionEnd r)
  | .fraud => none
  | .noError => some (evidenceEnd r)

/-- Art. 19a(2): a withdrawal or rectification has retroactive effect, after an error as after
    fraud. Before 2 November 2028 the implementing Regulation says nothing of it (`none`). -/
def withdrawalRetroactive (v : Version) : Option Bool :=
  match v with
  | .reformed => some true
  | .current => none

/-- Art. 19a(3): the urgent time limit never ends after the ordinary one. -/
theorem urgent_not_later (r : DoubtRequest) :
    evidenceEnd { r with urgent := true } ≤ evidenceEnd { r with urgent := false } := by
  simp only [evidenceEnd, workingDaysEnd, Bool.false_eq_true, ↓reduceIte]
  exact addWorkingDays_mono _ _ (by decide)

/-- Art. 19a(3): the evidence is due no later than the correction would be. -/
theorem evidence_not_after_correction (r : DoubtRequest) : evidenceEnd r ≤ correctionEnd r := by
  simp only [evidenceEnd, correctionEnd, workingDaysEnd]
  split
  · exact addWorkingDays_mono _ _ (by decide)
  · exact Nat.le_refl _

/-- Art. 19a(4) and (5): with doubts that persist and no agreement, a further request restarts
    the procedure with its time limits; the matter may then go to the Administrative Commission
    under Art. 5(5), no earlier than one month after the request. -/
def further (r : DoubtRequest) (receivedOn : Date) : DoubtRequest := { r with receivedOn }

/-- Art. 19a(5) with Art. 5(5): the day from which the matter may be referred. -/
def art19aReferralFrom (hol : List Date) (requestOn : Date) : Nat :=
  earliestReferral hol requestOn

/-! ## Art. 20: cooperation between institutions -/

/-- Art. 20(2): the competent institution makes the date from which its legislation applies
    available to the institution of the Member State to whose legislation the person was last
    subject (assumption: not when it is the same Member State). -/
def informPrevious (lastSubject : Option MemberState) (competent : MemberState) :
    Option MemberState :=
  match lastSubject with
  | some l => if l = competent then none else some l
  | none => none

/-- Art. 20(3) (from 2 November 2028): replies to queries on Title II within 35 working days of
    receipt; no time limit before (`none`). -/
def replyEnd (hol : List Date) (receivedOn : Date) : Option Nat :=
  if versionOn receivedOn == .reformed then some (workingDaysEnd hol receivedOn 35) else none

/-- Art. 20(4): a request from the host institution about a person working there without an
    attestation. -/
structure AttestationQuery where
  receivedOn : Date
  /-- An attestation is required: not exempt under Art. 15 (para. 1b). -/
  attestationRequired : Bool
  /-- Public holidays at the requested institution (assumption). -/
  holidays : List Date := []
  repliedOn : Option Date := none
  deriving DecidableEq, Repr

/-- Art. 20(4), second subparagraph (from 2 November 2028): on day `day`, without a reply within
    35 working days of receipt of the request, the requesting institution may proceed as if no
    attestation had been issued (and informs the requested institution). A later attestation
    has retroactive effect where appropriate. -/
def mayProceedWithoutAttestation (q : AttestationQuery) (day : Nat) : Bool :=
  let e := workingDaysEnd q.holidays q.receivedOn 35
  versionOn q.receivedOn == .reformed && q.attestationRequired && decide (e < day) &&
    match q.repliedOn with
    | none => true
    | some r => decide (e < r.toDays)

/-- Art. 20(4): a reply in time keeps the requesting institution from proceeding. -/
theorem reply_in_time (q : AttestationQuery) (r : Date) (day : Nat)
    (h : r.toDays ≤ workingDaysEnd q.holidays q.receivedOn 35) :
    mayProceedWithoutAttestation { q with repliedOn := some r } day = false := by
  simp [mayProceedWithoutAttestation, Nat.not_lt.mpr h]

/-- Art. 20(4): never before 35 calendar days have passed. -/
theorem proceed_after_35_days (q : AttestationQuery) (day : Nat)
    (h : mayProceedWithoutAttestation q day = true) : q.receivedOn.toDays + 35 < day := by
  have hl := EuLaw.Institutions.AccessToDocuments.le_addWorkingDays q.holidays
    q.receivedOn.toDays 35
  simp only [mayProceedWithoutAttestation, workingDaysEnd] at h
  simp only [Bool.and_eq_true] at h
  obtain ⟨⟨⟨_, _⟩, h3⟩, _⟩ := h
  have h4 := of_decide_eq_true h3
  omega

/-! ## Art. 21: obligations of the employer -/

/-- An employer of a person subject to the legislation of the competent Member State. Art. 21(1):
    wherever its registered office or place of business, it fulfils all the obligations of that
    legislation, notably the payment of contributions, as if it were established in the
    competent Member State. -/
structure Employer where
  seat : MemberState
  /-- The employer has a place of business in the competent Member State. -/
  placeOfBusinessInCompetent : Bool
  deriving DecidableEq, Repr

/-- Who pays the contributions. -/
inductive Payer where
  | employer
  /-- The employee, on the employer's behalf (Art. 21(2)). -/
  | employeeOnBehalf
  deriving DecidableEq, Repr

/-- Art. 21(2): an employer without a place of business in the competent Member State and its
    employee may agree that the employee pays the contributions on the employer's behalf; the
    employer sends notice of the arrangement to the competent institution. The arrangement is
    without prejudice to the employer's underlying obligations, which remain. -/
def payer (e : Employer) (agreement : Bool) : Payer :=
  if agreement && !e.placeOfBusinessInCompetent then .employeeOnBehalf else .employer

/-- Art. 21(2): an employer with a place of business in the competent Member State pays itself,
    whatever it agreed. -/
theorem place_of_business_pays (e : Employer) (a : Bool) (h : e.placeOfBusinessInCompetent = true) :
    payer e a = .employer := by
  simp [payer, h]

end EuLaw.Social.ApplicableLegislationProcedure
