import EuLawLean.Social.SocialSecurity
import EuLawLean.Institutions.Languages

/-!
# Pension procedure: Title III, Chapter IV of Regulation (EC) No 987/2009

Overlapping periods, child-raising periods, claims, investigation, decisions and provisional
payments for invalidity benefits and old-age and survivors' pensions.

Source: Regulation (EC) No 987/2009 laying down the procedure for implementing Regulation (EC)
No 883/2004 (the implementing Regulation), <https://eur-lex.europa.eu/eli/reg/2009/987/oj>,
Arts. 43 to 53 and Art. 12(3) to (6), to which Art. 43(1) refers, in the consolidated text
`02009R0987-20261101` retrieved from CELLAR on 12 December 2026. Art. 43(3) was inserted by
Regulation (EU) 2026/2359 and applies from 1 November 2026 (Art. 97, second paragraph,
point (1)(f)); the other provisions modelled here are unchanged since 2010 or since Regulation
(EU) No 465/2012. "Basic Regulation" means Regulation (EC) No 883/2004.

This module extends `EuLawLean/Social/SocialSecurity.lean` and reuses its `MemberState`,
`PensionClaim`, `proRata`, `relieved`, `aggregated`, `total` and `dedup`.

## What is modelled

1. Art. 12(3) to (6) and Art. 43(1): which of two coinciding periods is taken into account
   (compulsory before voluntary, a period other than an equivalent period before an equivalent
   one, equivalent periods by the Member State of the last compulsory insurance before, or the
   first after), and the presumption when the time of a period cannot be determined.
2. Art. 43(2) and (3): the pro rata benefit is increased by the amount corresponding to periods
   of voluntary or optional continued insurance left out under Art. 12(3).
3. Art. 44: the Member State that takes a child-raising period into account, with the cases in
   which Art. 21 TFEU requires more (Cases C-522/10 Reichel-Albert, C-576/20
   Pensionsversicherungsanstalt and C-283/21 Deutsche Rentenversicherung Bund).
4. Arts. 45 and 46: where a claim is submitted, to which institution it is forwarded, its date in
   every institution, the date for periods the claimant did not notify, deferment stated in the
   claim, withdrawal under one legislation only.
5. Art. 47: contact institution, institutions concerned, the claims to which Arts. 48 to 52 do
   not apply, the information due when Art. 57 of the basic Regulation is applicable.
6. Art. 48: when the summary of decisions is due, the language that may be requested, the review
   and the start of its time limit.
7. Arts. 50 and 51: provisional payment of the independent benefit, advance on the pro rata
   benefit, settlement against the definitive amount, new calculation.
8. Art. 53(1): national rules on the institution responsible or the scheme applicable use only
   the periods completed under the legislation of the Member State concerned.
9. Art. 49: the institution authorised to decide on the degree of invalidity where a decision
   binds the other institutions (Art. 46(3) of the basic Regulation), and each institution's own
   examination otherwise.
10. Art. 52: the persons concerned by the measures to accelerate the pension calculation, the
    identification elements exchanged and matched or, failing that, directly accessible to the
    person (para. 1(a)), the advance information or, failing that, the means of familiarising
    with the prospective entitlement (para. 1(b)), the institution of the first personal
    identification number (para. 3).
11. Art. 94: transitional rules for pensions: double award around the date of entry into force,
    the higher previous amount kept, reassessment without reduction.

Arithmetic: amounts are natural numbers (for example cents), periods are whole months.

Assumptions (also stated at each definition):
* Art. 12(3) to (5) say nothing of two coinciding compulsory periods or two coinciding voluntary
  periods; `takenIntoAccountBy` returns `none` for them.
* Art. 44: the Court required a Member State to take child-raising periods into account under
  Art. 21 TFEU where Art. 44(2) did not. `childRaisingStateArt21` applies that case law only
  where Art. 44 designates no Member State; whether it also applies next to a competent Member
  State that credits the period is not decided here.
* Art. 45(6): a more favourable provision of the legislation concerned is read as keeping the
  date of the initial claim.
* Art. 48(2): the time limit for a review is that of national law, here a number of days counted
  from the receipt of the summary; how national law computes its own time limit is not modelled.
* Art. 50: where an independent benefit is paid under para. 1 and an advance is also due under
  para. 2, the amount paid before the definitive decision is the higher of the two, not their
  sum.

* Art. 49(1): the list of legislations included in Annex VII to the basic Regulation is an
  input (`inAnnexVII`), and so is eligibility under each legislation.
* Art. 52(1)(b): "sufficiently in advance" has no figure in the text; the lead time is an input.
* Art. 94: "the date of entry into force of the implementing Regulation in the territory of the
  Member State concerned" is an input; `entryIntoForce` gives the date of Art. 97, 1 May 2010.

Not modelled: Art. 45(3) (aggravation of invalidity), Art. 47(2), Art. 52(2) (the elements of
information, procedures and mechanisms that the Administrative Commission determines, and its
follow-up), Art. 53(2) (national rules coordinating special schemes for civil servants with the
general scheme for employed persons, which the two Regulations do not affect: a pure reference
to national law, with no rule of the Regulation to compute), the content of the documents of
Art. 46(1) and of the medical reports of Art. 49(2). Elsewhere: the recovery of overpayments
(Arts. 72 and 73) in `EuLawLean/Social/RecoveryAndOffsetting.lean`, Art. 12(1) and (2) in
`EuLawLean/Social/ImplementingGeneralProvisions.lean` and Art. 13 (conversion of periods) in
`EuLawLean/Social/PeriodConversion.lean`.
-/

namespace EuLaw.Social.PensionProcedure

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Institutions.Languages

/-! ## Coinciding periods (Art. 12(3) to (6), Art. 43(1)) -/

/-- The nature of a period of insurance or residence for Art. 12(3) to (5). -/
inductive PeriodKind where
  /-- Completed in accordance with compulsory insurance (Art. 12(3)). -/
  | compulsory
  /-- Completed on the basis of voluntary insurance or continued optional insurance
      (Art. 12(3)). -/
  | voluntary
  /-- A period treated as equivalent to a period of insurance (Art. 12(4) and (5)). -/
  | equivalent
  deriving DecidableEq, Repr

/-- One of two periods completed at the same time under the legislations of two Member
    States. -/
structure CoincidingPeriod where
  state : MemberState
  kind : PeriodKind
  deriving DecidableEq, Repr

/-- Art. 12(5): the compulsory insurance of the person around a period regarded as equivalent
    under the legislation of two or more Member States. -/
structure CompulsoryAround where
  /-- The Member State to whose legislation the person was last compulsorily subject before the
      period. -/
  lastBefore : Option MemberState
  /-- The Member State to whose legislation the person was compulsorily subject for the first
      time after the period. -/
  firstAfter : Option MemberState
  deriving DecidableEq, Repr

/-- Art. 12(5): the Member State whose institution alone takes the equivalent period into
    account: that of the last compulsory insurance before the period or, failing that, that of
    the first compulsory insurance after it. -/
def equivalentState (ctx : CompulsoryAround) : Option MemberState :=
  match ctx.lastBefore with
  | some s => some s
  | none => ctx.firstAfter

/-- Art. 12(3) to (5), applied to the calculation of Art. 52(1)(b) of the basic Regulation by
    Art. 43(1): the Member State under whose legislation two coinciding periods are taken into
    account. Compulsory insurance before voluntary or continued optional insurance (para. 3); a
    period other than an equivalent period before an equivalent period (para. 4); two equivalent
    periods by the rule of para. 5. `none`: two compulsory or two voluntary periods, for which
    these paragraphs give no rule. -/
def takenIntoAccountBy (a b : CoincidingPeriod) (ctx : CompulsoryAround) : Option MemberState :=
  match a.kind, b.kind with
  | .compulsory, .voluntary => some a.state
  | .voluntary, .compulsory => some b.state
  | .equivalent, .equivalent => equivalentState ctx
  | .equivalent, _ => some b.state
  | _, .equivalent => some a.state
  | _, _ => none

/-- Art. 12(6): where the time in which periods were completed cannot be determined precisely,
    it is presumed that they do not overlap with periods completed under the legislation of
    another Member State. `overlap` is the number of months that would coincide. -/
def overlapCounted (timeDetermined : Bool) (overlap : Nat) : Nat :=
  if timeDetermined then overlap else 0

/-- Art. 12(3) to (5): the result does not depend on the order in which the two periods are
    considered. -/
theorem takenIntoAccountBy_comm (a b : CoincidingPeriod) (ctx : CompulsoryAround) :
    takenIntoAccountBy a b ctx = takenIntoAccountBy b a ctx := by
  cases ha : a.kind <;> cases hb : b.kind <;> simp [takenIntoAccountBy, ha, hb]

/-- Art. 12(3): compulsory insurance prevails over voluntary or continued optional insurance. -/
theorem compulsory_before_voluntary (a b : CoincidingPeriod) (ctx : CompulsoryAround)
    (ha : a.kind = .compulsory) (hb : b.kind = .voluntary) :
    takenIntoAccountBy a b ctx = some a.state := by
  simp [takenIntoAccountBy, ha, hb]

/-- Art. 12(4): an equivalent period never prevails over a period that is not equivalent, be it
    compulsory or voluntary. -/
theorem equivalent_yields (a b : CoincidingPeriod) (ctx : CompulsoryAround)
    (ha : a.kind = .equivalent) (hb : b.kind ≠ .equivalent) :
    takenIntoAccountBy a b ctx = some b.state := by
  cases hk : b.kind <;> simp_all [takenIntoAccountBy]

/-- Art. 12(5): the last compulsory insurance before the period comes first. -/
theorem equivalent_lastBefore (ctx : CompulsoryAround) (s : MemberState)
    (h : ctx.lastBefore = some s) : equivalentState ctx = some s := by
  simp [equivalentState, h]

/-- Art. 12(5), second sentence: failing that, the first compulsory insurance after it. -/
theorem equivalent_firstAfter (ctx : CompulsoryAround) (h : ctx.lastBefore = none) :
    equivalentState ctx = ctx.firstAfter := by
  simp [equivalentState, h]

/-- Art. 12(6): periods whose time cannot be determined are never treated as overlapping. -/
theorem undetermined_no_overlap (n : Nat) : overlapCounted false n = 0 := rfl

/-! ## Voluntary or optional continued insurance (Art. 43(2) and (3)) -/

/-- Art. 43(2): the actual amount of the pro rata benefit, increased by the amount corresponding
    to the periods of voluntary or optional continued insurance that were not taken into account
    under Art. 12(3). That amount is calculated by the institution of the Member State under
    whose legislation those periods were completed, under the legislation it applies
    (`voluntaryAmount`). Under Art. 43(3) and Art. 53(3)(c) of the basic Regulation it is not
    subject to another Member State's rules on withdrawal, reduction or suspension. -/
def proRataWithVoluntary (theoretical own totalPeriods voluntaryAmount : Nat) : Nat :=
  proRata theoretical own totalPeriods + voluntaryAmount

/-- Art. 43(2): periods left out under Art. 12(3) are not lost: the benefit is at least the pro
    rata benefit. -/
theorem proRata_le_withVoluntary (t own tot v : Nat) :
    proRata t own tot ≤ proRataWithVoluntary t own tot v :=
  Nat.le_add_right _ _

/-- Art. 43(2): and at least the amount corresponding to the voluntary periods. -/
theorem voluntary_le_withVoluntary (t own tot v : Nat) :
    v ≤ proRataWithVoluntary t own tot v :=
  Nat.le_add_left _ _

/-- Art. 43(2): without such periods the calculation is that of Art. 52(1)(b) of the basic
    Regulation. -/
theorem withVoluntary_zero (t own tot : Nat) :
    proRataWithVoluntary t own tot 0 = proRata t own tot := rfl

/-! ## Child-raising periods (Art. 44) -/

/-- The situation of a person for a child-raising period within the meaning of Art. 44(1): a
    period credited under the pension legislation of a Member State, or giving a supplement to a
    pension, explicitly for the reason that a person has raised a child. -/
structure ChildRaising where
  /-- The Member State competent under Title II of the basic Regulation during the
      child-raising. -/
  competent : MemberState
  /-- Art. 44(2): the legislation of the competent Member State takes a child-raising period
      into account. -/
  competentCredits : Bool
  /-- Art. 44(2): the Member State whose legislation was applicable to the person on the grounds
      of an activity as an employed or self-employed person at the date when, under that
      legislation, the child-raising period started to be taken into account for the child;
      `none` if the person pursued no such activity at that date. -/
  activityState : Option MemberState
  /-- Art. 44(3): the person is, or becomes, subject to the legislation of another Member State
      due to the pursuit of an employed or self-employed activity. -/
  subjectElsewhereByActivity : Bool := false
  /-- Cases C-576/20 and C-283/21: the Member State in which the person exclusively completed
      periods of insurance both before and after the child-raising periods. -/
  exclusiveBeforeAndAfter : Option MemberState := none
  deriving DecidableEq, Repr

/-- Art. 44(2) and (3): the Member State that takes the child-raising period into account. The
    competent Member State if its legislation does so. Otherwise the Member State of the activity
    pursued when the period started to be taken into account remains responsible, as if the
    child-raising took place in its own territory, unless the person is or becomes subject to the
    legislation of another Member State due to an activity. `none`: Art. 44 designates no
    Member State. -/
def childRaisingState (c : ChildRaising) : Option MemberState :=
  if c.competentCredits then some c.competent
  else if c.subjectElsewhereByActivity then none
  else c.activityState

/-- Art. 44 read with Art. 21 TFEU (Cases C-522/10, C-576/20 and C-283/21): where Art. 44
    designates no Member State, the Member State in which the person exclusively completed
    periods of insurance both before and after the child-raising periods is required to take
    them into account. -/
def childRaisingStateArt21 (c : ChildRaising) : Option MemberState :=
  match childRaisingState c with
  | some s => some s
  | none => c.exclusiveBeforeAndAfter

/-- Art. 44(2): a competent Member State that credits child-raising periods is the one that
    takes them into account. -/
theorem competent_credits (c : ChildRaising) (h : c.competentCredits = true) :
    childRaisingState c = some c.competent := by
  simp [childRaisingState, h]

/-- Art. 44(2): otherwise the Member State of the activity remains responsible. -/
theorem activity_state_remains (c : ChildRaising) (h : c.competentCredits = false)
    (h3 : c.subjectElsewhereByActivity = false) : childRaisingState c = c.activityState := by
  simp [childRaisingState, h, h3]

/-- Art. 44(3): an activity under the legislation of another Member State ends that
    responsibility. -/
theorem later_activity_ends (c : ChildRaising) (h : c.competentCredits = false)
    (h3 : c.subjectElsewhereByActivity = true) : childRaisingState c = none := by
  simp [childRaisingState, h, h3]

/-- Cases C-576/20 and C-283/21: Art. 21 TFEU only adds to Art. 44; it never displaces the
    Member State that Art. 44 designates. -/
theorem art21_extends (c : ChildRaising) (s : MemberState) (h : childRaisingState c = some s) :
    childRaisingStateArt21 c = some s := by
  simp [childRaisingStateArt21, h]

/-- Art. 44(2), Case C-576/20: a person who pursued no activity when the child-raising started,
    in a competent Member State that credits nothing, is left without a Member State by Art. 44
    alone. -/
theorem art44_gap (c : ChildRaising) (h : c.competentCredits = false)
    (ha : c.activityState = none) : childRaisingState c = none := by
  simp [childRaisingState, h, ha]

/-- Case C-576/20: in that gap, the Member State of the insurance before and after takes the
    periods into account. -/
theorem art21_fills_gap (c : ChildRaising) (h : c.competentCredits = false)
    (ha : c.activityState = none) : childRaisingStateArt21 c = c.exclusiveBeforeAndAfter := by
  simp [childRaisingStateArt21, art44_gap c h ha]

/-! ## Submission and date of the claim (Arts. 45 and 46) -/

/-- A claim for benefits other than under a type A legislation (Art. 45(4)). -/
structure Claim where
  residence : MemberState
  /-- The Member States to whose legislation the person has been subject, in chronological
      order; the last one is the last Member State whose legislation was applicable. -/
  subjectTo : List MemberState
  /-- The Member State of the institution to which the claimant submits the claim. -/
  submittedTo : MemberState
  deriving DecidableEq, Repr

/-- Art. 45(4): the last Member State whose legislation was applicable. -/
def lastLegislation (c : Claim) : Option MemberState := c.subjectTo.getLast?

/-- The person was, at some time, subject to the legislation of that Member State. -/
def everSubjectTo (c : Claim) (s : MemberState) : Bool := c.subjectTo.contains s

/-- Art. 45(4), first sentence: the claim is submitted to the institution of the place of
    residence or to the institution of the last Member State whose legislation was applicable. -/
def admissibleInstitution (c : Claim) : Bool :=
  c.submittedTo == c.residence || lastLegislation c == some c.submittedTo

/-- Art. 45(4), second sentence, and Art. 47(1): the contact institution. It is the institution
    to which the claim is submitted, except that the institution of the place of residence
    forwards the claim to the institution of the last Member State whose legislation was
    applicable if the person was never subject to the legislation it applies. `none`: the claim
    was not submitted to an institution of Art. 45(4). -/
def contactInstitution (c : Claim) : Option MemberState :=
  if !admissibleInstitution c then none
  else if everSubjectTo c c.submittedTo then some c.submittedTo
  else lastLegislation c

/-- Art. 46(1): the claim follows the provisions, and is accompanied by the supporting documents,
    of the legislation applied by the institution to which it is submitted. -/
def formalitiesOf (c : Claim) : MemberState := c.submittedTo

/-- Art. 45(5) and (6): the date of submission of the claim for one institution. It is the date
    of the claim in every institution (para. 5). By derogation, if the claimant did not notify,
    despite having been asked, employment or residence in the Member State of that institution,
    it is the date on which the claimant completes the claim or submits a new claim for the
    missing periods (`completedOn`), subject to more favourable provisions of that legislation
    (para. 6). -/
def submissionDate (claimDate : Date) (completedOn : Option Date) (moreFavourable : Bool) :
    Date :=
  match completedOn with
  | none => claimDate
  | some d => if moreFavourable then claimDate else d

/-- Art. 45(1): a claim under a type A legislation (Art. 44(2) of the basic Regulation) goes to
    the institution of the Member State whose legislation was applicable when the incapacity for
    work followed by invalidity occurred, directly or through the institution of the place of
    residence, which forwards it. `none`: submitted to another institution. -/
def typeAInstitution (applicableAtIncapacity residence submittedTo : MemberState) :
    Option MemberState :=
  if submittedTo == applicableAtIncapacity || submittedTo == residence
  then some applicableAtIncapacity else none

/-- Art. 45(2): if sickness benefits in cash have been awarded, the expiry date of the period for
    awarding them is, where appropriate, considered as the date of submission of the pension
    claim. -/
def typeASubmissionDate (claimDate : Date) (sicknessBenefitExpiry : Option Date) : Date :=
  sicknessBenefitExpiry.getD claimDate

/-- Art. 46(2): deferment of the award of old-age benefits (Art. 50(1) of the basic Regulation)
    has effect under a legislation only if the claimant states it in the claim and specifies that
    legislation. -/
def defermentRequested (statedInClaim : List MemberState) (s : MemberState) : Bool :=
  statedInClaim.contains s

/-- Art. 46(3): the claims that remain after the claimant withdraws the claim for benefits under
    the legislation of one Member State. -/
def afterWithdrawal (claims : List MemberState) (withdrawn : MemberState) : List MemberState :=
  claims.filter (· != withdrawn)

/-- Art. 45(5): with full disclosure, the date of the claim is the same in all institutions. -/
theorem same_date_everywhere (d : Date) (b : Bool) : submissionDate d none b = d := rfl

/-- Art. 45(6): a more favourable national provision keeps the date of the initial claim. -/
theorem more_favourable_keeps_date (d : Date) (e : Option Date) :
    submissionDate d e true = d := by
  cases e <;> rfl

/-- Art. 45(4): a claim submitted to the institution of the last Member State whose legislation
    was applicable stays with it. -/
theorem contact_last (c : Claim) (h : lastLegislation c = some c.submittedTo) :
    contactInstitution c = some c.submittedTo := by
  have hmem : c.submittedTo ∈ c.subjectTo := List.mem_of_getLast? h
  simp [contactInstitution, admissibleInstitution, everSubjectTo, h, hmem]

/-- Art. 47(1), second sentence: the contact institution is never that of a Member State to
    whose legislation the person was not subject at any time. -/
theorem contact_was_subject (c : Claim) (s : MemberState) (h : contactInstitution c = some s) :
    everSubjectTo c s = true := by
  unfold contactInstitution at h
  split at h
  · simp at h
  · split at h
    · rename_i hs
      simp at h
      rw [← h]
      exact hs
    · have hmem : s ∈ c.subjectTo := List.mem_of_getLast? h
      simp [everSubjectTo, hmem]

/-- Art. 46(3): the withdrawal of a claim under one legislation is not a withdrawal of the claims
    under the legislation of the other Member States. -/
theorem withdrawal_keeps_others (claims : List MemberState) (w t : MemberState)
    (h : t ∈ claims) (hne : t ≠ w) : t ∈ afterWithdrawal claims w := by
  simp [afterWithdrawal, h, hne]

/-- Art. 46(3): the withdrawn claim is no longer pending. -/
theorem withdrawal_removes (claims : List MemberState) (w : MemberState) :
    w ∉ afterWithdrawal claims w := by
  simp [afterWithdrawal]

/-! ## Investigation of the claim (Art. 47) -/

/-- Art. 47(4) and (5): the institutions concerned, those of every Member State to whose
    legislation the person has been subject. -/
def institutionsConcerned (c : Claim) : List MemberState := dedup c.subjectTo

/-- Art. 47(4): the institutions to which the contact institution sends, without delay, the claim
    and the documents it has, so that all can start the investigation concurrently. -/
def claimSentTo (c : Claim) : List MemberState :=
  match contactInstitution c with
  | some k => (institutionsConcerned c).filter (· != k)
  | none => []

/-- Art. 47(3): Arts. 48 to 52 of the implementing Regulation do not apply to the investigation
    of claims under a type A legislation (Art. 44 of the basic Regulation). -/
def investigationRulesApply (typeA : Bool) : Bool := !typeA

/-- Art. 47(7): an institution that establishes that Art. 57(2) or (3) of the basic Regulation
    is applicable (periods of less than one year) informs the contact institution and the other
    institutions concerned. -/
def shortPeriodsToReport (cs : List PensionClaim) : Bool := cs.any relieved

/-- Art. 47(4): the contact institution does not send the claim to itself. -/
theorem contact_not_addressee (c : Claim) (k : MemberState)
    (h : contactInstitution c = some k) : k ∉ claimSentTo c := by
  simp [claimSentTo, h]

/-! ## Decisions, summary and review (Art. 48) -/

/-- The decision of one institution on the claim. -/
structure Decision where
  state : MemberState
  /-- Art. 48(1): the decision specifies the remedies and the periods allowed for appeals. -/
  specifiesRemedies : Bool
  /-- Art. 48(1): the contact institution has been notified of the decision. -/
  notifiedToContact : Bool
  deriving DecidableEq, Repr

/-- Art. 48(1), second sentence. -/
def decisionInOrder (d : Decision) : Bool := d.specifiesRemedies

/-- Art. 48(1): the contact institution sends the claimant and the other institutions concerned a
    summary of the decisions once it has been notified of all the decisions taken by each
    institution. -/
def summaryDue (concerned : List MemberState) (ds : List Decision) : Bool :=
  concerned.all fun s => ds.any fun d => d.state == s && d.notifiedToContact

/-- Art. 48(1), last sentence: the summary is sent in the language of the institution or, at the
    request of the claimant, in any language of his or her choice recognised as an official
    language of the institutions (Regulation No 1, `Languages.officialOn`). -/
def languageMayBeRequested (l : Lang) (d : Date) : Bool := decide (officialOn l d)

/-- Art. 48(2): the claimant has the right to a review of the decisions within the time limits
    laid down in the respective national legislation, which commence on the date of receipt of
    the summary. `limitDays` is the national time limit, counted here in days from that date. -/
def reviewInTime (summaryReceived request : Date) (limitDays : Nat) : Bool :=
  decide (summaryReceived ≤ request) && decide (request ≤ summaryReceived.addDays limitDays)

/-- Art. 48(1): no summary while one institution concerned has not notified its decision. -/
theorem no_summary_without_all (concerned : List MemberState) (ds : List Decision)
    (s : MemberState) (hs : s ∈ concerned)
    (h : ∀ d ∈ ds, d.state = s → d.notifiedToContact = false) :
    summaryDue concerned ds = false := by
  rw [Bool.eq_false_iff]
  intro hall
  have hs' := (List.all_eq_true.mp hall) s hs
  obtain ⟨d, hd, hcond⟩ := List.any_eq_true.mp hs'
  simp at hcond
  have := h d hd hcond.1
  simp [this] at hcond

/-- Art. 48(2): the time limit cannot expire before the summary is received: a request made on
    the day of receipt is always in time. -/
theorem review_on_receipt (r : Date) (n : Nat) : reviewInTime r r n = true := by
  have h : (r.addDays n).toDays = r.toDays + n := (Date.ofDays_spec (r.toDays + n)).2
  have h1 : r ≤ r := Nat.le_refl r.toDays
  have h2 : r ≤ r.addDays n := by
    show r.toDays ≤ (r.addDays n).toDays
    rw [h]
    exact Nat.le_add_right _ _
  simp [reviewInTime, h1, h2]

/-! ## Provisional instalments, advances and new calculation (Arts. 50 and 51) -/

/-- The nature of a payment made under Art. 50(1). -/
inductive PaymentStatus where
  | definitive
  /-- Art. 50(1), second sentence: the amount might be affected by the result of the claim
      investigation procedure. -/
  | provisional
  deriving DecidableEq, Repr

/-- Art. 50(1): an institution that establishes, while investigating a claim, that the claimant
    is entitled to an independent benefit (Art. 52(1)(a) of the basic Regulation) pays it without
    delay; the payment is provisional if its amount might be affected by the result of the
    investigation. -/
def independentPayment (independent : Option Nat) (mightBeAffected : Bool) :
    Option (Nat × PaymentStatus) :=
  independent.map fun a => (a, if mightBeAffected then .provisional else .definitive)

/-- Art. 50(2): whenever it is evident that the claimant is entitled to a payment under
    Art. 52(1)(b) of the basic Regulation, the institution makes an advance payment as close as
    possible to the amount that will probably be paid (`probableProRata`). -/
def advancePayment (probableProRata : Option Nat) : Nat := probableProRata.getD 0

/-- Art. 50(1) and (2): the amount paid by an institution before its definitive decision, the
    higher of the independent benefit and the advance (assumption: they are not added up). -/
def interimAmount (independent probableProRata : Option Nat) : Nat :=
  max (independent.getD 0) (advancePayment probableProRata)

/-- Art. 50(3): the institution informs the claimant without delay of the provisional nature of
    the measure and of any rights of appeal, for a provisional benefit or an advance. -/
def provisionalNoticeDue (independent : Option Nat) (mightBeAffected : Bool)
    (probableProRata : Option Nat) : Bool :=
  (independent.isSome && mightBeAffected) || probableProRata.isSome

/-- The arrears due once the definitive amount is known. -/
def arrears (definitive interim : Nat) : Nat := definitive - interim

/-- The amount paid in excess of the definitive amount (its recovery, Arts. 72 and 73, is not
    modelled). -/
def overpaid (definitive interim : Nat) : Nat := interim - definitive

/-- The grounds for a new calculation listed in Art. 51(1), all in the basic Regulation. -/
inductive NewCalculation where
  /-- Art. 48(3): invalidity benefits provided in accordance with Chapter 5 by the other Member
      States once those of a type A legislation are converted into old-age benefits. -/
  | art48_3
  /-- Art. 48(4): invalidity benefits provided under Art. 44 recalculated under Chapter 5. -/
  | art48_4
  /-- Art. 50(4): the conditions of another legislation are satisfied, or a deferred benefit is
      requested. -/
  | art50_4
  /-- Art. 59(1): altered method or rules of calculation, or change in the personal
      situation. -/
  | art59_1
  deriving DecidableEq, Repr

/-- Art. 51(1): during a new calculation Art. 50 applies mutatis mutandis: the amount paid in the
    meantime is that of `interimAmount`. -/
def interimDuringNewCalculation (_g : NewCalculation) (independent probableProRata : Option Nat) :
    Nat :=
  interimAmount independent probableProRata

/-- A decision on a benefit already awarded. -/
inductive LaterDecision where
  | newCalculation (g : NewCalculation)
  | withdrawal
  | suspension
  /-- Art. 59(2) of the basic Regulation: a percentage or fixed amount applied directly, without
      a recalculation. -/
  | revaluation
  deriving DecidableEq, Repr

/-- Art. 51(2): where there is a new calculation, withdrawal or suspension, the institution that
    took the decision informs the person concerned without delay and each of the institutions in
    respect of which the person has an entitlement. -/
def informationDue : LaterDecision → Bool
  | .revaluation => false
  | _ => true

/-- Art. 51(2): the institutions to inform. -/
def institutionsToInform (deciding : MemberState) (entitledIn : List MemberState)
    (d : LaterDecision) : List MemberState :=
  if informationDue d then entitledIn.filter (· != deciding) else []

/-- Art. 50: the interim payment and the settlement always add up to the definitive amount. -/
theorem settlement_balances (definitive interim : Nat) :
    interim + arrears definitive interim = definitive + overpaid definitive interim := by
  unfold arrears overpaid
  omega

/-- Art. 50: a settlement is either arrears or an overpayment, never both. -/
theorem arrears_or_overpaid (definitive interim : Nat) :
    arrears definitive interim = 0 ∨ overpaid definitive interim = 0 := by
  unfold arrears overpaid
  omega

/-- Art. 50(1), with Art. 52(3) of the basic Regulation: paying the independent benefit without
    delay never creates an overpayment when its amount is confirmed, since the definitive amount
    is the higher of the independent and the pro rata benefit. -/
theorem independent_never_overpaid (a p : Nat) : overpaid (max a p) a = 0 := by
  unfold overpaid
  have := Nat.le_max_left a p
  omega

/-- Art. 50(2): an advance equal to the pro rata benefit finally due leaves no overpayment
    either. -/
theorem exact_advance_never_overpaid (a p : Nat) :
    overpaid (max a p) (interimAmount (some a) (some p)) = 0 := by
  simp [overpaid, interimAmount, advancePayment]

/-- Art. 50(1): an independent benefit that is established is always paid. -/
theorem independent_is_paid (a : Nat) (p : Option Nat) :
    a ≤ interimAmount (some a) p := by
  simp only [interimAmount, Option.getD_some]
  exact Nat.le_max_left _ _

/-- Art. 51(1): every ground for a new calculation is handled like the initial investigation. -/
theorem newCalculation_as_art50 (g : NewCalculation) (i p : Option Nat) :
    interimDuringNewCalculation g i p = interimAmount i p := rfl

/-- Art. 51(2): the deciding institution is not among those it informs. -/
theorem deciding_not_informed (s : MemberState) (l : List MemberState) (d : LaterDecision) :
    s ∉ institutionsToInform s l d := by
  unfold institutionsToInform
  split <;> simp

/-! ## Coordination measures in Member States (Art. 53(1)) -/

/-- Art. 53(1): where national legislation includes rules for determining the institution
    responsible or the scheme applicable, or for designating periods of insurance to a specific
    scheme, those rules are applied taking into account only the periods of insurance completed
    under the legislation of the Member State concerned. -/
def periodsForNationalRules (s : MemberState) (cs : List PensionClaim) : Nat :=
  total ((cs.filter fun c => c.state == s).map (·.periods))

/-- Art. 53(1): national rules never see more than the periods aggregated under Art. 6 of the
    basic Regulation. -/
theorem periodsForNationalRules_le (s : MemberState) (cs : List PensionClaim) :
    periodsForNationalRules s cs ≤ aggregated cs := by
  unfold periodsForNationalRules aggregated
  induction cs with
  | nil => simp [total]
  | cons c cs ih =>
    simp only [List.filter_cons, List.map_cons, total]
    split
    · simp only [List.map_cons, total]
      omega
    · omega

/-! ## Degree of invalidity (Art. 49) -/

/-- Art. 49(1), first subparagraph: where Art. 46(3) of the basic Regulation is applicable, the
    institution authorised in the first place to decide on the degree of invalidity: the contact
    institution if the legislation it applies is included in Annex VII to the basic Regulation
    or, failing that, the institution whose legislation is included in that Annex and to whose
    legislation the claimant was last subject. `subjectTo` is in chronological order. -/
def firstAuthorised (inAnnexVII : MemberState → Bool) (contact : MemberState)
    (subjectTo : List MemberState) : Option MemberState :=
  if inAnnexVII contact then some contact else (subjectTo.filter inAnnexVII).getLast?

/-- Art. 49(1): the institutions to which the matter goes in turn: the institution authorised in
    the first place; if the eligibility criteria other than the degree of invalidity are not met
    there, the institution of the last Member State to whose legislation the claimant was subject
    (second subparagraph); if necessary, that of the Member State to whose legislation the
    claimant was first subject (third subparagraph). -/
def referralOrder (inAnnexVII : MemberState → Bool) (contact : MemberState)
    (subjectTo : List MemberState) : List MemberState :=
  match firstAuthorised inAnnexVII contact subjectTo with
  | none => []
  | some s => s :: (subjectTo.getLast?.toList ++ subjectTo.head?.toList)

/-- Art. 49(1): the only institution authorised to take the decision concerning the degree of
    invalidity: the first one in the order of referral under whose legislation the conditions
    for eligibility are met (`eligible`, taking Arts. 6 and 51 of the basic Regulation into
    account). Its decision is notified without delay to the other institutions concerned. -/
def decidingInstitution (inAnnexVII eligible : MemberState → Bool) (contact : MemberState)
    (subjectTo : List MemberState) : Option MemberState :=
  (referralOrder inAnnexVII contact subjectTo).find? eligible

/-- Art. 49(2): where Art. 46(3) of the basic Regulation is not applicable, each institution may
    have the claimant examined by a medical doctor or other expert of its choice; it takes into
    consideration the documents, medical reports and administrative information collected by the
    institution of any other Member State as if they had been drawn up in its own. -/
def ownExaminationAllowed (art46_3Applicable : Bool) : Bool := !art46_3Applicable

/-- Art. 49(1): the contact institution decides when its legislation is in Annex VII and the
    claimant is eligible under it. -/
theorem contact_decides (inAnnexVII eligible : MemberState → Bool) (contact : MemberState)
    (l : List MemberState) (ha : inAnnexVII contact = true) (he : eligible contact = true) :
    decidingInstitution inAnnexVII eligible contact l = some contact := by
  simp [decidingInstitution, referralOrder, firstAuthorised, ha, he]

/-- Art. 49(1): the decision is never taken by an institution under whose legislation the
    conditions for eligibility are not met. -/
theorem deciding_is_eligible (inAnnexVII eligible : MemberState → Bool) (contact s : MemberState)
    (l : List MemberState) (h : decidingInstitution inAnnexVII eligible contact l = some s) :
    eligible s = true :=
  List.find?_some h

/-- Art. 49(1): without any legislation of Annex VII in the career, no institution is authorised
    to take a binding decision. -/
theorem no_annexVII_no_decision (eligible : MemberState → Bool) (contact : MemberState)
    (l : List MemberState) :
    decidingInstitution (fun _ => false) eligible contact l = none := by
  have hl : l.filter (fun _ : MemberState => false) = [] :=
    List.filter_eq_nil_iff.mpr (by simp)
  have hf : firstAuthorised (fun _ => false) contact l = none := by
    simp only [firstAuthorised, hl]
    rfl
  simp [decidingInstitution, referralOrder, hf]

/-! ## Measures to accelerate the pension calculation (Art. 52) -/

/-- Art. 52(1): the measures concern persons who change from one applicable national legislation
    to another. -/
def changedLegislation (subjectTo : List MemberState) : Bool :=
  decide (2 ≤ (dedup subjectTo).length)

/-- Art. 52(3): the institution in the first Member State where the person is allocated a
    personal identification number for social security administration should be provided with
    the information; here the first Member State of the career. -/
def firstIdentification (subjectTo : List MemberState) : Option MemberState := subjectTo.head?

/-- Art. 52(1)(b): the information on pension entitlements is exchanged, or made available to the
    person and to the institutions of other Member States, sufficiently in advance of the minimum
    age for commencing pension rights or before an age determined by national legislation.
    `leadMonths` stands for "sufficiently in advance"; ages are in months. -/
def advanceInformationDue (ageMonths minimumAgeMonths leadMonths : Nat) : Bool :=
  decide (minimumAgeMonths ≤ ageMonths + leadMonths)

/-- Art. 52(1)(a): the institutions to whose legislation a person who changed legislation has
    been subject exchange with, or make available to, the institutions of the other Member States
    the elements for identifying the person, and together ensure that those elements are retained
    and correspond (`exchangedAndMatched`), or, failing that, provide the person with the means to
    access the identification elements directly (`directAccess`). -/
def identificationMet (subjectTo : List MemberState) (exchangedAndMatched directAccess : Bool) :
    Bool :=
  !changedLegislation subjectTo || exchangedAndMatched || directAccess

/-- Art. 52(1)(b): once the information is due, the institutions exchange it with, or make it
    available to, the person and the institutions of the other Member States
    (`informationExchanged`), or, failing that, inform the person of, or provide the person with,
    the means of familiarising with the prospective benefit entitlement (`meansGiven`). -/
def advanceInformationMet (subjectTo : List MemberState)
    (due informationExchanged meansGiven : Bool) : Bool :=
  !changedLegislation subjectTo || !due || informationExchanged || meansGiven

/-- Art. 52(1)(a): for a person who changed legislation, neither a matched exchange nor a direct
    access means the duty is not met. -/
theorem identification_unmet (l : List MemberState) (h : changedLegislation l = true) :
    identificationMet l false false = false := by
  simp [identificationMet, h]

/-- Art. 52(1): a career under a single legislation is outside these measures. -/
theorem single_legislation_outside (s : MemberState) : changedLegislation [s] = false := by
  simp [changedLegislation, dedup]

/-- Art. 52(1)(b): once due, the advance information stays due as the person grows older. -/
theorem advanceInformation_mono (a b m l : Nat) (h : a ≤ b)
    (hd : advanceInformationDue a m l = true) : advanceInformationDue b m l = true := by
  simp only [advanceInformationDue, decide_eq_true_eq] at hd ⊢
  omega

/-! ## Transitional provisions relating to pensions (Art. 94) -/

/-- Art. 97, first paragraph: the implementing Regulation entered into force on 1 May 2010. The
    date "in the territory of the Member State concerned" may be later (States to which the
    Regulation was extended afterwards); the definitions below take it as an argument. -/
def entryIntoForce : Date := ⟨2010, 5, 1⟩

/-- Art. 94(1): the claim gives rise to a double award where the contingency arose before the
    date of entry into force, the claim for pension has not been awarded before that date, and
    benefits must be granted for a period prior to that date. -/
def doubleAward (inForce contingency : Date) (awardedBefore benefitsDueBefore : Bool) : Bool :=
  decide (contingency < inForce) && !awardedBefore && benefitsDueBefore

/-- Art. 94(1): the amount due for a given month under a double award. Before the date of entry
    into force: in accordance with Regulation (EEC) No 1408/71 or with the agreements in force
    between the Member States concerned (`previousRules`). From that date: in accordance with the
    basic Regulation (`basicRegulation`), the person continuing to be entitled to the amount of
    the previous rules if it is greater. -/
def transitionalAmount (inForce month : Date) (previousRules basicRegulation : Nat) : Nat :=
  if month < inForce then previousRules else max previousRules basicRegulation

/-- Art. 94(2): a claim for invalidity, old-age or survivors' benefits submitted from the date of
    entry into force automatically necessitates the reassessment, in accordance with the basic
    Regulation, of the benefits awarded for the same contingency before that date. -/
def reassessmentDue (inForce claimDate : Date) (awardedBeforeForSameContingency : Bool) : Bool :=
  decide (inForce ≤ claimDate) && awardedBeforeForSameContingency

/-- Art. 94(2): the reassessment may not give rise to any reduction in the amount of the benefit
    awarded. -/
def reassessed (awarded underBasicRegulation : Nat) : Nat := max awarded underBasicRegulation

/-- Art. 94(1): the change of Regulation never lowers the pension: for every month the amount is
    at least that of the previous rules. -/
theorem transitional_no_loss (inForce month : Date) (o n : Nat) :
    o ≤ transitionalAmount inForce month o n := by
  unfold transitionalAmount
  split
  · exact Nat.le_refl _
  · exact Nat.le_max_left _ _

/-- Art. 94(1)(b): from the date of entry into force the person has at least the amount of the
    basic Regulation. -/
theorem transitional_new_rules (inForce month : Date) (o n : Nat) (h : ¬ month < inForce) :
    n ≤ transitionalAmount inForce month o n := by
  simp only [transitionalAmount, h, ↓reduceIte]
  exact Nat.le_max_right _ _

/-- Art. 94(1): a claim already awarded before the date does not give rise to a double award. -/
theorem no_double_award_if_awarded (inForce c : Date) (b : Bool) :
    doubleAward inForce c true b = false := by
  simp [doubleAward]

/-- Art. 94(2): no reduction on reassessment. -/
theorem reassessed_no_reduction (a n : Nat) : a ≤ reassessed a n := Nat.le_max_left _ _

end EuLaw.Social.PensionProcedure
