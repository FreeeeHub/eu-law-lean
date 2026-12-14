import EuLawLean.Food.GlutenStatements

/-! Cases for Arts. 1 to 5 and Annex A and B of Regulation 828/2014. -/

namespace EuLaw.Food.GlutenStatements.Tests

private def mgPerKg (n : Nat) : Concentration := ⟨n, 1, by decide⟩
private def thousandths (n : Nat) : Concentration := ⟨n, 1000, by decide⟩

private def free : Presentation := { primary := [.glutenFree], fairInformationPracticesMet := true }
private def veryLow : Presentation := { free with primary := [.veryLowGluten] }

/-- Gluten-reduced spelt starch for a bread mix. Spelt is wheat (Art. 2(b), recital 1). Measurements are for the mix as sold. -/
private def breadMix : Food :=
  { asSold := mgPerKg 20, ingredients := [⟨.triticum, true⟩], reducedGlutenInIngredients := true }

-- Arts. 1 and 5: consumer-facing information, including on the very first application day.
#guard entryIntoForce == ⟨2014, 8, 20⟩
#guard assessOn ⟨2016, 7, 19⟩ true breadMix free == none
#guard assessOn ⟨2016, 7, 20⟩ true breadMix free == some true
#guard assessOn ⟨2016, 7, 20⟩ false breadMix free == none

-- Annex A, lower limit: 20 is included in the English, French and German texts.
-- Strict inequality, as in the Croatian text, would reject this same mix.
#guard presentationAllowed breadMix free
#guard !(decide (breadMix.asSold.numerator < 20 * breadMix.asSold.denominator))
#guard !presentationAllowed { breadMix with asSold := thousandths 20001 } free
#guard presentationAllowed breadMix veryLow
#guard presentationAllowed { breadMix with asSold := mgPerKg 100 } veryLow
#guard !presentationAllowed { breadMix with asSold := thousandths 100001 } veryLow

/-- A rice-flour pasta. Wheat has been replaced by naturally gluten-free rice in the recipe. -/
private def ricePasta : Food :=
  { asSold := mgPerKg 8, ingredients := [⟨.other, false⟩],
    replacedGlutenIngredientsWithNaturallyGlutenFree := true }

-- Annex A and Art. 3(1): no listed grain is needed for "gluten-free". Even specially
-- processing an unlisted source or using an unprocessed wheat ingredient cannot qualify for
-- "very low gluten". A different primary description, e.g. "gluten-light", also fails.
#guard presentationAllowed ricePasta free
#guard !presentationAllowed ricePasta veryLow
#guard !presentationAllowed { ricePasta with ingredients := [⟨.other, true⟩] } veryLow
#guard !presentationAllowed { breadMix with ingredients := [⟨.triticum, false⟩] } veryLow
#guard presentationAllowed { breadMix with ingredients := [⟨.crossbredOfListedGrains, true⟩] } veryLow
#guard !presentationAllowed breadMix { free with primary := [.glutenFree, .other] }

private def oat (content : Concentration) (protectedFromContamination : Bool) : Ingredient :=
  ⟨.oats ⟨content, protectedFromContamination⟩, false⟩

-- Annex B: the oat maximum is independent of the level in the whole food and of the
-- presence of another qualifying ingredient. Both oat lots must meet both requirements.
private def porridge (secondLot : Ingredient) (asSold : Concentration) : Food :=
  { asSold, ingredients := [oat (mgPerKg 19) true, ⟨.triticum, true⟩, secondLot] }

#guard presentationAllowed (porridge (oat (mgPerKg 20) true) (mgPerKg 20)) free
#guard !presentationAllowed (porridge (oat (thousandths 20001) true) (mgPerKg 12)) free
#guard !presentationAllowed (porridge (oat (mgPerKg 5) false) (mgPerKg 12)) free
#guard presentationAllowed (porridge (oat (mgPerKg 20) true) (mgPerKg 100)) veryLow
#guard !presentationAllowed (porridge (oat (thousandths 20001) true) (mgPerKg 80)) veryLow
#guard !presentationAllowed (porridge (oat (mgPerKg 5) false) (mgPerKg 80)) veryLow
#guard !presentationAllowed (porridge (oat (mgPerKg 20) true) (thousandths 100001)) veryLow
-- Precautions in producing gluten-free oats need not reduce gluten in those oats.
#guard !presentationAllowed { breadMix with ingredients := [oat (mgPerKg 10) true] } veryLow
#guard presentationAllowed { breadMix with ingredients := [⟨.oats ⟨mgPerKg 10, true⟩, true⟩] } veryLow

-- Art. 3(2), (3): suitability can accompany either main statement. Both special
-- formulation routes qualify. An ordinary recipe and a free-standing supplement fail.
private def plainRice : Food := { ricePasta with replacedGlutenIngredientsWithNaturallyGlutenFree := false }
#guard presentationAllowed plainRice { free with accompanying := [.suitableForPeopleIntolerantToGluten] }
#guard presentationAllowed breadMix { veryLow with accompanying := [.suitableForCoeliacs] }
#guard presentationAllowed ricePasta { free with accompanying := [.specificallyFormulatedForCoeliacs] }
#guard presentationAllowed breadMix { veryLow with accompanying := [.specificallyFormulatedForPeopleIntolerantToGluten] }
#guard !presentationAllowed plainRice { free with accompanying := [.specificallyFormulatedForCoeliacs] }
#guard !presentationAllowed ricePasta { free with primary := [], accompanying := [.suitableForCoeliacs] }
-- Recital 10, Regulation 1169/2011 Art. 7(1)(c): a package presents a feature common
-- to every comparable plain rice as unique. The adverse fair-information finding governs.
#guard !presentationAllowed plainRice { free with fairInformationPracticesMet := false }

-- Art. 4: a formula cannot use the wording even at zero gluten. Other baby foods are
-- assessed under the general rules. Silence on gluten absence or reduction is permitted.
private def infantProduct (kind : SpecificGroups.Kind) : Food :=
  { breadMix with specialGroup := some kind, asSold := mgPerKg 0 }

#guard !presentationAllowed (infantProduct .infantFormula) free
#guard !presentationAllowed (infantProduct .followOnFormula) veryLow
#guard !presentationAllowed (infantProduct .followOnFormula)
  { free with primary := [], accompanying := [.suitableForCoeliacs] }
#guard presentationAllowed (infantProduct .followOnFormula) { free with primary := [] }
#guard presentationAllowed (infantProduct .processedCerealBasedFood) free

-- Art. 2(a): the prolamin fraction of spelt (a Triticum species, Art. 2(b)) is gluten.
private def speltGliadin : ProteinFraction :=
  { grain := .triticum "spelta", fromDerivative := false, somePersonsIntolerant := true,
    insolubleInWater := true, insolubleIn05MSodiumChloride := true }
#guard speltGliadin.isGluten
-- The same fraction from a derivative (wheat starch) is still gluten.
#guard ({ speltGliadin with fromDerivative := true }).isGluten
-- Maize zein is not gluten: maize is not a listed cereal.
#guard !({ speltGliadin with grain := .other }).isGluten
-- Water-soluble albumins of wheat are not gluten.
#guard !({ speltGliadin with insolubleInWater := false }).isGluten

end EuLaw.Food.GlutenStatements.Tests
