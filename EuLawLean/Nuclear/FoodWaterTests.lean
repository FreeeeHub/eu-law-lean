import EuLawLean.Nuclear.FoodWater

/-!
# Radioactive contamination of food, feed and drinking water; food irradiation: tests

Worked cases for `FoodWater.lean` (Reg. (Euratom) 2016/52, Reg. (EEC) 2219/89,
Dir. 2013/51/Euratom, Dir. 1999/3/EC). Figures checked against the OJ texts retrieved from
CELLAR on 11 December 2026.
-/

namespace EuLaw.Nuclear.FoodWaterTests

open EuLaw.Time EuLaw.Nuclear.FoodWater

/-! ## Regulation 2016/52 -/

section MaxLevels
open MaxLevels

-- Art. 8: published 20 January 2016, in force 9 February 2016.
#guard entryIntoForce == ⟨2016, 2, 9⟩

-- Annex I and II figures.
#guard annexI .infant .otherLongLived == 400 && annexI .dairy .iodine == 500
#guard annexI .other .strontium == 750 && annexI .infant .alphaPuTransPu == 1
#guard annexII .iodine == 20000 && annexIII .pigs == 1250

/-- Wild mushrooms ("other food") with Cs-137 at 900 Bq/kg and Cs-134 at 200 Bq/kg, plus
    potassium-40 at 100 Bq/kg (not counted). -/
def mushrooms : Sample := [(.cs137, 900), (.cs134, 200), (.potassium40, 100)]

#guard groupSum mushrooms .otherLongLived == 1100
#guard compliant (annexLevel (.food .other)) mushrooms
-- The same activity in infant food or milk fails (400 and 1 000 Bq/kg).
#guard !compliant (annexLevel (.food .infant)) mushrooms
#guard !compliant (annexLevel (.food .dairy)) mushrooms

/-- Milk shortly after an accident: I-131 at 600 Bq/kg, Sr-90 at 50 Bq/kg. -/
def milk : Sample := [(.iodine 131, 600), (.strontium 90, 50)]
#guard !compliant (annexLevel (.food .dairy)) milk
#guard compliant (annexLevel (.food .other)) milk

-- Pu-239 (alpha) at 15 Bq/kg and Pu-241 (beta, 14.3 years) at 300 Bq/kg in liquid food.
def water : Sample := [(.puTransPu true 211000000, 15), (.puTransPu false 125000, 300)]
#guard groupSum water .alphaPuTransPu == 15 && groupSum water .otherLongLived == 300
#guard compliant (annexLevel (.food .liquid)) water

-- A short-lived nuclide (Te-132, 3.2 days) is not counted; Ru-106 (372 days) is.
#guard groupOf (.other 77) == none
#guard groupOf (.other 8930) == some .otherLongLived

-- Footnote 1: dried milk powder at 6 000 Bq/kg Cs, reconstituted 1 kg to 8 kg of milk.
#guard driedCompliant 6000 8 (annexI .dairy .otherLongLived)
#guard !driedCompliant 9000 8 (annexI .dairy .otherLongLived)

-- Feed: pig feed at 1 500 Bq/kg Cs fails; the same feed for cattle ("other") passes.
def hay : Sample := [(.cs137, 1200), (.cs134, 300)]
#guard caesiumSum hay == 1500

/-- A first implementing Regulation applying the annex levels from 1 April 2027 to 30 June
    2027 (3 months). -/
def reg1 : ImplReg := annexRegulation ⟨2027, 4, 1⟩ ⟨2027, 6, 30⟩ true
/-- The same, running one day too long. -/
def regTooLong : ImplReg := annexRegulation ⟨2027, 4, 1⟩ ⟨2027, 7, 1⟩ true

#guard lawful reg1
#guard !lawful regTooLong
-- A later Regulation (not the first) may run longer.
#guard lawful { regTooLong with first := false }
-- Levels above the annexes are lawful only as an Art. 3(4) derogation.
def lax : ImplReg := { reg1 with foodLevels := fun _ _ => 5000 }
#guard !lawful lax
#guard lawful { lax with derogation := true }

#guard productCompliant reg1 (.feed .other) hay
#guard !productCompliant reg1 (.feed .pigs) hay

-- Art. 4(1): during application, non-compliant infant food is banned; in transit it is not.
#guard prohibited (some reg1) (.food (.food .infant)) mushrooms .otherProcedure ⟨2027, 5, 2⟩
#guard !prohibited (some reg1) (.food (.food .infant)) mushrooms .transit ⟨2027, 5, 2⟩
-- Before or after the period of application: not banned.
#guard !prohibited (some reg1) (.food (.food .infant)) mushrooms .domestic ⟨2027, 3, 31⟩
#guard !prohibited (some reg1) (.food (.food .infant)) mushrooms .domestic ⟨2027, 7, 1⟩

end MaxLevels

/-! ## Regulation 2219/89 -/

section Exports
open MaxLevels Exports

-- Art. 6: published 22 July 1989, in force 25 July 1989.
#guard Exports.entryIntoForce == ⟨1989, 7, 25⟩

-- Exports of the mushrooms as infant food are banned while reg1 applies; as other food not.
#guard exportBanned (some reg1) (.food (.food .infant)) mushrooms ⟨2027, 5, 2⟩
#guard !exportBanned (some reg1) (.food (.food .other)) mushrooms ⟨2027, 5, 2⟩
#guard !exportBanned none (.food (.food .infant)) mushrooms ⟨2027, 5, 2⟩
#guard isFeedingstuff false true && !isFeedingstuff true false

end Exports

/-! ## Directive 2013/51 -/

section DrinkingWater
open DrinkingWater

#guard DrinkingWater.entryIntoForce == ⟨2013, 11, 27⟩

#guard inScope .domestic false && !inScope .naturalMineral false
#guard !inScope .foodProduction true

-- Art. 3(3)(b): a farmhouse well, 2 m3 a day, 6 persons, not commercial: may be exempted;
-- a guesthouse with the same well may not.
#guard exemptableSupply 2000 6 false
#guard !exemptableSupply 2000 6 true
-- 12 m3 a day but only 40 persons: still exemptable (either condition suffices).
#guard exemptableSupply 12000 40 false
#guard !exemptableSupply 12000 60 false

-- Radon: 300 Bq/l against 100 Bq/l; against a national level of 500 Bq/l; 1 200 Bq/l.
#guard radonOutcome radonPV 300000 == .assessRisk
#guard validNationalRadonLevel 500000
#guard radonOutcome 500000 300000 == .complies
#guard radonOutcome 500000 1200000 == .remedialJustified

#guard tritiumTriggersAnalysis 150000 && !tritiumTriggersAnalysis 100000

-- Screening: 0.05 alpha and 0.3 beta presume ID below 0.1 mSv; 0.15 alpha requires analysis.
#guard screen grossAlphaScreen grossBetaScreen 50 300 == .presumeBelow
#guard screen grossAlphaScreen grossBetaScreen 150 300 == .analysisRequired
#guard screen grossAlphaScreen grossBetaScreen 50 1200 == .analysisRequired

-- Point 1(a): Ra-226 at 0.12 Bq/l is above 20 % of 0.5 Bq/l.
#guard above20Percent 120 (derived .ra226) && !above20Percent 100 (derived .ra226)

-- ID formula: U-238 1.0 Bq/l and Ra-226 0.2 Bq/l give 1/3 + 2/5 < 1.
#guard idFormulaHolds [(.u238, 1000), (.ra226, 200)]
-- Adding Po-210 at 0.03 Bq/l (0.3) brings the sum to about 1.03.
#guard !idFormulaHolds [(.u238, 1000), (.ra226, 200), (.po210, 30)]
-- Cs-137 alone at 11 Bq/l: exactly 1, the formula still holds.
#guard idFormulaHolds [(.cs137, 11000)]

-- Monitoring frequencies (litres a day): 50 m3 (MS decides), 500 m3, 5 000 m3, 50 000 m3,
-- 250 000 m3.
#guard minSamples 50000 == 0
#guard minSamples 500000 == 1
#guard minSamples 5000000 == 3
#guard minSamples 50000000 == 8
#guard minSamples 250000000 == 20
-- A town of 30 000 inhabitants at 200 l each: 6 000 m3 a day, 1 + 2 = 3 samples.
#guard minSamples (volumeOfPopulation 30000) == 3

#guard duties true true == [.investigate, .assessRisk, .remedialAction, .informPublic]
#guard duties false true == []

end DrinkingWater

/-! ## Directive 1999/3 -/

section Irradiation
open Irradiation

#guard Irradiation.entryIntoForce == ⟨1999, 3, 20⟩
-- Paprika irradiated at 7 kGy: authorised and protected by Art. 2; strawberries at 2 kGy are
-- not on the Community list.
#guard authorised .driedHerbsSpicesSeasonings 7000
#guard !mayRestrictOnIrradiationGround .driedHerbsSpicesSeasonings 7000 true
#guard !authorised .other 2000
-- Without compliance with the framework Directive (for example an unapproved facility),
-- Art. 2 does not protect the product.
#guard mayRestrictOnIrradiationGround .driedHerbsSpicesSeasonings 7000 false

end Irradiation

section DrinkingWaterGeneral
open DrinkingWater
-- Arts. 1, 2 and 4 of Directive 2013/51: tritium and radon left out of the ID.
#guard subjectMatter.length == 4
#guard radioactiveSubstance 1 && !radioactiveSubstance 0
#guard indicativeDose [(.naturalOrArtificialOther, 40), (.tritium, 30), (.radon, 500), (.naturalOrArtificialOther, 25)] == 65
#guard onExceedance true false == [.assessRisk] && onExceedance false true == []
#guard !art4Compliant true true false
end DrinkingWaterGeneral

end EuLaw.Nuclear.FoodWaterTests
