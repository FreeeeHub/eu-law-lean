import EuLawLean.Social.PensionCoordination
import EuLawLean.Social.PensionProcedure
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# General principles, voluntary insurance, pre-retirement and transitional rules of 883/2004

Title I (Arts. 2 to 5 and 7 to 10), Art. 14 of Title II, Art. 66 of Title III and Arts. 87, 87a
and 87b of Title VI of Regulation (EC) No 883/2004 on the coordination of social security
systems, <https://eur-lex.europa.eu/eli/reg/2004/883/oj>.

Sources, retrieved from CELLAR on 12 December 2026:
* the consolidated text `02004R0883-20261101`, and the previous consolidated text
  `02004R0883-20190731` for the provisions whose amended version does not apply yet;
* the original text `32004R0883`, for recitals 7, 10 to 12, 16, 33 and 37, which are not part of
  the consolidated text;
* Regulation (EU) No 465/2012 (`32012R0465`), Art. 3: entry into force on the twentieth day
  following publication (OJ L 149, 8.6.2012), so 28 June 2012, the date used in Art. 87a.

Versions. Regulation (EU) 2026/2359 amended several of these provisions; Art. 91, third
paragraph, of 883/2004 sets their dates of application:
* from 1 November 2026: Art. 87b (new) and the deletion of Art. 87a(2) (an evaluation of
  Art. 65a due by 29 June 2014), Annexes II, III and X (point (1));
* from 2 November 2028 (`SocialSecurity.reformDate`, point (2)): Art. 3(1)(a) ("sickness and
  long-term care benefits" instead of "sickness benefits"), Art. 9(1) (the notification of "the
  lack of an insurance system as referred to in Article 65a(1)" disappears), Art. 63 (the cases in
  which Art. 7 applies to unemployment benefits become Arts. 64, 64a and 65 instead of Arts. 64,
  65 and 65a).
Both versions are modelled and selected by date with `SocialSecurity.versionOn`. Arts. 2, 4, 5,
7, 8, 10, 14, 66 and 87 are unchanged since 2004, or since Regulation (EC) No 988/2009 for
Art. 14(4) and Art. 87(8), (10a) and (10b).

This module reuses `SocialSecurity` (Member States, versions, applicable legislation, posting,
aggregation, `art65Version`), `PensionCoordination` (what an institution may take into account
under Art. 53(3), the different-kind rules of Art. 55, the supplement of Art. 58) and
`PensionProcedure` (voluntary periods under Art. 43 of Regulation (EC) No 987/2009).

## What is modelled

1. Art. 2: persons covered in their own right, as members of the family and as survivors,
   including survivors of persons of any nationality (para. 2).
2. Art. 3: the branches of para. 1 in both versions of point (a), general and special,
   contributory and non-contributory schemes (para. 2), special non-contributory cash benefits
   (para. 3, with the three conditions of Art. 70(2)), the exclusions of para. 5 and Annex XI
   (an input).
3. Art. 4: equality of treatment with the nationals of the Member State whose legislation grants
   a benefit or imposes an obligation.
4. Art. 5: assimilation of benefits and income (point (a)), with Art. 53(3)(a) and (c) for the
   rules to prevent overlapping of pensions; assimilation of facts and events (point (b)), which
   never brings in periods (recital 10) and never makes a Member State competent (recital 11).
5. Art. 7: waiving of residence rules for cash benefits, for the beneficiary and the members of
   the family; the exceptions of the Regulation itself: special non-contributory cash benefits
   (Art. 70(3)), provided only by the State of residence (Art. 70(4), in the tests),
   unemployment benefits outside the cases of Art. 63 (both versions), and the supplement of
   Art. 58, due only from the Member State of residence.
6. Art. 8: replacement of conventions, the provisions kept in Annex II and their personal scope,
   new conventions (para. 2).
7. Art. 9: what the Member States notify, in both versions of para. 1, and the annual
   notification (para. 2).
8. Art. 10: no right to several benefits of the same kind for the same period of compulsory
   insurance, with what lies outside it (voluntary insurance, different periods, rights under
   national law alone).
9. Art. 14: Arts. 11 to 13 and voluntary insurance (para. 1), compulsory insurance against
   voluntary insurance elsewhere and the single choice (para. 2), the exception for invalidity,
   old-age and survivors' benefits (para. 3), and the restriction of Art. 5(b) (para. 4), with
   aggregation of periods for admission under Art. 6.
10. Art. 66, with the definitions of Art. 1(x): no aggregation for pre-retirement benefits, and
    their export under Art. 7.
11. Art. 87: no rights before the date of application, periods and contingencies before it
    (paras 1 to 3), award, resumption and review on request with the two-year limit (paras 4 to
    7), the transitional period for the legislation determined under Regulation (EEC)
    No 1408/71 (para. 8), Art. 55 and pensions under Art. 46c of 1408/71 (para. 9), the dates of
    paras 10 and 10a.
12. Art. 87a(1): the transitional period after Regulation (EU) No 465/2012.
13. Art. 87b: the same rules for the provisions applying from 1 November 2026 or 2 November 2028
    (paras 1 to 3), the transitional period for the applicable legislation and the old Art. 12
    for postings begun before 2 November 2028 (para. 4), and the versions of Chapters 1, 6 and 8
    of Title III kept for earlier applications or births (paras 5 to 7).

Arithmetic: amounts are natural numbers (for example cents), periods are whole months.

## Assumptions (also stated at each definition)

* Art. 2(1): "residing in a Member State" qualifies stateless persons and refugees, not nationals
  of a Member State (`ResidenceReading.statelessAndRefugees`). The other reading is available;
  `residence_readings_differ` shows that they differ only for a national residing outside the
  Member States. The residence of a deceased person is the last residence.
* Art. 3(1)(a) before 2 November 2028: a long-term care benefit is covered only where it is
  classified as a sickness benefit; the classification is an input (`ltcAsSickness`).
* Art. 5(a): the rules to prevent overlapping of invalidity, old-age and survivors' benefits are
  "otherwise provided for": Art. 53(3)(a) and (c) decide whether a benefit or income acquired in
  another Member State is taken into account (`PensionCoordination.taken`). Equivalence of a
  foreign benefit is an input.
* Art. 7 and Art. 58: the supplement of Art. 58 is paid by the Member State of residence
  "throughout the period of his/her residence in its territory"; it is treated as a provision
  "otherwise provided" and is not exported.
* Art. 7 and Art. 63: whether an unemployment benefit is within the limits of Arts. 64, 64a, 65
  or 65a (for example the period of Art. 64(1)(c)) is an input. The version of Art. 63 is that
  of the date of the claim (Art. 87b(6)); the Luxembourg rule of Art. 91, fourth and fifth
  paragraphs (old Arts. 65 and 65a until 2031 or 2033) is not applied to Art. 63, which it does
  not name.
* Art. 10: "the same kind" is read as the same branch of Art. 3(1) and the periods of the same
  person (Art. 53(1) defines it only "for the purposes of this Chapter"); a right is "conferred
  or maintained" by the Regulation when it would not exist under national law alone (an input).
  Two pensions resting on coinciding periods of compulsory insurance under two legislations are
  flagged by `overlapBarred`; the model does not decide whether the pensions chapter is
  "otherwise specified" for them, nor how the overlap is then removed.
* Art. 14(1) and (2): whether a person is compulsorily insured for the branch under the
  legislation designated by Title II is an input; being subject to that legislation does not by
  itself mean compulsory insurance in every branch. Art. 14(2), second sentence ("in all other
  cases"), is read as the cases where the person is not compulsorily insured in another Member
  State, so it does not limit the cases of para. 3.
* Art. 66: the text excludes Art. 6 where the condition is a period "of insurance, of employment
  or of self-employment"; read literally, a condition of periods of residence is still subject
  to aggregation. Recital 33 says more generally that "the rule on the aggregation of periods
  should not be included"; that reading is `Art66Reading.recital33`.
* Art. 87: the date of application in the Member State concerned is a parameter; 1 May 2010
  (Art. 91, second paragraph) for the Member States of the Union on that date. The dates for
  later Member States, the EEA EFTA States and Switzerland are not modelled.
* Art. 87(6) and (8): "within two years from" and "within 3 months after" the date of
  application are periods of Regulation (EEC, Euratom) No 1182/71 running from that day
  (Art. 3(2)(c)), extended under Art. 3(4) if the last day is a Saturday, a Sunday or a public
  holiday of the list given. The maximum durations of the transitional periods (10 years in
  Arts. 87(8) and 87a(1)) are durations, not time limits for an act, so Art. 3(4) is not
  applied to them; they end on the same date ten years later.
* Art. 87(8): a request lodged within three months takes effect from the date of application;
  the words "if the person concerned is to be subject to the legislation of that Member State
  as of the date of application" are read as designating the institution, not as a further
  condition.
* Art. 87b(4): a request "deemed to be submitted" on a date ends the transitional period from
  that date; "shall in any event end on 2 November 2036" makes 2 November 2036 the last day of
  the transitional period, which is also the end of eight years from 2 November 2028 under
  Art. 3(2)(c) of Regulation 1182/71 (`lastDay87b_eight_years`).
* Art. 87(5): the review is modelled through its date of effect only; the reviewed amount is
  that of the pensions chapter (`PensionCoordination`).

## Not modelled

Art. 1 (definitions) beyond points (x) (pre-retirement and early old-age benefits); Art. 3(4)
(shipowners' obligations); the content of Annexes II, III, X and XI; the export periods of
Arts. 64, 64a and 65 themselves; Art. 87(10b) (a review of
Annex III by 31 October 2014, spent) and Art. 87(11) (information); the rules of Regulation
(EEC) No 1408/71 that Art. 87(8) and (9) keep in application.

## Two points on the existing model of this act

* Art. 87b(4), third subparagraph: Art. 12 in its version before 1 November 2026 continues to
  apply to postings begun before 2 November 2028. `postingKeepsSending` chooses the version of
  Art. 12 by the date on which the posting began; `SocialSecurity.applicableLegislation` does the
  same through `Posting.sentOn` (`SocialSecurity.postingVersion`), and by default, when that date
  is not given, uses the date of the situation.
* Art. 87b(6): the old version of Chapter 6 continues to apply to unemployment benefits claimed
  before the relevant date. `unemploymentVersion` chooses the version by the date of the claim,
  as `SocialSecurity.art65Version` does with `UnemployedPerson.claimDate`; for Arts. 65 and 65a
  they agree (`unemploymentVersion_eq_art65Version`).
-/

namespace EuLaw.Social.CoordinationPrinciples

open EuLaw.Time EuLaw.Social.SocialSecurity

/-! ## Places -/

/-- Where a person resides, where an event occurs or where a benefit or income is acquired. -/
inductive Place where
  | memberState (s : MemberState)
  | thirdCountry
  deriving DecidableEq, Repr

/-- The place is in a Member State (a State applying the Regulation). -/
def Place.inMemberState : Place → Bool
  | .memberState _ => true
  | .thirdCountry => false

/-! ## Persons covered (Art. 2) -/

/-- The nationality or status of a person, for Art. 2. -/
inductive Status where
  /-- A national of the given Member State. -/
  | national (s : MemberState)
  | stateless
  | refugee
  /-- A national of a third country (who may be covered by Regulation (EU) No 1231/2010, not
      modelled here). -/
  | thirdCountryNational
  deriving DecidableEq, Repr

/-- A person, for Art. 2. -/
structure Person where
  status : Status
  /-- The place of residence (for a deceased person, the last residence). -/
  residence : Place
  /-- Art. 2(1): is or has been subject to the legislation of one or more Member States. -/
  subjectToLegislation : Bool
  deriving DecidableEq, Repr

/-- The two readings of "nationals of a Member State, stateless persons and refugees residing in
    a Member State" (Art. 2(1); recital 7 repeats the words). -/
inductive ResidenceReading where
  /-- The residence condition qualifies stateless persons and refugees only (default). -/
  | statelessAndRefugees
  /-- The residence condition qualifies nationals as well. -/
  | everyone
  deriving DecidableEq, Repr

/-- Art. 2(1) and (2): the person is a national of a Member State, or a stateless person or a
    refugee residing in a Member State. -/
def eligibleStatus (r : ResidenceReading) (p : Person) : Bool :=
  match p.status with
  | .national _ =>
    match r with
    | .statelessAndRefugees => true
    | .everyone => p.residence.inMemberState
  | .stateless | .refugee => p.residence.inMemberState
  | .thirdCountryNational => false

/-- Art. 2(1): the Regulation applies to the person in his or her own right. -/
def coveredInOwnRight (r : ResidenceReading) (p : Person) : Bool :=
  eligibleStatus r p && p.subjectToLegislation

/-- Art. 2(1): the Regulation applies to a member of the family of `insured`; the nationality and
    residence of the member of the family play no part. -/
def coveredAsFamilyMember (r : ResidenceReading) (insured : Person) : Bool :=
  coveredInOwnRight r insured

/-- Art. 2(1) and (2): the Regulation applies to the survivor of `deceased`: as the survivor of a
    person covered (para. 1), or, whatever the nationality of the deceased person, where the
    deceased person was subject to the legislation of a Member State and the survivor is a
    national of a Member State, or a stateless person or refugee residing in a Member State
    (para. 2). -/
def coveredAsSurvivor (r : ResidenceReading) (deceased survivor : Person) : Bool :=
  coveredInOwnRight r deceased || (deceased.subjectToLegislation && eligibleStatus r survivor)

/-- Art. 2(1): a person who has never been subject to the legislation of a Member State is not
    covered in his or her own right, whatever the nationality. -/
theorem never_subject_not_covered (r : ResidenceReading) (p : Person)
    (h : p.subjectToLegislation = false) : coveredInOwnRight r p = false := by
  simp [coveredInOwnRight, h]

/-- Art. 2(1): a national of a third country is not covered in his or her own right by this
    Regulation, nor are the members of the family through him or her. -/
theorem third_country_national_not_covered (r : ResidenceReading) (p : Person)
    (h : p.status = .thirdCountryNational) :
    coveredInOwnRight r p = false ∧ coveredAsFamilyMember r p = false := by
  simp [coveredAsFamilyMember, coveredInOwnRight, eligibleStatus, h]

/-- Art. 2(2): the survivor of a third-country national who was subject to the legislation of a
    Member State is covered, if the survivor is a national of a Member State residing in a
    Member State. -/
theorem survivor_of_third_country_national (r : ResidenceReading) (deceased survivor : Person)
    (s : MemberState) (hd : deceased.subjectToLegislation = true)
    (hs : survivor.status = .national s) (hr : survivor.residence.inMemberState = true) :
    coveredAsSurvivor r deceased survivor = true := by
  cases r <;> simp [coveredAsSurvivor, eligibleStatus, hd, hs, hr]

/-- Art. 2(1): the two readings of the residence condition differ for a national of a Member
    State residing in a third country who has been subject to a Member State's legislation. -/
theorem residence_readings_differ (p : Person) (s : MemberState) (hs : p.status = .national s)
    (hr : p.residence = .thirdCountry) (h : p.subjectToLegislation = true) :
    coveredInOwnRight .statelessAndRefugees p = true ∧ coveredInOwnRight .everyone p = false := by
  simp [coveredInOwnRight, eligibleStatus, hs, hr, h, Place.inMemberState]

/-- Art. 2(1): and only there: for a person residing in a Member State the readings agree. -/
theorem residence_readings_agree (p : Person) (hr : p.residence.inMemberState = true) :
    coveredInOwnRight .statelessAndRefugees p = coveredInOwnRight .everyone p := by
  cases hs : p.status <;> simp [coveredInOwnRight, eligibleStatus, hs, hr]

/-! ## Matters covered (Art. 3) -/

/-- The branches of social security of Art. 3(1). -/
inductive SecurityBranch where
  /-- Point (a). -/
  | sickness
  /-- Point (a), from 2 November 2028. -/
  | longTermCare
  /-- Point (b): maternity and equivalent paternity benefits. -/
  | maternityPaternity
  /-- Point (c). -/
  | invalidity
  /-- Point (d). -/
  | oldAge
  /-- Point (e). -/
  | survivors
  /-- Point (f): accidents at work and occupational diseases. -/
  | accidentsAtWork
  /-- Point (g). -/
  | deathGrant
  /-- Point (h). -/
  | unemployment
  /-- Point (i). -/
  | preRetirement
  /-- Point (j). -/
  | family
  deriving DecidableEq, Repr

/-- Art. 3(1): the branch is listed. Point (a) reads "sickness benefits" until 1 November 2028
    and "sickness and long-term care benefits" from 2 November 2028 (Art. 91, third paragraph,
    point (2)(b)). -/
def listedBranch : Version → SecurityBranch → Bool
  | .current, .longTermCare => false
  | _, _ => true

/-- Invalidity, old-age and survivors' benefits (Art. 14(3), Chapters 4 and 5 of Title III). -/
def SecurityBranch.isPension : SecurityBranch → Bool
  | .invalidity | .oldAge | .survivors => true
  | _ => false

/-- A benefit provided under the legislation of a Member State. -/
structure NationalBenefit where
  /-- The branch whose risk the benefit covers; `none` if none of those of Art. 3(1). -/
  branch : Option SecurityBranch
  /-- A cash benefit (Art. 7 concerns cash benefits only). -/
  inCash : Bool := true
  /-- Art. 3(2): contributory or non-contributory. -/
  contributory : Bool := true
  /-- Art. 3(2): a special scheme rather than a general one. -/
  specialScheme : Bool := false
  /-- Art. 3(2): a scheme relating to the obligations of an employer or shipowner. -/
  employerScheme : Bool := false
  /-- Art. 3(5)(a): social or medical assistance. -/
  assistance : Bool := false
  /-- Art. 3(5)(b): a benefit for which a Member State assumes liability for damages to persons
      and provides compensation (victims of war, of crime, of agents of the State, of
      political or religious persecution or because of descent). -/
  stateLiability : Bool := false
  /-- Art. 70(2)(a): supplementary, substitute or ancillary cover with a minimum subsistence
      income, or solely specific protection for the disabled. -/
  sncbPurpose : Bool := false
  /-- Art. 70(2)(b): financed exclusively from compulsory general taxation, with no contribution
      in respect of the beneficiary. -/
  sncbFinancing : Bool := false
  /-- Art. 70(2)(c): listed in Annex X. -/
  listedInAnnexX : Bool := false
  /-- Art. 3(2): excluded by Annex XI. -/
  excludedByAnnexXI : Bool := false
  /-- Before 2 November 2028: a long-term care benefit classified as a sickness benefit
      (assumption: an input). -/
  ltcAsSickness : Bool := false
  deriving DecidableEq, Repr

/-- Art. 70(2): a special non-contributory cash benefit fulfils the three conditions (a), (b)
    and (c); recital 37: derogations from exportability are interpreted strictly. -/
def NationalBenefit.isSNCB (b : NationalBenefit) : Bool :=
  b.sncbPurpose && b.sncbFinancing && b.listedInAnnexX

/-- Art. 3(1): the benefit belongs to a listed branch in the given version. -/
def branchListed (v : Version) (b : NationalBenefit) : Bool :=
  match b.branch with
  | none => false
  | some .longTermCare => listedBranch v .longTermCare || b.ltcAsSickness
  | some br => listedBranch v br

/-- Art. 3: the Regulation applies to the benefit on the date: special non-contributory cash
    benefits (para. 3); otherwise a benefit of a listed branch (para. 1), whatever the scheme
    (para. 2), unless Annex XI provides otherwise or the benefit is assistance or compensation
    by the State (para. 5). -/
def materiallyCovered (d : Date) (b : NationalBenefit) : Bool :=
  b.isSNCB ||
    (!b.assistance && !b.stateLiability && !b.excludedByAnnexXI && branchListed (versionOn d) b)

/-- Art. 3(2): whether the scheme is contributory, special or an employer's scheme makes no
    difference. -/
theorem scheme_type_irrelevant (d : Date) (b : NationalBenefit) (c s e : Bool) :
    materiallyCovered d { b with contributory := c, specialScheme := s, employerScheme := e } =
      materiallyCovered d b := rfl

/-- Art. 3(5)(a): social and medical assistance is excluded, unless it is a special
    non-contributory cash benefit (para. 3). -/
theorem assistance_excluded (d : Date) (b : NationalBenefit) (h : b.assistance = true)
    (hs : b.isSNCB = false) : materiallyCovered d b = false := by
  simp [materiallyCovered, h, hs]

/-- Art. 3(3): a special non-contributory cash benefit is covered, although Art. 70(1) gives it
    characteristics of social assistance. -/
theorem sncb_covered (d : Date) (b : NationalBenefit) (h : b.isSNCB = true) :
    materiallyCovered d b = true := by
  simp [materiallyCovered, h]

/-- Art. 3(1)(a): from 2 November 2028 a long-term care benefit is covered as such, whether or
    not it was classified as a sickness benefit. -/
theorem ltc_from_2028 (d : Date) (b : NationalBenefit) (hd : reformDate ≤ d)
    (hb : b.branch = some .longTermCare) (ha : b.assistance = false)
    (hl : b.stateLiability = false) (hx : b.excludedByAnnexXI = false) :
    materiallyCovered d b = true := by
  simp [materiallyCovered, branchListed, versionOn, listedBranch, hd, hb, ha, hl, hx]

/-- Art. 3(1)(a) before 2 November 2028: a long-term care benefit that is not classified as a
    sickness benefit (and is not a special non-contributory cash benefit) is not covered. -/
theorem ltc_before_2028 (d : Date) (b : NationalBenefit) (hd : ¬ reformDate ≤ d)
    (hb : b.branch = some .longTermCare) (hc : b.ltcAsSickness = false)
    (hs : b.isSNCB = false) : materiallyCovered d b = false := by
  simp [materiallyCovered, branchListed, versionOn, listedBranch, hd, hb, hc, hs]

/-- Art. 3(1)(c) to (e): invalidity, old-age and survivors' benefits are covered in both
    versions, absent the exclusions. -/
theorem pensions_covered (d : Date) (b : NationalBenefit) (br : SecurityBranch)
    (hp : br.isPension = true) (hb : b.branch = some br) (ha : b.assistance = false)
    (hl : b.stateLiability = false) (hx : b.excludedByAnnexXI = false) :
    materiallyCovered d b = true := by
  cases br <;> simp [SecurityBranch.isPension] at hp <;>
    cases hv : versionOn d <;>
      simp [materiallyCovered, branchListed, listedBranch, hb, ha, hl, hx, hv]

/-! ## Equality of treatment (Art. 4) -/

/-- A provision of the legislation of a Member State: for each nationality or status, whether it
    grants the benefit (or imposes the obligation) to a person whose situation is otherwise the
    same. -/
structure Provision where
  state : MemberState
  applies : Status → Bool

/-- Art. 4: the provision treats a person of the given status as it treats the nationals of the
    Member State. -/
def equalTreatment (p : Provision) (st : Status) : Bool :=
  p.applies st == p.applies (.national p.state)

/-- Art. 4: the provision infringes equality of treatment as regards a person to whom the
    Regulation applies (`covered`, under Art. 2). -/
def art4Breach (covered : Bool) (p : Provision) (st : Status) : Bool :=
  covered && !equalTreatment p st

/-- A provision reserving the benefit to the nationals of the Member State. -/
def ownNationalsOnly (m : MemberState) : Provision := ⟨m, fun st => st == .national m⟩

/-- Art. 4: reserving a benefit to the State's own nationals infringes equality of treatment for
    every other person covered by the Regulation, nationals of other Member States, stateless
    persons and refugees alike. -/
theorem ownNationalsOnly_breach (m : MemberState) (st : Status) (h : st ≠ .national m) :
    art4Breach true (ownNationalsOnly m) st = true := by
  simp [art4Breach, equalTreatment, ownNationalsOnly, h]

/-- Art. 4: a provision that does not look at nationality never infringes it. -/
theorem nationality_blind (m : MemberState) (b covered : Bool) (st : Status) :
    art4Breach covered ⟨m, fun _ => b⟩ st = false := by
  simp [art4Breach, equalTreatment]

/-! ## Equal treatment of benefits, income, facts or events (Art. 5) -/

/-- The purpose of a provision of the competent legislation that attaches legal effects to the
    receipt of a benefit or of income. -/
inductive Purpose where
  /-- A rule to prevent overlapping applied to an invalidity, old-age or survivors' benefit
      (Arts. 53 to 55): Art. 53(3) provides otherwise. -/
  | pensionOverlapRule
  /-- Any other legal effect (for example, the receipt of a pension excluding another benefit,
      or the income taken into account for a means test). -/
  | other
  deriving DecidableEq, Repr

/-- A benefit received or an income acquired, as seen by the competent Member State. -/
structure Receipt where
  /-- The State under whose legislation the benefit was acquired, or where the income was
      acquired. -/
  origin : Place
  /-- An income rather than a benefit. -/
  isIncome : Bool := false
  /-- For a benefit: equivalent to the benefit to which the competent legislation attaches the
      legal effect (an input). -/
  equivalent : Bool := true
  /-- Acquired on the basis of voluntary insurance or continued optional insurance. -/
  voluntary : Bool := false
  gross : Nat
  net : Nat
  deriving DecidableEq, Repr

/-- The receipt as an item for Art. 53(3). -/
def Receipt.item (i : Receipt) : PensionCoordination.ForeignItem :=
  { gross := i.gross, net := i.net, voluntary := i.voluntary }

/-- Art. 5(a): the provisions of the competent legislation that attach legal effects to the
    receipt of benefits or income apply to this benefit or income. Within the competent State:
    as national law provides. From another Member State: an equivalent benefit or an income is
    assimilated, except that for the rules to prevent overlapping of pensions Art. 53(3)(a) and
    (c) decide (assumption). From a third country: Art. 5 requires nothing. -/
def effectApplies (competent : MemberState) (purpose : Purpose)
    (rule : PensionCoordination.OverlapRule) (i : Receipt) : Bool :=
  (i.isIncome || i.equivalent) &&
    match i.origin with
    | .thirdCountry => false
    | .memberState s =>
      if s = competent then true
      else
        match purpose with
        | .other => true
        | .pensionOverlapRule => rule.countsForeign && !i.voluntary

/-- Art. 5(a): for purposes other than the pension overlap rules, a benefit or income acquired in
    another Member State has the same effect as one acquired in the competent State. -/
theorem assimilation (competent s : MemberState) (rule : PensionCoordination.OverlapRule)
    (i : Receipt) (hi : i.origin = .memberState s) :
    effectApplies competent .other rule i =
      effectApplies competent .other rule { i with origin := .memberState competent } := by
  by_cases h : s = competent <;> simp [effectApplies, hi, h]

/-- Art. 5(a) with Art. 53(3)(c): a pension acquired by voluntary insurance in another Member
    State is never taken into account by a rule to prevent overlapping, although Art. 5(a) alone
    would assimilate it; `PensionCoordination.taken` agrees. -/
theorem voluntary_pension_not_counted (competent s : MemberState)
    (rule : PensionCoordination.OverlapRule) (i : Receipt) (hi : i.origin = .memberState s)
    (hs : s ≠ competent) (hv : i.voluntary = true) :
    effectApplies competent .pensionOverlapRule rule i = false ∧
      effectApplies competent .other rule i = (i.isIncome || i.equivalent) ∧
      PensionCoordination.taken rule i.item = 0 := by
  refine ⟨?_, ?_, ?_⟩
  · simp [effectApplies, hi, hs, hv]
  · simp [effectApplies, hi, hs]
  · exact PensionCoordination.taken_voluntary rule i.item hv

/-- Art. 5(a) and Art. 53(3): for a pension overlap rule, the foreign benefit has an effect
    exactly when the institution takes a positive amount of it into account. -/
theorem overlap_effect_iff_taken (competent s : MemberState)
    (rule : PensionCoordination.OverlapRule) (i : Receipt) (hi : i.origin = .memberState s)
    (hs : s ≠ competent) (he : i.equivalent = true) (hn : 0 < i.net) (hg : i.net ≤ i.gross) :
    effectApplies competent .pensionOverlapRule rule i = true ↔
      0 < PensionCoordination.taken rule i.item := by
  cases hc : rule.countsForeign <;> cases hv : i.voluntary <;>
    cases ha : rule.afterDeductions <;>
      simp [effectApplies, PensionCoordination.taken, Receipt.item, hi, hs, he, hc, hv, ha] <;>
      omega

/-- Art. 5(a): Art. 5 requires nothing for a benefit or income from a third country. -/
theorem third_country_receipt (competent : MemberState) (purpose : Purpose)
    (rule : PensionCoordination.OverlapRule) (i : Receipt) (hi : i.origin = .thirdCountry) :
    effectApplies competent purpose rule i = false := by
  simp [effectApplies, hi]

/-- What the competent legislation attaches legal effects to, for Art. 5(b). -/
inductive FactKind where
  /-- A fact or event (for example a birth, an accident, the end of an activity). -/
  | factOrEvent
  /-- A period of insurance, employment, self-employment or residence. -/
  | period
  deriving DecidableEq, Repr

/-- A fact, event or period and the place where it occurred. -/
structure Fact where
  kind : FactKind
  place : Place
  deriving DecidableEq, Repr

/-- Art. 5(b): the competent Member State takes account of the fact or event as though it had
    taken place in its territory. Recital 10: periods completed under the legislation of another
    Member State are taken into account solely by aggregation (Art. 6), not by Art. 5(b).
    Recital 11: assimilation can in no way render another Member State competent; nothing here
    feeds into `applicableLegislation`. -/
def factAssimilated (f : Fact) : Bool :=
  f.kind == .factOrEvent && f.place.inMemberState

/-- Recital 10: Art. 5(b) never brings in a period, wherever completed. -/
theorem periods_not_facts (p : Place) : factAssimilated ⟨.period, p⟩ = false := by
  simp [factAssimilated]

/-- Art. 5(b): an event occurring in any Member State is taken into account. -/
theorem event_assimilated (s : MemberState) :
    factAssimilated ⟨.factOrEvent, .memberState s⟩ = true := rfl

/-- Art. 5(b): the Regulation does not require events in third countries to be taken into
    account. -/
theorem third_country_event : factAssimilated ⟨.factOrEvent, .thirdCountry⟩ = false := rfl

/-! ## Waiving of residence rules (Art. 7) -/

/-- The case of Chapter 6 of Title III in which an unemployed person resides or seeks work in
    another Member State (Art. 63). -/
inductive UnemploymentCase where
  | art64
  | art64a
  | art65
  | art65a
  /-- None of those cases. -/
  | outside
  deriving DecidableEq, Repr

/-- Art. 63: the cases in which Art. 7 applies to unemployment benefits: Arts. 64, 65 and 65a
    until 1 November 2028, Arts. 64, 64a and 65 from 2 November 2028 (Art. 91, third paragraph,
    point (2)(k)). -/
def art63Case : Version → UnemploymentCase → Bool
  | .current, .art64 | .current, .art65 | .current, .art65a => true
  | .reformed, .art64 | .reformed, .art64a | .reformed, .art65 => true
  | _, _ => false

/-- A cash benefit claimed by a person or family residing outside the State of the
    institution. -/
structure ExportCase where
  benefit : NationalBenefit
  /-- The State in which the institution responsible for providing the benefit is situated. -/
  institution : MemberState
  /-- For an unemployment benefit: the case of Chapter 6. -/
  unemploymentCase : UnemploymentCase := .outside
  /-- For an unemployment benefit: within the limits of that case (for example the period of
      Art. 64(1)(c)), an input. -/
  withinLimits : Bool := true
  /-- For an unemployment benefit: the date of the claim, which fixes the version of Art. 63
      (Art. 87b(6)). -/
  claimDate : Date := ⟨2026, 12, 12⟩
  deriving DecidableEq, Repr

/-- Art. 7: the waiving of residence rules applies on date `d`: a cash benefit to which the
    Regulation applies, unless the Regulation provides otherwise: special non-contributory cash
    benefits (Art. 70(3)) and unemployment benefits outside the cases and limits of Art. 63. -/
def art7Applies (d : Date) (c : ExportCase) : Bool :=
  c.benefit.inCash && materiallyCovered d c.benefit && !c.benefit.isSNCB &&
    (c.benefit.branch != some .unemployment ||
      (art63Case (versionOn c.claimDate) c.unemploymentCase && c.withinLimits))

/-- The places of residence of the beneficiary and of the members of the family. -/
structure Residences where
  beneficiary : Place
  family : List Place := []
  deriving DecidableEq, Repr

/-- Art. 7: residence in any Member State counts as residence in the State of the institution;
    residence in a third country is not covered by Art. 7. -/
def Place.waived (inst : MemberState) : Place → Place
  | .memberState _ => .memberState inst
  | .thirdCountry => .thirdCountry

/-- Art. 7: the residences as the institution must treat them. -/
def Residences.waived (inst : MemberState) (r : Residences) : Residences :=
  ⟨r.beneficiary.waived inst, r.family.map (Place.waived inst)⟩

/-- Art. 7: the amount payable. `national` gives the amount that the legislation of the
    institution provides according to where the beneficiary and the family reside, its residence
    rules (reduction, amendment, suspension, withdrawal or confiscation) included; everything
    else is fixed. -/
def amountPayable (d : Date) (c : ExportCase) (national : Residences → Nat)
    (r : Residences) : Nat :=
  if art7Applies d c then national (r.waived c.institution) else national r

/-- Art. 7: the beneficiary may move from one Member State to another without any change in the
    amount. -/
theorem beneficiary_move (d : Date) (c : ExportCase) (national : Residences → Nat)
    (r : Residences) (s t : MemberState) (h : art7Applies d c = true) :
    amountPayable d c national { r with beneficiary := .memberState s } =
      amountPayable d c national { r with beneficiary := .memberState t } := by
  simp [amountPayable, h, Residences.waived, Place.waived]

/-- Art. 7: nor does the residence of a member of the family in another Member State change it. -/
theorem family_move (d : Date) (c : ExportCase) (national : Residences → Nat)
    (r : Residences) (fs : List Place) (s t : MemberState) (h : art7Applies d c = true) :
    amountPayable d c national { r with family := .memberState s :: fs } =
      amountPayable d c national { r with family := .memberState t :: fs } := by
  simp [amountPayable, h, Residences.waived, Place.waived]

/-- Art. 7: a pensioner living alone in another Member State receives the amount the
    legislation provides for residence in the State of the institution. -/
theorem export_full (d : Date) (c : ExportCase) (national : Residences → Nat) (s : MemberState)
    (h : art7Applies d c = true) :
    amountPayable d c national ⟨.memberState s, []⟩ =
      national ⟨.memberState c.institution, []⟩ := by
  simp [amountPayable, h, Residences.waived, Place.waived]

/-- Art. 7: residence in a third country is outside Art. 7: the national rule applies. -/
theorem third_country_residence (d : Date) (c : ExportCase) (national : Residences → Nat) :
    amountPayable d c national ⟨.thirdCountry, []⟩ = national ⟨.thirdCountry, []⟩ := by
  unfold amountPayable
  split <;> rfl

/-- Art. 70(3): Art. 7 does not apply to special non-contributory cash benefits: the national
    residence rule applies (Art. 70(4): they are provided in the State of residence). -/
theorem sncb_not_exported (d : Date) (c : ExportCase) (national : Residences → Nat)
    (r : Residences) (h : c.benefit.isSNCB = true) :
    amountPayable d c national r = national r := by
  simp [amountPayable, art7Applies, h]

/-- Art. 7 for a benefit other than an unemployment benefit: it applies to every cash benefit
    covered by the Regulation that is not a special non-contributory cash benefit, for example a
    pension or a pre-retirement benefit (recital 33). -/
theorem art7_applies_of (d : Date) (c : ExportCase) (hc : c.benefit.inCash = true)
    (hm : materiallyCovered d c.benefit = true) (hs : c.benefit.isSNCB = false)
    (hu : c.benefit.branch ≠ some .unemployment) : art7Applies d c = true := by
  simp [art7Applies, hc, hm, hs, hu]

/-- Recital 37 and Art. 70(2): a listing in Annex X alone does not stop the export of a benefit
    that is not financed exclusively from general taxation (Art. 70(2)(b)). -/
theorem annexX_alone_exported (d : Date) (c : ExportCase) (hc : c.benefit.inCash = true)
    (hm : materiallyCovered d c.benefit = true) (hf : c.benefit.sncbFinancing = false)
    (hu : c.benefit.branch ≠ some .unemployment) : art7Applies d c = true :=
  art7_applies_of d c hc hm (by simp [NationalBenefit.isSNCB, hf]) hu

/-- Art. 63: an unemployment benefit outside the cases of Arts. 64, 64a, 65 and 65a is not
    exported under Art. 7. -/
theorem unemployment_outside (d : Date) (c : ExportCase)
    (hu : c.benefit.branch = some .unemployment) (h : c.unemploymentCase = .outside) :
    art7Applies d c = false := by
  cases hv : versionOn c.claimDate <;> simp [art7Applies, art63Case, hu, h, hv]

/-- Art. 63: the case of Art. 65a counts only for claims made before 2 November 2028, that of
    Art. 64a only for claims made from that date. -/
theorem art63_versions :
    art63Case .current .art65a = true ∧ art63Case .reformed .art65a = false ∧
      art63Case .current .art64a = false ∧ art63Case .reformed .art64a = true := by decide

/-- Art. 58(2): the supplement up to the minimum benefit is paid by the competent institution of
    the Member State of residence, throughout the period of residence in its territory. The
    supplement due from State `s` to a person residing in `residence`. -/
def supplementFrom (s residence : MemberState) (minimum : Option Nat)
    (aw : List (MemberState × Nat)) : Nat :=
  if s = residence then PensionCoordination.supplement s minimum aw else 0

/-- Art. 58: the supplement is not exported: a State in which the pensioner no longer resides
    pays none, while the pensions themselves are exported under Art. 7. -/
theorem supplement_not_exported (s residence : MemberState) (minimum : Option Nat)
    (aw : List (MemberState × Nat)) (h : s ≠ residence) :
    supplementFrom s residence minimum aw = 0 := by
  simp [supplementFrom, h]

/-! ## Other coordination instruments (Art. 8) and declarations (Art. 9) -/

/-- A provision of a social security convention. -/
structure ConventionProvision where
  /-- The convention applies between Member States and falls under the scope of the
      Regulation. -/
  betweenMemberStatesInScope : Bool := true
  /-- Entered into before the date of application of the Regulation. -/
  concludedBefore : Bool := true
  /-- More favourable to the beneficiaries. -/
  moreFavourable : Bool := false
  /-- Arising from specific historical circumstances, with an effect limited in time. -/
  historical : Bool := false
  listedInAnnexII : Bool := false
  /-- Annex II specifies that, on objective grounds, the provision cannot be extended to all
      persons to whom the Regulation applies. -/
  restrictedPersons : Bool := false
  deriving DecidableEq, Repr

/-- Art. 8(1), second sentence: the provisions that may be kept: entered into before the date of
    application, and more favourable or arising from specific historical circumstances with an
    effect limited in time. -/
def keepable (c : ConventionProvision) : Bool :=
  c.concludedBefore && (c.moreFavourable || c.historical)

/-- Art. 8(1): the provision continues to apply to a person (`personSpecified`: the person is
    among those to whom Annex II extends it). The Regulation replaces every convention between
    Member States within its scope; a provision remains applicable only if it is included in
    Annex II, and only for the persons specified where it cannot be extended to all. -/
def conventionApplies (c : ConventionProvision) (personSpecified : Bool) : Bool :=
  !c.betweenMemberStatesInScope ||
    (c.listedInAnnexII && (!c.restrictedPersons || personSpecified))

/-- Art. 8(1), third sentence: being more favourable is not enough; without inclusion in Annex II
    the provision is replaced. -/
theorem favourable_unlisted_replaced (c : ConventionProvision) (p : Bool)
    (hs : c.betweenMemberStatesInScope = true) (hl : c.listedInAnnexII = false) :
    conventionApplies c p = false := by
  simp [conventionApplies, hs, hl]

/-- Art. 8(1), last sentence: a provision listed with a restriction does not apply to persons
    outside it. -/
theorem restricted_not_extended (c : ConventionProvision)
    (hs : c.betweenMemberStatesInScope = true) (hr : c.restrictedPersons = true) :
    conventionApplies c false = false := by
  simp [conventionApplies, hs, hr]

/-- Art. 8(2): Member States may conclude new conventions with each other, based on the principles
    of the Regulation and in keeping with its spirit. -/
def newConventionPermitted (basedOnPrinciples : Bool) : Bool := basedOnPrinciples

/-- What the Member States notify to the Commission under Art. 9(1). -/
inductive Declaration where
  /-- Art. 1(l): contractual provisions included in "legislation". -/
  | contractualProvisions
  /-- Art. 3: the legislation and schemes. -/
  | legislationAndSchemes
  /-- Art. 8(2): the conventions entered into. -/
  | conventions
  /-- Art. 58: the minimum benefits. -/
  | minimumBenefits
  /-- Art. 65a(1): the lack of an insurance system (until 1 November 2028). -/
  | noInsuranceSystem65a
  deriving DecidableEq, Repr

/-- Art. 9(1): the subject must be notified in the given version (Art. 91, third paragraph,
    point (2)(c)). -/
def notifiable : Version → Declaration → Bool
  | .reformed, .noInsuranceSystem65a => false
  | _, _ => true

/-- A notification to the Commission. -/
structure Notification where
  subjects : List Declaration
  /-- Art. 9(1): it indicates the date from which the Regulation applies to the schemes
      specified. -/
  statesDate : Bool
  deriving DecidableEq, Repr

/-- Art. 9(1): the notification on date `d` concerns subjects to be notified and states the date
    of application. -/
def notificationInOrder (d : Date) (n : Notification) : Bool :=
  n.statesDate && n.subjects.all (notifiable (versionOn d))

/-- Art. 9(2): the notifications are submitted every year: one is due in `year` if the last one
    was submitted in an earlier year. -/
def notificationDue (lastYear year : Nat) : Bool := decide (lastYear < year)

/-! ## Prevention of overlapping of benefits (Art. 10) -/

/-- A right to a benefit, with the period of insurance on which it rests. -/
structure Right where
  state : MemberState
  branch : SecurityBranch
  /-- The person on whose periods the right rests (an identifier). -/
  insured : Nat
  /-- The period, in months: from `fromMonth` included to `toMonth` excluded. -/
  fromMonth : Nat
  toMonth : Nat
  /-- The period is one of compulsory insurance. -/
  compulsory : Bool
  /-- The right is conferred or maintained by the Regulation: it would not exist under national
      law alone (an input). -/
  byRegulation : Bool
  deriving DecidableEq, Repr

/-- The two rights rest on (partly) the same period. -/
def samePeriod (a b : Right) : Bool :=
  decide (a.fromMonth < b.toMonth) && decide (b.fromMonth < a.toMonth)

/-- Art. 10: the Regulation neither confers nor maintains both rights: benefits of the same kind
    (the same branch and the periods of the same person, assumption) for the same period of
    compulsory insurance, one of them resting on the Regulation. "Unless otherwise specified":
    the special rules are not modelled here. In particular, two pensions resting on the same
    months of compulsory insurance completed under two legislations (coinciding periods) are
    flagged; Art. 12(3) to (5) of Regulation 987/2009 give no rule for two compulsory periods
    (`PensionProcedure.takenIntoAccountBy` returns `none`), and whether Chapter 5 of Title III
    (Arts. 52 to 55) is "otherwise specified" for that case is left open. -/
def overlapBarred (a b : Right) : Bool :=
  a.branch == b.branch && a.insured == b.insured && a.compulsory && b.compulsory &&
    samePeriod a b && (a.byRegulation || b.byRegulation)

private theorem beq_symm {α : Type} [DecidableEq α] (x y : α) : (x == y) = (y == x) := by
  by_cases h : x = y
  · subst h; rfl
  · rw [beq_eq_false_iff_ne.mpr h, beq_eq_false_iff_ne.mpr (Ne.symm h)]

/-- Art. 10: the rule is symmetric. -/
theorem overlapBarred_comm (a b : Right) : overlapBarred a b = overlapBarred b a := by
  unfold overlapBarred samePeriod
  rw [beq_symm a.branch, beq_symm a.insured]
  cases (b.branch == a.branch) <;> cases (b.insured == a.insured) <;> cases a.compulsory <;>
    cases b.compulsory <;> cases decide (a.fromMonth < b.toMonth) <;>
    cases decide (b.fromMonth < a.toMonth) <;> cases a.byRegulation <;>
    cases b.byRegulation <;> rfl

/-- Art. 10: a benefit acquired by voluntary or optional continued insurance (Art. 14(3)) is
    outside Art. 10. Art. 53(3)(c) keeps it out of the rules to prevent overlapping, and Art. 43
    of Regulation 987/2009 adds it to the pro rata benefit. -/
theorem voluntary_outside_art10 (a b : Right) (h : a.compulsory = false)
    (rule : PensionCoordination.OverlapRule) (i : PensionCoordination.ForeignItem)
    (hi : i.voluntary = true) (t own tot v : Nat) :
    overlapBarred a b = false ∧ PensionCoordination.taken rule i = 0 ∧
      proRata t own tot ≤ PensionProcedure.proRataWithVoluntary t own tot v :=
  ⟨by simp [overlapBarred, h], PensionCoordination.taken_voluntary rule i hi,
    PensionProcedure.proRata_le_withVoluntary t own tot v⟩

/-- Art. 10: benefits resting on successive periods (for example the pro rata benefits of two
    Member States, each on its own periods) are never barred. -/
theorem successive_periods (a b : Right) (h : a.toMonth ≤ b.fromMonth) :
    overlapBarred a b = false := by
  have : ¬ b.fromMonth < a.toMonth := by omega
  simp [overlapBarred, samePeriod, this]

/-- Art. 10: two rights under national law alone are outside it: the Regulation neither confers
    nor maintains them (national rules to prevent overlapping may still apply). -/
theorem national_rights_outside (a b : Right) (ha : a.byRegulation = false)
    (hb : b.byRegulation = false) : overlapBarred a b = false := by
  simp [overlapBarred, ha, hb]

/-- Art. 10: an own pension and a survivor's pension rest on the periods of different persons. -/
theorem different_person_outside (a b : Right) (h : a.insured ≠ b.insured) :
    overlapBarred a b = false := by
  simp [overlapBarred, h]

/-! ## Voluntary insurance or optional continued insurance (Art. 14) -/

/-- A condition for admission to voluntary or optional continued insurance under the legislation
    of the scheme. -/
inductive AdmissionCondition where
  | none
  /-- Residence in the Member State of the scheme. -/
  | residence
  /-- A previous activity as an employed or self-employed person, the last one, in that Member
      State. -/
  | previousActivity
  /-- A minimum period, in months, of insurance, employment, self-employment or residence
      (Art. 6: "the access to ... voluntary insurance"). -/
  | minimumPeriods (months : Nat)
  deriving DecidableEq, Repr

/-- A person who wishes to join the voluntary or optional continued insurance scheme of a Member
    State for a branch. -/
structure VoluntaryClaim where
  /-- The situation that determines the applicable legislation under Title II. -/
  situation : Situation
  /-- The Member State of the scheme. -/
  scheme : MemberState
  branch : SecurityBranch
  /-- The person is compulsorily insured for the branch under the legislation designated by
      Title II (assumption: an input). -/
  compulsorilyInsured : Bool
  /-- Art. 14(1): in the Member State of the scheme only a voluntary scheme exists for the
      branch. -/
  onlyVoluntaryScheme : Bool := false
  /-- The Member States to whose legislation the person has been subject, at some stage, because
      or as a consequence of an activity as an employed or self-employed person. -/
  activityStates : List MemberState := []
  /-- The Member State of the last activity as an employed or self-employed person. -/
  lastActivity : Option MemberState := none
  /-- Art. 14(3): the legislation of the scheme explicitly or implicitly allows such
      overlapping. -/
  overlapAllowed : Bool := false
  /-- Art. 14(2): a voluntary scheme of another Member State already joined for the branch. -/
  otherVoluntaryScheme : Option MemberState := none
  condition : AdmissionCondition := .none
  /-- The periods completed under each legislation, in months. -/
  periods : List Nat := []
  deriving Repr

/-- The Member State in which the person is compulsorily insured, if any: that of the legislation
    designated by Title II (Art. 11(1)). -/
def VoluntaryClaim.compulsoryState (c : VoluntaryClaim) : Option MemberState :=
  if c.compulsorilyInsured then some (applicableLegislation c.situation) else none

/-- The person has been subject to the legislation of the scheme's State because of an
    activity. -/
def VoluntaryClaim.formerlyActive (c : VoluntaryClaim) : Bool :=
  c.activityStates.contains c.scheme

/-- Art. 14(1) to (3): the Regulation allows the person to join the scheme.
    (1) Where only a voluntary scheme exists for the branch in that State, Arts. 11 to 13 apply:
    only the State whose legislation is applicable. Otherwise they do not apply, and:
    (2) compulsory insurance in a Member State excludes voluntary insurance in another;
    (3) except for invalidity, old-age and survivors' benefits, where the person has been subject
    to the legislation of the scheme because of an activity and that legislation allows the
    overlapping; (2), second sentence: otherwise, only one voluntary scheme for a branch.
    Compulsory insurance in the scheme's own State is left to its legislation. -/
def art14Permits (c : VoluntaryClaim) : Bool :=
  if c.onlyVoluntaryScheme then applicableLegislation c.situation == c.scheme
  else
    match c.compulsoryState with
    | some s =>
      s == c.scheme || (c.branch.isPension && c.formerlyActive && c.overlapAllowed)
    | none =>
      match c.otherVoluntaryScheme with
      | some o => o == c.scheme
      | none => true

/-- The admission condition of the scheme's legislation, with Art. 5(b) restricted by
    Art. 14(4): residence in, or an activity in, another Member State counts as residence or
    activity in the scheme's State only for a person who has been subject to its legislation
    because of an activity. A minimum period is met with the periods of every Member State
    (Art. 6), which Art. 14(4) does not restrict. -/
def admissionMet (c : VoluntaryClaim) : Bool :=
  match c.condition with
  | .none => true
  | .residence => c.situation.residence == c.scheme || c.formerlyActive
  | .previousActivity =>
    c.lastActivity == some c.scheme || (c.formerlyActive && c.lastActivity.isSome)
  | .minimumPeriods m => decide (m ≤ total c.periods)

/-- Arts. 14 and 6: the person may join the scheme, as far as the Regulation is concerned. -/
def mayJoin (c : VoluntaryClaim) : Bool := art14Permits c && admissionMet c

/-- Art. 14(2): compulsory insurance in one Member State excludes voluntary insurance in another
    for a branch other than invalidity, old age and survivors. -/
theorem compulsory_excludes_voluntary (c : VoluntaryClaim) (s : MemberState)
    (h1 : c.onlyVoluntaryScheme = false) (hc : c.compulsoryState = some s) (hs : s ≠ c.scheme)
    (hb : c.branch.isPension = false) : art14Permits c = false := by
  simp [art14Permits, h1, hc, hs, hb]

/-- Art. 14(3): a person compulsorily insured elsewhere may join the voluntary pension scheme of a
    Member State where he or she once worked, if its legislation allows the overlapping. -/
theorem pension_exception (c : VoluntaryClaim) (s : MemberState)
    (h1 : c.onlyVoluntaryScheme = false) (hc : c.compulsoryState = some s)
    (hb : c.branch.isPension = true) (ha : c.formerlyActive = true)
    (ho : c.overlapAllowed = true) : art14Permits c = true := by
  simp [art14Permits, h1, hc, hb, ha, ho]

/-- Art. 14(3): without a past activity under that legislation, the exception does not apply. -/
theorem pension_exception_needs_activity (c : VoluntaryClaim) (s : MemberState)
    (h1 : c.onlyVoluntaryScheme = false) (hc : c.compulsoryState = some s) (hs : s ≠ c.scheme)
    (ha : c.formerlyActive = false) : art14Permits c = false := by
  simp [art14Permits, h1, hc, hs, ha]

/-- Art. 14(2), second sentence: a person not compulsorily insured who has joined the voluntary
    scheme of one Member State for a branch may not join that of another. -/
theorem single_choice (c : VoluntaryClaim) (o : MemberState) (h1 : c.onlyVoluntaryScheme = false)
    (hc : c.compulsorilyInsured = false) (ho : c.otherVoluntaryScheme = some o)
    (hs : o ≠ c.scheme) : art14Permits c = false := by
  simp [art14Permits, VoluntaryClaim.compulsoryState, h1, hc, ho, hs]

/-- Art. 14(1): where only a voluntary scheme exists, the person may join it exactly when the
    legislation of that State is applicable under Title II. -/
theorem only_voluntary_title_II (c : VoluntaryClaim) (h : c.onlyVoluntaryScheme = true) :
    art14Permits c = true ↔ applicableLegislation c.situation = c.scheme := by
  simp [art14Permits, h]

/-- Arts. 14(1) and 11(1): two such schemes for the same situation can only be in one Member
    State. -/
theorem only_voluntary_single (c d : VoluntaryClaim) (hs : c.situation = d.situation)
    (hc : c.onlyVoluntaryScheme = true) (hd : d.onlyVoluntaryScheme = true)
    (pc : art14Permits c = true) (pd : art14Permits d = true) : c.scheme = d.scheme := by
  rw [only_voluntary_title_II c hc] at pc
  rw [only_voluntary_title_II d hd] at pd
  exact single_legislation c.situation c.scheme d.scheme pc (hs ▸ pd)

/-- Art. 14(4): residence in another Member State does not satisfy a residence condition for a
    person who has never been subject to the scheme's legislation because of an activity. -/
theorem residence_needs_former_activity (c : VoluntaryClaim) (hc : c.condition = .residence)
    (hr : c.situation.residence ≠ c.scheme) (ha : c.formerlyActive = false) :
    admissionMet c = false := by
  simp [admissionMet, hc, hr, ha]

/-- Art. 14(4) with Art. 5(b): for a former worker under that legislation, residence in any
    Member State satisfies it. -/
theorem residence_assimilated (c : VoluntaryClaim) (hc : c.condition = .residence)
    (ha : c.formerlyActive = true) : admissionMet c = true := by
  simp [admissionMet, hc, ha]

/-- Art. 6: a minimum-period condition for admission is met with the periods of every Member
    State, even for a person who never worked under the scheme's legislation (Art. 14(4)
    restricts Art. 5(b) only). -/
theorem periods_aggregated (c : VoluntaryClaim) (m : Nat) (hc : c.condition = .minimumPeriods m)
    (h : m ≤ total c.periods) : admissionMet c = true := by
  simp [admissionMet, hc, h]

/-! ## Pre-retirement benefits (Art. 1(x) and Art. 66) -/

/-- The features of a cash benefit that Art. 1(x) uses. -/
structure CashBenefitFeatures where
  /-- An unemployment benefit. -/
  unemploymentBenefit : Bool := false
  /-- Provided from a specified age. -/
  fromSpecifiedAge : Bool
  /-- To workers who have reduced, ceased or suspended their remunerative activities. -/
  afterReducedActivity : Bool
  /-- Until the age at which they qualify for an old-age pension or an early retirement
      pension. -/
  untilPensionAge : Bool
  /-- Receipt conditional on being available to the employment services. -/
  availabilityRequired : Bool := false
  /-- Provided before the normal pension entitlement age. -/
  beforeNormalAge : Bool
  /-- Continues once that age is reached, or is replaced by another old-age benefit. -/
  continuesAsOldAge : Bool
  deriving DecidableEq, Repr

/-- Art. 1(x): an early old-age benefit. -/
def CashBenefitFeatures.isEarlyOldAge (f : CashBenefitFeatures) : Bool :=
  f.beforeNormalAge && f.continuesAsOldAge

/-- Art. 1(x): a pre-retirement benefit: a cash benefit, other than an unemployment benefit or an
    early old-age benefit, provided from a specified age to workers who have reduced, ceased or
    suspended their activities until pension age, not conditional on availability to the
    employment services. -/
def CashBenefitFeatures.isPreRetirement (f : CashBenefitFeatures) : Bool :=
  !f.unemploymentBenefit && !f.isEarlyOldAge && f.fromSpecifiedAge && f.afterReducedActivity &&
    f.untilPensionAge && !f.availabilityRequired

/-- Art. 1(x): a benefit is never both a pre-retirement and an early old-age benefit; the second
    is an old-age benefit, to which Art. 6 applies. -/
theorem preRetirement_not_earlyOldAge (f : CashBenefitFeatures) (h : f.isPreRetirement = true) :
    f.isEarlyOldAge = false := by
  simp only [CashBenefitFeatures.isPreRetirement, Bool.and_eq_true, Bool.not_eq_true'] at h
  exact h.1.1.1.1.2

/-- Art. 1(x): a benefit conditional on availability to the employment services is not a
    pre-retirement benefit. -/
theorem availability_not_preRetirement (f : CashBenefitFeatures)
    (h : f.availabilityRequired = true) : f.isPreRetirement = false := by
  simp [CashBenefitFeatures.isPreRetirement, h]

/-- The kind of periods on which a pre-retirement benefit is conditional. -/
inductive PeriodType where
  | insurance
  | employment
  | selfEmployment
  | residence
  deriving DecidableEq, Repr

/-- The readings of Art. 66 for a condition of periods of residence. -/
inductive Art66Reading where
  /-- Art. 6 is excluded for periods of insurance, employment or self-employment only (the
      text; default). -/
  | literal
  /-- Art. 6 is excluded for every condition of periods (recital 33). -/
  | recital33
  deriving DecidableEq, Repr

/-- Art. 66: Art. 6 does not apply. -/
def aggregationExcluded : Art66Reading → PeriodType → Bool
  | .literal, .residence => false
  | _, _ => true

/-- Art. 66 with Art. 6: a condition of `minimum` months for a pre-retirement benefit, with `own`
    months under the applicable legislation and `foreign` months elsewhere. -/
def preRetirementQualifies (r : Art66Reading) (t : PeriodType) (minimum own foreign : Nat) :
    Bool :=
  if aggregationExcluded r t then decide (minimum ≤ own) else decide (minimum ≤ own + foreign)

/-- Art. 66: periods completed elsewhere never help with a condition of periods of insurance,
    employment or self-employment, and Art. 5(b) cannot bring them in either (recital 10). -/
theorem foreign_periods_irrelevant (r : Art66Reading) (t : PeriodType) (hr : t ≠ .residence)
    (minimum own foreign foreign' : Nat) (p : Place) :
    preRetirementQualifies r t minimum own foreign =
        preRetirementQualifies r t minimum own foreign' ∧
      factAssimilated ⟨.period, p⟩ = false := by
  refine ⟨?_, periods_not_facts p⟩
  cases r <;> cases t <;> simp_all [preRetirementQualifies, aggregationExcluded]

/-- Art. 66 against Art. 6: the same periods that satisfy a condition for an old-age benefit by
    aggregation (5 years in one State, 10 in another, 10 years required) do not satisfy it for a
    pre-retirement benefit. -/
theorem art66_contrast :
    qualifiesWithAggregation 120
        [⟨.FR, 60, none, 0⟩, ⟨.DE, 120, none, 0⟩] = true ∧
      preRetirementQualifies .literal .insurance 120 60 120 = false := by decide

/-- Art. 66: the two readings differ only for a condition of periods of residence. -/
theorem art66_readings_differ :
    preRetirementQualifies .literal .residence 120 60 120 = true ∧
      preRetirementQualifies .recital33 .residence 120 60 120 = false := by decide

/-! ## Transitional provisions (Art. 87) -/

/-- Art. 91, second paragraph: the Regulation applies from 1 May 2010. -/
def generalApplication : Date := ⟨2010, 5, 1⟩

/-- Art. 87(1) and (3), and Art. 87b(1) and (3): the date from which a right exists. A right is
    acquired even for a contingency before the date of application, but not for the period before
    it. `application` is the date of application in the Member State concerned (or, for
    Art. 87b, of the provision concerned). -/
def rightsFrom (application contingency : Date) : Date :=
  if contingency.toDays < application.toDays then application else contingency

/-- Art. 87(1): no rights for the period before the date of application. -/
theorem rightsFrom_ge (a d : Date) : a.toDays ≤ (rightsFrom a d).toDays := by
  unfold rightsFrom
  split <;> omega

/-- Art. 87(3): a contingency before the date of application gives a right from that date. -/
theorem contingency_before (a d : Date) (h : d.toDays < a.toDays) : rightsFrom a d = a := by
  simp [rightsFrom, h]

/-- Art. 87(1) and (3): from the date of application, the date of the contingency is kept. -/
theorem rightsFrom_after (a d : Date) (h : a.toDays ≤ d.toDays) : rightsFrom a d = d := by
  unfold rightsFrom
  split
  · omega
  · rfl

/-- A period completed under the legislation of a Member State, with its start date. -/
structure DatedPeriod where
  state : MemberState
  start : Date
  months : Nat
  deriving DecidableEq, Repr

/-- Art. 87(2) and Art. 87b(2): the months taken into consideration: all of them, before the date
    of application or after it. -/
def countedMonths : List DatedPeriod → Nat
  | [] => 0
  | p :: ps => p.months + countedMonths ps

/-- The months that a rule ignoring the periods before the date of application would count. -/
def monthsFrom (application : Date) : List DatedPeriod → Nat
  | [] => 0
  | p :: ps =>
    (if application.toDays ≤ p.start.toDays then p.months else 0) + monthsFrom application ps

/-- Art. 87(2): the start date of a period never matters. -/
theorem counted_date_irrelevant (p : DatedPeriod) (d : Date) (ps : List DatedPeriod) :
    countedMonths ({ p with start := d } :: ps) = countedMonths (p :: ps) := rfl

/-- Art. 87(2): taking the earlier periods into consideration never counts less. -/
theorem monthsFrom_le (a : Date) (ps : List DatedPeriod) : monthsFrom a ps ≤ countedMonths ps := by
  induction ps with
  | nil => simp [monthsFrom, countedMonths]
  | cons p ps ih =>
    simp only [monthsFrom, countedMonths]
    split <;> omega

/-- Art. 87(4) and (5): what a request concerns. -/
inductive Prior where
  /-- Art. 87(4): a benefit not awarded by reason of nationality or place of residence. -/
  | notAwarded
  /-- Art. 87(4): a benefit suspended by reason of nationality or place of residence. -/
  | suspended
  /-- Art. 87(5): a pension provided before the date of application, to be reviewed. -/
  | pensionProvided
  /-- None of these. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 87(4) to (7): a request by the person concerned. -/
structure Request where
  prior : Prior
  /-- Art. 87(4): the rights for which benefits were previously provided gave rise to a lump-sum
      payment. -/
  lumpSum : Bool := false
  /-- The date the request was submitted. -/
  lodged : Date
  /-- Art. 87(7): an earlier date of effect under more favourable provisions of the legislation
      of a Member State. -/
  nationalEarlier : Option Date := none
  deriving DecidableEq, Repr

/-- Art. 87(4) and (5): the request opens an award, a resumption or a review. -/
def Request.eligible (r : Request) : Bool :=
  match r.prior with
  | .notAwarded | .suspended => !r.lumpSum
  | .pensionProvided => true
  | .other => false

/-- Art. 87(6): the last day of the two years from the date of application (Regulation 1182/71,
    Art. 3), with the public holidays `hol`. -/
def requestDeadline (hol : List Date) (application : Date) : Date :=
  Reg1182_71.periodEndDate hol application (.years 2)

/-- Art. 87(6): the request is submitted within two years. -/
def Request.timely (hol : List Date) (application : Date) (r : Request) : Bool :=
  decide (r.lodged.toDays ≤ (requestDeadline hol application).toDays)

/-- Art. 87(6) and (7): the effect of a request. -/
structure Effect where
  /-- The date from which the rights have effect. -/
  from_ : Date
  /-- The legislation of a Member State on forfeiture or limitation of rights may be invoked. -/
  forfeitureMayApply : Bool
  deriving DecidableEq, Repr

/-- Art. 87(7): the date of effect of a late request: the date of the request, or an earlier
    date under more favourable national provisions, never before the date of application. -/
def lateFrom (application : Date) (r : Request) : Date :=
  match r.nationalEarlier with
  | some d => if d.toDays < r.lodged.toDays then rightsFrom application d else r.lodged
  | none => r.lodged

/-- Art. 87(4) to (7): the effect of a request, if it opens one. -/
def effect (hol : List Date) (application : Date) (r : Request) : Option Effect :=
  if !r.eligible then none
  else if r.timely hol application then some ⟨application, false⟩
  else some ⟨lateFrom application r, true⟩

/-- Art. 87(4): a lump-sum payment of the earlier rights excludes award or resumption. -/
theorem lumpSum_excluded (hol : List Date) (a : Date) (r : Request)
    (hp : r.prior = .notAwarded ∨ r.prior = .suspended) (hl : r.lumpSum = true) :
    effect hol a r = none := by
  rcases hp with hp | hp <;> simp [effect, Request.eligible, hp, hl]

/-- Art. 87(5): the review of a pension is not subject to the lump-sum condition. -/
theorem review_eligible (r : Request) (hp : r.prior = .pensionProvided) : r.eligible = true := by
  simp [Request.eligible, hp]

/-- Art. 87(6): a request within two years has effect from the date of application, and national
    forfeiture or limitation rules may not be invoked. -/
theorem timely_effect (hol : List Date) (a : Date) (r : Request) (he : r.eligible = true)
    (ht : r.timely hol a = true) : effect hol a r = some ⟨a, false⟩ := by
  simp [effect, he, ht]

/-- Art. 87(7): a later request has effect from its date (or an earlier national date), and the
    rights must not be forfeited or time-barred. -/
theorem late_effect (hol : List Date) (a : Date) (r : Request) (he : r.eligible = true)
    (ht : r.timely hol a = false) : effect hol a r = some ⟨lateFrom a r, true⟩ := by
  simp [effect, he, ht]

/-- Art. 87(7): more favourable national provisions can only bring the date forward. -/
theorem lateFrom_le_lodged (a : Date) (r : Request) (h : a.toDays ≤ r.lodged.toDays) :
    (lateFrom a r).toDays ≤ r.lodged.toDays := by
  unfold lateFrom
  split
  · split
    · rename_i d _ hd
      unfold rightsFrom
      split <;> omega
    · omega
  · omega

/-- Art. 87(7) with Art. 87(1): never before the date of application. -/
theorem lateFrom_ge (a : Date) (r : Request) (h : a.toDays ≤ r.lodged.toDays) :
    a.toDays ≤ (lateFrom a r).toDays := by
  unfold lateFrom
  split
  · split
    · exact rightsFrom_ge _ _
    · exact h
  · exact h

/-- Art. 87(6) and (7): a timely request never has a later effect than a late one would. -/
theorem timely_not_later (hol : List Date) (a : Date) (r : Request) (he : r.eligible = true)
    (h : a.toDays ≤ r.lodged.toDays) (e : Effect) (hr : effect hol a r = some e) :
    a.toDays ≤ e.from_.toDays := by
  unfold effect at hr
  simp only [he, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hr
  split at hr
  · cases hr; exact Nat.le_refl _
  · cases hr; exact lateFrom_ge a r h

/-- Art. 87(6): timeliness is monotone. -/
theorem timely_mono (hol : List Date) (a : Date) (r s : Request)
    (hrs : r.lodged.toDays ≤ s.lodged.toDays) (hs : s.timely hol a = true) :
    r.timely hol a = true := by
  simp only [Request.timely, decide_eq_true_eq] at *
  omega

/-- Art. 87(9): Art. 55 applies only to pensions not subject to Art. 46c of Regulation (EEC)
    No 1408/71 on the date of application. The part of a benefit of a different kind or income
    taken into account under Art. 55 (`PensionCoordination.takenDifferentKind`); `none` where
    Art. 46c of 1408/71 continues to govern (not modelled). -/
def differentKindTaken (subjectTo46c : Bool) (r : PensionCoordination.DivisorReading)
    (bs : List PensionCoordination.SubjectBenefit) (b : PensionCoordination.SubjectBenefit)
    (x : Nat) : Option Nat :=
  if subjectTo46c then none else some (PensionCoordination.takenDifferentKind r bs b x)

/-- Art. 87(10): the second sentences of Art. 65(2) and (3) (in the text of 2004) apply to
    Luxembourg from the date it chooses, at the latest two years after the date of
    application. -/
def luxembourgArt65Applies (application d : Date) (chosen : Option Date) : Bool :=
  (match chosen with
   | some e => decide (e.toDays ≤ d.toDays)
   | none => false) ||
    decide ((application.addMonths 24).toDays ≤ d.toDays)

/-- Art. 87(10a): the Member States whose entries in Annex III cease to have effect. -/
def annexIIICeasing : List MemberState := [.EE, .ES, .IT, .LT, .HU, .NL]

/-- Art. 87(10a): the entry of the Member State in Annex III has ceased to have effect on `d`,
    four years after the date of application. -/
def annexIIIEntryCeased (application d : Date) (s : MemberState) : Bool :=
  annexIIICeasing.contains s && decide ((application.addMonths 48).toDays ≤ d.toDays)

/-! ### Transitional periods for the applicable legislation (Arts. 87(8), 87a(1), 87b(4)) -/

/-- A transitional period: the legislation applicable under the previous rules continues to
    apply while the relevant situation remains unchanged, until a last day at the latest, unless
    the person requests otherwise. -/
structure Transition where
  /-- The Member State whose legislation applied under the previous rules. -/
  previous : MemberState
  /-- The Member State whose legislation applies under the rules now in application. -/
  current : MemberState
  /-- The last day on which the previous legislation may continue to apply. -/
  lastDay : Date
  /-- The date on which the relevant situation changed, if it did. -/
  changedOn : Option Date := none
  /-- The date from which the person's request takes effect, if one was made. -/
  requestFrom : Option Date := none
  deriving DecidableEq, Repr

/-- The previous legislation still applies on `d`. -/
def Transition.previousApplies (t : Transition) (d : Date) : Bool :=
  decide (d.toDays ≤ t.lastDay.toDays) &&
    (match t.changedOn with
     | some c => decide (d.toDays < c.toDays)
     | none => true) &&
    (match t.requestFrom with
     | some q => decide (d.toDays < q.toDays)
     | none => true)

/-- The Member State whose legislation applies on `d` (Art. 11(1): a single one). -/
def Transition.legislationOn (t : Transition) (d : Date) : MemberState :=
  if t.previousApplies d then t.previous else t.current

/-- The transitional period never extends beyond its last day. -/
theorem after_lastDay (t : Transition) (d : Date) (h : t.lastDay.toDays < d.toDays) :
    t.legislationOn d = t.current := by
  have : ¬ d.toDays ≤ t.lastDay.toDays := by omega
  simp [Transition.legislationOn, Transition.previousApplies, this]

/-- A request ends the transitional period from its date of effect. -/
theorem request_ends (t : Transition) (d q : Date) (hq : t.requestFrom = some q)
    (h : q.toDays ≤ d.toDays) : t.legislationOn d = t.current := by
  have : ¬ d.toDays < q.toDays := by omega
  simp [Transition.legislationOn, Transition.previousApplies, hq, this]

/-- A change in the relevant situation ends it. -/
theorem change_ends (t : Transition) (d c : Date) (hc : t.changedOn = some c)
    (h : c.toDays ≤ d.toDays) : t.legislationOn d = t.current := by
  have : ¬ d.toDays < c.toDays := by omega
  simp [Transition.legislationOn, Transition.previousApplies, hc, this]

/-- Without change or request, the previous legislation applies until the last day. -/
theorem previous_until_lastDay (t : Transition) (d : Date) (hc : t.changedOn = none)
    (hr : t.requestFrom = none) (h : d.toDays ≤ t.lastDay.toDays) :
    t.legislationOn d = t.previous := by
  simp [Transition.legislationOn, Transition.previousApplies, hc, hr, h]

/-- The first day of the month following that of `d`. -/
def firstDayOfNextMonth (d : Date) : Date :=
  EuLaw.Institutions.OfficialJournal.firstDayOfNthMonthFollowing d 1

/-- Art. 87(8): the last day of the three months after the date of application (Regulation
    1182/71, Art. 3), with the public holidays `hol`. -/
def request87_8Deadline (hol : List Date) (application : Date) : Date :=
  Reg1182_71.periodEndDate hol application (.months 3)

/-- Art. 87(8): the date from which a request to be subject to the legislation applicable under
    this Regulation takes effect: the date of application if submitted within three months
    (assumption), otherwise the first day of the following month. -/
def request87_8From (hol : List Date) (application lodged : Date) : Date :=
  if lodged.toDays ≤ (request87_8Deadline hol application).toDays then application
  else firstDayOfNextMonth lodged

/-- Art. 87(8): the legislation determined under Title II of Regulation 1408/71 continues to apply
    for no longer than 10 years from the date of application. -/
def lastDay87_8 (application : Date) : Date := application.addMonths 120

/-- Art. 87(8): the transitional period after the date of application of the Regulation. -/
def transition87_8 (hol : List Date) (application : Date) (previous current : MemberState)
    (changedOn request : Option Date) : Transition :=
  { previous, current, lastDay := lastDay87_8 application, changedOn,
    requestFrom := request.map (request87_8From hol application) }

/-- Art. 87(8): a request within the three months takes effect from the date of application. -/
theorem request87_8_timely (hol : List Date) (a l : Date)
    (h : l.toDays ≤ (request87_8Deadline hol a).toDays) : request87_8From hol a l = a := by
  simp [request87_8From, h]

/-! ### Art. 87a: Regulation (EU) No 465/2012 -/

/-- Publication of Regulation 465/2012 (OJ L 149, 8.6.2012). -/
def publication465 : Date := ⟨2012, 6, 8⟩

/-- Art. 3 of Regulation 465/2012: entry into force on the twentieth day following that of its
    publication. -/
def entryIntoForce465 : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publication465 (some .twentiethDay)

/-- 28 June 2012, the date named in Art. 87a(1). -/
theorem entryIntoForce465_eq : entryIntoForce465 = ⟨2012, 6, 28⟩ := by decide

/-- Art. 87a(1): requests submitted by 29 September 2012 take effect on 28 June 2012; later
    requests on the first day of the month following their submission. -/
def request87aFrom (lodged : Date) : Date :=
  if lodged.toDays ≤ (⟨2012, 9, 29⟩ : Date).toDays then ⟨2012, 6, 28⟩
  else firstDayOfNextMonth lodged

/-- Art. 87a(1): no longer than 10 years from the entry into force of Regulation 465/2012. -/
def lastDay87a : Date := entryIntoForce465.addMonths 120

/-- Art. 87a(1): the transitional period. -/
def transition87a (previous current : MemberState) (changedOn request : Option Date) :
    Transition :=
  { previous, current, lastDay := lastDay87a, changedOn, requestFrom := request.map request87aFrom }

/-! ### Art. 87b: Regulation (EU) 2026/2359 -/

/-- Art. 87b(4), second subparagraph: requests submitted on or before 2 January 2029 are deemed
    submitted on 2 November 2028; later ones on the first day of the month following their
    submission. The transitional period ends from that date (assumption). -/
def request87bFrom (lodged : Date) : Date :=
  if lodged.toDays ≤ (⟨2029, 1, 2⟩ : Date).toDays then reformDate else firstDayOfNextMonth lodged

/-- Art. 87b(4), first subparagraph: the transitional period ends in any event on 2 November
    2036. -/
def lastDay87b : Date := ⟨2036, 11, 2⟩

/-- 2 November 2036 is also the end of eight years from 2 November 2028. -/
theorem lastDay87b_eight_years : reformDate.addMonths 96 = lastDay87b := by decide

/-- Art. 87b(4): the transitional period for the legislation applicable before 2 November 2028
    (not for Art. 12, see `postingKeepsSending`). -/
def transition87b (previous current : MemberState) (changedOn request : Option Date) :
    Transition :=
  { previous, current, lastDay := lastDay87b, changedOn, requestFrom := request.map request87bFrom }

/-- Art. 87b(4): an early request takes effect on 2 November 2028, so the new rules then apply
    from their first day. -/
theorem request87b_early (l : Date) (h : l.toDays ≤ (⟨2029, 1, 2⟩ : Date).toDays) :
    request87bFrom l = reformDate := by
  simp [request87bFrom, h]

/-- Art. 87b(4), third subparagraph: the version of Art. 12 for a posting, by the date on which
    the person was sent or went to pursue the activity: the version before 1 November 2026 for
    postings begun before 2 November 2028. -/
def art12Version (postingStart : Date) : Version := versionOn postingStart

/-- Art. 87b(4), third subparagraph: the posting keeps the person under the legislation of the
    sending State. -/
def postingKeepsSending (postingStart : Date) (p : Posting) : Bool :=
  postingQualifies (art12Version postingStart) p

/-- Art. 87b(4), third subparagraph: a posting begun before 2 November 2028 stays under the old
    Art. 12 on every later date. -/
theorem posting_begun_before (start : Date) (p : Posting) (h : ¬ reformDate ≤ start) :
    postingKeepsSending start p = postingQualifiesCurrent p := by
  simp [postingKeepsSending, art12Version, versionOn, h, postingQualifies]

/-- Art. 87b(5): Chapter 1 of Title III in its version before 1 November 2026 continues to apply
    to long-term care benefits applied for before 2 November 2028. -/
def ltcVersion (application : Date) : Version := versionOn application

/-- Art. 91, fourth and fifth paragraphs: the last day of application of the old Arts. 65 and 65a
    for persons for whom Luxembourg was the competent State during their last activity:
    2 November 2031, or 2 November 2033 if Luxembourg notifies a prolongation. -/
def luxembourgLastDay (prolonged : Bool) : Date :=
  if prolonged then ⟨2033, 11, 2⟩ else ⟨2031, 11, 2⟩

/-- Art. 87b(6): the version of Chapter 6 of Title III that applies to an unemployment benefit,
    by the date of the claim: the old version for claims before the relevant date of application
    (Art. 91, third, fourth and fifth paragraphs). `art65` marks the provisions concerned by the
    Luxembourg rule (Arts. 65 and 65a). -/
def unemploymentVersion (claim : Date) (lastCompetent : MemberState) (prolonged art65 : Bool) :
    Version :=
  if art65 && lastCompetent = .LU && decide (claim ≤ luxembourgLastDay prolonged) then .current
  else versionOn claim

/-- Art. 87b(6): the version for the date of the claim agrees with
    `SocialSecurity.art65Version`. -/
theorem unemploymentVersion_eq_art65Version (u : UnemployedPerson) :
    unemploymentVersion u.claimDate u.competent u.luxembourgProlonged true = art65Version u := rfl

/-- Art. 87b(6): a claim made before 2 November 2028 stays under the old Chapter 6. -/
theorem old_claim_old_version (claim : Date) (m : MemberState) (p a : Bool)
    (h : ¬ reformDate ≤ claim) : unemploymentVersion claim m p a = .current := by
  simp [unemploymentVersion, versionOn, h]

/-- Art. 87b(7): Chapter 8 of Title III in its version before 1 November 2026 continues to apply
    to family benefits for children born before 2 November 2028. -/
def familyVersion (birth : Date) : Version := versionOn birth

/-! ## Declarations: amendments and publicity (Art. 9, completed) -/

/-- Art. 9(1): substantive amendments to a declaration are notified like the declaration itself;
    Art. 9(2): the notifications are given the necessary publicity. -/
structure DeclarationRecord where
  notification : Notification
  /-- A substantive amendment to an earlier declaration. -/
  isSubstantiveAmendment : Bool
  /-- Art. 9(2): made public (on the Commission's website, in practice). -/
  published : Bool
  deriving DecidableEq, Repr

/-- Art. 9: a declaration or a substantive amendment is complete when it is in order on its date
    and has been given the necessary publicity. -/
def DeclarationRecord.complete (d : Date) (r : DeclarationRecord) : Bool :=
  notificationInOrder d r.notification && r.published

/-- Art. 9(1): an amendment is held to the same requirements as the original declaration. -/
theorem amendment_same_requirements (d : Date) (n : Notification) (p : Bool) :
    (DeclarationRecord.mk n true p).complete d = (DeclarationRecord.mk n false p).complete d := rfl

/-- Art. 9(2): an unpublished declaration is not complete. -/
theorem unpublished_incomplete (d : Date) (n : Notification) (a : Bool) :
    (DeclarationRecord.mk n a false).complete d = false := by
  simp [DeclarationRecord.complete]

end EuLaw.Social.CoordinationPrinciples
