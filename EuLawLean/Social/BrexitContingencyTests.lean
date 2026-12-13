import EuLawLean.Social.BrexitContingency

/-!
# Tests: Regulation (EU) 2019/500, Brexit contingency measures in social security coordination

Concrete cases checked at build time. Dates of the withdrawal are those of the published texts
cited in the module; careers, minimum periods and conventions are illustrative and are not taken
from any national legislation. Periods are in months.
-/

namespace EuLaw.Social.BrexitContingencyTests

open EuLaw.Time EuLaw.Social.BrexitContingency

/-! ## Art. 8: entry into force and date of application -/

-- Published on 27 March 2019, in force the next day.
#guard entryIntoForce == ⟨2019, 3, 28⟩

-- No-deal withdrawal at the end of the original period (last day 29 March 2019): application
-- from 31 March 2019 under the first reading, from 30 March 2019 under the second.
#guard dateOfApplication .firstDayWithout noDealMarch2019 == ⟨2019, 3, 31⟩
#guard dateOfApplication .lastDayWith noDealMarch2019 == ⟨2019, 3, 30⟩
#guard appliesOn .lastDayWith noDealMarch2019 ⟨2019, 3, 30⟩
#guard !appliesOn .firstDayWithout noDealMarch2019 ⟨2019, 3, 30⟩
#guard !appliesOn .lastDayWith noDealMarch2019 ⟨2019, 3, 29⟩

-- The later no-deal dates after each extension, including the change of month and year.
#guard dateOfApplication .firstDayWithout noDealApril2019 == ⟨2019, 4, 14⟩
#guard dateOfApplication .lastDayWith noDealOctober2019 == ⟨2019, 11, 1⟩
#guard dateOfApplication .firstDayWithout noDealJanuary2020 == ⟨2020, 2, 2⟩
#guard dateOfApplication .lastDayWith noDealJanuary2020 == ⟨2020, 2, 1⟩

-- The facts: the Withdrawal Agreement entered into force on 1 February 2020, the same day the
-- Treaties ceased to apply; the Regulation did not apply then, nor later, nor today.
#guard excluded .firstDayWithout actual && excluded .lastDayWith actual
#guard !appliesOn .firstDayWithout actual ⟨2020, 2, 2⟩
#guard !appliesOn .lastDayWith actual ⟨2020, 2, 1⟩
#guard !appliesOn .lastDayWith actual ⟨2026, 12, 12⟩

-- Counterfactual: a no-deal exit on 30 March 2019 followed by an agreement in force on
-- 1 February 2020. The agreement came after the date of application, so the Regulation would
-- still apply in 2026.
def lateAgreement : Scenario := ⟨⟨2019, 3, 30⟩, some ⟨2020, 2, 1⟩⟩
#guard appliesOn .firstDayWithout lateAgreement ⟨2026, 12, 12⟩

/-! ## Art. 7: report -/

-- After a no-deal exit on 30 March 2019 (first reading), the report was due on 31 March 2020;
-- on the facts it never fell due.
#guard reportDue .firstDayWithout noDealMarch2019 == some ⟨2020, 3, 31⟩
#guard reportDue .lastDayWith actual == none

/-! ## Art. 2: persons covered -/

-- A French national who worked in the United Kingdom and then in France: point (a).
def frenchWorker : Insured := ⟨.memberState, .beforeApplication, true⟩
#guard covered (.insured frenchWorker)

-- A French national who worked only in France: no situation involving the United Kingdom.
#guard !covered (.insured ⟨.memberState, .beforeApplication, false⟩)

-- A United Kingdom national who worked in Germany before the date of application: point (b).
def britishInGermany : Insured := ⟨.unitedKingdom, .beforeApplication, false⟩
#guard covered (.insured britishInGermany)

-- A United Kingdom national who has only ever been insured in the United Kingdom.
#guard !covered (.insured ⟨.unitedKingdom, .never, true⟩)

-- A refugee insured in Belgium after working in the United Kingdom: point (a).
#guard covered (.insured ⟨.refugee, .beforeApplication, true⟩)

-- The third-country spouse and the survivor of the French worker are covered; the same
-- third-country national in his own right is not.
#guard covered (.familyMember frenchWorker) && covered (.survivor frenchWorker)
#guard !covered (.insured ⟨.thirdCountry, .beforeApplication, true⟩)

/-! ## Art. 3: matters covered -/

-- The ten branches of the 2019 version are covered; long-term care is not a separate listed
-- branch before 2 November 2028 (a long-term care benefit may still be a sickness benefit).
#guard branches.length == 10
#guard branches.all matterCovered
#guard !matterCovered .longTermCare

/-! ## Art. 4: equality of treatment -/

-- After a no-deal exit on 30 March 2019, the British national's situation of 2018 in Germany
-- is treated as that of a German national; a situation of May 2019 is not.
#guard meetsNationalityCondition false .lastDayWith noDealMarch2019 (.insured britishInGermany)
  ⟨2018, 6, 1⟩
#guard !meetsNationalityCondition false .lastDayWith noDealMarch2019 (.insured britishInGermany)
  ⟨2019, 5, 1⟩
-- On the facts the Regulation gave nothing.
#guard !equalTreatment .lastDayWith actual (.insured britishInGermany) ⟨2018, 6, 1⟩

/-! ## Art. 5(1): assimilation -/

-- A United Kingdom benefit received in 2018 by the French worker, with France competent.
#guard ukReceiptAssimilated .firstDayWithout noDealMarch2019 .FR (.insured frenchWorker)
  ⟨2018, 1, 1⟩
-- An accident at work in the United Kingdom in 2018 counts in France as a French one; one in
-- June 2019, after the date of application, does not.
#guard ukFactAssimilated .firstDayWithout noDealMarch2019 .FR (.insured frenchWorker)
  .factOrEvent ⟨2018, 1, 1⟩
#guard !ukFactAssimilated .firstDayWithout noDealMarch2019 .FR (.insured frenchWorker)
  .factOrEvent ⟨2019, 6, 1⟩
-- On the facts nothing was assimilated under this Regulation.
#guard !ukFactAssimilated .lastDayWith actual .FR (.insured frenchWorker) .factOrEvent
  ⟨2018, 1, 1⟩

/-! ## Art. 5(2): aggregation -/

-- A Portuguese national: ten years in the United Kingdom ending on 31 December 2018, then five
-- years in Portugal. Illustrative minimum period of 180 months.
def portugueseWorker : Person := .insured ⟨.memberState, .beforeApplication, true⟩
def career : List Period :=
  [⟨.unitedKingdom, 120, ⟨2018, 12, 31⟩⟩, ⟨.state .PT, 60, ⟨2023, 12, 31⟩⟩]

-- After a no-deal exit: 180 months counted, the minimum is met.
#guard aggregatedMonths .firstDayWithout noDealMarch2019 .PT portugueseWorker career == 180
#guard qualifies 180 .firstDayWithout noDealMarch2019 .PT portugueseWorker career
-- On the facts, nothing is aggregated under this Regulation: 60 months only (the United
-- Kingdom periods are dealt with by the Withdrawal Agreement, not modelled).
#guard aggregatedMonths .firstDayWithout actual .PT portugueseWorker career == 60
#guard monthsWithoutUK career == 60

-- A United Kingdom period running until 30 April 2019, after the date of application, is not
-- counted, even for its part before that date.
#guard aggregatedMonths .lastDayWith noDealMarch2019 .PT portugueseWorker
  [⟨.unitedKingdom, 124, ⟨2019, 4, 30⟩⟩, ⟨.state .PT, 60, ⟨2023, 12, 31⟩⟩] == 60

-- A Swiss institution does not aggregate the United Kingdom periods under this Regulation.
#guard aggregatedMonths .firstDayWithout noDealMarch2019 .CH portugueseWorker career == 60

/-! ## Art. 6: conventions -/

-- An existing bilateral convention kept under Art. 8 of Regulation 883/2004 is unaffected.
#guard withoutPrejudice ⟨false, true, false, false, false, false⟩
-- A convention concluded after the withdrawal covering the earlier periods and giving effect to
-- the principles of Art. 5 is unaffected; one that does not aggregate is not.
#guard withoutPrejudice ⟨true, false, true, true, true, true⟩
#guard !withoutPrejudice ⟨true, false, true, false, true, true⟩

end EuLaw.Social.BrexitContingencyTests
