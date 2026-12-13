import EuLawLean.Institutions.Population2026
import EuLawLean.Time.Calendar

/-!
# Directive 80/181/EEC: legal units of measurement

Current EU-27 uses (December 2026), under the 13 June 2020 edition, CELEX 01980L0181-20200613,
<https://eur-lex.europa.eu/eli/dir/1980/181/2020-06-13/eng>. The sunset on supplementary indications and restricted
customary uses was removed by <https://eur-lex.europa.eu/eli/dir/2009/3/oj/eng>. The revised
SI definitions apply from 13 June 2020 under <https://eur-lex.europa.eu/eli/dir/2019/1258/oj/eng>. The Commission identifies it as the latest amendment:
<https://single-market-economy.ec.europa.eu/single-market/goods/building-blocks/legal-metrology/units-measurement-eu_en>.
Only prefixes in this EU Annex are recognised as Chapter I prefixes. A subsequent international
resolution does not by itself change the Annex. Original dates are reported separately.

Each case concerns one quantity. The caller supplies correctly identified units, appropriate dimensions for the primary quantity, actual uses,
equivalent quantities and presentation findings. This is a measurement-unit rule, not a
parser or a ruling on a label under every product-specific measure. Domestic road-sign rules,
EEA adaptations, the UK and international conventions' own requirements are outside scope.
-/

namespace EuLaw.InternalMarket.MeasurementUnits

open EuLaw.Time EuLaw.Institutions

/-- Art. 1(a), Annex, Chapter I, point 1.1. The seven SI base units. -/
inductive BaseUnit where
  | second | metre | kilogram | ampere | kelvin | mole | candela
  deriving DecidableEq, Repr

/-- Annex, Chapter I, point 1.1 (Directive 2019/1258). The exact defining constant in the stated coherent
    SI unit, as an integer coefficient times ten to an integer power. For the candela the
    specified radiation frequency is 540 × 10¹² Hz. -/
def BaseUnit.definition : BaseUnit → String × Nat × Int
  | .second => ("Cs-133 unperturbed ground-state hyperfine transition frequency (Hz)", 9192631770, 0)
  | .metre => ("speed of light in vacuum (m/s)", 299792458, 0)
  | .kilogram => ("Planck constant (J s)", 662607015, -42)
  | .ampere => ("elementary charge (C)", 1602176634, -28)
  | .kelvin => ("Boltzmann constant (J/K)", 1380649, -29)
  | .mole => ("Avogadro constant (1/mol)", 602214076, 15)
  | .candela => ("luminous efficacy of monochromatic radiation at 540 THz (lm/W)", 683, 0)

/-- Annex, Chapter I, point 1.1.1. Thermodynamic temperature in hundredths of a kelvin expressed in
    hundredths of a degree Celsius. A temperature interval has the same size in both units. -/
def celsiusHundredths (kelvinHundredths : Nat) : Int := (kelvinHundredths : Int) - 27315

/-- Annex, Chapter I, point 1.1.1. The zero-point offset cancels when comparing temperatures. -/
theorem celsius_interval (a b : Nat) :
    celsiusHundredths a - celsiusHundredths b = (a : Int) - (b : Int) := by
  unfold celsiusHundredths
  omega

/-- Art. 1(a), Annex, Chapter I, point 1.2.3. Named coherent SI derived units, apart from Celsius above.
    The footnote's alternative power names are field-limited and are represented separately. -/
inductive NamedDerived where
  | radian | steradian | hertz | newton | pascal | joule | watt | coulomb | volt | ohm
  | siemens | farad | weber | tesla | henry | lumen | lux | becquerel | gray | sievert | katal
  deriving DecidableEq, Repr

/-- Art. 1(a), Annex, Chapter I, points 1.2.3 and 4, and Chapter II. The field refers to the actual use. -/
inductive Field where
  | general | apparentACPower | reactivePower | opticalVergency | preciousStoneMass
  | farmOrBuildingLandArea | textileYarnMassPerLength | bodyFluidPressure | effectiveCrossSection
  | roadTrafficSignsDistanceOrSpeed | dispenseDraughtBeerOrCider | milkInReturnableContainers
  | preciousMetalTransaction
  deriving DecidableEq, Repr

/-- Annex, Chapter I, points 1.2.3 and 4. Names with a particular legal field. -/
inductive SpecialUnit where
  | voltAmpere | var | dioptre | metricCarat | are | tex | millimetreMercury | barn
  deriving DecidableEq, Repr

/-- Art. 1(a), Annex, Chapter I, points 1.2.3 and 4. An are is for farmland and building land. The
    exceptional name for a hundred ares is hectare. -/
def SpecialUnit.field : SpecialUnit → Field
  | .voltAmpere => .apparentACPower
  | .var => .reactivePower
  | .dioptre => .opticalVergency
  | .metricCarat => .preciousStoneMass
  | .are => .farmOrBuildingLandArea
  | .tex => .textileYarnMassPerLength
  | .millimetreMercury => .bodyFluidPressure
  | .barn => .effectiveCrossSection

/-- Art. 1(b), Annex, Chapter II. An imperial pint and a troy ounce designate these particular
    units, distinct from a US pint or an avoirdupois ounce. -/
inductive Customary where
  | mile | yard | foot | inch | pint | troyOunce
  deriving DecidableEq, Repr

/-- Art. 1(b), Annex, Chapter II. This eligibility concerns the specified use, not every use of
    the same unit in the same jurisdiction. -/
def Customary.forField (u : Customary) (f : Field) : Bool :=
  match u with
  | .mile | .yard | .foot | .inch => f == .roadTrafficSignsDistanceOrSpeed
  | .pint => f == .dispenseDraughtBeerOrCider || f == .milkInReturnableContainers
  | .troyOunce => f == .preciousMetalTransaction

/-- Art. 1(a)-(b), Annex, Chapter I, points 1-4 and Chapter II. Symbols and translated names are normalised
    before constructing an atom. Use `other` for a genuine unit outside these lists. -/
inductive Atom where
  | base (u : BaseUnit) | gram | degreeCelsius | named (u : NamedDerived)
  | litre | tonne | bar | revolution | gon | degree | angleMinute | angleSecond
  | minute | hour | day | electronvolt | unifiedAtomicMass
  | specialised (u : SpecialUnit) | customary (u : Customary) | other (name : String)
  deriving DecidableEq, Repr

/-- Art. 1(a), Annex, Chapter I, point 1.3. Exactly the twenty decimal prefix powers listed by the
    Directive, from yocto to yotta. A missing prefix is represented separately. -/
def listedPrefix (power : Int) : Bool :=
  [(-24 : Int), -21, -18, -15, -12, -9, -6, -3, -2, -1, 1, 2, 3, 6, 9, 12, 15, 18, 21, 24].contains power

/-- Annex, Chapter I, points 1.3-4. Use gram for prefixes on mass. Among the nondecimal units in point 2
    only gon (grade) takes a prefix. Among the specialised units of point 4, mm Hg does not. -/
def Atom.canTakePrefix : Atom → Bool
  | .base .kilogram | .revolution | .degree | .angleMinute | .angleSecond
  | .minute | .hour | .day | .specialised .millimetreMercury | .customary _ | .other _ => false
  | _ => true

/-- Art. 1(a), Annex, Chapter I, points 1.4 and 2-4. Exact factors for selected listed linear conversions.
    The second entry gives the SI unit in which the first unit has the stated value.
    Customary approximations from Annex, Chapter II are intentionally separate from these exact factors. -/
def Atom.exactScale : Atom → Option (Rat × String)
  | .gram => some (1/1000, "kg")
  | .litre => some (1/1000, "m³")
  | .tonne => some (1000, "kg")
  | .bar => some (100000, "Pa")
  | .minute => some (60, "s")
  | .hour => some (3600, "s")
  | .day => some (86400, "s")
  | .specialised .metricCarat => some (1/5000, "kg")
  | .specialised .are => some (100, "m²")
  | .specialised .tex => some (1/1000000, "kg/m")
  | .specialised .millimetreMercury => some (133322/1000, "Pa")
  | .specialised .barn => some (1/10^28, "m²")
  | _ => none

/-- Arts. 1(a)-(b), Annex, Chapter I, points 1.2-5 and Chapter II. Products, quotients and powers express
    coherent derived units and permitted compounds. Each atom takes at most one prefix;
    this also permits prefixes independently in numerator and denominator. -/
inductive UnitExpr where
  | atom (u : Atom) (prefixPower : Option Int := none)
  | product (left right : UnitExpr)
  | quotient (numerator denominator : UnitExpr)
  | power (u : UnitExpr) (exponent : Int)
  deriving DecidableEq, Repr

/-- Art. 1(b). Of the current EU Member States, Ireland is the one identified by the EU
    summary for the historical derogation. The per-unit finding records actual authorisation
    there on 21 April 1973. No national obligation to use the customary unit is inferred.
    See Directive 2009/3/EC recital 1, and
    <https://eur-lex.europa.eu/legal-content/EN/LSU/?uri=CELEX:31980L0181>. -/
structure Context where
  state : MemberState
  field : Field
  authorisedIn1973 : Customary → Bool := fun _ => false

/-- Arts. 1 and 3. A field-limited Chapter I name used in the wrong field cannot be
    transformed into a non-Chapter-I supplementary unit simply by calling it one. -/
inductive UnitClass where
  | chapterI | chapterII | unlisted | invalidUse | malformed
  deriving DecidableEq, Repr

/-- Art. 1(a)-(b), Annex, Chapter I, points 1-4 and Chapter II. This is the current classification. The
    independent legal routes in Chapters III and IV had expired by the end of 1994 and
    1999 respectively. An obsolete unit can still accompany an SI indication under Art. 3. -/
def Atom.classify (u : Atom) (c : Context) : UnitClass :=
  match u with
  | .specialised s => if s.field == c.field then .chapterI else .invalidUse
  | .customary s =>
    if c.state == .ireland && c.authorisedIn1973 s && s.forField c.field then .chapterII
    else .unlisted
  | .other _ => .unlisted
  | _ => .chapterI

/-- Art. 1(a)-(b), Annex, Chapter I, point 5 and Chapter II. Combining Chapter II with Chapter I is permitted;
    doing so does not turn the resulting customary compound into a Chapter I unit. -/
def UnitClass.combine : UnitClass → UnitClass → UnitClass
  | .malformed, _ | _, .malformed => .malformed
  | .invalidUse, _ | _, .invalidUse => .invalidUse
  | .unlisted, _ | _, .unlisted => .unlisted
  | .chapterII, _ | _, .chapterII => .chapterII
  | _, _ => .chapterI

/-- Arts. 1 and 3. Classify a unit in the actual use. The expression records prescribed
    Chapter I prefixes. Other genuine unit designations can be represented as `Atom.other`
    for testing supplementary indications. In particular, the four additional genuine CGPM
    prefixes can express supplementary units under Art. 3 and recital 6 of Directive 2009/3;
    they do not occur in Annex, Chapter I, point 1.3. See <https://www.bipm.org/en/cgpm-2022/resolution-3>. -/
def UnitExpr.classify (c : Context) : UnitExpr → UnitClass
  | .atom a none => a.classify c
  | .atom a (some exp) =>
    if !a.canTakePrefix then .malformed
    else if listedPrefix exp then a.classify c
    else if [(-30 : Int), -27, 27, 30].contains exp && a.classify c == .chapterI then .unlisted
    else .malformed
  | .product a b | .quotient a b => (a.classify c).combine (b.classify c)
  | .power a _ => a.classify c

/-- Arts. 1 and 3. Units allowed for a primary measurement in the relevant context. -/
def UnitClass.legal (u : UnitClass) : Bool := u == .chapterI || u == .chapterII

/-- Art. 3(3), Annex, Chapter I, points 1.2.2-1.3. Named factors with their integer
    powers. Kilogram and gram with the kilo prefix are the same indicated unit. Spelling
    and symbol variants are normalised by the caller. Distinct unit names such as hertz
    and becquerel do not become identical merely because their dimensions agree. -/
private def UnitExpr.factors : UnitExpr → List ((Atom × Option Int) × Int)
  | .atom .gram (some 3) => [((.base .kilogram, none), 1)]
  | .atom a prefixPower => [((a, prefixPower), 1)]
  | .product a b => a.factors ++ b.factors
  | .quotient a b => a.factors ++ b.factors.map (fun (factor, n) => (factor, -n))
  | .power a k => a.factors.map (fun (factor, n) => (factor, k * n))

/-- Art. 3(3), Annex, Chapter I, point 1.2.2. Reordering or regrouping the same indicated
    factors, including equivalent quotient and negative-power notation, preserves a unit.
    This compares the unit designations rather than testing equality after a conversion. -/
def UnitExpr.sameIndicatedUnit (a b : UnitExpr) : Bool :=
  let left := a.factors
  let right := b.factors
  let totalPower (terms : List ((Atom × Option Int) × Int)) (factor : Atom × Option Int) :=
    (terms.map (fun (key, n) => if key == factor then n else 0)).sum
  (left ++ right).all (fun (factor, _) => totalPower left factor == totalPower right factor)

/-- Art. 2(a)-(b). The model concerns one use of a measuring instrument, measurement or
    quantity indication. Treaty use must be laid down by a binding convention/agreement
    on air transport, sea transport or rail traffic. Ordinary road transport is not listed. -/
inductive Transport where
  | air | sea | rail | other
  deriving DecidableEq, Repr

/-- Art. 2(b). The whole use at issue, including the units in question, is laid down in an
    international convention or agreement binding the EU or a Member State. -/
def treatyUseUnaffected (sector : Transport) (useLaidDownByBindingAgreement : Bool) : Bool :=
  sector != .other && useLaidDownByBindingAgreement

/-- Art. 4. Original products/equipment had to be on the market or in service on the
    adoption date, 20 December 1979. New parts qualify only when necessary to supplement
    or replace a component of such a product or piece of equipment. -/
inductive LegacyUse where
  | none | originalOnMarketOrInServiceAtAdoption | necessaryComponentOfSuchOriginal
  deriving DecidableEq, Repr

/-- Arts. 1-4. National options apply to measuring instruments/indicators only. A case
    concerns one quantity in one context. A treaty finding applies to the whole proposed
    use. Separate unrelated indications or partly treaty-covered uses must be assessed
    separately. `instrumentIndicator` means the indication is borne on the instrument. -/
structure UseCase where
  context : Context
  instrumentIndicator : Bool := false
  singleLegalUnitRequiredOnInstrument : Bool := false
  legalUnitsRequiredOnLegacyIndicator : Bool := false
  legacy : LegacyUse := .none
  transport : Transport := .other
  useLaidDownByBindingAgreement : Bool := false

/-- Art. 3(1), (4). All entries describe one quantity. Equality of quantities includes
    appropriate dimensions and correct conversion, which are findings supplied by the
    caller. Character sizes are in a common positive scale. -/
structure Indication where
  unit : UnitExpr
  size : Nat
  deriving DecidableEq, Repr

/-- Art. 3(1), (4). A main indication with zero or more accompanying indications.
    `chapterIPredominates` records the visual finding independently of the size limit.
    The main entry is the corresponding primary (Chapter I when presenting supplements).
    Where several distinct quantities are marked, assess each group separately. -/
structure Presentation where
  main : Indication
  accompanying : List Indication := []
  sameQuantity : Bool := true
  chapterIPredominates : Bool := true
  deriving Repr

/-- Art. 1 and Art. 3(1)-(4). Other Chapter I indications can appear alongside the main
    indication. Each supplementary indication must have characters no larger than the
    corresponding Chapter I indication, which must also predominate in the presentation.
    A Chapter II unit can stand alone for its authorised use but cannot anchor supplements. -/
def Presentation.ordinarilyPermitted (p : Presentation) (c : Context) : Bool :=
  let anchor := p.main.unit.classify c
  anchor.legal && p.accompanying.all (fun a =>
    match a.unit.classify c with
    | .invalidUse | .malformed => false
    | .chapterI => anchor == .chapterI
    | .chapterII | .unlisted =>
      if anchor == .chapterI then p.chapterIPredominates && a.size ≤ p.main.size
      else a.unit.classify c == .chapterII)

/-- Arts. 1-4. The routes give a legal unit, authorised supplementary indication, preserved
    legacy use, or use unaffected by this Directive under a binding transport agreement.
    National single-unit rules restrict distinct units, not repetitions of the same unit.
    The legacy exception does not dispense with either applicable national instrument rule. -/
def permitted (u : UseCase) (p : Presentation) : Bool :=
  if treatyUseUnaffected u.transport u.useLaidDownByBindingAgreement then true
  else
    let main := p.main.unit.classify u.context
    let single := u.instrumentIndicator && u.singleLegalUnitRequiredOnInstrument
    let legacyLegalOnly := u.legacy != .none && u.instrumentIndicator &&
      u.legalUnitsRequiredOnLegacyIndicator
    let usableLegacy := u.legacy != .none && !legacyLegalOnly &&
      main != .malformed && p.accompanying.all (fun a => a.unit.classify u.context != .malformed)
    (p.accompanying.isEmpty || p.sameQuantity) &&
      (p.main.size > 0 && p.accompanying.all (fun a => a.size > 0)) &&
      (!legacyLegalOnly || (main.legal && p.accompanying.all (fun a => (a.unit.classify u.context).legal))) &&
      (!single || (main.legal && p.accompanying.all (fun a => a.unit.sameIndicatedUnit p.main.unit))) &&
      (p.ordinarilyPermitted u.context || usableLegacy)

/-- Art. 2(a). For a measurement made or an instrument used with one unit, there is no
    supplementary display to compare. The positive size here drops out of the decision.
    For actual marks on a measuring instrument, set the indicator flag in the case. -/
def permittedMeasurement (u : UseCase) (unit : UnitExpr) : Bool :=
  permitted u { main := ⟨unit, 1⟩ }

/-- Art. 1(b), Annex, Chapter II. An imperial pint on its own for an ordinary modern non-treaty
    use needs the historical state authorisation and the stipulated beer, cider or milk use. -/
theorem standalone_pint (c : Context) :
    permittedMeasurement {context := c} (.atom (.customary .pint)) =
      (c.state == .ireland && c.authorisedIn1973 .pint && Customary.pint.forField c.field) := by
  cases h : (c.state == .ireland && c.authorisedIn1973 .pint && Customary.pint.forField c.field) <;>
    simp [permittedMeasurement, permitted, Presentation.ordinarilyPermitted, UnitExpr.classify,
      Atom.classify, treatyUseUnaffected, UnitClass.legal, h]

/-- Art. 2(b). A use actually laid down by a binding agreement in a listed transport field
    is unaffected even if the ordinary unit or measuring-instrument rules would prohibit it. -/
theorem binding_transport_use {u : UseCase} (p : Presentation)
    (h : treatyUseUnaffected u.transport u.useLaidDownByBindingAgreement = true) :
    permitted u p = true := by simp [permitted, h]

/-- Art. 3(4). For a display with a single Chapter I anchor, an oversized non-Chapter-I
    supplementary indication precludes recognition under the ordinary presentation rules. -/
theorem oversized_supplement {c : Context} {p : Presentation} {a : Indication}
    (h₁ : p.main.unit.classify c = .chapterI) (h₂ : a.unit.classify c = .unlisted)
    (ha : a ∈ p.accompanying) (hs : p.main.size < a.size) :
    p.ordinarilyPermitted c = false := by
  apply Bool.eq_false_iff.mpr
  intro h
  have hall := (Bool.and_eq_true_iff.mp h).2
  rw [List.all_eq_true] at hall
  have bad := hall a ha
  simp [h₁, h₂, Nat.not_le_of_lt hs] at bad

/-- Art. 5. For information processing in the scope of paragraph 1 of the referenced
    standard, the Directive specifies ISO 2955 of 15 May 1983. Its technical mapping is
    external. -/
def applicableCharacterStandard (inParagraphOne : Bool) : Option String :=
  if inParagraphOne then some "ISO 2955:1983-05-15" else none

/-- Arts. 6 and 7(a). The original national provisions applied, and Directive 71/354/EEC
    was repealed, from 1 October 1981. -/
def originalApplicationAndRepeal : Date := ⟨1981, 10, 1⟩

/-- Art. 6a requires further examination of implementation issues, particularly
    supplementary indications, and measures if necessary. The caller supplies procedural
    compliance where measures are necessary. The express reference is to Art. 18 of
    71/316/EEC; Directive 2009/34/EC, Art. 20 and Annex IV correlated it with Art. 17,
    since deleted by Regulation 2019/1243. No new legislative power is inferred here. -/
def implementationExamined (examined measuresNeeded appropriateMeasuresByApplicableProcedure :
    Bool) : Bool :=
  examined && (!measuresNeeded || appropriateMeasuresByApplicableProcedure)

/-- Art. 6b. Report on monitored market developments, addressing the internal market
    and international trade, to both institutions by 31 December 2019, with proposals
    where appropriate. This tests discharge of the one-off duty. -/
def reportDutyMet (submitted : Date) (monitoredAndReported toParliament toCouncil
    proposalsAppropriate proposalsAccompany : Bool) : Bool :=
  decide submitted.Valid && submitted ≤ (⟨2019, 12, 31⟩ : Date) && monitoredAndReported &&
    toParliament && toCouncil && (!proposalsAppropriate || proposalsAccompany)

/-- Art. 7(a). Both adoption and publication were required before 1 July 1981; the
    Commission must be informed. -/
def transpositionDutyMet (adopted published : Date) (commissionInformed : Bool)
    (appliedFrom : Date) : Bool :=
  decide adopted.Valid && decide published.Valid && adopted < (⟨1981, 7, 1⟩ : Date) &&
    published < (⟨1981, 7, 1⟩ : Date) && commissionInformed && appliedFrom == originalApplicationAndRepeal

/-- Art. 7(b). From notification on 21 December 1979, sufficiently early notice of a
    Member State's intended domestic measure in this field must allow Commission comments. -/
def draftNoticeDutyMet (onDate : Date) (draftInField informedInTime : Bool) : Bool :=
  decide onDate.Valid && (onDate < (⟨1979, 12, 21⟩ : Date) || !draftInField || informedInTime)

/-- Art. 8. Addressees of the Directive are the Member States. -/
def addressees : String := "Member States"

end EuLaw.InternalMarket.MeasurementUnits
