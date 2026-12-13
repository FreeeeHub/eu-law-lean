import EuLawLean.Food.FoodContactMaterials

/-!
# Active and intelligent food-contact materials and articles

Commission Regulation (EC) No 450/2009, OJ L 135, 30.5.2009, p. 3,
<https://eur-lex.europa.eu/eli/reg/2009/450/oj/eng>. Original English text on CELLAR,
checked on 13 December 2026. Corrigenda 32009R0450R(01), (02), (03) concern the German,
Slovenian and Latvian versions respectively. No English consolidation or amendment identified.

The Commission's public register of valid applications explicitly disclaims authorisation.
No applicable Union list for this Regulation was identified. The Commission still describes
its establishment as prospective. `currentList` selects the transitional regime; an explicit
future date permits testing the conditional legal regime without inventing a list or a date.
<https://food.ec.europa.eu/food-safety/chemical-safety/food-contact-materials/legislation_en>
<https://food.ec.europa.eu/system/files/2019-08/cs_fcm_legis_active-intelligent_register.pdf>.

The framework rules are reused from Regulation 1935/2004. The law governing food, national
composition rules, classification of a component, grouping of related substances, and the
scientific findings supporting a measurement are inputs. This is a Union marketing assessment.
The Commission's ongoing review of food-contact legislation is not treated as adopted law.
-/

namespace EuLaw.Food.ActiveFoodContact

open EuLaw.Time
open EuLaw.Time.Reg1182_71 (periodEndDate)
open EuLaw.Food.FoodContactMaterials (Design Item MarketActivity Migration)

def publication : Date := ⟨2009, 5, 30⟩

/-- Art. 14: twentieth day following publication; Art. 11(3) already applies on this day. -/
def entryIntoForce : Date := publication.addDays 20

/-- Art. 14: Art. 4(f), Art. 11(1),(2) and Chapter IV apply from this separate fixed date. -/
def labelAndDeclarationStart : Date := ⟨2009, 12, 19⟩

/-- Art. 5 and Art. 14: the public register is not a list application date. -/
def currentList : Option Date := none

def listApplies (effective : Option Date) (day : Date) : Bool :=
  day.Valid && effective.any (fun d => decide (d.Valid ∧ entryIntoForce ≤ d ∧ d ≤ day))

/-- Art. 1, Art. 2 and Art. 3(a),(b). A sachet and an integrated component can both confer
    the function. Passive carrier rules still apply. Screening for a finished material uses
    the parent Regulation's food-contact and placing-on-market definitions, including gifts. -/
def inScope (day : Date) (withinUnion : Bool) (item : Item) (design : Design)
    (activity : MarketActivity) (free : Bool) : Bool :=
  day.Valid && decide (entryIntoForce ≤ day) && withinUnion && FoodContactMaterials.inScope item &&
    (design.isActive || design.isIntelligent) && FoodContactMaterials.isPlacingOnMarket activity free

/-- Art. 3(c): combinations and products of in situ reactions conferring the function are
    included. Purely passive material is governed by its own applicable rules. -/
inductive Origin where | individual | combination | inSituReaction | passiveCarrier
  deriving DecidableEq, Repr

def isComponent (origin : Origin) (causesFunction : Bool) : Bool :=
  origin != .passiveCarrier && causesFunction

/-- Art. 3(d), Art. 5(2)(c). Direct contact with the food's surrounding environment is
    enough to exclude this derogation. The layered barrier must ensure overall compliance. -/
structure Separation where
  touchesFood : Bool
  touchesFoodEnvironment : Bool
  layers : Nat
  ensuresCompliance : Bool
  deriving Repr

def Separation.functional (s : Separation) : Bool := s.layers > 0 && s.ensuresCompliance

def Separation.eligible (s : Separation) : Bool :=
  !s.touchesFood && !s.touchesFoodEnvironment && s.functional

/-- Art. 5(2)(c)(i),(ii). Exclusions relate only to the unlisted-barrier route: statutory
    CMR classifications and deliberately engineered particle size with significantly different
    functional physical and chemical properties. No numerical particle-size cut-off is given. -/
structure ExcludedClasses where
  cmrUnderCLPCriteria : Bool
  deliberatelyEngineeredParticleSize : Bool
  significantlyDifferentFunctionalProperties : Bool
  deriving Repr

def ExcludedClasses.barred (x : ExcludedClasses) : Bool :=
  x.cmrUnderCLPCriteria || (x.deliberatelyEngineeredParticleSize && x.significantlyDifferentFunctionalProperties)

/-- Art. 10(1),(2): the inclusive 0.01 mg/kg food ceiling is 10 micrograms per kilogram of
    food. Exact rational readings distinguish a true exceedance from rounding to the limit. -/
def migrationLimit : Rat := 10

/-- Art. 10(1),(2): separate non-overlapping contributions to the measured concentration
    from ordinary transfer and possible set-off. A group identifier is the established
    structural AND toxicological group, or its own singleton for an unrelated substance. -/
structure Reading where
  substance : String
  group : String
  migration : Rat
  setOff : Rat
  deriving Repr

structure Measurements where
  /-- All relevant members of each group, including possible set-off contributions. -/
  complete : Bool
  statisticallyCertain : Bool
  prescribedMethod : Bool
  readings : List Reading
  deriving Repr

def Measurements.groupAmount (m : Measurements) (group : String) : Rat :=
  ((m.readings.filter (fun r => r.group == group)).map (fun r => r.migration + r.setOff)).sum

/-- Art. 10: identify the assessed substance and add the entire group's concentration.
    The method cross-reference to 882/2004 Art. 11 is read with 2017/625 Arts. 34, 146
    and Annex V. A missing measurement or an invalid allocation cannot establish compliance. -/
def Measurements.withinLimit (m : Measurements) (substance : String) : Bool :=
  m.complete && m.statisticallyCertain && m.prescribedMethod &&
    decide (m.readings.map Reading.substance).Nodup &&
    m.readings.all (fun r => decide (0 ≤ r.migration ∧ 0 ≤ r.setOff)) &&
    m.readings.any (fun r => r.substance == substance && decide (m.groupAmount r.group ≤ migrationLimit))

/-- Art. 3(e),(f), Art. 5(2)(a),(b), Art. 9(1). A released active substance is intended
    to be released from a releasing active material and to fulfil a purpose in the food.
    The immobilised/grafted route requires food legislation to cover the substance and the
    technique to give a technological effect in the food. An absorber as such is not released. -/
inductive Use where
  | released (fromReleasingActive intendedToRelease purposeInFood : Bool)
  | incorporated (foodLawCovers addedToActiveMaterialBySuchTechnique technologicalEffectInFood : Bool)
  | other
  deriving Repr

def Use.releasedActive : Use → Bool
  | .released a b c => a && b && c
  | _ => false

def Use.article9 (u : Use) : Bool :=
  u.releasedActive || match u with
    | .incorporated a b c => a && b && c
    | _ => false

/-- Art. 9(1),(3) and Art. 14, last transitional paragraph. Whether the use satisfies all
    applicable food provisions and the framework/implementing measures is separately assessed.
    In the specific-limit derogation national food rules supply the standard if Union food
    provisions are absent. -/
structure FoodLaw where
  allRelevantUnionAndNationalFoodRules : Bool
  frameworkAndApplicableImplementingMeasures : Bool
  unionFoodProvisionsExist : Bool
  unionFoodProvisionsMet : Bool
  nationalFoodProvisionsMet : Bool
  deriving Repr

def FoodLaw.complies (f : FoodLaw) : Bool :=
  f.allRelevantUnionAndNationalFoodRules && f.frameworkAndApplicableImplementingMeasures &&
    (if f.unionFoodProvisionsExist then f.unionFoodProvisionsMet else f.nationalFoodProvisionsMet)

/-- Art. 9(2): in an overall migration measurement for a specific Union measure, subtract
    only the released active amount. The two values use the same units. No invented overall
    limit is imposed where none exists. Contradictory inputs cannot reduce the total. -/
def overallMigration (specificUnionOML : Bool) (total releasedAmount : Rat) : Option Rat := do
  guard specificUnionOML
  guard (0 ≤ releasedAmount && releasedAmount ≤ total)
  return total - releasedAmount

/-- Art. 9(3). A specific restriction on the contact material may be exceeded only on
    the released-active route under the specified food law, preserving 1935/2004 Art. 4(1),(3).
    Statutory permission to exceed this particular restriction does not prove general safety. -/
def specificRestriction (u : Use) (f : FoodLaw) (frameworkChangeAndNoMisleadingEffect : Bool)
    (amount limit : Rat) : Bool :=
  decide (0 ≤ amount ∧ 0 ≤ limit) && (decide (amount ≤ limit) ||
    (u.releasedActive && f.complies && frameworkChangeAndNoMisleadingEffect))

/-- Art. 5, Art. 9, Art. 10 and Art. 14. These facts concern one substance in the active or
    intelligent component. A listed use must satisfy the authorisation's actual restrictions.
    `barrierUse` identifies a substance relying on the unlisted functional-barrier route,
    including in the transitional assessment under Art. 10 (recital 14). -/
structure Substance where
  id : String
  use : Use
  listedForThisUse : Bool
  barrierUse : Bool
  separation : Separation
  classes : ExcludedClasses
  foodLaw : FoodLaw
  /-- Art. 14: national provisions on composition in force for this use are satisfied. -/
  nationalCompositionMet : Bool
  /-- Art. 14: for a released substance, food-law authorisation during the transition. -/
  transitionalReleaseAuthorised : Bool
  /-- Amount measured and specific material restriction in the same units, when applicable. -/
  specificLimitCheck : Option (Rat × Rat) := none
  deriving Repr

def Substance.composition (s : Substance) (day : Date) (listDate : Option Date)
    (measurements : Measurements) : Bool :=
  let foodUse := s.use.article9
  let barrierCompliant := s.separation.eligible && measurements.withinLimit s.id
  let listInForce := listApplies listDate day
  let needsBarrierCheck := s.barrierUse ||
    (s.separation.eligible && !foodUse && !(listInForce && s.listedForThisUse))
  let common := (!foodUse || s.foodLaw.complies) && (!needsBarrierCheck || barrierCompliant)
  if listInForce then
    common && (s.listedForThisUse || foodUse ||
      (barrierCompliant && !s.classes.barred))
  else
    common && s.nationalCompositionMet &&
      (!s.use.releasedActive || s.transitionalReleaseAuthorised)

/-- Art. 6: Art. 3 and applicable Art. 4 of the framework Regulation must be satisfied
    for the intended conditions of use of the final material. A scientific evaluation
    or inclusion in the application register is not itself a Commission authorisation. -/
def eligibleForList (design : Design) (migration : Migration) (adequatelyDemonstrated : Bool)
    (intendedLabelling : FoodContactMaterials.ActiveLabel) : Bool :=
  FoodContactMaterials.authorisable adequatelyDemonstrated design migration &&
    FoodContactMaterials.activeLabelOk design intendedLabelling

/-- Art. 7: identity, function and reference number are mandatory for every entry;
    conditions for substance/component, substance restrictions/specifications and final
    material conditions are included when necessary. -/
structure ListEntry where
  identity : Bool
  functionIdentified : Bool
  referenceNumber : Bool
  conditionsNecessary : Bool
  conditionsIncluded : Bool
  restrictionsNecessary : Bool
  restrictionsIncluded : Bool
  finalUseConditionsNecessary : Bool
  finalUseConditionsIncluded : Bool
  deriving Repr

def ListEntry.complete (e : ListEntry) : Bool :=
  e.identity && e.functionIdentified && e.referenceNumber && (!e.conditionsNecessary || e.conditionsIncluded) &&
    (!e.restrictionsNecessary || e.restrictionsIncluded) && (!e.finalUseConditionsNecessary || e.finalUseConditionsIncluded)

/-- Art. 8(2): deadline for EFSA guidance is six months from publication. EFSA published
    on 14 August 2009, <https://www.efsa.europa.eu/en/press/news/090814>. -/
def guidelinesDue (holidays : List Date) : Date := periodEndDate holidays publication (.months 6)

def guidancePublished : Date := ⟨2009, 8, 14⟩

/-- Art. 8(2): eighteen months after actual publication of the guidance. The Commission
    confirms initial applications received before 15 February 2011 in its published register. -/
def initialDeadline : Date := periodEndDate [] guidancePublished (.months 18)

/-- Art. 8(1)-(3),(5). Initial Art. 9 applications submitted by the deadline; the register
    contains valid applications. Missing supplementary data after EFSA's deadline invalidates
    the application and excludes evaluation. Outstanding, not yet overdue requests do not
    themselves retrospectively invalidate an accepted application. -/
structure Application where
  submitted : Date
  frameworkFile : FoodContactMaterials.Application
  validlyAccepted : Bool
  failedSupplementaryDeadline : Bool
  opinionDelivered : Bool
  deriving Repr

def Application.inRegister (a : Application) : Bool :=
  a.submitted.Valid && decide (entryIntoForce ≤ a.submitted ∧ a.submitted ≤ initialDeadline) &&
    a.frameworkFile.valid && a.validlyAccepted && !a.failedSupplementaryDeadline

/-- Art. 8(3),(4),(6): the public register is based on all valid initial applications;
    adoption waits for EFSA opinions on all of them and the Commission's 1935/2004
    Arts. 10 and 11 procedure. The data must include every initial file. -/
def initialAdoptionPermitted (files : List Application) (publicRegisterComplete
    frameworkOpinionAndCommissionProcedure : Bool) : Bool :=
  publicRegisterComplete && frameworkOpinionAndCommissionProcedure &&
    files.all (fun a => !a.inRegister || a.opinionDelivered)

/-- Art. 8(7): later additions follow the ordinary application, opinion and authorisation
    procedure of Arts. 9, 10 and 11 of the framework act, outside the initial intake. -/
def subsequentAddition (frameworkApplication opinionProcedure commissionAuthorisation : Bool) : Bool :=
  frameworkApplication && opinionProcedure && commissionAuthorisation

/-- Art. 11(1),(2), Annex I: for a non-edible part perceived as edible, both the words and,
    whenever technically possible, the prescribed symbol must appear. Size is the font size
    of printed characters, in exact millimetres. -/
structure PartLabel where
  nonEdible : Bool
  perceivedAsEdible : Bool
  doNotEatWords : Bool
  symbolTechnicallyPossible : Bool
  annexISymbol : Bool
  conspicuousLegibleIndelible : Bool
  fontMM : Rat
  compliesWithFrameworkArticle15 : Bool
  deriving Repr

def PartLabel.conforms (l : PartLabel) : Bool :=
  !(l.nonEdible && l.perceivedAsEdible) ||
    (l.doNotEatWords && (!l.symbolTechnicallyPossible || l.annexISymbol) &&
      l.conspicuousLegibleIndelible && decide (3 ≤ l.fontMM) && l.compliesWithFrameworkArticle15)

/-- Art. 11(3): ingredient status follows the released substance, even before the separate
    warning commencement. Read Directive 2000/13/EC with 1169/2011 Art. 53 and Art. 2(2)(f).
    Further ingredient-list exceptions or particulars are determined under applicable food law. -/
def ingredientTreatment (substances : List Substance) (observed : Bool) : Bool :=
  !substances.any (fun s => s.use.releasedActive) || observed

/-- Art. 14: the stock derogation concerns material labelled under framework Art. 4(5)
    before 19 December 2009. The units concerned must still be in that stock. -/
structure OldStock where
  labelled : Date
  metFrameworkArticle4_5 : Bool
  stockRemaining : Bool
  deriving Repr

def OldStock.qualifies (s : OldStock) (day : Date) : Bool :=
  s.labelled.Valid && day.Valid && decide (s.labelled ≤ day ∧ s.labelled < labelAndDeclarationStart) &&
    s.metFrameworkArticle4_5 && s.stockRemaining

/-- Art. 11 and Art. 14: grandfathering the warning does not remove ingredient treatment,
    other framework rules or the separate written declaration when supplying businesses. -/
def warningsMet (day : Date) (parts : List PartLabel) (oldStock : Option OldStock)
    (nationalLabellingMet : Bool) : Bool :=
  if day < labelAndDeclarationStart then nationalLabellingMet
  else oldStock.any (fun s => s.qualifies day) || parts.all PartLabel.conforms

/-- Art. 12 covers both empty and food-filled finished articles, components and the raw
    substances intended for making them. Art. 13 has a narrower documentary scope. -/
inductive Supply where | material | component | substanceForComponent | unrelated
  deriving DecidableEq, Repr

/-- Art. 12(1),(2) and Annex II points 1-10. Each conditional information flag denotes all
    applicable particulars: restrictions, food purity criteria, name/quantity of released
    substances; suitable material groups, effective conditions of use; food types, time,
    temperature and area-to-volume ratio. An easily identifiable written document accompanies
    the goods at all marketing stages except point of sale to the final consumer. -/
structure Declaration where
  supplyReference : String
  operatorIssuedInWriting : Bool
  issuerIdentityAndAddress : Bool
  manufacturerOrImporterIdentityAndAddress : Bool
  identifiableArticleComponentOrSubstance : Bool
  dated : Date
  confirmsThisFrameworkAndSpecificMeasures : Bool
  restrictionsPurityReleaseInformation : Bool
  suitabilityEffectivenessInformation : Bool
  componentUseSpecifications : Bool
  materialUseSpecifications : Bool
  confirmsArticle10 : Bool
  deriving Repr

def Declaration.complete (d : Declaration) (day : Date) (usesFunctionalBarrier : Bool) : Bool :=
  d.operatorIssuedInWriting && d.issuerIdentityAndAddress && d.manufacturerOrImporterIdentityAndAddress &&
    d.identifiableArticleComponentOrSubstance && d.dated.Valid && day.Valid && decide (d.dated ≤ day) &&
    d.confirmsThisFrameworkAndSpecificMeasures && d.restrictionsPurityReleaseInformation &&
    d.suitabilityEffectivenessInformation && d.componentUseSpecifications && d.materialUseSpecifications &&
    (!usesFunctionalBarrier || d.confirmsArticle10)

/-- Annex II, final paragraph. Renew when a substantial production change changes migration,
    or when new scientific data are available. Triggers are evidence since the declaration. -/
def renewalRequired (substantialProductionChange migrationChanged newScientificData : Bool) : Bool :=
  (substantialProductionChange && migrationChanged) || newScientificData

def declarationMet (day : Date) (product : Supply) (reference : String) (pointOfSaleToFinalConsumer usesBarrier : Bool)
    (accompanying : Option Declaration) (renewalOutstanding nationalDeclarationMet : Bool) : Bool :=
  if product == .unrelated then true
  else if day < labelAndDeclarationStart then nationalDeclarationMet
  else pointOfSaleToFinalConsumer ||
    (accompanying.any (fun d => d.supplyReference == reference && d.complete day usesBarrier) && !renewalOutstanding)

/-- Art. 13 and Art. 14: appropriate supporting material is available to national authorities
    on request for finished articles and components. Evidence of safety or reasoning showing
    compliance accompanies evidence of suitability, effectiveness and tests/calculations/analysis.
    Art. 13 does not extend its own request duty to a raw substance as such. -/
def supportingDocuments (day : Date) (product : Supply) (requestedByNationalAuthority
    madeAvailable suitabilityAndEffectiveness conditionsAndResults safetyEvidenceOrReasoning : Bool) : Bool :=
  decide (day < labelAndDeclarationStart) || !(product == .material || product == .component) ||
    !requestedByNationalAuthority ||
    (madeAvailable && suitabilityAndEffectiveness && conditionsAndResults && safetyEvidenceOrReasoning)

/-- Art. 9(2): measurements for an applicable specific Union overall migration limit,
    all in the same units. Only identified released active amounts may be deducted.
    The activity of the component as an absorber or an indicator cannot justify deduction. -/
structure OverallLimit where
  measuredTotal : Rat
  limit : Rat
  /-- One record for each released active substance, including zero transfer; other named
      contributions may also be reported. All are included in measuredTotal. -/
  componentAmounts : List (String × Rat)
  deriving Repr

def OverallLimit.complies (o : OverallLimit) (substances : List Substance) : Bool :=
  let ids := o.componentAmounts.map Prod.fst
  let released := o.componentAmounts.filter (fun r =>
    substances.any (fun s => s.id == r.1 && s.use.releasedActive))
  decide (0 ≤ o.limit) && decide ids.Nodup &&
    o.componentAmounts.all (fun r => decide (0 ≤ r.2) && substances.any (fun s => s.id == r.1)) &&
    substances.all (fun s => !s.use.releasedActive || ids.contains s.id) &&
    decide ((o.componentAmounts.map Prod.snd).sum ≤ o.measuredTotal) &&
    (overallMigration true o.measuredTotal (released.map Prod.snd).sum).any
      (fun net => decide (net ≤ o.limit))

/-- Arts. 1-4 and Art. 14: facts for a finished article. The item gives actual food-contact
    status, also used to assess the applicable framework labelling duties. All substances
    responsible for the function, including relevant reaction products, are in the roster. -/
structure Article where
  reference : String
  item : Item
  design : Design
  migration : Migration
  suitableAndEffective : Bool
  passiveMaterialRequirementsMet : Bool
  frameworkNatureMarked : Bool
  frameworkNonEdiblePartsIdentified : Bool
  frameworkPermittedUsesAndReleasedSubstances : Bool
  substances : List Substance
  partWarnings : List PartLabel
  oldStock : Option OldStock := none
  overallLimit : Option OverallLimit := none
  deriving Repr

inductive Assessment where
  | outside | frameworkOrFitnessFailure | compositionFailure | labellingFailure
  | declarationFailure | mayPlace
  deriving DecidableEq, Repr

/-- Art. 4, Arts. 9-12, Art. 14. Assess placing a finished article on the Union market.
    All applicable limits and applicable food provisions are cumulative. Supporting records
    under Art. 13 can subsequently be requested. Even a retail unit is subject to labelling.
    For an upstream component or substance on its own, use the separate Art. 12 assessment. -/
def assess (a : Article) (day : Date) (unionMarket : Bool) (activity : MarketActivity)
    (free : Bool) (listDate : Option Date) (measurements : Measurements)
    (atFinalConsumerSale ingredientRulesMet nationalLabelMet nationalDocMet : Bool)
    (doc : Option Declaration) (renewalOutstanding : Bool) : Assessment := Id.run do
  if !inScope day unionMarket a.item a.design activity free then return .outside
  let safe := FoodContactMaterials.compliesArts3And4 a.design a.migration
  if !safe || !a.suitableAndEffective || !a.passiveMaterialRequirementsMet then return .frameworkOrFitnessFailure
  if a.substances.isEmpty || !(decide (a.substances.map Substance.id).Nodup) ||
      !a.substances.all (fun s => (!s.use.article9 || a.design.isActive) &&
        s.composition day listDate measurements &&
        s.specificLimitCheck.all (fun q => specificRestriction s.use s.foodLaw safe q.1 q.2)) ||
      !a.overallLimit.all (fun limit => limit.complies a.substances) then
    return .compositionFailure
  let frameworkLabel := FoodContactMaterials.activeLabelOk a.design
    ⟨a.frameworkNatureMarked, a.item.inContact, a.frameworkNonEdiblePartsIdentified⟩
  let useInformation := a.item.inContact || !a.design.isActive || a.frameworkPermittedUsesAndReleasedSubstances
  if !frameworkLabel || !useInformation || !ingredientTreatment a.substances ingredientRulesMet ||
      !warningsMet day a.partWarnings a.oldStock nationalLabelMet then return .labellingFailure
  let hasBarrier := a.substances.any (fun s => s.separation.functional)
  if !declarationMet day .material a.reference atFinalConsumerSale hasBarrier doc renewalOutstanding nationalDocMet then
    return .declarationFailure
  return .mayPlace

/-- Art. 14: without an applicable Union list, even a substance identified for a hypothetical
    listed use cannot overcome noncompliance with national composition rules. -/
theorem national_failure_during_transition (s : Substance) (day : Date) (m : Measurements)
    (h : s.nationalCompositionMet = false) : s.composition day none m = false := by
  simp [Substance.composition, listApplies, h]

/-- Art. 10(2): an individual measurement below the ceiling cannot establish conformity
    when its entire related group exceeds the ceiling, including set-off contributions. -/
theorem group_excess_prevents_conformity (m : Measurements) (id : String)
    (excess : ∀ r ∈ m.readings, r.substance = id → migrationLimit < m.groupAmount r.group) :
    m.withinLimit id = false := by
  apply Bool.eq_false_iff.mpr
  intro h
  have found := (Bool.and_eq_true_iff.mp h).2
  obtain ⟨r, mem, hit⟩ := List.any_eq_true.mp found
  have hr := Bool.and_eq_true_iff.mp hit
  exact (Rat.not_le.mpr (excess r mem (beq_iff_eq.mp hr.1))) (of_decide_eq_true hr.2)

/-- Art. 9(3): a bound in a material-specific measure cannot be exceeded via the exemption
    for a grafted substance that is not a released active substance. -/
theorem no_release_no_excess (u : Use) (f : FoodLaw) (safe : Bool) (amount limit : Rat)
    (nr : u.releasedActive = false) (excess : limit < amount) :
    specificRestriction u f safe amount limit = false := by
  simp [specificRestriction, nr, Rat.not_le.mpr excess]

/-- Art. 11(1): technical impossibility excuses at most the symbol. The printed warning
    remains necessary for a non-edible part perceived as edible. -/
theorem words_always_needed (p : PartLabel) (ne : p.nonEdible = true)
    (looks : p.perceivedAsEdible = true) (missing : p.doNotEatWords = false) :
    p.conforms = false := by simp [PartLabel.conforms, ne, looks, missing]

/-- Art. 12 and Annex II(10): a required written declaration cannot be established by a
    document omitting confirmation of Art. 10 compliance when a functional barrier is used. -/
theorem barrier_confirmation_required (d : Declaration) (day : Date) (h : d.confirmsArticle10 = false) :
    d.complete day true = false := by simp [Declaration.complete, h]

end EuLaw.Food.ActiveFoodContact
