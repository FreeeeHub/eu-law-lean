import EuLawLean.Time.Calendar

/-!
# Allocation of controlled substances for laboratory uses: Commission Regulation (EU) No 537/2011

Source: Commission Regulation (EU) No 537/2011 of 1 June 2011 on the mechanism for the
allocation of quantities of controlled substances allowed for laboratory and analytical uses in
the Union under Regulation (EC) No 1005/2009 on substances that deplete the ozone layer, OJ L
147, 2.6.2011, p. 4, ELI <http://data.europa.eu/eli/reg/2011/537/oj>, original text 32011R0537
(never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: quotas for laboratory and analytical uses are allocated to producers and importers
  that had no production or import licence in 2007 to 2009, under the Annex mechanism.
* Annex, point 1: an existing undertaking receives its declared quantity, capped at 130 % of
  the annual average licensed in 2007 to 2009. The sum is subtracted from 110 ODP tonnes.
* Annex, point 2: new undertakings receive a pro rata share, 100 divided by their number, of
  the Phase 1 quantity.
* Annex, point 3: Phase 2 gives the difference between the requested and Phase 1 quantities,
  within a new pro rata share, and the phases repeat (point 4) until the remaining quantity is
  below 1 ODP tonne.
* Recitals: the total quantity is at most 110 ODP tonnes, the 2007-2009 undertakings at most
  77 243,181 ODP kilograms, leaving 32 756,819 ODP kilograms.
* Art. 2: application from 1 January 2011.

Assumptions:
- ODP quantities are modelled in thousandths of a kilogram to keep the exact decimals.
- The pro rata share is in basis points, 100 % being 10 000, to avoid integer truncation.

Not modelled: the licence procedure of Regulation 1005/2009 Art. 10.
-/

namespace EuLaw.Environment.ControlledSubstances

open EuLaw.Time

/-! ## Quantities -/

/-- The total annual cap, in ODP tonnes. -/
def totalCapTonnes : Nat := 110

/-- One ODP tonne is 1000 ODP kilograms. -/
def kgPerTonne : Nat := 1000

/-- The total cap in ODP kilograms. -/
theorem totalCapKg : totalCapTonnes * kgPerTonne = 110000 := by decide

/-- The quantity of the undertakings licensed in 2007 to 2009, in thousandths of a kg. -/
def existingQuantityMilliKg : Nat := 77243181

/-- The quantity left for new undertakings, in thousandths of a kg. -/
def newUndertakingsQuantityMilliKg : Nat := 32756819

/-- The two quantities exhaust the 110 ODP tonnes. -/
theorem quantities_add_up :
    existingQuantityMilliKg + newUndertakingsQuantityMilliKg = totalCapTonnes * kgPerTonne * 1000 :=
  by decide

/-- Annex, point 1: an existing undertaking is capped at 130 % of its 2007-2009 annual
    average. -/
def existingCap (annualAverage : Nat) : Nat :=
  annualAverage * 130 / 100

/-- Annex, point 1: the cap is at least the annual average. -/
theorem cap_at_least_average (a : Nat) : a ≤ existingCap a := by
  unfold existingCap
  omega

/-! ## Eligibility (Art. 1) -/

/-- Art. 1: an undertaking is a new one when it had no licence in 2007 to 2009. -/
def isNewUndertaking (licensedInReferencePeriod : Bool) : Bool :=
  !licensedInReferencePeriod

/-- Art. 1: an undertaking licensed in the reference period is not a new one. -/
theorem not_new_if_licensed : isNewUndertaking true = false := rfl

/-- Art. 1: an unlicensed undertaking is a new one. -/
theorem new_if_unlicensed : isNewUndertaking false = true := rfl

/-! ## Pro rata shares (Annex, points 2 to 4) -/

/-- Annex, point 2: the pro rata share, in basis points, 10 000 being 100 %. -/
def proRataShare (undertakings : Nat) : Nat :=
  if undertakings = 0 then 0 else 10000 / undertakings

/-- One undertaking gets 100 %. -/
theorem share_one : proRataShare 1 = 10000 := by decide

/-- Two undertakings get 50 % each. -/
theorem share_two : proRataShare 2 = 5000 := by decide

/-- Four undertakings get 25 % each. -/
theorem share_four : proRataShare 4 = 2500 := by decide

/-- 101 undertakings still get a positive share, 99 basis points, where a percentage in
    whole numbers would give zero. -/
theorem share_101 : proRataShare 101 = 99 := by decide

/-- More undertakings never give a larger share. -/
theorem share_mono {a b : Nat} (ha : 0 < a) (h : a ≤ b) : proRataShare b ≤ proRataShare a := by
  unfold proRataShare
  have hb : b ≠ 0 := Nat.ne_of_gt (Nat.lt_of_lt_of_le ha h)
  have han : a ≠ 0 := Nat.ne_of_gt ha
  simp [han, hb]
  exact Nat.div_le_div_left h ha

/-- Annex, point 4: the phases continue while the remaining quantity is at least
    1 ODP tonne. -/
def stillAllocating (remainingMilliKg : Nat) : Bool :=
  decide (1000000 ≤ remainingMilliKg)

/-- One tonne, in thousandths of a kg, continues the allocation. -/
theorem one_tonne_continues : stillAllocating 1000000 = true := by decide

/-- Below one tonne, the allocation stops. -/
theorem below_tonne_stops : stillAllocating 999999 = false := by decide

/-! ## Application in time (Art. 2) -/

/-- OJ publication on 2 June 2011. -/
def published : Date := ⟨2011, 6, 2⟩

/-- Art. 2: application from 1 January 2011. -/
def applicationDate : Date := ⟨2011, 1, 1⟩

/-- Art. 2: the Regulation applies before its publication. -/
theorem applies_before_publication : applicationDate < published := by decide

end EuLaw.Environment.ControlledSubstances
