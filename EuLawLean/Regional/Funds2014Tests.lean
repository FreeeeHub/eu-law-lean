import EuLawLean.Regional.Funds2014

/-!
# ERDF 1301/2013, Cohesion Fund 1300/2013, ETC 1299/2013: tests

Worked cases for `Funds2014.lean`. Figures checked against the OJ texts and the consolidated
CPR 02013R1303-20240301; dates against the calendar.
-/

namespace EuLaw.Regional.Funds2014Tests

open EuLaw.Time EuLaw.Regional.Funds2014

/-! ## Status and closure timeline -/

-- Still governing 2014-2020 programmes, never 2021-2027 ones; no repealing act.
#guard governs .erdf .p2014_2020 && !governs .erdf .p2021_2027 && !governs .etc .p2007_2013
#guard repealingAct .cohesionFund == none
#guard repeals .erdf == some "32006R1080" && repeals .etc == none

-- 10 December 2026: past the extended closure deadline, still in the legacy period.
#guard phase ⟨2026, 12, 10⟩ == .legacy
#guard stillApplies ⟨2026, 12, 10⟩
#guard phase ⟨2023, 12, 31⟩ == .eligibility
#guard phase ⟨2024, 1, 1⟩ == .finalAccountingYear
#guard phase ⟨2025, 6, 1⟩ == .closure
#guard phase ⟨2026, 2, 15⟩ == .closure
#guard phase ⟨2032, 1, 1⟩ == .over
#guard !stillApplies ⟨2013, 12, 31⟩

-- CPR Art. 65(2): a programme submitted on 22 July 2014: costs eligible from 1 January 2014.
#guard eligibilityStart ⟨2014, 7, 22⟩ == ⟨2014, 1, 1⟩
#guard eligibilityStart ⟨2013, 12, 30⟩ == ⟨2013, 12, 30⟩

-- CPR Art. 141(2): accounts accepted 31 May 2026, final report accepted 10 August 2026:
-- final balance by 31 August 2026 (three months after the accounts) vs 10 September 2026.
#guard finalBalanceDeadline ⟨2026, 5, 31⟩ ⟨2026, 8, 10⟩ == ⟨2026, 9, 10⟩
#guard finalBalanceDeadline ⟨2026, 5, 31⟩ ⟨2026, 6, 15⟩ == ⟨2026, 8, 31⟩

-- Delegations expired at the end of 2020.
#guard mayAdoptDelegated ⟨2020, 12, 31⟩
#guard !mayAdoptDelegated ⟨2021, 1, 1⟩
#guard !mayAdoptDelegated ⟨2026, 12, 10⟩
#guard objectionPeriodMonths true == 4

/-! ## ERDF scope and exclusions -/

-- A large enterprise investing under priority 3 (SME competitiveness) is not eligible ...
#guard !(ProductiveInvestment.eligible ⟨.large, 3, false, false⟩)
-- ... but is under priority 1 (R&I) or 4 (low-carbon), or in an outermost region.
#guard ProductiveInvestment.eligible ⟨.large, 1, false, false⟩
#guard ProductiveInvestment.eligible ⟨.large, 4, false, false⟩
#guard ProductiveInvestment.eligible ⟨.large, 3, false, true⟩
-- Priority 2 (ICT) for a large enterprise only with SME cooperation.
#guard !(ProductiveInvestment.eligible ⟨.large, 2, false, false⟩)
#guard ProductiveInvestment.eligible ⟨.large, 2, true, false⟩

-- Tourism infrastructure: EUR 12 m ERDF is too much, unless UNESCO heritage.
#guard !tourismEligible 12000000 false
#guard tourismEligible 12000000 true
#guard tourismEligible 10000000 false

-- An airport runway extension without environmental purpose: excluded by both Funds.
#guard erdfExcluded ⟨false, false, false, false, false, true, false, false, false⟩
#guard cfExcluded ⟨false, false, false, false, false, true, false, false, false⟩
-- Housing renovation for energy efficiency: eligible for the Cohesion Fund.
#guard !cfExcluded ⟨false, false, false, false, false, false, false, true, true⟩

/-! ## ERDF thematic concentration (Art. 4) -/

-- Reclassification: a former convergence region now "more developed" counts as transition;
-- an outermost region (e.g. Madeira, a transition region in 2014) counts as less developed.
#guard Region.art4Category ⟨.moreDeveloped, true, false⟩ == .transition
#guard Region.art4Category ⟨.transition, false, true⟩ == .lessDeveloped
#guard Region.art4Category ⟨.moreDeveloped, false, false⟩ == .moreDeveloped

/-- A more developed category: EUR 1 000 m, 82 % on objectives 1 to 4 of which 21 % on 4. -/
def mdAlloc : Alloc := fun t => match t with
  | .t1 => 400 | .t3 => 210 | .t4 => 210 | .t6 => 100 | .t9 => 80 | _ => 0

#guard Alloc.total mdAlloc == 1000
#guard CategoryAlloc.meets ⟨.moreDeveloped, mdAlloc, 0⟩ false
-- The same allocation is fine for a transition region too (monotone floors).
#guard CategoryAlloc.meets ⟨.transition, mdAlloc, 0⟩ false

/-- 85 % on a single objective (4) fails the "two or more" requirement. -/
def singleTO : Alloc := fun t => match t with | .t4 => 850 | .t7 => 150 | _ => 0
#guard !CategoryAlloc.meets ⟨.moreDeveloped, singleTO, 0⟩ false

-- Art. 4(3): a less developed category with 10 % on objective 4 and CF low-carbon resources
-- worth 6 % of its ERDF total: fails 12 % alone, passes 15 % with the CF counted.
def ldAlloc : Alloc := fun t => match t with
  | .t1 => 200 | .t3 => 250 | .t4 => 100 | .t7 => 300 | .t9 => 150 | _ => 0
#guard !CategoryAlloc.meets ⟨.lessDeveloped, ldAlloc, 60⟩ false
#guard CategoryAlloc.meets ⟨.lessDeveloped, ldAlloc, 60⟩ true

-- Pro rata attribution of CF resources: EUR 300 m, a category with 7 of 38 million inhabitants.
#guard proRataCF 300000000 7000000 38000000 == 55263157

-- Art. 4(2): the national compensation example.
#guard nationalMeets [⟨.moreDeveloped, 1000, 950, 300⟩, ⟨.transition, 1000, 550, 150⟩]
#guard !nationalMeets [⟨.moreDeveloped, 1000, 800, 200⟩, ⟨.transition, 1000, 550, 150⟩]

-- CRII+: an amendment of 30 June 2020 is not subject to concentration; one of 2019 is.
#guard !concentrationApplies (some ⟨2020, 6, 30⟩)
#guard concentrationApplies (some ⟨2019, 11, 5⟩)
#guard concentrationApplies none

-- Art. 11 and Art. 12(6).
#guard northernmostMeets (fun t => match t with | .t1 => 5 | .t7 => 10 | _ => 0)
#guard !northernmostMeets (fun t => match t with | .t1 => 5 | .t9 => 10 | _ => 0)
#guard mayotteMeets (fun t => match t with | .t6 => 50 | .t9 => 50 | _ => 0)
#guard !mayotteMeets (fun t => match t with | .t6 => 49 | .t9 => 51 | _ => 0)
#guard !outermostAllowed .taxOrSocialChargeExemption && outermostAllowed .operatingAidPSO

-- Art. 7(4): EUR 1 000 m national ERDF: at least EUR 50 m for urban authorities.
#guard urbanMeets 50000000 1000000000
#guard !urbanMeets 49999999 1000000000

/-! ## Cohesion Fund -/

#guard cfSupported "PL" && cfSupported "CY" && !cfSupported "ES" && !cfSupported "IT"
#guard cfEligible.length == 14
#guard cfObjectives.contains .t7 && !cfObjectives.contains .t1
-- A Member State with a quarter of all CF allocations gives EUR 2,5 bn to the CEF.
#guard cefShare 25 100 == 2500000000

/-! ## ETC -/

#guard bpNearest 6626631760 etcTotal1299 == 7405
#guard etcTotal1299 - etcTotalCPR == 83110489

-- Art. 5: a Member State with EUR 200 m cross-border may move up to EUR 30 m to transnational.
#guard transferAllowed 200000000 30000000
#guard !transferAllowed 200000000 30000001
#guard applyTransfer 200000000 50000000 30000000 == (170000000, 80000000)

-- Art. 4(2) and (5).
#guard outermostMeets 150 100 && !outermostMeets 149 100
#guard externalMatched 10000000 10000000 50000000
#guard !externalMatched 10000000 9000000 50000000
#guard externalReallocationDate 2016 == some ⟨2016, 6, 30⟩
#guard externalReallocationDate 2018 == none

-- Art. 3(1): Dover-Calais style 40 km strait: eligible; a 200 km sea crossing: not.
#guard Nuts3.crossBorderEligible ⟨.maritime, 40, false, false⟩
#guard !Nuts3.crossBorderEligible ⟨.maritime, 200, false, false⟩
#guard Nuts3.crossBorderEligible ⟨.maritime, 150, false, false⟩
#guard !Nuts3.crossBorderEligible ⟨.externalLandExternalInstrument, 0, false, false⟩
#guard mayCover .crossBorder .norway && !mayCover .crossBorder .greenland
#guard mayCover .transnational .greenland && !mayCover .interregional .eniIpa

-- Art. 6: 80 % on four objectives.
def cbAlloc : Alloc := fun t => match t with
  | .t1 => 300 | .t4 => 200 | .t6 => 200 | .t11 => 100 | .t9 => 150 | .t7 => 50 | _ => 0
#guard concentrationMeets .crossBorder cbAlloc [.t1, .t4, .t6, .t11]
#guard !concentrationMeets .crossBorder cbAlloc [.t1, .t4, .t6]
#guard !concentrationMeets .crossBorder cbAlloc [.t1, .t4, .t6, .t11, .t9]
#guard concentrationMeets .interregional cbAlloc []

-- Art. 17: technical assistance caps.
#guard taCap 10000000 == 1500000     -- 7 % = 0,7 m, raised to 1,5 m
#guard taCap 30000000 == 2100000     -- 7 %
#guard taCap 45000000 == 3000000     -- 7 % = 3,15 m, lowered to 3 m
#guard taCap 50000000 == 3000000
#guard taCap 50000001 == 3000000     -- 6 %, rounded down
#guard taCap 200000000 == 12000000
#guard taMeets 200000000 12000000 && !taMeets 200000000 12000001

-- Art. 19: EUR 100 000 of other direct costs: up to EUR 20 000 of staff costs at flat rate.
#guard staffFlatRateMeets 20000 100000 && !staffFlatRateMeets 20001 100000

-- Art. 20: EUR 100 m programme: up to 20 m outside the Union part (30 m for outermost).
#guard outsideAllowed ⟨true, true, false⟩ false 20000000 100000000
#guard !outsideAllowed ⟨true, true, false⟩ false 25000000 100000000
#guard outsideAllowed ⟨true, true, false⟩ true 25000000 100000000
#guard outsideAllowed ⟨true, true, true⟩ false 25000000 100000000
#guard !outsideAllowed ⟨false, true, true⟩ false 0 100000000

-- Art. 12(2), (3).
#guard partnershipMeets .crossBorder ⟨2, 1⟩
#guard !partnershipMeets .interregionalAB ⟨3, 1⟩
#guard partnershipMeets .interregionalAB ⟨3, 2⟩
#guard partnershipMeets .peace ⟨1, 1⟩
#guard soleBeneficiaryMeets .crossBorder 2 false && !soleBeneficiaryMeets .interregionalAB 2 false
#guard soleBeneficiaryMeets .interregionalAB 1 true

-- Art. 12(4).
#guard cooperationMeets false ⟨true, true, false, true⟩
#guard !cooperationMeets false ⟨true, false, true, true⟩
#guard cooperationMeets true ⟨true, false, false, true⟩

-- Art. 13(4), (5).
#guard leadLocationMeets false true true true && !leadLocationMeets false true true false
#guard soleRegistrationMeets false true true && !soleRegistrationMeets false true false

-- Art. 14: annual implementation reports.
#guard airDeadline 2016 == some ⟨2016, 5, 31⟩
#guard airDeadline 2017 == some ⟨2017, 6, 30⟩
#guard airDeadline 2020 == some ⟨2020, 9, 30⟩
#guard airDeadline 2023 == some ⟨2023, 5, 31⟩
#guard airDeadline 2024 == none

-- Time limits in months.
#guard verificationDeadline ⟨2023, 11, 30⟩ == ⟨2024, 2, 29⟩
#guard amendmentNotificationDeadline ⟨2022, 1, 31⟩ == ⟨2022, 2, 28⟩
#guard auditorsGroupDeadline ⟨2015, 6, 16⟩ == ⟨2015, 9, 16⟩

#guard !taResultIndicatorsRequired 15000000 && taResultIndicatorsRequired 15000001
#guard designationMeets "AT" "AT" true && !designationMeets "AT" "DE" true

-- Co-financing ceilings.
#guard etcCoFinancingMax 2019 false false == 85
#guard etcCoFinancingMax 2020 false true == 100
#guard etcCoFinancingMax 2022 false true == 85
#guard etcCoFinancingMax 2023 true true == 100
#guard etcCoFinancingMax 2018 true false == 95
#guard contribution 1000000 85 == 850000
#guard minContributionMeets 200000 1000000 && !minContributionMeets 199999 1000000

-- CF Art. 1(2).
#guard cfSupportsGoal .investmentForGrowthAndJobs && !cfSupportsGoal .europeanTerritorialCooperation
-- CF Art. 5(2): km of TEN-T rail, baseline 0, cumulative target for 2023.
#guard ({ kind := .commonOutput, baseline := 0, latestData := false, targetYear := 2023, cumulativeQuantified := true } : Indicator).valid
#guard !({ kind := .commonOutput, baseline := 12, latestData := false, targetYear := 2023, cumulativeQuantified := true } : Indicator).valid
-- Art. 5(3): a result indicator with a 2023 qualitative target.
#guard ({ kind := .programmeSpecificResult, baseline := 41, latestData := true, targetYear := 2023, cumulativeQuantified := false } : Indicator).valid
-- Art. 6.
#guard cfGoverningAct true == "Regulation (EC) No 1084/2006"
#guard cfIndicatorDelegationAllowed true true && !cfIndicatorDelegationAllowed false true

end EuLaw.Regional.Funds2014Tests
