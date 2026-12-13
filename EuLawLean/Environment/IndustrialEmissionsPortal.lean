import EuLawLean.Time.Reg1182_71
import EuLawLean.Environment.EnvironmentalInformation
import EuLawLean.Environment.IndustrialEmissions
import EuLawLean.Environment.Waste
import EuLawLean.Institutions.Comitology

/-!
# Regulation (EU) 2024/1244: Industrial Emissions Portal

Source: https://eur-lex.europa.eu/eli/reg/2024/1244/oj/eng (OJ L, 2 May 2024).
This module covers the Portal's mandate, definitions, contents, design and
implementation, including reporting, public access and participation. It uses Commission Implementing Decision
(EU) 2026/2267 (https://eur-lex.europa.eu/eli/dec_impl/2026/2267/oj/eng)
for the declaration equivalence and Member State reporting format and timing.
It takes waste classification, facility membership, transfer destinations
and measurements on the statutory pollutant basis as facts. It evaluates Annex I
capacity conditions using IED determinations supplied under the applicable
version of that directive, and Annex II thresholds from the original regulation.
-/

namespace EuLaw.Environment.IndustrialEmissionsPortal

open EuLaw.Time

/-- Arts. 1-2: the Portal's subject matter and objectives. These checks are
    at the level of the statutory mandate and do not assess empirical results. -/
structure PortalMandate where
  unionOnlineDatabaseForPublicAccess : Bool := false
  industrialEnvironmentalDataCollectedAndReported : Bool := false
  implementsUNECEProtocol : Bool := false
  facilitatesEnvironmentalDecisionParticipation : Bool := false
  identifiesIndustrialPollutionSources : Bool := false
  enablesMonitoringForPreventionAndReduction : Bool := false

/-- Art. 1: the Union public database, the industrial data and the Protocol. -/
def PortalMandate.subjectMatterMet (record : PortalMandate) : Bool :=
  record.unionOnlineDatabaseForPublicAccess &&
    record.industrialEnvironmentalDataCollectedAndReported && record.implementsUNECEProtocol

/-- Art. 2: public access supports participation and identification of sources,
    while monitoring contributes to prevention and reduction. -/
def PortalMandate.objectivesMet (record : PortalMandate) : Bool :=
  record.unionOnlineDatabaseForPublicAccess && record.facilitatesEnvironmentalDecisionParticipation &&
    record.identifiesIndustrialPollutionSources && record.enablesMonitoringForPreventionAndReduction

/-- Art. 3(1): an Annex I activity anchors the stationary technical unit.
    Capacity thresholds for the reporting obligation are considered separately. -/
def installationDefinitionMet (stationaryTechnicalUnit carriesAnnexIActivity : Bool) : Bool :=
  stationaryTechnicalUnit && carriesAnnexIActivity

/-- Art. 3(1): an associated activity must be directly associated, on the same
    site, technically connected and capable of affecting emissions or pollution. -/
def associatedActivityIncluded (directlyAssociated onSameSite technicallyConnected
    couldAffectEmissionsOrPollution : Bool) : Bool :=
  directlyAssociated && onSameSite && technicallyConnected && couldAffectEmissionsOrPollution

/-- Art. 3(2)-(3): an installation or part, identified by geographical site
    and the natural or legal person operating it. -/
structure FacilityMember where
  siteId : Nat
  operatorId : Nat
  deriving DecidableEq, Repr

/-- Art. 3(2)-(3): one or more installations or parts form one facility only
    when their site and operator coincide. Identifiers are supplied per register. -/
def oneFacility : List FacilityMember → Bool
  | [] => false
  | first :: rest => rest.all (· == first)

/-- Art. 3(4), Directive 2010/75/EU, Art. 3(16): the public includes persons
    and, when recognised by national law or practice, their collective bodies. -/
inductive PortalPublicParticipant where
  | person (kind : EnvironmentalInformation.PersonKind)
  | associationOrganisationOrGroup (recognisedByNationalLawOrPractice : Bool)

/-- Art. 3(4), Directive 2010/75/EU, Art. 3(16): public status. -/
def PortalPublicParticipant.qualifies : PortalPublicParticipant → Bool
  | .person _ => true
  | .associationOrganisationOrGroup recognised => recognised

/-- Art. 3(5): a human introduction of a pollutant into the environment.
    Deliberateness and routine operation are immaterial. A sewer route needs
    a separate finding that there is no final waste water treatment. -/
def releaseDefinitionMet (introductionOfPollutant humanActivity sewerRoute
    finalWasteWaterTreatment : Bool) : Bool :=
  introductionOfPollutant && humanActivity && (!sewerRoute || !finalWasteWaterTreatment)

/-- Art. 3(6): potential harm due to properties and environmental introduction
    is sufficient for a substance or group of substances to qualify. -/
def pollutantDefinitionMet (substanceOrGroup potentiallyHarmfulOnIntroduction : Bool) : Bool :=
  substanceOrGroup && potentiallyHarmfulOnIntroduction

/-- Art. 3(7), Directive 2010/75/EU, Art. 3(1): chemical elements and
    compounds with the three expressly excluded categories. -/
def substanceDefinitionMet (chemicalElementOrCompound radioactiveSubstance modifiedMicroorganism
    modifiedOrganism : Bool) : Bool :=
  chemicalElementOrCompound && !(radioactiveSubstance || modifiedMicroorganism || modifiedOrganism)

/-- Art. 3(8), Directive 2010/75/EU, Art. 3(15): for a natural or legal person,
    actual operation or control in whole or part suffices. The alternative
    delegation of decisive economic power depends on national law. -/
def operatorDefinitionMet (operatesOrControlsInWholeOrPart decisiveEconomicPowerDelegated
    delegationRecognisedByNationalLaw : Bool) : Bool :=
  operatesOrControlsInWholeOrPart ||
    (decisiveEconomicPowerDelegated && delegationRecognisedByNationalLaw)

/-- Art. 3(9), (15) and (16): the qualifying destinations or purposes of movement.
    Recovery and disposal here refer to Annex II and Annex I respectively of
    Directive 2008/98/EC. The caller supplies the classification thereunder. -/
inductive TransferPurpose where
  | wasteRecovery | wasteDisposal | pollutantInWasteWaterForTreatment | other
  deriving DecidableEq, Repr

/-- Art. 3(9): the general definition uses the installation boundary.
    The separate waste-reporting rule uses the facility boundary. -/
def offSiteTransfer (crossesInstallationBoundary : Bool) : TransferPurpose → Bool
  | .other => false
  | _ => crossesInstallationBoundary

/-- Arts. 3(9) and 6(1)(b), Implementing Decision (EU) 2026/2267, Art. 6(4):
    reporting an off-site waste transfer requires crossing the facility boundary.
    Land treatment and deep injection remain separate release-to-land cases. -/
def crossesWasteReportingBoundary (crossesInstallationBoundary crossesFacilityBoundary : Bool)
    (purpose : TransferPurpose) : Bool :=
  crossesFacilityBoundary && offSiteTransfer crossesInstallationBoundary purpose &&
    (purpose == .wasteRecovery || purpose == .wasteDisposal)

/-- Art. 3(11): urban, domestic and industrial waste water, together with
    other used water regulated by Union law because of its contents.
    The named classifications are supplied under the applicable water law. -/
inductive WasteWaterKind where
  | urban | domestic | industrial | otherUsedWater (regulatedByUnionLawDueToContents : Bool)

/-- Art. 3(11): qualification as waste water for the Portal. The predecessor
    definitions are in Directive 91/271/EEC, Art. 2(1)-(3). References are
    read with the repeal and correlations in Directive (EU) 2024/3019, Art. 32(8). -/
def WasteWaterKind.qualifies : WasteWaterKind → Bool
  | .urban | .domestic | .industrial => true
  | .otherUsedWater regulated => regulated

/-- Art. 3(12): numerous smaller or scattered sources can have a significant
    combined impact, and individual source reports are impracticable. -/
def diffuseSourcesDefinitionMet (numerousSmallerOrScattered canReleaseToAirWaterOrLand
    combinedImpactPotentiallySignificant individualReportsImpracticable : Bool) : Bool :=
  numerousSmallerOrScattered && canReleaseToAirWaterOrLand &&
    combinedImpactPotentiallySignificant && individualReportsImpracticable

/-- Art. 3(13): national authorities and other competent bodies must be
    designated by the Member State. -/
def competentAuthorityDefinitionMet (nationalAuthorityOrOtherCompetentBody
    designatedByMemberState : Bool) : Bool :=
  nationalAuthorityOrOtherCompetentBody && designatedByMemberState

/-- Art. 3(17): the reporting year is the calendar year of data gathering. -/
def dateInReportingYear (year : Nat) (date : Date) : Bool :=
  decide (date.Valid ∧ date.year = year)

/-- Art. 3(18), Regulation (EU) No 1380/2013, Art. 4(1)(25): aquaculture uses
    production-enhancing husbandry and ownership by a natural or legal person
    throughout rearing or culture through harvesting. -/
def aquacultureDefinitionMet (rearsOrCultivatesAquaticOrganisms productionTechniquesBeyondNaturalCapacity
    ownedByNaturalOrLegalPersonThroughHarvest : Bool) : Bool :=
  rearsOrCultivatesAquaticOrganisms && productionTechniquesBeyondNaturalCapacity &&
    ownedByNaturalOrLegalPersonThroughHarvest

/-- Art. 4(1)-(2): the Portal's data and links. Source-specific findings are
    inputs about completeness of the respective datasets and link sets. -/
structure PortalContent where
  pollutantReleasesIncluded : Bool := false
  wasteAndWasteWaterTransfersIncluded : Bool := false
  installationsReportedUnderIEDIncluded : Bool := false
  waterEnergyAndRawMaterialUseIncluded : Bool := false
  contextualInformationIncluded : Bool := false
  diffuseSourceDataAvailable : Bool := false
  availableDiffuseSourceDataIncluded : Bool := false
  protocolNationalRegistersLinked : Bool := false
  existingPublicUnionAndNationalResourcesLinked : Bool := false

/-- Art. 4(1)-(2): both the data and the links must be present. Diffuse-source
    data are included when available. Linked public resources cover the
    specified Union rules on climate, air, water, land and waste. -/
def PortalContent.safeguardsMet (record : PortalContent) : Bool :=
  record.pollutantReleasesIncluded && record.wasteAndWasteWaterTransfersIncluded &&
    record.installationsReportedUnderIEDIncluded && record.waterEnergyAndRawMaterialUseIncluded &&
    record.contextualInformationIncluded &&
    (!record.diffuseSourceDataAvailable || record.availableDiffuseSourceDataIncluded) &&
    record.protocolNationalRegistersLinked && record.existingPublicUnionAndNationalResourcesLinked

/-- Art. 5(1)(a)-(j): the minimum query dimensions, including the applicable
    parent company and geographical and destination detail. -/
inductive PortalQueryDimension where
  | facilityWithLocationRiverBasinAndApplicableParent
  | installation | activity | memberStateOrUnionLevel | pollutantWasteOrResource
  | releaseMedium | wasteTransferAndApplicableDestination | pollutantWasteWaterTransfer
  | diffuseSource | installationOwnerOrOperator
  deriving DecidableEq, Repr

/-- Art. 5(1)(a)-(j): all listed dimensions. -/
def requiredQueryDimensions : List PortalQueryDimension :=
  [.facilityWithLocationRiverBasinAndApplicableParent, .installation, .activity,
   .memberStateOrUnionLevel, .pollutantWasteOrResource, .releaseMedium,
   .wasteTransferAndApplicableDestination, .pollutantWasteWaterTransfer, .diffuseSource,
   .installationOwnerOrOperator]

/-- Art. 5(2): require complete data for each year that had reported data
    in the ten-year window ending with the last completed reporting year.
    The caller supplies complete source and retained-year inventories. -/
def portalHistoryMet (lastCompletedReportingYear : Nat) (reportedYears fullyRetainedYears : List Nat) :
    Bool :=
  reportedYears.all fun year =>
    if year ≤ lastCompletedReportingYear ∧ lastCompletedReportingYear < year + 10 then
      fullyRetainedYears.contains year
    else true

/-- Art. 5(1)-(2): design checks for format, access, query operations,
    retention and possible expansion. -/
structure PortalDesign where
  publiclyAccessible : Bool := false
  standardisedFormat : Bool := false
  aggregatedData : Bool := false
  nonAggregatedData : Bool := false
  searchDimensions : List PortalQueryDimension := []
  extractionDimensions : List PortalQueryDimension := []
  queryDownloadDimensions : List PortalQueryDimension := []
  designedForEaseOfAccess : Bool := false
  continuousReadyOnlineAccessInNormalOperation : Bool := false
  futureExpansionConsidered : Bool := false

/-- Art. 5(1)-(2): all three operations support the listed dimensions, and
    retention covers the required years. -/
def PortalDesign.safeguardsMet (record : PortalDesign) (lastCompletedReportingYear : Nat)
    (reportedYears fullyRetainedYears : List Nat) : Bool :=
  record.publiclyAccessible && record.standardisedFormat &&
    record.aggregatedData && record.nonAggregatedData &&
    requiredQueryDimensions.all (fun d => record.searchDimensions.contains d &&
      record.extractionDimensions.contains d && record.queryDownloadDimensions.contains d) &&
    record.designedForEaseOfAccess && record.continuousReadyOnlineAccessInNormalOperation &&
    portalHistoryMet lastCompletedReportingYear reportedYears fullyRetainedYears &&
    record.futureExpansionConsidered

/-- Art. 22: the Regulation entered into force on the twentieth day after publication. -/
def entryIntoForce : Date := (⟨2024, 5, 2⟩ : Date).addDays 20

/-- Art. 22: the Regulation applies from 1 January 2028. -/
def applicationStart : Date := ⟨2028, 1, 1⟩

/-- Art. 20, first paragraph: Regulation (EC) No 166/2006 is repealed from
    1 January 2028, subject to the reporting rule in Art. 21. -/
def predecessorRepealDate : Date := ⟨2028, 1, 1⟩

/-- Art. 21: reporting for the year 2026 continues under Regulation (EC) No 166/2006. -/
def savedReportingYear : Nat := 2026

/-- Arts. 20 and 22: the new application starts on the day of the predecessor's repeal. -/
theorem applicationStartsOnRepeal : applicationStart = predecessorRepealDate := rfl

/-- Annex I: the activity categories in the original regulation. Each case
    represents an activity already identified as belonging to its named category.
    Use the applicable Directive 2010/75/EU classification and capacity finding
    for the first two rows, and its Annex I classification for the exclusions
    in rows 3 to 5. The medium combustion case is confined to plants within
    Art. 2 of Directive (EU) 2015/2193. The shipyard case covers both operations
    in Annex I row 8, which Decision (EU) 2026/2267 separates for data reporting.
    A missing capacity or finding is represented by `none`. -/
inductive AnnexIActivity where
  | iedAnnexI (capacityQualifies : Option Bool)
  | iedAnnexIa (capacityQualifies : Option Bool)
  | mediumCombustion (coveredByIEDAnnexI : Option Bool) (ratedMW : Option Rat)
  | undergroundExtraction (coveredByIEDAnnexI : Option Bool)
  | opencastMiningOrQuarrying (coveredByIEDAnnexI : Option Bool) (activeHectares : Option Rat)
  | urbanWasteWaterTreatment (populationEquivalent : Option Nat)
  | feedBasedAquaculture (annualProductionCapacityTonnes : Option Rat)
  | shipbuildingDismantlingOrCoating (canHandleShip100m : Option Bool)
  | hydrogenWaterElectrolysis (industrialScale : Option Bool)
  deriving DecidableEq, Repr

/-- Annex I, rows 3 to 5: either an Annex I IED classification or a failed
    capacity test suffices to rule out the row. Otherwise missing evidence
    leaves qualification unresolved. -/
private def annexIOutsideIED (covered capacityQualifies : Option Bool) : Option Bool :=
  match covered, capacityQualifies with
  | some true, _ | _, some false => some false
  | some false, some true => some true
  | _, _ => none

/-- Annex I and Art. 6(1): evaluate the capacity condition for the identified
    activity. Read the row 5 figure as a threshold under Art. 6(1), so that
    both reaching and exceeding 25 hectares satisfy the capacity limb.
    The medium plant's upper bound and the aquaculture threshold are strict.
    This result can be passed to `ordinaryOperatorReportingRequired` with
    the release and waste evidence. -/
def AnnexIActivity.qualifies : AnnexIActivity → Option Bool
  | .iedAnnexI qualifies | .iedAnnexIa qualifies => qualifies
  | .mediumCombustion covered mw =>
    annexIOutsideIED covered (mw.map fun capacity => decide (20 ≤ capacity ∧ capacity < 50))
  | .undergroundExtraction covered => annexIOutsideIED covered (some true)
  | .opencastMiningOrQuarrying covered hectares =>
    annexIOutsideIED covered (hectares.map fun area => decide (25 ≤ area))
  | .urbanWasteWaterTreatment population =>
    population.map fun capacity => decide (100_000 ≤ capacity)
  | .feedBasedAquaculture annualTonnes =>
    annualTonnes.map fun capacity => decide (500 < capacity)
  | .shipbuildingDismantlingOrCoating canHandle100m => canHandle100m
  | .hydrogenWaterElectrolysis industrialScale => industrialScale

/-- Art. 6(1)(b): the classification for the two separate annual waste thresholds. -/
inductive WasteClass where
  | hazardous | nonHazardous
  deriving DecidableEq, Repr

/-- Art. 3(10) and (14), Directive 2008/98/EC, Art. 3(1)-(2): classify
    an item only if it is legally waste. Hazardous classification uses the
    established Annex III properties of that waste. -/
def classifyPortalWaste (item : Waste.Item) (hazardProperties : List Waste.HP) : Option WasteClass :=
  if item.isWaste then
    some (if Waste.isHazardous hazardProperties then .hazardous else .nonHazardous)
  else none

/-- Art. 6(1)(b): land treatment and deep injection are treated separately
    as releases to land. The two other cases cover the waste-transfer check. -/
inductive WasteDestination where
  | recovery | otherDisposal | landTreatment | deepInjection
  deriving DecidableEq, Repr

/-- Art. 6(1)(b): a recorded off-site movement of waste. Supply all movements
    belonging to the same facility and reporting year, using exact kilograms. -/
structure WasteTransfer where
  wasteClass : WasteClass
  destination : WasteDestination
  kilograms : { amount : Rat // 0 ≤ amount }

/-- Art. 6(1)(b): sum the relevant movements of one class for one facility and
    year. Waste sent for land treatment or deep injection belongs in the
    separate originating-installation release-to-land assessment. -/
def annualWasteTransferKg (wasteClass : WasteClass) (transfers : List WasteTransfer) : Rat :=
  transfers.foldl (fun total transfer =>
    if transfer.wasteClass = wasteClass then
      match transfer.destination with
      | .recovery | .otherDisposal => total + transfer.kilograms.val
      | .landTreatment | .deepInjection => total
    else total) 0

/-- Art. 6(1)(b): the annual facility thresholds are 2 tonnes of hazardous
    waste and 2,000 tonnes of non-hazardous waste, expressed in kilograms. -/
def annualWasteThresholdKg : WasteClass → Rat
  | .hazardous => 2_000
  | .nonHazardous => 2_000_000

/-- Art. 6(1)(b): equality with the threshold does not trigger the waste limb. -/
def exceedsWasteTransferThreshold (wasteClass : WasteClass)
    (transfers : List WasteTransfer) : Bool :=
  decide (annualWasteThresholdKg wasteClass < annualWasteTransferKg wasteClass transfers)

/-- Art. 6(1)(b): either class can independently trigger the waste threshold limb. -/
def wasteThresholdLimbMet (transfers : List WasteTransfer) : Bool :=
  exceedsWasteTransferThreshold .hazardous transfers ||
    exceedsWasteTransferThreshold .nonHazardous transfers

/-- Art. 6(1)(b): equality with the threshold never suffices, for either waste class. -/
theorem atWasteThresholdDoesNotTrigger (wasteClass : WasteClass)
    (transfers : List WasteTransfer)
    (h : annualWasteTransferKg wasteClass transfers = annualWasteThresholdKg wasteClass) :
    exceedsWasteTransferThreshold wasteClass transfers = false := by
  simp [exceedsWasteTransferThreshold, h]

/-- Art. 6(1)(a)-(c) and (2): comparison for one applicable annual reporting
    item. Use an unknown status if the quantity or applicable threshold is
    missing. Items without an applicable threshold are outside this check. -/
inductive ThresholdStatus where
  | below | equal | above | unknown
  deriving DecidableEq, Repr

/-- Art. 6(1)(a)-(c) and (2): compare exact quantities in the same units. Keep
    equality distinct because the ordinary declaration test is non-exceedance. -/
def thresholdStatus (quantity threshold : Rat) : ThresholdStatus :=
  if quantity < threshold then .below
  else if quantity = threshold then .equal
  else .above

/-- Art. 6(1)(b) and (2): compare the annual total of one waste class against
    its facility threshold. The caller supplies the complete year's transfers. -/
def annualWasteThresholdStatus (wasteClass : WasteClass) (transfers : List WasteTransfer) :
    ThresholdStatus :=
  thresholdStatus (annualWasteTransferKg wasteClass transfers) (annualWasteThresholdKg wasteClass)

/-- Art. 6(1)(a): the three Annex II release media. -/
inductive PollutantReleaseMedium where
  | air | water | land
  deriving DecidableEq, Repr

/-- Art. 6(1)(a) and (c): one applicable Annex II item for the installation
    and year. For an off-site transfer for waste water treatment, use the
    water-release column (1b). A column without a threshold gives no item
    for this comparison. Unknown quantities remain unknown. -/
inductive PollutantReportingItem where
  | release (medium : PollutantReleaseMedium) (status : ThresholdStatus)
  | transferForWasteWaterTreatment (status : ThresholdStatus)
  deriving DecidableEq, Repr

/-- Annex II, column 1: a threshold in kg per reporting year. For the four
    BTEX components, the water and land cells refer to the sum parameter
    rather than the component's own mass (footnote 11). -/
inductive AnnexIIThreshold where
  | massKg (kg : Rat)
  | btex
  deriving DecidableEq, Repr

/-- An Annex II entry from Regulation (EU) 2024/1244 as published in the
    Official Journal on 2 May 2024. The number identifies the legal row.
    The quantities must be measured on the substance/group basis and in
    the units prescribed by the Annex and its footnotes. -/
structure AnnexIIEntry where
  number : Nat
  pollutant : String
  air : Option AnnexIIThreshold
  water : Option AnnexIIThreshold
  land : Option AnnexIIThreshold
  deriving DecidableEq, Repr

/-- Annex II, rows 1–94, columns 1a–1c. A hyphen or an empty threshold
    cell supplies no numeric threshold for that medium. In row 94 only
    the water threshold is specified. -/
def annexIITable : List AnnexIIEntry :=
  [⟨1, "Methane (CH4)", some (.massKg 100_000), none, none⟩,
   ⟨2, "Carbon monoxide (CO)", some (.massKg 500_000), none, none⟩,
   ⟨3, "Carbon dioxide (CO2)", some (.massKg 100_000_000), none, none⟩,
   ⟨4, "Hydro-fluorocarbons (HFCs)", some (.massKg 100), none, none⟩,
   ⟨5, "Nitrous oxide (N2O)", some (.massKg 10_000), none, none⟩,
   ⟨6, "Ammonia (NH3)", some (.massKg 10_000), none, none⟩,
   ⟨7, "Non-methane volatile organic compounds (NMVOC)", some (.massKg 100_000), none, none⟩,
   ⟨8, "Nitrogen oxides (NOx/NO2)", some (.massKg 100_000), none, none⟩,
   ⟨9, "Perfluorocarbons (PFCs)", some (.massKg 100), none, none⟩,
   ⟨10, "Sulphur hexafluoride (SF6)", some (.massKg 50), none, none⟩,
   ⟨11, "Sulphur oxides (SOx/SO2)", some (.massKg 150_000), none, none⟩,
   ⟨12, "Total nitrogen", none, some (.massKg 50_000), some (.massKg 50_000)⟩,
   ⟨13, "Total phosphorus", none, some (.massKg 5_000), some (.massKg 5_000)⟩,
   ⟨14, "Hydrochlorofluorocarbons (HCFCs)", some (.massKg 1), none, none⟩,
   ⟨15, "Chlorofluorocarbons (CFCs)", some (.massKg 1), none, none⟩,
   ⟨16, "Halons", some (.massKg 1), none, none⟩,
   ⟨17, "Arsenic and compounds (as As)", some (.massKg 20), some (.massKg 5), some (.massKg 5)⟩,
   ⟨18, "Cadmium and compounds (as Cd)", some (.massKg 10), some (.massKg 5), some (.massKg 5)⟩,
   ⟨19, "Chromium and compounds (as Cr)", some (.massKg 100), some (.massKg 50), some (.massKg 50)⟩,
   ⟨20, "Copper and compounds (as Cu)", some (.massKg 100), some (.massKg 50), some (.massKg 50)⟩,
   ⟨21, "Mercury and compounds (as Hg)", some (.massKg 10), some (.massKg 1), some (.massKg 1)⟩,
   ⟨22, "Nickel and compounds (as Ni)", some (.massKg 50), some (.massKg 20), some (.massKg 20)⟩,
   ⟨23, "Lead and compounds (as Pb)", some (.massKg 200), some (.massKg 20), some (.massKg 20)⟩,
   ⟨24, "Zinc and compounds (as Zn)", some (.massKg 200), some (.massKg 100), some (.massKg 100)⟩,
   ⟨25, "Alachlor", none, some (.massKg 1), some (.massKg 1)⟩,
   ⟨26, "Aldrin", some (.massKg 1), some (.massKg 1), some (.massKg 1)⟩,
   ⟨27, "Atrazine", none, some (.massKg 1), some (.massKg 1)⟩,
   ⟨28, "Chlordane", some (.massKg 1), some (.massKg 1), some (.massKg 1)⟩,
   ⟨29, "Chlordecone", some (.massKg 1), some (.massKg 1), some (.massKg 1)⟩,
   ⟨30, "Chlorfenvinphos", none, some (.massKg 1), some (.massKg 1)⟩,
   ⟨31, "Chloro-alkanes, C10-C13", none, some (.massKg 1), some (.massKg 1)⟩,
   ⟨32, "Chlorpyrifos", none, some (.massKg 1), some (.massKg 1)⟩,
   ⟨33, "DDT", some (.massKg 1), some (.massKg 1), some (.massKg 1)⟩,
   ⟨34, "Dicofol", some (.massKg 1), some (.massKg 1), some (.massKg 1)⟩,
   ⟨35, "1, 2-dichloroethane (EDC)", some (.massKg 1_000), some (.massKg 10), some (.massKg 10)⟩,
   ⟨36, "Dichloromethane (DCM)", some (.massKg 1_000), some (.massKg 10), some (.massKg 10)⟩,
   ⟨37, "Dieldrin", some (.massKg 1), some (.massKg 1), some (.massKg 1)⟩,
   ⟨38, "Diuron", none, some (.massKg 1), some (.massKg 1)⟩,
   ⟨39, "Endosulphan", none, some (.massKg 1), some (.massKg 1)⟩,
   ⟨40, "Endrin", some (.massKg 1), some (.massKg 1), some (.massKg 1)⟩,
   ⟨41, "Halogenated organic compounds (as AOX)", none, some (.massKg 1_000), some (.massKg 1_000)⟩,
   ⟨42, "Heptachlor", some (.massKg 1), some (.massKg 1), some (.massKg 1)⟩,
   ⟨43, "Hexachlorobenzene (HCB)", some (.massKg 10), some (.massKg 1), some (.massKg 1)⟩,
   ⟨44, "Hexachlorobutadiene (HCBD)", none, some (.massKg 1), some (.massKg 1)⟩,
   ⟨45, "1, 2,3, 4,5, 6-hexachlorocyclohexane (HCH)", some (.massKg 10), some (.massKg 1), some (.massKg 1)⟩,
   ⟨46, "Lindane", some (.massKg 1), some (.massKg 1), some (.massKg 1)⟩,
   ⟨47, "Mirex", some (.massKg 1), some (.massKg 1), some (.massKg 1)⟩,
   ⟨48, "PCDD + PCDF (dioxins + furans) (as Teq)", some (.massKg (1 / 10000)), some (.massKg (1 / 10000)), some (.massKg (1 / 10000))⟩,
   ⟨49, "Pentachlorobenzene", some (.massKg 1), some (.massKg 1), some (.massKg 1)⟩,
   ⟨50, "Pentachlorophenol (PCP)", some (.massKg 10), some (.massKg 1), some (.massKg 1)⟩,
   ⟨51, "Perfluorooctanoic acid (PFOA) and its salts", some (.massKg 1), some (.massKg 1), some (.massKg 1)⟩,
   ⟨52, "Perfluorohexane-1-sulfonic acid (PFHxS) and its salts", some (.massKg 1), some (.massKg 1), some (.massKg 1)⟩,
   ⟨53, "Polychlorinated biphenyls (PCBs)", some (.massKg (1 / 10)), some (.massKg (1 / 10)), some (.massKg (1 / 10))⟩,
   ⟨54, "Simazine", none, some (.massKg 1), some (.massKg 1)⟩,
   ⟨55, "Tetrachloroethylene (PER)", some (.massKg 2_000), some (.massKg 10), none⟩,
   ⟨56, "Tetrachloromethane (TCM)", some (.massKg 100), some (.massKg 1), none⟩,
   ⟨57, "Trichlorobenzenes (TCBs) (all isomers)", some (.massKg 10), some (.massKg 1), none⟩,
   ⟨58, "1, 1,1-trichloroethane", some (.massKg 100), none, none⟩,
   ⟨59, "1, 1,2, 2-tetrachloroethane", some (.massKg 50), none, none⟩,
   ⟨60, "Trichloroethylene", some (.massKg 2_000), some (.massKg 10), none⟩,
   ⟨61, "Trichloromethane", some (.massKg 500), some (.massKg 10), none⟩,
   ⟨62, "Toxaphene", some (.massKg 1), some (.massKg 1), some (.massKg 1)⟩,
   ⟨63, "Vinyl chloride", some (.massKg 1_000), some (.massKg 10), some (.massKg 10)⟩,
   ⟨64, "Anthracene", some (.massKg 50), some (.massKg 1), some (.massKg 1)⟩,
   ⟨65, "Benzene", some (.massKg 1_000), some .btex, some .btex⟩,
   ⟨66, "Brominated diphenylethers (PBDE)", none, some (.massKg 1), some (.massKg 1)⟩,
   ⟨67, "Nonylphenol and Nonylphenol ethoxylates (NP/NPEs)", none, some (.massKg 1), some (.massKg 1)⟩,
   ⟨68, "Ethyl benzene", none, some .btex, some .btex⟩,
   ⟨69, "Ethylene oxide", some (.massKg 1_000), some (.massKg 10), some (.massKg 10)⟩,
   ⟨70, "Isoproturon", none, some (.massKg 1), some (.massKg 1)⟩,
   ⟨71, "Naphthalene", some (.massKg 100), some (.massKg 10), some (.massKg 10)⟩,
   ⟨72, "Organotin compounds (as total Sn)", none, some (.massKg 50), some (.massKg 50)⟩,
   ⟨73, "Di-(2-ethyl hexyl) phthalate (DEHP)", some (.massKg 10), some (.massKg 1), some (.massKg 1)⟩,
   ⟨74, "Phenols (as total C)", none, some (.massKg 20), some (.massKg 20)⟩,
   ⟨75, "Polycyclic aromatic hydrocarbons (PAHs)", some (.massKg 50), some (.massKg 5), some (.massKg 5)⟩,
   ⟨76, "Toluene", none, some .btex, some .btex⟩,
   ⟨77, "Tributyltin and compounds", none, some (.massKg 1), some (.massKg 1)⟩,
   ⟨78, "Triphenyltin and compounds", none, some (.massKg 1), some (.massKg 1)⟩,
   ⟨79, "Total organic carbon (TOC) (as total C or COD/3)", none, some (.massKg 50_000), none⟩,
   ⟨80, "Trifluralin", none, some (.massKg 1), some (.massKg 1)⟩,
   ⟨81, "Xylenes", none, some .btex, some .btex⟩,
   ⟨82, "Chlorides (as total Cl)", none, some (.massKg 2_000_000), some (.massKg 2_000_000)⟩,
   ⟨83, "Chlorine and inorganic compounds (as HCl)", some (.massKg 10_000), none, none⟩,
   ⟨84, "Asbestos", some (.massKg 1), some (.massKg 1), some (.massKg 1)⟩,
   ⟨85, "Cyanides (as total CN)", none, some (.massKg 50), some (.massKg 50)⟩,
   ⟨86, "Fluorides (as total F)", none, some (.massKg 2_000), some (.massKg 2_000)⟩,
   ⟨87, "Fluorine and inorganic compounds (as HF)", some (.massKg 5_000), none, none⟩,
   ⟨88, "Hydrogen cyanide (HCN)", some (.massKg 200), none, none⟩,
   ⟨89, "Particulate matter (PM10)", some (.massKg 50_000), none, none⟩,
   ⟨90, "Octylphenols and Octylphenol ethoxylates", none, some (.massKg 1), none⟩,
   ⟨91, "Fluoranthene", none, some (.massKg 1), none⟩,
   ⟨92, "Isodrin", none, some (.massKg 1), none⟩,
   ⟨93, "Hexabromobiphenyl", some (.massKg (1 / 10)), some (.massKg (1 / 10)), some (.massKg (1 / 10))⟩,
   ⟨94, "Benzo(g,h,i)perylene", none, some (.massKg 1), none⟩]

/-- Annex II, columns 1a–1c: look up a threshold by legal row and medium. -/
def annexIIThreshold (number : Nat) (medium : PollutantReleaseMedium) :
    Option AnnexIIThreshold :=
  (annexIITable.find? (fun row => row.number == number)).bind fun row =>
    match medium with
    | .air => row.air
    | .water => row.water
    | .land => row.land

/-- Annex II, footnotes 1 and 3–17: quantities for the specific parameter
    and medium use the statutory reporting basis. Supply the BTEX sum for
    water and land only where required by footnote 11. Missing measurements
    must remain unknown, including a missing aggregate. -/
structure AnnexIIAnnualMass where
  parameterKg : Option Rat
  btexSumKg : Option Rat := none

/-- Art. 6(1)(a), (c) and (2): compare the applicable annual amount, preserving
    the difference between an inapplicable column and a missing measurement. -/
def annexIIStatus (number : Nat) (medium : PollutantReleaseMedium)
    (mass : AnnexIIAnnualMass) : Option ThresholdStatus :=
  (annexIIThreshold number medium).map fun
    | .massKg threshold => (mass.parameterKg.map (thresholdStatus · threshold)).getD .unknown
    | .btex => (mass.btexSumKg.map (thresholdStatus · 200)).getD .unknown

/-- Art. 6(1)(a) and (2): construct the applicable reporting item for a release. -/
def annexIIReleaseItem (number : Nat) (medium : PollutantReleaseMedium)
    (mass : AnnexIIAnnualMass) : Option PollutantReportingItem :=
  (annexIIStatus number medium mass).map (.release medium)

/-- Art. 6(1)(c) and (2): a qualifying off-site transfer in waste water for
    treatment uses column 1b. It remains a transfer in the reporting assessment. -/
def annexIIWasteWaterItem (number : Nat) (mass : AnnexIIAnnualMass) :
    Option PollutantReportingItem :=
  (annexIIStatus number .water mass).map .transferForWasteWaterTreatment

/-- Art. 6(1)(a) and (c): the item needs a numeric report on strict
    exceedance, unless its data are already available to the authority. -/
def PollutantReportingItem.numericReportRequired (item : PollutantReportingItem)
    (alreadyAvailableToAuthority : Bool) : Option Bool :=
  if alreadyAvailableToAuthority then some false
  else
    match item with
    | .release _ .unknown | .transferForWasteWaterTreatment .unknown => none
    | .release _ .above | .transferForWasteWaterTreatment .above => some true
    | _ => some false

/-- Art. 6(1), opening clause: the caller supplies the determinations
    for the activities at the installation under Annex I, including its
    row-specific capacity conditions, and the complete applicable Annex II
    items. An off-site transfer in waste water is not an independent trigger.
    The waste trigger is assessed per facility and reporting year. Use an
    unknown entry for an outstanding activity or pollutant determination. -/
def ordinaryOperatorReportingRequired (annexIActivityQualifications : List (Option Bool))
    (pollutantItems : List PollutantReportingItem)
    (facilityWasteThresholdExceeded : Option Bool) : Option Bool := Id.run do
  let releaseExceeds := pollutantItems.any fun
    | .release _ .above => true
    | _ => false
  let releaseUnresolved := pollutantItems.any fun
    | .release _ .unknown => true
    | _ => false
  let activityQualifies := annexIActivityQualifications.contains (some true)
  let activityUnresolved := annexIActivityQualifications.contains none
  let wasteExceeds := facilityWasteThresholdExceeded == some true
  if (!activityQualifies && !activityUnresolved) ||
      (!releaseExceeds && !releaseUnresolved && facilityWasteThresholdExceeded == some false) then
    some false
  else if activityQualifies && (releaseExceeds || wasteExceeds) then some true
  else none

/-- Art. 6(1)(b): R for recovery and D for disposal. -/
inductive WasteOperationCode where
  | recovery | disposal
  deriving DecidableEq, Repr

/-- Art. 6(1)(b): the operator at the installation of origin reports land
    treatment and deep injection as releases to land. For other waste
    movements, the reporting class depends on the facility-year total. -/
inductive WasteReportingTreatment where
  | notReportableAsWasteTransfer
  | releaseToLand
  | wasteTransfer (code : WasteOperationCode) (requiresDestinationDetails : Bool)
  deriving DecidableEq, Repr

/-- Art. 6(1)(b): distinguish R (recovery) and D (disposal). The
    destination details apply to a transboundary movement of hazardous
    waste and identify both the undertaking and the actual operations site. -/
def WasteTransfer.reportingTreatment (transfer : WasteTransfer)
    (classThresholdExceeded originatingInstallation transboundary : Bool) :
    WasteReportingTreatment :=
  match transfer.destination with
  | .landTreatment | .deepInjection =>
    if originatingInstallation then .releaseToLand else .notReportableAsWasteTransfer
  | .recovery | .otherDisposal =>
    if classThresholdExceeded then
      .wasteTransfer (if transfer.destination matches .recovery then .recovery else .disposal)
        (transboundary && transfer.wasteClass == .hazardous)
    else .notReportableAsWasteTransfer

/-- Art. 6(1), first subparagraph: the presence of a required data item
    must be assessed separately for each item. A copy need not be provided
    for an item already available to the competent authority. -/
structure AnnualReportDatum where
  alreadyAvailableToAuthority : Bool := false
  suppliedToAuthority : Bool := false

/-- Art. 6(1), first subparagraph: check one required item. -/
def AnnualReportDatum.safeguardsMet (datum : AnnualReportDatum) : Bool :=
  datum.alreadyAvailableToAuthority || datum.suppliedToAuthority

/-- Art. 6(1)(b): required entries accompanying a reportable off-site waste
    transfer. The code must match the recovery or disposal operation, and
    each applicable field may be reused if the authority already has it. -/
structure WasteTransferReport where
  quantity : AnnualReportDatum
  correctCode : AnnualReportDatum
  undertakingName : AnnualReportDatum := {}
  undertakingAddress : AnnualReportDatum := {}
  siteName : AnnualReportDatum := {}
  siteAddress : AnnualReportDatum := {}

/-- Art. 6(1)(b): check an off-site waste transfer report. Land releases
    are assessed separately under point (a). -/
def WasteTransferReport.safeguardsMet (record : WasteTransferReport)
    (treatment : WasteReportingTreatment) : Option Bool :=
  match treatment with
  | .wasteTransfer _ requiresDestinationDetails =>
    some (record.quantity.safeguardsMet && record.correctCode.safeguardsMet &&
      (!requiresDestinationDetails ||
        (record.undertakingName.safeguardsMet && record.undertakingAddress.safeguardsMet &&
          record.siteName.safeguardsMet && record.siteAddress.safeguardsMet)))
  | _ => none

/-- Arts. 6(2) and 7(1), Decision (EU) 2026/2267, Art. 4(1) and (3):
    distinguish an installation outside the Portal scope from an in-scope
    installation whose first reporting year cannot be determined yet. -/
inductive PortalReportingStart where
  | firstYear (year : Nat) | outside | unresolved
  deriving DecidableEq, Repr

/-- Decision (EU) 2026/2267, Art. 4(1) and (3): the postponed years apply
    only to in-scope pig or poultry installations outside the IED as it
    stood on 3 August 2024. The other cases begin in 2027. Supply installed
    capacity in thousandths of an LSU. Historical IED scope is a finding
    about the Directive version, so a present-day herd cannot settle it. -/
inductive PortalInstallationScope where
  | outside
  | unresolved
  | otherInScope
  | pigOrPoultryInScope (coveredByIEDOn3August2024 : Option Bool)
      (capacityMilliLsu : Option Nat)
  deriving DecidableEq, Repr

/-- Regulation (EU) 2024/1244, Annex I, and Decision (EU) 2026/2267,
    Art. 4(3): first require a current Portal-scope finding. Only then use
    the historical IED finding and the installed capacity in unweighted LSU
    to select the reporting year. An unknown current scope stays unresolved. -/
def PortalInstallationScope.forHerd (herd : IndustrialEmissions.Herd)
    (withinPortalScope coveredByIEDOn3August2024 : Option Bool) : PortalInstallationScope :=
  match withinPortalScope with
  | some false => .outside
  | none => .unresolved
  | some true => .pigOrPoultryInScope coveredByIEDOn3August2024 (some herd.totalMilliLsu)

/-- Arts. 6(2) and 7(1), Decision (EU) 2026/2267, Art. 4(1) and (3):
    this is the reporting year, not the later year of submission. The
    600 LSU tier takes precedence over the 400 LSU tier. The fixed Portal
    reporting years are independent of later changes to the IED calendar. -/
def PortalInstallationScope.reportingStart : PortalInstallationScope → PortalReportingStart
  | .outside => .outside
  | .otherInScope | .pigOrPoultryInScope (some true) _ => .firstYear 2027
  | .pigOrPoultryInScope (some false) (some capacity) =>
    .firstYear (if 600_000 ≤ capacity then 2030 else if 400_000 ≤ capacity then 2031 else 2032)
  | .unresolved | .pigOrPoultryInScope _ _ => .unresolved

/-- Art. 7(1) and Decision (EU) 2026/2267, Art. 4(1) and (3):
    determine whether a reporting year is covered by the installation's
    administrative and thematic reporting schedule. -/
def PortalReportingStart.reportRequired (start : PortalReportingStart) (year : Nat) :
    Option Bool :=
  match start with
  | .firstYear first => some (decide (first ≤ year))
  | .outside => some false
  | .unresolved => none

/-- Art. 6(1)(d) and Decision (EU) 2026/2267, Art. 4(2) and Annex V:
    raw-material reporting has its own first mandatory reporting year. -/
def rawMaterialsFirstReportingYear : Nat := 2028

/-- Art. 6(1)(d) and Decision (EU) 2026/2267, Annex V, Table 1: the
    reportable raw-material fields. The quantities are annual installation
    totals, in tonnes, assessed on the basis defined in that Annex. -/
inductive RawMaterialField where
  | blastFurnaceSlag | recycledPolymers | paperForRecycling | recoveredWood | cullet
  | secondaryPulpFeedstock | secondaryMetal | usedOil | wasteAsRawMaterial
  deriving DecidableEq, Repr

/-- Art. 6(1)(d) and Decision (EU) 2026/2267, Art. 3 and Annex V: identify
    the mandatory field by the prescribed main activity code. The H-1 row
    refers to the shipyard activities coded H-1 a and H-1 b in Annex III.
    Reporting is optional for 2027 and mandatory from 2028. -/
def requiredRawMaterialField (reportingYear : Nat) (mainActivity : String) :
    Option RawMaterialField :=
  if reportingYear < rawMaterialsFirstReportingYear then none
  else
    match mainActivity with
    | "A-3.4" => some .blastFurnaceSlag
    | "A-4.1(h)" => some .recycledPolymers
    | "A-6.1(b)" => some .paperForRecycling
    | "A-6.1(c)" => some .recoveredWood
    | "A-3.3" => some .cullet
    | "A-6.1(a)" => some .secondaryPulpFeedstock
    | "A-2.2" | "A-2.3(a)" | "A-2.3(aa)" | "A-2.3(b)" | "A-2.3(ba)" | "A-2.3(c)"
    | "A-2.4" | "A-2.5(a)" | "A-2.5(b)" | "H-1" | "H-1 a" | "H-1 b" =>
      some .secondaryMetal
    | "A-1.2" | "A-1.4(a)" | "A-1.4(b)" => some .usedOil
    | "A-3.5(a)" | "A-3.5(b)" => some .wasteAsRawMaterial
    | _ => none

/-- Art. 6(1)(d) and Decision (EU) 2026/2267, Annex V, point 1(7): eligible
    recycled polymer input originates outside the installation, replaces
    virgin polymer feedstock and comes from plastic-waste recycling.
    Chemical recycling additionally requires supplier certification or
    mass-balance documentation. Energy recovery is excluded. -/
def recycledPolymerInputQualifies (externalSource replacesVirginPolymer
    obtainedByPlasticWasteRecycling usedForEnergyRecovery chemicalRecycling
    supplierCertificate massBalanceDocumentation : Bool) : Bool :=
  externalSource && replacesVirginPolymer && obtainedByPlasticWasteRecycling &&
    !usedForEnergyRecovery && (!chemicalRecycling || supplierCertificate || massBalanceDocumentation)

/-- Art. 6(1)(d) and Decision (EU) 2026/2267, Annex VI: energy entries are
    in TJ of input. The open categories carry the specific fuel or gas type. -/
inductive EnergyUseField where
  | coal | lignite | biomass | peat | otherSolidFuel (fuelType : String)
  | liquidFuel | naturalGas | otherGas (gasType : String) | wasteFuel (wasteType : String)
  | onSiteRenewableEnergy | gridElectricity | externalHeat
  deriving DecidableEq, Repr

/-- Decision (EU) 2026/2267, Annex VI: open categories require identification. -/
def EnergyUseField.typeSpecified : EnergyUseField → Bool
  | .otherSolidFuel label | .otherGas label | .wasteFuel label => !label.trimAscii.isEmpty
  | _ => true

/-- Art. 6(1)(d) and Decision (EU) 2026/2267, Art. 3 and Annexes VI and VII:
    from 2027, energy and water cover the in-scope activities performed at
    the installation, except the listed activity codes. Supply only codes
    for activities already found to be in scope for the year. -/
def energyAndWaterDataRequired (reportingYear : Nat) (activities : List String) : Bool :=
  decide (2027 ≤ reportingYear) && activities.any fun code =>
    !(["B-1", "B-2", "B-3", "G-1"].contains code)

/-- Art. 6(1)(d) and Decision (EU) 2026/2267, Annex VII: one annual total
    in cubic metres from water bodies and the public supply network, for
    qualifying activities. Use the amount of water consumed by them. -/
def reportableWaterUseM3 (abstractedConsumed networkConsumed : Rat) : Rat :=
  abstractedConsumed + networkConsumed

/-- Art. 6(1) and Decision (EU) 2026/2267, Annexes V to VII: a quantitative
    field either already available to the authority or supplied in the
    applicable unit. A supplied zero is distinct from a missing entry. -/
structure ResourceQuantity where
  alreadyAvailableToAuthority : Bool := false
  suppliedQuantity : Option Rat := none

/-- Art. 6(1)(d): the authority already holds the field, or the supplied
    quantity meets the requirements for that field. -/
def ResourceQuantity.safeguardsMet (datum : ResourceQuantity)
    (validQuantity : Rat → Bool) : Bool :=
  datum.alreadyAvailableToAuthority || datum.suppliedQuantity.any validQuantity

/-- Art. 6(1)(d) and Decision (EU) 2026/2267, Annexes V to VII: the report
    records at most one applicable annual raw-material field (tonnes),
    one water total (m³), and energy fields by source (TJ of input). -/
structure AnnualResourceUseReport where
  rawMaterial : Option (RawMaterialField × ResourceQuantity) := none
  energy : List (EnergyUseField × ResourceQuantity) := []
  water : ResourceQuantity := {}

/-- Art. 6(1)(d): check the required activity-specific fields. The annual
    use facts are supplied for the appropriate scope of each field: the
    entire installation for raw materials, and all non-exempt in-scope
    activities for energy sources and water. No raw-material threshold applies. -/
def AnnualResourceUseReport.safeguardsMet (report : AnnualResourceUseReport)
    (reportingYear : Nat) (mainActivity : String) (activities : List String)
    (requiredRawMaterialUsed : Bool) (energySourcesUsed : List EnergyUseField) : Bool :=
  let rawMaterialMet :=
    match requiredRawMaterialField reportingYear mainActivity with
    | none => true
    | some expected => report.rawMaterial.any fun (field, entry) =>
      field == expected && entry.safeguardsMet (fun quantity =>
        if requiredRawMaterialUsed then decide (0 < quantity) else decide (quantity = 0))
  let nonnegative := fun quantity : Rat => decide (0 ≤ quantity)
  let energyAndWaterMet :=
    !energyAndWaterDataRequired reportingYear activities ||
      (report.water.safeguardsMet nonnegative && energySourcesUsed.all fun source =>
        source.typeSpecified &&
          report.energy.any fun (field, entry) => field == source && entry.safeguardsMet nonnegative)
  rawMaterialMet && energyAndWaterMet

/-- Art. 6(1)(e) and Decision (EU) 2026/2267, Annex IV: production-volume
    metrics. Quantities use the measurement basis in Annex IV, including
    metric-specific exclusions and any exceptions to its general rules. -/
inductive ProductionVolumeUnit where
  | usefulEnergyGJ | productTonnesOilEquivalent | productTonnes
  | readyToUseSurfaceTreatmentTonnes | batteryCellTonnes | extractedMaterialTonnes
  | incomingWasteTonnes | hydrogenTonnes | treatedWastewaterM3
  | recoveredPhosphorusTonnes | livestockUnits
  deriving DecidableEq, Repr

/-- Art. 6(1)(e) and Decision (EU) 2026/2267, Annex IV, point 3: match each
    leaf activity code to its required production metrics. Use the Annex III
    spelling for A-3.5(a) and A-3.5(b). An unrecognised code has no assessment.
    For F-1, elemental phosphorus is additionally reported if recovered
    and attributable to the installation. -/
def productionVolumeUnits (activity : String) (attributablePhosphorusRecovery : Bool) :
    Option (List ProductionVolumeUnit) :=
  match activity with
  | "A-1.1" | "C-1" => some [.usefulEnergyGJ]
  | "A-1.2" | "A-1.3" | "A-1.4(a)" | "A-1.4(b)" => some [.productTonnesOilEquivalent]
  | "A-2.1" | "A-2.2" | "A-2.3(a)" | "A-2.3(aa)" | "A-2.3(b)" | "A-2.3(ba)"
  | "A-2.3(c)" | "A-2.4" | "A-2.5(a)" | "A-2.5(b)" | "A-3.1(a)" | "A-3.1(b)"
  | "A-3.1(c)" | "A-3.2" | "A-3.3" | "A-3.4" | "A-3.5(a)" | "A-3.5(b)"
  | "A-4.1(a)" | "A-4.1(b)" | "A-4.1(c)" | "A-4.1(d)" | "A-4.1(e)" | "A-4.1(f)"
  | "A-4.1(g)" | "A-4.1(h)" | "A-4.1(i)" | "A-4.1(j)" | "A-4.1(k)" | "A-4.2(a)"
  | "A-4.2(b)" | "A-4.2(c)" | "A-4.2(d)" | "A-4.2(e)" | "A-4.3" | "A-4.4"
  | "A-4.5" | "A-4.6" | "A-6.1(a)" | "A-6.1(b)" | "A-6.1(c)" | "A-6.2"
  | "A-6.3" | "A-6.4(a)" | "A-6.4(b)(i)" | "A-6.4(b)(ii)" | "A-6.4(b)(iii)" | "A-6.4(c)"
  | "A-6.7" | "A-6.8" | "A-6.9" | "A-6.10" | "G-1" | "H-1 a" => some [.productTonnes]
  | "A-2.6" | "H-1 b" => some [.readyToUseSurfaceTreatmentTonnes]
  | "A-2.7" => some [.batteryCellTonnes]
  | "A-3.6" | "D-1" | "E-1" => some [.extractedMaterialTonnes]
  | "A-5.1(a)" | "A-5.1(b)" | "A-5.1(c)" | "A-5.1(d)" | "A-5.1(e)" | "A-5.1(f)"
  | "A-5.1(g)" | "A-5.1(h)" | "A-5.1(i)" | "A-5.1(j)" | "A-5.1(k)" | "A-5.2(a)"
  | "A-5.2(b)" | "A-5.3(a)(i)" | "A-5.3(a)(ii)" | "A-5.3(a)(iii)" | "A-5.3(a)(iv)" | "A-5.3(a)(v)"
  | "A-5.3(b)(i)" | "A-5.3(b)(ii)" | "A-5.3(b)(iii)" | "A-5.3(b)(iv)" | "A-5.4" | "A-5.5"
  | "A-5.6" | "A-6.5" => some [.incomingWasteTonnes]
  | "A-6.6" | "I-1" => some [.hydrogenTonnes]
  | "A-6.11" => some [.treatedWastewaterM3]
  | "B-1" | "B-2" | "B-3" => some [.livestockUnits]
  | "F-1" => some (if attributablePhosphorusRecovery then
      [.treatedWastewaterM3, .recoveredPhosphorusTonnes] else [.treatedWastewaterM3])
  | _ => none

/-- Art. 6(1)(e) and Decision (EU) 2026/2267, Annex IV, point 2(a) and (d):
    one part of the year's output for the general product-tonnes metric.
    The supplied net product mass includes inherent moisture, and excludes
    packaging and containment. Use disjoint records to avoid double counting. -/
structure AnnualProductOutput where
  netTonnes : { amount : Rat // 0 ≤ amount }
  viable : Bool
  soldStoredOrUsedForFurtherProcessing : Bool

/-- Decision (EU) 2026/2267, Annex IV, point 2: the ordinary total counts
    only viable output sold, stored on site or used there for further processing. -/
def totalViableProductTonnes (outputs : List AnnualProductOutput) : Rat :=
  outputs.foldl (fun total output =>
    if output.viable && output.soldStoredOrUsedForFurtherProcessing then
      total + output.netTonnes.val
    else total) 0

/-- Decision (EU) 2026/2267, Annex IV, point 1(4): oil-equivalent tonnes
    for the specified activities use 42 GJ per tonne of crude oil. -/
def productTonnesOilEquivalent (energyGJ : Rat) : Rat :=
  energyGJ / 42

/-- Decision (EU) 2026/2267, Annex IV, point 1(5): count useful energy
    delivered to the grid or final user. For a medium combustion plant
    use unmarketed on-site consumption instead if the operator demonstrates
    that useful energy is not delivered to those destinations. -/
def usefulEnergyOutputGJ (deliveredGJ unmarketedOnSiteGJ : Rat)
    (mediumCombustionPlant demonstratedNoDelivery : Bool) : Rat :=
  if mediumCombustionPlant && demonstratedNoDelivery then unmarketedOnSiteGJ else deliveredGJ

/-- Decision (EU) 2026/2267, Annex II, field 2.5: the operating-hours field
    applies if at least one activity is outside the enumerated exclusions.
    Take activities already subject to reporting for the year. -/
def operatingHoursRequired (activities : List String) : Bool :=
  activities.any fun code => !(["A-6.11", "B-1", "B-2", "B-3", "F-1", "G-1"].contains code)

/-- Decision (EU) 2026/2267, Annex II, field 2.5: count the time during
    which at least one technical unit operates. Supply disjoint intervals
    with the units' states constant within each interval. -/
def totalOperatingHours (intervals : List ({ hours : Rat // 0 ≤ hours } × List Bool)) : Rat :=
  intervals.foldl (fun total (duration, operatingUnits) =>
    if operatingUnits.any id then total + duration.val else total) 0

/-- Decision (EU) 2026/2267, Annexes II and IV: one reported production
    metric for an activity. The quantity is in the tagged unit. -/
structure ProductionVolumeDatum where
  activity : String
  unit : ProductionVolumeUnit
  quantity : ResourceQuantity

/-- Art. 6(1)(e), Decision (EU) 2026/2267, Annexes II and IV: verify that
    each applicable activity and metric is quantified or already available
    to the competent authority. For newly supplied volumes, use the relevant
    production statistics methodology when possible. Return an unresolved
    assessment if one of the activity codes has no specified metric. -/
def productionContextSafeguardsMet (activities : List String)
    (attributablePhosphorusRecovery : Bool) (volumes : List ProductionVolumeDatum)
    (hours : ResourceQuantity) (prodcomPossible prodcomUsed : Bool) : Option Bool := do
  let required ← activities.mapM fun code =>
    (productionVolumeUnits code attributablePhosphorusRecovery).map fun units => (code, units)
  let nonnegative := fun value : Rat => decide (0 ≤ value)
  return (required.all fun (code, units) =>
    units.all fun unit =>
      volumes.any fun volume =>
        volume.activity == code && volume.unit == unit &&
          volume.quantity.safeguardsMet nonnegative &&
          (volume.quantity.alreadyAvailableToAuthority || !prodcomPossible || prodcomUsed)) &&
    (!operatingHoursRequired activities || hours.safeguardsMet nonnegative)

/-- Art. 6(1)(d)-(g): annual data accompanying releases and transfers.
    Use one entry per applicable resource field for the presence check.
    Use `AnnualResourceUseReport.safeguardsMet` for the detailed resource
    checks under Decision (EU) 2026/2267, Annexes V to VII. Context items
    are additional to production volume and operating hours. Use
    `productionContextSafeguardsMet` to check the metrics and exceptions. -/
structure AnnualOperatorContext where
  applicableResourceData : List AnnualReportDatum
  productionVolume : AnnualReportDatum
  operatingHours : AnnualReportDatum
  additionalApplicableContext : List AnnualReportDatum
  etsDirectiveStatus : AnnualReportDatum
  urbanWasteWaterDirectiveStatus : AnnualReportDatum
  industrialEmissionsDirectiveStatus : AnnualReportDatum
  sevesoDirectiveStatus : AnnualReportDatum
  mediumCombustionPlantsDirectiveStatus : AnnualReportDatum
  otherApplicableUnionLawStatuses : List AnnualReportDatum
  facilityIdentification : AnnualReportDatum

/-- Art. 6(1)(d)-(g): check all required context data for the reporting year.
    Determine whether operating hours apply using the reportable activities
    and `operatingHoursRequired`. -/
def AnnualOperatorContext.safeguardsMet (record : AnnualOperatorContext)
    (hoursRequired : Bool := true) : Bool :=
  (!hoursRequired || record.operatingHours.safeguardsMet) &&
  (record.applicableResourceData ++ [record.productionVolume] ++
    record.additionalApplicableContext ++
    [record.etsDirectiveStatus, record.urbanWasteWaterDirectiveStatus,
      record.industrialEmissionsDirectiveStatus, record.sevesoDirectiveStatus,
      record.mediumCombustionPlantsDirectiveStatus] ++
    record.otherApplicableUnionLawStatuses ++ [record.facilityIdentification]).all
      AnnualReportDatum.safeguardsMet

/-- Art. 6(1), second subparagraph: the deadline for the Commission's
    implementing act listing relevant raw materials. -/
def rawMaterialsActAdoptionDeadline : Date := ⟨2025, 12, 31⟩

/-- Art. 6(1), second subparagraph: check the implementing act's deadline,
    procedure and contents, and the subsequent review and conditional revision.
    The determination of whether revision is relevant is supplied as a fact. -/
def rawMaterialsActSafeguardsMet (adoptedOn : Date) (typesAndUnitsSpecified
    basedOnBATReferenceDocuments examinationProcedureFollowed reviewed
    revisionRelevant revised : Bool) : Bool :=
  decide (adoptedOn.Valid ∧ adoptedOn ≤ rawMaterialsActAdoptionDeadline) &&
    typesAndUnitsSpecified && basedOnBATReferenceDocuments && examinationProcedureFollowed &&
    reviewed && (!revisionRelevant || revised)

/-- Art. 6(2), Implementing Decision (EU) 2026/2267, Art. 6(3): operator
    declaration outcome for one applicable release or transfer item. -/
inductive OperatorDeclaration where
  | separateDeclarationRequired | satisfiedByNationalData | aboveThreshold | unresolved
  deriving DecidableEq, Repr

/-- Art. 6(2), Implementing Decision (EU) 2026/2267, Art. 6(3): for an
    installation in scope, non-exceedance calls for a declaration. Read
    the Decision's equivalence for a numeric value below the threshold
    strictly. It applies when the value was reported under a national
    system without reporting thresholds for this obligation. This check
    does not determine the contents of the rest of the report. -/
def operatorDeclaration (status : ThresholdStatus) (nationalSystemWithoutThresholds
    numericValueReported : Bool) : OperatorDeclaration :=
  match status with
  | .unknown => .unresolved
  | .above => .aboveThreshold
  | .equal => .separateDeclarationRequired
  | .below =>
    if nationalSystemWithoutThresholds && numericValueReported then .satisfiedByNationalData
    else .separateDeclarationRequired

/-- Art. 6(2), Implementing Decision (EU) 2026/2267, Art. 6(3): equality
    requires a declaration even with a numeric report under a threshold-free system. -/
theorem equalThresholdNeedsDeclaration (nationalSystemWithoutThresholds
    numericValueReported : Bool) :
    operatorDeclaration .equal nationalSystemWithoutThresholds numericValueReported =
      .separateDeclarationRequired := rfl

/-- Art. 6(2), Implementing Decision (EU) 2026/2267, Art. 6(2): the
    Member State's choice for reporting the non-exceedance status. -/
inductive BelowThresholdFrequency where
  | annually | firstObservationOrReturn
  deriving DecidableEq, Repr

/-- Art. 6(2), Implementing Decision (EU) 2026/2267, Arts. 4(1), 4(3)
    and 6(1)-(2): determine whether the Member State must report this item's
    status. Under periodic reporting, a first non-exceedance after an exceedance
    triggers a new report. The optional prior status is for the preceding
    applicable observation for the same item. Use none when there has been no
    previous applicable observation and some .unknown when it is undetermined. -/
def memberStateStatusReportRequired (status : ThresholdStatus) (reportingYear firstYear : Nat)
    (frequency : BelowThresholdFrequency) (priorStatus : Option ThresholdStatus) : Option Bool :=
  if reportingYear < firstYear then some false
  else
    match status with
    | .unknown => none
    | .above => some false
    | .below | .equal =>
      if reportingYear == firstYear || frequency == .annually then some true
      else
        match priorStatus with
        | none | some .above => some true
        | some .below | some .equal => some false
        | some .unknown => none

/-- Art. 6(2), Implementing Decision (EU) 2026/2267, Art. 6(1)-(2):
    a non-exceedance in the first reporting year needs a report under either frequency. -/
theorem firstYearEqualThresholdStatusRequired (firstYear : Nat)
    (frequency : BelowThresholdFrequency) (priorStatus : Option ThresholdStatus) :
    memberStateStatusReportRequired .equal firstYear firstYear frequency priorStatus =
      some true := by
  simp [memberStateStatusReportRequired]

/-- Arts. 6(2) and 7(1), Decision (EU) 2026/2267, Arts. 4 and 6:
    apply the installation's first reporting year to the Member State's
    non-exceedance declaration. Use the ordinary operator route, since
    Art. 6(11) excludes paragraph 2 on the facility-only route. -/
def scheduledMemberStateStatusReportRequired (installation : PortalInstallationScope)
    (status : ThresholdStatus) (reportingYear : Nat) (frequency : BelowThresholdFrequency)
    (priorStatus : Option ThresholdStatus) : Option Bool :=
  match installation.reportingStart with
  | .firstYear first => memberStateStatusReportRequired status reportingYear first frequency priorStatus
  | .outside => some false
  | .unresolved => none

/-- Art. 6(2), second subparagraph: a return to the threshold triggers a new
    status report even where the Member State chose the reduced frequency. -/
theorem returnToThresholdRequiresStatusReport (reportingYear firstYear : Nat)
    (h : firstYear ≤ reportingYear) :
    memberStateStatusReportRequired .equal reportingYear firstYear .firstObservationOrReturn
      (some .above) = some true := by
  simp [memberStateStatusReportRequired, Nat.not_lt_of_ge h]

/-- Art. 6(3)-(4): methods for obtaining operator data. -/
inductive OperatorDataMethod where
  | measurement | calculation | estimation
  deriving DecidableEq, Repr

/-- Art. 6(3): the findings controlling the order of methods. Keep
    practicability distinct from measurement quality and viability. -/
structure DataMethodFacts where
  measurementBestAvailable : Bool := false
  measurementPracticable : Bool := false
  measurementTechnologicallyAndEconomicallyViable : Bool := false
  calculationPracticable : Bool := false

/-- Art. 6(3): prefer measurement where it gives the best information and
    is practicable and viable. Otherwise use calculation if practicable.
    Estimation is the fallback where neither measurement nor calculation
    is practicable. The result is unresolved if neither rule selects a
    method, including when measurement is practicable but unsuitable and
    calculation is impracticable. -/
def DataMethodFacts.selectedMethod (facts : DataMethodFacts) : Option OperatorDataMethod :=
  if facts.measurementBestAvailable && facts.measurementPracticable &&
      facts.measurementTechnologicallyAndEconomicallyViable then some .measurement
  else if facts.calculationPracticable then some .calculation
  else if !facts.measurementPracticable then some .estimation
  else none

/-- Art. 6(3)-(4): evidence for the data and the stated method. The method
    detail is the analytical method for measurement or the calculation
    method for calculation. Estimation still needs the method identified. -/
structure OperatorDataEvidence where
  method : OperatorDataMethod
  bestAvailableInformationUsed : Bool := false
  consistentWithQualityObligation : Bool := false
  internationalMethodologyAvailable : Bool := false
  internationalMethodologyFollowed : Bool := false
  methodIdentifiedInReport : Bool := false
  analyticalOrCalculationMethodIndicated : Bool := false

/-- Art. 6(3)-(4) and Art. 9(1): check the selected method, the best
    available information and the applicable reporting details. -/
def OperatorDataEvidence.safeguardsMet (record : OperatorDataEvidence) (facts : DataMethodFacts) :
    Option Bool :=
  (facts.selectedMethod.map fun selected =>
    record.method == selected && record.bestAvailableInformationUsed &&
      record.consistentWithQualityObligation &&
      (!record.internationalMethodologyAvailable || record.internationalMethodologyFollowed) &&
      record.methodIdentifiedInReport &&
      (record.method == .estimation || record.analyticalOrCalculationMethodIndicated))

/-- Art. 6(3): estimation is available when neither method is practicable. -/
theorem estimationWhenNeitherMethodPracticable (facts : DataMethodFacts)
    (measurement : facts.measurementPracticable = false)
    (calculation : facts.calculationPracticable = false) :
    facts.selectedMethod = some .estimation := by
  simp [DataMethodFacts.selectedMethod, measurement, calculation]

/-- Art. 6(5)-(7): release coverage, activity totals, available accidental
    release data and collection frequency. Adequacy of the actual
    collection frequency is a contextual finding. -/
structure OperatorDataCoverage where
  includesAllAnnexISiteSourceReleases : Bool := false
  deliberateActivitiesIncluded : Bool := false
  accidentalActivitiesIncluded : Bool := false
  routineActivitiesIncluded : Bool := false
  nonRoutineActivitiesIncluded : Bool := false
  accidentalPollutantReleaseDetailsAvailable : Bool := false
  availableAccidentalPollutantReleaseDetailsIndicated : Bool := false
  collectedNecessaryDataAtAppropriateFrequency : Bool := false

/-- Art. 6(5)-(7): the installation-site source condition applies to
    reported Annex II releases. Totals cover all the listed activity
    classes, and available accident-specific data are separately indicated. -/
def OperatorDataCoverage.safeguardsMet (record : OperatorDataCoverage)
    (includesAnnexIIReleases : Bool) : Bool :=
  (!includesAnnexIIReleases || record.includesAllAnnexISiteSourceReleases) &&
    record.deliberateActivitiesIncluded && record.accidentalActivitiesIncluded &&
    record.routineActivitiesIncluded && record.nonRoutineActivitiesIncluded &&
    (!record.accidentalPollutantReleaseDetailsAvailable ||
      record.availableAccidentalPollutantReleaseDetailsIndicated) &&
    record.collectedNecessaryDataAtAppropriateFrequency

/-- Art. 6(8): keep source records for five calendar years after reporting-year
    end. This is a minimum duration of availability, including non-working days. -/
def sourceRecordsRetainedThrough (reportingYear : Nat) : Date :=
  ⟨reportingYear + 5, 12, 31⟩

/-- Art. 6(8): records remain continuously available to the competent authority
    through the retention date and describe the collection methodology. -/
def sourceRecordsSafeguardsMet (reportingYear : Nat) (continuouslyAvailableThrough : Date)
    (sourceRecordsAvailableToAuthority methodologyDescribed : Bool) : Bool :=
  decide (0 < reportingYear ∧ continuouslyAvailableThrough.Valid ∧
    sourceRecordsRetainedThrough reportingYear ≤ continuouslyAvailableThrough) &&
    sourceRecordsAvailableToAuthority && methodologyDescribed

/-- Art. 6(9): an affirmative Member State decision can displace the operator
    duties in paragraphs 1 to 8, limited to deliberate releases under point
    (a) for installations covered by rows 2 or 7 of Annex I. -/
def nationalQuantificationDisplacesOperatorDuties (coveredByAnnexIRow2 coveredByAnnexIRow7
    deliberatePollutantReleaseUnderPointA memberStateDecidedToQuantify : Bool) : Bool :=
  (coveredByAnnexIRow2 || coveredByAnnexIRow7) &&
    deliberatePollutantReleaseUnderPointA && memberStateDecidedToQuantify

/-- Art. 6(10): the Member State must determine the operator submission
    date. National calendars and any adjustments are supplied as facts. -/
def operatorSubmissionDeadlineMet (nationalDeadline : Option Date) (submittedOn : Date) : Bool :=
  match nationalDeadline with
  | none => false
  | some day => decide (day.Valid ∧ submittedOn.Valid ∧ submittedOn ≤ day)

/-- Art. 6(11): evidence about the act under Art. 15(3).
    An unknown date or status is distinct from confirmed lack of entry into force. -/
inductive AnnexIIActCommencement where
  | notYetInForce | entersIntoForceOn (day : Date) | unknown

/-- Art. 6(1), (2) and (11): the ordinary route and the temporary
    facility-only extension have different declaration consequences. -/
inductive OperatorReportingRoute where
  | ordinary | facilityExtension | outside | unresolved
  deriving DecidableEq, Repr

/-- Art. 6(11): before the Act under Art. 15(3) enters into force, being
    part of a qualifying facility can bring an installation or part
    into the reporting regime. On the effective date the extension ends. -/
def operatorReportingRoute (installationQualifies facilityQualifies : Bool)
    (act : AnnexIIActCommencement) (onDate : Date) : OperatorReportingRoute :=
  if installationQualifies then .ordinary
  else if !facilityQualifies then .outside
  else if !decide onDate.Valid then .unresolved
  else match act with
    | .notYetInForce => .facilityExtension
    | .unknown => .unresolved
    | .entersIntoForceOn day =>
      if !decide day.Valid then .unresolved
      else if onDate < day then .facilityExtension else .outside

/-- Art. 6(11): the facility-only route does not extend paragraph 2. A
    separate check on the item's threshold status applies on the ordinary route. -/
def OperatorReportingRoute.paragraph2Applies : OperatorReportingRoute → Option Bool
  | .ordinary => some true
  | .facilityExtension | .outside => some false
  | .unresolved => none

/-- Art. 6(11): paragraph 2 is excluded in a qualifying facility-only case. -/
theorem facilityExtensionExcludesParagraph2 :
    OperatorReportingRoute.facilityExtension.paragraph2Applies = some false := rfl

/-- Art. 7(1), Implementing Decision (EU) 2026/2267, Arts. 1-2:
    administrative and thematic information have separate reporting dates. -/
inductive MemberStateReportKind where
  | administrative | thematic
  deriving DecidableEq, Repr

/-- Art. 7(1), Implementing Decision (EU) 2026/2267, Arts. 1(2) and 2(2):
    the named calendar deadlines fall in the year after the reporting year. -/
def memberStateReportDeadline (reportingYear : Nat) : MemberStateReportKind → Date
  | .administrative => ⟨reportingYear + 1, 9, 30⟩
  | .thematic => ⟨reportingYear + 1, 11, 30⟩

/-- Art. 7(1), Implementing Decision (EU) 2026/2267, Art. 1(3): an administrative
    item for an installation subject to Directive 2010/75/EU need only be
    included to the extent it has not already been reported under its Art. 72. -/
def administrativeItemRequired (installationSubjectToIED alreadyReportedUnderIEDArt72 : Bool) :
    Bool :=
  !(installationSubjectToIED && alreadyReportedUnderIEDArt72)

/-- Art. 7(1), Implementing Decision (EU) 2026/2267, Arts. 1-2: evidence for
    an annual Member State submission. Completeness is relative to the data
    due for that submission. Use the format established under the Art. 17(2)
    examination procedure and the Commission's harmonised electronic tool. -/
structure MemberStateSubmission where
  submittedOn : Date
  allRequiredDataIncluded : Bool := false
  prescribedFormatUsed : Bool := false
  harmonisedElectronicToolUsed : Bool := false

/-- Art. 7(1), Implementing Decision (EU) 2026/2267, Arts. 1-2: check the
    submission for one completed reporting year against its named deadline. -/
def MemberStateSubmission.safeguardsMet (record : MemberStateSubmission)
    (reportingYear : Nat) (kind : MemberStateReportKind) : Bool :=
  decide (record.submittedOn.Valid ∧ reportingYear < record.submittedOn.year ∧
    record.submittedOn ≤ memberStateReportDeadline reportingYear kind) &&
    record.allRequiredDataIncluded && record.prescribedFormatUsed && record.harmonisedElectronicToolUsed

/-- Art. 7(2), Regulation (EEC, Euratom) No 1182/71, Art. 3: the month runs
    from completion of Member State reporting. The caller supplies the
    applicable holidays and the actual completion date. -/
def portalIncorporationDeadline (holidays : List Date) (reportingCompletedOn : Date) : Date :=
  Reg1182_71.periodEndDate holidays reportingCompletedOn (.months 1)

/-- Art. 7(2): Commission services incorporate all the reported data with the
    assistance of the European Environment Agency within the applicable month. -/
def portalIncorporationMet (holidays : List Date) (reportingCompletedOn incorporatedOn : Date)
    (allReportedDataIncorporated agencyAssisted : Bool) : Bool :=
  decide (reportingCompletedOn.Valid ∧ incorporatedOn.Valid ∧
    reportingCompletedOn ≤ incorporatedOn ∧
    incorporatedOn ≤ portalIncorporationDeadline holidays reportingCompletedOn) &&
    allReportedDataIncorporated && agencyAssisted

/-- Art. 7(2): an unassisted incorporation fails the procedure even if timely. -/
theorem portalIncorporationNeedsAgencyAssistance (holidays : List Date)
    (reportingCompletedOn incorporatedOn : Date) (allReportedDataIncorporated : Bool) :
    portalIncorporationMet holidays reportingCompletedOn incorporatedOn
      allReportedDataIncorporated false = false := by
  simp [portalIncorporationMet]

/-- Art. 8(1) and (3): the findings that determine publication and whether a
    delegated act may initiate new diffuse-source reporting. -/
inductive DiffuseDataStatus where
  | availableAndReported | availableButNotReported | noDataAfterCommissionDetermination | unknown
  deriving DecidableEq, Repr

/-- Art. 8(1)-(2): the Commission includes existing reported data with the
    Agency's assistance. The public can search and identify releases at an
    adequate geographical resolution, with information about the method used. -/
structure DiffuseDataPublication where
  includedInPortal : Bool := false
  agencyAssisted : Bool := false
  geographicallyDisaggregatedSearchAndIdentification : Bool := false
  methodologyTypeAvailable : Bool := false

/-- Art. 8(1)-(2): an unknown data status leaves the publication duty unresolved. -/
def DiffuseDataPublication.safeguardsMet (record : DiffuseDataPublication)
    (status : DiffuseDataStatus) : Option Bool :=
  match status with
  | .unknown => none
  | .availableButNotReported | .noDataAfterCommissionDetermination => some true
  | .availableAndReported =>
    some (record.includedInPortal && record.agencyAssisted &&
      record.geographicallyDisaggregatedSearchAndIdentification && record.methodologyTypeAvailable)

/-- Art. 8(3): the delegated reporting route requires a Commission finding of
    no data, the Art. 16 procedure and internationally approved methods where
    appropriate. The power is discretionary and does not create a reporting
    duty by itself. -/
def diffuseReportingDelegationPermitted (status : DiffuseDataStatus)
    (article16ProcedureFollowed internationalMethodAppropriate internationalMethodUsed : Bool) :
    Bool :=
  status == .noDataAfterCommissionDetermination && article16ProcedureFollowed &&
    (!internationalMethodAppropriate || internationalMethodUsed)

/-- Art. 9(1)-(2): operator assurance and the authority's quality assessment
    are distinct. These facts concern an installation reporting under Art. 6. -/
structure ReportingQuality where
  operatorEnsuredHighQuality : Bool := false
  accuracyAssessed : Bool := false
  completenessAssessed : Bool := false
  consistencyAssessed : Bool := false
  credibilityAssessed : Bool := false
  qualitativeDeficiencyFound : Bool := false
  authorityRequestedCorrection : Bool := false
  correctedDataProvidedWithoutDelay : Bool := false

/-- Art. 9(2): a request following a deficiency requires correction without delay.
    The contextual finding of delay is supplied as an input. -/
def ReportingQuality.correctionDutyMet (record : ReportingQuality) : Bool :=
  !(record.qualitativeDeficiencyFound && record.authorityRequestedCorrection) ||
    record.correctedDataProvidedWithoutDelay

/-- Art. 9(1)-(2): check the operator's and authority's respective quality duties. -/
def ReportingQuality.safeguardsMet (record : ReportingQuality) : Bool :=
  record.operatorEnsuredHighQuality && record.accuracyAssessed &&
    record.completenessAssessed && record.consistencyAssessed &&
    record.credibilityAssessed && record.correctionDutyMet

/-- Art. 10(1), Regulation (EEC, Euratom) No 1182/71, Art. 3: check timely,
    free online access to the data included in the Portal. The clock starts
    at submission of the relevant Member State reporting, independently of
    the later incorporation check in Art. 7(2). -/
def portalPublicAccessMet (holidays : List Date) (submittedOn publishedOn : Date)
    (portalDataPublicOnline freeOfCharge agencyAssisted : Bool) : Bool :=
  decide (submittedOn.Valid ∧ publishedOn.Valid ∧ submittedOn ≤ publishedOn ∧
    publishedOn ≤ Reg1182_71.periodEndDate holidays submittedOn (.months 1)) &&
    portalDataPublicOnline && freeOfCharge && agencyAssisted

/-- Art. 10(2): where access is difficult, both the Commission and the
    Member State must facilitate electronic access in public locations. -/
def publicLocationAccessMet (portalEasilyAccessible commissionFacilitated memberStateFacilitated :
    Bool) : Bool :=
  portalEasilyAccessible || (commissionFacilitated && memberStateFacilitated)

/-- Art. 10(3): national access covers reported Art. 6 data and any available
    Art. 8(1) data, subject to lawful confidentiality. It is continuous, free
    of charge and does not require registration. -/
def memberStatePublicAccessMet (article6DataAvailable diffuseDataAvailableWhenRequired
    continuous freeOfCharge registrationRequired : Bool) : Bool :=
  article6DataAvailable && diffuseDataAvailableWhenRequired && continuous &&
    freeOfCharge && !registrationRequired

/-- Art. 10(3): compulsory registration is incompatible with public access. -/
theorem mandatoryRegistrationPrecludesMemberStatePublicAccess
    (article6DataAvailable diffuseDataAvailableWhenRequired continuous freeOfCharge : Bool) :
    memberStatePublicAccessMet article6DataAvailable diffuseDataAvailableWhenRequired
      continuous freeOfCharge true = false := by
  simp [memberStatePublicAccessMet]

/-- Art. 11 and Directive 2003/4/EC, Art. 4(2): one withheld data item and
    its confidentiality evidence. Installation and item identifiers are
    local to one Member State's report for the reporting year. -/
structure WithheldPortalDatum where
  installationId : Nat
  datumId : Nat
  onEmissions : Bool
  claim : EnvironmentalInformation.Claim

/-- Art. 11: the report identifies the withheld datum and provides reasons
    separately for the installation concerned. -/
structure PortalWithholdingNotice where
  installationId : Nat
  datumId : Nat
  reasonsProvided : Bool

/-- Art. 11 refers to Art. 4(2) of Directive 2003/4/EC. Grounds for refusal
    under Art. 4(1) are outside that cross-reference. -/
private def isArticle4_2Ground : EnvironmentalInformation.Ground → Bool
  | .g1a_notHeld | .g1b_manifestlyUnreasonable | .g1c_tooGeneral
  | .g1d_unfinished | .g1e_internalCommunications => false
  | _ => true

/-- Art. 11: check each withheld datum for a lawful confidentiality basis and
    a matching, reasoned notice in the Member State's Art. 7(1) report.
    The environmental information model supplies the emissions safeguard
    and public-interest weighing under Directive 2003/4/EC, Art. 4(2). -/
def portalConfidentialityMet (ms : EnvironmentalInformation.Transposition)
    (withheld : List WithheldPortalDatum) (notices : List PortalWithholdingNotice) : Bool :=
  withheld.all fun item =>
    isArticle4_2Ground item.claim.ground &&
    EnvironmentalInformation.claimSucceeds ms item.onEmissions item.claim &&
    notices.any fun notice => notice.installationId == item.installationId &&
      notice.datumId == item.datumId && notice.reasonsProvided

/-- Art. 12(1)-(3): participation in further development of the Portal,
    including in capacity-building and amendments. Reasonableness of the
    time allowed and due regard to submissions are contextual inputs. -/
structure PortalParticipation where
  earlyAndEffectiveOpportunities : Bool := false
  capacityBuildingAndAmendmentsCovered : Bool := false
  commentsInformationAnalysesAndOpinionsAccepted : Bool := false
  reasonableTimeAllowed : Bool := false
  allOfficialUnionLanguagesAccepted : Bool := false
  commissionTookDueAccount : Bool := false
  publicInformedOfOutcome : Bool := false

/-- Art. 12(1)-(3): participation requires the opportunity to contribute,
    due consideration and public information about the outcome. -/
def PortalParticipation.safeguardsMet (record : PortalParticipation) : Bool :=
  record.earlyAndEffectiveOpportunities && record.capacityBuildingAndAmendmentsCovered &&
    record.commentsInformationAnalysesAndOpinionsAccepted && record.reasonableTimeAllowed &&
    record.allOfficialUnionLanguagesAccepted && record.commissionTookDueAccount &&
    record.publicInformedOfOutcome

/-- Art. 13, second paragraph: first guidance on points (a) through (g). -/
def generalGuidanceDeadline : Date := ⟨2026, 1, 1⟩

/-- Art. 13, third paragraph: first guidance on site, facility and installation definitions. -/
def definitionsGuidanceDeadline : Date := ⟨2025, 1, 1⟩

/-- Art. 13: Commission guidance is prepared and updated with Agency assistance
    and Member State consultation. Regularity of updates is an input because
    the Regulation specifies no fixed update interval. -/
structure ImplementationGuidance where
  initialGeneralGuidanceDrawnUpOn : Date
  initialDefinitionsGuidanceDrawnUpOn : Date
  agencyAssisted : Bool := false
  memberStatesConsulted : Bool := false
  periodicallyUpdated : Bool := false
  reportingProceduresIncludingNewRequirementsAndPFASMethods : Bool := false
  reportableData : Bool := false
  qualityAssuranceAndAssessment : Bool := false
  withholdableDataAndReasons : Bool := false
  internationallyApprovedReleaseAnalysisAndSamplingMethods : Bool := false
  parentCompanyNames : Bool := false
  livestockAndAquacultureCalculationMethodsIncludingEmissionFactors : Bool := false
  practicalSiteFacilityInstallationDefinitions : Bool := false

/-- Art. 13(a)-(h): check the two initial dates, the guidance topics and the
    continuing procedural conditions. The first dates concern drawing up the
    guidance. Qualitative coverage of each topic is supplied as a finding. -/
def ImplementationGuidance.safeguardsMet (record : ImplementationGuidance) : Bool :=
  decide (record.initialGeneralGuidanceDrawnUpOn.Valid ∧
    record.initialGeneralGuidanceDrawnUpOn ≤ generalGuidanceDeadline ∧
    record.initialDefinitionsGuidanceDrawnUpOn.Valid ∧
    record.initialDefinitionsGuidanceDrawnUpOn ≤ definitionsGuidanceDeadline) &&
    record.agencyAssisted && record.memberStatesConsulted && record.periodicallyUpdated &&
    record.reportingProceduresIncludingNewRequirementsAndPFASMethods && record.reportableData &&
    record.qualityAssuranceAndAssessment && record.withholdableDataAndReasons &&
    record.internationallyApprovedReleaseAnalysisAndSamplingMethods && record.parentCompanyNames &&
    record.livestockAndAquacultureCalculationMethodsIncludingEmissionFactors &&
    record.practicalSiteFacilityInstallationDefinitions

/-- Art. 14: the Commission and Member States both promote awareness and
    public understanding and use of the data. -/
def portalAwarenessMet (commissionPromotedAwareness commissionPromotedUnderstandingAndUse
    memberStatePromotedAwareness memberStatePromotedUnderstandingAndUse : Bool) : Bool :=
  commissionPromotedAwareness && commissionPromotedUnderstandingAndUse &&
    memberStatePromotedAwareness && memberStatePromotedUnderstandingAndUse

/-- Art. 18(3)(a)-(c): factors taken into account for penalties where applicable. -/
inductive PenaltyFactor where
  | natureGravityExtentAndProtectionObjective | degreeOfFault | repetitiveOrOneOff
  deriving DecidableEq, Repr

/-- Art. 18(1)-(4): national rules, their implementation, notification and
    compliance assurance. The caller supplies qualitative findings, including
    whether the initial rules and any later amendments were notified without
    undue delay. -/
structure NationalEnforcement where
  rulesEstablished : Bool := false
  necessaryImplementationMeasuresTaken : Bool := false
  penaltiesEffective : Bool := false
  penaltiesProportionate : Bool := false
  penaltiesDissuasive : Bool := false
  finesIncluded : Bool := false
  initialRulesAndMeasuresNotifiedWithoutUndueDelay : Bool := false
  allAmendmentsNotifiedWithoutUndueDelay : Bool := false
  factorsGivenDueRegard : List PenaltyFactor := []
  complianceMeasuresToPreventInfringements : Bool := false
  complianceMeasuresToDetectInfringements : Bool := false

/-- Art. 18(1)-(4): the enforcement scheme must include fines and address all
    applicable factors. The list of applicable factors and findings on
    proportionality and other qualitative requirements are inputs. -/
def NationalEnforcement.safeguardsMet (record : NationalEnforcement)
    (applicableFactors : List PenaltyFactor) : Bool :=
  record.rulesEstablished && record.necessaryImplementationMeasuresTaken &&
    record.penaltiesEffective && record.penaltiesProportionate && record.penaltiesDissuasive &&
    record.finesIncluded && record.initialRulesAndMeasuresNotifiedWithoutUndueDelay &&
    record.allAmendmentsNotifiedWithoutUndueDelay &&
    applicableFactors.all (fun factor => record.factorsGivenDueRegard.contains factor) &&
    record.complianceMeasuresToPreventInfringements && record.complianceMeasuresToDetectInfringements

/-- Art. 18(2): a regime without fines fails regardless of the applicable factors. -/
theorem enforcementWithoutFinesFails (record : NationalEnforcement) (factors : List PenaltyFactor)
    (h : record.finesIncluded = false) : record.safeguardsMet factors = false := by
  simp [NationalEnforcement.safeguardsMet, h]

/-- Art. 19, first paragraph and Art. 22: the first five-year period starts
    at application. In this model, a subsequent period runs from the preceding
    completed review, so a gap longer than five years cannot be accepted.
    Calendar periods use Regulation (EEC, Euratom) No 1182/71, Art. 3. -/
def implementationReviewDeadline (holidays : List Date) (precedingReview : Option Date) : Date :=
  Reg1182_71.periodEndDate holidays (precedingReview.getD applicationStart) (.years 5)

/-- Art. 19: review of implementation of the Regulation and its Annexes,
    including alignment with scientific and technical progress and a proposal
    to Parliament and Council when an amendment is appropriate. -/
structure ImplementationReview where
  conductedOn : Date
  regulationAndAnnexesReviewed : Bool := false
  scientificAndTechnicalAlignmentAddressed : Bool := false
  internationalInitiativesTakenIntoAccount : Bool := false
  nationalPracticesAndProgressTakenIntoAccount : Bool := false
  researchAndTechnologyProgressTakenIntoAccount : Bool := false
  legislativeProposalAppropriate : Bool := false
  proposalSubmittedToParliamentAndCouncil : Bool := false

/-- Art. 19: check timing, scope, due consideration and any required proposal. -/
def ImplementationReview.safeguardsMet (record : ImplementationReview) (holidays : List Date)
    (precedingReview : Option Date) : Bool :=
  let anchor := precedingReview.getD applicationStart
  decide (anchor.Valid ∧ applicationStart ≤ anchor ∧ record.conductedOn.Valid ∧
    anchor ≤ record.conductedOn ∧
    record.conductedOn ≤ implementationReviewDeadline holidays precedingReview) &&
    record.regulationAndAnnexesReviewed && record.scientificAndTechnicalAlignmentAddressed &&
    record.internationalInitiativesTakenIntoAccount && record.nationalPracticesAndProgressTakenIntoAccount &&
    record.researchAndTechnologyProgressTakenIntoAccount &&
    (!record.legislativeProposalAppropriate || record.proposalSubmittedToParliamentAndCouncil)

/-- Art. 20, second paragraph, Annex III: the express correspondences from
    Regulation (EC) No 166/2006. Identifiers omit the Article prefix and
    preserve points, subparagraphs and annexes. A none entry records an express
    dash in the new column, distinct from a reference absent from the table. -/
def predecessorCorrelations : List (String × Option String) := [
  ("1", some "1"),
  ("2(1)", some "3(4)"),
  ("2(2)", some "3(13)"),
  ("2(3)", some "3(1)"),
  ("2(4)", some "3(2)"),
  ("2(5)", some "3(3)"),
  ("2(6)", some "3(8)"),
  ("2(7)", some "3(17)"),
  ("2(8)", some "3(7)"),
  ("2(9)", some "3(6)"),
  ("2(10)", some "3(5)"),
  ("2(11)", some "3(9)"),
  ("2(12)", some "3(12)"),
  ("2(13)", some "3(10)"),
  ("2(14)", some "3(14)"),
  ("2(15)", some "3(11)"),
  ("2(16)", some "3(16)"),
  ("2(17)", some "3(15)"),
  ("3(a)", some "4(1)(a)"),
  ("3(b)", some "4(1)(b)"),
  ("3(c)", some "4(1)(f)"),
  ("4(1)", some "5(1)"),
  ("4(2)", some "5(2)"),
  ("5(1)(a)", some "6(1)(a)"),
  ("5(1)(b)", some "6(1)(b)"),
  ("5(1)(c)", some "6(1)(c)"),
  ("5(1) (second subparagraph)", none),
  ("5(1) (third subparagraph)", some "6(4)"),
  ("5(1) (fourth subparagraph)", some "6(5)"),
  ("5(2)", some "6(6)"),
  ("5(3)", some "6(7)"),
  ("5(4)", none),
  ("5(5)", some "6(8)"),
  ("6", some "6(1)(b)"),
  ("7(1)", some "6(10)"),
  ("7(2)", some "7(1)"),
  ("7(3)", some "7(2)"),
  ("8(1)", some "8(1)"),
  ("8(2)", some "8(2)"),
  ("8(3)", some "8(3)"),
  ("9(1)", some "9(1)"),
  ("9(2)", some "9(2)"),
  ("9(3)", none),
  ("9(4)", none),
  ("10(1)", some "10(1)"),
  ("10(2)", some "10(2)"),
  ("11", some "11"),
  ("12(1)", some "12(1)"),
  ("12(2)", some "12(2)"),
  ("12(3)", some "12(3)"),
  ("13", none),
  ("14", some "13"),
  ("15", some "14"),
  ("18", some "15"),
  ("18a", some "16"),
  ("19", some "17"),
  ("20", some "18"),
  ("21", none),
  ("Annex I", some "Annex I"),
  ("Annex II", some "Annex II")
]

/-- Art. 20, second paragraph, Annex III: look up the old reference. A
    result of some none represents a listed reference with no successor. -/
def predecessorReference (oldReference : String) : Option (Option String) :=
  (predecessorCorrelations.find? (fun row => row.1 == oldReference)).map Prod.snd

/-- Art. 15(1): an Annex I amendment under this power aligns the Annex with
    a change already adopted to the Protocol's annexes. -/
def annexIAlignmentWithinScope (protocolAnnexAmendmentAdopted alignsWithAmendedProtocol : Bool) :
    Bool :=
  protocolAnnexAmendmentAdopted && alignsWithAmendedProtocol

/-- Art. 15(2)(a)(i)-(iv): the listed categories of pollutants released from
    an Annex I activity. These are inclusive examples under the adverse-impact
    test. A qualifying adverse impact may arise in air, water or land. -/
structure ListedPollutantBasis where
  releasedFromAnnexIActivity : Bool := false
  reachAuthorisationOrRestriction : Bool := false
  designatedWaterPrioritySubstance : Bool := false
  includedInSpecifiedWaterWatchList : Bool := false
  subjectToSpecifiedLimitOrRestriction : Bool := false

/-- Art. 15(2)(a)(i)-(iv): identify a pollutant within an expressly listed case. -/
def ListedPollutantBasis.matchesListedCase (facts : ListedPollutantBasis)
    (actualOrPotentialAdverseImpact : Bool) : Bool :=
  actualOrPotentialAdverseImpact && facts.releasedFromAnnexIActivity &&
    (facts.reachAuthorisationOrRestriction || facts.designatedWaterPrioritySubstance ||
      facts.includedInSpecifiedWaterWatchList || facts.subjectToSpecifiedLimitOrRestriction)

/-- Art. 15(2)(b): the 90 percent target is tested for each pollutant and
    medium, with exact comparable release quantities. -/
def thresholdCaptureGoalMet (totalRelease capturedRelease : Rat) : Bool :=
  decide (0 ≤ capturedRelease ∧ capturedRelease ≤ totalRelease ∧
    9 * totalRelease ≤ 10 * capturedRelease)

/-- Art. 15(2)(b): the specified high-hazard case uses a zero threshold. -/
def isHighHazardZeroThreshold (particularlyHighHazard : Bool) (threshold : Rat) : Bool :=
  particularlyHighHazard && decide (threshold = 0)

/-- Art. 15(2)(a)-(d): the Annex II changes authorised by this paragraph.
    Use separate changes for each pollutant and medium, with the factual
    grounds and coverage projections established independently. -/
inductive AnnexIIChange where
  | addPollutant (actualOrPotentialAdverseImpact : Bool)
  | setOrUpdateThreshold (totalRelease capturedRelease : Rat)
  | protocolAlignment (alignsWithProtocol thresholdChanged thresholdChangeNecessary : Bool)
  | removePollutant (noLongerSpecifiedPrioritySubstance removedFromSpecifiedWatchList : Bool)

/-- Art. 15(2): check the substantive basis of a proposed change. Article 16
    governs validity of the exercise of delegated power separately. -/
def AnnexIIChange.withinScope : AnnexIIChange → Bool
  | .addPollutant adverse => adverse
  | .setOrUpdateThreshold total captured => thresholdCaptureGoalMet total captured
  | .protocolAlignment aligns changed necessary => aligns && (!changed || necessary)
  | .removePollutant priorityEnded watchListRemoval => priorityEnded || watchListRemoval

/-- Art. 15(3): the first act under paragraph 2 was to be adopted by
    31 December 2025. The deadline does not end the power to adopt later acts. -/
def firstAnnexIIActTimely (adoptedOn : Date) : Bool :=
  decide (adoptedOn.Valid ∧ entryIntoForce ≤ adoptedOn ∧ adoptedOn ≤ (⟨2025, 12, 31⟩ : Date))

/-- Art. 16(2): five-year terms from 22 May 2024. The next anniversary is
    the boundary separating two consecutive terms. -/
def delegationTermStart (term : Nat) : Date :=
  entryIntoForce.addMonths (60 * term)

/-- Art. 16(2): the report for the initial term is due nine months before
    its end boundary. -/
def delegationReportDeadline : Date := entryIntoForce.addMonths 51

/-- Art. 16(2): opposition to extension for each term is due three months
    before its end boundary. -/
def delegationRenewalOppositionDeadline (term : Nat) : Date :=
  (delegationTermStart term).addMonths 57

/-- Art. 16(2) and (3): the institutions that may oppose renewal or revoke. -/
inductive DelegationScrutinyInstitution where
  | parliament | council
  deriving DecidableEq, Repr

/-- Art. 16(2): dated parliamentary or Council opposition for one term. -/
structure RenewalOpposition where
  institution : DelegationScrutinyInstitution
  term : Nat
  madeOn : Date

/-- Art. 16(2): a timely opposition prevents extension into the next term.
    The same notice cannot renew or reactivate any subsequent term. -/
def RenewalOpposition.preventsTerm (notice : RenewalOpposition) (term : Nat) : Bool :=
  decide (notice.term < term ∧ notice.madeOn.Valid ∧
    delegationTermStart notice.term ≤ notice.madeOn ∧
    notice.madeOn ≤ delegationRenewalOppositionDeadline notice.term)

/-- Art. 16(3): the effective day of revocation of the particular power.
    A specified later date cannot make revocation effective earlier. -/
def delegationRevocationEffectiveOn (publishedOn : Date) (specifiedLaterDate : Option Date) :
    Date :=
  let followingDay := publishedOn.addDays 1
  match specifiedLaterDate with
  | none => followingDay
  | some day => if followingDay ≤ day then day else followingDay

/-- Art. 16(1)-(3): the power may be exercised within an unblocked term
    and before effective revocation of that power. A revocation does not
    invalidate delegated acts already in force. -/
def delegationActiveOn (term : Nat) (oppositions : List RenewalOpposition)
    (effectiveRevocation : Option Date) (onDate : Date) : Bool :=
  decide (onDate.Valid ∧ delegationTermStart term ≤ onDate ∧
    onDate < delegationTermStart (term + 1)) &&
    !(oppositions.any fun notice => notice.preventsTerm term) &&
    (match effectiveRevocation with
     | none => true
     | some day => decide (onDate < day))

/-- Art. 16(6), Regulation (EEC, Euratom) No 1182/71, Art. 3: either
    institution can initiate a two-month extension of the two-month period. -/
def delegatedActObjectionDeadline (holidays : List Date) (notifiedOn : Date)
    (extendedByParliamentOrCouncil : Bool) : Date :=
  Reg1182_71.periodEndDate holidays notifiedOn (.months (if extendedByParliamentOrCouncil then 4 else 2))

/-- Art. 16(4)-(6): adoption and scrutiny evidence. The notice date is the
    simultaneous notice to both institutions. The extension and statements
    are supplied as effective procedural events. -/
structure DelegatedActScrutiny where
  adoptedOn : Date
  notifiedOn : Date
  allMemberStatesDesignatedExpertsConsultedBeforeAdoption : Bool := false
  immediateSimultaneousNotification : Bool := false
  extendedByParliamentOrCouncil : Bool := false
  parliamentObjectedOn : Option Date := none
  councilObjectedOn : Option Date := none
  parliamentClearanceOn : Option Date := none
  councilClearanceOn : Option Date := none

/-- Art. 16(4)-(6): confirm adoption safeguards and the earliest day satisfying
    this scrutiny condition. Any timely objection bars entry. Two timely
    clearances can satisfy scrutiny before expiration, with same-day events
    evaluated in order. Other requirements for entry into force are separate. -/
def DelegatedActScrutiny.earliestScrutinyClearance (record : DelegatedActScrutiny)
    (holidays : List Date) : Option Date :=
  let lastDay := delegatedActObjectionDeadline holidays record.notifiedOn record.extendedByParliamentOrCouncil
  let withinWindow := fun d : Date =>
    decide (d.Valid ∧ record.notifiedOn ≤ d ∧ d ≤ lastDay)
  if !(decide (record.adoptedOn.Valid ∧ record.notifiedOn.Valid ∧ record.adoptedOn ≤ record.notifiedOn) &&
      record.allMemberStatesDesignatedExpertsConsultedBeforeAdoption &&
      record.immediateSimultaneousNotification) then none
  else if record.parliamentObjectedOn.any withinWindow || record.councilObjectedOn.any withinWindow then
    none
  else
    match record.parliamentClearanceOn, record.councilClearanceOn with
    | some parliament, some council =>
      if withinWindow parliament && withinWindow council then
        some (if parliament ≤ council then council else parliament)
      else some (lastDay.addDays 1)
    | _, _ => some (lastDay.addDays 1)

/-- Art. 17(1)-(2): a committee under Regulation (EU) No 182/2011 assists
    the Commission. References to Art. 17(2) select the Art. 5 examination
    procedure, including its referral route. Subject and participation facts
    are supplied for the particular draft. -/
def portalExaminationOutcome (subject : Institutions.Comitology.Subject) (allParticipate : Bool)
    (committee : Institutions.Ballot) (appeal : Option Institutions.Ballot) :
    Institutions.Comitology.Outcome :=
  Institutions.Comitology.finalOutcome { subject, allParticipate } committee appeal

end EuLaw.Environment.IndustrialEmissionsPortal
