import EuLawLean.Banking.Funding

/-!
# Bank resolution: tests

A stylised bank resolution inspired by Banco Popular Español (resolved by the SRB on
7 June 2017: declared failing or likely to fail for liquidity reasons, shares and Additional
Tier 1 instruments written down, Tier 2 instruments converted into new shares, which were sold to
Banco Santander for EUR 1 under the sale of business tool; no use of the Fund). The balance sheet
below is invented (round numbers, EUR million) and only loosely matches the real case.

Bank P, total liabilities including own funds (TLOF) EUR 150 000 million:

| Class | Amount |
|---|---|
| CET1 | 5 000 |
| AT1 | 1 300 |
| Tier 2 | 700 |
| senior non-preferred | 2 000 |
| senior unsecured (bonds 8 000, derivatives 12 000) | 20 000 |
| other deposits (large corporates) | 25 000 |
| preferred deposits (natural persons and SMEs above EUR 100 000) | 15 000 |
| covered deposits | 60 000 |
| secured liabilities (covered bonds, repos) | 21 000 |

8 % of TLOF is 12 000; 5 % is 7 500.
-/

namespace EuLaw.Banking.Tests

open EuLaw.Banking EuLaw.Banking.Resolution EuLaw.Banking.Funding

/-! ## The balance sheet -/

/-- Bank P, with given exclusion flags for the senior unsecured derivatives and the deposits. -/
def bankP (exclDerivatives exclDeposits : Bool) : BalanceSheet where
  liabilities :=
    [ { rank := .cet1, amount := 5000 }, { rank := .at1, amount := 1300 },
      { rank := .t2, amount := 700 }, { rank := .seniorNonPreferred, amount := 2000 },
      { rank := .seniorUnsecured, amount := 8000 },
      { rank := .seniorUnsecured, amount := 12000, excluded := exclDerivatives },
      { rank := .otherDeposits, amount := 25000, excluded := exclDeposits },
      { rank := .preferredDeposits, amount := 15000, excluded := exclDeposits },
      { rank := .coveredDeposits, amount := 60000 } ]
  secured := 21000

#guard (bankP false false).tlof = 150000

-- Levels under the current Art. 108 (other deposits pari passu with senior unsecured).
#guard levelAmounts .current (bankP false false).liabilities false =
  [5000, 1300, 700, 0, 2000, 45000, 15000, 60000]
-- Bail-inable amounts: covered deposits excluded (Art. 27(3)(a)).
#guard levelAmounts .current (bankP false false).liabilities true =
  [5000, 1300, 700, 0, 2000, 45000, 15000, 0]
-- Levels under Art. 108 as replaced by Directive 2026/806 (general depositor preference).
#guard levelAmounts .cmdi (bankP false false).liabilities false =
  [5000, 1300, 700, 0, 2000, 20000, 25000, 15000, 60000]

/-! ## Scenario A: Banco Popular-like sale of business, 7 June 2017 -/

/-- FOLTF for liquidity reasons (Art. 18(4)(c)). -/
def popularFoltf : FoltfFacts := { illiquid := true }

/-- The SRB found that resolution was in the public interest (critical functions, financial
    stability), and that no private solution (the sale process run by the bank) would prevent
    failure in time. -/
def popularPI : PublicInterestFacts :=
  { objectivesAtRisk := true, necessaryAndProportionate := true, insolvency := .worse }

#guard popularFoltf.foltf
#guard outcome popularFoltf false popularPI ⟨2017, 6, 7⟩ = .resolution
#guard validCombination [.saleOfBusiness, .bailIn]
-- A private buyer within reach would have meant no resolution.
#guard outcome popularFoltf true popularPI ⟨2017, 6, 7⟩ = .alternativeMeasure
-- Not FOLTF: no resolution.
#guard outcome {} false popularPI ⟨2017, 6, 7⟩ = .noResolution

/-- The loss to bring net assets to zero is 7 000: exactly the capital instruments. -/
def lossesA : List Nat := resolutionLosses .current (bankP false false) 7000

#guard lossesA = [5000, 1300, 700, 0, 0, 0, 0, 0]
-- Totals conserved; no senior creditor touched; 7 000 is below 8 % of TLOF, so the Fund could
-- not have been used; it was not needed.
#guard lossesA.sum = 7000
#guard (({ tlof := 150000, totalAssets := 150000, need := 7000, bailin := 7000 } : Case).fund
  .current) = 0
/-- Each row here represents a different holder; the identifier pairs its valuations. -/
private def ownersP := (bankP false false).liabilities.zipIdx.map fun (x, id) => (id, x)

-- NCWO against an estimated insolvency loss of 10 000 (value destruction in liquidation).
#guard insolvencyLosses .current (bankP false false) 10000 = [5000, 1300, 700, 0, 2000, 1000, 0, 0]
#guard ncwo (waterfallPositions .current ownersP 7000 10000)

-- Two equal-ranking claims of 100. In insolvency each loses 30. A valid exclusion
-- in resolution spares creditor 101 and places all 60 on creditor 102.
private def pairedClaims (excluded : Bool) : List (Nat × Liability) :=
  [(101, ⟨.seniorUnsecured, 100, excluded⟩), (102, ⟨.seniorUnsecured, 100, false⟩)]

#guard ncwo (waterfallPositions .current (pairedClaims false) 60 60)
#guard !ncwo (waterfallPositions .current (pairedClaims true) 60 60)
#guard ncwoCompensation (waterfallPositions .current (pairedClaims true) 60 60) =
  [(101, 0), (102, 30)]
-- A half-unit of additional loss also counts before any settlement rounding.
#guard compensationFor (waterfallPositions .current (pairedClaims true) 1 1) 102 = 1 / 2
-- Multiple matched positions of one claimant, from the independent valuation.
#guard ncwoCompensation [⟨101, 12, 4⟩, ⟨102, 3, 10⟩, ⟨101, 5, 6⟩] =
  [(101, 7), (102, 0)]
#guard ncwoCompensation ([] : List ValuedPosition) = []

/-! ## Scenario B: open-bank bail-in, NCWO breach -/

/-- Loss 9 000 plus recapitalisation 6 000 (Art. 27(13)). -/
def lossesB : List Nat := resolutionLosses .current (bankP false false) 15000

#guard lossesB = [5000, 1300, 700, 0, 2000, 6000, 0, 0]
#guard lossesB.sum = 15000
-- The waterfall order: the senior level bears losses, so every junior level is fully used.
#guard (List.range 5).all fun i =>
  lossesB.getD i 0 == (levelAmounts .current (bankP false false).liabilities true).getD i 0

/-- Insolvency counterfactual: a loss of 12 000, less than the 15 000 imposed in resolution
    (which includes recapitalisation). -/
def insB : List Nat := insolvencyLosses .current (bankP false false) 12000

#guard insB = [5000, 1300, 700, 0, 2000, 3000, 0, 0]
#guard !ncwo (waterfallPositions .current ownersP 15000 12000)
-- Separate payments to the holders at the affected rank add up to precisely 3 000.
#guard ((ncwoCompensation (waterfallPositions .current ownersP 15000 12000)).map Prod.snd).sum = 3000
-- Shared pro rata within the level (Art. 15(1)(f)): senior unsecured 20 000, other deposits
-- 25 000 out of 45 000; rounded down.
#guard proRata 3000 45000 20000 = 1333
#guard proRata 3000 45000 25000 = 1666
-- The same resolution under CMDI: large corporate deposits rank above senior unsecured debt and
-- bear nothing; senior unsecured bears the whole 6 000.
#guard resolutionLosses .cmdi (bankP false false) 15000 = [5000, 1300, 700, 0, 2000, 6000, 0, 0, 0]
#guard proRata 6000 45000 25000 = 3333  -- what large depositors would bear pro rata today

/-! ## Scenario C: exclusions, the Fund blocked by the 8 % rule -/

/-- Derivatives and all deposits excluded (Art. 27(5)(a) to (c)): bail-in capacity is the own
    funds, the senior non-preferred and the senior bonds. Need 15 000. -/
def lossesC : List Nat := resolutionLosses .current (bankP true true) 15000

#guard lossesC = [5000, 1300, 700, 0, 2000, 6000, 0, 0]
#guard lossesC.sum = 15000

/-- Need 25 000: capacity 17 000 (11.3 % of TLOF), so the Fund may cover up to 5 %. -/
def caseD : Case where
  tlof := 150000
  totalAssets := 150000
  need := 25000
  unreallocatedLoss := 8000
  bailin := bailinTotal .current (bankP true true) 25000

#guard caseD.bailin = 17000
#guard caseD.threshold .current
#guard caseD.fund .current = 7500           -- capped at 5 % of TLOF
#guard caseD.residual .current = 500        -- left for Art. 27(9) alternative financing
#guard caseD.bailin + caseD.dgs .current + caseD.fund .current + caseD.residual .current = 25000

/-- Without the senior bonds (also excluded) the bail-in is 9 000 (6 %): no Fund at all. -/
def bankPNoBonds : BalanceSheet :=
  { bankP true true with
    liabilities := (bankP true true).liabilities.map fun x =>
      if x.rank == .seniorUnsecured then { x with excluded := true } else x }

def caseC : Case where
  tlof := 150000
  totalAssets := 150000
  need := 15000
  bailin := bailinTotal .current bankPNoBonds 15000

#guard caseC.bailin = 9000
#guard !caseC.threshold .current
#guard caseC.fund .current = 0
#guard caseC.residual .current = 6000
-- Bank P is above EUR 80 billion: no DGS bridge even under CMDI.
#guard caseC.dgs .cmdi = 0

/-! ## Scenario E: a mid-size bank under CMDI, the DGS bridge -/

/-- Bank M: TLOF and total assets EUR 50 000 million; sale of business with market exit; senior
    unsecured and all non-covered deposits transferred and excluded from bail-in. -/
def bankM : BalanceSheet where
  liabilities :=
    [ { rank := .cet1, amount := 2000 }, { rank := .at1, amount := 500 },
      { rank := .t2, amount := 500 },
      { rank := .seniorUnsecured, amount := 2000, excluded := true },
      { rank := .otherDeposits, amount := 10000, excluded := true },
      { rank := .preferredDeposits, amount := 8000, excluded := true },
      { rank := .coveredDeposits, amount := 25000 } ]
  secured := 2000

#guard bankM.tlof = 50000

def caseE : Case where
  tlof := 50000
  totalAssets := 50000
  need := 5000
  bailin := bailinTotal .cmdi bankM 5000
  transferWithExclusion := true
  dgsConditions := true
  dgsCap := 20000
  unreallocatedLoss := 2000
  netLossToCover := some 1000  -- the DGS covers the other 1 000 under CMDI

#guard caseE.bailin = 3000                   -- 6 % of TLOF
#guard caseE.gap8 = 1000
#guard caseE.dgsSizeCap = 1250               -- 2.5 % of TLOF (assets EUR 30 to 80 billion)
-- After 11 May 2028: the DGS fills the gap to 8 %, then the Fund covers the rest.
#guard regimeAt ⟨2028, 6, 1⟩ = .cmdi
#guard caseE.dgs .cmdi = 1000
#guard caseE.threshold .cmdi
#guard caseE.fund .cmdi = 1000
#guard caseE.residual .cmdi = 0
-- On 10 December 2026: the DGS does not count, the Fund is blocked.
#guard regimeAt ⟨2026, 12, 10⟩ = .current
#guard caseE.fund .current = 0
#guard caseE.residual .current = 2000
-- If Art. 79(4)(b) to (e) are not met, no bridge.
#guard ({ caseE with dgsConditions := false }).fund .cmdi = 0

-- Eight per cent is a prerequisite. With no exclusion, fully passed-on losses, or
-- no eligible purpose outstanding, the Fund provides no contribution under Art. 27(6).
private def thresholdOnly : Case :=
  { tlof := 1000, totalAssets := 1000, need := 120, bailin := 80 }

#guard thresholdOnly.threshold .current && thresholdOnly.fund .current == 0
#guard ({ thresholdOnly with fundRecapitalisation := 40 }).fund .current == 0
#guard ({ thresholdOnly with unreallocatedLoss := 12 }).fund .current == 12
#guard ({ thresholdOnly with unreallocatedLoss := 12, netLossToCover := some 0 }).fund .current == 0
#guard ({ thresholdOnly with unreallocatedLoss := 12, fundRecapitalisation := 8 }).fund .current == 20
#guard ({ thresholdOnly with
  unreallocatedLoss := 12
  netLossToCover := some 0
  fundRecapitalisation := 8 } : Case).fund .current == 8
#guard ({ thresholdOnly with unreallocatedLoss := 120, need := 200 }).fund .current == 50
#guard ({ thresholdOnly with unreallocatedLoss := 120, bailin := 79 }).fund .current == 0

/-! ## Conditions: public interest before and after CMDI -/

/-- A tie: insolvency would meet the objectives at risk to the same extent as resolution. -/
def tie : PublicInterestFacts :=
  { objectivesAtRisk := true, necessaryAndProportionate := true, insolvency := .same }

#guard !tie.currentTest
#guard tie.cmdiTest
#guard outcome popularFoltf false tie ⟨2026, 12, 10⟩ = .windingUp
#guard outcome popularFoltf false tie ⟨2028, 5, 11⟩ = .resolution
-- No objective at risk: no public interest after CMDI.
#guard !({ tie with objectivesAtRisk := false } : PublicInterestFacts).cmdiTest
-- Precautionary recapitalisation alone is not FOLTF (Art. 18(4)(d)(iii)).
#guard !({ epfsRequired := true, epfsPrecautionary := true } : FoltfFacts).foltf
#guard ({ epfsRequired := true } : FoltfFacts).foltf
#guard !validCombination [.assetSeparation]
#guard !validCombination []
#guard validCombination [.assetSeparation, .bridgeInstitution]

/-! ## Dates -/

#guard !srmrCmdiApplies ⟨2028, 5, 10⟩
#guard srmrCmdiApplies ⟨2028, 5, 11⟩
#guard !brrdCmdiApplies ⟨2028, 5, 11⟩       -- national law from 12 May 2028
#guard brrdCmdiApplies ⟨2028, 5, 12⟩
#guard cmdiPublication.addDays 20 = ⟨2026, 5, 10⟩

/-! ## MREL -/

/-- A mid-size resolution entity: TREA 60 000, TEM 150 000, P2R 2 %, CBR 3.5 % of which CCyB
    0.5 %. -/
def mrelP : MrelInputs := { trea := 60000, tem := 150000, p2r := 200, cbr := 350, ccyb := 50 }

-- 2 x (8 % + 2 %) + 3 % = 23 % of TREA; 6 % of TEM.
#guard mrelP.requirement .current = (2300, 600)
#guard mrelP.complies .current 13800        -- 23 % of 60 000 = 13 800 > 6 % of 150 000 = 9 000
#guard !mrelP.complies .current 13799
-- Top-tier floor (Art. 12d(4)) does not bind here.
#guard ({ mrelP with topTier := true }).requirement .current = (2300, 600)
-- G-SII with low Pillar 2: TLAC floors 18 % and 6.75 % bind.
#guard ({ trea := 100000, tem := 300000, p2r := 0, cbr := 0, ccyb := 0, gsii := true } :
  MrelInputs).requirement .current = (1800, 675)
/-- A transfer-strategy bank: only half of its balance sheet is to be recapitalised after the
    sale of business (recapitalisation amount calibrated on 50 %). -/
def mrelM : MrelInputs :=
  { trea := 20000, tem := 50000, p2r := 200, cbr := 0, ccyb := 0, transferStrategy := true,
    postResolutionShare := 50 }

-- Calibrated: 10 % + 5 % = 15 % of TREA, 3 % + 1.5 % = 4.5 % of TEM.
#guard mrelM.requirement .current = (1500, 450)
-- Art. 12d(5a) (CMDI): floors of 16 % and 4.75 % bind.
#guard mrelM.requirement .cmdi = (1600, 475)

-- The standard confidence charge of 3 % applies to the post-resolution TREA of
-- 95 000, giving 2 850 in addition to loss absorption of 8 000 and capital of 7 600.
private def reducedTrea : MrelInputs :=
  { trea := 100000, tem := 160000, p2r := 0, cbr := 300, ccyb := 0, postResolutionShare := 95 }

#guard reducedTrea.requirement .current == (1845, 585)
#guard reducedTrea.complies .current 18450 && !reducedTrea.complies .current 18449
#guard ({ reducedTrea with marketConfidenceBp := some 0 }).requirement .current == (1560, 585)
-- 3.01 % on post-resolution TREA makes the exact rate 1845.95 bp. The displayed
-- whole-bp quotation stays 1845; funding of 18 459.50 is required.
private def fractionalCharge := { reducedTrea with marketConfidenceBp := some 301 }
#guard fractionalCharge.requirement .current == (1845, 585)
#guard !fractionalCharge.complies .current 18459 && fractionalCharge.complies .current 18460

/-! ## Single Resolution Fund -/

-- Illustrative: covered deposits of 8 000 000 give a target of 80 000 (EUR million).
#guard srfTarget 8000000 = 80000
#guard srfTargetReached 80000 8000000
#guard !srfTargetReached 79999 8000000
#guard annualCap 80000 = 10000
#guard expostCap .cmdi 0 80000 = 30000
#guard expostCap .current 0 80000 = 0

end EuLaw.Banking.Tests
