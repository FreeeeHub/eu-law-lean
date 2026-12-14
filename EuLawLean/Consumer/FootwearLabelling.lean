import EuLawLean.Time.Calendar

/-!
# Directive 94/11/EC on material labels for footwear sold to consumers

Source: <https://eur-lex.europa.eu/eli/dir/1994/11/2013-07-01/eng>.
Consolidation 01994L0011-20130701 includes the 2003 Act of Accession, Directives 2006/96/EC
and 2013/15/EU (Annex I indications), and the corrigendum in OJ L 47 of 24 February 1996
(application date). CELLAR recorded no later amendment on 12 December 2026.

The Art. 4 calculation uses measured areas or volumes in any consistent integral unit.
It checks the *required* material indications. Voluntary additional wording under Art. 5
is separate. Where materials tie for second place, Art. 4(1) specifies no tie-breaker:
either tied category may accompany the largest, in either display order. Physical
measurement, pictogram recognition, national language choices and findings under other
product legislation are facts supplied by the caller.
-/

namespace EuLaw.Consumer.FootwearLabelling

open EuLaw.Time

/-- Art. 1(2)(i), Annex I(1): the lining and sock together constitute one labelled part. -/
inductive Component where
  | upper | liningAndSock | outersole
  deriving DecidableEq, Repr

/-- Art. 1(1): footwear with applied soles designed to cover or protect the foot, or a main
component supplied separately, including the examples in the non-exhaustive Annex II. -/
inductive Product where
  | whole (hasAppliedSole designedToCoverOrProtectFoot : Bool)
  | separatelyMarketed (part : Component)
  | other
  deriving DecidableEq, Repr

/-- Art. 1(1): the four express exclusions. The PPE and restricted-substances findings
belong to the relevant legislation; the references to Directives 89/686/EEC and 76/769/EEC
are now read under Regulation 2016/425 Art. 46 and Regulation 1907/2006 Art. 139. -/
inductive Exclusion where
  | secondHandWorn | protectiveFootwearUnderPPELegislation | restrictedSubstancesFootwear | toy
  deriving DecidableEq, Repr

/-- Art. 1(1): scope requires sale to the consumer and the absence of an applicable exclusion. -/
def inScope (product : Product) (forSaleToConsumer : Bool) (exclusion : Option Exclusion) : Bool :=
  forSaleToConsumer && exclusion.isNone && match product with
    | .whole sole purpose => sole && purpose
    | .separatelyMarketed _ => true
    | .other => false

/-- Art. 6(1)-(2), as corrected: provisions apply from 23 March 1996, with a grace period
until 23 September 1997 for stock already invoiced *or* delivered to the retailer before
23 March 1996. A missing date means the corresponding event has not occurred. -/
def measuresApplyOn (sale : Date) (invoicedToRetailer deliveredToRetailer : Option Date) : Bool :=
  let firstDay : Date := ⟨1996, 3, 23⟩
  let oldStock := [invoicedToRetailer, deliveredToRetailer].any fun date =>
    date.any fun day => decide (day < firstDay)
  decide (firstDay ≤ sale) && (!oldStock || decide ((⟨1997, 9, 23⟩ : Date) ≤ sale))

/-- Art. 1(2)(ii), Annex I(2): the categories indicated on the label. Classification into
these categories, including the Annex I leather definitions, is an input. -/
inductive Material where
  | leather | coatedLeather | textile | other
  deriving DecidableEq, Repr

/-- Art. 4(1), Annex I(2): all quantities within a component use one common unit; each
category combines every constituent falling under that same indication. -/
structure Amounts where
  leather : Nat
  coatedLeather : Nat
  textile : Nat
  other : Nat
  deriving DecidableEq, Repr

/-- Art. 4(1): quantity attributable to the category under examination. -/
def Amounts.quantity (a : Amounts) : Material → Nat
  | .leather => a.leather
  | .coatedLeather => a.coatedLeather
  | .textile => a.textile
  | .other => a.other

/-- Art. 4(1): the denominator is the component's total eligible area or volume. -/
def Amounts.total (a : Amounts) : Nat := a.leather + a.coatedLeather + a.textile + a.other

/-- Art. 4(1): exact inclusive four-fifths threshold, without rounding. A component with
no measured material cannot substantiate a label. -/
def Amounts.atLeastEighty (a : Amounts) (m : Material) : Bool :=
  decide (0 < a.total ∧ 4 * a.total ≤ 5 * a.quantity m)

/-- Art. 4(1): the mandatory indication for one component. Optional text is separate. -/
inductive Indication where
  | one (m : Material)
  | two (first second : Material)
  deriving DecidableEq, Repr

/-- Art. 4(1): if no material reaches 80%, disclose two distinct, present categories and
require every unlisted one to be no larger than either of them. This treats ties without
introducing a priority among kinds of material. -/
def indicationCorrect (a : Amounts) : Indication → Bool
  | .one m => a.atLeastEighty m
  | .two first second =>
    let materials := [Material.leather, .coatedLeather, .textile, .other]
    first != second && decide (0 < a.quantity first ∧ 0 < a.quantity second) &&
      !materials.any a.atLeastEighty &&
      materials.all fun m => m == first || m == second ||
        decide (a.quantity m ≤ min (a.quantity first) (a.quantity second))

/-- Art. 4(1): the category at exactly 80% qualifies by itself. -/
theorem exactly_eighty_is_sufficient (a : Amounts) (m : Material)
    (present : 0 < a.total) (exactShare : 5 * a.quantity m = 4 * a.total) :
    indicationCorrect a (.one m) = true := by
  simp [indicationCorrect, Amounts.atLeastEighty, present, exactShare]

/-- Art. 4(1): where the single-material rule applies, the two-material fallback cannot
serve as the mandatory indication. Art. 5 still permits supplementary text. -/
theorem no_fallback_at_eighty (a : Amounts) (m first second : Material)
    (h : a.atLeastEighty m = true) : indicationCorrect a (.two first second) = false := by
  cases m <;> simp [indicationCorrect, h]

/-- Art. 4(1): two distinct material categories cannot both meet the 80% threshold in
one component with a positive measured total. -/
theorem qualifying_material_unique (a : Amounts) (first second : Material)
    (hfirst : a.atLeastEighty first = true) (hsecond : a.atLeastEighty second = true) :
    first = second := by
  simp only [Amounts.atLeastEighty, decide_eq_true_eq] at hfirst hsecond
  obtain ⟨positive, hf⟩ := hfirst
  obtain ⟨_, hs⟩ := hsecond
  cases first <;> cases second <;> first | rfl |
    (simp only [Amounts.total, Amounts.quantity] at positive hf hs; omega)

/-- Art. 1(2)(iii): measurements identify accessories and reinforcements, such as a buckle
or ankle patch, which are excluded from the material calculation for the upper. -/
structure UpperPiece where
  material : Material
  area : Nat
  accessoryOrReinforcement : Bool
  deriving DecidableEq, Repr

/-- Art. 1(2)(iii): sum only the qualifying area for the indicated material. -/
def upperArea (pieces : List UpperPiece) (m : Material) : Nat :=
  (pieces.map fun p => if !p.accessoryOrReinforcement && p.material == m then p.area else 0).sum

/-- Art. 1(2)(iii): adding a decorative attachment does not affect the area of any material. -/
theorem accessory_leaves_area_unchanged (pieces : List UpperPiece) (material queried : Material)
    (area : Nat) : upperArea (⟨material, area, true⟩ :: pieces) queried = upperArea pieces queried := by
  simp [upperArea]

/-- Art. 1(2)(iii),(iv), Art. 4(1): the upper and the combined lining and sock are
measured by surface area, the outersole by volume. -/
structure ShoeMeasurements where
  upperPieces : List UpperPiece
  liningAndSockArea : Amounts
  outersoleVolume : Amounts
  deriving DecidableEq, Repr

/-- Art. 4(1): each of the three mandatory disclosures uses its own denominator. -/
def ShoeMeasurements.forPart (s : ShoeMeasurements) : Component → Amounts
  | .upper => ⟨upperArea s.upperPieces .leather, upperArea s.upperPieces .coatedLeather,
               upperArea s.upperPieces .textile, upperArea s.upperPieces .other⟩
  | .liningAndSock => s.liningAndSockArea
  | .outersole => s.outersoleVolume

/-- Art. 4(2),(4), Annex I: for pictograms, ascertain whether the prescribed part and
material pictograms are correctly paired and large enough to understand. For words,
ascertain use of the prescribed indications in the language(s) required in the Member
State of consumption. -/
inductive LabelFormat where
  | pictograms (correctlyPaired largeEnough : Bool)
  | words (correctIndicationsInRequiredLanguages : Bool)
  deriving DecidableEq, Repr

/-- Art. 4(2)-(4): information must be affixed to the footwear, be visible, securely
attached, accessible and incapable of misleading consumers. Printing, sticking, embossing
and an attached label are permitted. For a pair, one properly labelled shoe suffices. -/
structure PairLabel where
  upper : Indication
  liningAndSock : Indication
  outersole : Indication
  format : LabelFormat
  affixedToAtLeastOneShoe : Bool
  visible : Bool
  securelyAttached : Bool
  accessible : Bool
  notMisleading : Bool
  deriving DecidableEq, Repr

/-- Art. 1(2) and Art. 4(1)-(4): retail label check for a *complete pair* in scope. For
separately marketed main components, the component-level rule is `indicationCorrect`. -/
def pairLabelComplies (s : ShoeMeasurements) (label : PairLabel) : Bool :=
  indicationCorrect (s.forPart .upper) label.upper &&
    indicationCorrect (s.forPart .liningAndSock) label.liningAndSock &&
    indicationCorrect (s.forPart .outersole) label.outersole &&
    label.affixedToAtLeastOneShoe && label.visible && label.securelyAttached &&
    label.accessible && label.notMisleading &&
    match label.format with
      | .pictograms paired largeEnough => paired && largeEnough
      | .words valid => valid

/-- Art. 4(5): alternatives for responsibility for supplying and ensuring the accuracy of
the label. The first placer assumes this duty only if neither manufacturer nor authorized
agent is established in the EU. -/
inductive ResponsibleSupplier where
  | manufacturer | authorisedAgent | firstPlacer
  deriving DecidableEq, Repr

/-- Art. 4(5): eligibility to discharge the supply and accuracy duty. If both manufacturer
and agent are established in the Union the Directive allows the manufacturer or the agent;
the model does not allocate their relationship. -/
def responsibleForSupply (manufacturerInEU agentInEU : Bool) : ResponsibleSupplier → Bool
  | .manufacturer => manufacturerInEU
  | .authorisedAgent => agentInEU
  | .firstPlacer => !manufacturerInEU && !agentInEU

/-- Art. 4(5): the retailer separately breaches its label-presence duty by selling in-scope
footwear without the appropriate label, independently of the identity of the supplier. -/
def retailerLabellingBreach (scopeApplies appropriateLabelOnFootwear : Bool) : Bool :=
  scopeApplies && !appropriateLabelOnFootwear

/-- Art. 3 and Art. 5, C-95/14 UNIC and Uni.co.pel, operative part: source and prior
marketing of the leather footwear components in the Court's country-of-origin case. -/
inductive OriginContext where
  | fromAnotherMemberState
  | thirdCountryAlreadyMarketedInUnion
  | thirdCountryWithoutPriorUnionMarketing
  deriving DecidableEq, Repr

/-- Art. 3 and Art. 5: application of C-95/14 to an extra national country-of-origin
marking condition on leather footwear components bearing terms for leather. Other applicable
Union provisions are reserved. A false result means this holding does not establish a bar
on the given facts; it does not authorize an origin-marking requirement. The Court found
the questions about goods not yet in free circulation inadmissible as hypothetical (paras. 47-55).
Source: <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62014CJ0095>. -/
def protectedByOriginRuling (compliesWithDirective : Bool) (origin : OriginContext) : Bool :=
  compliesWithDirective && match origin with
    | .fromAnotherMemberState | .thirdCountryAlreadyMarketedInUnion => true
    | .thirdCountryWithoutPriorUnionMarketing => false

/-- Art. 7 of 31994L0011: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art7Addressees : List String := ["Member States"]

/-! ## Member State duties, free movement, extra text and implementation (Arts. 2 to 6) -/

/-- Art. 2(1): Member States ensure all footwear placed on the market meets the labelling
    requirements; Art. 2(2): non-conforming footwear calls for action under national law. -/
def actionRequired (placedOnMarket conformingLabel : Bool) : Bool :=
  placedOnMarket && !conformingLabel

/-- Arts. 3 and 5: footwear whose labelling complies may not be prohibited or impeded by
    unharmonised national labelling rules, even if it carries additional text (C-95/14: nor by a
    national requirement to indicate the country of origin). -/
def nationalBarrierAllowed (labellingComplies : Bool) (_hasAdditionalText : Bool)
    (basedOnUnharmonisedLabellingRule : Bool) : Bool :=
  !(labellingComplies && basedOnUnharmonisedLabellingRule)

theorem additional_text_no_ground (t : Bool) : nationalBarrierAllowed true t true = false := rfl

/-- Art. 4(2), last sentence: Member States inform consumers of the meaning of the pictograms,
    without creating trade barriers. -/
def pictogramInformation (consumersInformed createsBarrier : Bool) : Bool :=
  consumersInformed && !createsBarrier

/-- Art. 6(1): adoption and publication by 23 September 1995; Art. 6(3): reference to the
    Directive. -/
def transpositionDeadline : Date := ⟨1995, 9, 23⟩

def transpositionInOrder (adopted : Date) (reference : Bool) : Bool :=
  decide (adopted ≤ transpositionDeadline) && reference

/-- Art. 6(4): the assessment report three years after the Directive was brought into
    application (23 March 1996), so by 23 March 1999. -/
def assessmentReportDue : Date := ⟨1999, 3, 23⟩

end EuLaw.Consumer.FootwearLabelling
