import EuLawLean.Economy.Euro

/-!
# The euro: tests

Figures from Regulations 1103/97, 974/98, 2866/98, 2182/2004, 729/2014, 651/2012, 1214/2011 and
2021/840 (texts retrieved from CELLAR on 10 December 2026).
-/

namespace EuLaw.Economy.Euro.Tests

open EuLaw.Time EuLaw.Economy.Euro EuLaw.Economy.Euro.Country EuLaw.Economy.Euro.Denomination

/-! ## Rounding and conversion (Regulation 1103/97) -/

-- Art. 5: nearest unit, half-way rounded up.
#guard roundDiv 5 2 = 3
#guard roundDiv 7 4 = 2
#guard roundDiv 5 4 = 1
#guard roundDiv 0 7 = 0

-- EUR 1 = DEM 1.95583, rounded to 1.96; DEM 100 = EUR 51.129...: EUR 51.13.
#guard toNational germany 100 = 196
#guard toEuro germany 10000 = 5113
-- BGN: the same figures (2025/1409).
#guard toNational bulgaria 100 = 196
#guard toEuro bulgaria 10000 = 5113
-- EUR 100 = FRF 655.957, rounded to FRF 655.96.
#guard toNational france 10000 = 65596
-- IEP 1 = EUR 1.269738...: EUR 1.27.
#guard toEuro ireland 100 = 127
-- ITL 1 000 000 = EUR 516.456...: EUR 516.46 (lira counted in units, s = 1).
#guard toEuroIn italy 1 1000000 = 51646
-- HRK 1 000 = EUR 132.722...: EUR 132.72.
#guard toEuro croatia 100000 = 13272

-- Art. 4(1): six significant figures; currency codes.
#guard (Country.all.map fun k => decide (rate k).SixSignificant).all id
#guard Country.all.length = 21
#guard currencyCode bulgaria = "BGN"
#guard (Country.all.filter strongerThanEuro) = [ireland, cyprus, latvia, malta]

-- Round trips: a weaker currency keeps euro amounts, a stronger one keeps national amounts.
#guard (List.range 500).all fun c => toEuro germany (toNational germany c) == c
#guard (List.range 500).all fun n => toNational malta (toEuro malta n) == n
#guard toEuro ireland (toNational ireland 2) = 3

-- Art. 4(3), 4(4): forbidden shortcuts.
#guard toEuro germany 3011 = 1539
#guard toEuroByInverse 511292 6 3011 = 1540
#guard triangulate 3 germany france 7 = 24
#guard triangulate 6 germany france 7 = 23
-- DEM 100 into FRF via the euro: EUR 51.129 gives FRF 335.38 with three decimals, EUR 51.129188
-- gives FRF 335.39 with six: both lawful under Art. 4(4).
#guard triangulate 3 germany france 10000 = 33538
#guard triangulate 6 germany france 10000 = 33539
-- Lev and mark convert at par through the euro.
#guard (List.range 1000).all fun n => triangulate 3 germany bulgaria n == n

-- Art. 3: redenomination keeps the coupon.
#guard (FixedRateInstrument.redenominate ⟨germany, 100000000, 525⟩) = (51129188, 525)

/-! ## Regulation 974/98 -/

#guard adoption bulgaria = ⟨2026, 1, 1⟩
#guard changeover bulgaria = ⟨2026, 1, 1⟩
#guard changeover greece = ⟨2002, 1, 1⟩
#guard (euroArea ⟨2026, 12, 10⟩).length = 21
#guard (euroArea ⟨2025, 12, 31⟩).length = 20
#guard (euroArea ⟨1999, 1, 1⟩).length = 11
#guard !(euroArea ⟨2025, 12, 31⟩).contains bulgaria
-- Euro cash in Germany from 1 January 2002, not in 2001.
#guard euroCashLegalTender germany ⟨2002, 1, 1⟩
#guard !euroCashLegalTender germany ⟨2001, 12, 31⟩
-- Art. 15(1): the lev ceased to be legal tender after 31 January 2026.
#guard nationalCashLegalTender ⟨2026, 2, 1⟩ ⟨2026, 1, 31⟩
#guard !nationalCashLegalTender ⟨2026, 2, 1⟩ ⟨2026, 2, 1⟩
example : ValidDualEnd bulgaria ⟨2026, 7, 1⟩ := by decide
example : ¬ ValidDualEnd bulgaria ⟨2026, 7, 2⟩ := by decide
-- Art. 11: 50 coins.
#guard mustAcceptCoins 50 false
#guard !mustAcceptCoins 51 false
#guard mustAcceptCoins 500 true
-- Art. 15(3).
#guard freeExchangeDuty bulgaria
#guard !freeExchangeDuty greece
-- Art. 14: a fine of BGN 500 in a 2025 law now reads EUR 255.65.
#guard readReference bulgaria 50000 = 25565

/-! ## Regulation 729/2014 -/

#guard face e2 = 200
#guard diameter e2 = 2575 ∧ thickness e2 = 220 ∧ weight e2 = 85
#guard spanishFlower c20
#guard commemorativeFaceOk e2 && !commemorativeFaceOk e1
#guard designChangeAllowed 2012 2027 false false
#guard !designChangeAllowed 2012 2026 false false
#guard designChangeAllowed 2023 2024 false true
-- Art. 10: submitted on Friday 4 December 2026, the seven days end on Friday 11 December; the
-- approval is deemed adopted on Saturday 12 December.
#guard deemedApproval [] ⟨2026, 12, 4⟩ = ⟨2026, 12, 12⟩
-- Submitted on Friday 18 December 2026: the period would end on Friday 25 December, a holiday,
-- so on Monday 28 December; deemed adopted on 29 December.
#guard deemedApproval [⟨2026, 12, 25⟩] ⟨2026, 12, 18⟩ = ⟨2026, 12, 29⟩
#guard timelySubmission ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩
#guard !timelySubmission ⟨2026, 3, 2⟩ ⟨2026, 6, 1⟩

/-! ## Regulation 2182/2004 -/

/-- A brass token of 2 euro coin size, no euro terms, no similar design. -/
def brassToken : Medal :=
  { diameter := 2575, edgeHeight := 220, euroTerms := false, nominalValue := false,
    similarDesign := false, hole := 0, polygonEdges := 0, metal := .other, fineness := 0,
    conductivity := 1600, singleAlloy := false, magneticMoment := 0, authorised := false }

#guard brassToken.inBand
#guard brassToken.prohibited
-- The same in sterling silver (925): Art. 3(2)(b).
#guard !({ brassToken with metal := .silver, fineness := 925 }).prohibited
-- Silver of 400 millesimal fineness is not "silver" (Art. 1(d)).
#guard ({ brassToken with metal := .silver, fineness := 400 }).prohibited
-- Pierced with a 7 mm hole, conductivity outside Section 3: Art. 3(2)(a).
#guard !({ brassToken with hole := 700, conductivity := 3000 }).prohibited
-- A 30 mm medal bearing "euro" without nominal value: Art. 3(1).
#guard !({ brassToken with diameter := 3000, edgeHeight := 250, euroTerms := true }).prohibited
-- The same with a nominal value needs an Art. 4 authorisation.
def bigEuroMedal : Medal :=
  { brassToken with diameter := 3000, edgeHeight := 250, euroTerms := true, nominalValue := true }
#guard bigEuroMedal.prohibited
#guard !({ bigEuroMedal with authorised := true }).prohibited
-- Inside the band but away from coin sizes and metals: Art. 3(2)(c).
#guard !({ brassToken with diameter := 2700, edgeHeight := 250, conductivity := 3000 }).prohibited
#guard inReferenceBand 1900 133 && !inReferenceBand 1900 132

/-! ## Regulation 651/2012 (illustrative volumes) -/

-- 2 euro coins: 8 000 000 000 in the euro area, 100 000 000 in the issuing Member State.
#guard commemorativeCeiling 8000000000 100000000 false = 8000000
#guard commemorativeCeiling 8000000000 100000000 true = 160000000
-- For a large Member State, the national ceiling is the higher one.
#guard commemorativeCeiling 8000000000 2000000000 false = 100000000
#guard commemorativeVolumeOk 8000000 8000000000 100000000 false
#guard !commemorativeVolumeOk 8000001 8000000000 100000000 false
#guard raisedAllowed (some 2022) 2027 && !raisedAllowed (some 2022) 2026
#guard commemorativeCountOk [.national, .national, .collective, .headOfStateVacancy]
#guard !commemorativeCountOk [.national, .national, .national]
#guard aboveFaceOk 5 100 50 1000 && !aboveFaceOk 6 100 50 1000
#guard collectorCoinOk 1000 false true true true false false
#guard !collectorCoinOk 1000 false true true false false false

/-! ## Regulation 1214/2011 -/

#guard citInScope 3 5 10 100 false
#guard !citInScope 2 4 10 100 false
#guard !citInScope 3 5 21 100 false
#guard citInScope 0 1 0 100 true
#guard citExcluded true true false true
#guard !citExcluded true false false true
#guard daytime 360 && daytime 1320 && !daytime 1321
#guard journeyOk 420 1260 true false false
#guard !journeyOk 300 1260 true false false
#guard journeyOk 60 1380 false true true
#guard licenceExpiry ⟨2026, 2, 28⟩ = ⟨2031, 2, 28⟩
#guard licenceGranted false true 24 true true true true
#guard !licenceGranted false true 23 true true true true
#guard staffOk true true 220 20 ⟨2024, 1, 10⟩ ⟨2026, 12, 10⟩
#guard !staffOk true true 210 20 ⟨2024, 1, 10⟩ ⟨2026, 12, 10⟩
#guard !staffOk true true 220 0 ⟨2023, 12, 9⟩ ⟨2026, 12, 10⟩
#guard languageOk [.none, .A1] .B1 && !languageOk [.none, .none] .C1
#guard weaponsOk .forbidden true && !weaponsOk .required true
#guard timelyNotice ⟨2026, 10, 10⟩ ⟨2026, 12, 10⟩
#guard !timelyNotice ⟨2026, 10, 11⟩ ⟨2026, 12, 10⟩

/-- An unmarked van with IBNS and two plain-clothes guards. -/
def van : CITVehicle :=
  { armour := .none, ibns := true, ordinaryAppearance := true, ibnsMarkings := false,
    coinMarkings := false, vestsForAll := false, staff := 2, uniforms := false,
    onlyCoins := false }

#guard complies .art14UnarmouredOrdinaryIBNS van
#guard !complies .art15UnarmouredMarkedIBNS van
#guard !complies .art14UnarmouredOrdinaryIBNS { van with uniforms := true }
#guard complies .art17FullyArmouredNoIBNS
  { van with armour := .full, ibns := false, vestsForAll := true, staff := 3 }
#guard !complies .art17FullyArmouredNoIBNS
  { van with armour := .full, ibns := false, vestsForAll := true, staff := 2 }
#guard arrangementsOk [.art17FullyArmouredNoIBNS, .art20CoinsCabinArmoured]
#guard !arrangementsOk [.art14UnarmouredOrdinaryIBNS, .art20CoinsCabinArmoured]
#guard availableOptions [.art17FullyArmouredNoIBNS, .art20CoinsCabinArmoured] false =
  [.art17FullyArmouredNoIBNS]
#guard suspensionOk ⟨2026, 1, 1⟩ ⟨2026, 1, 15⟩
#guard !suspensionOk ⟨2026, 1, 1⟩ ⟨2026, 1, 14⟩
#guard suspensionOk ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩
#guard !suspensionOk ⟨2026, 1, 1⟩ ⟨2026, 3, 2⟩
#guard reapplicationBanOk 5 && !reapplicationBanOk 6
#guard emergencyOk 28 false && !emergencyOk 29 false && emergencyOk 60 true
#guard dailyPay 100 [90, 130, 120] = 130
#guard dailyPay 100 [] = 100
#guard fullPostingRules 101 && !fullPostingRules 100
#guard reviewDate 2 = ⟨2026, 12, 1⟩
#guard arrangementsEffective ⟨2026, 1, 31⟩ = ⟨2026, 2, 28⟩

/-! ## Regulation 2021/840 (Pericles IV) -/

#guard inPericlesPeriod ⟨2026, 12, 10⟩ && !inPericlesPeriod ⟨2028, 1, 1⟩
#guard periclesEnvelope = 6193284
#guard periclesMaxGrant 10000000 false = 7500000
#guard periclesMaxGrant 10000000 true = 9000000
#guard grantComponentsOk true true && !grantComponentsOk true false
#guard midTermEvaluationDeadline = ⟨2025, 1, 1⟩
#guard objectionPeriodMonths true = 6

-- Regulation 2182/2004, Arts. 1, 6, 7 and 8.
#guard euroIsLegalCurrency (.thirdCountryWithAgreement "Andorra") && !euroIsLegalCurrency (.thirdCountryWithAgreement "Kosovo")
#guard isMedalOrToken true false true false && !isMedalOrToken true true true false
#guard !art6Compliant true true true ⟨2005, 9, 1⟩ true
#guard reg2182Applies (.memberState croatia)
#guard reg2182InForce == ⟨2004, 12, 22⟩

end EuLaw.Economy.Euro.Tests
