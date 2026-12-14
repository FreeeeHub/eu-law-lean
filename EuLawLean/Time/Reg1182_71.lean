import EuLawLean.Time.Calendar

/-!
# Regulation (EEC, Euratom) No 1182/71: periods, dates and time limits

Source: OJ L 124, 8.6.1971, p. 1,
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:31971R1182> (never amended).

* Art. 2(1): "public holidays" are the days so designated in the Member State or institution where
  the action is to be taken. They are a parameter here: a list of dates.
* Art. 2(2): "working days" are all days other than public holidays, Sundays and Saturdays.
* Art. 3(1): for a period in days, weeks, months or years calculated from an event, the day of
  the event does not count.
* Art. 3(2)(b): a period in days ends with the expiry of the last hour of its last day.
* Art. 3(2)(c): a period in weeks, months or years ends with the expiry of the last hour of the
  day that is the same weekday, or the same date, as the day from which the period runs; if that
  date does not exist in the last month, at the end of the last day of that month.
* Art. 3(3): public holidays, Sundays and Saturdays count within the period.
* Art. 3(4): if the last day is a public holiday, Sunday or Saturday, the period ends at the end
  of the following working day.
* Art. 3(5): any period of two days or more includes at least two working days.

A period is represented by the day number (see `EuLaw.Time.Calendar`) of its last day: it expires
at the end of that day.

Periods in hours (Art. 3(1) first subparagraph, Art. 3(2)(a)), in working days (Art. 3(3)),
with parts of months (Art. 3(2)(d)) and periods calculated retroactively (Art. 3(4) second
subparagraph) are in `Reg1182_71Periods`; Arts. 4 and 5 are in `FixedDates`.

Reading of Art. 3(2)(c): "the day from which the period runs" is the day of the event, so a
one-month period from 15 May ends on 15 June (this is the reading of the Court of Justice).
Reading of Art. 3(5): if the period, after Art. 3(4), contains fewer than two working days, it is
extended to the end of its second working day.
-/

namespace EuLaw.Time.Reg1182_71

open EuLaw.Time

/-! ## Working days (Art. 2) -/

/-- Art. 2(2): Saturday or Sunday. -/
def isWeekend (n : Nat) : Bool := n % 7 ≥ 5

/-- Art. 2(1): a public holiday from the given list. -/
def isHoliday (hol : List Date) (n : Nat) : Bool := hol.any (fun h => h.toDays == n)

/-- Art. 2(2): a working day is neither a public holiday, nor a Saturday, nor a Sunday. -/
def isWorkingDay (hol : List Date) (n : Nat) : Bool := !isWeekend n && !isHoliday hol n

theorem isWeekend_iff (n : Nat) :
    isWeekend n = true ↔ (weekdayOfDays n = .saturday ∨ weekdayOfDays n = .sunday) := by
  unfold isWeekend weekdayOfDays
  have : n % 7 < 7 := Nat.mod_lt _ (by decide)
  generalize n % 7 = r at *
  match r, this with
  | 0, _ | 1, _ | 2, _ | 3, _ | 4, _ | 5, _ | 6, _ => decide

/-- A strict upper bound on the day numbers of the listed holidays. -/
def holidayBound (hol : List Date) : Nat := hol.foldr (fun h acc => max (h.toDays + 1) acc) 0

theorem lt_holidayBound {hol : List Date} {n : Nat} (h : isHoliday hol n = true) :
    n < holidayBound hol := by
  induction hol with
  | nil => simp [isHoliday] at h
  | cons d t ih =>
    simp only [isHoliday, List.any_cons, Bool.or_eq_true, beq_iff_eq] at h
    simp only [holidayBound, List.foldr_cons] at ih ⊢
    rcases h with h | h
    · omega
    · have := ih h; omega

/-- First working day at or after `n`, looking at most `fuel` days ahead. -/
def searchWorking (hol : List Date) : Nat → Nat → Nat
  | 0, n => n
  | f + 1, n => if isWorkingDay hol n then n else searchWorking hol f (n + 1)

theorem le_searchWorking (hol : List Date) (f n : Nat) : n ≤ searchWorking hol f n := by
  induction f generalizing n with
  | zero => exact Nat.le_refl _
  | succ f ih =>
    unfold searchWorking; split
    · exact Nat.le_refl _
    · exact Nat.le_trans (Nat.le_succ n) (ih (n + 1))

theorem searchWorking_isWorking (hol : List Date) (f n : Nat)
    (h : ∃ k, k < f ∧ isWorkingDay hol (n + k) = true) :
    isWorkingDay hol (searchWorking hol f n) = true := by
  induction f generalizing n with
  | zero => obtain ⟨k, hk, _⟩ := h; omega
  | succ f ih =>
    unfold searchWorking; split
    · assumption
    · rename_i hn
      obtain ⟨k, hk, hw⟩ := h
      cases k with
      | zero => exact absurd hw hn
      | succ k =>
        exact ih (n + 1) ⟨k, by omega, by rw [show n + 1 + k = n + (k + 1) by omega]; exact hw⟩

theorem searchWorking_min (hol : List Date) (f n x : Nat) (h1 : n ≤ x)
    (h2 : x < searchWorking hol f n) : isWorkingDay hol x = false := by
  induction f generalizing n with
  | zero => simp [searchWorking] at h2; omega
  | succ f ih =>
    unfold searchWorking at h2; split at h2
    · omega
    · rename_i hn
      rcases Nat.lt_or_eq_of_le h1 with h | h
      · exact ih (n + 1) h h2
      · subst h; simpa using hn

/-- Among three consecutive days, one is not a Saturday or Sunday. -/
theorem exists_weekday (m : Nat) : ∃ j, j < 3 ∧ isWeekend (m + j) = false :=
  if h : m % 7 < 5 then ⟨0, by decide, by simp [isWeekend]; omega⟩
  else if h' : m % 7 = 5 then ⟨2, by decide, by simp [isWeekend]; omega⟩
  else ⟨1, by decide, by simp [isWeekend]; omega⟩

/-- Art. 3(4): the working day on which a period ending on day `n` actually ends: `n` itself if
    it is a working day, otherwise the following working day. -/
def nextWorkingDay (hol : List Date) (n : Nat) : Nat :=
  searchWorking hol (holidayBound hol - n + 3) n

theorem exists_working (hol : List Date) (n : Nat) :
    ∃ k, k < holidayBound hol - n + 3 ∧ isWorkingDay hol (n + k) = true := by
  obtain ⟨j, hj, hw⟩ := exists_weekday (max n (holidayBound hol))
  refine ⟨max n (holidayBound hol) + j - n, by omega, ?_⟩
  rw [show n + (max n (holidayBound hol) + j - n) = max n (holidayBound hol) + j by omega]
  have : isHoliday hol (max n (holidayBound hol) + j) = false := by
    cases hh : isHoliday hol (max n (holidayBound hol) + j)
    · rfl
    · have := lt_holidayBound hh; omega
  simp [isWorkingDay, hw, this]

theorem nextWorkingDay_isWorking (hol : List Date) (n : Nat) :
    isWorkingDay hol (nextWorkingDay hol n) = true :=
  searchWorking_isWorking hol _ n (exists_working hol n)

theorem le_nextWorkingDay (hol : List Date) (n : Nat) : n ≤ nextWorkingDay hol n :=
  le_searchWorking hol _ n

theorem nextWorkingDay_min (hol : List Date) {n x : Nat} (h1 : n ≤ x)
    (h2 : x < nextWorkingDay hol n) : isWorkingDay hol x = false :=
  searchWorking_min hol _ n x h1 h2

/-- A working day is its own next working day. -/
theorem nextWorkingDay_of_isWorking (hol : List Date) {n : Nat}
    (h : isWorkingDay hol n = true) : nextWorkingDay hol n = n := by
  unfold nextWorkingDay
  rw [show holidayBound hol - n + 3 = (holidayBound hol - n + 2) + 1 by omega]
  simp [searchWorking, h]

theorem nextWorkingDay_mono (hol : List Date) {a b : Nat} (h : a ≤ b) :
    nextWorkingDay hol a ≤ nextWorkingDay hol b :=
  Nat.not_lt.mp fun hlt => by
    have := nextWorkingDay_min hol (Nat.le_trans h (le_nextWorkingDay hol b)) hlt
    rw [nextWorkingDay_isWorking] at this
    contradiction

/-! ## Periods (Art. 3) -/

/-- A period expressed in days, weeks, months or years. -/
inductive Period where
  | days (n : Nat)
  | weeks (n : Nat)
  | months (n : Nat)
  | years (n : Nat)
  deriving DecidableEq, Repr

/-- Art. 3(1) and 3(2)(b),(c): day number of the last day of a period running from the day of
    `event`, before Art. 3(4) and 3(5). The day of the event does not count, so a period of
    `n` days ends `n` days after it. -/
def Period.lastDay (event : Date) : Period → Nat
  | .days n => event.toDays + n
  | .weeks n => event.toDays + 7 * n
  | .months n => (event.addMonths n).toDays
  | .years n => (event.addMonths (12 * n)).toDays

/-- Art. 3(5) concerns periods "of two days or more". -/
def Period.twoDaysOrMore : Period → Bool
  | .days n => n ≥ 2
  | .weeks n | .months n | .years n => n ≥ 1

/-- Art. 3(5): the end of the second working day of a period whose first day follows `event`. -/
def secondWorkingDay (hol : List Date) (event : Date) : Nat :=
  nextWorkingDay hol (nextWorkingDay hol (event.toDays + 1) + 1)

/-- Art. 3: day number of the day at whose end the period expires. -/
def periodEnd (hol : List Date) (event : Date) (p : Period) : Nat :=
  if p.twoDaysOrMore then max (nextWorkingDay hol (p.lastDay event)) (secondWorkingDay hol event)
  else nextWorkingDay hol (p.lastDay event)

/-- The same, as a date. -/
def periodEndDate (hol : List Date) (event : Date) (p : Period) : Date :=
  Date.ofDays (periodEnd hol event p)

/-! ## Theorems -/

/-- Art. 3(4): a period never ends on a Saturday, a Sunday or a public holiday. -/
theorem periodEnd_isWorking (hol : List Date) (event : Date) (p : Period) :
    isWorkingDay hol (periodEnd hol event p) = true := by
  unfold periodEnd secondWorkingDay
  split
  · rw [Nat.max_def]; split <;> exact nextWorkingDay_isWorking _ _
  · exact nextWorkingDay_isWorking _ _

theorem periodEnd_not_weekend (hol : List Date) (event : Date) (p : Period) :
    isWeekend (periodEnd hol event p) = false := by
  have := periodEnd_isWorking hol event p
  simp only [isWorkingDay, Bool.and_eq_true, Bool.not_eq_true'] at this
  exact this.1

theorem periodEnd_not_holiday (hol : List Date) (event : Date) (p : Period) :
    isHoliday hol (periodEnd hol event p) = false := by
  have := periodEnd_isWorking hol event p
  simp only [isWorkingDay, Bool.and_eq_true, Bool.not_eq_true'] at this
  exact this.2

/-- Arts. 3(4) and 3(5) only ever extend a period. -/
theorem lastDay_le_periodEnd (hol : List Date) (event : Date) (p : Period) :
    p.lastDay event ≤ periodEnd hol event p := by
  unfold periodEnd
  have := le_nextWorkingDay hol (p.lastDay event)
  split
  · exact Nat.le_trans this (Nat.le_max_left _ _)
  · exact this

/-- A period of `n` days never ends before `n` days after the event. -/
theorem days_le_periodEnd (hol : List Date) (event : Date) (n : Nat) :
    event.toDays + n ≤ periodEnd hol event (.days n) :=
  lastDay_le_periodEnd hol event (.days n)

/-- A period ending on a working day, with at least two working days, is not extended. -/
theorem periodEnd_eq_lastDay (hol : List Date) (event : Date) (p : Period)
    (hw : isWorkingDay hol (p.lastDay event) = true)
    (h2 : secondWorkingDay hol event ≤ p.lastDay event) :
    periodEnd hol event p = p.lastDay event := by
  unfold periodEnd
  rw [nextWorkingDay_of_isWorking hol hw]
  split
  · exact Nat.max_eq_left h2
  · rfl

theorem secondWorkingDay_mono (hol : List Date) {a b : Date} (h : a ≤ b) :
    secondWorkingDay hol a ≤ secondWorkingDay hol b := by
  have h' : a.toDays ≤ b.toDays := h
  unfold secondWorkingDay
  exact nextWorkingDay_mono hol (Nat.succ_le_succ (nextWorkingDay_mono hol (by omega)))

theorem lastDay_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b) (p : Period) :
    p.lastDay a ≤ p.lastDay b := by
  have h' : a.toDays ≤ b.toDays := h
  cases p with
  | days n => show a.toDays + n ≤ b.toDays + n; omega
  | weeks n => show a.toDays + 7 * n ≤ b.toDays + 7 * n; omega
  | months n => exact Date.addMonths_mono ha hb h n
  | years n => exact Date.addMonths_mono ha hb h (12 * n)

/-- A later event never gives an earlier end of period. -/
theorem periodEnd_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b)
    (hol : List Date) (p : Period) : periodEnd hol a p ≤ periodEnd hol b p := by
  unfold periodEnd
  have h1 := nextWorkingDay_mono hol (lastDay_mono ha hb h p)
  have h2 := secondWorkingDay_mono hol h
  split
  · omega
  · exact h1

/-- Days and weeks do not need valid dates for monotonicity. -/
theorem periodEnd_days_mono {a b : Date} (h : a ≤ b) (hol : List Date) (n : Nat) :
    periodEnd hol a (.days n) ≤ periodEnd hol b (.days n) := by
  have h' : a.toDays ≤ b.toDays := h
  unfold periodEnd
  simp only [Period.lastDay]
  have h1 := nextWorkingDay_mono hol (show a.toDays + n ≤ b.toDays + n by omega)
  have h2 := secondWorkingDay_mono hol h
  split
  · omega
  · exact h1

/-! ## Tests -/

/-- Christmas holidays 2025 (as in several Member States: 25 and 26 December, 1 January). -/
def christmas2025 : List Date := [⟨2025, 12, 25⟩, ⟨2025, 12, 26⟩, ⟨2026, 1, 1⟩]

-- 14 days from Friday 19 December 2025: Friday 2 January 2026, a working day.
#guard periodEndDate christmas2025 ⟨2025, 12, 19⟩ (.days 14) == ⟨2026, 1, 2⟩
-- 14 days from Thursday 18 December 2025 end on Thursday 1 January (holiday): moved to 2 January.
#guard periodEndDate christmas2025 ⟨2025, 12, 18⟩ (.days 14) == ⟨2026, 1, 2⟩
-- 14 days from Saturday 20 December 2025 end on Saturday 3 January: moved to Monday 5 January.
#guard periodEndDate christmas2025 ⟨2025, 12, 20⟩ (.days 14) == ⟨2026, 1, 5⟩
-- 7 days from Thursday 18 December end on Thursday 25 December: holiday, then holiday, then the
-- weekend, so the period ends on Monday 29 December.
#guard periodEndDate christmas2025 ⟨2025, 12, 18⟩ (.days 7) == ⟨2025, 12, 29⟩
-- One week from Friday 19 December: Friday 26 December is a holiday, so Monday 29 December.
#guard periodEndDate christmas2025 ⟨2025, 12, 19⟩ (.weeks 1) == ⟨2025, 12, 29⟩
-- One month from 31 January 2025: 28 February 2025 (a Friday).
#guard periodEndDate [] ⟨2025, 1, 31⟩ (.months 1) == ⟨2025, 2, 28⟩
-- One month from 31 January 2026: Saturday 28 February 2026, moved to Monday 2 March.
#guard periodEndDate [] ⟨2026, 1, 31⟩ (.months 1) == ⟨2026, 3, 2⟩
-- One year from 29 February 2024: 28 February 2025.
#guard periodEndDate [] ⟨2024, 2, 29⟩ (.years 1) == ⟨2025, 2, 28⟩
-- Art. 3(5): two days from Wednesday 24 December 2025: the last day is Friday 26 (holiday),
-- moved to Monday 29 December by Art. 3(4); only one working day in the period, so Art. 3(5)
-- extends it to Tuesday 30 December.
#guard periodEndDate christmas2025 ⟨2025, 12, 23⟩ (.days 2) == ⟨2025, 12, 29⟩
#guard periodEndDate christmas2025 ⟨2025, 12, 24⟩ (.days 2) == ⟨2025, 12, 30⟩
-- A one-day period is not subject to Art. 3(5).
#guard periodEndDate christmas2025 ⟨2025, 12, 24⟩ (.days 1) == ⟨2025, 12, 29⟩

example : periodEnd christmas2025 ⟨2025, 12, 19⟩ (.days 14) = Date.toDays ⟨2026, 1, 2⟩ := by
  decide

end EuLaw.Time.Reg1182_71
