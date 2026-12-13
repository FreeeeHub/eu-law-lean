import EuLawLean.Climate.Cap
import EuLawLean.Climate.Compliance
import EuLawLean.Climate.FreeAllocation
import EuLawLean.Climate.MSR
import EuLawLean.Climate.ETS2
import EuLawLean.Climate.CBAM

/-!
# EU ETS and CBAM: tests with stylised installations, shipping companies and importers

The installations, ships, importers, TNAC values and price indices below are stylised (not real
operators or published data), except the cap figures, which reproduce Commission Decisions
2023/1575 and 2026/1862. CBAM benchmarks are illustrative, not the values of Reg 2025/2620.

Note: 30 September 2028 (deadline for 2027 emissions) is a Saturday. Art. 12(3) fixes a calendar
date, not a period, so Regulation 1182/71 Art. 3(4) is not applied here (assumption).
-/

namespace EuLaw.Climate.Tests

open EuLaw.Time EuLaw.Climate

/-! ## Cap (Art. 9) -/

#guard Cap.capOf 2024 == 1386051745
#guard Cap.capOf 2025 == 1298127514
#guard Cap.capOf 2026 == 1185420090
#guard Cap.capOf 2027 == 1097495859
#guard Cap.capOf 2028 == 1007526879
#guard Cap.capOf 2030 == 827588919
#guard Cap.capOf 2039 == 17868099
#guard Cap.capOf 2040 == 0
-- An offshore increase of 3 million in 2027 raises every later cap by 3 million until it runs out.
#guard Cap.capAfter 3000000 3 == 1100495859

/-! ## A steel plant (Arts. 12 and 16) -/

/-- 2027: 1 000 000 t verified, of which 50 000 t captured and stored under Directive 2009/31. -/
def steelPlant : Compliance.Report := { verified := 1000000, stored := 50000 }

#guard steelPlant.obligation == 950000
#guard Compliance.surrenderDeadline 2027 == ⟨2028, 9, 30⟩
#guard Compliance.surrenderDeadline 2022 == ⟨2023, 4, 30⟩
#guard Date.weekday ⟨2028, 9, 30⟩ == .saturday
#guard Compliance.inTime 2027 ⟨2028, 9, 30⟩
#guard !Compliance.inTime 2027 ⟨2028, 10, 1⟩
-- 900 000 surrendered in time: 50 000 t short, EUR 100 each before indexation.
#guard Compliance.penalty (Compliance.penaltyRate 1 1) 950000 900000 == 500000000
-- With an illustrative index ratio of 1.25: EUR 125 per tonne, EUR 6.25 million.
#guard Compliance.penaltyRate 125 100 == 12500
#guard Compliance.penalty (Compliance.penaltyRate 125 100) 950000 900000 == 625000000
-- The 50 000 t are added to the 2028 surrender.
#guard Compliance.nextYearObligation 980000 (Compliance.shortfall 950000 900000) == 1030000
#guard Compliance.publishName 950000 900000
-- Billerud Karlsborg: 2 million allowances on the account but none surrendered in time.
#guard Compliance.penalty 10000 950000 0 == 9500000000
-- Nordzucker: surrendered the verified figure; a later finding does not trigger Art. 16(3).
#guard Compliance.penalty 10000 950000 950000 == 0

/-! ## A shipping company (Arts. 3ga, 3gb, 12(3-b), 12(3-e)) -/

/-- A container ship: 10 000 t intra-EU, 20 000 t to and from third countries, 2 000 t at berth. -/
def shipA : Compliance.Ship := { intraEU := 10000, extraEU := 20000, atBerth := 2000 }
/-- An ice-class IA tanker: 8 000 t on voyages to a third country. -/
def shipB : Compliance.Ship := { extraEU := 8000, iceClass := true }
/-- A ferry between the Azores and mainland Portugal: 5 000 t. -/
def shipC : Compliance.Ship := { outermost := 5000 }

def fleet : List Compliance.Ship := [shipA, shipB, shipC]

#guard Compliance.shippingObligation fleet 2023 == 0
-- 2024: 40 % of (22 000 + 0.95 x 4 000): 8 800 + 1 520.
#guard Compliance.shippingObligation fleet 2024 == 10320
#guard Compliance.shippingObligation fleet 2025 == 18060
#guard Compliance.shippingObligation fleet 2026 == 25800
#guard Compliance.shippingObligation fleet 2030 == 25800
-- 2031: the ice-class and outermost-region derogations have ended.
#guard Compliance.shippingObligation fleet 2031 == 31000

-- Art. 12(3-b). Domestic outermost voyages and related port activities are exempt;
-- unrelated in-port emissions (10 t) still receive the applicable phase-in and ice factors.
private def outermostCall : Compliance.Ship :=
  {outermost := 100, atBerth := 30, outermostRelatedInPort := 20}
#guard Compliance.shippingObligation [outermostCall] 2024 == 4
#guard Compliance.shippingObligation [outermostCall] 2025 == 7
#guard Compliance.shippingObligation [outermostCall] 2030 == 10
#guard Compliance.shippingObligation [outermostCall] 2031 == 130
#guard ({outermostCall with iceClass := true}).scaled 2026 == 9500000
-- An over-attribution of port activities must never offset ordinary voyage emissions.
#guard Compliance.shippingObligation
  [{outermostCall with intraEU := 11, extraEU := 8, outermostRelatedInPort := 300}] 2026 == 15

/-! ## Free allocation (Art. 10a) -/

-- A cement plant with a preliminary allocation of 500 000 for clinker (a CBAM good).
#guard FreeAllocation.allocation 500000 2026 true {} == 487500
#guard FreeAllocation.allocation 500000 2026 false {} == 500000
#guard FreeAllocation.withheld 500000 2026 {} == 12500
#guard FreeAllocation.allocation 500000 2030 true {} == 257500
#guard FreeAllocation.allocation 500000 2033 true {} == 70000
#guard FreeAllocation.allocation 500000 2034 true {} == 0
-- Art. 16(9) of Delegated Regulation 2019/331. Test either side of the midpoint
-- and document the tie convention. Check the effect on withheld allowances too.
#guard FreeAllocation.nearestAllowance 12_499 == 12
#guard FreeAllocation.nearestAllowance 12_500 == 13
#guard FreeAllocation.nearestAllowance 12_501 == 13
#guard FreeAllocation.allocation 100_001 2026 true {} == 97_501
#guard FreeAllocation.withheld 100_001 2026 {} == 2_500
#guard FreeAllocation.allocation 100_001 2026 false {} == 100_001
#guard FreeAllocation.allocation 100_021 2026 true {} == 97_520
#guard FreeAllocation.allocation 100_020 2026 true {} == 97_520
-- Arts. 16(4a), (6), (8) and 22a. Round 97,506.825 to 97,507 before the
-- reduction. Rounding the combined 78,005.46 just once would give 78,005.
#guard FreeAllocation.afterCBAM 100_007 2026 true == 97_507
#guard FreeAllocation.allocation 100_007 2026 true { auditNotImplemented := true } == 78_006
#guard FreeAllocation.allocation 100_007 2026 true
  { auditNotImplemented := true, climatePlanMissing := true } == 78_006
#guard FreeAllocation.allocation 100_001 2034 true {} == 0
-- Energy audit recommendations not implemented: 80 % of the reduced amount.
#guard FreeAllocation.allocation 500000 2026 true { auditNotImplemented := true } == 390000
-- Both conditions: still 80 %, not 60 %.
def bothConditions : FreeAllocation.Conditionality :=
  { auditNotImplemented := true, climatePlanMissing := true }
#guard FreeAllocation.allocation 500000 2026 true bothConditions == 390000
#guard FreeAllocation.maxFreeAllocation 2026 == some 432346850

/-! ## Market Stability Reserve -/

#guard MSR.intake 1147000000 2026 == 275280000
#guard MSR.intake 1000000000 2026 == 167000000
#guard MSR.intake 800000000 2026 == 0
#guard MSR.intake 1147000000 2031 == 137640000
#guard MSR.release 350000000 500000000 false == 100000000
#guard MSR.release 350000000 40000000 false == 40000000
#guard MSR.release 600000000 500000000 true == 75000000
#guard MSR.validHoldings 1200000000 == 400000000
#guard MSR.ets2Intake 500000000 == 100000000
#guard MSR.ets2Release 235000000 1000000000 == 50000000
#guard MSR.ets2Release 200000000 1000000000 == 100000000
#guard MSR.ets2Release 300000000 1000000000 == 0
#guard MSR.ets2FirstIntakeYear false == 2028

/-! ## ETS2 -/

-- Art. 30k(2)(a),(b): the 2028 reference volume is distributed in 2027 and 2028
-- under Art. 8(5) of Delegated Regulation 2023/2830. The Commission's published first
-- common-platform auction is scheduled for 18 January 2027.
#guard ETS2.firstAuctionYear == 2027
#guard ETS2.firstAuctionReferenceYear == 2028
#guard ETS2.firstCapYear == 2028
#guard !ETS2.inInitialAuctionWindow ⟨2026, 12, 31⟩
#guard ETS2.inInitialAuctionWindow ⟨2027, 1, 1⟩
#guard ETS2.inInitialAuctionWindow ⟨2027, 1, 18⟩
#guard ETS2.inInitialAuctionWindow ⟨2028, 12, 31⟩
#guard !ETS2.inInitialAuctionWindow ⟨2029, 1, 1⟩
#guard ETS2.surrenderDeadline 2028 == some ⟨2029, 5, 31⟩
#guard ETS2.surrenderDeadline 2027 == none
#guard ETS2.cap 1000000000 2028 == 838600000
-- 2028: four months above 1.5 times the reference triggers 50 million.
#guard ETS2.priceRelease { year := 2028, monthsAbove1_5x := 4 } == 50000000
-- 2030: the same signal is not enough (the multiple is 2 again).
#guard ETS2.priceRelease { year := 2030, monthsAbove1_5x := 4 } == 0
-- 2029: above EUR 45 for two months: 20 + 20 million.
#guard ETS2.priceRelease { year := 2029, monthsAbove45 := 2 } == 40000000
#guard ETS2.priceRelease { year := 2029, monthsAbove45 := 2, monthsSinceRelease := some 5 } == 0
#guard ETS2.priceRelease { year := 2029, monthsAbove3x := 4, monthsAbove2x := 4 } == 150000000
#guard ETS2.threshold45 120 100 == 5400

/-! ## CBAM importers -/

/-- Steel with 2 t CO2e per tonne and an illustrative benchmark of 1.37 t per tonne. -/
def steel (kg year : Nat) (paid : Nat := 0) : CBAM.Line :=
  { sector := .ironSteel, massKg := kg, embeddedKg := 2 * kg, benchmark := 1370,
    productionYear := year, carbonPaid := paid }

-- Reference price EUR 80 per certificate.
-- 40 t of steel: exempt.
#guard CBAM.certificates [steel 40000 2026] 8000 == 0
-- Exactly 50 t: still exempt ("does not cumulatively exceed").
#guard CBAM.certificates [steel 50000 2026] 8000 == 0
-- 50.001 t: all 100 t of embedded emissions count; adjustment 66.788 t; 33 certificates.
#guard CBAM.certificates [steel 50001 2026] 8000 == 33
-- 60 t: 120 t embedded, adjustment 80.145 t at 97.5 %: 39 certificates.
#guard CBAM.certificates [steel 60000 2026] 8000 == 39
-- EUR 1 200 carbon price paid abroad: 15 t fewer.
#guard CBAM.certificates [steel 60000 2026 120000] 8000 == 24
-- Steel produced in 2034: no adjustment.
#guard CBAM.certificates [steel 60000 2034] 8000 == 120
-- Hydrogen is never exempt: 1 t of hydrogen with 10 t CO2e next to 40 t of exempt steel.
def hydrogen : CBAM.Line :=
  { sector := .hydrogen, massKg := 1000, embeddedKg := 10000, productionYear := 2026 }
#guard CBAM.certificates [steel 40000 2026, hydrogen] 8000 == 10
-- A carbon price above the remaining obligation: the obligation is zero, never negative.
#guard CBAM.certificates [steel 60000 2026 10000000] 8000 == 0
#guard CBAM.deadline 2026 == some ⟨2027, 9, 30⟩
#guard CBAM.deadline 2025 == none
-- Quarterly holding: 39.855 t net in the year so far: 20 certificates.
#guard CBAM.quarterlyHolding 120000 80145 == 20
-- Penalty: 10 certificates short at EUR 100: EUR 1 000; a non-declarant EUR 3 000 to 5 000.
#guard CBAM.declarantPenalty 10000 10 0 == 100000
#guard CBAM.nonDeclarantRange 10000 10 == (300000, 500000)
#guard CBAM.reducedFloor 10000 10 54000 == 100000
#guard CBAM.reducedFloor 10000 10 56000 == 300000

end EuLaw.Climate.Tests
