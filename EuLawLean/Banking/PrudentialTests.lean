import EuLawLean.Banking.Buffers

/-!
# Prudential requirements and buffers: tests with a stylised bank

Bank S is an invented mid-size O-SII using internal models (EUR million):

| Item | Amount |
|---|---|
| U-TREA (internal models) | 100 000 |
| S-TREA (standardised) | 150 000 |
| CET1 / AT1 / Tier 2 | 13 000 / 1 500 / 2 000 |
| Pillar 2 requirement | 2 % |
| total exposure measure | 400 000 |

Buffers: capital conservation 2.5 %, O-SII 1.5 %, systemic risk 0.5 %, countercyclical from
four jurisdictions (home 0.75 %, another Member State 1 %, a third country 3 % not recognised,
a jurisdiction at 0 %), weights 40/20/20/20: institution-specific rate 1 %. CBR 5.5 %.

Bank I is an invented heavy internal-model user (U-TREA 60 000, S-TREA 120 000) used for the
Art. 465(2) cap. Bank G is an invented G-SII (sub-category 2, 1.5 %) for the leverage ratio
buffer. The rates are illustrative and are not the rates in force in any Member State.
-/

namespace EuLaw.Banking.PrudentialTests

open EuLaw.Time EuLaw.Banking.Prudential EuLaw.Banking.Buffers

/-! ## Dates -/

#guard !frtbApplies ⟨2026, 12, 10⟩
#guard frtbApplies ⟨2027, 1, 1⟩
#guard frtbAdjustmentApplies ⟨2029, 12, 31⟩
#guard !frtbAdjustmentApplies ⟨2030, 1, 1⟩

/-! ## Output floor phase-in -/

#guard [2024, 2025, 2026, 2027, 2028, 2029, 2030, 2031].map floorFactor =
  [0, 5000, 5500, 6000, 6500, 7000, 7250, 7250]

/-- Bank S's risk exposure. -/
def riskS : RiskExposure := { unfloored := 100000, standardised := 150000 }

-- The floor does not bind until 2028 (x · S-TREA = 75 000, 82 500, 90 000, 97 500), binds in
-- 2029 (105 000) and fully in 2030 (108 750).
#guard [2025, 2026, 2027, 2028, 2029, 2030].map riskS.trea =
  [100000, 100000, 100000, 100000, 105000, 108750]
#guard !riskS.floorBinds 2028 && riskS.floorBinds 2029

/-- Bank I: heavy internal-model user electing the 125 % cap. -/
def riskI : RiskExposure := { unfloored := 60000, standardised := 120000, capElected := true }

-- 2029: 70 % of 120 000 = 84 000, capped at 125 % of 60 000 = 75 000.
#guard riskI.trea 2029 = 75000
#guard ({ riskI with capElected := false } : RiskExposure).trea 2029 = 84000
-- 2030: the cap falls away: 72.5 % of 120 000 = 87 000 (a jump of 12 000).
#guard riskI.trea 2030 = 87000
-- With the cap, TREA in 2029 is below 70 % of S-TREA: the floor is not fully met during the
-- transition (counterexample to `trea_ge_floor` without its hypothesis).
#guard decide (10000 * riskI.trea 2029 < floorFactor 2029 * riskI.standardised)

/-! ## Own funds requirements, Art. 92(1) -/

/-- Bank S's capital. -/
def capS : Capital := { cet1 := 13000, at1 := 1500, t2 := 2000 }

#guard capS.meetsPillar1 100000
#guard capS.meetsPillar1 108750
-- CET1-only bank: 8 % is the binding ratio.
#guard ({ cet1 := 8000 } : Capital).meetsPillar1 100000
#guard !({ cet1 := 7999 } : Capital).meetsPillar1 100000
-- Leverage ratio: Tier 1 14 500 against 3 % of 400 000 = 12 000.
#guard capS.meetsLeverage 400000
#guard !capS.meetsLeverage 500000

/-! ## Countercyclical buffer, Art. 140 -/

/-- Bank S's relevant credit exposures by jurisdiction. -/
def ccybS (recognised : Bool) : List CcybExposure :=
  [ { rate := 75, weight := 4000, domestic := true },
    { rate := 100, weight := 2000 },
    { rate := 300, weight := 2000, recognised },
    { rate := 0, weight := 2000 } ]

-- 0.4 × 0.75 + 0.2 × 1 + 0.2 × 2.5 (not recognised) + 0 = 1 %.
#guard ccybRate (ccybS false) = 100
-- Recognised: 0.2 × 3 = 0.6 instead of 0.5, so 1.1 %.
#guard ccybRate (ccybS true) = 110
#guard ccybStep 75 && !ccybStep 80
#guard ccybRateLawful 250 false && !ccybRateLawful 300 false && ccybRateLawful 300 true

/-! ## Combined buffer requirement and procedures -/

/-- Bank S's buffers. -/
def buffersS : BufferRates := { ccyb := ccybRate (ccybS false), systemic := { osii := 150, syrb := 50 } }

#guard buffersS.cbr = 550
-- A G-SII in sub-category 2 also identified as O-SII at 1 %: only the higher (1.5 %) counts.
#guard ({ gsii := some .b2, osii := 100, syrb := 100 } : Systemic).rate = 250
#guard osiiProcedure 300 = .notification && osiiProcedure 350 = .authorisation
#guard syrbProcedure 300 = .notification
#guard syrbProcedure 400 = .opinions
#guard syrbProcedure 600 = .authorisation
#guard syrbProcedure 600 (increase := false) = .notification
#guard cumulativeNeedsAuthorisation { osii := 300, syrb := 250 }
#guard !cumulativeNeedsAuthorisation { osii := 300, syrb := 200 }

/-! ## Stacking and MDA, Arts. 128, 141 and 141a -/

/-- Bank S in 2026 with a given CET1. -/
def bankS (cet1 : Nat) (trea : Nat := 100000) : Bank :=
  { capital := { capS with cet1 }, trea, p2r := 200, buffers := buffersS }

-- CET1 for Pillar 1 and P2R: 4.5 % + 56.25 % × 2 % = 5.625 % = 5 625; Tier 1 shortfall
-- 7 500 - 1 500 = 6 000; total shortfall 10 000 - 3 500 = 6 500: CET1 used 6 500 (it fills
-- the AT1 shortfall of 375 and the Tier 2 shortfall of 500).
#guard (bankS 13000).cet1Req = 5625
#guard (bankS 13000).cet1Used = 6500
#guard (bankS 13000).cbrAmount = 5500
#guard (bankS 13000).cbrMet
#guard (bankS 13000).headroom = 1000
#guard (bankS 13000).mdaFactor = 100
-- After losses: excess 3 500 is in the third quartile of 5 500 (2 750 to 4 125): factor 0.4.
#guard (bankS 10000).level = 2 && (bankS 10000).mdaFactor = 40
#guard (bankS 10000).mda 800 = 320
-- Excess 1 500: second quartile (1 375 to 2 750): factor 0.2.
#guard (bankS 8000).mdaFactor = 20
-- Excess 1 000: first quartile: no distributions.
#guard (bankS 7500).mdaFactor = 0 && (bankS 7500).mda 800 = 0
-- Boundary: excess exactly 1 375 (a quarter of the CBR) is in the second quartile.
#guard (bankS 7875).mdaFactor = 20
#guard (bankS 7874).mdaFactor = 0
-- Stacking: CET1 of 7 000 exceeds the CBR amount of 5 500, but the CBR is not met, since
-- 6 500 of it is used for Pillar 1 and P2R.
#guard decide ((bankS 7000).cbrAmount ≤ 7000) && !(bankS 7000).cbrMet
-- More AT1 frees CET1 for the buffers.
#guard ({ bankS 11500 with capital := { cet1 := 11500, at1 := 1875, t2 := 2500 } } : Bank).cbrMet
#guard !(bankS 11500).cbrMet
-- 2030: the output floor raises TREA to 108 750; the same capital (13 000) no longer meets the
-- CBR (7 375 used + 5 982 CBR = 13 357), and the bank falls into the fourth quartile: 0.6.
#guard (bankS 13000 (riskS.trea 2030)).cet1Used = 7375
#guard (bankS 13000 (riskS.trea 2030)).cbrAmount = 5982
#guard !(bankS 13000 (riskS.trea 2030)).cbrMet
#guard (bankS 13000 (riskS.trea 2030)).mdaFactor = 60
-- A CCyB increase to 1.5 % (CBR 6 %): with an excess of 2 800, the bank moves from the third
-- quartile of 5 500 (from 2 750) to the second quartile of 6 000 (below 3 000): 0.4 to 0.2.
#guard (bankS 9300).mdaFactor = 40
#guard ({ bankS 9300 with buffers := { buffersS with ccyb := 150 } } : Bank).mdaFactor = 20

/-! ## Leverage ratio buffer and L-MDA (Bank G, G-SII sub-category 2) -/

/-- Bank G's leverage: TEM 400 000, G-SII rate 1.5 %, so a leverage ratio buffer of 0.75 %. -/
def levG : Leverage := { tem := 400000, gsiiRate := GsiiBucket.b2.rate }

#guard levG.requirement = 12000 && levG.buffer = 3000
#guard levG.bufferMet 15000 && !levG.bufferMet 14999
-- Tier 1 14 500: excess 2 500 in the fourth quartile of 3 000: L-MDA factor 0.6.
#guard leverageLevel levG 14500 = 3
#guard leverageLevel levG 12700 = 0
#guard leverageLevel levG 15000 = 4
-- Both buffers fail: the stricter applies.
#guard combinedLevel (bankS 10000) { levG with tem := 300000 } = 2
#guard combinedLevel (bankS 13000) { levG with tem := 470000 } = 0

/-! ## Large exposures, Arts. 392 and 395 (Tier 1 14 500: 25 % = 3 625, 15 % = 2 175) -/

#guard ({ toOthers := 3625 } : Exposure).withinLimit 14500
#guard !({ toOthers := 3626 } : Exposure).withinLimit 14500
#guard ({ toOthers := 1450 } : Exposure).isLarge 14500
#guard !({ toOthers := 1449 } : Exposure).isLarge 14500
#guard !({ toInstitutions := 2200, gsiiToGsii := true } : Exposure).withinLimit 14500
#guard ({ toInstitutions := 2175, gsiiToGsii := true } : Exposure).withinLimit 14500
-- Art. 392 and Art. 394(1)(b),(d): EUR 120 million before mitigation (after adjustments
-- and provisions), EUR 80 million after the recognised protection. On Tier 1 of 1 billion,
-- the corporate exposure is reportably large and still complies with the 25 % limit.
def mitigatedCorporate : Exposure := { toOthers := 80, beforeMitigation := some 120 }
#guard mitigatedCorporate.isLarge 1000 && mitigatedCorporate.withinLimit 1000
#guard ({ mitigatedCorporate with beforeMitigation := some 100 }).isLarge 1000
#guard !({ mitigatedCorporate with beforeMitigation := some 99 }).isLarge 1000

-- Art. 395(1): for Tier 1 of 400, an institutional limit above 100 requires an actual
-- reasonable limit determined by the bank. Its absence cannot establish compliance.
def interbank : Exposure := { toInstitutions := 150, ownLimit := some 150 }
#guard interbank.withinLimit 400
#guard !({ interbank with toInstitutions := 151 }).withinLimit 400
#guard !({ interbank with toInstitutions := 145, ownLimit := none }).withinLimit 400
#guard !({ interbank with toInstitutions := 130, ownLimit := some 120 }).withinLimit 400
#guard ({ interbank with toInstitutions := 120, ownLimit := some 120 }).withinLimit 400
-- Even a small net exposure cannot validate a purported bank-set limit above 100 % of Tier 1.
#guard !({ interbank with toInstitutions := 95, ownLimit := some 401 }).withinLimit 400

-- The supervisor lowers the absolute threshold to 125. Its equality boundary passes,
-- one million more fails. At or below the ordinary 25 % level the ordinary limit prevails.
#guard ({ interbank with toInstitutions := 125, authorityLimit := some 125 }).withinLimit 400
#guard !({ interbank with toInstitutions := 126, authorityLimit := some 125 }).withinLimit 400
#guard ({ toInstitutions := 100, authorityLimit := some 90 } : Exposure).withinLimit 400
#guard !({ toInstitutions := 101, authorityLimit := some 90 } : Exposure).withinLimit 400
#guard ({ toInstitutions := 100, authorityLimit := some 100 } : Exposure).withinLimit 400
#guard ({ toInstitutions := 150 } : Exposure).withinLimit 600

-- The sum of exposures to the non-institution members of the group has its own 25 % cap.
#guard !({ toOthers := 150 } : Exposure).withinLimit 400
#guard ({ interbank with toInstitutions := 50, toOthers := 100 }).withinLimit 400
#guard !({ interbank with toInstitutions := 49, toOthers := 101 }).withinLimit 400
-- A group may include a bank with zero remaining net exposure. The bank's EUR 50 million
-- policy ceiling then controls, even though the entire residual exposure is corporate.
#guard !({ institutionWithZeroNetExposure := true, toOthers := 80, ownLimit := some 50 }
  : Exposure).withinLimit 400
#guard ({ toOthers := 80 } : Exposure).withinLimit 400

-- A small bank with Tier 1 of 100 may set its own limit at 100, never above it.
#guard !({ toInstitutions := 120, ownLimit := some 100 } : Exposure).withinLimit 100
#guard ({ toInstitutions := 100, ownLimit := some 100 } : Exposure).withinLimit 100

/-! ## LCR and NSFR -/

/-- Liquid assets 10 000 Level 1, 5 000 Level 2A, 3 000 Level 2B; outflows 20 000; inflows
    18 000 (capped at 15 000). -/
def liqS : Liquidity :=
  { level1 := 10000, level2A := 5000, level2B := 3000, outflows := 20000, inflows := 18000 }

-- Level 2A counts fully (5 000 ≤ 2/3 × 10 000); Level 2B is cut to 1 666.67 by the 40 % cap:
-- buffer 16 666.67 = 5/3 of Level 1. Net outflows 20 000 - 15 000 = 5 000.
#guard liqS.bufferScaled = 3060 * 10000 + 3060 * 5000 + 5100000
#guard liqS.netOutflows4 = 4 * 5000
#guard liqS.compliant
-- Without inflows, net outflows 20 000 exceed the buffer.
#guard !({ liqS with inflows := 0 } : Liquidity).compliant
-- Level 2B only up to 15 %: 10 000 Level 1 and 5 000 Level 2B give 1 764.7 of Level 2B.
#guard ({ level1 := 10000, level2B := 5000, outflows := 0 } : Liquidity).l2b = 5400000
-- Covered bonds above 70 % of the buffer are cut (70/30 of other Level 1).
#guard ({ level1 := 3000, level1CB := 9000, outflows := 0 } : Liquidity).cb = 7140 * 3000
#guard nsfrCompliant 100 100 && !nsfrCompliant 99 100

end EuLaw.Banking.PrudentialTests
