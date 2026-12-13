import EuLawLean.Statistics.ESSPROSTransmission

/-!
# Commission Regulation (EU) No 110/2011: ESSPROS net social protection benefits

ELI: https://eur-lex.europa.eu/eli/reg/2011/110/oj/eng
OJ L 34, 9 February 2011, p. 29. In force. The text used on 13 December 2026 is CELEX
32011R0110, retrieved from CELLAR: CELLAR records no amending act and no consolidated version,
so the original text is the text in force.

The act implements Art. 7(2) of Regulation (EC) No 458/2007 (ESSPROS, modelled in
`EuLawLean/Statistics/ESSPROS.lean`) for the module on net social protection benefits: what a
Member State transmits (Annex I) and what its annual quality report contains, and when
(Annex II). It builds on the core system tables of Regulation (EC) No 1322/2007, modelled in
`EuLawLean/Statistics/ESSPROSTransmission.lean`: the schemes are those of its list of schemes
and the gross benefits are those of its quantitative table. Types reused: `Risk`,
`Expenditure`, `BenefitAmounts`, `Series`, `Measure`, `Source` (Regulation 458/2007) and
`SchemeEntry`, `serials`, `validSchemeList`, `Column`, `QuantitativeTable`, `Item`,
`requiredItems` (Regulation 1322/2007).

Commission Regulation (EU) No 263/2011 (https://eur-lex.europa.eu/eli/reg/2011/263/oj/eng),
adopted under Art. 7(3) of Regulation 458/2007, launched the full collection: first reference
year 2010, data for year N due by 31 December of year N + 2 (its Art. 1), and the definitions
of the restricted approach, of the two average rates and of residual fiscal benefits (its
Annex I). Regulation 110/2011 names the variables but gives no formula for connecting them, so
the formula of Regulation 263/2011, Annex I point 3.1, is used to check the transmitted cells;
Regulation 263/2011 itself is not modelled here.

## What is modelled

1. Art. 1 and recital 2: the three kinds of implementing measure this act lays down, and the
   procedure they follow, compared with those left to Regulation 263/2011.
2. Annex I point 1.1: average itemised tax rates (AITR) and social contribution rates (AISCR)
   for every cash benefit of the detailed classification and every listed scheme, together.
3. Annex I point 1.2: residual fiscal benefits by function (the eight risks of Art. 2(b) of
   Regulation 458/2007), in national currency, given only when not already accounted for in
   the rates.
4. Annex I point 1.3: net benefits for every benefit of the detailed classification (cash and
   in kind) and every listed scheme, with the all-schemes level reported and equal to the sum
   of the schemes, and each cell connected to the gross benefits of the core table and to the
   rates; exact arithmetic in basis points.
5. A validation function for a transmission, with the deadline and first reference year that
   Regulation 263/2011 fixes and `ESSPROS.lean` already encodes (`Series.net`).
6. Annex II point A: the quality criteria, those of Art. 12(1) of Regulation (EC) No 223/2009.
7. Annex II points B and C: the content of the annual quality report and its deadline,
   31 January of year N + 3, compared with the core quality report of Regulation 1322/2007.
8. Art. 2: entry into force.

## Assumptions

* Rates are in basis points of the gross benefit (Regulation 263/2011, Annex I points 3.2 and
  3.3 define them as levies divided by gross benefits). The act fixes no precision. A pair of
  rates adding up to more than 100% is rejected as inconsistent data, an input convention
  mirroring `BenefitAmounts.net`, not a rule of the act.
* A reported net cell is the exact value gross x (1 - AITR - AISCR) rounded to the unit of
  account, up or down; both roundings are accepted, since the act prescribes none.
* AITR and AISCR are required only for cash benefits with a positive gross amount in the core
  table: a rate is a quotient by the gross amount (Regulation 263/2011, Annex I points 3.2 and
  3.3). Rates given for benefits in kind are ignored, not rejected: Annex I point 1.1 confines
  the obligation to cash benefits but does not forbid more.
* Taxes and contributions are deducted from cash benefits only (Regulation 263/2011, Annex I
  point 3.1, "paid on cash social benefits"), so the net value of a benefit in kind equals its
  gross value.
* Annex I point 1.2 "to be provided only if they are not directly accounted for in AITR
  and/or AISCR" is read strictly, function by function: a residual fiscal benefit given for a
  function whose fiscal benefits the rates already reflect makes the transmission
  non-conforming, because it would be counted twice. Where they are not reflected, an absent
  figure counts as zero (the Member State has none).
* Annex I point 1.2 asks that each residual fiscal benefit be split by function. The model
  holds one figure per function, the sum of the shares of all residual fiscal benefits in that
  function; the detail by fiscal benefit is not represented.
* Residual fiscal benefits are given by function, net benefits by detailed benefit and scheme;
  the act does not say how the former reach the latter. They are added here at function level,
  across all schemes (`netByFunction`); no allocation to schemes or benefits is made.
* Every benefit item has a net figure for every listed scheme, a zero where the scheme pays
  none of it, as the core table of Regulation 1322/2007 has an amount in every cell; a blank
  cell (`none`) makes the transmission non-conforming.
* The gross benefits are the cells of the core quantitative table of the same reference year,
  which must itself be valid under Regulation 1322/2007. Amounts are in minor units of national
  currency, as in that table.
* A quality report is due for every reference year from 2010, the first year of full
  collection (Regulation 263/2011, Art. 1(3)). Annex II point C says only that reports are
  annual. Deadlines are calendar dates with no working-day adjustment, as in `ESSPROS.lean`.
* Annex II point B.2.2: the four indents (administrative data, survey, modelling, other) are
  read as the kinds of methodology used, at least one being given and "other" specified; each
  other indent of points B.2.3, B.3.1 and B.3.2 is a separate item the report must address.

## Not modelled

* The ESSPROS Manual (Annex I point 2), whose Appendix 1 gives the detailed classification of
  benefits: item codes and their class are inputs, as in `ESSPROSTransmission.lean`.
* "The format provided by the Commission" (Annex I point 1, Annex II point D): no format is
  given in the act, so none is checked.
* The free-text content of the quality report and any quality threshold: Annex II asks for
  descriptions, so a report is checked for the items it addresses, not for the quality of the
  data. The assessment Eurostat makes against the criteria of point A is not modelled.
* The revisions of previous years sent with the data and the dissemination rules, both in
  Regulation 263/2011, and the adaptations made by EEA Joint Committee decisions (CELLAR links
  Decisions 22011D0088, 22011D0107 and 22023D0641 to the act; they were not fetched).
-/

namespace EuLaw.Statistics.ESSPROS.NetBenefits

open EuLaw.Time EuLaw.Statistics.ESSPROS EuLaw.Statistics.EuropeanStatistics

/-! ## Entry into force and legal basis -/

/-- Art. 2: the twentieth day following publication in OJ L 34 of 9 February 2011. -/
def entryDate : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2011, 2, 9⟩ (some .twentiethDay)

/-- Regulation 263/2011, Art. 3: the twentieth day following publication in OJ L 71 of
    18 March 2011. Context only. -/
def launchEntryDate : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2011, 3, 18⟩ (some .twentiethDay)

/-- Art. 2: in force on Tuesday 1 March 2011, after Regulation 1322/2007 and five weeks before
    Regulation 263/2011 (7 April 2011), and well before the data for 2010, the first full
    reference year, were due (31 December 2012). -/
theorem entry_date :
    entryDate = ⟨2011, 3, 1⟩ ∧ entryDate.weekday = .tuesday ∧
      Transmission.entryDate < entryDate ∧ launchEntryDate = ⟨2011, 4, 7⟩ ∧
      entryDate < launchEntryDate ∧
      entryDate < Series.net.transmission Series.net.firstYear := by
  decide

/-- Art. 2: binding in its entirety and directly applicable from entry into force. -/
def inForceOn (d : Date) : Bool := decide (d.Valid ∧ entryDate ≤ d)

/-- Art. 1(1) and (2) and recital 2: the formats for transmission, the results to be
    transmitted and the quality criteria, the measures of Art. 7(2) of Regulation 458/2007. -/
def measures : List Measure := [.transmissionFormat, .results, .qualityCriteria]

/-- Art. 1, read with Regulation 458/2007, Arts. 5(2), 7(2), 7(3) and 8: the measures of this
    act follow the examination route, while the launch, the first full year, the definitions
    and the classification of the module, laid down by Regulation 263/2011, need the
    regulatory procedure with scrutiny. This is why the module rests on two acts. -/
theorem measures_by_examination :
    measures.all (fun m => m.route == .examination) = true ∧
      [Measure.launchNetModule, .firstFullYear, .definitions, .classification].all
        (fun m => m.route == .regulatoryWithScrutiny) = true := by
  decide

/-! ## The detailed classification (Annex I points 1.1 and 1.3) -/

/-- Annex I point 1.2 and Regulation 458/2007, Art. 2(b): the eight functions at the first
    level of classification. -/
def functions : List Risk :=
  [.sicknessOrHealthCare, .disability, .oldAge, .survivors, .familyOrChildren, .unemployment,
   .housing, .socialExclusionNEC]

/-- Annex I point 1.2: every function has its place in the split of residual fiscal benefits. -/
theorem mem_functions (f : Risk) : f ∈ functions := by cases f <;> decide

/-- Annex I point 1.2: eight distinct functions. -/
theorem functions_eight : functions.length = 8 ∧ functions.Nodup := by decide

/-- Annex I point 1.3: an item of the detailed classification (Appendix 1 to the ESSPROS Manual)
    is a social protection benefit. `classOf` gives the class of each item, as in
    `Transmission.QuantitativeTable.expenditure`. -/
def isBenefit (classOf : Nat → Option Expenditure) (i : Nat) : Bool :=
  match classOf i with
  | some (.benefit _ _ _) => true
  | _ => false

/-- Annex I point 1.1: an item is a cash benefit, periodic or lump sum. -/
def isCash (classOf : Nat → Option Expenditure) (i : Nat) : Bool :=
  match classOf i with
  | some (.benefit _ _ .inKind) => false
  | some (.benefit _ _ _) => true
  | _ => false

/-- Annex I points 1.2 and 1.3: the function of a benefit item. -/
def functionOf (classOf : Nat → Option Expenditure) (i : Nat) : Option Risk :=
  match classOf i with
  | some (.benefit r _ _) => some r
  | _ => none

/-- Annex I points 1.1 and 1.3: a cash item is a benefit item. -/
theorem isBenefit_of_isCash (classOf : Nat → Option Expenditure) (i : Nat)
    (h : isCash classOf i = true) : isBenefit classOf i = true := by
  unfold isCash at h
  unfold isBenefit
  split at h <;> simp_all

/-! ## Rates and the connection of net to gross benefits -/

/-- Annex I point 1.1 read with Regulation 263/2011, Annex I points 3.2 and 3.3: rates are in
    basis points of the gross benefit. -/
def rateScale : Nat := 10000

/-- Annex I point 1.1: the AITR and AISCR of one cash benefit in one scheme, in basis points. -/
structure Rates where
  aitr : Nat
  aiscr : Nat
  deriving DecidableEq, Repr

/-- Input convention: recipients cannot pay more than the whole benefit in taxes and
    contributions on it, so the two rates add up to at most 100%. -/
def Rates.consistent (r : Rates) : Bool := decide (r.aitr + r.aiscr ≤ rateScale)

/-- Annex I point 1.3 read with Regulation 263/2011, Annex I point 3.1: the first term of the
    restricted approach, gross x (1 - AITR - AISCR), multiplied by `rateScale` so that it is
    exact. -/
def scaledNet (gross : Nat) (r : Rates) : Nat := gross * (rateScale - r.aitr - r.aiscr)

/-- Annex I point 1.3: the same value rounded down to the unit of account. -/
def netOf (gross : Nat) (r : Rates) : Nat := scaledNet gross r / rateScale

/-- Annex I point 1.3 (assumption): a reported amount `n` matches an exact scaled amount when
    it is that amount rounded to the unit, up or down. -/
def roundsTo (scaled n : Nat) : Bool :=
  decide (n * rateScale < scaled + rateScale ∧ scaled < n * rateScale + rateScale)

/-- Annex I point 1.3: exactly two amounts are accepted, the value rounded down and the value
    rounded up, and they coincide when the exact value is a whole unit. -/
theorem roundsTo_iff (x n : Nat) :
    roundsTo x n = true ↔
      n = x / rateScale ∨ (x % rateScale ≠ 0 ∧ n = x / rateScale + 1) := by
  unfold roundsTo rateScale
  rw [decide_eq_true_iff]
  constructor <;> intro h <;> omega

/-- Annex I point 1.3: the value rounded down is always accepted, so every set of rates can be
    reported. -/
theorem netOf_rounds (g : Nat) (r : Rates) : roundsTo (scaledNet g r) (netOf g r) = true :=
  (roundsTo_iff _ _).mpr (Or.inl rfl)

/-- Regulation 263/2011, Annex I point 3.1: a higher tax or contribution rate never raises the
    net benefit. -/
theorem scaledNet_antitone (g : Nat) {r r' : Rates} (ha : r.aitr ≤ r'.aitr)
    (hc : r.aiscr ≤ r'.aiscr) : scaledNet g r' ≤ scaledNet g r :=
  Nat.mul_le_mul_left _ (by omega)

/-- Annex I point 1.3: without residual fiscal benefits a reported net cell never exceeds the
    gross benefit, whatever the rounding. -/
theorem rounded_le_gross (g n : Nat) (r : Rates) (hn : roundsTo (scaledNet g r) n = true) :
    n ≤ g := by
  have hle : scaledNet g r ≤ g * rateScale := Nat.mul_le_mul_left _ (by omega)
  simp only [roundsTo, decide_eq_true_eq] at hn
  generalize scaledNet g r = x at hle hn
  simp only [rateScale] at hle hn
  omega

/-- Annex I point 1.3: with both rates at zero, only the gross amount itself is accepted. -/
theorem zero_rates (g n : Nat) : roundsTo (scaledNet g ⟨0, 0⟩) n = true ↔ n = g := by
  have hx : scaledNet g ⟨0, 0⟩ = g * 10000 := rfl
  rw [roundsTo_iff, hx, rateScale]
  omega

/-- Annex I point 1.3, Regulation 263/2011, Annex I points 3.1 to 3.3, and Regulation 458/2007,
    Art. 2(f): when the rates are exactly the levies divided by the gross benefit, the rate
    formula gives the gross benefit less the levies, which is `BenefitAmounts.restricted` of
    `ESSPROS.lean` with no fiscal benefit, and no rounding is needed. -/
theorem exact_rates (g tax contr : Nat) (r : Rates) (hg : 0 < g)
    (ht : r.aitr * g = tax * rateScale) (hc : r.aiscr * g = contr * rateScale)
    (hl : tax + contr ≤ g) :
    scaledNet g r = (g - tax - contr) * rateScale ∧
      (⟨g, tax, contr, 0⟩ : BenefitAmounts).restricted 0 = some (netOf g r) := by
  have hsum : (r.aitr + r.aiscr) * g ≤ rateScale * g := by
    rw [Nat.add_mul, ht, hc, ← Nat.add_mul, Nat.mul_comm rateScale]
    exact Nat.mul_le_mul_right _ hl
  have hrs : r.aitr + r.aiscr ≤ rateScale := Nat.le_of_mul_le_mul_right hsum hg
  have hs : scaledNet g r = (g - tax - contr) * rateScale := by
    have e1 : rateScale - r.aitr - r.aiscr = rateScale - (r.aitr + r.aiscr) := by omega
    rw [scaledNet, e1, Nat.mul_sub, Nat.mul_add, Nat.mul_comm g r.aitr, Nat.mul_comm g r.aiscr,
      ht, hc, Nat.sub_mul, Nat.sub_mul, Nat.mul_comm g, Nat.sub_sub]
  refine ⟨hs, ?_⟩
  have hn : netOf g r = g - tax - contr := by
    rw [netOf, hs, rateScale, Nat.mul_div_cancel _ (by decide)]
  simp only [BenefitAmounts.restricted, BenefitAmounts.net, hn]
  simp [hg, hl]
  omega

/-! ## The transmission (Annex I point 1) -/

/-- Annex I points 1.1 to 1.3: one reference year's transmission. Items are those of the
    detailed classification and schemes are designated by their serial number in the list of
    schemes of Regulation 1322/2007. `none` is a figure not provided. -/
structure NetTransmission where
  year : Nat
  submitted : Date
  /-- Point 1.1: AITR and AISCR by cash benefit and scheme. -/
  rates : Nat → Nat → Option Rates
  /-- Point 1.2: whether the fiscal benefits of a function are already reflected in the
      rates. -/
  residualInRates : Risk → Bool
  /-- Point 1.2: residual fiscal benefits by function, in minor units. -/
  residual : Risk → Option Nat
  /-- Point 1.2, last sentence: residual fiscal benefits are in national currency. -/
  residualNationalCurrency : Bool
  /-- Point 1.3: net benefits by benefit and by scheme or for all schemes. -/
  net : Nat → Transmission.Column → Option Nat

/-- Annex I points 1.1 and 1.3: one cell. A cash benefit with a positive gross amount needs
    consistent rates and a net figure matching them; any other benefit (in kind, or without
    gross expenditure in that scheme) has a net figure equal to the gross. -/
def NetTransmission.cellOk (t : NetTransmission) (classOf : Nat → Option Expenditure)
    (gross : Transmission.QuantitativeTable) (i s : Nat) : Bool :=
  match t.net i (.scheme s) with
  | none => false
  | some n =>
    if isCash classOf i && decide (0 < gross.cell i s) then
      match t.rates i s with
      | some r => r.consistent && roundsTo (scaledNet (gross.cell i s) r) n
      | none => false
    else n == gross.cell i s

/-- Annex I point 1.3: the sum of the scheme cells of a benefit. -/
def NetTransmission.schemeSum (t : NetTransmission) (ss : List Transmission.SchemeEntry)
    (i : Nat) : Nat :=
  ((Transmission.serials ss).map (fun s => (t.net i (.scheme s)).getD 0)).sum

/-- Annex I point 1.3, second indent: the all-schemes level is reported, not computed by
    Eurostat as the total column of Regulation 1322/2007 is, and equals the sum of the schemes. -/
def NetTransmission.totalOk (t : NetTransmission) (ss : List Transmission.SchemeEntry)
    (i : Nat) : Bool :=
  t.net i .total == some (t.schemeSum ss i)

/-- Annex I point 1.2: national currency, and no residual fiscal benefit for a function whose
    fiscal benefits the rates already reflect. -/
def NetTransmission.residualOk (t : NetTransmission) : Bool :=
  t.residualNationalCurrency &&
    functions.all (fun f => !(t.residualInRates f && (t.residual f).isSome))

/-- Annex I point 1 with Regulation 263/2011, Art. 1 (through `Series.net`): a transmission
    conforms when it is on time for a reference year of full collection, rests on a valid
    list of schemes and a valid core table of the same year (the gross benefits of
    Regulation 1322/2007, Annex I), has every cell of every benefit item right, reports the
    all-schemes level and gives residual fiscal benefits as point 1.2 requires. -/
def NetTransmission.valid (t : NetTransmission) (ss : List Transmission.SchemeEntry)
    (items : List Nat) (classOf : Nat → Option Expenditure)
    (gross : Transmission.QuantitativeTable) : Bool :=
  Series.net.onTime t.year t.submitted && gross.year == t.year &&
    Transmission.validSchemeList ss && gross.valid ss items &&
    (items.filter (isBenefit classOf)).all (fun i =>
      (Transmission.serials ss).all (t.cellOk classOf gross i) && t.totalOk ss i) &&
    t.residualOk

/-- Annex I points 1.2 and 1.3 (assumption): the net benefits of a function across all
    schemes, with its residual fiscal benefits added only where the rates do not reflect them. -/
def NetTransmission.netByFunction (t : NetTransmission) (items : List Nat)
    (classOf : Nat → Option Expenditure) (f : Risk) : Nat :=
  ((items.filter (fun i => functionOf classOf i == some f)).map
    (fun i => (t.net i .total).getD 0)).sum +
    (if t.residualInRates f then 0 else (t.residual f).getD 0)

private theorem sum_map_le {α : Type} (l : List α) (f g : α → Nat)
    (h : ∀ x ∈ l, f x ≤ g x) : (l.map f).sum ≤ (l.map g).sum := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.map_cons, List.sum_cons]
    exact Nat.add_le_add (h a (by simp)) (ih fun x hx => h x (by simp [hx]))

/-- The cell conditions of a valid transmission, for a benefit item in the list. -/
private theorem valid_cell {t : NetTransmission} {ss : List Transmission.SchemeEntry}
    {items : List Nat} {classOf : Nat → Option Expenditure}
    {gross : Transmission.QuantitativeTable} (h : t.valid ss items classOf gross = true)
    {i : Nat} (hi : i ∈ items) (hb : isBenefit classOf i = true) :
    (∀ s ∈ Transmission.serials ss, t.cellOk classOf gross i s = true) ∧
      t.totalOk ss i = true := by
  simp only [NetTransmission.valid, Bool.and_eq_true, List.all_eq_true] at h
  have := h.1.2 i (List.mem_filter.mpr ⟨hi, hb⟩)
  exact ⟨this.1, this.2⟩

/-- Annex I point 1.3: a valid cell has a net figure no higher than the gross benefit of the
    core table. -/
theorem cellOk_le {t : NetTransmission} {classOf : Nat → Option Expenditure}
    {gross : Transmission.QuantitativeTable} {i s : Nat} (h : t.cellOk classOf gross i s = true) :
    ∃ n, t.net i (.scheme s) = some n ∧ n ≤ gross.cell i s := by
  unfold NetTransmission.cellOk at h
  split at h
  · contradiction
  · rename_i n hn
    refine ⟨n, hn, ?_⟩
    split at h
    · split at h
      · simp only [Bool.and_eq_true] at h
        exact rounded_le_gross _ _ _ h.2
      · contradiction
    · simp at h
      omega

/-- Annex I point 1.3 read with Regulation 263/2011, Annex I point 3.1: in a valid
    transmission the net value of a benefit in kind is its gross value, since taxes and
    contributions are deducted from cash benefits only. -/
theorem in_kind_net_eq_gross {t : NetTransmission} {ss : List Transmission.SchemeEntry}
    {items : List Nat} {classOf : Nat → Option Expenditure}
    {gross : Transmission.QuantitativeTable} (h : t.valid ss items classOf gross = true)
    {i : Nat} (hi : i ∈ items) {f : Risk} {m : Bool}
    (hk : classOf i = some (.benefit f m .inKind)) {s : Nat}
    (hs : s ∈ Transmission.serials ss) :
    t.net i (.scheme s) = some (gross.cell i s) := by
  have hb : isBenefit classOf i = true := by simp [isBenefit, hk]
  have hc : isCash classOf i = false := by simp [isCash, hk]
  have := (valid_cell h hi hb).1 s hs
  unfold NetTransmission.cellOk at this
  split at this
  · contradiction
  · rename_i n hn
    simp [hc] at this
    rw [hn, this]

/-- Annex I point 1.3: in a valid transmission the all-schemes net figure of a benefit is
    reported and never exceeds its gross total in the core table. -/
theorem total_le_gross {t : NetTransmission} {ss : List Transmission.SchemeEntry}
    {items : List Nat} {classOf : Nat → Option Expenditure}
    {gross : Transmission.QuantitativeTable} (h : t.valid ss items classOf gross = true)
    {i : Nat} (hi : i ∈ items) (hb : isBenefit classOf i = true) :
    ∃ n, t.net i .total = some n ∧ n ≤ gross.total ss i := by
  obtain ⟨hcells, htot⟩ := valid_cell h hi hb
  refine ⟨t.schemeSum ss i, by simpa [NetTransmission.totalOk] using htot, ?_⟩
  apply sum_map_le
  intro s hs
  obtain ⟨n, hn, hle⟩ := cellOk_le (hcells s hs)
  simp [hn, hle]

/-- Annex I point 1.3: a cash benefit paid by a scheme needs its rates; a cash benefit the
    scheme does not pay (zero gross) does not. -/
theorem missing_rates {t : NetTransmission} {classOf : Nat → Option Expenditure}
    {gross : Transmission.QuantitativeTable} {i s : Nat} (hc : isCash classOf i = true) :
    (0 < gross.cell i s → t.rates i s = none → t.cellOk classOf gross i s = false) ∧
      (gross.cell i s = 0 → t.net i (.scheme s) = some 0 →
        t.cellOk classOf gross i s = true) := by
  constructor
  · intro hg hr
    unfold NetTransmission.cellOk
    split
    · rfl
    · simp [hc, hg, hr]
  · intro hg hn
    simp [NetTransmission.cellOk, hn, hg]

/-- Annex I point 1.2: giving a residual fiscal benefit for a function whose fiscal benefits
    the rates already reflect defeats the transmission (no double counting). -/
theorem residual_in_rates {t : NetTransmission} (ss : List Transmission.SchemeEntry)
    (items : List Nat) (classOf : Nat → Option Expenditure)
    (gross : Transmission.QuantitativeTable) (f : Risk) (x : Nat)
    (hf : t.residualInRates f = true) (hx : t.residual f = some x) :
    t.valid ss items classOf gross = false := by
  apply Bool.eq_false_iff.mpr
  intro h
  simp only [NetTransmission.valid, NetTransmission.residualOk, Bool.and_eq_true,
    List.all_eq_true] at h
  have := h.2.2 f (mem_functions f)
  simp [hf, hx] at this

/-- Annex I point 1.3, second indent: leaving out the all-schemes level of a benefit defeats
    the transmission, even if every scheme cell is right. -/
theorem missing_total {t : NetTransmission} {ss : List Transmission.SchemeEntry}
    {items : List Nat} {classOf : Nat → Option Expenditure}
    {gross : Transmission.QuantitativeTable} {i : Nat} (hi : i ∈ items)
    (hb : isBenefit classOf i = true) (hn : t.net i .total = none) :
    t.valid ss items classOf gross = false := by
  apply Bool.eq_false_iff.mpr
  intro h
  have := (valid_cell h hi hb).2
  simp [NetTransmission.totalOk, hn] at this

/-- Annex I point 1.2: where the rates reflect the fiscal benefits of a function, the residual
    figure has no effect on the net benefits of that function. -/
theorem netByFunction_in_rates (t : NetTransmission) (items : List Nat)
    (classOf : Nat → Option Expenditure) (f : Risk) (x : Option Nat)
    (hf : t.residualInRates f = true) :
    NetTransmission.netByFunction { t with residual := fun g => if g = f then x else t.residual g }
      items classOf f = t.netByFunction items classOf f := by
  simp [NetTransmission.netByFunction, hf]

/-! ## Quality (Annex II) -/

/-- Annex II point A: the criteria of the annual quality assessment, in the order of the text. -/
def criteria : List QualityCriterion :=
  [.relevance, .accuracy, .timeliness, .punctuality, .accessibility, .clarity, .comparability,
   .coherence]

/-- Annex II point A: the criteria are exactly the eight of Art. 12(1) of Regulation 223/2009,
    to which the point refers. -/
theorem criteria_eq : criteria = QualityCriterion.all := rfl

/-- Annex II point B.2.3: the topics of the revision of statistics. -/
inductive Revision where
  | sourceChanges | methodChanges | conceptualAdjustments | finalStatistics | qualityReview
  | policy
  deriving DecidableEq, Repr

/-- Annex II point B.3.1: the topics of geographical comparability. -/
inductive Deviation where
  | incompleteCoverage | methodology | reasonsAndMethods | impact
  deriving DecidableEq, Repr

/-- Annex II point B.3.2: the topics of comparability over time. -/
inductive OverTime where
  | coverageCorrespondence | comparability
  deriving DecidableEq, Repr

/-- Annex II point B: the matters on which the report gives information. -/
inductive Item where
  /-- Point B.1.1: details of the data compiler. -/
  | contact
  /-- Point B.2.1: the types of source used. -/
  | sourceTypes
  /-- Point B.2.1: the schemes and functions covered by each type of source. -/
  | coverageBySource
  /-- Point B.2.1: problems of coverage which lead to estimation. -/
  | coverageProblems
  /-- Point B.2.2: methodologies and assumptions in the estimates. -/
  | estimationMethods
  /-- Point B.2.3. -/
  | revision (r : Revision)
  /-- Point B.3.1. -/
  | geographical (d : Deviation)
  /-- Point B.3.2. -/
  | overTime (c : OverTime)
  /-- Point B.4.1: the data dissemination policy. -/
  | disseminationPolicy
  /-- Point B.4.2: the metadata and methodology supplied to users. -/
  | metadata
  /-- Point B.5.1: how the information meets users' needs. -/
  | userNeeds
  deriving DecidableEq, Repr

/-- Annex II point B: every item, in the order of the text. -/
def requiredItems : List Item :=
  [.contact, .sourceTypes, .coverageBySource, .coverageProblems, .estimationMethods,
   .revision .sourceChanges, .revision .methodChanges, .revision .conceptualAdjustments,
   .revision .finalStatistics, .revision .qualityReview, .revision .policy,
   .geographical .incompleteCoverage, .geographical .methodology,
   .geographical .reasonsAndMethods, .geographical .impact,
   .overTime .coverageCorrespondence, .overTime .comparability,
   .disseminationPolicy, .metadata, .userNeeds]

/-- Annex II point B: twenty distinct items, and the list is complete. -/
theorem requiredItems_spec :
    requiredItems.length = 20 ∧ requiredItems.Nodup ∧ ∀ i : Item, i ∈ requiredItems := by
  refine ⟨by decide, by decide, fun i => ?_⟩
  cases i with
  | revision r => cases r <;> decide
  | geographical d => cases d <;> decide
  | overTime c => cases c <;> decide
  | _ => decide

/-- Annex II point B: the criterion under whose heading each item is listed. Contact details
    come under none. -/
def Item.criteria : Item → List QualityCriterion
  | .contact => []
  | .sourceTypes | .coverageBySource | .coverageProblems | .estimationMethods
  | .revision _ => [.accuracy]
  | .geographical _ | .overTime _ => [.comparability]
  | .disseminationPolicy | .metadata => [.accessibility, .clarity]
  | .userNeeds => [.relevance]

/-- Annex II points A and B: the report has headings for five of the eight criteria;
    timeliness, punctuality and coherence are assessed without any information asked from the
    Member State under those headings. -/
theorem criteria_without_item :
    [QualityCriterion.timeliness, .punctuality, .coherence].all
        (fun c => requiredItems.all (fun i => !(i.criteria.contains c))) = true ∧
      [QualityCriterion.relevance, .accuracy, .accessibility, .clarity, .comparability].all
        (fun c => requiredItems.any (fun i => i.criteria.contains c)) = true := by
  decide

/-- Annex II point B.2.3 and Regulation 1322/2007, Annex II point 1.1.1.3: the counterpart of
    each revision topic in the core quality report. -/
def Revision.coreItem : Revision → Option Transmission.Item
  | .sourceChanges => some .sourceChanges
  | .methodChanges => some .methodChanges
  | .conceptualAdjustments => some .conceptualRevisions
  | .finalStatistics => some .finalStatisticsRevisions
  | .qualityReview => some .qualityReviewRevisions
  | .policy => none

/-- Annex II point B.2.3: the revision topics are the five of the core quality report of
    Regulation 1322/2007 plus the description of the data revision policy, which the core
    report does not ask for. -/
theorem revision_topics (r : Revision) (cross : Bool) :
    (∀ x, r.coreItem = some x → x ∈ Transmission.requiredItems .core cross) ∧
      (r.coreItem = none ↔ r = .policy) := by
  cases r <;> cases cross <;> simp [Revision.coreItem] <;> decide

/-- Annex II point B.2.2: a kind of methodology used in the estimates. -/
inductive Method where
  | administrativeData | survey | modelling
  /-- "Other (specify)": whether it is specified. -/
  | other (specified : Bool)
  deriving DecidableEq, Repr

/-- Annex II point B.2.2: "other" must be specified. -/
def Method.ok : Method → Bool
  | .other s => s
  | _ => true

/-- Annex II point C, with Regulation 263/2011, Art. 1(3) for the first year (assumption): the
    report on year N is due by 31 January of year N + 3. -/
def qualityDeadline (n : Nat) : Option Date :=
  if Series.net.firstYear ≤ n then some ⟨n + 3, 1, 31⟩ else none

/-- Annex II point C: a quality report is due exactly for the years for which net data are. -/
theorem report_iff_data (n : Nat) :
    (qualityDeadline n).isSome = (Series.net.due n).isSome := by
  by_cases h : Series.net.firstYear ≤ n <;> simp [qualityDeadline, Series.due, h]

/-- Annex II point C, Regulation 263/2011, Art. 1(2), and Regulation 1322/2007, Annex II
    point 3.1: the net quality report is due one calendar month after the net data, which
    come after the core quality report (30 September of year N + 2). -/
theorem quality_timetable (n : Nat) :
    Transmission.endOfMonth (n + 2) 9 < Series.net.transmission n ∧
      Series.net.transmission n < ⟨n + 3, 1, 31⟩ ∧
      (Series.net.transmission n).addMonths 1 = ⟨n + 3, 1, 31⟩ := by
  have hm : ((n + 2) * 12 + (12 - 1) + 1) / 12 = n + 3 ∧
      ((n + 2) * 12 + (12 - 1) + 1) % 12 = 0 := by omega
  refine ⟨?_, ?_, ?_⟩
  · apply Date.toDays_lt_of_key_lt <;>
      simp [Series.transmission, yearEnd, Transmission.endOfMonth, Date.Valid, daysInMonth,
        Date.key] <;> omega
  · apply Date.toDays_lt_of_key_lt <;>
      simp [Series.transmission, yearEnd, Date.Valid, daysInMonth, Date.key] <;> omega
  · simp [Series.transmission, yearEnd, Date.addMonths, daysInMonth, hm]

/-- Annex II points B to D: one annual report on net benefits. `sources` are the types of
    source used (point B.2.1, Regulation 458/2007, Art. 6). -/
structure QualityReport where
  year : Nat
  submitted : Date
  items : List Item
  sources : List Source
  methods : List Method

/-- Annex II point C: a valid date no later than the deadline for that year. -/
def QualityReport.onTime (r : QualityReport) : Bool :=
  (qualityDeadline r.year).any (fun d => decide (r.submitted.Valid ∧ r.submitted ≤ d))

/-- Annex II points B and C: on time, every item addressed, at least one type of source and
    one kind of methodology, and "other" methodology specified. -/
def QualityReport.valid (r : QualityReport) : Bool :=
  r.onTime && requiredItems.all (fun i => decide (i ∈ r.items)) && !r.sources.isEmpty &&
    !r.methods.isEmpty && r.methods.all Method.ok

/-- Annex II point B: one item left out defeats the report. -/
theorem missing_item (r : QualityReport) (i : Item) (hm : i ∉ r.items) : r.valid = false := by
  apply Bool.eq_false_iff.mpr
  intro h
  simp only [QualityReport.valid, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at h
  exact hm (h.1.1.1.2 i (requiredItems_spec.2.2 i))

/-- Annex II point C: no report under this act for a year before 2010, and none accepted
    after 31 January of year N + 3. -/
theorem report_window (r : QualityReport)
    (h : r.year < 2010 ∨ (⟨r.year + 3, 1, 31⟩ : Date) < r.submitted) :
    r.valid = false := by
  rcases h with h | h
  · have hd : qualityDeadline r.year = none := by
      simp [qualityDeadline, Series.firstYear, Nat.not_le.mpr h]
    simp [QualityReport.valid, QualityReport.onTime, hd]
  · have hn : ¬ r.submitted ≤ ⟨r.year + 3, 1, 31⟩ := Nat.not_le.mpr h
    unfold QualityReport.valid QualityReport.onTime qualityDeadline
    split <;> simp [hn]

end EuLaw.Statistics.ESSPROS.NetBenefits
