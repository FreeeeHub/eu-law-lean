import EuLawLean.Tax.Excise

/-!
# Tests: excise duties (92/83, 92/84, 2003/96, 95/60, 2020/262)

Products and national figures are illustrative unless a source is given. German energy rates:
Energiesteuergesetz § 2(1), diesel EUR 470,40 per 1 000 l and unleaded petrol EUR 654,50 per
1 000 l (unchanged since 2003). Spain: proposal COM(2026) 438 under Art. 19 of 2003/96.
-/

namespace EuLaw.Tax.Excise.Tests

open EuLaw.Time EuLaw.Tax.Excise

/-! ## Classification (92/83) -/

-- Champagne, 12,5 % vol, mushroom stopper: sparkling wine (Art. 8(2)).
#guard classify { cn := .h2204, abv := 125, sparkling := true } = .sparklingWine
-- Amarone, 16 % vol, no enrichment, entirely fermented: still wine (Art. 8(1), second indent).
#guard classify { cn := .h2204, abv := 160 } = .stillWine
-- The same wine with enrichment: no longer wine, an intermediate product (Art. 17(1)).
#guard classify { cn := .h2204, abv := 160, enriched := true } = .intermediate
-- Port, 20 % vol, fortified (not entirely fermented): intermediate product.
#guard classify { cn := .h2204, abv := 200, fermentedOnly := false } = .intermediate
-- Cider, 5 % vol, CN 2206: other still fermented beverage (Art. 12(1)).
#guard classify { cn := .h2206, abv := 50 } = .otherStillFermented
-- Sparkling perry, 6 % vol: other sparkling fermented beverage (Art. 12(2)).
#guard classify { cn := .h2206, abv := 60, sparkling := true } = .otherSparklingFermented
-- Radler (beer and lemonade, CN 2206), 2,5 % vol: beer (Art. 2).
#guard classify { cn := .h2206, abv := 25, beerMix := true } = .beer
-- Alcohol-free beer, 0,4 % vol: outside the directive.
#guard classify { cn := .h2203, abv := 4 } = .notCovered
-- Vodka, 37,5 % vol: ethyl alcohol; a CN 2208 ready-to-drink mix at 5 % vol too (Art. 20), for
-- which Art. 22(5) allows a reduced rate.
#guard classify { cn := .h2208, abv := 375 } = .ethylAlcohol
#guard classify { cn := .h2208, abv := 50 } = .ethylAlcohol
-- A "wine" product of CN 2204 at 23 % vol: ethyl alcohol.
#guard classify { cn := .h2204, abv := 230, fermentedOnly := false } = .ethylAlcohol
-- Flavoured malt drink of CN 2206 at 7 % vol with added spirit: other still fermented beverage,
-- unless the Member State uses Art. 17(2), which makes it intermediate.
#guard classify { cn := .h2206, abv := 70, fermentedOnly := false } = .otherStillFermented
#guard classifyWith true { cn := .h2206, abv := 70, fermentedOnly := false } = .intermediate
#guard classifyWith true { cn := .h2206, abv := 50, fermentedOnly := false } = .otherStillFermented
-- Other still fermented beverage of 12 % vol not entirely fermented: intermediate (Art. 12(1)
-- requires fermented origin above 10 %).
#guard classify { cn := .h2206, abv := 120, fermentedOnly := false } = .intermediate

/-! ## Minimum rates and duty (92/84) -/

-- One litre of spirits at 40 % vol at the minimum: 0,4 l of pure alcohol, EUR 2,20.
#guard spiritsDuty minSpiritsPerHlPA 1 400 = 2200
-- 100 l of 12 degree Plato beer at the minimum: EUR 8,976; by alcohol, 5 % vol: EUR 9,35.
#guard beerDuty minBeerPerHlPlato 100 120 = 8976
#guard beerDuty minBeerPerHlAbv 100 50 = 9350
-- Ignoring fractions (Art. 3(2) of 92/83): 12,7 degrees taxed as 12.
#guard ignoreFractions 127 = 120
-- Wine: zero minimum; intermediate products: EUR 45 per hl.
#guard perHlDuty (minimumRate .stillWine .plato) 1000 = 0
#guard perHlDuty (minimumRate .intermediate .plato) 100 = 45000
-- Standstill (Art. 3(1)): from EUR 1 200 a Member State may go down to EUR 1 000 but not below;
-- from EUR 800 it may not go down at all.
#guard spiritsRateChangeLawful 1200000 1000000
#guard !spiritsRateChangeLawful 1200000 999000
#guard !spiritsRateChangeLawful 800000 790000
#guard spiritsRateChangeLawful 800000 850000
#guard !spiritsRateChangeLawful 500000 520000  -- below EUR 550
-- Plato categories: 10 to 14 degrees at EUR 10,50 per hl is lawful (0,748 x 14 = 10,472).
#guard PlatoCategory.lawful { lo := 100, hi := 140, ratePerHl := 10500 }
#guard !PlatoCategory.lawful { lo := 100, hi := 140, ratePerHl := 10400 }
#guard !PlatoCategory.lawful { lo := 100, hi := 150, ratePerHl := 20000 }  -- five degrees wide
-- Degree Plato: a Member State that did not count post-fermentation ingredients may continue to
-- 31 December 2030.
#guard mayIgnorePostFermentationIngredients true ⟨2026, 12, 10⟩
#guard !mayIgnorePostFermentationIngredients true ⟨2031, 1, 1⟩
#guard !mayIgnorePostFermentationIngredients false ⟨2026, 12, 10⟩

/-! ## Reduced rates (92/83) -/

#guard smallProducerEligible .brewery { production := 150000 }
#guard !smallProducerEligible .brewery { production := 150000, underLicence := true }
-- Two breweries of 120 000 and 90 000 hl cannot be treated as one small brewery.
#guard !cooperationEligible .brewery [{ production := 120000 }, { production := 90000 }]
#guard cooperationEligible .brewery [{ production := 120000 }, { production := 70000 }]
-- Wine: 1 000 hl, Malta 20 000 hl.
#guard !smallProducerEligible .wine { production := 15000 }
#guard smallProducerEligible .wine { production := 15000 } (malta := true)
#guard smallProducerEligible .intermediate { production := 250 }
#guard !smallProducerEligible .otherFermented { production := 15001 }
-- Distilleries: 10 hl of pure alcohol (20 if grandfathered); no separate-premises condition.
#guard smallProducerEligible .distillery { production := 15, separatePremises := false }
    (grandfathered := true)
#guard !smallProducerEligible .distillery { production := 15 }
-- 50 % below the standard rate at most.
#guard smallProducerRateLawful 1000 500
#guard !smallProducerRateLawful 1000 499
#guard lowStrengthBeerReducible 35 && !lowStrengthBeerReducible 36
#guard lowStrengthWineReducible 85
-- Intermediate products of 15 % vol: reduced rate at least 60 % of standard and above wine.
#guard intermediateReducedLawful 150 100000 60000 0
#guard !intermediateReducedLawful 150 100000 59000 0
#guard !intermediateReducedLawful 160 100000 80000 0
#guard intermediateAnnexVIILawful 200000 45000
#guard !intermediateAnnexVIILawful 200000 40000
#guard intermediateAnnexVIILawful 80000 40000
-- Fruit spirits.
#guard fruitRateLawful .hungaryRomaniaSlovakia 1000 500 && !fruitRateLawful .bulgaria 1000 400
#guard fruitQuantityWithin .czechiaPoland 30 && !fruitQuantityWithin .czechiaPoland 31
#guard fruitSchemesCompatible [.hungaryRomaniaSlovakia]
#guard !fruitSchemesCompatible [.household, .bulgaria]
-- French traditional rum (Art. 23(1)) and Greek household distillation (Art. 23(2)(b)).
#guard frenchRumLawful 250 400 1000 500
#guard !frenchRumLawful 200 400 1000 500
#guard greekHouseholdLawful true 130 8 5 1000 150
#guard !greekHouseholdLawful false 50 8 5 1000 150

/-! ## Exemptions (Art. 27 of 92/83) -/

#guard exemptionBasis .vinegar = .mandatory
#guard exemptionBasis (.flavours 12) = .mandatory
#guard exemptionBasis (.flavours 13) = .none
#guard exemptionBasis (.foodstuff true 8500) = .mandatory
#guard exemptionBasis (.foodstuff false 5001) = .none
#guard exemptionBasis (.foodSupplement 150) = .optional
#guard exemptionBasis (.foodSupplement 200) = .none
#guard abuseDecisionDeadline ⟨2026, 6, 30⟩ = ⟨2026, 10, 30⟩
#guard reportDue 0 = ⟨2024, 12, 31⟩ && reportDue 1 = ⟨2029, 12, 31⟩

/-! ## Currency conversion (92/84 Art. 9(2), 2003/96 Art. 13(2)) -/

-- An increase of 4 % (and below EUR 5) may be ignored; 6 % may not.
#guard mayKeepNationalAmount 10000 10400 2500
#guard !mayKeepNationalAmount 10000 10600 2500
-- A large amount: 0,3 % but more than EUR 5 (2 500 minor units): must be adjusted.
#guard !mayKeepNationalAmount 1000000 1003000 2500

/-! ## Energy taxation (2003/96) -/

#guard minimumLevel ⟨2026, 12, 10⟩ .gasOil .propellant = some 33000
#guard minimumLevel ⟨2005, 6, 1⟩ .gasOil .propellant = some 30200
#guard minimumLevel ⟨2003, 6, 1⟩ .gasOil .propellant = none
#guard minimumLevel ⟨2026, 12, 10⟩ .unleadedPetrol .propellant = some 35900
#guard minimumLevel ⟨2026, 12, 10⟩ .gasOil .industrialMotor = some 2100
#guard minimumLevel ⟨2026, 12, 10⟩ .electricity .heatingBusiness = some 50
#guard minimumLevel ⟨2026, 12, 10⟩ .electricity .heatingNonBusiness = some 100
#guard minimumLevel ⟨2026, 12, 10⟩ .naturalGas .propellant = some 260
#guard minimumLevel ⟨2026, 12, 10⟩ .leadedPetrol .heatingBusiness = none
-- Germany: diesel EUR 470,40 and petrol EUR 654,50 per 1 000 l meet the minima.
#guard meetsMinimum ⟨2026, 12, 10⟩ .gasOil .propellant 47040
#guard meetsMinimum ⟨2026, 12, 10⟩ .unleadedPetrol .propellant 65450
-- VAT does not count: EUR 300 of excise plus VAT is below the gas oil minimum.
#guard levelOfTaxation [⟨30000, false⟩, ⟨9000, true⟩] = 30000
#guard !meetsMinimum ⟨2026, 12, 10⟩ .gasOil .propellant
    (levelOfTaxation [⟨30000, false⟩, ⟨9000, true⟩])
-- Spain, Art. 19 (COM(2026) 438): 1 July to 30 September 2026 is within six years.
#guard art19DurationLawful ⟨2026, 7, 1⟩ ⟨2026, 9, 30⟩
#guard !art19DurationLawful ⟨2026, 7, 1⟩ ⟨2032, 7, 1⟩
#guard art19CommissionDeadline ⟨2026, 7, 15⟩ = ⟨2026, 10, 15⟩
-- Commercial gas oil.
#guard commercialGasOil (.goods 7500) && !commercialGasOil (.goods 7490) && commercialGasOil .busM2M3
#guard commercialRateLawful ⟨2026, 1, 1⟩ 40000 39000 false false
#guard !commercialRateLawful ⟨2026, 1, 1⟩ 35000 39000 false false
#guard commercialRateLawful ⟨2026, 1, 1⟩ 35000 65000 true true
-- Exemptions.
#guard energyExemption .electricityGeneration = .mandatory
#guard energyExemption (.airNavigation false) = .mandatory
#guard energyExemption (.inlandWaterways false) = .optional
#guard energyExemption .householdUse = .optional
-- Art. 17: energy purchases of 4 % of production value: energy-intensive.
#guard (Business.mk 4 100 0 1000).energyIntensive
#guard !(Business.mk 2 100 4 1000).energyIntensive
#guard (Business.mk 2 100 5 1000).energyIntensive
#guard art17LevelLawful 50 (Business.mk 2 100 0 1000) true 25
#guard !art17LevelLawful 50 (Business.mk 2 100 0 1000) true 24
#guard electricityOutOfScope 51 100 && !electricityOutOfScope 50 100
-- Biofuel relief: 1 000 l with 70 l of biodiesel at EUR 330: at most EUR 23,10 of relief.
#guard biofuelReliefLawful 33000 70 2310 && !biofuelReliefLawful 33000 70 2311
#guard mixedUseTax 100 60 50 100 = 7000

/-! ## Fiscal marking (95/60, 2022/197) -/

#guard markerRequired true true false
#guard !markerRequired true false false
#guard !markerRequired true true true
#guard markerLevelLawful ⟨2023, 6, 1⟩ .solventYellow124 750
#guard !markerLevelLawful ⟨2024, 1, 19⟩ .solventYellow124 750
#guard markerLevelLawful ⟨2026, 12, 10⟩ .accutracePlus 1500
#guard !markerLevelLawful ⟨2026, 12, 10⟩ .accutracePlus 1200
#guard butoxybenzene 1250 = 950 && butoxybenzene 1875 = 1425
#guard markedOilRoadUseOffence true false && !markedOilRoadUseOffence true true

/-! ## General arrangements (2020/262) -/

#guard governing ⟨2023, 2, 12⟩ = .dir2008_118
#guard governing ⟨2023, 2, 13⟩ = .dir2020_262
#guard isReleaseForConsumption .departureFromSuspension
#guard !isReleaseForConsumption (.holdingOutside true)
#guard isReleaseForConsumption (.importation false)
#guard !isReleaseForConsumption (.irregularEntry true)
-- 10 000 l of spirits, 30 l lost by evaporation, national threshold 0,2 %: 10 l chargeable;
-- all 30 l if fraud is suspected; nothing for force majeure.
#guard chargeableLoss .natureOfGoods 10000 30 2 false = 10
#guard chargeableLoss .natureOfGoods 10000 30 2 true = 30
#guard chargeableLoss .excusedDestruction 10000 10000 0 false = 0
#guard chargeableLoss .natureOfGoods 1000000 50 ((commonThreshold .tobacco).getD 0) false = 50
#guard commonThreshold .alcohol = none
-- Irregularity place and deadlines.
#guard irregularityState (none : Option String) (some "AT") "DE" = "AT"
#guard evidenceDeadline ⟨2026, 3, 31⟩ = ⟨2026, 7, 31⟩
#guard reallocationDeadline ⟨2023, 3, 1⟩ = ⟨2026, 3, 1⟩
-- Report of receipt: movement ending Monday 21 December 2026, holidays 25 and 26 December:
-- Tuesday 29 December 2026.
#guard Date.ofDays (receiptReportDeadline [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩] ⟨2026, 12, 21⟩) =
    ⟨2026, 12, 29⟩
#guard needsReportOfReceipt .registeredConsignee && !needsReportOfReceipt .exitFromUnion
-- Guarantee.
#guard guaranteeRequired false false false false
#guard !guaranteeRequired true false false false
#guard !guaranteeRequired false true false true
#guard guaranteeRequired false false true false
-- Duty-paid goods.
#guard taxingState .ownUse "FR" "BE" = "FR"
#guard taxingState .commercial "FR" "BE" = "BE"
#guard taxingState .distanceSale "FR" "BE" = "BE"
#guard liableAtDestination .distanceSale = .consignorOrTaxRepresentative
#guard guideLevelsLawful minGuideLevels
#guard !guideLevelsLawful { minGuideLevels with spiritsL := 5 }
#guard !withinGuideLevels minGuideLevels { minGuideLevels with spiritsL := 12 }
#guard smallWineProducer [900, 1100, 950]
#guard !smallWineProducer [900, 1100]
#guard !smallWineProducer [1000, 1000, 1000]
#guard exemptUser .natoForces && !exemptUser .none
#guard taxFreeShopExempt false true

-- Directive 95/60, Art. 2(1): marking after release needs the pre-1996 measure and notice.
#guard markingMomentAllowed .afterRelease true false true true false
#guard !markingMomentAllowed .afterRelease true false false true false
#guard markingMomentAllowed .atRetailSaleDenmark true false false false true
#guard reimbursementPossible .afterRelease && !reimbursementPossible .beforeRelease
-- Art. 4: a private colour not provided by law is prohibited.
#guard !additionalMarkerLawful false false && additionalMarkerLawful false true
#guard art5Compliant true true true

end EuLaw.Tax.Excise.Tests
