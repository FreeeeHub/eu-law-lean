import EuLawLean.Banking.Waterfall
import EuLawLean.Banking.Resolution

/-!
# Funding of resolution: the Single Resolution Fund, the DGS bridge, MREL

Regulation (EU) No 806/2014 (SRMR), Arts. 12a, 12d, 12e, 27(6) to (9), 69 to 71, 79, as in force
on 10 December 2026 (consolidated 02014R0806-20260611) and as amended by Regulation (EU) 2026/808
(applicable from 11 May 2028); Regulation (EU) No 575/2013 (CRR), Arts. 92(1)(d) and 92a.

Sources: <https://eur-lex.europa.eu/eli/reg/2014/806/2026-06-11/eng>,
<https://eur-lex.europa.eu/eli/reg/2026/808/oj/eng> and the SRB MREL Policy,
paragraphs 21-24 and 27-29, <https://www.srb.europa.eu/system/files/media/document/MREL%20Policy%202024_clean%20version_web.pdf>.

## The Fund only after 8 % bail-in, Art. 27(7)

Article 27(6) requires a full or partial exclusion under paragraph 5 and resulting losses
that have not been fully passed on. The Board may cover those losses to restore net asset
value to zero or purchase eligible instruments to recapitalise the institution, or both.
The calculation gives the maximum for those evidenced purposes. Funding is discretionary.
Under paragraph 7, further conditions apply: (a) shareholders, holders of relevant capital
instruments and other bail-inable liabilities have made a contribution to loss absorption and
recapitalisation of not less than 8 % of the total liabilities including own funds (TLOF) of the
institution, measured at the time of resolution action on the Art. 20 valuation, and (b) the Fund
contribution does not exceed 5 % of TLOF. Art. 27(9): beyond the 5 %, in extraordinary
circumstances, alternative financing sources only after all unsecured non-preferred liabilities
other than eligible deposits have been written down or converted in full (after CMDI: all
bail-inable liabilities that are not eligible deposits and rank below the deposits of new
Art. 108(1)(b) BRRD).

As amended by Regulation 2026/808 (from 11 May 2028): the 8 % may also be met with a contribution
of the deposit guarantee scheme under new Art. 79. Art. 79(2), (4), (5): when a sale of business
or bridge institution transfer includes non-covered deposits or other bail-inable liabilities
that are excluded under Art. 27(5), the DGS contribution counts toward the 8 % where (a) the
institution's total assets on an individual basis do not exceed EUR 80 billion; (b) it was not a
liquidation entity in the 24 months before; (c) own funds and eligible liabilities have been used
in full; (d) its MREL is at least the Art. 12d(5a) level; (e) no two consecutive quarters of MREL
breach in the relevant four-year period. The DGS contribution is limited to what is needed to reach
the 8 %; for total assets between EUR 30 billion and EUR 80 billion it is capped at 2.5 % of TLOF.
Art. 79(7): in all cases the DGS contribution is capped (covered deposits, least cost test,
62.5 % of the DGS target level for transfer tools); these caps are an input here.

## MREL, Arts. 12a to 12k

* Art. 12a(2): the requirement is expressed as percentages of (a) the total risk exposure amount
  (TREA) and (b) the total exposure measure (TEM, leverage).
* Art. 12d(3), resolution entities: TREA-based = loss absorption amount (Pillar 1 total capital
  8 %, CRR Art. 92(1)(c), plus the Pillar 2 requirement, CRD Art. 104a) + recapitalisation amount
  (the same plus the market confidence charge, applied to projected post-resolution TREA).
  The default charge uses the applicable post-resolution combined buffer less the countercyclical
  buffer. The Board can use a different charge. The leverage component uses the 3 % CRR
  Art. 92(1)(d) requirement on the pre- and post-resolution exposures separately.
* Art. 12d(4): resolution entities of resolution groups with total assets above EUR 100 billion
  (not G-SIIs): at least 13.5 % TREA and 5 % TEM (with subordination); Art. 12d(5): the same for
  smaller banks on request of the national resolution authority ("fished" banks).
* Art. 12e and CRR Art. 92a (TLAC): G-SII resolution entities: 18 % TREA and 6.75 % TEM (fully
  phased in since 1 January 2022), plus any add-on.
* New Art. 12d(5a) (Regulation 2026/808, from 11 May 2028): resolution entities whose preferred
  strategy is the sale of business or bridge institution tool with market exit: at least 16 % TREA
  and 4.75 % TEM.

## The Single Resolution Fund, Arts. 69 to 71

* Art. 69(1): by the end of an initial period of eight years from 1 January 2016, the available
  financial means reach at least 1 % of covered deposits of all credit institutions in the
  participating Member States. The SRB announced that the target was reached at the end of 2023
  (EUR 78 billion at 31 December 2023), and that it remained reached at the end of 2024
  (EUR 80 billion) and 2025 (over EUR 81 billion); no regular contributions were raised for 2024,
  2025 and 2026 (SRB press releases).
* Art. 70(2): annual ex ante contributions do not exceed 12.5 % of the target level.
* Art. 71(1): extraordinary ex post contributions per year do not exceed three times the annual
  amount of contributions determined under Art. 70 (current text); after Regulation 2026/808
  (point (44), applicable from 11 May 2028), three times 12.5 % of the target level.

## Rounding

Amounts are natural numbers (EUR million in the tests); rates in basis points (1 % = 100 bp).
The 8 % threshold is tested exactly by cross-multiplication (`8 * tlof ≤ 100 * contribution`);
caps (5 %, 2.5 %, 12.5 %) are rounded down (in favour of the Fund and the DGS); the amount needed
to reach 8 % is rounded up, so that reaching it meets the threshold.
-/

namespace EuLaw.Banking.Funding

open EuLaw.Banking EuLaw.Banking.Resolution

/-! ## Percentages -/

/-- `p` % of `x`, rounded down. -/
def pctDown (p x : Nat) : Nat := p * x / 100

/-- `p` % of `x`, rounded up. -/
def pctUp (p x : Nat) : Nat := (p * x + 99) / 100

theorem pctUp_spec (p x : Nat) : p * x ≤ 100 * pctUp p x := by unfold pctUp; omega
theorem pctDown_spec (p x : Nat) : 100 * pctDown p x ≤ p * x := by unfold pctDown; omega

/-! ## Fund and DGS contributions, Arts. 27(7) and 79 -/

/-- The facts of a resolution case relevant to funding. -/
structure Case where
  /-- Total liabilities including own funds (Art. 20 valuation). -/
  tlof : Nat
  /-- Total assets on an individual basis (Art. 79(4)(a)). -/
  totalAssets : Nat
  /-- The amount to be written down or converted (Art. 27(13)): loss plus recapitalisation. -/
  need : Nat
  /-- The contribution of shareholders and creditors (write-down, conversion). -/
  bailin : Nat
  /-- Art. 79(2): a transfer tool is used and transferred non-covered deposits or other
      bail-inable liabilities are excluded under Art. 27(5). -/
  transferWithExclusion : Bool := false
  /-- Art. 79(4)(b) to (e) are met. -/
  dgsConditions : Bool := false
  /-- The caps of Art. 79(7) (covered deposits, least cost, 62.5 % of the DGS target level). -/
  dgsCap : Nat := 0
  /-- Art. 27(5)-(6): loss attributable to an actual discretionary exclusion that was
      not passed on to other creditors. Zero where there was no qualifying exclusion. -/
  unreallocatedLoss : Nat := 0
  /-- Art. 27(6)(a), (13)(a): how much of that loss still needs coverage to restore net
      asset value to zero, after other financing. By default the entire loss remains. -/
  netLossToCover : Option Nat := none
  /-- Art. 27(6)(b), (13)(b): eligible capital purchases required for recapitalisation
      in addition to the loss-covering purpose. Both amounts are net of other financing. -/
  fundRecapitalisation : Nat := 0
  deriving Repr

/-- Art. 79(4)(a): total assets (EUR million) not above EUR 80 billion. -/
def dgsSizeLimit : Nat := 80000
/-- Art. 79(5): above EUR 30 billion the DGS contribution is capped at 2.5 % of TLOF. -/
def dgsMidSize : Nat := 30000

/-- The amount still needed after bail-in to reach 8 % of TLOF. -/
def Case.gap8 (c : Case) : Nat := pctUp 8 c.tlof - c.bailin

/-- Art. 79(5): the DGS cap that depends on size (2.5 % of TLOF, rounded down, for EUR 30 to 80
    billion of total assets). -/
def Case.dgsSizeCap (c : Case) : Nat :=
  if dgsMidSize ≤ c.totalAssets then 25 * c.tlof / 1000 else c.dgsCap

/-- The DGS contribution that counts toward the 8 % (zero under the current text). -/
def Case.dgs (c : Case) (reg : Regime) : Nat :=
  match reg with
  | .current => 0
  | .cmdi =>
    if c.transferWithExclusion && c.dgsConditions && decide (c.totalAssets ≤ dgsSizeLimit) then
      min (min c.gap8 (min c.dgsSizeCap c.dgsCap)) (c.need - c.bailin)
    else 0

/-- Art. 27(7)(a): the 8 % threshold is met. -/
def Case.threshold (c : Case) (reg : Regime) : Bool :=
  decide (8 * c.tlof ≤ 100 * (c.bailin + c.dgs reg))

/-- Art. 27(6). Both loss coverage and recapitalisation require an actual discretionary
exclusion whose losses were not fully passed on. The two statutory purposes may be combined. -/
def Case.exclusionFundingLimit (c : Case) : Nat :=
  if c.unreallocatedLoss = 0 then 0 else
    min c.unreallocatedLoss (c.netLossToCover.getD c.unreallocatedLoss) + c.fundRecapitalisation

/-- Art. 27(6)-(7). Maximum available for the evidenced purposes, limited by the
remaining need and 5 % of TLOF after reaching the 8 % threshold. -/
def Case.fund (c : Case) (reg : Regime) : Nat :=
  if c.threshold reg then
    min c.exclusionFundingLimit (min (c.need - c.bailin - c.dgs reg) (pctDown 5 c.tlof))
  else 0

/-- Art. 27(6). The 8 % threshold alone cannot open the exclusion contribution. -/
theorem fund_zero_without_unreallocated_loss (c : Case) (reg : Regime)
    (h : c.unreallocatedLoss = 0) : c.fund reg = 0 := by
  simp [Case.fund, Case.exclusionFundingLimit, h]

/-- Art. 27(6). Capital purchases and coverage of unabsorbed losses bound the maximum. -/
theorem fund_le_exclusion_purposes (c : Case) (reg : Regime) :
    c.fund reg ≤ c.exclusionFundingLimit := by
  unfold Case.fund
  split <;> omega

/-- Art. 27(9): remaining need. Access to alternative financing separately requires the
exceptional circumstances, exhaustion of qualifying liabilities and Fund use under Art. 27(9). -/
def Case.residual (c : Case) (reg : Regime) : Nat :=
  c.need - c.bailin - c.dgs reg - c.fund reg

/-- The Fund contributes only after 8 % of TLOF has been bailed in (with, after CMDI, the DGS
    contribution counted). -/
theorem fund_requires_8pct (c : Case) (reg : Regime) (h : 0 < c.fund reg) :
    8 * c.tlof ≤ 100 * (c.bailin + c.dgs reg) := by
  unfold Case.fund at h
  unfold Case.threshold at h
  split at h
  · next ht => simpa using ht
  · omega

/-- Under the current text, the Fund requires 8 % bail-in by shareholders and creditors alone. -/
theorem fund_requires_8pct_current (c : Case) (h : 0 < c.fund .current) :
    8 * c.tlof ≤ 100 * c.bailin := by
  simpa [Case.dgs] using fund_requires_8pct c .current h

/-- Art. 27(7)(b): the Fund contribution never exceeds 5 % of TLOF. -/
theorem fund_le_5pct (c : Case) (reg : Regime) : 100 * c.fund reg ≤ 5 * c.tlof := by
  have := pctDown_spec 5 c.tlof
  unfold Case.fund
  split <;> omega

/-- Totals are conserved: bail-in, DGS, Fund and the residual add up to the need. -/
theorem funding_conserved (c : Case) (reg : Regime) (h : c.bailin ≤ c.need) :
    c.bailin + c.dgs reg + c.fund reg + c.residual reg = c.need := by
  have hd : c.dgs reg ≤ c.need - c.bailin := by
    unfold Case.dgs; cases reg
    · simp
    · simp only; split <;> omega
  have hf : c.fund reg ≤ c.need - c.bailin - c.dgs reg := by
    unfold Case.fund; split <;> omega
  unfold Case.residual; omega

/-- Art. 79(5): the DGS contribution is limited to what is needed to reach 8 %. -/
theorem dgs_le_gap (c : Case) (reg : Regime) : c.dgs reg ≤ c.gap8 := by
  unfold Case.dgs; cases reg
  · simp
  · simp only; split <;> omega

/-- Art. 79(4)(a): no DGS bridge for institutions above EUR 80 billion of total assets. -/
theorem dgs_zero_large (c : Case) (reg : Regime) (h : dgsSizeLimit < c.totalAssets) :
    c.dgs reg = 0 := by
  unfold Case.dgs; cases reg
  · rfl
  · simp only; split
    · next hc => simp at hc; omega
    · rfl

/-- Art. 79(5), second subparagraph: for total assets between EUR 30 and 80 billion, the DGS
    contribution is at most 2.5 % of TLOF. -/
theorem dgs_le_2_5pct (c : Case) (reg : Regime) (h : dgsMidSize ≤ c.totalAssets) :
    1000 * c.dgs reg ≤ 25 * c.tlof := by
  unfold Case.dgs; cases reg
  · simp
  · simp only; split
    · have : c.dgsSizeCap = 25 * c.tlof / 1000 := by simp [Case.dgsSizeCap, h]
      rw [this]; omega
    · omega

/-- Before 11 May 2028 the DGS does not count toward the 8 %. -/
theorem dgs_zero_current (c : Case) : c.dgs .current = 0 := rfl

/-- If bail-in alone reaches 8 %, the DGS bridge contributes nothing. -/
theorem dgs_zero_of_threshold (c : Case) (reg : Regime) (h : 8 * c.tlof ≤ 100 * c.bailin) :
    c.dgs reg = 0 := by
  have h1 := dgs_le_gap c reg
  have : c.gap8 = 0 := by unfold Case.gap8 pctUp; omega
  omega

/-- The regime applicable on a date (SRMR side). -/
def regimeAt (d : EuLaw.Time.Date) : Regime :=
  if srmrCmdiApplies d then .cmdi else .current

/-! ## MREL, Arts. 12a and 12d -/

/-- Inputs for an MREL calibration, rates in basis points. -/
structure MrelInputs where
  /-- Total risk exposure amount. -/
  trea : Nat
  /-- Total exposure measure (leverage). -/
  tem : Nat
  /-- Pillar 2 requirement (CRD Art. 104a). -/
  p2r : Nat
  /-- Combined buffer rate applicable after the resolution tools, for Art. 12d(3). -/
  cbr : Nat
  /-- Post-resolution countercyclical buffer rate included in that CBR. -/
  ccyb : Nat
  /-- G-SII resolution entity (CRR Art. 92a). -/
  gsii : Bool := false
  /-- Art. 12d(4) or (5): top-tier (resolution group above EUR 100 billion) or fished bank. -/
  topTier : Bool := false
  /-- Art. 12d(5a) (CMDI): preferred strategy is a transfer tool with market exit. -/
  transferStrategy : Bool := false
  /-- Art. 12d(3), sixth subparagraph, point (a): the share (in %) of the TREA and TEM that
      remains after the preferred resolution strategy, on which the recapitalisation amount is
      calibrated (100 for an open-bank bail-in). -/
  postResolutionShare : Nat := 100
  /-- Art. 12d(3), sixth to eighth subparagraphs: the charge set by the Board in basis
      points of post-resolution TREA. Zero is possible. Without a decision supplied,
      the model uses the standard post-resolution CBR less the countercyclical buffer. -/
  marketConfidenceBp : Option Nat := none
  deriving Repr

/-- CRR Art. 92(1)(c): Pillar 1 total capital ratio, 8 %. -/
def pillar1 : Nat := 800
/-- CRR Art. 92(1)(d): leverage ratio requirement, 3 %. -/
def leverageRatio : Nat := 300

/-- Art. 12d(3)(a). Exact TREA calibration in hundredths of a basis point. The
Pillar 2 requirement is assumed unchanged following resolution. Both the post-resolution
capital requirement and the confidence charge apply to projected TREA. -/
def MrelInputs.treaHundredthBp (m : MrelInputs) : Nat :=
  let capital := pillar1 + m.p2r
  let confidence := m.marketConfidenceBp.getD (m.cbr - m.ccyb)
  100 * capital + m.postResolutionShare * (capital + confidence)

/-- Art. 12d(3)(b). Exact leverage calibration in hundredths of a basis point. -/
def MrelInputs.temHundredthBp (m : MrelInputs) : Nat :=
  100 * leverageRatio + m.postResolutionShare * leverageRatio

/-- Art. 12d(3)(a). Whole-basis-point quotation, rounded down for display. -/
def MrelInputs.calibratedTrea (m : MrelInputs) : Nat := m.treaHundredthBp / 100

/-- Art. 12d(3)(b). Whole-basis-point quotation, rounded down for display. -/
def MrelInputs.calibratedTem (m : MrelInputs) : Nat := m.temHundredthBp / 100

/-- Minimum levels (TREA bp, TEM bp) applicable under a regime. -/
def MrelInputs.floor (m : MrelInputs) (reg : Regime) : Nat × Nat :=
  let base : Nat × Nat :=
    if m.gsii then (1800, 675) else if m.topTier then (1350, 500) else (0, 0)
  match reg with
  | .cmdi => if m.transferStrategy && !m.gsii then (max base.1 1600, max base.2 475) else base
  | .current => base

/-- Art. 12d. Whole basis points for display. Compliance retains the fractional remainder. -/
def MrelInputs.requirement (m : MrelInputs) (reg : Regime) : Nat × Nat :=
  (max m.calibratedTrea (m.floor reg).1, max m.calibratedTem (m.floor reg).2)

/-- Art. 12a(1): compliance, both ratios met by own funds and eligible liabilities. -/
def MrelInputs.complies (m : MrelInputs) (reg : Regime) (ofel : Nat) : Bool :=
  let floors := m.floor reg
  decide (max m.treaHundredthBp (100 * floors.1) * m.trea ≤ 1000000 * ofel) &&
    decide (max m.temHundredthBp (100 * floors.2) * m.tem ≤ 1000000 * ofel)

/-- G-SIIs: at least the TLAC levels, 18 % of TREA and 6.75 % of TEM. -/
theorem gsii_tlac (m : MrelInputs) (reg : Regime) (h : m.gsii = true) :
    1800 ≤ (m.requirement reg).1 ∧ 675 ≤ (m.requirement reg).2 := by
  unfold MrelInputs.requirement MrelInputs.floor
  cases reg <;> simp [h] <;> omega

/-- Art. 12d(4): top-tier banks at least 13.5 % TREA and 5 % TEM. -/
theorem topTier_floor (m : MrelInputs) (reg : Regime) (h : m.topTier = true) :
    1350 ≤ (m.requirement reg).1 ∧ 500 ≤ (m.requirement reg).2 := by
  unfold MrelInputs.requirement MrelInputs.floor
  cases m.gsii <;> cases reg <;> cases m.transferStrategy <;> simp [h] <;> omega

/-- Art. 12d(5a): after CMDI, transfer-strategy banks at least 16 % TREA and 4.75 % TEM. -/
theorem transfer_floor (m : MrelInputs) (h : m.transferStrategy = true) :
    1600 ≤ (m.requirement .cmdi).1 ∧ 475 ≤ (m.requirement .cmdi).2 := by
  unfold MrelInputs.requirement MrelInputs.floor
  cases m.gsii <;> simp [h] <;> omega

/-- For an open-bank bail-in (no reduction of the balance sheet), the leverage-based calibration
    is 6 % of TEM. -/
theorem calibratedTem_eq (m : MrelInputs) (h : m.postResolutionShare = 100) :
    m.calibratedTem = 600 := by
  simp [MrelInputs.calibratedTem, MrelInputs.temHundredthBp, h, leverageRatio]

/-- Compliance is monotone in the amount of own funds and eligible liabilities. -/
theorem complies_mono (m : MrelInputs) (reg : Regime) {a b : Nat} (hab : a ≤ b)
    (h : m.complies reg a = true) : m.complies reg b = true := by
  simp only [MrelInputs.complies, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  omega

/-! ## The Single Resolution Fund, Arts. 69 to 71 -/

/-- Art. 69(1): the target level, 1 % of covered deposits, rounded up. -/
def srfTarget (coveredDeposits : Nat) : Nat := pctUp 1 coveredDeposits

/-- Art. 69(1): the available financial means reach the target. -/
def srfTargetReached (afm coveredDeposits : Nat) : Bool :=
  decide (coveredDeposits ≤ 100 * afm)

/-- Reaching the rounded-up target meets the 1 % condition. -/
theorem srfTarget_reached (cd : Nat) : srfTargetReached (srfTarget cd) cd = true := by
  have := pctUp_spec 1 cd
  simp only [srfTargetReached, srfTarget]; exact decide_eq_true (by omega)

/-- Art. 70(2): the cap on annual ex ante contributions, 12.5 % of the target, rounded down. -/
def annualCap (target : Nat) : Nat := 125 * target / 1000

/-- Art. 71(1): the cap on extraordinary ex post contributions per year. Current text: three
    times the annual contributions determined under Art. 70; Regulation 2026/808: three times
    12.5 % of the target level. -/
def expostCap (reg : Regime) (annualContributions target : Nat) : Nat :=
  match reg with
  | .current => 3 * annualContributions
  | .cmdi => 3 * annualCap target

/-- When no annual contributions are determined (target reached, as in 2024 to 2026), the
    current wording caps ex post contributions at zero; the CMDI wording does not depend on
    them. -/
theorem expostCap_zero_current (target : Nat) : expostCap .current 0 target = 0 := rfl

end EuLaw.Banking.Funding
