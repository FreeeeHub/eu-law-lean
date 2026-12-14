import EuLawLean.Social.AccidentsAtWork
import EuLawLean.Social.OldPensionCoordination

/-!
# Accidents at work, occupational diseases and death grants under Regulation (EEC) No 1408/71

Title III, Chapter 4 (accidents at work and occupational diseases, Arts. 52 to 63a) and
Chapter 5 (death grants, Arts. 64 to 66a).

Source: Regulation (EEC) No 1408/71 of the Council of 14 June 1971 on the application of social
security schemes to employed persons, to self-employed persons and to members of their families
moving within the Community, ELI <http://data.europa.eu/eli/reg/1971/1408/oj>, CELEX 31971R1408.
Version used: the last consolidated text, `01971R1408-20080707`, retrieved from CELLAR on
12 December 2026 (`01971R1408-20100501` only records the repeal). The text of both Chapters is
the one of Regulation (EC) No 118/97 (the base `B` of the consolidation), with Arts. 63a and 66a
inserted by Regulation (EC) No 307/1999 (`M4`). The French text of the same consolidation was
compared article by article. Art. 55(1)(ii) of the English text says "place of say", a slip for
"place of stay" (French: "lieu de séjour"). The language versions of Art. 61(6)(2) differ: the
English text says "account having been taken of the provisions of paragraph 5", the French text
"nonobstant les dispositions du paragraphe 5"; both are read as meaning that condition (2) is
judged with paragraph 5 applied, and the condition is an input.

When Regulation 1408/71 still governs a relation (between Member States until 30 April 2010,
Switzerland until 31 March 2012, third-country nationals and other agreements) is decided by
`OldPensionCoordination.governing`, reused here (`benefitsInKindOn`).

## What is modelled

1. Arts. 52 to 55: for a situation (competent State, State of residence, State where the benefits
   in kind are provided, purpose, authorisations), whether there is a right to benefits in kind,
   which institution provides them, under which legislation, at whose expense, and which
   legislation governs their duration (Art. 55(1)(i)); the grounds on which the authorisations of
   Art. 55(1)(b) and (c) may not be refused (Art. 55(2)); cash benefits (Arts. 52(b), 53 and
   55(1)(ii), reusing `AccidentsAtWork.cashBenefits`).
2. Art. 56: accidents while travelling deemed to occur in the competent State.
3. Art. 57: the single legislation (para. 1, reusing `AccidentsAtWork.art38State`), the conditions
   of first diagnosis, of time limit after the last activity and of duration of the activity
   (paras 2 to 4), and the division of the cost of sclerogenic pneumoconiosis and of diseases
   listed by the Council (paras 5 and 6).
4. Art. 58: average and standard earnings (paras 1 and 2, reusing `AccidentsAtWork.averageIncome`)
   and members of the family residing in another Member State (para. 3).
5. Art. 59: costs of transport (reusing `AccidentsAtWork.transportCostsMet` and
   `bodyTransportCostsMet`; the text is the same as Art. 37 of Regulation 883/2004).
6. Art. 60: aggravation of an occupational disease, points (a), (b) and (d) of para. 1 (reusing
   `AccidentsAtWork.aggravationPayments`), point (c) for sclerogenic pneumoconiosis, and para. 2
   where the cost was divided under Art. 57(5).
7. Art. 61: no insurance against accidents at work at the place (para. 1), the employer's medical
   service (para. 2), employer's liability schemes (para. 3), schemes which are not compulsory
   insurance (para. 4), earlier and later accidents (paras 5 and 6).
8. Art. 62: the scheme applied where the State of stay or residence has several (para. 1) and the
   maximum period of benefits (para. 2).
9. Art. 63: reimbursement of benefits in kind provided under Arts. 52 and 55(1), reusing
   `AccidentsAtWork.reimbursement`.
10. Arts. 63a and 66a: students, by analogy.
11. Arts. 64 to 66: aggregation for death grants, death or residence of the person entitled in
    another Member State (reusing `AccidentsAtWork.art42Met`), death of a pensioner (reusing
    `AccidentsAtWork.art43Met`).

## Comparison with Arts. 36 to 43 of Regulation 883/2004

Same result, proved: for benefits in kind, under the literal reading of Art. 36(2) of 883/2004,
who provides them, under which legislation and at whose expense, in every case except a return or
transfer of residence after entitlement without authorisation (`cores_agree`; the duration rule
of Art. 55(1)(i) is a separate difference, below); cash benefits; Art. 38 for the designation of
a single legislation; average earnings; transport; Art. 39 for points (a), (b) and (d) of
Art. 60(1) (`art60_b_eq_art39`); Art. 40(3) for later accidents (`art61_6_eq_art40_3`);
reimbursement (`art63_eq_art41`); death grants for persons other than pensioners
(`art65_eq_art42`).

Differences, proved or shown by counterexample:
* Art. 55(1)(b): a person who returns to or transfers his residence to another Member State after
  becoming entitled to benefits needs an authorisation, which may be refused only on grounds of
  health or treatment; under Regulation 883/2004 residence gives the right without authorisation
  (`move_needs_authorisation`).
* Art. 55(2), second subparagraph: the authorisation for treatment may not be refused where the
  treatment cannot be given at all in the State of residence; Art. 36(2a) of 883/2004 compels it
  also where it cannot be given there in a medically justifiable time (`art55_within_art36`,
  `late_treatment_differs`).
* Art. 55(1)(a) gives a right during any stay, without the condition that the benefits become
  necessary on medical grounds which Art. 22(1)(a) (sickness) sets in the version of Regulation
  (EC) No 631/2004. This is the literal reading of Art. 36(2) of 883/2004 (`stay_as_literal`),
  and a point of legislative history in favour of that reading.
* Art. 55(1)(i): the duration of the benefits provided in another State is governed by the
  competent legislation; Art. 36 of 883/2004 has no such rule (`duration_competent`).
* Art. 57(5): the cost of cash benefits for sclerogenic pneumoconiosis is divided among the States
  of exposure; under Art. 38 of 883/2004 the State designated bears it all (`division_differs`).
  Neither Regulation 883/2004 nor Regulation (EC) No 987/2009 mentions pneumoconiosis.
* Art. 60(1)(c): a person with sclerogenic pneumoconiosis who has no right under the second
  legislation receives the benefits of the first State taking the aggravation into account;
  under Art. 39(b) of 883/2004 he receives them without it, plus a supplement of zero
  (`art60_c_differs`).
* Art. 66 covers only pensioners whose benefits in kind are borne by an institution under
  Art. 28, not those under Art. 28a; Art. 43 of 883/2004 covers both successors, Arts. 24 and 25
  (`art28a_pensioner_differs`).
* Arts. 56, 57(2) to (4), 58(3), 61(2) to (4) and 62 have no counterpart in Arts. 36 to 43 of
  883/2004 (general provisions of 883/2004, such as Arts. 5 and 6, may give similar results; they
  are not modelled here). Art. 61(5), on earlier accidents, has no express counterpart either:
  `AccidentsAtWork` reads Art. 40(3) of 883/2004 as concerning later accidents only.

## Case law

Operative parts read on CELLAR on 13 December 2026:
* Joined Cases 173/78 and 174/78 Villano and Barion, 29 May 1979: Art. 61(5) in the 1971 text
  (whose content, as the Court restates it, is that of today's paragraph 5) does not require the
  competent institution to take into consideration accidents or diseases which occurred
  subsequently under the legislation of another Member State. Later accidents are governed by
  Art. 61(6), under its two conditions.
* Case 28/85 Deghillage, 11 March 1986: a diagnosis that a person is suffering from an
  occupational disease must be recognised by the Member State which must pay the benefits under
  Art. 57(1), even if it was made in another Member State under its legislation (the operative
  part on CELLAR misprints the Regulation as "1407/71"). Consistent with Art. 57(2): the model
  never makes the place of diagnosis a ground of refusal once Art. 57 applies.
* Case C-205/05 Nemec, 9 November 2006 (Art. 58(1) in the version of Regulation 118/97, the one
  modelled): read with Art. 42 EC, the average earnings must take into account the pay that the
  person could reasonably have earned, given his later career, had he continued to work in the
  competent State. The earnings are an input; their updating under Nemec is part of that input.

## Assumptions (also stated at each definition)

* Arts. 52 and 55(1)(b): Art. 52 governs a person who resides outside the competent State and
  receives the benefits there; Art. 55(1)(b) is applied as the special rule to a person who,
  after becoming entitled to benefits chargeable to the competent institution (typically while
  in the competent State), returns to the Member State where he resides or transfers his
  residence to another Member State. Such a person needs the authorisation, even when his
  residence never changed (the return limb), although Art. 52 read alone would also cover him.
* Art. 55(2), second subparagraph: "cannot be given" means not at all, without the time element of
  Art. 22(2) or of Art. 36(2a) of 883/2004 (`Availability`).
* Art. 57(1): "the last of those States whose conditions are satisfied" is read in the order of the
  periods of activity, as `AccidentsAtWork.art38State` does.
* Art. 57(5): "all the States" are the States in whose territory the person pursued an activity
  likely to cause the disease; their periods are the periods of old-age insurance or residence of
  Art. 45(1), an input. Each share is rounded down; the remainder, less than one unit per State
  (`division_gt`), is not allocated by the text and is left out.
* Art. 60(1)(b) and (c): the benefits "without taking the aggravation into account" are those due
  before the aggravation (`firstWithout`). Art. 60(2)(b): the difference borne by the State of the
  new activity is that of the benefits provided by the institution of Art. 57(1).
* Art. 61(4): where the competent scheme is not compulsory insurance, the benefits in kind which
  would otherwise be provided on behalf of the competent institution under Arts. 52 and 55(1) are
  provided directly by the employer or insurer, and there is nothing for the competent
  institution to reimburse under Art. 63.
* Art. 66 is read literally: the institution "responsible for providing him with benefits in kind
  under the provisions of Article 28" (French: "à laquelle incombait la charge des prestations en
  nature ... en vertu des dispositions de l'article 28"); a pensioner under Art. 28a is left to
  Art. 65.
* Personal scope (Art. 2): whether a person is an employed or self-employed person, a student, a
  pensioner or a member of the family within the meaning of the Regulation is an input.

Not modelled: national law (what an accident at work or an occupational disease is, conditions of
entitlement, amounts, degree of incapacity), the implementing Regulation (EEC) No 574/72 (the
procedures of Art. 63(2), the claim going back from State to State under Art. 57), the list of
diseases determined by the Council under Art. 57(6) (an input), the content of Annexes, the
reduction of Netherlands invalidity pensions under Art. 12(4), third-party rights under Art. 93,
and the history of the amendments of the two Chapters.
-/

namespace EuLaw.Social.OldAccidentsAtWork

open EuLaw.Time EuLaw.Social.SocialSecurity

/-! ## Benefits in kind (Arts. 52 to 55, Art. 61(1)) -/

/-- The persons covered (Arts. 52 and 55, Art. 63a): Art. 63a applies Sections 1 to 4 to students
    by analogy, so the three are treated alike. -/
inductive Insured where
  | employed
  | selfEmployed
  | student
  deriving DecidableEq, Repr

/-- Why the person is in the State where the benefits in kind are provided, when it is neither the
    State of residence nor the competent State. -/
inductive OldPurpose where
  /-- Art. 55(1)(a): a stay, whatever the benefits needed. -/
  | stay
  /-- Art. 55(1)(c): travel to receive the treatment appropriate to his condition. -/
  | treatment
  deriving DecidableEq, Repr

/-- The provision under which the benefits in kind are provided. -/
inductive OldBasis where
  /-- Residence and benefits in the competent State: national law alone. -/
  | national
  /-- Art. 52(a): residence outside the competent State. -/
  | art52
  /-- Art. 53: a frontier worker in the competent State. -/
  | art53
  /-- Art. 54(1): a stay in the competent State of a person residing elsewhere. -/
  | art54_1
  /-- Art. 54(2): transfer of residence to the competent State. -/
  | art54_2
  /-- Art. 55(1)(a): a stay outside the competent State. -/
  | art55a
  /-- Art. 55(1)(b): authorised return or transfer of residence. -/
  | art55b
  /-- Art. 55(1)(c): authorised travel for treatment. -/
  | art55c
  deriving DecidableEq, Repr

/-- The cases of Arts. 52 and 55(1), in which the institution of the place provides the benefits
    on behalf of the competent institution (Arts. 61(2) to (4), 62(1) and 63(1) refer to them). -/
def OldBasis.onBehalf : OldBasis → Bool
  | .art52 | .art55a | .art55b | .art55c => true
  | _ => false

/-- The cases of Art. 55(1). -/
def OldBasis.art55 : OldBasis → Bool
  | .art55a | .art55b | .art55c => true
  | _ => false

/-- Which institution provides the benefits in kind, under which legislation, at whose expense. -/
structure OldProvision where
  provider : MemberState
  providerBranch : AccidentsAtWork.Branch
  legislation : MemberState
  payer : MemberState
  basis : OldBasis
  /-- Art. 55(1)(i): the legislation that governs the period during which the benefits are
      provided, where the Regulation fixes it. -/
  durationLegislation : Option MemberState
  deriving DecidableEq, Repr

/-- The situation of a person who has sustained an accident at work or contracted an occupational
    disease, when benefits in kind are sought. -/
structure OldCase where
  competent : MemberState
  residence : MemberState
  /-- The Member State where the benefits in kind are provided. -/
  place : MemberState
  /-- Only used when `place` is neither the State of residence nor the competent State. -/
  purpose : OldPurpose := .stay
  /-- Art. 1(b): the person is a frontier worker. -/
  frontierWorker : Bool := false
  /-- Art. 55(1)(b): after becoming entitled to benefits chargeable to the competent
      institution, the person returned to `residence`, where he resided, or transferred his
      residence there. -/
  movedAfterEntitlement : Bool := false
  /-- Art. 55(1)(b): the competent institution authorised that return or transfer. -/
  authorisedMove : Bool := false
  /-- Art. 55(1)(c): the competent institution authorised the travel for treatment. -/
  authorisedTreatment : Bool := false
  /-- Art. 61(1): there is insurance against accidents at work in the State where the benefits
      are provided, with an institution responsible for benefits in kind. -/
  insuranceAtPlace : Bool := true
  /-- Art. 63a: the person is an employed or self-employed person or a student. -/
  person : Insured := .employed
  deriving DecidableEq, Repr

/-- Arts. 52(a) and 55(1)(i): the institution of the place of residence or stay provides the
    benefits on behalf of the competent institution, under its own legislation, as if the person
    were insured with it; under Art. 55(1)(i) the period of benefits is governed by the competent
    legislation (`duration`). Art. 61(1): without insurance against accidents at work at the
    place, or without an institution for benefits in kind, the sickness institution provides
    them. -/
def OldCase.onBehalf (c : OldCase) (b : OldBasis) (duration : Bool) : OldProvision :=
  { provider := c.place
    providerBranch := if c.insuranceAtPlace then .accidentsAtWork else .sickness
    legislation := c.place
    payer := c.competent
    basis := b
    durationLegislation := if duration then some c.competent else none }

/-- Arts. 53 and 54: in the competent State the competent institution provides the benefits under
    its legislation, as if the person resided there (Art. 53, frontier workers), or for a stay of a
    person residing elsewhere (Art. 54(1), which excludes frontier workers), or after a transfer
    of residence (Art. 54(2)), "even if he has already received benefits" elsewhere. -/
def OldCase.inCompetent (c : OldCase) : OldProvision :=
  { provider := c.competent
    providerBranch := .accidentsAtWork
    legislation := c.competent
    payer := c.competent
    basis :=
      if c.residence = c.competent then (if c.movedAfterEntitlement then .art54_2 else .national)
      else if c.frontierWorker then .art53 else .art54_1
    durationLegislation := none }

/-- Arts. 52 to 55: the benefits in kind, if any. Assumption: a return or transfer of residence
    after the person became entitled to benefits falls under Art. 55(1)(b), not Art. 52. -/
def oldBenefitsInKind (c : OldCase) : Option OldProvision :=
  if c.place = c.competent then some c.inCompetent
  else if c.place = c.residence then
    if c.movedAfterEntitlement then
      if c.authorisedMove then some (c.onBehalf .art55b true) else none
    else some (c.onBehalf .art52 false)
  else
    match c.purpose with
    | .stay => some (c.onBehalf .art55a true)
    | .treatment => if c.authorisedTreatment then some (c.onBehalf .art55c true) else none

/-- What both Regulations decide: provider, its branch, the legislation applied, the payer. -/
abbrev Core := MemberState × AccidentsAtWork.Branch × MemberState × MemberState

def OldProvision.core (p : OldProvision) : Core :=
  (p.provider, p.providerBranch, p.legislation, p.payer)

def core883 (p : AccidentsAtWork.Provision) : Core :=
  (p.provider, p.providerBranch, p.legislation, p.payer)

/-- The same situation under Arts. 36 and 40 of Regulation 883/2004 on date `d`. A stay is a stay
    for which no benefit has become necessary on medical grounds (`.stay none`), since Art. 55(1)(a)
    sets no such condition; travel for treatment is travel to receive medical care; the competent
    State is assumed to insure against accidents at work (Art. 40(2) of 883/2004 has no
    counterpart in Regulation 1408/71). -/
def OldCase.to883 (c : OldCase) (d : Date) : AccidentsAtWork.Case :=
  { date := d
    competent := c.competent
    residence := c.residence
    place := c.place
    purpose := match c.purpose with
      | .stay => .stay none
      | .treatment => .treatment .medical
    authorised := c.authorisedTreatment
    insuranceAtPlace := c.insuranceAtPlace }

/-- Arts. 52 to 54: whatever the case, the cost is borne by the competent institution. -/
theorem old_payer_competent (c : OldCase) (p : OldProvision) (h : oldBenefitsInKind c = some p) :
    p.payer = c.competent := by
  unfold oldBenefitsInKind at h
  repeat' split at h
  all_goals first | (cases h; rfl) | simp at h

theorem inCompetent_duration (c : OldCase) :
    c.inCompetent.durationLegislation =
      if c.inCompetent.basis.art55 then some c.competent else none := by
  simp only [OldCase.inCompetent]
  split
  · split <;> rfl
  · split <;> rfl

/-- Art. 55(1)(i): the competent legislation governs the duration exactly in the cases of
    Art. 55(1). -/
theorem duration_competent (c : OldCase) (p : OldProvision) (h : oldBenefitsInKind c = some p) :
    p.durationLegislation = if p.basis.art55 then some c.competent else none := by
  unfold oldBenefitsInKind at h
  repeat' split at h
  all_goals first
    | (cases h; simp [OldCase.onBehalf, OldBasis.art55]; done)
    | (cases h; exact inCompetent_duration c)
    | (simp at h; done)

/-- Arts. 52 to 55 and Arts. 36 and 40(1) of Regulation 883/2004 (literal reading of Art. 36(2))
    agree on the provider, its branch, the legislation and the payer, except in one case: a return
    or transfer of residence to another Member State after entitlement, without the authorisation
    of Art. 55(1)(b). -/
theorem cores_agree (c : OldCase) (d : Date)
    (h : ¬ (c.movedAfterEntitlement = true ∧ c.authorisedMove = false ∧ c.place = c.residence ∧
      c.place ≠ c.competent)) :
    (oldBenefitsInKind c).map OldProvision.core =
      (AccidentsAtWork.benefitsInKind .literal (c.to883 d)).map core883 := by
  unfold oldBenefitsInKind AccidentsAtWork.benefitsInKind
  by_cases h1 : c.place = c.competent
  · simp [h1, OldCase.to883, AccidentsAtWork.Case.chapterApplies, OldCase.inCompetent,
      AccidentsAtWork.Case.inCompetent, OldProvision.core, core883,
      AccidentsAtWork.Case.payerBranch]
  · by_cases h2 : c.place = c.residence
    · cases hm : c.movedAfterEntitlement <;> cases ha : c.authorisedMove <;>
        simp_all [OldCase.to883, AccidentsAtWork.Case.chapterApplies, OldCase.onBehalf,
          AccidentsAtWork.Case.onBehalf, OldProvision.core, core883,
          AccidentsAtWork.Case.payerBranch]
    · cases hp : c.purpose <;> cases ht : c.authorisedTreatment <;>
        cases hv : versionOn d <;>
        simp_all [OldCase.to883, AccidentsAtWork.Case.chapterApplies, OldCase.onBehalf,
          AccidentsAtWork.Case.onBehalf, OldProvision.core, core883,
          AccidentsAtWork.Case.payerBranch, AccidentsAtWork.Case.stayRule,
          AccidentsAtWork.Case.version, AccidentsAtWork.authorisationRequired]

/-- Arts. 53 and 54(1) and Art. 18(1) of 883/2004: in the competent State the competent
    institution provides the benefits at its own expense, frontier worker or not. -/
theorem in_competent_own_expense (c : OldCase) (h : c.place = c.competent) :
    (oldBenefitsInKind c).map (fun p => (p.provider, p.payer)) =
      some (c.competent, c.competent) := by
  simp [oldBenefitsInKind, h, OldCase.inCompetent]

/-- Art. 55(1)(b): a return or transfer of residence after entitlement without authorisation gives
    no right under Regulation 1408/71, while Arts. 17 and 36(2) of Regulation 883/2004 give one
    (here a worker insured in Luxembourg who moves back to France during his benefits). -/
theorem move_needs_authorisation :
    let c : OldCase := { competent := .LU, residence := .FR, place := .FR,
                         movedAfterEntitlement := true }
    oldBenefitsInKind c = none ∧
      (AccidentsAtWork.benefitsInKind .literal (c.to883 ⟨2011, 6, 1⟩)).isSome = true := by
  decide

/-- Art. 55(1)(a) gives the benefits during any stay. So does the literal reading of Art. 36(2) of
    883/2004; the other reading, which applies Art. 19(1), does not when no benefit has become
    necessary on medical grounds. -/
theorem stay_as_literal (c : OldCase) (d : Date) (hp1 : c.place ≠ c.competent)
    (hp2 : c.place ≠ c.residence) (hs : c.purpose = .stay) :
    (oldBenefitsInKind c).isSome = true ∧
      (AccidentsAtWork.benefitsInKind .literal (c.to883 d)).isSome = true ∧
      AccidentsAtWork.benefitsInKind .necessityApplies (c.to883 d) = none := by
  refine ⟨by simp [oldBenefitsInKind, hp1, hp2, hs], ?_, ?_⟩ <;>
    simp [AccidentsAtWork.benefitsInKind, OldCase.to883, hp1, hp2, hs,
      AccidentsAtWork.Case.chapterApplies, AccidentsAtWork.Case.stayRule,
      AccidentsAtWork.art19Necessary]

/-- Art. 63a: students are treated as employed persons. -/
theorem students_by_analogy (c : OldCase) :
    oldBenefitsInKind { c with person := .student } = oldBenefitsInKind c := rfl

/-! ## Authorisations (Art. 55(2)) -/

/-- Art. 55(2), first subparagraph: the authorisation to return or transfer residence may be
    refused only if it is established that the movement would be prejudicial to the person's
    state of health or to the medical treatment; otherwise as the institution decides. -/
def art55MoveGranted (prejudicial discretion : Bool) : Bool := !prejudicial || discretion

/-- Art. 55(2), first subparagraph: without such prejudice the authorisation must be given. -/
theorem move_must_be_granted (d : Bool) : art55MoveGranted false d = true := by
  cases d <;> rfl

/-- Whether the treatment appropriate to the person's condition can be given in the Member State of
    residence: in time, only later than a medically justifiable time limit, or not at all. -/
inductive Availability where
  | inTime
  | late
  | unavailable
  deriving DecidableEq, Repr

/-- Art. 55(2), second subparagraph: the authorisation for treatment may not be refused where the
    treatment cannot be given in the State of residence. Read as "not at all": the text has no
    time element. -/
def art55TreatmentMustGrant : Availability → Bool
  | .unavailable => true
  | _ => false

/-- Art. 22(2), second subparagraph (sickness), stated for comparison: the authorisation may not
    be refused where the treatment is among the benefits of the State of residence and cannot be
    given there within the time normally necessary. -/
def art22MustGrant (inBasket : Bool) (a : Availability) : Bool := inBasket && a != .inTime

/-- The treatment is available in time in the State of residence (Art. 36(2a) of 883/2004). -/
def Availability.inTimeB (a : Availability) : Bool := a == .inTime

/-- Every case where Art. 55(2) compels the authorisation is one where Art. 36(2a) of 883/2004
    does, for a person entitled to benefits chargeable to the competent institution. -/
theorem art55_within_art36 (a : Availability) (h : art55TreatmentMustGrant a = true) :
    AccidentsAtWork.art36MustGrant true a.inTimeB = true := by
  cases a <;> simp_all [art55TreatmentMustGrant, Availability.inTimeB,
    AccidentsAtWork.art36MustGrant]

/-- ... but not the converse: a treatment that can be given only late is discretionary under
    Art. 55(2) and must be authorised under Art. 36(2a). -/
theorem late_treatment_differs :
    art55TreatmentMustGrant .late = false ∧
      AccidentsAtWork.art36MustGrant true Availability.late.inTimeB = true := by
  decide

/-- Within Regulation 1408/71 the rules of Art. 55(2) and Art. 22(2) are not comparable: neither
    compels the authorisation in all the cases where the other does. -/
theorem art55_art22_incomparable :
    (art55TreatmentMustGrant .unavailable = true ∧ art22MustGrant false .unavailable = false) ∧
      (art55TreatmentMustGrant .late = false ∧ art22MustGrant true .late = true) := by
  decide

/-! ## Cash benefits (Arts. 52(b), 53 and 55(1)(ii)) -/

/-- Arts. 52(b) and 55(1)(ii): cash benefits are provided by the competent institution under its
    legislation; by agreement, the institution of the place of residence or stay may provide them
    on its behalf, under the competent legislation. Art. 53: in the competent State, by the
    competent institution. The same rule as Art. 36(3) with Art. 21(1) of 883/2004. -/
def oldCashBenefits (competent place : MemberState) (agreement : Bool) :
    AccidentsAtWork.CashProvision :=
  AccidentsAtWork.cashBenefits competent place agreement

/-- Arts. 52(b) and 55(1)(ii): the competent legislation and the competent institution's cost. -/
theorem old_cash_competent (competent place : MemberState) (a : Bool) :
    (oldCashBenefits competent place a).payer = competent ∧
      (oldCashBenefits competent place a).legislation = competent :=
  AccidentsAtWork.cash_competent competent place a

/-! ## Which Regulation governs -/

/-- The benefits in kind under the Regulation that governs the relation on date `d`
    (`OldPensionCoordination.governing`): Arts. 52 to 55 of 1408/71, or Art. 36 of 883/2004 in its
    literal reading. -/
def benefitsInKindOn (f : OldPensionCoordination.Framework) (d : Date) (c : OldCase) :
    Option Core :=
  match OldPensionCoordination.governing f d with
  | .reg1408 => (oldBenefitsInKind c).map OldProvision.core
  | .reg883 => (AccidentsAtWork.benefitsInKind .literal (c.to883 d)).map core883
  | .none => none

/-! ## Accidents while travelling (Art. 56) -/

/-- Art. 56: an accident while travelling which occurs in another Member State is deemed to have
    occurred in the competent State. -/
def art56Place (competent place : MemberState) (travelling : Bool) : MemberState :=
  if travelling then competent else place

/-- A national condition that the accident occur in the territory of the competent State. -/
def territoryMet (competent : MemberState) (required : Bool) (place : MemberState) : Bool :=
  !required || place == competent

/-- Art. 56: a condition of territory never excludes an accident while travelling in another
    Member State; without the Regulation it would. -/
theorem travel_accident_abroad (competent place : MemberState) (h : place ≠ competent) :
    territoryMet competent true place = false ∧
      territoryMet competent true (art56Place competent place true) = true := by
  simp [territoryMet, art56Place, h]

/-! ## Occupational disease after exposure in several Member States (Art. 57) -/

/-- Sum of `g` over the elements kept by a filter: never more than over the whole list. -/
theorem total_filter_le {α : Type} (f : α → Bool) (g : α → Nat) (l : List α) :
    total ((l.filter f).map g) ≤ total (l.map g) := by
  induction l with
  | nil => simp [total]
  | cons a l ih =>
    simp only [List.filter_cons]
    split <;> simp [total] <;> omega

/-- A period during which the person pursued, under the legislation of a Member State, an activity
    likely by its nature to cause the disease. Months are counted from any fixed origin. -/
structure ExposurePeriod where
  state : MemberState
  months : Nat
  /-- The month in which the activity ended. -/
  endMonth : Nat
  deriving DecidableEq, Repr

/-- The conditions of a national legislation for benefits for the disease (inputs). -/
structure DiseaseConditions where
  /-- Art. 57(2): the disease must have been first diagnosed in the territory. -/
  firstDiagnosedHere : Bool := false
  /-- Art. 57(3): the disease must have been diagnosed within this many months after the last
      activity likely to cause it ceased. -/
  timeLimit : Option Nat := none
  /-- Art. 57(4): the activity must have been pursued for at least this many months. -/
  minimumExposure : Option Nat := none
  /-- The other conditions of national law. -/
  otherConditions : Bool := true
  deriving DecidableEq, Repr

/-- A claim for benefits for an occupational disease. The career is in chronological order. -/
structure DiseaseClaim where
  career : List ExposurePeriod
  /-- The Member State where the disease was first diagnosed. -/
  diagnosedIn : MemberState
  diagnosisMonth : Nat
  conditions : MemberState → DiseaseConditions

/-- The end of the last activity in a list of periods (0 if none). -/
def lastEnd : List ExposurePeriod → Nat
  | [] => 0
  | e :: l => max e.endMonth (lastEnd l)

/-- The total duration of a list of periods. -/
def exposureMonths (l : List ExposurePeriod) : Nat := total (l.map (·.months))

theorem lastEnd_filter_le (f : ExposurePeriod → Bool) (l : List ExposurePeriod) :
    lastEnd (l.filter f) ≤ lastEnd l := by
  induction l with
  | nil => simp [lastEnd]
  | cons a l ih =>
    simp only [List.filter_cons]
    split <;> simp only [lastEnd] <;> omega

/-- Whether the conditions of the legislation of `s` are satisfied, with Art. 57(2) to (4)
    (`coordinated`) or under that legislation alone. Art. 57(2): a first diagnosis in another
    Member State counts as one in the territory. Art. 57(3): the time since the last activity is
    counted from the end of the last similar activity under any legislation. Art. 57(4): the
    duration of the activity under every legislation counts. -/
def conditionsMet (coordinated : Bool) (c : DiseaseClaim) (s : MemberState) : Bool :=
  let k := c.conditions s
  let periods := if coordinated then c.career else c.career.filter (·.state == s)
  k.otherConditions && (!k.firstDiagnosedHere || coordinated || c.diagnosedIn == s) &&
    (match k.timeLimit with
     | none => true
     | some t => decide (c.diagnosisMonth - lastEnd periods ≤ t)) &&
    (match k.minimumExposure with
     | none => true
     | some m => decide (m ≤ exposureMonths periods))

/-- Art. 57(2) to (4) only ever help: a legislation whose conditions are satisfied on its own
    periods is satisfied with the periods of every Member State. -/
theorem conditionsMet_mono (c : DiseaseClaim) (s : MemberState)
    (h : conditionsMet false c s = true) : conditionsMet true c s = true := by
  have h1 := lastEnd_filter_le (·.state == s) c.career
  have h2 := total_filter_le (·.state == s) (·.months) c.career
  simp only [conditionsMet, exposureMonths, Bool.false_eq_true, ↓reduceIte, Bool.and_eq_true,
    Bool.or_eq_true, Bool.not_eq_true'] at h ⊢
  obtain ⟨⟨⟨ho, _⟩, ht⟩, hm⟩ := h
  refine ⟨⟨⟨ho, by simp⟩, ?_⟩, ?_⟩
  · split at ht <;> simp_all <;> omega
  · split at hm <;> simp_all <;> omega

/-- The exposures as `AccidentsAtWork.art38State` takes them. -/
def art57Exposures (coordinated : Bool) (c : DiseaseClaim) : List AccidentsAtWork.Exposure :=
  c.career.map fun e => ⟨e.state, conditionsMet coordinated c e.state⟩

/-- Art. 57(1): the benefits are awarded exclusively under the legislation of the last of the
    States of exposure whose conditions are satisfied, taking paragraphs 2 to 4 into account. The
    rule of Art. 38 of 883/2004 (`AccidentsAtWork.art38State`) on these conditions. -/
def art57State (c : DiseaseClaim) : Option MemberState :=
  AccidentsAtWork.art38State (art57Exposures true c)

/-- Art. 57(1): the State designated is a State of exposure whose conditions are satisfied. -/
theorem art57_satisfied (c : DiseaseClaim) (s : MemberState) (h : art57State c = some s) :
    ∃ e ∈ c.career, e.state = s ∧ conditionsMet true c s = true := by
  obtain ⟨e, he, h1, h2⟩ := AccidentsAtWork.art38_satisfied _ s h
  simp only [art57Exposures, List.mem_map] at he
  obtain ⟨e', he', rfl⟩ := he
  exact ⟨e', he', h1, h1 ▸ h2⟩

/-- The occupational disease, for Arts. 57(5) and (6) and 60(1)(c). -/
inductive Disease where
  | sclerogenicPneumoconiosis
  /-- Art. 57(6): a disease to which the Council extended Art. 57(5) (an input). -/
  | councilListed
  | other
  deriving DecidableEq, Repr

/-- Arts. 57(5) and (6): the cost of cash benefits is divided. -/
def Disease.costDivided : Disease → Bool
  | .other => false
  | _ => true

/-- The periods of old-age insurance or residence of Art. 45(1) completed under the legislation of
    a State of exposure, at the date on which the benefits commenced (Art. 57(5)). -/
structure OldAgePeriods where
  state : MemberState
  months : Nat
  deriving DecidableEq, Repr

/-- Art. 57(5): the share of each State, `cost * own / total`, rounded down. -/
def shares (cost : Nat) (ps : List OldAgePeriods) : List (MemberState × Nat) :=
  ps.map fun p => (p.state, proRata cost p.months (total (ps.map (·.months))))

/-- Arts. 57(5) and (6): for sclerogenic pneumoconiosis or a disease listed by the Council, the
    cost of cash benefits, pensions included, is divided among the institutions of the States of
    exposure (`ps`, one entry per State) in proportion to their periods; otherwise the State
    designated under Art. 57(1) bears it all. -/
def art57Cost (d : Disease) (designated : MemberState) (cost : Nat) (ps : List OldAgePeriods) :
    List (MemberState × Nat) :=
  if d.costDivided && 0 < total (ps.map (·.months)) then shares cost ps
  else [(designated, cost)]

/-- Art. 38 of 883/2004: the State designated bears the whole cost. -/
def art38Cost (designated : MemberState) (cost : Nat) : List (MemberState × Nat) :=
  [(designated, cost)]

theorem shares_amounts (cost : Nat) (ps : List OldAgePeriods) :
    (shares cost ps).map (·.2) =
      (ps.map (·.months)).map (proRata cost · (total (ps.map (·.months)))) := by
  simp [shares, List.map_map, Function.comp_def]

/-- Art. 57(5): the shares never add up to more than the cost. -/
theorem art57Cost_le (d : Disease) (s : MemberState) (cost : Nat) (ps : List OldAgePeriods) :
    total ((art57Cost d s cost ps).map (·.2)) ≤ cost := by
  unfold art57Cost
  split
  · rename_i h
    rw [shares_amounts]
    exact sum_shares_le cost _ (by simp at h; exact h.2)
  · simp [total]

/-- Art. 57(5): rounding down loses less than one unit per State. -/
theorem division_gt (cost : Nat) (ps : List OldAgePeriods) (hT : 0 < total (ps.map (·.months))) :
    cost < total ((shares cost ps).map (·.2)) + ps.length := by
  rw [shares_amounts]
  have hn : 0 < (ps.map (·.months)).length := by
    cases ps with
    | nil => simp [total] at hT
    | cons _ _ => simp
  have := sum_shares_gt cost _ hT hn
  simpa using this

/-- Art. 57(5) has no counterpart in Regulation 883/2004: a worker exposed 20 years in Belgium and
    10 in France, France designated, bears all the cost under Art. 38 and a third under
    Art. 57(5). -/
theorem division_differs :
    art57Cost .sclerogenicPneumoconiosis .FR 900 [⟨.BE, 240⟩, ⟨.FR, 120⟩] =
        [(.BE, 600), (.FR, 300)] ∧
      art38Cost .FR 900 = [(.FR, 900)] := by
  decide

/-- Arts. 57(1) and (5): for any other disease the rule is that of Art. 38 of 883/2004. -/
theorem other_disease_as_art38 (s : MemberState) (cost : Nat) (ps : List OldAgePeriods) :
    art57Cost .other s cost ps = art38Cost s cost := by
  simp [art57Cost, art38Cost, Disease.costDivided]

/-! ## Calculation of cash benefits (Art. 58) -/

/-- Art. 58(1): a legislation which bases cash benefits on average earnings determines them
    exclusively from the earnings confirmed as paid during the periods completed under it.
    Art. 58(2): the same computation on standard earnings, for a legislation based on them. The
    rule of Art. 21(2) and (3) of 883/2004 (`AccidentsAtWork.averageIncome`). Case C-205/05
    Nemec: the earnings are updated to what the person could reasonably have earned in the
    competent State; that update is part of the input. -/
def art58Average (competent : MemberState) (l : List AccidentsAtWork.IncomePeriod) : Option Nat :=
  AccidentsAtWork.averageIncome competent l

/-- Art. 58(1): earnings under another legislation do not change the average. -/
theorem art58_ignores_foreign (competent : MemberState) (p : AccidentsAtWork.IncomePeriod)
    (l : List AccidentsAtWork.IncomePeriod) (h : p.state ≠ competent) :
    art58Average competent (p :: l) = art58Average competent l :=
  AccidentsAtWork.average_ignores_foreign competent p l h

/-- A national rule that counts only the members of the family residing in the competent State;
    each entry says whether a member resides there. -/
def nationalFamilyCount (residesInCompetent : List Bool) : Nat :=
  (residesInCompetent.filter id).length

/-- Art. 58(3): members of the family residing in another Member State count as if they resided in
    the competent State. Art. 21 of 883/2004 has no counterpart. -/
def art58FamilyCount (residesInCompetent : List Bool) : Nat := residesInCompetent.length

/-- Art. 58(3) never counts fewer members than a residence rule, and counts the same when all
    reside in the competent State. -/
theorem art58_family_ge (l : List Bool) :
    nationalFamilyCount l ≤ art58FamilyCount l ∧
      nationalFamilyCount (l.map fun _ => true) = art58FamilyCount l := by
  refine ⟨List.length_filter_le _ _, ?_⟩
  induction l with
  | nil => rfl
  | cons a l ih => simp_all [nationalFamilyCount, art58FamilyCount]

/-! ## Costs of transport (Art. 59) -/

/-- Art. 59(1): transport of the person to his residence or to a hospital in another Member State
    where he resides, with prior authorisation except for a frontier worker. The text is that of
    Art. 37(1) of 883/2004. -/
def art59TransportMet (t : AccidentsAtWork.Transport) : Bool := AccidentsAtWork.transportCostsMet t

/-- Art. 59(2): transport of the body to the place of burial in the Member State where the person
    resided at the time of the accident. The text is that of Art. 37(2) of 883/2004. -/
def art59BodyMet (b : AccidentsAtWork.BodyTransport) : Bool :=
  AccidentsAtWork.bodyTransportCostsMet b

/-- Art. 59(1): a frontier worker needs no authorisation. -/
theorem art59_frontier (t : AccidentsAtWork.Transport) (hl : t.legislationProvides = true)
    (hr : t.residence ≠ t.competent) (hd : t.destination = t.residence)
    (hf : t.frontierWorker = true) : art59TransportMet t = true :=
  AccidentsAtWork.frontier_no_authorisation t hl hr hd hf

/-! ## Aggravation of an occupational disease (Art. 60) -/

/-- An aggravation, with what Art. 60 adds to Art. 39 of 883/2004. In `base`, `activityElsewhere`
    is the State under whose legislation the person, while in receipt of benefits, pursued an
    activity likely to cause or aggravate the disease (Art. 60(1)(b), and for para. 2 any State,
    the first included), and `firstWithout` the benefits due before the aggravation. -/
structure OldAggravation where
  base : AccidentsAtWork.Aggravation
  disease : Disease := .other
  /-- Art. 60(1)(c): the person is entitled to benefits under the legislation of the second
      State. -/
  secondEntitled : Bool := true
  /-- Art. 60(2): the cost of the former benefits was divided under Art. 57(5), with these
      periods. -/
  division : Option (List OldAgePeriods) := none
  deriving DecidableEq, Repr

/-- The point of Art. 60 that applies. -/
inductive Point60 where
  | a
  | b (second : MemberState)
  | c (second : MemberState)
  | para2 (ps : List OldAgePeriods)
  deriving DecidableEq, Repr

/-- Art. 60: para. 2 where the cost was divided under Art. 57(5); otherwise para. 1, point (a)
    without activity under another legislation, point (c) for sclerogenic pneumoconiosis or a
    disease listed under Art. 57(6) when the person has no right under the second legislation,
    point (b) otherwise. -/
def point60 (g : OldAggravation) : Point60 :=
  match g.division with
  | some ps => .para2 ps
  | none =>
    match g.base.second with
    | none => .a
    | some s => if g.disease.costDivided && !g.secondEntitled then .c s else .b s

/-- Art. 60: what each institution pays to the person. Points (a) and (c) and para. 2(a): the
    first institution (for para. 2, that of Art. 57(1)), taking the aggravation into account.
    Point (b): the first institution without the aggravation, the second the supplement
    (`AccidentsAtWork.aggravationPayments`). -/
def paid60 (g : OldAggravation) : List (MemberState × Nat) :=
  match point60 g with
  | .b _ => AccidentsAtWork.aggravationPayments g.base
  | _ => [(g.base.first, g.base.firstWith)]

/-- Art. 60: who bears the cost. Point (c): the second State bears the difference between the
    benefits due from the first taking the aggravation into account and those due before it.
    Para. 2(b): the cost stays divided as before (`shares`); where the person again pursued a
    likely activity under the legislation of a State, that State bears the difference. -/
def cost60 (g : OldAggravation) : List (MemberState × Nat) :=
  match point60 g with
  | .a => [(g.base.first, g.base.firstWith)]
  | .b _ => AccidentsAtWork.aggravationPayments g.base
  | .c s => [(g.base.first, g.base.firstWithout), (s, g.base.firstWith - g.base.firstWithout)]
  | .para2 ps =>
    match g.base.activityElsewhere with
    | some t => shares g.base.firstWithout ps ++ [(t, g.base.firstWith - g.base.firstWithout)]
    | none => shares g.base.firstWith ps

/-- Art. 60(1)(d): national rules of reduction, suspension or withdrawal do not apply to a person
    receiving benefits from two institutions under point (b); elsewhere they do (`rule` gives the
    amount after them). -/
def paidAfterRules60 (g : OldAggravation) (rule : MemberState → Nat → Nat) :
    List (MemberState × Nat) :=
  match point60 g with
  | .b _ => paid60 g
  | _ => (paid60 g).map fun (s, x) => (s, rule s x)

theorem point60_b (g : OldAggravation) (s : MemberState) (h : point60 g = .b s) :
    g.base.second = some s := by
  unfold point60 at h
  split at h
  · simp at h
  · split at h
    · simp at h
    · split at h
      · simp at h
      · rename_i hs _; cases h; exact hs

/-- Art. 60(1)(b) and (d) give the same result as Art. 39(b) and (c) of 883/2004. -/
theorem art60_b_eq_art39 (g : OldAggravation) (s : MemberState) (h : point60 g = .b s)
    (rule : MemberState → Nat → Nat) :
    paid60 g = AccidentsAtWork.aggravationPayments g.base ∧
      paidAfterRules60 g rule = AccidentsAtWork.paidAfterNationalRules g.base rule := by
  have hs := point60_b g s h
  simp [paid60, paidAfterRules60, h, AccidentsAtWork.paidAfterNationalRules, hs]

/-- Art. 60(1)(a) gives the same result as Art. 39(a). -/
theorem art60_a_eq_art39 (g : OldAggravation) (h : point60 g = .a) :
    paid60 g = AccidentsAtWork.aggravationPayments g.base := by
  have hs : g.base.second = none := by
    unfold point60 at h
    split at h
    · simp at h
    · split at h
      · assumption
      · split at h <;> simp at h
  simp [paid60, h, AccidentsAtWork.aggravationPayments, hs]

/-- Art. 60(1)(c): the person receives the benefits taking the aggravation into account, and the
    costs of the two States add up to them. -/
theorem art60_c_total (g : OldAggravation) (s : MemberState) (h : point60 g = .c s)
    (hle : g.base.firstWithout ≤ g.base.firstWith) :
    total ((paid60 g).map (·.2)) = g.base.firstWith ∧
      total ((cost60 g).map (·.2)) = g.base.firstWith := by
  simp [paid60, cost60, h, total]
  omega

/-- Art. 60(1)(c) has no counterpart in Art. 39 of 883/2004: a person with sclerogenic
    pneumoconiosis, aggravated after work in Germany, with no right under German legislation,
    receives 600 from Belgium under 1408/71, but 400 plus a supplement of 0 under 883/2004. -/
theorem art60_c_differs :
    let g : OldAggravation :=
      { base := { first := .BE, activityElsewhere := some .DE, firstWithout := 400,
                  firstWith := 600 },
        disease := .sclerogenicPneumoconiosis, secondEntitled := false }
    total ((paid60 g).map (·.2)) = 600 ∧
      total ((AccidentsAtWork.aggravationPayments g.base).map (·.2)) = 400 := by
  decide

/-! ## Special features of certain legislations (Art. 61) -/

/-- Art. 61(1) is Art. 40(1) of 883/2004: without insurance against accidents at work at the
    place, the sickness institution provides the benefits in kind. -/
theorem art61_1 (c : OldCase) (p : OldProvision) (h : oldBenefitsInKind c = some p)
    (hp : c.place ≠ c.competent) (hi : c.insuranceAtPlace = false) :
    p.providerBranch = .sickness := by
  unfold oldBenefitsInKind at h
  simp only [hp, ↓reduceIte] at h
  repeat' split at h
  all_goals first | (cases h; simp [OldCase.onBehalf, hi]) | simp at h

/-- Art. 61(2): where the competent legislation makes wholly cost-free benefits in kind
    conditional on the use of the employer's medical service, the benefits provided under
    Arts. 52 and 55(1) are deemed provided by that service. -/
def art61CostFree (serviceRequired usedService : Bool) (b : OldBasis) : Bool :=
  !serviceRequired || usedService || b.onBehalf

/-- Art. 61(3): where the competent legislation has an employer's liability scheme, the benefits in
    kind provided under Arts. 52 and 55(1) are deemed provided at the request of the competent
    institution. -/
def art61Requested (employerLiability requested : Bool) (b : OldBasis) : Bool :=
  !employerLiability || requested || b.onBehalf

/-- Who provides the benefits in kind. -/
inductive Provider where
  | institution (state : MemberState) (branch : AccidentsAtWork.Branch)
  /-- Art. 61(4): the employer or the insurer involved. -/
  | employerOrInsurer
  deriving DecidableEq, Repr

/-- Art. 61(4): where the competent scheme of compensation for accidents at work is not compulsory
    insurance, the benefits in kind are provided directly by the employer or the insurer.
    Assumption: this replaces the provision on behalf of the competent institution in the cases of
    Arts. 52 and 55(1); in the competent State national law decides. -/
def art61Provider (compulsoryInsurance : Bool) (p : OldProvision) : Provider :=
  if !compulsoryInsurance && p.basis.onBehalf then .employerOrInsurer
  else .institution p.provider p.providerBranch

/-- Art. 61(2) and (3): in the cases of Arts. 52 and 55(1) the conditions are always met. -/
theorem art61_deemed (s u : Bool) (b : OldBasis) (h : b.onBehalf = true) :
    art61CostFree s u b = true ∧ art61Requested s u b = true := by
  simp [art61CostFree, art61Requested, h]

/-- Without the Regulation: a legislation that takes earlier accidents at work or occupational
    diseases into consideration counts only those under its own legislation (`foreign`: the
    earlier accident occurred or was confirmed under the legislation of another Member State). -/
def nationalEarlierCounted (nationalCountsEarlier foreign : Bool) : Bool :=
  nationalCountsEarlier && !foreign

/-- Art. 61(5): where a legislation takes into consideration accidents at work or occupational
    diseases which occurred or were confirmed previously, it also takes into consideration those
    which occurred or were confirmed previously under the legislation of another Member State, as
    if they had occurred under its own, without further condition. -/
def art61EarlierCounted (nationalCountsEarlier _foreign : Bool) : Bool := nationalCountsEarlier

/-- Art. 61(5) only adds: every earlier accident counted without the Regulation is counted with
    it, and a foreign one is counted where only a domestic one would have been. -/
theorem art61_5_adds (n f : Bool) (h : nationalEarlierCounted n f = true) :
    art61EarlierCounted n f = true := by
  cases n <;> simp_all [nationalEarlierCounted, art61EarlierCounted]

theorem art61_5_foreign :
    nationalEarlierCounted true true = false ∧ art61EarlierCounted true true = true := by
  decide

/-- Art. 61(6): the same for accidents or diseases which occurred or were confirmed subsequently,
    only where (1) no compensation is due for the earlier one under the legislation concerned and
    (2) no compensation is due for the later one under the legislation of the other State, that
    State having applied paragraph 5. Villano and Barion: Art. 61(5) does not cover later
    accidents. -/
def art61LaterCounted (nationalCountsLater compensationEarlier compensationLater : Bool) : Bool :=
  nationalCountsLater &&
    AccidentsAtWork.foreignAccidentEquivalent compensationEarlier compensationLater

/-- Art. 61(6) sets the same conditions as Art. 40(3) of 883/2004. -/
theorem art61_6_eq_art40_3 (a b : Bool) :
    art61LaterCounted true a b = AccidentsAtWork.foreignAccidentEquivalent a b := by
  simp [art61LaterCounted]

/-- An earlier foreign accident is always counted (Art. 61(5)); a later one not if compensation is
    due for it in the other State (Art. 61(6)(2)). -/
theorem earlier_later_differ :
    art61EarlierCounted true true = true ∧ art61LaterCounted true false true = false := by
  decide

/-! ## Several schemes and maximum period (Art. 62) -/

/-- The scheme of the State of stay or residence whose provisions apply. -/
inductive SchemeApplied where
  | single
  | steelManualWorkers
  | miners
  deriving DecidableEq, Repr

/-- Art. 62(1): where the legislation of the State of stay or residence has several insurance
    schemes, the provisions applicable to persons covered by Arts. 52 and 55(1) are those of the
    scheme for manual workers in the steel industry; but those of a special scheme for workers in
    mines and similar undertakings apply to that category of workers where the institution to
    which they submit their claim is competent to administer it. -/
def art62Scheme (severalSchemes minersScheme mineWorker institutionAdministersMiners : Bool) :
    SchemeApplied :=
  if !severalSchemes then .single
  else if minersScheme && mineWorker && institutionAdministersMiners then .miners
  else .steelManualWorkers

/-- Art. 62(1): a mine worker who claims from an institution that does not administer the miners'
    scheme gets the steel scheme. -/
theorem miner_elsewhere_steel (m : Bool) :
    art62Scheme true m true false = .steelManualWorkers := by
  cases m <;> rfl

/-- Art. 62(2): the benefits still due under a legislation that fixes a maximum period, when the
    institution takes into account (`countForeign`, at its discretion: "may") the period during
    which another State's institution already provided them. -/
def art62Remaining (maximum here elsewhere : Nat) (countForeign : Bool) : Nat :=
  maximum - (here + if countForeign then elsewhere else 0)

/-- Art. 62(2): counting the foreign period never lengthens the benefits. -/
theorem art62_foreign_le (m h e : Nat) :
    art62Remaining m h e true ≤ art62Remaining m h e false := by
  simp [art62Remaining]
  omega

/-! ## Reimbursement (Art. 63) -/

/-- The provision as `AccidentsAtWork.reimbursement` takes it. -/
def OldProvision.to883 (p : OldProvision) : AccidentsAtWork.Provision :=
  { provider := p.provider, providerBranch := p.providerBranch, legislation := p.legislation,
    payer := p.payer, payerBranch := .accidentsAtWork
    basis := match p.basis with
      | .national | .art54_2 => .national
      | .art52 | .art55b => .residence
      | .art53 | .art54_1 => .stayInCompetent
      | .art55a => .stay
      | .art55c => .authorisedTreatment }

/-- Art. 63(1) and (2): the competent institution reimburses the benefits in kind provided on its
    behalf under Arts. 52 and 55(1), on proof of actual expenditure (the procedures of Regulation
    574/72 are in `OldAccidentsProcedure` and `OldReimbursements`); Art. 63(3): other methods or
    a waiver by agreement. Nothing is reimbursed when the employer or insurer provided directly
    (Art. 61(4), assumption). -/
def art63Reimbursement (compulsoryInsurance : Bool) (p : OldProvision) (actualCost : Nat)
    (a : AccidentsAtWork.Arrangement) : Nat :=
  if p.basis.onBehalf && compulsoryInsurance then
    AccidentsAtWork.reimbursement p.to883 actualCost a
  else 0

/-- Art. 63 gives the same result as Art. 41 of 883/2004 (on actual costs, other methods or
    waiver) for the benefits provided under Arts. 52 and 55(1). -/
theorem art63_eq_art41 (p : OldProvision) (x : Nat) (a : AccidentsAtWork.Arrangement)
    (h : p.basis.onBehalf = true) :
    art63Reimbursement true p x a = AccidentsAtWork.reimbursement p.to883 x a := by
  simp [art63Reimbursement, h]

/-- Arts. 53, 54 and 63(1): benefits provided in the competent State are not reimbursed. -/
theorem art63_competent (c : OldCase) (p : OldProvision) (h : oldBenefitsInKind c = some p)
    (hp : c.place = c.competent) (b : Bool) (x : Nat) (a : AccidentsAtWork.Arrangement) :
    art63Reimbursement b p x a = 0 := by
  simp only [oldBenefitsInKind, hp, ↓reduceIte, Option.some.injEq] at h
  subst h
  simp [art63Reimbursement, AccidentsAtWork.reimbursement, OldProvision.to883,
    OldCase.inCompetent]

/-! ## Death grants (Arts. 64 to 66a) -/

/-- Art. 64: a condition of periods of insurance or residence for the acquisition, retention or
    recovery of the right to death grants is checked on the periods of every Member State. -/
def art64Qualifies (minimum : Nat) (periods : List (MemberState × Nat)) : Bool :=
  decide (minimum ≤ total (periods.map (·.2)))

/-- The same condition under the legislation of `s` alone. -/
def nationalQualifies (s : MemberState) (minimum : Nat) (periods : List (MemberState × Nat)) :
    Bool :=
  decide (minimum ≤ total ((periods.filter (·.1 == s)).map (·.2)))

/-- Art. 64: aggregation never takes a right away. -/
theorem art64_mono (s : MemberState) (m : Nat) (ps : List (MemberState × Nat))
    (h : nationalQualifies s m ps = true) : art64Qualifies m ps = true := by
  have := total_filter_le (·.1 == s) (·.2) ps
  simp only [nationalQualifies, art64Qualifies, decide_eq_true_eq] at *
  omega

/-- The deceased (Art. 65(1) and Art. 66a). `outsideScope`: a person outside the personal scope of
    the Regulation (Art. 2), an input. -/
inductive Deceased where
  | employed
  | selfEmployed
  | pensioner
  | pensionClaimant
  | familyMember
  | student
  | studentFamilyMember
  | outsideScope
  deriving DecidableEq, Repr

/-- Art. 65(1): an employed or self-employed person, a pensioner or pension claimant, or a member
    of his family; Art. 66a: by analogy, students and members of their family. -/
def art65Scope : Deceased → Bool
  | .outsideScope => false
  | _ => true

/-- Art. 65(1) and (2): death in another Member State is deemed to occur in the competent State, and
    the competent institution awards the death grants even if the person entitled resides in
    another Member State; Art. 65(3): also where the death results from an accident at work or an
    occupational disease. The rule of Art. 42 of 883/2004 (`AccidentsAtWork.art42Met`). -/
def art65Met (who : Deceased) (competent : MemberState) (t : AccidentsAtWork.Territorial)
    (placeOfDeath entitledResidence deceasedResidence : MemberState) : Bool :=
  art65Scope who &&
    AccidentsAtWork.art42Met competent t placeOfDeath entitledResidence deceasedResidence

/-- Art. 65 gives the same result as Art. 42 of 883/2004 for the persons it covers. -/
theorem art65_eq_art42 (who : Deceased) (h : art65Scope who = true) (c : MemberState)
    (t : AccidentsAtWork.Territorial) (p r d : MemberState) :
    art65Met who c t p r d = AccidentsAtWork.art42Met c t p r d := by
  simp [art65Met, h]

/-- The institution that bears the cost of a pensioner's benefits in kind. -/
inductive PensionerCover where
  /-- Art. 28: no right in the State of residence; the institution of `state` (Art. 28(2)). -/
  | art28 (state : MemberState)
  /-- Art. 28a: residence-based benefits in kind in the State of residence, which pays no
      pension; the institution of `state`. -/
  | art28a (state : MemberState)
  /-- The State of residence itself. -/
  | residenceState
  deriving DecidableEq, Repr

/-- Art. 66: the State of the institution which provides the death grants, at its own expense, as
    though the pensioner resided there: only under Art. 28 (literal reading). -/
def art66State : PensionerCover → Option MemberState
  | .art28 s => some s
  | _ => none

/-- Art. 43 of 883/2004 refers to Arts. 24 and 25, the successors of Arts. 28 and 28a. -/
def art43StateOf : PensionerCover → Option MemberState
  | .art28 s | .art28a s => some s
  | .residenceState => none

/-- The death grant of the institution bearing the cost of the pensioner's benefits in kind, under
    1408/71: Art. 66 for Art. 28 (and by analogy for members of the family, Art. 66, second
    paragraph); otherwise Art. 65, which leaves the residence of the deceased as it is. -/
def oldPensionerGrant (cover : PensionerCover) (t : AccidentsAtWork.Territorial)
    (placeOfDeath entitledResidence deceasedResidence : MemberState) : Option Bool :=
  match cover with
  | .art28 s => some (AccidentsAtWork.art43Met s t placeOfDeath entitledResidence deceasedResidence)
  | .art28a s =>
    some (AccidentsAtWork.art42Met s t placeOfDeath entitledResidence deceasedResidence)
  | .residenceState => none

/-- The same under Art. 43 of 883/2004. -/
def newPensionerGrant (cover : PensionerCover) (t : AccidentsAtWork.Territorial)
    (placeOfDeath entitledResidence deceasedResidence : MemberState) : Option Bool :=
  (art43StateOf cover).map fun s =>
    AccidentsAtWork.art43Met s t placeOfDeath entitledResidence deceasedResidence

/-- Art. 66 and Art. 43 of 883/2004 agree for a pensioner under Art. 28. -/
theorem art66_eq_art43 (s : MemberState) (t : AccidentsAtWork.Territorial) (p r d : MemberState) :
    oldPensionerGrant (.art28 s) t p r d = newPensionerGrant (.art28 s) t p r d := rfl

/-- Art. 66 does not cover a pensioner under Art. 28a: a pensioner living in Spain with a German
    pension only, whose benefits in kind Germany bears, dies in Spain; a German condition that the
    deceased resided in Germany is met under Art. 43 of 883/2004, not under 1408/71. -/
theorem art28a_pensioner_differs :
    oldPensionerGrant (.art28a .DE) { deceasedResident := true } .ES .DE .ES = some false ∧
      newPensionerGrant (.art28a .DE) { deceasedResident := true } .ES .DE .ES = some true := by
  decide

end EuLaw.Social.OldAccidentsAtWork
