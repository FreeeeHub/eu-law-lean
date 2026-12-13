import EuLawLean.Institutions.StaffInvaliditySurvivors

/-!
# Tests: invalidity allowance and survivors' pensions of EU officials

Salaries are those of the Art. 66 table "1.7.2025" in euro cents (`basicSalary`), and the minimum
subsistence figure is AST 1 step 1 (EUR 3 754.39). The dependent child allowance (EUR 527.06) and
the basic amount of the household allowance (EUR 241.21) are the Annex VII figures of the 2025
annual update, used here as inputs. Officials, families, dates, net amounts and maintenance are
illustrative; the outcomes of the judgments cited are reproduced with invented amounts.
-/

namespace EuLaw.Institutions.StaffInvaliditySurvivors.Tests

open EuLaw.Time EuLaw.Institutions.StaffRegulations EuLaw.Institutions.StaffInvaliditySurvivors

/-- Annex VII Art. 2(1): dependent child allowance, EUR 527.06 a month (input). -/
def dca : Nat := 52706

/-- Annex VII Art. 1(1): basic amount of the household allowance, EUR 241.21 (input). -/
def householdBasic : Nat := 24121

def ad9 : Nat := (basicSalary ⟨.AD, 9⟩ 1).getD 0
def ad12 : Nat := (basicSalary ⟨.AD, 12⟩ 3).getD 0
def ast4 : Nat := (basicSalary ⟨.AST, 4⟩ 3).getD 0

#guard ad9 == 1008277
#guard ad12 == 1585708
#guard ast4 == 590451

/-! ## Art. 78 and Annex VIII Arts. 13 to 15: invalidity allowance -/

-- An AD 9 official recognised as totally and permanently invalid at 52: 70 % of EUR 10 082.77.
#guard invalidityEntitled 52 true true true true
#guard invalidityAllowance ad9 minimumSubsistence false == 705793
-- Annex VIII Art. 13(1) as written: an official of 65 is not covered.
#guard !invalidityEntitled 65 true true true true
-- Deferred guarantee under Annex VIII Art. 1(1) not yet expired: no allowance.
#guard !invalidityEntitled 40 true true true false
-- AST 1 step 1: the floor gives the whole minimum subsistence figure; after an accident at work
-- the floor is 120 % of it, EUR 4 505.26.
#guard invalidityAllowance minimumSubsistence minimumSubsistence false == 375439
#guard invalidityAllowance minimumSubsistence minimumSubsistence true == 450526
-- Contribution at an illustrative rate of 10.3 %; nothing in the occupational case.
#guard invalidityContribution 705793 1030 false == 72696
#guard invalidityContribution 705793 1030 true == 0
-- Annex VIII Art. 13(2): allowance EUR 7 057.93, authorised income EUR 3 000, final total
-- remuneration EUR 9 000: EUR 1 057.93 is deducted.
#guard allowanceAfterIncome 705793 300000 900000 == 600000
-- Income of EUR 1 000 only: no deduction.
#guard allowanceAfterIncome 705793 100000 900000 == 705793
-- Annex VIII Art. 14: retired under Art. 53 on 31 March 2026, paid from 1 April 2026; died on
-- 14 August 2026, paid until 31 August 2026.
#guard invalidityPaymentStart ⟨2026, 3, 31⟩ == ⟨2026, 4, 1⟩
#guard invalidityPaymentEnd ⟨2026, 8, 14⟩ == ⟨2026, 8, 31⟩
#guard !mayBeRequiredToResign 1
#guard mayBeRequiredToResign 2
#guard mayBeExamined 60 66
#guard !mayBeExamined 66 66
-- Art. 78, second paragraph: born on 15 March 1970, recruited in 2015: allowance until
-- 31 March 2036; recruited in 2010: until 31 March 2035 (Annex XIII Art. 23(1)).
#guard invalidityAllowanceEnd ⟨1970, 3, 15⟩ .from2014 == ⟨2036, 3, 31⟩
#guard invalidityAllowanceEnd ⟨1970, 3, 15⟩ .from2004To2013 == ⟨2035, 3, 31⟩
-- The pension then follows Art. 77 on the AD 9 salary held at invalidity: 30 years at 1.80 %.
#guard pensionAfterInvalidity ad9 minimumSubsistence .from2014 360 == 544469

/-! ## Art. 1d: partners (Cases C-460/18 P and T-379/18) -/

def registered : Partnership := ⟨true, true, true, true⟩
def couldMarry : Partnership := { registered with noAccessToMarriage := false }

#guard Union.asMarriage (.partnership registered)
-- WI v Commission (T-379/18): the couple had access to civil marriage in Belgium at the death.
#guard !Union.asMarriage (.partnership couldMarry)
#guard !Union.asMarriage .cohabitation

/-! ## Annex VIII Arts. 17 to 20: entitlement of the surviving spouse -/

-- HK v Commission (C-460/18 P): the official died in service on 1 March 2026; the couple had
-- cohabited for years but married on 1 April 2025, eleven months before. No pension.
def hk : Marriage := ⟨.marriage, ⟨2025, 4, 1⟩, true, false⟩
#guard !spouseEligible .inService hk ⟨2026, 3, 1⟩ false
-- The same marriage one month later: one year has passed.
#guard spouseEligible .inService hk ⟨2026, 4, 1⟩ false
-- The cohabitation alone would never count.
#guard !spouseEligible .inService { hk with union := .cohabitation } ⟨2040, 1, 1⟩ false
-- Death by accident (Art. 17, second paragraph): duration not taken into account.
#guard spouseEligible .inService hk ⟨2026, 3, 1⟩ true
-- Children of the official maintained by the surviving spouse: same.
#guard spouseEligible .inService { hk with children := true } ⟨2026, 3, 1⟩ false
-- Marriage on 29 February 2024: one year is reached on 28 February 2025.
#guard spouseEligible .inService ⟨.marriage, ⟨2024, 2, 29⟩, true, false⟩ ⟨2025, 2, 28⟩ false
#guard !spouseEligible .inService ⟨.marriage, ⟨2024, 2, 29⟩, true, false⟩ ⟨2025, 2, 27⟩ false

-- WI v Commission (T-379/18): registered partner of an official on invalidity allowance, but
-- with access to marriage: no pension, whatever the length of the partnership.
#guard !spouseEligible .invalidity ⟨.partnership couldMarry, ⟨2009, 1, 1⟩, true, false⟩
  ⟨2017, 8, 11⟩ false
-- A partner meeting the four conditions is treated as a spouse.
#guard spouseEligible .invalidity ⟨.partnership registered, ⟨2009, 1, 1⟩, true, false⟩
  ⟨2017, 8, 11⟩ false

-- VW and Others (C-116/21 P): married on 1 June 2018 a former official retired in 2015, who died
-- on 1 March 2022: less than five years, no pension (Art. 20); on 1 June 2023 there would be one.
def vw : Marriage := ⟨.marriage, ⟨2018, 6, 1⟩, false, false⟩
#guard !spouseEligible .retirementPensioner vw ⟨2022, 3, 1⟩ false
#guard spouseEligible .retirementPensioner vw ⟨2023, 6, 1⟩ false
-- Children of a marriage before retirement do not replace the marriage before retirement.
#guard !spouseEligible .retirementPensioner { vw with children := true } ⟨2022, 3, 1⟩ false
-- Married before retirement: one year suffices, or children.
#guard spouseEligible .retirementPensioner { vw with beforeLeaving := true } ⟨2019, 6, 1⟩ false
#guard spouseEligible .deferredPension ⟨.marriage, ⟨2026, 1, 1⟩, true, true⟩ ⟨2026, 2, 1⟩ false

-- OP v Parliament (T-143/22): married in 1980, divorced in 2017, remarried on 29 January 2021
-- after the official retired in 2019; death in March 2021. The action on the survivor's pension
-- was dismissed; the model dates the marriage from the remarriage.
#guard !spouseEligible .retirementPensioner ⟨.marriage, ⟨2021, 1, 29⟩, false, false⟩
  ⟨2021, 3, 25⟩ false

-- Art. 19: married when the official became eligible for the invalidity allowance: no duration.
#guard spouseEligible .invalidity ⟨.marriage, ⟨2026, 3, 30⟩, true, false⟩ ⟨2026, 4, 2⟩ false
-- Married afterwards: five years needed.
#guard !spouseEligible .invalidity ⟨.marriage, ⟨2022, 1, 1⟩, false, false⟩ ⟨2026, 4, 2⟩ false
#guard spouseEligible .invalidity ⟨.marriage, ⟨2021, 1, 1⟩, false, false⟩ ⟨2026, 4, 2⟩ false

-- Art. 17a: removed from post, died on an Art. 50 allowance; married after leaving: five years.
#guard !spouseEligible .art50Allowance ⟨.marriage, ⟨2024, 1, 1⟩, false, false⟩ ⟨2026, 1, 1⟩ true
#guard spouseEligible .art50Allowance ⟨.marriage, ⟨2025, 6, 1⟩, true, false⟩ ⟨2026, 1, 1⟩ true

/-! ## Art. 79 and Annex VIII Arts. 17 to 19: amounts -/

-- An AD 12 step 3 official recruited in 2006 dies in service after 35 years (1.90 %):
-- notional pension EUR 10 544.95, survivor's pension 60 % = EUR 6 326.97, above 35 %
-- (EUR 5 549.97).
#guard notionalPension ad12 minimumSubsistence .from2004To2013 420 == 1054495
#guard survivorPension .inService 1054495 ad12 minimumSubsistence 0 false == 632697
-- Same official killed in an accident at work: at least 42 %, EUR 6 659.97.
#guard survivorPension .inService 1054495 ad12 minimumSubsistence 0 true == 665997
-- An AST 4 step 3 official dies after 8 years: the notional pension is EUR 1 201.40 (the 4 %
-- floor of Art. 77) and 60 % of it is far below the minimum subsistence figure, which is paid.
#guard notionalPension ast4 minimumSubsistence .from2014 96 == 120140
#guard survivorPension .inService 120140 ast4 minimumSubsistence 0 false == 375439
-- Art. 18: a retired AD 9 official with 30 years at 1.80 % (pension EUR 5 444.69); 60 % is
-- EUR 3 266.81, below 35 % of the last basic salary (EUR 3 528.96), which is paid.
#guard survivorPension .retirementPensioner 544469 ad9 minimumSubsistence 0 false == 352896
-- Art. 19: invalidity allowance EUR 7 057.93: 60 % = EUR 4 234.75.
#guard survivorPension .invalidity 705793 ad9 minimumSubsistence 0 false == 423475
-- Art. 17a: the first payment of the retirement pension (EUR 3 000) caps the pension.
#guard survivorPension .art50Allowance 600000 ad9 minimumSubsistence 300000 false == 300000

/-! ## Annex VIII Art. 25: difference in age -/

-- The official was 30 years older and the couple were married for 8 years: 22 full years,
-- reduction 14 % (10 % + 2 x 2 %): EUR 3 800 becomes EUR 3 268.
#guard gapYears 360 96 == 22
#guard ageGapReductionBp 22 == 1400
#guard reduceForAgeGap 380000 22 == 326800
-- 12 years older, married 1 year 6 months: 10 full years, no reduction.
#guard gapYears 144 18 == 10
#guard reduceForAgeGap 380000 (gapYears 144 18) == 380000
-- 40 full years: 80 %; 50: the pension disappears.
#guard ageGapReductionBp 40 == 8000
#guard reduceForAgeGap 380000 50 == 0

/-! ## Art. 80 and Annex VIII Art. 21: orphans -/

-- Two orphans, no spouse: 80 % of a notional survivor's pension of EUR 3 528.96 is below the
-- minimum subsistence figure, so EUR 3 754.39 plus twice the allowance for the second child:
-- EUR 4 808.51, EUR 2 404.25 each.
#guard orphanPensionTotal 352896 minimumSubsistence dca 2 == 480851
#guard orphanShare (orphanPension .none 480851) 2 == 240425
-- With a spouse entitled (Art. 80, third paragraph): half.
#guard orphanPension .entitled 480851 == 240425
-- After the spouse remarries (Art. 80, second paragraph): the full pension.
#guard orphanPension .ceased 480851 == 480851
-- A person treated as a dependent child: at most twice the allowance (EUR 1 054.12).
#guard treatedAsChildCap dca 240425 == 105412
-- Annex VIII Art. 34: born 299 days after the death (25 December 2026 for a death on 1 March):
-- entitled; 300 days after: only if dependent.
#guard orphanEntitled ⟨2026, 3, 1⟩ false ⟨2026, 12, 25⟩ false
#guard !orphanEntitled ⟨2026, 3, 1⟩ false ⟨2026, 12, 26⟩ false
-- OP v Parliament (T-143/22): an adult son with a disability, dependent in substance at the
-- death though never recognised by a decision, is entitled.
#guard orphanEntitled ⟨2021, 3, 25⟩ true ⟨1990, 5, 1⟩ false
-- Art. 80, fifth paragraph: natural parent replaced by an adoptive parent.
#guard !orphanEntitled ⟨2021, 3, 25⟩ true ⟨2010, 5, 1⟩ true
-- Art. 80, seventh paragraph: the highest of three orphan's pensions.
#guard bestOrphanPension [120000, 240425, 180000] == 240425

/-! ## Annex VIII Arts. 22, 24, 26 to 29 -/

-- Art. 24: death on 10 January 2026: paid from 1 February; with the Art. 70 payment, from 1 May.
#guard survivorPaymentStart ⟨2026, 1, 10⟩ false == ⟨2026, 2, 1⟩
#guard survivorPaymentStart ⟨2026, 1, 10⟩ true == ⟨2026, 5, 1⟩
-- Death on 15 November 2026 with the Art. 70 payment: from 1 March 2027.
#guard survivorPaymentStart ⟨2026, 11, 15⟩ true == ⟨2027, 3, 1⟩
#guard survivorPaymentEnd ⟨2028, 2, 3⟩ == ⟨2028, 2, 29⟩
-- Art. 26: remarriage, monthly pension EUR 3 528.96: capital EUR 84 695.04.
#guard remarriageCapital 352896 false == 8469504
#guard remarriageCapital 352896 true == 0
-- Borghans v Commission (F-6/14): maintenance revived retroactively by the appeal court, so due
-- at the death: the divorced spouse is entitled; remarried before the death: not.
#guard divorcedEntitled true false
#guard !divorcedEntitled true true
-- Art. 28: pension EUR 3 000, marriages of 20 and 10 years: EUR 2 000 and EUR 1 000; the
-- divorced spouse's share is capped at the maintenance of EUR 1 500.
#guard apportion 300000 [240, 120] == [200000, 100000]
#guard divorcedPension 200000 150000 == 150000
-- The divorced spouse dies: the surviving spouse gets the whole pension, unless orphans are
-- entitled under Art. 80, second paragraph.
#guard sharesAfterLapse 300000 [240, 120] [false, true] false == [0, 300000]
#guard sharesAfterLapse 300000 [240, 120] [false, true] true == [0, 100000]
-- Art. 22: surviving spouse and an orphan of a previous marriage; a total of EUR 5 000 divided
-- in proportion to separate pensions of EUR 3 528.96 and EUR 3 754.39.
#guard apportion 500000 [352896, 375439] == [242262, 257737]

/-! ## Annex VIII Arts. 30 to 33: provisional pensions -/

-- Last news on 1 February 2025: not on 1 February 2026 (exactly one year), from 2 February.
#guard !provisionalPensionAvailable ⟨2025, 2, 1⟩ ⟨2026, 2, 1⟩
#guard provisionalPensionAvailable ⟨2025, 2, 1⟩ ⟨2026, 2, 2⟩
#guard provisionalBecomesDefinitive false true

/-! ## Art. 81: family allowances of pensioners -/

-- Household allowance on a pension of EUR 5 444.69: EUR 241.21 + EUR 108.89.
#guard pensionerHouseholdAllowance householdBasic 544469 == 35010
-- Dependent child allowance doubled for a survivor's pension (EUR 1 054.12).
#guard pensionerChildAllowance .survivor dca == 105412
#guard pensionerChildAllowance .retirement dca == 52706
-- A child born to a new partner a year after the death does not count.
#guard !survivorAllowanceChild ⟨2026, 3, 1⟩ false ⟨2027, 3, 1⟩

/-! ## Art. 81a: ceiling -/

def amounts : CeilingAmounts := ⟨900000, 650000, 544469, 400000, 500000, 450000⟩

-- Born on 15 June 1962, in service since 1995, died in service in 2026: point (a) until the
-- 65th birthday (Annex XIII Art. 23(1)), point (b) after it.
#guard ceilingAge .before2004 == 65
#guard ceilingAge .from2014 == 66
#guard !pastAge ⟨1962, 6, 15⟩ ⟨2027, 6, 15⟩ (ceilingAge .before2004)
#guard pastAge ⟨1962, 6, 15⟩ ⟨2027, 6, 16⟩ (ceilingAge .before2004)
#guard ceiling .inService false false amounts == 900000
#guard ceiling .inService false true amounts == 650000
#guard ceiling .retirementPensioner false false amounts == 544469
#guard ceiling .deferredPension false false amounts == 400000
#guard ceiling .art50Allowance false false amounts == 500000
#guard ceiling .art50Allowance false true amounts == 450000
-- Spagnolli (T-568/16, para. 297): orphans' pensions count within the ceiling. Net survivor's
-- pension EUR 4 000 and three orphans' pensions of EUR 1 500 against a ceiling of EUR 6 500.
#guard applyCeiling 650000 [400000, 150000, 150000, 150000] == [305882, 114705, 114705, 114705]
-- Within the ceiling nothing changes.
#guard applyCeiling 900000 [400000, 150000] == [400000, 150000]

/-! ## Art. 76a -/

#guard financialAidPossible true true true
#guard !financialAidPossible true false true

end EuLaw.Institutions.StaffInvaliditySurvivors.Tests
