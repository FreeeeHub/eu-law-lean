import EuLawLean.Social.PeriodConversion

/-!
# Tests: conversion of periods (Art. 13 of Regulation (EC) No 987/2009)

Concrete cases checked at build time. The periods are illustrative; which unit and which day
scheme a national legislation uses is an input.
-/

namespace EuLaw.Social.PeriodConversionTests

open EuLaw.Social.PeriodConversion

/-! ## The table of Art. 13(1)(b) -/

#guard DayScheme.five.perWeek == 5 && DayScheme.five.perMonth == 22
#guard DayScheme.five.perQuarter == 66 && DayScheme.five.perYear == 264
#guard DayScheme.six.perWeek == 6 && DayScheme.six.perMonth == 26
#guard DayScheme.six.perQuarter == 78 && DayScheme.six.perYear == 312
#guard DayScheme.seven.perWeek == 7 && DayScheme.seven.perMonth == 30
#guard DayScheme.seven.perQuarter == 90 && DayScheme.seven.perYear == 360
#guard DayScheme.five.hoursPerDay == 9 && DayScheme.six.hoursPerDay == 8
#guard DayScheme.seven.hoursPerDay == 6

/-! ## Days into quarters: a legislation counting in quarters receives periods in days -/

-- 150 days communicated by a six-day scheme: 150 / 78 = 1.92, two quarters (point (e)).
#guard convert (.days .six) .quarters 150 == 2
-- 156 days are exactly two quarters; one day more starts a third quarter.
#guard convert (.days .six) .quarters 156 == 2
#guard convert (.days .six) .quarters 157 == 3
-- The same 150 days from a five-day scheme are 150 / 66 = 2.27, three quarters.
#guard convert (.days .five) .quarters 150 == 3
-- And from a seven-day scheme 150 / 90 = 1.67, two quarters.
#guard convert (.days .seven) .quarters 150 == 2

/-! ## Quarters, months, weeks and years (Art. 13(1)(c)) -/

-- 7 months are three quarters (7 / 3 rounded up); 10 quarters are 30 months and 130 weeks.
#guard convert .months .quarters 7 == 3
#guard convert .quarters .months 10 == 30
#guard convert .quarters .weeks 10 == 130
-- 40 weeks are four quarters (40 / 13 = 3.08).
#guard convert .weeks .quarters 40 == 4
-- 2 years are 8 quarters, 24 months or 104 weeks; 30 months are three years.
#guard convert .years .quarters 2 == 8
#guard convert .years .months 2 == 24
#guard convert .years .weeks 2 == 104
#guard convert .months .years 30 == 3

-- Point (c)(iii): weeks and months through the six-day scheme (6 and 26 days).
-- 30 weeks = 180 days = 6.92 months: 7 months. 7 months = 182 days = 30.33 weeks: 31 weeks.
#guard convert .weeks .months 30 == 7
#guard convert .months .weeks 7 == 31
-- 13 weeks are 78 days, exactly three months.
#guard convert .weeks .months 13 == 3

/-! ## Days into days, weeks, months and years -/

-- 110 days of a five-day scheme are 22 weeks, 5 months, 130 days of a six-day scheme.
#guard convert (.days .five) .weeks 110 == 22
#guard convert (.days .five) .months 110 == 5
#guard convert (.days .five) (.days .six) 110 == 130
-- 9 months are 198, 234 or 270 days depending on the scheme.
#guard convert .months (.days .five) 9 == 198
#guard convert .months (.days .six) 9 == 234
#guard convert .months (.days .seven) 9 == 270
-- A full year of days is one year; 265 days of a five-day scheme would be two.
#guard convert (.days .five) .years 264 == 1
#guard convert (.days .five) .years 265 == 2

/-! ## Art. 13(2): one calendar year -/

-- 300 days communicated for one year by a seven-day scheme: 300 / 90 = 3.33, four quarters.
#guard convertYear (.days .seven) .quarters 300 == 4
-- 50 weeks are 50 * 6 / 26 = 11.54, 12 months, the maximum of a year.
#guard convertYear .weeks .months 50 == 12
-- A year of 52 weeks converted into days of a five-day scheme: the full 264 days, not the
-- 260 days that 52 * 5 would give (second subparagraph).
#guard convert .weeks (.days .five) 52 == 260
#guard convertYear .weeks (.days .five) 52 == 264
-- A year of 52 weeks into days of a seven-day scheme: 360 days, not 364 (first subparagraph).
#guard convert .weeks (.days .seven) 52 == 364
#guard convertYear .weeks (.days .seven) 52 == 360
-- A full year of a five-day scheme is a full year of a six-day and of a seven-day scheme.
#guard convertYear (.days .five) (.days .six) 264 == 312
#guard convertYear (.days .five) (.days .seven) 264 == 360
-- A partial year is not raised to the maximum.
#guard convertYear (.days .five) .months 100 == 5

/-! ## Art. 13(3): aggregate or year by year -/

-- 5 months, then 7 months, then a full year, communicated year by year and converted into
-- quarters: 2 + 3 + 4 = 9 quarters. Communicated as an aggregate of 24 months: 8 quarters.
#guard convertYearly .months .quarters [5, 7, 12] == 9
#guard convertAggregate .months .quarters 24 == 8

/-! ## Art. 13(1)(d): periods expressed in fractions -/

-- 2.5 years communicated by an institution counting in years: 30 months for an institution
-- counting in months; 10 quarters for one counting in quarters (fractions of years go into
-- quarters where the scheme is based on quarters).
#guard convertFractional .six .years .months ⟨2, 1, 2⟩ == some 30
#guard convertFractional .six .years .quarters ⟨2, 1, 2⟩ == some 10
-- A third of a year is 4 months, that is 4 * 26 / 6 = 17.3, so 18 weeks.
#guard convertFractional .six .years .weeks ⟨0, 1, 3⟩ == some 18
-- 10.5 months go into weeks: 10.5 * 26 / 6 = 45.5, so 46 weeks, then 46 / 13 = 3.5, so 4
-- quarters.
#guard convertFractional .six .months .quarters ⟨10, 1, 2⟩ == some 4
-- 3.5 weeks go into 21 days of a six-day scheme, then 21 / 26 of a month, so one month.
#guard convertFractional .six .weeks .months ⟨3, 1, 2⟩ == some 1
-- 4/4 of a year is a whole year: 12 months, no fraction.
#guard convertFractional .six .years .months ⟨0, 4, 4⟩ == some 12
-- A fraction of a day (half a day) is not converted here; a zero denominator is no period.
#guard convertFractional .five (.days .five) .weeks ⟨3, 1, 2⟩ == none
#guard convertFractional .six .years .months ⟨1, 1, 0⟩ == none

end EuLaw.Social.PeriodConversionTests
