import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Aid on stocks held at accession by Austria and Finland: Regulation (EC) No 3095/94

Source: Council Regulation (EC) No 3095/94 of 12 December 1994 on aid which Austria and Finland
may grant on stocks held by private operators on 1 January 1995, OJ L 328, 20.12.1994, p. 5,
ELI <http://data.europa.eu/eli/reg/1994/3095/oj>, original text 31994R3095 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: Austria and Finland may grant aid to private operators owning, at 00.00 hours on
  1 January 1995, live animals, agricultural stocks of Annex I, derived products and other
  Treaty Annex II products, to offset in full or in part the price fall due to the Treaty of
  Accession.
* Art. 2(1): the aid may not exceed the price fall recorded at the marketing stage, for a
  representative period not extending beyond the storage life; for processed products, the
  maximum for the base products multiplied by a value or processing coefficient fixed by the
  Member State.
* Art. 2(2): the maximum may be replaced by price differences where a price support system
  existed in the Community and Austria or Finland, in Austria or Finland only, or in the
  Community only.
* Art 3(1): goods in free circulation qualify only where customs duties were collected on import.
* Art. 3(2): the aid may not exceed the offset of the price fall, may not duplicate the aid of
  Art. 138 of the Act of Accession for the same products, and may not cover speculative
  stocks.
* Art. 4: inventory, price recording by comparable quality standards and detailed national
  rules with measures against speculation; notification to the Commission of quantities before
  31 March 1995.
* Art. 5: draft measures communicated with the aid rate and its factors; no entry into force
  before approval by the Commission; implementation after one month without observations.
* Art. 6: entry into force on the same date as the Treaty of Accession.

Assumptions:
* Prices, quantities and coefficients are inputs.
* The date of the Treaty of Accession is a parameter, the text referring to it rather than
  stating it.
-/

namespace EuLaw.Agriculture.AccessionStocksAid

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Aid limits (Arts. 1 to 3) -/

/-- Art. 2(1): the aid is at most the price fall. -/
def aidWithin (aid priceFall : Nat) : Bool := decide (aid ≤ priceFall)

/-- Art. 2(1): the aid equal to the fall is at the maximum. -/
theorem aid_at_max : aidWithin 10 10 = true := by decide

/-- Art. 2(1): above the fall the aid is refused. -/
theorem aid_above_refused : aidWithin 11 10 = false := by decide

/-- Art. 2(1): the maximum for a processed product is the base maximum times a coefficient. -/
def processedMaximum (baseMaximum coefficient : Nat) : Nat := baseMaximum * coefficient

/-- Art. 2(1): a coefficient of 1 leaves the maximum unchanged. -/
theorem coefficient_one (m : Nat) : processedMaximum m 1 = m := by
  unfold processedMaximum
  simp

/-- Art. 3(1): products in free circulation qualify only if duties were collected on import. -/
def freeCirculationAid (dutiesCollected : Bool) : Bool := dutiesCollected

/-- Art. 3(1): without collected duties there is no aid. -/
theorem no_duties_no_aid : freeCirculationAid false = false := rfl

/-- Art. 3(2): duplication with the aid of Art. 138 of the Act of Accession, for the same
    products as such or processed. -/
def duplication (aid138 sameProducts : Bool) : Bool := aid138 && sameProducts

/-- Art. 3(2): duplication is found with both the aid and the same products. -/
theorem duplication_found : duplication true true = true := rfl

/-- Art. 3(2): with different products there is no duplication. -/
theorem no_duplication_other_products : duplication true false = false := by decide

/-- Art. 3(2): no aid on speculative stocks. -/
def mayGrant (speculativeStock : Bool) : Bool := !speculativeStock

/-- Art. 3(2): a speculative stock receives no aid. -/
theorem no_aid_for_speculation : mayGrant true = false := rfl

/-! ## Inventory and notification (Art. 4) -/

/-- Art. 4(1): an inventory of stocks may be undertaken. -/
def mayInventory (_undertaken : Bool) : Bool := true

/-- Art. 4(1): prices are recorded by comparable quality standards where possible. -/
def qualityComparable (comparable : Bool) : Bool := comparable

/-- Art. 4(2): the notification of quantities is due before 31 March 1995. -/
def notificationLimit : Date := ⟨1995, 3, 31⟩

/-- Art. 4(2): the notification comes after the stocks date of 1 January 1995. -/
theorem notification_after_stocks : (⟨1995, 1, 1⟩ : Date).toDays < notificationLimit.toDays := by
  decide

/-- Art. 4(2): a notification of 30 March 1995 is in time. -/
def notifiedBy (d : Date) : Bool := decide (d.toDays ≤ notificationLimit.toDays)

/-- Art. 4(2): 31 March is in time. -/
theorem march_31_in_time : notifiedBy ⟨1995, 3, 31⟩ = true := by decide

/-- Art. 4(2): 1 April is late. -/
theorem april_1_late : notifiedBy ⟨1995, 4, 1⟩ = false := by decide

/-! ## Approval of national measures (Art. 5) -/

/-- Art. 5(2): measures may not enter into force before approval by the Commission. -/
def approved (approvedByCommission : Bool) : Bool := approvedByCommission

/-- Art. 5(3): after one month without observations the measures may be implemented. -/
def observationMonths : Nat := 1

/-- Art. 5(3): the end of that period, under Regulation 1182/71. -/
def observationDeadline (hol : List Date) (communication : Date) : Nat :=
  periodEnd hol communication (.months observationMonths)

/-- Art. 5(3): the period lasts at least one month. -/
theorem observationDeadline_ge (hol : List Date) (d : Date) :
    (d.addMonths 1).toDays ≤ observationDeadline hol d := by
  unfold observationDeadline observationMonths
  exact lastDay_le_periodEnd hol d (.months 1)

/-- Art. 5: measures may be implemented after approval or a silent month. -/
def mayImplement (approvedWithin observationMade monthElapsed : Bool) : Bool :=
  approvedWithin || (!observationMade && monthElapsed)

/-- Art. 5: with no approval and no elapsed month, no implementation. -/
theorem no_implementation : mayImplement false false false = false := by decide

/-- Art. 5: an observation within the month blocks the silent approval. -/
theorem observation_blocks : mayImplement false true true = false := by decide

/-- Art. 5: a month without observation allows implementation. -/
theorem silent_month_allows : mayImplement false false true = true := by decide

/-! ## Entry into force (Art. 6) -/

/-- Art. 6: entry into force on the same date as the Treaty of Accession. -/
def entryDate (accession : Date) : Date := accession

/-- Art. 6: the Regulation enters into force with the Treaty. -/
theorem entry_is_accession (d : Date) : entryDate d = d := rfl

end EuLaw.Agriculture.AccessionStocksAid
