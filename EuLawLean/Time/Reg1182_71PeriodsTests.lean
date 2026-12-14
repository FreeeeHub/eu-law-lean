import EuLawLean.Time.Reg1182_71Periods

/-! Cases for the hourly, working-day, part-month and retroactive periods of Regulation
    1182/71, Art. 3. -/

namespace EuLaw.Time.Reg1182_71.PeriodsTests

/-- Christmas 2025 public holidays used in the main module. -/
private def xmas : List Date := christmas2025

-- Art. 3(1) and (2)(a): 72 hours from an event at 10:15 on hour index 1000 (hour 1000 runs
-- 10:00 to 11:00): the period starts at hour 1001 and ends at the beginning of hour 1073.
#guard hoursPeriodEnd 1000 72 == 1073
-- Art. 3(4) does not apply to hours: the end can fall on a Sunday.
#guard hoursPeriodEnd (24 * (Date.toDays ⟨2025, 12, 12⟩) + 9) 48 ==
  24 * (Date.toDays ⟨2025, 12, 14⟩) + 10
-- Other reading of Art. 3(5): 48 hours from Wednesday 24 December 2025 at 09:00 would end on
-- Friday 26 December, a holiday; two working days force the end of Tuesday 30 December.
#guard hoursPeriodEnd (24 * (Date.toDays ⟨2025, 12, 24⟩) + 9) 48 ==
  24 * (Date.toDays ⟨2025, 12, 26⟩) + 10
#guard hoursWithMinimum xmas (24 * (Date.toDays ⟨2025, 12, 24⟩) + 9) 48 ==
  24 * (Date.toDays ⟨2025, 12, 30⟩ + 1)

-- Art. 3(3): five working days from Friday 19 December 2025 with the Christmas holidays:
-- 22, 23, 24, 29, 30 December.
#guard Date.ofDays (workingDaysPeriodEnd xmas ⟨2025, 12, 19⟩ 5) == ⟨2025, 12, 30⟩
-- Five calendar days from the same day would end on Wednesday 24 December.
#guard periodEndDate xmas ⟨2025, 12, 19⟩ (.days 5) == ⟨2025, 12, 24⟩
-- Ten working days from Monday 2 March 2026, no holidays: Monday 16 March.
#guard Date.ofDays (workingDaysPeriodEnd [] ⟨2026, 3, 2⟩ 10) == ⟨2026, 3, 16⟩

-- Art. 3(2)(d): half a month is fifteen days, a quarter 7.5 days.
#guard fractionalDays (1 / 2) == 15
#guard fractionalDays (1 / 4) == 15 / 2
-- One month and a half from 15 January 2026: 15 February, then 15 days: 2 March (a Monday).
#guard Date.ofDays (mixedPeriodEnd [] ⟨2026, 1, 15⟩ 1 15) == ⟨2026, 3, 2⟩
-- From 31 January 2026: 28 February, then 15 days: Sunday 15 March, moved to Monday 16 March.
#guard Date.ofDays (mixedPeriodEnd [] ⟨2026, 1, 31⟩ 1 15) == ⟨2026, 3, 16⟩

-- Art. 3(4) second subparagraph: "at least six weeks before" a meeting on Thursday
-- 25 June 2026. The period covers 14 May to 24 June; the last day to act is Wednesday 13 May.
#guard Date.ofDays (retroDeadline ⟨2026, 6, 25⟩ (.weeks 6)) == ⟨2026, 5, 13⟩
-- "At least 15 days before" Monday 1 June 2026: last day Saturday 16 May, not moved.
#guard Date.ofDays (retroDeadline ⟨2026, 6, 1⟩ (.days 15)) == ⟨2026, 5, 16⟩
-- "At least one month before" 31 March 2026: the period runs back to 28 February (the
-- 31st does not exist), so the last day to act is Friday 27 February.
#guard Date.ofDays (retroDeadline ⟨2026, 3, 31⟩ (.months 1)) == ⟨2026, 2, 27⟩
-- Two years before 29 February 2028: back to 28 February 2026; last day 27 February 2026.
#guard Date.ofDays (retroDeadline ⟨2028, 2, 29⟩ (.years 2)) == ⟨2026, 2, 27⟩
-- Across a year boundary: three months before 15 February 2026 is 15 November 2025.
#guard subMonths ⟨2026, 2, 15⟩ 3 == ⟨2025, 11, 15⟩

end EuLaw.Time.Reg1182_71.PeriodsTests
