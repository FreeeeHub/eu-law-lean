import EuLawLean.Transport.RoRoStability

/-!
# Directive 2003/25/EC: concrete cases

Routes, ships and dates are realistic illustrations; residual freeboards, wave heights, persons
certified, model test results and attained indices are invented figures. Lengths in mm, indices
in millionths, angles in tenths of a degree.
-/

namespace EuLaw.Transport.RoRoStabilityTests

open EuLaw.Time
open EuLaw.Transport.RoRoStability

/-! ## Arts. 2 and 3: definitions and scope -/

/-- Art. 2(j): Rostock, Germany. -/
def rostock : Port := ⟨"DE", true⟩
/-- Art. 2(j): Trelleborg, Sweden. -/
def trelleborg : Port := ⟨"SE", true⟩
/-- Art. 2(j): Piraeus, Greece. -/
def piraeus : Port := ⟨"GR", true⟩
/-- Art. 2(j): Heraklion, Greece. -/
def heraklion : Port := ⟨"GR", true⟩
/-- Art. 2(j): Dover, United Kingdom (third country). -/
def dover : Port := ⟨"GB", false⟩
/-- Art. 2(j): Calais, France. -/
def calais : Port := ⟨"FR", true⟩
/-- Art. 2(f): a timetabled service between the same ports. -/
def timetabled : ServiceFacts := ⟨true, true, false⟩
/-- Art. 2(f): a one-off charter, not a regular service. -/
def charter : ServiceFacts := ⟨false, false, false⟩

-- Art. 2(a): 13 passengers and a car deck make a ro-ro passenger ship; 12 do not.
#guard isRoRoPassengerShip 13 true
#guard !isRoRoPassengerShip 12 true
#guard !isRoRoPassengerShip 900 false
-- Art. 2(d): crew and an infant are not passengers.
#guard passengersOf ⟨60, 1, 400⟩ == 400
-- Art. 2(b)(ii): 50 tonnes of a 20 000 tonne hull is a similar stage; 40 tonnes of 3 000 is too.
#guard similarStageReached true 50000 20000000
#guard similarStageReached true 40000 3000000
#guard !similarStageReached true 20000 3000000
-- Art. 2(b), (c): keel laid on 4 December 2024 is existing; on 5 December 2024 new.
#guard !isNewByKeel ⟨2024, 12, 4⟩
#guard isNewByKeel ⟨2024, 12, 5⟩
-- Art. 2(j): Rostock to Trelleborg and Dover to Calais are international; Piraeus to Heraklion
-- is not.
#guard internationalVoyage rostock trelleborg
#guard internationalVoyage dover calais
#guard !internationalVoyage piraeus heraklion

/-- Art. 3(1): a timetabled Baltic ferry for 1 200 passengers. -/
def rostockTrelleborg : ScopeFacts := ⟨1200, true, timetabled, rostock, trelleborg⟩
/-- Art. 3(1): a domestic Greek ferry. -/
def piraeusHeraklion : ScopeFacts := ⟨2000, true, timetabled, piraeus, heraklion⟩
/-- Art. 3(1): a one-off charter on the same route. -/
def charterCruise : ScopeFacts := ⟨1200, true, charter, rostock, trelleborg⟩

-- Art. 3(1): a timetabled Rostock-Trelleborg ferry is in scope; a domestic Greek ferry and a
-- one-off charter are not.
#guard inScope rostockTrelleborg
#guard !inScope piraeusHeraklion
#guard !inScope charterCruise
-- Art. 3(2): a ship under a third-country flag may engage only if it complies fully.
#guard !thirdCountryShipMayEngage false
#guard thirdCountryShipMayEngage true
-- Art. 3(3): a landlocked Member State with no in-scope ships may derogate, but may not flag
-- such ships before transposition.
#guard mayDerogate false false
#guard !mayDerogate true false
#guard !mayAllowFlag true false

/-! ## Arts. 4 and 5: wave heights -/

-- Art. 4: an Hs exceeded 8 % of the year qualifies; 12 % does not.
#guard isDesignHs 800
#guard !isDesignHs 1200
-- Art. 5(2): a route through areas of 1,8 m, 2,6 m and 2,2 m takes 2,6 m.
#guard routeHs [1800, 2600, 2200] == 2600

/-! ## Art. 6: which requirements apply -/

/-- Art. 6(1): a new ship certified for 2 400 persons. -/
def newLarge : RoRoShip := ⟨⟨2025, 3, 10⟩, 2400, ⟨2027, 6, 1⟩, false⟩
/-- Art. 6(2): a new ship certified for exactly 1 350 persons. -/
def newSmall : RoRoShip := ⟨⟨2025, 3, 10⟩, 1350, ⟨2027, 6, 1⟩, false⟩
/-- Art. 6(6): a 1998 ship in Union service since 1999. -/
def oldEngaged : RoRoShip := ⟨⟨1998, 5, 1⟩, 1800, ⟨1999, 4, 1⟩, true⟩
/-- Art. 6(4): an existing ship for 1 500 persons first brought into Union service in 2025. -/
def secondHandLarge : RoRoShip := ⟨⟨2010, 1, 15⟩, 1500, ⟨2025, 4, 1⟩, false⟩
/-- Art. 6(5): an existing ship for 900 persons first brought into Union service in 2025. -/
def secondHandSmall : RoRoShip := ⟨⟨2010, 1, 15⟩, 900, ⟨2025, 4, 1⟩, false⟩
/-- Art. 6, Assumption 3: an existing, already certified ship first in Union regular service
    in 2025. -/
def returning : RoRoShip := ⟨⟨2010, 1, 15⟩, 900, ⟨2025, 4, 1⟩, true⟩
/-- Art. 6(6), Assumption 3: first engaged on 5 December 2024 itself. -/
def engagedOnCutoff : RoRoShip := ⟨⟨2010, 1, 15⟩, 900, ⟨2024, 12, 5⟩, false⟩

-- Art. 6(1): a new ship for 2 400 persons, SOLAS 2020 only.
#guard options newLarge == some [.solas2020PartB]
#guard !complies newLarge .sectionA
-- Art. 6(2): a new ship for exactly 1 350 persons chooses section A or B.
#guard options newSmall == some [.sectionA, .sectionB]
#guard mustNotifyChoice newSmall && !mustNotifyChoice newLarge
-- Art. 6(6): a 1998 ship in service since 1999 keeps the old Annex I.
#guard options oldEngaged == some [.annexIPre2023]
-- Art. 6(4): a second-hand ship for 1 500 persons brought in in 2025.
#guard options secondHandLarge == some [.solas2020PartB, .sectionAPlusSolas2009PartB]
-- Art. 6(5): the same at 900 persons.
#guard options secondHandSmall == some [.sectionA, .sectionB]
-- Assumption 3: an already certified existing ship introduced after the cut-off is uncovered.
#guard options returning == none
-- Assumption 3: a ship first engaged on 5 December 2024 itself was engaged "by" that day.
#guard options engagedOnCutoff == some [.annexIPre2023]

-- Art. 6(2): certificate on Monday 15 September 2025; two months end on Saturday
-- 15 November 2025, so the notification is due on Monday 17 November 2025.
#guard choiceNotificationDue [] ⟨2025, 9, 15⟩ == ⟨2025, 11, 17⟩
#guard choiceNotificationDue [] ⟨2025, 3, 14⟩ == ⟨2025, 5, 14⟩
-- Annex III: section A notifications have parts I and III, section B parts I and II.
#guard notificationParts .sectionA == [.general, .sectionA]
#guard notificationParts .sectionB == [.general, .probabilistic]
-- Art. 6(3): the Annex II guidelines go with section A, not with section B.
#guard guidelinesApply .sectionA true && !guidelinesApply .sectionB true

/-! ## Annex I, section A: water on deck -/

-- Point 1.1: fr 0,2 m gives 0,5 m; fr 1,15 m gives 0,25 m; fr 2,1 m gives none.
#guard water11 200 == 500 * denom
#guard water11 1150 == 250 * denom
#guard water11 2100 == 0
-- Point 1.1: fr 1,0 m gives 0,5 × 1,0 / 1,7 m, about 0,294 m: exactly 500 000 / 1 700 mm.
#guard water11 1000 == 500000 * 2500
#guard water11 1000 / denom == 294
-- Point 1.3: fr 1,15 m in an area of Hs 2,75 m: half of 0,25 m.
#guard water13 1150 2750 == 125 * denom
#guard water13 1150 1500 == 0
#guard water13 1150 4200 == water11 1150

/-- Annex I, section A, point 1.3: a restricted area of Hs 2,75 m, all conditions met. -/
def balticCase : WaterOnDeckCase := ⟨1150, true, 2750, true, true, true⟩
/-- Annex I, section A, point 1.1: no restricted area. -/
def openSeaCase : WaterOnDeckCase := ⟨1150, false, 2750, true, true, true⟩
/-- Annex I, section A, point 1.3.5: the area is not entered on the certificate. -/
def notEnteredCase : WaterOnDeckCase := ⟨1150, true, 2750, true, true, false⟩

-- Point 1.3: the reduction applies in a restricted area with points 1.3.4 and 1.3.5 met.
#guard balticCase.water == 125 * denom
#guard openSeaCase.water == 250 * denom
-- Point 1.3.5: not entered on the certificate, no reduction.
#guard notEnteredCase.water == 250 * denom

-- Point 2.3: with 0,25 m of water, 8 hw is 2,0 m, so the 2,2 m minimum governs.
#guard bulkheadHighEnough 2200 (250 * denom) none false
#guard !bulkheadHighEnough 2100 (250 * denom) none false
-- Point 2.3: with 0,5 m of water the bulkhead is 4 m.
#guard bulkheadHighEnough 4000 (500 * denom) none false
#guard !bulkheadHighEnough 3900 (500 * denom) none false
-- Point 2.3: a lowered hanging deck at 2,6 m lifts the minimum.
#guard !bulkheadHighEnough 2400 (250 * denom) (some 2600) false
-- Point 2.4: model tests may justify a lower barrier.
#guard bulkheadHighEnough 1800 (250 * denom) none true

/-- Annex I, section A, point 2.5: 13 m² of ports for a 40 m compartment. -/
def goodPorts : FreeingPorts := ⟨130000, 40000, 1100, 550, 15, true⟩
/-- Annex I, section A, point 2.5.1: 11 m² of ports for a 40 m compartment. -/
def smallPorts : FreeingPorts := ⟨110000, 40000, 1100, 550, 15, true⟩
/-- Annex I, section A, point 2.5.3: lower edge 3 cm above the deck. -/
def highPorts : FreeingPorts := ⟨130000, 40000, 1100, 550, 30, true⟩

-- Point 2.5.1: a 40 m compartment needs 12 m² of ports on each side.
#guard goodPorts.exempt
#guard !smallPorts.exempt
-- Point 2.5.3: a lower edge 3 cm above the deck is too high.
#guard !highPorts.exempt
#guard compartmentWater openSeaCase (some goodPorts) == 0
#guard compartmentWater openSeaCase (some smallPorts) == 250 * denom

/-! ## Annex I, section A, point 1.4 and Appendix: model tests -/

/-- Appendix, point 3: a 4,5 m model of a 180 m ship, damage 15 m from midship. -/
def setup : ModelSetup := ⟨180000, 4500, 3, 15000, false, 10, 2500⟩
/-- Appendix, point 3.1.2: damage 30 m from midship, no extra test. -/
def farDamage : ModelSetup := ⟨180000, 4500, 3, 30000, false, 10, 2500⟩
/-- Appendix, point 3.1.2: damage 30 m from midship, extra test done. -/
def farDamageTested : ModelSetup := ⟨180000, 4500, 3, 30000, true, 10, 2500⟩
/-- Appendix, point 3.2.1: a 4,0 m model of the same ship. -/
def smallModel : ModelSetup := ⟨180000, 4000, 3, 30000, false, 10, 2500⟩
/-- Appendix, point 5: a surviving run. -/
def goodRun : Run := ⟨35, true, 180, 60, 0⟩
/-- Appendix, point 5: a run with a roll of 32°. -/
def rollRun : Run := ⟨35, true, 320, 60, 0⟩
/-- Appendix, point 5: a run with a steady heel of 22° for 200 s. -/
def heelRun : Run := ⟨35, true, 150, 220, 200⟩

-- Appendix, point 3.2.1: a 180 m ship needs a 4,5 m model (scale 1:40); 4,0 m is too small.
#guard setup.ok
#guard !smallModel.ok
-- Appendix, point 3.1.2: damage 30 m from midship is beyond 10 % of 180 m: extra test needed.
#guard !farDamage.ok && farDamageTested.ok
-- Appendix, point 5: roll of 32° or a 22° heel for 200 s is a capsize.
#guard !goodRun.capsized && rollRun.capsized && heelRun.capsized
-- Appendix, point 4.3: ten good runs pass; nine do not; one capsize fails.
#guard modelTestPassed setup (List.replicate 10 goodRun)
#guard !modelTestPassed setup (List.replicate 9 goodRun)
#guard !modelTestPassed setup (rollRun :: List.replicate 9 goodRun)
-- Appendix, point 4.1: an area of Hs 4,6 m is tested at 4 m.
#guard modelTestHs 4600 == 4000 && modelTestHs 2900 == 2900

/-! ## Annex I, section B: required subdivision index -/

-- Below 1 000 persons: R = 0,000088 N + 0,7488.
#guard rLinear 500 == 792800
#guard rLinear 999 == 836712
-- From 1 000 to 1 350: ln(1 089,048) ≈ 6,993059 gives R ≈ 0,837043.
#guard requiredIndex 1000 6993059 == some 837043
-- ln(1 439,048) ≈ 7,271737 gives R ≈ 0,847327 at 1 350 persons.
#guard requiredIndex 1350 7271737 == some 847327
#guard requiredIndex 1351 7272000 == none
-- The attained index must reach R.
#guard meetsSectionB 800 0 840000
#guard !meetsSectionB 800 0 810000

/-! ## Art. 8: certificates -/

/-- Art. 8(1): a section A certificate for Hs 2,5 m. -/
def certA : Certificate := ⟨.sectionA, some 2500⟩
/-- Art. 8(1): a section B certificate. -/
def certB : Certificate := ⟨.sectionB, none⟩
/-- Art. 8(1): a section A certificate without the Hs. -/
def certANoHs : Certificate := ⟨.sectionA, none⟩

-- Art. 8(1): a section A certificate for Hs 2,5 m covers areas up to 2,5 m.
#guard certA.validIn 2000 && certA.validIn 2500 && !certA.validIn 3000
#guard !certA.validOnRoute [1800, 2600]
#guard certA.validOnRoute [1800, 2400]
-- Art. 8(1): a section B certificate carries no Hs limit.
#guard certB.validIn 4500 && certB.wellFormed
#guard !certANoHs.wellFormed
-- Art. 8(2), (3): certificates of other Member States and third countries are accepted.
#guard portStateAccepts .thirdCountry true

/-! ## Art. 9: short operations -/

-- Art. 9(1): additional ship from 1 June 2026, notified 1 May 2026 in time, 2 May too late.
#guard noticeInTime .additional ⟨2026, 5, 1⟩ ⟨2026, 6, 1⟩
#guard !noticeInTime .additional ⟨2026, 5, 2⟩ ⟨2026, 6, 1⟩
-- Art. 9(3): a five-month summer service from 1 June 2026, notice by 1 March 2026.
#guard noticeInTime (.seasonal 5) ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩
#guard !noticeInTime (.seasonal 5) ⟨2026, 3, 15⟩ ⟨2026, 6, 1⟩
-- Art. 9(3): a seven-month service is not seasonal.
#guard !noticeInTime (.seasonal 7) ⟨2025, 11, 1⟩ ⟨2026, 6, 1⟩
-- Art. 9(2): a rapid replacement is governed by Directive 2017/2110.
#guard noticeInTime .replacement ⟨2026, 5, 31⟩ ⟨2026, 6, 1⟩
-- Art. 9(4): summer Hs 1,8 m instead of 2,6 m for a section A ship, if agreed.
#guard effectiveHs .sectionA 2600 1800 true true == 1800
#guard effectiveHs .sectionA 2600 1800 true false == 2600
#guard effectiveHs .sectionB 2600 1800 true true == 2600
-- Art. 9(5): a certificate is needed.
#guard !shortOperationLawful true none

/-! ## Arts. 10a to 14: dates -/

#guard delegationFirstEnd == ⟨2024, 7, 26⟩
#guard objectionEnd ⟨2025, 1, 10⟩ false == ⟨2025, 3, 10⟩
#guard objectionEnd ⟨2025, 1, 10⟩ true == ⟨2025, 5, 10⟩
#guard transposedInTime ⟨2004, 11, 16⟩ && !transposedInTime ⟨2004, 11, 17⟩
#guard inForce == ⟨2003, 5, 17⟩
#guard amend2023InForce == ⟨2023, 6, 4⟩
#guard evaluationBy == ⟨2033, 6, 5⟩
#guard (Penalties.adequate ⟨true, true, false⟩) == false

-- Art. 5(2): Piraeus to Ancona needs the agreement of Greece and Italy.
#guard !({ endA := "GR", endB := "IT", endAMemberState := true, endBMemberState := true, agreedByBothEnds := false } : SeaAreaAgreement).valid true
-- Dover to Calais after 2020 with no agreement possible: France may set the values.
#guard ({ endA := "FR", endB := "UK", endAMemberState := true, endBMemberState := false, agreedByBothEnds := false } : SeaAreaAgreement).valid false
-- Art. 5(3): an update without reasons breaches the duty.
#guard !({ notifiedToCommission := true, reasonsGiven := false } : ListUpdate).compliant
-- Art. 10: Annex amendments for IMO developments.
#guard delegatedAmendmentAllowed true .internationalDevelopments

end EuLaw.Transport.RoRoStabilityTests
