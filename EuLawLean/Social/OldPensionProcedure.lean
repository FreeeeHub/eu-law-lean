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
7. Arts. 42 and 43: the form that takes the place of supporting documents, and what each
   institution enters on it, by number of institutions involved and for a postponed legislation.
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
that of the person's working week, not of the scheme, and weeks and months are converted through the
person's own days, not the six-day scheme (`five_day_weeks_months_differ`,
`seven_day_weeks_months_differ`; equal for the six-day week, `six_day_weeks_months_agree`); a full
year does not stay a full year (`full_year_not_kept`); hours are converted; both coinciding
compulsory periods count under double affiliation (`double_affiliation_differs`); a claimant
residing in a Member State whose legislation applied to him submits the claim there and has no
choice of the last State (`no_choice_of_last_state`); the date of the claim has no derogation for
undisclosed periods (`no_late_disclosure_derogation`); a single institution pays provisionally, and
the payment is not open to appeal (`at_most_one_provisional_payer`); the degree of invalidity is
decided by the investigating institution without the condition of Annex VII
(`degree_without_annex`); the summarized statement is in the claimant's own language as of right;
the insurance history is due one year before pensionable age, where 987/2009 gives no figure. Where
the rules are the same, the module reuses the functions of `PensionProcedure` and proves the
equality. For fractions of units other than months, 574/72 sets no rule where Art. 13(1)(e) of
987/2009 always rounds up (`rounding_matters` shows what the choice changes).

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
* Case 176/78 Schaap, 5 April 1979, interpreted Art. 46(2) of the wording of Regulation (EEC)
  No 878/73, under which the amounts corresponding to voluntary periods were not taken into account
  "for the purposes of Article 46(3)" of 1408/71, then a ceiling on the total of the benefits: the
  voluntary amounts stayed outside the ceiling for every case of Art. 46(3), so that the worker is
  not deprived of the benefit of those periods (grounds 10 and 11). The consolidated Art. 46 refers
  to a differently worded Art. 46(3), the choice of the higher amount, and includes the increase in
  that comparison; both versions protect the voluntary periods, and the judgment is cited for that
  purpose only.
* Case C-275/91 Iacobelli, 3 February 1993: Art. 46(1), second subparagraph, of 1408/71 and
  Art. 36(4) do not prevent an institution to which a claim for invalidity pension was referred
  from awarding an old-age pension instead, which the worker preferred and for which he waived the
  invalidity pension.

Case 116/80 Celestre (Arts. 15 and 46 exclude less favourable national rules on overlapping
periods) is consistent with the model. No judgment in the CELLAR metadata interprets Arts. 37 to 39,
41 to 44, 47 to 50 or 52 to 58.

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
* Art. 35(1): the English text says the date on which sickness cash benefits "ceased to be
  granted"; the French text says "la date de l'expiration de la période d'octroi", as the French
  text of Art. 45(2) of 987/2009, whose English text says "the expiry date of the period for
  awarding these benefits". The French reading is followed: the same rule.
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

/-! ## Claims for benefits under Art. 39 of 1408/71 (Art. 35) -/

/-- Art. 35(1): the claims it governs: invalidity benefits under Arts. 37 to 39 of 1408/71, a
    career under legislations of Annex IV, part A, only, including the case of Art. 40(2), that is
    the regime of Art. 39 (`OldInvalidity.regime1408`). Arts. 41(1) and 42(2) of 1408/71
    (aggravation, resumption after withdrawal) lead back to the same provisions. -/
def underArt35 (c : OldInvalidity.Case1408) : Bool := OldInvalidity.regime1408 c == .art39

/-- Art. 35(1): the claim is submitted to the institution of the Member State whose legislation
    applied when the incapacity for work followed by invalidity (or its aggravation) occurred, or
    to the institution of the place of residence, which forwards it to the first institution. The
    rule is that of Art. 45(1) of 987/2009 (`PensionProcedure.typeAInstitution`). Case C-287/92
    Toosey: the institution of residence forwards the claim; it is not required to pay. -/
def institution35 (applicableAtIncapacity residence submittedTo : MemberState) :
    Option MemberState :=
  PensionProcedure.typeAInstitution applicableAtIncapacity residence submittedTo

/-- Art. 35(1): the date of submission to the institution of residence is the date of submission to
    the first institution; if sickness cash benefits were granted, the expiry date of the period
    for granting them is, where appropriate, the date of the claim. The English text says "the date
    on which such cash benefits ceased to be granted"; the French text ("la date de l'expiration de
    la période d'octroi") is that of Art. 45(2) of 987/2009, and is followed: the same rule
    (`PensionProcedure.typeASubmissionDate`). -/
def date35 (claimDate : Date) (cashBenefitsCeased : Option Date) : Date :=
  PensionProcedure.typeASubmissionDate claimDate cashBenefitsCeased

/-- Art. 35(1), Toosey: a claim submitted at the place of residence goes to the institution of the
    State of the incapacity, not to the institution of residence. -/
theorem residence_forwards (incapacity residence : MemberState) (h : incapacity ≠ residence) :
    institution35 incapacity residence residence = some incapacity ∧
      institution35 incapacity residence residence ≠ some residence := by
  simp [institution35, PensionProcedure.typeAInstitution, h]

/-- Art. 35(2): from the operative date of the benefits due after an aggravation in the case of
    Art. 41(1)(b) of 1408/71, the benefits of the institution initially responsible are cancelled
    or reduced to an amount not exceeding the supplement of Art. 41(1)(c)
    (`OldInvalidity.supplement41`). Art. 35(3): not in the Dutch case of Art. 41(1)(d)
    (`dutchRule`), where the last institution asks the Dutch institution for its amount instead;
    the previous amount is then kept here (the Dutch rule is `OldInvalidity.total41d`). -/
def initialAfterAggravation (dutchRule : Bool) (previous newTotal : Nat) : Nat :=
  if dutchRule then previous else OldInvalidity.supplement41 false true previous newTotal

/-- Art. 35(2) with Art. 41(1)(c) of 1408/71: the institution initially responsible pays no more
    than before, and the person keeps at least the previous amount. -/
theorem aggravation_amounts (previous newTotal : Nat) :
    initialAfterAggravation false previous newTotal ≤ previous ∧
      previous ≤ newTotal + initialAfterAggravation false previous newTotal := by
  refine ⟨?_, ?_⟩ <;>
    simp [initialAfterAggravation, OldInvalidity.supplement41, OldInvalidity.aggravationRule,
      Invalidity.aggravationSupplement] <;> omega

/-! ## Other claims: where, which institution, which date (Arts. 36 and 37) -/

/-- The residence of a claimant for Art. 36. -/
inductive Residence where
  | inState (s : MemberState)
  /-- Art. 36(3): a State which is not a Member State. -/
  | outside
  deriving DecidableEq, Repr

/-- A claim for old-age or survivors' benefits, or invalidity benefits outside Art. 35. -/
structure Claim574 where
  residence : Residence
  /-- The Member States to whose legislation the employed or self-employed person has been
      subject, in chronological order. -/
  subjectTo : List MemberState
  /-- The Member State of the institution to which the claim is submitted. -/
  submittedTo : MemberState
  /-- Art. 36(3), second subparagraph: the Member State of which the claimant is a national. -/
  nationality : Option MemberState := none
  /-- The date on which the claim is submitted. -/
  date : Date
  deriving DecidableEq, Repr

/-- The last Member State whose legislation applied. -/
def Claim574.last (c : Claim574) : Option MemberState := c.subjectTo.getLast?

/-- The person has been subject to the legislation of that Member State. -/
def Claim574.wasSubject (c : Claim574) (s : MemberState) : Bool := c.subjectTo.contains s

/-- Art. 36(1) to (3) and Art. 41(1): the investigating institution, the institution to which the
    claim is sent or forwarded under Art. 36.
    * Para. 1: the claim goes to the institution of the place of residence; if the person has not
      been subject to its legislation, it forwards the claim to the institution of the last
      Member State.
    * Para. 2: a claimant residing in a Member State to whose legislation the person has not been
      subject may submit the claim to the institution of the last Member State.
    * Para. 3: a claimant residing outside the Member States submits it to the competent
      institution of the last Member State; a claim submitted to the institution of the Member
      State of nationality is forwarded to it.
    `none`: a claim submitted otherwise, which Art. 36 does not route. Assumption: it stays a
    valid claim (Art. 36(4), Case C-335/95 Picard) and keeps its date (Art. 86(1) of 1408/71). -/
def investigating574 (c : Claim574) : Option MemberState :=
  match c.residence with
  | .inState r =>
    if c.submittedTo == r then (if c.wasSubject r then some r else c.last)
    else if !c.wasSubject r && c.last == some c.submittedTo then some c.submittedTo
    else none
  | .outside =>
    if c.last == some c.submittedTo then some c.submittedTo
    else if c.nationality == some c.submittedTo then c.last
    else none

/-- The same claim under Art. 45(4) of 987/2009, for a claimant residing in a Member State. -/
def Claim574.to987 (c : Claim574) (r : MemberState) : PensionProcedure.Claim :=
  { residence := r, subjectTo := c.subjectTo, submittedTo := c.submittedTo }

/-- Art. 36(1) and (2) against Arts. 45(4) and 47(1) of 987/2009: whenever Art. 36 designates an
    investigating institution for a claimant residing in a Member State, 987/2009 designates the
    same contact institution. -/
theorem investigating_agrees (c : Claim574) (r : MemberState) (hr : c.residence = .inState r)
    (s : MemberState) (h : investigating574 c = some s) :
    PensionProcedure.contactInstitution (c.to987 r) = some s := by
  simp only [investigating574, hr] at h
  simp only [PensionProcedure.contactInstitution, PensionProcedure.admissibleInstitution,
    PensionProcedure.everSubjectTo, PensionProcedure.lastLegislation, Claim574.to987]
  simp only [Claim574.wasSubject, Claim574.last] at h
  by_cases h1 : c.submittedTo = r
  · subst h1
    by_cases h2 : c.subjectTo.contains c.submittedTo = true <;> simp_all
  · by_cases h3 : c.subjectTo.contains r = false ∧ c.subjectTo.getLast? = some c.submittedTo
    · have hm : c.submittedTo ∈ c.subjectTo := List.mem_of_getLast? h3.2
      simp_all
    · simp_all

/-- Art. 36(1) against Art. 45(4) of 987/2009: a claimant residing in a Member State whose
    legislation applied to the person submits the claim there; Art. 36 gives no choice of the
    institution of the last Member State, which 987/2009 gives. -/
theorem no_choice_of_last_state (r l : MemberState) (before : List MemberState) (d : Date)
    (hne : l ≠ r) (hr : r ∈ before) :
    investigating574 ⟨.inState r, before ++ [l], l, none, d⟩ = none ∧
      PensionProcedure.contactInstitution ⟨r, before ++ [l], l⟩ = some l := by
  constructor
  · simp [investigating574, Claim574.wasSubject, hne, hr]
  · simp [PensionProcedure.contactInstitution, PensionProcedure.admissibleInstitution,
      PensionProcedure.everSubjectTo, PensionProcedure.lastLegislation]

/-- Art. 36(1), third sentence, Art. 36(4) and Case 108/75 Balsamo: the claim is one claim for all
    the institutions concerned, and its date is the date of submission, also after forwarding. A
    claim submitted otherwise keeps its date under Art. 86(1) of 1408/71 (Picard: Art. 36(4)
    applies whatever the route). Regulation 574/72 has no counterpart of Art. 45(6) of 987/2009
    (later date where the claimant did not disclose periods). -/
def claimDate574 (c : Claim574) (_institution : MemberState) : Date := c.date

/-- Art. 36 against Art. 45(6) of 987/2009: a claimant who, though asked, did not disclose periods
    in a Member State and completes the claim later keeps the date of the claim under 574/72; under
    987/2009 the date for that institution is the date of completion, failing a more favourable
    national provision. -/
theorem no_late_disclosure_derogation (c : Claim574) (s : MemberState) (completed : Date) :
    claimDate574 c s = c.date ∧
      PensionProcedure.submissionDate c.date (some completed) false = completed :=
  ⟨rfl, rfl⟩

/-- Art. 36(4): the claim involves the concurrent award of benefits under the legislations of all
    the Member States whose conditions the claimant satisfies, except those under which the
    claimant asks for postponement of old-age benefits (Art. 44(2) of 1408/71). Picard: whatever
    the institution to which the claim was sent. Case C-275/91 Iacobelli: the institution may
    award an old-age pension instead of an invalidity pension waived for it (an input here). -/
def concurrentAward (ls : List PensionCoordination.Legislation) : List MemberState :=
  (ls.filter fun l => l.conditionsSatisfied && !l.deferred).map (·.state)

/-- Art. 36(4): the concurrent award stays within the legislations processed under Art. 44(2)
    of 1408/71 (`OldPensionCoordination.processedUnder`). -/
theorem concurrent_within_processed (ls : List PensionCoordination.Legislation)
    (s : MemberState) (h : s ∈ concurrentAward ls) :
    s ∈ OldPensionCoordination.processedUnder ls := by
  simp only [concurrentAward, OldPensionCoordination.processedUnder, List.mem_map,
    List.mem_filter] at h ⊢
  obtain ⟨l, ⟨hl, hc⟩, hs⟩ := h
  refine ⟨l, ⟨hl, ?_⟩, hs⟩
  simp only [Bool.and_eq_true, Bool.not_eq_true'] at hc
  simp [PensionCoordination.determinesEntitlement, hc.2]

/-- Art. 37(a): the Member State whose form and supporting documents the claim follows: the State
    of residence in the case of Art. 36(1), the last Member State in the cases of Art. 36(2) and
    (3). Art. 46(1) of 987/2009 takes the legislation of the institution to which the claim is
    submitted (`PensionProcedure.formalitiesOf`). -/
def formOf574 (c : Claim574) : Option MemberState :=
  match c.residence with
  | .inState r => if c.submittedTo == r then some r else c.last
  | .outside => c.last

/-- Art. 37(d): a postponement of old-age benefits has effect under a legislation only if the
    claimant specifies it; the rule of Art. 46(2) of 987/2009 (`PensionProcedure.defermentRequested`
    is reused). -/
def postponed37 (specified : List MemberState) (s : MemberState) : Bool :=
  PensionProcedure.defermentRequested specified s

/-! ## Members of the family residing in another Member State (Art. 38) -/

/-- A member of the family, children excepted, for Arts. 39(4) and 47(3) of 1408/71. -/
structure FamilyMember38 where
  /-- Resides in a Member State other than that of the institution responsible for the award. -/
  residesElsewhere : Bool
  /-- Art. 38(1): the certified statement of the institution of residence, or the recent civil
      status documents that the institution may require instead, has been supplied. -/
  evidenced : Bool
  /-- Art. 38(2): the legislation requires that members of the family live under the same roof as
      the pensioner. -/
  sameRoofRequired : Bool := false
  sameRoof : Bool := false
  /-- Art. 38(2): documents prove the regular transmission of part of the claimant's earnings. -/
  regularTransmission : Bool := false
  deriving DecidableEq, Repr

/-- Art. 38: the member is taken into account. A member residing elsewhere needs the statement or
    documents of para. 1; where the legislation requires the same roof, a member residing elsewhere
    who does not satisfy it is taken into account if the regular transmission of earnings proves
    that he or she is mainly dependent on the claimant (para. 2). -/
def counted38 (m : FamilyMember38) : Bool :=
  (!m.residesElsewhere || m.evidenced) &&
    (!m.sameRoofRequired || m.sameRoof || (m.residesElsewhere && m.regularTransmission))

/-- Art. 38(2): living apart in another Member State is no bar under a same-roof rule. -/
theorem same_roof_replaced (m : FamilyMember38) (he : m.residesElsewhere = true)
    (hv : m.evidenced = true) (ht : m.regularTransmission = true) : counted38 m = true := by
  simp [counted38, he, hv, ht]

/-! ## Investigation of claims and degree of invalidity (Arts. 39 to 41, 43 and 44) -/

/-- Art. 39(4): Arts. 41 to 50 of 574/72 do not apply to the investigation of claims under
    Art. 35 (Art. 39 of 1408/71); Art. 47(3) of 987/2009 excludes Arts. 48 to 52 of 987/2009 for
    claims under Art. 44 of 883/2004 (`PensionProcedure.investigationRulesApply`). In both, the
    provisional payments and the summary of decisions do not apply. -/
def investigationRules574 (underArt35 : Bool) : Bool := !underArt35

/-- Art. 39(3): in the case of Art. 39(3) of 1408/71 (the conditions of the legislation of the
    incapacity not satisfied), the investigating institution forwards the file to the institution
    with which the person was last insured; otherwise it keeps it. -/
def fileWith39 (investigating lastInsured : MemberState) (art39_3 : Bool) : MemberState :=
  if art39_3 then lastInsured else investigating

/-- Art. 40: each institution may have the claimant examined by a doctor of its choice, except
    where Art. 40(4) of 1408/71 applies (a decision binding under Annex V,
    `OldInvalidity.degreeBinding1408`); it takes into consideration the documents, medical reports
    and administrative information of the other institutions. The rule of Art. 49(2) of 987/2009
    (`PensionProcedure.ownExaminationAllowed`). Case C-279/97 Voeten and Beckers: for a first
    assessment, the own examination needs no prior examination by the institution of residence. -/
def ownDoctor40 (decisionBinding : Bool) : Bool := !decisionBinding

/-- Art. 41(2): the institutions to which the investigating institution notifies the claim, so that
    all investigate it at the same time: those of every other Member State concerned. -/
def notifiedTo41 (c : Claim574) : List MemberState :=
  match investigating574 c with
  | some k => (dedup c.subjectTo).filter (· != k)
  | none => []

/-- Art. 41(2) against Art. 47(4) of 987/2009: where the routing agrees, the claim goes to the same
    institutions. -/
theorem notified_agrees (c : Claim574) (r : MemberState) (hr : c.residence = .inState r)
    (s : MemberState) (h : investigating574 c = some s) :
    notifiedTo41 c = PensionProcedure.claimSentTo (c.to987 r) := by
  have h987 := investigating_agrees c r hr s h
  unfold notifiedTo41 PensionProcedure.claimSentTo
  rw [h, h987]
  rfl

/-- What an institution enters on the form of Art. 42(1). -/
inductive FormEntry where
  /-- The periods of insurance or residence completed under its legislation. -/
  | periods
  /-- The benefit due on those periods only. -/
  | ownAmount
  /-- The theoretical and actual amounts under Art. 46(2) of 1408/71. -/
  | proRataAmounts
  deriving DecidableEq, Repr

/-- Art. 42(2): once forwarded to the institution of another Member State, the form of Art. 42(1)
    takes the place of supporting documents: that institution asks for supporting documents of
    the periods stated on it only where no form has reached it. -/
def supportingDocumentsNeeded42 (formForwarded : Bool) : Bool := !formForwarded

/-- Art. 42(2): a forwarded form is never followed by a request for supporting documents. -/
theorem form_replaces_documents : supportingDocumentsNeeded42 true = false := rfl

/-- Art. 43(2), (3) and (5): what an institution other than the investigating institution enters on
    the form when it first returns it. A postponed legislation: its periods only (para. 5). The
    only other institution involved: periods, own amount and pro rata amounts, but without the
    latter if the own amount can be given at once and the pro rata calculation takes appreciably
    longer (para. 2). One of two or more other institutions: its periods, with its own amount if a
    right exists on its periods alone and the amount can be given at once; the pro rata amounts
    come in a second round, after the investigating institution has sent all the forms
    (para. 3). -/
def firstReturn43 (postponed onlyOther ownRightQuick proRataSlow : Bool) : List FormEntry :=
  if postponed then [.periods]
  else if onlyOther then
    if ownRightQuick && proRataSlow then [.periods, .ownAmount]
    else [.periods, .ownAmount, .proRataAmounts]
  else if ownRightQuick then [.periods, .ownAmount] else [.periods]

/-- Art. 43(5): a postponed legislation never enters amounts. -/
theorem postponed_periods_only (o q p : Bool) : firstReturn43 true o q p = [.periods] := rfl

/-- Art. 43(4): the investigating institution informs the others where Art. 40(2) of 1408/71, or
    Art. 48(2) or (3) (periods of less than one year, `relieved`), applies. Art. 47(7) of 987/2009
    is the same rule with Art. 46(2) and Art. 57(2) or (3) of 883/2004
    (`PensionProcedure.shortPeriodsToReport`). -/
def inform43_4 (art40_2 : Bool) (cs : List PensionClaim) : Bool :=
  art40_2 || PensionProcedure.shortPeriodsToReport cs

/-- Art. 44(1) to (3): the institutions to which the decision on the degree of invalidity goes in
    turn: the investigating institution; if the conditions of its legislation other than the
    degree of invalidity are not fulfilled, the institution of the last Member State; where
    necessary, that of the first Member State. `subjectTo` is in chronological order. -/
def referralOrder44 (investigating : MemberState) (subjectTo : List MemberState) :
    List MemberState :=
  investigating :: (subjectTo.getLast?.toList ++ subjectTo.head?.toList)

/-- Art. 44: the only institution empowered to decide on the degree of invalidity where Art. 40(4)
    of 1408/71 makes the decision binding: the first in the order of referral whose conditions of
    entitlement are fulfilled (`eligible`, taking Art. 45 of 1408/71 into account). -/
def decidingInstitution44 (eligible : MemberState → Bool) (investigating : MemberState)
    (subjectTo : List MemberState) : Option MemberState :=
  (referralOrder44 investigating subjectTo).find? eligible

/-- Art. 44 against Art. 49(1) of 987/2009: the rule is that of 987/2009 with every legislation in
    Annex VII: 574/72 starts with the investigating institution without any condition on its
    legislation. -/
theorem degree_without_annex (eligible : MemberState → Bool) (k : MemberState)
    (l : List MemberState) :
    decidingInstitution44 eligible k l =
      PensionProcedure.decidingInstitution (fun _ => true) eligible k l := by
  simp [decidingInstitution44, referralOrder44, PensionProcedure.decidingInstitution,
    PensionProcedure.referralOrder, PensionProcedure.firstAuthorised]

/-- Art. 44(1): an investigating institution whose conditions are fulfilled decides. -/
theorem investigating_decides (eligible : MemberState → Bool) (k : MemberState)
    (l : List MemberState) (h : eligible k = true) :
    decidingInstitution44 eligible k l = some k := by
  simp [decidingInstitution44, referralOrder44, h]

/-! ## Provisional payments and advances (Arts. 45 and 49(1)) -/

/-- The position of one institution concerned when the investigating institution establishes who
    pays on a provisional basis. -/
structure Position45 where
  state : MemberState
  /-- Art. 45(1) and (2): the benefit acquired under its legislation on its periods alone, if
      any. -/
  ownRight : Option Nat
  deriving DecidableEq, Repr

/-- What is paid before the decisions. -/
inductive Provisional where
  /-- Art. 45(1) to (3): benefits on a provisional basis. -/
  | benefit (payer : MemberState) (amount : Nat)
  /-- Art. 45(5): a recoverable advance from the investigating institution. -/
  | advance (payer : MemberState) (amount : Nat)
  | nothing
  deriving DecidableEq, Repr

/-- Art. 45(1), (2), (3) and (5): the single institution that pays before the decisions.
    1. The investigating institution, if the claimant is entitled under its legislation without
       foreign periods; it pays immediately.
    2. Otherwise an institution under whose legislation a right is acquired on its own periods,
       once informed; if several, the one that first informed the investigating institution
       (`others` is in that order).
    3. Otherwise, if a right is acquired under Art. 46(2) of 1408/71, a recoverable advance paid by
       the investigating institution, as close as possible to the amount the claimant will
       probably be awarded (`probableAward`, an input). -/
def provisional45 (investigating : Position45) (others : List Position45)
    (probableAward : Option Nat) : Provisional :=
  match investigating.ownRight with
  | some a => .benefit investigating.state a
  | none =>
    match others.find? (·.ownRight.isSome) with
    | some p => .benefit p.state (p.ownRight.getD 0)
    | none =>
      match probableAward with
      | some a => .advance investigating.state a
      | none => .nothing

/-- The institutions that pay before the decisions. -/
def Provisional.payers : Provisional → List MemberState
  | .benefit s _ => [s]
  | .advance s _ => [s]
  | .nothing => []

/-- Art. 50(1) and (2) of 987/2009: every institution pays its independent benefit or an advance on
    its pro rata benefit (`PensionProcedure.interimAmount`). -/
def payers987 (ps : List (Position45 × Option Nat)) : List MemberState :=
  (ps.filter fun p => decide (0 < PensionProcedure.interimAmount p.1.ownRight p.2)).map
    (·.1.state)

/-- Art. 45 against Art. 50 of 987/2009: under 574/72 at most one institution pays before the
    decisions. -/
theorem at_most_one_provisional_payer (i : Position45) (os : List Position45) (a : Option Nat) :
    (provisional45 i os a).payers.length ≤ 1 := by
  unfold provisional45
  split
  · simp [Provisional.payers]
  · split
    · simp [Provisional.payers]
    · split <;> simp [Provisional.payers]

/-- Art. 45(1): an investigating institution entitled on its own periods pays, whatever the
    others. -/
theorem investigating_pays_first (i : Position45) (a : Nat) (h : i.ownRight = some a)
    (os : List Position45) (p : Option Nat) : provisional45 i os p = .benefit i.state a := by
  simp [provisional45, h]

/-- Art. 45(5): an advance is paid only by the investigating institution. -/
theorem advance_by_investigating (i : Position45) (os : List Position45) (p : Option Nat)
    (s : MemberState) (a : Nat) (h : provisional45 i os p = .advance s a) : s = i.state := by
  unfold provisional45 at h
  split at h
  · simp at h
  · split at h
    · simp at h
    · split at h
      · simp at h
        exact h.1.symm
      · simp at h

/-- Art. 45(4): the notice the paying institution gives the claimant. -/
structure Notice45 where
  /-- The measure is provisional. -/
  provisional : Bool
  /-- The measure is open to appeal. -/
  appealOpen : Bool
  deriving DecidableEq, Repr

/-- Art. 45(4): the payment is always provisional and not open to appeal. Art. 50(1) and (3) of
    987/2009: the payment of the independent benefit is provisional only if its amount might be
    affected by the investigation, and the notice states any rights of appeal. Case 53/79 Damiani:
    a national court may still grant interest under national law on benefits that should have been
    paid under Art. 45(1). -/
def notice45 : Notice45 := { provisional := true, appealOpen := false }

/-- Art. 45(4) against Art. 50(1) of 987/2009: an independent benefit whose amount cannot be
    affected is definitive under 987/2009, provisional under 574/72. -/
theorem always_provisional (a : Nat) :
    notice45.provisional = true ∧
      PensionProcedure.independentPayment (some a) false = some (a, .definitive) :=
  ⟨rfl, rfl⟩

/-- Recovery out of arrears: the part of the arrears due from an institution that is set off
    against the amount paid on a provisional basis or as an advance. Case 111/80 Fanara: no more
    than what was actually paid; the rest of the arrears goes to the claimant (Art. 111 of 574/72,
    cited, governs the recovery). -/
def retainedFromArrears (paidBefore arrears : Nat) : Nat := min paidBefore arrears

/-- Fanara: what the claimant receives of the arrears. -/
def arrearsToClaimant (paidBefore arrears : Nat) : Nat :=
  arrears - retainedFromArrears paidBefore arrears

/-- Fanara: nothing beyond the amount paid before is kept, and the arrears are fully accounted
    for. -/
theorem fanara_bound (paid arrears : Nat) :
    retainedFromArrears paid arrears ≤ paid ∧
      retainedFromArrears paid arrears + arrearsToClaimant paid arrears = arrears := by
  simp only [arrearsToClaimant, retainedFromArrears]
  omega

/-- Art. 49(1): the grounds of recalculation of 1408/71 to which Art. 45 applies mutatis
    mutandis. -/
inductive Recalculation49 where
  /-- Art. 43(3) of 1408/71: benefits of the other institutions on conversion of type A
      invalidity benefits into old-age benefits. -/
  | art43_3
  /-- Art. 43(4): recalculation of Art. 39 benefits. -/
  | art43_4
  /-- Art. 49(2): conditions of another legislation satisfied, or a postponed benefit claimed. -/
  | art49_2
  /-- Art. 49(3): conditions of a legislation no longer satisfied. -/
  | art49_3
  /-- Art. 51(2): altered method of determination or rules of calculation. -/
  | art51_2
  deriving DecidableEq, Repr

/-- Art. 49(1): during a recalculation, provisional payment as under Art. 45. -/
def provisionalDuringRecalculation (_g : Recalculation49) (investigating : Position45)
    (others : List Position45) (probableAward : Option Nat) : Provisional :=
  provisional45 investigating others probableAward

/-- Art. 49(1): every ground keeps the single payer of Art. 45. -/
theorem recalculation_single_payer (g : Recalculation49) (i : Position45) (os : List Position45)
    (a : Option Nat) : (provisionalDuringRecalculation g i os a).payers.length ≤ 1 :=
  at_most_one_provisional_payer i os a

/-! ## Voluntary or optional continued insurance (Arts. 46 and 47) -/

/-- Art. 46: the theoretical and actual amounts under Art. 46(2) of 1408/71 rest on the periods
    counted under Art. 15(1)(b) to (d) (first paragraph; Case C-45/92 Lepore). The actual amount is
    increased by the amount corresponding to the periods of voluntary or optional continued
    insurance left out under Art. 15(1)(b), calculated under the legislation under which they were
    completed (second paragraph, `PensionProcedure.proRataWithVoluntary`, the rule of Art. 43(2) of
    987/2009). The comparison of Art. 46(3) of 1408/71 is made with that increase (third
    paragraph): the person receives the higher of the independent benefit and the increased pro
    rata benefit. -/
def award46 (independent : Option Nat) (theoretical own totalPeriods voluntaryAmount : Nat) : Nat :=
  max (independent.getD 0)
    (PensionProcedure.proRataWithVoluntary theoretical own totalPeriods voluntaryAmount)

/-- Art. 46: the voluntary periods left out of the aggregation are never lost. -/
theorem voluntary_kept (i : Option Nat) (t own tot v : Nat) : v ≤ award46 i t own tot v :=
  Nat.le_trans (PensionProcedure.voluntary_le_withVoluntary t own tot v) (Nat.le_max_right _ _)

/-- Art. 46, third paragraph: the increase can decide the comparison. With an independent benefit
    of 500, a pro rata benefit of 450 and an increase of 80, the person receives 530; compared
    without the increase, the independent benefit of 500 would be the higher. -/
theorem increase_in_comparison :
    award46 (some 500) 900 1 2 80 = 530 ∧ max 500 (proRata 900 1 2) = 500 := by decide

/-- Art. 47 and Art. 46a(3)(c) of 1408/71: the institution of each Member State calculates the part
    of its benefit that corresponds to periods of voluntary or optional continued insurance, which
    the rules against overlapping of another Member State leave out. The amount of a foreign
    benefit taken into account by those rules is the rest (`voluntaryPart`, the part calculated by
    the foreign institution). Art. 46a(3)(c) as modelled in `OldPensionCoordination.taken46a`
    leaves out a benefit that is wholly voluntary; Art. 47 applies it to the part of a benefit. -/
def taken47 (r : PensionCoordination.OverlapRule) (gross voluntaryPart : Nat) : Nat :=
  OldPensionCoordination.taken46a r
    { gross := gross - voluntaryPart, net := gross - voluntaryPart }

/-- Art. 47: a benefit without voluntary periods is taken into account as under Art. 46a(3). -/
theorem taken47_no_voluntary (r : PensionCoordination.OverlapRule) (g n : Nat) :
    taken47 r g 0 = OldPensionCoordination.taken46a r { gross := g, net := n } := by
  simp [taken47, OldPensionCoordination.taken46a]

/-- Art. 47: a benefit resting only on voluntary periods is not taken into account at all, as under
    Art. 46a(3)(c). -/
theorem taken47_all_voluntary (r : PensionCoordination.OverlapRule) (g n : Nat) :
    taken47 r g g = OldPensionCoordination.taken46a r { gross := g, net := n, voluntary := true } :=
  by simp [taken47, OldPensionCoordination.taken46a]

/-- Art. 47: the voluntary part never increases what is taken into account. -/
theorem taken47_le (r : PensionCoordination.OverlapRule) (g v : Nat) :
    taken47 r g v ≤ taken47 r g 0 := by
  unfold taken47 OldPensionCoordination.taken46a
  cases r.countsForeign <;> simp <;> omega

/-! ## Decisions, summarized statement and appeals (Arts. 48 and 49(2)) -/

open EuLaw.Institutions.Languages (Lang)

/-- Art. 48(1): the investigating institution communicates the decisions to the claimant, appended
    to a summarized statement, once it has received the final decision of every institution
    concerned (the condition of `PensionProcedure.summaryDue`, reused). -/
def statementDue48 (concerned : List MemberState) (ds : List PensionProcedure.Decision) : Bool :=
  PensionProcedure.summaryDue concerned ds

/-- Art. 48(1): the summarized statement is in the claimant's own language. Art. 48(1) of
    987/2009: in the language of the institution or, at the claimant's request, in an official
    language of his or her choice (`summaryLanguage987`). `Lang` holds the official languages of
    the Union only; a claimant whose own language is not one of them is outside the model. -/
def summaryLanguage574 (own : Lang) : Lang := own

/-- Art. 48(1) of 987/2009: the language of the summary. -/
def summaryLanguage987 (institution : Lang) (requested : Option Lang) : Lang :=
  requested.getD institution

/-- Art. 48(1) against Art. 48(1) of 987/2009: without a request, a claimant whose language is not
    that of the institution receives the summary in his own language only under 574/72. -/
theorem own_language_as_of_right (own institution : Lang) (h : own ≠ institution) :
    summaryLanguage574 own = own ∧ summaryLanguage987 institution none ≠ own :=
  ⟨rfl, fun e => h e.symm⟩

/-- Art. 48(1), last sentence: the periods for appeal against each decision commence only on the
    date of receipt of the summarized statement by the claimant, whatever the date of the decision.
    Under Art. 48 of 987/2009 each institution notifies its decision to the claimant directly and
    only the review of Art. 48(2) runs from the receipt of the summary. `limitDays` is the national
    period for appeal, counted in days (`PensionProcedure.reviewInTime`). -/
def appealInTime48 (_decisionDate statementReceived appeal : Date) (limitDays : Nat) : Bool :=
  PensionProcedure.reviewInTime statementReceived appeal limitDays

/-- Art. 48(1): an appeal on the day the statement is received is in time, however old the
    decision. -/
theorem appeal_on_receipt (d r : Date) (n : Nat) : appealInTime48 d r r n = true :=
  PensionProcedure.review_on_receipt r n

/-- Art. 49(2): after a recalculation, withdrawal or suspension, the institution that decided
    informs the person concerned and each institution on which the person has a claim; the period
    for appeal runs from the receipt of the decision. The institutions to inform are those of
    Art. 51(2) of 987/2009 (`PensionProcedure.institutionsToInform`), and so is the rule. -/
def toInform49 (deciding : MemberState) (entitledIn : List MemberState)
    (d : PensionProcedure.LaterDecision) : List MemberState :=
  PensionProcedure.institutionsToInform deciding entitledIn d

/-! ## Measures to accelerate the award (Art. 50) -/

/-- Art. 50(1)(a)(i) and (iv): when a national of one Member State becomes subject to the
    legislation of another, the pensions institution of the latter forwards the identification
    information at registration. Stateless persons and refugees count as nationals of the Member
    State to whose legislation they were first subject. -/
def registrationInfoDue (nationality : Option MemberState) (statelessOrRefugee : Bool)
    (firstSubject newState : MemberState) : Bool :=
  let n := if statelessOrRefugee then some firstSubject else nationality
  match n with
  | some s => s != newState
  | none => false

/-- Art. 50(1)(b): at the request of the person or of the institution with which the person is
    insured, the institutions draw up the insurance history, starting not later than one year
    before the person reaches pensionable age. Ages in months. -/
def historyDue50 (requested : Bool) (ageMonths pensionableAgeMonths : Nat) : Bool :=
  requested && decide (pensionableAgeMonths ≤ ageMonths + 12)

/-- Art. 50(1)(b) against Art. 52(1)(b) of 987/2009: 574/72 fixes the lead time at one year where
    987/2009 says "sufficiently in advance" (`PensionProcedure.advanceInformationDue`, lead time an
    input): on request, the two coincide with a lead of 12 months. -/
theorem history_one_year (a m : Nat) :
    historyDue50 true a m = PensionProcedure.advanceInformationDue a m 12 := by
  simp [historyDue50, PensionProcedure.advanceInformationDue]

/-- Art. 50(1)(b): at eleven months from pensionable age a requested history is due; it need not
    be drawn up at thirteen months. -/
theorem history_window : historyDue50 true 769 780 = true ∧ historyDue50 true 767 780 = false := by
  decide

/-! ## Administrative checks and medical examinations (Arts. 51 and 52) -/

/-- Art. 51(1): the institution that carries out administrative checks and medical examinations of
    a recipient (in particular of the benefits of points (a) to (f)) staying or residing in a
    Member State other than that of the institution responsible for payment: the institution of the
    place of stay or residence, at the request of the paying institution, under its own
    procedures. `none`: the recipient is in the State of the paying institution, outside
    Art. 51. -/
def checkingInstitution51 (payer placeOfStay : MemberState) : Option MemberState :=
  if placeOfStay == payer then none else some placeOfStay

/-- Art. 51(1), Case C-279/97 Voeten and Beckers: the paying institution carries out its own checks
    of a recipient residing elsewhere only after asking the institution of residence, unless the
    recipient freely and unambiguously waives that examination. It keeps the right to an
    examination by a doctor of its choice. -/
def ownCheckAllowed51 (residenceInstitutionAsked waived : Bool) : Bool :=
  residenceInstitutionAsked || waived

/-- Art. 51(1), Case C-344/89 Martínez Vidal: the recipient may be required to travel to the Member
    State of the paying institution for that examination if the institution bears the travel and
    accommodation costs and the recipient is fit to travel. -/
def travelMayBeRequired51 (costsBorne fitToTravel : Bool) : Bool := costsBorne && fitToTravel

/-- Art. 51(2): the institution of the place of stay or residence reports to the paying
    institution if the recipient is employed or self-employed, or has means above the prescribed
    limit, with the earnings or means of the last complete quarter. -/
def reportDue51 (working meansAboveLimit : Bool) : Bool := working || meansAboveLimit

/-- Art. 52: when a person recovers the right to benefits after a suspension while residing in a
    Member State other than the competent State, the institutions exchange the information for
    the resumption. -/
def exchangeDue52 (rightRecovered : Bool) (residence competent : MemberState) : Bool :=
  rightRecovered && residence != competent

/-! ## Payment of benefits (Arts. 53 to 59) -/

/-- Art. 53(1): how an institution pays a person residing in another Member State: directly, or
    through the liaison body of that State or the institution of the place of residence (the paying
    body) under Arts. 54 to 58. The procedure of each institution is in Annex 6 (an input). -/
inductive Method53 where
  | direct
  | throughPayingBody
  deriving DecidableEq, Repr

/-- Art. 53(1): an institution that pays directly notifies the institution of the place of
    residence. -/
def notifyResidence53 : Method53 → Bool
  | .direct => true
  | .throughPayingBody => false

/-- Art. 54: the detailed schedule of payments reaches the paying body not later than 20 days
    before the date on which the benefits become due. Assumption: calendar days counted backwards
    from the due date. -/
def scheduleInTime54 (due received : Date) : Bool := decide (received.toDays + 20 ≤ due.toDays)

/-- Art. 55(1): the institution responsible for payment pays the sum ten days before the due date,
    into an account in favour of the paying body; the payment discharges all liability. -/
def fundsDate55 (due : Date) : Date := Date.ofDays (due.toDays - 10)

/-- Arts. 54 and 55: a schedule received in time arrives at least ten days before the funds. -/
theorem schedule_before_funds (due received : Date) (h : scheduleInTime54 due received = true) :
    received.toDays + 10 ≤ (fundsDate55 due).toDays := by
  simp only [scheduleInTime54, decide_eq_true_eq] at h
  simp only [fundsDate55, Date.toDays_ofDays]
  omega

/-- Art. 56(2): the paying body discontinues all payment as soon as it learns of a circumstance
    justifying suspension or withdrawal, or of a transfer of residence to another State. -/
def continuePayment56 (groundForSuspension transferredResidence : Bool) : Bool :=
  !(groundForSuspension || transferredResidence)

/-- Art. 57(4): at the settlement of accounts, the difference between the sums paid by the
    institution responsible for payment and the payments accounted for by the paying body is
    entered against the sums the institution pays subsequently under the same heading. -/
def nextTransfer57 (nextSchedule paidIn accountedFor : Nat) : Nat :=
  nextSchedule - (paidIn - accountedFor)

/-- Art. 57(4): what was paid in and not paid out is never paid twice: the next transfer and the
    unpaid balance add up to the next schedule (when the balance does not exceed it). -/
theorem settlement57 (next paidIn accounted : Nat) (h : paidIn - accounted ≤ next) :
    nextTransfer57 next paidIn accounted + (paidIn - accounted) = next := by
  unfold nextTransfer57
  omega

/-- Art. 58: the expenses of payment, in particular postal and bank charges, may be recovered from
    the recipient by the paying body under the conditions of its legislation
    (`allowedByLaw`). -/
def paidToRecipient58 (amount expenses : Nat) (allowedByLaw : Bool) : Nat :=
  if allowedByLaw then amount - expenses else amount

/-- Art. 59, Case 261/84 Scaletta: the notification of a transfer of residence may be made in any
    form and at any time; a missing or late notification does not cost the benefits due between
    the transfer and the date the institution learns of it, if the conditions were fulfilled. The
    months due in that interval: months are numbered, `transfer` is the month of the transfer,
    `notified` that of the notification, `fulfilled k` says whether the conditions were fulfilled
    in month `k`. The reading the Court rejected paid nothing before the notification. -/
def monthsDue59 (fulfilled : Nat → Bool) (transfer notified : Nat) : Nat :=
  ((List.range (notified - transfer)).filter fun k => fulfilled (transfer + k)).length

/-- Art. 59, Scaletta: where the conditions were fulfilled throughout, every month between the
    transfer and the notification is due, where the rejected reading gave none. -/
theorem late_notice_no_loss (fulfilled : Nat → Bool) (h : ∀ k, fulfilled k = true)
    (transfer notified : Nat) : monthsDue59 fulfilled transfer notified = notified - transfer := by
  simp only [monthsDue59, h]
  rw [List.filter_eq_self.mpr (fun _ _ => rfl), List.length_range]

/-- Art. 59, Scaletta: never more months than the interval. -/
theorem monthsDue59_le (fulfilled : Nat → Bool) (transfer notified : Nat) :
    monthsDue59 fulfilled transfer notified ≤ notified - transfer := by
  unfold monthsDue59
  exact Nat.le_trans (List.length_filter_le _ _) (by simp)

end EuLaw.Social.OldPensionProcedure
