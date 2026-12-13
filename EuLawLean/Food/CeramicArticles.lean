import EuLawLean.Food.FoodContactMaterials

/-!
# Ceramic articles intended for contact with food

Council Directive 84/500/EEC, https://eur-lex.europa.eu/eli/dir/1984/500/oj/eng.
CELLAR consolidation 01984L0500-20050520, checked 13 December 2026:
https://eur-lex.europa.eu/eli/dir/1984/500/2005-05-20/eng.
Directive 2005/31/EC added Art. 2a and Annex III and replaced Annex II:
https://eur-lex.europa.eu/eli/dir/2005/31/oj/eng. The 1989 corrigenda appear in the Spanish
consolidation. The Commission's revision initiative supplies no limits used here.

The decision assesses evidence of migration for both metals. Measurements are non-negative
whole nanograms with an explicit reference area or volume; ratios and averages are exact.
Specimens have stable physical identifiers. Laboratory findings establish the residual
Annex I and II conditions, including sample preparation and validity of the measurements.
Rules for inherited institutional procedures and historical Union review are separate from
the product decision.
-/

namespace EuLaw.Food.CeramicArticles

open EuLaw.Time

/-- Art. 1(2)-(3). `ceramicMixture` denotes the specified mixture of inorganic materials,
generally of high clay or silicate content, possibly with small quantities of organic matter.
Glazing, enamelling and decoration are optional. The framework item describes the finished
article's intended use, contact and exclusions under Regulation 1935/2004, Art. 1. -/
structure Product where
  item : FoodContactMaterials.Item
  finished : Bool
  ceramicMixture : Bool
  shapedThenPermanentlyFired : Bool
  /-- Art. 2a(1). Past food contact also matters when an article is now empty. -/
  previousFoodContact : Bool := false
  deriving Repr

/-- Art. 1(1)-(3). Food contact must be intended. The broader framework limb of reasonably
foreseeable contact does not on its own bring a decorative item under the ceramics measure. -/
def Product.inScope (p : Product) : Bool :=
  p.finished && p.ceramicMixture && p.shapedThenPermanentlyFired &&
    p.item.intendedForFood && FoodContactMaterials.inScope p.item

/-- Art. 2(4). Internal depth is measured from the lowest point to the horizontal plane
through the upper rim. Capacity is the vessel capacity (not the extraction volume). -/
inductive Geometry where
  | nonfillable
  | fillable (depthMicrometres capacityMicrolitres : Nat)
  deriving DecidableEq, Repr

/-- Art. 2(4). The three-litre qualification concerns packaging and storage vessels. -/
inductive Use where
  | tableware | cookware | packagingOrStorage
  deriving DecidableEq, Repr

/-- Art. 2(4), table. Categories 1, 2 and 3, in order. -/
inductive Category where
  | flat | otherFillable | cookingOrLargeStorage
  deriving DecidableEq, Repr

/-- Art. 2(4). The specific cooking or large-storage entry takes precedence over the residual
fillable entry. Non-fillable cooking ware is left unresolved because the table assigns it
both a surface description and a cooking use with a volume limit. A claimed fillable
article with zero capacity also has no classification. -/
def category (geometry : Geometry) (use : Use) : Option Category :=
  match geometry with
  | .nonfillable => if use == .cookware then none else some .flat
  | .fillable _ 0 => none
  | .fillable depth capacity =>
    if use == .cookware || (use == .packagingOrStorage && capacity > 3000000) then
      some .cookingOrLargeStorage
    else if depth ≤ 25000 then some .flat else some .otherFillable

/-- Art. 2(4). Exactly three litres does not trigger the large-storage limit. -/
theorem three_litre_deep_storage {depth : Nat} (h : 25000 < depth) :
    category (.fillable depth 3000000) .packagingOrStorage = some .otherFillable := by
  simp [category, Nat.not_le_of_lt h]

/-- Art. 2(3)-(5). A pair of extraction amounts (whole nanograms), concentrations or limits. -/
structure Metals (α : Type) where
  lead : α
  cadmium : α
  deriving DecidableEq, Repr

/-- Art. 2(4). Micrograms per square decimetre (category 1), or micrograms per litre
(categories 2 and 3). The table in the Directive gives milligrams in the same denominators. -/
def Category.limits : Category → Metals Rat
  | .flat => ⟨800, 70⟩
  | .otherFillable => ⟨4000, 300⟩
  | .cookingOrLargeStorage => ⟨1500, 100⟩

/-- Art. 2(2), Annex II point 4. Validated detection and quantification limits in ng/litre
of simulant and recovery in basis points of the added amount. The reported detection limit
is the concentration giving twice the instrumental background noise. -/
structure Instrument where
  detectionNgPerL : Metals Nat
  quantificationNgPerL : Metals Nat
  recoveryBp : Metals Nat
  freeFromMatrixAndSpectralInterference : Bool
  deriving Repr

/-- Art. 2(2), Annex II points 4.1-4.4. Limits of detection (0.1/0.01 mg/L) and
quantification (0.2/0.02 mg/L) are distinct. Recovery is between 80% and 120% inclusive. -/
def Instrument.valid (i : Instrument) : Bool :=
  decide (i.detectionNgPerL.lead ≤ 100000 ∧ i.detectionNgPerL.cadmium ≤ 10000 ∧
    i.quantificationNgPerL.lead ≤ 200000 ∧ i.quantificationNgPerL.cadmium ≤ 20000 ∧
    8000 ≤ i.recoveryBp.lead ∧ i.recoveryBp.lead ≤ 12000 ∧
    8000 ≤ i.recoveryBp.cadmium ∧ i.recoveryBp.cadmium ≤ 12000) &&
    i.freeFromMatrixAndSpectralInterference

/-- Art. 2(2), Annex I points 1-3 and Annex II. The qualitative laboratory finding covers
the fresh 4% v/v aqueous simulant, filling/immersion and light protection (total darkness if
cadmium is determined), remaining reagent requirements and sample preparation/method. -/
structure Conditions where
  temperatureMilliC : Nat
  durationMinutes : Nat
  instrument : Instrument
  remainingAnnexRequirementsMet : Bool
  deriving Repr

/-- Art. 2(2), Annex I point 2.1: inclusive 20-24 degrees Celsius, 23.5-24.5 hours. -/
def Conditions.valid (c : Conditions) : Bool :=
  decide (20000 ≤ c.temperatureMilliC ∧ c.temperatureMilliC ≤ 24000 ∧
    1410 ≤ c.durationMinutes ∧ c.durationMinutes ≤ 1470) && c.instrument.valid && c.remainingAnnexRequirementsMet

/-- Art. 2(3)-(4), Annex I point 4. In category 1 the area is that of the free liquid
meniscus under the prescribed filling rules. For a fitted lid use the vessel's basis alone. -/
inductive Reference where
  | areaMm2 (area : Nat)
  | volumeMicrolitres (volume : Nat)
  deriving DecidableEq, Repr

/-- Art. 2(3)-(4). Conversion from ng/mm² to µg/dm² multiplies by 10; from ng/µL to
µg/L by 1000. A missing positive basis or a unit mismatch cannot establish compliance. -/
def Reference.factor : Reference → Category → Option Rat
  | .areaMm2 a, .flat => if a = 0 then none else some (10 / (a : Rat))
  | .volumeMicrolitres v, .otherFillable | .volumeMicrolitres v, .cookingOrLargeStorage =>
      if v = 0 then none else some (1000 / (v : Rat))
  | _, _ => none

/-- Art. 2(3). A fitted ceramic lid entails a separate, valid determination on its inner
surface under the same conditions. A missing lid result cannot be replaced with zero. -/
inductive LidTest where
  | noFittedCeramicLid
  | fitted (innerSurfaceNg : Metals Nat) (separateUnderSameConditions : Bool)
  | fittedButUntested
  deriving Repr

/-- Art. 2(3), (5). Whether the specimen includes a fitted ceramic lid. -/
def LidTest.hasCeramicLid : LidTest → Bool
  | .noFittedCeramicLid => false
  | _ => true

/-- Art. 2(5). Canonical identifiers for the four characteristics that must match.
Dimensions include the relevant measurements of the article and any fitted lid. -/
structure Design where
  shape : String
  dimensions : String
  decoration : String
  glaze : String
  deriving DecidableEq, Repr

/-- Art. 2(2)-(5). Evidence for one physical specimen. Each comparison specimen is from
the same intended use and category as the initial specimen. -/
structure Specimen where
  id : Nat
  design : Design
  bodyNg : Metals Nat
  lid : LidTest
  vesselReference : Reference
  conditions : Conditions
  deriving Repr

/-- Art. 2(3)-(4). Sum the masses for the vessel and its ceramic lid before dividing by the
basis of the vessel. An invalid test yields no determination for either metal. -/
def Specimen.rates (s : Specimen) (c : Category) : Option (Metals Rat) := do
  guard s.conditions.valid
  let factor ← s.vesselReference.factor c
  let lid ← match s.lid with
    | .noFittedCeramicLid => some (⟨0, 0⟩ : Metals Nat)
    | .fitted m true => some m
    | _ => none
  return ⟨(s.bodyNg.lead + lid.lead : Nat) * factor,
    (s.bodyNg.cadmium + lid.cadmium : Nat) * factor⟩

/-- Art. 2(4)-(5). Each metal is compared independently at a multiple of its own limit. -/
def Metals.within (r limits : Metals Rat) (multiple : Rat) : Bool :=
  decide (r.lead ≤ multiple * limits.lead ∧ r.cadmium ≤ multiple * limits.cadmium)

/-- Art. 2(5). Sum of the individual normalized extraction levels, so different measured
reference quantities are never implicitly pooled or weighted. -/
def sumRates (rs : List (Metals Rat)) : Metals Rat :=
  rs.foldl (fun acc r => ⟨acc.lead + r.lead, acc.cadmium + r.cadmium⟩) ⟨0, 0⟩

/-- Art. 2(5). Complete set of other specimens tested in the retest. All must match, have
distinct physical IDs, pass the individual 150% limit, and collectively average at most
100% of each limit. The initial result counts towards neither their number nor their mean. -/
def retestPasses (c : Category) (first : Specimen) (others : List Specimen) : Bool :=
  decide (3 ≤ others.length) &&
    decide ((first.id :: others.map Specimen.id).Nodup) &&
    others.all (fun s => s.design == first.design && s.lid.hasCeramicLid == first.lid.hasCeramicLid) &&
    match others.mapM (fun s => s.rates c) with
    | none => false
    | some rates => rates.all (fun r => r.within c.limits (3/2)) &&
        (sumRates rates).within c.limits others.length

/-- Art. 2(4)-(5). A positive result is recognition under the migration rule; a negative
result means the submitted evidence does not establish it. -/
def migrationEstablished (c : Category) (first : Specimen) (others : List Specimen := []) : Bool :=
  match first.rates c with
  | none => false
  | some r => r.within c.limits 1 || (r.within c.limits (3/2) && retestPasses c first others)

/-- Art. 2(4)-(5). A valid result within the ordinary limits establishes compliance without
using any of the later tests. -/
theorem ordinary_limits_suffice (c : Category) (s : Specimen) (r : Metals Rat)
    (h : s.rates c = some r) (within : r.within c.limits 1 = true) (others : List Specimen) :
    migrationEstablished c s others = true := by
  simp [migrationEstablished, h, within]

/-- Art. 2(5). Additional tests cannot rescue an initial result above 150% on either metal. -/
theorem beyond_tolerance_not_established (c : Category) (s : Specimen) (r : Metals Rat)
    (h : s.rates c = some r) (above : r.within c.limits (3/2) = false)
    (others : List Specimen) :
    migrationEstablished c s others = false := by
  have noOrdinary : r.within c.limits 1 = false := by
    apply Bool.eq_false_iff.mpr
    intro within
    have both := of_decide_eq_true within
    have pb : (1 : Rat) * c.limits.lead ≤ (3/2) * c.limits.lead := by cases c <;> decide +kernel
    have cd : (1 : Rat) * c.limits.cadmium ≤ (3/2) * c.limits.cadmium := by cases c <;> decide +kernel
    have tolerated : r.within c.limits (3/2) = true :=
      decide_eq_true ⟨Rat.le_trans both.1 pb, Rat.le_trans both.2 cd⟩
    simp [above] at tolerated
  simp [migrationEstablished, h, above, noOrdinary]

/-- Art. 2(5). Two additional articles can never support the derogation. -/
theorem insufficient_retest (c : Category) (s : Specimen) (others : List Specimen)
    (h : others.length < 3) : retestPasses c s others = false := by
  simp [retestPasses, Nat.not_le_of_lt h]

/-- Arts. 1 and 2. The normal entry point checks scope and selects the category. `none`
means that no classification is supplied by this model. -/
def assessMigration (p : Product) (g : Geometry) (u : Use) (first : Specimen)
    (others : List Specimen := []) : Option Bool := do
  guard p.inScope
  let c ← category g u
  return migrationEstablished c first others

/-- Art. 2a(1). The issuer is the manufacturer (including a third-country manufacturer)
or a seller established in the Union. The importer may act as such a seller. -/
inductive Issuer where
  | manufacturer | unionSeller | other
  deriving DecidableEq, Repr

/-- Art. 2a(1), Annex III. Identifications include the required addresses where indicated.
`renewedAfterChange` refers to a declaration covering the changed production. -/
structure Declaration where
  issuer : Issuer
  manufacturerIdentifiedAndAddressed : Bool
  importerIdentifiedAndAddressed : Bool
  articleIdentified : Bool
  date : Date
  confirmsDirective : Bool
  confirmsFramework : Bool
  goodsEasilyIdentifiable : Bool
  renewedAfterChange : Bool
  deriving Repr

/-- Art. 2a(1), Annex III. Imported finished articles require the importer's details as well
as the manufacturer's. Renewal is triggered by a substantial production change affecting
migration. `migrationChanged` includes a change in the migration of either metal. -/
def Declaration.valid (d : Declaration) (imported substantialProductionChange migrationChanged :
    Bool) : Bool :=
  d.issuer != .other && d.manufacturerIdentifiedAndAddressed &&
    (!imported || d.importerIdentifiedAndAddressed) && d.articleIdentified &&
    decide d.date.Valid && d.confirmsDirective && d.confirmsFramework &&
    d.goodsEasilyIdentifiable &&
    (!(substantialProductionChange && migrationChanged) || d.renewedAfterChange)

/-- Art. 2a(1). Written declaration accompanying the goods at all marketing stages through
retail, while the article has not yet been in food contact. `some` records a written
declaration actually accompanying the goods; a supplier's untransmitted copy is insufficient. -/
def declarationDutyMet (p : Product) (marketingThroughRetail imported substantialChange
    migrationChanged : Bool) (accompanying : Option Declaration) : Bool :=
  !(p.inScope && marketingThroughRetail && !(p.item.inContact || p.previousFoodContact)) ||
    accompanying.any (fun d => d.valid imported substantialChange migrationChanged)

/-- Art. 2a(2). The evidence must demonstrate compliance and contain the analysis results,
test conditions and the laboratory's name and address. The supplier is the manufacturer or
the importer into the EU; a retail declaration alone is insufficient. -/
structure Documentation where
  madeAvailableByManufacturerOrEUImporter : Bool
  demonstratesCompliance : Bool
  analysisResults : Bool
  testConditions : Bool
  laboratoryName : Bool
  laboratoryAddress : Bool
  deriving Repr

/-- Art. 2a(2). The authority request applies independently of the retail or prior-contact
conditions governing the accompanying declaration under Art. 2a(1). -/
def authorityRequestMet (p : Product) (nationalCompetentAuthorityRequests : Bool)
    (provided : Option Documentation) : Bool :=
  !(p.inScope && nationalCompetentAuthorityRequests) || provided.any (fun d =>
    d.madeAvailableByManufacturerOrEUImporter && d.demonstratesCompliance && d.analysisResults &&
      d.testConditions && d.laboratoryName && d.laboratoryAddress)

/-- Art. 3. Part of the Annexes to which the proposed scientific or technical update relates. -/
inductive AnnexPart where
  | simulant | testConditions | filling | surfaceArea | analyticalMethods | declaration
  deriving DecidableEq, Repr

/-- Art. 3. Scope of the technical amendment clause in the Directive itself. It excludes
Annex I sections 1 and 2. The subsequent framework in Regulation 1935/2004, Art. 5(2),
also makes provision for amendment of existing specific directives; the adopted 2005
amendment cites that framework. -/
def technicalClauseApplies (part : AnnexPart) (scientificOrTechnicalDevelopment : Bool) : Bool :=
  scientificOrTechnicalDevelopment && part != .simulant && part != .testConditions

/-- Art. 3. For an update within that clause the original text cross-referenced Art. 10
of Directive 76/893/EEC. The present framework for Commission amendments of existing
specific directives is Regulation 1935/2004, Arts. 5(2) and 23(4). The result identifies
the procedure for an update under the clause and leaves other legislative bases open. -/
def technicalUpdateProcedure (part : AnnexPart) (scientificOrTechnicalDevelopment : Bool) :
    Option FoodContactMaterials.Procedure :=
  if technicalClauseApplies part scientificOrTechnicalDevelopment then
    some FoodContactMaterials.existingDirectiveAmendmentProcedure
  else none

/-- Art. 4(1)-(2). The historical three-year period ran from notification on 17 October 1984.
These are tasks of the EU institutions; they do not themselves set a lip/rim migration limit. -/
def institutionalReviewPeriod : Date × Reg1182_71.Period := (⟨1984, 10, 17⟩, .years 3)

/-- Art. 4(1)-(2). Art. 100 Treaty procedure for the Council's two determinations. Commission
re-examination uses toxicological and technological evidence, aiming to reduce the migration
limits and reviewing the lighting conditions. A proposal is conditional on appropriateness. -/
structure InstitutionalReview where
  councilSetMouthContactLimitsUnderTreatyProcedure : Bool
  councilSetCheckingMethodsUnderTreatyProcedure : Bool
  commissionReexaminedLimitsAndLightingOnRequiredBasis : Bool
  proposalAppropriate : Bool
  proposalSubmittedToCouncil : Bool
  deriving Repr

/-- Art. 4(1)-(2). Completion within the institutional period, using the applicable holiday
calendar under Regulation 1182/71, Art. 3. `completed` is the date the last required task
was completed. -/
def InstitutionalReview.onTime (r : InstitutionalReview) (completed : Date)
    (holidays : List Date) : Bool :=
  decide (completed.Valid ∧ institutionalReviewPeriod.1.toDays ≤ completed.toDays ∧
    completed.toDays ≤ Reg1182_71.periodEnd holidays institutionalReviewPeriod.1
      institutionalReviewPeriod.2) &&
    r.councilSetMouthContactLimitsUnderTreatyProcedure &&
    r.councilSetCheckingMethodsUnderTreatyProcedure &&
    r.commissionReexaminedLimitsAndLightingOnRequiredBasis &&
    (!r.proposalAppropriate || r.proposalSubmittedToCouncil)

/-- Art. 5(1)-(2) and Art. 6. The addressees are the Member States. Due implementation
requires changing national law if necessary and immediately informing the Commission of
any such amendment. National bans on manufacture of non-compliant ware are permitted,
including before the market ban. -/
structure NationalImplementation where
  changeNecessary : Bool
  nationalLawAmended : Bool
  commissionNotifiedForthwith : Bool
  deriving Repr

/-- Art. 5(1). The amendment/notification duty, distinct from the two market effects. -/
def NationalImplementation.amendmentDutyMet (n : NationalImplementation) : Bool :=
  (!n.changeNecessary || n.nationalLawAmended) &&
    (!n.nationalLawAmended || n.commissionNotifiedForthwith)

/-- Art. 5(1)-(2). Minimum EU market effects, by activity. The permissive result grants a
State the option to prohibit; it says nothing about whether it exercised that option. -/
inductive MarketAction where
  | trade | placingOnMarket | useOfArticle | manufacture | importIntoUnion
  deriving DecidableEq, Repr

/-- Art. 5(1)-(2). Direction to the Member State from the specified provision. -/
inductive Direction where
  | mustAllow | mustProhibit | mayProhibit | noSpecificDirection
  deriving DecidableEq, Repr

/-- Art. 5(1)-(2). Original harmonisation milestones (EUR-Lex document 31984L0500,
dates of transposition): complying trade at three years and non-complying placing on
the market at five years. `complies` is assessed against the then-applicable provisions.
Placing on the market of conforming articles is a form of trade. -/
def originalMarketDirection (onDate : Date) (action : MarketAction) (complies : Bool) : Direction :=
  if !decide onDate.Valid || onDate.toDays < (⟨1984, 10, 17⟩ : Date).toDays then
    .noSpecificDirection
  else if complies && (action == .trade || action == .placingOnMarket) &&
      (⟨1987, 10, 17⟩ : Date).toDays ≤ onDate.toDays then .mustAllow
  else if !complies && action == .placingOnMarket &&
      (⟨1989, 10, 17⟩ : Date).toDays ≤ onDate.toDays then .mustProhibit
  else if !complies && action == .manufacture then .mayProhibit
  else .noSpecificDirection

/-- Art. 2a and amending Directive 2005/31/EC, Art. 2(1)(a)-(b). Separate effects of the
2005 changes: trade and use must be permitted for compliant articles from 20 May 2006;
manufacture and import of non-compliant articles must be prohibited from 20 May 2007.
This computes only the directions added by the amendment. -/
def amendedMarketDirection (onDate : Date) (action : MarketAction) (complies : Bool) : Direction :=
  if !decide onDate.Valid then .noSpecificDirection
  else if complies && (action == .trade || action == .placingOnMarket || action == .useOfArticle) &&
      (⟨2006, 5, 20⟩ : Date).toDays ≤ onDate.toDays then .mustAllow
  else if !complies && (action == .manufacture || action == .importIntoUnion) &&
      (⟨2007, 5, 20⟩ : Date).toDays ≤ onDate.toDays then .mustProhibit
  else .noSpecificDirection

/-- Art. 6. This Directive is addressed to the Member States. -/
def addressees : String := "Member States"

end EuLaw.Food.CeramicArticles
