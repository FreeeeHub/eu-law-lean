import EuLawLean.Food.FoodInformation
import EuLawLean.Institutions.OfficialJournal

/-!
# Food lot identification (Directive 2011/91/EU)

Source: [OJ L 334, 16 December 2011, pp. 1 to 5](https://eur-lex.europa.eu/eli/dir/2011/91/oj/eng).
CELLAR, checked on 12 December 2026, has the original act in force, with no amending act or
later consolidation. It codifies Directive 89/396/EEC as amended by 91/238/EEC and 92/11/EEC.
The earlier option for marked reusable glass bottles expired in 1996 (old Art. 2(3), Annex II).
The reference in recital 13 to Directive 2000/13/EC is now read with
[Regulation 1169/2011, Arts. 24, 53 and Annex X](https://eur-lex.europa.eu/eli/reg/2011/1169/2025-04-01/eng).

The assessment concerns the horizontal Union requirement for a foodstuff capable of forming
a batch of sales units. Recital 10 discusses products that genuinely cannot form such a batch.
A shipment of unpackaged sales units can still require identification. The caller establishes
actual production conditions, operators, packaging, visibility and the national implementation
applicable to the transaction. An adverse result concerns lot identification only.
[Granarolo, C-294/01, paragraph 35](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX%3A62001CJ0294)
distinguishes the use of a date to identify the lot from fixing the food's shelf life.
-/

namespace EuLaw.Food.LotIdentification

open EuLaw.Time (Date)

/-- Art. 8: the twentieth day following publication on 16 December 2011. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2011, 12, 16⟩ (some .twentiethDay)

/-- Art. 3: roles for the particular foodstuff. The Union establishment condition qualifies
    the first seller established within the Union, even if an earlier sale took place abroad.
    The producer, manufacturer or packager can also take responsibility. -/
inductive Operator where
  | producer | manufacturer | packager | firstSeller (establishedInUnion : Bool) | other
  deriving DecidableEq, Repr

/-- Art. 3: an eligible operator determines the lot. One of those operators also takes
    responsibility for determining and affixing the mark, possibly through an agent. -/
def Operator.eligible : Operator → Bool
  | .producer | .manufacturer | .packager => true
  | .firstSeller established => established
  | .other => false

/-- Art. 1(2): assessed common conditions of the units being put in the same lot. -/
structure Batch where
  producedUnderLikeConditions : Bool := false
  manufacturedUnderLikeConditions : Bool := false
  packagedUnderLikeConditions : Bool := false
  determinedBy : Operator
  deriving Repr

/-- Arts. 1(2) and 3: practically the same conditions of production, manufacture or
    packaging suffice. An arbitrary grouping of otherwise unrelated units cannot serve. -/
def Batch.valid (b : Batch) : Bool :=
  b.determinedBy.eligible && (b.producedUnderLikeConditions || b.manufacturedUnderLikeConditions ||
    b.packagedUnderLikeConditions)

/-- Art. 2(2)(a): destinations of an agricultural product on leaving its holding. -/
inductive FarmDestination where
  | temporaryStorageStation | preparationStation | packagingStation | producersOrganisation
  | immediateIntegrationIntoPreparationOrProcessing | other
  deriving DecidableEq, Repr

/-- Art. 2(2)(a): sale or delivery to a station, transport to a producers' organisation,
    or collection for immediate operational integration. The same journey at a later stage
    of trade does not fall under this exception. -/
structure FarmJourney where
  agriculturalProduct : Bool
  leavingHolding : Bool
  destination : FarmDestination
  deriving Repr

/-- Art. 2(2)(a): both the agricultural origin of the goods and the stage at which they
    leave the holding qualify the listed routes. -/
def farmExemption (route : Option FarmJourney) : Bool :=
  route.any fun journey =>
    journey.agriculturalProduct && journey.leavingHolding && journey.destination != .other

/-- Arts. 2 and 4: a retail exemption requires the specified circumstances at the point of sale
    to the ultimate consumer. Individually portioned ice creams are assessed with their combined
    package. Loose ice cream scooped at the counter is an ordinary unpackaged retail sale. -/
inductive Presentation where
  | prepacked
  | nonPrepackedBeforeRetail (physicalMarkingUnavailable : Bool)
  | unpackagedAtFinalSale | packedAtBuyersRequestAtFinalSale | prepackedForImmediateFinalSale
  | individualIceCreamPortions
  deriving DecidableEq, Repr

/-- Art. 4: a mark physically on the packaging includes one on a label attached to it.
    A container constituting the prepackaging itself is classified as packaging. Commercial
    documents must relate to the actual goods. -/
inductive MarkLocation where
  | onPackaging | onOtherContainer | relevantCommercialDocuments | elsewhere
  deriving DecidableEq, Repr

/-- Art. 4: for non-prepacked goods, documents are a fallback where physical marking on the
    packaging or container is unavailable. The input records that factual "failing that" test. -/
def locationOK (location : MarkLocation) : Presentation → Bool
  | .nonPrepackedBeforeRetail unavailable =>
    location == .onPackaging || location == .onOtherContainer ||
      (unavailable && location == .relevantCommercialDocuments)
  | _ => location == .onPackaging

/-- Arts. 1, 3 and 4: facts about one lot mark. The responsible operator may differ from
    the one who determined the batch. The prefix refers to the literal uppercase L. -/
structure Mark where
  identifiesThisLot : Bool
  responsible : Operator
  prefixedByL : Bool
  clearlyDistinguished : Bool
  location : MarkLocation
  easilyVisible : Bool
  clearlyLegible : Bool
  indelible : Bool
  deriving Repr

/-- Arts. 1, 3 and 4: the distinguishing exception dispenses only with the L prefix. -/
def Mark.validFor (m : Mark) (p : Presentation) : Bool :=
  m.identifiesThisLot && m.responsible.eligible && (m.prefixedByL || m.clearlyDistinguished) &&
    locationOK m.location p && m.easilyVisible && m.clearlyLegible && m.indelible

/-- Art. 5: which date the operator supplied. Production, packing or freezing dates alone
    do not dispense with the separate indication. -/
inductive DatePurpose where
  | durabilityOrUseBy (kind : FoodInformation.DateKind) | other
  deriving DecidableEq, Repr

/-- Art. 5: the parts present use the food-information model's date format. Their actual order,
    uncoded presentation, and appearance on the label of the assessed packaging are separate facts. -/
structure DateMark where
  purpose : DatePurpose
  format : FoodInformation.DateFormat
  uncoded : Bool
  dayBeforeMonth : Bool
  onLabel : Bool
  deriving Repr

/-- Art. 5: both the date of minimum durability and the use-by date can stand in for the
    separate indication. Day and month suffice in that order. A year is optional. -/
def DateMark.replacesLotMark (d : DateMark) : Bool :=
  match d.purpose with
  | .other => false
  | .durabilityOrUseBy _ => d.onLabel && d.uncoded && d.dayBeforeMonth &&
    (d.format == .dayMonth || d.format == .dayMonthYear)

/-- Arts. 2 to 5: indications found on or accompanying the assessed unit or combined pack. -/
structure Evidence where
  marks : List Mark := []
  dates : List DateMark := []
  deriving Repr

/-- Arts. 2 to 5: either a qualifying date on the label or an adequate separate lot mark. -/
def Evidence.identifies (e : Evidence) (p : Presentation) : Bool :=
  e.dates.any DateMark.replacesLotMark || e.marks.any (·.validFor p)

/-- Arts. 1 and 2: facts of the particular marketing stage. The optional area is that of the
    largest side of the packaging or container, in mm². Use none in the absence of packaging.
    For ice cream the unit evidence concerns the individual wrapper and combined evidence the
    group package; the latter's dates and marks must actually appear there. -/
structure Offer where
  batch : Batch
  presentation : Presentation
  farmRoute : Option FarmJourney := none
  largestSideMm2 : Option Nat := none
  unitEvidence : Evidence := {}
  combinedEvidence : Evidence := {}
  deriving Repr

/-- Art. 2(2): ice-cream wrappers are exempt but an identification must appear on the combined
    package. The other exemptions apply to the particular goods, transaction or packaging. -/
inductive MarkingDuty where
  | exempt | identifyFood | identifyCombinedPackage
  deriving DecidableEq, Repr

/-- Art. 2: at exactly 10 cm² the small-packaging exception is unavailable. -/
def Offer.duty (o : Offer) : MarkingDuty :=
  match o.presentation with
  | .individualIceCreamPortions => .identifyCombinedPackage
  | .unpackagedAtFinalSale | .packedAtBuyersRequestAtFinalSale | .prepackedForImmediateFinalSale => .exempt
  | _ => if farmExemption o.farmRoute || o.largestSideMm2.any (· < 1000) then .exempt else .identifyFood

/-- Arts. 1 to 5: the horizontal requirement on a batch-capable offering. Individual ice
    cream wrappers cannot discharge the combined package's identification duty. Under Art. 5
    a qualifying date on that package's own label can identify the lot (recital 13). -/
def Offer.meetsLotDuty (o : Offer) : Bool :=
  match o.duty with
  | .exempt => true
  | .identifyFood => o.batch.valid && o.unitEvidence.identifies o.presentation
  | .identifyCombinedPackage => o.batch.valid && o.combinedEvidence.identifies .prepacked

/-- Art. 7 and Annex I, Part B: latest date for authorising compliant goods under 89/396/EEC. -/
def authorisationDeadline : Date := ⟨1990, 6, 20⟩

/-- Art. 7 and Annex I, Part B: the ban on noncompliant goods applied from 1 July 1992,
    subject to sale of remaining stocks placed on the market or labelled before that date. -/
def prohibitionDate : Date := ⟨1992, 7, 1⟩

/-- Art. 7 and Annex I, Part B: evidence that the unit still comes from earlier stocks. -/
structure EarlierStock where
  firstMarketedOn : Option Date := none
  labelledOn : Option Date := none
  remaining : Bool := false
  deriving Repr

/-- Art. 7 and Annex I, Part B: either event before the cutoff suffices while the stock lasts. -/
def EarlierStock.sellThrough (s : EarlierStock) : Bool :=
  s.remaining && (s.firstMarketedOn.any (· < prohibitionDate) || s.labelledOn.any (· < prohibitionDate))

/-- Arts. 2, 6, 7 and 8: assess under the codification in force, including any preserved stock
    relief. Specific Union indications survive both the horizontal exceptions and stock relief.
    Their independent requirements are supplied for this product and date. -/
def assessOn (day : Date) (o : Offer) (specificUnionIndicationsMet : Bool)
    (stock : EarlierStock := {}) : Option Bool :=
  if day < entryIntoForce then none else
    some ((stock.sellThrough || o.meetsLotDuty) && specificUnionIndicationsMet)

/-- Art. 7 and Annex II: references to the predecessor's substantive articles are construed
    according to the correlation table. The expired bottle provision and old transposition
    article have no corresponding provision there. -/
inductive OldProvision where
  | art1 | art2para1 | art2para2 | art2para3 | art3 | art4 | art5 | art6 | art7 | art8
  deriving DecidableEq, Repr

/-- Art. 7 and Annex II: new article number and, where specified, its paragraph. -/
def successorReference : OldProvision → Option (Nat × Option Nat)
  | .art1 => some (1, none)
  | .art2para1 => some (2, some 1)
  | .art2para2 => some (2, some 2)
  | .art3 => some (3, none)
  | .art4 => some (4, none)
  | .art5 => some (5, none)
  | .art6 => some (6, none)
  | .art8 => some (9, none)
  | .art2para3 | .art7 => none

/-- Art. 9: the codifying Directive is addressed to the Member States. -/
def addressees : String := "the Member States"

/-- Art. 4: commercial documents alone cannot identify an ordinary prepacked food. -/
theorem documents_cannot_mark_prepacked (m : Mark) (h : m.location = .relevantCommercialDocuments) :
    m.validFor .prepacked = false := by simp [Mark.validFor, locationOK, h]

/-- Art. 2(2)(c): an ordinary prepacked offering at or above the size boundary cannot
    obtain the small-packaging exception, even at exactly 10 cm². -/
theorem ordinary_pack_at_or_above_cutoff (o : Offer) (a : Nat) (size : 1000 ≤ a)
    (ordinary : o.presentation = .prepacked) (noFarm : o.farmRoute = none) :
    ({o with largestSideMm2 := some a}).duty = .identifyFood := by
  simp [Offer.duty, ordinary, noFarm, farmExemption, Nat.not_lt.mpr size]

/-- Art. 2(2)(d): changing the marks or dates on the individual wrappers never discharges
    the independent obligation on the combined package. -/
theorem wrappers_do_not_change_combined_duty (o : Offer) (e : Evidence)
    (h : o.presentation = .individualIceCreamPortions) :
    ({o with unitEvidence := e}).meetsLotDuty = o.meetsLotDuty := by
  simp [Offer.meetsLotDuty, Offer.duty, h]

/-- Art. 6: a horizontal exception cannot displace an unmet sectoral indication. -/
theorem sectoral_indications_survive (day : Date) (o : Offer) (s : EarlierStock)
    (h : entryIntoForce ≤ day) : assessOn day o false s = some false := by
  simp [assessOn, show ¬day < entryIntoForce from Nat.not_lt.mpr h]

/-! ## Art. 6 second paragraph: the Commission's list -/

/-- Art. 6 second paragraph: the Commission publishes a list of the specific Union provisions
    laying down indications and keeps it up to date. `listed` is the list as published;
    `inForce` the specific provisions actually in force for the product. -/
structure CommissionList where
  published : Bool
  listed : List String
  inForce : List String
  deriving Repr

/-- Art. 6 second paragraph: the duty is met when the list is published and every specific
    provision in force appears on it ("keep up to date"). -/
def CommissionList.dutyMet (l : CommissionList) : Bool :=
  l.published && l.inForce.all (l.listed.contains ·)

/-- Art. 6 first paragraph: whether specific indications must be met depends on the specific
    provisions in force, not on the list, which is informative. -/
def specificIndicationsApply (l : CommissionList) : Bool := !l.inForce.isEmpty

/-- Art. 6: emptying the list changes nothing to whether specific indications apply. -/
theorem list_does_not_lift (l : CommissionList) :
    specificIndicationsApply { l with listed := [] } = specificIndicationsApply l := rfl

/-- Art. 6 second paragraph: a list missing a provision in force breaches the duty to keep it
    up to date. -/
theorem missing_entry_breaches (l : CommissionList) (p : String) (h1 : p ∈ l.inForce)
    (h2 : l.listed.contains p = false) : l.dutyMet = false := by
  have : l.inForce.all (l.listed.contains ·) = false := by
    rw [Bool.eq_false_iff]
    intro hall
    have := List.all_eq_true.mp hall p h1
    simp_all
  unfold CommissionList.dutyMet
  rw [this, Bool.and_false]

end EuLaw.Food.LotIdentification
