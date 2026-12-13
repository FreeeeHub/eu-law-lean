import EuLawLean.Food.CeramicArticles

/-! Cases for Directive 84/500/EEC as amended by Directive 2005/31/EC. -/

namespace EuLaw.Food.CeramicArticles.Tests

private def bowl : Product := ⟨{ intendedForFood := true }, true, true, true, false⟩
private def inUse : Product := { bowl with item := { bowl.item with inContact := true } }
private def ornamental : Product :=
  { bowl with item := { inContact := true, reasonablyExpected := true } }
private def instrument : Instrument := ⟨⟨100000, 10000⟩, ⟨200000, 20000⟩, ⟨8000, 12000⟩, true⟩
private def standard : Conditions := ⟨22000, 1440, instrument, true⟩

-- The decorative figurine was touched by food accidentally. Neither that nor a ceramic
-- appearance brings it within the specific measure. Glazing is not required.
#guard bowl.inScope && inUse.inScope && !ornamental.inScope
#guard !({ bowl with shapedThenPermanentlyFired := false } : Product).inScope
#guard !({ bowl with finished := false } : Product).inScope

-- The same deep three-litre form has different limits when sold as tableware or cookware.
#guard category .nonfillable .tableware == some .flat
#guard category (.fillable 25000 250000) .tableware == some .flat
#guard category (.fillable 25001 250000) .tableware == some .otherFillable
#guard category (.fillable 25001 3000000) .packagingOrStorage == some .otherFillable
#guard category (.fillable 25001 3000001) .packagingOrStorage == some .cookingOrLargeStorage
#guard category (.fillable 25001 3500000) .tableware == some .otherFillable
#guard category (.fillable 25001 100000) .cookware == some .cookingOrLargeStorage
#guard category .nonfillable .cookware == none
#guard category (.fillable 30000 0) .tableware == none

private def design : Design := ⟨"round", "B-250", "blue", "glaze 6"⟩
-- 250 mL fill: 1 000 000 ng Pb and 75 000 ng Cd give exactly 4.0 and 0.3 mg/litre.
private def sample (id pb cd : Nat) : Specimen :=
  ⟨id, design, ⟨pb, cd⟩, .noFittedCeramicLid, .volumeMicrolitres 250000, standard⟩
private def ordinary := sample 1 1000000 75000
private def initial := sample 1 1500000 112500
private def deep := Geometry.fillable 60000 250000

#guard assessMigration bowl deep .tableware ordinary == some true
#guard assessMigration ornamental deep .tableware ordinary == none
#guard assessMigration bowl deep .cookware ordinary == some false
#guard assessMigration bowl deep .cookware (sample 1 375000 25000) == some true
#guard assessMigration bowl deep .cookware (sample 1 375000 25001) == some false
#guard assessMigration bowl deep .tableware (sample 1 1000001 75000) == some false
#guard assessMigration bowl deep .tableware (sample 1 1000000 75001) == some false

-- A plate with a 20000 mm² meniscus releases 1.6 mg of lead and 0.14 mg of cadmium.
private def plate : Specimen :=
  { ordinary with vesselReference := .areaMm2 20000, bodyNg := ⟨1600000, 140000⟩ }
#guard assessMigration bowl .nonfillable .tableware plate == some true
#guard assessMigration bowl .nonfillable .tableware
  { plate with bodyNg := ⟨1600001, 140000⟩ } == some false
#guard assessMigration bowl deep .tableware plate == some false
#guard assessMigration bowl deep .tableware
  { ordinary with vesselReference := .volumeMicrolitres 0 } == some false

-- A quarter-litre lidded bowl: only the vessel's volume is used. Each part alone is
-- below the lead limit; adding just 1 ng on the lid moves the product over.
private def lidded : Specimen :=
  { ordinary with bodyNg := ⟨975000, 70000⟩, lid := .fitted ⟨25000, 5000⟩ true }
#guard assessMigration bowl deep .tableware lidded == some true
#guard assessMigration bowl deep .tableware
  { lidded with lid := .fitted ⟨25001, 5000⟩ true } == some false
#guard assessMigration bowl deep .tableware
  { lidded with lid := .fitted ⟨25000, 5000⟩ false } == some false
#guard assessMigration bowl deep .tableware
  { lidded with lid := .fittedButUntested } == some false

-- The first piece exceeds both limits by exactly 50%. The three *other* pieces average
-- exactly the ordinary limits, including a piece on the individual upper bound.
private def a := sample 2 1500000 0
private def b := sample 3 1000000 112500
private def c := sample 4 500000 112500
private def retest := [a, b, c]
#guard assessMigration bowl deep .tableware initial retest == some true
#guard assessMigration bowl deep .tableware (sample 1 1500001 112500) retest == some false
#guard assessMigration bowl deep .tableware (sample 1 1500000 112501) retest == some false
#guard assessMigration bowl deep .tableware initial [a, b] == some false
#guard assessMigration bowl deep .tableware initial [a, b, c, sample 5 0 0] == some true
-- A one-nanogram increase breaks the mean even if three other results are individually fine.
#guard assessMigration bowl deep .tableware initial [a, b, sample 4 500001 112500] == some false
-- One excessive comparison sample defeats the retest even though the average is low.
#guard assessMigration bowl deep .tableware initial
  [sample 2 1500001 0, sample 3 1 0, sample 4 1 0] == some false
#guard assessMigration bowl deep .tableware initial
  [sample 2 0 112501, sample 3 0 1, sample 4 0 1] == some false
#guard assessMigration bowl deep .tableware initial [a, b, { c with id := 1 }] == some false
#guard assessMigration bowl deep .tableware initial [a, b, { c with id := 3 }] == some false
#guard assessMigration bowl deep .tableware initial
  [a, b, { c with design := { design with glaze := "glaze 7" } }] == some false
#guard assessMigration bowl deep .tableware initial
  [a, b, { c with lid := .fitted ⟨0, 0⟩ true }] == some false
#guard assessMigration bowl deep .tableware initial
  [a, b, { c with conditions := { standard with durationMinutes := 1471 } }] == some false
-- With different actual measured reference volumes, the arithmetic mean of normalized Pb
-- levels is 4000; pooling total mass/total volume would wrongly give more than 4000.
#guard assessMigration bowl deep .tableware initial
  [{ a with vesselReference := .volumeMicrolitres 240000, bodyNg := ⟨1440000, 0⟩ },
   { b with vesselReference := .volumeMicrolitres 230000, bodyNg := ⟨920000, 0⟩ },
   { c with vesselReference := .volumeMicrolitres 220000, bodyNg := ⟨440000, 0⟩ }] == some true

#guard (Conditions.mk 20000 1410 instrument true).valid && (Conditions.mk 24000 1470 instrument true).valid
#guard !(Conditions.mk 19999 1440 instrument true).valid && !(Conditions.mk 24001 1440 instrument true).valid
#guard !(Conditions.mk 22000 1409 instrument true).valid && !(Conditions.mk 22000 1471 instrument true).valid
#guard !(Conditions.mk 22000 1440 instrument false).valid

-- A failed instrumental criterion invalidates the determination even at zero release.
#guard instrument.valid
#guard !({ instrument with detectionNgPerL := ⟨100001, 10000⟩ } : Instrument).valid
#guard !({ instrument with quantificationNgPerL := ⟨200000, 20001⟩ } : Instrument).valid
#guard !({ instrument with recoveryBp := ⟨7999, 10000⟩ } : Instrument).valid
#guard !({ instrument with recoveryBp := ⟨8000, 12001⟩ } : Instrument).valid
#guard assessMigration bowl deep .tableware { (sample 1 0 0) with
  conditions := { standard with instrument := { instrument with
    freeFromMatrixAndSpectralInterference := false } } } == some false

private def declaration : Declaration :=
  ⟨.manufacturer, true, false, true, ⟨2026, 12, 12⟩, true, true, true, false⟩
#guard declarationDutyMet bowl true false false false (some declaration)
#guard !declarationDutyMet bowl true false false false none
#guard declarationDutyMet inUse true false false false none
#guard declarationDutyMet { bowl with previousFoodContact := true } true false false false none
#guard declarationDutyMet ornamental true false false false none
#guard declarationDutyMet bowl false false false false none
#guard !declarationDutyMet bowl true true false false (some declaration)
#guard declarationDutyMet bowl true true false false
  (some { declaration with issuer := .unionSeller, importerIdentifiedAndAddressed := true })
#guard !declarationDutyMet bowl true false false false (some { declaration with issuer := .other })
#guard !declarationDutyMet bowl true false false false
  (some { declaration with confirmsFramework := false })
#guard !declarationDutyMet bowl true false false false
  (some { declaration with date := ⟨2026, 2, 29⟩ })
#guard declarationDutyMet bowl true false true false (some declaration)
#guard !declarationDutyMet bowl true false true true (some declaration)
#guard declarationDutyMet bowl true false true true
  (some { declaration with renewedAfterChange := true })

private def report : Documentation := ⟨true, true, true, true, true, true⟩
#guard authorityRequestMet inUse true (some report)
#guard !authorityRequestMet inUse true none
#guard authorityRequestMet inUse false none
#guard !authorityRequestMet bowl true (some { report with laboratoryAddress := false })
#guard !authorityRequestMet bowl true
  (some { report with madeAvailableByManufacturerOrEUImporter := false })

#guard !technicalClauseApplies .simulant true && !technicalClauseApplies .testConditions true
#guard technicalClauseApplies .filling true && !technicalClauseApplies .declaration false
#guard technicalUpdateProcedure .analyticalMethods true == some .scrutinyShortened
#guard technicalUpdateProcedure .simulant true == none
private def review : InstitutionalReview := ⟨true, true, true, false, false⟩
#guard review.onTime ⟨1987, 10, 16⟩ []
#guard !({ review with proposalAppropriate := true } : InstitutionalReview).onTime ⟨1987, 10, 16⟩ []
#guard !review.onTime ⟨1987, 10, 20⟩ []
#guard (NationalImplementation.mk false false false).amendmentDutyMet
#guard !(NationalImplementation.mk true true false).amendmentDutyMet
#guard originalMarketDirection ⟨1987, 10, 16⟩ .trade true == .noSpecificDirection
#guard originalMarketDirection ⟨1987, 10, 17⟩ .trade true == .mustAllow
#guard originalMarketDirection ⟨1989, 10, 16⟩ .placingOnMarket false == .noSpecificDirection
#guard originalMarketDirection ⟨1989, 10, 17⟩ .placingOnMarket false == .mustProhibit
#guard originalMarketDirection ⟨1989, 10, 16⟩ .manufacture false == .mayProhibit
#guard amendedMarketDirection ⟨2006, 5, 19⟩ .useOfArticle true == .noSpecificDirection
#guard amendedMarketDirection ⟨2006, 5, 20⟩ .useOfArticle true == .mustAllow
#guard amendedMarketDirection ⟨2007, 5, 19⟩ .manufacture false == .noSpecificDirection
#guard amendedMarketDirection ⟨2007, 5, 20⟩ .manufacture false == .mustProhibit
#guard amendedMarketDirection ⟨2007, 5, 20⟩ .importIntoUnion false == .mustProhibit

end EuLaw.Food.CeramicArticles.Tests
