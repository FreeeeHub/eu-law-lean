import EuLawLean.InternalMarket.MeasurementUnits

/-! # Cases for Directive 80/181/EEC, Arts. 1-8 and Annex Chapters I-II -/

namespace EuLaw.InternalMarket.MeasurementUnits.Tests

private def france : Context := ⟨.france, .general, fun _ => false⟩
private def pubIreland : Context := ⟨.ireland, .dispenseDraughtBeerOrCider, fun _ => true⟩
private def ordinary : UseCase := {context := france}
private def imperialPint : UnitExpr := .atom (.customary .pint)
private def litre : UnitExpr := .atom .litre
private def gallon : UnitExpr := .atom (.other "imperial gallon")

-- New constants define the base units. Scale factors are exact rational numbers.
#guard BaseUnit.kilogram.definition.2 == (662607015, -42)
#guard BaseUnit.mole.definition.2 == (602214076, 15)
#guard celsiusHundredths 27315 == 0
#guard celsiusHundredths 0 == -27315
#guard celsiusHundredths 29315 == 2000
#guard Atom.litre.exactScale == some (1/1000, "m³")
#guard Atom.bar.exactScale == some (100000, "Pa")
#guard (Atom.specialised .metricCarat).exactScale == some (1/5000, "kg")
#guard (Atom.specialised .millimetreMercury).exactScale == some (133.322, "Pa")

-- Kilogram, milligram, millilitre, microradian and kiloelectronvolt.
#guard permittedMeasurement ordinary (.atom (.base .kilogram))
#guard permittedMeasurement ordinary (.atom .gram (some (-3)))
#guard permittedMeasurement ordinary (.atom .litre (some (-3)))
#guard permittedMeasurement ordinary (.atom (.named .radian) (some (-6)))
#guard permittedMeasurement ordinary (.atom .electronvolt (some 3))
#guard permittedMeasurement ordinary (.atom (.named .katal))
#guard !permittedMeasurement ordinary (.atom (.base .kilogram) (some (-3)))
#guard !permittedMeasurement ordinary (.atom .hour (some 3))
#guard permittedMeasurement ordinary (.atom .gon (some (-3)))
#guard !permittedMeasurement ordinary (.atom .degree (some (-3)))
#guard listedPrefix (-24) && listedPrefix 24 && !listedPrefix 27 && !listedPrefix 0

-- Square metres, coherent pressure and composite units with prefixed denominators.
#guard permittedMeasurement ordinary (.power (.atom (.base .metre)) 2)
#guard permittedMeasurement ordinary
  (.quotient (.atom (.named .newton)) (.power (.atom (.base .metre)) 2))
#guard permittedMeasurement ordinary (.quotient (.atom .gram) (.atom .litre (some (-3))))

private def farmland : UseCase := {context := {france with field := .farmOrBuildingLandArea}}
private def pressure : UseCase := {context := {france with field := .bodyFluidPressure}}
#guard permittedMeasurement farmland (.atom (.specialised .are) (some 2)) -- hectare
#guard !permittedMeasurement ordinary (.atom (.specialised .are))
#guard permittedMeasurement pressure (.atom (.specialised .millimetreMercury))
#guard !permittedMeasurement pressure (.atom (.specialised .millimetreMercury) (some (-3)))
#guard !permittedMeasurement ordinary (.atom (.specialised .var))
#guard permittedMeasurement {context := {france with field := .reactivePower}}
  (.atom (.specialised .var))

-- Each branch of the Irish derogation is tied to both historic authorisation and actual use.
#guard permittedMeasurement {context := pubIreland} imperialPint
#guard !permittedMeasurement {context := {pubIreland with authorisedIn1973 := fun _ => false}}
  imperialPint
#guard !permittedMeasurement {context := {pubIreland with state := .france}} imperialPint
#guard permittedMeasurement {context := {pubIreland with field := .milkInReturnableContainers}}
  imperialPint
#guard !permittedMeasurement {context := {pubIreland with field := .general}} imperialPint
#guard !permittedMeasurement {context := pubIreland} (.atom (.other "US liquid pint"))
#guard !permittedMeasurement {context := pubIreland} gallon
private def roadIreland : UseCase := {context := {pubIreland with field := .roadTrafficSignsDistanceOrSpeed}}
#guard permittedMeasurement roadIreland (.quotient (.atom (.customary .mile)) (.atom .hour))
#guard !permittedMeasurement ordinary (.quotient (.atom (.customary .mile)) (.atom .hour))
#guard permittedMeasurement {context := {pubIreland with field := .preciousMetalTransaction}}
  (.atom (.customary .troyOunce))
#guard !permittedMeasurement {context := {pubIreland with field := .preciousMetalTransaction}}
  (.atom (.other "avoirdupois ounce"))

-- Each supplementary unit must accompany the corresponding Chapter I indication with no
-- larger characters. Equality of type size still requires predominance in the presentation.
private def dual : Presentation := {main := ⟨litre, 10⟩, accompanying := [⟨imperialPint, 10⟩]}
#guard permitted ordinary dual
#guard !permitted ordinary {dual with chapterIPredominates := false}
#guard !permitted ordinary {dual with accompanying := [⟨imperialPint, 11⟩]}
#guard permitted ordinary {dual with accompanying := [⟨imperialPint, 9⟩, ⟨gallon, 10⟩]}
#guard !permitted ordinary {dual with accompanying := [⟨imperialPint, 9⟩, ⟨gallon, 11⟩]}
#guard !permitted ordinary {dual with sameQuantity := false}
#guard !permitted {context := pubIreland} {main := ⟨imperialPint, 10⟩, accompanying := [⟨gallon, 9⟩]}
private def ronnagram : UnitExpr := .atom .gram (some 27)
#guard !permittedMeasurement ordinary ronnagram
#guard permitted ordinary {main := ⟨.atom (.base .kilogram), 11⟩, accompanying := [⟨ronnagram, 9⟩]}

private def singleScale : UseCase := {ordinary with
  instrumentIndicator := true, singleLegalUnitRequiredOnInstrument := true}
#guard !permitted singleScale dual
#guard permitted {ordinary with singleLegalUnitRequiredOnInstrument := true} dual
#guard permitted singleScale {
  main := ⟨.atom (.base .kilogram), 10⟩, accompanying := [⟨.atom .gram (some 3), 9⟩]}

-- Two faces of a torque instrument can use the same named factors in either order.
private def newton : UnitExpr := .atom (.named .newton)
private def metre : UnitExpr := .atom (.base .metre)
#guard permitted singleScale {main := ⟨.product newton metre, 10⟩,
                              accompanying := [⟨.product metre newton, 9⟩]}
#guard (UnitExpr.quotient newton (.power metre 2)).sameIndicatedUnit
  (.product (.power metre (-2)) newton)
#guard !(.atom (.named .hertz) : UnitExpr).sameIndicatedUnit (.atom (.named .becquerel))
#guard !(.atom .gram (some (-3)) : UnitExpr).sameIndicatedUnit (.atom .gram)

-- An aircraft's indicated altitude can use the treaty route, subject to the actual instrument.
#guard permittedMeasurement {ordinary with transport := .air, useLaidDownByBindingAgreement := true}
  (.atom (.customary .foot))
#guard !permittedMeasurement {ordinary with transport := .air} (.atom (.customary .foot))
#guard !permittedMeasurement {ordinary with transport := .other, useLaidDownByBindingAgreement := true}
  (.atom (.customary .foot))
#guard treatyUseUnaffected .sea true && treatyUseUnaffected .rail true
-- A replacement gauge for machinery on the market on 20 December 1979. A new machine does
-- not share this entitlement, and a domestic indicator requirement can qualify it.
private def oldGauge : UseCase := {ordinary with
  instrumentIndicator := true, legacy := .necessaryComponentOfSuchOriginal}
private def psi : UnitExpr := .atom (.other "pound-force per square inch")
#guard permittedMeasurement oldGauge psi
#guard !permittedMeasurement oldGauge (.atom (.base .kilogram) (some 3))
#guard permittedMeasurement {ordinary with legacy := .originalOnMarketOrInServiceAtAdoption} psi
#guard !permittedMeasurement ordinary psi
#guard !permittedMeasurement {oldGauge with legalUnitsRequiredOnLegacyIndicator := true} psi
#guard !permittedMeasurement {oldGauge with singleLegalUnitRequiredOnInstrument := true} psi
private def legalIndicator : UseCase := {oldGauge with legalUnitsRequiredOnLegacyIndicator := true}
#guard !permitted legalIndicator {main := ⟨.atom .bar, 10⟩, accompanying := [⟨psi, 9⟩]}
#guard permitted legalIndicator {main := ⟨.atom .bar, 10⟩,
                                 accompanying := [⟨.atom (.named .pascal), 9⟩]}
#guard permittedMeasurement {oldGauge with
  instrumentIndicator := false, legalUnitsRequiredOnLegacyIndicator := true} psi

#guard applicableCharacterStandard true == some "ISO 2955:1983-05-15"
#guard applicableCharacterStandard false == none
#guard implementationExamined true false false
#guard !implementationExamined true true false
#guard reportDutyMet ⟨2019,12,31⟩ true true true true true
#guard !reportDutyMet ⟨2020,1,1⟩ true true true false false
#guard !reportDutyMet ⟨2019,12,31⟩ true true false false false
#guard !reportDutyMet ⟨2019,12,31⟩ true true true true false
#guard transpositionDutyMet ⟨1981,6,30⟩ ⟨1981,6,30⟩ true ⟨1981,10,1⟩
#guard !transpositionDutyMet ⟨1981,6,30⟩ ⟨1981,7,1⟩ true ⟨1981,10,1⟩
#guard draftNoticeDutyMet ⟨1979,12,20⟩ true false
#guard !draftNoticeDutyMet ⟨1979,12,21⟩ true false
#guard draftNoticeDutyMet ⟨2026,12,13⟩ true true

end EuLaw.InternalMarket.MeasurementUnits.Tests
