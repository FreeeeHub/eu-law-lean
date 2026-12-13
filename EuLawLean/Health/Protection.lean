import EuLawLean.Time.Reg1182_71
import EuLawLean.Health.Regime

/-!
# Regulatory data protection, market protection and generic entry

* <https://eur-lex.europa.eu/eli/dir/2001/83/2025-01-01/eng>, 02001L0083-20250101
* <https://eur-lex.europa.eu/eli/dir/2026/2649/oj/eng>, 32026L2649 (prospective)
* <https://eur-lex.europa.eu/eli/reg/1971/1182/oj/eng>, Art. 3 for administrative periods

## Old law (applications for the reference product submitted before 24 December 2028)

Dir 2001/83 Art. 10(1) (as replaced by Directive 2004/27/EC) and Reg 726/2004 Art. 14(11),
the "8 + 2 + 1" formula:
* a generic (Art. 10(2)(b)) or biosimilar (Art. 10(4)) application may refer to the reference
  product's data once the reference product has been authorised "for not less than eight years"
  (data exclusivity);
* the generic "shall not be placed on the market until ten years have elapsed from the initial
  authorisation of the reference product" (market protection);
* the ten years become at most eleven if, during the first eight years, the holder obtains an
  authorisation for one or more new therapeutic indications bringing a significant clinical
  benefit in comparison with existing therapies (one year at most, however many indications).
Not modelled: the non-cumulative year for a new indication of a well-established substance
(Art. 10(5)) and for a change of classification (Art. 74a).

Global marketing authorisation (Dir 2001/83 Art. 6(1), second subparagraph; new Dir Art. 83(1),
last sentence): additional strengths, forms, routes, presentations, variations and extensions
belong to the same global MA, and protection runs from the initial MA (CJEU, C-629/15 P,
Novartis Europharm v Commission, 2017). The model takes that initial date as input.

Dir 2026/2649 Art. 222(2): in a Member State that has applied Art. 59 of the new Directive
(possible from 24 December 2027), the ten-year market protection of Art. 10(1), second
subparagraph, of Directive 2001/83 does not apply to a product authorised between
23 December 2026 and 24 December 2028 whose holder has not made it available and supplied it
continuously in that Member State as Art. 59 requires.

## New law (applications submitted from 24 December 2028)

Dir 2026/2649:
* Art. 83(1): regulatory data protection (RDP) of 8 years from the MA, or 9 years with a
  transferable data exclusivity voucher (Reg 2026/2648 Art. 41(2): 12 months more).
* Art. 83(2): regulatory market protection (RMP) of 1 year after the RDP.
* Art. 84(1): RMP + 12 months if (a) the product addresses an unmet medical need (Art. 85;
  for a conditional MA only if converted into a standard MA within four years), or, for a new
  active substance, (b) comparative trials and EU filing first (or within 90 days of the first
  filing outside the Union), (c) comparative trials and efficacy trials in more than one Member
  State, or (d) when comparative trials are not possible, trials in more than one Member State and
  EU filing first. One extension of 12 months whatever the number of grounds.
* Art. 84(2): RMP + 1 year for a new therapeutic indication with significant clinical benefit
  obtained during the RDP, granted once. Reg 2026/2648 Art. 74(2): not for orphan products whose
  market exclusivity was extended under Art. 74(1).
* Art. 84(3): cumulative RMP at most two years after the RDP, except with the Art. 84(2) year.
* Art. 86: 4 years of RDP for a repurposed product (not modelled).
Totals: 8 + 1 = 9 years in the base case (instead of 10), at most 8 + 3 = 11 years without a
voucher (as now), 12 with one. The brief's "8 + 2 + 1" applies only under the old regime.

Reg 2026/2648 Arts. 41 to 44 (apply from 23 December 2026): a voucher is granted for a priority
antimicrobial; used for another centrally authorised product only in the fifth or sixth year of
its RDP and only if its annual gross sales in the Union did not exceed EUR 490 000 000 in any of
the first four years after the MA (Art. 42(1)); valid five years (Art. 43(1)(b)); the scheme ends
on 24 December 2041 or after five vouchers (Art. 44).

Assumptions: years are counted with `Date.addMonths` from the date of the MA decision; the
generic may be placed on the market on the day on which the period ends (the anniversary).
Use the same half-open interval for a qualifying new indication. Authorisation dates
have day precision, so a separate qualifying decision on the initial day counts.
The alternative inclusive final day can be evaluated with `indicationWindow`.
-/

namespace EuLaw.Health.Protection

open EuLaw.Time EuLaw.Health

/-- The facts of a reference product that decide its protection. -/
structure Reference where
  /-- Date of the initial MA within the global MA. -/
  initialMA : Date
  /-- Date the MA application of the reference product was submitted (decides the regime). -/
  submitted : Date
  /-- Date of authorisation of a new therapeutic indication held to bring a significant clinical
      benefit (old Art. 10(1) fourth subparagraph; new Art. 84(2)). -/
  significantNewIndication : Option Date := none
  /-- New law, Art. 84(1): one of the grounds (a) to (d) is met. -/
  art84_1 : Bool := false
  /-- New law: a data exclusivity voucher was used for this product (Reg Art. 42). -/
  voucher : Bool := false
  /-- New law, Reg Art. 74(2): orphan market exclusivity was extended under Art. 74(1). -/
  orphanExclusivityExtended : Bool := false
  deriving Repr

/-- The regime of the reference product. -/
def Reference.regime (r : Reference) : Regime := regimeOf r.submitted

/-- Months of data protection: 96 (old Art. 10(1); new Art. 83(1)), +12 with a voucher (new). -/
def dataMonths (r : Reference) : Nat :=
  match r.regime with
  | .old => 96
  | .new => 96 + (if r.voucher then 12 else 0)

/-- End of data protection: from this date a generic application may refer to the data. -/
def dataEnd (r : Reference) : Date := r.initialMA.addMonths (dataMonths r)

/-- Art. 10(1), fourth subparagraph, of Directive 2001/83 and Art. 84(2) of
    Directive 2026/2649. The initial authorisation starts the period. Under the
    anniversary convention above, dataEnd is already outside it. The alternative
    lets the last anniversary count, still excluding pre-authorisation dates. -/
def indicationWindow (r : Reference) (includeAnniversary : Bool) : Bool :=
  match r.significantNewIndication with
  | none => false
  | some d => decide (r.initialMA ≤ d) &&
      (decide (d < dataEnd r) || (includeAnniversary && decide (d = dataEnd r)))

/-- Art. 10(1) and new Art. 84(2). Apply the same expiry convention as mayFileGeneric. -/
def indicationInTime (r : Reference) : Bool := indicationWindow r false

/-- Art. 10(1) and new Art. 84(2). Even an inclusive final anniversary cannot
    turn a pre-authorisation date into a qualifying extension. -/
theorem no_pregrant_extension (r : Reference) (d : Date) (inc : Bool)
    (hd : r.significantNewIndication = some d) (he : d < r.initialMA) :
    indicationWindow r inc = false := by
  have hn : ¬ r.initialMA ≤ d := Nat.not_le.mpr he
  simp [indicationWindow, hd, hn]

/-- Art. 10(1) and new Art. 84(2). The interpretations can disagree only on the
    anniversary itself, including when a voucher moves the date into the ninth year. -/
theorem different_only_on_anniversary (r : Reference)
    (h : indicationWindow r true ≠ indicationInTime r) :
    r.significantNewIndication = some (dataEnd r) := by
  cases hd : r.significantNewIndication with
  | none => simp [indicationWindow, indicationInTime, hd] at h
  | some d =>
    apply Classical.byContradiction
    intro hn
    have hne : d ≠ dataEnd r := fun he => hn (congrArg some he)
    simp [indicationWindow, indicationInTime, hd, hne] at h

/-! ## Cross-border confirmation under Directive 2001/83 -/

/-- Art. 10(1), third subparagraph. Where the product was not authorised in the
    filing State, the applicant names the other Member State where it is or was
    authorised. The separate one-month clock starts only at the authority's request.
    A supplied request date denotes receipt by that other competent authority. -/
structure CrossBorderFiling where
  authorisedInFilingState : Bool
  otherStateNamed : Bool
  requestReceived : Option Date
  deriving Repr

/-- Art. 10(1), third subparagraph. This checks only the applicant's indication of the
    reference Member State. A request by the authority is not a filing condition. -/
def CrossBorderFiling.identificationMet (f : CrossBorderFiling) : Bool :=
  f.authorisedInFilingState || f.otherStateNamed

/-- Art. 10(1), third subparagraph. Deadline for the required confirmation and
    accompanying particulars. The request, not the application date, triggers it.
    Use Art. 3 of Regulation 1182/71 and the responding authority's holidays. -/
def CrossBorderFiling.confirmationDue (f : CrossBorderFiling) (hol : List Date) : Option Date :=
  if f.authorisedInFilingState then none
  else f.requestReceived.map fun d => Reg1182_71.periodEndDate hol d (.months 1)

/-- Art. 10(1), third subparagraph. No deadline under this rule without a request,
    even where the applicant has identified the other Member State. -/
theorem no_request_no_clock (domestic named : Bool) (hol : List Date) :
    (CrossBorderFiling.mk domestic named none).confirmationDue hol = none := by
  cases domestic <;> rfl

/-- Art. 10(1), third subparagraph. An actual request gives rise to a deadline
    irrespective of earlier compliance with the naming duty. -/
theorem confirmation_independent_of_naming (domestic : Bool) (d : Date) (hol : List Date) :
    (CrossBorderFiling.mk domestic false (some d)).confirmationDue hol =
    (CrossBorderFiling.mk domestic true (some d)).confirmationDue hol := rfl

/-- New Art. 84(1)(a) to (d), from the facts. -/
structure Art84Grounds where
  unmetNeed : Bool := false
  /-- For a conditional MA: converted into a standard MA within four years. -/
  conditional : Bool := false
  convertedWithinFourYears : Bool := false
  newActiveSubstance : Bool := false
  comparator : Bool := false
  comparatorImpossible : Bool := false
  /-- Filed first in the Union, or within 90 days of the first filing outside the Union. -/
  filedFirstInEU : Bool := false
  multiMemberStateTrials : Bool := false
  deriving Repr

/-- Art. 84(1): whether the 12-month extension of the RMP is due. -/
def Art84Grounds.met (g : Art84Grounds) : Bool :=
  (g.unmetNeed && (!g.conditional || g.convertedWithinFourYears)) ||
  (g.newActiveSubstance &&
    ((g.comparator && g.filedFirstInEU) || (g.comparator && g.multiMemberStateTrials) ||
     (g.comparatorImpossible && g.multiMemberStateTrials && g.filedFirstInEU)))

/-- New law: months of regulatory market protection after the RDP (Art. 83(2), 84(1) to (3)). -/
def rmpMonths (r : Reference) : Nat :=
  min (12 + (if r.art84_1 then 12 else 0)) 24 +
    (if indicationInTime r && !r.orphanExclusivityExtended then 12 else 0)

/-- Months from the initial MA until the generic may be placed on the market. -/
def marketMonths (r : Reference) : Nat :=
  match r.regime with
  | .old => 120 + (if indicationInTime r then 12 else 0)
  | .new => dataMonths r + rmpMonths r

/-- End of market protection. -/
def marketEnd (r : Reference) : Date := r.initialMA.addMonths (marketMonths r)

/-- Dir 2026/2649 Art. 222(2): old-regime product authorised between 23 December 2026 and
    24 December 2028, in a Member State applying Art. 59, whose holder failed to supply: the
    ten-year market protection does not apply there; the generic may be placed on the market
    once authorised (after the data exclusivity). -/
def marketEndIn (r : Reference) (art59Failure : Bool) : Date :=
  if r.regime == .old && art59Failure && decide (packageInForce ≤ r.initialMA) &&
      decide (r.initialMA ≤ packageApplies)
  then dataEnd r else marketEnd r

/-- A generic or biosimilar application referring to the reference product may be submitted on
    `d` (data protection has expired). -/
def mayFileGeneric (r : Reference) (d : Date) : Bool := decide (dataEnd r ≤ d)

/-- A generic or biosimilar may be placed on the market on `d`. -/
def mayPlaceGeneric (r : Reference) (d : Date) : Bool := decide (marketEnd r ≤ d)

/-! ## Theorems -/

/-- Art. 84(3): the two-year cap on RMP without the Art. 84(2) year never bites: one year plus
    one Art. 84(1) extension is at most two years. -/
theorem rmp_cap_slack (r : Reference) :
    rmpMonths r = 12 + (if r.art84_1 then 12 else 0) +
      (if indicationInTime r && !r.orphanExclusivityExtended then 12 else 0) := by
  unfold rmpMonths; cases r.art84_1 <;> rfl

/-- Art. 84(3): RMP never exceeds three years (two years plus the Art. 84(2) year). -/
theorem rmp_le (r : Reference) : rmpMonths r ≤ 36 := by
  rw [rmp_cap_slack]; split <;> split <;> omega

/-- Data protection ends before market protection (in months). -/
theorem dataMonths_le_marketMonths (r : Reference) : dataMonths r ≤ marketMonths r := by
  unfold marketMonths dataMonths
  cases r.regime
  · simp only; split <;> omega
  · simp only; omega

/-- Old law: market protection lasts 10 or 11 years ("8 + 2 + 1"). -/
theorem old_bounds (r : Reference) (h : r.regime = .old) :
    120 ≤ marketMonths r ∧ marketMonths r ≤ 132 := by
  simp only [marketMonths, h]; split <;> omega

/-- New law: market entry of generics between 9 and 12 years after the MA, and at most 11 years
    without a voucher. -/
theorem new_bounds (r : Reference) (h : r.regime = .new) :
    108 ≤ marketMonths r ∧ marketMonths r ≤ 144 ∧
      (r.voucher = false → marketMonths r ≤ 132) := by
  have := rmp_le r
  have h12 : 12 ≤ rmpMonths r := by rw [rmp_cap_slack]; omega
  simp only [marketMonths, dataMonths, h]
  refine ⟨?_, ?_, ?_⟩
  · split <;> omega
  · split <;> omega
  · intro hv; simp [hv]; omega

/-- The base protection is one year shorter under the new law: 9 years against 10. -/
theorem base_shorter (t s₁ s₂ : Date) (h1 : regimeOf s₁ = .old) (h2 : regimeOf s₂ = .new) :
    marketMonths { initialMA := t, submitted := s₂ } + 12 =
      marketMonths { initialMA := t, submitted := s₁ } := by
  simp [marketMonths, Reference.regime, h1, h2, dataMonths, rmpMonths, indicationInTime,
    indicationWindow]

/-- A generic can be filed only after data protection, and placed on the market only after
    market protection; in particular never before the end of data protection. -/
theorem generic_not_before_protection (r : Reference) (hv : r.initialMA.Valid) (d : Date)
    (h : mayPlaceGeneric r d = true) : marketEnd r ≤ d ∧ dataEnd r ≤ d ∧ mayFileGeneric r d := by
  have hm : marketEnd r ≤ d := of_decide_eq_true h
  have hdm : dataEnd r ≤ marketEnd r :=
    addMonths_le_addMonths hv (dataMonths_le_marketMonths r)
  have hd : dataEnd r ≤ d := Nat.le_trans hdm hm
  exact ⟨hm, hd, decide_eq_true hd⟩

/-- Old law: a generic is never placed on the market before the tenth anniversary of the initial
    MA of the reference product. -/
theorem old_generic_ten_years (r : Reference) (hv : r.initialMA.Valid) (h : r.regime = .old)
    (d : Date) (hp : mayPlaceGeneric r d = true) : r.initialMA.addMonths 120 ≤ d :=
  Nat.le_trans (addMonths_le_addMonths hv (old_bounds r h).1) (of_decide_eq_true hp)

/-- Monotonicity: a later initial MA never brings generic entry forward. -/
theorem marketEnd_mono (r : Reference) (t : Date) (hv : r.initialMA.Valid) (ht : t.Valid)
    (h : r.initialMA ≤ t) (hm : marketMonths { r with initialMA := t } = marketMonths r) :
    marketEnd r ≤ marketEnd { r with initialMA := t } := by
  unfold marketEnd; rw [hm]; exact Date.addMonths_mono hv ht h _

/-- Counterexample to "the Art. 222(2) sanction can bite on any product": it never applies to a
    product authorised before the package entered into force. -/
theorem art222_not_retroactive (r : Reference) (h : r.initialMA < packageInForce) (b : Bool) :
    marketEndIn r b = marketEnd r := by
  unfold marketEndIn
  have : ¬ packageInForce ≤ r.initialMA := Nat.not_le.mpr h
  simp [this]

end EuLaw.Health.Protection
