import EuLawLean.Social.RecoveryAndOffsetting

/-!
# Assistance with cross-border recovery of social security claims: Regulation (EC) No 987/2009,
Title IV, Chapter III, Section 3 (Arts. 75 to 86a)

Source: Regulation (EC) No 987/2009 laying down the procedure for implementing Regulation (EC)
No 883/2004 (the implementing Regulation), <https://eur-lex.europa.eu/eli/reg/2009/987/oj>,
Arts. 75 to 86a, in the consolidated text `02009R0987-20261101` retrieved from CELLAR, compared
with the previous consolidated text `02009R0987-20180101` and with the amending act, Regulation
(EU) 2026/2359 (`32026R2359`, Art. 2, points (36) to (44)). "Basic Regulation" means Regulation
(EC) No 883/2004; its Art. 84 (collection of contributions and recovery of benefits in another
Member State, recognition and enforcement of enforceable decisions, same privileges, procedure
in the implementing Regulation) is the legal basis of this Section. The new wording of
Arts. 77 to 85 follows closely Directive 2010/24/EU on the recovery of tax claims (modelled in
`EuLawLean/Tax/RecoveryAssistance.lean`), which this module does not import.

## Versions and dates

Regulation (EU) 2026/2359 entered into force on 1 November 2026. Art. 97 of the implementing
Regulation, second paragraph, sets two dates for this Section:
* point (1)(j) and (k): Art. 75(1) (definition of the date on which the claim is due), the
  deletion of Art. 75(3), the new Art. 75(4), Art. 85a, the deletion of Art. 86 and Art. 86a
  apply from 1 November 2026 (`firstStageDate`);
* point (2)(r) to (u): Art. 77, Art. 78(1) to (4) and (6), Arts. 79 to 82 (read as including
  Art. 81a, which lies between them), Art. 84 and Art. 85(1) and (1a) apply from
  2 November 2028 (`reformDate` of `EuLawLean/Social/SocialSecurity.lean`).

Art. 94a(3) keeps this Section "in the version in force before 1 November 2026" for "requests
and contestations made before 2 November 2028". The version is therefore chosen from the date
of each request or contestation (`sectionVersion`), not from the date of the situation.
Arts. 76, 78(5), 83 and 85(2) and (3) are unchanged since 2010. Art. 93 (Arts. 87, 87a and 87b
of the basic Regulation apply) adds nothing specific to recovery.

## What is modelled

1. Art. 75: the claim and its components, the date on which it is due, the spontaneous
   information on a refund of contributions (from 1 November 2026), the body that sets the
   minimum threshold (Administrative Commission under the old Art. 75(3), Commission
   implementing act under Art. 86a(1)(f)).
2. Art. 76: requests for information and the grounds for not supplying it.
3. Art. 77: notification; new para. 4 (only when the applicant party cannot notify itself or
   would face disproportionate difficulties) and para. 6 (direct notification).
4. Art. 78: the conditions of a request for recovery, both versions: no contestation (save the
   reasoned request of Art. 81(2)), prior use of domestic procedures (old: applied and
   insufficient; new: applied, save no assets at home with assets in the requested Member State,
   or disproportionate difficulty), limitation not expired, declaration.
5. Art. 79: direct recognition with acceptance, recognition, supplementing or replacement within
   three months (old) against the uniform instrument, sole basis, with no act of recognition
   (new); the contents of the uniform instrument.
6. Art. 80 with Art. 85(1) and (1a): currency, remittance, costs deducted or reimbursed, time
   to pay, the start of late-payment interest.
7. Art. 81: the forum of each contestation, the suspension of enforcement, the reasoned request
   to recover a contested claim, the applicant's liability to reimburse.
8. Art. 81a (new): consequences of amendments of the request.
9. Art. 82: limits to the obligation to assist: hardship, age of the claim (old: five years from
   the instrument; new: five years from the due date, with contestation, payment plans and a
   ten-year cap).
10. Art. 83: the law governing limitation and the effect of steps taken by the requested party.
11. Art. 84: precautionary measures, both versions.
12. Art. 85: costs, free assistance as a rule, liability for unfounded actions.
13. Art. 85a: presence of officials of the applicant party (from 1 November 2026).

Arithmetic: amounts are natural numbers in one currency (for example cents); the currency
conversion of Art. 79(2)(d) and Art. 80(1) is not modelled.

## Assumptions (also stated at each definition)

* Art. 94a(3) is read literally: a request is governed by the version in force on the day it is
  made and a contestation by the version in force on the day it is made, so a contestation
  made from 2 November 2028 against a recovery requested earlier follows the new Art. 81.
* Art. 97, second paragraph, point (1), is read as the specific rule for the provisions it
  lists (Art. 75(1), (3) and (4), Arts. 85a, 86 and 86a): they apply from 1 November 2026
  whatever the date of the request. Art. 94a(3) governs the rest of the Section by the date of
  the request or contestation, including the paragraphs and articles that exist only in the new
  version (Art. 77(4) and (6), Art. 78(3), Art. 81a, Art. 85(1a)), which therefore apply only to
  requests and contestations made from 2 November 2028.
* Art. 82(1)(b): a claim exactly five (or ten) years old is not "more than" five (or ten) years
  old; the limit is passed from the day after the same date five (or ten) years later. "In such
  cases" (fourth subparagraph of the new Art. 82(1)) covers both the contested claim and the
  payment plan; when both apply, the later starting point counts.
* Art. 82(1)(a) and (b) apply to precautionary measures, through Art. 84(3) (new) and the
  second paragraph of the old Art. 84 ("mutatis mutandis").
* New Art. 84(1): "in accordance with the national law and administrative practice in force in
  its Member State" is read as governing how the requested party takes the measures; the
  condition is that the measures would also be possible under the law of the applicant party.
  The old Art. 84 required that the law of the requested Member State permit them.
* The minimum threshold is an input: the Regulation sets no figure. A request for an amount
  equal to the threshold may be made.
* Art. 83(1), second subparagraph, still counts limitation in the requested Member State from
  "direct recognition" or "acceptance, recognition, supplementing or replacement" under
  Art. 79, which the new Art. 79 abolishes; that starting date is an input.

## Not modelled

Art. 75(2) (designated institutions), the content of a request for information (Art. 76(2)) and
of the request for notification (Art. 77(2)) beyond a completeness flag, Art. 78(5) and (6)
(further information and documents), currency conversion (Art. 79(2)(d), Art. 80(1)), the
grounds for refusal communicated to the applicant party (Art. 76(4), Art. 79(2) old, Art. 82(2)),
the implementing acts of Art. 86a other than the threshold, interest rates and national
enforcement procedures.
-/

namespace EuLaw.Social.CrossBorderRecovery

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Social.SocialSecurity
open EuLaw.Social.RecoveryAndOffsetting

/-! ## Dates and versions -/

/-- Art. 97, second paragraph, point (1), of the implementing Regulation: 1 November 2026, the
    date from which Art. 75(1), (3) and (4), Art. 85a, Art. 86 and Art. 86a apply in their new
    version. Assumption: this specific rule prevails over Art. 94a(3) for those provisions, so
    they apply from that date whatever the date of the request. -/
def firstStageDate : Date := ⟨2026, 11, 1⟩

/-- Art. 94a(3) and Art. 97, second paragraph, point (2)(r) to (u): the version of Arts. 77 to
    85 that governs a request or a contestation, from the day on which it is made. Assumption:
    this also decides the paragraphs and articles that exist only in the new version
    (Art. 77(4) and (6), Art. 78(3), Art. 81a, Art. 85(1a)); a contestation follows its own
    date, even against a request made earlier. -/
def sectionVersion (made : Date) : Version := versionOn made

/-- Art. 94a(3): a request made on 1 November 2028 stays under the old version; one made on
    2 November 2028 is under the new one. -/
theorem sectionVersion_boundary :
    sectionVersion ⟨2028, 11, 1⟩ = .current ∧ sectionVersion ⟨2028, 11, 2⟩ = .reformed := by
  decide

/-- Art. 97: the two stages are distinct; on 12 December 2026 the first applies, not the
    second. -/
theorem stages_on_12_december_2026 :
    firstStageDate ≤ (⟨2026, 12, 12⟩ : Date) ∧ sectionVersion ⟨2026, 12, 12⟩ = .current := by
  decide

/-! ## Art. 75: claims and parties -/

/-- Art. 75(1): what the claim relates to. -/
inductive ClaimKind where
  /-- Contributions. -/
  | contributions
  /-- Benefits paid or provided unduly. -/
  | undueBenefits
  deriving DecidableEq, Repr

/-- Art. 75(1): a claim, "including interest, fines, administrative penalties and all other
    charges and costs connected with the claim in accordance with the legislation of the Member
    State making the claim". -/
structure Claim where
  kind : ClaimKind
  principal : Nat
  interest : Nat := 0
  /-- Fines and administrative penalties. -/
  penalties : Nat := 0
  /-- All other charges and costs connected with the claim. -/
  charges : Nat := 0
  /-- Art. 75(1), fourth indent (from 1 November 2026): "the date by which the debt should have
      been paid pursuant to the legislation of the Member State of the applicant party". -/
  dueDate : Date
  deriving DecidableEq, Repr

/-- Art. 75(1): the amount of the claim. -/
def Claim.amount (c : Claim) : Nat := c.principal + c.interest + c.penalties + c.charges

/-- Art. 75(4) (from 1 November 2026): the Member State from which a refund of contributions is
    to be made may inform the Member State of residence or stay of the person of the upcoming
    refund without a prior request (Art. 2(2)). The old Art. 75 had no such provision. -/
def mayInformOfRefund (d : Date) (residesOrStaysInOtherState : Bool) : Bool :=
  decide (firstStageDate ≤ d) && residesOrStaysInOtherState

/-- Who sets the minimum threshold for the amounts for which a request for recovery can be
    made. -/
inductive ThresholdBody where
  /-- Old Art. 75(3): practical implementation measures of the Administrative Commission. -/
  | administrativeCommission
  /-- Art. 86a(1)(f): implementing acts of the Commission (examination procedure,
      Art. 88c(2) of the basic Regulation). -/
  | commission
  deriving DecidableEq, Repr

/-- Art. 75(3), deleted, and Art. 86a(1)(f), both from 1 November 2026 (Art. 97, second
    paragraph, point (1)(j) and (k)). -/
def thresholdBody (d : Date) : ThresholdBody :=
  if firstStageDate ≤ d then .commission else .administrativeCommission

/-- Art. 75(3) (old) and Art. 86a(1)(f): the amount reaches the minimum threshold, if one has
    been set (the figure is an input; an amount equal to it qualifies). -/
def reachesThreshold (threshold : Option Nat) (amount : Nat) : Bool :=
  match threshold with
  | some t => decide (t ≤ amount)
  | none => true

/-! ## Art. 76: requests for information -/

/-- Art. 76: a request for information. -/
structure InfoRequest where
  /-- Art. 76(2): the request identifies the person and states the nature and amount of the
      claim. -/
  complete : Bool := true
  /-- Art. 76(3)(a): the requested party could obtain the information for similar claims of its
      own Member State. -/
  obtainableForOwnClaims : Bool := true
  /-- Art. 76(3)(b): it would disclose a commercial, industrial or professional secret. -/
  disclosesSecret : Bool := false
  /-- Art. 76(3)(c): its disclosure would prejudice the security or be contrary to the public
      policy of the Member State. -/
  againstPublicPolicy : Bool := false
  deriving DecidableEq, Repr

/-- Art. 76(1) and (3): the requested party must supply the information (before the limits of
    Art. 82). -/
def InfoRequest.conditionsMet (q : InfoRequest) : Bool :=
  q.complete && q.obtainableForOwnClaims && !q.disclosesSecret && !q.againstPublicPolicy

/-- Art. 76(3): each ground alone releases the requested party. -/
theorem info_secret_releases (q : InfoRequest) (h : q.disclosesSecret = true) :
    q.conditionsMet = false := by
  simp [InfoRequest.conditionsMet, h]

/-! ## Art. 77: notification -/

/-- Art. 77: a request for notification. -/
structure NotificationRequest where
  /-- Art. 77(2): the request contains the information required (old) or is accompanied by
      the standard form with points (a) to (d) and the instrument (new). -/
  complete : Bool := true
  /-- New Art. 77(4): the applicant party is unable to notify under the rules of its Member
      State. -/
  unableToNotify : Bool := false
  /-- New Art. 77(4): such notification would give rise to disproportionate difficulties. -/
  disproportionate : Bool := false
  deriving DecidableEq, Repr

/-- Art. 77(1), (2) and (4): the request may be made and the requested party must notify.
    The new para. 4 makes the request subsidiary. -/
def NotificationRequest.conditionsMet (v : Version) (n : NotificationRequest) : Bool :=
  match v with
  | .current => n.complete
  | .reformed => n.complete && (n.unableToNotify || n.disproportionate)

/-- New Art. 77(6): an authority of the applicant party's Member State may notify a document
    directly by registered mail or electronically to a person in another Member State. The old
    text did not provide for it. -/
def directNotificationProvided : Version → Bool
  | .current => false
  | .reformed => true

/-- Art. 77(4): from 2 November 2028, an applicant party that can notify itself without
    disproportionate difficulty may not ask for notification. -/
theorem notification_subsidiary (n : NotificationRequest) (h1 : n.unableToNotify = false)
    (h2 : n.disproportionate = false) : n.conditionsMet .reformed = false := by
  simp [NotificationRequest.conditionsMet, h1, h2]

/-! ## Art. 78: request for recovery -/

/-- Art. 78 and Art. 81(2), second subparagraph: a request for recovery. -/
structure RecoveryRequest where
  /-- The day on which the request is made (Art. 94a(3)). -/
  made : Date
  /-- Art. 78(1): the claim is the subject of an instrument permitting enforcement in the
      Member State of the applicant party. -/
  enforceable : Bool := true
  /-- Art. 78(1): the request is accompanied by an official or certified copy of that
      instrument (old) or by a uniform instrument permitting enforcement (new). -/
  accompanied : Bool := true
  /-- Art. 78(2)(a): the claim or the instrument is contested in the Member State of the
      applicant party. -/
  contested : Bool := false
  /-- Art. 81(2), second subparagraph: the applicant party asks for recovery of the contested
      claim, and the laws of both Member States allow (old) or provide for (new) it. -/
  contestedRecoveryAllowed : Bool := false
  /-- New Art. 81(2), second subparagraph: that request is reasoned. -/
  reasoned : Bool := false
  /-- Art. 78(2)(c): the period of limitation of the applicant party's legislation has
      expired. -/
  limitationExpired : Bool := false
  /-- Old Art. 78(2)(b), new Art. 78(3): appropriate recovery procedures available in the
      Member State of the applicant party have been applied. -/
  domesticApplied : Bool := true
  /-- Old Art. 78(2)(b): the measures taken will not result in payment of the claim in
      full. -/
  domesticInsufficient : Bool := true
  /-- New Art. 78(3)(a): it is obvious that there are no assets for recovery in the Member State
      of the applicant party, or that its procedures will not result in payment in full. -/
  noAssetsAtHome : Bool := false
  /-- New Art. 78(3)(a): the applicant party has specific information that the person has
      assets in the Member State of the requested party. -/
  assetsInRequestedState : Bool := false
  /-- New Art. 78(3)(b): recourse to the domestic procedures would give rise to
      disproportionate difficulty. -/
  disproportionate : Bool := false
  /-- Art. 78(4): the declaration of the applicant party that the conditions are met. -/
  declaration : Bool := true
  deriving DecidableEq, Repr

/-- Art. 78(2)(a) with Art. 81(2), second subparagraph: no contestation, or a request to
    recover the contested claim that both laws allow; from 2 November 2028 the request must be
    reasoned. -/
def RecoveryRequest.contestOk (v : Version) (q : RecoveryRequest) : Bool :=
  !q.contested || (q.contestedRecoveryAllowed && (v == .current || q.reasoned))

/-- Old Art. 78(2)(b): domestic procedures applied and insufficient. New Art. 78(3): domestic
    procedures applied, save (a) obviously no assets at home together with specific information
    on assets in the requested Member State, or (b) disproportionate difficulty. -/
def RecoveryRequest.domesticOk (v : Version) (q : RecoveryRequest) : Bool :=
  match v with
  | .current => q.domesticApplied && q.domesticInsufficient
  | .reformed =>
    q.domesticApplied || (q.noAssetsAtHome && q.assetsInRequestedState) || q.disproportionate

/-- Art. 78(1) to (4): the applicant party may make the request, under the version of the day
    on which it is made (Art. 94a(3)). -/
def RecoveryRequest.admissible (q : RecoveryRequest) : Bool :=
  let v := sectionVersion q.made
  q.enforceable && q.accompanied && q.contestOk v && q.domesticOk v && !q.limitationExpired &&
    q.declaration

/-- Old Art. 78(2)(b) and new Art. 78(3), a textual difference: the old text required the
    measures taken to be insufficient to pay the claim in full; the new Art. 78(3) has no express
    insufficiency condition once domestic procedures have been applied. -/
theorem domestic_insufficiency_dropped (q : RecoveryRequest) (h1 : q.domesticApplied = true)
    (h2 : q.domesticInsufficient = false) :
    q.domesticOk .current = false ∧ q.domesticOk .reformed = true := by
  simp [RecoveryRequest.domesticOk, h1, h2]

/-- New Art. 78(3)(a): information on assets in the requested Member State does not by itself
    dispense with domestic procedures. -/
theorem assets_abroad_alone_insufficient (q : RecoveryRequest) (h1 : q.domesticApplied = false)
    (h2 : q.noAssetsAtHome = false) (h3 : q.disproportionate = false) :
    q.domesticOk .reformed = false := by
  simp [RecoveryRequest.domesticOk, h1, h2, h3]

/-- Art. 78(2)(a): a contested claim cannot be the subject of a request unless Art. 81(2),
    second subparagraph, is used; from 2 November 2028, an unreasoned request is not enough. -/
theorem contested_needs_reasons (q : RecoveryRequest) (h1 : q.contested = true)
    (h2 : q.reasoned = false) : q.contestOk .reformed = false := by
  simp [RecoveryRequest.contestOk, h1, h2]

/-- Art. 78(2)(c): an expired period of limitation always bars the request. -/
theorem limitation_bars (q : RecoveryRequest) (h : q.limitationExpired = true) :
    q.admissible = false := by
  simp [RecoveryRequest.admissible, h]

/-! ## Art. 79: instrument permitting enforcement -/

/-- Old Art. 79(2): the day (as a day number) by which the requested Member State endeavours to
    complete the acceptance, recognition, supplementing or replacement of the instrument: three
    months from receipt of the request (Regulation 1182/71). New Art. 79(1): the uniform
    instrument "shall not be subject to any act of recognition, supplementing or replacement",
    so there is no such period. -/
def recognitionDeadline (hol : List Date) (v : Version) (received : Date) : Option Nat :=
  match v with
  | .current => some (periodEnd hol received (.months 3))
  | .reformed => none

/-- Old Art. 79(2), second subparagraph: the requested Member State may not refuse to complete
    the acceptance, recognition, supplementing or replacement where the instrument is properly
    drawn up. New Art. 79(1): there is no such act to refuse. -/
def mayRefuseRecognition (v : Version) (properlyDrawnUp : Bool) : Bool :=
  v == .current && !properlyDrawnUp

/-- New Art. 79(2): the contents of the uniform instrument permitting enforcement. -/
structure UniformInstrument where
  /-- (a) identification of the person concerned or of the third party holding the assets. -/
  person : Bool
  /-- (b) the office responsible for the assessment of the claim and the office for further
      information. -/
  office : Bool
  /-- (c) identification of the initial instrument permitting enforcement. -/
  initialInstrument : Bool
  /-- (d) description of the claim: nature, period, due date, other relevant dates, amounts in
      both currencies. -/
  description : Bool
  /-- (e) the date of notification of the instrument to the addressee. -/
  notificationDate : Bool
  /-- (f) the date from which and the period during which enforcement is possible. -/
  enforcementPeriod : Bool
  deriving DecidableEq, Repr

/-- New Art. 79(2): the instrument includes points (a) to (f); point (g), "any other relevant
    information", is open. -/
def UniformInstrument.complete (u : UniformInstrument) : Bool :=
  u.person && u.office && u.initialInstrument && u.description && u.notificationDate &&
    u.enforcementPeriod

/-! ## Art. 80 and Art. 85(1), (1a), (2): remittance and costs -/

/-- Art. 85(1a), second sentence, and Art. 85(2): what the applicant and requested parties have
    agreed about the costs. -/
inductive CostAgreement where
  /-- No specific agreement. -/
  | none
  /-- New Art. 85(1a): they agreed to waive the reimbursement of costs. -/
  | waived
  /-- Art. 85(2) (and new Art. 85(1a)): a reimbursement arrangement specific to the case, up to
      the given amount. -/
  | specific (amount : Nat)
  deriving DecidableEq, Repr

/-- The outcome of a recovery in the requested Member State. In the functions below, the
    version `v` is `sectionVersion` of the day on which the request for recovery was made. -/
structure Proceeds where
  /-- The amount of the claim recovered (principal, interest, penalties and charges, and the
      interest of Art. 80(2)). -/
  recovered : Nat
  /-- Art. 85(1): the costs linked to recovery incurred by the requested party. -/
  costs : Nat
  /-- Art. 85(1): the part of those costs recovered from the person concerned, in addition to
      the claim, and retained by the requested party. -/
  costsFromDebtor : Nat
  agreement : CostAgreement := .none
  /-- Old Art. 85(2): the recovery poses a specific problem or concerns a very large amount in
      costs, which allows a specific arrangement. -/
  specialCase : Bool := false
  deriving DecidableEq, Repr

/-- Art. 85(1): the costs that could not be recovered from the person concerned. -/
def Proceeds.unrecoveredCosts (p : Proceeds) : Nat := p.costs - p.costsFromDebtor

/-- New Art. 85(1a): unrecovered costs are deducted from the amount actually recovered, unless
    the parties agreed otherwise. The old text had no deduction: Art. 80(1) required the entire
    amount recovered to be remitted. -/
def Proceeds.deducted (v : Version) (p : Proceeds) : Nat :=
  match v, p.agreement with
  | .reformed, .none => min p.unrecoveredCosts p.recovered
  | _, _ => 0

/-- Art. 80(1): the amount remitted to the applicant party ("Subject to Article 85(1a)" in the
    new text). -/
def Proceeds.remitted (v : Version) (p : Proceeds) : Nat := p.recovered - p.deducted v

/-- Art. 85(1a) and (2): the costs reimbursed by the applicant party: under the new text, what
    the amount recovered could not cover, unless waived or otherwise agreed; under a specific
    arrangement, the agreed amount (in the old text only where the recovery poses a specific
    problem or concerns very large costs); otherwise none ("free of charge"). -/
def Proceeds.reimbursed (v : Version) (p : Proceeds) : Nat :=
  match v, p.agreement with
  | .reformed, .none => p.unrecoveredCosts - p.deducted .reformed
  | .reformed, .specific a => min a p.unrecoveredCosts
  | .current, .specific a => if p.specialCase then min a p.unrecoveredCosts else 0
  | _, _ => 0

/-- The unrecovered costs left to the requested party. -/
def Proceeds.borneByRequested (v : Version) (p : Proceeds) : Nat :=
  p.unrecoveredCosts - p.deducted v - p.reimbursed v

/-- Art. 80(1): what is remitted and what is deducted for costs add up to what was
    recovered. -/
theorem remitted_add_deducted (v : Version) (p : Proceeds) :
    p.remitted v + p.deducted v = p.recovered := by
  cases v <;> cases hA : p.agreement <;>
    simp only [Proceeds.remitted, Proceeds.deducted, hA] <;> omega

/-- Old Art. 80(1): "The entire amount of the claim that is recovered by the requested party
    shall be remitted". -/
theorem old_entire_amount (p : Proceeds) : p.remitted .current = p.recovered := by
  simp [Proceeds.remitted, Proceeds.deducted]

/-- New Art. 85(1a): without an agreement, the requested party never bears the costs it could
    not recover from the debtor: they come out of the amount recovered or are reimbursed by the
    applicant party. -/
theorem reformed_requested_bears_nothing (p : Proceeds) (h : p.agreement = .none) :
    p.borneByRequested .reformed = 0 := by
  simp only [Proceeds.borneByRequested, Proceeds.reimbursed, Proceeds.deducted, h]
  omega

/-- Old Art. 85(2): without a specific arrangement, assistance was free of charge and the
    requested party bore the costs it could not recover from the debtor. -/
theorem old_free_of_charge (p : Proceeds) (h : p.agreement = .none) :
    p.borneByRequested .current = p.unrecoveredCosts := by
  simp [Proceeds.borneByRequested, Proceeds.reimbursed, Proceeds.deducted, h]

/-- Art. 80(2): time to pay or instalments may be allowed where the law of the requested
    Member State permits; under the old text only "after consulting the applicant party"; under
    the new text the requested party informs the applicant party afterwards. -/
def timeToPayAllowed (v : Version) (lawPermits consulted : Bool) : Bool :=
  lawPermits && (v == .reformed || consulted)

/-- Art. 80(2), second subparagraph: the day from which interest for late payment is charged:
    the day of direct recognition, or of acceptance, recognition, supplementing or replacement,
    of the instrument under Art. 79 (old), or the day on which the recovery request is received
    (new). -/
def lateInterestFrom (v : Version) (received recognised : Date) : Date :=
  match v with
  | .current => recognised
  | .reformed => received

/-! ## Art. 81: contestation -/

/-- What an interested party contests. -/
inductive Contested where
  /-- The claim. -/
  | claim
  /-- The (initial) instrument permitting enforcement in the Member State of the applicant
      party. -/
  | initialInstrument
  /-- New: the uniform instrument permitting enforcement in the requested Member State. -/
  | uniformInstrument
  /-- New: the validity of a notification made by an authority of the applicant party's
      Member State. -/
  | applicantNotification
  /-- Enforcement measures taken in the Member State of the requested party. -/
  | enforcementMeasures
  /-- New: the validity of a notification made by an authority of the requested party. -/
  | requestedNotification
  deriving DecidableEq, Repr

/-- The Member State whose authorities hear the action. -/
inductive Forum where
  | applicantState
  | requestedState
  deriving DecidableEq, Repr

/-- Art. 81(1) and (3): where the action is brought, under the version of the day on which the
    contestation is made (Art. 94a(3)); `none` where the version says nothing. -/
def forum : Version → Contested → Option Forum
  | _, .claim | _, .initialInstrument => some .applicantState
  | _, .enforcementMeasures => some .requestedState
  | .reformed, .uniformInstrument | .reformed, .applicantNotification => some .applicantState
  | .reformed, .requestedNotification => some .requestedState
  | .current, _ => none

/-- Art. 81(1): the claim and the instruments are never contested before the authorities of the
    requested Member State. -/
theorem uniform_instrument_in_applicant_state :
    forum .reformed .uniformInstrument = some .applicantState := rfl

/-- Art. 81(2), first subparagraph: once the requested party has received the notification or
    information of the action, it suspends enforcement, unless the applicant party asks it to
    recover the contested claim under the second subparagraph (`recoveryRequested`, which
    under the new text must be reasoned). -/
def enforcementSuspended (informed recoveryRequested : Bool) : Bool :=
  informed && !recoveryRequested

/-- Art. 81(2), second subparagraph: if the contestation ends in the debtor's favour, the
    applicant party reimburses the sums recovered, with any compensation due under the
    legislation of the requested Member State. -/
def applicantReimbursement (favourableToDebtor : Bool) (sumsRecovered compensation : Nat) :
    Nat :=
  if favourableToDebtor then sumsRecovered + compensation else 0

/-! ## Art. 81a: withdrawals and amendments (new) -/

/-- Art. 81a(2) and (3): why the request for recovery was amended. -/
inductive Amendment where
  /-- Art. 81a(2): based on a decision of the appropriate authority under Art. 81(1); the flag
      says whether the amendment is due to the invalidity of the initial instrument or of the
      original uniform instrument. -/
  | decision (invalidity : Bool)
  /-- Art. 81a(3): another reason. -/
  | other
  deriving DecidableEq, Repr

/-- What happens to recovery or precautionary measures already taken. -/
inductive Continuation where
  /-- They may be continued on the basis of the revised instrument (Art. 81a(2)). -/
  | mayContinue
  /-- They are continued (Art. 81a(3)). -/
  | continues
  /-- They cannot be continued on the basis of the revised instrument. -/
  | stop
  deriving DecidableEq, Repr

/-- Art. 81a(2), second subparagraph, and (3). Art. 81a exists only in the new version and so
    applies only to requests made from 2 November 2028 (Art. 94a(3)). -/
def Amendment.continuation : Amendment → Continuation
  | .decision true => .stop
  | .decision false => .mayContinue
  | .other => .continues

/-- Art. 81a(3): measures continued after an amendment that reduces the claim are limited to
    the amount still outstanding. -/
def continuedMeasures (measures outstanding : Nat) : Nat := min measures outstanding

/-- Art. 81a(3): continued measures never exceed the amount still outstanding. -/
theorem continuedMeasures_le (measures outstanding : Nat) :
    continuedMeasures measures outstanding ≤ outstanding :=
  Nat.min_le_right _ _

/-! ## Art. 82: limits to the obligation to assist -/

/-- The kinds of assistance. -/
inductive Assistance where
  /-- Art. 76. -/
  | information
  /-- Art. 77. -/
  | notification
  /-- Arts. 78 to 81. -/
  | recovery
  /-- Art. 84, to which Art. 82 applies mutatis mutandis (Art. 84(3) new, second paragraph
      old). -/
  | precautionary
  deriving DecidableEq, Repr

/-- Art. 82(1)(a): the hardship exception covers only the assistance of Arts. 78 to 81 (and
    precautionary measures, by reference). -/
def Assistance.hardshipApplies : Assistance → Bool
  | .recovery | .precautionary => true
  | _ => false

/-- The dates that determine the age of a claim. -/
structure ClaimAge where
  /-- New Art. 82(1)(b) with Art. 75(1): the date on which the claim is due in the Member State
      of the applicant party. -/
  dueDate : Date
  /-- Old Art. 82(1)(b): the moment the instrument permitting the recovery was established. -/
  instrumentDate : Date
  /-- The claim or the instrument was contested; the date from which it may no longer be
      contested, once established. -/
  contestFinal : Option Date := none
  /-- At the initial request the claim or instrument is contested and may still be
      contested. -/
  contestPending : Bool := false
  /-- New Art. 82(1)(b), third subparagraph: a postponement or instalment plan accepted by the
      applicant party's authorities; the date on which the entire payment period ends. -/
  planEnd : Option Date := none
  deriving DecidableEq, Repr

/-- The later of `a` and an optional date. -/
def laterOf (a : Date) : Option Date → Date
  | none => a
  | some b => if a ≤ b then b else a

/-- `laterOf` is never earlier than its first argument. -/
theorem le_laterOf (a : Date) (o : Option Date) : a ≤ laterOf a o := by
  cases o with
  | none => exact Nat.le_refl _
  | some b =>
    show a.toDays ≤ (if a ≤ b then b else a).toDays
    split
    · assumption
    · exact Nat.le_refl _

/-- Art. 82(1)(b): the start of the five-year period. Old: the establishment of the instrument
    or, if contested, the date from which it may no longer be contested. New: the due date, or
    the later dates of the second and third subparagraphs. -/
def ClaimAge.fiveYearStart (v : Version) (c : ClaimAge) : Date :=
  match v with
  | .current => laterOf c.instrumentDate c.contestFinal
  | .reformed => laterOf (laterOf c.dueDate c.contestFinal) c.planEnd

/-- New Art. 82(1)(b), fourth subparagraph: "in such cases" (contestation or payment plan) the
    ten-year cap from the due date applies. -/
def ClaimAge.extended (c : ClaimAge) : Bool :=
  c.contestPending || c.contestFinal.isSome || c.planEnd.isSome

/-- Art. 82(1)(b): the claim is too old at the initial request. Old: more than five years from
    the start, no limit while contested. New: the same from the new start, and in the extended
    cases more than ten years after the due date. -/
def ClaimAge.tooOld (v : Version) (c : ClaimAge) (initial : Date) : Bool :=
  (!c.contestPending && decide ((c.fiveYearStart v).addMonths 60 < initial)) ||
    (v == .reformed && c.extended && decide (c.dueDate.addMonths 120 < initial))

/-- Art. 82(1)(b): under the new text the five-year period never starts before the due
    date. -/
theorem dueDate_le_fiveYearStart (c : ClaimAge) : c.dueDate ≤ c.fiveYearStart .reformed :=
  Nat.le_trans (le_laterOf c.dueDate c.contestFinal) (le_laterOf _ c.planEnd)

/-- Art. 82(1)(b): a claim too old for an initial request stays too old for any later one. -/
theorem tooOld_mono (v : Version) (c : ClaimAge) {d d' : Date} (h : d ≤ d')
    (hx : c.tooOld v d = true) : c.tooOld v d' = true := by
  have hd : d.toDays ≤ d'.toDays := h
  unfold ClaimAge.tooOld at *
  simp only [Bool.or_eq_true, Bool.and_eq_true] at hx ⊢
  rcases hx with ⟨h0, h1⟩ | ⟨h2, h3⟩
  · left
    refine ⟨h0, ?_⟩
    have h1' : ((c.fiveYearStart v).addMonths 60).toDays < d.toDays := of_decide_eq_true h1
    exact decide_eq_true
      (show (c.fiveYearStart v).addMonths 60 < d' from Nat.lt_of_lt_of_le h1' hd)
  · right
    have h3' : (c.dueDate.addMonths 120).toDays < d.toDays := of_decide_eq_true h3
    exact ⟨h2, decide_eq_true (show c.dueDate.addMonths 120 < d' from Nat.lt_of_lt_of_le h3' hd)⟩

/-- New Art. 82(1)(b): more than ten years after the due date, a claim is always too old,
    whatever its history. The old text had no such cap. -/
theorem tooOld_after_ten_years (c : ClaimAge) (hv : c.dueDate.Valid) (d : Date)
    (h : c.dueDate.addMonths 120 < d) : c.tooOld .reformed d = true := by
  have hk := addMonths_key_le hv (show 60 ≤ 120 by decide)
  have h6 : (c.dueDate.addMonths 60).toDays ≤ (c.dueDate.addMonths 120).toDays :=
    Date.toDays_le_of_key_le (Date.addMonths_valid hv 60) (Date.addMonths_valid hv 120) hk
  have h' : (c.dueDate.addMonths 120).toDays < d.toDays := h
  unfold ClaimAge.tooOld ClaimAge.extended ClaimAge.fiveYearStart
  rw [Bool.or_eq_true]
  cases hq : c.contestPending
  · cases hc : c.contestFinal <;> cases hp : c.planEnd
    · left
      simp only [laterOf, Bool.not_false, Bool.true_and]
      exact decide_eq_true (show c.dueDate.addMonths 60 < d from Nat.lt_of_le_of_lt h6 h')
    all_goals
      right
      simp only [Option.isSome_some, Bool.or_true, Bool.true_or, Bool.and_true]
      exact Bool.and_eq_true _ _ ▸ ⟨rfl, decide_eq_true h⟩
  · right
    simp only [Bool.true_or, Bool.and_true]
    exact Bool.and_eq_true _ _ ▸ ⟨rfl, decide_eq_true h⟩

/-- Art. 82(1): is the requested party obliged to assist, given that the conditions of the
    article concerned are met (`conditionsMet`, for example `RecoveryRequest.admissible`)?
    `hardship`: recovery would, because of the debtor's situation, create serious economic or
    social difficulties, and the law of the requested Member State allows that for similar
    national claims. The version is that of the initial request (Art. 94a(3)). -/
def obliged (a : Assistance) (conditionsMet hardship : Bool) (c : ClaimAge) (initial : Date) :
    Bool :=
  conditionsMet && !(a.hardshipApplies && hardship) && !(c.tooOld (sectionVersion initial) initial)

/-- Art. 82(1)(a): hardship never releases the requested party from information or
    notification. -/
theorem hardship_not_for_information (c : ClaimAge) (d : Date) (m : Bool) :
    obliged .information m true c d = obliged .information m false c d := by
  simp [obliged, Assistance.hardshipApplies]

/-! ## Art. 83: periods of limitation -/

/-- Art. 83(1): what a question of limitation concerns. -/
inductive LimitationQuestion where
  /-- The claim or the instrument permitting its enforcement. -/
  | claimOrInstrument
  /-- Enforcement measures in the requested Member State. -/
  | enforcementMeasures
  deriving DecidableEq, Repr

/-- Art. 83(1): the law that governs the question. -/
def limitationLaw : LimitationQuestion → Forum
  | .claimOrInstrument => .applicantState
  | .enforcementMeasures => .requestedState

/-- Art. 83(1), second subparagraph: periods of limitation under the law of the requested
    Member State start from the date of direct recognition or of acceptance, recognition,
    supplementing or replacement under Art. 79 (`recognised`, an input: the new Art. 79 has no
    such act). -/
def requestedLimitationStart (recognised : Date) : Date := recognised

/-- A step taken in the recovery of a claim. -/
structure Step where
  /-- Taken by the requested party in pursuance of a request for assistance (otherwise by the
      applicant party). -/
  byRequested : Bool
  /-- Carried out by the applicant party, it would have suspended or interrupted the period of
      limitation under the law of its Member State. -/
  wouldSuspendInApplicant : Bool
  deriving DecidableEq, Repr

/-- Art. 83(2): the step suspends or interrupts limitation in the applicant party's Member
    State. -/
def Step.effectInApplicant (s : Step) : Bool := s.wouldSuspendInApplicant

/-- Art. 83(2): the effect does not depend on which party took the step. -/
theorem step_effect_same (w : Bool) :
    Step.effectInApplicant ⟨true, w⟩ = Step.effectInApplicant ⟨false, w⟩ := rfl

/-! ## Art. 84: precautionary measures -/

/-- Art. 84: a request for precautionary measures. -/
structure PrecautionaryRequest where
  /-- The day on which the request is made (Art. 94a(3)). -/
  made : Date
  /-- The request is reasoned (both versions). -/
  reasoned : Bool
  /-- Old Art. 84: the laws and regulations of the requested Member State permit the
      measures. -/
  requestedLawPermits : Bool := true
  /-- New Art. 84(1): the claim or the instrument is contested when the request is made. -/
  contested : Bool := false
  /-- New Art. 84(1): the claim is not yet the subject of an instrument permitting
      enforcement. -/
  noInstrumentYet : Bool := false
  /-- New Art. 84(1): precautionary measures would also be possible, in a similar situation,
      under the law and practice of the applicant party's Member State. -/
  applicantLawAllows : Bool := true
  deriving DecidableEq, Repr

/-- Art. 84: the requested party takes the measures (before the limits of Art. 82). -/
def PrecautionaryRequest.conditionsMet (p : PrecautionaryRequest) : Bool :=
  match sectionVersion p.made with
  | .current => p.reasoned && p.requestedLawPermits
  | .reformed => p.reasoned && (p.contested || p.noInstrumentYet) && p.applicantLawAllows

/-- New Art. 84(1): precautionary measures under Art. 84 are for contested claims or claims
    without an instrument yet; for an uncontested claim with an instrument, the route is a
    request for recovery (Art. 78). The old Art. 84 had no such restriction. -/
theorem precautionary_scope (p : PrecautionaryRequest) (h1 : p.contested = false)
    (h2 : p.noInstrumentYet = false) (hv : sectionVersion p.made = .reformed) :
    p.conditionsMet = false := by
  simp [PrecautionaryRequest.conditionsMet, hv, h1, h2]

/-! ## Art. 85(3): liability for unfounded actions -/

/-- Art. 85(3): the applicant party's Member State is liable for the costs and losses caused by
    actions held to be unfounded as to the substance of the claim or the validity of the
    instrument issued by the applicant party. -/
def unfoundedLiability (unfounded : Bool) (costs losses : Nat) : Nat :=
  if unfounded then costs + losses else 0

/-! ## Art. 85a: presence of officials of the applicant party -/

/-- Art. 85a(1) and (2): what officials authorised by the applicant party may do. -/
inductive PresenceActivity where
  /-- (1)(a) be present in the offices of the administrative authorities. -/
  | offices
  /-- (1)(b) be present during administrative enquiries. -/
  | enquiries
  /-- (1)(c) assist the competent officials during court proceedings. -/
  | courtAssistance
  /-- (2) interview individuals and examine records. -/
  | interviews
  deriving DecidableEq, Repr

/-- Art. 85a: the arrangements between the parties. -/
structure Presence where
  /-- Para. 1: agreement between the applicant and requested parties. -/
  agreed : Bool
  /-- Para. 2: the agreement provides for interviews and examination of records. -/
  interviewsAgreed : Bool := false
  /-- Para. 2: the legislation of the requested Member State permits them. -/
  requestedLawPermits : Bool := false
  /-- Para. 3: the officials hold written authority stating their identity and capacity. -/
  writtenAuthority : Bool
  deriving DecidableEq, Repr

/-- Art. 85a, applicable from 1 November 2026 (Art. 97, second paragraph, point (1)(k)). -/
def Presence.allows (d : Date) (p : Presence) : PresenceActivity → Bool
  | .interviews =>
    decide (firstStageDate ≤ d) && p.agreed && p.writtenAuthority && p.interviewsAgreed &&
      p.requestedLawPermits
  | _ => decide (firstStageDate ≤ d) && p.agreed && p.writtenAuthority

/-- Art. 85a(2): interviews need both the agreement and the law of the requested Member
    State. -/
theorem interviews_need_law (d : Date) (p : Presence) (h : p.requestedLawPermits = false) :
    p.allows d .interviews = false := by
  simp [Presence.allows, h]

end EuLaw.Social.CrossBorderRecovery
