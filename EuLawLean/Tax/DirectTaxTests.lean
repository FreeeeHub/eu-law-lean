import EuLawLean.Tax.DirectTax

/-!
# Parent-Subsidiary, Interest and Royalties and Merger Directives: worked examples

1. A Luxembourg parent holding 12 % of a German subsidiary since 1 March 2025 receives a dividend
   on 30 June 2026 (holding period still running, Denkavit), then sells on 1 September 2026.
2. Hybrid loan and flat-rate costs (Art. 4(1)(a), 4(3) PSD); credit method (Art. 4(1)(b)).
3. A Danish-case style conduit (C-116/16, C-115/16).
4. Interest between sister companies under a common 30 % / 26 % parent, with an excess over the
   arm's length amount (Art. 3(b)(iii), Art. 4(2) IRD); refund time limit (Art. 1(16)).
5. A cross-border merger with a local PE, an asset leaving the State, and cash to shareholders.
-/

namespace EuLaw.Tax.DirectTax.Tests

open EuLaw.Time
open EuLaw.Tax.DirectTax
open EuLaw.Tax.VAT (MemberState)

def luxParent : Entity := ⟨.LU, true, true, true⟩
def deSub : Entity := ⟨.DE, true, true, true⟩

/-! ## Holding periods -/

def h12 : Holding := { held := 12, total := 100, start := ⟨2025, 3, 1⟩ }

example : h12.atLeast PSD.threshold = true := by decide
example : ({ h12 with held := 9 }).atLeast PSD.threshold = false := by decide
/-- Exactly 10 % qualifies. -/
example : ({ h12 with held := 10 }).atLeast PSD.threshold = true := by decide
/-- A usufruct of 50 % is not a holding in the capital (C-48/07). -/
example : ({ h12 with held := 50, legalOwnership := false }).atLeast 10 = false := by decide

/-- Two years from 1 March 2025: met from 1 March 2027. -/
example : h12.periodState 2 ⟨2027, 2, 28⟩ = .running := by decide
example : h12.periodState 2 ⟨2027, 3, 1⟩ = .completed := by decide
/-- A holding acquired on 29 February 2024: two years end on 28 February 2026. -/
example : ({ h12 with start := ⟨2024, 2, 29⟩ }).periodState 2 ⟨2026, 2, 28⟩ = .completed := by
  decide
example : ({ h12 with start := ⟨2024, 2, 29⟩ }).periodState 2 ⟨2026, 2, 27⟩ = .running := by
  decide

/-! ## Example 1: dividend during the holding period -/

def opts2y : PSD.Options := { twoYearHolding := true }

def div1 : PSD.Distribution :=
  { parent := luxParent, sub := deSub, holding := h12, date := ⟨2026, 6, 30⟩,
    amount := 1000000 }

example : div1.parentStatus = true := by decide
/-- Denkavit: the holding period is still running, so the benefits apply. -/
example : div1.benefits opts2y = true := by decide
example : PSD.withholdingTax opts2y div1 263 = 0 := by decide

/-- Sold on 1 September 2026, before the two years: the option may now be applied and the
    domestic withholding tax (26.375 %, rounded to 263 per mille) recovered. -/
def div1sold : PSD.Distribution :=
  { div1 with holding := { h12 with disposal := some ⟨2026, 9, 1⟩ }, date := ⟨2026, 12, 10⟩ }

example : div1sold.benefits opts2y = false := by decide
example : PSD.withholdingTax opts2y div1sold 263 = 263000 := by decide
/-- Without the Art. 3(2)(b) option the sale is irrelevant. -/
example : div1sold.benefits {} = true := by decide

/-- A purely domestic distribution is outside the Directive. -/
example : ({ div1 with parent := { luxParent with state := .DE } }).parentStatus = false := by
  decide
/-- Art. 3(1)(a)(ii): domestic subsidiary held by a PE in another Member State. -/
example : ({ div1 with parent := { luxParent with state := .DE }, viaPE := some .LU }).parentStatus
    = true := by decide

/-- Historic thresholds: 25 % in 2004, 20 % in 2006, 15 % in 2008, 10 % since 2009. -/
example : [PSD.thresholdOn ⟨2004, 6, 1⟩, PSD.thresholdOn ⟨2006, 6, 1⟩,
    PSD.thresholdOn ⟨2008, 6, 1⟩, PSD.thresholdOn ⟨2009, 1, 1⟩] = [25, 20, 15, 10] := by decide

/-! ## Example 2: relief methods -/

/-- Hybrid instrument: 400 000 of the 1 000 000 deducted by the subsidiary; flat-rate costs 5 %
    of the exempt 600 000 (30 000); base 430 000, tax at 25 % 107 500. -/
def hybrid : PSD.Distribution := { div1 with deductibleBySub := 400000 }
def optsExempt5 : PSD.Options := { flatRateCostsPct := 5 }

example : PSD.exemptionBase optsExempt5 hybrid = 430000 := by decide
example : PSD.parentTax optsExempt5 hybrid 250 = 107500 := by decide
/-- A flat rate above 5 % is unlawful and capped at 5 % here. -/
example : PSD.flatRateLawful { flatRateCostsPct := 7 } = false := by decide
example : PSD.exemptionBase { flatRateCostsPct := 7 } div1 = 50000 := by decide

/-- Credit method: underlying tax 150 000 against 250 000 due; 400 000 is capped (no refund). -/
example : PSD.parentTax { creditMethod := true } { div1 with underlyingTax := 150000 } 250
    = 100000 := by decide
example : PSD.parentTax { creditMethod := true } { div1 with underlyingTax := 400000 } 250
    = 0 := by decide
/-- Liquidation distributions are outside Art. 4(1). -/
example : PSD.parentTax {} { div1 with subsidiaryLiquidated := true } 250 = 250000 := by decide

/-! ## Example 3: conduit (Danish cases) -/

/-- A Cypriot company held by a fund outside the Union, interposed for the tax advantage, with no
    activity: abusive, so withholding tax applies despite the 100 % holding. -/
def conduit : Arrangement := ⟨true, true, false, true⟩

example : conduit.abusive = true := by decide
example : PSD.withholdingTax {} { div1 with arrangement := conduit } 150 = 150000 := by decide
/-- Same control from outside the Union, real headquarters function: not abusive (Eqiom). -/
example : ({ conduit with validCommercialReasons := true }).abusive = false := by decide

/-! ## Example 4: interest between sister companies -/

def nlLender : IRD.Recipient := { entity := ⟨.NL, true, true, true⟩ }
def frBorrower : Entity := ⟨.FR, true, true, true⟩
def none0 : Holding := { held := 0, total := 100, start := ⟨2020, 1, 1⟩ }

def loanInterest : IRD.Payment :=
  { kind := .interest, payer := frBorrower, recipient := nlLender,
    payerInRecipient := none0, recipientInPayer := none0,
    common := some ({ none0 with held := 30 }, { none0 with held := 26 }),
    qualifyingHolding := { none0 with held := 26 }, date := ⟨2026, 11, 30⟩,
    amount := 1000000, armsLength := 800000 }

example : loanInterest.qualifies {} = true := by decide
/-- Only the arm's length 800 000 is exempt; 200 000 taxed at 25 % gives 50 000. -/
example : IRD.exemptAmount {} loanInterest = 800000 := by decide
example : IRD.sourceTax {} loanInterest 250 = 50000 := by decide
/-- A 24 % common holding does not associate the companies. -/
example : ({ loanInterest with common := some ({ none0 with held := 30 }, { none0 with held := 24 }) }
    ).qualifies {} = false := by decide
/-- A conduit bound to pass the interest on is not the beneficial owner (N Luxembourg 1). -/
example : ({ loanInterest with recipient := { nlLender with freeToDetermineUse := false } }
    ).qualifies {} = false := by decide
example : ({ nlLender with passesOnAlmostAllShortlyAfter := true, economicActivity := false }
    : IRD.Recipient).conduitIndications = true := by decide
/-- Profit-participating loan: excludable under Art. 4(1)(b). -/
example : ({ loanInterest with claim := { profitParticipating := true } }).qualifies {} = false := by
  decide
/-- Royalties between the same companies, same treatment. -/
example : ({ loanInterest with kind := .royalty, amount := 500000 }).qualifies {} = true := by
  decide

/-- Refund application received 15 March 2026: repayment due by 15 March 2027; a refund on
    16 March 2027 carries interest. -/
example : Date.ofDays (IRD.refundDeadline ⟨2026, 3, 15⟩) = ⟨2027, 3, 15⟩ := by decide
example : IRD.interestDue ⟨2026, 3, 15⟩ ⟨2027, 3, 16⟩ = true := by decide
example : IRD.interestDue ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ = false := by decide
/-- Decision on an attestation of 30 November 2026 due by 28 February 2027 (Art. 1(12)). -/
example : Date.ofDays (IRD.decisionDeadline ⟨2026, 11, 30⟩) = ⟨2027, 2, 28⟩ := by decide
example : IRD.attestationValidityLawful 48 = false := by decide

/-- Transitional caps: Poland 10 % in 2008, 5 % in 2012; Spain royalties 10 % in 2010, interest
    exempt. -/
example : IRD.transition .PL .interest ⟨2008, 1, 1⟩ = .cap 10 := by decide
example : IRD.transition .PL .royalty ⟨2012, 1, 1⟩ = .cap 5 := by decide
example : IRD.transition .ES .royalty ⟨2010, 1, 1⟩ = .cap 10 := by decide
example : IRD.transition .ES .interest ⟨2010, 1, 1⟩ = .exempt := by decide
example : IRD.transition .SK .royalty ⟨2005, 1, 1⟩ = .notApplied := by decide

/-! ## Example 5: cross-border merger -/

def mergerFacts : MD.Facts := { op := .merger, securitiesNominal := 5000000, cash := 400000 }

example : mergerFacts.covered = true := by decide
/-- Cash of 600 000 on 5 000 000 nominal (12 %) exceeds the limit. -/
example : ({ mergerFacts with cash := 600000 }).covered = false := by decide
/-- A transfer of assets allows no cash. -/
example : ({ mergerFacts with op := .transferOfAssets, cash := 1 }).covered = false := by decide
/-- A partial division must leave a branch of activity. -/
example : ({ mergerFacts with op := .partialDivision, branchLeft := false }).covered = false := by
  decide

/-- Building (kept in the local PE), patent (moved abroad), machinery (stepped up by option). -/
def mergerAssets : List MD.Asset :=
  [⟨3000000, 1000000, true, false⟩, ⟨2000000, 200000, false, false⟩,
   ⟨500000, 300000, true, true⟩]

/-- Taxable now: 1 800 000 (patent) + 200 000 (machinery); the building's 2 000 000 deferred. -/
example : MD.taxableGainAtOperation true mergerAssets = 2000000 := by decide
/-- Not covered (e.g. too much cash): every gain is taxed, 4 000 000. -/
example : MD.taxableGainAtOperation false mergerAssets = 4000000 := by decide

/-- Shareholder with old tax value 100 000 receiving shares worth 450 000 and 40 000 cash: at
    most the 40 000 cash is taxable now. -/
def sh : MD.Shareholder := ⟨100000, 100000, 450000, 40000, false⟩
example : sh.maxTaxableNow true = 40000 := by decide
/-- Stepping up the new shares' tax value loses the protection: whole gain 390 000. -/
example : ({ sh with newTaxValue := 450000 }).maxTaxableNow true = 390000 := by decide

/-- Art. 7: cancellation of an 8 % holding may be taxed; 10 % may not; in 2008, 12 % could be. -/
example : MD.cancellationGainTaxable ⟨2026, 12, 10⟩ { none0 with held := 8 } = true := by decide
example : MD.cancellationGainTaxable ⟨2026, 12, 10⟩ { none0 with held := 10 } = false := by decide
example : MD.cancellationGainTaxable ⟨2008, 6, 1⟩ { none0 with held := 12 } = true := by decide

/-- Art. 10: PE gain 1 000 000, past losses 100 000, rate 25 %: exemption system taxes only the
    recaptured losses; worldwide system taxes 275 000 less notional PE tax 200 000. -/
example : MD.peTransferTax false 1000000 100000 250 200000 = 25000 := by decide
example : MD.peTransferTax true 1000000 100000 250 200000 = 75000 := by decide

/-- Art. 15: genuine restructuring protected; loss of board-level employee representation
    without equivalent Union rules allows refusal. -/
example : (MD.Art15.mk ⟨true, true, true, false⟩ false false).mayRefuse = false := by decide
example : (MD.Art15.mk ⟨false, false, true, false⟩ true false).mayRefuse = true := by decide
example : (MD.Art15.mk ⟨false, false, true, false⟩ true true).mayRefuse = false := by decide

-- Art. 2: bond premiums are interest; software licence fees and equipment rentals are royalties.
#guard IRD.classify (some .premiumOrPrize) none == some .interest
#guard IRD.classify none (some .software) == some .royalty
#guard IRD.classify none (some .equipment) == some .royalty
#guard IRD.classify (some .latePaymentPenalty) none == none
#guard IRD.reviewReportDue == ⟨2006, 12, 31⟩
-- Art. 9: a treaty rate of 0 beats a Directive rate of 0 equally; a domestic exemption applies.
#guard IRD.withholdingAfterDelimitation 0 0 true == 0
#guard IRD.withholdingAfterDelimitation 1000 0 true == 0

end EuLaw.Tax.DirectTax.Tests
