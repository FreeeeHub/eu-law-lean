import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Social.SocialSecurity
import EuLawLean.Social.CoordinationPrinciples

/-!
# Regulation (EU) 2019/500: Brexit contingency measures in social security coordination

Source: Regulation (EU) 2019/500 of the European Parliament and of the Council of 25 March 2019
establishing contingency measures in the field of social security coordination following the
withdrawal of the United Kingdom from the Union, OJ L 85 I, 27.3.2019, p. 35,
ELI <http://data.europa.eu/eli/reg/2019/500/oj>, CELEX 32019R0500.
Version used: the original text `32019R0500`, retrieved from CELLAR on 12 December 2026
(<http://publications.europa.eu/resource/celex/32019R0500>). CELLAR records no consolidated
version, no amending act and no repealing act; it gives entry into force on 28 March 2019 and
still flags the Regulation in force.

## The Regulation never applied

Art. 8: the Regulation entered into force on the day following its publication (27.3.2019), so
on 28 March 2019; it "shall apply from the day following that on which the Treaties cease to
apply to the United Kingdom pursuant to Article 50(3) TEU", but "shall not apply if a withdrawal
agreement concluded with the United Kingdom in accordance with Article 50(2) TEU has entered into
force by the date of application of this Regulation" (also recital 9).

The facts, read on CELLAR on 12 December 2026:
* The Agreement on the withdrawal of the United Kingdom of Great Britain and Northern Ireland
  from the European Union and the European Atomic Energy Community (OJ L 29, 31.1.2020, p. 7,
  CELEX 12020W/TXT), Art. 185, first paragraph: it enters into force on the day following the
  end of the period provided for in Art. 50(3) TEU, as extended, or on the first day of the month
  following the last notification, whichever is the earliest.
* European Council Decision (EU) 2019/1810 of 29 October 2019 (OJ L 278 I, 30.10.2019, p. 1),
  Art. 1(1): the period is "further extended until 31 January 2020"; Art. 1(2): with
  notifications in January 2020 the Agreement enters into force on 1 February 2020. Its
  recital 4 restates Art. 50(3) TEU (the Treaties cease to apply "from the date of entry into
  force of the Withdrawal Agreement"); its recital 5 recalls the earlier extensions until
  12 April 2019 (Decision (EU) 2019/476) and until 31 October 2019 (Decision (EU) 2019/584),
  which were not fetched themselves.
* Notice concerning the entry into force of the Withdrawal Agreement (OJ L 29, 31.1.2020,
  p. 189, CELEX 52020XG0131(01), corrected by OJ L 32, 4.2.2020, p. 20 for its footnote only):
  the Agreement "will enter into force on 1 February 2020 in accordance with the first
  paragraph of Article 185 thereof".

So the Treaties ceased to apply to the United Kingdom from 1 February 2020, the day the
Withdrawal Agreement entered into force, and the Agreement had entered into force by the date of
application of this Regulation under either reading of Art. 8 (below): **Regulation 2019/500
never applied and can no longer apply. It is spent.** It is modelled as what it would have done,
with the decision function `appliesOn` and the theorem `never_applied`. During the transition
period (Art. 126 of the Withdrawal Agreement: until 31 December 2020) Union law continued to apply
to and in the United Kingdom (Art. 127(1)), and the coordination of social security for persons
in a cross-border situation involving the United Kingdom is governed by Title III of Part Two of
the Withdrawal Agreement ("Coordination of social security systems", Arts. 30 to 36), which is
not modelled here.

## What is modelled

1. Art. 8: entry into force (reusing `OfficialJournal.entryIntoForce`), the date of application
   under both readings of "the day on which the Treaties cease to apply", the exclusion when a
   withdrawal agreement has entered into force by that date, the facts and counterfactual
   no-deal scenarios (30 March 2019, 13 April 2019, 1 November 2019 and 1 February 2020 as first
   days without the Treaties).
2. Art. 2: persons covered, points (a) and (b), family members and survivors.
3. Art. 3: the ten branches of Art. 3(1) of Regulation 883/2004 as it stood in 2019.
4. Art. 4: equality of treatment for situations before the date of application.
5. Art. 5(1) and (2): when benefits, income, facts and events in the United Kingdom are
   assimilated (periods are not facts: they count only by aggregation), and aggregation of
   United Kingdom periods completed before the date of application.
6. Art. 6: which conventions between the United Kingdom and Member States the Regulation leaves
   unaffected.
7. Art. 7: the date of the Commission report, which never fell due.

Arts. 3 to 6 of Regulation 883/2004, to which Arts. 3 to 5 refer, are read in the consolidated
text `02004R0883-20190731`, the version in force when this Regulation could have applied (Arts. 4
to 6 read the same in `02004R0883-20261101`). This module reuses `CoordinationPrinciples` for
Art. 3(1) (`SecurityBranch`, `listedBranch`) and Art. 5(b) (`factAssimilated`) of Regulation
883/2004, and `SocialSecurity.total` for the sum of aggregated periods. Art. 4 of Regulation
883/2004 is restated here in a small form, because `CoordinationPrinciples.Status` has no value
for the United Kingdom nationals of Art. 2(b); the effect of an assimilated benefit or income
(`CoordinationPrinciples.effectApplies`) needs a `MemberState` of origin, which the United
Kingdom is not, so only the condition for assimilation is modelled.

## Assumptions

* Art. 8, second paragraph: "the day on which the Treaties cease to apply" can be the first day
  without the Treaties (recital 1 says they cease to apply "from 30 March 2019"), giving an
  application from the next day, or the last day with the Treaties (they cease at its end),
  giving an application from the first day without them. Both readings are modelled
  (`Reading`); every result on the facts holds under both.
* Art. 8, third paragraph: "by the date of application" includes that date. Under the second
  reading the Withdrawal Agreement entered into force on the date of application itself, and
  `strict_by_would_apply` shows that a strict reading would have made the Regulation apply.
* Only the Member States of the Union are bound. The text has EEA relevance, but whether it was
  incorporated into the EEA Agreement was not checked, and Switzerland is not bound;
  `SocialSecurity.MemberState` also lists Iceland, Liechtenstein, Norway and Switzerland, which
  are treated as not applying this Regulation (`appliesRegulation`).
* Art. 2: "subject to the legislation of one or more Member States" means the legislation of a
  Member State other than the United Kingdom, as point (b) requires for United Kingdom nationals
  (otherwise every one of them would be covered). In point (a), "before the date of application"
  qualifies the situation involving the United Kingdom; subjection to a Member State's
  legislation may also begin later ("are or have been"). In point (b) it must exist before the
  date of application.
* Art. 5(2): a United Kingdom period counts if it was completed (its last day falls) before the
  date of application. A period still running on that date is not counted; to count its part
  completed before, give that part as a separate period.
* Art. 5(1) and (2) apply to the persons covered by Art. 2 (the Regulation "applies to" them,
  Art. 2), even though Art. 5 does not repeat the reference.
* Art. 6(2): a convention concluded after the day on which the Treaties cease to apply is a
  later convention; any other convention is an existing one under Art. 6(1).

## Not modelled

Art. 1 (the definitions of Art. 1 of Regulations 883/2004 and 987/2009 apply: "member of the
family", "survivor", "periods of insurance" and the other notions are inputs here); Art. 5(3)
(the other provisions of Regulations 883/2004 and 987/2009 necessary to give effect to Art. 5(1)
and (2), for example the pro rata calculation, are not identified by the text and are left to
those Regulations); the content of national legislation; the Withdrawal Agreement itself.
-/

namespace EuLaw.Social.BrexitContingency

open EuLaw.Time
open EuLaw.Social.SocialSecurity (MemberState total)

private theorem toDays_addDays (d : Date) (k : Nat) : (d.addDays k).toDays = d.toDays + k :=
  (Date.ofDays_spec _).2

/-! ## Art. 8: entry into force and conditional application -/

/-- Publication in the Official Journal, OJ L 85 I, 27.3.2019. -/
def published : Date := ⟨2019, 3, 27⟩

/-- Art. 8, first paragraph: entry into force on the day following publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayFollowing)

/-- Art. 8, first paragraph: 28 March 2019, the date CELLAR records. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2019, 3, 28⟩ := by decide

/-- How the withdrawal happened, the input of Art. 8. -/
structure Scenario where
  /-- The first day on which the Treaties no longer apply to the United Kingdom under
      Art. 50(3) TEU: the date of entry into force of a withdrawal agreement or, failing that,
      the day after the end of the two-year period, as extended. -/
  firstDayWithout : Date
  /-- The date of entry into force of a withdrawal agreement concluded under Art. 50(2) TEU,
      if one entered into force. -/
  agreement : Option Date
  deriving DecidableEq, Repr

/-- Art. 8, second paragraph: two readings of "the day following that on which the Treaties
    cease to apply". -/
inductive Reading where
  /-- The day on which they cease to apply is the first day without them (recital 1: they
      cease to apply "from 30 March 2019"); the Regulation applies from the day after. -/
  | firstDayWithout
  /-- The day on which they cease to apply is the last day with them (they cease at its end);
      the Regulation applies from the first day without them. -/
  | lastDayWith
  deriving DecidableEq, Repr

/-- Art. 8, second paragraph: the date of application of the Regulation. -/
def dateOfApplication : Reading → Scenario → Date
  | .firstDayWithout, s => s.firstDayWithout.addDays 1
  | .lastDayWith, s => s.firstDayWithout

/-- Art. 8, third paragraph: the Regulation does not apply if a withdrawal agreement has entered
    into force by its date of application ("by" includes that date). -/
def excluded (r : Reading) (s : Scenario) : Bool :=
  match s.agreement with
  | some w => decide (w ≤ dateOfApplication r s)
  | none => false

/-- Art. 8, second and third paragraphs: whether the Regulation ever applies. -/
def everApplies (r : Reading) (s : Scenario) : Bool := !excluded r s

/-- Art. 8: whether the Regulation applies on a given day. It has no end date: once it applies,
    it keeps applying. -/
def appliesOn (r : Reading) (s : Scenario) (d : Date) : Bool :=
  everApplies r s && decide (dateOfApplication r s ≤ d)

/-- The facts: the Withdrawal Agreement entered into force on 1 February 2020 (Art. 185 of the
    Agreement, Art. 1(2) of Decision (EU) 2019/1810 and the notice in OJ L 29, 31.1.2020,
    p. 189), and the Treaties ceased to apply to the United Kingdom from that date (Art. 50(3)
    TEU, recalled in recital 1). -/
def withdrawalAgreementInForce : Date := ⟨2020, 2, 1⟩

/-- The facts as they happened. -/
def actual : Scenario := ⟨withdrawalAgreementInForce, some withdrawalAgreementInForce⟩

/-- A withdrawal without agreement at the end of a period whose last day is given. -/
def noDeal (lastDay : Date) : Scenario := ⟨lastDay.addDays 1, none⟩

/-- Recital 1: the two-year period after the notification of 29 March 2017 ended on
    29 March 2019; the Treaties would have ceased to apply "from 30 March 2019". -/
def noDealMarch2019 : Scenario := noDeal ⟨2019, 3, 29⟩

/-- Decision (EU) 2019/1810, recital 5: the period was first extended until 12 April 2019. -/
def noDealApril2019 : Scenario := noDeal ⟨2019, 4, 12⟩

/-- Decision (EU) 2019/1810, recital 5: then until 31 October 2019. -/
def noDealOctober2019 : Scenario := noDeal ⟨2019, 10, 31⟩

/-- Decision (EU) 2019/1810, Art. 1(1): then until 31 January 2020, the last extension. -/
def noDealJanuary2020 : Scenario := noDeal ⟨2020, 1, 31⟩

/-- Art. 8 on the facts: Regulation 2019/500 never applied, on any day and under either
    reading, because the Withdrawal Agreement entered into force on 1 February 2020, by the
    date of application. -/
theorem never_applied (r : Reading) (d : Date) : appliesOn r actual d = false := by
  have : everApplies r actual = false := by cases r <;> decide
  simp [appliesOn, this]

/-- Art. 8 with Art. 50(3) TEU: whenever a withdrawal agreement enters into force, the Treaties
    cease to apply from that very date, so the agreement is always in force by the date of
    application and the Regulation never applies. It could only have applied after a withdrawal
    without agreement. -/
theorem agreement_excludes (r : Reading) (w d : Date) :
    appliesOn r ⟨w, some w⟩ d = false := by
  have h : w ≤ dateOfApplication r ⟨w, some w⟩ := by
    cases r
    · show w.toDays ≤ (w.addDays 1).toDays
      rw [toDays_addDays]; omega
    · show w.toDays ≤ w.toDays
      omega
  simp [appliesOn, everApplies, excluded, h]

/-- Art. 8, third paragraph: if "by the date of application" excluded that date, the
    Regulation would have applied on the facts under the second reading, from 1 February 2020.
    The inclusive reading of "by" is what makes the result independent of the reading. -/
theorem strict_by_would_apply :
    let strictExcluded := match actual.agreement with
      | some w => decide (w < dateOfApplication .lastDayWith actual)
      | none => false
    strictExcluded = false ∧ dateOfApplication .lastDayWith actual = ⟨2020, 2, 1⟩ := by
  decide

/-- Art. 8: the first reading puts the date of application exactly one day after the second. -/
theorem readings_one_day_apart (s : Scenario) :
    (dateOfApplication .firstDayWithout s).toDays =
      (dateOfApplication .lastDayWith s).toDays + 1 := by
  simp [dateOfApplication]

/-- Art. 8: after a withdrawal without agreement, the Regulation applies from its date of
    application onwards, under either reading. -/
theorem noDeal_applies (r : Reading) (last d : Date)
    (h : dateOfApplication r (noDeal last) ≤ d) : appliesOn r (noDeal last) d = true := by
  have : everApplies r (noDeal last) = true := by cases r <;> rfl
  simp only [appliesOn, this, decide_eq_true h, Bool.true_and]

/-- Art. 8: before its date of application the Regulation never applies. -/
theorem not_before_application (r : Reading) (s : Scenario) (d : Date)
    (h : d < dateOfApplication r s) : appliesOn r s d = false := by
  have : ¬ dateOfApplication r s ≤ d := by
    show ¬ (dateOfApplication r s).toDays ≤ d.toDays
    have : d.toDays < (dateOfApplication r s).toDays := h
    omega
  simp [appliesOn, this]

/-- Art. 8, third paragraph: an agreement that enters into force only after the date of
    application does not stop the Regulation; it keeps applying, also after that agreement. -/
theorem later_agreement_does_not_disapply (r : Reading) (exit w d : Date)
    (hw : dateOfApplication r ⟨exit, some w⟩ < w)
    (hd : dateOfApplication r ⟨exit, some w⟩ ≤ d) :
    appliesOn r ⟨exit, some w⟩ d = true := by
  have : ¬ w ≤ dateOfApplication r ⟨exit, some w⟩ := by
    show ¬ w.toDays ≤ (dateOfApplication r ⟨exit, some w⟩).toDays
    have : (dateOfApplication r ⟨exit, some w⟩).toDays < w.toDays := hw
    omega
  simp [appliesOn, everApplies, excluded, this, hd]

/-- Art. 8, first and second paragraphs: the Regulation entered into force before the earliest
    date on which it could have applied (30 March 2019, a withdrawal without agreement at the
    end of the original two-year period). -/
theorem entryIntoForce_before_application (r : Reading) (s : Scenario)
    (h : (⟨2019, 3, 30⟩ : Date) ≤ s.firstDayWithout) :
    entryIntoForce < dateOfApplication r s := by
  have h1 : (⟨2019, 3, 30⟩ : Date).toDays ≤ s.firstDayWithout.toDays := h
  have h2 : entryIntoForce.toDays + 2 = (⟨2019, 3, 30⟩ : Date).toDays := by decide
  show entryIntoForce.toDays < (dateOfApplication r s).toDays
  cases r <;> simp [dateOfApplication] <;> omega

/-! ## Art. 7: report -/

/-- Art. 7: the Commission report is due one year after the date of application; `none` when
    the Regulation never applies. -/
def reportDue (r : Reading) (s : Scenario) : Option Date :=
  if everApplies r s then some ((dateOfApplication r s).addMonths 12) else none

/-- Art. 7 on the facts: no report ever fell due. -/
theorem no_report (r : Reading) : reportDue r actual = none := by
  cases r <;> decide

/-! ## Places and States bound -/

/-- Where a period was completed or a fact occurred: a State of `SocialSecurity.MemberState`, or
    the United Kingdom, which is not one of them. -/
inductive Place where
  | state (s : MemberState)
  | unitedKingdom
  deriving DecidableEq, Repr

/-- The States bound by this Regulation: the Member States of the Union (assumption: not
    Iceland, Liechtenstein, Norway or Switzerland). -/
def appliesRegulation : MemberState → Bool
  | .IS | .LI | .NO | .CH => false
  | _ => true

/-! ## Art. 2: persons covered -/

/-- Nationality of the insured person, as Art. 2 distinguishes it. -/
inductive Nationality where
  | memberState
  | stateless
  | refugee
  | unitedKingdom
  /-- A national of another third country. -/
  | thirdCountry
  deriving DecidableEq, Repr

/-- Whether and when the person is or has been subject to the legislation of one or more Member
    States other than the United Kingdom, relative to the date of application. -/
inductive Subjection where
  | never
  /-- Only from the date of application. -/
  | onlyFromApplication
  /-- Before the date of application (and possibly after). -/
  | beforeApplication
  deriving DecidableEq, Repr

/-- The person in his own right. -/
structure Insured where
  nationality : Nationality
  subjection : Subjection
  /-- Art. 2(a): is or has been in a situation involving the United Kingdom before the date of
      application. -/
  ukSituation : Bool
  deriving DecidableEq, Repr

/-- A person who may claim: in his own right, or as a member of the family or a survivor of an
    insured person (the notions of Art. 1 of Regulation 883/2004, applied by Art. 1). -/
inductive Person where
  | insured (i : Insured)
  | familyMember (of : Insured)
  | survivor (of : Insured)
  deriving DecidableEq, Repr

/-- Art. 2(a) and (b): an insured person covered in his own right. Point (a): a national of a
    Member State, a stateless person or a refugee who is or has been subject to the legislation
    of a Member State and who is or has been in a situation involving the United Kingdom before
    the date of application. Point (b): a United Kingdom national subject to the legislation of
    a Member State before the date of application. -/
def insuredCovered (i : Insured) : Bool :=
  match i.nationality with
  | .memberState | .stateless | .refugee => i.subjection != .never && i.ukSituation
  | .unitedKingdom => i.subjection == .beforeApplication
  | .thirdCountry => false

/-- Art. 2: persons covered, with the members of their families and their survivors. -/
def covered : Person → Bool
  | .insured i => insuredCovered i
  | .familyMember i => insuredCovered i
  | .survivor i => insuredCovered i

/-- Art. 2(b): a United Kingdom national needs no situation involving the United Kingdom, unlike
    a Member State national under point (a). -/
theorem uk_national_no_uk_situation_needed :
    covered (.insured ⟨.unitedKingdom, .beforeApplication, false⟩) = true ∧
      covered (.insured ⟨.memberState, .beforeApplication, false⟩) = false := by
  decide

/-- Art. 2(a) and (b), on the assumed reading: a Member State national first subject to a Member
    State's legislation from the date of application is covered if he was in a situation
    involving the United Kingdom before it; a United Kingdom national in the same position is
    not. -/
theorem later_subjection_only_for_point_a :
    covered (.insured ⟨.memberState, .onlyFromApplication, true⟩) = true ∧
      covered (.insured ⟨.unitedKingdom, .onlyFromApplication, true⟩) = false := by
  decide

/-- Art. 2: a third-country national is not covered in his own right, whatever his situation;
    only as a member of the family or a survivor of a covered person. -/
theorem third_country_only_derived (s : Subjection) (u : Bool) (i : Insured)
    (h : insuredCovered i = true) :
    covered (.insured ⟨.thirdCountry, s, u⟩) = false ∧
      covered (.familyMember i) = true ∧ covered (.survivor i) = true :=
  ⟨rfl, h, h⟩

/-! ## Art. 3: matters covered -/

open EuLaw.Social.CoordinationPrinciples (SecurityBranch listedBranch FactKind factAssimilated)

/-- Art. 3: the Regulation applies to all branches of Art. 3 of Regulation 883/2004, in the
    version applicable to the situations it governs, all before its date of application: point
    (a) of Art. 3(1) then read "sickness benefits"; "sickness and long-term care benefits"
    applies only from 2 November 2028 (`CoordinationPrinciples.listedBranch`). Long-term care is
    therefore not a separate listed branch here; whether a given long-term care benefit is a
    sickness benefit is an input, as in `CoordinationPrinciples.NationalBenefit`. -/
def matterCovered (b : SecurityBranch) : Bool := listedBranch .current b

/-- The ten branches of Art. 3(1)(a) to (j) of Regulation 883/2004 in its 2019 version. -/
def branches : List SecurityBranch :=
  [.sickness, .maternityPaternity, .invalidity, .oldAge, .survivors, .accidentsAtWork,
    .deathGrant, .unemployment, .preRetirement, .family]

/-- Art. 3: exactly the ten branches of the 2019 version are covered; long-term care is not a
    separate listed branch (a long-term care benefit may still be a sickness benefit). -/
theorem matters_covered (b : SecurityBranch) :
    matterCovered b = true ↔ b ∈ branches := by
  cases b <;> decide

/-! ## Art. 4: equality of treatment -/

/-- Art. 4 of this Regulation with Art. 4 of Regulation 883/2004: a covered person enjoys the
    same benefits as the nationals of the Member State for any situation that occurred before
    the date of application, if the Regulation applies. -/
def equalTreatment (r : Reading) (s : Scenario) (p : Person) (situation : Date) : Bool :=
  everApplies r s && covered p && decide (situation < dateOfApplication r s)

/-- A condition of nationality of the Member State's legislation is met by its nationals and,
    under Art. 4, by those who must be treated as its nationals. -/
def meetsNationalityCondition (isNational : Bool) (r : Reading) (s : Scenario) (p : Person)
    (situation : Date) : Bool :=
  isNational || equalTreatment r s p situation

/-- Art. 4 on the facts: the Regulation never gave anyone equality of treatment. -/
theorem no_equal_treatment_on_facts (r : Reading) (p : Person) (d : Date) :
    equalTreatment r actual p d = false := by
  have : everApplies r actual = false := by cases r <;> decide
  simp [equalTreatment, this]

/-- Art. 4: no equality of treatment for a situation on or after the date of application. -/
theorem no_equal_treatment_after (r : Reading) (s : Scenario) (p : Person) (d : Date)
    (h : dateOfApplication r s ≤ d) : equalTreatment r s p d = false := by
  have : ¬ d < dateOfApplication r s := by
    show ¬ d.toDays < (dateOfApplication r s).toDays
    have : (dateOfApplication r s).toDays ≤ d.toDays := h
    omega
  simp [equalTreatment, this]

/-! ## Art. 5(1): assimilation of benefits, income, facts and events -/

/-- The condition this Regulation sets for anything that happened in the United Kingdom: the
    Regulation applies, the competent State is bound by it, the person is covered (Art. 2) and
    the date is before the date of application (Arts. 4 and 5). -/
def ukBeforeApplication (r : Reading) (s : Scenario) (competent : MemberState) (p : Person)
    (d : Date) : Bool :=
  appliesRegulation competent && everApplies r s && covered p &&
    decide (d < dateOfApplication r s)

/-- Art. 5(1) of this Regulation with Art. 5(a) of Regulation 883/2004: a benefit acquired under
    United Kingdom legislation or an income acquired in the United Kingdom on the given date is
    treated as one acquired in another Member State. -/
def ukReceiptAssimilated (r : Reading) (s : Scenario) (competent : MemberState) (p : Person)
    (acquired : Date) : Bool :=
  ukBeforeApplication r s competent p acquired

/-- Art. 5(1) of this Regulation with Art. 5(b) of Regulation 883/2004: the competent State
    takes account of a fact or event that occurred in the United Kingdom on the given date as
    though it had taken place in its own territory (`CoordinationPrinciples.factAssimilated` on
    the competent State). -/
def ukFactAssimilated (r : Reading) (s : Scenario) (competent : MemberState) (p : Person)
    (kind : FactKind) (occurred : Date) : Bool :=
  ukBeforeApplication r s competent p occurred &&
    factAssimilated ⟨kind, .memberState competent⟩

/-- Art. 5(1) with recital 10 of Regulation 883/2004: a United Kingdom period is never brought in
    as a fact; it counts only by aggregation under Art. 5(2). -/
theorem uk_period_not_a_fact (r : Reading) (s : Scenario) (c : MemberState) (p : Person)
    (d : Date) : ukFactAssimilated r s c p .period d = false := by
  simp [ukFactAssimilated, factAssimilated]

/-- Art. 5(1): a fact or event in the United Kingdom before the date of application, for a
    covered person and a bound State, is assimilated exactly when the Regulation applies. -/
theorem uk_event_assimilated (r : Reading) (s : Scenario) (c : MemberState) (p : Person)
    (d : Date) (hc : appliesRegulation c = true) (hp : covered p = true)
    (hd : d < dateOfApplication r s) :
    ukFactAssimilated r s c p .factOrEvent d = everApplies r s := by
  simp [ukFactAssimilated, ukBeforeApplication, factAssimilated,
    CoordinationPrinciples.Place.inMemberState, hc, hp, hd]

/-! ## Art. 5(2): aggregation of periods -/

/-- A period of insurance, employment, self-employment or residence, in months, with its last
    day. -/
structure Period where
  place : Place
  months : Nat
  lastDay : Date
  deriving DecidableEq, Repr

/-- Art. 5(2) of this Regulation with Art. 6 of Regulation 883/2004: whether a period is taken
    into account by the competent institution. A period in a State applying Regulation 883/2004
    counts under that Regulation; a United Kingdom period counts if completed before the date of
    application (assumption: its last day falls before it), for a covered person, by a bound
    State. -/
def counted (r : Reading) (s : Scenario) (competent : MemberState) (p : Person)
    (q : Period) : Bool :=
  match q.place with
  | .state _ => true
  | .unitedKingdom => ukBeforeApplication r s competent p q.lastDay

/-- Art. 5(2): the months taken into account, summed with `SocialSecurity.total`. -/
def aggregatedMonths (r : Reading) (s : Scenario) (competent : MemberState) (p : Person)
    (qs : List Period) : Nat :=
  total ((qs.filter (counted r s competent p)).map (·.months))

/-- The months taken into account without this Regulation: those of the States applying
    Regulation 883/2004. -/
def monthsWithoutUK (qs : List Period) : Nat :=
  total ((qs.filter (fun q => q.place != .unitedKingdom)).map (·.months))

/-- Art. 6 of Regulation 883/2004 as applied by Art. 5(2): a minimum period is satisfied with
    aggregation. -/
def qualifies (minimum : Nat) (r : Reading) (s : Scenario) (competent : MemberState)
    (p : Person) (qs : List Period) : Bool :=
  decide (minimum ≤ aggregatedMonths r s competent p qs)

/-- Art. 5(2): the Regulation only adds periods: aggregation never counts fewer months than the
    States applying Regulation 883/2004 alone. -/
theorem aggregation_adds (r : Reading) (s : Scenario) (c : MemberState) (p : Person)
    (qs : List Period) : monthsWithoutUK qs ≤ aggregatedMonths r s c p qs := by
  induction qs with
  | nil => simp [monthsWithoutUK, aggregatedMonths]
  | cons q qs ih =>
    simp only [monthsWithoutUK, aggregatedMonths] at ih ⊢
    cases hq : q.place with
    | state m =>
      simp [counted, hq, total]
      omega
    | unitedKingdom =>
      by_cases h : counted r s c p q = true
      · simp [h, hq, total]
        omega
      · simp [h, hq]
        omega

/-- Art. 5(2) on the facts: no United Kingdom period was ever aggregated under this Regulation,
    so it adds nothing to the States applying Regulation 883/2004. -/
theorem no_uk_aggregation_on_facts (r : Reading) (c : MemberState) (p : Person)
    (q : Period) (h : q.place = .unitedKingdom) : counted r actual c p q = false := by
  have : everApplies r actual = false := by cases r <;> decide
  simp [counted, ukBeforeApplication, h, this]

/-- Art. 5(2): a United Kingdom period ending on or after the date of application never counts. -/
theorem uk_period_after_not_counted (r : Reading) (s : Scenario) (c : MemberState) (p : Person)
    (q : Period) (h : q.place = .unitedKingdom) (hl : dateOfApplication r s ≤ q.lastDay) :
    counted r s c p q = false := by
  have : ¬ q.lastDay < dateOfApplication r s := by
    show ¬ q.lastDay.toDays < (dateOfApplication r s).toDays
    have : (dateOfApplication r s).toDays ≤ q.lastDay.toDays := hl
    omega
  simp [counted, ukBeforeApplication, h, this]

/-- Assumption on the States bound: an institution of Switzerland (or of an EEA EFTA State) does
    not aggregate United Kingdom periods under this Regulation. -/
theorem switzerland_not_bound (r : Reading) (s : Scenario) (p : Person) (q : Period)
    (h : q.place = .unitedKingdom) : counted r s .CH p q = false := by
  simp [counted, ukBeforeApplication, h, appliesRegulation]

/-! ## Art. 6: relations with other coordination instruments -/

/-- A social security convention or agreement between the United Kingdom and one or more Member
    States. -/
structure Convention where
  /-- Art. 6(2): concluded after the day on which the Treaties cease to apply to the United
      Kingdom; otherwise an existing convention under Art. 6(1). -/
  concludedAfterExit : Bool
  /-- Art. 6(1): in compliance with Art. 8 of Regulation 883/2004 and Art. 9 of Regulation
      987/2009. -/
  compliesWithArt8 : Bool
  /-- Art. 6(2): covers the period before the date of application. -/
  coversPeriodBefore : Bool
  /-- Art. 6(2): gives effect to the principles of Art. 5(1) and (2). -/
  givesEffectToArt5 : Bool
  /-- Art. 6(2): applies the provisions referred to in Art. 5(3). -/
  appliesArt5_3 : Bool
  /-- Art. 6(2): based on the principles of Regulation 883/2004 and in keeping with its
      spirit. -/
  basedOn883 : Bool
  deriving DecidableEq, Repr

/-- Art. 6: the Regulation is without prejudice to the convention. -/
def withoutPrejudice (c : Convention) : Bool :=
  if c.concludedAfterExit then
    c.coversPeriodBefore && c.givesEffectToArt5 && c.appliesArt5_3 && c.basedOn883
  else c.compliesWithArt8

/-- Art. 6(1) and (2): an existing convention that complies with Art. 8 of Regulation 883/2004
    is unaffected whatever its content on aggregation, but the same convention concluded after
    the withdrawal is unaffected only if it gives effect to aggregation and assimilation. -/
theorem later_convention_needs_art5 :
    withoutPrejudice ⟨false, true, true, false, false, false⟩ = true ∧
      withoutPrejudice ⟨true, true, true, false, false, false⟩ = false := by
  decide

/-- Art. 6(2): a later convention is unaffected only if all four conditions hold. -/
theorem later_convention_conditions (c : Convention) (h : c.concludedAfterExit = true)
    (hp : withoutPrejudice c = true) :
    c.coversPeriodBefore = true ∧ c.givesEffectToArt5 = true ∧ c.appliesArt5_3 = true ∧
      c.basedOn883 = true := by
  simp [withoutPrejudice, h] at hp
  exact ⟨hp.1.1.1, hp.1.1.2, hp.1.2, hp.2⟩

end EuLaw.Social.BrexitContingency
