import EuLawLean.Social.OldPensionCoordination

/-!
# Tests: old-age and death pensions under Regulation (EEC) No 1408/71 (Arts. 44 to 51a)

Concrete cases checked at build time. Amounts are illustrative monthly amounts in euros, not
actual national figures; periods are in months. The minimum periods, ceilings and minimum
benefits stand for conditions of national law and are not taken from any legislation. The date
of entry into force of EEA Joint Committee Decision No 76/2011 used below is an illustrative
input, not a date read from the Decision.
-/

namespace EuLaw.Social.OldPensionCoordinationTests

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social.PensionCoordination
open EuLaw.Social.PensionSpecialSchemes EuLaw.Social.OldPensionCoordination

/-! ## Which Regulation governs (Arts. 87, 90 and 91 of 883/2004) -/

-- Between France and Germany: 1408/71 until 30 April 2010, 883/2004 from 1 May 2010.
#guard governing .union ⟨2010, 4, 30⟩ == .reg1408
#guard governing .union ⟨2010, 5, 1⟩ == .reg883
#guard governing .union ⟨2026, 12, 12⟩ == .reg883
-- Switzerland: Decision No 1/2012 of 31 March 2012, in force on 1 April 2012.
#guard applicationSwiss == ⟨2012, 4, 1⟩
#guard governing .swiss ⟨2011, 6, 1⟩ == .reg1408
#guard governing .swiss ⟨2012, 3, 31⟩ == .reg1408
#guard governing .swiss ⟨2012, 4, 1⟩ == .reg883
-- EEA, with an illustrative date of entry into force of Decision No 76/2011.
#guard governing (.eea ⟨2012, 6, 1⟩) ⟨2012, 5, 31⟩ == .reg1408
#guard governing (.eea ⟨2012, 6, 1⟩) ⟨2012, 6, 1⟩ == .reg883
-- An agreement referring to 1408/71 that has not been modified.
#guard governing (.other none) ⟨2026, 12, 12⟩ == .reg1408

-- A third-country national resident in France. With a link to Germany: 859/2003 (so 1408/71)
-- until 31 December 2010, 1231/2010 (so 883/2004) from 1 January 2011. With a link to the United
-- Kingdom, treated as a Member State on the date (an input): still 1408/71.
#guard governing (.thirdCountryNational false (.code .FR) (.code .DE)) ⟨2010, 6, 1⟩ == .reg1408
#guard governing (.thirdCountryNational false (.code .FR) (.code .DE)) ⟨2011, 1, 1⟩ == .reg883
#guard governing (.thirdCountryNational true (.code .FR) .uk) ⟨2015, 6, 1⟩ == .reg1408
#guard governing (.thirdCountryNational false (.code .FR) .uk) ⟨2026, 12, 12⟩ == .none
-- Denmark is bound by neither 859/2003 nor 1231/2010.
#guard governing (.thirdCountryNational false (.code .DK) (.code .DE)) ⟨2015, 6, 1⟩ == .none

#guard application883In .union == some ⟨2010, 5, 1⟩
#guard application883In .swiss == some ⟨2012, 4, 1⟩

-- Art. 87(9): a survivor's pension already subject to Art. 46c on 1 May 2010 stays under it.
#guard differentKindRule true == .art46c
#guard differentKindRule false == .art55

-- Art. 87(5) to (7): review of a pension awarded in 2005 under 1408/71. Two years from
-- 1 May 2010 end on 1 May 2012, a Tuesday; if 1 May is a public holiday of the list, the
-- deadline moves to the next working day (Art. 3(4) of Regulation 1182/71).
#guard reviewDeadline [] application883 == ⟨2012, 5, 1⟩
#guard reviewDeadline [⟨2012, 5, 1⟩] application883 == ⟨2012, 5, 2⟩

def awardedIn2005 : ReviewRequest := { pensionBefore := true, lodged := ⟨2011, 9, 15⟩ }

-- A request in September 2011 has effect from 1 May 2010, without forfeiture.
#guard reviewEffect [] application883 awardedIn2005 == some ⟨⟨2010, 5, 1⟩, false⟩
-- A request in March 2013 has effect from that date, subject to forfeiture and limitation.
#guard reviewEffect [] application883 { awardedIn2005 with lodged := ⟨2013, 3, 1⟩ }
  == some ⟨⟨2013, 3, 1⟩, true⟩
-- A more favourable national provision giving effect from September 2012.
#guard reviewEffect [] application883
    { awardedIn2005 with lodged := ⟨2013, 3, 1⟩, nationalEarlier := some ⟨2012, 9, 1⟩ }
  == some ⟨⟨2012, 9, 1⟩, true⟩
-- A national date before 1 May 2010 is brought back to that date (Art. 87(1)).
#guard reviewEffect [] application883
    { awardedIn2005 with lodged := ⟨2013, 3, 1⟩, nationalEarlier := some ⟨2009, 1, 1⟩ }
  == some ⟨⟨2010, 5, 1⟩, true⟩
-- No pension provided before 1 May 2010: nothing to review.
#guard reviewEffect [] application883 { awardedIn2005 with pensionBefore := false } == none

/-! ## Art. 44 -/

#guard inChapter3 .pension
#guard !inChapter3 .childIncrease
#guard !inChapter3 .orphansPension

def belgium : Legislation := { state := .BE, conditionsSatisfied := true }
def netherlands : Legislation := { state := .NL, conditionsSatisfied := true, deferred := true }

-- Art. 44(2): the claim is processed under every legislation, except the Netherlands, where the
-- person asked for postponement of the old-age benefit.
#guard processedUnder [belgium, { netherlands with deferred := false }] == [.BE, .NL]
#guard processedUnder [belgium, netherlands] == [.BE]

/-! ## Art. 45: a special scheme for self-employed persons requiring 15 years (180 months) -/

-- 10 years in the scheme of the Member State concerned, 6 years under a corresponding scheme of
-- another Member State, 5 years as an employee elsewhere.
def correspondingScheme : ForeignPeriod :=
  { months := 72, underCorrespondingScheme := true, correspondingSchemeExists := true }
def employee : ForeignPeriod := { months := 60 }

def selfEmployed : SpecialSchemeClaim :=
  { requirement := .specialScheme, ownSpecial := 120, ownGeneral := 24,
    foreign := [correspondingScheme, employee], affiliatedGeneral := true }

-- Listed in Annex IV, part B (para. 3): the employee years do not count, 120 + 72 = 192.
#guard periods45 (.selfEmployedSpecial true) selfEmployed == 192
#guard outcome45 (.selfEmployedSpecial true) 180 120 selfEmployed == .special
-- Not listed: Art. 45(1) applies and every period counts, 120 + 24 + 72 + 60 = 276.
#guard periods45 (.selfEmployedSpecial false) selfEmployed == 276
-- Without the corresponding scheme abroad, the listed scheme is not reached (120 + 0 < 180) and
-- the periods go to the general scheme, to which the person had been affiliated (para. 3).
#guard outcome45 (.selfEmployedSpecial true) 180 120 { selfEmployed with foreign := [employee] }
  == .general
-- Para. 2: a special scheme for employed persons follows the same rule.
#guard periods45 .employedSpecial selfEmployed == 192
-- A general scheme aggregates every period (para. 1).
#guard periods45 .general selfEmployed == 276

-- Para. 5: insured in Germany when the risk materialises, never insured in Austria.
def neverHere : InsuranceAtRisk :=
  { insuredHere := false, previouslyInsured := false, insuredElsewhere := true,
    benefitDueElsewhere := false }
#guard insuredCondition45 neverHere
#guard !insuredConditionMet neverHere
-- Para. 5: previously insured, now drawing a benefit elsewhere but not insured there.
def benefitElsewhere : InsuranceAtRisk :=
  { insuredHere := false, previouslyInsured := true, insuredElsewhere := false,
    benefitDueElsewhere := true }
#guard !insuredCondition45 benefitElsewhere
#guard insuredConditionMet benefitElsewhere
-- An Annex VI procedure not complied with.
#guard !insuredCondition45 neverHere false

-- Para. 6: 9 months of full unemployment of a frontier worker, counted in the State of
-- residence; a condition of local contributions is met by contributions in another State.
def frontier : FullUnemployment := { months := 9, art71Benefit := true }
#guard unemploymentMonths45 frontier == 9
#guard unemploymentMonths45 { frontier with needsLocalContributions := true } == 0
#guard unemploymentMonths45
    { frontier with needsLocalContributions := true, contributionsElsewhere := true } == 9
#guard unemploymentMonths45 { frontier with art71Benefit := false } == 0

/-! ## Art. 46: 20 years in Italy, 15 years in Spain -/

-- Italy: conditions satisfied alone, independent benefit 750, theoretical amount 1400 for 35
-- years; pro rata 1400 * 240 / 420 = 800, so 800 is due (para. 3). Spain: conditions satisfied
-- only with Art. 45, theoretical amount 1200; pro rata 1200 * 180 / 420 = 514.
def italy : PensionClaim :=
  { state := .IT, periods := 240, independent := some 750, theoretical := 1400 }
def spain : PensionClaim :=
  { state := .ES, periods := 180, independent := none, theoretical := 1200 }

#guard award italy 420 == 800
#guard award spain 420 == 514
#guard award { italy with independent := some 850 } 420 == 850

-- Para. 1(b): Ireland, independent 900, pro rata 1400 * 240 / 420 = 800: may waive.
def ireland : PensionClaim :=
  { state := .IE, periods := 240, independent := some 900, theoretical := 1400 }
def noRules : WaiverCase := { appliesArt46b := false, appliesArt46c := false }

#guard mayWaive noRules 0 ireland 420
#guard award46 true ireland 420 == 900
#guard award46 false ireland 420 == 900
-- Not with rules against overlapping of benefits of the same kind.
#guard !mayWaive { noRules with appliesArt46b := true } 0 ireland 420
-- Rules in the case of Art. 46c: only with the full-benefit ratio.
#guard !mayWaive { noRules with appliesArt46c := true } 0 ireland 420
#guard mayWaive { noRules with appliesArt46c := true, fullBenefitRatio := true } 0 ireland 420
-- Independent 795 and pro rata 800: waived within a rounding tolerance of 5, the person loses 5.
#guard !mayWaive noRules 0 { ireland with independent := some 795 } 420
#guard mayWaive noRules 5 { ireland with independent := some 795 } 420
#guard award46 true { ireland with independent := some 795 } 420 == 795
#guard award46 false { ireland with independent := some 795 } 420 == 800
-- No independent benefit: nothing to waive in favour of.
#guard !mayWaive noRules 0 spain 420

-- Para. 4: a multilateral convention giving 1250 in total against 1314 under the chapter.
#guard chapterApplies 1250 1314
#guard totalWithConvention 1250 1314 == 1314
#guard totalWithConvention 1400 1314 == 1400

/-! ## Arts. 46a and 46b -/

def foreignPension : ForeignItem := { gross := 500, net := 450 }

-- Art. 46a(3)(b): always the gross amount, even for a legislation that applies its rules after
-- deductions (taken into account net under Art. 53(3)(b) of 883/2004).
#guard taken46a { countsForeign := true, afterDeductions := true } foreignPension == 500
#guard taken { countsForeign := true, afterDeductions := true } foreignPension == 450
#guard taken46a { countsForeign := false } foreignPension == 0
#guard taken46a { countsForeign := true } { foreignPension with voluntary := true } == 0

-- Art. 46b(1) and (2).
#guard !rulesApply46b
  { calculation := .proRata, benefitType := .durationIndependent, otherBenefitType := .ordinary }
#guard !rulesApply46b
  { calculation := .independent, benefitType := .ordinary, otherBenefitType := .ordinary }
#guard rulesApply46b
  { calculation := .independent, benefitType := .durationIndependent,
    otherBenefitType := .ordinary }
#guard !rulesApply46b
  { calculation := .independent, benefitType := .creditedPeriod,
    otherBenefitType := .creditedPeriod, agreement := true }

/-! ## Art. 46c: a survivor with an own old-age pension of 600 from another Member State -/

def survivorsBE : SubjectBenefit :=
  { state := .BE, calculation := .independent, own := 240, totalPeriods := 360 }
def survivorsIT : SubjectBenefit :=
  { state := .IT, calculation := .independent, own := 120, totalPeriods := 360 }
def both : List SubjectBenefit := [survivorsBE, survivorsIT]

-- Survivors' pensions of 500, each withheld above a ceiling of 900. Strict application: 200 not
-- paid; divided between the two benefits, 100 each (para. 1). Under Art. 55(1)(a) of 883/2004
-- each takes 300 into account and nothing is withheld.
#guard ceilingReduction 500 900 600 == 200
#guard reduction1408 .allSubject (ceilingReduction 500 900) both survivorsBE 600 == 100
#guard reduction1408 .allSubject (ceilingReduction 500 900) both survivorsIT 600 == 100
#guard reduction883 .allSubject (ceilingReduction 500 900) both survivorsBE 600 == 0
-- Art. 87(9) of 883/2004 selects the rule by the situation on 1 May 2010.
#guard reductionDifferentKind true .allSubject (ceilingReduction 500 900) both survivorsBE 600
  == 100
#guard reductionDifferentKind false .allSubject (ceilingReduction 500 900) both survivorsBE 600
  == 0
-- A rule withholding the whole income: the two Regulations agree (600 / 2 = 300).
#guard reduction1408 .allSubject (fun y => y) both survivorsBE 600 == 300
#guard reduction883 .allSubject (fun y => y) both survivorsBE 600 == 300

-- Para. 2: pro rata benefits take 600 * 240 / 360 = 400 and 600 * 120 / 360 = 200; with the
-- ceiling scaled in the same way (900 * 120 / 360 = 300), Italy withholds 250 + 200 - 300.
def proRataIT : SubjectBenefit := { survivorsIT with calculation := .proRata }
#guard reduction1408 .allSubject (ceilingReduction 250 (scaledElement 900 120 360))
    [survivorsBE, proRataIT] proRataIT 600 == 150
-- Para. 3: mixed case. Belgium (independent) divides the 200 not paid by the two benefits
-- subject to the rules (default reading), or keeps it whole counting independent benefits only.
#guard reduction1408 .allSubject (ceilingReduction 500 900) [survivorsBE, proRataIT]
    survivorsBE 600 == 100
#guard reduction1408 .independentOnly (ceilingReduction 500 900) [survivorsBE, proRataIT]
    survivorsBE 600 == 200
-- Para. 4: a legislation that already takes a proportional part makes no division:
-- 600 * 240 / 360 = 400 taken into account, 500 + 400 - 900 = 0 withheld.
#guard reduction1408 .allSubject (ceilingReduction 500 900)
    [{ survivorsBE with proportional := true }, survivorsIT]
    { survivorsBE with proportional := true } 600 == 0

/-! ## Art. 47 -/

-- Para. 1(a): maximum period of 40 years; 30 years here and 20 elsewhere.
#guard proRataMax 1600 360 600 (some 480) == 1200
-- Para. 1(c) and (d): average monthly earnings of 2500 on 300 months, extended to 120 months
-- completed elsewhere; para. 2: revalorised by 3 %.
def earnings : CalculationElements :=
  { ownBasis := 750000, ownPeriods := 300, foreignBasis := 999999, foreignPeriods := 120 }
#guard basisPerPeriod earnings == 2500
#guard basis47 earnings 10000 == 1050000
#guard basis47 earnings 10300 == 1081500
-- Para. 1(e): a fixed amount of 40 per month.
#guard basis47 ⟨40 * 300, 300, 0, 120⟩ 10000 == 40 * 420

-- Para. 3: a spouse residing in another Member State and two children: one member counted.
#guard familyCounted [⟨false, false⟩, ⟨true, true⟩, ⟨true, false⟩] == 1

-- Para. 4: reference salary of 2100 used for the unemployment benefit of a frontier worker.
#guard salary47 true true 2400 2100 == 2100
#guard salary47 true false 2400 2100 == 2400

/-! ## Art. 48: 20 years in Italy, 15 years in Spain, 8 months in Austria -/

def austria : PensionClaim :=
  { state := .AT, periods := 8, independent := none, theoretical := 1300 }

-- Austria is relieved (para. 1). Its 8 months count for the theoretical amounts but not in the
-- ratio (para. 2): Italy and Spain still pay 800 and 514. Keeping them in the ratio, as
-- `SocialSecurity.awards` does for Art. 57(3) of 883/2004, gives 785 and 504.
#guard relieved austria
#guard ratioPeriods [italy, spain, austria] == 420
#guard aggregated [italy, spain, austria] == 428
#guard awards1408 [italy, spain, austria] == [(.IT, 800), (.ES, 514), (.AT, 0)]
#guard awards [italy, spain, austria] == [(.IT, 785), (.ES, 504), (.AT, 0)]
-- Without short periods the two readings agree.
#guard awards1408 [italy, spain] == awards [italy, spain]
-- Para. 3: 8 months in Austria and 10 months in Germany, no right in either: the last State
-- whose conditions are satisfied, here Germany, pays its theoretical amount.
def germany10 : PensionClaim :=
  { state := .DE, periods := 10, independent := none, theoretical := 60 }
#guard awards1408 [austria, germany10] == [(.AT, 0), (.DE, 60)]

/-! ## Art. 49: 25 years in Germany, 12 years in France, French conditions not yet satisfied -/

def germanAll : ProRataBasis := { theoretical := 1500, own := 300, totalPeriods := 444 }
def germanAlone : ProRataBasis := { theoretical := 1050, own := 300, totalPeriods := 300 }

-- Point (b)(i), with another legislation also satisfied: 1050 without the French periods.
#guard amount49 .atLeastTwo germanAll germanAlone 0 == 1050
-- Point (b)(ii): Germany alone satisfied; independent benefit 1000 on German periods, pro rata
-- 1500 * 300 / 444 = 1013 with the French periods: 1013.
#guard amount49 .onlyOne germanAll germanAlone 1000 == 1013
#guard amount49 .onlyOne germanAll germanAlone 1100 == 1100
-- Point (a): conditions satisfied only with the French periods.
#guard amount49 .needsOthers germanAll germanAlone 0 == 1013
-- Para. 2: recalculation when the French conditions are satisfied, even where 883/2004 would
-- not recalculate (French periods already counted, 1600 * 300 / 444 = 1081 > 1050).
def germanAllHigher : ProRataBasis := { theoretical := 1600, own := 300, totalPeriods := 444 }
#guard recalculation49 germanAllHigher germanAlone
#guard !newCalculation germanAllHigher germanAlone

/-! ## Art. 50 -/

def due : List (MemberState × Nat) := [(.IT, 800), (.ES, 514)]

-- Residence in Spain, minimum benefit 1400: supplement of 86.
#guard supplement50 .ES (some 1400) due == 86
-- Case 64/77 Torri: no minimum pension in the legislation of residence.
#guard supplement50 .ES none due == 0
-- Residence in France, under whose legislation no benefit is payable.
#guard supplement50 .FR (some 1400) due == 0

/-! ## Art. 51 -/

#guard treatment1408 (.percentage 220) == .directRevaluation
#guard treatment1408 (.fixedAmount 25) == .directRevaluation
#guard treatment1408 .methodAltered == .recalculation
#guard treatment1408 .personalChange == .notAddressed
#guard treatment883 .personalChange == .recalculation
-- A benefit of 800 revalued by 2.2 %: 817, without a new pro rata calculation.
#guard revalued 800 (.percentage 220) == some 817

/-! ## Art. 51a -/

#guard appliesToCivilServants1408 .art44
#guard appliesToCivilServants1408 .art45_5
#guard !appliesToCivilServants1408 .art45_2to4

-- A scheme for civil servants requiring 15 years of service in it; 10 years recognised, 4 years
-- in the general scheme, 6 years abroad. Closed scheme: only 120 months count, the general
-- scheme takes 120 + 48 + 72 = 240 months.
def civilServant : CivilServantClaim :=
  { ownSchemeRequired := true, recognised := 120, ownGeneral := 48, foreign := 72 }
#guard outcome51a 180 120 civilServant == .general
#guard outcome51a 180 120 { civilServant with ownSchemeRequired := false } == .special
-- Para. 3: salaries received while subject to French law only.
#guard referenceSalaries .FR [(.FR, 3000), (.BE, 3500), (.FR, 3200)] == [3000, 3200]

end EuLaw.Social.OldPensionCoordinationTests
