import EuLawLean.Chemicals.Registration
import EuLawLean.Chemicals.Articles
import EuLawLean.Chemicals.Authorisation
import EuLawLean.Chemicals.Restrictions

/-!
# REACH: tests with illustrative cases

The substances are real, the companies, quantities and products are invented for illustration.
-/

namespace EuLaw.Chemicals.REACH.Tests

open EuLaw.Time
open EuLaw.Chemicals.REACH.Registration EuLaw.Chemicals.REACH.Articles
open EuLaw.Chemicals.REACH.Authorisation EuLaw.Chemicals.REACH.Restrictions

/-! ## Registration -/

-- An importer of 800 kg of ethanol per year: below one tonne, no registration.
#guard mustRegister false 800 == false
#guard band 800 == .below1
-- Exactly one tonne: "one tonne or more".
#guard mustRegister false 1000 == true
-- 45 t of a solvent: Annexes VII and VIII, CSR required.
#guard band 45000 == .t10to100
#guard requiredAnnexes (band 45000) == [.VII, .VIII]
#guard csrRequired false 45000
-- 9,999 t: no CSR.
#guard !csrRequired false 9999
-- 2 500 t of titanium dioxide: all four annexes, IX and X as testing proposals.
#guard requiredAnnexes (band 2500000) == [.VII, .VIII, .IX, .X]
#guard (requiredAnnexes (band 2500000)).filter viaTestingProposal == [.IX, .X]
-- A 50 t substance does not need the 90-day study (Annex IX, 8.6.2) but needs the 28-day one.
#guard !((requiredEndpoints {} 50000).any (·.sec == "8.6.2"))
#guard (requiredEndpoints {} 50000).any (·.sec == "8.6.1")
-- 150 t: the 90-day study is required (by testing proposal).
#guard (requiredEndpoints {} 150000).any (·.sec == "8.6.2")
-- Art. 12(1)(b): a 3 t phase-in substance without Annex III criteria: physchem only.
#guard (requiredEndpoints { phaseIn := true } 3000).all (·.sec.startsWith "7.")
#guard (requiredEndpoints { phaseIn := true } 3000).length == 15
-- With an Annex III criterion: the full Annex VII.
#guard (requiredEndpoints { phaseIn := true, annexIII := true } 3000).length == 23
-- Art. 3(30) and 2019/1692, Art. 1. One actor's initial registration of a phase-in
-- substance, with qualifying production in the three preceding calendar years.
private def belowThresholdHistory : ThreeYearHistory := ⟨800, 800, 800⟩
private def stockImporter (d : Date) : Situation := {
  substance := { phaseIn := true }, kgPerYear := 1100, registered := false, date := d,
  precedingThreeYears := some belowThresholdHistory }
#guard averageReaches 800 1100 1400 1000
#guard !averageReaches 999 1000 1000 1000
#guard averageReaches 999 1000 1001 1000
#guard !(stockImporter ⟨2019,12,31⟩).registrationRequired
#guard (stockImporter ⟨2020,1,1⟩).registrationRequired
#guard (stockImporter ⟨2026,12,13⟩).registrationRequired
#guard !mayManufactureOrPlace (stockImporter ⟨2026,12,13⟩)
#guard mayManufactureOrPlace (stockImporter ⟨2019,12,31⟩)
#guard mayManufactureOrPlace {stockImporter ⟨2026,12,13⟩ with registered := true}
-- Conversely, high earlier volumes cannot bring 999 kg in 2026 over the threshold.
#guard !annualQuantityReaches ⟨2026,12,13⟩ true false 999 1000 (some ⟨1100,1100,1100⟩)
#guard annualQuantityReaches ⟨2026,12,13⟩ true false 1000 1000 (some belowThresholdHistory)
#guard annualQuantityReaches ⟨2019,12,31⟩ false false 1100 1000 (some belowThresholdHistory)
#guard annualQuantityReaches ⟨2019,12,31⟩ true false 1100 1000 none
#guard annualQuantityReaches ⟨2019,12,31⟩ true true 1100 1000 (some belowThresholdHistory)

-- Phase-in deadlines (Art. 23).
-- Benzene (CMR cat. 1 under 67/548) at 5 t: 1 December 2010.
#guard phaseInDeadline true false 5000 == some ⟨2010, 12, 1⟩
-- An R50/53 substance at 200 t: 2010; at 50 t: 2018.
#guard phaseInDeadline false true 200000 == some ⟨2010, 12, 1⟩
#guard phaseInDeadline false true 50000 == some ⟨2018, 6, 1⟩
-- 1 500 t: 2010; 300 t: 2013; 20 t: 2018.
#guard phaseInDeadline false false 1500000 == some ⟨2010, 12, 1⟩
#guard phaseInDeadline false false 300000 == some ⟨2013, 6, 1⟩
#guard phaseInDeadline false false 20000 == some ⟨2018, 6, 1⟩

-- Art. 5: a pre-registered 20 t phase-in substance could be marketed unregistered in 2017, not
-- in 2019.
def phaseIn20t (d : Date) : Situation :=
  { substance := { phaseIn := true }, kgPerYear := 20000, registered := false,
    preRegistered := true, maxKgSince2007 := 20000, date := d }
#guard mayManufactureOrPlace (phaseIn20t ⟨2017, 3, 1⟩)
#guard !mayManufactureOrPlace (phaseIn20t ⟨2019, 3, 1⟩)
-- Without pre-registration it had to be registered from 1 June 2008.
#guard !mayManufactureOrPlace { phaseIn20t ⟨2009, 3, 1⟩ with preRegistered := false }
#guard mayManufactureOrPlace { phaseIn20t ⟨2008, 3, 1⟩ with preRegistered := false }

/-! ## SVHCs and articles -/

-- DEHP: reprotoxic 1B and endocrine disruptor: Art. 57(c) and (f).
def dehpHazards : Hazards := { reprotoxic := some .cat1B, equivalentConcern := true }
#guard art57Points dehpHazards == [.c, .f]
-- A PBT/vPvB substance such as UV-328.
#guard art57Points { pbt := true, vpvb := true } == [.d, .e]
-- A skin sensitiser only: not an SVHC.
#guard !meetsArt57 {}

-- C-106/14: a 2 kg office chair, with a 50 g PVC armrest pad containing 0,2 % DEHP (100 mg),
-- the rest free of DEHP. Whole product: 0,005 %; armrest: 0,2 %.
def chair : ComplexProduct :=
  [{ name := "frame", massMg := 1500000, svhcMg := 0 },
   { name := "seat", massMg := 450000, svhcMg := 0 },
   { name := "armrest pad", massMg := 50000, svhcMg := 100 }]
#guard !wholeProductAbove01 chair
#guard (componentsAbove01 chair).map (·.name) == ["armrest pad"]
#guard art33DutyProduct true chair
-- Exactly 0,1 % is not "above".
#guard !above01 { massMg := 100000, svhcMg := 100 }

-- Art. 33(2): consumer request received Friday 4 December 2026; 45 days end on Monday
-- 18 January 2027 (17 January 2027 is a Sunday).
#guard Date.ofDays (consumerAnswerDue [] ⟨2026, 12, 4⟩) == ⟨2027, 1, 18⟩

-- Art. 7(1). Same substance and actor: 600 kg in articles with intended release,
-- 500 kg in a different type that does not intentionally release it.
private def annualLine (count mg : Nat) (release : Bool) : ArticleLine :=
  { article := {massMg := 500000, svhcMg := mg}, units := count, intendedRelease := release }
private def releasing := annualLine 600000 1000 true
private def nonreleasing := annualLine 500000 1000 false
#guard substanceMgAll [releasing, nonreleasing] == 1100000000
#guard !art7_1Registration false [releasing, nonreleasing]
#guard !art7_1Registration false [releasing, annualLine 400000 1000 true]
-- All the substance in qualifying articles counts, not merely the portion released.
#guard art7_1Registration false [releasing, annualLine 400000 1000 true, annualLine 1 1 true]
#guard !art7_1Registration true [releasing, {nonreleasing with intendedRelease := true}]
#guard art7_1Registration false [releasing, {nonreleasing with intendedRelease := true}]

-- Art. 7(2): an importer of 2 million cables, each 1 kg of sheath with 0,6 g of a candidate
-- substance (0,06 %, below the threshold), and 500 000 plugs of 100 g with 2,5 g (2,5 %).
def cables : List ArticleLine :=
  [{ article := { name := "cable sheath", massMg := 1000000, svhcMg := 600 }, units := 2000000 },
   { article := { name := "plug", massMg := 100000, svhcMg := 2500 }, units := 500000 }]
-- All articles: 1,2 t + 1,25 t; counted for Art. 7(2): only the plugs, 1,25 t: notification.
#guard substanceMgAll cables == 2450000000
#guard substanceMgAbove01 cables == 1250000000
#guard art7_2Notification true false false cables
-- Exposure excluded (Art. 7(3)): no notification.
#guard !art7_2Notification true true false cables
-- The exposure exclusion requires appropriate instructions to the recipient. Neither a
-- sub-threshold volume nor registration for the relevant use invokes that route.
#guard art7_3Instructions true true false cables
#guard !art7_3Instructions true false false cables
#guard !art7_3Instructions true true true cables
#guard !art7_3Instructions false true false cables
#guard !art7_3Instructions true true false [annualLine 1000000 1000 false]
-- EU-purchased plugs are outside the assembler's Art. 7(2) inventory. The same plug
-- supplied with the finished product retains its Art. 33 disclosure threshold.
private def sourcedPlug : Article := {name := "plug", massMg := 100000, svhcMg := 2500}
#guard !art7_2Notification true false false []
#guard art7_2Notification true false false [{article := sourcedPlug, units := 500000}]
#guard art33DutyProduct true [sourcedPlug]
-- Half the plugs: 0,625 t: below one tonne.
#guard !art7_2Notification true false false
  [{ article := { name := "plug", massMg := 100000, svhcMg := 2500 }, units := 250000 }]
-- Art. 7(7). First list and the cutoff six months before first application.
#guard notificationDue ⟨2008,10,28⟩ == ⟨2011,6,1⟩
#guard notificationDue ⟨2010,12,1⟩ == ⟨2011,6,1⟩
#guard notificationDue ⟨2010,12,2⟩ == ⟨2011,6,2⟩
-- Hypothetical later listing: six months end on Sunday 3 November; a local public
-- holiday on Monday extends the filing period by one further day.
#guard notificationDue ⟨2024,5,3⟩ == ⟨2024,11,4⟩
#guard notificationDue ⟨2024,5,3⟩ [⟨2024,11,4⟩] == ⟨2024,11,5⟩
-- A substance added on 4 February 2026: notify by 4 August 2026.
#guard notificationDue ⟨2026, 2, 4⟩ == ⟨2026, 8, 4⟩

/-! ## Authorisation -/

-- Chromium trioxide plating on 10 December 2026, no authorisation, no application: prohibited.
#guard !permitted { dates := chromiumTrioxide.general, date := ⟨2026, 12, 10⟩ }
-- Applied on 1 March 2016 (before 21 March 2016), no decision yet: permitted.
#guard permitted { dates := chromiumTrioxide.general, date := ⟨2026, 12, 10⟩,
                   application := some ⟨2016, 3, 1⟩ }
-- Applied too late (1 June 2016): prohibited.
#guard !permitted { dates := chromiumTrioxide.general, date := ⟨2026, 12, 10⟩,
                    application := some ⟨2016, 6, 1⟩ }
-- DEHP in medical devices (entry 4, point (c), Regulation 2023/2482): sunset 1 July 2030.
#guard (dehp.datesFor (some "medical devices (Regulations 2017/745 and 2017/746)")).sunset ==
  ⟨2030, 7, 1⟩
#guard permitted { dates := dehp.datesFor (some "medical devices (Regulations 2017/745 and 2017/746)"),
                   date := ⟨2026, 12, 10⟩ }
#guard !permitted { dates := dehp.general, date := ⟨2026, 12, 10⟩ }
-- UV-328: sunset 27 November 2023.
#guard permitted { dates := uv328.general, date := ⟨2023, 11, 26⟩ }
#guard !permitted { dates := uv328.general, date := ⟨2023, 11, 27⟩ }

/-! ## Restrictions -/

-- Entry 51: a PVC garden hose (other article) with 0,08 % DEHP and 0,03 % DBP: 0,11 %, restricted.
#guard entry51Restricted .otherArticle false ⟨2026, 12, 10⟩ { dehp := 800, dbp := 300 }
-- The same hose placed on the market on 1 June 2020: not yet (entry 51(3), (4)(d)).
#guard !entry51Restricted .otherArticle false ⟨2020, 6, 1⟩ { dehp := 800, dbp := 300 }
-- Medical device tubing (exempt, para. 4(g)).
#guard !entry51Restricted .otherArticle true ⟨2026, 12, 10⟩ { dehp := 300000 }
-- Entry 52: a teether with 0,15 % DINP: restricted; a non-mouthable toy: not.
#guard entry52Restricted (.toyOrChildcare true) { dinp := 1500 }
#guard !entry52Restricted (.toyOrChildcare false) { dinp := 1500 }

-- Entry 63: a bracelet with a clasp at 0,06 % lead: restricted.
#guard entry63Jewellery false ⟨2026, 1, 1⟩
  [{ massMg := 20000, leadPpm := 10 }, { massMg := 500, leadPpm := 600 }]
-- A small padlock: exempt under para. 8(e) (keys and locks).
#guard !entry63Mouthable true false ⟨2026, 1, 1⟩ [{ massMg := 5000, leadPpm := 2000 }]
-- A zipper pull with lead but release below 0,05 micrograms/cm2/h: not restricted.
#guard !entry63Mouthable false true ⟨2026, 1, 1⟩ [{ massMg := 5000, leadPpm := 2000 }]
-- Lead gunshot discharged near a marsh in 2024.
#guard entry63Gunshot false ⟨2024, 10, 1⟩ 950000 true

-- Entry 78: a loose glitter (on its own) in 2024: restricted.
#guard entry78Restricted ⟨2024, 1, 1⟩ { use := .general, onTheirOwn := true, ppm := 1000000 }
-- A shower gel (rinse-off) with 0,5 % microparticles as opacifier: from 17 October 2027.
#guard !entry78Restricted ⟨2026, 12, 10⟩ { use := .rinseOff, ppm := 5000 }
#guard entry78Restricted ⟨2027, 10, 17⟩ { use := .rinseOff, ppm := 5000 }
-- A scrub with microbeads: caught from 17 October 2023.
#guard entry78Restricted ⟨2024, 1, 1⟩ { use := .rinseOff, microbeads := true, ppm := 5000 }
-- Lipstick: 2035; artificial turf infill: 2031.
#guard !entry78Restricted ⟨2034, 1, 1⟩ { use := .lipNailMakeup, ppm := 20000 }
#guard entry78Restricted ⟨2031, 10, 17⟩ { use := .granularInfill, ppm := 1000000 }
-- Below 0,01 %: not restricted.
#guard !entry78Restricted ⟨2030, 1, 1⟩ { use := .detergentsWaxesPolishesAirCare, ppm := 99 }

-- Entry 82: an AFFF portable extinguisher (3 % fluorosurfactant foam) placed on the market in
-- November 2026: restricted; used in 2029: still allowed.
#guard entry82Restricted true .portableExtinguisher false ⟨2026, 11, 1⟩ 5000000
#guard !entry82Restricted false .portableExtinguisher false ⟨2029, 6, 1⟩ 5000000
-- Training with PFAS foam in May 2027: restricted.
#guard entry82Restricted false .trainingTesting false ⟨2027, 5, 1⟩ 5000000
-- An airport (civil aviation, "other") in 2031: restricted; a refinery (Seveso): until 2035.
#guard entry82Restricted false .other false ⟨2031, 1, 1⟩ 5000000
#guard !entry82Restricted false .longDerogation false ⟨2031, 1, 1⟩ 5000000
-- Fluorine-free foam from cleaned equipment with 20 mg/L residual PFAS: allowed.
#guard !entry82Restricted false .other true ⟨2031, 1, 1⟩ 20000
-- Labelling as of 23 October 2026.
#guard entry82LabellingApplies ⟨2026, 12, 10⟩ 5000000

end EuLaw.Chemicals.REACH.Tests
