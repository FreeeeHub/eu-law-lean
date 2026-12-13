import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Consumer.ConsumerCredit
import EuLawLean.Consumer.MortgageCredit

/-!
# Directive (EU) 2021/2167: credit servicers and credit purchasers

Directive (EU) 2021/2167 of the European Parliament and of the Council of 24 November 2021 on
credit servicers and credit purchasers and amending Directives 2008/48/EC and 2014/17/EU,
OJ L 438, 8.12.2021, p. 1, ELI <http://data.europa.eu/eli/dir/2021/2167/oj>, CELEX 32021L2167.

## Version used

Original text 32021L2167 (CELLAR); CELLAR records no consolidated version and no amending act.
The recitals were not modelled. Pending proposals were not checked; none is modelled.

Art. 27 amended Directive 2008/48/EC (Arts. 11a, 16a and 22(1)). That Directive is repealed by
Directive (EU) 2023/2225 with effect from 20 November 2026 and keeps applying to credit
agreements existing on that date (Art. 47 of Directive 2023/2225); the module reuses
`EuLaw.Consumer.ConsumerCredit.regime`. Art. 28 amended Directive 2014/17/EU (Arts. 27a, 28(1),
(1a) and 28a), whose forbearance list is reused from `EuLaw.Consumer.MortgageCredit`.

## Checked figures and rules

* Arts. 1 and 2: only rights under non-performing credit agreements issued by credit
  institutions established in the Union; exclusions of Art. 2(5); optional exemption of
  notaries, bailiffs and lawyers (Art. 2(6)); national restrictions on transfers of credit not
  past due or less than 90 days past due are unaffected (Art. 2(3)).
* Art. 5(1)(a) to (i): nine authorisation requirements; Art. 6(2)(a): separate account where
  funds may be held; Art. 5(3): refusal when one is not met.
* Art. 7(3): completeness assessed within 45 days of receipt; Art. 7(4): decision within 90 days
  of receipt of a complete application (or of the missing information); Art. 7(5): appeal against
  a refusal or a failure to decide in time.
* Art. 8(1)(a) to (f): withdrawal grounds, with 12 months of non-use or inactivity.
* Art. 11(4) and Art. 12(3): records kept for at least 5 years after termination or for the
  statutory limitation period, in either case for no more than 10 years.
* Art. 12(1)(b): outsourcing all servicing activities at the same time is forbidden; Art. 12(5):
  credit service providers may not receive or hold funds.
* Art. 13(3): the home authority transmits the notification within 45 days; Art. 13(5): services
  may start on the host acknowledgement or, failing it, two months after the information was
  submitted to the host authority.
* Art. 14(11): the home authority answers a host request within 2 months.
* Arts. 15(2) and 20(1): biannual reporting, quarterly on request (Arts. 15(3), 20(2)).
* Art. 16(7): data templates for credits issued from 1 July 2018 that become non-performing after
  28 December 2021.
* Art. 17(1): appointment of a servicer for consumer credit (EU purchasers) or for natural
  persons and SMEs (third-country purchasers through their representative).
* Art. 32: transposition by 29 December 2023, application from 30 December 2023, existing
  servicers until 29 June 2024 or their authorisation, whichever is earlier.
* Art. 30: evaluation by 29 December 2026; Art. 31: review report by 29 December 2023.
* Art. 33: entry into force on the twentieth day after publication (28 December 2021).

## Assumptions

* Qualitative requirements (good repute, adequate knowledge, robust governance) are Boolean
  inputs meaning "demonstrated to the competent authority".
* Day periods (Arts. 7, 13(3)) are computed with Regulation 1182/71 from the day of receipt (that
  day not counted); month periods (Arts. 13(5), 14(11)) likewise.
* Art. 11(4): "for at least 5 years ... or for the duration of the statutory limitation period
  ..., but in either case for a period of no longer than 10 years" is read as a retention period
  equal to the longer of 5 years and the limitation period, capped at 10 years.
* Art. 32(2), second subparagraph: the grandfathered entity may continue "until 29 June 2024"
  inclusive.

Not modelled: Art. 9(1) EBA guidelines, Art. 16(1) to (6) (EBA standards), Art. 21 (designation
of authorities), Art. 22 beyond the list of powers, Art. 25 (data protection), Art. 26
(cooperation), Art. 29 (committee), Art. 34 (addressees).
-/

namespace EuLaw.Finance.CreditServicers

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Arts. 16(7), 30 to 33) -/

/-- Art. 33: published in OJ L 438 of 8 December 2021. -/
def publicationDate : Date := ⟨2021, 12, 8⟩

/-- Art. 33: entry into force on the twentieth day following publication. -/
def entryIntoForceDate : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publicationDate none

/-- Art. 33: the Directive entered into force on 28 December 2021 (the date Art. 16(7) uses). -/
theorem entryIntoForceDate_eq : entryIntoForceDate = ⟨2021, 12, 28⟩ := by decide

/-- Art. 32(1): transposition by 29 December 2023. -/
def transpositionDate : Date := ⟨2023, 12, 29⟩

/-- Art. 32(2), first subparagraph: application from 30 December 2023. -/
def applicationDate : Date := ⟨2023, 12, 30⟩

/-- Art. 32(2), second subparagraph: the end of the grandfathering for existing entities. -/
def grandfatheringEnd : Date := ⟨2024, 6, 29⟩

/-- Art. 31: the Commission's review report is due by 29 December 2023. -/
def reviewDue : Date := ⟨2023, 12, 29⟩

/-- Art. 30(1): the evaluation is due by 29 December 2026. -/
def evaluationDue : Date := ⟨2026, 12, 29⟩

/-- Art. 32(1) and (2): application follows transposition by one day. -/
theorem application_after_transposition : transpositionDate.addDays 1 = applicationDate := by
  decide

/-- Art. 32(2), second subparagraph: an entity carrying out servicing under national law on
    30 December 2023 may continue in its home Member State on `d` without an authorisation
    until 29 June 2024 or until it is authorised (`authorisedOn`), whichever is earlier; a
    Member State with an equivalent or stricter regime may recognise it automatically
    (`automaticRecognition`, third subparagraph). -/
def mayContinue (activeOnApplication automaticRecognition : Bool) (authorisedOn : Option Date)
    (d : Date) : Bool :=
  automaticRecognition ||
    (activeOnApplication && decide (d ≤ grandfatheringEnd) &&
      match authorisedOn with
      | some a => decide (d < a)
      | none => true)

/-- Art. 32(2), second subparagraph: without automatic recognition, the grandfathering never
    runs beyond 29 June 2024. -/
theorem grandfathering_bounded (act : Bool) (a : Option Date) (d : Date)
    (h : mayContinue act false a d = true) : d ≤ grandfatheringEnd := by
  simp only [mayContinue, Bool.false_or, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.2

/-- Art. 16(7): the data templates are used for credits issued on or after 1 July 2018 that
    become non-performing after 28 December 2021. -/
def templateRequired (issued nonPerformingFrom : Date) : Bool :=
  decide ((⟨2018, 7, 1⟩ : Date) ≤ issued) && decide (entryIntoForceDate < nonPerformingFrom)

/-! ## Scope (Arts. 1 and 2) -/

/-- Art. 2(5)(a)(i) to (iii) and Art. 2(6): who carries out the servicing. -/
inductive Servicer where
  /-- Art. 2(5)(a)(i): a credit institution established in the Union (excluded). -/
  | creditInstitution
  /-- Art. 2(5)(a)(ii): an AIFM, UCITS management company or self-managed investment company
      servicing for the fund it manages (excluded). -/
  | fundManager
  /-- Art. 2(5)(a)(iii): a non-credit institution supervised under Art. 20 of Directive
      2008/48/EC or Art. 35 of Directive 2014/17/EU, in that Member State (excluded). -/
  | supervisedCreditor
  /-- Art. 2(6): a notary, bailiff or lawyer acting in that profession (exemption optional). -/
  | legalProfession
  /-- Any other legal person (Art. 3(8)). -/
  | other
  deriving DecidableEq, Repr

/-- Arts. 1, 2 and 3(13): the facts deciding whether servicing falls within the Directive. -/
structure ScopeFacts where
  /-- Arts. 1 and 2(1): the credit agreement was issued by a credit institution established in
      the Union (or replaced by one so issued, Art. 2(5)(b)). -/
  issuedByEUCreditInstitution : Bool := true
  /-- Art. 3(13): non-performing exposure under Art. 47a of Regulation 575/2013. -/
  nonPerforming : Bool := true
  /-- Art. 2(5)(d): the transfer took place on or after 30 December 2023. -/
  transferred : Date := ⟨2025, 1, 1⟩
  /-- Who services the credit. -/
  servicer : Servicer := .other
  /-- Art. 2(6): the Member State uses the exemption for legal professions. -/
  legalProfessionExempt : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 1, 2(1), 2(5) and 2(6): the servicing is within the scope of Title II. -/
def ScopeFacts.inScope (s : ScopeFacts) : Bool :=
  s.issuedByEUCreditInstitution && s.nonPerforming && decide (applicationDate ≤ s.transferred) &&
    match s.servicer with
    | .creditInstitution => false
    | .fundManager => false
    | .supervisedCreditor => false
    | .legalProfession => !s.legalProfessionExempt
    | .other => true

/-- Art. 2(5)(a)(i): servicing by a credit institution is never within the scope. -/
theorem creditInstitution_out (s : ScopeFacts) (h : s.servicer = .creditInstitution) :
    s.inScope = false := by
  simp [ScopeFacts.inScope, h]

/-- Art. 2(5)(d): a transfer before 30 December 2023 is outside the scope. -/
theorem old_transfer_out (s : ScopeFacts) (h : s.transferred < applicationDate) :
    s.inScope = false := by
  have : ¬ applicationDate ≤ s.transferred := fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h')
  simp [ScopeFacts.inScope, this]

/-- Art. 2(5)(c): a credit institution buying non-performing credit is not a credit purchaser
    (Art. 3(6)). -/
def isCreditPurchaser (buyerIsCreditInstitution : Bool) : Bool := !buyerIsCreditInstitution

/-- Art. 2(3): national restrictions remain for transfers of credit that is not past due, less
    than 90 days past due or not terminated. -/
def nationalRestrictionUnaffected (daysPastDue : Nat) (terminated : Bool) : Bool :=
  decide (daysPastDue < 90) || !terminated

/-! ## Authorisation (Arts. 4 to 9) -/

/-- Art. 4(1) and Art. 32(2): a credit servicer may carry out its activities on `d` only with an
    authorisation of its home Member State granted by then, or under the grandfathering. -/
def mayServe (authorisedOn : Option Date) (activeOnApplication automaticRecognition : Bool)
    (d : Date) : Bool :=
  (match authorisedOn with
    | some a => decide (a ≤ d)
    | none => false) ||
    mayContinue activeOnApplication automaticRecognition authorisedOn d

/-- Art. 4(1): a new entrant without authorisation may never serve. -/
theorem unauthorised_new_entrant (d : Date) : mayServe none false false d = false := by
  simp [mayServe, mayContinue]

/-- Art. 5(1)(a) to (i) and Art. 6(2)(a): the authorisation requirements, as demonstrated. -/
structure Applicant where
  /-- Art. 5(1)(a): a legal person with its registered (or head) office in that Member State. -/
  legalPersonSeated : Bool := false
  /-- Art. 5(1)(b)(i) to (iv): good repute of the management (police record, minor incidents,
      transparency, no insolvency). -/
  managementRepute : Bool := false
  /-- Art. 5(1)(c): adequate knowledge and experience of the management as a whole. -/
  managementKnowledge : Bool := false
  /-- Art. 5(1)(d): good repute of holders of qualifying holdings (points (b)(i) and (iv)). -/
  shareholdersRepute : Bool := false
  /-- Art. 5(1)(e): governance and internal control. -/
  governance : Bool := false
  /-- Art. 5(1)(f): policy for fair and diligent treatment of borrowers. -/
  borrowerPolicy : Bool := false
  /-- Art. 5(1)(g): complaint procedures. -/
  complaintProcedures : Bool := false
  /-- Art. 5(1)(h): AML/CFT procedures where national law makes servicers obliged entities. -/
  amlProcedures : Bool := false
  /-- Art. 5(1)(h): national law designates credit servicers as obliged entities. -/
  obligedEntity : Bool := false
  /-- Art. 5(1)(i): subject to reporting and public disclosure requirements. -/
  disclosure : Bool := false
  /-- Art. 6(3): the applicant intends to receive and hold funds. -/
  intendsToHoldFunds : Bool := false
  /-- Art. 6(2)(a): a separate account in a credit institution. -/
  separateAccount : Bool := false
  deriving DecidableEq, Repr

/-- Art. 6(1): the Member State's choice on funds. -/
inductive FundsRegime where
  /-- Art. 6(1)(a): allowed to receive and hold funds. -/
  | allowed
  /-- Art. 6(1)(b): prohibited. -/
  | prohibited
  deriving DecidableEq, Repr

/-- Art. 6(2)(a) and (3): the separate account is required only where funds are allowed and the
    applicant intends to hold them. -/
def Applicant.accountRequired (a : Applicant) (r : FundsRegime) : Bool :=
  r == .allowed && a.intendsToHoldFunds

/-- Art. 5(1), (3) and Art. 6(2)(a): all requirements met, so the authorisation is granted;
    otherwise it is refused. -/
def Applicant.meetsRequirements (a : Applicant) (r : FundsRegime) : Bool :=
  a.legalPersonSeated && a.managementRepute && a.managementKnowledge && a.shareholdersRepute &&
    a.governance && a.borrowerPolicy && a.complaintProcedures &&
    (!a.obligedEntity || a.amlProcedures) && a.disclosure &&
    (!a.accountRequired r || a.separateAccount)

/-- Art. 6(1)(b) and Art. 23(1)(l): holding funds where the Member State prohibits it is an
    infringement. -/
def holdingFundsInfringes (r : FundsRegime) (holdsFunds : Bool) : Bool :=
  r == .prohibited && holdsFunds

/-- Art. 6(3): an applicant that does not intend to hold funds needs no separate account. -/
theorem no_funds_no_account (a : Applicant) (r : FundsRegime) (h : a.intendsToHoldFunds = false) :
    a.accountRequired r = false := by
  simp [Applicant.accountRequired, h]

/-- Art. 7(3): the end of the 45 days to assess completeness, from receipt. -/
def completenessDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.days 45)

/-- Art. 7(4): the end of the 90 days to notify the decision, from receipt of the complete
    application or of the missing information (`completeOn`). -/
def decisionDeadline (hol : List Date) (completeOn : Date) : Nat :=
  periodEnd hol completeOn (.days 90)

/-- Art. 7(5): the applicant may appeal against a refusal, or where no decision was notified by
    the Art. 7(4) deadline (`decided`: the day of notification, if any). -/
def appealOpen (hol : List Date) (completeOn : Date) (refused : Bool) (decided : Option Date)
    (today : Date) : Bool :=
  refused ||
    match decided with
    | some d => decide (decisionDeadline hol completeOn < d.toDays)
    | none => decide (decisionDeadline hol completeOn < today.toDays)

/-- Art. 7(4): the decision period is at least 90 days. -/
theorem decisionDeadline_ge (hol : List Date) (c : Date) :
    c.toDays + 90 ≤ decisionDeadline hol c :=
  days_le_periodEnd hol c 90

/-- Art. 8(1)(a) to (f): the grounds for withdrawing an authorisation. -/
inductive WithdrawalGround where
  /-- Art. 8(1)(a): not used within 12 months of the grant. -/
  | notUsed
  /-- Art. 8(1)(b): express renunciation. -/
  | renounced
  /-- Art. 8(1)(c): activity ceased for more than 12 months. -/
  | ceased
  /-- Art. 8(1)(d): obtained through false statements or other irregular means. -/
  | falseStatements
  /-- Art. 8(1)(e): no longer meets the Art. 5(1) and 6(2)(a) requirements. -/
  | requirementsLost
  /-- Art. 8(1)(f): serious infringement of the applicable rules. -/
  | seriousInfringement
  deriving DecidableEq, Repr

/-- Art. 8(1): the facts on an authorised credit servicer. -/
structure ServicerFacts where
  /-- The day of the grant. -/
  granted : Date
  /-- The first day the authorisation was used, if any. -/
  firstUse : Option Date := none
  /-- The last day of activity, if the activity stopped. -/
  lastActivity : Option Date := none
  /-- Art. 8(1)(b). -/
  renounced : Bool := false
  /-- Art. 8(1)(d). -/
  falseStatements : Bool := false
  /-- Art. 8(1)(e). -/
  requirementsLost : Bool := false
  /-- Art. 8(1)(f). -/
  seriousInfringement : Bool := false
  deriving DecidableEq, Repr

/-- Art. 8(1): the grounds established on `today`. Twelve months are counted with
    `Date.addMonths`. -/
def ServicerFacts.grounds (f : ServicerFacts) (today : Date) : List WithdrawalGround :=
  let notUsed :=
    match f.firstUse with
    | some u => decide ((f.granted.addMonths 12) < u)
    | none => decide ((f.granted.addMonths 12) < today)
  let ceased :=
    match f.lastActivity with
    | some l => decide ((l.addMonths 12) < today)
    | none => false
  (if notUsed then [.notUsed] else []) ++ (if f.renounced then [.renounced] else []) ++
    (if ceased then [.ceased] else []) ++ (if f.falseStatements then [.falseStatements] else []) ++
    (if f.requirementsLost then [.requirementsLost] else []) ++
    (if f.seriousInfringement then [.seriousInfringement] else [])

/-- Art. 8(1): the authorisation may be withdrawn. -/
def ServicerFacts.mayWithdraw (f : ServicerFacts) (today : Date) : Bool :=
  !(f.grounds today).isEmpty

/-- Art. 8(1)(b): an express renunciation always allows withdrawal. -/
theorem renounced_withdrawable (f : ServicerFacts) (t : Date) (h : f.renounced = true) :
    f.mayWithdraw t = true := by
  simp [ServicerFacts.mayWithdraw, ServicerFacts.grounds, h]

/-- Arts. 9(3) and 13(7): the register is updated without delay on withdrawal, and the host
    register records servicers operating there with their home Member State. -/
def registerEntries (authorisedHere : Bool) (crossBorderInto : Bool) : Bool :=
  authorisedHere || crossBorderInto

/-! ## Conduct and communication with the borrower (Art. 10) -/

/-- Art. 10(1)(a) to (d): the conduct standards. -/
structure Conduct where
  /-- Art. 10(1)(a): good faith, fairly and professionally. -/
  goodFaith : Bool := true
  /-- Art. 10(1)(b): information not misleading, unclear or false. -/
  accurateInformation : Bool := true
  /-- Art. 10(1)(c): personal information and privacy protected. -/
  privacy : Bool := true
  /-- Art. 10(1)(d): no harassment, coercion or undue influence. -/
  noHarassment : Bool := true
  deriving DecidableEq, Repr

/-- Art. 10(1): all standards respected; Art. 23(1)(k): otherwise an infringement. -/
def Conduct.ok (c : Conduct) : Bool :=
  c.goodFaith && c.accurateInformation && c.privacy && c.noHarassment

/-- Art. 10(2)(a) to (i): the items of the communication after a transfer. -/
inductive Item where
  /-- Art. 10(2)(a): the transfer and its date. -/
  | transfer
  /-- Art. 10(2)(b): identification and contact details of the credit purchaser. -/
  | purchaser
  /-- Art. 10(2)(c): the servicer, when appointed. -/
  | servicer
  /-- Art. 10(2)(d): evidence of the servicer's authorisation, when appointed. -/
  | authorisation
  /-- Art. 10(2)(e): the credit service provider, where relevant. -/
  | provider
  /-- Art. 10(2)(f): a prominent contact reference point. -/
  | contactPoint
  /-- Art. 10(2)(g): the amounts due (capital, interest, fees, charges). -/
  | amountsDue
  /-- Art. 10(2)(h): a statement that Union and national law continues to apply. -/
  | lawStatement
  /-- Art. 10(2)(i): the competent authority for complaints. -/
  | authority
  deriving DecidableEq, Repr

/-- Art. 10(2): the items required in the first communication, given whether a servicer is
    appointed and whether a credit service provider is used. -/
def firstCommunicationItems (servicerAppointed providerUsed : Bool) : List Item :=
  [.transfer, .purchaser] ++ (if servicerAppointed then [.servicer, .authorisation] else []) ++
    (if providerUsed then [.provider] else []) ++
    [.contactPoint, .amountsDue, .lawStatement, .authority]

/-- Art. 10(3): the items required in a later communication; the first one after the
    appointment of a new servicer also carries points (c) and (d). -/
def laterCommunicationItems (firstAfterNewServicer : Bool) : List Item :=
  [.contactPoint] ++ (if firstAfterNewServicer then [.servicer, .authorisation] else [])

/-- Art. 10(2): a communication is complete if it contains every required item. -/
def communicationComplete (required sent : List Item) : Bool := required.all (· ∈ sent)

/-- Art. 10(2): the communication is due after the transfer, before the first debt collection
    and on request. -/
def communicationDue (transferred beforeFirstCollection requested : Bool) : Bool :=
  (transferred && beforeFirstCollection) || requested

/-- Art. 10(2): the contact point is always required. -/
theorem contactPoint_required (s p : Bool) : Item.contactPoint ∈ firstCommunicationItems s p := by
  cases s <;> cases p <;> decide

/-! ## Servicing agreement, records and outsourcing (Arts. 11 and 12) -/

/-- Art. 11(2)(a) to (e) and (3): the content of the credit servicing agreement. -/
structure ServicingAgreement where
  /-- Art. 11(2)(a): detailed description of activities. -/
  activities : Bool := false
  /-- Art. 11(2)(b): remuneration or its calculation. -/
  remuneration : Bool := false
  /-- Art. 11(2)(c): extent of representation. -/
  representation : Bool := false
  /-- Art. 11(2)(d): undertaking to comply with Union and national law. -/
  compliance : Bool := false
  /-- Art. 11(2)(e): fair and diligent treatment clause. -/
  fairTreatment : Bool := false
  /-- Art. 11(3): prior notification of outsourcing. -/
  outsourcingNotice : Bool := false
  deriving DecidableEq, Repr

/-- Art. 11(2) and (3): the agreement contains all required terms. -/
def ServicingAgreement.ok (a : ServicingAgreement) : Bool :=
  a.activities && a.remuneration && a.representation && a.compliance && a.fairTreatment &&
    a.outsourcingNotice

/-- Art. 11(4) and Art. 12(3): retention in years, at least 5 or the limitation period, at most
    10 (see the assumptions). -/
def retentionYears (limitationYears : Nat) : Nat := min 10 (max 5 limitationYears)

/-- Art. 11(4): the retention period is between 5 and 10 years. -/
theorem retention_bounds (l : Nat) : 5 ≤ retentionYears l ∧ retentionYears l ≤ 10 := by
  unfold retentionYears; omega

/-- Art. 11(4): the last day of retention after the termination of the agreement. -/
def retentionEnd (terminated : Date) (limitationYears : Nat) : Date :=
  terminated.addMonths (12 * retentionYears limitationYears)

/-- Art. 3(9)(a) to (d): the credit servicing activities. -/
inductive Activity where
  /-- Art. 3(9)(a): collecting or recovering payments. -/
  | collecting
  /-- Art. 3(9)(b): renegotiating terms on the purchaser's instructions. -/
  | renegotiating
  /-- Art. 3(9)(c): administering complaints. -/
  | complaints
  /-- Art. 3(9)(d): informing of changes in rates, charges or payments due. -/
  | informing
  deriving DecidableEq, Repr

/-- Art. 3(9): the four activities. -/
def allActivities : List Activity := [.collecting, .renegotiating, .complaints, .informing]

/-- Art. 12(1): the outsourcing conditions. -/
structure Outsourcing where
  /-- The activities the servicer performs. -/
  performed : List Activity
  /-- The activities outsourced to a credit service provider. -/
  outsourced : List Activity
  /-- Art. 12(1)(a): a written agreement. -/
  writtenAgreement : Bool := true
  /-- Art. 12(1)(c) to (g): no change to obligations, authorisation, supervision, access and
      the ability to take the activities back. -/
  otherConditions : Bool := true
  /-- Art. 12(2): prior information of the competent authorities. -/
  authoritiesInformed : Bool := true
  deriving DecidableEq, Repr

/-- Art. 12(1)(b): not all the servicer's activities are outsourced at the same time. -/
def Outsourcing.notAll (o : Outsourcing) : Bool := !o.performed.all (· ∈ o.outsourced)

/-- Art. 12(1) and (2): the outsourcing is lawful. -/
def Outsourcing.ok (o : Outsourcing) : Bool :=
  o.writtenAgreement && o.notAll && o.otherConditions && o.authoritiesInformed

/-- Art. 12(1)(b): outsourcing every performed activity is never lawful. -/
theorem outsource_all_forbidden (o : Outsourcing) (h : o.outsourced = o.performed) :
    o.ok = false := by
  have : o.notAll = false := by
    simp only [Outsourcing.notAll, h, Bool.not_eq_false', List.all_eq_true, decide_eq_true_eq]
    exact fun _ hx => hx
  simp [Outsourcing.ok, this]

/-- Art. 12(5): a credit service provider may never receive and hold funds from borrowers. -/
def providerMayHoldFunds : Bool := false

/-! ## Cross-border services (Arts. 13 and 14) -/

/-- Art. 13(3): the end of the 45 days for the home authority to transmit the information. -/
def transmissionDeadline (hol : List Date) (allInformationReceived : Date) : Nat :=
  periodEnd hol allInformationReceived (.days 45)

/-- Art. 13(5): the day services may start in the host Member State: the host acknowledgement
    or, failing it, the expiry of two months from submission to the host authority. -/
def startDay (submittedToHost : Date) (acknowledged : Option Date) : Date :=
  let fallback := submittedToHost.addMonths 2
  match acknowledged with
  | some a => if a < fallback then a else fallback
  | none => fallback

/-- Art. 13(5): services may always start by two months after submission. -/
theorem startDay_le (s : Date) (a : Option Date) : startDay s a ≤ s.addMonths 2 := by
  unfold startDay
  cases a with
  | none => exact Nat.le_refl _
  | some x =>
    simp only
    split
    · rename_i h; exact Nat.le_of_lt h
    · exact Nat.le_refl _

/-- Art. 14(11): the home authority answers a host request within two months. -/
def homeReplyDue (requested : Date) : Date := requested.addMonths 2

/-- Art. 14(12): the host authority may impose its own penalties and remedial measures after
    informing the home Member State, where the servicer did not rectify in a reasonable time or
    in an urgent case. -/
def hostMayAct (continuesToInfringe homeInformed notRectified urgent : Bool) : Bool :=
  continuesToInfringe && homeInformed && (notRectified || urgent)

/-! ## Credit purchasers (Arts. 15 and 17 to 20) -/

/-- Arts. 15(2), (3) and 20(1), (2): the reporting interval in months: biannual, or quarterly
    when the authority requires it. -/
def reportingMonths (quarterlyRequired : Bool) : Nat := if quarterlyRequired then 3 else 6

/-- Art. 17(1): the borrower categories. -/
inductive Borrower where
  /-- A consumer (Art. 3(12)). -/
  | consumer
  /-- A natural person acting for professional purposes (independent worker). -/
  | professionalNaturalPerson
  /-- A micro, small or medium-sized enterprise. -/
  | sme
  /-- Any other borrower. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 17(1): whether the purchaser (or its representative) must appoint a credit servicer or
    an Art. 2(5)(a)(i) or (iii) entity: for an EU purchaser, for consumer credit; for a
    third-country purchaser, for credit to natural persons and SMEs (unless the representative
    is itself such an entity); host Member States may extend the requirement (`extended`). -/
def mustAppoint (euPurchaser representativeIsServicer extended : Bool) (b : Borrower) : Bool :=
  extended ||
    if euPurchaser then b == .consumer
    else !representativeIsServicer && (b == .consumer || b == .professionalNaturalPerson || b == .sme)

/-- Art. 17(1)(a): an EU purchaser of consumer credit always appoints a servicer. -/
theorem consumer_needs_servicer (r e : Bool) : mustAppoint true r e .consumer = true := by
  cases e <;> rfl

/-- Art. 19(1): a third-country purchaser designates in writing a representative in the
    Union. -/
def representativeRequired (euPurchaser : Bool) : Bool := !euPurchaser

/-- Art. 18(1) and (2): the appointment, or a change, is notified at the latest on the day the
    servicing starts or changes. -/
def appointmentNotifiedInTime (notified starts : Date) : Bool := decide (notified ≤ starts)

/-! ## Penalties and complaints (Arts. 22 to 24) -/

/-- Art. 23(2)(a) to (c): the minimum penalties and measures. -/
inductive Measure where
  /-- Art. 23(2)(a): withdrawal of authorisation. -/
  | withdrawal
  /-- Art. 23(2)(b): an order to remedy, cease and desist. -/
  | ceaseAndDesist
  /-- Art. 23(2)(c): administrative pecuniary penalties. -/
  | pecuniary
  deriving DecidableEq, Repr

/-- Art. 23(2): the national toolkit includes at least the three measures. -/
def toolkitOk (available : List Measure) : Bool :=
  [Measure.withdrawal, .ceaseAndDesist, .pecuniary].all (· ∈ available)

/-- Art. 23(6) and (7): a penalty decision requires a prior hearing, reasons and an appeal. -/
def penaltyDecisionOk (heard reasoned appealable : Bool) : Bool := heard && reasoned && appealable

/-- Art. 23(8): no administrative penalties are needed where the infringement is subject to
    criminal penalties and those provisions were communicated. -/
def administrativePenaltyNeeded (criminalPenalty communicated : Bool) : Bool :=
  !(criminalPenalty && communicated)

/-- Art. 24(2): handling complaints is free of charge for the borrower. -/
def complaintFee : Nat := 0

/-! ## Amendments (Arts. 27 and 28) -/

/-- Art. 27: the provisions inserted into Directive 2008/48/EC (Arts. 11a, 16a) apply to an
    agreement only while that Directive governs it, that is for agreements concluded before
    20 November 2026 (Art. 47 of Directive 2023/2225). -/
def art27Applies (concluded : Date) : Bool :=
  EuLaw.Consumer.ConsumerCredit.regime concluded == .dir2008_48

/-- Art. 27: an agreement concluded on 20 November 2026 is no longer governed by the amended
    Directive 2008/48/EC. -/
theorem art27_after_repeal : art27Applies ⟨2026, 11, 20⟩ = false := by decide

/-- Art. 28(2)(a): the forbearance list inserted into Art. 28(1) of Directive 2014/17/EU, as
    modelled in `EuLaw.Consumer.MortgageCredit` (the same nine measures as Art. 16a(1) of
    Directive 2008/48/EC). -/
def forbearanceMeasures := EuLaw.Consumer.MortgageCredit.forbearanceList

/-- Art. 28(2)(a): nine measures. -/
theorem forbearance_count : forbearanceMeasures.length = 9 := rfl

/-- Art. 28(3), new Art. 28a(2) of Directive 2014/17/EU: the consumer is informed of an
    assignment unless the original creditor keeps servicing the credit. -/
def assignmentNoticeDue (originalCreditorServices : Bool) : Bool := !originalCreditorServices

/-- Art. 27(1), new Art. 11a, and Art. 28(1), new Art. 27a: the information before a change of
    terms (points (a) to (e)). -/
def changeInformationItems : Nat := 5

end EuLaw.Finance.CreditServicers
