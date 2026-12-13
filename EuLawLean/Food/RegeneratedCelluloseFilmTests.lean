import EuLawLean.Food.RegeneratedCelluloseFilm

/-! # Regenerated cellulose food packaging: legal classification and limit cases -/

namespace EuLaw.Food.RegeneratedCelluloseFilm.Tests

open EuLaw.Time EuLaw.Institutions

private def today : Date := ⟨2026, 12, 13⟩
private def wrapper : Article := ⟨true, true, true, true, false⟩
private def industrialSale : Sale := ⟨false, false, true, true, false, false⟩
private def base : Dossier := {
  baseMass := ⟨100, 72, 27, 1⟩
  baseUses := [.listed true, .listed true]
  baseRows := []
  restrictedIngredientReadings := []
  glycolUsed := false
  foodHasFreeSurfaceWater := false
  diethyleneGlycolMgKg := 0
  ethyleneGlycolMgKg := 0
  coatingUses := [.listed true]
  coatingRows := []
  coatingSpecificRows := []
  coatingAmounts := ⟨10, 0, false, 1, 0, 0, 0, 0⟩
  phosphateUsed := false
  phosphateFoodMgKg := none
  phosphateCoatingMgDm2 := none
  plasticsRegimeAssessed := .regulation2011
  plasticCoatingListAndRestrictionsMet := true
  applicableMigrationExpressionAndVerificationMet := true
  historicalOverallMigrationMet := true
  infantOrYoungChildFood := false
  overall := .simulantMgDm2 10 }

-- A standalone wrapper or a cellulose layer of a finished article can qualify. A
-- synthetic sausage casing and film manufactured from a non-qualifying source do not.
#guard entryIntoForce == OfficialJournal.entryIntoForce ⟨2007, 6, 30⟩ (some .twentiethDay)
#guard wrapper.inScope
#guard !({wrapper with thinSheetFromAnnexISource := false}).inScope
#guard !({wrapper with itselfFinishedOrPartOfFinishedProduct := false}).inScope
#guard !({wrapper with syntheticCasing := true}).inScope
#guard ({wrapper with intendedFoodContact := false}).inScope
#guard !({wrapper with intendedFoodContact := false, foodContactByVirtueOfPurpose := false}).inScope
#guard articleMeets ⟨2007, 7, 19⟩ wrapper .uncoated base industrialSale false == none
#guard articleMeets ⟨2026, 2, 30⟩ wrapper .uncoated base industrialSale false == none
#guard articleMeets today {wrapper with syntheticCasing := true} .uncoated base industrialSale false == none
#guard articleMeets today wrapper .other base industrialSale false == some false
#guard articleMeets today wrapper .uncoated base industrialSale false == some true
#guard articleMeets today wrapper .celluloseCoated base industrialSale false == some true
#guard articleMeets today wrapper .plasticCoated base industrialSale false == some true

-- The percentages apply to anhydrous uncoated mass; adding a heavy outer layer cannot
-- cure a deficient base. One part per hundred thousand beyond a limit still matters.
#guard (BaseMass.mk 100 72 27 1).meetsLimits
#guard !(BaseMass.mk 100 (719999/10000) 27 1).meetsLimits
#guard !(BaseMass.mk 100 72 (270001/10000) 0).meetsLimits
#guard !(BaseMass.mk 100 72 26 (10001/10000)).meetsLimits
#guard !(BaseMass.mk 0 0 0 0).meetsLimits
#guard !(BaseMass.mk 100 80 27 (-7)).meetsLimits
#guard !(BaseMass.mk 100 95 6 0).meetsLimits

-- An unlisted pigment or adhesive requires a validated finding of no detectable trace.
-- Even a validated finding cannot rescue an ordinary unlisted softener or a noncompliant
-- listed substance. The plastic-coated route has its own rules for the base and coating.
#guard articleMeets today wrapper .uncoated {base with baseUses := [.listed true, .unlistedColour true]}
  industrialSale false == some true
#guard !compositionMet today .uncoated {base with baseUses := [.listed true, .unlistedColour false]}
#guard !compositionMet today .uncoated {base with baseUses := [.listed true, .otherUnlisted]}
#guard !compositionMet today .uncoated {base with baseUses := [.listed false]}
#guard compositionMet today .celluloseCoated {base with coatingUses := [.listed true, .unlistedAdhesive true]}
#guard !compositionMet today .celluloseCoated {base with coatingUses := [.listed true, .unlistedAdhesive false]}
#guard !compositionMet today .plasticCoated {base with baseUses := [.listed true, .unlistedAdhesive true]}
#guard !compositionMet today .plasticCoated {base with plasticCoatingListAndRestrictionsMet := false}
#guard !compositionMet today .plasticCoated {base with applicableMigrationExpressionAndVerificationMet := false}

-- The two glycols share 30 mg/kg in the food; both the intended coating and the
-- absence of physically free surface water are required even at exactly the limit.
private def glycols : Dossier := {base with glycolUsed := true, diethyleneGlycolMgKg := 18, ethyleneGlycolMgKg := 12}
#guard compositionMet today .celluloseCoated glycols
#guard !compositionMet today .uncoated glycols
#guard !compositionMet today .celluloseCoated {glycols with foodHasFreeSurfaceWater := true}
#guard !compositionMet today .celluloseCoated {glycols with ethyleneGlycolMgKg := 12001/1000}
#guard !glycolUseMet true true false (-1) 30
#guard (IngredientReading.softenerPEG 250).meetsLimits
#guard (IngredientReading.softenerPEG 1200).meetsLimits && (IngredientReading.firstClassPEG 1200).meetsLimits
#guard !(IngredientReading.softenerPEG 1201).meetsLimits
#guard (IngredientReading.firstClassPEG 4000).meetsLimits
#guard !(IngredientReading.firstClassPEG 1199).meetsLimits
#guard (IngredientReading.softenerPPG 400 1).meetsLimits
#guard !(IngredientReading.softenerPPG 400 (101/100)).meetsLimits
#guard (IngredientReading.melamineResin (1/2) (3/10)).meetsLimits
#guard !compositionMet today .uncoated {base with restrictedIngredientReadings := [.melamineResin (1/2) (31/100)]}
#guard !(IngredientReading.ureaResin (51/100)).meetsLimits

-- Unlike the first class, the second has both a per-indent ceiling and a whole-class
-- ceiling. Two deliveries of an additive use one legal indent. For C.4.1 include the
-- food-facing layer when that same indent is present in the base.
#guard areaLimitsMet [(.firstClass 1, 2), (.firstClass 2, 2)]
#guard !areaLimitsMet [(.firstClass 1, 1), (.firstClass 1, 101/100)]
#guard areaLimitsMet [(.distearate, 1/20), (.aminostearamide, 1/10)]
#guard !areaLimitsMet [(.distearate, 3/100), (.distearate, 3/100)]
#guard !areaLimitsMet [(.aminostearamide, 11/100)]
#guard areaLimitsMet ((List.range 5).map (fun i => (Row.secondClass i, (1/5 : Rat))))
#guard !areaLimitsMet ((List.range 6).map (fun i => (Row.secondClass i, (1/5 : Rat))))
#guard areaLimitsMet [(.polyethyleneamines, 3/4), (.thirdClass 3, 1/4)]
#guard !areaLimitsMet [(.polyethyleneamines, 4/5)]
#guard !areaLimitsMet [(.thirdClass 1, 3/4), (.thirdClass 2, 1/2)]
#guard areaLimitsMet [(.fourthClass 1, 1/100)]
#guard !areaLimitsMet [(.fourthClass 1, 1/100), (.fourthClass 2, 1/1000)]
#guard !areaLimitsMet [(.secondClass 0, -1)]
private def coated : Dossier := {
  base with
  baseRows := [(.firstClass 5, 1)]
  coatingRows := [(.firstClass 5, 1)]
  coatingAmounts := {base.coatingAmounts with combinedOtherAdditives := 2} }
#guard compositionMet today .celluloseCoated coated
#guard !compositionMet today .celluloseCoated {coated with coatingRows := [(.firstClass 5, 101/100)]}
#guard !compositionMet today .celluloseCoated {coated with coatingAmounts := {coated.coatingAmounts with combinedOtherAdditives := 1}}

-- Coating-specific limits are expressed per food-contact area. The phosphate plasticiser
-- alternatively permits a measurement per kg of food. A valid measurement on either basis
-- suffices; summing the numbers from different units would change the legal outcome.
private def ceiling : CoatingAmounts := ⟨50, 25/2, true, 6, 4, 6, 3/5, 3/50⟩
#guard ceiling.meetsLimits
#guard !({ceiling with polymers := 501/10}).meetsLimits
#guard !({ceiling with resins := 13}).meetsLimits
#guard !({ceiling with permittedResinCoatingType := false}).meetsLimits
#guard !({ceiling with plasticisers := 61/10}).meetsLimits
#guard !({ceiling with dicyclohexylPhthalate := 401/100}).meetsLimits
#guard !({ceiling with combinedOtherAdditives := 61/10}).meetsLimits
#guard !({ceiling with solvents := 61/100}).meetsLimits
#guard !({ceiling with toluene := 61/1000}).meetsLimits
#guard coatingIndentLimitsMet [(.bha, 3/50), (.bht, 3/50)]
#guard !coatingIndentLimitsMet [(.bha, 1/20), (.bha, 1/50)]
#guard !coatingIndentLimitsMet [(.octadecyldiethyleneoxidePhosphates, 21/100)]
#guard coatingIndentLimitsMet [(.dimethylpolysiloxane, 1), (.otherListedIndent 11, 2)]
#guard phosphateLimitMet (some (12/5)) none
#guard phosphateLimitMet none (some (2/5))
#guard phosphateLimitMet (some (5/2)) (some (2/5))
#guard !phosphateLimitMet (some (5/2)) (some (41/100))
#guard !phosphateLimitMet none none
#guard !compositionMet today .celluloseCoated {base with phosphateUsed := true}

-- On 1 May 2011 the plastics references switched to Regulation 10/2011. Ordinary food
-- and baby food require different measures of overall migration into simulant.
#guard plasticsRegimeOn ⟨2011, 4, 30⟩ == .directive2002
#guard plasticsRegimeOn ⟨2011, 5, 1⟩ == .regulation2011
#guard compositionMet ⟨2011, 4, 30⟩ .plasticCoated {base with plasticsRegimeAssessed := .directive2002}
#guard !compositionMet ⟨2011, 5, 1⟩ .plasticCoated {base with plasticsRegimeAssessed := .directive2002}
private def oldStock : Dossier := {base with
  plasticsRegimeAssessed := .directive2002, lawfullyPlacedUnderEarlierRules := some ⟨2011, 4, 30⟩}
#guard compositionMet ⟨2011, 5, 1⟩ .plasticCoated oldStock
#guard compositionMet ⟨2012, 12, 31⟩ .plasticCoated oldStock
#guard !compositionMet ⟨2013, 1, 1⟩ .plasticCoated oldStock
#guard !compositionMet ⟨2012, 12, 31⟩ .plasticCoated {oldStock with lawfullyPlacedUnderEarlierRules := some ⟨2011, 5, 1⟩}
#guard !overallMigrationMet false (.simulantMgDm2 (1001/100))
#guard !overallMigrationMet false (.simulantMgKg 10)
#guard overallMigrationMet true (.simulantMgKg 60)
#guard !overallMigrationMet true (.simulantMgKg (6001/100))
#guard !compositionMet today .plasticCoated {base with infantOrYoungChildFood := true}
#guard compositionMet today .plasticCoated {base with infantOrYoungChildFood := true, overall := .simulantMgKg 60}

-- Retail packaging and an unmistakable food-contact article at wholesale are exempt
-- from the sector declaration; both still need any special-use condition on their label.
#guard articleMeets today wrapper .uncoated base industrialSale true == some false
#guard !({industrialSale with writtenDeclarationAccompanies := false}).marketingMet true
#guard !({industrialSale with supportingDocumentationAvailable := false}).marketingMet true
#guard ({industrialSale with retail := true, writtenDeclarationAccompanies := false}).marketingMet true
#guard ({industrialSale with foodContactClearByNature := true, writtenDeclarationAccompanies := false}).marketingMet true
#guard !({industrialSale with retail := true, specialConditionsIndicated := true}).marketingMet true
#guard !({industrialSale with foodContactClearByNature := true, specialConditionsIndicated := true}).marketingMet true
#guard ({industrialSale with specialConditionsIndicated := true, labelledAccordingly := true}).marketingMet true
#guard correspondingProvision .art2a == some "Art. 4"
#guard correspondingProvision .art5 == none
#guard correspondingProvision .annexII == some "Annex II"
#guard SavedObligation.banNeither1993Nor1983ExceptJulyFilm.day == ⟨1994, 1, 1⟩
#guard SavedObligation.banJulyFilmUnder1992.day == ⟨1994, 7, 1⟩
#guard SavedObligation.ban1983Only.day == ⟨1995, 1, 1⟩
#guard SavedObligation.allowCompliant2004.day == ⟨2005, 7, 29⟩
#guard SavedObligation.barManufactureImport2004.day == ⟨2006, 1, 29⟩
#guard !predecessorReplaced ⟨2007, 7, 19⟩ && predecessorReplaced ⟨2007, 7, 20⟩
#guard addressedToMemberState true

end EuLaw.Food.RegeneratedCelluloseFilm.Tests
