import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Excise duties: alcohol (92/83/EEC, 92/84/EEC), energy (2003/96/EC), fiscal marking (95/60/EC)
# and the general arrangements (Directive (EU) 2020/262)

Law as it stands on 10 December 2026, checked against CELLAR:

* Council Directive 92/83/EEC of 19 October 1992 on the harmonization of the structures of excise
  duties on alcohol and alcoholic beverages (OJ L 316, 31.10.1992, p. 21), consolidated version
  01992L0083-20220101, i.e. as amended by Council Directive (EU) 2020/1151 of 29 July 2020
  (OJ L 256, 5.8.2020, p. 1), applicable from 1 January 2022 (Art. 2(1) of 2020/1151). In force.
  Its references to Directive 2008/118/EC are read as references to 2020/262 (Art. 56 of
  2020/262).
* Council Directive 92/84/EEC of 19 October 1992 on the approximation of the rates of excise duty
  on alcohol and alcoholic beverages (OJ L 316, 31.10.1992, p. 29). Never amended, no
  consolidated version. In force; Arts. 1, 3(2), 3(3) and 10 are spent (1993 and 1996 dates).
  No Commission proposal to revise it had been tabled by December 2026 (only a 2025 staff
  working document on the evaluation).
* Council Directive 2003/96/EC of 27 October 2003 restructuring the Community framework for the
  taxation of energy products and electricity (OJ L 283, 31.10.2003, p. 51), consolidated version
  02003L0096-20230110 (amended by 2004/74, 2004/75, CN updates 2018/552 and 2022/2521). In force.
  Art. 18 and Annexes II and III (transitional derogations, last dates 2012 to 2014) are spent.
  Pending: the recast proposal COM(2021) 563 final of 14 July 2021 (procedure 2021/0213(CNS),
  Fit for 55), which would index minima to energy content (EUR/GJ) and rank products by
  environmental performance; it still had no unanimity in the Council in 2026 (ECOFIN policy
  debate November 2025) and is not modelled. Art. 19 remains in active use: proposal
  COM(2026) 438 of 20 August 2026 for a Council implementing decision authorising Spain to tax
  petrol and diesel used as motor fuel below the Table A minima from 1 July to 30 September 2026
  (Middle East energy price crisis).
* Council Directive 95/60/EC of 27 November 1995 on fiscal marking of gas oils and kerosene
  (OJ L 291, 6.12.1995, p. 46). Never amended. In force. Its references to Directive 92/82/EEC
  are read as references to 2003/96 (Art. 30 of 2003/96 as amended by 2004/75) and to 92/12/EEC
  as references to 2020/262. The common marker ("Euromarker") is set by Commission Implementing
  Decision (EU) 2022/197 of 17 January 2022 (OJ L 31, 14.2.2022, p. 52): ACCUTRACE PLUS
  (butoxybenzene), replacing Solvent Yellow 124 after a transitional period ending on
  18 January 2024; review by 31 December 2028.
* Council Directive (EU) 2020/262 of 19 December 2019 laying down the general arrangements for
  excise duty (recast) (OJ L 58, 27.2.2020, p. 4), consolidated version 02020L0262-20220426 (as
  amended by Directive (EU) 2022/543, tax-free shops at the Coquelles Channel Tunnel terminal;
  corrigenda 2020 and 2023). Applies from 13 February 2023 (Arts. 55 and 57), when Directive
  2008/118/EC was repealed (Art. 56). Common partial loss thresholds (Art. 6(10)): Commission
  Delegated Regulation (EU) 2022/1636 sets 0 % for manufactured tobacco only (amended by
  2024/296 and 2026/50, which concern the EMCS messages); other goods follow national rules.

Units used throughout:
* alcoholic strength (% vol) and degrees Plato in tenths (12 % vol = 120, 0,5 % vol = 5);
* alcohol rates in thousandths of a euro (EUR 550 = 550 000, EUR 0,748 = 748), volumes in litres;
* energy rates in euro cents per Annex I unit (EUR 330 per 1 000 l = 33 000, EUR 0,15/GJ = 15);
* marker levels in hundredths of a milligram per litre.
Divisions round down (in favour of the taxpayer), which is documented at each function.
-/

namespace EuLaw.Tax.Excise

open EuLaw.Time

/-! ## Part 1: Directive 92/83/EEC, categories of alcoholic products -/

/-- The CN headings that matter for the categories of 92/83 (Art. 26: CN of 2018/1602). -/
inductive CNHeading where
  | h2203 | h2204 | h2205 | h2206 | h2207 | h2208 | other
  deriving DecidableEq, Repr

/-- A beverage as described for classification.
    `sparkling`: falls within the sparkling CN subheadings listed in Arts. 8(2) and 12(2)
    (2204 10, 2204 21 06 to 09, 2204 29 10, 2205, 2206 00 31/39) and has a mushroom stopper held by
    ties or an excess pressure of 3 bar or more. -/
structure Beverage where
  cn : CNHeading
  /-- Actual alcoholic strength by volume, in tenths of % vol. -/
  abv : Nat
  sparkling : Bool := false
  /-- The alcohol in the finished product is entirely of fermented origin. -/
  fermentedOnly : Bool := true
  /-- Produced with enrichment (relevant for wine of 15 to 18 % vol, Art. 8(1)). -/
  enriched : Bool := false
  /-- CN 2206 product that is a mixture of beer with non-alcoholic drinks (Art. 2). -/
  beerMix : Bool := false
  deriving DecidableEq, Repr

/-- The excise categories of Directive 92/83 (Sections I to V). -/
inductive Category where
  | beer | stillWine | sparklingWine | otherStillFermented | otherSparklingFermented
  | intermediate | ethylAlcohol | notCovered
  deriving DecidableEq, Repr

/-- CN 2204 or 2205 (wine headings). -/
def isWineHeading : CNHeading → Bool
  | .h2204 | .h2205 => true
  | _ => false

/-- CN 2204, 2205 or 2206 (fermented beverage headings). -/
def isFermentedHeading : CNHeading → Bool
  | .h2204 | .h2205 | .h2206 => true
  | _ => false

/-- Art. 2: beer is CN 2203, or a CN 2206 mixture of beer with non-alcoholic drinks, in either
    case above 0,5 % vol. -/
def isBeer (b : Beverage) : Bool :=
  (b.cn == .h2203 || (b.cn == .h2206 && b.beerMix)) && decide (5 < b.abv)

/-- Art. 8(1): still wine, CN 2204/2205, above 1,2 % and up to 15 % vol of entirely fermented
    origin, or above 15 % and up to 18 % vol without enrichment and of entirely fermented origin. -/
def isStillWine (b : Beverage) : Bool :=
  isWineHeading b.cn && !b.sparkling && b.fermentedOnly &&
    ((decide (12 < b.abv) && decide (b.abv ≤ 150)) ||
     (decide (150 < b.abv) && decide (b.abv ≤ 180) && !b.enriched))

/-- Art. 8(2): sparkling wine, above 1,2 % and up to 15 % vol, entirely of fermented origin. -/
def isSparklingWine (b : Beverage) : Bool :=
  isWineHeading b.cn && b.sparkling && b.fermentedOnly && decide (12 < b.abv) && decide (b.abv ≤ 150)

/-- Art. 12(1): other still fermented beverages: CN 2204/2205 not covered by Art. 8 and CN 2206
    (not beer), above 1,2 % and up to 10 % vol, or above 10 % and up to 15 % vol of entirely
    fermented origin. -/
def isOtherStillFermented (b : Beverage) : Bool :=
  isFermentedHeading b.cn && !isBeer b && !isStillWine b && !b.sparkling &&
    ((decide (12 < b.abv) && decide (b.abv ≤ 100)) ||
     (decide (100 < b.abv) && decide (b.abv ≤ 150) && b.fermentedOnly))

/-- Art. 12(2): other sparkling fermented beverages: above 1,2 % and up to 13 % vol, or above
    13 % and up to 15 % vol of entirely fermented origin. -/
def isOtherSparklingFermented (b : Beverage) : Bool :=
  isFermentedHeading b.cn && !isBeer b && !isSparklingWine b && b.sparkling &&
    ((decide (12 < b.abv) && decide (b.abv ≤ 130)) ||
     (decide (130 < b.abv) && decide (b.abv ≤ 150) && b.fermentedOnly))

/-- Art. 20: ethyl alcohol: CN 2207/2208 above 1,2 % vol, or CN 2204 to 2206 above 22 % vol.
    (The third indent, potable spirits contained in other products, is not modelled.) -/
def isEthylAlcohol (b : Beverage) : Bool :=
  ((b.cn == .h2207 || b.cn == .h2208) && decide (12 < b.abv)) ||
    (isFermentedHeading b.cn && decide (220 < b.abv))

/-- Classification under 92/83. Beer is tested first (Art. 2 has no upper strength limit), then
    Sections II to V in order; Art. 17(1) makes intermediate products a residual category of
    CN 2204 to 2206 above 1,2 % and up to 22 % vol. -/
def classify (b : Beverage) : Category :=
  if isBeer b then .beer
  else if isStillWine b then .stillWine
  else if isSparklingWine b then .sparklingWine
  else if isOtherStillFermented b then .otherStillFermented
  else if isOtherSparklingFermented b then .otherSparklingFermented
  else if isFermentedHeading b.cn && decide (12 < b.abv) && decide (b.abv ≤ 220) then .intermediate
  else if isEthylAlcohol b then .ethylAlcohol
  else .notCovered

/-- Art. 17(2): option of a Member State to treat as intermediate products other still fermented
    beverages above 5,5 % vol and other sparkling fermented beverages above 8,5 % vol that are not
    entirely of fermented origin. -/
def classifyWith (art17_2 : Bool) (b : Beverage) : Category :=
  match classify b with
  | .otherStillFermented =>
      if art17_2 && decide (55 < b.abv) && !b.fermentedOnly then .intermediate
      else .otherStillFermented
  | .otherSparklingFermented =>
      if art17_2 && decide (85 < b.abv) && !b.fermentedOnly then .intermediate
      else .otherSparklingFermented
  | c => c

/-- Art. 20, second indent: a wine-heading product above 22 % vol is always ethyl alcohol. -/
theorem wineHeading_over22_ethyl (b : Beverage) (hc : b.cn = .h2204 ∨ b.cn = .h2205)
    (h : 220 < b.abv) : classify b = .ethylAlcohol := by
  have h1 : ¬ b.abv ≤ 150 := by omega
  have h2 : ¬ b.abv ≤ 180 := by omega
  have h3 : ¬ b.abv ≤ 220 := by omega
  have h4 : ¬ b.abv ≤ 100 := by omega
  have h5 : ¬ b.abv ≤ 130 := by omega
  rcases hc with hc | hc <;>
    simp [classify, isBeer, isStillWine, isSparklingWine, isOtherStillFermented,
      isOtherSparklingFermented, isEthylAlcohol, isFermentedHeading, isWineHeading, hc, h, h1, h2,
      h3, h4, h5]

/-- Art. 2: CN 2203 at or below 0,5 % vol is not beer and is outside the alcohol directives. -/
theorem lowAlcoholBeer_notCovered (b : Beverage) (hc : b.cn = .h2203) (h : b.abv ≤ 5) :
    classify b = .notCovered := by
  have : ¬ 5 < b.abv := by omega
  simp [classify, isBeer, isStillWine, isSparklingWine, isOtherStillFermented,
    isOtherSparklingFermented, isEthylAlcohol, isFermentedHeading, isWineHeading, hc, this]

/-- Art. 2: every CN 2203 product above 0,5 % vol is beer, whatever its strength. -/
theorem h2203_beer (b : Beverage) (hc : b.cn = .h2203) (h : 5 < b.abv) :
    classify b = .beer := by
  simp [classify, isBeer, hc, h]

/-- Art. 17(2) only ever moves products into the intermediate category: it never changes a
    product classified otherwise into another category. -/
theorem classifyWith_cases (o : Bool) (b : Beverage) :
    classifyWith o b = classify b ∨ classifyWith o b = .intermediate := by
  unfold classifyWith
  split <;> (try split) <;> simp_all

/-! ## Part 2: Directive 92/84/EEC, minimum rates (thousandths of a euro) -/

/-- Art. 3(1): EUR 550 per hectolitre of pure alcohol. -/
def minSpiritsPerHlPA : Nat := 550000
/-- Art. 3(1), second subparagraph: the EUR 1 000 standstill threshold. -/
def standstillThreshold : Nat := 1000000
/-- Art. 4: EUR 45 per hectolitre of intermediate product. -/
def minIntermediatePerHl : Nat := 45000
/-- Art. 5: EUR 0 per hectolitre for still and for sparkling wine (and, by Art. 15 of 92/83, other
    fermented beverages). -/
def minWinePerHl : Nat := 0
/-- Art. 6: EUR 0,748 per hectolitre/degree Plato of finished product. -/
def minBeerPerHlPlato : Nat := 748
/-- Art. 6: EUR 1,87 per hectolitre/degree of alcohol of finished product. -/
def minBeerPerHlAbv : Nat := 1870

/-- Art. 3 of 92/83: the two bases for beer. -/
inductive BeerBase where
  | plato | alcohol
  deriving DecidableEq, Repr

/-- Minimum rate by category, per the unit of its base (per hl of pure alcohol for ethyl
    alcohol, per hl of product for wine and intermediate products, per hl/degree for beer). -/
def minimumRate : Category → BeerBase → Nat
  | .beer, .plato => minBeerPerHlPlato
  | .beer, .alcohol => minBeerPerHlAbv
  | .stillWine, _ | .sparklingWine, _ | .otherStillFermented, _
  | .otherSparklingFermented, _ => minWinePerHl
  | .intermediate, _ => minIntermediatePerHl
  | .ethylAlcohol, _ => minSpiritsPerHlPA
  | .notCovered, _ => 0

/-- Art. 3(1), second subparagraph: a change of the national rate on ethyl alcohol from `old` to
    `new` is lawful if `new` respects the minimum, a rate up to EUR 1 000 is not reduced, and a
    rate above EUR 1 000 is not reduced below EUR 1 000. -/
def spiritsRateChangeLawful (old new : Nat) : Bool :=
  decide (minSpiritsPerHlPA ≤ new) &&
    (if old ≤ standstillThreshold then decide (old ≤ new) else decide (standstillThreshold ≤ new))

/-- The standstill rule amounts to: the new rate is at least `min old 1000` (and at least 550). -/
theorem spiritsRateChangeLawful_iff (old new : Nat) :
    spiritsRateChangeLawful old new = true ↔
      550000 ≤ new ∧ min old 1000000 ≤ new := by
  unfold spiritsRateChangeLawful minSpiritsPerHlPA standstillThreshold
  by_cases h : old ≤ 1000000 <;> simp [h, Nat.min_def] <;> omega

/-- A rate increase is always lawful once the minimum is met. -/
theorem spiritsRateIncrease_lawful (old new : Nat) (h1 : 550000 ≤ new) (h2 : old ≤ new) :
    spiritsRateChangeLawful old new = true := by
  rw [spiritsRateChangeLawful_iff]
  exact ⟨h1, Nat.le_trans (Nat.min_le_left _ _) h2⟩

/-- Duty on ethyl alcohol (92/83 Art. 21: per hl of pure alcohol at 20 °C), in thousandths of a
    euro: `rate` per hl of pure alcohol, `litres` of product at `abv` tenths of % vol. Pure alcohol
    in hl is `litres * abv / 100 000`; rounded down. -/
def spiritsDuty (rate litres abv : Nat) : Nat := rate * litres * abv / 100000

/-- Duty on beer, in thousandths of a euro: `rate` per hl/degree (Plato or % vol), `litres` of
    finished product, `degree` in tenths. Rounded down. -/
def beerDuty (rate litres degree : Nat) : Nat := rate * litres * degree / 1000

/-- Duty per hl of product (wine, other fermented beverages, intermediate products). -/
def perHlDuty (rate litres : Nat) : Nat := rate * litres / 100

/-- Art. 3(2) of 92/83: Member States may ignore fractions of a degree. -/
def ignoreFractions (degreeTenths : Nat) : Nat := degreeTenths / 10 * 10

/-- Ignoring fractions never increases the duty and lowers the degree by less than one. -/
theorem ignoreFractions_le (d : Nat) : ignoreFractions d ≤ d ∧ d < ignoreFractions d + 10 := by
  unfold ignoreFractions; omega

/-- Duty is monotone in the rate. -/
theorem spiritsDuty_mono_rate {r₁ r₂ : Nat} (h : r₁ ≤ r₂) (l a : Nat) :
    spiritsDuty r₁ l a ≤ spiritsDuty r₂ l a := by
  unfold spiritsDuty
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ h))

/-- Duty on beer is monotone in the degree, so ignoring fractions never increases it. -/
theorem beerDuty_mono_degree (r l : Nat) {d₁ d₂ : Nat} (h : d₁ ≤ d₂) :
    beerDuty r l d₁ ≤ beerDuty r l d₂ := by
  unfold beerDuty
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-- A Plato category of Art. 3(2) of 92/83: beers from `lo` to `hi` degrees Plato (tenths) pay
    the same `ratePerHl`. -/
structure PlatoCategory where
  lo : Nat
  hi : Nat
  ratePerHl : Nat
  deriving DecidableEq, Repr

/-- Art. 3(2): a category spans no more than four degrees Plato, and its rate respects the
    minimum. Reading adopted: the per-hl rate is at least the minimum for the strongest beer of the
    category (`0,748 * hi`), so that every beer in it bears at least the minimum. -/
def PlatoCategory.lawful (c : PlatoCategory) : Bool :=
  decide (c.lo ≤ c.hi) && decide (c.hi - c.lo ≤ 40) && decide (minBeerPerHlPlato * c.hi ≤ 10 * c.ratePerHl)

/-- Every beer of a lawful category pays at least the minimum per hl/degree Plato. -/
theorem PlatoCategory.lawful_min (c : PlatoCategory) (h : c.lawful = true) {p : Nat}
    (hp : p ≤ c.hi) : minBeerPerHlPlato * p ≤ 10 * c.ratePerHl := by
  unfold PlatoCategory.lawful at h
  simp at h
  exact Nat.le_trans (Nat.mul_le_mul_left _ hp) h.2

/-- Art. 3(1), third subparagraph of 92/83 (2020/1151): ingredients added after fermentation count
    for the degree Plato, except that Member States which on 29 July 2020 did not count them may
    continue not to until 31 December 2030. -/
def mayIgnorePostFermentationIngredients (legacy : Bool) (d : Date) : Bool :=
  legacy && decide (d ≤ ⟨2030, 12, 31⟩)

/-! ### Reduced rates -/

/-- "Not set more than `pct` % below the standard national rate": `reduced ≥ (100 - pct) % of
    std`. -/
def notMoreThanBelow (pct std reduced : Nat) : Bool := decide ((100 - pct) * std ≤ 100 * reduced)

/-- The independent small producers of Arts. 4, 9a, 13a, 18a and 22 of 92/83. -/
inductive SmallProducerKind where
  | brewery | wine | otherFermented | intermediate | distillery
  deriving DecidableEq, Repr

/-- Production caps, in hl per year (hl of pure alcohol for distilleries):
    Art. 4 breweries 200 000 hl; Art. 9a wine 1 000 hl on average (Malta 20 000 hl);
    Art. 13a other fermented beverages 15 000 hl; Art. 18a intermediate products 250 hl;
    Art. 22(1) distilleries 10 hl of pure alcohol (20 hl where a Member State applied reduced rates
    to 10-20 hl on 1 January 1992). -/
def productionCap (k : SmallProducerKind) (malta grandfathered : Bool := false) : Nat :=
  match k with
  | .brewery => 200000
  | .wine => if malta then 20000 else 1000
  | .otherFermented => 15000
  | .intermediate => 250
  | .distillery => if grandfathered then 20 else 10

/-- A producer applying for a small-producer reduced rate. -/
structure Producer where
  legallyIndependent : Bool := true
  separatePremises : Bool := true
  underLicence : Bool := false
  /-- Annual production in hl (hl of pure alcohol for distilleries; average for wine). -/
  production : Nat
  deriving DecidableEq, Repr

/-- Independence: legally and economically independent, premises physically apart (not required
    for distilleries, Art. 22(2)), not operating under licence. -/
def Producer.independent (k : SmallProducerKind) (p : Producer) : Bool :=
  p.legallyIndependent && (k == .distillery || p.separatePremises) && !p.underLicence

/-- Eligibility for the small-producer reduced rate. -/
def smallProducerEligible (k : SmallProducerKind) (p : Producer)
    (malta grandfathered : Bool := false) : Bool :=
  p.independent k && decide (p.production ≤ productionCap k malta grandfathered)

/-- Cooperating small producers may be treated as one if their combined production does not exceed
    the cap (Arts. 4(2), 9a(2), 13a(4), 18a(3)). -/
def cooperationEligible (k : SmallProducerKind) (members : List Producer) (malta : Bool := false) :
    Bool :=
  members.all (·.independent k) && decide ((members.map (·.production)).sum ≤ productionCap k malta)

/-- The reduced rate of a small producer is lawful if not more than 50 % below the standard
    national rate (all five provisions; it may fall below the minimum for beer, intermediate
    products and spirits). -/
def smallProducerRateLawful (std reduced : Nat) : Bool := notMoreThanBelow 50 std reduced

/-- Eligibility is lost by growing: a producer above the cap is never eligible. -/
theorem smallProducer_cap (k : SmallProducerKind) (p : Producer) (m g : Bool)
    (h : productionCap k m g < p.production) : smallProducerEligible k p m g = false := by
  unfold smallProducerEligible
  have : ¬ p.production ≤ productionCap k m g := by omega
  simp [this]

/-- Producing less never removes eligibility. -/
theorem smallProducer_antitone (k : SmallProducerKind) (p : Producer) (m g : Bool) (q : Nat)
    (hq : q ≤ p.production) (h : smallProducerEligible k p m g = true) :
    smallProducerEligible k { p with production := q } m g = true := by
  unfold smallProducerEligible Producer.independent at *
  simp at *
  exact ⟨h.1, by omega⟩

/-- A brewery of 200 000 hl qualifies, one of 200 001 hl does not. -/
theorem brewery_threshold :
    smallProducerEligible .brewery { production := 200000 } = true ∧
    smallProducerEligible .brewery { production := 200001 } = false := by decide

/-- Art. 5(1) of 92/83 (2020/1151): reduced rates, which may fall below the minimum, for beer of
    at most 3,5 % vol. -/
def lowStrengthBeerReducible (abv : Nat) : Bool := decide (abv ≤ 35)

/-- Arts. 9(3) and 13(3): reduced rates for still and sparkling wine and other fermented
    beverages of at most 8,5 % vol. -/
def lowStrengthWineReducible (abv : Nat) : Bool := decide (abv ≤ 85)

/-- Art. 18(3): one reduced rate for intermediate products of at most 15 % vol, not more than 40 %
    below the standard rate and not below the standard rate on still wine and other still fermented
    beverages. -/
def intermediateReducedLawful (abv std reduced wineStd : Nat) : Bool :=
  decide (abv ≤ 150) && notMoreThanBelow 40 std reduced && decide (wineStd ≤ reduced)

/-- Art. 18(4): one reduced rate for intermediate products of Annex VII Part II to Reg 1308/2013
    (liqueur wines etc.): either not more than 50 % below the standard rate, or not below the
    minimum (EUR 45). -/
def intermediateAnnexVIILawful (std reduced : Nat) : Bool :=
  notMoreThanBelow 50 std reduced || decide (minIntermediatePerHl ≤ reduced)

/-- Art. 16(2): rates on intermediate products are never below those on still wine (Art. 8(1)) and
    other still fermented beverages (Art. 12(1)). -/
def intermediateAboveWine (intermediate stillWine otherStill : Nat) : Bool :=
  decide (stillWine ≤ intermediate) && decide (otherStill ≤ intermediate)

/-- Arts. 22(6) to (8) of 92/83: reduced rates for fruit spirits of households. -/
inductive FruitScheme where
  /-- Art. 22(6), Bulgaria, fruit growers' distilleries. -/
  | bulgaria
  /-- Art. 22(6a), Czechia and Poland. -/
  | czechiaPoland
  /-- Art. 22(7), Hungary, Romania and Slovakia. -/
  | hungaryRomaniaSlovakia
  /-- Art. 22(8), all Member States: own fruit, own consumption, exemption or reduced rate. -/
  | household
  deriving DecidableEq, Repr

/-- Litres of fruit spirits per producing household per year. -/
def fruitLitresCap : FruitScheme → Nat
  | .bulgaria | .czechiaPoland => 30
  | .hungaryRomaniaSlovakia | .household => 50

/-- The scheme's rate is lawful: at least 50 % of the standard rate for 22(6) to (7); exemption or
    any reduced rate for 22(8). -/
def fruitRateLawful (s : FruitScheme) (std reduced : Nat) : Bool :=
  match s with
  | .household => true
  | _ => decide (std ≤ 2 * reduced)

/-- A household's yearly quantity is within the scheme. -/
def fruitQuantityWithin (s : FruitScheme) (litres : Nat) : Bool := decide (litres ≤ fruitLitresCap s)

/-- Art. 22(8), last subparagraph: not in addition to 22(6), (6a) or (7); and Bulgaria, once it
    uses 22(6), no longer applies 22(8). Lawful combinations of schemes in one Member State. -/
def fruitSchemesCompatible (schemes : List FruitScheme) : Bool :=
  !(schemes.contains .household && schemes.any (· != .household))

/-- Art. 23(1): French traditional rum, at least 225 g volatile substances per hl of pure alcohol
    and at least 40 % vol; not more than 50 % below the standard rate. -/
def frenchRumLawful (volatileG abv std reduced : Nat) : Bool :=
  decide (225 ≤ volatileG) && decide (400 ≤ abv) && notMoreThanBelow 50 std reduced

/-- Art. 23(2)(b): Greek household fruit distillation (copper stills up to 130 l or earthen up to
    40 l, at most 8 days a year, at most 5 hl of pure alcohol): not more than 85 % below. -/
def greekHouseholdLawful (copper : Bool) (capacityL days hlPA std reduced : Nat) : Bool :=
  decide (capacityL ≤ (if copper then 130 else 40)) && decide (days ≤ 8) && decide (hlPA ≤ 5) &&
    notMoreThanBelow 85 std reduced

/-- 92/84 Art. 7: Greek Aegean islands (ethyl alcohol) and Madeira and the Azores (listed
    products): reduced rates not more than 50 % below the standard national rate. -/
def regionalReducedLawful (std reduced : Nat) : Bool := notMoreThanBelow 50 std reduced

/-- Wider margins are more permissive: a rate lawful at 40 % is lawful at 50 % and 85 %. -/
theorem notMoreThanBelow_mono {p q : Nat} (h : p ≤ q) (std r : Nat)
    (hr : notMoreThanBelow p std r = true) : notMoreThanBelow q std r = true := by
  unfold notMoreThanBelow at *
  simp at *
  exact Nat.le_trans (Nat.mul_le_mul_right _ (by omega)) hr

/-! ### Exemptions (Art. 27 of 92/83) -/

/-- Uses of alcohol relevant to Art. 27. -/
inductive AlcoholUse where
  /-- 27(1)(a): completely denatured alcohol (requirements notified and authorised). -/
  | completelyDenatured
  /-- 27(1)(b): denatured alcohol incorporated in a product not for human consumption, or used to
      clean the manufacturing equipment. -/
  | denaturedInManufacturing
  /-- 27(1)(c): production of vinegar (CN 2209). -/
  | vinegar
  /-- 27(1)(d): production of medicines (Directives 2001/82 and 2001/83). -/
  | medicines
  /-- 27(1)(e): flavours for foodstuffs and non-alcoholic beverages of at most 1,2 % vol
      (`finalAbv` in tenths). -/
  | flavours (finalAbv : Nat)
  /-- 27(1)(f): foodstuffs, `mlPAper100kg` millilitres of pure alcohol per 100 kg of product. -/
  | foodstuff (chocolate : Bool) (mlPAper100kg : Nat)
  /-- 27(2)(a) to (e): samples, research, hospitals and pharmacies, alcohol-free final products,
      components not subject to excise. -/
  | optionalListed
  /-- 27(2)(f): food supplements in unit packets of `ml` millilitres. -/
  | foodSupplement (ml : Nat)
  /-- Anything else. -/
  | other
  deriving DecidableEq, Repr

/-- Whether an exemption under Art. 27 is mandatory, optional or not available. -/
inductive ExemptionBasis where
  | mandatory | optional | none
  deriving DecidableEq, Repr

/-- Art. 27(1) and (2). Foodstuffs: at most 8,5 l of pure alcohol per 100 kg for chocolates and
    5 l for other products. Food supplements: unit packet of at most 0,15 l. -/
def exemptionBasis : AlcoholUse → ExemptionBasis
  | .completelyDenatured | .denaturedInManufacturing | .vinegar | .medicines => .mandatory
  | .flavours a => if a ≤ 12 then .mandatory else .none
  | .foodstuff choc ml => if ml ≤ (if choc then 8500 else 5000) then .mandatory else .none
  | .optionalListed => .optional
  | .foodSupplement ml => if ml ≤ 150 then .optional else .none
  | .other => .none

/-- Chocolates enjoy a higher alcohol limit than other foodstuffs. -/
theorem chocolate_limit_higher :
    exemptionBasis (.foodstuff true 7000) = .mandatory ∧
    exemptionBasis (.foodstuff false 7000) = .none := by decide

/-- Art. 27(3): the Commission asks for missing information within one month of receipt of a
    notification of new complete-denaturing requirements. -/
def denaturingQueryDeadline (receipt : Date) : Date := receipt.addMonths 1
/-- Art. 27(3): once complete, the notification is transmitted to the other Member States within
    one month. -/
def denaturingTransmissionDeadline (complete : Date) : Date := complete.addMonths 1
/-- Art. 27(5): a final decision on a refusal or withdrawal for abuse within four months of the
    transmission to the other Member States (examination procedure, Art. 28a(2)). -/
def abuseDecisionDeadline (transmission : Date) : Date := transmission.addMonths 4

/-- Art. 23a: annual small-producer certificates, from 1 January 2022 (2020/1151 Art. 2(1)). -/
def certificateFrom : Date := ⟨2022, 1, 1⟩

/-- Art. 28b: Commission report every five years, the first by 31 December 2024. -/
def reportDue (n : Nat) : Date := ⟨2024 + 5 * n, 12, 31⟩

/-! ### Currency conversion (92/84 Art. 9, 2003/96 Art. 13) -/

/-- 92/84 Art. 9(2) and 2003/96 Art. 13(2): a Member State outside the euro area may keep its
    national amount if the annual conversion would raise it by less than 5 % or less than EUR 5
    (converted), whichever is lower. Amounts in national minor units. -/
def mayKeepNationalAmount (current converted fiveEuro : Nat) : Bool :=
  decide (converted ≤ current) ||
    (decide (100 * (converted - current) < 5 * current) && decide (converted - current < fiveEuro))

/-- The rule bites on the lower of the two limits: an increase of EUR 5 or more always forces the
    adjustment, however large the amount. -/
theorem mayKeep_fiveEuro (c v f : Nat) (hv : c < v) (h : f ≤ v - c) :
    mayKeepNationalAmount c v f = false := by
  unfold mayKeepNationalAmount
  have h1 : ¬ v ≤ c := by omega
  have h2 : ¬ v - c < f := by omega
  simp [h1, h2]

/-! ## Part 3: Directive 2003/96/EC, energy taxation (euro cents per unit) -/

/-- The energy products with minimum levels in Annex I. -/
inductive EnergyProduct where
  | leadedPetrol | unleadedPetrol | gasOil | kerosene | lpg | naturalGas | heavyFuelOil
  | coalCoke | electricity
  deriving DecidableEq, Repr

/-- Annex I units. -/
inductive EnergyUnit where
  | per1000l | per1000kg | perGJ | perMWh
  deriving DecidableEq, Repr

/-- The unit of each product (Annex I; natural gas and coal per GJ gross calorific value). -/
def EnergyProduct.unit : EnergyProduct → EnergyUnit
  | .leadedPetrol | .unleadedPetrol | .gasOil | .kerosene => .per1000l
  | .lpg | .heavyFuelOil => .per1000kg
  | .naturalGas | .coalCoke => .perGJ
  | .electricity => .perMWh

/-- The use, which selects Table A (Art. 7), Table B (Art. 8) or Table C (Arts. 9 and 10). -/
inductive EnergyUse where
  /-- Motor fuel, Art. 7, Table A. -/
  | propellant
  /-- Motor fuel for Art. 8(2) purposes (agriculture, stationary motors, construction machinery,
      off-road vehicles), Table B. -/
  | industrialMotor
  /-- Heating fuel or electricity, business use (Art. 11). -/
  | heatingBusiness
  /-- Heating fuel or electricity, non-business use. -/
  | heatingNonBusiness
  deriving DecidableEq, Repr

/-- Annex I, Table A: from 1 January 2004 and from 1 January 2010 (gas oil and kerosene rise from
    EUR 302 to EUR 330 per 1 000 l). -/
def tableA (d : Date) : EnergyProduct → Option Nat
  | .leadedPetrol => some 42100
  | .unleadedPetrol => some 35900
  | .gasOil | .kerosene => some (if d < ⟨2010, 1, 1⟩ then 30200 else 33000)
  | .lpg => some 12500
  | .naturalGas => some 260
  | _ => none

/-- Annex I, Table B. -/
def tableB : EnergyProduct → Option Nat
  | .gasOil | .kerosene => some 2100
  | .lpg => some 4100
  | .naturalGas => some 30
  | _ => none

/-- Annex I, Table C (business, non-business). -/
def tableC (business : Bool) : EnergyProduct → Option Nat
  | .gasOil => some 2100
  | .heavyFuelOil => some 1500
  | .kerosene | .lpg => some 0
  | .naturalGas | .coalCoke => some (if business then 15 else 30)
  | .electricity => some (if business then 50 else 100)
  | _ => none

/-- The minimum level of taxation applicable on date `d` (none before 1 January 2004, Art. 28(2),
    or for a product without a level for that use; Art. 2(3) then taxes it at the rate of the
    equivalent product). -/
def minimumLevel (d : Date) (p : EnergyProduct) : EnergyUse → Option Nat
  | u => if d < ⟨2004, 1, 1⟩ then none else
    match u with
    | .propellant => tableA d p
    | .industrialMotor => tableB p
    | .heatingBusiness => tableC true p
    | .heatingNonBusiness => tableC false p

/-- An indirect tax levied on an energy product (Art. 4(2)). -/
structure IndirectTax where
  amount : Nat
  isVAT : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4(2): the level of taxation is the total of all indirect taxes except VAT calculated on
    the quantity at release for consumption. -/
def levelOfTaxation (taxes : List IndirectTax) : Nat :=
  ((taxes.filter (!·.isVAT)).map (·.amount)).sum

/-- Art. 4(1): the level of taxation is not less than the minimum. -/
def meetsMinimum (d : Date) (p : EnergyProduct) (u : EnergyUse) (level : Nat) : Bool :=
  match minimumLevel d p u with
  | some m => decide (m ≤ level)
  | none => true

/-- Table C: the non-business minimum is never lower than the business minimum. -/
theorem tableC_business_le (p : EnergyProduct) (m n : Nat) (hm : tableC true p = some m)
    (hn : tableC false p = some n) : m ≤ n := by
  cases p <;> simp [tableC] at hm hn <;> omega

/-- Table B (Art. 8 uses) is never above Table A (road fuel) for the same product. -/
theorem tableB_le_tableA (d : Date) (p : EnergyProduct) (a b : Nat) (ha : tableA d p = some a)
    (hb : tableB p = some b) : b ≤ a := by
  cases p <;> simp [tableA, tableB] at ha hb <;> subst hb <;> (try subst ha) <;>
    (try split) <;> omega

/-- Kerosene and LPG used for heating have a zero minimum. -/
theorem heating_kerosene_zero (b : Bool) : tableC b .kerosene = some 0 ∧ tableC b .lpg = some 0 :=
  ⟨rfl, rfl⟩

/-- VAT never counts towards the minimum level of taxation. -/
theorem levelOfTaxation_vat (taxes : List IndirectTax) (a : Nat) :
    levelOfTaxation (⟨a, true⟩ :: taxes) = levelOfTaxation taxes := by
  simp [levelOfTaxation]

/-! ### Commercial gas oil (Art. 7) -/

/-- The vehicle in which gas oil is used as propellant. -/
inductive Vehicle where
  /-- Goods vehicle with its maximum permissible gross laden weight in kg. -/
  | goods (mpglwKg : Nat)
  /-- Passenger vehicle of category M2 or M3 (regular or occasional service). -/
  | busM2M3
  | other
  deriving DecidableEq, Repr

/-- Art. 7(3): commercial gas oil used as propellant: goods vehicles of at least 7,5 t, or
    passenger vehicles of categories M2 and M3. -/
def commercialGasOil : Vehicle → Bool
  | .goods w => decide (7500 ≤ w)
  | .busM2M3 => true
  | .other => false

/-- Art. 7(2) and (4): a differentiated rate for commercial gas oil respects the Table A minimum
    and is not below the national level in force on 1 January 2003, unless the Member State has a
    road user charge system for goods vehicles and its 1 January 2003 level was at least twice the
    1 January 2004 minimum (EUR 604); the "broadly equivalent overall burden" condition of Art. 7(4)
    is an input. -/
def commercialRateLawful (d : Date) (rate national2003 : Nat) (roadCharge burdenEquivalent : Bool) :
    Bool :=
  meetsMinimum d .gasOil .propellant rate &&
    (decide (national2003 ≤ rate) ||
      (roadCharge && burdenEquivalent && decide (2 * 30200 ≤ national2003)))

/-! ### Exemptions and reductions (Arts. 14 to 17) -/

/-- Purposes relevant to Arts. 14 and 15. -/
inductive EnergyPurpose where
  /-- Art. 14(1)(a): energy products and electricity used to produce electricity. -/
  | electricityGeneration
  /-- Art. 14(1)(b): fuel for air navigation, other than private pleasure-flying. -/
  | airNavigation (privatePleasure : Bool)
  /-- Art. 14(1)(c): navigation in Union waters, including fishing, other than private pleasure
      craft. -/
  | unionWaters (privatePleasure : Bool)
  /-- Art. 15(1)(f): inland waterways, other than private pleasure craft. -/
  | inlandWaterways (privatePleasure : Bool)
  /-- Art. 15(1)(e): rail, metro, tram and trolley bus. -/
  | railTransport
  /-- Art. 15(1)(b): renewable electricity (solar, wind, wave, tidal, geothermal, hydro, biomass,
      coalmine methane, fuel cells). -/
  | renewableElectricity
  /-- Art. 15(1)(c), (d): combined heat and power. -/
  | combinedHeatPower
  /-- Art. 15(1)(h): electricity, natural gas, coal and solid fuels used by households and
      charities. -/
  | householdUse
  /-- Art. 15(3): agriculture, horticulture, pisciculture, forestry (down to zero). -/
  | agriculture
  /-- Art. 15(1)(a), (i) to (l): pilot projects, gas propellants, aircraft and ship development,
      dredging, CN 2705 for heating. -/
  | otherArt15
  | other
  deriving DecidableEq, Repr

/-- Arts. 14 and 15: mandatory exemption, optional exemption or reduction, or none. -/
def energyExemption : EnergyPurpose → ExemptionBasis
  | .electricityGeneration => .mandatory
  | .airNavigation p | .unionWaters p => if p then .none else .mandatory
  | .inlandWaterways p => if p then .none else .optional
  | .railTransport | .renewableElectricity | .combinedHeatPower | .householdUse | .agriculture
  | .otherArt15 => .optional
  | .other => .none

/-- Private pleasure-flying and pleasure craft never benefit from the mandatory exemptions. -/
theorem pleasure_not_exempt :
    energyExemption (.airNavigation true) = .none ∧ energyExemption (.unionWaters true) = .none := by
  decide

/-- Business figures for Art. 17(1)(a), all in the same currency unit. -/
structure Business where
  energyPurchases : Nat
  productionValue : Nat
  energyTax : Nat
  valueAdded : Nat
  deriving DecidableEq, Repr

/-- Art. 17(1)(a): energy-intensive business: energy purchases at least 3,0 % of the production
    value, or national energy tax at least 0,5 % of the value added. -/
def Business.energyIntensive (b : Business) : Bool :=
  decide (3 * b.productionValue ≤ 100 * b.energyPurchases) ||
    decide (5 * b.valueAdded ≤ 1000 * b.energyTax)

/-- Art. 17(2) to (4): with agreements, tradable permits or equivalent arrangements, the level
    applied to a business for heating, Art. 8(2)(b) and (c) uses and electricity may go down to
    zero for energy-intensive businesses and down to 50 % of the minimum for other businesses;
    otherwise the minimum applies (on average per business, Art. 17(1)). -/
def art17LevelLawful (minimum : Nat) (b : Business) (agreement : Bool) (level : Nat) : Bool :=
  decide (minimum ≤ level) ||
    (agreement && (b.energyIntensive || decide (minimum ≤ 2 * level)))

/-- An energy-intensive business under an agreement may be taxed at zero. -/
theorem energyIntensive_zero (m : Nat) (b : Business) (h : b.energyIntensive = true) :
    art17LevelLawful m b true 0 = true := by
  simp [art17LevelLawful, h]

/-- Without an agreement, Art. 17 gives no relief below the minimum. -/
theorem art17_needs_agreement (m : Nat) (b : Business) (l : Nat) (hl : l < m) :
    art17LevelLawful m b false l = false := by
  unfold art17LevelLawful
  have : ¬ m ≤ l := by omega
  simp [this]

/-- Art. 2(4)(b), fourth indent: electricity is outside the directive when it accounts for more
    than 50 % of the cost of a product. -/
def electricityOutOfScope (electricityCost productCost : Nat) : Bool :=
  decide (productCost < 2 * electricityCost)

/-- Art. 11(3): mixed business and non-business use is taxed in proportion; `business` units of
    `total` at `bRate`, the rest at `nRate`. Rounded down. -/
def mixedUseTax (total business bRate nRate : Nat) : Nat :=
  business * bRate + (total - business) * nRate

/-- Art. 16(2): the relief for biofuels cannot exceed the tax payable on the biofuel content
    (`rate` per 1 000 l, `bioLitres` of biofuel in the blend). -/
def biofuelReliefLawful (rate bioLitres relief : Nat) : Bool := decide (1000 * relief ≤ rate * bioLitres)

/-- Art. 16(5): a multiannual authorisation for biofuel relief lasts at most six consecutive years;
    Art. 19(2): a Council authorisation of further exemptions lasts at most six years. Both are
    renewable. -/
def maxAuthorisationYears : Nat := 6

/-- Art. 19(2): an authorisation from `start` to `finish` respects the six-year maximum. -/
def art19DurationLawful (start finish : Date) : Bool :=
  decide (start ≤ finish) && decide (finish < start.addMonths (12 * maxAuthorisationYears))

/-- Art. 19(1): the Commission proposes an authorisation, or explains its refusal, within three
    months of having all relevant information. -/
def art19CommissionDeadline (complete : Date) : Date := complete.addMonths 3

/-- Art. 24: fuel in the standard tanks of commercial vehicles and in special containers is not
    taxed again in another Member State. -/
def standardTankRelief (inStandardTank : Bool) : Bool := inStandardTank

/-! ## Part 4: Directive 95/60/EC, fiscal marking of gas oil and kerosene -/

/-- Art. 1(1): the common marker is required for gas oil and kerosene released for consumption and
    exempt from, or taxed below, the propellant rate (Arts. 7(1) and Table A), unless the Member
    State allows an exception on grounds of public health, safety or technical reasons under fiscal
    supervision (Art. 1(2)), or Ireland has opted out. -/
def markerRequired (released belowPropellantRate exception : Bool) : Bool :=
  released && belowPropellantRate && !exception

/-- The common fiscal markers of Implementing Decision 2022/197. -/
inductive Marker where
  | accutracePlus | solventYellow124
  deriving DecidableEq, Repr

/-- End of the transitional period of Art. 2 of 2022/197 (Solvent Yellow 124 still allowed). -/
def solventYellowEnd : Date := ⟨2024, 1, 18⟩

/-- Arts. 1 and 2 of 2022/197: ACCUTRACE PLUS at 12,5 to 18,75 mg/l; Solvent Yellow 124 at 6 to
    9 mg/l, only until 18 January 2024. Levels in hundredths of mg/l. -/
def markerLevelLawful (d : Date) : Marker → Nat → Bool
  | .accutracePlus, x => decide (1250 ≤ x) && decide (x ≤ 1875)
  | .solventYellow124, x => decide (d ≤ solventYellowEnd) && decide (600 ≤ x) && decide (x ≤ 900)

/-- Butoxybenzene content of an ACCUTRACE PLUS level (76 %: 12,5 mg/l ↔ 9,5 mg/l). -/
def butoxybenzene (accutrace : Nat) : Nat := accutrace * 76 / 100

/-- A lawful ACCUTRACE PLUS level corresponds to 9,5 to 14,25 mg/l of butoxybenzene, as stated in
    Art. 1 of 2022/197. -/
theorem butoxybenzene_range (d : Date) (x : Nat) (h : markerLevelLawful d .accutracePlus x = true) :
    950 ≤ butoxybenzene x ∧ butoxybenzene x ≤ 1425 := by
  simp [markerLevelLawful] at h
  unfold butoxybenzene
  omega

/-- After 18 January 2024 only ACCUTRACE PLUS can be used. -/
theorem solventYellow_expired (d : Date) (h : solventYellowEnd < d) (x : Nat) :
    markerLevelLawful d .solventYellow124 x = false := by
  have : ¬ d ≤ solventYellowEnd := fun h' => absurd (Nat.lt_of_lt_of_le h h') (Nat.lt_irrefl _)
  simp [markerLevelLawful, this]

/-- Art. 3: using marked oil as fuel in a road-going motor vehicle (or keeping it in its tank) is
    an offence unless the competent authority permits it in the specific case. -/
def markedOilRoadUseOffence (inRoadVehicle permitted : Bool) : Bool := inRoadVehicle && !permitted

/-- Art. 3 of 2022/197: review by 31 December 2028 at the latest. -/
def markerReviewDue : Date := ⟨2028, 12, 31⟩

/-! ## Part 5: Directive (EU) 2020/262, general arrangements -/

/-- Art. 55(1) and 57: application date, also the repeal date of 2008/118 (Art. 56). -/
def applicationDate : Date := ⟨2023, 2, 13⟩

/-- Art. 54: receipt under the 2008/118 formalities (Arts. 33 to 35) allowed until
    31 December 2023; Art. 21(5) notifications by other means than the computerised system until
    13 February 2024. -/
def oldReceiptEnd : Date := ⟨2023, 12, 31⟩
def exportNotificationEnd : Date := ⟨2024, 2, 13⟩

/-- Which general-arrangements directive governs on a date. -/
inductive GeneralArrangements where
  | dir2008_118 | dir2020_262
  deriving DecidableEq, Repr

def governing (d : Date) : GeneralArrangements :=
  if d < applicationDate then .dir2008_118 else .dir2020_262

/-- The excise goods (Art. 1(1)). -/
inductive ExciseGood where
  | energy | alcohol | tobacco
  deriving DecidableEq, Repr

/-- The events of Art. 6(3). -/
inductive Event where
  /-- (a) departure, including irregular, from a duty suspension arrangement. -/
  | departureFromSuspension
  /-- (b) holding outside a suspension arrangement; `dutyLevied`: duty already levied. -/
  | holdingOutside (dutyLevied : Bool)
  /-- (c) production or processing outside a suspension arrangement. -/
  | productionOutside
  /-- (d) importation; `placedUnderSuspension`: placed immediately under a suspension
      arrangement. -/
  | importation (placedUnderSuspension : Bool)
  /-- (d) irregular entry; `debtExtinguished`: customs debt extinguished under Art. 124(1)(e),
      (f), (g) or (k) UCC. -/
  | irregularEntry (debtExtinguished : Bool)
  deriving DecidableEq, Repr

/-- Art. 6(3): release for consumption, on which duty becomes chargeable (Art. 6(2)). -/
def isReleaseForConsumption : Event → Bool
  | .departureFromSuspension => true
  | .holdingOutside levied => !levied
  | .productionOutside => true
  | .importation susp => !susp
  | .irregularEntry ext => !ext

/-- Importing directly into a duty suspension arrangement does not release the goods. -/
theorem import_into_warehouse : isReleaseForConsumption (.importation true) = false := rfl

/-- Causes of a loss during a duty suspension movement. -/
inductive LossCause where
  /-- Art. 6(5): total destruction or irretrievable loss by unforeseeable circumstances, force
      majeure or authorised destruction. -/
  | excusedDestruction
  /-- Art. 6(7): partial loss due to the nature of the goods. -/
  | natureOfGoods
  /-- Any other loss (theft, leakage by negligence): an irregularity. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 6(10) and Delegated Regulation 2022/1636 Art. 1: common partial loss thresholds, in
    tenths of a percent: 0 % for manufactured tobacco; none yet for other goods (national rules). -/
def commonThreshold : ExciseGood → Option Nat
  | .tobacco => some 0
  | _ => none

/-- Arts. 6(5) to (8): quantity released for consumption out of `lost` units lost from a movement
    of `quantity` units. Excused destruction: nothing. Partial loss due to the nature of the goods:
    the part above the threshold (`threshold` in tenths of a percent of the quantity, rounded down),
    or all of it if the Member State has reasonable cause to suspect fraud or irregularity. Where
    there is no common threshold the national threshold is given as `threshold`. -/
def chargeableLoss (cause : LossCause) (quantity lost threshold : Nat) (suspicion : Bool) : Nat :=
  match cause with
  | .excusedDestruction => 0
  | .natureOfGoods => if suspicion then lost else lost - quantity * threshold / 1000
  | .other => lost

/-- The chargeable part of a loss never exceeds the loss. -/
theorem chargeableLoss_le (c : LossCause) (q l t : Nat) (s : Bool) : chargeableLoss c q l t s ≤ l := by
  unfold chargeableLoss
  split
  · exact Nat.zero_le _
  · split <;> omega
  · exact Nat.le_refl _

/-- Tobacco: with the 0 % threshold every partial loss is chargeable. -/
theorem tobacco_loss_chargeable (q l : Nat) (s : Bool) :
    chargeableLoss .natureOfGoods q l (((commonThreshold .tobacco).getD 0)) s = l := by
  simp [chargeableLoss, commonThreshold]

/-- Art. 9(1), (2) and (4): the Member State where an irregularity during a suspension movement
    releases the goods: where it occurred, else where it was detected, else (goods not arrived)
    the Member State of dispatch. -/
def irregularityState {α : Type} (occurred detected : Option α) (dispatch : α) : α :=
  (occurred.orElse fun _ => detected).getD dispatch

/-- Art. 9(4): evidence of the end of the movement, or of the place of the irregularity, can
    be provided within four months from the start of the movement. -/
def evidenceDeadline (start : Date) : Date := start.addMonths 4

/-- Arts. 9(5) and 46(2): the actual place of an irregularity can still be ascertained within
    three years (from the start of the movement, or the acquisition of duty-paid goods). -/
def reallocationDeadline (start : Date) : Date := start.addMonths 36

/-- Art. 9: if the place of occurrence is known, it prevails. -/
theorem irregularity_occurred {α : Type} (o : α) (d : Option α) (s : α) :
    irregularityState (some o) d s = o := rfl

/-- Art. 9(4): goods that never arrived and with no detected irregularity are released in the
    Member State of dispatch. -/
theorem irregularity_dispatch {α : Type} (s : α) : irregularityState none none s = s := rfl

/-! ### Movements under duty suspension (Chapter IV) -/

/-- Art. 16(1): destinations of a duty suspension movement. -/
inductive Destination where
  | taxWarehouse | registeredConsignee | exitFromUnion | exemptConsignee | externalTransit
  | directDelivery
  deriving DecidableEq, Repr

/-- Destinations for which the consignee must submit a report of receipt (Art. 24(1)); exports end
    with a report of export (Art. 25). -/
def needsReportOfReceipt : Destination → Bool
  | .taxWarehouse | .registeredConsignee | .exemptConsignee | .directDelivery => true
  | .exitFromUnion | .externalTransit => false

/-- `k` working days after day number `start` under the holidays `hol` (Reg 1182/71 working
    days). -/
def workingDaysAfter (hol : List Date) (start : Nat) : Nat → Nat
  | 0 => start
  | k + 1 => Reg1182_71.nextWorkingDay hol (workingDaysAfter hol start k + 1)

/-- `k` working days take at least `k` calendar days. -/
theorem le_workingDaysAfter (hol : List Date) (s k : Nat) : s + k ≤ workingDaysAfter hol s k := by
  induction k with
  | zero => exact Nat.le_refl _
  | succ k ih =>
    have := Reg1182_71.le_nextWorkingDay hol (workingDaysAfter hol s k + 1)
    show s + (k + 1) ≤ Reg1182_71.nextWorkingDay hol (workingDaysAfter hol s k + 1)
    omega

/-- Arts. 24(1) and 37(1): report of receipt no later than five working days after the end of the
    movement (holidays of the Member State of destination). Day number. -/
def receiptReportDeadline (hol : List Date) (endOfMovement : Date) : Nat :=
  workingDaysAfter hol endOfMovement.toDays 5

/-- The report deadline is never sooner than five calendar days. -/
theorem receiptReportDeadline_ge (hol : List Date) (e : Date) :
    e.toDays + 5 ≤ receiptReportDeadline hol e :=
  le_workingDaysAfter hol _ 5

/-- Art. 17: a guarantee covers suspension movements, except energy by fixed pipeline (17(2)); the
    Member State of dispatch may waive it for purely domestic movements and, with the agreement of
    the other Member States, for energy by sea (17(5)). -/
def guaranteeRequired (pipelineEnergy domestic seaEnergy waived : Bool) : Bool :=
  !pipelineEnergy && !(waived && (domestic || seaEnergy))

/-- Art. 20(1): a movement is under duty suspension only under cover of an e-AD (or the fallback
    document of Art. 26 when the computerised system is unavailable). -/
def underSuspension (eAD fallbackSystemDown : Bool) : Bool := eAD || fallbackSystemDown

/-! ### Duty-paid goods (Chapter V) -/

/-- The duty-paid situations of Chapter V. -/
inductive DutyPaid where
  /-- Art. 32: acquired by a private individual for own use and transported by them. -/
  | ownUse
  /-- Arts. 33 to 41: delivered for commercial purposes or used in another Member State. -/
  | commercial
  /-- Art. 44: distance selling to a person without independent economic activity. -/
  | distanceSale
  deriving DecidableEq, Repr

/-- Arts. 32(1), 33(1) and 44(1): the Member State that taxes the goods. -/
def taxingState {α : Type} (k : DutyPaid) (acquisition destination : α) : α :=
  match k with
  | .ownUse => acquisition
  | .commercial | .distanceSale => destination

/-- The person liable in the destination Member State. -/
inductive Liable where
  | none | certifiedConsignee | consignorOrTaxRepresentative
  deriving DecidableEq, Repr

/-- Art. 34(1) and 44(3). -/
def liableAtDestination : DutyPaid → Liable
  | .ownUse => .none
  | .commercial => .certifiedConsignee
  | .distanceSale => .consignorOrTaxRepresentative

/-- Arts. 37(4) and 44(5): the duty paid in the Member State of dispatch is reimbursed on request
    when the destination procedure has been followed (report of receipt; registration and
    guarantee). Own-use goods are only taxed once, at acquisition. -/
def dispatchDutyReimbursed (k : DutyPaid) (procedureFollowed : Bool) : Bool :=
  k != .ownUse && procedureFollowed

/-- No double taxation: in each case exactly one Member State taxes the goods, and if it is the
    destination, the dispatch duty is reimbursable. -/
theorem destination_or_reimbursed (k : DutyPaid) :
    k = .ownUse ∨ dispatchDutyReimbursed k true = true := by
  cases k <;> simp [dispatchDutyReimbursed]

/-- Art. 32(3): minimum guide levels for own use (evidence only). -/
structure GuideLevels where
  cigarettes : Nat
  cigarillos : Nat
  cigars : Nat
  smokingTobaccoG : Nat
  spiritsL : Nat
  intermediateL : Nat
  winesL : Nat
  sparklingWinesL : Nat
  beerL : Nat
  deriving DecidableEq, Repr

/-- Art. 32(3): 800 cigarettes, 400 cigarillos, 200 cigars, 1 kg smoking tobacco, 10 l spirits,
    20 l intermediate products, 90 l wine (of which at most 60 l sparkling), 110 l beer. -/
def minGuideLevels : GuideLevels := ⟨800, 400, 200, 1000, 10, 20, 90, 60, 110⟩

/-- National guide levels may not be lower than those of Art. 32(3). -/
def guideLevelsLawful (g : GuideLevels) : Bool :=
  let m := minGuideLevels
  decide (m.cigarettes ≤ g.cigarettes) && decide (m.cigarillos ≤ g.cigarillos) &&
    decide (m.cigars ≤ g.cigars) && decide (m.smokingTobaccoG ≤ g.smokingTobaccoG) &&
    decide (m.spiritsL ≤ g.spiritsL) && decide (m.intermediateL ≤ g.intermediateL) &&
    decide (m.winesL ≤ g.winesL) && decide (m.beerL ≤ g.beerL)

/-- Quantities carried are within the guide levels (a quantity above them is only evidence, Art.
    32(2)(e), never by itself proof of commercial purpose). -/
def withinGuideLevels (g q : GuideLevels) : Bool :=
  decide (q.cigarettes ≤ g.cigarettes) && decide (q.cigarillos ≤ g.cigarillos) &&
    decide (q.cigars ≤ g.cigars) && decide (q.smokingTobaccoG ≤ g.smokingTobaccoG) &&
    decide (q.spiritsL ≤ g.spiritsL) && decide (q.intermediateL ≤ g.intermediateL) &&
    decide (q.winesL ≤ g.winesL) && decide (q.sparklingWinesL ≤ g.sparklingWinesL) &&
    decide (q.beerL ≤ g.beerL)

/-- Art. 45: total destruction or irretrievable loss (excused) of duty-paid goods in transit: no
    duty in the transit Member State; partial loss due to the nature of the goods within the
    common threshold: none either. Same computation as Art. 6. -/
def dutyPaidChargeableLoss := chargeableLoss

/-- Art. 48(3): small wine producer, average production below 1 000 hl per wine year over at least
    three consecutive wine years (hl per year listed). -/
def smallWineProducer (years : List Nat) : Bool :=
  decide (3 ≤ years.length) && decide (years.sum < 1000 * years.length)

/-- Art. 11(1): exempt users (diplomatic, international organisations, armed forces of other
    Member States in CSDP or of NATO States, UK forces in Cyprus, agreements with third
    countries). -/
inductive ExemptUser where
  | diplomatic | internationalOrganisation | csdpForces | natoForces | ukForcesCyprus
  | thirdCountryAgreement | none
  deriving DecidableEq, Repr

def exemptUser : ExemptUser → Bool
  | .none => false
  | _ => true

/-- Art. 13: tax-free shop supplies are exempt for travellers by air or sea to a third country or
    third territory, and (Art. 13(1a), 2022/543) at the Coquelles Channel Tunnel terminal to
    passengers travelling to the United Kingdom. -/
def taxFreeShopExempt (airOrSeaToThird coquellesToUK : Bool) : Bool := airOrSeaToThird || coquellesToUK

/-- Art. 11 of 31992L0084: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art11Addressees : List String := ["Member States"]

/-- Art. 6 of 31995L0060: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art6Addressees : List String := ["Member States"]

/-! ### Art. 31 of 32003L0096: entry into force -/

/-- Art. 31 of 32003L0096: publication in the Official Journal on 31 October 2003. -/
def art31Publication : EuLaw.Time.Date := ⟨2003, 10, 31⟩

/-- Art. 31 of 32003L0096: entry into force on the day of its publication, that is 31 October 2003. -/
def art31EntryIntoForce : EuLaw.Time.Date := ⟨2003, 10, 31⟩

/-- Art. 32 of 32003L0096: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art32Addressees : List String := ["Member States"]

/-! ### Art. 28a of 31992L0083: committee procedure -/

/-- Art. 28a(1) of 31992L0083: the Commission is assisted by the “Committee on Excise Duty”, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art28aCommittee : String := "the “Committee on Excise Duty”"

/-- Art. 28a(2) of 31992L0083: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art28aExaminationProcedure : Bool := true

/-- Art. 28a(2) of 31992L0083: no provision that a missing opinion bars adoption. -/
def art28aNoOpinionBars : Bool := false

/-! ### Directive 95/60/EC: time of marking, national markers and transposition (Arts. 2, 4, 5) -/

/-- Art. 2(1): when the marker is added. -/
inductive MarkingMoment where
  /-- Before release for consumption, under fiscal supervision (the rule). -/
  | beforeRelease
  /-- Before leaving the tax warehouse of despatch, for direct deliveries from another Member
      State under suspension outside a tax warehouse (first indent). -/
  | beforeLeavingDespatchWarehouse
  /-- After release, in exceptional cases, for a Member State that adopted the measure before
      1 January 1996 and informed the Commission (second indent). -/
  | afterRelease
  /-- Denmark: up to the final retail sale, while under fiscal control (third indent). -/
  | atRetailSaleDenmark
  deriving DecidableEq, Repr

/-- Art. 2(1): whether the chosen moment is allowed. -/
def markingMomentAllowed (m : MarkingMoment) (fiscalSupervision directDeliveryUnderSuspension
    adoptedBefore1996 commissionInformed isDenmark : Bool) : Bool :=
  match m with
  | .beforeRelease => fiscalSupervision
  | .beforeLeavingDespatchWarehouse => directDeliveryUnderSuspension
  | .afterRelease => fiscalSupervision && adoptedBefore1996 && commissionInformed
  | .atRetailSaleDenmark => isDenmark && fiscalSupervision

/-- Art. 2(1), second indent: a reimbursement of the duty paid on release is possible only in
    the after-release case. -/
def reimbursementPossible (m : MarkingMoment) : Bool := m == .afterRelease

/-- Art. 2(2): the marker is established under the committee procedure of Art. 24 of
    Directive 92/12/EEC (now the procedure under Directive 2020/262); today Implementing Decision
    (EU) 2022/197. -/
def markerAct : String := "Commission Implementing Decision (EU) 2022/197"

/-- Art. 4: a Member State may add a national marker or colour; nobody may add any other marker
    or colour than those of Union or national law. -/
def additionalMarkerLawful (providedByUnionLaw providedByNationalLaw : Bool) : Bool :=
  providedByUnionLaw || providedByNationalLaw

/-- Art. 5(1): transposition on the entry into force of the provisions adopted under Art. 2,
    with a reference to the Directive; Art. 5(2): communication of the texts. -/
def art5Compliant (inForceWhenMarkerAdopted referenceMade textsCommunicated : Bool) : Bool :=
  inForceWhenMarkerAdopted && referenceMade && textsCommunicated

/-- Art. 2(1): the Danish route is for Denmark only. -/
theorem retail_only_denmark (a b c d : Bool) :
    markingMomentAllowed .atRetailSaleDenmark a b c d false = false := by
  simp [markingMomentAllowed]

end EuLaw.Tax.Excise
