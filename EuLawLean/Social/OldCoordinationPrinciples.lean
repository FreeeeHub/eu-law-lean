import EuLawLean.Social.SelfEmployedExtension
import EuLawLean.Social.CoordinationDefinitions
import EuLawLean.Social.OldPensionCoordination

/-!
# General provisions of Regulation (EEC) No 1408/71 (Title I, Arts. 1 to 12)

Source: Regulation (EEC) No 1408/71 of the Council of 14 June 1971 on the application of social
security schemes to employed persons, to self-employed persons and to members of their families
moving within the Community, OJ L 149, 5.7.1971, p. 2, ELI
<http://data.europa.eu/eli/reg/1971/1408/oj>, CELEX 31971R1408. Version used: the last
consolidated text, `01971R1408-20080707` (last amendment: Regulation (EC) No 592/2008),
retrieved from CELLAR on 12 December 2026, as in `OldPensionCoordination`. Other texts read on
CELLAR on 13 December 2026:
* the French consolidated text of the same date, for the cross-references garbled by footnote
  marks in the English plain text: Art. 3(3) "Article 7 2. (c)" is Art. 7(2)(c); Art. 12(1)
  "Articles 41, 43 2. and (3)" is Arts. 41 and 43(2) and (3); Art. 12(4) "Article 57 (5) or 60
  (29) (b)" is Art. 57(5) or Art. 60(2)(b) ("l'article 60 paragraphe 2 point b)"). Art. 1(a)(ii)
  repeats "under a social security dealt with in this Regulation", read once;
* Regulation (EC) No 647/2005 (`32005R0647`), the amendment `M8` of the consolidation: its
  Art. 1 deleted from Art. 3(1) the words "resident in the territory of one of the Member
  States" and from Art. 3(3) the conventions concluded under Art. 8(1), and replaced Art. 4(2a),
  Art. 7(2)(c) and Art. 10a(1); recital 3 links the two cumulative criteria of Art. 4(2a) to the
  judgment in Jauch;
* the consolidated text of Regulation (EC) No 883/2004 (`02004R0883-20261101`), for the
  comparison with Arts. 1 to 10 of the successor Regulation;
* the judgments listed under "Case law".

When Regulation 1408/71 still governs a relation after its repeal by Art. 90(1) of 883/2004 is
decided by `OldPensionCoordination.governing`, reused here (`amountUnder`). The text has one
version: the history of the amendments is not modelled. In particular students (Art. 2, as
amended by Regulation (EC) No 307/1999) are covered on every date passed; the extension to
self-employed persons on 1 July 1982 is the one of `SelfEmployedExtension`, whose dated
`Occupation.qualifies` is reused, so the functions of Art. 2 take a date.

## What is modelled

1. Art. 1, the definitions that carry a rule: employed and self-employed persons under the four
   limbs of point (a); frontier workers with the four months of posting of point (b); seasonal
   workers (point (c), eight months at most); students (point (ca)); the legislation that
   designates the members of the family, the Annex I default and the disabled persons' rule of
   point (f); survivors (point (g)); "legislation" with industrial agreements and Annex II
   schemes (point (j)); social security conventions (point (k)); periods of special schemes for
   civil servants (points (r) and (s), with point (ja) read as Art. 1(e) of 883/2004); family
   benefits and family allowances (point (u)).
2. Art. 2: persons covered in their own right, as members of the family and as survivors.
3. Art. 3: equality of treatment, elections to the organs of institutions (para. 2) and the
   personal scope of the convention provisions kept under Art. 7(2)(c) (para. 3, Annex III,
   part B).
4. Art. 4: the branches of para. 1, schemes of para. 2, special non-contributory cash benefits
   (para. 2a), the benefits confined to part of a territory (para. 2b) and the exclusions of
   para. 4.
5. Art. 5: the subjects of the declarations.
6. Arts. 6 to 8: conventions replaced (Art. 6, with the definition of Art. 1(k)), with the
   judgments Rönfeldt and Thévenon; instruments not affected (Art. 7), with Annex III, parts A
   and B, encoded as pairs of Member States; conventions concluded later (Art. 8).
7. Art. 9: residence clauses and periods for admission to voluntary insurance.
8. Art. 9a: prolongation of a reference period by periods of benefits or child-rearing in
   another Member State.
9. Art. 10: waiving of residence clauses (para. 1), with the members of the family under
   Arts. 47(3) and 58(3), and reimbursement of contributions (para. 2).
10. Art. 10a: special non-contributory cash benefits provided only by the State of residence
    (para. 1), aggregation of periods (para. 2), supplements (para. 3), first diagnosis
    (para. 4).
11. Art. 11: revalorisation of the benefit due under the Regulation.
12. Art. 12: no several benefits of the same kind for the same period, with the exemption of
    pensions (para. 1); national rules against overlapping invoked against foreign benefits,
    income (para. 2) and activities (para. 3); the Netherlands invalidity pension (para. 4).

## Differences from Regulation 883/2004 proved below

* Art. 2: the status condition (nationals of a Member State, or stateless persons and refugees
  residing in a Member State) is the same in both Regulations; what 883/2004 dropped is the
  activity condition. Coverage under 1408/71 implies coverage under 883/2004
  (`covered_implies_883`), and a national who was never an employed or self-employed person nor
  a student is covered only by 883/2004 (`inactive_only_883`), with the members of the family.
* Art. 4: the exclusion of benefit schemes for victims of war is narrower than Art. 3(5)(b) of
  883/2004: a scheme for victims of crime, if it falls within a branch of Art. 4(1) (an input),
  is covered by 1408/71 only (`crime_victims_differ`); pre-retirement benefits and, before
  their classification as sickness benefits, long-term care benefits are not branches of
  Art. 4(1) (`preRetirement_differs`); the three conditions of Art. 4(2a) are those of Art. 70(2) of
  883/2004 with Annex IIa for Annex X (`sncb_iff_883`).
* Assimilation: 1408/71 has no general rule like Art. 5 of 883/2004 in its Title I. Art. 9a
  assimilates only the listed periods (`otherBenefit_not_extending`), Art. 9 does not touch a
  condition of previous activity (`previousActivity_differs`), while Arts. 10a(4) and 12(3)
  give the same result as Art. 5(b) (`diagnosis_as_883`, `activity_as_883`).
* Art. 10 against Art. 7: Art. 10 lists invalidity, old-age and survivors' cash benefits,
  accident and occupational disease pensions and death grants, and speaks of the residence of
  the recipient only (`art10_recipient_only`). Every case of Art. 10 is a case of Art. 7
  (`art10_implies_art7`), not the reverse. Title III of 1408/71 completes Art. 10: Art. 47(3)
  (old-age and survivors' pensions, members of the family other than children) and Art. 58(3)
  (cash benefits for accidents at work) count the members of the family residing in another
  Member State as if they resided in the competent State; with them, an old-age pension gives
  the same result as Art. 7 (`pension_family_as_883`). Sickness, unemployment and family
  benefits abroad have their own rules in Title III (for example Art. 19(1)(b)), not modelled
  here.
* Art. 12(1): pensions awarded by the institutions of two Member States under the listed
  articles are exempt expressly. Art. 10 of 883/2004 applies "unless otherwise specified", and
  `CoordinationPrinciples` flags coinciding periods while leaving open whether the pensions
  chapter is such a provision: the difference is with that flag (`pensions_exempt_1408`), not a
  proven difference between the Regulations.
* Art. 1: a frontier worker keeps the status for four months of posting
  (`posted_frontier_differs`); industrial agreements made compulsory by the authorities are not
  thereby "legislation", and those administered by the same institution can be declared
  (`madeCompulsory_differs`, `sameInstitution_differs`); the members of the family follow
  Annex I where 883/2004 has a fixed default (`annexI_default_agrees`, `annexI_matters`);
  advances of maintenance payments are not excluded from family benefits
  (`maintenanceAdvance_differs`).
* Arts. 3(3) and 7(2)(c) give the same result as Art. 8(1) of 883/2004 with Annex III for
  Annex II (`art3_3_as_883`).

## Case law (operative parts read on CELLAR)

* C-227/89 Rönfeldt, 7 February 1991: Arts. 48(2) and 51 of the EEC Treaty preclude the loss of
  social security advantages which would result from the inapplicability, following the entry
  into force of 1408/71, of conventions between Member States incorporated in national law.
  Para. 14: the German-Danish convention was replaced from 1 April 1973 under Art. 6 of the
  original text. The protection rests on the Treaty, not on Art. 6 (`ronfeldtAmount`).
* C-475/93 Thévenon, 9 November 1995 (1408/71 as updated by Regulation 2001/83): no such
  protection where, before the entry into force of 1408/71, the insured person had completed
  periods in only one of the signatory States (`thevenon`).
* C-215/99 Jauch, 8 March 2001 (1408/71 as updated by Regulation 118/97, before 647/2005): the
  operative part concerns Art. 19(1); grounds, para. 21: Art. 10a, a derogation from
  exportability, applies only to benefits that are both special and non-contributory and listed
  in Annex IIa, so listing alone is not enough (`listing_alone_not_enough`). Regulation 647/2005
  wrote these criteria into Art. 4(2a).

## Assumptions (also stated at each definition)

* Art. 2(1): as for Art. 2(1) of 883/2004, "residing within the territory of one of the Member
  States" is read as qualifying stateless persons and refugees only
  (`ResidenceReading.statelessAndRefugees`); the wording of 1408/71 ("who are nationals ... or
  who are stateless persons or refugees residing") supports that reading. Both readings are
  available through `ResidenceReading`.
* Art. 1(a): which scheme a person is insured under and the criteria of Annex I are inputs.
  Insurance on an optional continued basis under a residents' or rural scheme, and compulsory
  insurance under a scheme for certain categories of residents, are not listed and do not
  qualify.
* Art. 1(b) and (c): periods are counted in whole months; "a period not exceeding four months"
  covers the first four months of the posting, "on no account exceed eight months" a work of
  eight months at most.
* Art. 4: a pre-retirement benefit or a long-term care benefit is covered only where it is
  classified in a branch of para. 1 (for long-term care, as a sickness benefit: an input
  `ltcAsSickness`, as in `CoordinationPrinciples`); pre-retirement is not a branch. The
  maternity branch of `SecurityBranch.maternityPaternity` is read as maternity; equivalent
  paternity benefits, which Art. 4(1)(a) does not name, are not distinguished.
* Art. 6: whether the settlement of a case involves an institution of a non-member State, and
  whether a convention provision is kept by Art. 7, Art. 8 or Art. 46(4), are inputs.
  Rönfeldt and Thévenon are modelled through the dates of the first periods completed in each
  signatory State and the date on which 1408/71 replaced the convention between them (an
  input). The later case law on Rönfeldt was not read.
* Art. 9: "at some time in their past working life they were subject to the legislation of the
  first State as employed or as self-employed persons" is `VoluntaryClaim.formerlyActive` of
  `CoordinationPrinciples`. Art. 9 says nothing about a condition of previous activity, which
  is then met only by an activity in that State.
* Art. 9a: the foreign periods of benefits extend the reference period where the national
  legislation extends it for periods of its own benefits, and foreign child-rearing where it
  extends it for child-rearing in its territory (parallel reading). Which of its own benefits
  national law counts is national law: every domestic period of benefits is counted here when
  `benefitsExtend` holds.
* Art. 10(1): "Save as otherwise provided in this Regulation": only Art. 10a(1) is modelled;
  the supplement of Art. 50 is paid by the State of residence (`OldPensionCoordination`).
* Arts. 47(3) and 58(3), in `familyRuleApplies`: the national amount is taken to depend on the
  residence of the members of the family only through their being taken into account; benefits
  for children fall under Arts. 77 and 78, not modelled. Invalidity benefits, for which
  Arts. 39 and 40 send to Chapter 3 only in some cases, are left to Art. 10 alone.
* Art. 12(1): the exemption needs both benefits to be awarded under the listed articles by the
  institutions of two different Member States (an input on the articles).
* Art. 12(2): the Regulation allows a national rule to be invoked against a benefit acquired or
  an income received in another Member State; whether the national rule reaches it is national
  law (an input). Art. 5(a) of 883/2004 instead applies the national rule to an equivalent
  foreign benefit by force of the Regulation.

## Not modelled

The content of Annexes I, II and IIa (the Annex IIa entries are inputs:
every Member State of 2008 has one); Art. 4(3) (shipowner's liability, which Title III leaves
intact); the notification and publication under Art. 97; the provision-level content of the
Annex III entries (which article of which convention), except the time conditions of the
Germany-Austria entry; the three Annex III entries with the United Kingdom (Germany, Ireland,
Portugal), which has no `MemberState` counterpart; the EEA and Swiss adaptations; Title II
(Arts. 13 to 17a, applicable legislation), left to its own module.
-/

namespace EuLaw.Social.OldCoordinationPrinciples

open EuLaw.Time EuLaw.Social.SocialSecurity
open EuLaw.Social.CoordinationPrinciples (Person ResidenceReading Place SecurityBranch
  NationalBenefit Residences)

/-! ## Employed and self-employed persons (Art. 1(a)) -/

/-- The kind of scheme under which a person is insured, for Art. 1(a). -/
inductive SchemeKind where
  /-- A scheme for employed or self-employed persons, or a special scheme for civil servants
      (point (i)). -/
  | occupational
  /-- A scheme for all residents or for the whole working population (points (ii) and (iv)). -/
  | residents
  /-- A standard scheme for the whole rural population (point (iii)). -/
  | rural
  /-- A scheme for certain categories of residents (point (iv)). -/
  | categoriesOfResidents
  deriving DecidableEq, Repr

/-- How the person is insured. -/
inductive InsuranceMode where
  | compulsory
  | optionalContinued
  | voluntary
  deriving DecidableEq, Repr

/-- An insurance of the person for one or more contingencies of the branches of Art. 4. -/
structure Insurance where
  scheme : SchemeKind
  mode : InsuranceMode
  /-- Point (ii), first indent: the person can be identified as an employed or self-employed
      person by virtue of the manner in which the scheme is administered or financed. -/
  identifiedByScheme : Bool := false
  /-- Points (ii), second indent, and (iii): the criteria or definition of Annex I are met
      (an input). -/
  annexI : Bool := false
  /-- Point (iii): insured for several of the contingencies. -/
  severalContingencies : Bool := false
  /-- Point (iv), first indent: the person carries out an activity as an employed or
      self-employed person. -/
  active : Bool := false
  /-- Point (iv), second indent: previously compulsorily insured for the same contingency under
      a scheme for employed or self-employed persons of the same Member State. -/
  previouslyCompulsory : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(a): the insurance makes the person an employed or self-employed person.
    (i) compulsory or optional continued insurance under an occupational scheme; (ii)
    compulsory insurance under a residents' scheme, with identification by the scheme or the
    Annex I criteria; (iii) compulsory insurance for several contingencies under a rural scheme
    under the Annex I criteria; (iv) voluntary insurance under an occupational, residents' or
    categories-of-residents scheme, with an activity or a previous compulsory insurance for the
    same contingency in that Member State. Other combinations are not listed (assumption). -/
def Insurance.qualifies (i : Insurance) : Bool :=
  match i.scheme, i.mode with
  | .occupational, .compulsory | .occupational, .optionalContinued => true
  | .residents, .compulsory => i.identifiedByScheme || i.annexI
  | .rural, .compulsory => i.severalContingencies && i.annexI
  | .rural, .voluntary => false
  | _, .voluntary => i.active || i.previouslyCompulsory
  | _, _ => false

/-- Art. 1(a): an employed or self-employed person under one of the four limbs, for one of the
    person's insurances. -/
def employedOrSelfEmployed (is : List Insurance) : Bool := is.any Insurance.qualifies

/-- Art. 1(a)(iv): voluntary insurance alone, with no activity and no previous compulsory
    insurance for the contingency in that Member State, does not make a person an employed or
    self-employed person. -/
theorem voluntary_alone_not_enough (i : Insurance) (h : i.mode = .voluntary)
    (ha : i.active = false) (hp : i.previouslyCompulsory = false) : i.qualifies = false := by
  cases hs : i.scheme <;> simp [Insurance.qualifies, hs, h, ha, hp]

/-- Art. 1(a)(ii): compulsory insurance under a scheme for all residents qualifies only through
    the administration or financing of the scheme or through Annex I. -/
theorem residents_scheme_needs_link (i : Insurance) (hs : i.scheme = .residents)
    (hm : i.mode = .compulsory) (hi : i.identifiedByScheme = false) (ha : i.annexI = false) :
    i.qualifies = false := by
  simp [Insurance.qualifies, hs, hm, hi, ha]

/-! ## Frontier workers, seasonal workers, students (Art. 1(b), (c) and (ca)) -/

/-- The facts that Art. 1(b) uses: those of Art. 1(f) of 883/2004, with a posting. -/
structure FrontierFacts where
  worker : CoordinationDefinitions.CrossBorderWorker
  /-- The current month of a posting elsewhere by the undertaking, or of a provision of
      services elsewhere, the first month being 1; `none` without posting. -/
  postingMonth : Option Nat := none
  deriving DecidableEq, Repr

/-- Art. 1(b): a frontier worker pursues the occupation in one Member State and resides in
    another, to which he returns as a rule daily or at least once a week; a frontier worker
    posted or providing services elsewhere keeps the status "for a period not exceeding four
    months", even if prevented from returning (assumption: the first four months of the
    posting, counted in whole months). -/
def FrontierFacts.frontier (f : FrontierFacts) : Bool :=
  f.worker.activityState != f.worker.residence &&
    (decide (1 ≤ f.worker.returnsPerWeek) ||
      match f.postingMonth with
      | some m => decide (m ≤ 4)
      | none => false)

/-- Art. 1(b) of 1408/71 and Art. 1(f) of 883/2004 agree without a posting. -/
theorem frontier_agrees_unposted (w : CoordinationDefinitions.CrossBorderWorker) :
    FrontierFacts.frontier ⟨w, none⟩ = w.frontier := by
  simp [FrontierFacts.frontier, CoordinationDefinitions.CrossBorderWorker.frontier]

/-- Art. 1(b): in the first four months of a posting a frontier worker who cannot return home
    keeps the status under 1408/71, not under Art. 1(f) of 883/2004, which has no such
    clause. -/
theorem posted_frontier_differs (w : CoordinationDefinitions.CrossBorderWorker) (m : Nat)
    (hs : w.activityState ≠ w.residence) (hr : w.returnsPerWeek = 0) (hm : m ≤ 4) :
    FrontierFacts.frontier ⟨w, some m⟩ = true ∧ w.frontier = false := by
  simp [FrontierFacts.frontier, CoordinationDefinitions.CrossBorderWorker.frontier, hs, hr, hm]

/-- Art. 1(b): from the fifth month of posting the status rests on the weekly return again. -/
theorem posting_limit (w : CoordinationDefinitions.CrossBorderWorker) (m : Nat) (hm : 4 < m) :
    FrontierFacts.frontier ⟨w, some m⟩ = w.frontier := by
  have : ¬ m ≤ 4 := by omega
  simp [FrontierFacts.frontier, CoordinationDefinitions.CrossBorderWorker.frontier, this]

/-- The facts that Art. 1(c) uses. -/
structure SeasonalFacts where
  /-- An employed person under Art. 1(a). -/
  employed : Bool
  residence : MemberState
  /-- The Member State where the work is done. -/
  workState : MemberState
  /-- Work which, being dependent on the succession of the seasons, automatically recurs each
      year. -/
  seasonalWork : Bool
  /-- For an undertaking or an employer of the State of work. -/
  employerOfWorkState : Bool
  /-- The duration of the work, in whole months. -/
  months : Nat
  /-- The person stays in the State of work for the duration of the work. -/
  staysThere : Bool
  deriving DecidableEq, Repr

/-- Art. 1(c): a seasonal worker; the period "may on no account exceed eight months". Regulation
    883/2004 has no such definition. -/
def SeasonalFacts.seasonal (s : SeasonalFacts) : Bool :=
  s.employed && s.residence != s.workState && s.seasonalWork && s.employerOfWorkState &&
    decide (s.months ≤ 8) && s.staysThere

/-- Art. 1(c): work for more than eight months is never seasonal work. -/
theorem not_seasonal_over_eight (s : SeasonalFacts) (h : 8 < s.months) : s.seasonal = false := by
  have : ¬ s.months ≤ 8 := by omega
  simp [SeasonalFacts.seasonal, this]

/-- The facts that Art. 1(ca) uses. -/
structure StudentFacts where
  /-- An employed or self-employed person under Art. 1(a). -/
  employedOrSelfEmployed : Bool
  /-- A member of the family or a survivor of such a person within the Regulation. -/
  familyOrSurvivor : Bool
  /-- Studies or vocational training leading to a qualification officially recognised by the
      authorities of a Member State. -/
  recognisedStudies : Bool
  /-- Insured under a general social security scheme or a special scheme for students. -/
  insured : Bool
  deriving DecidableEq, Repr

/-- Art. 1(ca): a student, in his or her own right. -/
def StudentFacts.student (s : StudentFacts) : Bool :=
  !s.employedOrSelfEmployed && !s.familyOrSurvivor && s.recognisedStudies && s.insured

/-- Art. 1(ca): an employed or self-employed person who studies is covered as such, not as a
    student. -/
theorem worker_not_student (s : StudentFacts) (h : s.employedOrSelfEmployed = true) :
    s.student = false := by
  simp [StudentFacts.student, h]

/-! ## Members of the family and survivors (Art. 1(f) and (g)) -/

/-- Art. 1(f)(i): the Member State whose legislation defines the members of the family: the
    legislation under which the benefits are provided, or, for Arts. 22(1)(a) and 31, that of
    the Member State of residence of the person concerned. -/
def familyLawState (providing residence : MemberState) (art22or31 : Bool) : MemberState :=
  if art22or31 then residence else providing

/-- Art. 1(f)(i) of 1408/71 and Art. 1(i)(1)(i) of 883/2004: for a cash benefit both designate
    the legislation under which it is provided. -/
theorem familyLaw_cash_agrees (v : Version) (p r : MemberState) :
    familyLawState p r false = CoordinationDefinitions.familyLawState v ⟨p, r, none⟩ := by
  simp [familyLawState, CoordinationDefinitions.familyLawState]

/-- Art. 1(f): the person is a member of the family. Point (i): designated by the legislation,
    or, where it does not distinguish the members of the family, under Annex I (`annexI`, an
    input); a condition of living under the same roof is met by main dependency. Point (ii):
    for benefits for disabled persons granted to all nationals (`disabledBenefit`), at least the
    spouse and the children who are minors or dependent. The facts are those of
    `CoordinationDefinitions.FamilyCandidate`. -/
def member (c : CoordinationDefinitions.FamilyCandidate)
    (annexI : CoordinationDefinitions.Relation → Bool) (disabledBenefit : Bool) : Bool :=
  ((if c.lawDistinguishes then c.designated else annexI c.relation) && c.householdCondition) ||
    (disabledBenefit && CoordinationDefinitions.defaultMember c.relation)

/-- Art. 1(f)(i) of 1408/71 and Art. 1(i) of 883/2004: where Annex I gives the default of
    883/2004 (spouse, minor children, dependent children of age), the two definitions agree. -/
theorem annexI_default_agrees (c : CoordinationDefinitions.FamilyCandidate) :
    member c CoordinationDefinitions.defaultMember false = c.member := by
  simp [member, CoordinationDefinitions.FamilyCandidate.member]

/-- Art. 1(f)(i): where Annex I names only the spouse and minor children, a dependent child of
    age is not a member of the family under 1408/71, but is under Art. 1(i)(2) of 883/2004. -/
theorem annexI_matters :
    let c : CoordinationDefinitions.FamilyCandidate :=
      { relation := .dependentAdultChild, lawDistinguishes := false }
    member c (fun r => r == .spouse || r == .minorChild) false = false ∧ c.member = true := by
  decide

/-- Art. 1(f)(ii): for a benefit for disabled persons granted to all nationals, the spouse is a
    member of the family even where the legislation does not designate him or her. -/
theorem disabled_spouse (c : CoordinationDefinitions.FamilyCandidate)
    (annexI : CoordinationDefinitions.Relation → Bool) (h : c.relation = .spouse) :
    member c annexI true = true := by
  simp [member, CoordinationDefinitions.defaultMember, h]

/-- The facts that Art. 1(g) uses. -/
structure SurvivorFacts where
  /-- Defined or recognised as a survivor by the legislation under which benefits are granted,
      apart from a condition of living under the same roof. -/
  designated : Bool
  sameRoofRequired : Bool := false
  livedUnderSameRoof : Bool := false
  mainlyDependent : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(g): a survivor; a condition of living under the same roof as the deceased is met if
    the person was mainly dependent on the deceased. -/
def SurvivorFacts.survivor (s : SurvivorFacts) : Bool :=
  s.designated && (!s.sameRoofRequired || s.livedUnderSameRoof || s.mainlyDependent)

/-- Art. 1(g): a person mainly dependent on the deceased who lived elsewhere is a survivor. -/
theorem dependent_survivor (s : SurvivorFacts) (hd : s.designated = true)
    (hm : s.mainlyDependent = true) : s.survivor = true := by
  simp [SurvivorFacts.survivor, hd, hm]

/-! ## Legislation, conventions, periods and family benefits (Art. 1(j), (k), (r) to (u)) -/

/-- A provision relating to the branches and schemes of Art. 4(1) and (2), for Art. 1(j). -/
inductive Provision where
  /-- Statutes, regulations and other provisions and implementing measures. -/
  | statutory
  /-- A provision of an industrial agreement: (i) `implementsCompulsory`, it serves to put into
      effect compulsory insurance imposed by the laws; (ii) `sameInstitution`, it sets up a
      scheme administered by the same institution as the statutory schemes; `madeCompulsory`,
      the authorities rendered it compulsory or extended its scope. -/
  | industrial (implementsCompulsory sameInstitution madeCompulsory : Bool)
  /-- A special scheme for self-employed persons created on the initiative of those concerned
      or applying to part of the territory, listed in Annex II. -/
  | annexIISelfEmployed
  deriving DecidableEq, Repr

/-- Art. 1(j): the provision is "legislation". Industrial agreements are excluded, whether or
    not made compulsory, unless the Member State declared the schemes of kind (i) or (ii); the
    third subparagraph keeps within the Regulation the schemes to which Regulation No 3 applied
    (`regulation3`, an input); Annex II schemes are excluded. -/
def isLegislation (declared : Bool) (regulation3 : Bool := false) : Provision → Bool
  | .statutory => true
  | .industrial i s _ => regulation3 || ((i || s) && declared)
  | .annexIISelfEmployed => false

/-- Art. 1(j): an industrial agreement made compulsory by the authorities, of neither kind (i)
    nor (ii), is not legislation even with a declaration; under Art. 1(l) of 883/2004 a
    contractual provision made obligatory by the authorities is, once declared. -/
theorem madeCompulsory_differs :
    isLegislation true false (.industrial false false true) = false ∧
      CoordinationDefinitions.isLegislation .declarationForBoth true
        (.contractual false true) = true := by decide

/-- Art. 1(j)(ii): an agreement administered by the same institution as the statutory schemes
    can be declared; Art. 1(l) of 883/2004 has no such kind. -/
theorem sameInstitution_differs :
    isLegislation true false (.industrial false true false) = true ∧
      CoordinationDefinitions.isLegislation .declarationForBoth true
        (.contractual false false) = false := by decide

/-- Art. 1(j): without a declaration, an industrial agreement is not legislation, unless
    Regulation No 3 applied to the scheme. -/
theorem undeclared_excluded (i s m : Bool) :
    isLegislation false false (.industrial i s m) = false := by
  simp [isLegislation]

/-- Art. 1(k): a social security instrument and the States it binds. -/
structure Convention where
  memberStates : Nat
  otherStates : Nat
  multilateral : Bool
  deriving DecidableEq, Repr

/-- Art. 1(k): a social security convention: an instrument binding two or more Member States
    exclusively, or a multilateral instrument binding at least two Member States and one or more
    other States. -/
def Convention.isSocialSecurityConvention (c : Convention) : Bool :=
  decide (2 ≤ c.memberStates) && (c.otherStates == 0 || c.multilateral)

/-- Art. 1(k): a bilateral instrument between a Member State and a third State is not a
    social security convention within the Regulation. -/
theorem bilateral_third_state (c : Convention) (h : c.memberStates = 1) :
    c.isSocialSecurityConvention = false := by
  simp [Convention.isSocialSecurityConvention, h]

/-- Art. 1(r) and (s): a period counts as a period of insurance (or of employment) if the
    legislation under which it was completed defines or recognises it as such or treats it as
    equivalent (`recognised`, an input), and in any event if completed under a special scheme for
    civil servants (point (ja), worded as Art. 1(e) of 883/2004:
    `CoordinationDefinitions.Scheme.specialForCivilServants`). -/
def insurancePeriod (recognised : Bool) (s : CoordinationDefinitions.Scheme) : Bool :=
  recognised || s.specialForCivilServants

/-- Art. 1(r): a period under a special scheme for civil servants counts, whatever the national
    classification. -/
theorem civil_servant_period (s : CoordinationDefinitions.Scheme)
    (h : s.specialForCivilServants = true) (r : Bool) : insurancePeriod r s = true := by
  simp [insurancePeriod, h]

/-- The facts that Art. 1(u)(i) uses. -/
structure FamilyBenefitFacts where
  /-- In kind or in cash, the benefit is intended to meet family expenses under the legislation
      of Art. 4(1)(h). -/
  meetsFamilyExpenses : Bool
  /-- A special childbirth or adoption allowance referred to in Annex II (an input). -/
  childbirthAnnexII : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(u)(i): a family benefit. -/
def FamilyBenefitFacts.familyBenefit (f : FamilyBenefitFacts) : Bool :=
  f.meetsFamilyExpenses && !f.childbirthAnnexII

/-- Art. 1(u)(i) against Art. 1(z) of 883/2004: an advance of maintenance payments is not
    excluded from family benefits by 1408/71; under 883/2004 it is excluded once listed in
    Annex I (the `annexI` flag of `CoordinationDefinitions.FamilyBenefitCandidate`). -/
theorem maintenanceAdvance_differs :
    FamilyBenefitFacts.familyBenefit ⟨true, false⟩ = true ∧
      CoordinationDefinitions.FamilyBenefitCandidate.familyBenefit ⟨true, true⟩ = false :=
  ⟨rfl, rfl⟩

/-- The facts that Art. 1(u)(ii) uses. -/
structure AllowanceFacts where
  periodical : Bool
  inCash : Bool
  /-- Granted exclusively by reference to the number and, where appropriate, the age of the
      members of the family. -/
  byNumberAndAgeOnly : Bool
  deriving DecidableEq, Repr

/-- Art. 1(u)(ii): a family allowance. -/
def AllowanceFacts.familyAllowance (a : AllowanceFacts) : Bool :=
  a.periodical && a.inCash && a.byNumberAndAgeOnly

/-- Art. 1(u)(ii): a benefit that also depends on income is not a family allowance. -/
theorem means_tested_not_allowance (p c : Bool) :
    AllowanceFacts.familyAllowance ⟨p, c, false⟩ = false := by
  simp [AllowanceFacts.familyAllowance]

/-! ## Persons covered (Art. 2) -/

/-- The category of Art. 2(1): an employed or self-employed person (Art. 1(a) in its wording on
    the date, `SelfEmployedExtension.Occupation`) or a student (Art. 1(ca)). -/
structure Category where
  occupation : SelfEmployedExtension.Occupation
  student : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(1): the Regulation applies on date `d` to the person in his or her own right: an
    employed or self-employed person (`SelfEmployedExtension.coveredInOwnRight`) or a student,
    who is or has been subject to the legislation of a Member State and who is a national of a
    Member State, or a stateless person or refugee residing in a Member State. -/
def coveredInOwnRight (r : ResidenceReading) (d : Date) (p : Person) (c : Category) : Bool :=
  SelfEmployedExtension.coveredInOwnRight r d p c.occupation ||
    (CoordinationPrinciples.coveredInOwnRight r p && c.student)

/-- Art. 2(1): the Regulation applies to the members of the family of a covered person. -/
def coveredAsFamilyMember (r : ResidenceReading) (d : Date) (insured : Person) (c : Category) :
    Bool :=
  coveredInOwnRight r d insured c

/-- Art. 2(1) and (2): the Regulation applies to the survivor of a deceased employed or
    self-employed person or student: as survivor of a covered person, or, whatever the
    nationality of the deceased, where the survivor is a national of a Member State or a
    stateless person or refugee residing in a Member State. -/
def coveredAsSurvivor (r : ResidenceReading) (d : Date) (deceased : Person) (c : Category)
    (survivor : Person) : Bool :=
  SelfEmployedExtension.coveredAsSurvivor r d deceased c.occupation survivor ||
    (CoordinationPrinciples.coveredAsSurvivor r deceased survivor && c.student)

/-- Art. 2(1) of 1408/71 and Art. 2(1) of 883/2004: whoever is covered by 1408/71 in his or her
    own right is covered by 883/2004. -/
theorem covered_implies_883 (r : ResidenceReading) (d : Date) (p : Person) (c : Category)
    (h : coveredInOwnRight r d p c = true) :
    CoordinationPrinciples.coveredInOwnRight r p = true := by
  cases hp : CoordinationPrinciples.coveredInOwnRight r p <;>
    simp_all [coveredInOwnRight, SelfEmployedExtension.coveredInOwnRight]

/-- Art. 2(1): the status condition is the same in both Regulations: a covered person is a
    national of a Member State, or a stateless person or refugee residing in a Member State. -/
theorem status_as_883 (r : ResidenceReading) (d : Date) (p : Person) (c : Category)
    (h : coveredInOwnRight r d p c = true) : CoordinationPrinciples.eligibleStatus r p = true := by
  have := covered_implies_883 r d p c h
  cases he : CoordinationPrinciples.eligibleStatus r p <;>
    simp_all [CoordinationPrinciples.coveredInOwnRight]

/-- Art. 2(1): what 883/2004 dropped is the activity condition. A national subject to the
    legislation of a Member State who is neither an employed or self-employed person nor a
    student is covered by 883/2004 but not by 1408/71, nor are the members of the family through
    him or her. -/
theorem inactive_only_883 (r : ResidenceReading) (d : Date) (p : Person) (c : Category)
    (ho : c.occupation.qualifies d = false) (hs : c.student = false)
    (hp : CoordinationPrinciples.coveredInOwnRight r p = true) :
    coveredInOwnRight r d p c = false ∧ coveredAsFamilyMember r d p c = false ∧
      CoordinationPrinciples.coveredInOwnRight r p = true ∧
      CoordinationPrinciples.coveredAsFamilyMember r p = true := by
  simp [coveredAsFamilyMember, coveredInOwnRight, SelfEmployedExtension.coveredInOwnRight,
    CoordinationPrinciples.coveredAsFamilyMember, ho, hs, hp]

/-- Art. 2(1): a student is covered whatever the occupation, with the status and subjection
    required. -/
theorem student_covered (r : ResidenceReading) (d : Date) (p : Person) (c : Category)
    (hs : c.student = true) (hp : CoordinationPrinciples.coveredInOwnRight r p = true) :
    coveredInOwnRight r d p c = true := by
  simp [coveredInOwnRight, hs, hp]

/-- Art. 2(1): a national of a third country is not covered by 1408/71 itself (859/2003 extends
    it, see `ThirdCountryNationalsSS`), as under 883/2004. -/
theorem third_country_national (r : ResidenceReading) (d : Date) (p : Person) (c : Category)
    (h : p.status = .thirdCountryNational) : coveredInOwnRight r d p c = false := by
  cases hc : coveredInOwnRight r d p c
  · rfl
  · have := status_as_883 r d p c hc
    simp [CoordinationPrinciples.eligibleStatus, h] at this

/-- Art. 2(2): the survivor of a third-country national who was an employed person subject to
    the legislation of a Member State is covered if the survivor is a national of a Member
    State residing in a Member State. -/
theorem survivor_of_third_country_national (r : ResidenceReading) (d : Date)
    (deceased survivor : Person) (c : Category) (s : MemberState)
    (hq : c.occupation.qualifies d = true) (hd : deceased.subjectToLegislation = true)
    (hs : survivor.status = .national s) (hr : survivor.residence.inMemberState = true) :
    coveredAsSurvivor r d deceased c survivor = true := by
  have := CoordinationPrinciples.survivor_of_third_country_national r deceased survivor s hd hs hr
  simp [coveredAsSurvivor, SelfEmployedExtension.coveredAsSurvivor, this, hq]

/-! ## Equality of treatment (Art. 3) -/

/-- What a provision of national law governs, for Art. 3(1) and (2). -/
inductive Matter where
  /-- Benefits and obligations under the legislation (para. 1). -/
  | benefitOrObligation
  /-- The right to elect members of the organs of social security institutions or to
      participate in their nomination (para. 2). -/
  | electionToOrgans
  /-- Eligibility to those organs and the methods of nomination, which para. 2 does not
      affect. -/
  | eligibilityToOrgans
  deriving DecidableEq, Repr

/-- Art. 3(1) and (2): the provision infringes equality of treatment as regards a person of the
    given status, covered or not by the Regulation (`covered`, under Art. 2); the test is that
    of Art. 4 of 883/2004 (`CoordinationPrinciples.art4Breach`). -/
def art3Breach (covered : Bool) (m : Matter) (p : CoordinationPrinciples.Provision)
    (st : CoordinationPrinciples.Status) : Bool :=
  m != .eligibilityToOrgans && CoordinationPrinciples.art4Breach covered p st

/-- Art. 3(2): a rule reserving eligibility to the organs of institutions to the State's own
    nationals is not a breach of Art. 3; the right to elect is protected. -/
theorem eligibility_reserved (m : MemberState) (st : CoordinationPrinciples.Status)
    (h : st ≠ .national m) :
    art3Breach true .eligibilityToOrgans (CoordinationPrinciples.ownNationalsOnly m) st = false ∧
      art3Breach true .electionToOrgans (CoordinationPrinciples.ownNationalsOnly m) st = true := by
  simp [art3Breach, CoordinationPrinciples.ownNationalsOnly_breach m st h]

/-- Art. 3(1) against Art. 4 of 883/2004: a national of another Member State who was never an
    employed or self-employed person nor a student cannot rely on Art. 3 of 1408/71 against a
    benefit reserved to the State's nationals, but can rely on Art. 4 of 883/2004. -/
theorem inactive_equal_treatment (r : ResidenceReading) (d : Date) (p : Person) (c : Category)
    (m : MemberState) (ho : c.occupation.qualifies d = false) (hs : c.student = false)
    (hp : CoordinationPrinciples.coveredInOwnRight r p = true) (hn : p.status ≠ .national m) :
    art3Breach (coveredInOwnRight r d p c) .benefitOrObligation
        (CoordinationPrinciples.ownNationalsOnly m) p.status = false ∧
      CoordinationPrinciples.art4Breach (CoordinationPrinciples.coveredInOwnRight r p)
        (CoordinationPrinciples.ownNationalsOnly m) p.status = true := by
  have h1 := (inactive_only_883 r d p c ho hs hp).1
  rw [h1, hp]
  exact ⟨by simp [art3Breach, CoordinationPrinciples.art4Breach],
    CoordinationPrinciples.ownNationalsOnly_breach m p.status hn⟩

/-- Art. 3(3) with Art. 7(2)(c): whether a provision of a convention kept in Annex III, part A,
    applies to a person. Art. 6 replaces conventions only for the persons covered; for them the
    provision applies to all, save where Annex III, part B, restricts it to the persons within
    the convention itself (`withinConvention`). -/
def art3_3Applies (covered listedPartA listedPartB withinConvention : Bool) : Bool :=
  (!covered && withinConvention) || (covered && listedPartA && (!listedPartB || withinConvention))

/-- Arts. 3(3) and 7(2)(c) of 1408/71 and Art. 8(1) of 883/2004 give the same result for a
    covered person, with Annex III, part A, for the listing in Annex II and part B for the
    restriction. -/
theorem art3_3_as_883 (a b w : Bool) :
    art3_3Applies true a b w = CoordinationPrinciples.conventionApplies
      { listedInAnnexII := a, restrictedPersons := b } w := by
  cases a <;> cases b <;> cases w <;> rfl

/-! ## Annex III (Arts. 3(3) and 7(2)(c)) -/

/-- Annex III, part A: the pairs of Member States with provisions of conventions remaining
    applicable notwithstanding Art. 6 (Art. 7(2)(c)). Read from the consolidated text, whose
    entry numbers are garbled (two entries numbered 30, Czech Republic-Spain numbered 4); the
    entries Germany-United Kingdom, Ireland-United Kingdom and Portugal-United Kingdom are
    left out. -/
def annexIIIA : List (MemberState × MemberState) :=
  [(.BE, .DE), (.BG, .DE), (.BG, .AT), (.BG, .SI), (.CZ, .DE), (.CZ, .CY), (.CZ, .ES),
    (.CZ, .AT), (.CZ, .SK), (.DK, .FI), (.DK, .SE), (.DE, .EL), (.DE, .ES), (.DE, .FR),
    (.DE, .LU), (.DE, .HU), (.DE, .NL), (.DE, .AT), (.DE, .PL), (.DE, .RO), (.DE, .SI),
    (.DE, .SK), (.ES, .PT), (.IT, .SI), (.LU, .SK), (.HU, .AT), (.HU, .SI), (.NL, .PT),
    (.AT, .PL), (.AT, .SI), (.AT, .SK), (.FI, .SE)]

/-- Annex III, part B: the pairs with provisions that do not apply to all persons to whom the
    Regulation applies (Art. 3(3)). -/
def annexIIIB : List (MemberState × MemberState) :=
  [(.BG, .AT), (.CZ, .CY), (.CZ, .AT), (.DE, .HU), (.DE, .SI), (.IT, .SI), (.HU, .AT),
    (.HU, .SI), (.AT, .PL), (.AT, .SI), (.AT, .SK)]

/-- The pair has an entry in the list, in either order. -/
def pairListed (l : List (MemberState × MemberState)) (a b : MemberState) : Bool :=
  l.contains (a, b) || l.contains (b, a)

/-- Art. 3(3): part B restricts provisions kept under Art. 7(2)(c), so every pair of part B is a
    pair of part A. -/
theorem partB_within_partA : annexIIIB.all (fun p => pairListed annexIIIA p.1 p.2) = true := by
  decide

/-- Art. 7(2)(c): a provision of a convention between two Member States is kept only if Annex
    III, part A, lists it (`listedForPair`: the provision is the one listed, an input). -/
def art7_2cKeeps (a b : MemberState) (listedForPair : Bool) : Bool :=
  pairListed annexIIIA a b && listedForPair

/-- Art. 7(2)(c): no provision of a convention between France and Belgium, or between France
    and Italy, is kept: part A has no entry for these pairs. -/
theorem no_entry_not_kept (l : Bool) :
    art7_2cKeeps .FR .BE l = false ∧ art7_2cKeeps .FR .IT l = false := by
  cases l <;> decide

/-- Annex III, part A, Germany-Austria: the unemployment provisions continue to apply to persons
    who exercised an activity as a frontier worker on or before 1 January 2005 and became
    unemployed before 1 January 2011. -/
def germanyAustriaKept (frontierActivity unemployment : Date) : Bool :=
  decide (frontierActivity ≤ ⟨2005, 1, 1⟩) && decide (unemployment < ⟨2011, 1, 1⟩)

/-! ## Matters covered (Art. 4) -/

/-- A benefit under the legislation of a Member State, for Art. 4. The branch, the cash nature,
    social assistance and the two conditions on purpose and financing are those of
    `CoordinationPrinciples.NationalBenefit` (its Annex X, Annex XI and `stateLiability` flags
    are those of 883/2004 and are not read by 1408/71). -/
structure Benefit where
  base : NationalBenefit
  /-- Art. 4(2a)(c): listed in Annex IIa (an input). -/
  listedInAnnexIIa : Bool := false
  /-- Art. 4(2b): a special non-contributory benefit referred to in Annex II, Section III, valid
      only in part of the territory. -/
  partOfTerritory : Bool := false
  /-- Art. 4(4): a benefit scheme for victims of war or its consequences. -/
  warVictims : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4(2a): a special non-contributory cash benefit: (a) supplementary, substitute or
    ancillary cover with a minimum subsistence income, or solely specific protection for the
    disabled; (b) financed exclusively from compulsory general taxation, with no contribution
    in respect of the beneficiary; (c) listed in Annex IIa. -/
def Benefit.isSNCB (b : Benefit) : Bool :=
  b.base.sncbPurpose && b.base.sncbFinancing && b.listedInAnnexIIa

/-- Art. 4(1): the branch is one of points (a) to (h). Pre-retirement is not; a long-term care
    benefit counts only as classified as a sickness benefit (assumption). -/
def branchListed (b : Benefit) : Bool :=
  match b.base.branch with
  | none => false
  | some .longTermCare => b.base.ltcAsSickness
  | some .preRetirement => false
  | some _ => true

/-- Art. 4: the Regulation applies to the benefit: special non-contributory cash benefits
    (para. 2a); otherwise a benefit of a listed branch (para. 1), whatever the scheme (para. 2),
    unless it is social or medical assistance or a scheme for victims of war (para. 4); never a
    benefit of para. 2b. -/
def materiallyCovered (b : Benefit) : Bool :=
  !b.partOfTerritory && (b.isSNCB || (!b.base.assistance && !b.warVictims && branchListed b))

/-- Art. 4(2a) of 1408/71 and Art. 70(2) of 883/2004: the same three conditions, with Annex IIa
    in place of Annex X. -/
theorem sncb_iff_883 (b : Benefit) :
    b.isSNCB = ({ b.base with listedInAnnexX := b.listedInAnnexIIa } : NationalBenefit).isSNCB :=
  rfl

/-- Art. 4(2) of 1408/71: whether the scheme is contributory, special or an employer's scheme
    makes no difference. -/
theorem scheme_type_irrelevant (b : Benefit) (c s e : Bool) :
    materiallyCovered ⟨{ b.base with contributory := c, specialScheme := s, employerScheme := e },
      b.listedInAnnexIIa, b.partOfTerritory, b.warVictims⟩ = materiallyCovered b := rfl

/-- Art. 4(4) against Art. 3(5)(b) of 883/2004: a scheme compensating victims of crime is not
    excluded by 1408/71, which excludes only victims of war, and is excluded by 883/2004. Whether
    such a scheme falls within a branch of Art. 4(1) is an input: here an invalidity pension
    (hypothetical). -/
theorem crime_victims_differ (d : Date) (b : Benefit) (hl : b.base.stateLiability = true)
    (hw : b.warVictims = false) (ha : b.base.assistance = false) (ht : b.partOfTerritory = false)
    (hbr : b.base.branch = some .invalidity) (hs : b.base.isSNCB = false) :
    materiallyCovered b = true ∧ CoordinationPrinciples.materiallyCovered d b.base = false := by
  simp [materiallyCovered, branchListed, CoordinationPrinciples.materiallyCovered, hl, hw, ha,
    ht, hbr, hs]

/-- Art. 4(1): a benefit classified as a pre-retirement benefit is not covered by 1408/71 as
    such, while Art. 3(1)(i) of 883/2004 covers it. -/
theorem preRetirement_differs (d : Date) (b : Benefit) (hbr : b.base.branch = some .preRetirement)
    (hs : b.isSNCB = false) (ha : b.base.assistance = false) (hl : b.base.stateLiability = false)
    (hx : b.base.excludedByAnnexXI = false) :
    materiallyCovered b = false ∧ CoordinationPrinciples.materiallyCovered d b.base = true := by
  constructor
  · simp [materiallyCovered, branchListed, hbr, hs]
  · cases hv : versionOn d <;>
      simp [CoordinationPrinciples.materiallyCovered, CoordinationPrinciples.branchListed,
        CoordinationPrinciples.listedBranch, hbr, ha, hl, hx, hv]

/-- Art. 4(2b): a special non-contributory benefit valid only in part of a territory is outside
    the Regulation, even if it meets the conditions of para. 2a. -/
theorem part_of_territory_excluded (b : Benefit) (h : b.partOfTerritory = true) :
    materiallyCovered b = false := by
  simp [materiallyCovered, h]

/-- Art. 4(4): social and medical assistance is excluded, unless it is a special
    non-contributory cash benefit. -/
theorem assistance_excluded (b : Benefit) (h : b.base.assistance = true) (hs : b.isSNCB = false) :
    materiallyCovered b = false := by
  simp [materiallyCovered, h, hs]

/-- Art. 4(1)(b) to (d): invalidity, old-age and survivors' benefits are covered, absent the
    exclusions. -/
theorem pensions_covered (b : Benefit) (br : SecurityBranch) (hp : br.isPension = true)
    (hb : b.base.branch = some br) (ha : b.base.assistance = false) (hw : b.warVictims = false)
    (ht : b.partOfTerritory = false) : materiallyCovered b = true := by
  cases br <;> simp [SecurityBranch.isPension] at hp <;>
    simp [materiallyCovered, branchListed, hb, ha, hw, ht]

/-! ## Declarations (Art. 5) -/

/-- What the Member States specify in their declarations under Art. 5. -/
inductive Declaration where
  /-- The legislation and schemes of Art. 4(1) and (2). -/
  | legislationAndSchemes
  /-- The special non-contributory benefits of Art. 4(2a). -/
  | specialNonContributory
  /-- The minimum benefits of Art. 50. -/
  | minimumBenefits
  /-- The benefits of Arts. 77 and 78 (dependent children of pensioners, orphans). -/
  | pensionersChildrenAndOrphans
  deriving DecidableEq, Repr

/-- Art. 5, against Art. 9(1) of 883/2004: the subject of the notification under 883/2004 in
    which the declared item falls, if any (special non-contributory benefits are among the
    schemes of Art. 3 of 883/2004). -/
def Declaration.successor : Declaration → Option CoordinationPrinciples.Declaration
  | .legislationAndSchemes | .specialNonContributory => some .legislationAndSchemes
  | .minimumBenefits => some .minimumBenefits
  | .pensionersChildrenAndOrphans => none

/-- A declaration under Art. 5: the subjects specified and whether it was notified and published
    under Art. 97 (an input). -/
structure Notification where
  subjects : List Declaration
  published : Bool
  deriving DecidableEq, Repr

/-- Art. 5: the declarations are notified and published under Art. 97. -/
def Notification.inOrder (n : Notification) : Bool := n.published

/-! ## Conventions replaced, not affected and concluded (Arts. 6 to 8) -/

/-- Art. 6: the Regulation replaces the provision of a convention, as regards a person and a
    matter it covers (`covered`): a social security convention (Art. 1(k)) binding (a) Member
    States exclusively, or (b) Member States and other States where the settlement of the case
    involves no institution of one of the latter (`thirdStateInstitution`); subject to Arts. 7
    and 8 and 46(4) (`kept`, an input, see `art7_2cKeeps` and
    `OldPensionCoordination.totalWithConvention`). -/
def art6Replaces (c : Convention) (covered thirdStateInstitution kept : Bool) : Bool :=
  covered && c.isSocialSecurityConvention && (c.otherStates == 0 || !thirdStateInstitution) &&
    !kept

/-- Art. 6(b): a multilateral convention with third States is not replaced where the case
    involves an institution of a third State. -/
theorem third_state_institution (c : Convention) (cv k : Bool) (h : c.otherStates ≠ 0) :
    art6Replaces c cv true k = false := by
  have : (c.otherStates == 0) = false := by simp [h]
  simp [art6Replaces, this]

/-- The judgments in Rönfeldt and Thévenon: the person had completed periods of insurance in
    both signatory States before the date on which 1408/71 replaced the convention between them
    (`replacement`, an input: 1 April 1973 for Germany and Denmark, Rönfeldt, para. 14). -/
def movedBefore (replacement : Date) (firstPeriodA firstPeriodB : Option Date) : Bool :=
  match firstPeriodA, firstPeriodB with
  | some a, some b => decide (a < replacement) && decide (b < replacement)
  | _, _ => false

/-- C-227/89 Rönfeldt: Arts. 48(2) and 51 of the EEC Treaty preclude the loss of the advantages
    of a replaced convention: a person who moved before the replacement gets the more favourable
    of the Regulation amount and the convention amount; C-475/93 Thévenon: otherwise the
    Regulation amount. The protection rests on the Treaty, not on Art. 6. -/
def ronfeldtAmount (moved : Bool) (regulationAmount conventionAmount : Nat) : Nat :=
  if moved then max regulationAmount conventionAmount else regulationAmount

/-- Rönfeldt: the person keeps the convention advantage and never gets less than under the
    Regulation. -/
theorem ronfeldt (reg conv : Nat) :
    reg ≤ ronfeldtAmount true reg conv ∧ conv ≤ ronfeldtAmount true reg conv := by
  simp [ronfeldtAmount]
  omega

/-- Thévenon: a person whose periods before the replacement were completed in one signatory
    State only gets the Regulation amount, however favourable the convention. -/
theorem thevenon (replacement a : Date) (b : Option Date) (reg conv : Nat)
    (hb : ∀ x, b = some x → replacement ≤ x) :
    ronfeldtAmount (movedBefore replacement (some a) b) reg conv = reg := by
  cases b with
  | none => simp [movedBefore, ronfeldtAmount]
  | some x =>
    have hx := hb x rfl
    have : ¬ x < replacement := by
      show ¬ x.toDays < replacement.toDays
      have : replacement.toDays ≤ x.toDays := hx
      omega
    simp [movedBefore, ronfeldtAmount, this]

/-- Art. 6 and Art. 8(1) of 883/2004 replace an unlisted convention however favourable
    (`CoordinationPrinciples.favourable_unlisted_replaced`); Rönfeldt keeps its advantage for a
    person who moved before. -/
theorem replaced_but_protected (c : CoordinationPrinciples.ConventionProvision) (p : Bool)
    (hs : c.betweenMemberStatesInScope = true) (hl : c.listedInAnnexII = false) (reg conv : Nat) :
    CoordinationPrinciples.conventionApplies c p = false ∧ conv ≤ ronfeldtAmount true reg conv :=
  ⟨CoordinationPrinciples.favourable_unlisted_replaced c p hs hl, (ronfeldt reg conv).2⟩

/-- The instruments that Art. 7 leaves in place. -/
inductive Instrument where
  /-- Art. 7(1)(a): a convention of the International Labour Conference ratified by one or more
      Member States and in force. -/
  | iloConvention
  /-- Art. 7(1)(b): the European Interim Agreements on Social Security of 11 December 1953. -/
  | europeanInterimAgreements
  /-- Art. 7(2)(a): the Agreements of 27 July 1950 and 30 November 1979 on Rhine boatmen. -/
  | rhineBoatmen
  /-- Art. 7(2)(b): the European Convention of 9 July 1956 on workers in international
      transport. -/
  | internationalTransport
  /-- Art. 7(2)(c): a provision of a convention between two Member States, listed or not for the
      pair in Annex III, part A. -/
  | convention (a b : MemberState) (listedForPair : Bool)
  deriving DecidableEq, Repr

/-- Art. 7: the instrument continues to apply notwithstanding Art. 6. -/
def art7Keeps : Instrument → Bool
  | .convention a b l => art7_2cKeeps a b l
  | _ => true

/-- Art. 8: a convention concluded between Member States. -/
structure NewConvention where
  /-- Based on the principles and in the spirit of the Regulation (para. 1). -/
  basedOnPrinciples : Bool
  /-- Notified under Art. 97(1) (para. 2). -/
  notified : Bool
  deriving DecidableEq, Repr

/-- Art. 8: the convention is permitted, as under Art. 8(2) of 883/2004
    (`CoordinationPrinciples.newConventionPermitted`), and notified. -/
def NewConvention.inOrder (c : NewConvention) : Bool :=
  CoordinationPrinciples.newConventionPermitted c.basedOnPrinciples && c.notified

/-! ## Voluntary insurance (Art. 9) -/

/-- Art. 9: the admission condition of the scheme of Member State `scheme`, for a person
    residing in `residence`. (1) A residence condition does not apply to a person residing in
    another Member State who was subject to that legislation as employed or self-employed
    (`formerlyActive`). (2) A condition of periods of insurance is met with the periods of
    insurance or residence under every legislation. A condition of previous activity is not
    touched: only an activity in that State meets it (assumption). -/
def art9Admission (condition : CoordinationPrinciples.AdmissionCondition)
    (residence scheme : MemberState) (formerlyActive : Bool) (lastActivity : Option MemberState)
    (periods : List Nat) : Bool :=
  match condition with
  | .none => true
  | .residence => residence == scheme || formerlyActive
  | .previousActivity => lastActivity == some scheme
  | .minimumPeriods m => decide (m ≤ total periods)

/-- Art. 9 of 1408/71 and Arts. 6, 14(4) and 5(b) of 883/2004 give the same result for every
    condition other than a previous activity. -/
theorem art9_as_883 (c : CoordinationPrinciples.VoluntaryClaim)
    (h : c.condition ≠ .previousActivity) :
    art9Admission c.condition c.situation.residence c.scheme c.formerlyActive c.lastActivity
      c.periods = CoordinationPrinciples.admissionMet c := by
  unfold art9Admission CoordinationPrinciples.admissionMet
  cases hc : c.condition with
  | previousActivity => exact absurd hc h
  | none => rfl
  | residence => rfl
  | minimumPeriods m => rfl

/-- Art. 9 against Arts. 14(4) and 5(b) of 883/2004: a person who once worked in the State of
    the scheme and last worked in another Member State meets a condition of previous activity
    under 883/2004, not under Art. 9 of 1408/71. -/
theorem previousActivity_differs (c : CoordinationPrinciples.VoluntaryClaim) (o : MemberState)
    (hc : c.condition = .previousActivity) (ha : c.formerlyActive = true)
    (hl : c.lastActivity = some o) (ho : o ≠ c.scheme) :
    art9Admission c.condition c.situation.residence c.scheme c.formerlyActive c.lastActivity
        c.periods = false ∧ CoordinationPrinciples.admissionMet c = true := by
  simp [art9Admission, CoordinationPrinciples.admissionMet, hc, ha, hl, ho]

/-- Art. 9(1): a person who never worked in the State of the scheme and resides in another
    Member State does not meet its residence condition. -/
theorem residence_needs_former_activity (residence scheme : MemberState)
    (l : Option MemberState) (ps : List Nat) (h : residence ≠ scheme) :
    art9Admission .residence residence scheme false l ps = false := by
  simp [art9Admission, h]

/-! ## Prolongation of the reference period (Art. 9a) -/

/-- The periods that may extend a reference period under Art. 9a. -/
inductive ExtendingKind where
  /-- Periods during which an invalidity or old-age pension was paid. -/
  | pension
  /-- Sickness benefits. -/
  | sickness
  /-- Unemployment benefits. -/
  | unemployment
  /-- Benefits for accidents at work or occupational diseases. -/
  | accidentsOrDisease
  /-- Periods devoted to child-rearing. -/
  | childRearing
  /-- Any other benefit (for example a survivors' pension or family benefits), not listed. -/
  | otherBenefit
  deriving DecidableEq, Repr

/-- A period of benefits or child-rearing and where it took place: the Member State under
    whose legislation the benefit was paid, or in whose territory the child-rearing took
    place. -/
structure ExtendingPeriod where
  kind : ExtendingKind
  place : Place
  months : Nat
  deriving DecidableEq, Repr

/-- A national rule making entitlement depend on a minimum period of insurance within a
    reference period before the contingency. -/
structure ReferenceRule where
  state : MemberState
  referenceMonths : Nat
  minimumMonths : Nat
  /-- The national legislation extends the reference period by periods during which its own
      benefits were paid. -/
  benefitsExtend : Bool
  /-- It extends it by periods of child-rearing in its territory. -/
  childRearingExtends : Bool
  deriving DecidableEq, Repr

/-- Art. 9a: the period extends the reference period. Domestic periods as national law provides
    (assumption: every domestic benefit when `benefitsExtend`); periods in another Member State
    of the listed benefits where national law extends by its own benefits, and child-rearing
    there where it extends by child-rearing in its territory (parallel reading). -/
def ReferenceRule.extendsBy (r : ReferenceRule) (p : ExtendingPeriod) : Bool :=
  match p.place with
  | .thirdCountry => false
  | .memberState s =>
    match p.kind with
    | .childRearing => r.childRearingExtends
    | .otherBenefit => s == r.state && r.benefitsExtend
    | _ => r.benefitsExtend

/-- Art. 9a: the reference period, extended. -/
def ReferenceRule.extended (r : ReferenceRule) (ps : List ExtendingPeriod) : Nat :=
  r.referenceMonths + total ((ps.filter r.extendsBy).map ExtendingPeriod.months)

/-- Art. 9a: the condition is met; `insuredWithin n` is the number of months of insurance in the
    last `n` months before the contingency (an input, with aggregation). -/
def ReferenceRule.met (r : ReferenceRule) (insuredWithin : Nat → Nat)
    (ps : List ExtendingPeriod) : Bool :=
  decide (r.minimumMonths ≤ insuredWithin (r.extended ps))

/-- Art. 9a: a listed period in another Member State extends the reference period exactly when
    the same period in the State of the rule would. -/
theorem listed_foreign_as_domestic (r : ReferenceRule) (p : ExtendingPeriod) (s : MemberState)
    (h : p.kind ≠ .otherBenefit) :
    r.extendsBy { p with place := .memberState s } =
      r.extendsBy { p with place := .memberState r.state } := by
  cases hk : p.kind <;> simp_all [ReferenceRule.extendsBy]

/-- Art. 9a: without a national rule of extension, nothing extends the reference period. -/
theorem no_national_rule (r : ReferenceRule) (ps : List ExtendingPeriod)
    (hb : r.benefitsExtend = false) (hc : r.childRearingExtends = false) :
    r.extended ps = r.referenceMonths := by
  have : ps.filter r.extendsBy = [] := by
    apply List.filter_eq_nil_iff.mpr
    intro p _
    unfold ReferenceRule.extendsBy
    cases p.place <;> cases p.kind <;> simp [hb, hc]
  simp [ReferenceRule.extended, this, total]

/-- Art. 9a: where the number of months of insurance can only grow with the window, the
    extension never takes the entitlement away. -/
theorem extension_never_harms (r : ReferenceRule) (f : Nat → Nat)
    (mono : ∀ a b, a ≤ b → f a ≤ f b) (ps : List ExtendingPeriod)
    (h : r.minimumMonths ≤ f r.referenceMonths) : r.met f ps = true := by
  have := mono r.referenceMonths (r.extended ps) (by simp [ReferenceRule.extended])
  simp [ReferenceRule.met]
  omega

/-- Art. 9a against Art. 5 of 883/2004: a survivors' pension paid under the legislation of
    another Member State does not extend the reference period under Art. 9a, which lists the
    benefits; Art. 5(a) of 883/2004 gives an equivalent benefit from another Member State the
    effects that the competent legislation attaches to its own (whether it then extends a
    reference period is not decided here). -/
theorem otherBenefit_not_extending (r : ReferenceRule) (s : MemberState) (m : Nat)
    (hs : s ≠ r.state) (rule : PensionCoordination.OverlapRule)
    (i : CoordinationPrinciples.Receipt) (hi : i.origin = .memberState s)
    (he : i.equivalent = true) :
    r.extendsBy ⟨.otherBenefit, .memberState s, m⟩ = false ∧
      CoordinationPrinciples.effectApplies r.state .other rule i = true := by
  constructor
  · simp [ReferenceRule.extendsBy, hs]
  · by_cases h : s = r.state
    · exact absurd h hs
    · simp [CoordinationPrinciples.effectApplies, hi, he, h]

/-! ## Waiving of residence clauses (Art. 10) -/

/-- A benefit claimed by a recipient residing outside the State of the institution. -/
structure ExportCase where
  benefit : Benefit
  /-- The State in which the institution responsible for payment is situated. -/
  institution : MemberState
  /-- For a benefit of the accidents at work and occupational diseases branch: a pension. -/
  pension : Bool := true
  /-- Art. 10(1), second subparagraph: a lump sum granted on the remarriage of a surviving
      spouse entitled to a survivors' pension. -/
  remarriageLumpSum : Bool := false
  deriving DecidableEq, Repr

/-- Art. 10(1): the branches listed: invalidity, old-age and survivors' cash benefits, pensions
    for accidents at work or occupational diseases, death grants. -/
def art10Branch (c : ExportCase) : Bool :=
  match c.benefit.base.branch with
  | some .invalidity | some .oldAge | some .survivors | some .deathGrant => true
  | some .accidentsAtWork => c.pension
  | _ => false

/-- Art. 10(1), with Art. 10a(1): the waiving of residence clauses applies: a cash benefit
    covered by the Regulation, of a listed kind or a lump sum on remarriage, other than a special
    non-contributory cash benefit. -/
def art10Applies (c : ExportCase) : Bool :=
  c.benefit.base.inCash && materiallyCovered c.benefit && !c.benefit.isSNCB &&
    (c.remarriageLumpSum || art10Branch c)

/-- Art. 10(1): the amount payable. `national` gives the amount that the legislation provides
    according to where the recipient and the members of the family reside. Only the residence of
    the recipient in another Member State counts as residence in the State of the
    institution. -/
def amountPayable (c : ExportCase) (national : Residences → Nat) (r : Residences) : Nat :=
  if art10Applies c then national { r with beneficiary := r.beneficiary.waived c.institution }
  else national r

/-- Art. 10(1): the recipient may move from one Member State to another without any change. -/
theorem recipient_move (c : ExportCase) (national : Residences → Nat) (r : Residences)
    (s t : MemberState) (h : art10Applies c = true) :
    amountPayable c national { r with beneficiary := .memberState s } =
      amountPayable c national { r with beneficiary := .memberState t } := by
  simp [amountPayable, h, CoordinationPrinciples.Place.waived]

/-- Art. 10(1) against Art. 7 of 883/2004: Art. 10 itself waives only the residence of the
    recipient; for pensions and accident benefits Arts. 47(3) and 58(3) deal with the members of
    the family (`amountWithFamilyRule`). -/
theorem art10_recipient_only (c : ExportCase) (national : Residences → Nat) (r : Residences)
    (h : art10Applies c = true) :
    amountPayable c national r =
      national ⟨r.beneficiary.waived c.institution, r.family⟩ := by
  simp [amountPayable, h]

/-- Art. 10a(1): Art. 10 does not apply to a special non-contributory cash benefit: the national
    residence rule applies, as under Art. 70(3) of 883/2004
    (`CoordinationPrinciples.sncb_not_exported`). -/
theorem sncb_not_exported (c : ExportCase) (national : Residences → Nat) (r : Residences)
    (h : c.benefit.isSNCB = true) : amountPayable c national r = national r := by
  simp [amountPayable, art10Applies, h]

/-- The same benefit as an export case of 883/2004, at the claim date `d`. -/
def ExportCase.as883 (c : ExportCase) (d : Date) : CoordinationPrinciples.ExportCase :=
  { benefit := c.benefit.base, institution := c.institution, claimDate := d }

/-- Art. 10 of 1408/71 and Art. 7 of 883/2004: every benefit of Art. 10 (other than a lump sum
    on remarriage) is exported under Art. 7, absent the exclusions of 883/2004. -/
theorem art10_implies_art7 (c : ExportCase) (d : Date) (h : art10Applies c = true)
    (hr : c.remarriageLumpSum = false) (hl : c.benefit.base.stateLiability = false)
    (hx : c.benefit.base.excludedByAnnexXI = false) (hs : c.benefit.base.isSNCB = false) :
    CoordinationPrinciples.art7Applies d (c.as883 d) = true := by
  have ha : c.benefit.base.assistance = false := by
    unfold art10Applies materiallyCovered Benefit.isSNCB at h
    cases hA : c.benefit.base.assistance <;> cases hP : c.benefit.base.sncbPurpose <;>
      cases hF : c.benefit.base.sncbFinancing <;> cases hL : c.benefit.listedInAnnexIIa <;>
      simp_all
  simp only [art10Applies, hr, Bool.false_or, Bool.and_eq_true] at h
  obtain ⟨⟨⟨hc, _⟩, _⟩, hb⟩ := h
  cases hbr : c.benefit.base.branch with
  | none => simp [art10Branch, hbr] at hb
  | some br =>
    cases br <;> simp [art10Branch, hbr] at hb <;>
      cases hv : versionOn d <;>
      simp_all [CoordinationPrinciples.art7Applies, ExportCase.as883, Benefit.isSNCB,
        CoordinationPrinciples.materiallyCovered,
        CoordinationPrinciples.branchListed, CoordinationPrinciples.listedBranch]

/-- Arts. 47(3) and 58(3): the members of the family residing in another Member State are taken
    into account as if they resided in the competent State, for old-age and survivors' pensions
    (Art. 47(3), Chapter 3 of Title III) and cash benefits for accidents at work and occupational
    diseases (Art. 58(3)). -/
def familyRuleApplies (c : ExportCase) : Bool :=
  match c.benefit.base.branch with
  | some .oldAge | some .survivors | some .accidentsAtWork => true
  | _ => false

/-- Art. 10(1) completed by Arts. 47(3) and 58(3) (assumption: the national amount depends on
    the residence of the members of the family only through their being taken into account). -/
def amountWithFamilyRule (c : ExportCase) (national : Residences → Nat) (r : Residences) : Nat :=
  if art10Applies c && familyRuleApplies c then national (r.waived c.institution)
  else amountPayable c national r

/-- Arts. 10(1) and 47(3) of 1408/71 and Art. 7 of 883/2004: for an old-age pension exported
    under both, the members of the family residing in another Member State change nothing under
    either Regulation. -/
theorem pension_family_as_883 (c : ExportCase) (d : Date) (national : Residences → Nat)
    (r : Residences) (h : art10Applies c = true) (hb : c.benefit.base.branch = some .oldAge)
    (h7 : CoordinationPrinciples.art7Applies d (c.as883 d) = true) :
    amountWithFamilyRule c national r =
      CoordinationPrinciples.amountPayable d (c.as883 d) national r := by
  simp only [CoordinationPrinciples.amountPayable, h7, ite_true]
  simp [amountWithFamilyRule, familyRuleApplies, h, hb, ExportCase.as883]

/-- Arts. 90 and 91 of 883/2004: the amount payable under the Regulation that governs the
    relation on date `d` (`OldPensionCoordination.governing`): Art. 10 of 1408/71 with
    Arts. 47(3) and 58(3), or Art. 7 of 883/2004, the national rule where neither governs. -/
def amountUnder (f : OldPensionCoordination.Framework) (d : Date) (c : ExportCase)
    (national : Residences → Nat) (r : Residences) : Nat :=
  match OldPensionCoordination.governing f d with
  | .reg1408 => amountWithFamilyRule c national r
  | .reg883 => CoordinationPrinciples.amountPayable d (c.as883 d) national r
  | .none => national r

/-- Art. 10(2): a condition of having ceased to be subject to compulsory insurance, for a
    reimbursement of contributions, is not met while the person is compulsorily insured under the
    legislation of another Member State. -/
def reimbursementConditionMet (ceasedHere compulsoryElsewhere : Bool) : Bool :=
  ceasedHere && !compulsoryElsewhere

/-- Art. 10(2): compulsory insurance in another Member State bars the reimbursement. -/
theorem reimbursement_barred (c : Bool) : reimbursementConditionMet c true = false := by
  simp [reimbursementConditionMet]

/-! ## Special non-contributory benefits (Art. 10a) -/

/-- Art. 10a(1): the benefit is provided by the State `s` to a person residing in `residence`:
    only by the State of residence, under its legislation, by and at the expense of the
    institution of the place of residence, in so far as the benefit is listed in Annex IIa. -/
def sncbProvidedBy (b : Benefit) (s residence : MemberState) : Bool :=
  b.isSNCB && s == residence

/-- Art. 10a(1): no other State provides it. -/
theorem sncb_only_residence (b : Benefit) (s residence : MemberState) (h : s ≠ residence) :
    sncbProvidedBy b s residence = false := by
  simp [sncbProvidedBy, h]

/-- C-215/99 Jauch, grounds, para. 21, and Art. 4(2a) as worded by Regulation 647/2005: a
    benefit financed by contributions (the Austrian care allowance, classified as a sickness
    benefit in cash) is not a special non-contributory benefit, even if listed in Annex IIa: it
    stays within the Regulation as a sickness benefit, and Art. 10a does not apply to it. -/
theorem listing_alone_not_enough (b : Benefit) (hf : b.base.sncbFinancing = false)
    (hbr : b.base.branch = some .sickness)
    (ha : b.base.assistance = false) (hw : b.warVictims = false)
    (ht : b.partOfTerritory = false) (s r : MemberState) :
    b.isSNCB = false ∧ materiallyCovered b = true ∧ sncbProvidedBy b s r = false := by
  have hs : b.isSNCB = false := by simp [Benefit.isSNCB, hf]
  refine ⟨hs, ?_, ?_⟩
  · simp [materiallyCovered, branchListed, hs, hbr, ha, hw, ht]
  · simp [sncbProvidedBy, hs]

/-- Art. 10a(2): a condition of periods of employment, self-employment or residence is met with
    the periods completed in the territory of any Member State; periods in third countries do
    not count. -/
def sncbPeriodsMet (minimum : Nat) (periods : List (Place × Nat)) : Bool :=
  decide (minimum ≤ total ((periods.filter (fun p => p.1.inMemberState)).map Prod.snd))

/-- Art. 10a(2): moving a period from one Member State to another changes nothing. -/
theorem sncb_period_place (m n : Nat) (s t : MemberState) (ps : List (Place × Nat)) :
    sncbPeriodsMet m ((.memberState s, n) :: ps) =
      sncbPeriodsMet m ((.memberState t, n) :: ps) := by
  simp [sncbPeriodsMet, CoordinationPrinciples.Place.inMemberState]

/-- Art. 10a(3): a supplement conditional on the receipt of a benefit of Art. 4(1)(a) to (h) is
    granted where a corresponding benefit is received under the legislation of any Member State
    (`receivedIn`: where the corresponding benefits are received). -/
def supplementConditionMet (receivedIn : List Place) : Bool :=
  receivedIn.any Place.inMemberState

/-- Art. 10a(3) and Art. 5(a) of 883/2004 agree: a corresponding benefit from another Member
    State has the effect of a domestic one. -/
theorem supplement_as_883 (competent s : MemberState) (rule : PensionCoordination.OverlapRule)
    (i : CoordinationPrinciples.Receipt) (hi : i.origin = .memberState s)
    (he : i.equivalent = true) :
    supplementConditionMet [i.origin] = true ∧
      CoordinationPrinciples.effectApplies competent .other rule i = true := by
  constructor
  · simp [supplementConditionMet, hi, CoordinationPrinciples.Place.inMemberState]
  · by_cases h : s = competent <;> simp [CoordinationPrinciples.effectApplies, hi, he, h]

/-- Art. 10a(4): a condition that the disability be diagnosed for the first time in the territory
    of the State is met by a first diagnosis in another Member State. -/
def diagnosisConditionMet (firstDiagnosis : Place) : Bool := firstDiagnosis.inMemberState

/-- Art. 10a(4) and Art. 5(b) of 883/2004 give the same result for the first diagnosis. -/
theorem diagnosis_as_883 (p : Place) :
    diagnosisConditionMet p = CoordinationPrinciples.factAssimilated ⟨.factOrEvent, p⟩ := by
  simp [diagnosisConditionMet, CoordinationPrinciples.factAssimilated]

/-! ## Revalorisation (Art. 11) -/

/-- Art. 11: the revalorisation rules of the legislation apply to the benefit due under it as
    determined under the Regulation (for a pension, the amount of Art. 46), directly
    (`PensionCoordination.revalued`; Art. 51(1) for pensions, `OldPensionCoordination`). -/
def revalorised (due : Nat) (a : PensionCoordination.Adjustment) : Option Nat :=
  PensionCoordination.revalued due a

/-- Art. 11 with Art. 51(1): a percentage applies directly to the pro rata amount, without
    recalculation, and never lowers it. -/
theorem revalorised_proRata (t own tot bp n : Nat)
    (h : revalorised (proRata t own tot) (.percentage bp) = some n) :
    proRata t own tot ≤ n ∧
      OldPensionCoordination.treatment1408 (.percentage bp) = .directRevaluation :=
  ⟨PensionCoordination.revalued_ge _ _ _ h, rfl⟩

/-! ## Prevention of overlapping of benefits (Art. 12) -/

/-- Art. 12(1): the Regulation neither confers nor maintains several benefits of the same kind
    for the same period of compulsory insurance (the test of Art. 10 of 883/2004,
    `CoordinationPrinciples.overlapBarred`), except for invalidity, old-age, survivors' and
    occupational disease pensions awarded by the institutions of two or more Member States under
    Arts. 41, 43(2) and (3), 46, 50 and 51 or 60(1)(b) (`underListedArticles`, an input). -/
def overlapBarred (a b : CoordinationPrinciples.Right) (underListedArticles : Bool) : Bool :=
  CoordinationPrinciples.overlapBarred a b && !(a.state != b.state && underListedArticles)

/-- Art. 12(1): the bar never reaches further than that of Art. 10 of 883/2004. -/
theorem barred_le_883 (a b : CoordinationPrinciples.Right) (u : Bool)
    (h : overlapBarred a b u = true) : CoordinationPrinciples.overlapBarred a b = true := by
  simp only [overlapBarred, Bool.and_eq_true] at h
  exact h.1

/-- Art. 12(1), second sentence: two old-age pensions awarded under Art. 46 by France and
    Germany on the same months of compulsory insurance are not barred; Art. 10 of 883/2004 as
    modelled in `CoordinationPrinciples` flags them, leaving open whether the pensions chapter
    is "otherwise specified" for them. -/
theorem pensions_exempt_1408 :
    let a : CoordinationPrinciples.Right := ⟨.FR, .oldAge, 1, 0, 12, true, true⟩
    let b : CoordinationPrinciples.Right := ⟨.DE, .oldAge, 1, 0, 12, true, true⟩
    overlapBarred a b true = false ∧ CoordinationPrinciples.overlapBarred a b = true := by
  decide

/-- Art. 12(2): a national rule of reduction, suspension or withdrawal applies to a benefit or
    income from another Member State as far as the national rule reaches it (`reachesForeign`,
    national law); the Regulation allows it to be invoked. Within the State: as national law
    provides. -/
def art12_2Applies (competent : MemberState) (reachesForeign : Bool) (origin : Place) : Bool :=
  match origin with
  | .memberState s => s == competent || reachesForeign
  | .thirdCountry => reachesForeign

/-- Art. 12(2) against Art. 5(a) of 883/2004: a national rule that does not reach foreign
    benefits is not applied to an equivalent benefit from another Member State under 1408/71,
    but applies under Art. 5(a) of 883/2004 for purposes other than the pension rules. -/
theorem art12_2_differs (competent s : MemberState) (hs : s ≠ competent)
    (rule : PensionCoordination.OverlapRule) (i : CoordinationPrinciples.Receipt)
    (hi : i.origin = .memberState s) (he : i.equivalent = true) :
    art12_2Applies competent false i.origin = false ∧
      CoordinationPrinciples.effectApplies competent .other rule i = true := by
  constructor
  · simp [art12_2Applies, hi, hs]
  · simp [CoordinationPrinciples.effectApplies, hi, he, hs]

/-- Art. 12(3): a rule reducing an invalidity or early old-age benefit for an activity may be
    invoked for an activity pursued in another Member State. -/
def activityInvocable (activity : Place) : Bool := activity.inMemberState

/-- Art. 12(3) and Art. 5(b) of 883/2004 give the same result for an activity. -/
theorem activity_as_883 (p : Place) :
    activityInvocable p = CoordinationPrinciples.factAssimilated ⟨.factOrEvent, p⟩ := by
  simp [activityInvocable, CoordinationPrinciples.factAssimilated]

/-- Art. 12(4): a Netherlands invalidity pension, where the Netherlands institution contributes
    under Art. 57(5) or Art. 60(2)(b) to the cost of an occupational disease benefit granted
    under the legislation of another Member State, is reduced by the amount payable to that
    State's institution (truncated at zero). -/
def netherlandsInvalidity (pension contribution : Nat) (contributes : Bool) : Nat :=
  if contributes then pension - contribution else pension

/-- Art. 12(4): the Netherlands institution bears, in pension and contribution together, no more
    than the pension. -/
theorem netherlands_total (p c : Nat) (h : c ≤ p) : netherlandsInvalidity p c true + c = p := by
  simp [netherlandsInvalidity]
  omega

/-! ## The remaining definitions of Art. 1

Points (h), (i), (l) to (q), (sa), (t) and (v), which complete Art. 1. -/

/-- Art. 1(h) and (i): residence is habitual residence, stay is temporary residence. -/
inductive Presence where
  | residence | stay
  deriving DecidableEq, Repr

/-- Art. 1(h), (i): the place where a person is habitually resident is their residence; any other
    place where they are is a stay. -/
def presenceAt (habitual : Bool) : Presence := if habitual then .residence else .stay

/-- Art. 1(l), (m), (n): the competent authority (the minister responsible for social security),
    the Administrative Commission of Art. 80 and an institution (the body administering all or
    part of the legislation) are named bodies. -/
inductive Body where
  | competentAuthority | administrativeCommission | institution
  deriving DecidableEq, Repr

/-- Art. 1(o): the facts that make an institution competent. -/
structure InstitutionFacts where
  /-- Point (i): the person is insured with it when applying. -/
  insuredWithAtApplication : Bool
  /-- Point (ii): the person would be entitled to benefits from it if resident (or with family
      resident) in its State. -/
  entitledIfResident : Bool
  /-- Point (iii): designated by the competent authority of the State concerned. -/
  designated : Bool
  /-- Point (iv), for employers' liability for accidents at work and occupational diseases: the
      body or authority, or the employer or insurer, liable under that scheme. -/
  liableUnderEmployersLiability : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(o): an institution is competent on any of the four grounds. -/
def InstitutionFacts.competent (f : InstitutionFacts) : Bool :=
  f.insuredWithAtApplication || f.entitledIfResident || f.designated ||
    f.liableUnderEmployersLiability

/-- Art. 1(o)(ii): an institution with which the person is not insured can still be competent. -/
theorem competent_without_insurance :
    (InstitutionFacts.mk false true false false).competent = true := rfl

/-- Art. 1(p): the institution of the place of residence or stay is the one competent to provide
    benefits there under its legislation, or, where none exists, the one designated by the
    competent authority. -/
def placeInstitution (competentThere designatedOne : Option Nat) : Option Nat :=
  match competentThere with
  | some i => some i
  | none => designatedOne

theorem placeInstitution_fallback (d : Option Nat) : placeInstitution none d = d := rfl

/-- Art. 1(q): the competent State is the State where the competent institution is situated. -/
def competentState (institutionSeat : MemberState) : MemberState := institutionSeat

/-- Art. 1(sa): periods of residence are those defined or recognised as such by the legislation
    under which they were completed or treated as completed. -/
def isPeriodOfResidence (recognisedByThatLegislation : Bool) : Bool := recognisedByThatLegislation

/-- Art. 1(t) and (v): the elements of "benefits and pensions" and death grants. -/
inductive BenefitElement where
  | publicFundsElement | revalorisation | supplementaryAllowance
  /-- Lump sums paid in lieu of pensions. -/
  | lumpSumInLieu
  | reimbursementOfContributions
  /-- Art. 1(v): a once-for-all payment on death. -/
  | deathGrant
  deriving DecidableEq, Repr

/-- Art. 1(t): every element listed is part of "benefits and pensions" (subject to Title III). -/
def isBenefitOrPension : BenefitElement → Bool
  | .deathGrant => false
  | _ => true

/-- Art. 1(v): a death grant excludes the lump sums of point (t). -/
def isDeathGrant (onceForAll onDeath lumpSumOfPointT : Bool) : Bool :=
  onceForAll && onDeath && !lumpSumOfPointT

theorem lumpSum_not_deathGrant : isDeathGrant true true true = false := rfl

end EuLaw.Social.OldCoordinationPrinciples
