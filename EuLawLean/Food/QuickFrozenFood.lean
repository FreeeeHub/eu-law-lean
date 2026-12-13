import EuLawLean.Institutions.Languages
import EuLawLean.Food.CommonAuthorisation
import EuLawLean.Time.Reg1182_71

/-!
# Quick-frozen foodstuffs for human consumption

Council Directive 89/108/EEC, OJ L 40, 11 February 1989, p. 34,
<https://eur-lex.europa.eu/eli/dir/1989/108/oj/eng>.
English consolidation 01989L0108-20130701,
<https://eur-lex.europa.eu/eli/dir/1989/108/2013-07-01/eng>.
Checked on 13 December 2026. The consolidation includes the Croatian designation
added by Directive 2013/20/EU. The notification date is in the note to Art. 13.

Temperature inputs are signed tenths of a degree Celsius. Use the warmest point
in the product at each relevant observation. The law requires compliance throughout.
A complete history and qualitative findings on stability, practice, packaging, timing,
freshness and suitability are inputs. Sampling and air temperature monitoring are
separate matters under Directive 92/2/EEC and Regulation 37/2005. Nothing here determines
food safety or compliance with agricultural, fisheries or veterinary hygiene legislation.

For Art. 8 the reference to Directive 79/112/EEC now leads through
[Directive 2000/13/EC, Art. 26](https://eur-lex.europa.eu/eli/dir/2000/13/oj/eng) to
[Regulation 1169/2011, Art. 53](https://eur-lex.europa.eu/eli/reg/2011/1169/oj/eng).
General food information compliance is supplied separately. For Arts. 4, 11 and 12,
[Regulation 182/2011, Art. 12](https://eur-lex.europa.eu/eli/reg/2011/182/oj/eng)
preserves Art. 5a of Decision 1999/468/EC for existing references.
-/

namespace EuLaw.Food.QuickFrozenFood

open EuLaw.Time EuLaw.Time.Reg1182_71

/-- Art. 13(1), note 7. Notification to the Member States, before publication. -/
def notification : Date := ⟨1989, 1, 10⟩

/-- Art. 13(1), first indent. Permit compliant trade within eighteen months. -/
def allowTradeBy (hol : List Date) : Date :=
  periodEndDate hol notification (.months 18)

/-- Art. 13(1), second indent. Prohibit non-compliant trade within twenty-four months. -/
def prohibitTradeBy (hol : List Date) : Date :=
  periodEndDate hol notification (.months 24)

/-- Art. 13(1). National action and prompt information to the Commission.
    Dates are those by which each trade rule was actually made effective. -/
def transposition (hol : List Date) (permitted prohibited : Date)
    (measuresTaken commissionInformedForthwith : Bool) : Bool :=
  measuresTaken && commissionInformedForthwith && permitted ≤ allowTradeBy hol &&
    prohibited ≤ prohibitTradeBy hol

/-- Art. 5(3) and Art. 13(2). The two eight-year options have the same endpoints,
    inclusive at day precision. Their legal effects differ. -/
def inTransition (day : Date) : Bool :=
  notification ≤ day && day ≤ notification.addMonths (8 * 12)

/-- Art. 13(2). Only previously applicable cabinet laws may be retained. -/
def mayRetainCabinetLaw (day : Date) (appliedOnEntry : Bool) : Bool :=
  inTransition day && appliedOnEntry

/-- Art. 13(2). Where the option is used, give the Commission the reasons. -/
def retentionCompliant (day : Date) (appliedOnEntry informed reasonsGiven : Bool) : Bool :=
  mayRetainCabinetLaw day appliedOnEntry && informed && reasonsGiven

/-- Art. 14. The addressees of the transposition obligations. -/
def addressees : String := "Member States"

/-! ## Art. 5. Limits after thermal stabilisation -/

/-- Art. 5(1) to (3). Local distribution and display are specific regimes.
    The optional values denote the upward tolerance chosen by the State in tenths
    of a degree. There is no implicit six-degree allowance. -/
inductive Stage where
  | storage
  | transport (brief : Bool)
  | localDelivery (goodPractice : Bool) (nationalTolerance : Option Nat)
  | cabinet (goodPractice : Bool) (nationalTolerance : Option Nat)
  deriving Repr

/-- Art. 5(2) and (3). Limit a national extension to its authorised range.
    A choice above six degrees cannot itself satisfy the national rule below.
    Existing three-degree protection remains if there is no extension. -/
def permittedRise (goodPractice extensionAvailable : Bool) (chosen : Option Nat) : Nat :=
  if !goodPractice then 0
  else if extensionAvailable then min 60 (max 30 (chosen.getD 30)) else 30

/-- Art. 5(1) to (3). A brief fluctuation in transport needs no national decision.
    The historic option in local distribution expired. The cabinet option did not.
    Apply the ordinary cabinet regime unless exercising Art. 13(2) below. -/
def Stage.tolerance (s : Stage) (day : Date) : Nat :=
  match s with
  | .storage => 0
  | .transport brief => if brief then 30 else 0
  | .localDelivery good choice => permittedRise good (inTransition day) choice
  | .cabinet good choice => permittedRise good true choice

/-- Art. 5(2)(b). A national extension beyond three degrees depends on rotation
    in the retail trade and entails informing the Commission of the measure and grounds.
    The State's reporting duties are distinct from the food operator's temperature test. -/
def cabinetExtension (rise : Nat) (rotationConsidered measureReported groundsReported : Bool) :
    Bool :=
  30 < rise && rise ≤ 60 && rotationConsidered && measureReported && groundsReported

/-- Art. 5(3). A national extension beyond three degrees for local distribution. -/
def localExtension (day : Date) (rise : Nat) : Bool :=
  inTransition day && 30 < rise && rise ≤ 60

/-- Art. 5(2). The Commission reviews technical developments and, where appropriate,
    makes proposals to the Council before 1 January 1993. -/
def reviewDuty (reviewed proposalAppropriate : Bool) (proposed : Option Date) : Bool :=
  reviewed && (!proposalAppropriate || proposed.any (fun d => d < (⟨1993, 1, 1⟩ : Date)))

/-- Art. 5. A product observation after stabilisation. Stable baseline operation
    includes return to temperature after a permitted short excursion. An optional
    finding under a retained national law concerns display cabinets only. -/
structure Observation where
  day : Date
  stage : Stage
  warmest : Int
  stableBaseline : Bool
  retainedLawResult : Option Bool := none
  deriving Repr

/-- Art. 5. The general regime checks the warmest point, not the ambient air or
    an average across the product. -/
def Observation.ordinary (o : Observation) : Bool :=
  o.stableBaseline && o.warmest ≤ -180 + Int.ofNat (o.stage.tolerance o.day)

/-- Art. 5 and Art. 13(2). During the transition an actual finding under validly
    retained cabinet law displaces the harmonised test for that cabinet. -/
def Observation.passes (o : Observation) : Bool :=
  match o.stage, o.retainedLawResult with
  | .cabinet .., some result => if inTransition o.day then result else o.ordinary
  | _, _ => o.ordinary

/-- Art. 5(2) and (3). No choice can authorise more than six degrees. -/
theorem rise_bound (g a : Bool) (c : Option Nat) : permittedRise g a c ≤ 60 := by
  unfold permittedRise
  split
  · decide
  · split
    · exact Nat.min_le_left _ _
    · decide

/-- Art. 5(1) to (3). Outside a retained Art. 13(2) regime, every compliant
    observation is at or below minus twelve degrees Celsius, even on display. -/
theorem absolute_bound (o : Observation) (h : o.ordinary = true) : o.warmest ≤ -120 := by
  have bound : o.stage.tolerance o.day ≤ 60 := by
    cases o.stage with
    | storage => simp [Stage.tolerance]
    | transport brief => cases brief <;> simp [Stage.tolerance]
    | localDelivery g c => exact rise_bound g (inTransition o.day) c
    | cabinet g c => exact rise_bound g true c
  simp [Observation.ordinary] at h
  omega

/-- Art. 5(2)(a) and (3). The six-degree local option no longer affects the limit
    when the transitional period has ended. -/
theorem local_after_transition (day : Date) (h : inTransition day = false) (choice : Option Nat) :
    (Stage.localDelivery true choice).tolerance day = 30 := by
  simp [Stage.tolerance, permittedRise, h]

/-! ## Arts. 1 to 4, Art. 6 and Art. 7 -/

/-- Art. 1(1) to (3). The product and the way it is marketed. The edible ice
    exclusion includes ice cream. Agricultural, fisheries and hygiene rules are preserved. -/
structure Product where
  forHumanConsumption : Bool
  edibleIce : Bool
  suitableQuickFreezing : Bool
  rapidAsPossibleForProduct : Bool
  marketedAsQuickFrozen : Bool
  warmestUponStabilisation : Int
  history : List Observation
  deriving Repr

/-- Art. 1(2), read with Art. 5. At stabilisation all points must be at or
    below minus eighteen degrees. Later permitted fluctuations do not destroy
    qualification. The empty history covers the instant of stabilisation. -/
def Product.qualifies (p : Product) : Bool :=
  p.forHumanConsumption && !p.edibleIce && p.suitableQuickFreezing &&
    p.rapidAsPossibleForProduct && p.marketedAsQuickFrozen &&
    p.warmestUponStabilisation ≤ -180 && p.history.all Observation.passes

/-- Art. 2. The reserved sales names are unavailable to non-qualifying products.
    This checks entitlement to use a name, not whether an obligatory name is present. -/
def namesPermitted (p : Product) (usesReservedName : Bool) : Bool :=
  !usesReservedName || p.qualifies

/-- Art. 1(2) and Art. 2. Even a sufficiently cold edible ice cannot use these names. -/
theorem ice_excluded (p : Product) :
    namesPermitted { p with edibleIce := true } true = false := by
  simp [namesPermitted, Product.qualifies]

/-- Art. 3(1) and (2). The adequacy of the equipment is assessed against the
    objective of minimising the specified changes. -/
def manufacturing (sound genuine merchantable fresh promptPreparation promptFreezing
    appropriateEquipment : Bool) : Bool :=
  sound && genuine && merchantable && fresh && promptPreparation &&
    promptFreezing && appropriateEquipment

/-- Art. 4. Legal classification of the direct-contact medium in the dossier. -/
inductive Medium where
  | air | nitrogen | carbonDioxide | r12 | other
  deriving DecidableEq, Repr

/-- Art. 4. The list is exhaustive for direct contact. The national derogation
    covers only the retained R 12 rule and is read through the last day of 1992. -/
def directContactPermitted (day : Date) (retainedR12Law : Bool) : Medium → Bool
  | .air | .nitrogen | .carbonDioxide => true
  | .r12 => retainedR12Law && day ≤ (⟨1992, 12, 31⟩ : Date)
  | .other => false

/-- Art. 6(1) and (2). A Member State must ensure suitable equipment throughout
    and carry out random official temperature checks. It may not require a certificate
    of those matters before or during marketing. -/
def stateControls (freezing storage transport localDistribution cabinets randomChecks
    certificateBefore certificateDuring : Bool) : Bool :=
  freezing && storage && transport && localDistribution && cabinets && randomChecks &&
    !certificateBefore && !certificateDuring

/-- Art. 7. Pre-packaging by the manufacturer or packer protects the food from
    microbial and other external contamination and from drying. -/
def packaging (forUltimateConsumer manufacturerOrPacker suitablePrepack microbial
    otherExternal drying : Bool) : Bool :=
  !forUltimateConsumer ||
    (manufacturerOrPacker && suitablePrepack && microbial && otherExternal && drying)

/-! ## Sales names and labelling -/

open EuLaw.Institutions.Languages (Lang)

/-- Art. 8(1)(a) and Art. 9(1)(a). Exact forms in the English consolidation.
    Read Czech "nebo" and Estonian "or" as separating alternatives. -/
def designations : Lang → List String
  | .da => ["dybfrossen"]
  | .de => ["tiefgefroren", "Tiefkühlkost", "tiefgekühlt", "gefrostet"]
  | .es => ["ultracongelado", "congelado rápidamente"]
  | .el => ["βαθείας κατάψυξης", "ταχείας κατάψυξης", "υπερ-κατεψυγμένα"]
  | .en => ["quick-frozen"]
  | .fr => ["surgelé"]
  | .it => ["surgelato"]
  | .nl => ["diepvries"]
  | .pt => ["ultracongelado"]
  | .fi => ["pakastettu"]
  | .sv => ["djupfryst"]
  | .cs => ["hluboce zmrazené", "hluboce zmrazená", "hluboce zmrazený"]
  | .et => ["sügavkülmutatud", "külmutatud"]
  | .lv => ["ātri sasaldēts"]
  | .lt => ["greitai užšaldyti"]
  | .hu => ["gyorsfagyasztott"]
  | .mt => ["iffriżat"]
  | .pl => ["produkt głęboko mrożony"]
  | .sl => ["hitro zamrznjen"]
  | .sk => ["hlbokozmrazené"]
  | .bg => ["бързо замразена"]
  | .ro => ["congelare rapidă"]
  | .hr => ["brzo smrznuto"]
  | .ga => []

/-- Art. 8(1)(a). One or more designated forms must accompany the sales name.
    Input the extracted additions in canonical form, not the entire packaging text. -/
def supplemented (hasName : Bool) (words : List (Lang × String)) : Bool :=
  hasName && words.any (fun w => (designations w.1).contains w.2)

/-- Art. 8(1)(a). The English consolidation lists a form for 23 of the 24 EU
    languages. Its list supplies no Irish form. This does not decide which languages
    the general food information rules require on a given market. -/
theorem designation_exists (l : Lang) : (designations l).isEmpty = (l == .ga) := by
  cases l <;> rfl

/-- Art. 8(1) and Art. 9(1). The reference to mass caterers includes restaurants,
    hospitals and canteens. Further processing for those customers is not automatically
    the residual business route, which excludes sales to them. -/
inductive Destination where
  | ultimateConsumer
  | massCaterer
  | other
  deriving DecidableEq, Repr

/-- Art. 8(1) and Art. 9(1). Distinguish the gap between the two express scopes. -/
inductive LabelRule where
  | consumerOrCaterer
  | otherTrade
  | neitherExpressRoute
  deriving DecidableEq, Repr

/-- Art. 8(1) and Art. 9(1). The further-processing condition is applied to
    supplies both to the ultimate consumer and to a mass caterer. -/
def labelRule (dest : Destination) (furtherProcessing : Bool) : LabelRule :=
  if dest == .other then .otherTrade
  else if furtherProcessing then .neitherExpressRoute else .consumerOrCaterer

/-- Art. 9(1)(d). The establishment condition is attached to the seller alternative.
    The name and address must identify the same qualifying operator. -/
inductive NamedOperator where
  | manufacturer
  | packer
  | seller (establishedInUnion : Bool)
  | other
  deriving Repr

/-- Art. 9(1)(d). The name may be the business name. -/
def NamedOperator.sufficient (op : NamedOperator) (hasName hasAddress : Bool) : Bool :=
  hasName && hasAddress && match op with
  | .manufacturer | .packer => true
  | .seller established => established
  | .other => false

/-- Art. 9(2). A separate unattached document cannot substitute for these locations. -/
inductive Location where
  | packaging | container | wrapping | attachedLabel | elsewhere
  deriving DecidableEq, Repr

/-- Art. 8(1) and Art. 9(1) and (2). The business-route location finding covers
    all the required particulars. General metrology remains applicable under Art. 9(3). -/
structure Label where
  salesName : Bool
  additions : List (Lang × String)
  identifiesBatch : Bool
  generalFoodInformation : Bool
  minimumDurability : Bool
  purchaserStoragePeriod : Bool
  storageTemperature : Bool
  storageEquipmentType : Bool
  clearNoRefreezingMessage : Bool
  netMass : Bool
  operator : NamedOperator
  operatorName : Bool
  operatorAddress : Bool
  location : Location
  deriving Repr

/-- Art. 8(1)(a) to (d). Storage temperature or type of equipment suffices,
    in addition to the purchaser's storage period. No exact warning wording is imposed. -/
def Label.forConsumer (l : Label) : Bool :=
  supplemented l.salesName l.additions && l.identifiesBatch && l.generalFoodInformation &&
  l.minimumDurability && l.purchaserStoragePeriod &&
  (l.storageTemperature || l.storageEquipmentType) && l.clearNoRefreezingMessage

/-- Art. 9(1) to (3). Only the listed mandatory particulars are tested here.
    There is no ban on voluntary information and no override of metrology law. -/
def Label.forTrade (l : Label) : Bool :=
  supplemented l.salesName l.additions && l.netMass && l.identifiesBatch &&
    l.operator.sufficient l.operatorName l.operatorAddress && l.location != .elsewhere

/-- Art. 8(1) and Art. 9. Return no conclusion outside both express routes. -/
def labelCheck (dest : Destination) (furtherProcessing : Bool) (l : Label) : Option Bool :=
  match labelRule dest furtherProcessing with
  | .consumerOrCaterer => some l.forConsumer
  | .otherTrade => some l.forTrade
  | .neitherExpressRoute => none

/-- Art. 8(1)(c) and Art. 9(1)(c). Neither express route accepts a missing lot reference. -/
theorem batch_required (d : Destination) (f : Bool) (l : Label) (h : l.identifiesBatch = false) :
    labelCheck d f l ≠ some true := by
  unfold labelCheck
  split <;> simp [Label.forConsumer, Label.forTrade, h]

/-- Art. 10. Grounds for a marketing prohibition or restriction. -/
inductive Ground where
  | manufacturing | presentation | labelling | unrelated
  deriving DecidableEq, Repr

/-- Art. 10. Tests this particular bar on national action. A negative result
    does not establish that the restriction is lawful on another basis. -/
def restrictionBarred (p : Product) (directiveCompliant implementingMeasuresCompliant : Bool)
    (why : Ground) : Bool :=
  p.qualifies && directiveCompliant && implementingMeasuresCompliant && why != .unrelated

/-! ## Commission measures -/

/-- Art. 4, final paragraph, and Art. 11. The tests concern Commission competence.
    The monitoring methods are specified in separate instruments. -/
inductive Measure where
  | mediumPurity
  | sampling
  | productTemperature
  | transportTemperature
  | warehouseTemperature
  | storageTemperature
  deriving DecidableEq, Repr

/-- Art. 4 and Art. 11. The necessity qualification is specific to purity criteria. -/
def mustDetermine (measure : Measure) (purityCriteriaNecessary : Bool) : Bool :=
  measure != .mediumPurity || purityCriteriaNecessary

/-- Art. 12(1). Name used in the Directive for the committee under Art. 58 of
    Regulation 178/2002. -/
def committeeInText : String := CommonAuthorisation.committeeName

/-- Art. 4 and Art. 11 with Art. 12(2). Ordinary regulatory procedure with scrutiny
    under Art. 5a(1) to (4) and Art. 7 of Decision 1999/468/EC, having regard to
    its Art. 8. This selects the procedure without simulating its proceedings. -/
def procedure (_ : Measure) : CommonAuthorisation.Procedure := .scrutiny

/-- Art. 11 and Art. 12(2). Sampling and temperature controls use the same procedure. -/
theorem same_procedure (m : Measure) : procedure m = procedure .sampling := rfl

end EuLaw.Food.QuickFrozenFood
