import EuLawLean.Social.FamilyBenefits
import EuLawLean.Social.OldPensionCoordination

/-!
# Family benefits and benefits for pensioners' children and orphans under Regulation (EEC)
  No 1408/71 (Title III, Chapters 7 and 8)

Source: Regulation (EEC) No 1408/71 of the Council of 14 June 1971 on the application of social
security schemes to employed persons, to self-employed persons and to members of their families
moving within the Community, OJ L 149, 5.7.1971, p. 2, ELI
<http://data.europa.eu/eli/reg/1971/1408/oj>, CELEX 31971R1408. Version used: the last
consolidated text, `01971R1408-20080707`, retrieved from CELLAR on 13 December 2026, compared with
the French text of the same consolidation. Chapter 7 is the text of the base of the consolidation
(the version of Regulation (EC) No 118/97), whose Arts. 72 to 76 take over the wording given by
Regulation (EEC) No 3427/89, with Art. 76a inserted by Regulation (EC) No 307/1999 (`M4`); Chapter 8
(Arts. 77 to 79a) has Art. 78(1) and Art. 78a as amended or inserted by Regulation (EC)
No 1399/1999 (`M5`) and Art. 79a as inserted by Regulation (EC) No 1606/98 (`M3`). The
implementing Regulation (EEC) No 574/72 (last consolidated text `01972R0574-20090302`) is cited,
not modelled; its Art. 10 completes the priority rules of Art. 76 and Art. 79(3).

Reading of the text: in Art. 78(2)(b)(i) the English text speaks of "the legislation of the Member
State in whose territory the orphan resides"; the French text says "celui de ces États sur le
territoire duquel réside l'orphelin", one of the States to whose legislation the deceased was
subject, as Art. 77(2)(b)(i) says in both languages. The model follows the French text. The
heading of Art. 76 reads "Rules or priority" in the English consolidation, a typing error for
"Rules of priority" ("Règles de priorité").

## When this module applies

Regulation 1408/71 was repealed by Art. 90(1) of Regulation (EC) No 883/2004 from 1 May 2010 and
keeps applying in the cases of `OldPensionCoordination.governing` (third-country nationals with the
United Kingdom, Switzerland until 31 March 2012, the EEA until EEA Joint Committee Decision
No 76/2011 took effect, other agreements). Under Art. 87(1) of 883/2004 no right arises under
883/2004 for a period before its date of application, so family benefits for an earlier period
are determined under this module. `pensionerChildrenState` selects, for a relation and a date,
the answer of Art. 77 of 1408/71 or the priority rule of Art. 68(1) of 883/2004.

## What is modelled

1. Arts. 72 and 76a: aggregation of periods of insurance, employment or self-employment "to the
   extent necessary", and its extension to students, who do not come under Arts. 73 to 76.
2. Art. 72a: family benefits of an employed person who has become wholly unemployed and receives
   benefits under Art. 71(1)(a)(ii) or (b)(ii), first sentence, for family members residing in
   the same Member State: the legislation of that State, by and at the expense of the institution
   of the place of residence, with the deduction of contributions it may make.
3. Arts. 73 and 74: entitlement under the legislation of the competent State (employment or
   self-employment, or the payment of unemployment benefits) as if the family members resided
   there, subject to Annex VI (an input).
4. Art. 75: provision by the competent institution wherever the payee resides, payment to the
   person actually maintaining the family (para. 2) and agreements under Art. 8 (para. 3).
5. Art. 76: suspension of the entitlement under Art. 73 or 74 up to the amount provided for by the
   legislation of the State of residence of the family members by reason of an occupation, and
   the option of para. 2 when no application is made in that State.
6. Arts. 77 and 78: the legislation under which the benefits for the children of pensioners and
   for orphans are granted: one pension or one legislation (point (a)); the State of residence of
   the pensioner or of the orphan if a right is acquired there (point (b)(i)); otherwise the
   longest period, then the decreasing order of the periods (point (b)(ii)); the legislation of
   Art. 77 kept for the orphans of a pensioner (Art. 78(2), last subparagraph). With the case law:
   the supplement paid by another State whose benefits are higher, when its right is acquired
   under its legislation alone (`received77`); the limit on point (b)(ii) when the conditions of
   the State of residence are not satisfied (`designate`, against the wording `designateText`);
   Art. 78(2) only for the orphan of a deceased who was personally a worker.
7. Art. 78a: orphans' pensions treated as benefits of Art. 78 when the deceased was covered by a
   scheme of Annex VIII (an input); Art. 79a: orphans' pensions of special schemes for civil
   servants under Chapter 3, and the benefits of a general scheme under Chapter 8 with the periods
   of the special scheme (Art. 79a(2)); with Art. 44(3), which chapter governs each benefit.
8. Art. 79: provision at the expense of the designated institution as if the person had been
   subject only to its legislation, aggregation including residence periods (para. 1(a)), the
   theoretical amount of Art. 46(2) as basis (para. 1(b)), ties broken by the legislation to which
   the person was last subject (para. 2), suspension up to the amount actually paid when the
   children become entitled by virtue of an activity (para. 3, as interpreted by the Court).

## Comparison with Arts. 67 to 69 of Regulation 883/2004 (`FamilyBenefits`)

The comparisons call `FamilyBenefits` with a date before 2 November 2028 and a child born before
that date, so that `familyVersion` gives the version of Chapter 8 of 883/2004 in force on
12 December 2026 (Art. 87b(7) and Art. 91 of 883/2004).

Same result: Art. 73 and the first sentence of Art. 67 (`art73_eq_art67`); Art. 77(2)(a) and the
second sentence of Art. 67 (`art77_single_eq_art67`); Art. 75(2) and Art. 68a
(`payee75_eq_art68a`); Art. 76(1) and Art. 68(1)(b)(i) and (2) for two rights based on an
activity, the family residing in one of the two States (`art76_received_eq_art68`,
`art76_priority_eq_art68`); Art. 79(3) as interpreted by the Court and Art. 68(2) for a right of
Chapter 8 against a right based on an activity (`upToOverlap_eq_art68`).

Differences: Art. 72 does not aggregate periods of residence, Art. 6 of 883/2004 does
(`residence_not_aggregated`); Art. 75(3) has no counterpart in Art. 68a
(`agreement_no_counterpart`). Between several pensions, both Regulations end up giving the family
the higher amount in the common case, but by different routes, and the tests show where they part:
Art. 77(2)(b)(i) designates the State where the pensioner resides, Art. 68(1)(b)(ii) the State
where the children reside; under 1408/71 the other State pays a supplement only when the State of
residence is designated and only if its own pension right is acquired under its legislation alone
(Cases 733/79 Laterza and C-59/95 Bastos Moriana), whereas under Art. 68(2) every legislation
without priority pays the differential supplement, whether or not the pension rests on
aggregation; Art. 79(2) breaks ties by the last legislation where
`FamilyBenefits.longestWithRight` uses the order of the input; Art. 78(2) keeps the pensioner's
legislation and gives priority to the orphan's residence where Art. 69(1) of 883/2004 does
neither.

## What became of Chapter 8

Regulation 883/2004 has no chapter on the children of pensioners and on orphans. The rights of a
pensioner's children are family benefits under the legislation of the Member State competent for
the pension (Art. 67, second sentence), ranked after rights based on an activity and before rights
based on residence (Art. 68(1)(a)), with the residence of the children and then the longest
period as subsidiary criteria between pensions (Art. 68(1)(b)(ii)); every legislation without
priority pays a differential supplement (Art. 68(2)), a general rule where the case law on
Arts. 77 and 78 granted the supplement only for a pension acquired under national legislation
alone, and where Art. 79(3), as interpreted, already suspended a right of Chapter 8 only up to the
amount paid by virtue of an activity. Orphans receive the ordinary family benefits under Arts. 67
and 68 like any other child; only the "additional or special family benefits for orphans" have a
rule of their own, by default under the legislation of the longest period (Art. 69(1)). Benefits
paid in the form of pensions or supplements to pensions follow the pensions chapter (Art. 69(2)),
where Art. 44(3) and Art. 77(1) of 1408/71 sent increases of pensions in respect of children,
and Art. 78a orphans' pensions of the deceased covered by an Annex VIII scheme, to Chapter 8
(`orphansPension_chapter8_vs_art69`).

## Case law

Operative parts read on CELLAR on 13 December 2026:
* Case 41/84 Pinna, 15 January 1986: the former Art. 73(2), under which an employed person subject
  to French legislation received for family members residing in another Member State the family
  allowances of the State of residence, is invalid in so far as it precludes the award of French
  family benefits to them (point 1); except for persons who had brought legal proceedings or made
  an equivalent claim before the date of the judgment, the invalidity cannot be relied on for
  periods before that date (point 2). Regulation (EEC) No 3427/89 then replaced Chapter 7 by the
  text modelled here; under its Art. 3 it applies with effect from 15 January 1986, Art. 76 in its
  new wording only from 1 May 1990, and its Art. 1(3) replaced Art. 94(9) by a transitional rule
  for persons employed in France (Art. 94 is a transitional provision, cited, not modelled).
  `formerArt73State` and `pinnaInvocable` record the former rule and the temporal effect.
* Case 733/79 Laterza, 12 June 1980 (Art. 77(2)(b)(i)), and Case 807/79 Gravina, 9 July 1980
  (Art. 78(2)(b)(i)), original wording of 1408/71: the entitlement in the State of residence does
  not remove the right to higher benefits acquired earlier under the legislation of another
  Member State (Gravina: "alone"); the institution of that State pays a supplement equal to the
  difference.
* Case 1/88 Baldi, 14 March 1989: Art. 78(2) applies only to an orphan whose deceased father or
  mother personally had the status of worker (point 1); in the cases of Art. 77(2)(a) and (b)(i)
  the person keeps the higher amount and receives the difference from the institution of the
  other State responsible for payment (point 3).
* Case C-59/95 Bastos Moriana, 27 February 1997 (1408/71 as amended by Regulation 2001/83): no
  supplement where the right to the pension, or to the orphan's pension, has not been acquired
  solely by virtue of insurance periods completed in the other State.
* Case C-113/96 Gómez Rodríguez, 7 May 1998 (same version), point 1: Art. 78(2)(b)(ii) does not
  become applicable where a right that arose under point (b)(i) in the State of residence is lost
  at an age-limit while a right would run on in another State through the aggregation of Art. 79.
* Case C-471/99 Martínez Domínguez, 24 September 2002 (same version): where the conditions of the
  State of residence are not, or no longer, satisfied, the institution of another State is not
  required to grant the benefits unless the entitlement is acquired there under its legislation
  alone, save an established right under a social security convention concluded before the
  Regulation.
* Case C-188/90 Doriguzzi-Zordanin, 19 March 1992 (version of Regulation 2001/83): the supplement
  for orphans is calculated on all the benefits within Art. 78(1) in the States concerned.
* Case 115/77 Laumann, 16 March 1978, and Case 100/78 Rossi, 6 March 1979 (original wording of
  Art. 79(3), the same in substance): the right is suspended only in so far as it overlaps
  benefits of the same kind acquired by virtue of an activity (Laumann), not where the other
  parent has not actually become entitled (Rossi, point 1), and only to the extent of the amount
  actually paid (Rossi, point 2).
* Case C-543/03 Dodl and Oberhollenzer, 7 June 2005 (versions of 1408/71 and 574/72 as amended by
  Regulations 1386/2001 and 410/2002): where the legislations of the State of employment and of
  the State of residence both give a right for the same family member and period, the State of
  employment pays in principle (Art. 10(1)(a) of 574/72); where the person having the care of the
  children pursues an activity in the State of residence, that State pays and the State of
  employment is suspended up to its amount (Art. 10(1)(b)(i) of 574/72), the rule of Art. 76(1).
* Case C-16/09 Schwemmer, 14 October 2010 (Art. 76 of 1408/71 and Art. 10 of 574/72 as amended by
  Regulation 647/2005): a right under the legislation of the State where one parent resides with
  the children, not subject to conditions of insurance, employment or self-employment, cannot be
  partially suspended because the other parent would be entitled in the State of employment but
  has made no application there. Art. 76(2) works only the other way: the competent State, not the
  State of residence, may act as if benefits were granted (`art76`).

## Assumptions (also stated at each definition)

* Arts. 73 and 74: the national conditions of entitlement and Annex VI, which lists schemes and
  national rules, are inputs; Annex VI defaults to not restricting the entitlement.
* Art. 76 is modelled for its own case, a right in the State of residence by reason of an
  occupation. Where that right is not based on an occupation, Art. 10(1)(a) of 574/72 governs
  and `art76` returns `none`. The amounts are compared on one amount per legislation (all the
  family benefits for the family member and period); the distinction of benefits of the same kind
  (Case C-347/12 Wiering, see `FamilyBenefits`) is not drawn here.
* Art. 76(2) is permissive ("may"): whether the competent institution uses it is an input.
* Arts. 77(2)(b)(ii) and 78(2)(b)(ii) speak of the legislation to which the person was subject "for
  the longest period of time" and then of the decreasing order of the "periods of insurance or
  residence". One measure is used for both: the periods of insurance or residence completed under
  each legislation, as in `FamilyBenefits.OrphanLegislation`.
* The supplement of the case law is computed only where the State designated is the State of
  residence of the pensioner or orphan (the cases of Laterza, Gravina and Baldi); several other
  States each pay the excess over what is already received, in the order of the input. Whether a
  right is acquired under national legislation alone, and the assimilated convention rights of
  Martínez Domínguez, are inputs (`solelyNational`).
* `designate` applies the limit of Martínez Domínguez and Gómez Rodríguez whenever the person
  resides in one of the States concerned and no right is acquired there, whatever the reason the
  national conditions are not met.
* Art. 78(2): whether the deceased was personally a worker is an input (`deceasedWorker`).
* Art. 79(2) needs the legislation to which the pensioner or the deceased was last subject: an
  input (`PastLegislation.lastSubject`); without it, ties keep the order of the input list.
* Art. 79(3), "shall be suspended": the text alone would suspend in full (`Suspension79.full`),
  but the Court held that the suspension is limited to the amount actually paid by virtue of the
  activity (Laumann, Rossi); the model's reading is `Suspension79.upToOverlap`, and
  `full_lt_art68` shows what the literal reading would give. Where the activity is pursued in the
  State of residence of the children, Art. 10(1)(b)(ii) of 574/72 also governs: it suspends the
  family allowances of Arts. 77 and 78 and keeps, where appropriate, the benefits other than those
  family allowances (the increases of pensions in respect of children) at the cost of the
  competent State; it is cited, not modelled, and no judgment read decides how far Laumann and
  Rossi extend to it.
* Art. 79(1)(b): the national rule linking the benefit to the amount of the pension or to the
  periods is an input (`rule`).
* Art. 69(2) of 883/2004 is read as covering increases of pensions in respect of children as well
  as orphans' pensions ("benefits paid in the form of pensions or supplements to pensions").
* Art. 72a: whether Art. 71(1)(a)(ii) or (b)(ii), first sentence, applies is an input (Chapter 6,
  another module).

## Not modelled

National conditions of entitlement and amounts; the content of Annexes VI and VIII (inputs);
Art. 10 of Regulation 574/72 (overlap with rights not based on an occupation, rights under
Arts. 77 and 78 against an activity in the State of residence, cost sharing of Art. 10(3)) and the
procedures of that Regulation; Art. 94(9) (transitional rule for France, in `OldFinalProvisions`);
the agreements under Art. 8 themselves; the determination of the theoretical amount (Art. 46(2),
an input reused from `SocialSecurity.PensionClaim`); a supplement where the State designated is
not the State of residence, which the judgments read do not address.
-/

namespace EuLaw.Social.OldFamilyBenefits

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social.FamilyBenefits

/-! ## Aggregation (Arts. 72, 76a and 79(1)(a)) -/

/-- The periods relevant to a condition of entitlement to family benefits, in months. -/
structure FamilyPeriods where
  /-- Periods completed under the legislation of the competent institution. -/
  own : Nat
  /-- Periods of insurance, employment or self-employment completed in other Member States. -/
  foreignWork : Nat
  /-- Periods of residence completed in other Member States. -/
  foreignResidence : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 72: a condition of a minimum period of insurance, employment or self-employment is
    satisfied with the periods of insurance, employment or self-employment completed in any other
    Member State, as if completed under the legislation applied. Periods of residence are not
    mentioned. -/
def qualifies72 (minimum : Nat) (p : FamilyPeriods) : Bool :=
  decide (minimum ≤ p.own + p.foreignWork)

/-- Art. 72, "to the extent necessary": the foreign periods actually taken into account. -/
def foreignTaken72 (minimum : Nat) (p : FamilyPeriods) : Nat :=
  min p.foreignWork (minimum - p.own)

/-- Art. 72: no foreign period is needed when the periods under the legislation suffice. -/
theorem foreignTaken72_zero (minimum : Nat) (p : FamilyPeriods) (h : minimum ≤ p.own) :
    foreignTaken72 minimum p = 0 := by
  unfold foreignTaken72; omega

/-- Art. 72: the periods taken into account to the extent necessary satisfy the condition exactly
    when aggregation does. -/
theorem qualifies72_iff (minimum : Nat) (p : FamilyPeriods) :
    qualifies72 minimum p = true ↔ minimum ≤ p.own + foreignTaken72 minimum p := by
  unfold qualifies72 foreignTaken72
  simp only [decide_eq_true_eq]
  omega

/-- Art. 79(1)(a): for the benefits of Chapter 8, the length of the periods of insurance,
    employment, self-employment or residence is determined taking Art. 45 or Art. 72 into account;
    periods of residence count. -/
def qualifies79 (minimum : Nat) (p : FamilyPeriods) : Bool :=
  decide (minimum ≤ p.own + p.foreignWork + p.foreignResidence)

/-- Art. 6 of Regulation 883/2004: periods of insurance, employment, self-employment or residence
    completed under any other legislation are taken into account. -/
def qualifiesArt6 (minimum : Nat) (p : FamilyPeriods) : Bool :=
  decide (minimum ≤ p.own + p.foreignWork + p.foreignResidence)

/-- Art. 72 against Art. 6 of 883/2004 (and Art. 79(1)(a)): 24 months of residence in another
    Member State do not satisfy a condition of 12 months under Art. 72; they do under Art. 6. -/
theorem residence_not_aggregated :
    let p : FamilyPeriods := { own := 0, foreignWork := 0, foreignResidence := 24 }
    qualifies72 12 p = false ∧ qualifies79 12 p = true ∧ qualifiesArt6 12 p = true := by
  decide

/-- Aggregation under Art. 72 never gives more than under Art. 6 of 883/2004. -/
theorem qualifies72_le_art6 (minimum : Nat) (p : FamilyPeriods) (h : qualifies72 minimum p = true) :
    qualifiesArt6 minimum p = true := by
  simp only [qualifies72, qualifiesArt6, decide_eq_true_eq] at h ⊢
  omega

/-- The person claiming family benefits in his or her own right under Chapter 7. -/
inductive Claimant where
  | employed
  | selfEmployed
  /-- An unemployed person who was formerly employed or self-employed and draws unemployment
      benefits (Art. 74). -/
  | unemployed
  | student
  deriving DecidableEq, Repr

/-- Art. 72 for employed and self-employed persons (and for the unemployed of Art. 74), and by
    analogy for students under Art. 76a. -/
def art72Applies : Claimant → Bool := fun _ => true

/-- Art. 73: employed or self-employed persons. -/
def art73Applies : Claimant → Bool
  | .employed | .selfEmployed => true
  | .unemployed | .student => false

/-- Art. 74: unemployed persons who were formerly employed or self-employed. -/
def art74Applies : Claimant → Bool
  | .unemployed => true
  | _ => false

/-- Art. 76a extends Art. 72 only: a student has aggregation but no right under Art. 73 or 74 for
    family members residing in another Member State. -/
theorem student_aggregation_only :
    art72Applies .student = true ∧ art73Applies .student = false ∧
      art74Applies .student = false := by
  decide

/-! ## Wholly unemployed persons (Art. 72a) -/

/-- An employed person who has become wholly unemployed, for Art. 72a. -/
structure WhollyUnemployed where
  /-- The Member State where the person resides. -/
  residence : MemberState
  /-- Art. 71(1)(a)(ii) or (b)(ii), first sentence, applies to the person (an input: Art. 71
      belongs to Chapter 6). -/
  art71Residence : Bool
  /-- The Member State where the family members reside. -/
  familyResidence : MemberState
  /-- The legislation of the State of residence provides for the deduction of contributions
      payable by unemployed persons to cover family benefits. -/
  deductsContributions : Bool := false
  deriving DecidableEq, Repr

/-- Art. 72a, first paragraph: the Member State whose legislation gives the family benefits, as if
    the person had been subject to it during the last employment (with Art. 72 where appropriate),
    provided by and at the expense of the institution of the place of residence; `none` when the
    article does not apply. -/
def art72aState (u : WhollyUnemployed) : Option MemberState :=
  if u.art71Residence && u.familyResidence == u.residence then some u.residence else none

/-- Art. 72a, second paragraph: the institution of the place of residence may deduct the
    contributions its legislation provides for. -/
def art72aDeduction (u : WhollyUnemployed) : Bool :=
  (art72aState u).isSome && u.deductsContributions

/-- Art. 72a: the State that pays is the State where the person and the family members reside. -/
theorem art72a_residence (u : WhollyUnemployed) (s : MemberState) (h : art72aState u = some s) :
    s = u.residence ∧ s = u.familyResidence := by
  unfold art72aState at h
  split at h
  · rename_i hc
    simp only [Bool.and_eq_true, beq_iff_eq] at hc
    simp only [Option.some.injEq] at h
    exact ⟨h.symm, h ▸ hc.2.symm⟩
  · simp at h

/-- Art. 72a covers only family members residing in the same Member State as the person. -/
theorem art72a_same_state (u : WhollyUnemployed) (h : u.familyResidence ≠ u.residence) :
    art72aState u = none := by
  simp [art72aState, h]

/-! ## Family members residing in another Member State (Arts. 73 and 74) -/

/-- The ground of the competence of a Member State for family benefits under Chapter 7. -/
inductive Ground where
  /-- Art. 73: the employed or self-employed person is subject to its legislation. -/
  | subjectTo (s : MemberState)
  /-- Art. 74: the unemployed person draws unemployment benefits under its legislation. -/
  | unemploymentFrom (s : MemberState)
  deriving DecidableEq, Repr

/-- Arts. 73 and 74: the competent State. -/
def Ground.state : Ground → MemberState
  | .subjectTo s => s
  | .unemploymentFrom s => s

/-- Arts. 73 and 74: entitlement to the family benefits of the competent State for family members
    residing in another Member State, as if they resided in the competent State, subject to
    Annex VI (`annexVI`, an input; `true` when Annex VI does not restrict the entitlement). -/
def entitled73 (conditions : Conditions) (g : Ground) (_familyResidence : MemberState)
    (annexVI : Bool := true) : Bool :=
  annexVI && conditions g.state g.state

/-- Art. 73 gives the same entitlement as the first sentence of Art. 67 of 883/2004. -/
theorem art73_eq_art67 (c : Conditions) (s r : MemberState) :
    entitled73 c (.subjectTo s) r = entitledArt67 c s r := rfl

/-- Arts. 73 and 74: a national condition that the family members reside in the competent State is
    deemed satisfied, wherever they reside. -/
theorem art73_residence_condition (other : MemberState → Bool) (g : Ground) (r : MemberState) :
    entitled73 (fun s res => decide (res = s) && other s) g r = other g.state := by
  simp [entitled73]

/-! ### The former Art. 73(2) and Case 41/84 Pinna -/

/-- The date of the judgment in Case 41/84 Pinna, 15 January 1986, from which Regulation (EEC)
    No 3427/89 applies (its Art. 3, second paragraph). -/
def pinnaDate : Date := ⟨1986, 1, 15⟩

/-- Art. 3, third paragraph, of Regulation (EEC) No 3427/89: Art. 76 in its new wording applies
    from 1 May 1990. -/
def art76NewWording : Date := ⟨1990, 5, 1⟩

/-- The former Art. 73 (original wording, as quoted in Case 41/84 Pinna, paragraphs 4 and 6): the
    Member State whose family allowances are due to an employed person subject to the legislation
    of `competent` for family members residing in `familyResidence`. Para. 2 designated the State
    of residence for persons subject to French legislation. Historical, for comparison only. -/
def formerArt73State (competent familyResidence : MemberState) : MemberState :=
  if competent = .FR ∧ familyResidence ≠ .FR then familyResidence else competent

/-- The former Art. 73(2) differed from the current Art. 73 only for persons subject to French
    legislation whose family resided in another Member State. -/
theorem former_differs_only_for_france (c r : MemberState)
    (h : formerArt73State c r ≠ (Ground.subjectTo c).state) : c = .FR ∧ r ≠ .FR := by
  unfold formerArt73State at h
  split at h
  · assumption
  · simp [Ground.state] at h

/-- Case 41/84 Pinna, point 2 of the operative part: the invalidity of the former Art. 73(2) can
    be relied on for a period from 15 January 1986, and for an earlier period only by a person who
    brought legal proceedings or made an equivalent claim (`claimed`) before that date. -/
def pinnaInvocable (period : Date) (claimed : Option Date) : Bool :=
  decide (pinnaDate ≤ period) || (match claimed with
    | some d => decide (d < pinnaDate)
    | none => false)

/-- Case 41/84 Pinna: for periods from the judgment, anyone may rely on the invalidity. -/
theorem pinna_prospective (period : Date) (claimed : Option Date) (h : pinnaDate ≤ period) :
    pinnaInvocable period claimed = true := by
  simp [pinnaInvocable, h]

/-- Case 41/84 Pinna: for earlier periods, a person without an earlier claim may not. -/
theorem pinna_past_needs_claim (period : Date) (h : period < pinnaDate) :
    pinnaInvocable period none = false := by
  have : ¬ pinnaDate ≤ period := fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h')
  simp [pinnaInvocable, this]

/-! ## Provision of benefits (Art. 75) -/

/-- Art. 75(1): the institution that provides the family benefits, the competent institution of
    the State of Art. 73 or 74, under the provisions it administers, whether the payee resides or
    stays in the competent State or in another Member State. -/
def provider75 (g : Ground) (_payeeResidence : MemberState) : MemberState := g.state

/-- Art. 75(1): the provider does not depend on where the payee resides. -/
theorem provider75_wherever (g : Ground) (r r' : MemberState) :
    provider75 g r = provider75 g r' := rfl

/-- Art. 75(2) and (3): to whom the competent institution pays. Para. 2: to the natural or legal
    person actually maintaining the family members when the benefits are not used for their
    maintenance (`notUsed`), at the request and through the agency of the institution (or
    designated body) of their place of residence (`requested`). Para. 3: two or more Member States
    may agree under Art. 8 that the benefits are provided to that person, directly or through the
    institution of the place of residence (`agreement`, an input). -/
def payee75 (notUsed requested agreement : Bool) : Payee :=
  if (notUsed && requested) || agreement then .maintainer else .beneficiary

/-- Art. 75(2) gives the same payee as Art. 68a of 883/2004 (version in force before
    2 November 2028). -/
theorem payee75_eq_art68a (pool : Pool) (e : Entitlement) (n q : Bool) :
    payee75 n q false = payee .current pool e n q := by
  simp [payee75, payee]

/-- Art. 75(3) has no counterpart in Art. 68a of 883/2004: under an agreement the benefits go to
    the person maintaining the family although they are used for it. -/
theorem agreement_no_counterpart (pool : Pool) (e : Entitlement) :
    payee75 false false true = .maintainer ∧ payee .current pool e false false = .beneficiary := by
  simp [payee75, payee]

/-! ## Priority in cases of overlapping entitlement (Art. 76) -/

/-- An overlap, for the same family member and period, between an entitlement under Art. 73 or 74
    and the legislation of the Member State where the family members reside. -/
structure Overlap76 where
  /-- The Member State where the family members reside. -/
  residence : MemberState
  /-- The family benefits provided for by its legislation. -/
  residenceAmount : Nat
  /-- They are provided for by reason of carrying on an occupation (Art. 76(1)). -/
  byOccupation : Bool
  /-- An application for benefits was made in that State (Art. 76(2)). -/
  appliedThere : Bool
  /-- The other Member State, competent under Art. 73 or 74. -/
  competent : MemberState
  /-- The family benefits due under its legislation. -/
  competentAmount : Nat
  deriving DecidableEq, Repr

/-- What each State pays under Art. 76. -/
structure Payments76 where
  residencePays : Nat
  competentPays : Nat
  deriving DecidableEq, Repr

/-- The amount the family receives. -/
def Payments76.total (p : Payments76) : Nat := p.residencePays + p.competentPays

/-- Art. 76. Para. 1: where the legislation of the State of residence provides for family benefits
    by reason of carrying on an occupation, the entitlement under Art. 73 or 74 is suspended up to
    the amount it provides. Para. 2: if no application is made in the State of residence, the
    competent institution of the other State may (`useParagraph2`) apply para. 1 as if benefits
    were granted there. `none`: the right in the State of residence is not based on an occupation;
    Art. 10(1)(a) of Regulation 574/72 then governs (`OldImplementingProvisions`). Case C-16/09
    Schwemmer: no rule lets the State of residence act as if the other State's benefits were
    granted. -/
def art76 (o : Overlap76) (useParagraph2 : Bool := true) : Option Payments76 :=
  if !o.byOccupation then none
  else if o.appliedThere then
    some ⟨o.residenceAmount, o.competentAmount - o.residenceAmount⟩
  else if useParagraph2 then some ⟨0, o.competentAmount - o.residenceAmount⟩
  else some ⟨0, o.competentAmount⟩

/-- Art. 76(1): with an application in the State of residence, the family receives the higher of
    the two amounts. -/
theorem art76_total (o : Overlap76) (u : Bool) (h : o.byOccupation = true)
    (ha : o.appliedThere = true) :
    (art76 o u).map Payments76.total = some (max o.residenceAmount o.competentAmount) := by
  simp only [art76, h, ha, Bool.not_true, Bool.false_eq_true, ↓reduceIte, Option.map_some,
    Payments76.total, Option.some.injEq]
  omega

/-- Art. 76: the competent State never pays more than its legislation provides. -/
theorem art76_competent_le (o : Overlap76) (u : Bool) (p : Payments76)
    (h : art76 o u = some p) : p.competentPays ≤ o.competentAmount := by
  unfold art76 at h
  split at h
  · simp at h
  · split at h
    · simp only [Option.some.injEq] at h; rw [← h]; exact Nat.sub_le _ _
    · split at h
      · simp only [Option.some.injEq] at h; rw [← h]; exact Nat.sub_le _ _
      · simp only [Option.some.injEq] at h; rw [← h]; exact Nat.le_refl _

/-- Art. 76(2): without an application in the State of residence, the competent institution that
    uses the option pays only the excess over the amount that would have been granted there, and
    the family receives only that excess. -/
theorem art76_2_excess_only (o : Overlap76) (h : o.byOccupation = true)
    (ha : o.appliedThere = false) :
    (art76 o true).map Payments76.total = some (o.competentAmount - o.residenceAmount) := by
  simp [art76, h, ha, Payments76.total]

/-- The overlap of Art. 76 seen under Art. 68 of 883/2004: two rights based on an activity, the
    children residing in the State of residence. -/
def Overlap76.toOverlap (o : Overlap76) (d birth : Date) : Overlap :=
  { date := d, birth := birth, childResidence := o.residence,
    entitlements := [{ state := o.competent, basis := .activity, other := o.competentAmount },
      { state := o.residence, basis := .activity, other := o.residenceAmount }] }

/-- Art. 68(2) of 883/2004 with two entitlements that are not based on residence alone, before the
    reformed version: the family receives the higher amount. -/
theorem received_two (d birth : Date) (r : MemberState) (a b : Entitlement) (hd : d < reformDate)
    (ha : a.basis ≠ .residence) (hb : b.basis ≠ .residence) (ha0 : a.childRaising = 0)
    (hb0 : b.childRaising = 0) :
    received { date := d, birth := birth, childResidence := r, entitlements := [a, b] } =
      max a.other b.other := by
  have hv : familyVersion d birth = .current := before_reform_current d birth hd
  have hcond : ∀ (pool : Pool), ∀ e ∈ [a, b],
      inFull (familyVersion d birth) pool e = false ∧ exempt r e = false := by
    intro pool e he
    simp only [List.mem_cons, List.not_mem_nil, or_false] at he
    rcases he with rfl | rfl <;> simp [inFull, exempt, hv, ha, hb]
  unfold received
  rw [receivedIn_highest _ _ (hcond _), receivedIn_highest _ _ (hcond _)]
  simp [Overlap.version, hv, effective_current, highest, Entitlement.inPool, Entitlement.amount,
    ha0, hb0]

/-- Art. 76(1) gives the family the same amount as Art. 68(2) of 883/2004 with two rights based on
    an activity (date and birth before 2 November 2028). -/
theorem art76_received_eq_art68 (o : Overlap76) (u : Bool) (d birth : Date) (hd : d < reformDate)
    (h : o.byOccupation = true) (ha : o.appliedThere = true) :
    (art76 o u).map Payments76.total = some (received (o.toOverlap d birth)) := by
  rw [art76_total o u h ha, Overlap76.toOverlap,
    received_two d birth _ _ _ hd (by simp) (by simp) rfl rfl]
  simp [Nat.max_comm]

/-- Art. 76(1) and Art. 68(1)(b)(i) of 883/2004 designate the same State: the legislation of the
    State where the family resides and the occupation is pursued has priority. -/
theorem art76_priority_eq_art68 (o : Overlap76) (d birth : Date) :
    priority (o.toOverlap d birth) = some o.residence := by
  obtain ⟨p, hp⟩ := priority_exists (o.toOverlap d birth) (by simp [Overlap76.toOverlap])
  have hb : p.basis = .activity := by
    obtain ⟨e, he, hep⟩ := priority_mem _ p hp
    simp only [Overlap76.toOverlap, List.mem_cons, List.not_mem_nil, or_false] at he
    rcases he with rfl | rfl <;> simp [← hep]
  have hs := children_residence_first (o.toOverlap d birth) p hp
    { state := o.residence, basis := .activity, other := o.residenceAmount }
    (by simp [Overlap76.toOverlap]) (by simp [hb]) rfl
  show (priorityEntitlement _).map _ = _
  rw [hp]
  simpa [Overlap76.toOverlap] using hs

/-! ## Children of pensioners and orphans (Arts. 77 to 79) -/

/-- A legislation under which the pensioner draws a pension (Art. 77) or to which the deceased was
    subject (Art. 78). -/
structure PastLegislation where
  state : MemberState
  /-- The periods of insurance or residence completed under it, in months (Arts. 77(2)(b)(ii) and
      78(2)(b)(ii); see the module docstring). -/
  months : Nat
  /-- A right to one of the benefits of Art. 77(1) or 78(1) is acquired under it, taking into
      account Art. 79(1)(a) where appropriate. -/
  rightAcquired : Bool
  /-- Art. 79(2): the pensioner or the deceased was last subject to it (an input). -/
  lastSubject : Bool := false
  /-- The right to the pension (Art. 77) or to the orphan's pension through the deceased
      (Art. 78) is acquired under this legislation alone, by the periods of insurance completed
      under it, without aggregation under the Regulation (Case C-59/95 Bastos Moriana, Case
      C-471/99 Martínez Domínguez). An established right to the continued application of a social
      security convention concluded before the Regulation is assimilated to it (Martínez
      Domínguez, paragraph 31 and operative part); that assessment is an input folded in here. -/
  solelyNational : Bool := false
  deriving DecidableEq, Repr

/-- The same legislation in the form used by Art. 69(1) of 883/2004. -/
def PastLegislation.toOrphan (l : PastLegislation) : OrphanLegislation :=
  ⟨l.state, l.months, l.rightAcquired⟩

/-- Arts. 77(2)(b)(ii), 78(2)(b)(ii) and 79(2): `better79 a b` when `a` comes first: longer
    periods, or equal periods and `a` is the legislation to which the person was last subject, or
    neither was (then the order of the list). -/
def better79 (a b : PastLegislation) : Bool :=
  decide (b.months < a.months ∨ (a.months = b.months ∧ (a.lastSubject = true ∨
    b.lastSubject = false)))

/-- Arts. 77(2)(b)(ii) and 78(2)(b)(ii) with Art. 79(2): the legislation of the longest period if a
    right is acquired under it, otherwise the others in decreasing order of the periods; that is,
    the first by `better79` among those under which a right is acquired. -/
def longest79 : List PastLegislation → Option PastLegislation
  | [] => none
  | l :: ls =>
    match longest79 ls with
    | none => if l.rightAcquired then some l else none
    | some m => if l.rightAcquired ∧ better79 l m = true then some l else some m

theorem longest79_none (ls : List PastLegislation) (h : longest79 ls = none) :
    ∀ l ∈ ls, l.rightAcquired = false := by
  induction ls with
  | nil => simp
  | cons x xs ih =>
    simp only [longest79] at h
    split at h
    · rename_i hn
      split at h
      · simp at h
      · intro l hl
        rcases List.mem_cons.mp hl with hl | hl
        · subst hl; simp_all
        · exact ih hn l hl
    · split at h <;> simp at h

/-- Arts. 77(2)(b)(ii) and 78(2)(b)(ii): the legislation chosen is one under which a right is
    acquired, and no legislation under which a right is acquired has longer periods. -/
theorem longest79_spec (ls : List PastLegislation) (m : PastLegislation)
    (h : longest79 ls = some m) :
    m ∈ ls ∧ m.rightAcquired = true ∧
      ∀ l ∈ ls, l.rightAcquired = true → l.months ≤ m.months := by
  induction ls generalizing m with
  | nil => simp [longest79] at h
  | cons x xs ih =>
    simp only [longest79] at h
    split at h
    · rename_i hn
      split at h
      · simp only [Option.some.injEq] at h
        subst h
        refine ⟨by simp, by assumption, ?_⟩
        intro l hl hr
        rcases List.mem_cons.mp hl with hl | hl
        · subst hl; exact Nat.le_refl _
        · have := longest79_none xs hn l hl
          simp_all
      · simp at h
    · rename_i m' hm'
      obtain ⟨hmem, hr, hmax⟩ := ih m' hm'
      split at h
      · rename_i hc
        simp only [Option.some.injEq] at h
        subst h
        have hle : m'.months ≤ x.months := by
          have := hc.2
          simp only [better79, decide_eq_true_eq] at this
          omega
        refine ⟨by simp, hc.1, ?_⟩
        intro l hl hrl
        rcases List.mem_cons.mp hl with hl | hl
        · subst hl; exact Nat.le_refl _
        · exact Nat.le_trans (hmax l hl hrl) hle
      · rename_i hc
        simp only [Option.some.injEq] at h
        subst h
        refine ⟨by simp [hmem], hr, ?_⟩
        intro l hl hrl
        rcases List.mem_cons.mp hl with hl | hl
        · subst hl
          have hb : better79 l m' = false := by
            cases hbl : better79 l m'
            · rfl
            · exact absurd ⟨hrl, hbl⟩ hc
          simp only [better79, decide_eq_false_iff_not] at hb
          omega
        · exact hmax l hl hrl

/-- Arts. 77(2) and 78(2), as worded: the Member State whose legislation governs the benefits,
    the person (pensioner or orphan) residing in `residence`. Point (a): a single legislation.
    Point (b)(i): the one of these States in which the person resides, if a right is acquired
    under its legislation. Point (b)(ii) with Art. 79(2): otherwise `longest79`. -/
def designateText (residence : MemberState) (ls : List PastLegislation) : Option MemberState :=
  match ls with
  | [l] => some l.state
  | _ =>
    match ls.find? (fun l => l.state == residence && l.rightAcquired) with
    | some l => some l.state
    | none => (longest79 ls).map (·.state)

/-- Arts. 77(2) and 78(2) as interpreted by the Court: as `designateText`, except that when the
    person resides in one of these States and the conditions of its legislation are not, or are no
    longer, satisfied, the connecting factor of point (b)(ii) can be relied on against another
    State only if the right to the pension, or the orphan's right through the deceased, is
    acquired there under its legislation alone (Case C-471/99 Martínez Domínguez, operative part;
    Case C-113/96 Gómez Rodríguez, point 1 of the operative part, for an orphan's right lost at an
    age-limit). Under Art. 79(1) the institution of the State designated provides the benefits at
    its expense as if the person had been subject only to its legislation. -/
def designate (residence : MemberState) (ls : List PastLegislation) : Option MemberState :=
  match ls with
  | [l] => some l.state
  | _ =>
    match ls.find? (fun l => l.state == residence && l.rightAcquired) with
    | some l => some l.state
    | none =>
      if ls.any (·.state == residence) then
        (longest79 (ls.filter (·.solelyNational))).map (·.state)
      else (longest79 ls).map (·.state)

/-- Art. 77(2)(b)(i) and 78(2)(b)(i): with several legislations, the State of residence comes first
    if a right is acquired under its legislation. -/
theorem designate_residence (r : MemberState) (ls : List PastLegislation) (hlen : 2 ≤ ls.length)
    (h : ∃ l ∈ ls, l.state = r ∧ l.rightAcquired = true) : designate r ls = some r := by
  obtain ⟨a, b, rest, rfl⟩ : ∃ a b rest, ls = a :: b :: rest := by
    match ls, hlen with
    | a :: b :: rest, _ => exact ⟨a, b, rest, rfl⟩
  simp only [designate]
  cases hf : (a :: b :: rest).find? (fun l => l.state == r && l.rightAcquired) with
  | none =>
    obtain ⟨l, hl, hs, hr⟩ := h
    have := List.find?_eq_none.mp hf l hl
    simp [hs, hr] at this
  | some x =>
    have := List.find?_some hf
    simp only [Bool.and_eq_true, beq_iff_eq] at this
    simp [this.1]

/-- The reading of the Court and the wording give the same State when the person does not reside
    in one of the States concerned. -/
theorem designate_eq_text (r : MemberState) (ls : List PastLegislation)
    (h : ∀ l ∈ ls, l.state ≠ r) : designate r ls = designateText r ls := by
  have hany : ls.any (·.state == r) = false := by
    simp only [List.any_eq_false, beq_iff_eq]
    exact h
  unfold designate designateText
  split
  · rfl
  · split <;> simp [hany]

/-- Arts. 77(2)(b)(ii) and 78(2)(b)(ii): with several legislations, none of them that of the State
    of residence, the State designated has a right and no State with a right has longer
    periods. -/
theorem designate_longest (r : MemberState) (ls : List PastLegislation) (hlen : 2 ≤ ls.length)
    (hno : ∀ l ∈ ls, l.state ≠ r) (s : MemberState) (h : designate r ls = some s) :
    ∃ m ∈ ls, m.state = s ∧ m.rightAcquired = true ∧
      ∀ l ∈ ls, l.rightAcquired = true → l.months ≤ m.months := by
  have hf : ls.find? (fun l => l.state == r && l.rightAcquired) = none := by
    apply List.find?_eq_none.mpr
    intro l hl
    simp [hno l hl]
  have hany : ls.any (·.state == r) = false := by
    simp only [List.any_eq_false, beq_iff_eq]
    exact hno
  have h' : (longest79 ls).map (·.state) = some s := by
    obtain ⟨a, b, rest, rfl⟩ : ∃ a b rest, ls = a :: b :: rest := by
      match ls, hlen with
      | a :: b :: rest, _ => exact ⟨a, b, rest, rfl⟩
    simp only [designate, hf, hany, Bool.false_eq_true, ↓reduceIte] at h
    exact h
  obtain ⟨m, hm, rfl⟩ := Option.map_eq_some_iff.mp h'
  obtain ⟨h1, h2, h3⟩ := longest79_spec ls m hm
  exact ⟨m, h1, rfl, h2, h3⟩

/-- Case C-471/99 Martínez Domínguez: the person resides in one of the States concerned and no
    right is acquired there; another State is designated only if the right to the pension (or the
    orphan's right) is acquired there under its legislation alone. -/
theorem designate_after_residence_solelyNational (r : MemberState) (ls : List PastLegislation)
    (hlen : 2 ≤ ls.length) (hr : ∃ l ∈ ls, l.state = r)
    (hno : ∀ l ∈ ls, l.state = r → l.rightAcquired = false) (s : MemberState)
    (h : designate r ls = some s) :
    ∃ m ∈ ls, m.state = s ∧ m.rightAcquired = true ∧ m.solelyNational = true := by
  have hf : ls.find? (fun l => l.state == r && l.rightAcquired) = none := by
    apply List.find?_eq_none.mpr
    intro l hl
    by_cases hs : l.state = r
    · simp [hs, hno l hl hs]
    · simp [hs]
  have hany : ls.any (·.state == r) = true := by
    obtain ⟨l, hl, hs⟩ := hr
    exact List.any_eq_true.mpr ⟨l, hl, by simp [hs]⟩
  have h' : (longest79 (ls.filter (·.solelyNational))).map (·.state) = some s := by
    obtain ⟨a, b, rest, rfl⟩ : ∃ a b rest, ls = a :: b :: rest := by
      match ls, hlen with
      | a :: b :: rest, _ => exact ⟨a, b, rest, rfl⟩
    simp only [designate, hf, hany, ↓reduceIte] at h
    exact h
  obtain ⟨m, hm, rfl⟩ := Option.map_eq_some_iff.mp h'
  obtain ⟨h1, h2, _⟩ := longest79_spec _ m hm
  have hmem := List.mem_filter.mp h1
  exact ⟨m, hmem.1, rfl, h2, hmem.2⟩

/-- A pensioner, for Art. 77. -/
structure Pensioner where
  /-- The Member State where the pensioner resides. -/
  residence : MemberState
  /-- The legislations under which the pensioner draws a pension. -/
  pensions : List PastLegislation
  deriving DecidableEq, Repr

/-- Art. 77(2): the Member State under whose legislation the family allowances for pensioners and
    the increases or supplements to pensions in respect of children (Art. 77(1)) are granted,
    irrespective of where the pensioner or the children reside. -/
def art77 (p : Pensioner) : Option MemberState := designate p.residence p.pensions

/-- Art. 77(2)(a) designates the same State as the second sentence of Art. 67 of 883/2004 (the
    Member State competent for the pension). -/
theorem art77_single_eq_art67 (r : MemberState) (l : PastLegislation) (s : Situation) :
    art77 ⟨r, [l]⟩ = some (competentState s (some l.state)) := rfl

/-- An orphan, for Art. 78. -/
structure Orphan where
  /-- The Member State where the orphan resides. -/
  residence : MemberState
  /-- The legislations to which the deceased employed or self-employed person was subject. -/
  legislations : List PastLegislation
  /-- Art. 78(2), last subparagraph: the deceased was a pensioner, and this is the State whose
      legislation applied to the benefits of Art. 77 for his or her children. -/
  art77State : Option MemberState := none
  /-- The deceased father or mother personally had the status of employed or self-employed
      person (an input). Case 1/88 Baldi, point 1 of the operative part: Art. 78(2) applies only to
      such an orphan, not to the orphan of a family member of a worker who was not a worker. -/
  deceasedWorker : Bool := true
  deriving DecidableEq, Repr

/-- Art. 78(2): the Member State under whose legislation the orphans' benefits (Art. 78(1)) are
    granted, irrespective of where the orphan or the person actually maintaining the orphan
    resides; the legislation of Art. 77 remains applicable after the death of a pensioner.
    `none` when the deceased was not personally a worker (Case 1/88 Baldi, point 1). -/
def art78 (o : Orphan) : Option MemberState :=
  if !o.deceasedWorker then none
  else match o.art77State with
    | some s => some s
    | none => designate o.residence o.legislations

/-- Art. 78(2), last subparagraph: the legislation applicable to the pensioner's children remains
    applicable to the orphans, whatever the residence of the orphan and the periods. -/
theorem art78_keeps_pensioner (r : MemberState) (ls : List PastLegislation) (s : MemberState) :
    art78 ⟨r, ls, some s, true⟩ = some s := rfl

/-- Case 1/88 Baldi, point 1: Art. 78(2) does not apply to the orphan of a person who was not
    personally a worker. -/
theorem art78_needs_worker (r : MemberState) (ls : List PastLegislation)
    (s : Option MemberState) : art78 ⟨r, ls, s, false⟩ = none := rfl

/-- Arts. 77(2) and 78(2) follow the same rule, the orphan's residence standing for the
    pensioner's. -/
theorem art78_as_art77 (r : MemberState) (ls : List PastLegislation) :
    art78 ⟨r, ls, none, true⟩ = art77 ⟨r, ls⟩ := rfl

/-! ### Supplement paid by another State (case law on Arts. 77(2) and 78(2)) -/

/-- The right under the legislation of a Member State other than the one designated. -/
structure OtherRight where
  state : MemberState
  /-- The benefits of Art. 77(1) or 78(1) its legislation provides for, all of them taken into
      account (Case C-188/90 Doriguzzi-Zordanin, for orphans). -/
  amount : Nat
  /-- The right to the pension or orphan's pension is acquired there under its legislation alone
      (as `PastLegislation.solelyNational`). -/
  solelyNational : Bool
  deriving DecidableEq, Repr

/-- The supplement each other State pays, in the order of the list, `provided` being the amount
    already received: the difference between the amount of its legislation and that amount, if
    its right is acquired under its legislation alone, nothing otherwise. -/
def supplements (provided : Nat) : List OtherRight → List (MemberState × Nat)
  | [] => []
  | o :: os =>
    let s := if o.solelyNational then o.amount - provided else 0
    (o.state, s) :: supplements (provided + s) os

/-- The highest amount among the other rights acquired under national legislation alone. -/
def bestNational : List OtherRight → Nat
  | [] => 0
  | o :: os => max (if o.solelyNational then o.amount else 0) (bestNational os)

/-- Arts. 77(2) and 78(2) as interpreted by the Court: what the family receives. Where the State
    designated is the State of residence of the pensioner (Art. 77(2)(a) and (b)(i)) or of the
    orphan (Art. 78(2)(b)(i)) and its benefits are lower than those of another State, the person
    keeps the higher amount: the institution of that other State pays a supplement equal to the
    difference (Case 733/79 Laterza; Case 807/79 Gravina; Case 1/88 Baldi, point 3). The supplement
    is due only if the right to the pension, or to the orphan's pension, is acquired in that State
    under its legislation alone (Case C-59/95 Bastos Moriana). The text itself provides for no
    supplement; the case for a State designated under point (b)(ii) is not covered by these
    judgments, and no supplement is computed there. -/
def received77 (residence designated : MemberState) (designatedAmount : Nat)
    (others : List OtherRight) : Nat :=
  designatedAmount +
    (if designated = residence then total ((supplements designatedAmount others).map (·.2))
     else 0)

/-- The supplements bring the amount received to the highest of the amount already received and
    the amounts of the rights acquired under national legislation alone. -/
theorem supplements_total (provided : Nat) (os : List OtherRight) :
    provided + total ((supplements provided os).map (·.2)) = max provided (bestNational os) := by
  induction os generalizing provided with
  | nil => simp [supplements, total, bestNational]
  | cons o os ih =>
    have := ih (provided + if o.solelyNational then o.amount - provided else 0)
    simp only [supplements, List.map_cons, total, bestNational] at this ⊢
    cases hs : o.solelyNational <;>
      simp only [hs, Bool.false_eq_true, ↓reduceIte, Nat.add_zero] at this ⊢ <;> omega

/-- Case 733/79 Laterza and Case 1/88 Baldi: the State of residence designated, the person
    receives the highest of its amount and of the amounts of the other States whose right is
    acquired under their legislation alone. -/
theorem received77_highest (r : MemberState) (a : Nat) (os : List OtherRight) :
    received77 r r a os = max a (bestNational os) := by
  simp [received77, supplements_total]

/-- Case C-59/95 Bastos Moriana: no supplement from a State whose right rests on aggregation. -/
theorem received77_no_supplement (r d : MemberState) (a : Nat) (os : List OtherRight)
    (h : ∀ o ∈ os, o.solelyNational = false) : received77 r d a os = a := by
  have hb : bestNational os = 0 := by
    induction os with
    | nil => rfl
    | cons o os ih =>
      simp only [bestNational, h o (by simp), Bool.false_eq_true, ↓reduceIte]
      rw [ih (fun x hx => h x (by simp [hx]))]
      rfl
  unfold received77
  split
  · have := supplements_total a os
    rw [hb] at this
    omega
  · rfl

/-! ### Which chapter governs a benefit (Arts. 44(3), 77(1), 78(1), 78a and 79a) -/

/-- A benefit for a child of a pensioner or for an orphan. -/
inductive ChildBenefit where
  /-- Family allowances for pensioners (Art. 77(1)), or family allowances and supplementary or
      special allowances for orphans (Art. 78(1)). -/
  | allowance
  /-- An increase in or supplement to a pension in respect of children (Art. 77(1)). -/
  | childIncrease
  /-- An orphan's pension. -/
  | orphansPension
  deriving DecidableEq, Repr

/-- The facts that decide which chapter governs a benefit. -/
structure BenefitCase where
  benefit : ChildBenefit
  /-- Granted under insurance schemes for accidents at work and occupational diseases. -/
  accidentScheme : Bool := false
  /-- Art. 78a: the deceased was at any time covered by a scheme listed in Annex VIII (an input). -/
  annexVIII : Bool := false
  /-- Art. 79a(1): drawn under a special scheme for civil servants. -/
  civilServants : Bool := false
  deriving DecidableEq, Repr

/-- The chapter of Title III of 1408/71 that governs a benefit. -/
inductive Chapter1408 where
  /-- Chapter 8 (this module). -/
  | chapter8
  /-- Chapter 3 (old-age and death pensions, `OldPensionCoordination`). -/
  | chapter3
  /-- Benefits of the schemes for accidents at work and occupational diseases, excluded from
      Arts. 77(1) and 78a. -/
  | accidents
  deriving DecidableEq, Repr

/-- Arts. 44(3), 77(1), 78(1), 78a and 79a(1). Family allowances are benefits of Chapter 8.
    Increases or supplements to pensions in respect of children are, except those granted under
    accident schemes (Art. 77(1)), and Art. 44(3) takes them out of Chapter 3. An orphan's pension
    is a benefit of Art. 78 only if the deceased was at any time covered by an Annex VIII scheme
    (Art. 78a), except accident schemes, and except special schemes for civil servants, which
    follow Chapter 3 (Art. 79a(1)); any other orphan's pension stays a survivor's pension under
    Chapter 3 (Art. 44(3) excludes only those "to be granted in accordance with" Chapter 8). -/
def chapterOf (b : BenefitCase) : Chapter1408 :=
  match b.benefit with
  | .allowance => .chapter8
  | .childIncrease => if b.accidentScheme then .accidents else .chapter8
  | .orphansPension =>
    if b.accidentScheme then .accidents
    else if b.civilServants then .chapter3
    else if b.annexVIII then .chapter8
    else .chapter3

/-- Art. 79a(1): an orphan's pension of a special scheme for civil servants is calculated under
    Chapter 3, even where the deceased was covered by an Annex VIII scheme. -/
theorem civilServants_chapter3 (b : BenefitCase) (hb : b.benefit = .orphansPension)
    (ha : b.accidentScheme = false) (hc : b.civilServants = true) : chapterOf b = .chapter3 := by
  simp [chapterOf, hb, ha, hc]

/-- Art. 79a(2), second sentence: for the acquisition, retention or recovery of the right to the
    benefits of a general scheme, paid under Chapter 8 (first sentence, unless Art. 44(3) provides
    otherwise), the periods of insurance, employment or self-employment completed under a special
    scheme for civil servants, or treated as equivalent by the legislation of that Member State,
    are taken into account where appropriate, with the periods of the general scheme. -/
def generalSchemePeriods79a (general civilServants : Nat) : Nat := general + civilServants

/-- Art. 79a(2): the periods of the special scheme never reduce those of the general scheme, and a
    condition met with the general scheme alone stays met. -/
theorem generalSchemePeriods79a_ge (general civilServants minimum : Nat)
    (h : minimum ≤ general) : minimum ≤ generalSchemePeriods79a general civilServants := by
  unfold generalSchemePeriods79a; omega

/-- Art. 78a against Art. 69(2) of 883/2004: an orphan's pension of a deceased covered by an
    Annex VIII scheme is a benefit of Chapter 8 under 1408/71; under 883/2004 a benefit paid in the
    form of a pension follows the pensions chapter. The same holds for an increase of a pension in
    respect of children (Art. 77(1)), on the reading of Art. 69(2) stated in the module
    docstring. -/
theorem orphansPension_chapter8_vs_art69 :
    chapterOf { benefit := .orphansPension, annexVIII := true } = .chapter8 ∧
      chapterOf { benefit := .childIncrease } = .chapter8 ∧
      orphanRules true = .pensions := by
  decide

/-! ### Provision and amount (Art. 79(1)) -/

/-- Art. 79(1)(b): where the legislation designated calculates the benefit on the amount of the
    pension or on the length of the periods of insurance (`rule`, national law, an input), the
    benefit is calculated on the theoretical amount of Art. 46(2), the amount as if all periods
    had been completed under that legislation. -/
def benefit79 (rule : Nat → Nat) (c : PensionClaim) : Nat := rule c.theoretical

/-- The pro rata amount never exceeds the theoretical amount when the periods under the legislation
    are part of the total. -/
theorem proRata_le_theoretical (c : PensionClaim) (t : Nat) (h : c.periods ≤ t) :
    proRata c.theoretical c.periods t ≤ c.theoretical := by
  unfold proRata
  apply Nat.div_le_of_le_mul
  rw [Nat.mul_comm t]
  exact Nat.mul_le_mul_left _ h

/-- Art. 79(1)(b): with a rule that increases with the pension, the benefit calculated on the
    theoretical amount is at least the benefit calculated on the pro rata pension actually paid by
    that institution. -/
theorem benefit79_ge_proRata (rule : Nat → Nat) (hm : ∀ a b, a ≤ b → rule a ≤ rule b)
    (c : PensionClaim) (t : Nat) (h : c.periods ≤ t) :
    rule (proRata c.theoretical c.periods t) ≤ benefit79 rule c :=
  hm _ _ (proRata_le_theoretical c t h)

/-! ### Suspension (Art. 79(3)) -/

/-- Readings of "shall be suspended" in Art. 79(3). -/
inductive Suspension79 where
  /-- The right is suspended in full (the wording taken alone). -/
  | full
  /-- The right is suspended only up to the amount actually paid by virtue of the activity (the
      model's reading: Case 115/77 Laumann; Case 100/78 Rossi, point 2). -/
  | upToOverlap
  deriving DecidableEq, Repr

/-- Art. 79(3): what is paid under a right due under national legislation alone, or under
    Art. 79(2) and Arts. 77, 78 and 78a (`amount`), when the children become entitled to family
    benefits or family allowances under the legislation of a Member State by virtue of the
    pursuit of a professional or trade activity (`activityRight`: the right is actually acquired,
    Case 100/78 Rossi, point 1; `activityAmount`: the amount actually paid under it): the right is
    suspended, and the persons concerned are treated as family members of an employed or
    self-employed person. The Court held that the suspension applies only in so far as the right
    overlaps benefits of the same kind acquired by virtue of an activity (Case 115/77 Laumann) and
    only to the extent of the amount actually paid (Rossi, point 2): `Suspension79.upToOverlap`. -/
def chapter8Pays (s : Suspension79) (amount activityAmount : Nat) (activityRight : Bool) : Nat :=
  if !activityRight then amount
  else match s with
    | .full => 0
    | .upToOverlap => amount - activityAmount

/-- Art. 79(3): without an activity right, the right of Chapter 8 is paid in full. -/
theorem chapter8Pays_no_activity (s : Suspension79) (a b : Nat) :
    chapter8Pays s a b false = a := rfl

/-- The overlap of Art. 79(3) seen under Art. 68 of 883/2004: a right based on a pension in
    `pensionState` and a right based on an activity in `activityState`. -/
def suspensionOverlap (d birth : Date) (children pensionState activityState : MemberState)
    (amount activityAmount : Nat) : Overlap :=
  { date := d, birth := birth, childResidence := children,
    entitlements := [{ state := pensionState, basis := .pension, other := amount },
      { state := activityState, basis := .activity, other := activityAmount }] }

/-- Art. 79(3) read alone as a suspension in full, a reading the Court rejected (Cases 115/77
    Laumann and 100/78 Rossi): where the right of Chapter 8 is higher than the right based on an
    activity, the family would receive less than under Art. 68(2) of 883/2004. -/
theorem full_lt_art68 (d birth : Date) (hd : d < reformDate)
    (r p a : MemberState) (amount activityAmount : Nat) (h : activityAmount < amount) :
    activityAmount + chapter8Pays .full amount activityAmount true <
      received (suspensionOverlap d birth r p a amount activityAmount) := by
  rw [suspensionOverlap, received_two d birth _ _ _ hd (by simp) (by simp) rfl rfl]
  simp only [chapter8Pays, Bool.not_true, Bool.false_eq_true, ↓reduceIte]
  omega

/-- Art. 79(3) as interpreted in Cases 115/77 Laumann and 100/78 Rossi (suspension up to the
    amount actually paid by virtue of the activity): the family receives what Art. 68(2) of
    883/2004 gives. -/
theorem upToOverlap_eq_art68 (d birth : Date) (hd : d < reformDate)
    (r p a : MemberState) (amount activityAmount : Nat) :
    activityAmount + chapter8Pays .upToOverlap amount activityAmount true =
      received (suspensionOverlap d birth r p a amount activityAmount) := by
  rw [suspensionOverlap, received_two d birth _ _ _ hd (by simp) (by simp) rfl rfl]
  simp only [chapter8Pays, Bool.not_true, Bool.false_eq_true, ↓reduceIte]
  omega

/-! ## Which Regulation governs (Art. 90 of 883/2004) -/

/-- The rights of a pensioner's children under Art. 68 of 883/2004: one right based on a pension
    for each legislation under which a right is acquired, with its amount (`amount`, an input)
    and its periods. -/
def Pensioner.toOverlap (p : Pensioner) (d birth : Date) (children : MemberState)
    (amount : MemberState → Nat) : Overlap :=
  { date := d, birth := birth, childResidence := children,
    entitlements := (p.pensions.filter (·.rightAcquired)).map fun l =>
      { state := l.state, basis := .pension, other := amount l.state, periods := l.months } }

/-- The Member State whose legislation governs the family benefits of a pensioner's children for a
    period on date `d`, in the relation `f` (`OldPensionCoordination.governing`): Art. 77 of
    1408/71, or the priority legislation of Art. 68(1) of 883/2004. -/
def pensionerChildrenState (f : OldPensionCoordination.Framework) (d birth : Date)
    (p : Pensioner) (children : MemberState) (amount : MemberState → Nat) :
    Option MemberState :=
  match OldPensionCoordination.governing f d with
  | .reg1408 => art77 p
  | .reg883 => priority (p.toOverlap d birth children amount)
  | .none => none

end EuLaw.Social.OldFamilyBenefits
