import EuLawLean.Transport.CleanVehicles

/-!
# Directive 2009/33/EC: concrete cases

Authorities, contracts and fleets are invented illustrations; the targets are those of the
Annex.
-/

namespace EuLaw.Transport.CleanVehiclesTests

open EuLaw.Time EuLaw.Transport.CleanVehicles

/-! ## Art. 4: vehicles -/

-- Art. 4(4)(a): a battery-electric car.
def bevCar : Vehicle := { category := .M1, co2GPerKm := 0 }
-- Art. 4(4)(a): a plug-in hybrid van at 45 g/km, PN and NOx at 50 % and 70 % of the limits.
def phevVan : Vehicle := { category := .N1, co2GPerKm := 45, rde := [⟨30, 60⟩, ⟨42, 60⟩] }
-- Art. 4(4)(a): the same van with NOx at 85 % of the limit.
def dirtyPhev : Vehicle := { phevVan with rde := [⟨30, 60⟩, ⟨51, 60⟩] }
-- Art. 4(4)(a): a diesel car at 120 g/km.
def dieselCar : Vehicle := { category := .M1, co2GPerKm := 120 }
-- Art. 4(5): a battery-electric city bus, Class I.
def eBus : Vehicle := { category := .M3, fuel := .electricity, hasICE := false }
-- Art. 4(4)(b): a CNG city bus, Class I.
def cngBus : Vehicle := { category := .M3, fuel := .otherAlternative }
-- Art. 4(4)(b): a diesel bus, Class I.
def dieselBus : Vehicle := { category := .M3 }
-- Footnote (*1): a battery-electric double-decker.
def eDoubleDecker : Vehicle := { eBus with doubleDecker := true }
-- Art. 3(2)(b): an electric coach, Class III.
def eCoach : Vehicle := { eBus with busClass := .classIII }
-- Art. 4(5): a hydrogen-engine refuse truck at 0,5 g CO2/kWh.
def h2Truck : Vehicle := { category := .N3, fuel := .hydrogen, engineMgPerKWh := some 500 }
-- Art. 4(4)(b): an HVO refuse truck, unblended.
def hvoTruck : Vehicle := { category := .N3, fuel := .syntheticParaffinic }
-- Art. 4(4)(b): a B30 truck (biodiesel blended with fossil diesel).
def b30Truck : Vehicle := { category := .N2, fuel := .liquidBiofuel, blendedWithFossil := true }
-- Art. 4(4)(b): biofuel from high ILUC-risk feedstock.
def palmTruck : Vehicle := { category := .N3, fuel := .liquidBiofuel, highILUCRisk := true }

#guard isClean ⟨2024, 3, 1⟩ bevCar
#guard isClean ⟨2027, 3, 1⟩ bevCar
#guard isClean ⟨2024, 3, 1⟩ phevVan
#guard !isClean ⟨2026, 1, 1⟩ phevVan
#guard !isClean ⟨2024, 3, 1⟩ dirtyPhev
#guard !isClean ⟨2024, 3, 1⟩ dieselCar
#guard isClean ⟨2024, 3, 1⟩ eBus && zeroEmissionHD eBus
#guard isClean ⟨2024, 3, 1⟩ cngBus && !zeroEmissionHD cngBus
#guard !isClean ⟨2024, 3, 1⟩ dieselBus
#guard zeroEmissionHD h2Truck
#guard heavyClean hvoTruck && !zeroEmissionHD hvoTruck
#guard !heavyClean b30Truck
#guard !heavyClean palmTruck
-- Art. 4(5): 1 g CO2/kWh exactly is not "less than 1 g".
#guard !zeroEmissionHD { h2Truck with engineMgPerKWh := some 1000 }
-- Art. 4(4): a light-duty vehicle cannot be a heavy-duty clean vehicle even if electric.
#guard !heavyClean { bevCar with fuel := .electricity, hasICE := false }

/-! ## Art. 3: scope -/

#guard eBus.inScope
#guard !eCoach.inScope
#guard !({ eBus with busClass := .classB } : Vehicle).inScope
#guard ({ eBus with busClass := .classA } : Vehicle).inScope
#guard !({ bevCar with art3_2aExcluded := true } : Vehicle).inScope

-- Art. 2: a Member State exempting the optional categories.
def exempting : NationalChoice := { exemptArt2 := true }
-- Art. 3(1)(b): a Member State with a EUR 1 000 000 threshold for public service contracts.
def strict : NationalChoice := { pscThresholdCents := 100_000_000 }
-- Art. 3(1)(b): a threshold above the cap of Regulation 1370/2007.
def tooHigh : NationalChoice := { pscThresholdCents := 150_000_000 }
-- Art. 3(1)(b): the SME figure allows up to EUR 2 000 000.
def smeState : NationalChoice := { pscThresholdCents := 150_000_000, smeFigure := true }

#guard strict.valid
#guard !tooHigh.valid
#guard smeState.valid
#guard !(({ eBus with art2Exemptible := true } : Vehicle).counted exempting)
#guard ({ eBus with art2Exemptible := true } : Vehicle).counted {}

-- Art. 3(1)(a): a municipal purchase of 40 electric and 60 CNG buses, call sent in March 2026.
def busPurchase : Contract :=
  { kind := .supply .purchase, callForCompetition := some ⟨2026, 3, 2⟩,
    procedureStart := ⟨2026, 3, 2⟩, award := ⟨2026, 9, 15⟩,
    fleet := [(40, eBus), (60, cngBus)] }

-- Art. 3(1)(b): a bus concession of EUR 12 000 000 a year, 30 e-buses and 70 diesel buses.
def concession : Contract :=
  { kind := .publicService, annualValueCents := 1_200_000_000,
    callForCompetition := some ⟨2027, 1, 10⟩, procedureStart := ⟨2027, 1, 10⟩,
    award := ⟨2027, 11, 30⟩, fleet := [(30, eBus), (70, dieselBus)] }

-- Art. 3(1)(c): refuse collection (CPV 90511000-2) with 10 hydrogen and 20 diesel trucks.
def refuse : Contract :=
  { kind := .service "90511000-2", procedureStart := ⟨2026, 4, 1⟩,
    callForCompetition := some ⟨2026, 4, 1⟩, award := ⟨2026, 7, 1⟩,
    fleet := [(10, h2Truck), (20, { category := .N3 })] }

-- Art. 3(1)(c): a CPV code outside Table 1 (vehicle repair, invented code for the test).
def repair : Contract := { refuse with kind := .service "50110000-9" }

-- Art. 3(1), last subparagraph: a call sent on 2 August 2021 itself.
def earlyCall : Contract :=
  { busPurchase with callForCompetition := some ⟨2021, 8, 2⟩, award := ⟨2021, 12, 1⟩ }

-- Art. 3(1)(a): below the thresholds of Directive 2014/24, no obligation.
def smallPurchase : Contract := { busPurchase with obligedToApplyProcurement := false }

#guard busPurchase.inScope {}
#guard concession.inScope strict
#guard refuse.inScope {}
#guard !repair.inScope {}
#guard !earlyCall.inScope {}
#guard !smallPurchase.inScope {}
-- Art. 3(1)(b): a small concession of EUR 800 000 a year is outside the strict Member State's
-- scope but inside that of a Member State with no threshold.
#guard !({ concession with annualValueCents := 80_000_000 } : Contract).inScope strict
#guard ({ concession with annualValueCents := 80_000_000 } : Contract).inScope {}

-- Art. 3(1)(a): Directive 2014/24 thresholds (sub-central supplies: EUR 216 000 in 2026).
def subCentralSupply : EuLaw.Procurement.Procurement := { type := .supplies, authority := .subCentral }
#guard procurementObligation false ⟨2026, 3, 2⟩ subCentralSupply 250000 == some true
#guard procurementObligation false ⟨2026, 3, 2⟩ subCentralSupply 200000 == some false
-- Art. 3(1)(a): Directive 2014/25 thresholds (utilities supplies: EUR 432 000 in 2026).
#guard procurementObligation true ⟨2026, 3, 2⟩ subCentralSupply 400000 == some false
#guard procurementObligation true ⟨2030, 3, 2⟩ subCentralSupply 400000 == none

/-! ## Art. 5: periods and targets -/

#guard periodIndex ⟨2023, 5, 1⟩ == some 0
#guard periodIndex ⟨2028, 5, 1⟩ == some 1
#guard periodIndex ⟨2033, 5, 1⟩ == some 2
#guard periodIndex ⟨2020, 5, 1⟩ == none

#guard target .lightDuty .germany 0 == 3850
#guard target .lightDuty .bulgaria 1 == 1760
#guard target .truck .finland 0 == 900 && target .truck .finland 1 == 1500
#guard target .truck .cyprus 1 == 1300
#guard target .bus .france 0 == 4300 && target .bus .france 1 == 6100
#guard target .bus .romania 1 == 3300
#guard target .bus .poland 2 == target .bus .poland 1
#guard !Row.unitedKingdom.isMemberState

-- Footnote (*1): zero-emission bus shares.
#guard zeBusTarget .netherlands 1 false == 3250
#guard zeBusTarget .ireland 0 false == 2250
#guard zeBusTarget .ireland 0 true == 1125
#guard zeBusTarget .ireland 1 true == 3250

/-! ## Art. 5: compliance of an aggregate -/

-- Second reference period, buses: the purchase (40 e-buses, 60 CNG) and the concession.
def busTally2 : Tally := tally strict .bus 1 [busPurchase, concession, refuse]
#guard busTally2 == { total := 200, clean := 130, zeroEmission := 70, doubleDecker := 0 }
-- Netherlands: 65 % clean met exactly (130 of 200); zero-emission 35 % >= 32,5 %.
#guard complies .netherlands 1 .bus busTally2
-- Without the CNG buses counted as clean the target fails.
#guard !complies .netherlands 1 .bus { busTally2 with clean := 100 }

-- Trucks, second period: 10 hydrogen of 30 is 33,3 %, above 15 %.
def truckTally2 : Tally := tally strict .truck 1 [busPurchase, concession, refuse]
#guard truckTally2 == { total := 30, clean := 10, zeroEmission := 10, doubleDecker := 0 }
#guard complies .germany 1 .truck truckTally2

-- First period: a fleet of double-deckers (Ireland), 45 clean of 100, 12 zero-emission.
def dd2024 : Tally := { total := 100, clean := 45, zeroEmission := 12, doubleDecker := 90 }
#guard dd2024.doubleDeckerRelief
#guard complies .ireland 0 .bus dd2024
#guard !complies .ireland 0 .bus { dd2024 with doubleDecker := 80 }

-- Light-duty, first period: 38 of 100 clean in Germany fails, in Bulgaria succeeds.
def light2024 : Tally := { total := 100, clean := 38 }
#guard !complies .germany 0 .lightDuty light2024
#guard complies .bulgaria 0 .lightDuty light2024
-- Art. 5(1): no vehicles, no failure.
#guard complies .germany 1 .truck {}

/-! ## Arts. 9 to 12 -/

#guard entryIntoForce == ⟨2009, 6, 4⟩
#guard memberStateReportDue 1 == ⟨2031, 4, 18⟩
#guard commissionReportDue 1 == ⟨2032, 4, 18⟩
#guard writtenProcedureTerminated true 0 27
#guard !writtenProcedureTerminated false 13 27

-- Arts. 1, 8, 9 and 10.
#guard impactsConsidered.length == 3 && objectives.length == 2
#guard art9Outcome .noOpinion == .mayAdopt && art9Outcome .negative == .cannotAdopt
#guard !({ measuresTaken := true, futureActivities := true, vehicleNumbersAndCategories := false } : MSReport).complete
#guard tedDataCovers 'c' && !tedDataCovers 'b'

end EuLaw.Transport.CleanVehiclesTests
