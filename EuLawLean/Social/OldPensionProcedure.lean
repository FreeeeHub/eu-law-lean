import EuLawLean.Social.OldInvalidity
import EuLawLean.Social.PensionProcedure
import EuLawLean.Social.PeriodConversion

/-!
# Aggregation of periods and pensions procedure under Regulation (EEC) No 574/72

Source: Regulation (EEC) No 574/72 of the Council of 21 March 1972 laying down the procedure for
implementing Regulation (EEC) No 1408/71, OJ L 74, 27.3.1972, p. 1, CELEX 31972R0574, Title IV,
Chapter 1 (Art. 15) and Chapter 3 "Invalidity, old-age and death (pensions)" (Arts. 35 to 59).
Version used: the last consolidated text, `01972R0574-20090302` (last amendment: Commission
Regulation (EC) No 120/2009), retrieved from CELLAR on 13 December 2026. The provisions modelled
are those of the consolidated version of Regulation (EC) No 118/97 (the base `B` of the
consolidation), with the second subparagraph of Art. 15(1)(a) inserted by Regulation (EC)
No 1606/98 (`M3`). "The Regulation" means Regulation (EEC) No 1408/71, as in the text.

Regulation 574/72 was repealed by Art. 96 of Regulation (EC) No 987/2009 from 1 May 2010 and
stays in force for the same residual cases as Regulation 1408/71
(`OldPensionCoordination.governing`). Its successor rules are Arts. 12, 13 and 43 to 53 of
Regulation 987/2009, modelled in `EuLawLean/Social/PeriodConversion.lean` and
`EuLawLean/Social/PensionProcedure.lean`; the comparison with them is the point of this module.

The English text has a typing error read as the French text (`01972R0574-20090302`, French
expression, also from CELLAR): Art. 15(3)(b)(vi) and (c)(vi) end with "12 months for four
quarters", the French text with "douze mois ou quatre trimestres" (12 months or four quarters),
as in point (a)(vi).

## What is modelled

1. Art. 15(1)(a) to (d): which of two coinciding periods is counted, reusing
   `PensionProcedure.takenIntoAccountBy` (Art. 12(3) to (5) of 987/2009, same rule), and the
   double affiliation of Arts. 14c(b) and 14f of 1408/71, where both coinciding compulsory periods
   are counted (`countedBy15`). Point (e) is the presumption of Art. 12(6) of 987/2009
   (`PensionProcedure.overlapCounted`). Point (f): periods counted only within a time limit, and
   the extension of the time limit by foreign periods that only suspend it (`countedWithinLimit`,
   Case C-322/95 Iurlaro). Art. 15(2): periods under a legislation outside the scope counted by a
   legislation within it.
2. Art. 15(3): conversion between hours, days, weeks, months and quarters with the table of the
   person's working week (six-day week or self-employed, five-day week, seven-day week), the
   direct equivalences of a quarter, weeks and months converted through days, the yearly
   ceilings, and the rounding up of a fraction of a month (`convert574`, `convertYear574`).
3. Arts. 35 to 37: where a claim is submitted, which institution investigates it, its date, the
   concurrent award under every legislation, postponement (Cases 108/75 Balsamo, C-287/92 Toosey,
   C-335/95 Picard).
4. Art. 35(2) and (3): the amount of the institution initially responsible after an aggravation
   of invalidity under Art. 41(1)(b) of 1408/71.
5. Art. 38: members of the family residing in another Member State.
6. Arts. 39 to 41 and 44: investigation of claims under Art. 39 of 1408/71, the degree of
   invalidity and the investigating institution with the order of referral (Case C-279/97
   Voeten and Beckers).
7. Art. 43: what each institution enters on the form, by number of institutions involved and
   for a postponed legislation.
8. Arts. 45 and 49(1): the single provisional payer, the recoverable advance, the information
   given to the claimant (Cases 53/79 Damiani, 111/80 Fanara).
9. Arts. 46 and 47: the increase for periods of voluntary or optional continued insurance and the
   amount that escapes the rules against overlapping of another Member State.
10. Arts. 48 and 49(2): the summarized statement in the claimant's own language and the start of
    the periods for appeal.
11. Art. 50: the insurance history drawn up not later than one year before pensionable age.
12. Arts. 51 and 52: administrative checks and medical examinations (Cases C-344/89 Martínez
    Vidal, C-279/97 Voeten and Beckers), resumption after suspension.
13. Arts. 53 to 59: payment through a paying body, the 20-day and 10-day time limits, payment
    by the paying body, settlement of accounts, expenses, transfer of residence (Case 261/84
    Scaletta).

Differences from Regulation 987/2009 proved below or shown in the tests: the conversion table is
that of the person's working week, not of the scheme, and weeks and months are converted through
the person's own days, not the six-day scheme (`five_day_weeks_months_differ`,
`seven_day_weeks_months_differ`; equal for the six-day week, `six_day_weeks_months_agree`); a full
year does not stay a full year (`full_year_not_kept`); hours are converted; fractions of units other
than months are rounded by the converting legislation, not always up; both coinciding compulsory
periods count under double affiliation (`double_affiliation_differs`); a claimant residing in a
Member State whose legislation applied to him submits the claim there and has no choice of the
last State (`no_choice_of_last_state`); the date of the claim has no derogation for undisclosed
periods (`no_late_disclosure_derogation`); a single institution pays provisionally, and the
payment is not open to appeal (`at_most_one_provisional_payer`); the degree of invalidity is
decided by the investigating institution without the condition of Annex VII
(`degree_without_annex`); the summarized statement is in the claimant's own language as of right;
the insurance history is due one year before pensionable age, where 987/2009 gives no figure.
Where the rules are the same, the module reuses the functions of `PensionProcedure` and proves the
equality.

Arithmetic: periods in whole units, amounts in natural numbers (for example cents). Divisions in
amounts round down.

## Case law

Operative parts read on CELLAR on 13 December 2026 (judgments found through the CELLAR metadata
of judgments interpreting 31972R0574):
* Case 33/75 Galati, 30 October 1975, on Art. 15(3) in its 1972 wording, which had no rounding
  rule: if the legislation of the institution treats an insurance period of less than one month
  as a whole month, a period of another Member State that gives a fraction on conversion into
  months is also rounded up. The consolidated text rounds a fraction of a month up in every case
  (last subparagraph of Art. 15(3)); for the other units the reasoning of Galati is the basis of
  the assumption below.
* Case C-322/95 Iurlaro, 17 September 1997: Art. 15(1)(f)(ii) does not require the extension of a
  reference period by foreign periods of unemployment which, under the foreign legislation, also
  count for the amount of the benefit and so do not only suspend the time limit.
* Case C-45/92 Lepore and Scamuffa, 9 December 1993: Art. 15(1)(c) and (d) apply to the calculation
  of an old-age benefit under the second subparagraph of Art. 46(1) of 1408/71; whether a period is
  a period of insurance or treated as such is for the legislation under which it was completed
  (an input here, as is the classification of Case 285/82 Derks, 2 February 1984).
* Case 108/75 Balsamo, 9 March 1976: a claim submitted to the institution of the place of residence
  under Art. 36(1) needs no new claim in another Member State, even if the conditions there were
  not yet satisfied when it was made.
* Case C-335/95 Picard, 24 October 1996: Art. 36(4) is an independent procedural rule that applies
  whether or not Art. 36(1) to (3) were complied with.
* Case C-287/92 Toosey, 27 January 1994: under Art. 86 of 1408/71 and Art. 35, the institution of
  the State of residence forwards a claim for invalidity benefit to the competent institution of
  the State of last employment; it is not required to pay the benefit.
* Case 53/79 Damiani, 14 February 1980: Art. 45(4) does not prevent a national court, in
  proceedings against the failure to pay under Art. 45(1), from granting interest under national
  law on the benefits payable on a provisional basis.
* Case 111/80 Fanara, 14 May 1981: a national rule that keeps the part of the arrears received from
  a foreign institution exceeding the advances paid on a provisional basis under Art. 45(1), where
  the excess comes from exchange rates or cost-of-living adjustments, is incompatible with
  Regulation 574/72 (`retainedFromArrears`).
* Case C-344/89 Martínez Vidal, 27 June 1991, on Art. 51(1): the institution responsible for
  payment may require the recipient to travel to its Member State for an examination by a doctor
  of its choice, if it bears the travel and accommodation costs and the person is fit to travel.
* Case C-279/97 Voeten and Beckers, 10 December 1998: Art. 51(1) precludes the competent
  institution from carrying out the checks without first asking the institution of the place of
  residence, unless the person freely and unambiguously waives that examination; Art. 40 allows
  the institution to rely on its own examination for a first assessment, taking account of the
  documents of the institution of residence.
* Case 261/84 Scaletta, 11 July 1985: the notification of Art. 59 may be made in any form and at
  any time; failure to notify, or late notification, cannot entail the loss of the benefits due
  between the transfer of residence and the date the institution learns of it, if the conditions
  were still fulfilled.
* Case 176/78 Schaap, 5 April 1979, interpreted Art. 46(2) of the 1972 wording, under which the
  amounts corresponding to voluntary periods were left out of the comparison of Art. 46(3) of
  1408/71. The consolidated Art. 46 says the opposite (the comparison is made "bearing the
  aforesaid increase in mind"), so the judgment is not followed for the version modelled.

Case 116/80 Celestre (Arts. 15 and 46 exclude less favourable national rules on overlapping
periods) is consistent with the model. Arts. 37, 38, 39, 41, 42, 43, 44, 47, 49, 50, 52 to 58 were
searched without finding case law in the CELLAR metadata.

## Assumptions (also stated at each definition)

* Art. 15(3): the text rounds only a fraction of a month ("considered as an entire month"). For
  hours, days, weeks and quarters it is silent; the rounding is that of the legislation of the
  converting institution for a fraction of its own unit (`Rounding`, an input), following the
  equal treatment of Galati. `convert574` with `.up` gives the reading in which every fraction is
  rounded up, as Art. 13(1)(e) of 987/2009 does. The headline differences from 987/2009 hold under
  both readings.
* Art. 15(3): the last subparagraph is read as applying where the legislation of the converting
  institution counts in months (the case of Galati).
* Art. 15(3): hours are converted into weeks, months and quarters through days in one operation,
  the text giving only the equivalence of a day in hours. The ceilings of point (vi) do not name
  hours; none is applied to them.
* Art. 15(3)(iv): the text gives a quarter directly as three months, 13 weeks or 78 (66, 90) days;
  in the five-day and seven-day tables 13 weeks are not 66 or 90 days (`quarter_not_13_weeks`), so
  weeks and quarters are converted with the direct equivalence.
* Art. 15(1)(f)(ii): the time limit is extended by the whole duration of each suspending period
  completed wholly or partly within it, and the extension is not itself extended again.
* Art. 15(1)(a): two coinciding compulsory periods outside double affiliation are counted by no
  institution, as `PensionProcedure.takenIntoAccountBy` assumes for 987/2009.
* Art. 36: a claim submitted otherwise than as Art. 36(1) to (3) provide stays valid (Picard) and
  keeps its date (Art. 86(1) of 1408/71, cited); the investigating institution is then not fixed by
  Art. 36 (`none`).
* Art. 45(5): the amount of the recoverable advance is the amount the claimant will probably be
  awarded under Art. 46(2) of 1408/71, an input.
* Arts. 54 and 55: "not later than 20 days before" and "ten days before" the due date are counted
  in calendar days backwards from the due date; Regulation 1182/71 governs periods counted forward
  from an event and is not used.

## Not modelled

The forms (Arts. 41(2), 42, 43 as to their content) and certified statements as documents;
Annexes 5, 6 and 7 (agreements kept, payment procedures, banks), which are inputs; the currency
conversion of Arts. 55(2) and 107; the agreements of Arts. 45(6) and 53(2); the methods fixed by
the Administrative Commission (Art. 50(2)); the recovery of overpayments (Art. 111, cited); the
national conditions of entitlement, amounts and procedures.
-/

namespace EuLaw.Social.OldPensionProcedure

open EuLaw.Time
open EuLaw.Social.SocialSecurity
open EuLaw.Social.PeriodConversion (DayScheme ceilDiv le_ceilDiv_mul)

/-! ## Coinciding periods (Art. 15(1)(a) to (e)) -/

/-- Art. 15(1)(a) to (d): the Member States whose institutions count a period that coincides with
    a period of another Member State. Points (b) to (d) are the rules of Art. 12(3) to (5) of
    987/2009 (`PensionProcedure.takenIntoAccountBy`): compulsory before voluntary insurance, a
    period other than a period treated as such before one treated as such, a period treated as
    such under two legislations by the State of the last compulsory insurance before it, or of the
    first after it. Second subparagraph of point (a) (`M3`): in the cases of Arts. 14c(b) and 14f of
    1408/71 (`doubleAffiliation`, a person subject to two legislations at once), coinciding
    periods of compulsory insurance are both counted. Assumption: two coinciding compulsory
    periods outside those cases are counted by no institution. Point (e), periods whose time
    cannot be determined, is `PensionProcedure.overlapCounted`. -/
def countedBy15 (a b : PensionProcedure.CoincidingPeriod) (ctx : PensionProcedure.CompulsoryAround)
    (doubleAffiliation : Bool) : List MemberState :=
  match a.kind, b.kind with
  | .compulsory, .compulsory => if doubleAffiliation then [a.state, b.state] else []
  | _, _ => (PensionProcedure.takenIntoAccountBy a b ctx).toList

/-- Art. 15(1)(b) to (d) against Art. 12(3) to (5) of 987/2009: outside double affiliation, the
    same institution counts the period. -/
theorem countedBy15_eq_987 (a b : PensionProcedure.CoincidingPeriod)
    (ctx : PensionProcedure.CompulsoryAround) :
    countedBy15 a b ctx false = (PensionProcedure.takenIntoAccountBy a b ctx).toList := by
  cases ha : a.kind <;> cases hb : b.kind <;>
    simp [countedBy15, PensionProcedure.takenIntoAccountBy, ha, hb]

/-- Art. 15(1)(a), second subparagraph, against Art. 12 of 987/2009: under double affiliation two
    coinciding compulsory periods both count, where 987/2009 counts neither. Art. 11(1) of
    883/2004 makes a person subject to the legislation of a single Member State only, so the case
    has no counterpart there. -/
theorem double_affiliation_differs (a b : PensionProcedure.CoincidingPeriod)
    (ctx : PensionProcedure.CompulsoryAround) (ha : a.kind = .compulsory)
    (hb : b.kind = .compulsory) :
    countedBy15 a b ctx true = [a.state, b.state] ∧
      PensionProcedure.takenIntoAccountBy a b ctx = none := by
  simp [countedBy15, PensionProcedure.takenIntoAccountBy, ha, hb]

/-- Art. 15(1)(a): outside double affiliation, a period is never counted twice. -/
theorem counted_at_most_once (a b : PensionProcedure.CoincidingPeriod)
    (ctx : PensionProcedure.CompulsoryAround) : (countedBy15 a b ctx false).length ≤ 1 := by
  rw [countedBy15_eq_987]
  cases PensionProcedure.takenIntoAccountBy a b ctx <;> simp

/-- Art. 15(2): a period completed under a legislation of a Member State to which the Regulation
    does not apply is a period for aggregation if a legislation of that Member State to which the
    Regulation applies takes it into account. -/
def forAggregation15_2 (underRegulation countedByCoveredLegislation : Bool) : Bool :=
  underRegulation || countedByCoveredLegislation

/-! ## Periods within a time limit (Art. 15(1)(f)) -/

/-- A period completed under the legislation of another Member State, located in months before
    the contingency. -/
structure ForeignSpell where
  /-- Months between the end of the period and the contingency. -/
  endsBefore : Nat
  /-- Length of the period, in months. -/
  months : Nat
  /-- Art. 15(1)(f)(ii): under the legislation under which it was completed, the period gives rise
      only to the suspension of the time limit (Case C-322/95 Iurlaro: not a period of
      unemployment that also counts for the amount). -/
  onlySuspends : Bool := false
  deriving DecidableEq, Repr

/-- The months of a period that fall within the `limit` months before the contingency. -/
def withinLimit (limit : Nat) (s : ForeignSpell) : Nat :=
  min (s.endsBefore + s.months) limit - s.endsBefore

/-- Art. 15(1)(f)(ii): the time limit extended by the duration of the foreign periods completed
    wholly or partly within it that only suspend it. Assumption: the whole duration of each such
    period, and no further extension for periods falling in the extension. -/
def extendedLimit (limit : Nat) (ss : List ForeignSpell) : Nat :=
  limit + total ((ss.filter fun s => s.onlySuspends && decide (s.endsBefore < limit)).map
    (·.months))

/-- Art. 15(1)(f)(i) and (ii): the foreign months counted by an institution whose legislation
    counts certain periods only within `limit` months before the contingency: the months of the
    periods that do not only suspend the time limit, within the extended time limit. -/
def countedWithinLimit (limit : Nat) (ss : List ForeignSpell) : Nat :=
  total ((ss.filter fun s => !s.onlySuspends).map (withinLimit (extendedLimit limit ss)))

/-- Art. 15(1)(f)(i): a period that ended before the time limit is not counted. -/
theorem outside_limit_not_counted (limit : Nat) (s : ForeignSpell) (h : limit ≤ s.endsBefore) :
    withinLimit limit s = 0 := by
  unfold withinLimit
  omega

/-- Art. 15(1)(f)(i): no period counts for more months than it lasted. -/
theorem withinLimit_le (limit : Nat) (s : ForeignSpell) : withinLimit limit s ≤ s.months := by
  unfold withinLimit
  omega

/-- Art. 15(1)(f)(ii), Case C-322/95 Iurlaro: without a foreign period that only suspends the
    time limit, it is not extended. -/
theorem no_suspension_no_extension (limit : Nat) (ss : List ForeignSpell)
    (h : ∀ s ∈ ss, s.onlySuspends = false) : extendedLimit limit ss = limit := by
  unfold extendedLimit
  rw [List.filter_eq_nil_iff.mpr (by intro s hs; simp [h s hs])]
  rfl

/-- Art. 15(1)(f)(ii): the extension never shortens the time limit. -/
theorem limit_le_extended (limit : Nat) (ss : List ForeignSpell) :
    limit ≤ extendedLimit limit ss :=
  Nat.le_add_right _ _

/-! ## Conversion of periods (Art. 15(3)) -/

/-- Art. 15(3)(a) to (c): the person whose periods are converted. -/
inductive Activity where
  /-- An employed person subject to a five-day, six-day or seven-day week. -/
  | employed (week : DayScheme)
  /-- A self-employed person: the table of point (a), as for a six-day week. -/
  | selfEmployed
  deriving DecidableEq, Repr

/-- Art. 15(3): the table applied to the person. Unlike Art. 13(1)(b) and (4) of 987/2009, which
    take the scheme on which the legislation counts days, the table is that of the person's
    working week. -/
def Activity.scheme : Activity → DayScheme
  | .employed s => s
  | .selfEmployed => .six

/-- The units of Art. 15(3). There is no year unit, unlike Art. 13(1)(c)(ii) of 987/2009. -/
inductive Unit574 where
  | hours
  | days
  | weeks
  | months
  | quarters
  deriving DecidableEq, Repr

/-- Art. 15(3), points (i) to (iv): the days in one unit as a fraction (numerator,
    denominator): one day is 8, 9 or 6 hours, one week 6, 5 or 7 days, one month 26, 22 or 30
    days, one quarter 78, 66 or 90 days (the figures of `PeriodConversion.DayScheme`, which are the
    same in Art. 13(1)(b) of 987/2009). -/
def daysIn (s : DayScheme) : Unit574 → Nat × Nat
  | .hours => (1, s.hoursPerDay)
  | .days => (1, 1)
  | .weeks => (s.perWeek, 1)
  | .months => (s.perMonth, 1)
  | .quarters => (s.perQuarter, 1)

/-- Art. 15(3): the rate of conversion, `n` units of the first argument being
    `n * rate.1 / rate.2` units of the second. Weeks and quarters: 13 weeks are a quarter
    (point (iv)). Weeks and months: through days (point (v)), with the person's own table, where
    Art. 13(1)(c)(iii) of 987/2009 always takes the six-day table. Other pairs: through days.
    Assumption: hours are converted to units other than days through days in one operation. -/
def rate574 (s : DayScheme) : Unit574 → Unit574 → Nat × Nat
  | .weeks, .quarters => (1, 13)
  | .quarters, .weeks => (13, 1)
  | a, b => ((daysIn s a).1 * (daysIn s b).2, (daysIn s a).2 * (daysIn s b).1)

/-- How the legislation of the converting institution treats a fraction of its own unit. -/
inductive Rounding where
  | down
  | up
  deriving DecidableEq, Repr

/-- Art. 15(3): `n` units of `source` converted into `target` for a person with table `s`. Last
    subparagraph: the days that correspond to a fraction of a month are an entire month, so a
    conversion into months is rounded up (Galati, for the 1972 wording, where the national rule
    did so). Assumption: for the other units the text sets no rule and the rounding `r` of the
    converting legislation applies. -/
def convert574 (s : DayScheme) (r : Rounding) (source target : Unit574) (n : Nat) : Nat :=
  if target == .months || r == .up then
    ceilDiv (n * (rate574 s source target).1) (rate574 s source target).2
  else n * (rate574 s source target).1 / (rate574 s source target).2

/-- Art. 15(3), point (vi): the most that the periods of one calendar year can give: 312, 264 or
    360 days, 52 weeks, 12 months or four quarters. Assumption: no ceiling for hours, which point
    (vi) does not name. -/
def annualMax574 (s : DayScheme) : Unit574 → Option Nat
  | .hours => none
  | .days => some s.perYear
  | .weeks => some 52
  | .months => some 12
  | .quarters => some 4

/-- Art. 15(3): the conversion of the periods completed in one calendar year, within the ceiling
    of point (vi). There is no rule that a full year stays a full year, unlike the second
    subparagraph of Art. 13(2) of 987/2009. -/
def convertYear574 (s : DayScheme) (r : Rounding) (source target : Unit574) (n : Nat) : Nat :=
  match annualMax574 s target with
  | none => convert574 s r source target n
  | some m => min (convert574 s r source target n) m

/-- Art. 15(3): periods given year by year, each year converted within its ceiling. -/
def convertYearly574 (s : DayScheme) (r : Rounding) (source target : Unit574) (years : List Nat) :
    Nat :=
  total (years.map (convertYear574 s r source target))

/-- The unit of 987/2009 that corresponds to a unit of 574/72 for a person with table `s`. Hours
    have none (Art. 13 of 987/2009 records them but `PeriodConversion` does not convert them). -/
def Unit574.to987 (s : DayScheme) : Unit574 → Option PeriodConversion.PeriodUnit
  | .hours => none
  | .days => some (.days s)
  | .weeks => some .weeks
  | .months => some .months
  | .quarters => some .quarters

/-- Every rate has a positive denominator. -/
theorem rate574_den_pos (s : DayScheme) (a b : Unit574) : 0 < (rate574 s a b).2 := by
  cases s <;> cases a <;> cases b <;> decide

/-- Art. 15(3)(iv): only in the six-day table are 13 weeks the days of a quarter (65 days against
    66 in the five-day table, 91 against 90 in the seven-day table); the text states the
    equivalence of 13 weeks directly. -/
theorem quarter_not_13_weeks (s : DayScheme) : 13 * s.perWeek = s.perQuarter ↔ s = .six := by
  cases s <;> decide

/-- Art. 15(3), point (vi): the ceilings are those of Art. 13(2) of 987/2009 for the same unit. -/
theorem annualMax_agree (s : DayScheme) (u : Unit574) (v : PeriodConversion.PeriodUnit)
    (h : u.to987 s = some v) : annualMax574 s u = some (PeriodConversion.annualMax v) := by
  cases u <;> simp [Unit574.to987] at h <;> subst h <;> rfl

/-- Art. 15(3), last subparagraph: a conversion into months never loses a fraction of a month. -/
theorem months_not_less (s : DayScheme) (r : Rounding) (a : Unit574) (n : Nat) :
    n * (rate574 s a .months).1 ≤ convert574 s r a .months n * (rate574 s a .months).2 := by
  simp only [convert574]
  exact le_ceilDiv_mul _ _ (rate574_den_pos s a .months)

/-- Art. 15(3), point (vi): the conversion of one calendar year never exceeds its ceiling. -/
theorem convertYear_le_max (s : DayScheme) (r : Rounding) (a b : Unit574) (n m : Nat)
    (h : annualMax574 s b = some m) : convertYear574 s r a b n ≤ m := by
  simp only [convertYear574, h]
  exact Nat.min_le_right _ _

/-- Art. 15(3)(a)(v) against Art. 13(1)(c)(iii) of 987/2009: for a six-day week or a
    self-employed person, weeks and months convert as under 987/2009. -/
theorem six_day_weeks_months_agree (r : Rounding) (n : Nat) :
    convert574 .six r .weeks .months n =
        PeriodConversion.convert .weeks .months n ∧
      convert574 .six .up .months .weeks n = PeriodConversion.convert .months .weeks n := by
  constructor <;> cases r <;> rfl

/-- Art. 15(3)(b)(v) against Art. 13(1)(c)(iii) of 987/2009: 22 weeks of a five-day week are
    110 days, exactly 5 months; 987/2009 converts through the six-day table, 132 days, and gives
    6 months. No rounding assumption is involved. -/
theorem five_day_weeks_months_differ (r : Rounding) :
    convert574 .five r .weeks .months 22 = 5 ∧ PeriodConversion.convert .weeks .months 22 = 6 := by
  cases r <;> decide

/-- Art. 15(3)(c)(v) against Art. 13(1)(c)(iii) of 987/2009: 13 weeks of a seven-day week are 91
    days, more than 3 months of 30 days, so 4 months; under 987/2009 13 weeks are 3 months. -/
theorem seven_day_weeks_months_differ (r : Rounding) :
    convert574 .seven r .weeks .months 13 = 4 ∧
      PeriodConversion.convert .weeks .months 13 = 3 := by
  cases r <;> decide

/-- Art. 15(3) against the second subparagraph of Art. 13(2) of 987/2009: 52 weeks of a five-day
    week, a full year, give 260 days, not the 264 days of a full year; 987/2009 gives 264. -/
theorem full_year_not_kept (r : Rounding) :
    convertYear574 .five r .weeks .days 52 = 260 ∧
      PeriodConversion.convertYear .weeks (.days .five) 52 = 264 := by
  cases r <;> decide

/-- Art. 15(3): the rounding of units other than months matters: 10 days of a six-day week are
    one week if the converting legislation rounds down, two if it rounds up, two under
    Art. 13(1)(e) of 987/2009 in every case. -/
theorem rounding_matters :
    convert574 .six .down .days .weeks 10 = 1 ∧ convert574 .six .up .days .weeks 10 = 2 ∧
      PeriodConversion.convert (.days .six) .weeks 10 = 2 := by
  decide

/-- Art. 15(3): with every fraction rounded up, the conversion between days and the other units
    of 987/2009 is that of Art. 13(1)(b) for the same table. -/
theorem days_agree_up (s : DayScheme) (n : Nat) :
    convert574 s .up .days .weeks n = PeriodConversion.convert (.days s) .weeks n ∧
      convert574 s .up .days .months n = PeriodConversion.convert (.days s) .months n ∧
      convert574 s .up .days .quarters n = PeriodConversion.convert (.days s) .quarters n ∧
      convert574 s .up .weeks .days n = PeriodConversion.convert .weeks (.days s) n ∧
      convert574 s .up .months .days n = PeriodConversion.convert .months (.days s) n ∧
      convert574 s .up .quarters .days n = PeriodConversion.convert .quarters (.days s) n := by
  cases s <;> simp [convert574, rate574, daysIn, PeriodConversion.convert, PeriodConversion.rate,
    DayScheme.perWeek, DayScheme.perMonth, DayScheme.perQuarter]

/-- Art. 15(3), point (vi): converted year by year, `k` calendar years give at most `k`
    ceilings. -/
theorem convertYearly_le (s : DayScheme) (r : Rounding) (a b : Unit574) (m : Nat)
    (h : annualMax574 s b = some m) (years : List Nat) :
    convertYearly574 s r a b years ≤ years.length * m := by
  unfold convertYearly574
  induction years with
  | nil => simp [total]
  | cons y ys ih =>
    simp only [List.map_cons, total, List.length_cons, Nat.add_mul, Nat.one_mul]
    have := convertYear_le_max s r a b y m h
    omega

end EuLaw.Social.OldPensionProcedure
