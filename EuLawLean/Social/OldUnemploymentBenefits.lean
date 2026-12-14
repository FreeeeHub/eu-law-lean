import EuLawLean.Social.UnemploymentBenefits
import EuLawLean.Social.OldPensionCoordination

/-!
# Unemployment benefits under Regulation (EEC) No 1408/71 (Title III, Chapter 6)

Source: Regulation (EEC) No 1408/71 of the Council of 14 June 1971 on the application of social
security schemes to employed persons, to self-employed persons and to members of their families
moving within the Community, OJ L 149, 5.7.1971, p. 2, ELI
<http://data.europa.eu/eli/reg/1971/1408/oj>, CELEX 31971R1408, Title III, Chapter 6 (Arts. 67
to 71a). Version used: the last consolidated text, `01971R1408-20080707`, retrieved from CELLAR
on 13 December 2026. The text of Arts. 67 to 71 is the base `B` of the consolidation
(Regulation (EC) No 118/97); Art. 71a was inserted by Regulation (EC) No 1606/98 (`M3`). The mark
`M8` (Regulation (EC) No 647/2005) after Art. 69(3) records a deleted paragraph, which is not
modelled. The French text of the same consolidation was compared for Art. 69 and gives the same
reading.

## When the Chapter still applies

`OldPensionCoordination.governing` is reused: between Member States of the Union, Chapter 6
governs claims until 30 April 2010 (Arts. 90(1) and 91 of Regulation (EC) No 883/2004), and it
still governs some relations afterwards (third-country nationals with the United Kingdom,
Switzerland until 31 March 2012, the EEA until EEA Joint Committee Decision No 76/2011). Its
rules are also the old law against which the transitional provisions of 883/2004 were applied,
such as Art. 87(8) for atypical frontier workers until 2020 (`mietheTransition`).

## What is modelled

1. Art. 67: aggregation of periods of insurance or employment completed as an employed person
   (paras 1 and 2), the condition of having completed lastly periods of the kind required under
   the legislation claimed, with the exception of the cases of Art. 71(1)(a)(ii) and (b)(ii),
   computed from the model of Art. 71 (para. 3), and aggregation for the duration of benefits
   (para. 4).
2. Art. 68: the wage of the last employment in the competent State, or the normal wage at the
   place of residence or stay where that employment lasted less than four weeks, and, for a
   wholly unemployed frontier worker paid by the State of residence, the wage of the last
   employment in the State of employment (Case 67/79 Fellinger) (para. 1); members of the family
   residing in another Member State (para. 2).
3. Art. 69: four weeks of availability before departure (para. 1(a)) and registration within
   seven days (para. 1(b)), reusing the model of Art. 64(1)(a) and (b) of 883/2004, whose wording
   is the same; three months of retention, capped by the entitlement and, for a seasonal worker,
   by the end of the season (para. 1(c)); loss of all entitlement on late return (para. 2); once
   between two periods of employment (para. 3).
4. Art. 70: benefits provided by the institution of the State gone to, reimbursed by the
   competent institution, on proof of actual expenditure or by lump sums, other methods or waiver
   by agreement.
5. Art. 71: frontier workers and other employed persons who resided in another Member State,
   partially or wholly unemployed (para. 1), the priority of Art. 69 for workers other than
   frontier workers already paid by the competent institution, and the bar on claims in the State
   of residence (para. 2).
6. Art. 71a: civil servants: Arts. 67 to 70 apply by analogy, Art. 71 does not, and the
   competent State provides.

## Differences from Arts. 61 to 65 of Regulation 883/2004

Proved or shown in the tests, against the previous text of 883/2004 (claims before
2 November 2028, Art. 87b(6)) and the text as amended by Regulation (EU) 2026/2359:
* Aggregation: Art. 67 counts no period of self-employment, so every person entitled under
  Art. 67 is entitled under the previous Art. 61 (`entitled67_imp_current`), not conversely; the
  condition of the last period is the same (`lastCondition_eq_current`).
* Export: three months under Art. 69(1)(c), as under the previous Art. 64(1)(c) without
  extension (`retained69_eq_current`); six months under the new text (`reformed_three_more`);
  Art. 69 has no extension of the period abroad, no exception for a more favourable national law
  on return (`more_favourable_ignored`) and a seasonal limit; Art. 69(3) allows one departure,
  Art. 64(3) a total period (`second_departure_none`).
* Provision: under Art. 70 the State gone to provides and the competent State reimburses; under
  Art. 64(1)(d) the competent institution provides; the cost is borne by the same State
  (`bearer70_competent`).
* Art. 71 and the previous Art. 65 designate the same State except for the atypical frontier
  worker of Case 1/85 Miethe who stays available in the State of last employment
  (`art71_eq_art65_current`, `miethe_jeltes`); the State of residence pays a frontier worker at
  its own expense, without the reimbursement of the previous Art. 65(6) and (7)
  (`frontier_reimbursed_883`).
* Art. 68(1): a frontier worker paid by the State of residence is assessed on the wage of the
  State of employment, as under the previous Art. 62(3) (Fellinger, `fellinger_eq_art62_3`); a
  worker other than a frontier worker who returns to the State of residence and was not employed
  there is assessed on the normal wage of the place of residence under the text, on the wage of
  the competent State under the previous Art. 62(3) (tests).

## Case law

Operative parts read on CELLAR on 13 December 2026:
* Joined Cases 41/79, 121/79 and 796/79 Testa, 19 June 1980, on Art. 69(2) in the wording
  modelled: a worker who returns after the three months may no longer claim benefits from the
  competent State unless the time limit is extended under the second sentence; the grounds add
  that the loss is not limited to the time until the worker is available again, and that the
  extension, a wide discretion, must respect proportionality (`late_return_loses_all`).
* Case 67/79 Fellinger, 28 February 1980, on Art. 68(1) and Art. 71(1)(a)(ii): the institution
  of the State of residence calculates the benefits of a wholly unemployed frontier worker on the
  wage received in the last employment in the State of employment (`basis71`). The grounds
  (para. 6) read the four-week rule as made for the ordinary case of a worker employed in the
  competent State. Case C-201/91 Grisvard and Kreitz, 1 October 1992, adds that the ceilings of
  the State of employment do not apply to that wage (ceilings are national law, not modelled).
* Case 1/85 Miethe, 12 June 1986, on Art. 71(1): a wholly unemployed frontier worker may claim
  benefits only from the State of residence; one who has kept in the State of last employment
  personal and business links giving him a better chance of finding work there is a worker other
  than a frontier worker under Art. 71(1)(b), which the national court alone determines
  (`Unemployed71.atypicalLinks`).
* Case C-443/11 Jeltes, 11 April 2013, on Art. 65 of 883/2004 as amended by Regulation (EC)
  No 988/2009 and Art. 71 of 1408/71 as amended by Regulation (EC) No 592/2008: Art. 65 is not to
  be interpreted in the light of Miethe (point 1); Art. 87(8) of 883/2004 applies to atypical
  frontier workers paid by the State of last employment under Art. 71 (point 3).

## Assumptions (also stated at each definition)

* Art. 67(1) and (2): only periods "completed as an employed person" in another Member State
  count (an input on each period); Art. 67 says nothing of a legislation requiring periods of
  self-employment, which then aggregates nothing.
* Art. 67(3): the exception applies to the claim made in the State of residence by a person in
  the situation of Art. 71(1)(a)(ii) or (b)(ii).
* Art. 68(1): the length of the last employment in the State concerned is an input in weeks; the
  wages of the last employment are the last uninterrupted run of months under that legislation
  (`UnemploymentBenefits.art62Salaries`, reused); the normal wage is an input. Fellinger is
  applied to the frontier workers of Art. 71(1)(a)(ii) only, as its operative part says; the
  workers of Art. 71(1)(b)(ii) keep the text.
* Art. 69(1)(c) and (2): the period of n months ends on the same date n months later, and
  "before the expiry" is read as on or before that date, as the successor module does for
  Art. 64. For a seasonal worker, the period remaining until the end of the season is an input
  in whole months (rounded down). Art. 69(1)(c) has no extension. The
  extension of Art. 69(2), second sentence ("this time limit"), is read as an extension of the
  time limit for return, which keeps the entitlement in the competent State, not of the payment
  abroad. Testa, para. 21 of the grounds, speaks of extending "the three month period laid down
  by Article 69(1)(c)", so a reading under which the payment abroad also continues is possible;
  it is not modelled.
* Art. 69(3): an earlier departure under Art. 69(1) since the last employment is an input.
* Art. 69(2): the months of benefits actually received abroad before a return in time are an
  input (`afterStay69`).
* Art. 71(1)(b)(i): a partially or intermittently unemployed person other than a frontier worker
  is read as remaining available to his employer. For the comparison with Art. 65 of 883/2004, a
  frontier worker continues to reside in the State of residence, and for another worker
  availability in the competent State under Art. 71(1)(b)(i) is matched with not returning to
  the State of residence (`toPerson`).
* Art. 71(1)(b)(ii), third sentence: the period during which a claim under Art. 69 may be made is
  the period of Art. 69(1)(c), if the conditions of Art. 69(1)(a) are met.
* Art. 87(8) of 883/2004 (`mietheTransition`): ten years from 1 May 2010 are read as ending
  before 1 May 2020; whether the situation is unchanged (national law, Jeltes point 3) and the
  date from which a request to switch takes effect are inputs.

Not modelled here: the procedures of Regulation (EEC) No 574/72, which are in
`OldUnemploymentFamilyProcedure` (Arts. 80 to 84) and `OldReimbursements` (Art. 70(2));
national conditions of entitlement, amounts and durations (inputs); Annexes; the paragraph
deleted after Art. 69(3); the extension of the payment abroad (see above); Art. 1(b) (definition
of frontier worker, an input).
-/

namespace EuLaw.Social.OldUnemploymentBenefits

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social.UnemploymentBenefits

/-! ## When the Chapter applies -/

/-- Arts. 90(1) and 91 of Regulation 883/2004, through `OldPensionCoordination.governing`:
    whether Title III, Chapter 6, of 1408/71 governs a claim in a relation on a date. -/
def governs (f : OldPensionCoordination.Framework) (d : Date) : Bool :=
  OldPensionCoordination.governing f d == .reg1408

/-! ## Unemployed persons who resided in another Member State (Arts. 71 and 71a) -/

/-- Art. 71(1)(b): where a wholly unemployed person other than a frontier worker makes himself
    available. -/
inductive Availability where
  /-- Art. 71(1)(b)(i): remains available to his employer or to the employment services in the
      competent State. -/
  | competentState
  /-- Art. 71(1)(b)(ii): makes himself available to the employment services of the State of
      residence, or returns there. -/
  | residenceState
  deriving DecidableEq, Repr

/-- An unemployed person formerly employed who, during his last employment, resided in a Member
    State other than the competent State (Art. 71(1)). -/
structure Unemployed71 where
  residence : MemberState
  /-- The competent State during the last employment. -/
  competent : MemberState
  kind : Unemployment
  /-- Art. 1(b): frontier worker (an input). -/
  frontierWorker : Bool
  /-- Case 1/85 Miethe: a wholly unemployed frontier worker who kept in the State of last
      employment personal and business links giving him a better chance of finding work there,
      as determined by the national court. -/
  atypicalLinks : Bool := false
  /-- Art. 71(1)(b): where a person other than a frontier worker makes himself available. -/
  availableIn : Availability := .residenceState
  /-- Art. 71(1)(b)(ii), second sentence: has become entitled to benefits at the expense of the
      competent institution of the State to whose legislation he was last subject. -/
  paidByCompetent : Bool := false
  /-- Art. 71a: covered by a special unemployment scheme for civil servants. -/
  civilServant : Bool := false
  deriving Repr

/-- The provision that governs the person. -/
inductive Provision71 where
  /-- Art. 71(1)(a)(i): frontier worker partially or intermittently unemployed. -/
  | aI
  /-- Art. 71(1)(a)(ii): frontier worker wholly unemployed. -/
  | aII
  /-- Art. 71(1)(b)(i): other worker who remains available in the competent State. -/
  | bI
  /-- Art. 71(1)(b)(ii): other worker wholly unemployed, available in the State of residence. -/
  | bII
  /-- Art. 71a(2): civil servant; Section 3 (Art. 71) does not apply. -/
  | civil
  deriving DecidableEq, Repr

/-- Art. 71(1) and Art. 71a(2): the provision applied. Miethe: a frontier worker with
    `atypicalLinks` is treated as a worker other than a frontier worker. Assumption: a partially
    or intermittently unemployed worker other than a frontier worker remains available to his
    employer (Art. 71(1)(b)(i)). -/
def provision71 (u : Unemployed71) : Provision71 :=
  if u.civilServant then .civil
  else if u.frontierWorker && !u.atypicalLinks then
    match u.kind with
    | .partially => .aI
    | .wholly => .aII
  else
    match u.kind, u.availableIn with
    | .partially, _ => .bI
    | .wholly, .competentState => .bI
    | .wholly, .residenceState => .bII

/-- Art. 71(1) and Art. 71a(2): the Member State whose legislation applies and whose institution
    provides the benefits. In every case that institution bears the cost: the competent
    institution in Art. 71(1)(a)(i) and (b)(i) and Art. 71a(2) ("at its expense"), the institution
    of the place of residence "at its own expense" in Art. 71(1)(a)(ii) and (b)(ii). Art. 71 has
    no reimbursement. -/
def state71 (u : Unemployed71) : MemberState :=
  match provision71 u with
  | .aI | .bI | .civil => u.competent
  | .aII | .bII => u.residence

/-- Art. 67(3): the cases of Art. 71(1)(a)(ii) and (b)(ii), where the condition of the last
    period does not apply. -/
def art67Exception (u : Unemployed71) : Bool :=
  provision71 u == .aII || provision71 u == .bII

/-- Art. 71(2): no claim under the legislation of the State of residence while the person is
    entitled under Art. 71(1)(a)(i) or (b)(i). -/
def barredInResidence (u : Unemployed71) : Bool :=
  provision71 u == .aI || provision71 u == .bI

/-- The same person seen by the previous Art. 65 of Regulation 883/2004 (`unemploymentState`),
    for a claim made on `d`. Assumption: a frontier worker continues to reside in the State of
    residence; for another worker, availability in the competent State under Art. 71(1)(b)(i) is
    matched with not returning to the State of residence. -/
def toPerson (u : Unemployed71) (d : Date) : UnemployedPerson :=
  { date := d, residence := u.residence, competent := u.competent, kind := u.kind,
    frontierWorker := u.frontierWorker,
    inResidence := u.frontierWorker || u.availableIn == .residenceState }

/-! ### Theorems on Arts. 71 and 71a -/

/-- Art. 67(3) with Art. 71: the condition of the last period is waived exactly when the State of
    residence provides the benefits. -/
theorem exception_iff_residence (u : Unemployed71) (h : u.residence ≠ u.competent) :
    art67Exception u = true ↔ state71 u = u.residence := by
  unfold art67Exception state71
  cases provision71 u <;> simp [Ne.symm h]

/-- Art. 71(2): a person barred from claiming in the State of residence is paid by the competent
    State. -/
theorem barred_competent (u : Unemployed71) (h : barredInResidence u = true) :
    state71 u = u.competent := by
  unfold barredInResidence at h
  unfold state71
  cases hp : provision71 u <;> simp_all

/-- Art. 71a(2): a civil servant is paid by the competent State, partially or wholly
    unemployed, and Art. 67(3) has no exception for him. -/
theorem civil_servant_competent (u : Unemployed71) (h : u.civilServant = true) :
    state71 u = u.competent ∧ art67Exception u = false := by
  simp [state71, art67Exception, provision71, h]

/-- Art. 71(1) against the previous Art. 65 of 883/2004 (Art. 65(1), (2) and (5)(a)): for an
    employed person who is not a civil servant, both designate the same State, except for the
    atypical frontier worker of Miethe who stays available in the competent State. -/
theorem art71_eq_art65_current (u : Unemployed71) (d : Date) (hc : u.civilServant = false)
    (hv : art65Version (toPerson u d) = .current)
    (hm : ¬ (u.frontierWorker = true ∧ u.atypicalLinks = true ∧ u.kind = .wholly ∧
      u.availableIn = .competentState)) :
    state71 u = unemploymentState (toPerson u d) := by
  obtain ⟨res, comp, kind, fw, al, av, pc, cs⟩ := u
  unfold state71 provision71 unemploymentState
  rw [hv]
  simp only [toPerson]
  simp only at hc hm
  subst hc
  cases kind <;> cases fw <;> cases al <;> cases av <;> simp_all

/-- Case 1/85 Miethe and Case C-443/11 Jeltes, point 1: an atypical frontier worker, wholly
    unemployed, who stays available in the State of last employment is paid by that State under
    Art. 71(1)(b)(i), by the State of residence under the previous Art. 65 of 883/2004. -/
theorem miethe_jeltes (u : Unemployed71) (d : Date) (hc : u.civilServant = false)
    (hf : u.frontierWorker = true) (ha : u.atypicalLinks = true) (hk : u.kind = .wholly)
    (hav : u.availableIn = .competentState) (hv : art65Version (toPerson u d) = .current) :
    state71 u = u.competent ∧ unemploymentState (toPerson u d) = u.residence := by
  refine ⟨by simp [state71, provision71, hc, hf, ha, hk, hav], ?_⟩
  unfold unemploymentState
  rw [hv]
  simp [toPerson, hk, hf]

/-- Art. 71(1)(a)(ii) against the previous Art. 65(5) to (7) of 883/2004: a wholly unemployed
    frontier worker is paid by the State of residence in both, at its own expense under 1408/71,
    with at least three months reimbursed by the competent State under 883/2004. -/
theorem frontier_reimbursed_883 (u : Unemployed71) (d : Date) (hc : u.civilServant = false)
    (hf : u.frontierWorker = true) (ha : u.atypicalLinks = false) (hk : u.kind = .wholly)
    (hr : u.residence ≠ u.competent) (hv : art65Version (toPerson u d) = .current) :
    state71 u = u.residence ∧ 3 ≤ reimbursementMonths (toPerson u d) := by
  refine ⟨by simp [state71, provision71, hc, hf, ha, hk], ?_⟩
  unfold reimbursementMonths unemploymentState
  rw [hv]
  simp only [toPerson, hk, hf, Bool.true_or, ↓reduceIte, Bool.true_and, Bool.false_eq_true]
  simp [hr]

/-- Art. 87(8) of 883/2004, as interpreted in Case C-443/11 Jeltes, point 3: an atypical frontier
    worker who received benefits from the State of last employment under Art. 71 keeps that
    legislation while the situation remains unchanged (national law, an input), for at most ten
    years from 1 May 2010 (assumption: dates before 1 May 2020), unless a request to be subject to
    883/2004 has taken effect. -/
def mietheTransition (unchanged : Bool) (switchFrom : Option Date) (d : Date) : Bool :=
  unchanged && decide (d < ⟨2020, 5, 1⟩) &&
    match switchFrom with
    | some s => decide (d < s)
    | none => true

/-! ## Aggregation of periods (Art. 67) -/

/-- A period, reusing `UnemploymentBenefits.Spell`, with whether it was completed as an employed
    person (Art. 67(1) and (2)). -/
structure Period67 where
  spell : Spell
  asEmployed : Bool := true
  deriving DecidableEq, Repr

/-- Art. 67(1) and (2): whether a period counts for the institution of `aggregator`. Periods of
    the other Member States count only if completed as an employed person: where the legislation
    requires periods of insurance (para. 1), periods of insurance, and periods of employment that
    would have been periods of insurance under it; where it requires periods of employment
    (para. 2), periods of insurance or employment. Assumption: a legislation requiring periods of
    self-employment aggregates nothing under Art. 67. Periods of `aggregator` count as its
    legislation says. -/
def counts67 (aggregator : MemberState) (required : PeriodKind) (p : Period67) : Bool :=
  if p.spell.state = aggregator then p.spell.countsForUnemployment
  else
    p.asEmployed &&
      match required, p.spell.kind with
      | .insurance, .insurance => true
      | .insurance, .employment => p.spell.insuranceEquivalent
      | .employment, .insurance => true
      | .employment, .employment => true
      | _, _ => false

/-- Art. 67(1) and (2): the months taken into account with aggregation. -/
def aggregated67 (aggregator : MemberState) (required : PeriodKind) (ps : List Period67) : Nat :=
  total ((ps.filter (counts67 aggregator required)).map (·.spell.months))

/-- A claim for unemployment benefits under Art. 67. -/
structure Claim67 where
  /-- The competent State, under whose legislation the benefits are claimed. -/
  claimedIn : MemberState
  /-- The periods completed, most recent first. -/
  career : List Period67
  required : PeriodKind
  /-- The qualifying period of the legislation, in months (an input). -/
  qualifyingMonths : Nat
  /-- Art. 67(3): the claimant's situation under Art. 71, if any (assumption: the claim is made
      in the State of residence). -/
  art71 : Option Unemployed71 := none
  deriving Repr

/-- Art. 67(3): the exception for the cases of Art. 71(1)(a)(ii) and (b)(ii), for the claim made
    in the State of residence, whose institution provides the benefits in those cases. -/
def exception67 (c : Claim67) : Bool :=
  match c.art71 with
  | some u => art67Exception u && c.claimedIn == u.residence
  | none => false

/-- Art. 67(3): the condition of having completed lastly, under the legislation claimed, periods
    of the kind it requires, except in the cases of Art. 71(1)(a)(ii) and (b)(ii). -/
def lastCondition67 (c : Claim67) : Bool :=
  exception67 c ||
    match c.career with
    | [] => false
    | p :: _ => p.spell.state == c.claimedIn && p.spell.kind == c.required

/-- Entitlement as to the qualifying period: under the legislation alone, or with aggregation
    where Art. 67(3) allows it ("to the extent necessary"). -/
def entitled67 (c : Claim67) : Bool :=
  decide (c.qualifyingMonths ≤ ownMonths c.claimedIn (c.career.map (·.spell))) ||
    (lastCondition67 c &&
      decide (c.qualifyingMonths ≤ aggregated67 c.claimedIn c.required c.career))

/-- Art. 67(4): where the duration of benefits depends on the periods, aggregation applies to it
    too. `duration` is the national rule (an input). -/
def duration67 (duration : Nat → Nat) (c : Claim67) : Nat :=
  duration (if lastCondition67 c then aggregated67 c.claimedIn c.required c.career
    else ownMonths c.claimedIn (c.career.map (·.spell)))

/-- The same claim under the previous Art. 61 of 883/2004, made on `d`. -/
def toClaim (c : Claim67) (d : Date) : Claim :=
  { claimDate := d, claimedIn := c.claimedIn, career := c.career.map (·.spell),
    required := c.required, qualifyingMonths := c.qualifyingMonths,
    art65Case := exception67 c }

/-! ### Theorems on Art. 67 -/

theorem counts67_imp (m : MemberState) (req : PeriodKind) (p : Period67)
    (h : counts67 m req p = true) : counts .current m req p.spell = true := by
  unfold counts67 at h
  unfold counts
  by_cases hs : p.spell.state = m
  · simp_all
  · simp only [hs, ↓reduceIte, Bool.and_eq_true] at h ⊢
    cases req <;> cases hk : p.spell.kind <;> simp_all

theorem ownMonths_le_aggregated67 (m : MemberState) (req : PeriodKind) :
    ∀ ps : List Period67, ownMonths m (ps.map (·.spell)) ≤ aggregated67 m req ps
  | [] => by simp [ownMonths, aggregated67, total]
  | p :: rest => by
    have ih := ownMonths_le_aggregated67 m req rest
    unfold ownMonths aggregated67 at *
    by_cases hs : p.spell.state = m
    · by_cases hc : p.spell.countsForUnemployment = true
      · simp [hs, hc, counts67, total] at ih ⊢; omega
      · simp [hs, hc, counts67] at ih ⊢; omega
    · have : (p.spell.state == m) = false := by simp [hs]
      simp only [List.map_cons, List.filter_cons, this, Bool.false_and, Bool.false_eq_true,
        ↓reduceIte]
      split
      · simp only [List.map_cons, total]; omega
      · exact ih

/-- Art. 67 against the previous Art. 61(1) of 883/2004: aggregation under 1408/71 never counts
    more months, since periods of self-employment and periods completed as a self-employed person
    do not count. -/
theorem aggregated67_le_current (m : MemberState) (req : PeriodKind) :
    ∀ ps : List Period67, aggregated67 m req ps ≤ aggregatedMonths .current m req (ps.map (·.spell))
  | [] => by simp [aggregated67, aggregatedMonths, total]
  | p :: rest => by
    have ih := aggregated67_le_current m req rest
    unfold aggregated67 aggregatedMonths at *
    by_cases h1 : counts67 m req p = true
    · have h2 := counts67_imp m req p h1
      simp only [List.map_cons, List.filter_cons, h1, h2, ↓reduceIte, total]
      omega
    · simp only [Bool.not_eq_true] at h1
      simp only [List.map_cons, List.filter_cons, h1, Bool.false_eq_true, ↓reduceIte]
      split
      · simp only [List.map_cons, total]; omega
      · exact ih

/-- Art. 67(3) against the previous Art. 61(2) of 883/2004: the condition of the last period is
    the same, the cases of Art. 71(1)(a)(ii) and (b)(ii) standing for those of Art. 65(5)(a). -/
theorem lastCondition_eq_current (c : Claim67) (d : Date)
    (hv : chapterVersion d = .current) :
    aggregationAllowed (toClaim c d) = lastCondition67 c := by
  simp only [aggregationAllowed, toClaim, hv, lastCondition67]
  cases c.career <;> simp

/-- Arts. 67(1) to (3) against the previous Art. 61 of 883/2004: a person entitled under 1408/71
    is entitled under 883/2004; the tests show that the converse fails. -/
theorem entitled67_imp_current (c : Claim67) (d : Date) (hv : chapterVersion d = .current)
    (h : entitled67 c = true) : entitled (toClaim c d) = true := by
  have hc : competentState (toClaim c d) = c.claimedIn := by
    simp [competentState, toClaim, hv]
  have hl := lastCondition_eq_current c d hv
  have hle := aggregated67_le_current c.claimedIn c.required c.career
  unfold entitled67 at h
  unfold entitled
  rw [hc, hl]
  simp only [Bool.or_eq_true, decide_eq_true_eq, Bool.and_eq_true] at h ⊢
  have hcar : (toClaim c d).career = c.career.map (·.spell) := rfl
  have hq : (toClaim c d).qualifyingMonths = c.qualifyingMonths := rfl
  have hreq : (toClaim c d).required = c.required := rfl
  have hd : (toClaim c d).claimDate = d := rfl
  rw [hcar, hq, hreq, hd, hv]
  rcases h with h | ⟨hl', hq'⟩
  · exact Or.inl h
  · exact Or.inr ⟨hl', by omega⟩

/-- Art. 67(4): with a national duration that grows with the periods, aggregation never shortens
    the duration of benefits. -/
theorem duration67_ge (duration : Nat → Nat) (hmono : ∀ a b, a ≤ b → duration a ≤ duration b)
    (c : Claim67) : duration (ownMonths c.claimedIn (c.career.map (·.spell))) ≤
      duration67 duration c := by
  unfold duration67
  split
  · exact hmono _ _ (ownMonths_le_aggregated67 _ _ _)
  · exact Nat.le_refl _

/-! ## Calculation of benefits (Art. 68) -/

/-- Art. 68(1): the basis of calculation. -/
inductive Basis68 where
  /-- The wages of the last employment in the State concerned. -/
  | lastWages (wages : List Nat)
  /-- The normal wage, at the place of residence or stay, for an employment equivalent or
      similar to the last employment in another Member State. -/
  | normalWage (wage : Nat)
  deriving DecidableEq, Repr

/-- Art. 68(1): an institution whose legislation calculates benefits on the previous wage takes
    into account exclusively the wage of the last employment in its territory
    (`art62Salaries`, reused, over a reference period of `referenceMonths` months), or, if that
    employment lasted less than four weeks (`weeksInLastEmployment`, an input), the normal wage
    (`normalWage`, an input). -/
def basis68 (st : MemberState) (referenceMonths : Nat) (months : List PayMonth)
    (weeksInLastEmployment normalWage : Nat) : Basis68 :=
  if weeksInLastEmployment < 4 then .normalWage normalWage
  else .lastWages (art62Salaries st referenceMonths months)

/-- Art. 68(1) with Art. 71, as interpreted in Case 67/79 Fellinger: the institution of the State
    of residence calculates the benefits of a wholly unemployed frontier worker
    (Art. 71(1)(a)(ii)) on the wage of his last employment in the State of employment, although
    he never worked in its territory. In the other cases, the institution that provides the
    benefits (`state71`) applies Art. 68(1) to the employment in its territory
    (`weeksInLastEmployment` there). -/
def basis71 (u : Unemployed71) (referenceMonths : Nat) (months : List PayMonth)
    (weeksInLastEmployment normalWage : Nat) : Basis68 :=
  if provision71 u == .aII then .lastWages (art62Salaries u.competent referenceMonths months)
  else basis68 (state71 u) referenceMonths months weeksInLastEmployment normalWage

/-- A member of the family, for Art. 68(2). -/
structure Relative where
  residence : MemberState
  /-- In the State of residence of the member, another person is entitled to unemployment
      benefits calculated taking this member into account. -/
  countedForAnother : Bool := false
  deriving DecidableEq, Repr

/-- Art. 68(2): the members of the family taken into account by the institution of `competent`:
    those residing in another Member State count as though they resided in the competent State,
    unless another person is entitled to unemployment benefits for them in their State of
    residence. -/
def family68 (competent : MemberState) (ms : List Relative) : Nat :=
  (ms.filter fun m => m.residence == competent || !m.countedForAnother).length

/-- Art. 68(1): an employment of less than four weeks in the State concerned gives the normal
    wage, whatever the wages received. -/
theorem short_employment_normal (st : MemberState) (n : Nat) (months : List PayMonth)
    (w wage : Nat) (h : w < 4) : basis68 st n months w wage = .normalWage wage := by
  simp [basis68, h]

/-- Art. 68(1): otherwise every wage taken into account was received in the State concerned. -/
theorem lastWages_state (st : MemberState) (n : Nat) (months : List PayMonth) (w wage : Nat)
    (ws : List Nat) (h : basis68 st n months w wage = .lastWages ws) :
    ws = art62Salaries st n months ∧ 4 ≤ w := by
  unfold basis68 at h
  split at h
  · simp at h
  · simp only [Basis68.lastWages.injEq] at h
    exact ⟨h.symm, by omega⟩

/-- Art. 68(1) and Fellinger against the previous Art. 62(3) of 883/2004: a wholly unemployed
    frontier worker paid by the State of residence is assessed on the same wages under both
    Regulations, those of his last employment in the State of employment. -/
theorem fellinger_eq_art62_3 (u : Unemployed71) (d : Date) (n : Nat) (months : List PayMonth)
    (w wage : Nat) (hp : provision71 u = .aII) (hr : u.residence ≠ u.competent)
    (hv : art65Version (toPerson u d) = .current) :
    basis71 u n months w wage = .lastWages (basisSalaries (toPerson u d) n months) := by
  have hf : u.kind = .wholly ∧ u.frontierWorker = true := by
    revert hp
    cases hc : u.civilServant <;> cases hf : u.frontierWorker <;> cases ha : u.atypicalLinks <;>
      cases hk : u.kind <;> cases hav : u.availableIn <;> simp [provision71, hc, hf, ha, hk, hav]
  unfold basisSalaries art62_3 unemploymentState
  rw [hv]
  simp [basis71, hp, toPerson, hf.1, hf.2, hr]

/-- Art. 68(2): where nobody else is entitled for them, every member counts, wherever he
    resides. -/
theorem family68_all (competent : MemberState) (ms : List Relative)
    (h : ∀ m ∈ ms, m.countedForAnother = false) : family68 competent ms = ms.length := by
  unfold family68
  rw [List.filter_eq_self.mpr]
  intro m hm
  simp [h m hm]

/-! ## Unemployed persons going to another Member State (Arts. 69 and 70) -/

/-- A wholly unemployed person, entitled under the legislation of the competent State, who goes
    to another Member State to seek work (Art. 69(1)). The fields of `JobSearch` used are those
    of Art. 69: `weeksAvailable` and `earlyDepartureAuthorised` (para. 1(a)), `ceased`,
    `registered` and `registrationDelayExtended` (para. 1(b)), `remainingMonths` (para. 1(c)),
    `returnDate` and `lateReturnAllowed` (para. 2, second sentence: the extension of the time
    limit). The fields `extensionMonths`, `alreadyRetainedMonths`, `totalExtensionMonths`,
    `moreFavourableTotal` and `moreFavourableReturn` have no counterpart in Art. 69 and are
    ignored. -/
structure JobSearch69 where
  search : JobSearch
  /-- Art. 69(1)(c), second sentence: for a seasonal worker, the period remaining until the end
      of the season for which he was engaged, from the date he ceased to be available, in whole
      months (an input, rounded down). -/
  seasonMonths : Option Nat := none
  /-- Art. 69(3): Art. 69(1) was already invoked since the last period of employment. -/
  alreadyInvoked : Bool := false
  deriving Repr

/-- Art. 69(1)(c) and (3): the months for which the entitlement continues: three, never more
    than the remaining entitlement under the legislation of the competent State nor, for a
    seasonal worker, than the period remaining until the end of the season; none if Art. 69(1)
    was already invoked since the last period of employment. No extension. -/
def retained69 (j : JobSearch69) : Nat :=
  if j.alreadyInvoked then 0
  else min (min 3 j.search.remainingMonths) (j.seasonMonths.getD 3)

/-- Art. 69(1)(c): the date on which the period ends: the same date `retained69` months after
    the person ceased to be available (assumption). -/
def end69 (j : JobSearch69) : Date := j.search.ceased.addMonths (retained69 j)

/-- Art. 69(1): the months of benefits provided in the States gone to (Art. 70(1)); none if the
    four weeks of Art. 69(1)(a) were not completed and no earlier departure was authorised
    (`departureAllowed`, reused). Benefits run from `benefitsFrom` (reused: Art. 69(1)(b)). -/
def exported69 (j : JobSearch69) : Nat :=
  if departureAllowed j.search then retained69 j else 0

/-- Art. 69(2): the person keeps the entitlement under the legislation of the competent State if
    he returns before the expiry of the period (read as on or before `end69`), or if the competent
    services extended the time limit. There is no exception for a more favourable national
    legislation. -/
def keeps69 (j : JobSearch69) : Bool :=
  j.search.lateReturnAllowed ||
    match j.search.returnDate with
    | some r => decide (r ≤ end69 j)
    | none => false

/-- Art. 69(2) and Testa: the months of entitlement left in the competent State after the stay,
    where `received` months of benefits were received abroad (an input, at most `exported69`):
    the rest of the entitlement on a return in time, nothing otherwise ("all entitlement"). -/
def afterStay69 (j : JobSearch69) (received : Nat) : Nat :=
  if keeps69 j then j.search.remainingMonths - min received (exported69 j) else 0

/-- Art. 70(2) and (3): how the competent institution reimburses. -/
inductive Reimbursement70 where
  /-- Art. 70(2): on proof of actual expenditure. -/
  | actualExpenditure
  /-- Art. 70(2): by lump sum payments. -/
  | lumpSum (amount : Nat)
  /-- Art. 70(3): another method agreed between Member States or competent authorities. -/
  | otherMethod (amount : Nat)
  /-- Art. 70(3): all reimbursement waived. -/
  | waived
  deriving DecidableEq, Repr

/-- A stay under Art. 69, for Art. 70. -/
structure Stay70 where
  /-- The Member State to whose legislation the person was subject at the time of his last
      employment. -/
  competent : MemberState
  /-- The Member State gone to. -/
  goneTo : MemberState
  method : Reimbursement70 := .actualExpenditure
  deriving Repr

/-- Art. 70(1): the benefits are provided by the institution of each State gone to. -/
def provider70 (s : Stay70) : MemberState := s.goneTo

/-- Art. 70(1) to (3): the amount the competent institution reimburses for benefits of `actual`
    actually provided. -/
def reimbursed70 (s : Stay70) (actual : Nat) : Nat :=
  match s.method with
  | .actualExpenditure => actual
  | .lumpSum a | .otherMethod a => a
  | .waived => 0

/-- Art. 70(1) and (3): the Member State that bears the cost: the competent State, unless the
    reimbursement is waived. -/
def bearer70 (s : Stay70) : MemberState :=
  if s.method == .waived then s.goneTo else s.competent

/-! ### Theorems on Arts. 69 and 70 -/

/-- Art. 69(1)(c): never more than three months, nor more than the remaining entitlement. -/
theorem retained69_le (j : JobSearch69) :
    retained69 j ≤ 3 ∧ retained69 j ≤ j.search.remainingMonths := by
  unfold retained69
  split <;> omega

/-- Art. 69(1)(c), second sentence: for a seasonal worker the period never runs beyond the end
    of the season. -/
theorem retained69_season (j : JobSearch69) (m : Nat) (h : j.seasonMonths = some m) :
    retained69 j ≤ m := by
  unfold retained69
  simp only [h, Option.getD_some]
  split <;> omega

/-- Art. 69(3): Art. 69(1) can be invoked only once between two periods of employment. -/
theorem second_departure_none (j : JobSearch69) (h : j.alreadyInvoked = true) :
    exported69 j = 0 := by
  simp [exported69, retained69, h]

/-- Art. 69(2) and Testa: a person who returns after the expiry of the period, without an
    extension of the time limit, loses all entitlement in the competent State, whatever remained
    under its legislation. -/
theorem late_return_loses_all (j : JobSearch69) (r : Date) (hr : j.search.returnDate = some r)
    (hlate : end69 j < r) (hl : j.search.lateReturnAllowed = false) (received : Nat) :
    afterStay69 j received = 0 := by
  have : ¬ r ≤ end69 j := fun h => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlate h)
  simp [afterStay69, keeps69, hr, hl, this]

/-- Art. 69(2) against Art. 64(2) of 883/2004: on a late return without extension, a more
    favourable national legislation keeps the entitlement under 883/2004, not under 1408/71. -/
theorem more_favourable_ignored (j : JobSearch69) (r : Date)
    (hr : j.search.returnDate = some r) (hlate : end69 j < r)
    (hl : j.search.lateReturnAllowed = false) (hf : j.search.moreFavourableReturn = true) :
    keeps69 j = false ∧ keepsEntitlement j.search = true := by
  have : ¬ r ≤ end69 j := fun h => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlate h)
  simp [keeps69, keepsEntitlement, hr, hl, hf, this]

/-- Art. 69(1)(c) against the previous Art. 64(1)(c) and (3) of 883/2004: for a first departure
    without extension, outside seasonal work, the entitlement is retained for the same number of
    months. -/
theorem retained69_eq_current (j : JobSearch69) (hv : chapterVersion j.search.claimDate = .current)
    (he : j.search.extensionMonths = 0) (hi : j.alreadyInvoked = false)
    (hs : j.seasonMonths = none) (ha : j.search.alreadyRetainedMonths = 0) :
    retained69 j = retainedMonths j.search := by
  have hv' : versionOn j.search.claimDate = .current := hv
  simp only [retained69, hi, hs, Option.getD_none, retainedMonths, periodMonths, exportMonths,
    exportMaxMonths, hv', hv, he, ha, totalCap, Bool.false_eq_true, ↓reduceIte]
  split <;> omega

/-- Art. 69(1)(c) against Art. 64(1)(c) of 883/2004 as amended by Regulation (EU) 2026/2359: a
    person with at least six months of entitlement left retains it for at least three more
    months under the new text. -/
theorem reformed_three_more (j : JobSearch69)
    (hv : chapterVersion j.search.claimDate = .reformed) (hr : 6 ≤ j.search.remainingMonths)
    (ha : j.search.alreadyRetainedMonths = 0) : retained69 j + 3 ≤ retainedMonths j.search := by
  have h6 := reformed_six j.search hv hr ha
  have h3 := (retained69_le j).1
  omega

/-- Art. 70(1) and (3) against Art. 64(1)(d) of 883/2004: the State gone to provides the
    benefits, but, unless the reimbursement is waived, the competent State bears their cost, as
    under 883/2004, where it also provides them. -/
theorem bearer70_competent (s : Stay70) (h : s.method ≠ .waived) : bearer70 s = s.competent := by
  simp [bearer70, h]

/-- Art. 70(3): with a waiver, the State gone to bears the cost and nothing is reimbursed. -/
theorem waived_nothing (s : Stay70) (actual : Nat) (h : s.method = .waived) :
    reimbursed70 s actual = 0 ∧ bearer70 s = s.goneTo := by
  simp [reimbursed70, bearer70, h]

/-! ## Art. 69 for workers other than frontier workers (Art. 71(1)(b)(ii)) -/

/-- Art. 71(1)(b)(ii), second and third sentences: a worker other than a frontier worker who has
    become entitled to benefits at the expense of the competent institution receives benefits
    under Art. 69 first; benefits of the State of residence are suspended for the months during
    which he may claim under Art. 69 (the literal text: the months of `exported69`). The Court
    reads it more narrowly: the suspension applies only where the conditions of Art. 69 were
    actually fulfilled and benefits were actually received in the last State (Case C-102/91
    Knoch, point 6), which `OldUnemploymentFamilyProcedure.suspended84` models; this function is
    an upper bound of that reading. -/
def suspended71 (u : Unemployed71) (j : JobSearch69) : Nat :=
  if provision71 u == .bII && u.paidByCompetent then exported69 j else 0

/-- Art. 71(1)(b)(ii): the suspension never exceeds three months. -/
theorem suspended71_le (u : Unemployed71) (j : JobSearch69) : suspended71 u j ≤ 3 := by
  have h := (retained69_le j).1
  unfold suspended71 exported69
  split
  · split <;> omega
  · omega

end EuLaw.Social.OldUnemploymentBenefits
