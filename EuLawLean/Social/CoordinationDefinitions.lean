import EuLawLean.Social.SicknessBenefits

/-!
# Definitions and contract staff: Arts. 1 and 15 of Regulation (EC) No 883/2004

Source: Regulation (EC) No 883/2004 on the coordination of social security systems,
<https://eur-lex.europa.eu/eli/reg/2004/883/oj>, Art. 1 (definitions) and Art. 15 (contract staff
of the European Communities), in the consolidated text `02004R0883-20261101` retrieved from
CELLAR on 12 December 2026, compared with the previous consolidated text `02004R0883-20190731`
and with Regulation (EU) 2026/2359 (CELEX `32026R2359`, Art. 1, point (10)). Art. 17 of
Regulation (EC) No 987/2009 (consolidated text `02009R0987-20261101`) gives the procedure for
Art. 15.

## Which version applies

Regulation (EU) 2026/2359 replaced Art. 1, point (i)(1)(ii) and point (va)(i), and inserted
point (va)(ia) and point (vb) (long-term care benefits). Under Art. 91, third paragraph,
point (2)(a), these points apply from 2 November 2028, the date on which `versionOn` switches.
Until then the former wording applies: point (i)(1)(ii) concerns benefits in kind "pursuant to
Title III, Chapter 1 on sickness, maternity and equivalent paternity benefits", point (va)(i)
ends with "This includes long-term care benefits in kind", and there is no point (ia) or (vb).
The other points of Art. 1, and Art. 15 (worded "contract staff" since Regulation (EC)
No 988/2009), were not amended. Art. 87b(5) keeps Title III, Chapter 1 in its former version
for long-term care benefits applied for before 2 November 2028; the definitions written "for the
purposes of Title III, Chapter 1" follow that version (`SicknessBenefits.chapterVersion`).

## What is modelled

1. Art. 1(a) and (b): an activity is employed or self-employed as the legislation of the Member
   State in which it exists treats it.
2. Art. 1(c): an insured person satisfies the conditions of the legislation of the Member State
   competent under Title II (`SocialSecurity.applicableLegislation`).
3. Art. 1(e) and (f): special schemes for civil servants; frontier workers (the module
   `SocialSecurity` takes the status as an input, here it is derived from the facts).
4. Art. 1(i): the legislation that designates the members of the family (point 1, both wordings,
   which designate the same legislation), the default members of the family (point 2) and main
   dependency in place of living in the same household (point 3).
5. Art. 1(l): legislation, the exclusion of contractual provisions and the declaration that
   brings some of them back in.
6. Art. 1(q), (r) and (s): competent institution, institutions of the place of residence and of
   stay, competent Member State.
7. Art. 1(t), (u) and (v): periods are those defined or recognised by the legislation under which
   they were completed.
8. Art. 1(va) and (vb): benefits in kind and long-term care benefits, in both versions.
9. Art. 1(w), (y) and (z): pension, death grant, family benefit.
10. Art. 15, with Art. 17 of Regulation 987/2009: the right of option of contract staff, which
    States may be chosen, once only, with effect from entry into employment, and what it governs
    (`staffCover`); what applies when no option is exercised is not decided.

## Assumptions (also stated at each definition)

* Art. 1(i)(1)(ii), former wording: "Title III, Chapter 1 on sickness, maternity and equivalent
  paternity benefits" is read as the title of the Chapter, which then covered long-term care
  benefits in kind as sickness benefits in kind (former point (va)(i)). Both wordings then
  designate the legislation of the State of residence for every benefit in kind of Chapter 1
  (`familyLaw_versions_agree`).
* Art. 1(l), second subparagraph: the proviso "provided that the Member State concerned makes a
  declaration to that effect" is read as qualifying both kinds of contractual provisions (those
  implementing an insurance obligation and those made obligatory by the public authorities). The
  other reading, where it qualifies only the second, is
  `LegislationReading.declarationForSecondOnly`; `readings_differ_only_on_obligation` shows where
  they differ.
* Art. 1(v): unlike points (t) and (u), point (v) has no clause on periods "treated as such". A
  period counts as residence only if the legislation under which it was completed defines or
  recognises it as such, which includes periods it considers completed.
* Art. 1(va)(ii): it refers to benefits in kind "as defined in point (i) above". Read literally,
  from 2 November 2028 point (i) no longer includes long-term care benefits in kind, so a
  long-term care benefit in kind of an accidents at work scheme is no longer a benefit in kind
  within point (ii) (`accidentsLtc_versions_differ`). A reviewer should check this reading.
* Art. 15: "in respect of provisions other than those relating to family allowances, provided
  under the scheme applicable to such staff" is read as excluding family allowances, which come
  from the staff scheme, from the option. A declaration naming a State that is none of the three
  is not an exercise of the right. Art. 17 of Regulation 987/2009: the right is exercised when
  the employment contract is concluded, and only the first choice so made counts.

## Not modelled

Points (d), (g), (h), (j), (k), (m), (n), (na), (o) and (p) refer to national law, to the Geneva
and New York Conventions or name bodies: they are inputs or names. Point (x) (pre-retirement and
early old-age benefits) is modelled with Art. 66 in `EuLawLean/Social/CoordinationPrinciples.lean`,
not here. The content of Annex I (advances of maintenance payments and special childbirth and
adoption allowances, Art. 1(z)) is an input. What national legislation treats as an activity, a
period, a member of the family or a benefit is an input throughout. Art. 9 (declarations by the
Member States) is modelled in `EuLawLean/Social/CoordinationPrinciples.lean`.
-/

namespace EuLaw.Social.CoordinationDefinitions

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social.SicknessBenefits

/-! ## Activities (Art. 1(a) and (b)) -/

/-- How the social security legislation of a Member State treats an activity or equivalent
    situation. -/
inductive ActivityKind where
  | employed
  | selfEmployed
  /-- Neither: for example an activity that the legislation does not treat as either. -/
  | neither
  deriving DecidableEq, Repr

/-- An activity or equivalent situation. -/
structure Activity where
  /-- The Member State in which the activity or equivalent situation exists. -/
  state : MemberState
  /-- How the social security legislation of each Member State would treat it (input). -/
  treatedBy : MemberState → ActivityKind

/-- Art. 1(a) and (b): the activity is employed or self-employed as treated "for the purposes of
    the social security legislation of the Member State in which such activity or equivalent
    situation exists". -/
def Activity.kind (a : Activity) : ActivityKind := a.treatedBy a.state

/-- Art. 1(a) and (b): only the legislation of the State where the activity exists counts; how
    the other Member States would treat it is irrelevant. -/
theorem kind_only_state_of_activity (a : Activity) (f : MemberState → ActivityKind)
    (h : f a.state = a.treatedBy a.state) : ({ a with treatedBy := f } : Activity).kind = a.kind :=
  h

/-! ## Insured person (Art. 1(c)) -/

/-- Art. 1(c): for Title III, Chapters 1 and 3, an insured person is one who satisfies the
    conditions for the right to benefits under the legislation of the Member State competent
    under Title II. `conditionsMet m` says whether they are satisfied under the legislation of
    `m`, "taking into account the provisions of this Regulation" (for example aggregation,
    Art. 6): an input. -/
def insuredPerson (s : Situation) (conditionsMet : MemberState → Bool) : Bool :=
  conditionsMet (applicableLegislation s)

/-- Art. 1(c): satisfying the conditions of another Member State's legislation does not make a
    person insured; only the legislation designated by Title II counts. -/
theorem insured_only_competent (s : Situation) (m : MemberState)
    (hm : applicableLegislation s ≠ m) :
    insuredPerson s (fun x => x == m) = false := by
  simp [insuredPerson, hm]

/-- Art. 1(c) with Art. 12: a posted worker satisfying only the conditions of the sending
    State's legislation is an insured person there. -/
theorem insured_posted (s : Situation) (p : Posting)
    (h16 : s.art16Agreement = none) (hc : s.civilServant = none) (hm : s.militaryService = none)
    (hu : s.unemploymentBenefitFrom = none) (hp : s.posting = some p)
    (hq : postingQualifies (postingVersion s.date p) p = true) :
    insuredPerson s (fun x => x == p.sending) = true := by
  simp [insuredPerson, posting_keeps_sending s p h16 hc hm hu hp hq]

/-! ## Special schemes for civil servants and frontier workers (Art. 1(e) and (f)) -/

/-- A social security scheme of a Member State. -/
structure Scheme where
  /-- The scheme is different from the general social security scheme applicable to employed
      persons in that Member State. -/
  differentFromGeneral : Bool
  /-- All, or certain categories of, civil servants (Art. 1(d)) are directly subject to it. -/
  civilServantsDirectlySubject : Bool
  deriving DecidableEq, Repr

/-- Art. 1(e): a special scheme for civil servants. -/
def Scheme.specialForCivilServants (s : Scheme) : Bool :=
  s.differentFromGeneral && s.civilServantsDirectlySubject

/-- Art. 1(e): the general scheme for employed persons is never a special scheme for civil
    servants, even where civil servants are subject to it. -/
theorem general_not_special (s : Scheme) (h : s.differentFromGeneral = false) :
    s.specialForCivilServants = false := by
  simp [Scheme.specialForCivilServants, h]

/-- The facts that Art. 1(f) uses. -/
structure CrossBorderWorker where
  /-- The Member State where the person pursues an activity as an employed or self-employed
      person. -/
  activityState : MemberState
  /-- The Member State of residence (Art. 1(j)). -/
  residence : MemberState
  /-- How many times a week the person returns, as a rule, to the State of residence. -/
  returnsPerWeek : Nat
  deriving DecidableEq, Repr

/-- Art. 1(f): a frontier worker pursues an activity in a Member State, resides in another and
    returns there "as a rule daily or at least once a week". Daily return implies at least one
    return a week, so the test is one return a week. -/
def CrossBorderWorker.frontier (w : CrossBorderWorker) : Bool :=
  w.activityState != w.residence && decide (1 ≤ w.returnsPerWeek)

/-- Art. 1(f): a person who returns home less than once a week, as a rule, is not a frontier
    worker, however close the two States. -/
theorem not_frontier_monthly (w : CrossBorderWorker) (h : w.returnsPerWeek = 0) :
    w.frontier = false := by
  simp [CrossBorderWorker.frontier, h]

/-- Art. 1(f): a person working in the State of residence is not a frontier worker. -/
theorem not_frontier_same_state (w : CrossBorderWorker) (h : w.activityState = w.residence) :
    w.frontier = false := by
  simp [CrossBorderWorker.frontier, h]

/-! ## Members of the family (Art. 1(i)) -/

/-- The benefits for which the members of the family are determined. -/
structure FamilyContext where
  /-- The Member State under whose legislation the benefits are provided. -/
  providing : MemberState
  /-- The Member State where the person concerned (the member of the family) resides. -/
  residence : MemberState
  /-- Benefits in kind under Title III, Chapter 1, with their branch; `none` for any other
      benefit (cash benefits, other Chapters). -/
  chapter1InKind : Option Branch
  deriving DecidableEq, Repr

/-- Art. 1(i)(1)(ii), in each wording: the benefits in kind of Chapter 1 for which the
    legislation of the State of residence designates the members of the family. Former wording:
    benefits in kind "pursuant to Title III, Chapter 1 on sickness, maternity and equivalent
    paternity benefits", which (former point (va)(i)) included long-term care benefits in kind
    (assumption: the words after "Chapter 1" are its title). New wording, from 2 November 2028:
    every benefit in kind pursuant to Title III, Chapter 1. -/
def pointIIcovers : Version → Branch → Bool
  | .current, .sickness => true
  | .current, .longTermCare => true
  | .reformed, _ => true

/-- Art. 1(i)(1): the Member State whose legislation defines, recognises or designates the
    members of the family: under point (ii) the State of residence, under point (i) the State
    whose legislation provides the benefits. -/
def familyLawState (v : Version) (c : FamilyContext) : MemberState :=
  match c.chapter1InKind with
  | some b => if pointIIcovers v b then c.residence else c.providing
  | none => c.providing

/-- Art. 1(i)(1)(ii): the two wordings designate the same legislation; the amendment by
    Regulation (EU) 2026/2359 follows the new separate definition of long-term care benefits in
    kind (point (va)(ia)) without changing whose legislation decides. -/
theorem familyLaw_versions_agree (c : FamilyContext) :
    familyLawState .current c = familyLawState .reformed c := by
  unfold familyLawState
  cases c.chapter1InKind with
  | none => rfl
  | some b => cases b <;> rfl

/-- Art. 1(i)(1)(i): for cash benefits, the legislation under which they are provided decides,
    wherever the member of the family resides. -/
theorem familyLaw_cash (v : Version) (c : FamilyContext) (h : c.chapter1InKind = none) :
    familyLawState v c = c.providing := by
  simp [familyLawState, h]

/-- The relationship of a person to the insured person or pensioner. -/
inductive Relation where
  | spouse
  | minorChild
  /-- A dependent child who has reached the age of majority. -/
  | dependentAdultChild
  /-- A child who has reached the age of majority and is not dependent. -/
  | independentAdultChild
  | other
  deriving DecidableEq, Repr

/-- Art. 1(i)(2): where the legislation makes no distinction between the members of the family
    and other persons, the spouse, minor children and dependent children who have reached the
    age of majority are members of the family. -/
def defaultMember : Relation → Bool
  | .spouse | .minorChild | .dependentAdultChild => true
  | .independentAdultChild | .other => false

/-- A person who may be a member of the family, under the legislation designated by
    Art. 1(i)(1) (`familyLawState`). -/
structure FamilyCandidate where
  relation : Relation
  /-- The legislation makes a distinction between the members of the family and other persons
      to whom it is applicable. -/
  lawDistinguishes : Bool := true
  /-- The legislation defines, recognises or designates the person as a member of the family or
      of the household, apart from any condition of living in the same household (input). -/
  designated : Bool := false
  /-- The legislation requires the person to live in the same household as the insured person
      or pensioner. -/
  householdRequired : Bool := false
  livesInHousehold : Bool := false
  /-- The person is mainly dependent on the insured person or pensioner. -/
  mainlyDependent : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(i)(3): a condition of living in the same household is satisfied if the person is
    mainly dependent on the insured person or pensioner. -/
def FamilyCandidate.householdCondition (c : FamilyCandidate) : Bool :=
  !c.householdRequired || c.livesInHousehold || c.mainlyDependent

/-- Art. 1(i): the person is a member of the family. -/
def FamilyCandidate.member (c : FamilyCandidate) : Bool :=
  (if c.lawDistinguishes then c.designated else defaultMember c.relation) && c.householdCondition

/-- Art. 1(i)(3): a person designated by the legislation who is mainly dependent on the insured
    person is a member of the family even if he or she lives elsewhere, for example in another
    Member State. -/
theorem dependent_elsewhere (c : FamilyCandidate) (hd : c.lawDistinguishes = true)
    (hg : c.designated = true) (hm : c.mainlyDependent = true) : c.member = true := by
  simp [FamilyCandidate.member, FamilyCandidate.householdCondition, hd, hg, hm]

/-- Art. 1(i)(2): under a legislation that makes no distinction, a child who has reached the age
    of majority and is not dependent is not a member of the family. -/
theorem independent_adult_not_member (c : FamilyCandidate) (hd : c.lawDistinguishes = false)
    (hr : c.relation = .independentAdultChild) : c.member = false := by
  simp [FamilyCandidate.member, defaultMember, hd, hr]

/-! ## Legislation (Art. 1(l)) -/

/-- A provision relating to a branch of social security covered by Art. 3(1). -/
inductive Provision where
  /-- Laws, regulations and other statutory provisions and all other implementing measures. -/
  | statutory
  /-- A contractual provision (for example a collective agreement): `implementsObligation` if it
      serves to implement an insurance obligation arising from laws and regulations,
      `madeObligatory` if it has been the subject of a decision by the public authorities which
      makes it obligatory or extends its scope. -/
  | contractual (implementsObligation madeObligatory : Bool)
  deriving DecidableEq, Repr

/-- How far the proviso on the declaration reaches in Art. 1(l), second subparagraph. -/
inductive LegislationReading where
  /-- The default: the declaration is needed for both kinds of contractual provisions. -/
  | declarationForBoth
  /-- The declaration is needed only for provisions made obligatory by the public
      authorities. -/
  | declarationForSecondOnly
  deriving DecidableEq, Repr

/-- Art. 1(l): the provision is "legislation" of the Member State. `declared` says whether the
    Member State has made the declaration, notified to the Presidents of the European Parliament
    and of the Council and published in the Official Journal. -/
def isLegislation (r : LegislationReading := .declarationForBoth) (declared : Bool) :
    Provision → Bool
  | .statutory => true
  | .contractual obligation obligatory =>
    match r with
    | .declarationForBoth => (obligation || obligatory) && declared
    | .declarationForSecondOnly => obligation || (obligatory && declared)

/-- Art. 1(l): statutory provisions are legislation without any declaration. -/
theorem statutory_legislation (r : LegislationReading) (d : Bool) :
    isLegislation r d .statutory = true := rfl

/-- Art. 1(l), second subparagraph: a purely contractual provision (neither implementing an
    obligation nor made obligatory) is never legislation, declaration or not. -/
theorem private_contract_excluded (r : LegislationReading) (d : Bool) :
    isLegislation r d (.contractual false false) = false := by
  cases r <;> cases d <;> rfl

/-- Art. 1(l): without a declaration, a contractual provision is never legislation (default
    reading). -/
theorem no_declaration_no_legislation (o m : Bool) :
    isLegislation .declarationForBoth false (.contractual o m) = false := by
  simp [isLegislation]

/-- Art. 1(l): the two readings differ only for a provision implementing an insurance obligation
    when no declaration was made. -/
theorem readings_differ_only_on_obligation (d o m : Bool) :
    isLegislation .declarationForBoth d (.contractual o m) ≠
        isLegislation .declarationForSecondOnly d (.contractual o m) ↔
      (o = true ∧ d = false) := by
  cases d <;> cases o <;> cases m <;> decide

/-! ## Institutions and competent Member State (Art. 1(p) to (s)) -/

/-- An institution (Art. 1(p)): the body or authority responsible for applying all or part of
    the legislation of a Member State, or, under Art. 1(q)(iv), an employer or insurer. -/
structure Institution where
  id : Nat
  state : MemberState
  deriving DecidableEq, Repr

/-- The four alternatives of Art. 1(q). -/
inductive CompetentBasis where
  /-- (i) the institution with which the person is insured at the time of the application. -/
  | insuredWith (i : Institution)
  /-- (ii) the institution from which the person is or would be entitled to benefits if he or
      she or members of the family resided in its Member State. -/
  | wouldBeEntitled (i : Institution)
  /-- (iii) the institution designated by the competent authority of the Member State. -/
  | designated (i : Institution)
  /-- (iv) a scheme relating to an employer's obligations for benefits of Art. 3(1): the
      employer or the insurer involved, if any, or in default the body or authority designated
      by the competent authority. -/
  | employerScheme (employerOrInsurer : Option Institution) (designatedBody : Institution)
  deriving DecidableEq, Repr

/-- Art. 1(q): the competent institution under the alternative that applies. -/
def CompetentBasis.institution : CompetentBasis → Institution
  | .insuredWith i | .wouldBeEntitled i | .designated i => i
  | .employerScheme e d => e.getD d

/-- Art. 1(s): the competent Member State is the Member State in which the competent institution
    is situated. -/
def CompetentBasis.competentState (b : CompetentBasis) : MemberState := b.institution.state

/-- Art. 1(q)(iv): the designated body acts only in default of an employer or insurer. -/
theorem employer_before_designated (e d : Institution) :
    (CompetentBasis.employerScheme (some e) d).institution = e := rfl

/-- Art. 1(r): the institution of the place of residence (or of stay) is the institution
    competent to provide benefits in that place under the legislation it administers, or, where
    there is none, the institution designated by the competent authority of that Member State. -/
def placeInstitution (competentInPlace : Option Institution) (designated : Institution) :
    Institution :=
  competentInPlace.getD designated

/-- Art. 1(r): if the institutions that may act are those of the Member State of residence or
    stay, the institution of the place is an institution of that State. -/
theorem placeInstitution_state (c : Option Institution) (d : Institution) (m : MemberState)
    (hc : ∀ i, c = some i → i.state = m) (hd : d.state = m) :
    (placeInstitution c d).state = m := by
  cases h : c with
  | none => simpa [placeInstitution] using hd
  | some i => simpa [placeInstitution] using hc i h

/-! ## Periods (Art. 1(t), (u) and (v)) -/

/-- How the legislation under which a period was completed treats it (inputs). -/
structure PeriodStatus where
  /-- Defined or recognised as a period of insurance (contribution, employment or
      self-employment), or considered as completed. -/
  insurance : Bool := false
  /-- Regarded as equivalent to a period of insurance. -/
  insuranceEquivalent : Bool := false
  /-- Defined or recognised as a period of employment or self-employment. -/
  employment : Bool := false
  /-- Regarded as equivalent to a period of employment or self-employment. -/
  employmentEquivalent : Bool := false
  /-- Defined or recognised as a period of residence, or considered as completed. -/
  residence : Bool := false
  deriving DecidableEq, Repr

/-- A period completed under the legislation of a Member State. -/
structure Period where
  state : MemberState
  months : Nat
  /-- How the legislation of each Member State treats the period (input); only that of the
      Member State under whose legislation it was completed counts. -/
  treatedBy : MemberState → PeriodStatus

/-- The status of the period under the legislation under which it was completed. -/
def Period.status (p : Period) : PeriodStatus := p.treatedBy p.state

/-- Art. 1(t): a period of insurance, as defined or recognised by the legislation under which it
    was completed, including the periods it treats as equivalent. -/
def Period.isInsurance (p : Period) : Bool := p.status.insurance || p.status.insuranceEquivalent

/-- Art. 1(u): a period of employment or self-employment. -/
def Period.isEmployment (p : Period) : Bool :=
  p.status.employment || p.status.employmentEquivalent

/-- Art. 1(v): a period of residence (no clause on periods treated as equivalent). -/
def Period.isResidence (p : Period) : Bool := p.status.residence

/-- Months of insurance in a list of periods, each classified by its own legislation; this is
    what Art. 6 aggregates. -/
def insuranceMonths (ps : List Period) : Nat :=
  total ((ps.filter Period.isInsurance).map (·.months))

/-- Art. 1(t): a period of employment is not a period of insurance unless the legislation under
    which it was completed recognises it as such or treats it as equivalent; another Member
    State's view does not matter. -/
theorem employment_not_insurance (p : Period) (hi : p.status.insurance = false)
    (he : p.status.insuranceEquivalent = false) : p.isInsurance = false := by
  simp [Period.isInsurance, hi, he]

/-- Art. 1(t): periods treated as equivalent count as periods of insurance in the same way as
    contribution periods. -/
theorem equivalent_counts (p : Period) (h : p.status.insuranceEquivalent = true) :
    p.isInsurance = true := by
  simp [Period.isInsurance, h]

/-- Art. 1(t): adding a period recognised as insurance adds all its months. -/
theorem insuranceMonths_cons (p : Period) (ps : List Period) (h : p.isInsurance = true) :
    insuranceMonths (p :: ps) = p.months + insuranceMonths ps := by
  simp [insuranceMonths, h, total]

/-! ## Benefits in kind and long-term care benefits (Art. 1(va) and (vb)) -/

/-- The facts that Art. 1(vb) uses. -/
structure CareBenefit where
  /-- The purpose is to address the care needs of a person who, on account of an impairment,
      requires considerable assistance from another person or persons to carry out essential
      activities of daily living. -/
  careNeeds : Bool
  /-- For an extended period of time. -/
  extendedPeriod : Bool
  /-- In order to support his or her personal autonomy. -/
  autonomy : Bool
  /-- The benefit is in kind (otherwise in cash). -/
  inKind : Bool
  /-- The benefit is granted to the person providing the assistance, for the same purpose. -/
  toCarer : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(vb), from 2 November 2028: the benefit is a long-term care benefit within the
    definition of point (vb), in kind or in cash, including benefits granted for the same purpose
    to the carer. The former text has no point (vb), so nothing falls within it before that date;
    long-term care benefits are then coordinated as sickness benefits (former point (va)(i) for
    benefits in kind, see `inKindPoint`, and `SicknessBenefits.ltcChapter_former`). -/
def CareBenefit.withinPointVb (v : Version) (b : CareBenefit) : Bool :=
  v == .reformed && b.careNeeds && b.extendedPeriod && b.autonomy

/-- Art. 1(vb): the definition does not depend on who receives the benefit or whether it is in
    kind or in cash. -/
theorem ltc_carer_and_cash (v : Version) (b : CareBenefit) :
    CareBenefit.withinPointVb v { b with toCarer := true, inKind := false } =
      CareBenefit.withinPointVb v b := rfl

/-- Art. 1(vb): care needed only for a short period is not a long-term care benefit. -/
theorem ltc_needs_extended_period (v : Version) (b : CareBenefit) (h : b.extendedPeriod = false) :
    b.withinPointVb v = false := by
  simp [CareBenefit.withinPointVb, h]

/-- What a benefit in kind is for. -/
inductive InKindPurpose where
  /-- To supply, make available, pay directly or reimburse the cost of medical care and
      products and services ancillary to that care. -/
  | medicalCare
  /-- The same for long-term care. -/
  | longTermCare
  deriving DecidableEq, Repr

/-- The point of Art. 1(va) under which a benefit in kind falls. -/
inductive InKindPoint where
  /-- (i): sickness, maternity and equivalent paternity benefits in kind (former wording:
      including long-term care benefits in kind). -/
  | sicknessCare
  /-- (ia), from 2 November 2028: long-term care benefits in kind. -/
  | longTermCare
  /-- (ii): benefits in kind of an accidents at work and occupational diseases scheme. -/
  | accidents
  /-- Not a benefit in kind within point (va). -/
  | outside
  deriving DecidableEq, Repr

/-- Art. 1(va): the point under which a benefit in kind provided under the legislation of a
    Member State falls, in each version. `accidentsScheme` says whether it is provided under an
    accidents at work and occupational diseases scheme (Chapter 2). Point (ii) refers to benefits
    "as defined in point (i) above": read literally, from 2 November 2028 that excludes long-term
    care (assumption). Point (ia) also requires a long-term care benefit within point (vb). -/
def inKindPoint (v : Version) (accidentsScheme : Bool) (purpose : InKindPurpose)
    (meetsVb : Bool) : InKindPoint :=
  match v, accidentsScheme, purpose with
  | _, false, .medicalCare => .sicknessCare
  | _, true, .medicalCare => .accidents
  | .current, false, .longTermCare => .sicknessCare
  | .current, true, .longTermCare => .accidents
  | .reformed, false, .longTermCare => if meetsVb then .longTermCare else .outside
  | .reformed, true, .longTermCare => .outside

/-- Art. 1(va)(i) and (ia): before 2 November 2028 long-term care benefits in kind are sickness
    benefits in kind; from that date they have their own point. -/
theorem ltc_inKind_versions (b : Bool) :
    inKindPoint .current false .longTermCare b = .sicknessCare ∧
      inKindPoint .reformed false .longTermCare true = .longTermCare :=
  ⟨rfl, rfl⟩

/-- Art. 1(va)(ii), literal reading: a long-term care benefit in kind of an accidents at work
    scheme falls under point (ii) only under the former wording. -/
theorem accidentsLtc_versions_differ (b : Bool) :
    inKindPoint .current true .longTermCare b = .accidents ∧
      inKindPoint .reformed true .longTermCare b = .outside :=
  ⟨rfl, rfl⟩

/-- Medical care is classified in the same way in both versions. -/
theorem medicalCare_unchanged (a b : Bool) :
    inKindPoint .current a .medicalCare b = inKindPoint .reformed a .medicalCare b := by
  cases a <;> rfl

/-- Art. 87b(5) with Art. 91: the version of the definitions used for a benefit of Chapter 1,
    by branch, date of the situation and date of the application (`SicknessBenefits`). A
    long-term care benefit applied for before 2 November 2028 keeps the former definitions. -/
def definitionsVersion (b : Branch) (d application : Date) : Version :=
  chapterVersion b d application

/-- On 12 December 2026 the former wording of Art. 1(va) applies: long-term care benefits in
    kind are still sickness benefits in kind. -/
theorem ltc_sickness_in_2026 (a : Date) (m : Bool) :
    inKindPoint (definitionsVersion .longTermCare ⟨2026, 12, 12⟩ a) false .longTermCare m =
      .sicknessCare := by
  rw [show definitionsVersion .longTermCare ⟨2026, 12, 12⟩ a = .current from
    former_on_12_december_2026 .longTermCare a]
  rfl

/-! ## Pension, death grant and family benefit (Art. 1(w), (y) and (z)) -/

/-- The forms a cash benefit may take, for Art. 1(w) and (y). -/
inductive Payment where
  /-- A periodic pension. -/
  | periodic
  /-- A lump-sum benefit which can be substituted for a pension. -/
  | lumpSumSubstitute
  /-- A payment in the form of a reimbursement of contributions. -/
  | contributionRefund
  /-- A revaluation increase or a supplementary allowance. -/
  | revaluationOrSupplement
  /-- A one-off payment in the event of death, other than the above. -/
  | oneOffOnDeath
  deriving DecidableEq, Repr

/-- Art. 1(w): "pension" covers pensions, lump sums which can be substituted for them,
    reimbursements of contributions and, subject to Title III, revaluation increases and
    supplementary allowances. -/
def Payment.pension : Payment → Bool
  | .oneOffOnDeath => false
  | _ => true

/-- Art. 1(y): a death grant is a one-off payment in the event of death, excluding the lump sums
    of point (w). -/
def Payment.deathGrant (onDeath : Bool) : Payment → Bool
  | .oneOffOnDeath => onDeath
  | _ => false

/-- Art. 1(w) and (y): a payment is never both a pension and a death grant. -/
theorem pension_not_deathGrant (p : Payment) (d : Bool) :
    !(p.pension && p.deathGrant d) = true := by
  cases p <;> cases d <;> rfl

/-- Art. 1(y): a lump sum substituted for a survivor's pension is a pension, not a death grant,
    even when it is paid on a death. -/
theorem lumpSum_on_death_is_pension :
    Payment.lumpSumSubstitute.pension = true ∧
      Payment.lumpSumSubstitute.deathGrant true = false := ⟨rfl, rfl⟩

/-- The facts that Art. 1(z) uses. -/
structure FamilyBenefitCandidate where
  /-- In kind or in cash, the benefit is intended to meet family expenses. -/
  meetsFamilyExpenses : Bool
  /-- It is an advance of maintenance payments or a special childbirth or adoption allowance
      mentioned in Annex I (input: the content of Annex I is not modelled). -/
  annexI : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(z): a family benefit. -/
def FamilyBenefitCandidate.familyBenefit (b : FamilyBenefitCandidate) : Bool :=
  b.meetsFamilyExpenses && !b.annexI

/-- Art. 1(z): a benefit listed in Annex I is never a family benefit. -/
theorem annexI_excluded (b : FamilyBenefitCandidate) (h : b.annexI = true) :
    b.familyBenefit = false := by
  simp [FamilyBenefitCandidate.familyBenefit, h]

/-! ## Contract staff of the European Communities (Art. 15) -/

/-- A choice declared by a member of the contract staff. -/
structure OptionChoice where
  state : MemberState
  /-- Art. 17 of Regulation 987/2009: made when the employment contract is concluded. -/
  atConclusion : Bool := true
  deriving DecidableEq, Repr

/-- A member of the contract staff of the European Communities. -/
structure ContractStaff where
  /-- The Member State in which the person is employed. -/
  employmentState : MemberState
  /-- The Member State to whose legislation the person was last subject, if any. -/
  lastSubject : Option MemberState := none
  /-- The Member States whose nationals the person is. -/
  nationalities : List MemberState := []
  /-- The date of entry into employment. -/
  entry : Date
  /-- The choices declared, in chronological order. -/
  choices : List OptionChoice := []
  deriving Repr

/-- Art. 15: the three Member States among which the person may opt. -/
def ContractStaff.eligible (c : ContractStaff) (m : MemberState) : Bool :=
  m == c.employmentState || c.lastSubject == some m || c.nationalities.contains m

/-- Art. 15: the right of option "may be exercised once only": the first valid choice made when
    the contract is concluded (Art. 17 of Regulation 987/2009) is the only one that counts
    (assumption: a declaration naming another State, or made later, is not an exercise). -/
def ContractStaff.option (c : ContractStaff) : Option MemberState :=
  (c.choices.find? fun o => o.atConclusion && c.eligible o.state).map (·.state)

/-- Art. 15: the option takes effect from the date of entry into employment. -/
def ContractStaff.optionEffect (c : ContractStaff) : Option Date :=
  c.option.map fun _ => c.entry

/-- What Art. 15 says about the cover of a member of the contract staff for a branch. -/
inductive StaffCover where
  /-- The legislation of the Member State opted for. -/
  | opted (state : MemberState)
  /-- Family allowances: outside the option; under the reading adopted, those provided under the
      scheme applicable to such staff. -/
  | staffScheme
  /-- No option was exercised: Art. 15 does not determine the legislation (whether and how
      Title II then applies is not decided here). -/
  | notByArt15
  deriving DecidableEq, Repr

/-- Art. 15: the cover for a branch, `familyAllowances` saying whether the branch is family
    allowances (assumption on the reading, see the module docstring). -/
def staffCover (c : ContractStaff) (familyAllowances : Bool) : StaffCover :=
  if familyAllowances then .staffScheme
  else match c.option with
    | some m => .opted m
    | none => .notByArt15

/-- Art. 15: the State opted for is always one of the three that the text allows. -/
theorem option_eligible (c : ContractStaff) (m : MemberState) (h : c.option = some m) :
    c.eligible m = true := by
  unfold ContractStaff.option at h
  cases hf : c.choices.find? (fun o => o.atConclusion && c.eligible o.state) with
  | none => simp [hf] at h
  | some o =>
    rw [hf] at h
    have hp := List.find?_some hf
    simp only [Option.map_some, Option.some.injEq] at h
    simp only [Bool.and_eq_true] at hp
    rw [← h]; exact hp.2

/-- Art. 15: "once only": a later choice does not displace a valid first one. -/
theorem once_only (c : ContractStaff) (o : OptionChoice) (later : List OptionChoice)
    (hc : c.choices = o :: later) (ha : o.atConclusion = true) (he : c.eligible o.state = true) :
    c.option = some o.state := by
  simp [ContractStaff.option, hc, ha, he]

/-- Art. 15: whenever the option is exercised, it takes effect from the date of entry into
    employment. -/
theorem option_effect_entry (c : ContractStaff) (m : MemberState) (h : c.option = some m) :
    c.optionEffect = some c.entry := by
  simp [ContractStaff.optionEffect, h]

/-- Art. 15: the option never governs family allowances. -/
theorem option_not_family (c : ContractStaff) : staffCover c true = .staffScheme := rfl

/-- Art. 15: for any other branch, an exercised option designates one of the three States. -/
theorem staffCover_eligible (c : ContractStaff) (m : MemberState)
    (h : staffCover c false = .opted m) : c.eligible m = true := by
  unfold staffCover at h
  cases ho : c.option with
  | none => simp [ho] at h
  | some m' =>
    simp only [ho, Bool.false_eq_true, ↓reduceIte, StaffCover.opted.injEq] at h
    rw [← h]; exact option_eligible c m' ho

end EuLaw.Social.CoordinationDefinitions
