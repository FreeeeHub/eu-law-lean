import EuLawLean.Environment.IndustrialEmissionsPortal
import EuLawLean.Institutions.Population2026

namespace EuLaw.Environment.IndustrialEmissionsPortal

-- Arts. 20 to 22: entry into force, application, repeal and the saved reporting year.
#guard entryIntoForce == ⟨2024, 5, 22⟩
#guard applicationStart == ⟨2028, 1, 1⟩
#guard predecessorRepealDate == ⟨2028, 1, 1⟩
#guard savedReportingYear == 2026

-- Annex I: exercise all nine rows and distinguish exact boundaries,
-- IED exclusions and genuinely missing factual determinations.
#guard (AnnexIActivity.iedAnnexI (some true)).qualifies == some true
#guard (AnnexIActivity.iedAnnexI none).qualifies == none
#guard (AnnexIActivity.iedAnnexIa (some false)).qualifies == some false
#guard (AnnexIActivity.iedAnnexIa (some true)).qualifies == some true
#guard (AnnexIActivity.mediumCombustion (some false) (some 19)).qualifies == some false
#guard (AnnexIActivity.mediumCombustion (some false) (some 20)).qualifies == some true
#guard (AnnexIActivity.mediumCombustion (some false) (some (99 / 2))).qualifies == some true
#guard (AnnexIActivity.mediumCombustion (some false) (some 50)).qualifies == some false
#guard (AnnexIActivity.mediumCombustion (some true) none).qualifies == some false
#guard (AnnexIActivity.mediumCombustion none (some 20)).qualifies == none
#guard (AnnexIActivity.mediumCombustion none (some 50)).qualifies == some false
#guard (AnnexIActivity.undergroundExtraction (some false)).qualifies == some true
#guard (AnnexIActivity.undergroundExtraction (some true)).qualifies == some false
#guard (AnnexIActivity.undergroundExtraction none).qualifies == none
#guard (AnnexIActivity.opencastMiningOrQuarrying (some false) (some (249 / 10))).qualifies ==
  some false
#guard (AnnexIActivity.opencastMiningOrQuarrying (some false) (some 25)).qualifies == some true
#guard (AnnexIActivity.opencastMiningOrQuarrying (some false) (some 26)).qualifies == some true
#guard (AnnexIActivity.opencastMiningOrQuarrying (some true) (some 26)).qualifies == some false
#guard (AnnexIActivity.opencastMiningOrQuarrying (some false) none).qualifies == none
#guard (AnnexIActivity.urbanWasteWaterTreatment (some 99_999)).qualifies == some false
#guard (AnnexIActivity.urbanWasteWaterTreatment (some 100_000)).qualifies == some true
#guard (AnnexIActivity.feedBasedAquaculture (some 500)).qualifies == some false
#guard (AnnexIActivity.feedBasedAquaculture (some (1001 / 2))).qualifies == some true
#guard (AnnexIActivity.shipbuildingDismantlingOrCoating (some true)).qualifies == some true
#guard (AnnexIActivity.shipbuildingDismantlingOrCoating (some false)).qualifies == some false
#guard (AnnexIActivity.hydrogenWaterElectrolysis none).qualifies == none
#guard (AnnexIActivity.hydrogenWaterElectrolysis (some true)).qualifies == some true
#guard ordinaryOperatorReportingRequired
  ([AnnexIActivity.feedBasedAquaculture (some 500),
    .mediumCombustion (some false) (some 20)].map AnnexIActivity.qualifies)
  [.release .air .above] (some false) == some true
#guard ordinaryOperatorReportingRequired
  ([AnnexIActivity.mediumCombustion (some true) (some 20)].map AnnexIActivity.qualifies)
  [.release .air .above] (some false) == some false

private def hazardousRecovery : WasteTransfer := ⟨.hazardous, .recovery, ⟨1_500, by decide⟩⟩
private def hazardousDisposal : WasteTransfer := ⟨.hazardous, .otherDisposal, ⟨500, by decide⟩⟩
private def hazardousFraction : WasteTransfer :=
  ⟨.hazardous, .recovery, ⟨Rat.mk' 1 2, by decide⟩⟩
private def landTreatment : WasteTransfer := ⟨.hazardous, .landTreatment, ⟨4_000, by decide⟩⟩
private def deepInjection : WasteTransfer := ⟨.hazardous, .deepInjection, ⟨4_000, by decide⟩⟩
private def nonHazardousRecovery : WasteTransfer :=
  ⟨.nonHazardous, .recovery, ⟨2_000_000, by decide⟩⟩
private def nonHazardousExcess : WasteTransfer :=
  ⟨.nonHazardous, .otherDisposal, ⟨2_000_001, by decide⟩⟩

-- Art. 6(1)(b): sums by class, strict comparisons and separate land releases.
#guard !wasteThresholdLimbMet []
#guard !wasteThresholdLimbMet [hazardousRecovery, hazardousDisposal]
#guard wasteThresholdLimbMet [hazardousRecovery, hazardousDisposal, hazardousFraction]
#guard !wasteThresholdLimbMet [hazardousRecovery, landTreatment, deepInjection]
#guard !wasteThresholdLimbMet [nonHazardousRecovery, hazardousRecovery]
#guard wasteThresholdLimbMet [nonHazardousExcess]

-- Annex II: every row is present, in order, and all three threshold columns
-- match the number of applicable cells in the original Official Journal table.
#guard (annexIITable.map AnnexIIEntry.number) == (List.range 94).map (· + 1)
#guard (annexIITable.filter fun row => row.air.isSome).length == 63
#guard (annexIITable.filter fun row => row.water.isSome).length == 74
#guard (annexIITable.filter fun row => row.land.isSome).length == 64
#guard annexIIThreshold 1 .air == some (.massKg 100_000)
#guard annexIIThreshold 1 .water == none
#guard annexIIThreshold 3 .air == some (.massKg 100_000_000)
#guard annexIIThreshold 82 .water == some (.massKg 2_000_000)
#guard annexIIThreshold 94 .air == none
#guard annexIIThreshold 94 .water == some (.massKg 1)
#guard annexIIThreshold 94 .land == none
#guard annexIIThreshold 95 .water == none
#guard annexIIStatus 48 .land ⟨some (1 / 10000), none⟩ == some .equal
#guard annexIIStatus 48 .land ⟨some (2 / 10000), none⟩ == some .above
#guard annexIIStatus 53 .water ⟨some (1 / 10), none⟩ == some .equal
#guard annexIIStatus 53 .water ⟨some (9 / 100), none⟩ == some .below
#guard annexIIStatus 1 .air ⟨none, none⟩ == some .unknown
#guard annexIIStatus 1 .water ⟨none, none⟩ == none

-- Footnote 11: the sum controls water and land, whereas benzene's air
-- threshold is individual. A single small component may be reportable.
#guard (annexIITable.filter fun row => row.water == some .btex).map AnnexIIEntry.number ==
  [65, 68, 76, 81]
#guard (annexIITable.filter fun row => row.land == some .btex).map AnnexIIEntry.number ==
  [65, 68, 76, 81]
#guard annexIIStatus 65 .water ⟨some 1, some 200⟩ == some .equal
#guard annexIIStatus 65 .water ⟨some 1, some (401 / 2)⟩ == some .above
#guard annexIIStatus 68 .land ⟨some 1, some 199⟩ == some .below
#guard annexIIStatus 81 .water ⟨some 201, none⟩ == some .unknown
#guard annexIIStatus 65 .air ⟨some 999, some 2000⟩ == some .below
#guard annexIIWasteWaterItem 1 ⟨some 1_000_000, none⟩ == none
#guard annexIIWasteWaterItem 94 ⟨some 2, none⟩ == some (.transferForWasteWaterTreatment .above)
#guard ordinaryOperatorReportingRequired [some true]
  ((annexIIWasteWaterItem 65 ⟨some 3, some 202⟩).toList) (some false) == some false
#guard ordinaryOperatorReportingRequired [some true]
  ((annexIIReleaseItem 65 .land ⟨some 3, some 202⟩).toList) (some false) == some true

-- Art. 6(1): only Annex II releases and facility waste can trigger the
-- ordinary reporting duty. Waste water transfers still need their own data.
#guard ordinaryOperatorReportingRequired [some true] [.release .land .above] (some false) ==
  some true
#guard ordinaryOperatorReportingRequired [some true] [.release .air .equal] (some false) ==
  some false
#guard ordinaryOperatorReportingRequired [some true] [.transferForWasteWaterTreatment .above]
  (some false) == some false
#guard ordinaryOperatorReportingRequired [some false] [.release .air .above] (some true) ==
  some false
#guard ordinaryOperatorReportingRequired [none, some true] [] (some true) == some true
#guard ordinaryOperatorReportingRequired [none] [] (some true) == none
#guard ordinaryOperatorReportingRequired [some true] [.release .water .unknown] (some false) ==
  none
#guard ordinaryOperatorReportingRequired [some true] [.release .water .above] none ==
  some true
#guard ordinaryOperatorReportingRequired [some true] [] none == none
#guard (PollutantReportingItem.transferForWasteWaterTreatment .above).numericReportRequired
  false == some true
#guard (PollutantReportingItem.release .air .above).numericReportRequired true == some false
#guard (PollutantReportingItem.release .land .equal).numericReportRequired false == some false
#guard (PollutantReportingItem.release .land .unknown).numericReportRequired false == none

#guard hazardousRecovery.reportingTreatment true true true == .wasteTransfer .recovery true
#guard hazardousDisposal.reportingTreatment true true false == .wasteTransfer .disposal false
#guard nonHazardousExcess.reportingTreatment true true true == .wasteTransfer .disposal false
#guard hazardousRecovery.reportingTreatment false true true == .notReportableAsWasteTransfer
#guard landTreatment.reportingTreatment false true false == .releaseToLand
#guard deepInjection.reportingTreatment true false false == .notReportableAsWasteTransfer

private def heldByAuthority : AnnualReportDatum := { alreadyAvailableToAuthority := true }
private def suppliedToAuthority : AnnualReportDatum := { suppliedToAuthority := true }
private def wasteReport : WasteTransferReport :=
  { quantity := suppliedToAuthority, correctCode := heldByAuthority }

#guard wasteReport.safeguardsMet (.wasteTransfer .recovery false) == some true
#guard wasteReport.safeguardsMet (.wasteTransfer .recovery true) == some false
#guard ({ wasteReport with
  undertakingName := suppliedToAuthority
  undertakingAddress := heldByAuthority
  siteName := suppliedToAuthority
  siteAddress := heldByAuthority }).safeguardsMet (.wasteTransfer .recovery true) == some true
#guard wasteReport.safeguardsMet .releaseToLand == none

-- Art. 6(1)(d), Decision (EU) 2026/2267: the raw-material field follows
-- the main activity, not every activity performed, and is mandatory from 2028.
#guard requiredRawMaterialField 2027 "A-3.4" == none
#guard requiredRawMaterialField 2028 "A-3.4" == some .blastFurnaceSlag
#guard requiredRawMaterialField 2028 "A-3.3" == some .cullet
#guard requiredRawMaterialField 2028 "A-4.1(h)" == some .recycledPolymers
#guard requiredRawMaterialField 2028 "A-6.1(a)" == some .secondaryPulpFeedstock
#guard requiredRawMaterialField 2028 "A-6.1(b)" == some .paperForRecycling
#guard requiredRawMaterialField 2028 "A-6.1(c)" == some .recoveredWood
#guard requiredRawMaterialField 2028 "A-2.3(aa)" == some .secondaryMetal
#guard requiredRawMaterialField 2028 "H-1 a" == some .secondaryMetal
#guard requiredRawMaterialField 2028 "H-1 b" == some .secondaryMetal
#guard requiredRawMaterialField 2029 "A-1.4(b)" == some .usedOil
#guard requiredRawMaterialField 2029 "A-3.5(b)" == some .wasteAsRawMaterial
#guard requiredRawMaterialField 2028 "F-1" == none

#guard recycledPolymerInputQualifies true true true false false false false
#guard !recycledPolymerInputQualifies true true true false true false false
#guard recycledPolymerInputQualifies true true true false true false true
#guard !recycledPolymerInputQualifies false true true false true true true
#guard !recycledPolymerInputQualifies true true true true false false false

#guard !energyAndWaterDataRequired 2026 ["A-3.4"]
#guard !energyAndWaterDataRequired 2027 ["B-1", "B-2", "B-3", "G-1"]
#guard energyAndWaterDataRequired 2027 ["B-2", "F-1"]
#guard !energyAndWaterDataRequired 2028 []
#guard reportableWaterUseM3 120 30 == 150
#guard !(EnergyUseField.otherGas "  ").typeSpecified
#guard (EnergyUseField.wasteFuel "refuse-derived fuel").typeSpecified

private def resourceReport : AnnualResourceUseReport where
  rawMaterial := some (.blastFurnaceSlag, { suppliedQuantity := some 0 })
  energy := [(.gridElectricity, {suppliedQuantity := some 15}),
    (.otherGas "process gas", {alreadyAvailableToAuthority := true})]
  water := { suppliedQuantity := some 150 }

#guard resourceReport.safeguardsMet 2028 "A-3.4" ["A-3.4", "G-1"] false
  [.gridElectricity, .otherGas "process gas"]
#guard !resourceReport.safeguardsMet 2028 "A-3.4" ["A-3.4"] false [.biomass]
#guard !resourceReport.safeguardsMet 2028 "A-3.4" ["A-3.4"] true [.gridElectricity]
#guard !resourceReport.safeguardsMet 2028 "A-3.3" ["A-3.3"] true [.gridElectricity]
#guard !({ resourceReport with water := {} }).safeguardsMet 2027 "A-3.4"
  ["A-3.4"] false [.gridElectricity]
#guard ({ resourceReport with rawMaterial := none }).safeguardsMet 2027 "A-3.4"
  ["A-3.4"] false [.gridElectricity]
#guard !({ resourceReport with rawMaterial := none }).safeguardsMet 2028 "A-3.4"
  ["A-3.4"] false [.gridElectricity]
#guard !({ resourceReport with rawMaterial := some (.blastFurnaceSlag,
  { suppliedQuantity := some 1 }) }).safeguardsMet 2028 "A-3.4" ["A-3.4"] false [.gridElectricity]
#guard !({ resourceReport with rawMaterial := some (.blastFurnaceSlag,
  { suppliedQuantity := some (-1) }) }).safeguardsMet 2028 "A-3.4" ["A-3.4"] true [.gridElectricity]
#guard ({ resourceReport with rawMaterial := some (.blastFurnaceSlag,
  { suppliedQuantity := some (1 / 1000) }) }).safeguardsMet 2028 "A-3.4" ["A-3.4"] true
    [.gridElectricity]
#guard ({} : AnnualResourceUseReport).safeguardsMet 2028 "G-1" ["B-1", "G-1"] false []

-- Art. 6(1)(e) and Decision (EU) 2026/2267: the activity-specific
-- metrics keep volume, operating hours and context distinct.
#guard productionVolumeUnits "A-1.1" false == some [.usefulEnergyGJ]
#guard productionVolumeUnits "A-1.4(b)" false == some [.productTonnesOilEquivalent]
#guard productionVolumeUnits "A-2.7" false == some [.batteryCellTonnes]
#guard productionVolumeUnits "A-3.5(a)" false == some [.productTonnes]
#guard productionVolumeUnits "A-5.3(a)(v)" false == some [.incomingWasteTonnes]
#guard productionVolumeUnits "A-6.6" false == some [.hydrogenTonnes]
#guard productionVolumeUnits "A-6.11" true == some [.treatedWastewaterM3]
#guard productionVolumeUnits "B-2" false == some [.livestockUnits]
#guard productionVolumeUnits "D-1" false == some [.extractedMaterialTonnes]
#guard productionVolumeUnits "F-1" false == some [.treatedWastewaterM3]
#guard productionVolumeUnits "F-1" true == some [.treatedWastewaterM3, .recoveredPhosphorusTonnes]
#guard productionVolumeUnits "H-1 b" false == some [.readyToUseSurfaceTreatmentTonnes]
#guard productionVolumeUnits "A-3.5" false == none
#guard productionVolumeUnits "Z-1" false == none
#guard productTonnesOilEquivalent 63 == 3 / 2
#guard usefulEnergyOutputGJ 100 20 false true == 100
#guard usefulEnergyOutputGJ 100 20 true false == 100
#guard usefulEnergyOutputGJ 0 20 true true == 20
#guard totalViableProductTonnes
  [⟨⟨5, by decide⟩, true, true⟩, ⟨⟨11, by decide⟩, true, false⟩,
    ⟨⟨7, by decide⟩, false, true⟩, ⟨⟨2, by decide⟩, true, true⟩] == 7
#guard !operatingHoursRequired ["A-6.11", "B-1", "B-2", "B-3", "F-1", "G-1"]
#guard operatingHoursRequired ["F-1", "C-1"]
#guard totalOperatingHours
  [(⟨5, by decide⟩, [true, true]), (⟨2, by decide⟩, [false, false]),
    (⟨Rat.mk' 3 2, by decide⟩, [false, true])] == 13 / 2

private def treatedWaterVolume : ProductionVolumeDatum :=
  ⟨"F-1", .treatedWastewaterM3, {suppliedQuantity := some 100}⟩
private def recoveredPhosphorus : ProductionVolumeDatum :=
  ⟨"F-1", .recoveredPhosphorusTonnes, {suppliedQuantity := some 1}⟩
private def combustionOutput : ProductionVolumeDatum :=
  ⟨"C-1", .usefulEnergyGJ, {suppliedQuantity := some 100}⟩
private def combustionHours : ResourceQuantity := {suppliedQuantity := some 20}

#guard productionContextSafeguardsMet ["F-1"] false [treatedWaterVolume] {} true true ==
  some true
#guard productionContextSafeguardsMet ["F-1"] true [treatedWaterVolume] {} true true ==
  some false
#guard productionContextSafeguardsMet ["F-1"] true [treatedWaterVolume, recoveredPhosphorus]
  {} true true == some true
#guard productionContextSafeguardsMet ["F-1"] false [treatedWaterVolume] {} true false ==
  some false
#guard productionContextSafeguardsMet ["F-1"] false [treatedWaterVolume] {} false false ==
  some true
#guard productionContextSafeguardsMet ["F-1"] false
  [{ treatedWaterVolume with quantity := { alreadyAvailableToAuthority := true } }]
  {} true false == some true
#guard productionContextSafeguardsMet ["C-1"] false [combustionOutput] {} true true ==
  some false
#guard productionContextSafeguardsMet ["C-1"] false [combustionOutput] combustionHours true true ==
  some true
#guard productionContextSafeguardsMet ["C-1", "F-1"] false [combustionOutput] combustionHours
  true true == some false
#guard productionContextSafeguardsMet ["C-1", "unknown"] false [combustionOutput] combustionHours
  true true == none

private def operatorContext : AnnualOperatorContext where
  applicableResourceData := [suppliedToAuthority, heldByAuthority]
  productionVolume := suppliedToAuthority
  operatingHours := heldByAuthority
  additionalApplicableContext := []
  etsDirectiveStatus := suppliedToAuthority
  urbanWasteWaterDirectiveStatus := suppliedToAuthority
  industrialEmissionsDirectiveStatus := heldByAuthority
  sevesoDirectiveStatus := suppliedToAuthority
  mediumCombustionPlantsDirectiveStatus := suppliedToAuthority
  otherApplicableUnionLawStatuses := []
  facilityIdentification := heldByAuthority

#guard operatorContext.safeguardsMet
#guard !({ operatorContext with applicableResourceData := [{}] }).safeguardsMet
#guard !({ operatorContext with operatingHours := {} }).safeguardsMet
#guard ({ operatorContext with operatingHours := {} }).safeguardsMet
  (operatingHoursRequired ["F-1", "G-1"])
#guard !({ operatorContext with otherApplicableUnionLawStatuses := [{}] }).safeguardsMet

#guard rawMaterialsActSafeguardsMet ⟨2025, 12, 31⟩ true true true true false false
#guard !rawMaterialsActSafeguardsMet ⟨2026, 10, 13⟩ true true true true false false
#guard !rawMaterialsActSafeguardsMet ⟨2025, 12, 31⟩ true true true true true false
#guard rawMaterialsActSafeguardsMet ⟨2025, 12, 31⟩ true true true true true true

-- Art. 6(2), Decision (EU) 2026/2267, Art. 6(3): a measured hazardous
-- waste total is an equivalent declaration only in the specified national system.
#guard annualWasteThresholdStatus .hazardous [hazardousRecovery] == .below
#guard annualWasteThresholdStatus .hazardous [hazardousRecovery, hazardousDisposal] == .equal
#guard annualWasteThresholdStatus .hazardous
  [hazardousRecovery, hazardousDisposal, hazardousFraction] == .above
#guard operatorDeclaration .below true true == .satisfiedByNationalData
#guard operatorDeclaration .below true false == .separateDeclarationRequired
#guard operatorDeclaration .below false true == .separateDeclarationRequired
#guard operatorDeclaration .equal true true == .separateDeclarationRequired
#guard operatorDeclaration .above true true == .aboveThreshold
#guard operatorDeclaration .unknown true true == .unresolved

-- Art. 6(2), Decision (EU) 2026/2267, Arts. 4 and 6(1)-(2): the first
-- year may be staggered. Later observations follow the Member State's choice.
#guard memberStateStatusReportRequired .below 2029 2030 .annually none == some false
#guard memberStateStatusReportRequired .equal 2030 2030 .firstObservationOrReturn none == some true
#guard memberStateStatusReportRequired .below 2028 2027 .firstObservationOrReturn none == some true
#guard memberStateStatusReportRequired .below 2029 2027 .firstObservationOrReturn
  (some .below) == some false
#guard memberStateStatusReportRequired .below 2029 2027 .firstObservationOrReturn
  (some .above) == some true
#guard memberStateStatusReportRequired .equal 2029 2027 .firstObservationOrReturn
  (some .unknown) == none
#guard memberStateStatusReportRequired .below 2029 2027 .annually (some .below) == some true
#guard memberStateStatusReportRequired .above 2027 2027 .annually none == some false
#guard memberStateStatusReportRequired .unknown 2027 2027 .annually none == none

-- Decision (EU) 2026/2267, Art. 4: distinguish exact capacity boundaries,
-- the historical IED exception, unknown facts and scope exclusions.
#guard PortalInstallationScope.otherInScope.reportingStart == .firstYear 2027
#guard PortalInstallationScope.outside.reportingStart == .outside
#guard (PortalInstallationScope.pigOrPoultryInScope (some true) none).reportingStart ==
  .firstYear 2027
#guard (PortalInstallationScope.pigOrPoultryInScope (some false) (some 600_000)).reportingStart ==
  .firstYear 2030
#guard (PortalInstallationScope.pigOrPoultryInScope (some false) (some 599_999)).reportingStart ==
  .firstYear 2031
#guard (PortalInstallationScope.pigOrPoultryInScope (some false) (some 400_000)).reportingStart ==
  .firstYear 2031
#guard (PortalInstallationScope.pigOrPoultryInScope (some false) (some 399_999)).reportingStart ==
  .firstYear 2032
#guard (PortalInstallationScope.pigOrPoultryInScope (some false) none).reportingStart ==
  .unresolved
#guard (PortalInstallationScope.pigOrPoultryInScope none (some 600_000)).reportingStart ==
  .unresolved

private def capacityAt600 : IndustrialEmissions.Herd :=
  ⟨0, 0, 0, 2_000, 0, 0, 0, 0, 0, 0, 0, false⟩
private def newlyCoveredAt600 : PortalInstallationScope :=
  PortalInstallationScope.forHerd capacityAt600 (some true) (some false)

private def excludedOrganicHerd : IndustrialEmissions.Herd :=
  { capacityAt600 with productionPigs := 1_200, pigsExcluded := true }
private def outsidePortalHerd : PortalInstallationScope :=
  PortalInstallationScope.forHerd excludedOrganicHerd (some false) (some false)

#guard !excludedOrganicHerd.old66
#guard !excludedOrganicHerd.annexIa
#guard outsidePortalHerd.reportingStart == .outside
#guard scheduledMemberStateStatusReportRequired outsidePortalHerd .below 2032
  .annually none == some false
#guard (PortalInstallationScope.forHerd capacityAt600 none (some true)).reportingStart ==
  .unresolved

#guard newlyCoveredAt600.reportingStart == .firstYear 2030
#guard newlyCoveredAt600.reportingStart.reportRequired 2029 == some false
#guard newlyCoveredAt600.reportingStart.reportRequired 2030 == some true
#guard PortalReportingStart.outside.reportRequired 2033 == some false
#guard PortalReportingStart.unresolved.reportRequired 2033 == none
#guard rawMaterialsFirstReportingYear == 2028
#guard scheduledMemberStateStatusReportRequired newlyCoveredAt600 .equal 2029
  .annually none == some false
#guard scheduledMemberStateStatusReportRequired newlyCoveredAt600 .equal 2030
  .firstObservationOrReturn (some .below) == some true
#guard scheduledMemberStateStatusReportRequired newlyCoveredAt600 .equal 2031
  .firstObservationOrReturn (some .below) == some false
#guard scheduledMemberStateStatusReportRequired .outside .below 2031 .annually none ==
  some false
#guard scheduledMemberStateStatusReportRequired (.pigOrPoultryInScope none none)
  .below 2030 .annually none == none

-- Art. 7(1), Decision (EU) 2026/2267, Arts. 1-2: reuse administrative
-- information already reported under the IED and keep the two dates separate.
#guard !administrativeItemRequired true true
#guard administrativeItemRequired true false
#guard administrativeItemRequired false true

private def septemberSubmission : MemberStateSubmission := {
  submittedOn := ⟨2028, 9, 30⟩
  allRequiredDataIncluded := true
  prescribedFormatUsed := true
  harmonisedElectronicToolUsed := true
}

#guard septemberSubmission.safeguardsMet 2027 .administrative
#guard !({ septemberSubmission with submittedOn := ⟨2028, 10, 1⟩ }).safeguardsMet
  2027 .administrative
#guard ({ septemberSubmission with submittedOn := ⟨2028, 11, 30⟩ }).safeguardsMet 2027 .thematic
#guard !({ septemberSubmission with submittedOn := ⟨2028, 12, 1⟩ }).safeguardsMet 2027 .thematic
#guard !({ septemberSubmission with submittedOn := ⟨2028, 11, 31⟩ }).safeguardsMet 2027 .thematic
#guard !({ septemberSubmission with allRequiredDataIncluded := false }).safeguardsMet
  2027 .administrative
#guard !({ septemberSubmission with prescribedFormatUsed := false }).safeguardsMet
  2027 .administrative
#guard !({ septemberSubmission with harmonisedElectronicToolUsed := false }).safeguardsMet
  2027 .administrative

-- Art. 7(2): the period runs from actual completion, with weekend rollover.
#guard portalIncorporationDeadline [] ⟨2028, 11, 30⟩ == ⟨2029, 1, 1⟩
#guard portalIncorporationDeadline [⟨2029, 1, 1⟩] ⟨2028, 11, 30⟩ == ⟨2029, 1, 2⟩
#guard portalIncorporationMet [] ⟨2028, 11, 30⟩ ⟨2029, 1, 1⟩ true true
#guard !portalIncorporationMet [] ⟨2028, 11, 30⟩ ⟨2029, 1, 2⟩ true true
#guard !portalIncorporationMet [] ⟨2028, 11, 30⟩ ⟨2028, 11, 29⟩ true true
#guard !portalIncorporationMet [] ⟨2028, 11, 30⟩ ⟨2028, 12, 4⟩ false true
#guard !portalIncorporationMet [] ⟨2028, 11, 30⟩ ⟨2028, 12, 4⟩ true false

-- Art. 8: the existing reported data go into the Portal, and the absence
-- of reported data alone cannot establish that no diffuse-source data exist.
private def diffusePublication : DiffuseDataPublication := ⟨true, true, true, true⟩
#guard diffusePublication.safeguardsMet .availableAndReported == some true
#guard ({ diffusePublication with methodologyTypeAvailable := false }).safeguardsMet
  .availableAndReported == some false
#guard diffusePublication.safeguardsMet .unknown == none
#guard !diffuseReportingDelegationPermitted .availableButNotReported true false false
#guard diffuseReportingDelegationPermitted .noDataAfterCommissionDetermination true true true
#guard !diffuseReportingDelegationPermitted .noDataAfterCommissionDetermination true true false

-- Art. 9: detecting a deficiency does not prove that it was corrected promptly.
private def qualityReview : ReportingQuality := {
  operatorEnsuredHighQuality := true
  accuracyAssessed := true
  completenessAssessed := true
  consistencyAssessed := true
  credibilityAssessed := true
}
#guard qualityReview.safeguardsMet
#guard !({ qualityReview with credibilityAssessed := false }).safeguardsMet
#guard ({ qualityReview with qualitativeDeficiencyFound := true }).correctionDutyMet
#guard !({ qualityReview with
  qualitativeDeficiencyFound := true
  authorityRequestedCorrection := true }).correctionDutyMet
#guard ({ qualityReview with
  qualitativeDeficiencyFound := true
  authorityRequestedCorrection := true
  correctedDataProvidedWithoutDelay := true }).correctionDutyMet

-- Art. 10: the period runs from submission. Both actors must facilitate access.
#guard portalPublicAccessMet [] ⟨2028, 11, 15⟩ ⟨2028, 12, 15⟩ true true true
#guard !portalPublicAccessMet [] ⟨2028, 11, 15⟩ ⟨2028, 12, 16⟩ true true true
#guard !portalPublicAccessMet [] ⟨2028, 11, 15⟩ ⟨2028, 12, 15⟩ true false true
#guard !publicLocationAccessMet false true false
#guard publicLocationAccessMet false true true
#guard publicLocationAccessMet true false false
#guard memberStatePublicAccessMet true true true true false
#guard !memberStatePublicAccessMet true true true true true
#guard !memberStatePublicAccessMet true false true true false

-- Art. 11: a lawful commercial ground for non-emissions information still
-- requires the installation-specific entry and reasons. Emissions override it.
private def confidentialityTransposition : EnvironmentalInformation.Transposition := {
  grounds := [.g2d_commercial, .g1e_internalCommunications]
}
private def commercialDatum : WithheldPortalDatum :=
  ⟨51, 2, false, ⟨.g2d_commercial, true, 2, 1⟩⟩
#guard portalConfidentialityMet confidentialityTransposition [commercialDatum] [⟨51, 2, true⟩]
#guard !portalConfidentialityMet confidentialityTransposition [commercialDatum] [⟨52, 2, true⟩]
#guard !portalConfidentialityMet confidentialityTransposition [commercialDatum] [⟨51, 3, true⟩]
#guard !portalConfidentialityMet confidentialityTransposition [commercialDatum] [⟨51, 2, false⟩]
#guard !portalConfidentialityMet confidentialityTransposition
  [{ commercialDatum with onEmissions := true }] [⟨51, 2, true⟩]
#guard !portalConfidentialityMet confidentialityTransposition
  [{ commercialDatum with claim := ⟨.g1e_internalCommunications, true, 2, 1⟩ }] [⟨51, 2, true⟩]

-- Art. 12: accepting submissions is only one part of participation.
private def consultation : PortalParticipation := ⟨true, true, true, true, true, true, true⟩
#guard consultation.safeguardsMet
#guard !({ consultation with earlyAndEffectiveOpportunities := false }).safeguardsMet
#guard !({ consultation with allOfficialUnionLanguagesAccepted := false }).safeguardsMet
#guard !({ consultation with commissionTookDueAccount := false }).safeguardsMet
#guard !({ consultation with publicInformedOfOutcome := false }).safeguardsMet

-- Art. 13: the definitions guidance has its own earlier date.
private def timelyGuidance : ImplementationGuidance := {
  initialGeneralGuidanceDrawnUpOn := ⟨2026, 1, 1⟩
  initialDefinitionsGuidanceDrawnUpOn := ⟨2025, 1, 1⟩
  agencyAssisted := true
  memberStatesConsulted := true
  periodicallyUpdated := true
  reportingProceduresIncludingNewRequirementsAndPFASMethods := true
  reportableData := true
  qualityAssuranceAndAssessment := true
  withholdableDataAndReasons := true
  internationallyApprovedReleaseAnalysisAndSamplingMethods := true
  parentCompanyNames := true
  livestockAndAquacultureCalculationMethodsIncludingEmissionFactors := true
  practicalSiteFacilityInstallationDefinitions := true
}
#guard timelyGuidance.safeguardsMet
#guard !({ timelyGuidance with initialDefinitionsGuidanceDrawnUpOn := ⟨2025, 1, 2⟩ }).safeguardsMet
#guard !({ timelyGuidance with initialGeneralGuidanceDrawnUpOn := ⟨2026, 1, 2⟩ }).safeguardsMet
#guard !({ timelyGuidance with memberStatesConsulted := false }).safeguardsMet
#guard !({ timelyGuidance with periodicallyUpdated := false }).safeguardsMet

-- Art. 14: both actors have promotion duties.
#guard portalAwarenessMet true true true true
#guard !portalAwarenessMet true true false true

-- Art. 18: fines, applicable factors, notification and preventive measures.
private def fineRegime : NationalEnforcement := {
  rulesEstablished := true
  necessaryImplementationMeasuresTaken := true
  penaltiesEffective := true
  penaltiesProportionate := true
  penaltiesDissuasive := true
  finesIncluded := true
  initialRulesAndMeasuresNotifiedWithoutUndueDelay := true
  allAmendmentsNotifiedWithoutUndueDelay := true
  factorsGivenDueRegard := [.natureGravityExtentAndProtectionObjective, .degreeOfFault]
  complianceMeasuresToPreventInfringements := true
  complianceMeasuresToDetectInfringements := true
}
#guard fineRegime.safeguardsMet [.natureGravityExtentAndProtectionObjective, .degreeOfFault]
#guard !fineRegime.safeguardsMet [.repetitiveOrOneOff]
#guard !({ fineRegime with finesIncluded := false }).safeguardsMet []
#guard !({ fineRegime with allAmendmentsNotifiedWithoutUndueDelay := false }).safeguardsMet []
#guard !({ fineRegime with complianceMeasuresToDetectInfringements := false }).safeguardsMet []

-- Art. 19: the first period runs from application, and later from the prior review.
private def firstReview : ImplementationReview := {
  conductedOn := ⟨2033, 1, 3⟩
  regulationAndAnnexesReviewed := true
  scientificAndTechnicalAlignmentAddressed := true
  internationalInitiativesTakenIntoAccount := true
  nationalPracticesAndProgressTakenIntoAccount := true
  researchAndTechnologyProgressTakenIntoAccount := true
}
#guard implementationReviewDeadline [] none == ⟨2033, 1, 3⟩
#guard implementationReviewDeadline [] (some ⟨2032, 6, 30⟩) == ⟨2037, 6, 30⟩
#guard firstReview.safeguardsMet [] none
#guard !({ firstReview with conductedOn := ⟨2033, 1, 4⟩ }).safeguardsMet [] none
#guard !({ firstReview with legislativeProposalAppropriate := true }).safeguardsMet [] none
#guard ({ firstReview with
  legislativeProposalAppropriate := true
  proposalSubmittedToParliamentAndCouncil := true }).safeguardsMet [] none

-- Art. 20 and Annex III: all official rows, including those with no successor.
#guard predecessorCorrelations.length == 60
#guard predecessorReference "2(16)" == some (some "3(16)")
#guard predecessorReference "5(1) (second subparagraph)" == some none
#guard predecessorReference "5(1) (third subparagraph)" == some (some "6(4)")
#guard predecessorReference "18a" == some (some "16")
#guard predecessorReference "Annex II" == some (some "Annex II")
#guard predecessorReference "99" == none

-- Art. 15: the threshold target is inclusive and scoped per medium.
#guard !annexIAlignmentWithinScope false true
#guard annexIAlignmentWithinScope true true
#guard ({
  releasedFromAnnexIActivity := true
  includedInSpecifiedWaterWatchList := true } : ListedPollutantBasis).matchesListedCase true
#guard thresholdCaptureGoalMet 100 90
#guard !thresholdCaptureGoalMet 100 89
#guard !thresholdCaptureGoalMet 100 101
#guard isHighHazardZeroThreshold true 0
#guard !(AnnexIIChange.protocolAlignment true true false).withinScope
#guard (AnnexIIChange.removePollutant false true).withinScope
#guard firstAnnexIIActTimely ⟨2025, 12, 31⟩
#guard !firstAnnexIIActTimely ⟨2026, 1, 1⟩

-- Art. 16(2)-(3): either legislature can stop renewal and a later
-- revocation date is preserved.
#guard delegationTermStart 0 == ⟨2024, 5, 22⟩
#guard delegationTermStart 1 == ⟨2029, 5, 22⟩
#guard delegationReportDeadline == ⟨2028, 8, 22⟩
#guard delegationRenewalOppositionDeadline 0 == ⟨2029, 2, 22⟩
#guard delegationActiveOn 0 [] none ⟨2029, 5, 21⟩
#guard !delegationActiveOn 0 [] none ⟨2029, 5, 22⟩
#guard delegationActiveOn 1 [] none ⟨2029, 5, 22⟩
#guard !delegationActiveOn 1 [⟨.council, 0, ⟨2029, 2, 22⟩⟩] none ⟨2029, 5, 22⟩
#guard delegationActiveOn 1 [⟨.parliament, 0, ⟨2029, 2, 23⟩⟩] none ⟨2029, 5, 22⟩
#guard !delegationActiveOn 2 [⟨.parliament, 0, ⟨2029, 2, 22⟩⟩] none ⟨2034, 5, 22⟩
#guard delegationRevocationEffectiveOn ⟨2028, 3, 10⟩ none == ⟨2028, 3, 11⟩
#guard delegationRevocationEffectiveOn ⟨2028, 3, 10⟩ (some ⟨2028, 3, 15⟩) == ⟨2028, 3, 15⟩
#guard !delegationActiveOn 0 [] (some ⟨2028, 3, 15⟩) ⟨2028, 3, 15⟩

-- Art. 16(4)-(6): silence, one or two clearances, extension and objections.
private def delegatedAct : DelegatedActScrutiny := {
  adoptedOn := ⟨2028, 1, 15⟩
  notifiedOn := ⟨2028, 1, 15⟩
  allMemberStatesDesignatedExpertsConsultedBeforeAdoption := true
  immediateSimultaneousNotification := true
}
#guard delegatedAct.earliestScrutinyClearance [] == some ⟨2028, 3, 16⟩
#guard ({ delegatedAct with extendedByParliamentOrCouncil := true }).earliestScrutinyClearance []
  == some ⟨2028, 5, 16⟩
#guard ({ delegatedAct with councilObjectedOn := some ⟨2028, 3, 15⟩ }).earliestScrutinyClearance [] == none
#guard ({ delegatedAct with parliamentClearanceOn := some ⟨2028, 2, 1⟩ }).earliestScrutinyClearance []
  == some ⟨2028, 3, 16⟩
#guard ({ delegatedAct with
  parliamentClearanceOn := some ⟨2028, 2, 1⟩
  councilClearanceOn := some ⟨2028, 2, 5⟩ }).earliestScrutinyClearance [] == some ⟨2028, 2, 5⟩
#guard ({ delegatedAct with immediateSimultaneousNotification := false }).earliestScrutinyClearance []
  == none

-- Art. 17: a no-opinion draft on health or safety cannot be adopted at this stage.
private def abstainingCommittee := Institutions.ballot2026 (fun _ => .abstain)
#guard portalExaminationOutcome .healthSafety true abstainingCommittee none == .cannotAdopt
#guard portalExaminationOutcome .other true abstainingCommittee none == .mayAdopt
#guard portalExaminationOutcome .other true
  (Institutions.ballot2026 (fun _ => .inFavour)) none == .mustAdopt

-- Arts. 1-2: a public database must also serve monitoring and participation.
private def publicPortalMandate : PortalMandate := ⟨true, true, true, true, true, true⟩
#guard publicPortalMandate.subjectMatterMet
#guard publicPortalMandate.objectivesMet
#guard !({ publicPortalMandate with enablesMonitoringForPreventionAndReduction := false }).objectivesMet

-- Art. 3: facility identity requires both a common site and a common operator.
#guard oneFacility [⟨1, 2⟩, ⟨1, 2⟩]
#guard !oneFacility [⟨1, 2⟩, ⟨1, 3⟩]
#guard !oneFacility [⟨1, 2⟩, ⟨2, 2⟩]
#guard !oneFacility []
#guard installationDefinitionMet true true
#guard !associatedActivityIncluded true false true true
#guard (PortalPublicParticipant.person .legal).qualifies
#guard !(PortalPublicParticipant.associationOrganisationOrGroup false).qualifies
#guard releaseDefinitionMet true true true false
#guard !releaseDefinitionMet true true true true
#guard pollutantDefinitionMet true true
#guard !substanceDefinitionMet true true false false
#guard operatorDefinitionMet false true true
#guard !operatorDefinitionMet false true false
#guard offSiteTransfer true .wasteRecovery
#guard !crossesWasteReportingBoundary true false .wasteRecovery
#guard crossesWasteReportingBoundary true true .wasteRecovery
#guard !crossesWasteReportingBoundary true true .pollutantInWasteWaterForTreatment
#guard WasteWaterKind.domestic.qualifies
#guard !(WasteWaterKind.otherUsedWater false).qualifies
#guard !diffuseSourcesDefinitionMet true true true false
#guard competentAuthorityDefinitionMet true true
#guard dateInReportingYear 2028 ⟨2028, 2, 29⟩
#guard !dateInReportingYear 2027 ⟨2027, 2, 29⟩
#guard !aquacultureDefinitionMet true true false
#guard classifyPortalWaste {} [.hp14] == none

-- Art. 4: diffuse-source data are conditional; the required links are separate.
private def fullPortalContent : PortalContent := ⟨true, true, true, true, true, false, false, true, true⟩
#guard fullPortalContent.safeguardsMet
#guard !({ fullPortalContent with diffuseSourceDataAvailable := true }).safeguardsMet
#guard !({ fullPortalContent with protocolNationalRegistersLinked := false }).safeguardsMet

-- Art. 5: availability in nine years does not satisfy the ten-year window.
private def usablePortal : PortalDesign := {
  publiclyAccessible := true
  standardisedFormat := true
  aggregatedData := true
  nonAggregatedData := true
  searchDimensions := requiredQueryDimensions
  extractionDimensions := requiredQueryDimensions
  queryDownloadDimensions := requiredQueryDimensions
  designedForEaseOfAccess := true
  continuousReadyOnlineAccessInNormalOperation := true
  futureExpansionConsidered := true
}
#guard usablePortal.safeguardsMet 2038 [2028, 2029, 2037, 2038] [2029, 2037, 2038]
#guard !usablePortal.safeguardsMet 2038 [2028, 2029, 2037, 2038] [2037, 2038]
#guard !({ usablePortal with queryDownloadDimensions := [.facilityWithLocationRiverBasinAndApplicableParent] }
  ).safeguardsMet 2038 [] []
#guard !({ usablePortal with nonAggregatedData := false }).safeguardsMet 2038 [] []

-- Art. 6(3)-(4): measurement priority, calculation and limited estimation.
private def practicableMeasurement : DataMethodFacts := ⟨true, true, true, true⟩
#guard practicableMeasurement.selectedMethod == some .measurement
#guard ({ practicableMeasurement with measurementBestAvailable := false }).selectedMethod
  == some .calculation
#guard ({ practicableMeasurement with measurementTechnologicallyAndEconomicallyViable := false }
  ).selectedMethod == some .calculation
#guard ({} : DataMethodFacts).selectedMethod == some .estimation
#guard ({ practicableMeasurement with
  measurementBestAvailable := false
  calculationPracticable := false }).selectedMethod == none

private def measuredEvidence : OperatorDataEvidence := {
  method := .measurement
  bestAvailableInformationUsed := true
  consistentWithQualityObligation := true
  internationalMethodologyAvailable := true
  internationalMethodologyFollowed := true
  methodIdentifiedInReport := true
  analyticalOrCalculationMethodIndicated := true
}
#guard measuredEvidence.safeguardsMet practicableMeasurement == some true
#guard ({ measuredEvidence with analyticalOrCalculationMethodIndicated := false }).safeguardsMet
  practicableMeasurement == some false
#guard ({ measuredEvidence with internationalMethodologyFollowed := false }).safeguardsMet
  practicableMeasurement == some false
#guard ({ measuredEvidence with
  method := .estimation
  analyticalOrCalculationMethodIndicated := false }).safeguardsMet {} == some true

-- Art. 6(5)-(8): all activity classes, separate accidental data and source records.
private def annualCoverage : OperatorDataCoverage := ⟨true, true, true, true, true, true, true, true⟩
#guard annualCoverage.safeguardsMet true
#guard !({ annualCoverage with includesAllAnnexISiteSourceReleases := false }).safeguardsMet true
#guard ({ annualCoverage with includesAllAnnexISiteSourceReleases := false }).safeguardsMet false
#guard !({ annualCoverage with nonRoutineActivitiesIncluded := false }).safeguardsMet true
#guard !({ annualCoverage with availableAccidentalPollutantReleaseDetailsIndicated := false }
  ).safeguardsMet true
#guard sourceRecordsRetainedThrough 2027 == ⟨2032, 12, 31⟩
#guard sourceRecordsSafeguardsMet 2027 ⟨2032, 12, 31⟩ true true
#guard !sourceRecordsSafeguardsMet 2027 ⟨2032, 12, 30⟩ true true
#guard !sourceRecordsSafeguardsMet 2027 ⟨2032, 12, 31⟩ true false

-- Art. 6(9)-(11): targeted substitution, national deadlines and the transition.
#guard nationalQuantificationDisplacesOperatorDuties false true true true
#guard !nationalQuantificationDisplacesOperatorDuties false true false true
#guard !nationalQuantificationDisplacesOperatorDuties false false true true
#guard !operatorSubmissionDeadlineMet none ⟨2028, 6, 30⟩
#guard operatorSubmissionDeadlineMet (some ⟨2028, 6, 30⟩) ⟨2028, 6, 30⟩
#guard !operatorSubmissionDeadlineMet (some ⟨2028, 6, 30⟩) ⟨2028, 7, 1⟩

#guard operatorReportingRoute true true .unknown ⟨2028, 1, 1⟩ == .ordinary
#guard operatorReportingRoute false true .notYetInForce ⟨2028, 1, 1⟩ == .facilityExtension
#guard operatorReportingRoute false true (.entersIntoForceOn ⟨2028, 5, 1⟩) ⟨2028, 4, 30⟩
  == .facilityExtension
#guard operatorReportingRoute false true (.entersIntoForceOn ⟨2028, 5, 1⟩) ⟨2028, 5, 1⟩
  == .outside
#guard (operatorReportingRoute false true .unknown ⟨2028, 1, 1⟩).paragraph2Applies == none
#guard (operatorReportingRoute false true .notYetInForce ⟨2028, 1, 1⟩).paragraph2Applies
  == some false

end EuLaw.Environment.IndustrialEmissionsPortal
