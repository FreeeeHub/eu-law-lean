import EuLawLean.Time.Calendar

/-!
# Official inspection of product temperatures in quick-frozen food

[Directive 92/2/EEC](https://eur-lex.europa.eu/eli/dir/1992/2/oj/eng), original OJ L 34,
11 February 1992, pp. 30-33. No English consolidation in CELLAR on 13 December 2026;
[01992L0002-19920211](https://eur-lex.europa.eu/legal-content/ET/TXT/?uri=CELEX:01992L0002-19920211)
is available in Estonian.
[EUR-Lex document information](https://eur-lex.europa.eu/legal-content/EN/ALL/?uri=CELEX:31992L0002)
lists an Estonian-language correction and substitutes the publication date for the unavailable
date of notification. The recitals originally referred to the air records under Directive
92/1/EEC, since replaced by Regulation 37/2005.

The inspection is of quick-frozen food for human consumption. The relevant product temperature
threshold under Directive 89/108/EEC, including any applicable fluctuation allowance, is an
input. An air reading is preliminary evidence; it does not supply the product measurement.
The outcome concerns the measured sample. This module does not infer a temperature for every
package or decide the sanction. Date inputs are valid civil dates.
-/

namespace EuLaw.Food.QuickFrozenInspection

open EuLaw.Time

/-- Art. 1(2), third recital: preliminary inspection, including assessment of available air
    records (or checking their absence) and the applicable product threshold. A compliant use
    of a visible thermometer under Regulation 37/2005 need not produce a recorder log.
    Whether reasonable doubt remains is an independent official finding. -/
structure Preliminary where
  inspectionCompleted : Bool
  reasonableDoubtAboutProductTemperature : Bool
  deriving Repr

/-- Art. 1(2): the Community product test is available only after inspection leaves
    reasonable doubts. The authority may then choose whether to carry out that test. -/
def communityTestPermitted (p : Preliminary) : Bool :=
  p.inspectionCompleted && p.reasonableDoubtAboutProductTemperature

/-- Art. 1(1), Annex I, point 1.2(b): critical locations from which to draw the four samples
    during unloading. The constructors denote the specified locations, including proximity
    to doors, the refrigeration unit or its air return, as applicable. -/
inductive UnloadingPoint where
  | doorTop | doorBottom | topRearCorner | centre | frontCentre | frontTopCorner | frontBottomCorner
  | elsewhere
  deriving DecidableEq, Repr

/-- Art. 1(1), Annex I: the cold-store and cabinet numbers identify physical points; repeat
    samples at a location count as one location. In transit one pair of findings is supplied
    per door or pair of doors. Unloading records the four designated samples. -/
inductive Selection where
  | coldStore (criticalPoints : List Nat) (storageDurationConsidered : Bool)
  | inTransit (topAndBottomAtEachDoor : List (Bool × Bool))
  | unloading (points : List UnloadingPoint)
  | retailDisplay (locations : List Nat)
  deriving Repr

/-- Art. 1(1), Annex I, points 1 to 1.3. All selections must represent the warmest points.
    Cold-store examples are illustrative. For unloading the four specimens must be taken from
    the specified locations; the text does not require four different named categories. -/
def Selection.followsAnnex (s : Selection) (representativeOfWarmestPoints : Bool) : Bool :=
  representativeOfWarmestPoints && match s with
    | .coldStore points storageConsidered => decide (2 ≤ points.eraseDups.length) && storageConsidered
    | .inTransit observations => !observations.isEmpty && observations.all (fun o => o.1 && o.2)
    | .unloading points => points.length == 4 && points.all (· != .elsewhere)
    | .retailDisplay points => decide (3 ≤ points.eraseDups.length)

/-- Art. 1(1), Annex II, points 4 and 5. Accuracy and drift are maximum absolute errors
    in degrees Celsius over the full specified measuring and ambient ranges (-20 to +30 °C).
    The response time is measured to 90 % of the difference from the initial reading. -/
structure Instrument where
  responseSecondsTo90Percent : Rat
  maxErrorC : Rat
  maxAmbientDriftC : Rat
  resolutionC : Rat
  checkedRegularly : Bool
  calibrationCertificateCurrent : Bool
  easilyCleanableProbe : Bool
  goodThermalContact : Bool
  electricsProtectedFromCondensation : Bool
  deriving Repr

/-- Art. 1(1), Annex II, point 5: required measuring performance and the specified checks.
    Resolution of one tenth of a degree is treated as a capability (finer displays qualify).
    This tests conformity to the described Community method, including its recommendations. -/
def Instrument.followsAnnex (i : Instrument) : Bool :=
  decide (0 ≤ i.responseSecondsTo90Percent ∧ i.responseSecondsTo90Percent ≤ 180 ∧
    0 ≤ i.maxErrorC ∧ i.maxErrorC ≤ 0.5 ∧ 0 ≤ i.maxAmbientDriftC ∧ i.maxAmbientDriftC ≤ 0.3 ∧
    0 < i.resolutionC ∧ i.resolutionC ≤ 0.1) &&
    i.checkedRegularly && i.calibrationCertificateCurrent && i.easilyCleanableProbe &&
    i.goodThermalContact && i.electricsProtectedFromCondensation

/-- Art. 1(1), Annex II, point 6.3(a). The original English text gives 2.5 mm; the
    [French](https://eur-lex.europa.eu/eli/dir/1992/2/oj/fra) and
    [German](https://eur-lex.europa.eu/eli/dir/1992/2/oj/deu) texts give 2.5 cm.
    The input makes both readings examinable. It is an interpretation of a single EU rule,
    not a geographical choice of law. -/
inductive DepthReading where
  | millimetres | centimetres
  deriving DecidableEq, Repr

/-- Art. 1(1), Annex II, point 6.3(a): insertion depth in millimetres under each reading. -/
def DepthReading.requiredMm : DepthReading → Rat
  | .millimetres => 2.5
  | .centimetres => 25

/-- Art. 1(1), Annex II, points 4 and 6. The actual probe-placement method. -/
inductive Placement where
  | drilled (depthMm probeDiameterMm : Rat) (suitablePreCooledTool closeFit : Bool)
  | packageCentre (suitableSharpStem inCentre inContactWithFood : Bool)
  deriving Repr

/-- Art. 1(1), Annex II, point 6.3: product characteristics as found by the inspector.
    In (b) the specified minimum is three to four probe diameters. We expose the minimum
    used within that interval; a deeper measurement is not excluded by an upper bound. -/
inductive ProductGeometry where
  | standardDepthFits
  | tooSmallForStandardDepth (minimumDiameters : Rat)
  | cannotBeDrilled
  deriving Repr

/-- Art. 1(1), Annex II, points 4.2 and 6.1 to 6.3: for a drilled product, the tool finding
    covers a pointed, easily cleaned metallic instrument pre-cooled close to product temperature.
    A non-drillable product requires a sharp probe at the centre of its package in food contact. -/
def placementOK (reading : DepthReading) (product : ProductGeometry) (used : Placement) : Bool :=
  match product, used with
  | .standardDepthFits, .drilled depth diameter tool fit =>
      tool && fit && decide (0 < diameter ∧ depth = reading.requiredMm)
  | .tooSmallForStandardDepth minimum, .drilled depth diameter tool fit =>
      tool && fit && decide (3 ≤ minimum ∧ minimum ≤ 4 ∧ 0 < diameter ∧ minimum * diameter ≤ depth)
  | .cannotBeDrilled, .packageCentre sharp centre contact => sharp && centre && contact
  | _, _ => false

/-- Art. 1(1), Annexes I and II: record of the Community test for one measured sample from
    the identified selection. Temperatures are degrees Celsius. The preparation and measurement
    stay in the selected refrigerated environment; the value is read after it stabilises. -/
structure CommunityTest where
  selection : Selection
  representativeOfWarmestPoints : Bool
  instrument : Instrument
  product : ProductGeometry
  placement : Placement
  probePreCooledCloseToProduct : Bool
  keptInSelectedEnvironment : Bool
  steadyReading : Bool
  measuredProductC : Rat
  deriving Repr

/-- Art. 1(1),(2): only an eligible and duly performed Community test supplies a result. -/
def CommunityTest.result (t : CommunityTest) (p : Preliminary) (reading : DepthReading) :
    Option Rat :=
  if communityTestPermitted p && t.selection.followsAnnex t.representativeOfWarmestPoints &&
      t.instrument.followsAnnex && placementOK reading t.product t.placement &&
      t.probePreCooledCloseToProduct && t.keptInSelectedEnvironment && t.steadyReading then
    some t.measuredProductC
  else none

/-- Art. 2: the alternative method is scientifically valid and preserves free movement of
    foods recognised as conforming by the Community method. -/
structure AlternativeTest where
  scientificallyValid : Bool
  preservesFreeMovement : Bool
  measuredProductC : Rat
  deriving Repr

/-- Art. 2: eligibility of the alternative result. Art. 1(2) expressly addresses the
    Annex II Community method. National conditions for the use of other tests are outside scope. -/
def AlternativeTest.result (t : AlternativeTest) : Option Rat :=
  if t.scientificallyValid && t.preservesFreeMovement then some t.measuredProductC else none

/-- Arts. 1 and 2: select the product temperature that governs the official finding. In a
    conflict, a properly obtained Community result has priority. Missing or ineligible
    measurements do not supply a default temperature. -/
def controllingTemperature (p : Preliminary) (reading : DepthReading)
    (community : Option CommunityTest) (alternative : Option AlternativeTest) : Option Rat :=
  (community.bind (fun t => t.result p reading)).orElse fun _ => alternative.bind AlternativeTest.result

/-- Arts. 1 and 2, Annex II, point 1: assess the selected sample against the applicable
    product-temperature limit, after accounting for any lawful tolerance under Art. 5 of
    Directive 89/108/EEC. Exactly the limit satisfies it. -/
def sampleWithinLimit (limitC : Rat) (p : Preliminary) (reading : DepthReading)
    (community : Option CommunityTest) (alternative : Option AlternativeTest) : Option Bool :=
  (controllingTemperature p reading community alternative).map (fun c => decide (c ≤ limitC))

/-- Art. 1(2): without reasonable doubt, a purported Community measurement alone cannot
    support a positive or negative official finding on the sample. -/
theorem no_community_finding_without_doubt (t : CommunityTest) (p : Preliminary)
    (reading : DepthReading) (limit : Rat) (h : p.reasonableDoubtAboutProductTemperature = false) :
    sampleWithinLimit limit p reading (some t) none = none := by
  simp [sampleWithinLimit, controllingTemperature, CommunityTest.result, communityTestPermitted, h]

/-- Art. 2: an admissible Community result governs even when an alternative gives a different
    temperature. The alternative cannot reverse the conclusion for any product threshold. -/
theorem community_result_controls (t : CommunityTest) (p : Preliminary) (reading : DepthReading)
    (alternative : Option AlternativeTest) (measured limit : Rat) (h : t.result p reading = some measured) :
    sampleWithinLimit limit p reading (some t) alternative = some (decide (measured ≤ limit)) := by
  simp [sampleWithinLimit, controllingTemperature, h]

/-- Art. 3(1),(2): implementation deadline, prompt notice to the Commission and national
    choice of reference method (in the measures or accompanying their official publication). -/
def transpositionOK (effective : Date) (commissionInformedForthwith referenceInMeasures
    referenceAccompaniesPublication : Bool) : Bool :=
  decide (effective ≤ (⟨1993, 7, 31⟩ : Date)) && commissionInformedForthwith &&
    (referenceInMeasures || referenceAccompaniesPublication)

/-- Art. 4: addressees of the transposition duty. -/
def addressees : List String := ["Member States"]

end EuLaw.Food.QuickFrozenInspection
