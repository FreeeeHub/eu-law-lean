import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026
import EuLawLean.Time.Reg1182_71

/-!
# ICSMS notifications for mutual recognition of goods

[Commission Implementing Regulation (EU) 2020/1668, OJ L 377, 11 November 2020, pp. 7–9](https://eur-lex.europa.eu/eli/reg_impl/2020/1668/oj/eng).
CELLAR gives the original text (32020R1668), with no amendments or corrigenda. Its enabling
act is [Regulation (EU) 2019/515](https://eur-lex.europa.eu/eli/reg/2019/515/oj/eng).
Under recital 1, Regulation 2019/1020 Art. 34 replaced the reference to Regulation 765/2008
Art. 23 on 16 July 2021. This did not restart notifications or data-retention periods.

The routing functions cover EU recipients. EEA Joint Committee Decisions
[105/2020](https://eur-lex.europa.eu/eli/dec/2023/1365/oj/eng) and
[22/2023](https://eur-lex.europa.eu/eli/dec/2023/2311/oj/eng) incorporated the acts on
[1 July 2023](https://eur-lex.europa.eu/eli/C/2024/1926/oj/eng). EEA institutional
adaptations, including the EFTA Surveillance Authority for relevant SOLVIT opinions, and
territorial treaty extensions are outside the routing model. An eligible case and an actual
notification, exchange, solution or notice of cessation are findings. These functions assess
the communication duties and the two retention rules, not the underlying restriction on sale.
-/

namespace EuLaw.InternalMarket.ICSMSNotifications

open EuLaw.Time EuLaw.Institutions

/-- Art. 7: twentieth day after the 11 November 2020 publication. -/
def entryIntoForce : Date := ⟨2020, 12, 1⟩

/-- Art. 7: invalid dates and dates before entry into force cannot open an assessment. -/
def appliesOn (day : Date) : Bool := decide (day.Valid ∧ entryIntoForce ≤ day)

/-- Art. 1(a)-(c): authorities of destination notify restrictions and temporary suspensions
    to the Commission and the *other* Member States. Commission opinions go to *all* Member
    States; their transmission to the operator via SOLVIT is a separate communication. -/
inductive Broadcast where
  | decision (destination : MemberState)
  | suspension (destination : MemberState)
  | commissionOpinion
  deriving DecidableEq, Repr

/-- Art. 1: the Commission is a recipient of national notifications. -/
def Broadcast.requiresCommission : Broadcast → Bool
  | .commissionOpinion => false
  | _ => true

/-- Art. 1: membership of the required set of EU State recipients. -/
def Broadcast.requiresState (b : Broadcast) (s : MemberState) : Bool :=
  match b with
  | .decision home | .suspension home => s != home
  | .commissionOpinion => true

/-- Art. 1: delivery to the required recipients. The record may include additional copies. -/
def Broadcast.delivered (b : Broadcast) (commissionReceived : Bool) (states : List MemberState) : Bool :=
  (!b.requiresCommission || commissionReceived) &&
    allStates.all (fun s => !b.requiresState s || states.contains s)

/-- Art. 1(d), Art. 2: the two classes of domestic bodies in the cooperation network.
    An identifier names the actual organisation in the given State. -/
inductive BodyRole where
  | competentAuthority | productContactPoint
  deriving DecidableEq, Repr

/-- Art. 2: role forms part of the registration if an organisation serves in both capacities. -/
structure Body where
  state : MemberState
  role : BodyRole
  identifier : Nat
  deriving DecidableEq, Repr

/-- Art. 1(d): exchange of information under Arts. 5(7), 10(1)(a) and 10(3) of
    Regulation 2019/515. An unrelated exchange is outside this mutual-recognition system. -/
inductive ExchangePurpose where
  | verifyOperatorInformation | mutualRecognitionInformationAndBestPractices
  | informationInResponse | facilitateAuthorityContacts | other
  deriving DecidableEq, Repr

/-- Art. 1(d): subject and cross-border character of the exchange. Both endpoint bodies
    have access. Under basic-act Art. 5(7) the destination authority may approach the marketing
    State’s authority or contact point. Under Art. 10(3) the requested authority supplies
    the information to the requesting authority and a contact point may facilitate contacts. -/
def coveredExchange (source target : Body) (purpose : ExchangePurpose) : Bool :=
  source.state != target.state && match purpose with
    | .verifyOperatorInformation => source.role == .competentAuthority
    | .informationInResponse => source.role == .competentAuthority && target.role == .competentAuthority
    | .facilitateAuthorityContacts => source.role == .productContactPoint || target.role == .productContactPoint
    | .mutualRecognitionInformationAndBestPractices => true
    | .other => false

/-- Art. 2: compare the State's register with its complete list of domestic bodies actually
    having access under the basic Regulation. Registration of a body is distinct from the
    personal data of its individual ICSMS users (Art. 6). -/
def registrationDutyMet (state : MemberState) (bodiesWithAccess identified entered : List Body) : Bool :=
  bodiesWithAccess.all fun b => b.state != state || (identified.contains b && entered.contains b)

/-- Art. 4(c), Regulation 2019/515 Art. 6(1): serious risk requiring rapid intervention,
    or a general national prohibition for public morality or public security. The serious
    risk may affect people or the environment and its effects may be delayed. -/
inductive SuspensionGround where
  | seriousRiskRequiringRapidIntervention | generalBanPublicMorality | generalBanPublicSecurity
  deriving DecidableEq, Repr

/-- Arts. 3-4: public-interest grounds in structured entries, distinct from the relevant
    national technical rule. Decision grounds use the identity of the legal ground covered by
    the rule; the suspension field specifically records the statutory ground for suspension. -/
inductive Ground where
  | nationalPublicInterest (id : Nat) | temporarySuspension (basis : SuspensionGround)
  deriving DecidableEq, Repr

/-- Arts. 3-4: facts taken from the actual measure, using the rule already applied to the
    decision, or the rule to be applied in the assessment where the measure is temporary.
    Instrument IDs uniquely identify the relevant document. The marketing State is the State
    *claimed by the operator*; proof that the goods were lawfully marketed is not a form field. -/
inductive Measure where
  | decision (id rule : Nat) (claimed : MemberState) (applicableGrounds : List Nat)
  | suspension (id rule : Nat) (claimed : MemberState) (applicableGrounds : List SuspensionGround)
  deriving Repr

/-- Arts. 3 and 4: uploaded electronic copy and the three structured fields. The upload
    identifies the exact instrument. Recording an identifier here represents a successful
    upload of the electronic copy rather than a link or a reference without the document. -/
structure Form where
  uploadedCopy : Option Nat := none
  enteredRule : Option Nat := none
  enteredClaimedState : Option MemberState := none
  enteredGrounds : List Ground := []
  deriving Repr

/-- Art. 3(a)-(c), Art. 4(a)-(c): check the copy and each separate entry against the facts.
    All applicable grounds must be entered. Fields elsewhere in a PDF do not replace the
    entries. Additional material is not assessed; the required grounds themselves must exist. -/
def Form.records (f : Form) (m : Measure) : Bool :=
  let check := fun (id rule : Nat) (claimed : MemberState) (required : List Ground) =>
    f.uploadedCopy == some id && f.enteredRule == some rule &&
      f.enteredClaimedState == some claimed && !required.isEmpty && required.all f.enteredGrounds.contains
  match m with
  | .decision id rule claimed grounds => check id rule claimed (grounds.map .nationalPublicInterest)
  | .suspension id rule claimed grounds => check id rule claimed (grounds.map .temporarySuspension)

/-- Art. 1(a)-(b), Art. 3, Art. 4: the legal exception to sending a *separate* notification
    is in Regulation 2019/515 Art. 7. A measure subject also to Safety Gate (formerly RAPEX)
    or RASFF must actually be notified there with both the dual-purpose indication and the
    evidence required by the basic act for this measure. -/
structure AlertNotice where
  qualifyingMeasureActuallyNotifiedInRelevantAlertSystem : Bool := false
  alsoNotifiedUnderMutualRecognition : Bool := false
  requiredSupportingEvidenceIncluded : Bool := false
  deriving Repr

/-- Art. 1, read with Regulation 2019/515 Arts. 7 and 11(1): a second notification may
    be dispensed with only when all three elements are present. -/
def AlertNotice.dispensesWithSeparateNotice (a : AlertNotice) : Bool :=
  a.qualifyingMeasureActuallyNotifiedInRelevantAlertSystem && a.alsoNotifiedUnderMutualRecognition &&
    a.requiredSupportingEvidenceIncluded

/-- Arts. 1, 3-4: an actual direct notification by the destination State's authority,
    including an electronic form and recipients. -/
structure DirectNotice where
  sender : Body
  form : Form
  commissionReceived : Bool
  statesReceived : List MemberState
  deriving Repr

/-- Arts. 1, 3-4: check the channel obligations for a restriction or suspension. An alert
    can discharge the requirement for a separate notice. A direct notice actually sent is
    assessed on its contents, sender and recipients, including when both channels were used.
    Basic-act obligations on timing, operator notifications and the substantive grounds for
    the measure remain separate. -/
def measureNoticeMet (day : Date) (destination : MemberState) (m : Measure)
    (direct : Option DirectNotice) (alert : AlertNotice := {}) : Option Bool := do
  guard (appliesOn day)
  match direct with
  | none => return alert.dispensesWithSeparateNotice
  | some notice =>
    let broadcast := match m with
      | .decision .. => Broadcast.decision destination
      | .suspension .. => Broadcast.suspension destination
    return notice.sender.state == destination && notice.sender.role == .competentAuthority &&
      notice.form.records m && broadcast.delivered notice.commissionReceived notice.statesReceived

/-- Arts. 3-4 (last paragraphs): the operative text specifies annulment and withdrawal
    of a decision, and annulment and lifting of a suspension. The broader accuracy aim of
    recital 4 does not enumerate additional update events in these two paragraphs. -/
inductive Change where
  | annulled | decisionWithdrawn | suspensionLifted | other
  deriving DecidableEq, Repr

/-- Arts. 3-4: duty to enter the change in ICSMS for an instrument previously notified
    under Art. 5(9) or Art. 6(2) of Regulation 2019/515. A dated SOLVIT referral is not
    a withdrawal or lifting; an update is not a new initial notification. -/
def changeEntryRequired (m : Measure) (notifiedUnderBasicAct : Bool) (change : Change) : Bool :=
  notifiedUnderBasicAct && match m with
    | .decision .. => change == .annulled || change == .decisionWithdrawn
    | .suspension .. => change == .annulled || change == .suspensionLifted

/-- Art. 5(b),(d): a SOLVIT referral with its actual disposition. Administrative closure
    without a solution does not establish that the submitted case has been solved. -/
inductive SolvitOutcome where
  | pending | closedUnsolved (closed : Date) | solved (solvedOn : Date)
  deriving DecidableEq, Repr

/-- Art. 5: use the history for the communication concerned. The relevant exchange
    history contains only exchanges about this matter under the three listed provisions.
    A separate suspension and a later decision concerning the same goods remain distinct. -/
inductive Communication where
  | suspension (notified : Date)
  | decision (notified : Date) (solvit : Option (Date × SolvitOutcome))
  | informationExchange (first : Date) (further : List Date)
  | solvitCase (submitted : Date) (outcome : SolvitOutcome)
  deriving Repr

/-- Art. 5: absence of a listed trigger, inapplicability to these data, and a defective
    chronology have different meanings. An absent trigger is no authority for indefinite
    retention; other erasure or anonymisation rules may apply independently. -/
inductive Erasure where
  | outsideRule | invalidHistory | awaitingTrigger | dueOn (day : Date)
  deriving DecidableEq, Repr

/-- Art. 5: automatic erasure scheduled five calendar years after the triggering event.
    This is read as an anniversary for the programmed action, including at a weekend.
    Use the last day of the corresponding month if there is no corresponding day. -/
private def fiveYearsFrom (event : Date) : Erasure := .dueOn (event.addMonths 60)

private def solvitErasure (submitted : Date) (outcome : SolvitOutcome) : Erasure :=
  if !decide submitted.Valid then .invalidHistory else
    match outcome with
    | .pending => .awaitingTrigger
    | .closedUnsolved day =>
      if day.Valid ∧ submitted ≤ day then .awaitingTrigger else .invalidHistory
    | .solved day =>
      if day.Valid ∧ submitted ≤ day then fiveYearsFrom day else .invalidHistory

/-- Art. 5(a)-(d): assess the statutory schedule for identifiable personal data in ICSMS
    communications, for a case to which the regulation applies. The history is the actual
    position of the file when evaluated. For a decision submitted to SOLVIT the solution
    is the trigger even if notified much earlier. The operator need not wait for notification
    to all public authorities before referring a decision. A later update or view of a file
    is not an information exchange. No minimum period of retention is inferred. -/
def communicationErasure (c : Communication) (identifiablePersonalData : Bool) : Erasure :=
  if !identifiablePersonalData then .outsideRule else
    match c with
    | .suspension notified | .decision notified none =>
      if notified.Valid then fiveYearsFrom notified else .invalidHistory
    | .decision notified (some (referred, outcome)) =>
      if notified.Valid then solvitErasure referred outcome else .invalidHistory
    | .solvitCase referred outcome => solvitErasure referred outcome
    | .informationExchange first further =>
      if !decide first.Valid || !further.all (fun d => decide (d.Valid ∧ first ≤ d)) then .invalidHistory
      else fiveYearsFrom (further.foldl (fun last d => if last < d then d else last) first)

/-- Art. 6: personal data of a natural person designated as an ICSMS user by an authority
    or Product Contact Point. The Commission must first be informed that the person ceased
    to be a user. A mere change of employer is not itself such notice. The outer one-month
    period uses Reg. 1182/71 Art. 3 and the Commission's applicable holiday calendar.
    Earlier erasure is possible. This is separate from the five years for communication data. -/
def userErasure (designatedNaturalPerson : Bool) (ceased commissionInformed : Option Date)
    (holidays : List Date := []) : Erasure :=
  if !designatedNaturalPerson then .outsideRule else
    match ceased, commissionInformed with
    | none, none => .awaitingTrigger
    | some left, none => if left.Valid then .awaitingTrigger else .invalidHistory
    | none, some _ => .invalidHistory
    | some left, some told =>
      if left.Valid ∧ told.Valid ∧ left ≤ told then .dueOn (Reg1182_71.periodEndDate holidays told (.months 1))
      else .invalidHistory

/-- Arts. 5 and 6: Commission responsibility for technical means of erasure. Art. 5
    additionally specifies automatic deletion of communication data. User deletion itself
    need not be automatic under Art. 6, but the technical means must still be provided. -/
def technicalSafeguardsMet (forCommunications commissionEnsuresTechnicalDeletion automatic : Bool) : Bool :=
  commissionEnsuresTechnicalDeletion && (!forCommunications || automatic)

/-- Art. 1(a),(b): the notifying Member State is outside the required set of State recipients. -/
theorem destination_excluded (s : MemberState) :
    (Broadcast.decision s).requiresState s = false ∧ (Broadcast.suspension s).requiresState s = false := by
  simp [Broadcast.requiresState]

/-- Art. 5(b),(d): a decision in a pending SOLVIT case does not start the five-year timer
    from notification, irrespective of how much time passed between notification and referral. -/
theorem pending_solvit_has_no_notification_timer (n r : Date) (hn : n.Valid) (hr : r.Valid) :
    communicationErasure (.decision n (some (r, .pending))) true = .awaitingTrigger := by
  simp [communicationErasure, solvitErasure, hn, hr]

/-- Art. 5: personal data that remain in identification-permitting form are the subject
    of this five-year rule. It produces no deletion timetable for anonymous data. -/
theorem anonymous_outside (c : Communication) : communicationErasure c false = .outsideRule := rfl

/-- Art. 6: both users who left at different dates have the same outer deadline if the
    Commission was informed on the same day. -/
theorem user_deadline_follows_notice (a b notice : Date) (ha : a.Valid) (hb : b.Valid)
    (hn : notice.Valid) (han : a ≤ notice) (hbn : b ≤ notice) (hol : List Date) :
    userErasure true (some a) (some notice) hol = userErasure true (some b) (some notice) hol := by
  simp [userErasure, ha, hb, hn, han, hbn]

end EuLaw.InternalMarket.ICSMSNotifications
