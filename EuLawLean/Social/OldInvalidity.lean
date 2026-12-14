import EuLawLean.Social.Invalidity
import EuLawLean.Social.OldPensionCoordination

/-!
# Invalidity benefits under Regulation (EEC) No 1408/71 (Title III, Chapter 2)

Source: Regulation (EEC) No 1408/71 of the Council of 14 June 1971 on the application of social
security schemes to employed persons, to self-employed persons and to members of their families
moving within the Community, OJ L 149, 5.7.1971, p. 2, ELI
<http://data.europa.eu/eli/reg/1971/1408/oj>, CELEX 31971R1408, Arts. 37 to 43a, with Annex IV,
part A, and Annex V. Version used: the last consolidated text, `01971R1408-20080707`, retrieved
from CELLAR on 13 December 2026 (see `EuLawLean/Social/OldPensionCoordination.lean` for the
later CELLAR entry that only records the repeal). The text of Arts. 37 to 43 is the one of
Regulation (EC) No 118/97 (the base `B` of the consolidation); Art. 43a was inserted by
Regulation (EC) No 1606/98 (`M3`); the entries of Annex IV, part A, are those of Regulation (EC)
No 1791/2006 (`M10`), with the Dutch entries (b) and (c) added by Regulations (EC) No 1223/98
(`M2`) and No 592/2008 (`M12`).

Three errors of the English consolidated text are read as the French text (`01971R1408-20080707`,
French expression, also from CELLAR):
* Art. 37(2) refers to "Annex VI, part A"; the French text says Annex IV, part A, which is also
  the Annex whose heading cites Art. 37(2) and which Arts. 40(2), 41(1)(d) and 43(4) refer to.
* Art. 39(5) refers to "Article 461 (2)"; the French text says Art. 46a(2).
* Art. 41(1)(c) speaks of the "total number" of the benefits; the French text says the total
  amount ("montant total").
In Annex V, the table of the decisions binding on Italian institutions has, in the English text,
a row "LUXEMBOURG" with a general scheme, a miners' scheme and a mariners' scheme; the French
text has "BELGIQUE" there. Those three schemes are the Belgian ones (the Luxembourg schemes of
the Annex are those of manual workers and clerical staff), so the French text is followed.

## When this chapter matters

Regulation 1408/71 was repealed by Art. 90 of Regulation (EC) No 883/2004 from 1 May 2010 and
keeps applying in the cases that `OldPensionCoordination.governing` describes (third-country
nationals in relation with the United Kingdom, the Swiss Agreement until 31 March 2012, the EEA
Agreement until Decision No 76/2011 entered into force, other agreements). Between Member States
it matters as the law under which invalidity benefits awarded before 1 May 2010 were determined,
and which may be reviewed at the request of the person under Art. 87(5) to (7) of 883/2004
(`OldPensionCoordination.reviewEffect`). The comparison with Arts. 44 to 49 of 883/2004
(`EuLawLean/Social/Invalidity.lean`) is therefore the point of this module.

## What is modelled

1. Arts. 37(1) and 37(2), Annex IV, part A: the legislations under which the amount of invalidity
   benefits is independent of the duration of periods of insurance, with the Member States that
   have an entry in part A (`legislationType1408`).
2. Arts. 37(1), 40(1) and 40(2): which regime applies to a career (`regime1408`), with the three
   conditions of Art. 40(2); the amounts: one benefit under Art. 39, or Chapter 3 applied by
   analogy (`OldPensionCoordination.awards1408`).
3. Art. 38: aggregation and special schemes, the text of Art. 45(1) to (3) (`periods38`), with
   Case C-481/93 Moscato on a national clause about the state of health at affiliation.
4. Art. 39: the institution of the Member State of the incapacity, the fallback on another
   legislation (paras 1 to 3), members of the family (para. 4), the amount of a foreign benefit or
   income taken into account against the benefit (para. 5 with Art. 46a(3)), and wholly
   unemployed frontier workers and other workers of Art. 71(1)(a)(ii) and (b)(ii) (para. 6).
5. Art. 40(3): the preliminary period of cash sickness benefits or incapacity for work of a
   legislation of Annex IV, part A, and the date from which the right is acquired.
6. Art. 40(4) and Annex V: when a decision on the degree of invalidity binds the institution of
   another Member State, with Case 232/82 Baccini.
7. Art. 41: the rule after an aggravation, the supplement, the Dutch rule of para. 1(d) and the
   institution of the first State as a fallback.
8. Art. 42: resumption of benefits after suspension or after withdrawal.
9. Art. 43: conversion into old-age benefits, continued invalidity benefits, invalidity benefits
   from the date of conversion of an Art. 39 benefit, and recalculation of Art. 39 benefits.
10. Art. 43a: the provisions that apply to special schemes for civil servants.

Differences from Arts. 44 to 49 of 883/2004 proved below: Annex IV, part A, and Annex VI list
different Member States (`annexes_differ`, `typeA_1408_typeB_883`, `hungary_reversed`); Art. 40(2)
has a condition that Art. 46(2) does not have (`unlisted_entitlement_differs`), and otherwise the
two give the same regime (`regime_agrees`); Annex V includes Luxembourg, Annex VII does not
(`luxembourg_binding_1408_only`), and the two agree between Belgium, France and Italy
(`annexes_V_VII_agree`); after an aggravation without any other legislation since, 1408/71 keeps
the first institution alone (`aggravation_own_legislation`), and it gives a supplement only in
the case of Art. 41(1)(b) (`supplement_only_case_b`); the trigger of the recalculation of
Art. 43(4) follows Annex IV, part A (`recalculation_differs`). Where the rules are the same, the
module reuses the 883/2004 functions and proves the equality: the institution that pays under
Art. 39 (`payingState39_eq`), the amounts under Chapter 3 and Chapter 5 by analogy
(`awards_same`), the supplement (`supplement_case_b_eq`), the fallback institution
(`provider41e_eq`), conversion (`providedBy43_eq`), the list of provisions for civil servants
(`civil_servants_correspond`). Arts. 39(6), 40(3) and 42 have no counterpart in Arts. 44 to 49 of
883/2004.

Arithmetic: amounts are natural numbers (for example cents), periods are whole months.

## Case law

Operative parts read on CELLAR on 13 December 2026:
* Case 232/82 Baccini, 10 March 1983: the "decision concerning the degree of invalidity" of
  Art. 40(4) covers exclusively a decision recognising invalidity, not a later decision
  establishing that there is no invalidity. The judgment interpreted Art. 40(4) in the wording
  that referred to Annex IV for the concordance (the Annex later renumbered V); the rule is the
  same (`degreeBinding1408`).
* Case C-481/93 Moscato, 26 October 1995: Art. 38(1), in the version of Regulation (EEC)
  No 2001/83, means that where the legislation makes invalidity benefits subject to the
  condition that, when the worker joined the scheme, his state of health did not make an
  incapacity foreseeable in the near future, the competent institution must also take into
  account the periods of insurance completed under the legislation of another Member State as
  if they had been completed under its own legislation (`riskSelectionMayApply`).

## Assumptions (also stated at each definition)

* Annex IV, part A, lists particular legislations, not Member States. `annexIVAStates` holds the
  Member States with an entry other than "None"; whether a legislation is the one listed is an
  input. A legislation is read as being of the type of Art. 37(1) only if it is listed: Art. 37(2)
  says that part A lists them, and Arts. 40(2), 41(1)(d) and 43(4) rely on the listing. The
  entries of the United Kingdom are left out (no `MemberState`), and so are the adaptations of
  the EEA Agreement and of the Agreement with Switzerland, which are not in the consolidated text.
* Annex V gives the concordance scheme by scheme. Only the pairs of Member States for which the
  table of the bound State has a row for the deciding State are encoded (`annexVPairs`); the cell
  for the two schemes concerned is an input.
* Art. 40(3)(b): of points (i) and (ii), point (i) applies where the person has acquired a right
  to invalidity benefits under the legislation of the second Member State (the case of point
  (a)(ii)), point (ii) otherwise (`rightFrom`). The other reading, the later of the two dates, is
  `rightFromLater`; the tests show a case where they differ.
* Art. 41(1)(c): the supplement applies in the case of point (b), which it cites; there is none
  under point (a), where the first institution itself takes the aggravation into account, nor
  under Art. 41(2).
* Entitlement under a given legislation, the conditions of conversion, the national clauses and
  amounts are inputs.

## Not modelled

The scheme-by-scheme cells of Annex V; the national conditions of entitlement, of conversion and
of suspension or withdrawal; Art. 46c(5), to which Art. 39(5) also refers (rules that prevent the
acquisition of a right, as Art. 55(3) of 883/2004 is not modelled in `Invalidity`); increases and
supplements for children, which Art. 37(1) leaves to Chapter 8; the deduction of contributions of
unemployed persons that Art. 39(6) authorises; and the procedure of Regulation (EEC) No 574/72
(Arts. 35 to 59), which is in `OldPensionProcedure`.
-/

namespace EuLaw.Social.OldInvalidity

open EuLaw.Time
open EuLaw.Social.SocialSecurity

/-! ## Annex IV, part A (Arts. 37(1) and 37(2)) -/

/-- Annex IV, part A: the Member States with an entry other than "None": Belgium, Czechia,
    Estonia, Greece, Spain, France, Ireland, Latvia, the Netherlands, Slovakia, Finland and
    Sweden. The entry for Bulgaria, Denmark, Germany, Italy, Cyprus, Lithuania, Luxembourg,
    Hungary, Malta, Austria, Poland, Portugal, Romania and Slovenia is "None"; the United Kingdom
    is left out. -/
def annexIVAStates : List MemberState :=
  [.BE, .CZ, .EE, .EL, .ES, .FR, .IE, .LV, .NL, .SK, .FI, .SE]

/-- Arts. 37(1) and 37(2): the type of a legislation under 1408/71, in the vocabulary of
    Art. 44(1) of 883/2004. `typeA` requires that the amount is independent of the duration of
    the periods of insurance and that the legislation is listed in Annex IV, part A (`listed`, an
    input), which is only possible for a Member State with an entry there. Reading: the listing
    is a condition (Arts. 40(2), 41(1)(d) and 43(4) refer to the legislations "listed"). -/
def legislationType1408 (s : MemberState) (amountIndependentOfPeriods listed : Bool) :
    Invalidity.LegislationType :=
  if amountIndependentOfPeriods && listed && annexIVAStates.contains s then .typeA else .typeB

/-- Art. 37(2): a legislation of a Member State without an entry in Annex IV, part A, is not of
    the type of Art. 37(1). -/
theorem typeB_outside_annexIVA (s : MemberState) (a l : Bool)
    (h : annexIVAStates.contains s = false) : legislationType1408 s a l = .typeB := by
  unfold legislationType1408
  rw [h]
  simp

/-- Annex IV, part A, of 1408/71 against Annex VI of 883/2004: the Member States with an entry
    in one Annex and not in the other are Belgium, Spain, France, the Netherlands and Finland
    (only in Annex IV, part A), and Croatia and Hungary (only in Annex VI). -/
theorem annexes_differ (s : MemberState) :
    annexIVAStates.contains s ≠ Invalidity.annexVIStates.contains s ↔
      s ∈ [.BE, .ES, .FR, .NL, .FI, .HR, .HU] := by
  cases s <;> decide

/-- Annex IV, part A, against Annex VI: a listed legislation of a Member State that has no entry
    in Annex VI (Belgium, Spain, France, the Netherlands or Finland) is of the type of Art. 37(1)
    under 1408/71 and of type B under 883/2004. -/
theorem typeA_1408_typeB_883 (s : MemberState) (h4 : annexIVAStates.contains s = true)
    (h6 : Invalidity.annexVIStates.contains s = false) :
    legislationType1408 s true true = .typeA ∧ Invalidity.legislationType s true true = .typeB :=
  ⟨by unfold legislationType1408; rw [h4]; rfl, Invalidity.typeB_outside_annexVI s true true h6⟩

/-- Annex IV, part A, against Annex VI: the reverse for Hungary, "None" in Annex IV, part A, and
    with an entry in Annex VI. -/
theorem hungary_reversed (a l : Bool) :
    legislationType1408 .HU a l = .typeB ∧ Invalidity.legislationType .HU true true = .typeA :=
  ⟨typeB_outside_annexIVA .HU a l (by decide), by decide⟩

/-- Annex IV, part A: the French legislations on invalidity insurance of employed persons
    (except miners) are listed; Annex VI of 883/2004 has no French entry. -/
theorem france_changes_type :
    legislationType1408 .FR true true = .typeA ∧
      Invalidity.legislationType .FR true true = .typeB :=
  typeA_1408_typeB_883 .FR (by decide) (by decide)

/-! ## The regime (Arts. 37(1), 39, 40(1) and 40(2)) -/

/-- How the invalidity benefits are determined under 1408/71. -/
inductive Regime1408 where
  /-- Arts. 37(1) and 39: benefits from one institution, in accordance with its legislation. -/
  | art39
  /-- Art. 40(1): Chapter 3 applies by analogy: an independent and a pro rata benefit from each
      institution. -/
  | chapter3
  deriving DecidableEq, Repr

/-- The corresponding regime of 883/2004 (Art. 44 or Chapter 5 by analogy, Art. 46(1)). -/
def Regime1408.toRegime883 : Regime1408 → Invalidity.Regime
  | .art39 => .singleBenefit
  | .chapter3 => .chapter5

/-- The career of a person who has been successively or alternately subject to the legislation
    of two or more Member States, at the time of the incapacity for work followed by invalidity.
    The type of each legislation is that of `legislationType1408`. -/
structure Case1408 where
  /-- The legislations to which the person has been subject. -/
  spells : List Invalidity.Spell
  /-- The type of the legislation applicable when the incapacity occurred. -/
  typeAtIncapacity : Invalidity.LegislationType
  /-- Art. 40(2), first indent: the person satisfies the conditions of that legislation or of
      others of the same type, taking Art. 38 into account where appropriate, without having
      recourse to periods of insurance completed under legislations not listed in Annex IV,
      part A. -/
  satisfiesTypeAAlone : Bool := false
  /-- Art. 40(2), second indent: the person satisfies the conditions for the acquisition of the
      right to invalidity benefits under a legislation not listed in Annex IV, part A. -/
  entitledUnderUnlisted : Bool := false
  /-- Art. 40(2), third indent: the person asserts claims to old-age benefits (taking account of
      the second sentence of Art. 44(2), postponement). -/
  claimsOldAge : Bool := false
  deriving DecidableEq, Repr

/-- The same career as a case of Art. 46 of 883/2004, which has no second indent. -/
def Case1408.toCase883 (c : Case1408) : Invalidity.InvalidityCase :=
  { spells := c.spells, typeAtIncapacity := c.typeAtIncapacity,
    satisfiesTypeAAlone := c.satisfiesTypeAAlone, claimsOldAge := c.claimsOldAge }

/-- Art. 37(1): periods of insurance completed exclusively under legislations of the type of
    Art. 37(1). -/
def onlyTypeA1408 (c : Case1408) : Bool := c.spells.all fun s => s.type == .typeA

/-- Art. 40(2): a person who suffers incapacity for work leading to invalidity while subject to a
    legislation listed in Annex IV, part A, receives benefits in accordance with Art. 37(1) if he
    satisfies the conditions of that legislation (or of others of the same type) without periods
    of unlisted legislations, does not satisfy the conditions of an unlisted legislation, and
    asserts no claim to old-age benefits. -/
def art40_2 (c : Case1408) : Bool :=
  !onlyTypeA1408 c && c.typeAtIncapacity == .typeA && c.satisfiesTypeAAlone &&
    !c.entitledUnderUnlisted && !c.claimsOldAge

/-- Arts. 37(1), 40(1) and 40(2): the regime applicable to the career. -/
def regime1408 (c : Case1408) : Regime1408 :=
  if onlyTypeA1408 c || art40_2 c then .art39 else .chapter3

/-- Art. 37(1): a career completed exclusively under listed legislations falls under Art. 39. -/
theorem onlyTypeA_art39 (c : Case1408) (h : onlyTypeA1408 c = true) : regime1408 c = .art39 := by
  simp [regime1408, h]

/-- Art. 40(2) against Art. 46(2) of 883/2004: without entitlement under an unlisted
    legislation, the two Regulations give the same regime for the same types. -/
theorem regime_agrees (c : Case1408) (h : c.entitledUnderUnlisted = false) :
    (regime1408 c).toRegime883 = Invalidity.regime c.toCase883 := by
  have ho : Invalidity.onlyTypeA c.toCase883 = onlyTypeA1408 c := rfl
  have h1 : c.toCase883.typeAtIncapacity = c.typeAtIncapacity := rfl
  have h2 : c.toCase883.satisfiesTypeAAlone = c.satisfiesTypeAAlone := rfl
  have h3 : c.toCase883.claimsOldAge = c.claimsOldAge := rfl
  unfold regime1408 Invalidity.regime art40_2 Invalidity.art46_2
  rw [ho, h1, h2, h3, h]
  cases onlyTypeA1408 c <;> cases c.typeAtIncapacity <;> cases c.satisfiesTypeAAlone <;>
    cases c.claimsOldAge <;> rfl

/-- Art. 40(2), second indent, against Art. 46(2) of 883/2004: a person who would also be
    entitled under an unlisted legislation falls under Chapter 3, where 883/2004 still gives the
    single benefit of Art. 44 (until Art. 48(4) recalculates it). -/
theorem unlisted_entitlement_differs (c : Case1408) (ho : onlyTypeA1408 c = false)
    (ht : c.typeAtIncapacity = .typeA) (hs : c.satisfiesTypeAAlone = true)
    (he : c.entitledUnderUnlisted = true) (hc : c.claimsOldAge = false) :
    regime1408 c = .chapter3 ∧ Invalidity.regime c.toCase883 = .singleBenefit := by
  constructor
  · simp [regime1408, art40_2, ho, he]
  · simp [Invalidity.regime, Invalidity.art46_2, Case1408.toCase883, ht, hs, hc]

/-- Art. 40(1): incapacity under an unlisted legislation, with a legislation of each kind,
    leads to Chapter 3. -/
theorem typeB_at_incapacity_chapter3 (c : Case1408) (h : onlyTypeA1408 c = false)
    (hb : c.typeAtIncapacity = .typeB) : regime1408 c = .chapter3 := by
  simp [regime1408, art40_2, h, hb]

/-- Art. 39(1) to (3): the Member State whose institution pays under Art. 39: the one whose
    legislation was applicable when the incapacity for work followed by invalidity occurred, if
    the person satisfies its conditions (taking Art. 38 into account); otherwise another Member
    State under whose legislation the person is still entitled, if any. Same rule as Art. 44(2)
    and (3) of 883/2004. -/
def payingState39 (atIncapacity : MemberState) (entitledThere : Bool)
    (stillEntitledElsewhere : Option MemberState) : Option MemberState :=
  Invalidity.payingState atIncapacity entitledThere stillEntitledElsewhere

/-- Art. 39(1) to (3) and Art. 44(2) and (3) of 883/2004: the same institution pays. -/
theorem payingState39_eq (s : MemberState) (b : Bool) (e : Option MemberState) :
    payingState39 s b e = Invalidity.payingState s b e := rfl

/-- Arts. 39(2) and 40(1): the amounts due. Under Art. 39, the benefit of the paying institution
    in accordance with its legislation (`nationalAmount`, an input). Under Chapter 3 by analogy,
    the amounts of Arts. 46 and 48 (`OldPensionCoordination.awards1408`). -/
def awards1408 (r : Regime1408) (payer : Option MemberState) (nationalAmount : Nat)
    (claims : List PensionClaim) : List (MemberState × Nat) :=
  match r, payer with
  | .chapter3, _ => OldPensionCoordination.awards1408 claims
  | .art39, some s => [(s, nationalAmount)]
  | .art39, none => []

/-- Arts. 39 and 40(1) against Arts. 44 and 46(1) of 883/2004: for the same regime and the same
    claims, the amounts are the same. Chapter 3 and Chapter 5 differ on other points, proved in
    `OldPensionCoordination` (for example the optional waiver of the pro rata calculation,
    `waiver_optional_vs_mandatory`). -/
theorem awards_same (r : Regime1408) (p : Option MemberState) (n : Nat)
    (cs : List PensionClaim) :
    awards1408 r p n cs = Invalidity.invalidityAwards r.toRegime883 p n cs := by
  cases r <;> cases p <;> rfl

/-- Art. 39(2): at most one institution pays under Art. 39. -/
theorem art39_one_payer (p : Option MemberState) (n : Nat) (cs : List PensionClaim) :
    (awards1408 .art39 p n cs).length ≤ 1 := by
  cases p <;> simp [awards1408]

/-! ## Aggregation (Art. 38) -/

/-- Art. 38(1) to (3): the periods taken into account for the benefits of a scheme. The text is
    that of Art. 45(1) to (3) of 1408/71: under a scheme that is not a special scheme, the
    periods of every Member State as if completed under the legislation applied; under a special
    scheme for employed persons or a specific employment, or a special scheme for self-employed
    persons listed in Annex IV, part B, only the periods of a corresponding scheme or, failing
    that, of the same occupation or employment. -/
def periods38 (s : OldPensionCoordination.Scheme1408)
    (c : PensionSpecialSchemes.SpecialSchemeClaim) : Nat :=
  OldPensionCoordination.periods45 s c

/-- Art. 38(2) and (3), second subparagraphs: when the conditions of the special scheme are not
    satisfied, the periods are taken into account for the general scheme (or the scheme for
    manual or clerical workers), provided the person had been affiliated to it. -/
def outcome38 (s : OldPensionCoordination.Scheme1408) (minSpecial minGeneral : Nat)
    (c : PensionSpecialSchemes.SpecialSchemeClaim) : PensionSpecialSchemes.SchemeOutcome :=
  OldPensionCoordination.outcome45 s minSpecial minGeneral c

/-- Art. 38(1) and (3) against Art. 45 of 883/2004: a special scheme for self-employed persons
    that is not listed in Annex IV, part B, takes into account at least the periods that a listed
    one would, whereas Art. 45 of 883/2004 applies the restriction of Art. 51(1) to every special
    scheme. -/
theorem unlisted_scheme_aggregates_more (c : PensionSpecialSchemes.SpecialSchemeClaim) :
    periods38 (.selfEmployedSpecial true) c ≤ periods38 (.selfEmployedSpecial false) c :=
  OldPensionCoordination.unlisted_scheme_aggregates_more c

/-- Art. 38(2) and Art. 45 of 883/2004 (with Art. 51(1)): for a special scheme for employed
    persons, the same periods count. -/
theorem employed_special_same (c : PensionSpecialSchemes.SpecialSchemeClaim) :
    periods38 .employedSpecial c =
      PensionSpecialSchemes.specialPeriods { c with requirement := .specialScheme } := rfl

/-- A national clause that leaves out an incapacity for work arising within a period after the
    insurance cover became effective, where the state of health at that time made the incapacity
    foreseeable (Case C-481/93 Moscato). -/
structure RiskSelection where
  /-- The period of the national clause, in months (an input; six months in Moscato). -/
  windowMonths : Nat
  /-- Months of insurance under the legislation applied before the incapacity, counted as the
      national clause counts them. -/
  monthsInsuredHere : Nat
  /-- Months of insurance under the legislation of other Member States that the national clause
      would count had they been completed under the legislation applied. -/
  monthsInsuredElsewhere : Nat
  deriving DecidableEq, Repr

/-- Art. 38(1), Case C-481/93 Moscato: the clause may be applied only if, counting the periods of
    insurance completed in other Member States as if completed under the legislation applied,
    the incapacity still arose within its period. -/
def riskSelectionMayApply (r : RiskSelection) : Bool :=
  decide (r.monthsInsuredHere + r.monthsInsuredElsewhere < r.windowMonths)

/-- Art. 38(1), Moscato: insurance elsewhere for at least the period of the clause excludes it. -/
theorem foreign_insurance_excludes_clause (r : RiskSelection)
    (h : r.windowMonths ≤ r.monthsInsuredElsewhere) : riskSelectionMayApply r = false := by
  simp only [riskSelectionMayApply, decide_eq_false_iff_not]
  omega

/-! ## Members of the family, overlapping and unemployed frontier workers (Art. 39(4) to (6)) -/

/-- Art. 39(4): where the amount depends on members of the family other than children, those
    residing in another Member State are taken into consideration as if they resided in the
    competent State. The text is that of Art. 47(3) of 1408/71 (`familyCounted`). -/
def familyCounted39 (ms : List OldPensionCoordination.FamilyMember) : Nat :=
  OldPensionCoordination.familyCounted ms

/-- Art. 39(4): residence in another Member State does not change the count. -/
theorem familyCounted39_residence (ms : List OldPensionCoordination.FamilyMember) :
    familyCounted39 (ms.map fun m => { m with residesInCompetentState := true }) =
      familyCounted39 ms :=
  OldPensionCoordination.familyCounted_residence ms

/-- Art. 39(5): where the legislation of the paying institution has rules for reduction,
    suspension or withdrawal in the case of overlapping with benefits of a different kind
    (Art. 46a(2)) or other income, Art. 46a(3) applies mutatis mutandis: the amount taken into
    account is `OldPensionCoordination.taken46a`, the gross amount. -/
def taken39 (r : PensionCoordination.OverlapRule) (i : PensionCoordination.ForeignItem) : Nat :=
  OldPensionCoordination.taken46a r i

/-- Art. 39(5) against Art. 44(4) of 883/2004: 1408/71 never takes less into account, since it
    has no exception for rules applied after deductions. -/
theorem taken39_ge (r : PensionCoordination.OverlapRule) (i : PensionCoordination.ForeignItem)
    (h : i.net ≤ i.gross) : Invalidity.takenForInvalidity r i ≤ taken39 r i :=
  OldPensionCoordination.taken_le_taken46a r i h

/-- A wholly unemployed employed person, for Art. 39(6). -/
structure UnemployedWorker where
  residence : MemberState
  /-- Art. 71(1)(a)(ii) or the first sentence of Art. 71(1)(b)(ii) applies: a frontier worker,
      or another worker who resided in another Member State, wholly unemployed and receiving
      unemployment benefits from the State of residence. -/
  art71 : Bool
  deriving DecidableEq, Repr

/-- Art. 39(6), first subparagraph: such a worker receives the invalidity benefits of the
    institution of the Member State of residence, in accordance with its legislation, as though
    he had been subject to it during his last employment; that institution pays. Otherwise the
    institution determined by Arts. 37 to 40 (`otherwise`). -/
def institution39_6 (w : UnemployedWorker) (otherwise : MemberState) : MemberState :=
  if w.art71 then w.residence else otherwise

/-- Art. 39(6), third subparagraph: where benefits are calculated on wages, the institution of
    residence takes into account the wages received in the last country of employment and in the
    country of residence; if none were received in the country of residence, those of the last
    country of employment. -/
def wages39_6 (lastEmployment residence : List Nat) : List Nat := lastEmployment ++ residence

/-- Art. 39(6): the State of residence pays, whatever the State of the last employment. -/
theorem residence_pays (w : UnemployedWorker) (o : MemberState) (h : w.art71 = true) :
    institution39_6 w o = w.residence := by
  simp [institution39_6, h]

/-- Art. 39(6), third subparagraph: without wages in the country of residence, only those of the
    last country of employment. -/
theorem wages_last_employment (l : List Nat) : wages39_6 l [] = l := by
  simp [wages39_6]

/-! ## Preliminary period (Art. 40(3)) -/

/-- The periods that count for the preliminary period of a legislation listed in Annex IV,
    part A, which makes invalidity benefits conditional upon cash sickness benefits or incapacity
    for work during a specified period, where the incapacity occurred under the legislation of a
    second Member State. -/
structure PreliminaryPeriod where
  /-- Months of cash sickness benefits or incapacity for work under the first legislation. -/
  firstState : Nat
  /-- Art. 40(3)(a)(i): months of cash sickness benefits (or continued wages in lieu) under the
      legislation of the second Member State for that incapacity. -/
  sicknessSecond : Nat
  /-- Art. 40(3)(a)(ii): months of invalidity benefits under the legislation of the second
      Member State for the invalidity that followed. -/
  invaliditySecond : Nat
  deriving DecidableEq, Repr

/-- Art. 40(3)(a): the periods of the second Member State count as periods of cash sickness
    benefits or incapacity under the first legislation. -/
def preliminaryMonths (p : PreliminaryPeriod) : Nat :=
  p.firstState + p.sicknessSecond + p.invaliditySecond

/-- Art. 40(3)(a): the preliminary period required by the first legislation (an input) is
    completed. -/
def preliminaryCompleted (required : Nat) (p : PreliminaryPeriod) : Bool :=
  decide (required ≤ preliminaryMonths p)

/-- The later of two dates (the first if they are the same day). -/
def notBefore (d floor : Date) : Date := if floor.toDays ≤ d.toDays then d else floor

/-- Art. 40(3)(b): the date before which the right cannot be acquired: (i) the date of
    acquisition of the right to invalidity benefits under the legislation of the second Member
    State, where there is one, or (ii) otherwise the day following the last day of entitlement to
    cash sickness benefits there. Reading: (i) and (ii) are alternatives, (i) applying in the case
    of point (a)(ii). -/
def floor40_3 (invalidityRightSecond : Option Date) (lastSicknessDay : Date) : Date :=
  invalidityRightSecond.getD (lastSicknessDay.addDays 1)

/-- Art. 40(3)(b): the right under the first legislation is acquired on expiry of its preliminary
    period of compensation for sickness or of incapacity for work (`expiry`), but not before
    `floor40_3`. -/
def rightFrom (expiry : Date) (invalidityRightSecond : Option Date) (lastSicknessDay : Date) :
    Date :=
  notBefore expiry (floor40_3 invalidityRightSecond lastSicknessDay)

/-- Art. 40(3)(b), other reading: not before the later of the two dates of points (i) and (ii). -/
def rightFromLater (expiry : Date) (invalidityRightSecond : Option Date) (lastSicknessDay : Date) :
    Date :=
  let next := lastSicknessDay.addDays 1
  notBefore expiry (match invalidityRightSecond with
    | some d => notBefore d next
    | none => next)

/-- `notBefore` is never earlier than its first date. -/
theorem notBefore_ge_left (d f : Date) : d.toDays ≤ (notBefore d f).toDays := by
  unfold notBefore
  split <;> omega

/-- `notBefore` is never earlier than its second date. -/
theorem notBefore_ge_right (d f : Date) : f.toDays ≤ (notBefore d f).toDays := by
  unfold notBefore
  split <;> omega

/-- Art. 40(3)(b): the right is never acquired before the expiry of the preliminary period. -/
theorem rightFrom_ge_expiry (e : Date) (i : Option Date) (l : Date) :
    e.toDays ≤ (rightFrom e i l).toDays :=
  notBefore_ge_left _ _

/-- Art. 40(3)(b)(i): nor before the right to invalidity benefits of the second Member State. -/
theorem rightFrom_ge_second (e d l : Date) : d.toDays ≤ (rightFrom e (some d) l).toDays :=
  notBefore_ge_right e d

/-- Art. 40(3)(b)(ii): nor before the day following the last day of cash sickness benefits of the
    second Member State, so that the two never overlap. -/
theorem rightFrom_after_sickness (e l : Date) :
    (l.addDays 1).toDays ≤ (rightFrom e none l).toDays :=
  notBefore_ge_right e _

/-! ## Degree of invalidity (Art. 40(4), Annex V) -/

/-- Annex V: the pairs (State whose institution takes the decision, State whose institution is
    bound) for which the table of the bound State has a row. Belgium: France, Italy, Luxembourg;
    France: Belgium, Italy, Luxembourg; Italy: Belgium, France (French text; the English text
    says Luxembourg instead of Belgium, see the module docstring); Luxembourg: Belgium, France. -/
def annexVPairs : List (MemberState × MemberState) :=
  [(.FR, .BE), (.IT, .BE), (.LU, .BE), (.BE, .FR), (.IT, .FR), (.LU, .FR), (.BE, .IT),
    (.FR, .IT), (.BE, .LU), (.FR, .LU)]

/-- Art. 40(4): a decision taken by the institution of `deciding` on the degree of invalidity of
    the claimant binds the institution of `bound`, provided that the concordance between the two
    legislations is acknowledged in Annex V: the pair has a row (`annexVPairs`) and the cell for
    the two schemes concerned says "Concordance" (`cellConcordance`, an input). Case 232/82
    Baccini: only a decision recognising invalidity binds (`recognisesInvalidity`), not a later
    decision establishing that there is no invalidity. -/
def degreeBinding1408 (deciding bound : MemberState) (cellConcordance recognisesInvalidity : Bool) :
    Bool :=
  annexVPairs.contains (deciding, bound) && cellConcordance && recognisesInvalidity

/-- Annex V: the pairs are symmetric (every bound State also has its decisions listed in the
    table of the other), and Italy and Luxembourg do not appear in each other's tables. -/
theorem annexV_symmetric : ∀ p ∈ annexVPairs, (p.2, p.1) ∈ annexVPairs := by decide

/-- Art. 40(4), Case 232/82 Baccini: a decision that there is no (longer any) invalidity binds no
    other institution. -/
theorem no_invalidity_not_binding (d b : MemberState) (c : Bool) :
    degreeBinding1408 d b c false = false := by
  simp [degreeBinding1408]

/-- Art. 40(4): outside the pairs of Annex V, each institution assesses the degree of invalidity
    under its own legislation. -/
theorem not_binding_outside_annexV (d b : MemberState) (c r : Bool)
    (h : annexVPairs.contains (d, b) = false) : degreeBinding1408 d b c r = false := by
  unfold degreeBinding1408
  rw [h]
  rfl

/-- Art. 40(4) against Art. 46(3) of 883/2004: a Belgian decision recognising invalidity could
    bind a Luxembourg institution under 1408/71 (where the cell says "Concordance"); Annex VII of
    883/2004 has no Luxembourg entry. -/
theorem luxembourg_binding_1408_only :
    degreeBinding1408 .BE .LU true true = true ∧ Invalidity.degreeBinding .BE .LU true = false := by
  decide

/-- Annex V against Annex VII: between Member States other than Luxembourg, the two Annexes have
    the same pairs (Belgium, France and Italy, each bound by the decisions of the two others). -/
theorem annexes_V_VII_agree (d b : MemberState) (hd : d ≠ .LU) (hb : b ≠ .LU) :
    annexVPairs.contains (d, b) =
      (Invalidity.annexVIIStates.contains d && Invalidity.annexVIIStates.contains b && d != b) := by
  cases d <;> cases b <;> simp_all <;> decide

/-! ## Aggravation of invalidity (Art. 41) -/

/-- The rule under which benefits are granted after an aggravation. -/
inductive AggravationRule where
  /-- Art. 41(1)(a): the institution of the first State, under its own legislation. -/
  | ownLegislation
  /-- Art. 41(1)(b): as a new claim, in accordance with Art. 37(1) or 40(1) or (2). -/
  | asNewClaim
  /-- Art. 41(2): Art. 40(1), that is Chapter 3 by analogy. -/
  | chapter3
  deriving DecidableEq, Repr

/-- Art. 41: the rule after an aggravation of an invalidity for which the person receives
    benefits. From the legislations of two or more Member States: Art. 40(1) (para. 2). From the
    legislation of a single Member State: that institution under its own legislation if the
    person has not been subject to the legislation of another Member State since receiving
    benefits (para. 1(a)), otherwise Art. 37(1) or 40(1) or (2) (para. 1(b)). -/
def aggravationRule (fromSeveralStates subjectElsewhereSince : Bool) : AggravationRule :=
  if fromSeveralStates then .chapter3
  else if subjectElsewhereSince then .asNewClaim
  else .ownLegislation

/-- Art. 41(1)(c): in the case of point (b), if the total amount of the benefits payable is lower
    than the benefit the person was receiving at the expense of the institution previously liable,
    that institution pays a supplement equal to the difference. Reading: no supplement under
    point (a) or para. 2. -/
def supplement41 (fromSeveralStates subjectElsewhereSince : Bool) (previous newTotal : Nat) :
    Nat :=
  if aggravationRule fromSeveralStates subjectElsewhereSince == .asNewClaim then
    Invalidity.aggravationSupplement previous newTotal
  else 0

/-- Art. 41(1)(c) and Art. 47(2) of 883/2004: in the case of point (b), the same supplement. -/
theorem supplement_case_b_eq (p n : Nat) :
    supplement41 false true p n = Invalidity.aggravationSupplement p n := rfl

/-- Art. 41(1)(c): in the case of point (b), the person keeps at least the previous amount. -/
theorem aggravation_no_loss_b (p n : Nat) : p ≤ n + supplement41 false true p n :=
  Invalidity.aggravation_no_loss p n

/-- Art. 41(2) against Art. 47(2) of 883/2004: a person receiving benefits from two Member States
    gets no supplement under 1408/71, but does under 883/2004. -/
theorem supplement_only_case_b (e : Bool) (p n : Nat) (h : n < p) :
    supplement41 true e p n = 0 ∧ 0 < Invalidity.aggravationSupplement p n := by
  constructor
  · simp [supplement41, aggravationRule]
  · unfold Invalidity.aggravationSupplement
    omega

/-- Art. 41(1)(a) against Art. 47(1) of 883/2004: a person receiving benefits from one Member State
    who has not been subject to another legislation since stays with that institution under its
    own legislation; under 883/2004 Chapter 5 applies unless the person has been subject to two or
    more type A legislations only. -/
theorem aggravation_own_legislation :
    aggravationRule false false = .ownLegislation ∧
      Invalidity.regimeAfterAggravation false false = .chapter5 := by
  decide

/-- Art. 41(1)(d): the conditions of the Dutch rule, in the case of point (b) where the institution
    responsible for the initial incapacity is a Dutch institution. -/
structure DutchAggravation where
  /-- Point (i): the illness that caused the aggravation is the one that gave rise to the Dutch
      benefits. -/
  sameIllness : Bool
  /-- Point (ii): it is an occupational disease under the legislation to which the person was
      last subject and gives right to the supplement of Art. 60(1)(b). -/
  occupationalWithSupplement : Bool
  /-- Point (iii): the legislations to which the person has been subject since receiving
      benefits are listed in Annex IV, part A. -/
  sinceOnlyAnnexIVA : Bool
  deriving DecidableEq, Repr

/-- Art. 41(1)(d): the Dutch rule applies. -/
def dutchRuleApplies (dutchInitial : Bool) (d : DutchAggravation) : Bool :=
  dutchInitial && d.sameIllness && d.occupationalWithSupplement && d.sinceOnlyAnnexIVA

/-- Art. 41(1)(d): the Dutch institution continues to provide the initial benefit, and the
    benefit due under the legislation of the last Member State is reduced by its amount
    (natural-number subtraction: not below zero). -/
def lastStateBenefit41d (applies : Bool) (dutch last : Nat) : Nat :=
  if applies then last - dutch else last

/-- Art. 41(1)(d): the total received, Dutch benefit included where the rule applies. -/
def total41d (applies : Bool) (dutch last : Nat) : Nat :=
  (if applies then dutch else 0) + lastStateBenefit41d applies dutch last

/-- Art. 41(1)(d): the person receives the higher of the Dutch benefit and the benefit of the last
    State: the reduction removes the overlap and never more. -/
theorem total41d_eq_max (dutch last : Nat) : total41d true dutch last = max dutch last := by
  simp only [total41d, lastStateBenefit41d, ite_true]
  omega

/-- Art. 41(1)(e): if the person is not entitled to benefits at the expense of an institution of
    another Member State, the institution of the first State grants the benefits under its
    legislation, taking the aggravation and Art. 38 into account. -/
def provider41e (first : MemberState) (entitledElsewhere : Option MemberState) : MemberState :=
  Invalidity.providerAfterAggravation first entitledElsewhere

/-- Art. 41(1)(e) and Art. 47(3) of 883/2004: the same rule. -/
theorem provider41e_eq (s : MemberState) (e : Option MemberState) :
    provider41e s e = Invalidity.providerAfterAggravation s e := rfl

/-! ## Resumption after suspension or withdrawal (Art. 42) -/

/-- Why the provision of benefits stopped. -/
inductive Interruption where
  | suspension
  | withdrawal
  deriving DecidableEq, Repr

/-- Who provides the benefits again. -/
inductive Resumption where
  /-- Art. 42(1): the institution or institutions responsible at the time of the suspension. -/
  | sameInstitutions (states : List MemberState)
  /-- Art. 42(2): benefits granted anew in accordance with Art. 37(1) or 40(1) or (2). -/
  | newDetermination (r : Regime1408)
  deriving DecidableEq, Repr

/-- Art. 42: after suspension, provision is resumed by the institutions responsible when the
    benefits were suspended, without prejudice to Art. 43 (conversion); after withdrawal, if the
    condition of the person warrants further benefits, they are granted under the regime of a new
    claim (`newRegime`, from `regime1408`). -/
def resumption (i : Interruption) (atSuspension : List MemberState) (newRegime : Regime1408) :
    Resumption :=
  match i with
  | .suspension => .sameInstitutions atSuspension
  | .withdrawal => .newDetermination newRegime

/-- Art. 42(1): after a suspension, the legislations to which the person has been subject since
    do not matter. -/
theorem suspension_ignores_new_regime (s : List MemberState) (r r' : Regime1408) :
    resumption .suspension s r = resumption .suspension s r' := rfl

/-! ## Conversion into old-age benefits and recalculation (Art. 43) -/

/-- Art. 43(1) and (2): invalidity benefits are converted into old-age benefits under the
    conditions of the legislation under which they were granted and in accordance with Chapter 3;
    where the person can establish a claim to old-age benefits in another Member State under
    Art. 49, an institution continues to provide its invalidity benefits until conversion applies
    to it, or as long as their conditions are satisfied. Same rule as Art. 48(1) and (2) of
    883/2004 (Art. 50 there). -/
def providedBy43 (i : Invalidity.InstitutionPosition) : Invalidity.Provided :=
  Invalidity.providedBy i

/-- Art. 43(1) and (2) and Art. 48(1) and (2) of 883/2004: the same outcome. -/
theorem providedBy43_eq (i : Invalidity.InstitutionPosition) :
    providedBy43 i = Invalidity.providedBy i := rfl

/-- Art. 43(3): where invalidity benefits granted under Art. 39 are converted into old-age
    benefits and the person does not yet satisfy the conditions for old-age benefits of another
    Member State, that State provides invalidity benefits from the date of conversion, under
    Chapter 3 as if it had applied when the incapacity occurred. Same rule as Art. 48(3) of
    883/2004. -/
def bridging43 (art39BenefitConverted oldAgeConditionsMetThere : Bool) : Bool :=
  Invalidity.bridgingInvalidityDue art39BenefitConverted oldAgeConditionsMetThere

/-- Art. 43(3): the invalidity benefits from the date of conversion end with the old-age
    conditions. -/
theorem bridging43_ends (c : Bool) : bridging43 c true = false := Invalidity.bridging_ends c

/-- Art. 43(4): benefits provided under Art. 39 are recalculated under Chapter 3 as soon as the
    beneficiary satisfies the conditions for invalidity benefits of a legislation not listed in
    Annex IV, part A (here: of `state`, with the type of `legislationType1408`), or receives
    old-age benefits under the legislation of another Member State. -/
def recalculation43 (state : MemberState) (amountIndependent listed conditionsMet : Bool)
    (receivesOldAgeElsewhere : Bool) : Bool :=
  (conditionsMet && legislationType1408 state amountIndependent listed == .typeB) ||
    receivesOldAgeElsewhere

/-- Art. 48(4) of 883/2004, for comparison, with the types of Annex VI. -/
def recalculation883 (state : MemberState) (amountIndependent listed conditionsMet : Bool)
    (receivesOldAgeElsewhere : Bool) : Bool :=
  Invalidity.art44Recalculated
    (conditionsMet && Invalidity.legislationType state amountIndependent listed == .typeB)
    receivesOldAgeElsewhere

/-- Art. 43(4) against Art. 48(4) of 883/2004: satisfying the conditions of a listed French
    legislation does not lead to a recalculation under 1408/71, but does under 883/2004, where
    that legislation is of type B. -/
theorem recalculation_differs :
    recalculation43 .FR true true true false = false ∧
      recalculation883 .FR true true true false = true := by
  decide

/-- Art. 43(4): an old-age benefit elsewhere is always enough, under both Regulations. -/
theorem recalculation_oldAge (s : MemberState) (a l c : Bool) :
    recalculation43 s a l c true = true ∧ recalculation883 s a l c true = true := by
  simp [recalculation43, recalculation883, Invalidity.art44Recalculated]

/-- Arts. 40(2) and 43(4) are consistent: entitlement under an unlisted legislation keeps a mixed
    career out of Art. 39 at the outset (second indent of Art. 40(2)), and it triggers the
    recalculation when it arises later. -/
theorem unlisted_entitlement_consistent (c : Case1408) (ho : onlyTypeA1408 c = false)
    (he : c.entitledUnderUnlisted = true) (s : MemberState) (o : Bool)
    (hs : annexIVAStates.contains s = false) :
    regime1408 c = .chapter3 ∧ recalculation43 s false false true o = true := by
  constructor
  · simp [regime1408, art40_2, ho, he]
  · simp [recalculation43, typeB_outside_annexIVA s false false hs]

/-! ## Special schemes for civil servants (Art. 43a) -/

/-- The provisions to which Art. 43a(1) refers, and Art. 38(2) and (3) which it leaves out. -/
inductive Provision43a where
  | art37
  | art38_1
  /-- Art. 38(2) and (3): special schemes. -/
  | art38_2_3
  | art39
  /-- Section 2: Art. 40. -/
  | section2
  /-- Section 3: Art. 41. -/
  | section3
  /-- Section 4: Arts. 42 and 43. -/
  | section4
  deriving DecidableEq, Repr

/-- Art. 43a(1): Arts. 37, 38(1) and 39 and Sections 2, 3 and 4 apply by analogy to persons
    covered by a special scheme for civil servants; Art. 38(2) and (3) do not. -/
def appliesToCivilServants43a : Provision43a → Bool
  | .art38_2_3 => false
  | _ => true

/-- The provision of Arts. 44 to 49 of 883/2004 (or Art. 6) that corresponds to each. -/
def Provision43a.toProvision883 : Provision43a → Invalidity.Provision
  | .art37 => .art44
  | .art38_1 => .art6
  | .art38_2_3 => .art45
  | .art39 => .art44
  | .section2 => .art46
  | .section3 => .art47
  | .section4 => .art48

/-- Art. 43a(1) against Art. 49 of 883/2004: the corresponding provisions apply to civil servants
    under both, and the special-scheme rules (Art. 38(2) and (3), Art. 45) under neither. -/
theorem civil_servants_correspond (p : Provision43a) :
    appliesToCivilServants43a p = Invalidity.appliesToCivilServants p.toProvision883 := by
  cases p <;> rfl

/-- Art. 43a(2): where the legislation requires all periods to be completed under its special
    schemes for civil servants (or regarded as equivalent), only the periods recognised under it
    are taken into account; failing its conditions, they are taken into account for the general
    scheme (or the scheme for manual or clerical workers). The text is that of Art. 51a(2) of
    1408/71 (`outcome51a`). -/
def outcome43a (minSpecial minGeneral : Nat) (c : PensionSpecialSchemes.CivilServantClaim) :
    PensionSpecialSchemes.SchemeOutcome :=
  OldPensionCoordination.outcome51a minSpecial minGeneral c

/-- Art. 43a(2): a closed scheme does not aggregate foreign periods for invalidity either. -/
theorem closed_scheme_43a (c : PensionSpecialSchemes.CivilServantClaim)
    (h : c.ownSchemeRequired = true) :
    PensionSpecialSchemes.civilServantPeriods c = c.recognised :=
  PensionSpecialSchemes.closed_scheme_ignores_foreign c h

/-- Art. 43a(3): where benefits are calculated on the last salary or salaries of a reference
    period, only the salaries, duly revalued, received while subject to the legislation applied
    are taken into account (`PensionSpecialSchemes.referenceSalaries`). -/
def salaries43a (s : MemberState) (salaries : List (MemberState × Nat)) : List Nat :=
  PensionSpecialSchemes.referenceSalaries s salaries

/-- Art. 43a(3): a salary received under the legislation of another Member State is ignored. -/
theorem salaries43a_foreign (s t : MemberState) (x : Nat) (l : List (MemberState × Nat))
    (h : t ≠ s) : salaries43a s ((t, x) :: l) = salaries43a s l :=
  PensionSpecialSchemes.foreign_salary_ignored s t x l h

end EuLaw.Social.OldInvalidity
