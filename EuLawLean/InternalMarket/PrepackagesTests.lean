import EuLawLean.InternalMarket.Prepackages

/-!
# Directive 76/211/EEC: prepackage controls in practice

All net amounts are expressed as mg or microlitres. The sample order used in the
examples stands for the order assigned before measurement (Annex II, point 2.1.4).
-/

namespace EuLaw.InternalMarket.Prepackages.Tests

open EuLaw.Time

/-- Arts. 1 and 2: a sealed 500 g bag of coffee. -/
private def coffee : Product where
  nominal := 500_000
  basis := .weight
  liquid := false
  frozenOrDeepFrozen := false
  purchaserAbsent := true
  contentsPredetermined := true
  alterationRequiresOpeningOrPerceptibleChange := true
  forSaleInConstantUnits := true
  nominalSetByPacker := true

/-- Art. 1 and Annex I, point 2.2: 330 ml of juice. -/
private def juice : Product :=
  { coffee with nominal := 330_000, basis := .volume, liquid := true }

#guard coffee.inScope && juice.inScope
#guard !{ coffee with purchaserAbsent := false }.prepacked
#guard !{ coffee with alterationRequiresOpeningOrPerceptibleChange := false }.inScope
#guard !{ coffee with contentsPredetermined := false }.inScope
#guard !{ coffee with forSaleInConstantUnits := false }.inScope
#guard !{ coffee with nominalSetByPacker := false }.inScope

-- Art. 1 and Annex I, point 2.4. One input unit below, at and above each boundary.
#guard [4_999, 5_000, 5_001].map allowance == [none, some 500, some 500]
#guard [49_999, 50_000, 50_001].map tolerance == [4_500, 4_500, 4_500]
#guard [99_999, 100_000, 100_001].map tolerance == [4_500, 4_500, 4_600]
#guard [199_999, 200_000, 200_001].map tolerance == [9_000, 9_000, 9_000]
#guard [299_999, 300_000, 300_001].map tolerance == [9_000, 9_000, 9_100]
#guard [499_999, 500_000, 500_001].map tolerance == [15_000, 15_000, 15_000]
#guard [999_999, 1_000_000, 1_000_001].map tolerance == [15_000, 15_000, 15_100]
#guard [9_999_999, 10_000_000, 10_000_001].map allowance ==
  [some 150_000, some 150_000, none]

-- Annex I, point 2.4. Exact tenths stay put. Even 2.10006 g must round up to 2.2 g.
#guard [20_000, 23_333, 23_334, 125_000, 355_000, 1_500_000].map tolerance ==
  [1_800, 2_100, 2_200, 5_700, 10_700, 22_500]
-- Annex I, points 1.2, 1.3 and 2.3. Double the rounded 5.7 g, not the raw 5.625 g.
#guard shortfall 125_000 126_000 == 0
#guard !defective 125_000 119_300 && defective 125_000 119_299
#guard defective 125_000 113_600 && !signBarred 125_000 113_600
#guard signBarred 125_000 113_599
-- Annex I, point 1.1. The short bag can be offset exactly for the full-batch mean.
#guard populationMeanOK 500_000 [480_000, 520_000]
#guard !populationMeanOK 500_000 [480_000, 519_999]
#guard !populationMeanOK 500_000 []

/-- Annex II, point 2.1: homogeneous batch away from the packing line. -/
private def batch (n : Nat) : Batch := ⟨n, true, none⟩

/-- Annex II, points 1 and 2: non-destructive weighing with a 3 g error bound. -/
private def weighing : Inspection := ⟨.nonDestructive, false, .weighing, 3_000, false, true⟩

/-- Annex II, point 2.2.2: opening was essential. -/
private def opening : Inspection :=
  { weighing with mode := .destructive, nonDestructiveImpracticable := true }

/-- Annex II, point 1: the error for 330 ml is at most 9.9 ml / 5. -/
private def density : Inspection := { weighing with
  method := .weightAndDensity, atOrCorrectedTo20C := true, maxAbsoluteError := 1_980 }

#guard weighing.readingsOK coffee
#guard !{ weighing with maxAbsoluteError := 3_001 }.readingsOK coffee
#guard density.readingsOK juice
#guard !{ density with maxAbsoluteError := 1_981 }.readingsOK juice
#guard !density.readingsOK coffee
#guard !{ density with method := .weighing }.readingsOK juice
#guard !{ weighing with method := .volumetric }.readingsOK coffee
#guard !density.readingsOK { juice with liquid := false }
-- Annex I, point 2.2. Non-frozen juice needs a 20 degree reference temperature.
#guard !{ density with atOrCorrectedTo20C := false }.readingsOK juice
#guard { density with atOrCorrectedTo20C := false, method := .volumetric }.readingsOK
  { juice with frozenOrDeepFrozen := true }

-- Annex II, points 2.1.1 to 2.1.3. Hourly output can be greater than 10 000.
#guard !(batch 0).valid && (batch 10_000).valid && !(batch 10_001).valid
#guard (Batch.mk 12_500 true (some 12_500)).valid
#guard !(Batch.mk 10_000 true (some 12_500)).valid
#guard !(Batch.mk 500 false none).valid
#guard inspect coffee (batch 99) weighing (List.replicate 99 500_000) == .census 0 true
#guard inspect coffee (batch 99) weighing (480_000 :: List.replicate 98 500_000) ==
  .census 1 false
#guard inspect coffee (batch 99) weighing (List.replicate 98 500_000) == .invalid
#guard inspect coffee (batch 99) opening (List.replicate 20 500_000) == .invalid

-- Annex II, points 2.2 and 2.3.3. Test every change of sample sizes and cutoffs.
#guard plan .nonDestructive 99 == none && plan .destructive 99 == none
#guard plan .nonDestructive 100 == some ⟨30, 1, 3, 4, 30, 503⟩
#guard plan .nonDestructive 500 == plan .nonDestructive 100
#guard plan .nonDestructive 501 == some ⟨50, 2, 5, 6, 50, 379⟩
#guard plan .nonDestructive 3_200 == plan .nonDestructive 501
#guard plan .nonDestructive 3_201 == some ⟨80, 3, 7, 8, 50, 379⟩
#guard plan .destructive 100 == some ⟨20, 1, 2, 1, 20, 640⟩

/-- Annex II, point 2.2: d bags are 16 g short. The remaining bags have a 4 g
surplus, sufficient to keep the tested means above the nominal content. -/
private def draw (n d : Nat) : List Nat :=
  List.replicate d 484_000 ++ List.replicate (n - d) 504_000

-- Annex II, point 2.2.1. Small batch, 30 + 30. A second draw cannot undo rejection.
#guard inspect juice (batch 100) density (List.replicate 30 330_000) == .accept
#guard inspect coffee (batch 100) weighing (draw 30 1) == .accept
#guard inspect coffee (batch 500) weighing (draw 30 2) == .needSecond
#guard inspect coffee (batch 500) weighing (draw 30 3) (some (draw 30 0)) == .reject
#guard inspect coffee (batch 500) weighing (draw 30 2) (some (draw 30 2)) == .accept
#guard inspect coffee (batch 500) weighing (draw 30 2) (some (draw 30 3)) == .reject
#guard inspect coffee (batch 500) weighing (draw 30 2) (some (draw 29 0)) == .invalid
#guard inspect coffee (batch 500) weighing (draw 31 0) == .invalid
#guard inspect coffee (batch 500) { weighing with drawAndMarkOK := false } (draw 30 0) ==
  .invalid

-- Annex II, point 2.2.1. Medium batch, 50 + 50. Counts 3 and 4 both require referral.
#guard inspect coffee (batch 501) weighing (draw 50 2) == .accept
#guard inspect coffee (batch 501) weighing (draw 50 3) == .needSecond
#guard inspect coffee (batch 3_200) weighing (draw 50 4) == .needSecond
#guard inspect coffee (batch 3_200) weighing (draw 50 5) == .reject
#guard inspect coffee (batch 501) weighing (draw 50 4) (some (draw 50 2)) == .accept
#guard inspect coffee (batch 501) weighing (draw 50 4) (some (draw 50 3)) == .reject

-- Annex II, point 2.2.1. Large batch, 80 + 80. The second rejection number is nine.
#guard inspect coffee (batch 3_201) weighing (draw 80 3) == .accept
#guard inspect coffee (batch 3_201) weighing (draw 80 4) == .needSecond
#guard inspect coffee (batch 3_201) weighing (draw 80 6) == .needSecond
#guard inspect coffee (batch 3_201) weighing (draw 80 7) == .reject
#guard inspect coffee (batch 3_201) weighing (draw 80 6) (some (draw 80 2)) == .accept
#guard inspect coffee (batch 3_201) weighing (draw 80 6) (some (draw 80 3)) == .reject
-- Annex II, points 2.1.4 and 2.3.3.1. The last 30 cannot rescue the marked 50.
#guard inspect coffee (batch 3_201) weighing
  (List.replicate 50 499_000 ++ List.replicate 30 505_000) == .reject

-- Annex II, point 2.2.2. A destructive test has one sample, no second chance.
#guard inspect coffee (batch 100) { opening with nonDestructiveImpracticable := false }
  (draw 20 0) == .invalid
#guard inspect coffee (batch 100) opening (draw 20 1) == .accept
#guard inspect coffee (batch 100) opening (draw 20 2) == .reject
#guard inspect coffee (batch 100) opening (draw 19 0) == .invalid

/-- Annex II, point 2.3.3.1: balanced readings 4 g either side of the sample mean.
For n = 30 the maximum mean deficit lies between 2 046 and 2 047 mg, for n = 50
between 1 531 and 1 532 mg. No item is defective. -/
private def spread (half deficit : Nat) : List Nat :=
  List.replicate half (496_000 - deficit) ++ List.replicate half (504_000 - deficit)

#guard inspect coffee (batch 500) weighing (spread 15 2_046) == .accept
#guard inspect coffee (batch 500) weighing (spread 15 2_047) == .reject
#guard inspect coffee (batch 501) weighing (spread 25 1_531) == .accept
#guard inspect coffee (batch 501) weighing (spread 25 1_532) == .reject
-- Annex II, points 2.3.1 and 2.3.3. For zero variance, a strict reading would reject
-- the all-nominal sample. The table accepts it and rejects a uniform 1 mg deficit.
#guard inspect coffee (batch 500) weighing (List.replicate 30 500_000) == .accept
#guard inspect coffee (batch 500) weighing (List.replicate 30 499_999) == .reject

/-- Annex II, points 2.3.2 and 2.3.3.2: 20 readings with sample mean 496.8 g and
standard deviation exactly 5 g. The corrected sum of squares is 475 square grams.
Thus the mean equals 500 g minus 0.640 times 5 g, even with nonzero dispersion. -/
private def equalityDraw : List Nat :=
  [489_300, 504_300, 494_300, 499_300, 496_800, 496_800] ++
    List.replicate 7 491_800 ++ List.replicate 7 501_800

#guard equalityDraw.sum == 20 * 496_800
#guard 20 * sumSquares equalityDraw - equalityDraw.sum ^ 2 == 20 * 19 * 5_000 ^ 2
#guard inspect coffee (batch 100) opening equalityDraw == .accept
#guard inspect coffee (batch 100) opening (equalityDraw.map (· - 1)) == .reject

/-- Art. 4(2): no contrary rules or divergent practice. -/
private def ordinary : TradeRules := ⟨none, none, false⟩

/-- Annex I, points 3.1 to 3.3: 4 mm figures and a 3 mm EEC sign. -/
private def bagLabel : Label := ⟨500_000, .g, true, 40, true, true, 30, true, false, true⟩

#guard [50_000, 50_001, 200_000, 200_001, 1_000_000, 1_000_001].map figureHeight ==
  [2, 3, 3, 4, 4, 6]
#guard bagLabel.valid coffee ordinary
#guard !{ bagLabel with figureTenths := 39 }.valid coffee ordinary
#guard !{ bagLabel with signTenths := 29 }.valid coffee ordinary
#guard !{ bagLabel with declared := 499_999 }.valid coffee ordinary
#guard !{ bagLabel with unitMark := .ml }.valid coffee ordinary
#guard !{ bagLabel with identifiesResponsibleParty := false }.valid coffee ordinary
#guard requiredBasis true ordinary == .volume
#guard requiredBasis true ⟨none, some .weight, false⟩ == .weight
#guard requiredBasis true ⟨some .volume, some .weight, false⟩ == .volume
#guard !bagLabel.valid coffee { ordinary with divergent := true }
#guard { bagLabel with destinationInfo := true }.valid coffee { ordinary with divergent := true }

-- Annex I, point 4 and Case 96/84. Individual measurement versus production checks.
#guard Production.sufficient .weight (.measureEach true)
#guard !Production.sufficient .weight (.check true none true)
#guard Production.sufficient .weight (.check true (some .general) true)
#guard Production.sufficient .weight (.check true (some .individual) true)
#guard !Production.sufficient .weight (.check true (some .general) false)
#guard mayInvokeAgainstRefusal true true
#guard Production.sufficient .weight (.importer true true)
#guard !Production.sufficient .weight (.importer false true)
#guard Production.sufficient .volume (.measuringContainer true)
#guard !Production.sufficient .weight (.measuringContainer true)

/-- Annex I, point 1: one underfill offset by one overfill, with 98 nominal bags. -/
private def compensated (loss : Nat) : List Nat :=
  (500_000 - loss) :: (500_000 + loss) :: List.replicate 98 500_000

-- Art. 3(1). The reference test passes in both cases. The individual bar differs.
#guard markingByReference coffee ordinary bagLabel (.measureEach true) (batch 100) weighing
  (compensated 30_000)
#guard inspect coffee (batch 100) weighing ((compensated 30_001).take 30) == .accept
#guard populationMeanOK coffee.nominal (compensated 30_001)
#guard !markingByReference coffee ordinary bagLabel (.measureEach true) (batch 100) weighing
  (compensated 30_001)
-- A passing draw and no excessive deficit still do not guarantee the population average.
#guard !referenceObjectives coffee (batch 100) weighing
  (List.replicate 30 500_000 ++ List.replicate 70 499_999)
-- Conversely a failing second count blocks marking despite adequate population mean.
#guard !referenceObjectives coffee (batch 100) weighing
  (draw 30 2 ++ draw 30 3 ++ draw 40 0)

-- Annex I, point 5. Exactly 15 percent and exactly 0.05 both fail comparability.
#guard venueOK true .packer && !venueOK true .importer && venueOK false .communityAgent
#guard comparable 1_000 851 (-50) (-1) && comparable 1_000 1_149 50 1
#guard !comparable 1_000 850 0 0 && !comparable 1_000 1_150 0 0
#guard !comparable 1_000 1_000 0 (-50)
-- Art. 5. The protected grounds depend on compliance with requirements and tests.
#guard restrictionBarred true true .requiredMarkings
#guard restrictionBarred true true .quantityDetermination
#guard restrictionBarred true true .measuringOrChecking
#guard !restrictionBarred true true .other && !restrictionBarred true false .requiredMarkings

-- Arts. 6 and 6a. Either institution can extend, but the extensions do not accumulate.
#guard withinPower .bothAnnexes true true true
#guard !withinPower .operativeArticles true true true
#guard delegationStart 1 == ⟨2024, 7, 26⟩
#guard revocationEffective ⟨2026, 1, 30⟩ none == (Date.mk 2026 1 31).toDays
#guard revocationEffective ⟨2026, 1, 30⟩ (some ⟨2026, 2, 5⟩) == (Date.mk 2026 2 5).toDays
#guard objectionEnd [] ⟨2026, 1, 12⟩ false false == (Date.mk 2026 4 13).toDays
#guard objectionEnd [] ⟨2026, 1, 12⟩ true false == (Date.mk 2026 6 12).toDays
#guard objectionEnd [] ⟨2026, 1, 12⟩ true true == (Date.mk 2026 6 12).toDays
#guard cleared ⟨2026, 1, 12⟩ ⟨2026, 2, 5⟩ (Date.mk 2026 4 13).toDays false false true true
#guard !cleared ⟨2026, 1, 12⟩ ⟨2026, 4, 13⟩ (Date.mk 2026 4 13).toDays false true false false

-- Arts. 7 and 8. Separate the statutory calculation (a Saturday rolls to Monday)
-- from the historical transposition date in the EUR-Lex metadata.
#guard transpositionPeriodEnd [] ⟨1976, 1, 23⟩ == (Date.mk 1977 7 25).toDays
#guard historicalDeadline (.current .france) == some ⟨1977, 7, 22⟩
#guard historicalDeadline (.current .belgium) == some ⟨1979, 12, 31⟩
#guard historicalDeadline .unitedKingdom == some ⟨1979, 12, 31⟩
#guard historicalDeadline (.current .spain) == none
#guard transitionalAcceptance (.current .ireland) true true true
#guard !transitionalAcceptance (.current .netherlands) true true false

-- Art. 4(4): 500 g is 17.65 oz; 2 l is 3.52 pints.
#guard imperialEquivalent .ouncePerGram 500 == 17_650_000
#guard imperialEquivalent .pintPerLitre 2 == 3_520_000
#guard imperialRequirementLawful "IE" true && !imperialRequirementLawful "FR" true
-- Art. 6a(2): first period ends 26 July 2024, report by 26 October 2023, opposition by 26 April 2024.
#guard delegationPeriodEnd 1 == ⟨2024, 7, 26⟩
#guard delegationReportBy == ⟨2023, 10, 26⟩
#guard oppositionTimely 1 ⟨2024, 4, 26⟩ && !oppositionTimely 1 ⟨2024, 4, 27⟩
-- Art. 6a(3) and (6).
#guard revocationEffectiveDate ⟨2026, 3, 10⟩ none == ⟨2026, 3, 11⟩
#guard delegatedActEntersIntoForce true true false false false 3
#guard !delegatedActEntersIntoForce true true false true false 4
-- Art. 7: a notification on 21 January 1976 gives 21 July 1977; the Netherlands had until 1979.
#guard transpositionDeadline ⟨1976, 1, 21⟩ == ⟨1977, 7, 21⟩
#guard implementationDeadline "NL" ⟨1976, 1, 21⟩ == ⟨1979, 12, 31⟩
#guard mustAcceptWithoutSign true true && standstillRespected false

end EuLaw.InternalMarket.Prepackages.Tests
