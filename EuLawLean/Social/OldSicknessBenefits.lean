import EuLawLean.Social.SicknessBenefits
import EuLawLean.Social.OldPensionCoordination
import EuLawLean.Time.Reg1182_71

/-!
# Sickness and maternity benefits under Regulation (EEC) No 1408/71 (Title III, Chapter 1)

Source: Regulation (EEC) No 1408/71 of the Council of 14 June 1971 on the application of social
security schemes to employed persons, to self-employed persons and to members of their families
moving within the Community, OJ L 149, 5.7.1971, p. 2, ELI
<http://data.europa.eu/eli/reg/1971/1408/oj>, CELEX 31971R1408. Version used: the last
consolidated text, `01971R1408-20080707`, retrieved from CELLAR on 13 December 2026.

Title III, Chapter 1, Sections 1 to 3, 5a, 6 and 7: Arts. 18 to 25a and 34a to 36. Sections 4
and 5 (pension claimants and pensioners, Arts. 26 to 34) are left to another module.

The text of the Chapter is the one of Regulation (EC) No 118/97 (base `B` of the
consolidation), with Art. 22(1)(a), (1a) and (3), first subparagraph, Art. 22a, Art. 25(1) and
(1a) and Art. 34a as amended or inserted by Regulation (EC) No 631/2004 (`M7`), and Art. 23(2a)
as inserted by Regulation (EC) No 647/2005 (`M8`). The English consolidated text omits
Art. 23(2), although Art. 23(2a) refers to "paragraphs 1 and 2"; it is read in the French
consolidated text (`01971R1408-20080707`, French expression, also from CELLAR) and in the
original English text (`31971R1408`): the institution whose legislation bases cash benefits on
standard earnings takes account exclusively of the standard earnings, or of their average, for
the periods completed under that legislation. Art. 20 reads "where resident", read as "were
resident".

## When Regulation 1408/71 still applies

Between Member States of the Union it governed until 30 April 2010; it still governs relations
under the agreements listed in Art. 90(1) of Regulation (EC) No 883/2004 that have not been
modified. `governs` reuses `OldPensionCoordination.governing` and does not repeat that analysis.
For sickness benefits the old rules matter mostly for situations that arose before 1 May 2010
and for relations still under 1408/71 (`union_before_2010`).

## What is modelled

1. Art. 18: aggregation for the acquisition, retention or recovery of the right, and the
   four-month rule for seasonal workers (para. 2).
2. Benefits in kind of employed and self-employed persons and members of their families
   (`benefitsInKind`): who provides them, under which legislation, on behalf of which
   institution, and which legislation governs the length of the period.
   * Art. 19: residence outside the competent State, with the priority of a right of the members
     of the family in their State of residence (para. 2, first subparagraph) and residence-based
     schemes (para. 2, second subparagraph).
   * Art. 20: frontier workers in the competent State; their families only in urgent cases, under
     an agreement between the States or with a prior authorisation.
   * Art. 21: stay in the competent State (paras 1 to 3) and transfer of residence to it
     (para. 4).
   * Art. 22: stay outside the competent State (para. 1(a), with the list of para. 1a), return or
     transfer of residence during sickness with an authorisation that may be refused only on
     health grounds (paras 1(b) and 2, first subparagraph), treatment in another Member State
     with an authorisation (para. 1(c)) that may not be refused in the case of para. 2, second
     subparagraph, members of the family (paras 3 and 4).
   * Art. 22a: persons insured and nationals of a Member State outside Art. 2.
3. Cash benefits (Arts. 19(1)(b), 20, 21, 22(1)(ii), 25(1)(b) and 25(3)(ii)), their calculation
   (Art. 23) and substantial benefits in kind (Art. 24).
4. Unemployed persons and members of their families (Art. 25), contributions (Art. 25a).
5. Students (Art. 34a): the provisions that apply to them by analogy (`applies`).
6. Art. 35: several schemes in the State of stay or residence (para. 1), origin of the illness
   (para. 3), maximum period (para. 4). Art. 36: reimbursement between institutions.

## Comparison with Regulation (EC) No 883/2004

The successor rules are in `EuLawLean/Social/SicknessBenefits.lean`, called on 12 December 2026
(the former version of Arts. 19(1) and 20(1) of 883/2004, the Annex III of 1 November 2026).
The two Regulations agree for the insured person himself: the same institution provides the
benefits in kind, under the same legislation, on behalf of the same institution
(`insured_worker_same`); the authorisation for treatment must be granted in the same cases
(`mustGrant22_eq`); cash benefits, their calculation and substantial benefits in kind follow the
same rules (reused, not redefined). The refund between institutions has the same two methods,
but the categories refunded by lump sums are not the same: Arts. 94 and 95 of Regulation 574/72
apply to every creditor State, Art. 63 of Regulation 987/2009 only to the States of its Annex 3
(`OldReimbursements`). They differ:
* Art. 18 does not aggregate for the duration of the right, Art. 6 of 883/2004 does
  (`duration_aggregated_only_in_883`); 883/2004 has no four-month rule for seasonal workers
  (`seasonal_kept_only_in_1408`).
* Art. 20: the family of a frontier worker needs an agreement, an authorisation or an urgency to
  be treated in the competent State; Art. 18 of 883/2004 restricts only the families of
  frontier workers whose competent State is listed in Annex III (tests).
* Arts. 21(2) and 22(3): benefits in kind of members of the family who reside in a Member State
  other than that of the insured person are provided on behalf of the institution of their own
  State of residence, which also issues the authorisation for treatment; under Art. 20(4) of
  883/2004 that is so only where that State has opted for fixed amounts (`separate_family`).
* Art. 22(1)(b): return or transfer of residence during sickness needs an authorisation; Art. 17
  of 883/2004 gives the benefits in the new State of residence without one
  (`transfer_needs_authorisation`).
* Art. 19(2), second subparagraph: a residence-based scheme bears the cost for the family only
  if the spouse or the person looking after the children is active there; Art. 32(2) of
  883/2004 also where that person receives a pension (`spouse_pensioner_differs`).
* Art. 35(1): the scheme covering manual workers in the steel industry, or the miners' scheme;
  Art. 23 of Regulation (EC) No 987/2009: the general scheme for employed persons. They agree
  where the steel workers are in the general scheme and the miners' rule does not apply
  (`schemes_agree`); they differ for a miner under a miners' scheme (`miners_differ`).

## Case law

Operative parts read on CELLAR on 13 December 2026; all four interpret earlier versions of
Art. 22:
* C-368/98 Vanbraekel, 12 July 2001 (CELEX 61998CJ0368), on Arts. 22 and 36 as amended by
  Regulation (EEC) No 2001/83: the institution of the place of stay provides the benefits under
  its own rules as if the person were registered with it; after an unfounded refusal the
  competent institution reimburses what that institution would have borne; Art. 36 gives the
  insured person no right to the reimbursement of all the costs (point 2).
* C-56/01 Inizan, 23 October 2003 (CELEX 62001CJ0056), on Art. 22(2), second subparagraph, as
  amended by Regulation (EC) No 118/97: the authorisation may not be refused where the
  treatment is among the benefits of the State of residence and treatment which is the same or
  equally effective cannot be obtained there without undue delay (point 2).
* C-145/03 Keller, 12 April 2005 (CELEX 62003CJ0145), on Art. 22(1)(a)(i) and (c)(i) as amended
  by Regulation 2001/83: the competent institution is bound by the findings of the doctors
  authorised by the institution of stay; treatment in a non-member country decided for reasons
  of vital urgency is borne by the institution of stay under its legislation and reimbursed
  under Art. 36 (`keller`).
* C-372/04 Watts, 16 May 2006 (CELEX 62004CJ0372), on Art. 22 as amended by Regulation 118/97:
  the acceptable waiting time rests on an objective medical assessment (point 1); the right
  under Art. 22(1)(c)(i) covers the medical services and the inextricably linked costs of the
  stay in hospital, not the ancillary costs of travel (point 3, `CostItem`).
Art. 22(1)(a) in the version modelled ("necessary on medical grounds", Regulation 631/2004)
replaced the earlier "immediate benefits" interpreted in Keller; the earlier wording is not
modelled.

## Assumptions (also stated at each definition)

* Art. 19(2): a member of the family entitled to benefits in kind under the legislation of the
  State of residence on a ground other than residence alone is outside the Chapter as a member
  of the family (`familyExcluded`): his or her right is a separate case, with that State as the
  competent State. The second subparagraph governs only the benefits received in the State of
  residence.
* Art. 21(1): "as though he were resident there" covers any benefit in kind, scheduled
  treatment included, without authorisation.
* Arts. 20, 21 and 34a: a student residing outside the competent State has no right under the
  Chapter in the competent State; national law decides. A person covered only by Art. 22a has
  no right under the Chapter in the competent State nor, when residing outside it, in the State
  of residence (Arts. 19 to 21 are not extended).
* Art. 22a extends Art. 22(1)(a) and (c) and (1a), not Art. 22(2): the text gives the persons it
  covers no mandatory ground for the authorisation (`mustGrant22_art22a`). Art. 18 applies to
  them through the opening words of Art. 22(1).
* Art. 22(2), second subparagraph: "the time normally necessary" is read, after Inizan and
  Watts, as the medically justifiable time limit of Art. 20(2) of 883/2004.
* Arts. 21(2) and 22(3)(a): the field `onBehalf` is the institution on whose behalf the
  benefits are provided, which refunds them under Art. 36; how that institution is itself
  reimbursed (lump sums under Regulation (EEC) No 574/72) is in `OldReimbursements`.
* Art. 18(2): the four months are counted under Art. 3(1) and (2)(c) of Regulation (EEC,
  Euratom) No 1182/71, from the last day of insurance to the same date four months later; the
  other reading (four calendar months from the first day without insurance) is available as
  `FourMonthReading.calendar` and differs after the last day of a month longer than the month
  four months later (tests).
* Art. 18(1) names the acquisition, retention and recovery of the right, not its duration; the
  model reads the silence literally (`duration_aggregated_only_in_883`). Art. 35(4) separately
  allows the periods of benefits already provided elsewhere to count against a maximum
  period.
* Art. 25(4): the extension for force majeure runs to the date fixed by the competent
  institution, capped by the limit of its legislation.

## Not modelled

National law is an input: who is insured or a member of the family, the basket of benefits, the
amounts and periods. The lists of the Administrative Commission (Arts. 22(1a) and 24(2)) and the
procedures of Regulation (EEC) No 574/72 (Art. 36(2)) are inputs. The period of Art. 69(1)(c),
which bounds Art. 25(1), is an input (Art. 69 belongs to Chapter 6). Not modelled: the earlier
versions of the Chapter, Arts. 26 to 34 (pension claimants and pensioners), Regulation 574/72.
-/

namespace EuLaw.Social.OldSicknessBenefits

open EuLaw.Time EuLaw.Social.SocialSecurity
open EuLaw.Social
open EuLaw.Social.SicknessBenefits (Role Purpose Request CashProvision Method)

/-! ## When Regulation 1408/71 governs -/

/-- Art. 90(1) of 883/2004, as modelled in `OldPensionCoordination.governing`: Regulation 1408/71
    governs the relation on the date. -/
def governs (f : OldPensionCoordination.Framework) (d : Date) : Bool :=
  OldPensionCoordination.governing f d == .reg1408

/-- Between Member States of the Union, the Chapter governs situations before 1 May 2010 only. -/
theorem union_before_2010 (d : Date) :
    governs .union d = true ↔ d.toDays < OldPensionCoordination.application883.toDays := by
  unfold governs OldPensionCoordination.governing
  by_cases h : d < OldPensionCoordination.application883
  · simp only [h, ↓reduceIte, beq_self_eq_true, true_iff]; exact h
  · simp only [h, ↓reduceIte]
    constructor
    · intro hx; simp at hx
    · intro hx; exact absurd hx h

/-! ## Aggregation (Art. 18) -/

/-- What the national legislation makes conditional upon periods of insurance, employment or
    residence. -/
inductive PeriodPurpose where
  | acquisition
  | retention
  | recovery
  /-- The duration of the right (named in Art. 6 of 883/2004, not in Art. 18(1)). -/
  | duration
  deriving DecidableEq, Repr

/-- Art. 18(1): aggregation for the acquisition, retention or recovery of the right to benefits.
    The duration of the right is not named. -/
def aggregates18 : PeriodPurpose → Bool
  | .duration => false
  | _ => true

/-- Art. 6 of 883/2004: aggregation for the acquisition, retention, duration or recovery of the
    right. -/
def aggregates883 (_p : PeriodPurpose) : Bool := true

/-- Art. 18(1) and Art. 6 of 883/2004 differ only on the duration of the right. -/
theorem duration_aggregated_only_in_883 (p : PeriodPurpose) :
    aggregates18 p ≠ aggregates883 p ↔ p = .duration := by
  cases p <;> simp [aggregates18, aggregates883]

/-- A period of insurance, employment or residence completed under the legislation of a Member
    State, in months. -/
structure Spell where
  state : MemberState
  months : Nat
  deriving DecidableEq, Repr

/-- The months of a list of periods. -/
def months (l : List Spell) : Nat := total (l.map (·.months))

/-- Art. 18(1): a condition of `required` months, for a purpose that Art. 18 covers, is satisfied
    by the periods of all Member States "as if" completed under the competent legislation; for
    the duration of the right only the periods of the competent State count. -/
def satisfied18 (p : PeriodPurpose) (competent : MemberState) (required : Nat)
    (l : List Spell) : Bool :=
  if aggregates18 p then decide (required ≤ months l)
  else decide (required ≤ months (l.filter (·.state == competent)))

theorem months_filter_le (f : Spell → Bool) (l : List Spell) :
    months (l.filter f) ≤ months l := by
  induction l with
  | nil => simp [months]
  | cons s l ih =>
    simp only [months, List.filter_cons] at ih ⊢
    split <;> simp only [List.map_cons, total] <;> omega

/-- Art. 18(1): aggregation never makes a condition harder to satisfy than the periods of the
    competent State alone. -/
theorem satisfied18_of_own (p : PeriodPurpose) (c : MemberState) (r : Nat) (l : List Spell)
    (h : r ≤ months (l.filter (·.state == c))) : satisfied18 p c r l = true := by
  unfold satisfied18
  have := months_filter_le (·.state == c) l
  split <;> simp only [decide_eq_true_eq] <;> omega

/-- How the four months of Art. 18(2) are counted. -/
inductive FourMonthReading where
  /-- Regulation (EEC, Euratom) No 1182/71, Art. 3(1) and (2)(c): the period runs from the day
      after the last day of insurance and ends with the day that has the same date, four months
      later, as the last day of insurance (`Reg1182_71.Period.lastDay`). Art. 3(4) is not
      applied: the break is not a time limit for an act. -/
  | reg1182
  /-- Four calendar months counted from the first day without insurance. -/
  | calendar
  deriving DecidableEq, Repr

/-- The last day of a break that does not exceed four months, as a day number. -/
def fourMonthsEnd (r : FourMonthReading) (lastInsured : Date) : Nat :=
  match r with
  | .reg1182 => Reg1182_71.Period.lastDay lastInsured (.months 4)
  | .calendar => ((lastInsured.addDays 1).addMonths 4).toDays - 1

/-- Art. 18(2): the person has not ceased to be insured for a period exceeding four months:
    insurance resumes at the latest on the day after the last day of the four months. The
    default reading is that of Regulation 1182/71 (assumption). -/
def withinFourMonths (lastInsured resumed : Date) (r : FourMonthReading := .reg1182) : Bool :=
  decide (resumed.toDays ≤ fourMonthsEnd r lastInsured + 1)

/-- Art. 18(2): the periods before a break in insurance are taken into account if the break is
    allowed by the competent legislation (an input) or, for a seasonal worker, if it does not
    exceed four months. -/
def keptBeforeBreak (seasonal nationalAllowed : Bool) (lastInsured resumed : Date) : Bool :=
  nationalAllowed || (seasonal && withinFourMonths lastInsured resumed)

/-- Art. 6 of 883/2004 has no rule on seasonal workers: the competent legislation decides. -/
def keptBeforeBreak883 (nationalAllowed : Bool) : Bool := nationalAllowed

/-- Art. 18(2) only adds to what national law keeps. -/
theorem kept_883_implies_1408 (s : Bool) (n : Bool) (a b : Date) (h : keptBeforeBreak883 n) :
    keptBeforeBreak s n a b = true := by
  simp_all [keptBeforeBreak, keptBeforeBreak883]

/-- Art. 18(2): a seasonal worker back in insurance within four months keeps the earlier periods
    where the competent legislation would lose them; Regulation 883/2004 does not. -/
theorem seasonal_kept_only_in_1408 (a b : Date) (h : withinFourMonths a b = true) :
    keptBeforeBreak true false a b = true ∧ keptBeforeBreak883 false = false := by
  simp [keptBeforeBreak, keptBeforeBreak883, h]

/-! ## Persons covered (Arts. 2, 22a and 34a) -/

/-- The category of the insured person. -/
inductive Category where
  /-- An employed or self-employed person (Arts. 1(a) and 2). -/
  | worker
  /-- A student (Art. 1(ca)), Art. 34a. -/
  | student
  /-- A national of a Member State insured under the legislation of a Member State, outside
      Art. 2, Art. 22a. -/
  | insuredNational
  deriving DecidableEq, Repr

/-- The provisions of the Chapter whose personal scope differs. -/
inductive Rule where
  | art18
  | art19
  | art20
  | art21
  /-- Art. 22(1)(a): stay. -/
  | art22_1a
  /-- Art. 22(1)(b): return or transfer of residence. -/
  | art22_1b
  /-- Art. 22(1)(c): treatment in another Member State. -/
  | art22_1c
  /-- Art. 22(1a): the list of benefits that need a prior agreement. -/
  | art22list
  /-- Art. 22(2), first subparagraph: refusal of the authorisation of para. 1(b). -/
  | art22_2first
  /-- Art. 22(2), second subparagraph: authorisation of para. 1(c) not refused. -/
  | art22_2second
  /-- Art. 22(3): members of the family. -/
  | art22_3
  | art23
  | art24
  /-- Section 6 (Art. 35) and Section 7 (Art. 36). -/
  | sections6and7
  deriving DecidableEq, Repr

/-- Whether a provision applies to a category.
    * Employed and self-employed persons: the whole Chapter.
    * Art. 34a: "Articles 18, 19, 22(1)(a) and (c) and (1a), 22(2), second subparagraph, 22(3),
      23 and 24 and sections 6 and 7" apply by analogy to students and their families.
    * Art. 22a: Art. 22(1)(a) and (c) and (1a) apply to insured nationals and the members of
      their families residing with them; Art. 18 through the opening words of Art. 22(1), and
      Sections 6 and 7 by their own terms (assumption). -/
def applies : Category → Rule → Bool
  | .worker, _ => true
  | .student, r => !(r == .art20 || r == .art21 || r == .art22_1b || r == .art22_2first)
  | .insuredNational, r =>
    r == .art18 || r == .art22_1a || r == .art22_1c || r == .art22list || r == .sections6and7

/-- Art. 34a: Arts. 20, 21, 22(1)(b) and 22(2), first subparagraph, do not apply to students. -/
theorem student_exclusions :
    applies .student .art20 = false ∧ applies .student .art21 = false ∧
      applies .student .art22_1b = false ∧ applies .student .art22_2first = false := by decide

/-- Art. 22a gives no more than Art. 34a gives students. -/
theorem art22a_within_students (r : Rule) (h : applies .insuredNational r = true) :
    applies .student r = true := by
  cases r <;> simp_all [applies]

/-! ## Benefits in kind (Arts. 19 to 22a) -/

/-- A request for benefits in kind. For a member of the family, `competent` is the competent
    State of the insured person and `insuredResidence` the State where the insured person
    resides. -/
structure Case where
  category : Category := .worker
  role : Role := .insured
  competent : MemberState
  residence : MemberState
  /-- The Member State where the benefits in kind are provided. -/
  place : MemberState
  insuredResidence : MemberState := residence
  /-- Art. 1(b): the insured person is a frontier worker. -/
  frontierWorker : Bool := false
  purpose : Purpose := .stay
  /-- Art. 22(1)(a): the benefits become necessary on medical grounds during the stay, taking
      into account their nature and the expected length of the stay. -/
  medicalGrounds : Bool := true
  /-- Art. 22(1a): on the list of the Administrative Commission (an input). -/
  priorAgreementListed : Bool := false
  priorAgreement : Bool := false
  /-- Arts. 20 and 22(1)(c): authorisation of the competent institution, or of the institution
      of Art. 22(3)(b). -/
  authorised : Bool := false
  /-- Art. 20: urgent case. -/
  urgent : Bool := false
  /-- Art. 20: agreement between the States concerned or their competent authorities. -/
  interStateAgreement : Bool := false
  /-- Art. 19(2), first subparagraph: the member of the family is entitled to benefits in kind
      under the legislation of the State of residence (other than by residence alone). -/
  familyEntitledAtResidence : Bool := false
  /-- Art. 19(2), second subparagraph: in the State of residence the right to benefits in kind
      is not subject to conditions of insurance or employment. -/
  residenceSchemeUniversal : Bool := false
  /-- Art. 19(2), second subparagraph: the spouse or the person looking after the children
      pursues a professional or trade activity in the State of residence. -/
  spouseActiveAtResidence : Bool := false
  /-- Art. 22a: national of a Member State. -/
  national : Bool := true
  deriving Repr

/-- The provision that gives the right. -/
inductive Ground where
  /-- National law alone (residence in the competent State, or Art. 19(2), second
      subparagraph, last words). -/
  | national
  | art19
  | art20
  | art21
  | art22
  | art25
  deriving DecidableEq, Repr

/-- Who provides benefits in kind, under which legislation, on behalf of which institution, and
    which legislation governs the length of the period where the text says so. -/
structure Provision where
  ground : Ground
  provider : MemberState
  legislation : MemberState
  /-- The institution on whose behalf the benefits are provided, which refunds them (Art. 36). -/
  onBehalf : MemberState
  /-- Art. 22(1)(i) and (3)(a): the legislation governing the length of the period; `none` where
      the text does not separate it from the legislation applied. -/
  duration : Option MemberState := none
  deriving DecidableEq, Repr

/-- National law alone, in a State. -/
def nationalIn (s : MemberState) : Provision := ⟨.national, s, s, s, none⟩

/-- Art. 19(2), first subparagraph: the members of the family are covered "in so far as they are
    not entitled to such benefits under the legislation of the State in whose territory they
    reside" (assumption: a right other than by residence alone; the residence-based right falls
    under the second subparagraph). -/
def familyExcluded (c : Case) : Bool :=
  c.role == .familyMember && !c.residenceSchemeUniversal && c.familyEntitledAtResidence

/-- Art. 19(2), second subparagraph: benefits in kind received by the family in a State with a
    residence-based scheme are on behalf of the institution of the insured person, unless the
    spouse or the person looking after the children is active in that State. -/
def residenceSchemeOwn (c : Case) : Bool :=
  c.role == .familyMember && c.residenceSchemeUniversal && c.spouseActiveAtResidence

/-- Arts. 21(2), second subparagraph, and 22(3): a member of the family residing in a Member
    State other than the one where the insured person resides. -/
def separateFamily (c : Case) : Bool := c.role == .familyMember && c.residence != c.insuredResidence

/-- Art. 19(1)(a) and (2): in the State of residence, by its institution, under its legislation,
    on behalf of the competent institution. -/
def art19 (c : Case) : Option Provision :=
  if applies c.category .art19 then
    if residenceSchemeOwn c then some (nationalIn c.residence)
    else some ⟨.art19, c.residence, c.residence, c.competent, none⟩
  else none

/-- Art. 20: a frontier worker obtains benefits in the competent State, from the competent
    institution under its legislation, as though he were resident there. Members of his family
    under the same conditions, but, except in urgent cases, only under an agreement between the
    States (or their competent authorities) or, failing that, with a prior authorisation. -/
def art20 (c : Case) : Option Provision :=
  if applies c.category .art20 ∧
      (c.role = .insured ∨ c.urgent = true ∨ c.interStateAgreement = true ∨ c.authorised = true)
  then some ⟨.art20, c.competent, c.competent, c.competent, none⟩
  else none

/-- Art. 21(1) and (2): a person residing outside the competent State who stays there receives
    benefits under its legislation as though resident there, even if already received for the
    same case. For members of the family residing in a State other than that of the insured
    person, the institution of the place of stay provides them on behalf of the institution of
    their place of residence. Art. 21(3): not for frontier workers and their families (Art. 20
    instead). -/
def art21 (c : Case) : Option Provision :=
  if applies c.category .art21 then
    if separateFamily c then some ⟨.art21, c.competent, c.competent, c.residence, none⟩
    else some ⟨.art21, c.competent, c.competent, c.competent, none⟩
  else none

/-- Art. 22a: the person is a national, and a member of the family resides with the insured
    person. Always true for the other categories. -/
def art22aOk (c : Case) : Bool :=
  c.category != .insuredNational ||
    (c.national && (c.role == .insured || c.residence == c.insuredResidence))

/-- Art. 22(1)(a) with (1a), and (1)(c): the condition for the stay or for the treatment. -/
def art22Condition (c : Case) : Bool :=
  match c.purpose with
  | .stay => applies c.category .art22_1a && c.medicalGrounds &&
      (!(applies c.category .art22list && c.priorAgreementListed) || c.priorAgreement)
  | .treatment => applies c.category .art22_1c && c.authorised

/-- Art. 22(1)(i): benefits in kind by the institution of the place of stay under its
    legislation, as though insured with it, on behalf of the competent institution; the length of
    the period is governed by the legislation of the competent State. Art. 22(3)(a): for members
    of the family residing in a Member State other than that of the insured person, on behalf of
    the institution of their State of residence, whose legislation governs the period. -/
def art22 (c : Case) : Option Provision :=
  if art22Condition c && art22aOk c then
    if separateFamily c && applies c.category .art22_3 then
      some ⟨.art22, c.place, c.place, c.residence, some c.residence⟩
    else some ⟨.art22, c.place, c.place, c.competent, some c.competent⟩
  else none

/-- Arts. 19 to 22a: who provides the benefits in kind, under which legislation, on behalf of
    which institution; `none` if the Chapter gives no right.
    * Art. 19(2), first subparagraph: a member of the family with a right in the State of
      residence is a separate case (`familyExcluded`).
    * In the State of residence: national law if it is the competent State, Art. 19 otherwise.
    * In the competent State: Art. 20 for frontier workers and their families, Art. 21
      otherwise (Art. 21(3)).
    * Elsewhere: Art. 22(1)(a) or (c), with Art. 22(3) and Art. 22a.
    Art. 22(4): the application of para. 1 to the insured person does not affect the right of
    the members of the family, each of whom is a separate `Case`. -/
def benefitsInKind (c : Case) : Option Provision :=
  if familyExcluded c then none
  else if c.place = c.residence then
    if c.residence = c.competent then some (nationalIn c.competent) else art19 c
  else if c.place = c.competent then
    if c.frontierWorker then art20 c else art21 c
  else art22 c

/-- Art. 22(3)(b): the institution that issues the authorisation of Art. 22(1)(c): that of the
    State of residence of members of the family residing in a Member State other than that of
    the insured person, the competent institution otherwise. -/
def authorisingInstitution (c : Case) : MemberState :=
  if separateFamily c && applies c.category .art22_3 then c.residence else c.competent

/-! ### Theorems on benefits in kind -/

/-- Arts. 19 to 22: the benefits in kind are always provided under the legislation of the
    institution that provides them. -/
theorem legislation_of_provider (c : Case) (p : Provision) (h : benefitsInKind c = some p) :
    p.legislation = p.provider := by
  unfold benefitsInKind art19 art20 art21 art22 nationalIn at h
  repeat' split at h
  all_goals first
    | (simp only [Option.some.injEq] at h; subst h; rfl)
    | simp at h

/-- Art. 21(1): a person who is not a frontier worker needs no authorisation to be treated in
    the competent State. -/
theorem art21_without_authorisation (c : Case) (hc : c.category = .worker)
    (hr : c.role = .insured) (hp : c.place = c.competent) (hres : c.residence ≠ c.competent)
    (hf : c.frontierWorker = false) :
    benefitsInKind c = some ⟨.art21, c.competent, c.competent, c.competent, none⟩ := by
  simp [benefitsInKind, familyExcluded, hr, hp, Ne.symm hres, hf, art21, applies, hc,
    separateFamily]

/-- Art. 20: a member of the family of a frontier worker is not treated in the competent State,
    outside an urgent case, without an agreement between the States or an authorisation. -/
theorem frontier_family_needs_authorisation (c : Case) (hr : c.role = .familyMember)
    (hp : c.place = c.competent) (hres : c.residence ≠ c.competent) (hf : c.frontierWorker = true)
    (hu : c.urgent = false) (ha : c.interStateAgreement = false) (hau : c.authorised = false) :
    benefitsInKind c = none := by
  simp [benefitsInKind, hp, Ne.symm hres, hf, art20, hr, hu, ha, hau]

/-- Art. 34a: a student residing outside the competent State has no right under the Chapter in
    the competent State (Arts. 20 and 21 are not extended to students). -/
theorem student_not_in_competent (c : Case) (hc : c.category = .student)
    (hp : c.place = c.competent) (hres : c.residence ≠ c.competent) : benefitsInKind c = none := by
  simp [benefitsInKind, hp, Ne.symm hres, art20, art21, applies, hc]

/-- Art. 22(1)(c): treatment in a third Member State needs an authorisation. -/
theorem treatment_needs_authorisation (c : Case) (hp : c.place ≠ c.residence)
    (hc : c.place ≠ c.competent) (hu : c.purpose = .treatment) (ha : c.authorised = false) :
    benefitsInKind c = none := by
  simp [benefitsInKind, hp, hc, art22, art22Condition, hu, ha]

/-- Art. 22(3): members of the family residing in a Member State other than that of the insured
    person receive benefits during a stay on behalf of the institution of their own State of
    residence, whose legislation governs the length of the period, and that institution issues
    the authorisation for treatment. -/
theorem separate_family (c : Case) (hc : c.category = .worker) (hr : c.role = .familyMember)
    (hs : c.residence ≠ c.insuredResidence) (hx : familyExcluded c = false)
    (hp : c.place ≠ c.residence) (hpc : c.place ≠ c.competent) (h : art22Condition c = true) :
    benefitsInKind c = some ⟨.art22, c.place, c.place, c.residence, some c.residence⟩ ∧
      authorisingInstitution c = c.residence := by
  simp [benefitsInKind, hx, hp, hpc, art22, h, art22aOk, hc, separateFamily, hr, hs, applies,
    authorisingInstitution]

/-! ### Return or transfer of residence (Arts. 21(4), 22(1)(b) and 22(2)) -/

/-- A person entitled to benefits chargeable to the competent institution who returns to the
    State of residence or transfers residence to another Member State during sickness or
    maternity. -/
structure Transfer where
  category : Category := .worker
  competent : MemberState
  /-- The Member State of the new (or recovered) residence. -/
  newResidence : MemberState
  /-- Art. 22(1)(b): entitled to benefits chargeable to the competent institution. -/
  entitled : Bool := true
  authorised : Bool := false
  deriving Repr

/-- Art. 22(2), first subparagraph: the authorisation of Art. 22(1)(b) may be refused only if
    the movement would be prejudicial to the state of health or the receipt of medical
    treatment. Returns whether it must be granted. -/
def mustAuthoriseTransfer (prejudicial : Bool) : Bool := !prejudicial

/-- Art. 21(4): transfer of residence to the competent State, benefits under its legislation
    even if already received for the same case. Art. 22(1)(b) and (i): to another Member State,
    with an authorisation, benefits by the institution of the new residence on behalf of the
    competent institution, the length of the period governed by the competent legislation. -/
def transfer (t : Transfer) : Option Provision :=
  if t.newResidence = t.competent then
    if applies t.category .art21 then some ⟨.art21, t.competent, t.competent, t.competent, none⟩
    else none
  else if applies t.category .art22_1b && t.entitled && t.authorised then
    some ⟨.art22, t.newResidence, t.newResidence, t.competent, some t.competent⟩
  else none

/-- Art. 22(1)(b): without authorisation, no benefits in the new State of residence under the
    Chapter; Art. 17 of 883/2004 gives them there without one (see the tests). -/
theorem transfer_needs_authorisation (t : Transfer) (h : t.newResidence ≠ t.competent)
    (ha : t.authorised = false) : transfer t = none := by
  simp [transfer, h, ha]

/-- Art. 22(2), first subparagraph: outside a prejudice to health, no discretion. -/
theorem transfer_refused_only_on_health (p : Bool) :
    mustAuthoriseTransfer p = false ↔ p = true := by
  cases p <;> simp [mustAuthoriseTransfer]

/-! ### Authorisation for treatment (Art. 22(2), second subparagraph) -/

/-- Art. 22(2), second subparagraph: the authorisation of Art. 22(1)(c) may not be refused
    where the treatment is among the benefits of the legislation of the State of residence and
    cannot be given there within the time normally necessary, taking account of the current
    state of health and the probable course of the disease. Read, after C-56/01 Inizan
    (point 2: same or equally effective treatment without undue delay) and C-372/04 Watts
    (point 1: objective medical assessment), as `SicknessBenefits.mustGrant`. Only for the
    categories to which the subparagraph applies (not Art. 22a). -/
def mustGrant22 (cat : Category) (r : Request) : Bool :=
  applies cat .art22_2second && SicknessBenefits.mustGrant r

/-- For employed and self-employed persons and students, Art. 22(2), second subparagraph, and
    Art. 20(2), second sentence, of 883/2004 give the same mandatory grant. -/
theorem mustGrant22_eq (cat : Category) (h : cat ≠ .insuredNational) (r : Request) :
    mustGrant22 cat r = SicknessBenefits.mustGrant r := by
  cases cat <;> simp_all [mustGrant22, applies]

/-- Art. 22a does not extend Art. 22(2): no mandatory grant for the persons it covers. -/
theorem mustGrant22_art22a (r : Request) : mustGrant22 .insuredNational r = false := rfl

/-- What the patient claims for treatment received under Art. 22(1)(c). -/
inductive CostItem where
  | medicalServices
  /-- The costs of the stay in hospital inextricably linked to the treatment. -/
  | hospitalStay
  | travel
  | accommodationOutsideHospital
  deriving DecidableEq, Repr

/-- C-372/04 Watts, point 3: the right under Art. 22(1)(c)(i) covers the medical services and
    the costs of the stay in hospital inextricably linked to them. -/
def coveredBy22 : CostItem → Bool
  | .medicalServices | .hospitalStay => true
  | _ => false

/-- C-372/04 Watts, point 3 (Art. 49 EC): the ancillary costs are reimbursed only if the
    competent legislation imposes a corresponding obligation for treatment in a local hospital
    (an input). -/
def ancillaryReimbursed (i : CostItem) (nationalObligation : Bool) : Bool :=
  !coveredBy22 i && nationalObligation

/-- C-145/03 Keller: treatment in a non-member country decided by the doctors authorised by the
    institution of stay for reasons of vital urgency. -/
structure ThirdCountryTreatment where
  vitalUrgency : Bool
  /-- The legislation of the State of stay obliges its institution to provide such benefits to
      persons insured with it. -/
  stayCovers : Bool
  /-- The treatment is among the benefits of the legislation of the competent State. -/
  competentCovers : Bool
  /-- The institution of stay has assumed the cost. -/
  assumed : Bool
  deriving DecidableEq, Repr

/-- C-145/03 Keller, points 1 and 2: the institution of stay bears the cost under its
    legislation; Art. 36 then applies if the treatment is among the benefits of the competent
    State. If the institution of stay has not assumed the cost, the competent institution
    reimburses the person directly. Returns (borne by the institution of stay, refunded under
    Art. 36, reimbursed directly by the competent institution). -/
def keller (t : ThirdCountryTreatment) : Bool × Bool × Bool :=
  let entitled := t.vitalUrgency && t.stayCovers
  (entitled && t.assumed, entitled && t.assumed && t.competentCovers,
    entitled && !t.assumed && t.competentCovers)

/-! ### Comparison with Regulation 883/2004 -/

/-- The same request under Regulation 883/2004 (sickness benefits) on the date `d`. -/
def Case.to883 (c : Case) (d : Date) : SicknessBenefits.Case :=
  { date := d, role := c.role, competent := c.competent, residence := c.residence,
    place := c.place, purpose := c.purpose, medicalGrounds := c.medicalGrounds,
    priorAgreementListed := c.priorAgreementListed, priorAgreement := c.priorAgreement,
    authorised := c.authorised, insuredResidence := c.insuredResidence }

/-- Provider, legislation and institution on whose behalf (refunding under Art. 36). -/
def Provision.triple (p : Provision) : MemberState × MemberState × MemberState :=
  (p.provider, p.legislation, p.onBehalf)

/-- Provider, legislation and institution bearing the cost (refunding under Art. 35 of
    883/2004). -/
def triple883 (p : SicknessBenefits.Provision) : MemberState × MemberState × MemberState :=
  (p.provider, p.legislation, p.payer)

/-- For an employed or self-employed person himself, Regulation 1408/71 and Regulation 883/2004
    allocate benefits in kind in the same way, on any date: Arts. 19, 20, 21(1) and 22(1)(a) and
    (c) against Arts. 17, 18(1), 19 and 20 of 883/2004. The differences concern the members of
    the family, students and Art. 22(1)(b). -/
theorem insured_worker_same (c : Case) (d : Date) (hc : c.category = .worker)
    (hr : c.role = .insured) :
    (benefitsInKind c).map Provision.triple =
      (SicknessBenefits.benefitsInKind (c.to883 d)).map triple883 := by
  have hx : familyExcluded c = false := by simp [familyExcluded, hr]
  by_cases h1 : c.place = c.residence
  · by_cases h2 : c.residence = c.competent
    · simp [benefitsInKind, SicknessBenefits.benefitsInKind, Case.to883, hx, h1, h2, nationalIn,
        Provision.triple, triple883]
    · simp [benefitsInKind, SicknessBenefits.benefitsInKind, Case.to883, hx, h1, h2, art19,
        applies, hc, residenceSchemeOwn, hr, Provision.triple, triple883]
  · by_cases h3 : c.place = c.competent
    · have h4 : c.competent ≠ c.residence := h3 ▸ h1
      cases hf : c.frontierWorker <;>
        simp [benefitsInKind, SicknessBenefits.benefitsInKind, Case.to883, hx, h4, h3, hf,
          art20, art21, applies, hc, hr, separateFamily, SicknessBenefits.Case.restricted,
          Provision.triple, triple883]
    · cases hu : c.purpose <;>
        simp [benefitsInKind, SicknessBenefits.benefitsInKind, Case.to883, hx, h1, h3, hu,
          art22, art22Condition, art22aOk, applies, hc, hr, separateFamily,
          SicknessBenefits.outsideCompetent, SicknessBenefits.art19, SicknessBenefits.art20,
          SicknessBenefits.art20Payer, SicknessBenefits.Case.necessary, Provision.triple,
          triple883] <;> split <;> simp_all

/-- Art. 19(2), second subparagraph, against Art. 32(2) of 883/2004: where the spouse receives a
    pension from the State of residence but is not active there, the benefits of the family in
    that residence-based scheme are on behalf of the competent institution under 1408/71, at
    the expense of the State of residence under 883/2004. -/
theorem spouse_pensioner_differs (c : Case) (d : Date) (hc : c.category = .worker)
    (hr : c.role = .familyMember) (hp : c.place = c.residence) (hres : c.residence ≠ c.competent)
    (hu : c.residenceSchemeUniversal = true) (ha : c.spouseActiveAtResidence = false) :
    benefitsInKind c = some ⟨.art19, c.residence, c.residence, c.competent, none⟩ ∧
      (SicknessBenefits.benefitsInKind { c.to883 d with
        residenceStateBears := SicknessBenefits.residenceStateBears true true }).map triple883 =
        some (c.residence, c.residence, c.residence) := by
  simp [benefitsInKind, familyExcluded, hr, hu, hp, hres, art19, applies, hc, residenceSchemeOwn,
    ha, SicknessBenefits.residenceStateBears, SicknessBenefits.benefitsInKind, Case.to883,
    triple883]

/-! ## Cash benefits (Arts. 19(1)(b), 20, 21, 22(1)(ii) and 25) -/

/-- Arts. 19(1)(b), 22(1)(ii), 25(1)(b) and 25(3)(ii): cash benefits by the competent
    institution under its legislation; by agreement, by the institution of the place of
    residence or stay on its behalf, under the competent legislation. Arts. 20 and 21: in the
    competent State, by the competent institution. Art. 25(2): a wholly unemployed person of
    Art. 71(1)(a)(ii) or (b)(ii), first sentence, receives them under the legislation of the
    State of residence, at the cost of its institution. -/
def cashBenefits (competent place : MemberState) (agreement unemployed25_2 : Bool) :
    CashProvision :=
  if unemployed25_2 then ⟨place, place, place⟩
  else SicknessBenefits.cashBenefits competent place agreement

/-- Outside Art. 25(2), cash benefits follow Art. 21(1) of 883/2004. -/
theorem cash_same_as_883 (competent place : MemberState) (a : Bool) :
    cashBenefits competent place a false = SicknessBenefits.cashBenefits competent place a := rfl

/-! ## Calculation of cash benefits (Art. 23) -/

/-- Art. 23(1), (2) and (2a): the average earnings, average contributions or standard earnings
    are determined exclusively from the periods completed under the competent legislation, also
    where its reference period coincides with periods completed elsewhere. The same rule as
    Art. 21(2) to (4) of 883/2004, reused: rounded down, `none` if no own period. -/
def average23 (competent : MemberState) (first last : Nat)
    (l : List SicknessBenefits.IncomePeriod) : Option Nat :=
  SicknessBenefits.averageBasis competent first last l

/-- Art. 23(1) and (2a): earnings in other Member States never change the average. -/
theorem average23_ignores_foreign (competent : MemberState) (first last : Nat)
    (l f : List SicknessBenefits.IncomePeriod) (h : ∀ p ∈ f, p.state ≠ competent) :
    average23 competent first last (l ++ f) = average23 competent first last l :=
  SicknessBenefits.average_ignores_foreign competent first last l f h

/-- Art. 23(3): where the amount varies with the number of members of the family, those resident
    in another Member State count as if resident in the competent State. The list gives the
    State of residence of each member. -/
def familyCount23 (members : List MemberState) : Nat := members.length

/-- The count of a rule limited to members resident in the competent State. -/
def residentCount (competent : MemberState) (members : List MemberState) : Nat :=
  (members.filter (· == competent)).length

/-- Art. 23(3): the count is never lower than the residents alone. -/
theorem familyCount23_ge (competent : MemberState) (members : List MemberState) :
    residentCount competent members ≤ familyCount23 members :=
  List.length_filter_le _ _

/-! ## Substantial benefits in kind (Art. 24) -/

/-- Art. 24(1): a prosthesis, a major appliance or another substantial benefit in kind recognised
    by the institution of a Member State before the person becomes insured with the institution
    of another Member State is provided at the expense of the first institution, even if granted
    afterwards. Art. 24(2): the list of the Administrative Commission is an input (`listed`). The
    same rule as Art. 33 of 883/2004, reused. -/
def substantialPayer24 (b : SicknessBenefits.SubstantialBenefit) (competent : MemberState) :
    MemberState :=
  SicknessBenefits.substantialPayer b competent

/-- Art. 24(1): the first institution keeps the cost, whichever State is now competent. -/
theorem substantial24_first (b : SicknessBenefits.SubstantialBenefit) (c : MemberState)
    (hl : b.listed = true) (hr : b.recognised < b.newInsurance) :
    substantialPayer24 b c = b.recognisedBy :=
  SicknessBenefits.substantial_first_institution b c hl hr

/-! ## Unemployed persons (Arts. 25 and 25a) -/

/-- An unemployed person who goes to another Member State to seek employment, with the
    unemployment benefits of Art. 69(1), or of Art. 71(1)(b)(ii), second sentence. -/
structure JobSeeker where
  competent : MemberState
  /-- The Member State where the person seeks employment. -/
  place : MemberState
  /-- The date of the benefits in kind. -/
  date : Date
  /-- The end of the period of Art. 69(1)(c) (an input). -/
  art69End : Date
  /-- Art. 25(4): the date to which the competent institution extends the period for force
      majeure, if it does. -/
  extension : Option Date := none
  /-- Art. 25(4): the limit fixed by the competent legislation. -/
  nationalLimit : Date := art69End
  medicalGrounds : Bool := true
  /-- Art. 25(1a) with Art. 22(1a). -/
  priorAgreementListed : Bool := false
  priorAgreement : Bool := false
  deriving Repr

/-- Art. 25(1) and (4): the last day of the period; an extension for force majeure is capped by
    the limit of the competent legislation and never shortens the period. -/
def periodEnd25 (j : JobSeeker) : Date :=
  match j.extension with
  | none => j.art69End
  | some e =>
    let capped := if e ≤ j.nationalLimit then e else j.nationalLimit
    if j.art69End ≤ capped then capped else j.art69End

/-- Art. 25(1)(a) and (1a): benefits in kind which become necessary on medical grounds during the
    stay in the State where the person seeks employment, within the period, by its institution
    under its legislation, on behalf of the competent institution. -/
def art25_1 (j : JobSeeker) : Option Provision :=
  if j.date ≤ periodEnd25 j ∧ j.medicalGrounds = true ∧
      (j.priorAgreementListed = false ∨ j.priorAgreement = true)
  then some ⟨.art25, j.place, j.place, j.competent, none⟩
  else none

/-- Art. 25(4): the period never ends before the period of Art. 69(1)(c). -/
theorem periodEnd25_ge (j : JobSeeker) : j.art69End.toDays ≤ (periodEnd25 j).toDays := by
  unfold periodEnd25
  split
  · exact Nat.le_refl _
  · rename_i e _
    dsimp only
    by_cases h1 : j.art69End ≤ (if e ≤ j.nationalLimit then e else j.nationalLimit)
    · simp only [h1, ↓reduceIte]; exact h1
    · simp only [h1, ↓reduceIte]; exact Nat.le_refl _

/-- Art. 25(4): an extension never goes beyond the limit of the competent legislation (or the
    period of Art. 69(1)(c) if that is later). -/
theorem periodEnd25_le (j : JobSeeker) :
    (periodEnd25 j).toDays ≤ max j.art69End.toDays j.nationalLimit.toDays := by
  unfold periodEnd25
  split
  · omega
  · dsimp only
    have hcap : ∀ e : Date, (if e ≤ j.nationalLimit then e else j.nationalLimit).toDays ≤
        j.nationalLimit.toDays := by
      intro e; split <;> rename_i h
      · exact h
      · exact Nat.le_refl _
    rename_i e _
    by_cases h1 : j.art69End ≤ (if e ≤ j.nationalLimit then e else j.nationalLimit)
    · simp only [h1, ↓reduceIte]; have := hcap e; omega
    · simp only [h1, ↓reduceIte]; omega

/-- Art. 25(1)(b), last sentence: no unemployment benefit under Art. 69(1) for the period during
    which cash sickness benefits are received. -/
def unemploymentPaid (cashSickness : Bool) (unemployment : Nat) : Nat :=
  if cashSickness then 0 else unemployment

/-- Art. 25(1)(b): the two never overlap. -/
theorem no_overlap (u : Nat) : unemploymentPaid true u = 0 := rfl

/-- Art. 25(2): a wholly unemployed person of Art. 71(1)(a)(ii) or (b)(ii), first sentence,
    receives benefits in kind under the legislation of the State of residence as though last
    employed there, at the cost of its institution. -/
def art25_2 (residence : MemberState) : Provision := ⟨.art25, residence, residence, residence, none⟩

/-- Art. 25(2) gives the result that Art. 11(3)(c) of 883/2004 gives by making the State of
    residence, which pays the unemployment benefits under Art. 65, the competent State. -/
theorem art25_2_same_as_883 (residence : MemberState) (d : Date) :
    some (art25_2 residence).triple = (SicknessBenefits.benefitsInKind
      { date := d, competent := residence, residence := residence, place := residence }).map
      triple883 := by
  simp [art25_2, Provision.triple, SicknessBenefits.benefitsInKind, triple883]

/-- Art. 25(3)(i): the members of the family of an unemployed person who satisfies the conditions
    of the State responsible for the unemployment benefits receive benefits in kind wherever they
    reside or stay, by the institution of that place, on behalf of the competent institution of
    that State. -/
def art25_3 (unemploymentState place : MemberState) (entitled : Bool) : Option Provision :=
  if entitled then some ⟨.art25, place, place, unemploymentState, none⟩ else none

/-- Art. 25a: the institution responsible under Art. 25(2) may deduct the contributions of
    unemployed persons for sickness and maternity if its legislation provides for it. -/
def deduction25a (under25_2 nationalDeduction : Bool) (contribution : Nat) : Nat :=
  if under25_2 && nationalDeduction then contribution else 0

/-- Art. 25a: no deduction outside Art. 25(2). -/
theorem deduction25a_only_25_2 (n : Bool) (c : Nat) : deduction25a false n c = 0 := rfl

/-! ## Miscellaneous provisions (Art. 35) -/

/-- The sickness schemes of the legislation of the State of stay or residence, identified by
    numbers (national law, an input). -/
structure Schemes where
  /-- The scheme covering manual workers in the steel industry. -/
  steelManualWorkers : Nat
  /-- The general scheme for employed persons. -/
  generalEmployed : Nat
  /-- The special scheme for workers in mines and similar undertakings, if any. -/
  miners : Option Nat := none
  deriving DecidableEq, Repr

/-- Art. 35(1), for Arts. 19, 21(1), 22, 25, 26, 28(1), 29(1) and 31: the scheme covering manual
    workers in the steel industry; the miners' scheme for miners and the members of their
    families if the legislation has one and the institution applied to administers it. -/
def scheme35 (s : Schemes) (miner administers : Bool) : Nat :=
  match s.miners with
  | some m => if miner && administers then m else s.steelManualWorkers
  | none => s.steelManualWorkers

/-- Art. 23 of Regulation 987/2009, the successor rule: the general scheme for employed
    persons. -/
def scheme987 (s : Schemes) : Nat := s.generalEmployed

/-- Where the steel workers are in the general scheme and the miners' rule does not apply, the
    two Regulations designate the same scheme. -/
theorem schemes_agree (s : Schemes) (m a : Bool) (h : s.steelManualWorkers = s.generalEmployed)
    (hm : m = false ∨ a = false ∨ s.miners = none) : scheme35 s m a = scheme987 s := by
  unfold scheme35 scheme987
  rcases hm with hm | hm | hm
  · cases s.miners <;> simp [hm, h]
  · cases s.miners <;> simp [hm, h]
  · simp [hm, h]

/-- A miner under a miners' scheme distinct from the general scheme, administered by the
    institution applied to: Art. 35(1) designates the miners' scheme, Art. 23 of Regulation
    987/2009 the general scheme. -/
theorem miners_differ (s : Schemes) (k : Nat) (hk : s.miners = some k)
    (hd : k ≠ s.generalEmployed) : scheme35 s true true ≠ scheme987 s := by
  simp [scheme35, scheme987, hk, hd]

/-- Art. 35(3): a condition on the origin of the illness does not apply to persons to whom the
    Regulation applies, wherever they reside. -/
def entitled35 (regulationApplies otherConditions originMet : Bool) : Bool :=
  otherConditions && (regulationApplies || originMet)

/-- Art. 35(3): the origin of the illness plays no part. -/
theorem origin_irrelevant (o : Bool) (m : Bool) : entitled35 true o m = o := by
  cases o <;> rfl

/-- Art. 35(4): where the legislation fixes a maximum period, the institution may take account
    of the period during which benefits were provided by the institution of another Member
    State for the same case. -/
def remaining35 (maximum here elsewhere : Nat) (takeAccount : Bool) : Nat :=
  maximum - here - (if takeAccount then elsewhere else 0)

/-- Art. 35(4): taking account of the other State's period can only shorten what remains. -/
theorem remaining35_le (m h e : Nat) : remaining35 m h e true ≤ remaining35 m h e false := by
  show m - h - e ≤ m - h - 0; omega

/-! ## Reimbursement between institutions (Art. 36) -/

/-- Art. 36(1) to (3): benefits in kind provided by the institution of one Member State on behalf
    of that of another are fully refunded, on proof of actual expenditure or by lump sums
    (para. 2, the procedure of Regulation 574/72), unless the Member States agree another method
    or a waiver (para. 3). The two methods are those of Art. 35 of 883/2004, reused; which one
    applies to a category of persons is an input here, decided by Arts. 93 to 95 of Regulation
    574/72 (`OldReimbursements`) and not by Annex 3 of Regulation 987/2009. -/
def claim36 (p : Provision) (m : Method) (cost : Nat) :
    Option (MemberState × MemberState × Nat) :=
  if p.provider != p.onBehalf then
    some (p.provider, p.onBehalf, SicknessBenefits.reimbursement m cost)
  else none

/-- Art. 36(1): on actual expenditure the refund is full. -/
theorem claim36_full (p : Provision) (cost : Nat) (h : p.provider ≠ p.onBehalf) :
    claim36 p .actualExpenditure cost = some (p.provider, p.onBehalf, cost) := by
  simp [claim36, h, SicknessBenefits.reimbursement]

/-- Arts. 20 and 21(1): benefits provided by the competent institution in the competent State
    give rise to no refund. -/
theorem art21_no_claim (c : Case) (m : Method) (cost : Nat) (hc : c.category = .worker)
    (hr : c.role = .insured) (hp : c.place = c.competent) (hres : c.residence ≠ c.competent)
    (hf : c.frontierWorker = false) :
    (benefitsInKind c).bind (fun p => claim36 p m cost) = none := by
  rw [art21_without_authorisation c hc hr hp hres hf]
  simp [claim36]

end EuLaw.Social.OldSicknessBenefits
