import EuLawLean.Social.OldFamilyBenefits
import EuLawLean.Social.OldApplicableLegislation
import EuLawLean.Social.OldUnemploymentBenefits
import EuLawLean.Social.ApplicableLegislationProcedure

/-!
# General provisions and applicable legislation under Regulation (EEC) No 574/72

DOCSTRING-PLACEHOLDER
-/

namespace EuLaw.Social.OldImplementingProvisions

open EuLaw.Time EuLaw.Social.SocialSecurity

/-! ## Title I: documents, information and communications (Arts. 2 and 3) -/

/-- The bodies to which Arts. 2 and 3 give a task or a power. -/
inductive Body where
  | administrativeCommission
  | advisoryCommittee
  | competentAuthorities
  | institution
  deriving DecidableEq, Repr

/-- The tasks of Art. 2. -/
inductive Task2 where
  /-- Art. 2(1), first subparagraph: drawing up the models of the documents. -/
  | models
  /-- Art. 2(2): assembling information on the provisions within the scope ("may"). -/
  | information
  /-- Art. 2(3): preparing guides on the rights and formalities of the persons concerned. -/
  | guides
  deriving DecidableEq, Repr

/-- Art. 2: every task of the article falls to the Administrative Commission. -/
def responsible2 : Task2 → Body := fun _ => .administrativeCommission

/-- Art. 2(2): the only optional task. -/
def mandatory2 : Task2 → Bool
  | .information => false
  | _ => true

/-- Art. 2(3), second subparagraph: the Advisory Committee is consulted before the guides are
    drawn up. -/
def guidesMayBeDrawnUp (advisoryCommitteeConsulted : Bool) : Bool := advisoryCommitteeConsulted

/-- How documents travel between institutions (Art. 2(1), second subparagraph). -/
inductive Channel where
  | paperOrOther
  /-- Telematic services, as standardised electronic messages under Title VIa. -/
  | telematic
  deriving DecidableEq, Repr

/-- Art. 2(1), second subparagraph: documents may be transferred on paper or in another form; by
    telematic services only under an agreement between the competent authorities (or their
    designated bodies) of the sending and of the receiving Member State. -/
def channelAllowed (c : Channel) (agreementSenderReceiver : Bool) : Bool :=
  match c with
  | .paperOrOther => true
  | .telematic => agreementSenderReceiver

/-- Art. 2(1): telematic exchange is never available without the agreement of both sides. -/
theorem telematic_needs_agreement : channelAllowed .telematic false = false := rfl

/-- How a request reaches the institution of another Member State (Art. 3(2)). -/
inductive Route where
  | direct
  | liaisonBodies
  deriving DecidableEq, Repr

/-- Art. 3(2): any institution of a Member State, and any person residing or staying in a Member
    State, may apply to the institution of another Member State directly or through the liaison
    bodies; liaison bodies exist only where the competent authorities designated them
    (Art. 3(1), "may designate"). -/
def routeAllowed (r : Route) (liaisonDesignated : Bool) : Bool :=
  match r with
  | .direct => true
  | .liaisonBodies => liaisonDesignated

/-- Art. 3(2): a direct application is always open. -/
theorem direct_always (l : Bool) : routeAllowed .direct l = true := rfl

/-- Art. 3(3): decisions and other documents of an institution intended for a person residing or
    staying in another Member State may be communicated to that person directly by registered
    letter with acknowledgement of receipt. Whether another form of service is valid is left to
    the legislation of the institution. -/
def directServiceAllowed (recipientState institutionState : MemberState)
    (registeredWithAcknowledgement : Bool) : Bool :=
  recipientState != institutionState && registeredWithAcknowledgement

/-! ## Arrangements implementing conventions (Art. 5) -/

/-- The conventions referred to in Art. 5. -/
inductive Convention where
  /-- Conventions replaced by Regulation 1408/71 under its Art. 6. -/
  | replaced
  /-- Provisions of conventions kept by Art. 7(2)(c) of Regulation 1408/71 (Annex III). -/
  | kept
  deriving DecidableEq, Repr

/-- Art. 5: the provisions of the arrangements for implementing a convention are replaced by the
    implementing Regulation: always for the conventions of Art. 6 of Regulation 1408/71; for the
    provisions of conventions kept by Art. 7(2)(c), unless they are listed in Annex 5. -/
def arrangementReplaced (c : Convention) (inAnnex5 : Bool) : Bool :=
  match c with
  | .replaced => true
  | .kept => !inAnnex5

/-- Art. 5 against Art. 8(1) of Regulation 987/2009: the same rule. An arrangement survives only
    for a convention that the basic Regulation keeps (Annex III to 1408/71, Annex II to 883/2004)
    and only if the implementing Regulation lists it (Annex 5 to 574/72, Annex 1 to 987/2009). -/
theorem art5_eq_art8_1 (c : Convention) (listed : Bool) :
    !arrangementReplaced c listed =
      ImplementingGeneralProvisions.arrangementContinues (c == .kept) listed := by
  cases c <;> cases listed <;> rfl

/-! ## Voluntary or optional continued insurance (Art. 6) -/

/-- Art. 6(1): a person who satisfies, by virtue of Arts. 9 and 15(3) of Regulation 1408/71, the
    conditions for admission to voluntary or optional continued insurance for pensions in several
    schemes of the same Member State. Schemes are numbered within that Member State. -/
structure VoluntaryChoice where
  /-- The schemes whose conditions of admission are satisfied. -/
  eligible : List Nat
  /-- The scheme under which the person was compulsorily insured by virtue of the last
      employment or self-employment, if it is one of them. -/
  compulsoryByLastActivity : Option Nat := none
  /-- The scheme that the legislation of the Member State specifies, if any. -/
  specifiedByLegislation : Option Nat := none
  /-- The scheme the person chooses. -/
  choice : Option Nat := none
  deriving DecidableEq, Repr

/-- Art. 6(1): the scheme joined: where the person was not compulsorily insured under one of the
    schemes by virtue of the last activity, the scheme specified by the legislation or, failing
    that, the scheme of the person's choice. `none` when Art. 6(1) does not apply (fewer than two
    schemes, or compulsory insurance under one of them by the last activity: the national
    legislation then decides, assumption) or when no eligible scheme is chosen. -/
def art6Scheme (v : VoluntaryChoice) : Option Nat :=
  if v.eligible.length < 2 || v.compulsoryByLastActivity.isSome then none
  else
    match v.specifiedByLegislation with
    | some s => some s
    | none => v.choice.filter (v.eligible.contains ·)

/-- Art. 14(2), second sentence, of Regulation 883/2004: where there is a choice between several
    voluntary or optional continued insurance schemes, the person joins the scheme of his or her
    choice. -/
def art14_2Scheme (v : VoluntaryChoice) : Option Nat := v.choice.filter (v.eligible.contains ·)

/-- Art. 6(1) against Art. 14(2) of Regulation 883/2004: the scheme specified by the national
    legislation prevails over the person's choice under 574/72, not under 883/2004. -/
theorem legislation_prevails_over_choice :
    art6Scheme ⟨[1, 2], none, some 1, some 2⟩ = some 1 ∧
      art14_2Scheme ⟨[1, 2], none, some 1, some 2⟩ = some 2 := by
  decide

/-- Art. 6(1): without a scheme specified by the legislation, the two Regulations agree. -/
theorem choice_agrees (v : VoluntaryChoice) (h2 : 2 ≤ v.eligible.length)
    (hc : v.compulsoryByLastActivity = none) (hs : v.specifiedByLegislation = none) :
    art6Scheme v = art14_2Scheme v := by
  have : ¬ v.eligible.length < 2 := by omega
  simp [art6Scheme, art14_2Scheme, this, hc, hs]

/-- Art. 6(2): Art. 9(2) of Regulation 1408/71 (periods completed in other Member States counted
    for admission to voluntary insurance) can be invoked only on submission of a certified
    statement of those periods, issued on request by the institutions of the other Member States.
    The foreign periods taken into account, in months. -/
def foreignPeriods6 (statementSubmitted : Bool) (foreign : Nat) : Nat :=
  if statementSubmitted then foreign else 0

/-! ## Rules against overlapping (Art. 7) -/

/-- Art. 7(1): where benefits due under the legislation of two or more Member States are subject
    to mutual reduction, suspension or withdrawal, the amount that would not be paid under strict
    application of the national provisions is divided by the number `n` of benefits subject to
    reduction, suspension or withdrawal. The reading and the rounding (down) are those of
    `ImplementingGeneralProvisions.art10Reduction`: each benefit's own reduction under strict
    application is divided. -/
def art7Reduction (n strict : Nat) : Nat := strict / n

/-- Art. 7(1) and Art. 10 of Regulation 987/2009 have the same wording: the same function. -/
theorem art7_eq_art10 : art7Reduction = ImplementingGeneralProvisions.art10Reduction := rfl

/-- Art. 7(1): no benefit is reduced more than under strict application of national law. -/
theorem art7_le_strict (n strict : Nat) : art7Reduction n strict ≤ strict :=
  Nat.div_le_self _ _

/-- Art. 7(1) against Art. 46c(1) and (3)(a) of Regulation 1408/71 for an independent pension
    reduced because of a benefit of a different kind: Art. 46c divides the amount not paid by the
    divisor of Art. 46c(3)(a) in the same way (`OldPensionCoordination.reduction1408`), so the
    general rule and the pension rule coincide. -/
theorem art7_eq_art46c (r : PensionCoordination.DivisorReading) (rule : Nat → Nat)
    (bs : List PensionCoordination.SubjectBenefit) (b : PensionCoordination.SubjectBenefit)
    (x : Nat) (hc : b.calculation = .independent) (hp : b.proportional = false) :
    OldPensionCoordination.reduction1408 r rule bs b x =
      art7Reduction (PensionCoordination.divisor r bs) (rule x) := by
  simp [OldPensionCoordination.reduction1408, art7Reduction, hc, hp]

/-- Art. 7(2): for Arts. 12(2) to (4) and 46a to 46c of Regulation 1408/71 the competent
    institutions provide each other, at their request, with all appropriate information. -/
def informationDue (requested : Bool) : Bool := requested

/-! ## Overlapping of sickness, maternity and death grants (Arts. 8 to 9a) -/

/-- Art. 8(1): the Member State designated where maternity benefits can be claimed under the
    legislations of the Member States `entitledUnder`: the State of confinement if it is one of
    them; otherwise (confinement in another State, or outside the Member States: `none`) the
    State to whose legislation the employed or self-employed person was last subject. -/
def maternityDesignated (entitledUnder : List MemberState) (confinement : Option MemberState)
    (lastSubject : MemberState) : MemberState :=
  match confinement with
  | some c => if c ∈ entitledUnder then c else lastSubject
  | none => lastSubject

/-- Art. 8(1): the Member State under whose legislation maternity benefits are granted
    exclusively. `entitledUnder` lists the States whose legislation, including the provisions of
    the Community Regulations, can in fact satisfy the claim for the period (Case 143/79 Walsh,
    points 2 and 4). `none` when Art. 8(1) does not apply: fewer than two legislations, or
    (assumption, after Walsh, point 4: Art. 8 applies only for the period for which benefits can
    be claimed under the legislation it specifies) the State designated is not one under whose
    legislation the claim can be satisfied. -/
def maternityState (entitledUnder : List MemberState) (confinement : Option MemberState)
    (lastSubject : MemberState) : Option MemberState :=
  if (dedup entitledUnder).length < 2 then none
  else if maternityDesignated entitledUnder confinement lastSubject ∈ entitledUnder then
    some (maternityDesignated entitledUnder confinement lastSubject)
  else none

/-- Art. 8(1): confinement in one of the Member States concerned designates that State, whatever
    the legislation last applicable. -/
theorem maternity_confinement (l : List MemberState) (c last : MemberState)
    (h2 : 2 ≤ (dedup l).length) (hc : c ∈ l) : maternityState l (some c) last = some c := by
  have : ¬ (dedup l).length < 2 := by omega
  simp [maternityState, maternityDesignated, this, hc]

/-- Art. 8(1): the benefits are granted under a single legislation, one of those concerned. -/
theorem maternity_single (l : List MemberState) (c : Option MemberState) (last s : MemberState)
    (h : maternityState l c last = some s) : s ∈ l := by
  unfold maternityState at h
  by_cases h1 : (dedup l).length < 2
  · simp [h1] at h
  · by_cases h2 : maternityDesignated l c last ∈ l
    · simp only [h1, h2, ↓reduceIte, Option.some.injEq] at h
      rw [← h]; exact h2
    · simp [h1, h2] at h

/-- Art. 8(2): the two Member States of the rule, one of which has no `MemberState` counterpart
    in this repository. -/
inductive IrelandOrUK where
  | ireland
  | unitedKingdom
  deriving DecidableEq, Repr

/-- Art. 8(2): sickness benefits claimable under the legislations of Ireland and of the United
    Kingdom for the same period of incapacity are granted exclusively under the legislation to
    which the person was last subject. -/
def art8_2 (lastSubject : IrelandOrUK) : IrelandOrUK := lastSubject

/-- Art. 8(3): the institution that bears benefits in kind for sickness or maternity under the
    double affiliation of Arts. 14c(b) and 14f of Regulation 1408/71
    (`OldApplicableLegislation.Designation.double`), when the person or a family member is
    entitled under both legislations: (a) where at least one of them provides for reimbursement,
    the institution of the Member State where the benefits were provided; (b) if they were
    provided in a third Member State, the institution of the Member State whose legislation
    applies by virtue of the paid employment. `none`: Art. 8(3) does not settle the case (benefits
    in kind provided in one of the two States, neither legislation reimbursing; or no double
    affiliation of Art. 14c(b)). Assumption: point (a) concerns benefits provided in one of the two
    Member States, point (b) those provided elsewhere, whatever the form. -/
def art8_3 (d : OldApplicableLegislation.Designation) (providedIn : MemberState)
    (reimbursement : Bool) : Option MemberState :=
  match d with
  | .double employed selfEmployed _ =>
    if providedIn = employed ∨ providedIn = selfEmployed then
      if reimbursement then some providedIn else none
    else some employed
  | _ => none

/-- Art. 8(3)(b): in a third Member State, the State of the paid employment bears the cost. -/
theorem art8_3_third_state (e s p : MemberState) (sc : OldApplicableLegislation.AnnexVIIScope)
    (r : Bool) (he : p ≠ e) (hs : p ≠ s) : art8_3 (.double e s sc) p r = some e := by
  simp [art8_3, he, hs]

/-- Art. 8a: sickness, accident at work or occupational disease benefits claimable for the same
    period under Greek legislation and that of one or more other Member States are granted
    exclusively under the legislation to which the person was last subject. `none`: no Greek
    entitlement overlapping with another one. -/
def art8a (entitledUnder : List MemberState) (lastSubject : MemberState) : Option MemberState :=
  if entitledUnder.contains .EL && entitledUnder.any (· != .EL) then some lastSubject else none

/-- Art. 9(1) to (3): the death grants kept, among the rights acquired under the legislations of
    `acquired`. Para. 3: under the double affiliation of Arts. 14c(b) and 14f of Regulation
    1408/71 every right is kept. Para. 1: death in a Member State under whose legislation a right
    was acquired keeps that right only. Para. 2: death in another Member State, or outside the
    Member States (`deathIn = none`), keeps only the right under the legislation to which the
    deceased was last subject. With a single right there is no overlapping and Art. 9 does not
    apply. Assumption (the literal reading of para. 2): if no right was acquired under the
    legislation last applicable, every right lapses (`all_lapse_literal`). -/
def deathGrantsKept (acquired : List MemberState) (deathIn : Option MemberState)
    (lastSubject : MemberState) (doubleAffiliation : Bool) : List MemberState :=
  if doubleAffiliation || (dedup acquired).length < 2 then acquired
  else
    match deathIn with
    | some s => if s ∈ acquired then [s] else if lastSubject ∈ acquired then [lastSubject] else []
    | none => if lastSubject ∈ acquired then [lastSubject] else []

/-- Art. 9(1) and (2): outside double affiliation, at most one death grant is kept. -/
theorem one_death_grant (a : List MemberState) (d : Option MemberState) (last : MemberState)
    (h2 : 2 ≤ (dedup a).length) : (deathGrantsKept a d last false).length ≤ 1 := by
  have : ¬ (dedup a).length < 2 := by omega
  unfold deathGrantsKept
  simp only [Bool.false_or, this, decide_false, Bool.false_eq_true, ↓reduceIte]
  split
  · split
    · simp
    · split <;> simp
  · split <;> simp

/-- Art. 9(2), literal reading: rights acquired in Belgium and France, death in Italy, the
    deceased last subject to Luxembourg legislation: no right is kept. -/
theorem all_lapse_literal : deathGrantsKept [.BE, .FR] (some .IT) .LU false = [] := by decide

/-- Art. 9a: an unemployed person entitled under Art. 69 of Regulation 1408/71 to the benefits of
    the State of last employment who goes to Greece, where he is also entitled by virtue of
    earlier Greek periods: the Greek right is suspended for the period of Art. 69(1)(c), from the
    day the person ceased to be available to the employment services of the State left until the
    end of the period (`OldUnemploymentBenefits.end69`). -/
def greekSuspended (j : OldUnemploymentBenefits.JobSearch69) (d : Date) : Bool :=
  decide (j.search.ceased ≤ d) && decide (d < OldUnemploymentBenefits.end69 j)

/-- Art. 9a: the Greek right is never suspended beyond three months (Art. 69(1)(c)). -/
theorem greek_suspension_le_three (j : OldUnemploymentBenefits.JobSearch69) :
    OldUnemploymentBenefits.retained69 j ≤ 3 := by
  unfold OldUnemploymentBenefits.retained69
  split
  · omega
  · have := Nat.min_le_left (min 3 j.search.remainingMonths) (j.seasonMonths.getD 3)
    have := Nat.min_le_left 3 j.search.remainingMonths
    omega

end EuLaw.Social.OldImplementingProvisions
