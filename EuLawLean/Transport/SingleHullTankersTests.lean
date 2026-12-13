import EuLawLean.Transport.SingleHullTankers

/-!
# Regulation (EU) No 530/2012: concrete cases

Tankers are realistic illustrations (sizes, ages and cargoes typical of the trade); the
names are invented. Densities in tenths of kg/m3, viscosities in tenths of mm2/s.
-/

namespace EuLaw.Transport.SingleHullTankersTests

open EuLaw.Time
open EuLaw.Transport.SingleHullTankers

/-! ## Art. 3(12): heavy grade oil -/

/-- Heavy fuel oil, 991 kg/m3. -/
def hfo : Oil := { kind := .other, densityDeci := 9910, viscosityDeci := 3800 }

/-- A light North Sea crude, 835 kg/m3. -/
def lightCrude : Oil := { kind := .crude, densityDeci := 8350, viscosityDeci := 60 }

/-- A heavy crude, 925 kg/m3. -/
def heavyCrude : Oil := { kind := .crude, densityDeci := 9250, viscosityDeci := 3000 }

/-- Gasoil, 850 kg/m3, 3 mm2/s. -/
def gasoil : Oil := { kind := .other, densityDeci := 8500, viscosityDeci := 30 }

/-- A light but viscous blended fuel, 895 kg/m3, 190 mm2/s. -/
def viscousFuel : Oil := { kind := .other, densityDeci := 8950, viscosityDeci := 1900 }

/-- Bitumen. -/
def bitumen : Oil := { kind := .bitumenOrTar, densityDeci := 10200, viscosityDeci := 0 }

-- Art. 3(12)(b): heavy fuel oil is heavy grade; gasoil is not.
#guard hfo.heavyGrade
#guard !gasoil.heavyGrade
-- Art. 3(12)(a): a heavy crude is heavy grade, a light crude is not.
#guard heavyCrude.heavyGrade
#guard !lightCrude.heavyGrade
-- Art. 3(12)(b): viscosity alone suffices for oils other than crude.
#guard viscousFuel.heavyGrade
-- Art. 3(12)(c): bitumen always.
#guard bitumen.heavyGrade

/-! ## Art. 3(4) to (6): categories -/

/-- A single-hull Aframax of 1976, 81 589 tonnes, carrying fuel oil, flag of a third State. -/
def oldAframax : Tanker :=
  { deadweight := 81589, delivery := ⟨1976, 2, 1⟩, cargo := .persistent,
    ship := { flag := .thirdState } }

/-- A 1992 product tanker of 45 000 tonnes, MARPOL standard with SBT/PL and double sides only. -/
def productTanker : Tanker :=
  { deadweight := 45000, delivery := ⟨1992, 3, 15⟩, cargo := .otherOil, listedRegs := true,
    sbtPL := true, partialProtection := true }

/-- A 1988 coastal tanker of 25 000 tonnes carrying products. -/
def coastal : Tanker :=
  { deadweight := 25000, delivery := ⟨1988, 9, 1⟩, cargo := .otherOil, partialProtection := true }

/-- A modern double-hull VLCC of 2018. -/
def vlcc : Tanker :=
  { deadweight := 300000, delivery := ⟨2018, 6, 30⟩, doubleHullDesign := true }

/-- A single-hull bunker barge of 3 000 tonnes from 1985, Member State flag. -/
def bunkerBarge : Tanker := { deadweight := 3000, delivery := ⟨1985, 4, 10⟩ }

/-- A small harbour tanker of 500 tonnes. -/
def harbourTanker : Tanker := { deadweight := 500, delivery := ⟨1980, 1, 1⟩ }

#guard oldAframax.category == some .cat1
#guard productTanker.category == some .cat2
-- Art. 3(6): 25 000 tonnes carrying other oil is below 30 000 tonnes, so Category 3.
#guard coastal.category == some .cat3
-- The same size carrying fuel oil is at or above 20 000 tonnes: Category 1.
#guard ({ coastal with cargo := .persistent } : Tanker).category == some .cat1
#guard bunkerBarge.category == none

/-! ## Art. 3(7), (8): hulls -/

#guard vlcc.isDoubleHull && !vlcc.isSingleHull
#guard !oldAframax.isDoubleHull && oldAframax.isSingleHull
-- Art. 3(8)(b): a 3 000 tonne tanker with double bottom and wings is double-hull.
#guard ({ bunkerBarge with smallDoubleHull := true } : Tanker).isDoubleHull

/-! ## Art. 2: scope -/

-- Art. 2(1): the 3 000 tonne barge is outside the general scope but within Art. 4(3).
#guard !inScope bunkerBarge .enterPort generalThreshold
#guard inScope bunkerBarge .enterPort heavyOilThreshold
#guard !inScope harbourTanker .enterPort heavyOilThreshold
-- Art. 2(1)(a): a third-country flag does not bring the tanker into scope through the flag.
#guard !inScope oldAframax .flyFlag generalThreshold
#guard inScope oldAframax .enterPort generalThreshold

/-- A naval fleet tanker. -/
def fleetTanker : Tanker :=
  { oldAframax with ship := { kind := .navalAuxiliary } }

-- Art. 2(2): naval auxiliaries are excluded.
#guard !inScope fleetTanker .enterPort generalThreshold

/-! ## Arts. 4, 5 and 8: an old single-hull tanker with fuel oil in 2026 -/

/-- Entering a Member State port on 10 March 2026 loaded with heavy fuel oil. -/
def entry2026 : Situation := { activity := .enterPort, date := ⟨2026, 3, 10⟩, cargo := some hfo }

#guard breaches oldAframax entry2026 == [.art4_1, .art4_3, .art5]
#guard !allowed oldAframax entry2026
-- Art. 5: with the CAS, the Art. 5 breach disappears but Art. 4 still bars entry.
#guard breaches { oldAframax with casCompliant := true } entry2026 == [.art4_1, .art4_3]
-- Art. 2(2): the naval auxiliary is not caught.
#guard allowed fleetTanker entry2026

/-- Art. 8(a): the same tanker in difficulty, admitted to a place of refuge. -/
def refuge : Situation := { entry2026 with art8 := some ⟨.placeOfRefuge, true⟩ }

#guard allowed oldAframax refuge
-- Art. 8(b): a loaded tanker is not let in to go to repair.
#guard !allowed oldAframax { entry2026 with art8 := some ⟨.toRepair, true⟩ }
-- Art. 8(b): the unloaded tanker going to repair is.
#guard allowed oldAframax { entry2026 with cargo := none, art8 := some ⟨.toRepair, true⟩ }
-- Art. 8: without exceptional circumstances, no derogation.
#guard !allowed oldAframax { entry2026 with art8 := some ⟨.placeOfRefuge, false⟩ }

-- Arts. 4 and 5: the double-hull VLCC with heavy crude enters freely.
#guard allowed vlcc { entry2026 with cargo := some heavyCrude }

/-! ## Art. 4(2) and Art. 7: the transitional regime -/

/-- The product tanker under a Member State flag in June 2014. -/
def flag2014 : Situation := { activity := .flyFlag, date := ⟨2014, 6, 1⟩ }

-- Art. 4(2): deadline is the 2015 anniversary (15 March 2015), before the 25th (15 March 2017).
#guard productTanker.art4_2Deadline == ⟨2015, 3, 15⟩
#guard art4_2Active productTanker flag2014
#guard !art4_1Breach productTanker flag2014
#guard art4_1Breach productTanker { flag2014 with date := ⟨2015, 3, 16⟩ }
-- Art. 4(2): for a 1988 tanker the 25th anniversary (1 September 2013) comes first.
#guard coastal.art4_2Deadline == ⟨2013, 9, 1⟩
#guard art4_1Breach coastal flag2014
-- Art. 7: after the 2015 anniversary, no continued operation under Regulation 20.5.
#guard art7Breach productTanker { flag2014 with date := ⟨2015, 4, 1⟩, reg20_5 := true }
#guard !art7Breach productTanker { flag2014 with reg20_5 := true }
-- Assumption 3: a delivery on 29 February 1992 has its 2015 anniversary on 28 February.
#guard anniversaryIn ⟨1992, 2, 29⟩ 2015 == ⟨2015, 2, 28⟩

/-! ## Art. 4(3) and (4): small tankers with heavy grade oil -/

/-- The bunker barge leaving port with heavy fuel oil in 2026. -/
def bargeLeaves : Situation := { activity := .leavePort, date := ⟨2026, 5, 4⟩, cargo := some hfo }

#guard breaches bunkerBarge bargeLeaves == [.art4_3]
#guard allowed bunkerBarge { bargeLeaves with cargo := some gasoil }
-- Art. 4(4): exempted if operated only in ports and inland, certified, and exemption granted.
#guard allowed (exemptInland bunkerBarge) bargeLeaves
#guard !allowed { bunkerBarge with portsAndInlandOnly := true, inlandCertified := true } bargeLeaves

/-! ## Art. 5: age -/

/-- A 2005 single-hull tanker meeting only Regulation 20.1.3 (Assumption 2). -/
def reg20Tanker : Tanker :=
  { deadweight := 40000, delivery := ⟨2005, 5, 10⟩, reg20_1_3 := true }

-- Art. 5: on the 15th anniversary it is not yet above 15 years; the day after it is.
#guard !reg20Tanker.above15 ⟨2020, 5, 10⟩
#guard reg20Tanker.above15 ⟨2020, 5, 11⟩
#guard breaches reg20Tanker { activity := .anchor, date := ⟨2026, 1, 5⟩ } == [.art5]
#guard allowed { reg20Tanker with casCompliant := true } { activity := .anchor, date := ⟨2026, 1, 5⟩ }

/-! ## Art. 9: IMO notifications -/

#guard mustNotifyFlagDecision oldAframax .withdraws
#guard mustNotifyFlagDecision productTanker .allows
#guard !mustNotifyFlagDecision coastal .suspends

/-! ## Arts. 10, 11 and 13: dates and delegated acts -/

#guard inForce == ⟨2012, 7, 20⟩
#guard delegationPeriodEnd 1 == ⟨2022, 7, 20⟩
#guard reportDeadline 2 == ⟨2026, 10, 20⟩
#guard oppositionDeadline 2 == ⟨2027, 4, 20⟩
-- Art. 11(3): revocation published 14 March 2025 takes effect on 15 March 2025.
#guard revocationEffective ⟨2025, 3, 14⟩ none == ⟨2025, 3, 15⟩
#guard revocationEffective ⟨2025, 3, 14⟩ (some ⟨2025, 6, 1⟩) == ⟨2025, 6, 1⟩
-- Art. 11(5): notified 10 January 2025, the two months end 10 March, extended 10 May.
#guard objectionEnd ⟨2025, 1, 10⟩ false == ⟨2025, 3, 10⟩
#guard objectionEnd ⟨2025, 1, 10⟩ true == ⟨2025, 5, 10⟩
#guard delegatedActMayEnterIntoForce ⟨2025, 1, 10⟩ ⟨2025, 3, 11⟩ false false false
#guard !delegatedActMayEnterIntoForce ⟨2025, 1, 10⟩ ⟨2025, 3, 1⟩ false false false
#guard delegatedActMayEnterIntoForce ⟨2025, 1, 10⟩ ⟨2025, 2, 1⟩ false false true
-- Art. 10(1): renumbering that does not broaden the scope may be aligned.
#guard alignmentAllowed true false
#guard !alignmentAllowed true true

-- Art. 1.
#guard purposeConcerns true .heavyGradeOilBan && !purposeConcerns false .acceleratedPhasingIn

end EuLaw.Transport.SingleHullTankersTests
