import EuLawLean.Time.FixedDates

/-!
# Regulation (EEC, Euratom) No 1182/71: the other periods of Art. 3

Source <https://eur-lex.europa.eu/eli/reg/1971/1182/1971-06-08/eng>, consolidated
01971R1182-19710608 (never amended). `Reg1182_71` models ordinary forward periods in days,
weeks, months and years. This module completes Art. 3 with:

* periods expressed in hours of any length (Art. 3(1) first subparagraph, Art. 3(2)(a)),
  never moved by Art. 3(4), which applies only to periods "expressed otherwise than in hours";
* periods expressed in working days, the express exception of Art. 3(3);
* periods with parts of months, counted as thirty days a month (Art. 3(2)(d));
* periods calculated retroactively from a given date or event, to which the extension of
  Art. 3(4) does not apply (Art. 3(4) second subparagraph).

Readings, stated as assumptions:

* Art. 3(5) ("any period of two days or more") is read as applying to periods expressed in
  days, weeks, months or years only. A period expressed in hours is governed by Art. 3(2)(a)
  alone. `hoursWithMinimum` gives the other reading (48 hours or more treated as two days) and
  `hourly_le_withMinimum` proves that it can only extend the period.
* A retroactive period runs backwards from the day of the event, which is excluded (Art. 3(1)),
  and is the mirror image of Art. 3(2)(b) and (c): a period of `n` days before day `D` covers
  days `D - n` to `D - 1`, a period of months covers the days back to the same date in the
  earlier month, or to the last day of that month if the date does not exist in it. An action
  to be taken "at least" such a period before the event must be taken by the end of the day
  preceding the first day of the period (`retroDeadline`). No Saturday, Sunday or holiday rule
  moves it (Art. 3(4) second subparagraph), and Art. 3(5), which concerns the working days a
  period must leave for action within it, is not applied to it.
* A period of `n` working days ends with the expiry of the `n`-th working day after the day of
  the event, which is excluded under Art. 3(1).
-/

namespace EuLaw.Time.Reg1182_71

open EuLaw.Time

/-! ## Hours (Art. 3(1) first subparagraph, Art. 3(2)(a)) -/

/-- Art. 3(1) first subparagraph and Art. 3(2)(a): on a continuous hour index, a period of
    `n` hours from an event during hour `h` starts at the beginning of hour `h + 1` and ends with
    the expiry of hour `h + n`, that is at the beginning of hour `h + n + 1`. No adjustment for
    Saturdays, Sundays or public holidays: Art. 3(4) applies only to periods expressed otherwise
    than in hours, and Art. 3(3) counts those days within the period. -/
def hoursPeriodEnd (eventHour n : Nat) : Nat := eventHour + n + 1

/-- The window of `FixedDates.hourlyWindow` is the special case below 48 hours. -/
theorem hoursPeriodEnd_eq_window (eventHour n : Nat) (h1 : 0 < n) (h2 : n < 48) :
    (hourlyWindow eventHour n h1 h2).2 = hoursPeriodEnd eventHour n := by
  simp [hourlyWindow, hoursPeriodEnd]; omega

/-- Art. 3(1): the hour of the event does not count, so the period always runs a full `n`
    hours after the end of that hour. -/
theorem hoursPeriodEnd_length (eventHour n : Nat) :
    hoursPeriodEnd eventHour n - (eventHour + 1) = n := by
  simp [hoursPeriodEnd]

/-- The other reading of Art. 3(5) for long hourly periods: a period of 48 hours or more is a
    period of two days or more and must contain two working days. Hours are counted from the
    beginning of day 0 of the calendar, 24 a day, so the end is pushed to the end of the second
    working day after the day of the event if needed. -/
def hoursWithMinimum (hol : List Date) (eventHour n : Nat) : Nat :=
  if 48 ≤ n then
    max (hoursPeriodEnd eventHour n)
      (24 * (nextWorkingDay hol (nextWorkingDay hol (eventHour / 24 + 1) + 1) + 1))
  else hoursPeriodEnd eventHour n

/-- Under either reading of Art. 3(5) the hourly period is never shortened. -/
theorem hourly_le_withMinimum (hol : List Date) (eventHour n : Nat) :
    hoursPeriodEnd eventHour n ≤ hoursWithMinimum hol eventHour n := by
  unfold hoursWithMinimum; split <;> omega

/-! ## Working days (Art. 3(3)) -/

/-- The `n`-th working day strictly after day `d`. -/
def nthWorkingDayAfter (hol : List Date) : Nat → Nat → Nat
  | 0, d => d
  | n + 1, d => nthWorkingDayAfter hol n (nextWorkingDay hol (d + 1))

/-- Art. 3(1) and (3): a period of `n` working days from an event ends with the expiry of the
    `n`-th working day after the day of the event. Saturdays, Sundays and public holidays are
    not counted, as the period is expressed in working days. -/
def workingDaysPeriodEnd (hol : List Date) (event : Date) (n : Nat) : Nat :=
  nthWorkingDayAfter hol n event.toDays

theorem nthWorkingDayAfter_isWorking (hol : List Date) (n d : Nat) (hn : 0 < n) :
    isWorkingDay hol (nthWorkingDayAfter hol n d) = true := by
  induction n generalizing d with
  | zero => omega
  | succ k ih =>
    cases k with
    | zero => exact nextWorkingDay_isWorking hol (d + 1)
    | succ j => exact ih _ (by omega)

theorem le_nthWorkingDayAfter (hol : List Date) (n d : Nat) :
    d + n ≤ nthWorkingDayAfter hol n d := by
  induction n generalizing d with
  | zero => simp [nthWorkingDayAfter]
  | succ k ih =>
    have h1 := le_nextWorkingDay hol (d + 1)
    have h2 := ih (nextWorkingDay hol (d + 1))
    simp only [nthWorkingDayAfter]; omega

/-- Art. 3(3) and (4): a period in working days ends on a working day, so Art. 3(4) never
    moves it. -/
theorem workingDaysPeriodEnd_isWorking (hol : List Date) (event : Date) (n : Nat) (hn : 0 < n) :
    isWorkingDay hol (workingDaysPeriodEnd hol event n) = true :=
  nthWorkingDayAfter_isWorking hol n _ hn

/-- A period of `n` working days is never shorter than a period of `n` calendar days. -/
theorem days_le_workingDays (hol : List Date) (event : Date) (n : Nat) :
    (Period.days n).lastDay event ≤ workingDaysPeriodEnd hol event n :=
  le_nthWorkingDayAfter hol n _

/-! ## Parts of months (Art. 3(2)(d)) -/

/-- Art. 3(2)(c) and (d): a period of `months` whole months and `extraDays` further days, the
    part of a month converted at thirty days a month (`fractionalDays`), before Art. 3(4) and
    (5). The whole months run first, then the days. -/
def mixedLastDay (event : Date) (months extraDays : Nat) : Nat :=
  (event.addMonths months).toDays + extraDays

/-- Art. 3 applied to such a period, with the same Art. 3(4) and (5) adjustments as `periodEnd`
    (any period with a whole month is of two days or more). -/
def mixedPeriodEnd (hol : List Date) (event : Date) (months extraDays : Nat) : Nat :=
  if 1 ≤ months ∨ 2 ≤ extraDays then
    max (nextWorkingDay hol (mixedLastDay event months extraDays)) (secondWorkingDay hol event)
  else nextWorkingDay hol (mixedLastDay event months extraDays)

/-- With no part of a month, the period is the ordinary period in months. -/
theorem mixedPeriodEnd_months (hol : List Date) (event : Date) (m : Nat) (hm : 1 ≤ m) :
    mixedPeriodEnd hol event m 0 = periodEnd hol event (.months m) := by
  have : (Period.months m).twoDaysOrMore = true := by simp [Period.twoDaysOrMore]; omega
  simp [mixedPeriodEnd, periodEnd, mixedLastDay, Period.lastDay, this, hm]

/-! ## Retroactive periods (Art. 3(4) second subparagraph) -/

/-- The same day `n` months earlier; if that month is too short, its last day (mirror of
    `Date.addMonths`). Years before year 1 are not represented. -/
def subMonths (d : Date) (n : Nat) : Date :=
  let idx := d.year * 12 + (d.month - 1) - n
  let y := idx / 12
  let m := idx % 12 + 1
  ⟨y, m, min d.day (daysInMonth y m)⟩

/-- First day of a period calculated retroactively from the day of `event`, which is excluded
    (Art. 3(1)): the mirror image of Art. 3(2)(b) and (c). -/
def Period.firstDayBack (event : Date) : Period → Nat
  | .days n => event.toDays - n
  | .weeks n => event.toDays - 7 * n
  | .months n => (subMonths event n).toDays
  | .years n => (subMonths event (12 * n)).toDays

/-- Art. 3(4) second subparagraph: an action required "at least" a period before a given date
    or event must be taken by the end of the day before the first day of the period. This day
    is not moved when it is a Saturday, a Sunday or a public holiday, so the holiday list plays
    no part. -/
def retroDeadline (event : Date) (p : Period) : Nat := p.firstDayBack event - 1

/-- A retroactive period of `n` days leaves exactly `n` full days between the deadline and the
    day of the event (for events far enough from the calendar origin). -/
theorem retro_days_gap (event : Date) (n : Nat) (h : n + 1 ≤ event.toDays) :
    event.toDays - retroDeadline event (.days n) = n + 1 := by
  simp [retroDeadline, Period.firstDayBack]; omega

/-- A longer retroactive period in days or weeks means an earlier deadline. -/
theorem retroDeadline_days_anti (event : Date) {a b : Nat} (h : a ≤ b) :
    retroDeadline event (.days b) ≤ retroDeadline event (.days a) := by
  simp [retroDeadline, Period.firstDayBack]; omega

end EuLaw.Time.Reg1182_71
