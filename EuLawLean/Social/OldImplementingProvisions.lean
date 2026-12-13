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

/-! ## Overlapping of family benefits (Art. 10) -/

/-- Art. 10(1): the kind of right due in the other Member State. -/
inductive Kind10 where
  /-- Family benefits due under the national legislation alone of the other State, or under
      Art. 73 or 74 of Regulation 1408/71 (points (a) and (b)(i)). -/
  | worker
  /-- Family benefits or family allowances due under the national legislation alone of the other
      State, or under Art. 77 or 78 of Regulation 1408/71 (points (a) and (b)(ii)). -/
  | pensionerOrOrphan
  deriving DecidableEq, Repr

/-- Art. 10(1): an overlap, for the same family member and period, between a right under the
    legislation of the Member State where the family member resides, not subject to conditions of
    insurance, employment or self-employment (the "first Member State", for example a right based
    on residence), and benefits due in another Member State. Amounts are for the family member and
    period, in cents; benefits of a different kind (Art. 10(1)(b)(ii): the benefits other than
    family allowances referred to in Arts. 77 and 78, such as increases of pensions or orphans'
    pensions) are left out of `otherAmount`, since Art. 10 does not suspend them (Case 115/77
    Laumann on Art. 79(3), benefits of the same kind only). -/
structure Overlap10 where
  residence : MemberState
  residenceAmount : Nat
  /-- Point (b): a professional or trade activity is carried out in the first Member State by the
      person entitled to the family benefits or the person to whom they are paid, in particular the
      spouse or partner who has the care of the children, whoever the legislation of that State
      designates as directly entitled (Cases 9/79 Koschniske, C-119/91 McMenamin, C-153/03 Weide,
      C-543/03 Dodl and Oberhollenzer). -/
  activityInResidence : Bool
  other : MemberState
  kind : Kind10
  otherAmount : Nat
  /-- The benefits are actually due in the other State: granted there in fact (Case 149/82
      Robards, point 1), all the conditions of its legislation being met, including a prior
      application (Case C-16/09 Schwemmer). -/
  due : Bool := true
  deriving DecidableEq, Repr

/-- What each Member State pays under Art. 10(1). -/
structure Payments10 where
  residencePays : Nat
  otherPays : Nat
  deriving DecidableEq, Repr

/-- The amount the family receives for the family member and period. -/
def Payments10.total (p : Payments10) : Nat := p.residencePays + p.otherPays

/-- Art. 10(1). Point (a): the right in the first Member State is suspended up to the amount of
    the benefits due in the other State (Case 104/80 Beeck, point 2: only up to that amount).
    Point (b)(i): where an activity is carried out in the first Member State, the benefits of a
    worker due in the other State are suspended up to the amount provided for by the legislation
    of the State of residence, which pays at its own cost. Point (b)(ii): in the same case,
    benefits for pensioners' children or orphans due in the other State "shall be suspended" and
    the State of residence pays its own family allowances; `s` is the reading of that suspension,
    the readings of Art. 79(3) of Regulation 1408/71 (`OldFamilyBenefits.Suspension79`). Without a
    right actually due in the other State nothing is suspended (Schwemmer). -/
def art10_1 (s : OldFamilyBenefits.Suspension79) (o : Overlap10) : Payments10 :=
  if !o.due then ⟨o.residenceAmount, 0⟩
  else if !o.activityInResidence then ⟨o.residenceAmount - o.otherAmount, o.otherAmount⟩
  else
    match o.kind with
    | .worker => ⟨o.residenceAmount, o.otherAmount - o.residenceAmount⟩
    | .pensionerOrOrphan =>
      ⟨o.residenceAmount, OldFamilyBenefits.chapter8Pays s o.otherAmount o.residenceAmount true⟩

/-- Case C-16/09 Schwemmer: a right in the State of residence is not suspended, even in part,
    because the other parent could claim benefits in the State of employment but has not applied
    for them. -/
theorem schwemmer (s : OldFamilyBenefits.Suspension79) (o : Overlap10) (h : o.due = false) :
    (art10_1 s o).residencePays = o.residenceAmount := by
  simp [art10_1, h]

/-- Art. 10(1), points (a) and (b)(i), and point (b)(ii) read as a suspension up to the amount
    paid in the State of residence: the family receives the higher of the two amounts, never less
    than either of them (Schwemmer, grounds, para. 58: Art. 10 cannot be read so as to lead to the
    grant of an amount lower than either benefit taken individually). -/
theorem art10_total (o : Overlap10) (h : o.due = true) :
    (art10_1 .upToOverlap o).total = max o.residenceAmount o.otherAmount := by
  unfold art10_1 Payments10.total
  cases ha : o.activityInResidence <;> cases hk : o.kind <;>
    simp [h, OldFamilyBenefits.chapter8Pays] <;> omega

/-- Art. 10(1)(b)(ii) read literally, as a suspension in full: a pensioner's child resident in
    Germany, where the other parent works, receiving 250 there, loses the 300 due in the
    Netherlands and the family receives less than the Netherlands amount alone. -/
theorem art10_b_ii_full_less :
    (art10_1 .full ⟨.DE, 250, true, .NL, .pensionerOrOrphan, 300, true⟩).total < 300 := by
  decide

/-- Art. 10(1)(b)(i) and Art. 76(1) of Regulation 1408/71 (`OldFamilyBenefits.art76`, a right of
    the State of residence based on an occupation, applied for there) share the payments in the
    same way: the State of residence pays its amount, the competent State the excess (Case
    C-543/03 Dodl and Oberhollenzer: the rule of Art. 76(1)). -/
theorem art10_b_i_eq_art76 (o : Overlap10) (u : Bool) (hd : o.due = true)
    (ha : o.activityInResidence = true) (hk : o.kind = .worker) :
    (OldFamilyBenefits.art76 ⟨o.residence, o.residenceAmount, true, true, o.other,
        o.otherAmount⟩ u).map (fun p => (p.residencePays, p.competentPays)) =
      some ((art10_1 .upToOverlap o).residencePays, (art10_1 .upToOverlap o).otherPays) := by
  simp [OldFamilyBenefits.art76, art10_1, hd, ha, hk]

/-- Art. 68(2) of Regulation 883/2004 before the reformed version, for a right based on an
    activity and a right based on residence in the State where the child resides: the family
    receives the higher amount. -/
theorem received_activity_residence (d birth : Date) (r : MemberState)
    (a b : FamilyBenefits.Entitlement) (hd : d < reformDate)
    (ha : a.basis ≠ .residence) (hb : b.state = r) (ha0 : a.childRaising = 0)
    (hb0 : b.childRaising = 0) :
    FamilyBenefits.received
        { date := d, birth := birth, childResidence := r, entitlements := [a, b] } =
      max a.other b.other := by
  have hv : FamilyBenefits.familyVersion d birth = .current :=
    FamilyBenefits.before_reform_current d birth hd
  have hcond : ∀ (pool : FamilyBenefits.Pool), ∀ e ∈ [a, b],
      FamilyBenefits.inFull (FamilyBenefits.familyVersion d birth) pool e = false ∧
        FamilyBenefits.exempt r e = false := by
    intro pool e he
    simp only [List.mem_cons, List.not_mem_nil, or_false] at he
    rcases he with rfl | rfl <;> simp [FamilyBenefits.inFull, FamilyBenefits.exempt, hv, ha, hb]
  unfold FamilyBenefits.received
  rw [FamilyBenefits.receivedIn_highest _ _ (hcond _),
    FamilyBenefits.receivedIn_highest _ _ (hcond _)]
  simp [FamilyBenefits.Overlap.version, hv, FamilyBenefits.effective_current,
    FamilyBenefits.highest, FamilyBenefits.Entitlement.inPool, FamilyBenefits.Entitlement.amount,
    ha0, hb0]

/-- The overlap of Art. 10(1)(a) seen under Art. 68 of Regulation 883/2004: a right based on an
    activity in the other State and a right based on residence in the State where the child
    resides. -/
def Overlap10.toOverlap (o : Overlap10) (d birth : Date) : FamilyBenefits.Overlap :=
  { date := d, birth := birth, childResidence := o.residence,
    entitlements := [{ state := o.other, basis := .activity, other := o.otherAmount },
      { state := o.residence, basis := .residence, other := o.residenceAmount }] }

/-- Art. 10(1) against Art. 68(1)(a) and (2) of Regulation 883/2004 (date and birth before
    2 November 2028): for a right in the State of employment and a right based on residence in the
    State of residence (the case of point (a)), the family receives the same amount; with point
    (b)(ii) read as a suspension up to the amount paid, so it does in the cases of point (b). -/
theorem art10_a_eq_art68 (o : Overlap10) (d birth : Date) (hd : d < reformDate)
    (hdue : o.due = true) :
    (art10_1 .upToOverlap o).total = FamilyBenefits.received (o.toOverlap d birth) := by
  rw [Overlap10.toOverlap, received_activity_residence d birth o.residence _ _ hd (by simp) rfl rfl rfl,
    art10_total o hdue]
  exact Nat.max_comm _ _

/-- Art. 10(2): a right to family allowances acquired by virtue of earlier Greek periods of
    insurance or employment is suspended, for the same family member and period, up to the amount
    of the family benefits due under Arts. 73 and 74 of Regulation 1408/71 in the Member State to
    whose legislation the employed person is subject. What Greece pays. -/
def art10_2 (greekAmount employmentStateAmount : Nat) : Nat :=
  greekAmount - employmentStateAmount

/-- Art. 10(3): two Member States owe family benefits under Arts. 73 and/or 74 of Regulation
    1408/71 for the same family member and period. -/
structure CostSharing where
  /-- The competent institution that pays the full amount. -/
  payer : MemberState
  paid : Nat
  /-- The State that reimburses, and the amount it reimburses. -/
  reimburser : MemberState
  reimbursed : Nat
  deriving DecidableEq, Repr

/-- Art. 10(3): the institution of the Member State whose legislation provides for the highest
    amount pays it in full and is reimbursed half of it by the other, up to the amount provided
    for by the legislation of the latter. Half is rounded down; equal amounts: the first State
    pays (assumption). The second sentence of Art. 58 of Regulation 987/2009 has the same wording,
    for the case of Art. 68(1)(b)(i) of 883/2004 where the children's residence does not settle
    the priority. -/
def art10_3 (a b : MemberState) (amountA amountB : Nat) : CostSharing :=
  if amountB ≤ amountA then ⟨a, amountA, b, min (amountA / 2) amountB⟩
  else ⟨b, amountB, a, min (amountB / 2) amountA⟩

/-- Art. 10(3): the family receives the higher amount; the reimbursing State never bears more than
    its own legislation provides, nor more than half. -/
theorem art10_3_bounds (a b : MemberState) (x y : Nat) :
    (art10_3 a b x y).paid = max x y ∧ (art10_3 a b x y).reimbursed ≤ min x y ∧
      2 * (art10_3 a b x y).reimbursed ≤ (art10_3 a b x y).paid := by
  unfold art10_3
  split <;> simp only [] <;> omega

/-! ## Change of legislation during a payment period (Art. 10a and Annex 8) -/

/-- Annex 8, part A(a): the pairs of Member States with a reference period of one calendar month,
    for employed and self-employed persons. The entries with the United Kingdom (13 pairs) have no
    `MemberState` counterpart and are left out. -/
def annex8Month : List (MemberState × MemberState) :=
  [(.BE, .BG), (.BE, .CZ), (.BE, .DE), (.BE, .EL), (.BE, .ES), (.BE, .FR), (.BE, .IE),
   (.BE, .LT), (.BE, .LU), (.BE, .AT), (.BE, .PL), (.BE, .PT), (.BE, .RO), (.BE, .SK),
   (.BE, .FI), (.BE, .SE), (.BG, .CZ), (.BG, .DE), (.BG, .EE), (.BG, .EL), (.BG, .ES),
   (.BG, .FR), (.BG, .IE), (.BG, .CY), (.BG, .LV), (.BG, .LT), (.BG, .LU), (.BG, .HU),
   (.BG, .MT), (.BG, .NL), (.BG, .AT), (.BG, .PL), (.BG, .PT), (.BG, .RO), (.BG, .SK),
   (.BG, .FI), (.BG, .SE), (.CZ, .DK), (.CZ, .DE), (.CZ, .EL), (.CZ, .ES), (.CZ, .FR),
   (.CZ, .IE), (.CZ, .LV), (.CZ, .LT), (.CZ, .LU), (.CZ, .HU), (.CZ, .MT), (.CZ, .NL),
   (.CZ, .AT), (.CZ, .PL), (.CZ, .PT), (.CZ, .RO), (.CZ, .SI), (.CZ, .SK), (.CZ, .FI),
   (.CZ, .SE), (.DK, .LT), (.DK, .PL), (.DK, .SK), (.DE, .EL), (.DE, .ES), (.DE, .FR),
   (.DE, .IE), (.DE, .LT), (.DE, .LU), (.DE, .AT), (.DE, .PL), (.DE, .RO), (.DE, .SK),
   (.DE, .FI), (.DE, .SE), (.EE, .RO), (.EL, .LT), (.EL, .PL), (.EL, .RO), (.EL, .SK),
   (.ES, .LT), (.ES, .AT), (.ES, .PL), (.ES, .RO), (.ES, .SI), (.ES, .SK), (.ES, .FI),
   (.ES, .SE), (.FR, .LT), (.FR, .LU), (.FR, .AT), (.FR, .PL), (.FR, .PT), (.FR, .RO),
   (.FR, .SI), (.FR, .SK), (.FR, .FI), (.FR, .SE), (.IE, .LT), (.IE, .AT), (.IE, .PL),
   (.IE, .PT), (.IE, .RO), (.IE, .SK), (.IE, .SE), (.LV, .LT), (.LV, .LU), (.LV, .HU),
   (.LV, .PL), (.LV, .RO), (.LV, .SI), (.LV, .SK), (.LV, .FI), (.LT, .LU), (.LT, .HU),
   (.LT, .NL), (.LT, .AT), (.LT, .PT), (.LT, .RO), (.LT, .SI), (.LT, .SK), (.LT, .FI),
   (.LT, .SE), (.LU, .AT), (.LU, .PL), (.LU, .PT), (.LU, .RO), (.LU, .SI), (.LU, .SK),
   (.LU, .FI), (.LU, .SE), (.HU, .AT), (.HU, .PL), (.HU, .RO), (.HU, .SI), (.HU, .SK),
   (.MT, .RO), (.MT, .SK), (.NL, .AT), (.NL, .PL), (.NL, .RO), (.NL, .SK), (.NL, .FI),
   (.NL, .SE), (.AT, .PL), (.AT, .PT), (.AT, .RO), (.AT, .SI), (.AT, .SK), (.AT, .FI),
   (.AT, .SE), (.PL, .PT), (.PL, .RO), (.PL, .SI), (.PL, .SK), (.PL, .FI), (.PL, .SE),
   (.PT, .RO), (.PT, .SI), (.PT, .SK), (.PT, .FI), (.PT, .SE), (.RO, .SI), (.RO, .SK),
   (.RO, .FI), (.RO, .SE), (.SI, .SK), (.SI, .FI), (.SK, .FI), (.SK, .SE), (.FI, .SE)]

/-- Annex 8, part A(b): the pairs with a reference period of a quarter of a calendar year, for
    employed and self-employed persons. -/
def annex8Quarter : List (MemberState × MemberState) :=
  [(.DK, .DE), (.NL, .DK), (.NL, .DE), (.NL, .FR), (.NL, .LU), (.NL, .PT)]

/-- The reference period of Annex 8. -/
inductive RefPeriod where
  | month
  | quarter
  deriving DecidableEq, Repr

/-- The pair appears in the list, in either order. -/
def pairListed (l : List (MemberState × MemberState)) (a b : MemberState) : Bool :=
  l.contains (a, b) || l.contains (b, a)

/-- Annex 8: whether Art. 10a(d) applies between two Member States, and with which reference
    period. Parts A(a) and A(b) cover employed and self-employed persons; between Belgium and the
    Netherlands, part B gives self-employed persons a quarter and part C employed persons a
    month. -/
def annex8 (a b : MemberState) (selfEmployed : Bool) : Option RefPeriod :=
  if pairListed annex8Month a b then some .month
  else if pairListed annex8Quarter a b then some .quarter
  else if pairListed [(.BE, .NL)] a b then some (if selfEmployed then .quarter else .month)
  else none

/-- Annex 8: Italy is in no pair. -/
theorem italy_not_in_annex8 (b : MemberState) (s : Bool) : annex8 .IT b s = none := by
  cases b <;> cases s <;> decide

set_option maxRecDepth 20000 in
/-- Annex 8 lists 168 pairs with a monthly reference period besides the United Kingdom, none
    twice. -/
theorem annex8Month_size : annex8Month.length = 168 ∧ annex8Month.Nodup := by decide

/-- A legislation under which family benefits are paid for a period (Art. 10a(a)). -/
structure FamilyLegislation where
  state : MemberState
  /-- The legislation provides for daily benefits, of this amount. -/
  daily : Option Nat := none
  /-- Otherwise: the amount for the period fixed by the legislation, and its length in days. -/
  periodAmount : Nat := 0
  periodDays : Nat := 30
  deriving DecidableEq, Repr

/-- Art. 10a(a): the family benefits due under a legislation for `days` days of the period: the
    number of daily benefits or, without daily benefits, the amount in proportion to the length of
    time subject to it in relation to the period fixed by the legislation (rounded down). -/
def share10a (l : FamilyLegislation) (days : Nat) : Nat :=
  match l.daily with
  | some d => d * days
  | none => l.periodAmount * days / l.periodDays

/-- A person subject successively to the legislations of two Member States between two payment
    dates. -/
structure Change10a where
  first : FamilyLegislation
  second : FamilyLegislation
  daysFirst : Nat
  daysSecond : Nat
  selfEmployed : Bool := false
  deriving DecidableEq, Repr

/-- Art. 10a(a) and (d): what each institution bears for the period. Between the Member States of
    Annex 8, the institution that bears the cost by reason of the first activity bears it for the
    whole current period (point (d)), here the amount of its legislation for all the days of the
    period; otherwise each legislation pays for its own days (point (a)). Point (c) converts the
    periods with Art. 15(3) (`OldPensionProcedure.convert574`); the days here are already
    converted. -/
def art10a (c : Change10a) : Nat × Nat :=
  match annex8 c.first.state c.second.state c.selfEmployed with
  | some _ => (share10a c.first (c.daysFirst + c.daysSecond), 0)
  | none => (share10a c.first c.daysFirst, share10a c.second c.daysSecond)

/-- Art. 10a(b): where an institution provided family benefits for a period in which another
    should have provided them, the accounts are adjusted between them: the amount the other
    institution owes. -/
def adjustment10a (paidByFirst dueFromFirst : Nat) : Nat := paidByFirst - dueFromFirst

/-- Art. 59(1) of Regulation 987/2009 for a change during a calendar month: the institution that
    paid at the beginning of the month continues until its end, irrespective of the payment dates;
    the other State pays from the following month. For a payment period of one calendar month. -/
def art59Month (c : Change10a) : Nat × Nat := (share10a c.first (c.daysFirst + c.daysSecond), 0)

/-- Art. 10a(d) with a monthly pair of Annex 8 gives the result of Art. 59(1) of Regulation
    987/2009 for a calendar month. -/
theorem annex8_month_eq_art59 (c : Change10a)
    (h : annex8 c.first.state c.second.state c.selfEmployed = some .month) :
    art10a c = art59Month c := by
  simp [art10a, art59Month, h]

/-- Art. 10a(a) against Art. 59(1) of Regulation 987/2009: between France and Italy, not in
    Annex 8, a change on the 11th day of a 30-day month splits the benefits pro rata (100 and
    200 for amounts of 300 per month), where Art. 59 leaves the whole month to France (300). -/
theorem pro_rata_differs_from_art59 :
    let c : Change10a := ⟨⟨.FR, none, 300, 30⟩, ⟨.IT, none, 300, 30⟩, 10, 20, false⟩
    art10a c = (100, 200) ∧ art59Month c = (300, 0) := by
  decide

end EuLaw.Social.OldImplementingProvisions
