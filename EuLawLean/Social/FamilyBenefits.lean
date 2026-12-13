import EuLawLean.Social.SocialSecurity

/-!
# Family benefits and special non-contributory cash benefits: Title III, Chapters 8 and 9 of
  Regulation (EC) No 883/2004

Source: Regulation (EC) No 883/2004 on the coordination of social security systems,
<https://eur-lex.europa.eu/eli/reg/2004/883/oj>, Title III, Chapter 8 (Arts. 67 to 69) and
Chapter 9 (Art. 70), in the consolidated text `02004R0883-20261101` retrieved from CELLAR, compared
with the previous consolidated text `02004R0883-20190731`.

## Versions

Regulation (EU) 2026/2359 replaced Art. 68(2), added Art. 68(2a), Art. 68b and Annex XIII, and
amended Annex X. Under Art. 91, third paragraph:
* point (1)(g): Annex X in its new version applies from 1 November 2026 (the Czech and Slovenian
  entries are deleted and a Romanian entry is inserted);
* point (2)(n) to (p): Art. 68(2) and (2a), Art. 68b and Annex XIII apply from 2 November 2028.

Art. 87b(7), which applies from 1 November 2026 (Art. 91, third paragraph, point (1)(f)), keeps
Title III, Chapter 8 in the version in force before 1 November 2026 for family benefits for
children born before 2 November 2028. Art. 87b belongs to the general and transitional provisions
and is cited here, not modelled. On 12 December 2026 the earlier version of Art. 68(2) applies to
every child, and Arts. 68(2a) and 68b do not apply yet. The model has both versions and selects one
per child from the date of the period and the child's date of birth (`familyVersion`). Arts. 67,
68(1), 68(3), 68a (save Art. 68b(1)), 69 and 70 are the same in both versions.

## What is modelled

1. Art. 67: entitlement under the legislation of the competent Member State as if the family
   members resided there; the pensioner's entitlement under the legislation of the Member State
   competent for the pension.
2. Art. 68(1): the order of priority between rights based on an activity as an employed or
   self-employed person, on the receipt of a pension and on residence (point (a)), and the
   subsidiary criteria within each basis (point (b)(i) to (iii)): the place of residence of the
   children, then the highest amount (activity) or the longest period (pension).
3. Art. 68(2): benefits are provided under the priority legislation; the entitlements under the
   other legislations are suspended up to the amount it provides and a differential supplement is
   provided for the excess; no supplement is required for children residing in another Member
   State when the entitlement is based on residence only. Both versions, with the two categories
   of benefits of the same kind of Art. 68(2a).
4. Art. 68(3): an application submitted to an institution whose legislation applies but not by
   priority is forwarded, the differential supplement is provided and the date of the claim is
   preserved.
5. Art. 68a: payment to the person in fact maintaining the family members.
6. Art. 68b (from 2 November 2028, children born from that date): no derived right to the
   child-raising benefits listed in Annex XIII, Part I, no Art. 68a for them, and award in full by
   the Member States listed in Annex XIII, Part II (Estonia, Finland, Lithuania, Luxembourg and
   Sweden).
7. Art. 69: additional or special family benefits for orphans, by default under the legislation to
   which the deceased was subject for the longest period, then in decreasing order of periods;
   benefits paid as pensions or supplements to pensions follow Chapter 5.
8. Art. 70: the definition of special non-contributory cash benefits, the exclusion of Art. 7 and
   of the other chapters of Title III, the provision exclusively in the Member State of residence
   and at the expense of its institution, and the Member States with an entry in Annex X, before
   and from 1 November 2026.

Amounts are natural numbers (for example euros or cents per month), for one child and one period:
the Regulation compares entitlements "during the same period and for the same family members".
Periods are whole months.

## Assumptions (also stated at each definition)

* The amounts are inputs: each legislation computes its own amount for the whole family as if all
  the persons involved were subject to it and resided there (Art. 60(1) of Regulation (EC)
  No 987/2009). In Case C-32/18 Moser, which concerned an income-dependent childcare allowance,
  the Court held that the amount of the differential supplement under the legislation of the
  Member State with secondary competence is calculated by reference to the income actually earned
  by the worker in the Member State of employment; that calculation is national and an input
  here.
* The basis of each entitlement is an input. Decision No F1 of the Administrative Commission of
  12 June 2009 (OJ C 106, 24.4.2010, p. 11) treats periods of temporary suspension of an activity
  (sickness, maternity, unemployment while benefits are paid, paid leave, child-raising leave
  treated as activity) as an activity for Art. 68.
* One entitlement per Member State and per child. Where a Member State's legislation gives rights
  on several bases, the input is the right on the basis that ranks first.
* Art. 68(1)(b)(i), "the highest amount": the comparison is on the total of the family benefits
  provided for by each legislation (both categories of Art. 68(2a)).
* Ties the text does not settle (two rights on the same basis, the children residing in neither
  State, equal amounts or periods, or two residence rights in States other than the children's
  residence) are broken by the order of the input list. Art. 58 of Regulation (EC) No 987/2009
  shares the cost between the institutions in the case of point (b)(i); the sharing is not
  modelled, only who pays the family.
* More than two legislations: Art. 68(2) suspends each of them "up to the amount provided for by
  the first legislation". The model ranks all the legislations by Art. 68(1) and suspends each one
  up to the amount already provided under the legislations ranked before it, so that the family
  receives the highest amount (`Suspension.runningTotal`). The literal alternative, suspension up
  to the amount of the priority legislation only (`Suspension.priorityOnly`), gives the same
  result with two legislations (`readings_agree_two`) but can give the family more than the
  highest amount with three (`priorityOnly_exceeds_highest`).
* Benefits of the same kind, earlier version: the text applicable until 1 November 2028 (and
  afterwards for children born before 2 November 2028) suspends up to "the amount provided for by
  the first legislation" without saying "of the same kind". In Case C-347/12 Wiering, under
  Regulations (EEC) No 1408/71 and No 574/72, the Court held that only benefits of the same kind
  are compared, and that the German Elterngeld (a child-raising allowance) is not of the same kind
  as Kindergeld or the Luxembourg family allowances. Art. 10 of Regulation 883/2004 carries over
  the rule against overlapping benefits of the same kind, and the recitals of Regulation (EU)
  2026/2359 present Art. 68(2a) as following Wiering. The model therefore compares the two
  categories of Art. 68(2a) separately in both versions; the pooled reading (`Pool.all`) is
  available, agrees when every benefit falls in one category (`pooled_eq_of_no_childRaising`) and
  never gives the family more (`pooled_le_sameKind`).
* The exception of the last sentence of Art. 68(2) is permissive ("there is no requirement");
  the model computes no supplement in that case. It is judged from the side of the State that
  would pay the supplement: its entitlement rests on residence only and the children reside in
  another Member State.
* Art. 68b(2), Annex XIII, Part II lists the Member States without naming their benefits; the
  derogation is applied to every benefit of those States listed in Part I. An amount awarded in
  full counts as provided for the legislations ranked after it.
* Art. 69(1): the period during which the deceased was subject to a legislation is measured by
  the periods of insurance or residence completed under it; equal periods are taken in input
  order.
* Art. 70: the qualitative conditions of paragraphs 1 and 2(a) and (b) and the listing of the
  benefit in Annex X are inputs; the listing is necessary but not sufficient (the Court so held of
  the predecessor provision, Art. 4(2a) and Annex IIa of Regulation 1408/71, in Case C-215/99
  Jauch, paragraph 21: the derogation applies only to benefits that satisfy the conditions it
  defines).

## Not modelled

National conditions of entitlement and amounts; the cost sharing of Art. 68(1)(b)(i) (Art. 58 of
Regulation 987/2009) and the procedures of Arts. 59 to 61 of that Regulation (change of competence
during a month, provisional decisions, the list of orphans' benefits); Art. 7 and Art. 87b, which
belong to the general provisions; the benefits named in Annexes X and XIII, Part I (inputs); the
Annex X entry of the United Kingdom, which has no `MemberState` counterpart, and the EEA and Swiss
adaptations of Annexes X and XIII, which are not in the consolidated text (the model gives
Iceland, Liechtenstein, Norway and Switzerland no entry); and Annex X before 31 July 2019.
-/

namespace EuLaw.Social.FamilyBenefits

open EuLaw.Time EuLaw.Social.SocialSecurity

/-! ## Versions (Art. 91 and Art. 87b(7)) -/

/-- The version of Title III, Chapter 8 applicable to the family benefits for one child, for a
    period on date `d`, the child being born on `birth`: the version of Regulation (EU) 2026/2359
    (Art. 68(2) and (2a), Art. 68b, Annex XIII) from 2 November 2028 under Art. 91, third
    paragraph, point (2)(n) to (p), but under Art. 87b(7) only for children born on or after that
    date. -/
def familyVersion (d birth : Date) : Version :=
  if reformDate ≤ d ∧ reformDate ≤ birth then .reformed else .current

/-- Art. 87b(7): a child born before 2 November 2028 stays under the earlier version, whatever the
    date of the period. -/
theorem born_before_reform_current (d birth : Date) (h : birth < reformDate) :
    familyVersion d birth = .current := by
  have hb : ¬ reformDate ≤ birth := fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h')
  simp [familyVersion, hb]

/-- Art. 91, third paragraph, point (2)(n) and (o): before 2 November 2028 the earlier version
    applies to every child. -/
theorem before_reform_current (d birth : Date) (h : d < reformDate) :
    familyVersion d birth = .current := by
  have hd : ¬ reformDate ≤ d := fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h')
  simp [familyVersion, hd]

/-! ## Members of the family residing in another Member State (Art. 67) -/

/-- Art. 67: the Member State under whose legislation the person is entitled to family benefits.
    For a pensioner (second sentence) it is the Member State competent for the pension, an input
    (`some`); for any other person it is the competent Member State, the one whose legislation
    applies under Title II. In Case C-322/17 Bogatu the Court held that Art. 67, read with
    Art. 11(2), does not require the person to pursue an activity as an employed person in the
    competent Member State, nor to receive cash benefits from it because of such an activity. -/
def competentState (s : Situation) (pensionState : Option MemberState) : MemberState :=
  pensionState.getD (applicableLegislation s)

/-- National conditions of entitlement, an input: whether the legislation of the first State gives
    the right when the family members reside in the second State. -/
abbrev Conditions := MemberState → MemberState → Bool

/-- Art. 67, first sentence: the person is entitled under the legislation of the competent
    Member State, including for family members residing in another Member State, as if they
    resided in the competent Member State. -/
def entitledArt67 (conditions : Conditions) (competent _familyResidence : MemberState) : Bool :=
  conditions competent competent

/-- Art. 67: a national condition that the children reside in the competent Member State is
    deemed satisfied, wherever they reside. -/
theorem art67_residence_condition (other : MemberState → Bool) (competent r : MemberState) :
    entitledArt67 (fun s res => decide (res = s) && other s) competent r = other competent := by
  simp [entitledArt67]

/-! ## Priority rules in the event of overlapping (Art. 68(1)) -/

/-- Art. 68(1)(a): the basis on which a right to family benefits is available. -/
inductive Basis where
  /-- An activity as an employed or self-employed person. -/
  | activity
  /-- The receipt of a pension. -/
  | pension
  /-- Residence. -/
  | residence
  deriving DecidableEq, Repr

/-- Art. 68(1)(a): the order of priority, firstly activity, secondly pension, finally residence. -/
def Basis.rank : Basis → Nat
  | .activity => 0
  | .pension => 1
  | .residence => 2

/-- Art. 68(2a): the two categories of benefits of the same kind. -/
inductive Category where
  /-- Point (a): family benefits in cash primarily intended to replace income not earned, in
      whole or in part, or income that the person cannot earn, due to child-raising. -/
  | childRaising
  /-- Point (b): the other family benefits. -/
  | other
  deriving DecidableEq, Repr

/-- The right to family benefits for one child and one period under the legislation of one
    Member State. -/
structure Entitlement where
  state : MemberState
  basis : Basis
  /-- The amount of the family benefits of Art. 68(2a)(b) provided for by this legislation. -/
  other : Nat
  /-- The amount of the child-raising benefits of Art. 68(2a)(a). -/
  childRaising : Nat := 0
  /-- Art. 68b(1): the child-raising benefit is listed in Annex XIII, Part I (an input). -/
  annexXIII : Bool := false
  /-- Art. 68b(1): the claimant is the person subject to this legislation; `false` for a right
      derived from that person, claimed by the other parent, a guardian or an institution acting
      as guardian under Art. 60(1) of Regulation 987/2009. -/
  ownRight : Bool := true
  /-- Art. 68(1)(b)(ii): the length of the periods of insurance or residence completed under this
      legislation, in months (used for rights based on a pension). -/
  periods : Nat := 0
  deriving DecidableEq, Repr

/-- The amount of a category of benefits. -/
def Entitlement.amount (e : Entitlement) : Category → Nat
  | .childRaising => e.childRaising
  | .other => e.other

/-- The total amount of the family benefits provided for by the legislation. -/
def Entitlement.combined (e : Entitlement) : Nat := e.other + e.childRaising

/-- Art. 68(1)(b): 0 if the Member State is the place of residence of the children, 1 otherwise. -/
def home (r : MemberState) (e : Entitlement) : Nat := if e.state = r then 0 else 1

/-- Art. 68(1)(b)(i) and (ii): the additional criterion within a basis, the higher the better: the
    amount of the benefits (activity), the length of the periods (pension); none for residence
    (point (iii)). -/
def merit (e : Entitlement) : Nat :=
  match e.basis with
  | .activity => e.combined
  | .pension => e.periods
  | .residence => 0

/-- Art. 68(1): `before r a b` when the right `a` ranks at least as high as `b`, the children
    residing in `r`: first by basis (point (a)), then, on the same basis, by the place of
    residence of the children (point (b)(i) to (iii): only the Member State where the children
    reside can have a right there on that basis), then by the highest amount (point (b)(i)) or the
    longest period (point (b)(ii)). -/
def before (r : MemberState) (a b : Entitlement) : Bool :=
  decide (a.basis.rank < b.basis.rank ∨ (a.basis.rank = b.basis.rank ∧
    (home r a < home r b ∨ (home r a = home r b ∧ merit b ≤ merit a))))

theorem before_refl (r : MemberState) (a : Entitlement) : before r a a = true := by
  simp [before]

theorem before_trans (r : MemberState) (a b c : Entitlement) :
    before r a b = true → before r b c = true → before r a c = true := by
  simp only [before, decide_eq_true_eq]
  omega

theorem before_total (r : MemberState) (a b : Entitlement) :
    (before r a b || before r b a) = true := by
  simp only [before, Bool.or_eq_true, decide_eq_true_eq]
  omega

/-- Art. 68b(1), from the reformed version: there is no derived right to a child-raising benefit
    listed in Annex XIII, Part I; it is awarded solely to the person subject to the legislation.
    Such a derived entitlement counts for nothing in that category. -/
def effective (v : Version) (e : Entitlement) : Entitlement :=
  if v = .reformed ∧ e.annexXIII = true ∧ e.ownRight = false then { e with childRaising := 0 }
  else e

@[simp] theorem effective_state (v : Version) (e : Entitlement) :
    (effective v e).state = e.state := by
  unfold effective; split <;> rfl

@[simp] theorem effective_basis (v : Version) (e : Entitlement) :
    (effective v e).basis = e.basis := by
  unfold effective; split <;> rfl

@[simp] theorem effective_annexXIII (v : Version) (e : Entitlement) :
    (effective v e).annexXIII = e.annexXIII := by
  unfold effective; split <;> rfl

@[simp] theorem effective_other (v : Version) (e : Entitlement) :
    (effective v e).other = e.other := by
  unfold effective; split <;> rfl

/-- Overlapping entitlements to family benefits for the same child during the same period
    (Art. 68(1)). -/
structure Overlap where
  /-- A date in the period. -/
  date : Date
  /-- The child's date of birth (Art. 87b(7)). -/
  birth : Date
  /-- The Member State where the child resides. -/
  childResidence : MemberState
  entitlements : List Entitlement
  deriving Repr

/-- The version applicable to the overlap. -/
def Overlap.version (o : Overlap) : Version := familyVersion o.date o.birth

/-- Art. 68(1): the entitlements in their order of priority (stable: ties keep the input
    order). -/
def ranked (o : Overlap) : List Entitlement :=
  (o.entitlements.map (effective o.version)).mergeSort (before o.childResidence)

/-- Art. 68(1) and (2): the entitlement under the legislation designated as having priority. -/
def priorityEntitlement (o : Overlap) : Option Entitlement := (ranked o).head?

/-- Art. 68(2): the Member State whose legislation has priority. -/
def priority (o : Overlap) : Option MemberState := (priorityEntitlement o).map (·.state)

theorem mem_ranked (o : Overlap) (x : Entitlement) :
    x ∈ ranked o ↔ ∃ e ∈ o.entitlements, effective o.version e = x := by
  simp [ranked]

/-- Art. 68(1): there is a priority legislation as soon as there is an entitlement. -/
theorem priority_exists (o : Overlap) (h : o.entitlements ≠ []) :
    ∃ p, priorityEntitlement o = some p := by
  unfold priorityEntitlement
  cases hr : ranked o with
  | nil =>
    cases he : o.entitlements with
    | nil => exact absurd he h
    | cons e es =>
      have : effective o.version e ∈ ranked o := (mem_ranked o _).mpr ⟨e, by simp [he], rfl⟩
      rw [hr] at this
      simp at this
  | cons p _ => exact ⟨p, rfl⟩

/-- The priority entitlement is one of the entitlements. -/
theorem priority_mem (o : Overlap) (p : Entitlement) (hp : priorityEntitlement o = some p) :
    ∃ e ∈ o.entitlements, effective o.version e = p := by
  apply (mem_ranked o p).mp
  unfold priorityEntitlement at hp
  cases hr : ranked o with
  | nil => rw [hr] at hp; simp at hp
  | cons q _ => rw [hr] at hp; simp at hp; subst hp; simp

/-- Art. 68(1): the priority legislation ranks at least as high as every other. -/
theorem priority_first (o : Overlap) (p : Entitlement) (hp : priorityEntitlement o = some p)
    (e : Entitlement) (he : e ∈ o.entitlements) :
    before o.childResidence p (effective o.version e) = true := by
  have hs := List.pairwise_mergeSort (le := before o.childResidence)
    (before_trans o.childResidence) (before_total o.childResidence)
    (o.entitlements.map (effective o.version))
  have hm : effective o.version e ∈ ranked o := (mem_ranked o _).mpr ⟨e, he, rfl⟩
  unfold priorityEntitlement at hp
  unfold ranked at hp hm
  generalize (o.entitlements.map (effective o.version)).mergeSort (before o.childResidence) = l
    at hs hp hm
  cases l with
  | nil => simp at hp
  | cons q rest =>
    simp only [List.head?_cons, Option.some.injEq] at hp
    subst hp
    rcases List.mem_cons.mp hm with h | h
    · rw [h]; exact before_refl _ _
    · exact List.rel_of_pairwise_cons hs h

/-- Art. 68(1)(a): a right based on an activity as an employed or self-employed person has
    priority over rights based on a pension or on residence. -/
theorem activity_first (o : Overlap) (p : Entitlement) (hp : priorityEntitlement o = some p)
    (e : Entitlement) (he : e ∈ o.entitlements) (hb : e.basis = .activity) :
    p.basis = .activity := by
  have h := priority_first o p hp e he
  simp only [before, decide_eq_true_eq, effective_basis, hb, Basis.rank] at h
  cases hpb : p.basis <;> simp [hpb] at h ⊢

/-- Art. 68(1)(a): without a right based on an activity, a right based on a pension has priority
    over a right based on residence. -/
theorem pension_before_residence (o : Overlap) (p : Entitlement)
    (hp : priorityEntitlement o = some p)
    (hno : ∀ e ∈ o.entitlements, e.basis ≠ .activity)
    (e : Entitlement) (he : e ∈ o.entitlements) (hb : e.basis = .pension) :
    p.basis = .pension := by
  have h := priority_first o p hp e he
  obtain ⟨q, hq, hqp⟩ := priority_mem o p hp
  have hpa : p.basis ≠ .activity := by rw [← hqp, effective_basis]; exact hno q hq
  simp only [before, decide_eq_true_eq, effective_basis, hb, Basis.rank] at h
  cases hpb : p.basis <;> simp_all

/-- Art. 68(1)(b)(i) to (iii): on the same basis, the legislation of the Member State where the
    children reside has priority (provided that there is an activity, a pension or residence
    there giving the right on that basis). -/
theorem children_residence_first (o : Overlap) (p : Entitlement)
    (hp : priorityEntitlement o = some p)
    (e : Entitlement) (he : e ∈ o.entitlements) (hb : e.basis = p.basis)
    (hr : e.state = o.childResidence) :
    p.state = o.childResidence := by
  have h := priority_first o p hp e he
  by_cases hps : p.state = o.childResidence
  · exact hps
  · simp [before, home, hb, hr, hps] at h

/-- Art. 68(1)(b)(i): between rights based on an activity, the children residing in neither
    State, the legislation with the highest amount of benefits has priority. -/
theorem highest_amount_first (o : Overlap) (p : Entitlement) (hp : priorityEntitlement o = some p)
    (hpb : p.basis = .activity) (hps : p.state ≠ o.childResidence)
    (e : Entitlement) (he : e ∈ o.entitlements) (hb : e.basis = .activity) :
    (effective o.version e).combined ≤ p.combined := by
  have h := priority_first o p hp e he
  by_cases hes : e.state = o.childResidence
  · simp [before, home, hb, hpb, hes, hps, Basis.rank] at h
  · simp [before, home, merit, hb, hpb, hes, hps, Basis.rank] at h
    exact h

/-- Art. 68(1)(b)(ii): between rights based on a pension, the children residing in neither State,
    the legislation with the longest period of insurance or residence has priority. -/
theorem longest_period_first (o : Overlap) (p : Entitlement) (hp : priorityEntitlement o = some p)
    (hpb : p.basis = .pension) (hps : p.state ≠ o.childResidence)
    (e : Entitlement) (he : e ∈ o.entitlements) (hb : e.basis = .pension) :
    e.periods ≤ p.periods := by
  have h := priority_first o p hp e he
  have hper : (effective o.version e).periods = e.periods := by unfold effective; split <;> rfl
  by_cases hes : e.state = o.childResidence
  · simp [before, home, hb, hpb, hes, hps, Basis.rank] at h
  · simp [before, home, merit, hb, hpb, hes, hps, Basis.rank, hper] at h
    exact h

/-! ## Suspension and differential supplement (Art. 68(2) and (2a), Art. 68b(2)) -/

/-- What the amounts are compared on: one category of Art. 68(2a) (benefits of the same kind), or
    all the family benefits together (`all`, the pooled reading of the earlier text, see the
    module docstring). -/
inductive Pool where
  | category (c : Category)
  | all
  deriving DecidableEq, Repr

/-- The amount of the entitlement in a pool. -/
def Entitlement.inPool (e : Entitlement) : Pool → Nat
  | .category c => e.amount c
  | .all => e.combined

/-- Reading of "suspended up to the amount provided for by the first legislation" when more than
    two legislations overlap. -/
inductive Suspension where
  /-- Each legislation is suspended up to the amount already provided under the legislations
      ranked before it (the model's reading). -/
  | runningTotal
  /-- Each legislation is suspended up to the amount of the priority legislation only. -/
  | priorityOnly
  deriving DecidableEq, Repr

/-- Art. 68(2), second sentence: the differential supplement, the sum that exceeds the amount up
    to which the entitlement is suspended (none if that amount is not exceeded). -/
def topUp : Suspension → Nat → Nat → Nat → Nat
  | .runningTotal, _, provided, amount => amount - provided
  | .priorityOnly, first, _, amount => amount - first

/-- Art. 68(2), third sentence: no differential supplement is required for children residing in
    another Member State when the entitlement is based on residence only. -/
def exempt (r : MemberState) (e : Entitlement) : Bool :=
  decide (e.basis = .residence ∧ e.state ≠ r)

/-- Annex XIII, Part II (Art. 68b(2)): the Member States which award the benefits of Art. 68b in
    full. -/
def annexXIIIPart2 : List MemberState := [.EE, .FI, .LT, .LU, .SE]

/-- Art. 68b(2), reformed version: a Member State listed in Annex XIII, Part II awards its
    child-raising benefit listed in Part I in full, regardless of the amount provided for by the
    first legislation. -/
def inFull (v : Version) (pool : Pool) (e : Entitlement) : Bool :=
  decide (v = .reformed ∧ pool = .category .childRaising ∧ e.annexXIII = true ∧
    e.state ∈ annexXIIIPart2)

/-- Art. 68(2) and Art. 68b(2): what a legislation that does not have priority pays, `first`
    being the amount of the priority legislation and `provided` the amount already provided. -/
def secondaryPays (s : Suspension) (v : Version) (r : MemberState) (pool : Pool)
    (first provided : Nat) (e : Entitlement) : Nat :=
  if inFull v pool e then e.inPool pool
  else if exempt r e then 0
  else topUp s first provided (e.inPool pool)

/-- Art. 68(2): what each legislation that does not have priority pays, in order of priority. -/
def secondaries (s : Suspension) (v : Version) (r : MemberState) (pool : Pool) (first : Nat) :
    Nat → List Entitlement → List (MemberState × Nat)
  | _, [] => []
  | provided, e :: es =>
    (e.state, secondaryPays s v r pool first provided e) ::
      secondaries s v r pool first (provided + secondaryPays s v r pool first provided e) es

/-- Art. 68(2): what each Member State pays for the child and period, in a pool: the priority
    legislation in full, the others their differential supplement. -/
def payments (o : Overlap) (pool : Pool) (s : Suspension := .runningTotal) :
    List (MemberState × Nat) :=
  match ranked o with
  | [] => []
  | p :: es =>
    (p.state, p.inPool pool) ::
      secondaries s o.version o.childResidence pool (p.inPool pool) (p.inPool pool) es

/-- The amount the family receives in a pool. -/
def receivedIn (o : Overlap) (pool : Pool) (s : Suspension := .runningTotal) : Nat :=
  total ((payments o pool s).map (·.2))

/-- The amount the family receives, the two categories of Art. 68(2a) being compared
    separately. -/
def received (o : Overlap) (s : Suspension := .runningTotal) : Nat :=
  receivedIn o (.category .childRaising) s + receivedIn o (.category .other) s

/-- What a Member State pays in a pool. -/
def paidBy (o : Overlap) (pool : Pool) (m : MemberState) (s : Suspension := .runningTotal) :
    Nat :=
  total (((payments o pool s).filter (·.1 == m)).map (·.2))

/-- The highest amount in a pool among entitlements. -/
def highest (pool : Pool) : List Entitlement → Nat
  | [] => 0
  | e :: es => max (e.inPool pool) (highest pool es)

theorem le_highest (pool : Pool) (l : List Entitlement) (e : Entitlement) (h : e ∈ l) :
    e.inPool pool ≤ highest pool l := by
  induction l with
  | nil => simp at h
  | cons x xs ih =>
    simp only [highest]
    rcases List.mem_cons.mp h with h | h
    · subst h; exact Nat.le_max_left _ _
    · exact Nat.le_trans (ih h) (Nat.le_max_right _ _)

theorem highest_le (pool : Pool) (l : List Entitlement) (m : Nat)
    (h : ∀ e ∈ l, e.inPool pool ≤ m) : highest pool l ≤ m := by
  induction l with
  | nil => simp [highest]
  | cons x xs ih =>
    simp only [highest]
    exact Nat.max_le.mpr ⟨h x (by simp), ih (fun e he => h e (by simp [he]))⟩

theorem highest_congr (pool : Pool) (l₁ l₂ : List Entitlement) (h : ∀ e, e ∈ l₁ ↔ e ∈ l₂) :
    highest pool l₁ = highest pool l₂ :=
  Nat.le_antisymm
    (highest_le pool l₁ _ fun e he => le_highest pool l₂ e ((h e).mp he))
    (highest_le pool l₂ _ fun e he => le_highest pool l₁ e ((h e).mpr he))

/-- Art. 68(2): no legislation that does not have priority pays more than it provides for. -/
theorem secondaryPays_le (s : Suspension) (v : Version) (r : MemberState) (pool : Pool)
    (first provided : Nat) (e : Entitlement) :
    secondaryPays s v r pool first provided e ≤ e.inPool pool := by
  unfold secondaryPays topUp
  split
  · exact Nat.le_refl _
  · split
    · exact Nat.zero_le _
    · cases s <;> simp only <;> omega

/-- Art. 68(2), third sentence: a State whose entitlement is based on residence only, the children
    residing in another Member State, pays no differential supplement. -/
theorem exempt_pays_nothing (s : Suspension) (v : Version) (r : MemberState) (pool : Pool)
    (first provided : Nat) (e : Entitlement) (hb : e.basis = .residence) (hr : e.state ≠ r)
    (hf : inFull v pool e = false) :
    secondaryPays s v r pool first provided e = 0 := by
  simp [secondaryPays, hf, exempt, hb, hr]

/-- Art. 68b(2): a Member State listed in Annex XIII, Part II pays its child-raising benefit in
    full. -/
theorem inFull_pays_all (s : Suspension) (r : MemberState) (first provided : Nat)
    (e : Entitlement) (ha : e.annexXIII = true) (hs : e.state ∈ annexXIIIPart2) :
    secondaryPays s .reformed r (.category .childRaising) first provided e = e.childRaising := by
  simp [secondaryPays, inFull, ha, hs, Entitlement.inPool, Entitlement.amount]

/-- Art. 68(2) with the running total: the family receives the highest amount of the
    legislations ranked after the amount already provided. -/
theorem secondaries_running (v : Version) (r : MemberState) (pool : Pool) (first : Nat)
    (es : List Entitlement) (h : ∀ e ∈ es, inFull v pool e = false ∧ exempt r e = false)
    (provided : Nat) :
    provided + total ((secondaries .runningTotal v r pool first provided es).map (·.2)) =
      max provided (highest pool es) := by
  induction es generalizing provided with
  | nil => simp [secondaries, total, highest]
  | cons e es ih =>
    have he := h e (by simp)
    have ih' := ih (fun x hx => h x (by simp [hx]))
      (provided + secondaryPays .runningTotal v r pool first provided e)
    simp only [secondaries, List.map_cons, total, highest] at ih' ⊢
    simp only [secondaryPays, he.1, he.2, topUp, Bool.false_eq_true, ↓reduceIte] at ih' ⊢
    omega

/-- Art. 68(2): where every legislation that does not have priority pays its differential
    supplement (none is in the exception of the third sentence or in Art. 68b(2)), the family
    receives, in each pool, the highest of the amounts provided for by the legislations. -/
theorem receivedIn_highest (o : Overlap) (pool : Pool)
    (h : ∀ e ∈ o.entitlements,
      inFull o.version pool e = false ∧ exempt o.childResidence e = false) :
    receivedIn o pool = highest pool (o.entitlements.map (effective o.version)) := by
  have hc : highest pool (ranked o) = highest pool (o.entitlements.map (effective o.version)) :=
    highest_congr pool _ _ fun x => by rw [mem_ranked]; simp
  rw [← hc]
  have hmem : ∀ x ∈ ranked o, inFull o.version pool x = false ∧
      exempt o.childResidence x = false := by
    intro x hx
    obtain ⟨e, he, rfl⟩ := (mem_ranked o x).mp hx
    have := h e he
    simp only [inFull, exempt, effective_annexXIII, effective_state, effective_basis] at this ⊢
    exact this
  unfold receivedIn payments
  generalize ranked o = l at hmem ⊢
  cases l with
  | nil => simp [total, highest]
  | cons p es =>
    simp only [List.map_cons, total, highest]
    exact secondaries_running _ _ _ _ es (fun x hx => hmem x (by simp [hx])) _

/-- Art. 68(2): with two legislations, the two readings of the suspension agree. -/
theorem readings_agree_two (v : Version) (r : MemberState) (pool : Pool) (first : Nat)
    (e : Entitlement) :
    secondaries .priorityOnly v r pool first first [e] =
      secondaries .runningTotal v r pool first first [e] := by
  simp [secondaries, secondaryPays, topUp]

/-- Art. 68(2), literal reading with three legislations: priority amount 100, then 150 and 200.
    Suspending each only up to the priority amount gives supplements of 50 and 100, so the family
    receives 250, more than the highest amount, 200; the running total gives 50 and 50. -/
theorem priorityOnly_exceeds_highest :
    let b : Entitlement := { state := .BE, basis := .activity, other := 150 }
    let c : Entitlement := { state := .NL, basis := .pension, other := 200 }
    100 + total ((secondaries .priorityOnly .current .DE (.category .other) 100 100
        [b, c]).map (·.2)) = 250 ∧
    100 + total ((secondaries .runningTotal .current .DE (.category .other) 100 100
        [b, c]).map (·.2)) = 200 := by
  decide

/-- Art. 68b(2): a Member State of Annex XIII, Part II paying in full, the family receives more
    than the highest amount (priority 300, Swedish benefit 500 paid in full: 800). -/
theorem inFull_exceeds_highest :
    let se : Entitlement :=
      { state := .SE, basis := .activity, other := 0, childRaising := 500, annexXIII := true }
    300 + total ((secondaries .runningTotal .reformed .DE (.category .childRaising) 300 300
        [se]).map (·.2)) = 800 := by
  decide

/-! ### Pooled reading of the earlier text -/

theorem secondaries_congr (s : Suspension) (v : Version) (r : MemberState) (p₁ p₂ : Pool)
    (first : Nat) (es : List Entitlement)
    (h : ∀ e ∈ es, e.inPool p₁ = e.inPool p₂ ∧ inFull v p₁ e = inFull v p₂ e) (provided : Nat) :
    secondaries s v r p₁ first provided es = secondaries s v r p₂ first provided es := by
  induction es generalizing provided with
  | nil => rfl
  | cons e es ih =>
    have he := h e (by simp)
    have hp : secondaryPays s v r p₁ first provided e =
        secondaryPays s v r p₂ first provided e := by
      simp only [secondaryPays, he.1, he.2]
    simp only [secondaries, hp]
    rw [ih (fun x hx => h x (by simp [hx]))]

theorem secondaries_zero (s : Suspension) (v : Version) (r : MemberState) (pool : Pool)
    (first : Nat) (es : List Entitlement) (h : ∀ e ∈ es, e.inPool pool = 0) (provided : Nat) :
    total ((secondaries s v r pool first provided es).map (·.2)) = 0 := by
  induction es generalizing provided with
  | nil => rfl
  | cons e es ih =>
    have he := h e (by simp)
    have hle := secondaryPays_le s v r pool first provided e
    simp only [secondaries, List.map_cons, total]
    rw [ih (fun x hx => h x (by simp [hx]))]
    omega

/-- Where no legislation provides a child-raising benefit, comparing the two categories
    separately and comparing all benefits together give the same result. -/
theorem pooled_eq_of_no_childRaising (o : Overlap) (s : Suspension)
    (h : ∀ e ∈ o.entitlements, e.childRaising = 0) :
    received o s = receivedIn o .all s := by
  have hr : ∀ x ∈ ranked o, x.childRaising = 0 := by
    intro x hx
    obtain ⟨e, he, rfl⟩ := (mem_ranked o x).mp hx
    unfold effective; split
    · rfl
    · exact h e he
  unfold received receivedIn payments
  generalize ranked o = l at hr ⊢
  cases l with
  | nil => rfl
  | cons p es =>
    have hp := hr p (by simp)
    simp only [List.map_cons, total]
    rw [secondaries_zero _ _ _ _ _ es (fun x hx => by
      simp [Entitlement.inPool, Entitlement.amount, hr x (by simp [hx])]) _]
    rw [secondaries_congr s _ _ (.category .other) .all _ es (fun x hx => by
      simp [Entitlement.inPool, Entitlement.amount, Entitlement.combined, inFull,
        hr x (by simp [hx])])]
    simp [Entitlement.inPool, Entitlement.amount, Entitlement.combined, hp]

/-- Comparing all benefits together never gives the family more than comparing the two
    categories separately, where every legislation that does not have priority pays its
    differential supplement (Case C-347/12 Wiering shows the difference). -/
theorem pooled_le_sameKind (o : Overlap)
    (h : ∀ e ∈ o.entitlements, exempt o.childResidence e = false)
    (hf : ∀ e ∈ o.entitlements, inFull o.version (.category .childRaising) e = false) :
    receivedIn o .all ≤ received o := by
  have hin : ∀ (pool : Pool), pool ≠ .category .childRaising → ∀ e,
      inFull o.version pool e = false := by
    intro pool hp e; simp [inFull, hp]
  unfold received
  rw [receivedIn_highest o .all (fun e he => ⟨hin .all (by simp) e, h e he⟩),
    receivedIn_highest o (.category .childRaising) (fun e he => ⟨hf e he, h e he⟩),
    receivedIn_highest o (.category .other) (fun e he => ⟨hin _ (by simp) e, h e he⟩)]
  apply highest_le
  intro e he
  have h1 := le_highest (.category .childRaising) _ e he
  have h2 := le_highest (.category .other) _ e he
  simp only [Entitlement.inPool, Entitlement.amount, Entitlement.combined] at h1 h2 ⊢
  omega

/-! ## Application to an institution without priority (Art. 68(3)) -/

/-- An application for family benefits under Art. 67. -/
structure Application where
  /-- The Member State of the institution to which it is submitted. -/
  institution : MemberState
  submitted : Date
  deriving DecidableEq, Repr

/-- Art. 68(3): what the institution does. -/
structure Handling where
  /-- Point (a): it forwards the application without delay to the institution with priority and
      informs the person concerned. -/
  forward : Bool
  /-- Point (a): the differential supplement it provides, if necessary (without prejudice to
      provisional awards under Art. 60(3) of Regulation 987/2009). -/
  supplement : Nat
  /-- Point (b): the date of the claim to the institution with priority. -/
  claimDate : Date
  deriving DecidableEq, Repr

/-- Art. 68(3), for an institution whose legislation is applicable (`none` otherwise). -/
def handle (o : Overlap) (a : Application) : Option Handling :=
  if o.entitlements.any (·.state == a.institution) then
    if priority o = some a.institution then
      some { forward := false, supplement := 0, claimDate := a.submitted }
    else
      some { forward := true,
             supplement := paidBy o (.category .childRaising) a.institution +
               paidBy o (.category .other) a.institution,
             claimDate := a.submitted }
  else none

/-- Art. 68(3)(b): the date on which the application was submitted to the first institution is the
    date of the claim to the institution with priority. -/
theorem claimDate_preserved (o : Overlap) (a : Application) (h : Handling)
    (hh : handle o a = some h) : h.claimDate = a.submitted := by
  unfold handle at hh
  split at hh
  · split at hh <;> (simp only [Option.some.injEq] at hh; rw [← hh])
  · simp at hh

/-- Art. 68(3)(a): the application is forwarded exactly when it was not submitted to the
    institution with priority. -/
theorem forward_iff (o : Overlap) (a : Application) (h : Handling) (hh : handle o a = some h) :
    h.forward = true ↔ priority o ≠ some a.institution := by
  unfold handle at hh
  split at hh
  · split at hh
    · simp only [Option.some.injEq] at hh; rw [← hh]; simp_all
    · simp only [Option.some.injEq] at hh; rw [← hh]; simp_all
  · simp at hh

/-! ## Provision of benefits (Art. 68a and Art. 68b(1)) -/

/-- To whom the institution pays. -/
inductive Payee where
  /-- The person to whom the benefits should be provided. -/
  | beneficiary
  /-- The natural or legal person in fact maintaining the members of the family. -/
  | maintainer
  deriving DecidableEq, Repr

/-- Art. 68a: where the family benefits are not used by the person to whom they should be provided
    for the maintenance of the members of the family, the competent institution discharges its
    obligations by providing them to the person in fact maintaining them, at the request and
    through the agency of the institution (or designated body) of their Member State of residence.
    Art. 68b(1), reformed version: Art. 68a does not apply to the child-raising benefits listed in
    Annex XIII, Part I. -/
def payee (v : Version) (pool : Pool) (e : Entitlement) (notUsed requested : Bool) : Payee :=
  if v = .reformed ∧ pool = .category .childRaising ∧ e.annexXIII = true then .beneficiary
  else if notUsed && requested then .maintainer else .beneficiary

/-- Art. 68a: benefits go to a third party only if they are not used for the family and the
    institution of the family's residence asks for it. -/
theorem maintainer_only_if (v : Version) (pool : Pool) (e : Entitlement) (n q : Bool)
    (h : payee v pool e n q = .maintainer) : n = true ∧ q = true := by
  unfold payee at h
  split at h
  · simp at h
  · cases n <;> cases q <;> simp_all

/-- Art. 68b(1): a child-raising benefit of Annex XIII, Part I never goes to a third party under
    Art. 68a once the reformed version applies. -/
theorem annexXIII_no_third_party (pool : Pool) (e : Entitlement) (n q : Bool)
    (hp : pool = .category .childRaising) (ha : e.annexXIII = true) :
    payee .reformed pool e n q = .beneficiary := by
  simp [payee, hp, ha]

/-- Art. 68b(1): a derived right to a child-raising benefit of Annex XIII, Part I counts for
    nothing once the reformed version applies. -/
theorem derived_right_reformed (e : Entitlement) (ha : e.annexXIII = true)
    (ho : e.ownRight = false) : (effective .reformed e).childRaising = 0 := by
  simp [effective, ha, ho]

/-- The earlier version has no Art. 68b: entitlements are taken as they are. -/
theorem effective_current (e : Entitlement) : effective .current e = e := by
  simp [effective]

/-! ## Orphans (Art. 69) -/

/-- A legislation to which the deceased was subject. -/
structure OrphanLegislation where
  state : MemberState
  /-- The length of the periods of insurance or residence completed under it, in months. -/
  months : Nat
  /-- A right to additional or special family benefits for orphans is acquired under it. -/
  rightAcquired : Bool
  deriving DecidableEq, Repr

/-- Art. 69(1): among the legislations, in decreasing order of periods, the first under which a
    right is acquired (equal periods in input order). -/
def longestWithRight : List OrphanLegislation → Option OrphanLegislation
  | [] => none
  | l :: ls =>
    match longestWithRight ls with
    | none => if l.rightAcquired then some l else none
    | some m => if l.rightAcquired ∧ m.months ≤ l.months then some l else some m

/-- Art. 69(1): the Member State under whose legislation additional or special family benefits
    for orphans are paid: the legislation designated by Arts. 67 and 68 if a right is acquired
    under it; otherwise, by default and in addition to the other family benefits, the legislation
    to which the deceased was subject for the longest period, if a right was acquired under it,
    and failing that the others in decreasing order of the length of the periods. -/
def orphanState (designated : MemberState) (designatedRight : Bool)
    (ls : List OrphanLegislation) : Option MemberState :=
  if designatedRight then some designated else (longestWithRight ls).map (·.state)

theorem longestWithRight_none (ls : List OrphanLegislation) (h : longestWithRight ls = none) :
    ∀ l ∈ ls, l.rightAcquired = false := by
  induction ls with
  | nil => simp
  | cons x xs ih =>
    simp only [longestWithRight] at h
    split at h
    · rename_i hn
      split at h
      · simp at h
      · intro l hl
        rcases List.mem_cons.mp hl with hl | hl
        · subst hl; simp_all
        · exact ih hn l hl
    · split at h <;> simp at h

theorem longestWithRight_spec (ls : List OrphanLegislation) (m : OrphanLegislation)
    (h : longestWithRight ls = some m) :
    m ∈ ls ∧ m.rightAcquired = true ∧
      ∀ l ∈ ls, l.rightAcquired = true → l.months ≤ m.months := by
  induction ls generalizing m with
  | nil => simp [longestWithRight] at h
  | cons x xs ih =>
    simp only [longestWithRight] at h
    split at h
    · rename_i hn
      split at h
      · simp only [Option.some.injEq] at h
        subst h
        refine ⟨by simp, by assumption, ?_⟩
        intro l hl hr
        rcases List.mem_cons.mp hl with hl | hl
        · subst hl; exact Nat.le_refl _
        · have := longestWithRight_none xs hn l hl
          simp_all
      · simp at h
    · rename_i m' hm'
      obtain ⟨hmem, hr, hmax⟩ := ih m' hm'
      split at h
      · rename_i hc
        simp only [Option.some.injEq] at h
        subst h
        refine ⟨by simp, hc.1, ?_⟩
        intro l hl hrl
        rcases List.mem_cons.mp hl with hl | hl
        · subst hl; exact Nat.le_refl _
        · exact Nat.le_trans (hmax l hl hrl) hc.2
      · rename_i hc
        simp only [Option.some.injEq] at h
        subst h
        refine ⟨by simp [hmem], hr, ?_⟩
        intro l hl hrl
        rcases List.mem_cons.mp hl with hl | hl
        · subst hl
          by_cases hle : m'.months ≤ l.months
          · exact absurd ⟨hrl, hle⟩ hc
          · omega
        · exact hmax l hl hrl

/-- Art. 69(1): the orphans' benefits are paid under a legislation under which a right was
    acquired, and no legislation under which a right was acquired has longer periods. -/
theorem orphanState_longest (d : MemberState) (ls : List OrphanLegislation) (m : MemberState)
    (h : orphanState d false ls = some m) :
    ∃ x ∈ ls, x.state = m ∧ x.rightAcquired = true ∧
      ∀ l ∈ ls, l.rightAcquired = true → l.months ≤ x.months := by
  simp only [orphanState, Bool.false_eq_true, ↓reduceIte, Option.map_eq_some_iff] at h
  obtain ⟨x, hx, rfl⟩ := h
  obtain ⟨h1, h2, h3⟩ := longestWithRight_spec ls x hx
  exact ⟨x, h1, rfl, h2, h3⟩

/-- Art. 69(1): no orphans' benefit by default when no right is acquired anywhere. -/
theorem orphanState_none (d : MemberState) (ls : List OrphanLegislation)
    (h : ∀ l ∈ ls, l.rightAcquired = false) : orphanState d false ls = none := by
  cases hl : longestWithRight ls with
  | none => simp [orphanState, hl]
  | some m =>
    have := (longestWithRight_spec ls m hl)
    have := h m this.1
    simp_all

/-- Art. 69(2): the rules under which orphans' benefits are provided and calculated. -/
inductive OrphanRules where
  /-- Chapter 8 (family benefits). -/
  | familyBenefits
  /-- Chapter 5 (old-age and survivors' pensions, `EuLawLean/Social/PensionCoordination.lean`):
      benefits paid in the form of pensions or supplements to pensions. -/
  | pensions
  deriving DecidableEq, Repr

/-- Art. 69(2). -/
def orphanRules (pensionForm : Bool) : OrphanRules :=
  if pensionForm then .pensions else .familyBenefits

/-! ## Special non-contributory cash benefits (Art. 70) -/

/-- Art. 91, third paragraph, point (1)(g): Annex X in the version of Regulation (EU) 2026/2359
    applies from 1 November 2026. -/
def annexXDate : Date := ⟨2026, 11, 1⟩

/-- Annex X, consolidated version `02004R0883-20190731`, applicable until 31 October 2026: the
    Member States with an entry (the United Kingdom entry has no counterpart here). -/
def annexXBefore : List MemberState :=
  [.BE, .BG, .CZ, .DK, .DE, .EE, .IE, .EL, .ES, .FR, .IT, .CY, .LV, .LT, .LU, .HU, .MT, .NL,
   .AT, .PL, .PT, .SI, .SK, .FI, .SE]

/-- Annex X as amended by Regulation (EU) 2026/2359 (Annex I, point (8)), from 1 November 2026:
    the Czech and Slovenian entries are deleted and a Romanian entry is inserted. -/
def annexXFrom : List MemberState :=
  [.BE, .BG, .DK, .DE, .EE, .IE, .EL, .ES, .FR, .IT, .CY, .LV, .LT, .LU, .HU, .MT, .NL, .AT,
   .PL, .PT, .RO, .SK, .FI, .SE]

/-- The Member States with an entry in Annex X on a date (from 31 July 2019). -/
def annexXStates (d : Date) : List MemberState :=
  if annexXDate ≤ d then annexXFrom else annexXBefore

/-- A cash benefit under the legislation of a Member State, as described for Art. 70. -/
structure SpecialBenefit where
  state : MemberState
  /-- Art. 70(1): the legislation, because of its personal scope, objectives and/or conditions for
      entitlement, has characteristics both of social security legislation (Art. 3(1)) and of
      social assistance. -/
  mixedCharacter : Bool
  /-- Art. 70(2)(a)(i): supplementary, substitute or ancillary cover against the risks of
      Art. 3(1), guaranteeing a minimum subsistence income having regard to the economic and
      social situation in the Member State. -/
  minimumIncomeCover : Bool
  /-- Art. 70(2)(a)(ii): solely specific protection for the disabled, closely linked to their
      social environment in the Member State. -/
  disabilityProtection : Bool
  /-- Art. 70(2)(b): financed exclusively from compulsory taxation intended to cover general
      public expenditure. -/
  taxFinanced : Bool
  /-- Art. 70(2)(b): the conditions for providing and calculating the benefit depend on a
      contribution in respect of the beneficiary. Under the second sentence of point (b), a
      benefit provided to supplement a contributory benefit is not contributory for that reason
      alone: this input already applies that rule. -/
  contributionDependent : Bool
  /-- Art. 70(2)(c): the benefit is listed in Annex X on the date (an input). -/
  listedAnnexX : Bool
  deriving DecidableEq, Repr

/-- Art. 70(1) and (2): a special non-contributory cash benefit on the date: the conditions are
    cumulative, and the listing in Annex X requires an entry for the Member State. -/
def isSpecial (b : SpecialBenefit) (d : Date) : Bool :=
  b.mixedCharacter && (b.minimumIncomeCover || b.disabilityProtection) && b.taxFinanced &&
    !b.contributionDependent && b.listedAnnexX && (annexXStates d).contains b.state

/-- How a benefit is coordinated. -/
inductive Coordination where
  /-- Art. 70(3) and (4): provided exclusively in the Member State of residence, under its
      legislation, by and at the expense of the institution of the place of residence; Art. 7 and
      the other chapters of Title III do not apply. -/
  | residenceOnly
  /-- Any other benefit: Art. 7 and the chapters of Title III apply. -/
  | general
  deriving DecidableEq, Repr

/-- Art. 70(3) and (4). -/
def coordination (b : SpecialBenefit) (d : Date) : Coordination :=
  if isSpecial b d then .residenceOnly else .general

/-- Art. 70(4): whether a person residing in `residence` receives the special non-contributory
    cash benefit of `b.state`; `none` when the benefit is not one, and other rules decide. -/
def providedTo (b : SpecialBenefit) (d : Date) (residence : MemberState) : Option Bool :=
  match coordination b d with
  | .residenceOnly => some (residence == b.state)
  | .general => none

/-- Art. 70(2)(c): a benefit not listed in Annex X is never a special non-contributory cash
    benefit, whatever its characteristics. -/
theorem unlisted_not_special (b : SpecialBenefit) (d : Date) (h : b.listedAnnexX = false) :
    isSpecial b d = false := by
  simp [isSpecial, h]

/-- Art. 70(2): listing in Annex X does not suffice (Case C-215/99 Jauch, paragraph 21, on the
    predecessor provision): a contributory benefit is not one. -/
theorem listed_contributory_not_special (b : SpecialBenefit) (d : Date)
    (h : b.contributionDependent = true) : isSpecial b d = false := by
  simp [isSpecial, h]

/-- Art. 70(4): a special non-contributory cash benefit is provided only to persons residing in the
    Member State whose legislation provides it: it is not exported, and Art. 7 does not apply
    (Art. 70(3)). -/
theorem not_exported (b : SpecialBenefit) (d : Date) (residence : MemberState)
    (hs : isSpecial b d = true) (hr : residence ≠ b.state) :
    providedTo b d residence = some false := by
  simp [providedTo, coordination, hs, hr]

/-- Art. 70(4): a person receives only the special non-contributory cash benefits of the Member
    State of residence, at the expense of its institution. -/
theorem provided_only_by_residence (b : SpecialBenefit) (d : Date) (residence : MemberState)
    (h : providedTo b d residence = some true) : b.state = residence := by
  unfold providedTo at h
  split at h
  · simp at h; exact h.symm
  · simp at h

/-- Annex X from 1 November 2026: no Czech or Slovenian benefit is a special non-contributory cash
    benefit any more. -/
theorem annexX_cz_si_deleted (b : SpecialBenefit) (d : Date) (hd : annexXDate ≤ d)
    (hs : b.state = .CZ ∨ b.state = .SI) : isSpecial b d = false := by
  rcases hs with hs | hs <;> simp [isSpecial, annexXStates, hd, annexXFrom, hs]

/-- Annex X before 1 November 2026: Romania had no entry. -/
theorem annexX_ro_before (b : SpecialBenefit) (d : Date) (hd : d < annexXDate)
    (hs : b.state = .RO) : isSpecial b d = false := by
  have : ¬ annexXDate ≤ d := fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hd h')
  simp [isSpecial, annexXStates, this, annexXBefore, hs]

end EuLaw.Social.FamilyBenefits
