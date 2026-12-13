/-!
# Directive 2003/87/EC (EU ETS): free allocation and the CBAM factor, Art. 10a

Sources, retrieved from CELLAR on 10 December 2026: consolidated Directive 02003L0087-20240301;
Commission Implementing Decision (EU) 2026/1862 of 23 July 2026 (cross-sectoral correction
factor 2026 to 2030).

## Art. 10a(1a) (inserted by Directive (EU) 2023/959), checked against the text

"Subject to the application of Regulation (EU) 2023/956, no free allocation shall be given in
relation to the production of goods listed in Annex I to that Regulation." By derogation, a CBAM
factor applies: "100 % for the period between the entry into force of that Regulation and the end
of 2025 and ... 97,5 % in 2026, 95 % in 2027, 90 % in 2028, 77,5 % in 2029, 51,5 % in 2030, 39 %
in 2031, 26,5 % in 2032 and 14 % in 2033. From 2034, no CBAM factor shall apply" (so no free
allocation for CBAM goods from 2034). The brief's 97.5 / 95 / 90 and "0 in 2034" are confirmed;
the full schedule is the one above. The allowances not allocated go to the Innovation Fund.

## Conditionality, Art. 10a(1), third and fifth subparagraphs

* Free allocation is reduced by 20 % if the installation does not implement the recommendations
  of its energy audit or certified energy management system (Art. 8 of Directive 2012/27/EU),
  unless the pay-back time exceeds three years or the costs are disproportionate, or the operator
  shows equivalent alternative reductions.
* The same 20 % reduction applies if an installation above the 80th percentile of emission levels
  for the relevant product benchmarks has not established a climate-neutrality plan by
  1 May 2024; and "no free allowances beyond 80 %" if the plan's milestones are not verified.

## Cross-sectoral correction factor, Art. 10a(5)

Decision 2026/1862, Art. 1: 100 % for each year 2026 to 2030 (the reserve of 125 586 948 unused
allowances from 2021 to 2025 and the Art. 10a(5a) 3 % buffer avoid any cut). The maximum amounts
of free allocation are 432 346 850 (2026, after deducting 40 million allowances for the Social
Climate Fund under Art. 10a(8b), applied also in 2026 by Art. 2 of Regulation (EU) 2026/667),
434 602 358 (2027), 395 980 088 (2028), 357 357 817 (2029) and 318 735 546 (2030).

## Model and arithmetic

For [Directive 2003/87/EC, Art. 10a](https://eur-lex.europa.eu/eli/dir/2003/87/2024-03-01/eng)
read [Delegated Regulation 2019/331](https://eur-lex.europa.eu/eli/reg_del/2019/331/2024-01-01/eng),
consolidation 02019R0331-20240101, Arts. 16(4a), (6), (8), (9) and 22a to 22c. Checked
13 December 2026. Factors are per mille. The input is a whole benchmark-based amount
after the exposure factor but before CBAM. Assume a single sub-installation with no
further deductions and the modelled CSCF. Apply CBAM to the sub-installation before
taking the installation total, then apply the CSCF. Art. 16(9) requires the nearest
integer for the numbers at both levels. Arts. 22a to 22c apply a single reduction to
the final annual amount. We also express the reduced award in whole allowances using
the same rounding convention. For exact halves assume rounding upwards. The rule does
not specify a tie-break. Calculation of a fractional benchmark amount upstream, and
aggregation of heterogeneous sub-installations, are outside this helper.

Pending, not modelled: COM(2026) 616 would slow the CBAM factor phase-out (press reports describe
an extension to 2038), and COM(2026) 619 would raise heat and fuel benchmark allocations for 2026
to 2030. Neither was adopted on 10 December 2026.
-/

namespace EuLaw.Climate.FreeAllocation

/-- Art. 10a(1a): the CBAM factor in per mille for year `y`: 1000 until 2025, then 975, 950,
    900, 775, 515, 390, 265, 140, and 0 from 2034 (no free allocation for CBAM goods). -/
def cbamFactor (y : Nat) : Nat :=
  if y ≤ 2025 then 1000
  else if y = 2026 then 975
  else if y = 2027 then 950
  else if y = 2028 then 900
  else if y = 2029 then 775
  else if y = 2030 then 515
  else if y = 2031 then 390
  else if y = 2032 then 265
  else if y = 2033 then 140
  else 0

/-- Decision 2026/1862: the cross-sectoral correction factor, per mille: 100 % for 2026 to 2030
    (the model covers that allocation period only). -/
def cscf (_y : Nat) : Nat := 1000

/-- Decision 2026/1862, recitals 6 and 7: the maximum amounts of free allocation, 2026 to 2030. -/
def maxFreeAllocation : Nat → Option Nat
  | 2026 => some 432346850
  | 2027 => some 434602358
  | 2028 => some 395980088
  | 2029 => some 357357817
  | 2030 => some 318735546
  | _ => none

/-- The installation's status under the Art. 10a(1) conditionality. -/
structure Conditionality where
  /-- Energy audit or management system recommendations not implemented (no exception). -/
  auditNotImplemented : Bool := false
  /-- Above the 80th percentile and no climate-neutrality plan by 1 May 2024, or milestones not
      verified. -/
  climatePlanMissing : Bool := false
  deriving Repr

/-- Art. 10a(1): the conditionality factor in per mille (800 if either condition applies). -/
def Conditionality.factor (c : Conditionality) : Nat :=
  if c.auditNotImplemented || c.climatePlanMissing then 800 else 1000

/-- Art. 16(9) of Delegated Regulation 2019/331. Express a non-negative number of
    thousandths of an allowance as a whole number, with half units rounded up. -/
def nearestAllowance (thousandths : Nat) : Nat := (thousandths + 500) / 1000

/-- Art. 16(9). The error never exceeds half an allowance. At exact halves the
    upper neighbour is selected, so the error on the lower side is strictly smaller. -/
theorem nearestAllowance_error (n : Nat) :
    1000 * nearestAllowance n ≤ n + 500 ∧ n < 1000 * nearestAllowance n + 500 := by
  unfold nearestAllowance
  omega

/-- Art. 16(9). Rounding cannot reverse the order of two allocations. -/
theorem nearestAllowance_mono {a b : Nat} (h : a ≤ b) :
    nearestAllowance a ≤ nearestAllowance b := by
  unfold nearestAllowance
  omega

/-- Art. 16(4a), (6) and (9) of Delegated Regulation 2019/331. Single-product
    preliminary installation total, with the CBAM factor applied where appropriate. -/
def afterCBAM (preliminary y : Nat) (cbamGood : Bool) : Nat :=
  nearestAllowance (preliminary * (if cbamGood then cbamFactor y else 1000))

/-- Art. 16(8) and (9) and Arts. 22a to 22c of Delegated Regulation 2019/331.
    Apply the CSCF to the preliminary installation total, then conditionality to
    the resulting final amount. The latter reduction can be triggered only once. -/
def allocation (preliminary y : Nat) (cbamGood : Bool) (c : Conditionality) : Nat :=
  let finalAmount := nearestAllowance (afterCBAM preliminary y cbamGood * cscf y)
  nearestAllowance (finalAmount * c.factor)

/-- Art. 10a(1a), third subparagraph: the allowances withheld from CBAM goods (for the
    Innovation Fund). -/
def withheld (preliminary y : Nat) (c : Conditionality) : Nat :=
  allocation preliminary y false c - allocation preliminary y true c

/-! ## Theorems -/

/-- Year-on-year step: the CBAM factor of the next year is never higher. -/
theorem cbamFactor_succ_le (y : Nat) : cbamFactor (y + 1) ≤ cbamFactor y := by
  rcases Nat.lt_or_ge y 2025 with h | h
  · have h1 : y ≤ 2025 := by omega
    have h2 : y + 1 ≤ 2025 := by omega
    simp [cbamFactor, h1, h2]
  rcases Nat.lt_or_ge y 2034 with h' | h'
  · have : y = 2025 ∨ y = 2026 ∨ y = 2027 ∨ y = 2028 ∨ y = 2029 ∨ y = 2030 ∨ y = 2031 ∨
        y = 2032 ∨ y = 2033 := by omega
    rcases this with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide
  · have : cbamFactor (y + 1) = 0 := by
      simp only [cbamFactor]
      repeat (first | omega | split)
    omega

/-- Art. 10a(1a): the CBAM factor never increases. -/
theorem cbamFactor_antitone {a b : Nat} (h : a ≤ b) : cbamFactor b ≤ cbamFactor a := by
  induction b with
  | zero => cases Nat.le_zero.mp h; exact Nat.le_refl _
  | succ b ih =>
    rcases Nat.lt_or_ge a (b + 1) with ha | ha
    · exact Nat.le_trans (cbamFactor_succ_le b) (ih (by omega))
    · cases Nat.le_antisymm h ha; exact Nat.le_refl _

/-- Art. 10a(1a): no free allocation for CBAM goods from 2034. -/
theorem cbamFactor_zero (y : Nat) (h : 2034 ≤ y) : cbamFactor y = 0 := by
  simp only [cbamFactor]
  repeat (first | omega | split)

/-- The CBAM factor is at most 100 %. -/
theorem cbamFactor_le (y : Nat) : cbamFactor y ≤ 1000 := by
  simp only [cbamFactor]
  repeat (first | omega | split)

/-- The CBAM factor is full until the end of 2025. -/
theorem cbamFactor_full (y : Nat) (h : y ≤ 2025) : cbamFactor y = 1000 := by
  simp [cbamFactor, h]

/-- Decision 2026/1862: no cross-sectoral correction in 2026 to 2030. -/
theorem cscf_full (y : Nat) : cscf y = 1000 := rfl

theorem factor_le (c : Conditionality) : c.factor ≤ 1000 := by
  simp only [Conditionality.factor]; split <;> omega

/-- A CBAM good never receives more free allocation than the same product outside CBAM. -/
theorem cbam_le_nonCbam (p y : Nat) (c : Conditionality) :
    allocation p y true c ≤ allocation p y false c := by
  unfold allocation afterCBAM
  apply nearestAllowance_mono
  apply Nat.mul_le_mul_right
  apply nearestAllowance_mono
  apply Nat.mul_le_mul_right
  exact nearestAllowance_mono (Nat.mul_le_mul_left _ (cbamFactor_le y))

/-- Free allocation for a CBAM good never increases from one year to a later one (the CSCF being
    100 % throughout 2026 to 2030). -/
theorem cbam_allocation_antitone (p : Nat) (c : Conditionality) {a b : Nat} (h : a ≤ b) :
    allocation p b true c ≤ allocation p a true c := by
  simp only [allocation, afterCBAM, cscf_full, ite_true]
  apply nearestAllowance_mono
  apply Nat.mul_le_mul_right
  apply nearestAllowance_mono
  apply Nat.mul_le_mul_right
  exact nearestAllowance_mono (Nat.mul_le_mul_left _ (cbamFactor_antitone h))

/-- From 2034 a CBAM good receives no free allocation at all. -/
theorem cbam_allocation_zero (p y : Nat) (c : Conditionality) (h : 2034 ≤ y) :
    allocation p y true c = 0 := by
  simp [allocation, afterCBAM, nearestAllowance, cbamFactor_zero y h]

/-- Conditionality never raises allocation. -/
theorem conditionality_le (p y : Nat) (g : Bool) (c : Conditionality) :
    allocation p y g c ≤ allocation p y g {} := by
  simp only [allocation]
  apply nearestAllowance_mono
  apply Nat.mul_le_mul_left
  have : ({} : Conditionality).factor = 1000 := rfl
  rw [this]; exact factor_le c

/-- Art. 10a(1): the conditionality reductions do not cumulate: at most a 20 % cut. -/
theorem conditionality_floor (c : Conditionality) : 800 ≤ c.factor := by
  simp only [Conditionality.factor]; split <;> omega

end EuLaw.Climate.FreeAllocation
