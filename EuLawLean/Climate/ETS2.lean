import EuLawLean.Time.Calendar

/-!
# Directive 2003/87/EC, Chapter IVa (ETS2: buildings, road transport, additional sectors)

Sources checked on 13 December 2026: [Directive 2003/87/EC, consolidation of 1 March 2024](https://eur-lex.europa.eu/eli/dir/2003/87/2024-03-01/eng),
[Regulation (EU) 2026/667, Art. 2](https://eur-lex.europa.eu/eli/reg/2026/667/oj/eng),
[Delegated Regulation (EU) 2023/2830, consolidation of 16 June 2026](https://eur-lex.europa.eu/eli/reg_del/2023/2830/2026-06-16/eng)
and Decision (EU) 2026/2402 (MSR, see `EuLaw.Climate.MSR`).

## Postponement to 2028 and early auctioning

Art. 2 of Regulation 2026/667 postpones operation to 2028 and applies Art. 30k(2)(a) to (e):
* (a): the first year with a Union-wide quantity is 2028 (adjustments from 2029);
* (b): the first auction volume under Art. 30d(2) is that for 2028. Art. 8(5) of Delegated
  Regulation 2023/2830, as amended by [2026/787, Art. 1(1)(b)](https://eur-lex.europa.eu/eli/reg_del/2026/787/oj/eng),
  distributes that volume between 1 January 2027 and 31 December 2028. The first common-platform
  auction is scheduled for 18 January 2027 ([Commission calendar notice, 1 October 2026](https://climate.ec.europa.eu/news-other-reads/news/revised-2027-eu-ets1-and-initial-2027-eu-ets2-auction-calendars-published-2026-10-01_en)).
  Individual auction dates, volumes and the national implementation condition in Art. 13(7)
  of the Delegated Regulation are outside the window calculation.
* (c): the 30 % front-loading is deducted from the 2030 to 2032 auction volumes and the initial
  600 million MSR holdings are created in 2028;
* (d): first surrender by 31 May 2029, for 2028 emissions;
* (e): the Art. 30i review is due by 1 January 2029.

Arts. 30b and 30f permit and reporting duties continue. [Commission notice C/2026/3901](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:52026XC03901)
records that neither Art. 30k(1) price condition was met. Art. 30d(4), fifth subparagraph,
reserves the lower Social Climate Fund ceiling for a postponement under Art. 30k. Regulation
2026/667 applies the dates in Art. 30k(2)(a) to (e) independently. The ordinary ceiling of
EUR 65 billion therefore applies. See also Art. 10(1) of Regulation 2023/955.

## Surrender, Art. 30e(2)

From 1 January 2028 (as postponed: from 2029), by 31 May each year, regulated entities surrender
allowances equal to their verified emissions of the preceding year. Art. 30g makes Art. 16(1) to
(4) apply to Chapter IVa (the excess emissions penalty of `EuLaw.Climate.Compliance`).

## Cap, Art. 30c

* Art. 30c(1): from 2027 (as postponed: from 2028) the quantity decreases linearly from 2024 by
  5.10 %.
* Art. 30c(2): from 2028, the quantity decreases linearly "beginning from 2025 on the basis of the
  average emissions reported under this Chapter for the years 2024 to 2026", by 5.38 %, unless
  Annex IIIa (emissions more than 2 % above the 2025 quantity) adjusts the factor.

## Price measures, Art. 30h (with MSR Art. 1a(7) as amended by 2026/2402)

1. Average auction price for more than three consecutive months more than twice the average of
   the six preceding months: 50 million released; in 2027 and 2028 the multiple is 1.5.
2. Average price above EUR 45 (2020 prices, indexed with the European index of consumer prices)
   for two consecutive months: 20 million released, plus 20 million more under Art. 1a(7) as
   amended by 2026/2402 (40 million); only until 31 December 2029.
3. More than three times the six-month average: 150 million.
4. If (2) is met on the same day as (1) or (3), only (1) or (3) applies.
6. After a release, no further release under Art. 30h for 12 months (unless the Commission
   disapplies this under (7), an input).

## Assumptions

* Prices are in euro cents; ratios are tested exactly in integers (`p * 2 > 2 * ref` etc.).
* Condition (3) is read with the same "more than three consecutive months" as (1) (the text
  refers to "the average price of allowances referred to in paragraph 1").
* If both (1) and (3) hold, (3) applies (the larger release).
* The Art. 30c(2) cap is read as `avg - avg x 5.38 % x (y - 2025)` (2025 is the starting point,
  equal to the 2024-2026 average), rounded down; the Annex IIIa adjustment and the Art. 30c(3)
  double-counting adjustment are not modelled.
-/

namespace EuLaw.Climate.ETS2

open EuLaw.Time

/-- Reg 2026/667 Art. 2 with Art. 30k(2)(a): the first year with an ETS2 cap. -/
def firstCapYear : Nat := 2028

/-- Art. 30d(2), as postponed by Art. 30k(2)(b): the year for which the first auction
    volume is determined. -/
def firstAuctionReferenceYear : Nat := 2028

/-- Art. 8(5) of Delegated Regulation 2023/2830: the first year of auctions of that volume. -/
def firstAuctionYear : Nat := 2027

/-- Art. 8(5) of Delegated Regulation 2023/2830: calendar dates in the prescribed distribution
    window for the first volume. A scheduled auction may occupy only some dates in this window. -/
def inInitialAuctionWindow (d : Date) : Bool :=
  decide (d.Valid ∧ firstAuctionYear ≤ d.year ∧ d.year ≤ firstAuctionReferenceYear)

/-- Art. 30e(2), Art. 30k(2)(d): surrender deadline for emissions of year `y` (from 2028). -/
def surrenderDeadline (y : Nat) : Option Date :=
  if y < 2028 then none else some ⟨y + 1, 5, 31⟩

/-- Art. 30k(1): Commission notice C/2026/3901 records the outcome of both price tests. -/
def art30kPriceTriggerMet : Bool := false

/-- Art. 30d(4), first and fifth subparagraphs: maximum Fund resources in euros under the
    ordinary ceiling or the derogation for exceptionally high energy prices. -/
def socialClimateFundMaxFor (priceTriggerMet : Bool) : Nat :=
  if priceTriggerMet then 54_600_000_000 else 65_000_000_000

/-- Art. 30d(4): applicable ceiling following notice C/2026/3901. -/
def socialClimateFundMax : Nat := socialClimateFundMaxFor art30kPriceTriggerMet

/-- Art. 30c(2): the ETS2 cap for year `y` (2028 on) from the 2024-2026 average emissions. -/
def cap (avg y : Nat) : Nat := avg - avg * 538 * (y - 2025) / 10000

/-- Price observations for Art. 30h, in euro cents. -/
structure PriceSignal where
  year : Nat
  /-- Consecutive months whose average auction price exceeds 1.5 times the six-month reference. -/
  monthsAbove1_5x : Nat := 0
  /-- Consecutive months above twice the reference. -/
  monthsAbove2x : Nat := 0
  /-- Consecutive months above three times the reference. -/
  monthsAbove3x : Nat := 0
  /-- Consecutive months above the indexed EUR 45 threshold. -/
  monthsAbove45 : Nat := 0
  /-- Months since the last Art. 30h release (`none`: no release yet). -/
  monthsSinceRelease : Option Nat := none
  /-- Art. 30h(7): the Commission disapplied the 12-month lock. -/
  lockDisapplied : Bool := false
  deriving Repr

/-- Art. 30h(1): the multiple condition (1.5 in 2027 and 2028, else 2). -/
def PriceSignal.cond1 (p : PriceSignal) : Bool :=
  if p.year = 2027 ∨ p.year = 2028 then decide (3 < p.monthsAbove1_5x)
  else decide (3 < p.monthsAbove2x)

/-- Art. 30h(2): the EUR 45 condition, until 31 December 2029. -/
def PriceSignal.cond2 (p : PriceSignal) : Bool := decide (2 ≤ p.monthsAbove45 ∧ p.year ≤ 2029)

/-- Art. 30h(3). -/
def PriceSignal.cond3 (p : PriceSignal) : Bool := decide (3 < p.monthsAbove3x)

/-- Art. 30h(6), (7): a release is not locked. -/
def PriceSignal.unlocked (p : PriceSignal) : Bool :=
  match p.monthsSinceRelease with
  | none => true
  | some m => decide (12 ≤ m) || p.lockDisapplied

/-- Art. 30h with MSR Art. 1a(7): allowances released from the ETS2 reserve. -/
def priceRelease (p : PriceSignal) : Nat :=
  if !p.unlocked then 0
  else if p.cond3 then 150000000
  else if p.cond1 then 50000000
  else if p.cond2 then 40000000
  else 0

/-- Art. 30h(2): the EUR 45 threshold in cents, indexed from 2020. -/
def threshold45 (index index2020 : Nat) : Nat := 4500 * index / index2020

/-! ## Theorems -/

/-- Art. 8(5) of Delegated Regulation 2023/2830 and Art. 30k(2)(a),(b),(d): any date
    in the first auction year lies in the distribution window, before the cap and reference
    years; emissions in that calendar year carry no ETS2 surrender deadline. -/
theorem early_auction_year {d : Date} (hv : d.Valid) (hy : d.year = firstAuctionYear) :
    inInitialAuctionWindow d = true ∧ d.year < firstCapYear ∧
    d.year < firstAuctionReferenceYear ∧ surrenderDeadline d.year = none := by
  simp [inInitialAuctionWindow, hv, hy, firstAuctionYear, firstCapYear,
    firstAuctionReferenceYear, surrenderDeadline]

/-- Reg 2026/667: no ETS2 surrender for emissions before 2028; the first is on 31 May 2029. -/
theorem first_surrender : surrenderDeadline 2027 = none ∧
    surrenderDeadline 2028 = some ⟨2029, 5, 31⟩ := by decide

/-- The ETS2 cap never increases. -/
theorem cap_antitone (avg : Nat) {a b : Nat} (h : a ≤ b) : cap avg b ≤ cap avg a := by
  simp only [cap]
  have : avg * 538 * (a - 2025) / 10000 ≤ avg * 538 * (b - 2025) / 10000 :=
    Nat.div_le_div_right (Nat.mul_le_mul_left _ (by omega))
  omega

/-- The release never exceeds 150 million. -/
theorem priceRelease_le (p : PriceSignal) : priceRelease p ≤ 150000000 := by
  simp only [priceRelease]; repeat (first | omega | split)

/-- Art. 30h(6): within 12 months of a release, nothing more is released unless the Commission
    disapplied the lock. -/
theorem locked (p : PriceSignal) (m : Nat) (hm : m < 12) (hs : p.monthsSinceRelease = some m)
    (hl : p.lockDisapplied = false) : priceRelease p = 0 := by
  have : p.unlocked = false := by simp [PriceSignal.unlocked, hs, hl, Nat.not_le.mpr hm]
  simp [priceRelease, this]

/-- Art. 30h(2): from 2030, the EUR 45 mechanism alone never releases anything. -/
theorem cond2_ends (p : PriceSignal) (h : 2030 ≤ p.year) : p.cond2 = false := by
  simp only [PriceSignal.cond2]; simp; omega

/-- Art. 30h(4): when the EUR 45 condition and condition (1) hold together, only (1) applies
    (50 million, not 90). -/
theorem cond4_exclusive (p : PriceSignal) (hu : p.unlocked = true) (h3 : p.cond3 = false)
    (h1 : p.cond1 = true) : priceRelease p = 50000000 := by
  simp [priceRelease, hu, h3, h1]

/-- Art. 30h(3): a price more than three times the reference releases the most. -/
theorem cond3_max (p : PriceSignal) (hu : p.unlocked = true) (h3 : p.cond3 = true) :
    priceRelease p = 150000000 := by
  simp [priceRelease, hu, h3]

/-- The indexed threshold never falls when prices rise. -/
theorem threshold45_mono {i i' : Nat} (b : Nat) (h : i ≤ i') :
    threshold45 i b ≤ threshold45 i' b :=
  Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

end EuLaw.Climate.ETS2
