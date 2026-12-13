import EuLawLean.Food.ActiveFoodContact

/-! # Active and intelligent food-contact articles: EU rules and transitional cases -/

namespace EuLaw.Food.ActiveFoodContact.Tests

open EuLaw.Time
open EuLaw.Food.FoodContactMaterials (Design Item)

private def today : Date := ⟨2026, 12, 13⟩
private def futureList : Option Date := some ⟨2030, 7, 1⟩
private def after : Date := ⟨2030, 7, 1⟩
private def activeDesign : Design := { extendsShelfLife := true, releasesOrAbsorbs := true }
private def monitor : Design := { monitorsCondition := true }
private def contact : Item := { intendedForFood := true, inContact := true }

#guard entryIntoForce == ⟨2009, 6, 19⟩
#guard !inScope ⟨2009, 6, 18⟩ true contact monitor .sale false
#guard inScope entryIntoForce true contact monitor .distribution true
#guard !inScope today false contact activeDesign .sale false
#guard !inScope today true contact {} .sale false
#guard !inScope today true { contact with exclusion := some .edibleCoating } monitor .sale false
#guard !inScope today true contact activeDesign .ownUseWithoutTransfer false
#guard isComponent .inSituReaction true && !isComponent .passiveCarrier true
#guard guidelinesDue [] == ⟨2009, 11, 30⟩ && initialDeadline == ⟨2011, 2, 14⟩

private def file : Application :=
  ⟨initialDeadline, ⟨true, true, true⟩, true, false, false⟩
#guard file.inRegister
#guard !({ file with submitted := ⟨2011, 2, 15⟩ } : Application).inRegister
#guard !({ file with failedSupplementaryDeadline := true } : Application).inRegister
#guard !initialAdoptionPermitted [file] true true
#guard initialAdoptionPermitted [{ file with opinionDelivered := true }] true true
#guard !initialAdoptionPermitted [{ file with opinionDelivered := true }] false true
#guard !subsequentAddition true true false
#guard eligibleForList monitor {} true ⟨true, true, true⟩
#guard !eligibleForList monitor { misleadingInformation := true } true ⟨true, true, true⟩
#guard !eligibleForList monitor {} true ⟨true, true, false⟩
#guard !(ListEntry.mk true true true true false false false false false).complete
#guard (ListEntry.mk true true true false false false false false false).complete

private def food : FoodLaw := ⟨true, true, true, true, true⟩
private def ordinary : Separation := ⟨false, true, 0, false⟩
private def isolated : Separation := ⟨false, false, 1, true⟩
private def unclassified : ExcludedClasses := ⟨false, false, false⟩
private def indicator : Substance :=
  { id := "indicator A", use := .other, listedForThisUse := false, barrierUse := true
    separation := isolated, classes := unclassified, foodLaw := food
    nationalCompositionMet := true, transitionalReleaseAuthorised := false }

private def results : Measurements :=
  { complete := true, statisticallyCertain := true, prescribedMethod := true
    readings := [⟨"indicator A", "related group", 6, 1⟩,
                 ⟨"reaction product B", "related group", 2, 1⟩,
                 ⟨"other indicator", "unrelated group", 7, 0⟩] }
#guard results.groupAmount "related group" == 10 && results.withinLimit "indicator A"
private def over : Measurements :=
  { results with readings := [⟨"indicator A", "related group", 6, 1⟩,
    ⟨"reaction product B", "related group", 2, 1.001⟩] }
#guard !over.withinLimit "indicator A"
#guard !({ results with statisticallyCertain := false } : Measurements).withinLimit "indicator A"
#guard !({ results with complete := false } : Measurements).withinLimit "indicator A"
#guard !results.withinLimit "unmeasured"
#guard !({ results with readings := [⟨"indicator A", "one", 4, 0⟩,
  ⟨"indicator A", "two", 4, 0⟩] } : Measurements).withinLimit "indicator A"
#guard !listApplies currentList today && !listApplies futureList ⟨2030, 6, 30⟩ && listApplies futureList after
#guard indicator.composition today currentList results
#guard !indicator.composition today currentList over
#guard !({ indicator with barrierUse := false } : Substance).composition today currentList over
#guard indicator.composition after futureList results
#guard !({ indicator with separation := { isolated with touchesFoodEnvironment := true } } :
  Substance).composition after futureList results
#guard !({ indicator with separation := { isolated with touchesFood := true } } :
  Substance).composition after futureList results
#guard !({ indicator with separation := { isolated with ensuresCompliance := false } } :
  Substance).composition after futureList results
#guard !({ indicator with classes := ⟨true, false, false⟩ } : Substance).composition after futureList results
#guard !({ indicator with classes := ⟨false, true, true⟩ } : Substance).composition after futureList results
#guard ({ indicator with classes := ⟨false, true, false⟩ } : Substance).composition after futureList results

private def absorber : Substance :=
  { indicator with id := "absorber", separation := ordinary, barrierUse := false }
#guard absorber.composition today currentList results
#guard !absorber.composition after futureList results
#guard ({ absorber with listedForThisUse := true } : Substance).composition after futureList results
#guard !({ absorber with listedForThisUse := true, nationalCompositionMet := false } :
  Substance).composition today currentList results

private def release : Substance :=
  { absorber with id := "released ingredient", use := .released true true true
                  transitionalReleaseAuthorised := true }
private def bound : Substance :=
  { absorber with use := .incorporated true true true }
#guard release.composition today currentList results
#guard !({ release with transitionalReleaseAuthorised := false } : Substance).composition today currentList results
#guard bound.composition after futureList results
#guard !({ bound with use := .incorporated true true false } : Substance).composition after futureList results
#guard !({ release with use := .released true true false } : Substance).composition after futureList results
#guard !({ release with foodLaw := { food with frameworkAndApplicableImplementingMeasures := false } } :
  Substance).composition after futureList results
#guard specificRestriction release.use food true 12 10 && !specificRestriction bound.use food true 12 10
#guard !specificRestriction release.use food false 12 10
#guard specificRestriction release.use
  { food with unionFoodProvisionsExist := false, unionFoodProvisionsMet := false } true 12 10
#guard !specificRestriction release.use { food with unionFoodProvisionsMet := false } true 12 10
#guard overallMigration true 13 3 == some 10 && overallMigration true 2 3 == none
private def overall : OverallLimit := ⟨13, 10, [("released ingredient", 3), ("absorber", 2)]⟩
#guard overall.complies [release, absorber]
#guard !({ overall with measuredTotal := 13.01 } : OverallLimit).complies [release, absorber]
#guard !({ overall with componentAmounts := [("absorber", 3)] } : OverallLimit).complies [release, absorber]
#guard !({ overall with componentAmounts := [("absorber", 2), ("released ingredient", 5),
  ("released ingredient", 3)] } : OverallLimit).complies [release, absorber]
#guard !ingredientTreatment [release, bound] false && ingredientTreatment [bound] false

/- An inedible sachet that looks edible must be identifiable even if sold inside packaged
   food. Three millimetres is inclusive. A technically impossible symbol excuses only itself. -/
private def warning : PartLabel := ⟨true, true, true, true, true, true, 3, true⟩
#guard warning.conforms && !({ warning with fontMM := 2.99 } : PartLabel).conforms
#guard !({ warning with annexISymbol := false } : PartLabel).conforms
#guard ({ warning with symbolTechnicallyPossible := false, annexISymbol := false } : PartLabel).conforms
#guard !({ warning with symbolTechnicallyPossible := false, doNotEatWords := false } : PartLabel).conforms
#guard ({ warning with perceivedAsEdible := false, doNotEatWords := false } : PartLabel).conforms
#guard ({ warning with nonEdible := false, doNotEatWords := false } : PartLabel).conforms

private def doc : Declaration :=
  ⟨"tray P", true, true, true, true, ⟨2009, 6, 19⟩, true, true, true, true, true, true⟩
#guard declarationMet today .substanceForComponent "tray P" false true (some doc) false true
#guard !declarationMet today .component "different component" false true (some doc) false true
#guard !declarationMet today .component "tray P" false true (some { doc with confirmsArticle10 := false }) false true
#guard declarationMet today .material "tray P" true true none false true
#guard !declarationMet today .material "tray P" false false (some doc) (renewalRequired true true false) true
#guard !renewalRequired true false false && renewalRequired false false true
#guard supportingDocuments today .substanceForComponent true false false false false
#guard !supportingDocuments today .component true false true true true
#guard supportingDocuments today .material false false false false false

private def tray : Article :=
  { reference := "tray P", item := contact, design := monitor, migration := {}, suitableAndEffective := true
    passiveMaterialRequirementsMet := true, frameworkNatureMarked := true
    frameworkNonEdiblePartsIdentified := true, frameworkPermittedUsesAndReleasedSubstances := false
    substances := [indicator], partWarnings := [warning] }
private def market (a : Article) (day : Date) (listDate : Option Date) (m : Measurements)
    (retail : Bool) (d : Option Declaration) (ingredientRules := true) :=
  assess a day true .sale false listDate m retail ingredientRules true true d false

#guard market tray today currentList results false (some doc) == .mayPlace
#guard market tray today currentList over true none == .compositionFailure
#guard market tray today currentList results false none == .declarationFailure
#guard market tray today currentList results true none == .mayPlace
#guard market { tray with migration := { misleadingInformation := true } } today currentList
  results true none == .frameworkOrFitnessFailure
#guard market { tray with partWarnings := [{ warning with fontMM := 2.99 }] } today currentList
  results true none == .labellingFailure
private def legacy : Article :=
  { tray with partWarnings := [{ warning with doNotEatWords := false }]
              oldStock := some ⟨⟨2009, 12, 18⟩, true, true⟩ }
#guard market legacy labelAndDeclarationStart currentList results true none == .mayPlace
#guard market legacy labelAndDeclarationStart currentList results false none == .declarationFailure
#guard market { legacy with oldStock := some ⟨labelAndDeclarationStart, true, true⟩ }
  labelAndDeclarationStart currentList results true none == .labellingFailure
#guard market { legacy with oldStock := some ⟨⟨2009, 12, 18⟩, true, false⟩ }
  labelAndDeclarationStart currentList results true none == .labellingFailure
private def activeTray : Article :=
  { tray with design := activeDesign, substances := [release, absorber], overallLimit := some overall }
#guard market activeTray today currentList results true none == .mayPlace
#guard market activeTray entryIntoForce currentList results true none false == .labellingFailure
#guard market { activeTray with item := { intendedForFood := true } } today currentList
  results true none == .labellingFailure
#guard market { activeTray with overallLimit := some { overall with measuredTotal := 14 } }
  today currentList results true none == .compositionFailure
#guard market { activeTray with substances := [{ release with specificLimitCheck := some (12, 10) }, absorber] }
  today currentList results true none == .mayPlace

end EuLaw.Food.ActiveFoodContact.Tests
