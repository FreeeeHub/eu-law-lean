import EuLawLean.Time.Calendar

/-!
# Radioactive contamination of food, feed and drinking water; food irradiation

Four acts, texts retrieved from CELLAR on 11 December 2026:

* Council Regulation (Euratom) 2016/52 of 15 January 2016 laying down maximum permitted levels
  of radioactive contamination of food and feed following a nuclear accident or any other case
  of radiological emergency, OJ L 13, 20.1.2016, p. 2,
  <https://eur-lex.europa.eu/eli/reg/2016/52/oj>.
* Council Regulation (EEC) No 2219/89 of 18 July 1989 on the special conditions for exporting
  foodstuffs and feedingstuffs following a nuclear accident or any other case of radiological
  emergency, OJ L 211, 22.7.1989, p. 4, <https://eur-lex.europa.eu/eli/reg/1989/2219/oj>.
* Council Directive 2013/51/Euratom of 22 October 2013 laying down requirements for the
  protection of the health of the general public with regard to radioactive substances in
  water intended for human consumption, OJ L 296, 7.11.2013, p. 12,
  <https://eur-lex.europa.eu/eli/dir/2013/51/oj>.
* Directive 1999/3/EC of the European Parliament and of the Council of 22 February 1999 on the
  establishment of a Community list of foods and food ingredients treated with ionising
  radiation, OJ L 66, 13.3.1999, p. 24, <https://eur-lex.europa.eu/eli/dir/1999/3/oj>.

## Legal status on 11 December 2026 (CELLAR SPARQL query of that date)

* Reg. 2016/52: in force since 9 February 2016 (Art. 8), never amended, no consolidated version
  of its own. It repealed Reg. (Euratom) No 3954/87 and Commission Regs. 944/89 and 770/90
  (Art. 7). No implementing Regulation under its Art. 3 has been adopted so far (CELLAR lists
  no act based on it); the Fukushima and Chernobyl import measures rest on other bases.
* Reg. 2219/89: in force, never amended. Correction to the task brief: it is a Council
  Regulation (EEC), based on Art. 113 EEC (now Art. 207 TFEU), not a Euratom regulation. Its
  reference to "Articles 2 and 3 of Regulation (Euratom) No 3954/87" now reads as a reference
  to the maximum permitted levels rendered applicable under Art. 3 of Reg. 2016/52 (Art. 7,
  second paragraph, and Annex IV of 2016/52). Not spent: it bites whenever 2016/52 is triggered.
* Dir. 2013/51: in force since 27 November 2013 (Art. 9), never amended; two corrigenda
  (Dutch, 2015; Latvian and Romanian, 2016) leave the English text unchanged. Upheld against
  the Parliament's legal-basis challenge in Case C-48/14 Parliament v Council
  (EU:C:2015:91). The reference to Directive 96/29/Euratom (Art. 4; Annex III, point 2) now
  runs to Directive 2013/59/Euratom (Art. 107 of 2013/59).
* Dir. 1999/3: in force since 20 March 1999 (Art. 5), never amended; the corrigendum of
  7 January 2026 concerns other language versions only. The "initial positive list" was never
  completed: dried aromatic herbs, spices and vegetable seasonings remain the only category.
* Pending: no proposal to amend any of the four acts.

## Correction to the task brief

Art. 3(2) of Reg. 2016/52 does not set a review "within 3 months": it caps the duration of the
first implementing Regulation after an accident at 3 months and requires periodic review.

## Units, arithmetic and assumptions

* Food and feed activities in Bq/kg (natural numbers); water activities in mBq/l so that the
  screening levels 0.1 and 1.0 Bq/l and the derived concentrations are exact; doses in uSv
  (0.10 mSv = 100 uSv); daily water volumes in litres (the population alternative of Annex II,
  Note 2, uses 200 l per person per day).
* Reg. 2016/52 groups are taken as exclusive: a nuclide of a named group (strontium, iodine,
  alpha-emitting plutonium and transplutonium) is not also counted in the group "all other
  nuclides of half-life greater than 10 days". Beta-emitting plutonium (Pu-241) falls in the
  latter. Half-lives in hours; "greater than 10 days" is more than 240 hours.
* "Duration shall not exceed 3 months" (Art. 3(2) of 2016/52): the last day of application is
  before the same calendar day three months after the first day.
* Annex III, point 2 of 2013/51: the sum of observed over derived concentrations is compared
  with 1 exactly, by cross-multiplication.
* "Exceeds" is strict throughout; "less than" is strict. Where the text uses both, a value
  exactly at the threshold triggers neither consequence (proved below for gross alpha).

Not modelled: the RASFF notification channel beyond naming it (the committee procedure and the
report of Arts. 5 and 6 of 2016/52 are modelled in `MaxLevels` at the end); the CN codes of Annex II of 2016/52
(only their nature, minor food, is an input); the framework Directive 1999/2/EC on irradiation
(facility approval, labelling), which is a separate act.
-/

namespace EuLaw.Nuclear.FoodWater

open EuLaw.Time

/-! ## Regulation (Euratom) 2016/52: maximum permitted levels after a nuclear accident -/

namespace MaxLevels

/-- Publication in the OJ: 20 January 2016. -/
def publication : Date := ⟨2016, 1, 20⟩

/-- Art. 8: entry into force on the twentieth day following publication: 9 February 2016. -/
def entryIntoForce : Date := publication.addDays 20

/-- The food groups of Annex I (footnotes 2 to 5). -/
inductive FoodGroup where
  /-- Infant food: food for the first 12 months of life, labelled as such (footnote 2). -/
  | infant
  /-- Dairy produce: CN codes 0401 and 0402 except 0402 29 11 (footnote 3). -/
  | dairy
  /-- Other food except minor food (footnote 4). -/
  | other
  /-- Liquid food: CN heading 2009 and Chapter 22 (footnote 5). -/
  | liquid
  deriving DecidableEq, Repr

/-- Art. 1: food of an Annex I group, or minor food (Art. 2(2), Annex II, point 1). -/
inductive Category where
  | food (g : FoodGroup)
  | minorFood
  deriving DecidableEq, Repr

/-- Annex III: feed by target animal. -/
inductive FeedAnimal where
  | pigs
  | poultryLambsCalves
  | other
  deriving DecidableEq, Repr

/-- Annex I and II: the four isotope groups. -/
inductive IsotopeGroup where
  /-- Sum of isotopes of strontium, notably Sr-90. -/
  | strontium
  /-- Sum of isotopes of iodine, notably I-131. -/
  | iodine
  /-- Sum of alpha-emitting isotopes of plutonium and transplutonium elements, notably Pu-239
      and Am-241. -/
  | alphaPuTransPu
  /-- Sum of all other nuclides of half-life greater than 10 days, notably Cs-134 and Cs-137;
      carbon-14, tritium and potassium-40 excluded (Annex I, footnote 6). -/
  | otherLongLived
  deriving DecidableEq, Repr

/-- The four groups, for checking every group. -/
def allGroups : List IsotopeGroup := [.strontium, .iodine, .alphaPuTransPu, .otherLongLived]

/-- Annex I: maximum permitted levels for food, Bq/kg. -/
def annexI : FoodGroup → IsotopeGroup → Nat
  | .infant, .strontium => 75
  | .dairy, .strontium => 125
  | .other, .strontium => 750
  | .liquid, .strontium => 125
  | .infant, .iodine => 150
  | .dairy, .iodine => 500
  | .other, .iodine => 2000
  | .liquid, .iodine => 500
  | .infant, .alphaPuTransPu => 1
  | .dairy, .alphaPuTransPu => 20
  | .other, .alphaPuTransPu => 80
  | .liquid, .alphaPuTransPu => 20
  | .infant, .otherLongLived => 400
  | .dairy, .otherLongLived => 1000
  | .other, .otherLongLived => 1250
  | .liquid, .otherLongLived => 1000

/-- Annex II, point 2: maximum permitted levels for minor food, Bq/kg. -/
def annexII : IsotopeGroup → Nat
  | .strontium => 7500
  | .iodine => 20000
  | .alphaPuTransPu => 800
  | .otherLongLived => 12500

/-- Annex III: maximum permitted level for the sum of Cs-134 and Cs-137 in feed as ready for
    consumption, Bq/kg. -/
def annexIII : FeedAnimal → Nat
  | .pigs => 1250
  | .poultryLambsCalves => 2500
  | .other => 5000

/-- The annex ceiling for a food category (Annexes I and II). -/
def annexLevel : Category → IsotopeGroup → Nat
  | .food g => annexI g
  | .minorFood => annexII

/-- Infant food has the strictest level in every isotope group, for every category. -/
theorem infant_strictest (c : Category) (g : IsotopeGroup) :
    annexI .infant g ≤ annexLevel c g := by
  cases c with
  | food f => cases f <;> cases g <;> decide
  | minorFood => cases g <;> decide

/-- Liquid food has exactly the levels of dairy produce (Annex I). -/
theorem liquid_eq_dairy (g : IsotopeGroup) : annexI .liquid g = annexI .dairy g := by
  cases g <;> rfl

/-- Among the Annex I groups, "other food" has the highest level in every isotope group. -/
theorem other_food_highest (f : FoodGroup) (g : IsotopeGroup) : annexI f g ≤ annexI .other g := by
  cases f <;> cases g <;> decide

/-- Minor food levels are exactly ten times those of other food (Annex II, point 2, against
    Annex I): the marginal dietary contribution of minor food allows a tenfold margin. -/
theorem minor_eq_ten_times_other (g : IsotopeGroup) : annexII g = 10 * annexI .other g := by
  cases g <;> rfl

/-- Feed levels double from pigs to poultry, lambs and calves, and again to other animals
    (Annex III). -/
theorem feed_levels_double :
    annexIII .poultryLambsCalves = 2 * annexIII .pigs ∧
      annexIII .other = 2 * annexIII .poultryLambsCalves := ⟨rfl, rfl⟩

/-- A radionuclide, as far as the grouping of Annexes I to III is concerned. -/
inductive Nuclide where
  /-- An isotope of strontium (mass number). -/
  | strontium (mass : Nat)
  /-- An isotope of iodine (mass number). -/
  | iodine (mass : Nat)
  /-- An isotope of plutonium or of a transplutonium element: alpha emitter or not, half-life
      in hours. -/
  | puTransPu (alpha : Bool) (halfLifeHours : Nat)
  | cs134
  | cs137
  | carbon14
  | tritium
  | potassium40
  /-- Any other nuclide, by half-life in hours. -/
  | other (halfLifeHours : Nat)
  deriving DecidableEq, Repr

/-- "Half-life greater than 10 days": more than 240 hours. -/
def longLived (halfLifeHours : Nat) : Bool := decide (240 < halfLifeHours)

/-- Annex I and II: the isotope group a nuclide counts in, if any. Carbon-14, tritium and
    potassium-40 count in none (Annex I, footnote 6; Annex II, footnote 1), nor do nuclides of
    half-life of 10 days or less outside the named groups. -/
def groupOf : Nuclide → Option IsotopeGroup
  | .strontium _ => some .strontium
  | .iodine _ => some .iodine
  | .puTransPu true _ => some .alphaPuTransPu
  | .puTransPu false h => if longLived h then some .otherLongLived else none
  | .cs134 | .cs137 => some .otherLongLived
  | .carbon14 | .tritium | .potassium40 => none
  | .other h => if longLived h then some .otherLongLived else none

/-- Annex I, footnote 6: carbon-14, tritium and potassium-40 are never counted. -/
theorem excluded_nuclides :
    groupOf .carbon14 = none ∧ groupOf .tritium = none ∧ groupOf .potassium40 = none :=
  ⟨rfl, rfl, rfl⟩

/-- I-131 (half-life about 8 days) counts in the iodine group although it is short-lived: the
    named groups do not depend on half-life. -/
theorem iodine131_counted : groupOf (.iodine 131) = some .iodine := rfl

/-- A short-lived nuclide outside the named groups (half-life 10 days or less) is not counted. -/
theorem short_lived_not_counted (h : Nat) (hh : h ≤ 240) : groupOf (.other h) = none := by
  simp [groupOf, longLived]
  omega

/-- A measured sample: nuclides with activity in Bq/kg (as ready for consumption). -/
abbrev Sample := List (Nuclide × Nat)

/-- Sum of the activities of the nuclides of group `g`. -/
def groupSum (s : Sample) (g : IsotopeGroup) : Nat :=
  (s.filter (fun p => groupOf p.1 == some g)).foldr (fun p acc => p.2 + acc) 0

/-- Annex III: sum of Cs-134 and Cs-137. -/
def caesiumSum (s : Sample) : Nat :=
  (s.filter (fun p => p.1 == .cs134 || p.1 == .cs137)).foldr (fun p acc => p.2 + acc) 0

/-- A food sample complies with levels `lv` if no group sum exceeds its level. -/
def compliant (lv : IsotopeGroup → Nat) (s : Sample) : Bool :=
  allGroups.all (fun g => decide (groupSum s g ≤ lv g))

/-- Compliance is monotone in the levels: higher levels never make a compliant sample fail. -/
theorem compliant_mono {lv lv' : IsotopeGroup → Nat} (h : ∀ g, lv g ≤ lv' g) (s : Sample)
    (hc : compliant lv s = true) : compliant lv' s = true := by
  simp only [compliant, allGroups, List.all_cons, List.all_nil, Bool.and_true,
    Bool.and_eq_true, decide_eq_true_eq] at hc ⊢
  have h1 := h .strontium
  have h2 := h .iodine
  have h3 := h .alphaPuTransPu
  have h4 := h .otherLongLived
  omega

/-- A sample that complies with the infant food levels complies with the annex levels of every
    category. -/
theorem infant_compliant_all (s : Sample) (c : Category)
    (h : compliant (annexI .infant) s = true) : compliant (annexLevel c) s = true :=
  compliant_mono (infant_strictest c) s h

/-- Annex I, footnote 1: for concentrated or dried products the level applies to the
    reconstituted product. With `k` kg of ready product per kg of dry product, a dry activity
    `a` complies if `a` does not exceed `k` times the level. -/
def driedCompliant (a k level : Nat) : Bool := decide (a ≤ k * level)

/-- What a product is: food of a category, or feed for an animal. -/
inductive Product where
  | food (c : Category)
  | feed (a : FeedAnimal)
  deriving DecidableEq, Repr

/-- An implementing Regulation under Art. 3(1) rendering maximum permitted levels applicable. -/
structure ImplReg where
  /-- First day of application (Art. 4(1): "as from the date specified"). -/
  applicableFrom : Date
  /-- Last day of application. -/
  lastDay : Date
  /-- The first implementing Regulation after the accident (Art. 3(2)). -/
  first : Bool
  /-- A derogation for one Member State under Art. 3(4). -/
  derogation : Bool
  /-- Applicable food levels, Bq/kg. -/
  foodLevels : Category → IsotopeGroup → Nat
  /-- Applicable feed levels (Cs-134 plus Cs-137), Bq/kg. -/
  feedLevels : FeedAnimal → Nat

/-- All categories and feed animals, for checking every case. -/
def allCategories : List Category :=
  [.food .infant, .food .dairy, .food .other, .food .liquid, .minorFood]
def allAnimals : List FeedAnimal := [.pigs, .poultryLambsCalves, .other]

/-- Art. 3(1), second subparagraph: applicable levels shall not exceed Annexes I to III. -/
def withinAnnexes (r : ImplReg) : Bool :=
  allCategories.all (fun c => allGroups.all (fun g => decide (r.foodLevels c g ≤ annexLevel c g)))
    && allAnimals.all (fun a => decide (r.feedLevels a ≤ annexIII a))

/-- Art. 3(2): the first implementing Regulation lasts no more than 3 months. -/
def durationOk (r : ImplReg) : Bool :=
  !r.first || decide (r.lastDay < r.applicableFrom.addMonths 3)

/-- Art. 3(1), (2) and (4): levels within the annexes unless the Regulation is a Member State
    derogation under Art. 3(4), and the 3-month cap on the first Regulation. -/
def lawful (r : ImplReg) : Bool := (r.derogation || withinAnnexes r) && durationOk r

/-- The Regulation applies on date `d`. -/
def ImplReg.applies (r : ImplReg) (d : Date) : Bool := decide (r.applicableFrom ≤ d ∧ d ≤ r.lastDay)

/-- The product complies with the levels of the implementing Regulation. -/
def productCompliant (r : ImplReg) (p : Product) (s : Sample) : Bool :=
  match p with
  | .food c => compliant (r.foodLevels c) s
  | .feed a => decide (caesiumSum s ≤ r.feedLevels a)

/-- Customs situation of a consignment (Art. 4(1), second subparagraph). -/
inductive Customs where
  /-- Domestic product, no customs procedure. -/
  | domestic
  /-- Imported, placed under transit. -/
  | transit
  /-- Imported, placed under any customs procedure other than transit. -/
  | otherProcedure
  deriving DecidableEq, Repr

/-- Art. 2(4) and 4(1), second subparagraph: imports are placed on the market if placed under a
    customs procedure other than transit. A domestic consignment is assumed held for sale. -/
def placedOnMarket : Customs → Bool
  | .transit => false
  | _ => true

/-- Art. 4(1): food or feed not complying with the applicable levels shall not be placed on the
    market while an implementing Regulation applies. Without one, the annexes alone bind no
    operator: they cap the Commission (Art. 3(1)). -/
def prohibited (r : Option ImplReg) (p : Product) (s : Sample) (cu : Customs) (d : Date) : Bool :=
  match r with
  | none => false
  | some r => placedOnMarket cu && r.applies d && !productCompliant r p s

/-- Without an implementing Regulation nothing is prohibited. -/
theorem no_regulation_no_prohibition (p : Product) (s : Sample) (cu : Customs) (d : Date) :
    prohibited none p s cu d = false := rfl

/-- Goods in transit are never caught by Art. 4(1). -/
theorem transit_never_prohibited (r : Option ImplReg) (p : Product) (s : Sample) (d : Date) :
    prohibited r p s .transit d = false := by
  cases r <;> rfl

/-- The default implementing Regulation: the annex levels themselves. -/
def annexRegulation (start lastDay : Date) (first : Bool) : ImplReg :=
  ⟨start, lastDay, first, false, annexLevel, annexIII⟩

/-- Rendering the annex levels applicable is always within the annexes. -/
theorem annexRegulation_within (a b : Date) (f : Bool) :
    withinAnnexes (annexRegulation a b f) = true := by
  simp [withinAnnexes, annexRegulation, allCategories, allGroups, allAnimals]

end MaxLevels

/-! ## Regulation (EEC) No 2219/89: exports after a nuclear accident -/

namespace Exports

open MaxLevels

/-- Publication in the OJ: 22 July 1989. -/
def publication : Date := ⟨1989, 7, 22⟩

/-- Art. 6: entry into force on the third day following publication: 25 July 1989. -/
def entryIntoForce : Date := publication.addDays 3

/-- Art. 1(2): "feedingstuffs" are products intended only for animal nutrition; anything
    intended for human consumption, immediately or after processing, is a foodstuff. -/
def isFeedingstuff (forHumans forAnimals : Bool) : Bool := forAnimals && !forHumans

/-- A dual-use product (human and animal use) is a foodstuff, not a feedingstuff. -/
theorem dual_use_is_foodstuff : isFeedingstuff true true = false := rfl

/-- Art. 2, read with Art. 7 of Reg. 2016/52: products exceeding the applicable maximum
    permitted levels may not be exported. The levels are those of an implementing Regulation
    under 2016/52; without one, Art. 2 has nothing to bite on. -/
def exportBanned (r : Option ImplReg) (p : Product) (s : Sample) (d : Date) : Bool :=
  match r with
  | none => false
  | some r => r.applies d && !productCompliant r p s

/-- The export ban mirrors the internal-market ban: a product may be exported exactly when it
    could be placed on the Union market (recital 5: no different treatment by destination). -/
theorem export_iff_market (r : Option ImplReg) (p : Product) (s : Sample) (d : Date) :
    exportBanned r p s d = prohibited r p s .domestic d := by
  cases r <;> rfl

/-- A transit consignment may escape Art. 4(1) of 2016/52 but not the export ban if it is
    exported from the Union: transit is no defence under 2219/89. -/
theorem transit_no_export_defence (r : ImplReg) (p : Product) (s : Sample) (d : Date)
    (h : r.applies d = true) (hc : productCompliant r p s = false) :
    exportBanned (some r) p s d = true ∧ prohibited (some r) p s .transit d = false := by
  simp [exportBanned, prohibited, placedOnMarket, h, hc]

/-- Arts. 3 to 5 of Regulation 2219/89: the implementation duties. -/
structure Implementation where
  /-- Art. 3: the Member States carry out checks that the maximum permitted levels of Art. 2
      are observed. -/
  checksCarriedOut : Bool
  /-- Art. 4: each Member State communicates to the Commission the fullest information on the
      application, in particular on cases where the levels were exceeded. -/
  informationCommunicated : Bool
  /-- Art. 4: the Commission forwards that information to the other Member States. -/
  forwardedByCommission : Bool
  /-- Art. 5: rules of application laid down by the Commission under the procedure of Art. 7 of
      Regulation (Euratom) No 3954/87, with an ad hoc Committee. -/
  rulesUnderArt7Procedure : Bool
  deriving Repr

/-- Arts. 3 to 5 of Regulation 2219/89: all implementation duties met. -/
def Implementation.ok (i : Implementation) : Bool :=
  i.checksCarriedOut && i.informationCommunicated && i.forwardedByCommission &&
    i.rulesUnderArt7Procedure

/-- Art. 4 of Regulation 2219/89: the Commission's duty to forward follows the communication. -/
def mustForward (i : Implementation) : Bool := i.informationCommunicated

end Exports

/-! ## Directive 2013/51/Euratom: radioactive substances in drinking water -/

namespace DrinkingWater

/-- Publication in the OJ: 7 November 2013. -/
def publication : Date := ⟨2013, 11, 7⟩

/-- Art. 9: entry into force on the twentieth day following publication: 27 November 2013. -/
def entryIntoForce : Date := publication.addDays 20

/-- Art. 8(1): transposition by 28 November 2015 at the latest. -/
def transposition : Date := ⟨2015, 11, 28⟩

/-- Entry into force precedes the transposition deadline. -/
theorem entryIntoForce_before_transposition : entryIntoForce < transposition := by decide

/-- Kinds of water (Art. 2(1), 3(2)). -/
inductive WaterKind where
  /-- Drinking, cooking, food preparation or other domestic use (Art. 2(1)(a)). -/
  | domestic
  /-- Used in a food-production undertaking (Art. 2(1)(b)). -/
  | foodProduction
  /-- Natural mineral water recognised under Directive 2009/54/EC (Art. 3(2)(a)). -/
  | naturalMineral
  /-- Water that is a medicinal product under Directive 2001/83/EC (Art. 3(2)(b)). -/
  | medicinal
  deriving DecidableEq, Repr

/-- Art. 2(1) and 3(1), (2): scope. For food-production water, the authority may be satisfied
    that the water cannot affect the wholesomeness of the final food (Art. 2(1)(b)). -/
def inScope (k : WaterKind) (cannotAffectFood : Bool) : Bool :=
  match k with
  | .domestic => true
  | .foodProduction => !cannotAffectFood
  | .naturalMineral | .medicinal => false

/-- Art. 3(3)(b): a Member State may exempt an individual supply of less than 10 m3 (10 000 l)
    a day on average, or serving fewer than 50 persons, unless supplied as part of a commercial
    or public activity. -/
def exemptableSupply (litresPerDay persons : Nat) (commercialOrPublic : Bool) : Bool :=
  !commercialOrPublic && (decide (litresPerDay < 10000) || decide (persons < 50))

/-- A commercial or public supply can never use the small-supply exemption. -/
theorem commercial_never_exempt (l p : Nat) : exemptableSupply l p true = false := rfl

/-! ### Parametric values (Annex I) -/

/-- Annex I: radon 100 Bq/l = 100 000 mBq/l. -/
def radonPV : Nat := 100000
/-- Annex I: tritium 100 Bq/l = 100 000 mBq/l. -/
def tritiumPV : Nat := 100000
/-- Annex I: indicative dose 0.10 mSv = 100 uSv. -/
def idPV : Nat := 100
/-- Annex I, Note 1(b): above 1 000 Bq/l of radon, remedial action is justified without
    further consideration. -/
def radonRemedialLevel : Nat := 1000000

/-- Annex I, Note 1(a): a national radon level must be higher than 100 Bq/l and lower than
    1 000 Bq/l. -/
def validNationalRadonLevel (l : Nat) : Bool := decide (radonPV < l ∧ l < radonRemedialLevel)

/-- Neither 100 Bq/l nor 1 000 Bq/l is itself a valid national level (both bounds strict). -/
theorem national_level_bounds_strict :
    validNationalRadonLevel radonPV = false ∧ validNationalRadonLevel radonRemedialLevel = false :=
  ⟨rfl, rfl⟩

/-- Outcome of a radon measurement. -/
inductive RadonOutcome where
  /-- At or below the parametric (or national) level. -/
  | complies
  /-- Above it: assess the risk and act where necessary (Art. 7(1), (2)). -/
  | assessRisk
  /-- Above 1 000 Bq/l: remedial action justified without further consideration
      (Note 1(b)). -/
  | remedialJustified
  deriving DecidableEq, Repr

/-- Annex I, Note 1, with Art. 7: the outcome of a radon concentration `c` (mBq/l) against the
    applicable level `l` (100 Bq/l, or a national level under Note 1(a)). -/
def radonOutcome (l c : Nat) : RadonOutcome :=
  if radonRemedialLevel < c then .remedialJustified
  else if l < c then .assessRisk
  else .complies

/-- Whatever national level is set, above 1 000 Bq/l remedial action is justified. -/
theorem radon_remedial_regardless (l c : Nat) (h : radonRemedialLevel < c) :
    radonOutcome l c = .remedialJustified := by
  simp [radonOutcome, h]

/-- A higher national level never turns a compliant result into a non-compliant one. -/
theorem radon_outcome_mono_level {l l' c : Nat} (hl : l ≤ l')
    (h : radonOutcome l c = .complies) : radonOutcome l' c = .complies := by
  unfold radonOutcome at *
  by_cases h1 : radonRemedialLevel < c
  · simp [h1] at h
  · by_cases h2 : l < c
    · simp [h1, h2] at h
    · have h3 : ¬ l' < c := by omega
      simp [h1, h3]

/-- Annex I, Note 2 and Annex II, point 3: tritium above its parametric value requires an
    analysis of other artificial radionuclides. -/
def tritiumTriggersAnalysis (c : Nat) : Bool := decide (tritiumPV < c)

/-! ### Screening for the indicative dose (Art. 6(2), Annex III, point 1) -/

/-- Annex III, point 1(b): recommended screening levels, gross alpha 0.1 Bq/l. -/
def grossAlphaScreen : Nat := 100
/-- Gross beta 1.0 Bq/l. -/
def grossBetaScreen : Nat := 1000

/-- Result of gross alpha and beta screening. -/
inductive Screening where
  /-- Both below: the Member State may assume ID below 0.1 mSv. -/
  | presumeBelow
  /-- One exceeds: analysis for specific radionuclides required. -/
  | analysisRequired
  /-- Neither: a value equals its screening level and the other does not exceed. -/
  | notSettled
  deriving DecidableEq, Repr

/-- Annex III, point 1(b), with the recommended or alternative levels `a` and `b` (mBq/l). -/
def screen (a b alpha beta : Nat) : Screening :=
  if a < alpha ∨ b < beta then .analysisRequired
  else if alpha < a ∧ beta < b then .presumeBelow
  else .notSettled

/-- The two consequences of point 1(b) are exclusive by construction and exhaust the strict
    cases; but gross alpha exactly at 0.1 Bq/l with low beta triggers neither (counterexample to
    a natural reading that the text partitions all results). -/
theorem screening_gap : screen grossAlphaScreen grossBetaScreen 100 500 = .notSettled := rfl

/-- Point 1(b): results below both screening levels allow the presumption. -/
theorem below_both_presume (alpha beta : Nat) (ha : alpha < grossAlphaScreen)
    (hb : beta < grossBetaScreen) : screen grossAlphaScreen grossBetaScreen alpha beta =
      .presumeBelow := by
  have h1 : ¬ (grossAlphaScreen < alpha ∨ grossBetaScreen < beta) := by omega
  simp [screen, h1, ha, hb]

/-- Annex III, point 1(a): individual screening, a concentration above 20 % of the derived
    value requires analysis of additional radionuclides. -/
def above20Percent (c derived : Nat) : Bool := decide (derived < 5 * c)

/-! ### Derived concentrations and the ID formula (Annex III, point 2) -/

/-- The radionuclides of the derived-concentration table of Annex III, point 2. -/
inductive Radionuclide where
  | u238 | u234 | ra226 | ra228 | pb210 | po210
  | c14 | sr90 | pu239_240 | am241 | co60 | cs134 | cs137 | i131
  deriving DecidableEq, Repr

/-- All of them. -/
def allRadionuclides : List Radionuclide :=
  [.u238, .u234, .ra226, .ra228, .pb210, .po210, .c14, .sr90, .pu239_240, .am241, .co60, .cs134,
    .cs137, .i131]

/-- Natural origin (first block of the table) or artificial. -/
def natural : Radionuclide → Bool
  | .u238 | .u234 | .ra226 | .ra228 | .pb210 | .po210 => true
  | _ => false

/-- Annex III, point 2: derived concentrations (0.1 mSv, 730 l a year), mBq/l. The full table
    of the Directive. -/
def derived : Radionuclide → Nat
  | .u238 => 3000
  | .u234 => 2800
  | .ra226 => 500
  | .ra228 => 200
  | .pb210 => 200
  | .po210 => 100
  | .c14 => 240000
  | .sr90 => 4900
  | .pu239_240 => 600
  | .am241 => 700
  | .co60 => 40000
  | .cs134 => 7200
  | .cs137 => 11000
  | .i131 => 6200

/-- Annex III, point 3: minimum limits of detection, mBq/l. -/
def detectionLimit : Radionuclide → Nat
  | .u238 => 20
  | .u234 => 20
  | .ra226 => 40
  | .ra228 => 20
  | .pb210 => 20
  | .po210 => 10
  | .c14 => 20000
  | .sr90 => 400
  | .pu239_240 => 40
  | .am241 => 60
  | .co60 => 500
  | .cs134 => 500
  | .cs137 => 500
  | .i131 => 500

/-- Annex III, point 3, Note 5: the relaxed Ra-228 limit for routine measurements, 0.08 Bq/l. -/
def ra228RelaxedLimit : Nat := 80

/-- Every limit of detection is at most 20 % of the derived concentration, so the point 1(a)
    trigger is always measurable. -/
theorem detection_within_20_percent (r : Radionuclide) : 5 * detectionLimit r ≤ derived r := by
  cases r <;> decide

/-- The relaxed Ra-228 limit is above 20 % of its derived concentration: hence Note 5 allows it
    only once it is implausible that Ra-228 exceeds 20 % of that value. -/
theorem ra228_relaxed_above_20_percent : derived .ra228 < 5 * ra228RelaxedLimit := by decide

/-- Annex III, point 3, Note 3: detection limits for tritium and radon, 10 Bq/l, are 10 % of
    the parametric value; Note 4: gross alpha 0.04 and beta 0.4 Bq/l are 40 % of the screening
    levels. -/
theorem detection_notes :
    10 * 10000 = tritiumPV ∧ 10 * 10000 = radonPV ∧
      10 * 40 = 4 * grossAlphaScreen ∧ 10 * 400 = 4 * grossBetaScreen := by decide

/-- Running sum of fractions `num / den` of observed over derived concentrations. -/
def fractionSum : List (Radionuclide × Nat) → Nat × Nat
  | [] => (0, 1)
  | (r, c) :: l =>
      let (n, d) := fractionSum l
      (n * derived r + c * d, d * derived r)

/-- Annex III, point 2: if the sum of observed over derived concentrations does not exceed 1,
    the Member State may assume the ID is below 0.1 mSv. -/
def idFormulaHolds (obs : List (Radionuclide × Nat)) : Bool :=
  let (n, d) := fractionSum obs
  decide (n ≤ d)

/-- For one radionuclide, the formula holds exactly when the observed concentration does not
    exceed the derived concentration. -/
theorem idFormula_single (r : Radionuclide) (c : Nat) :
    idFormulaHolds [(r, c)] = decide (c ≤ derived r) := by
  simp [idFormulaHolds, fractionSum]

/-- Counterexample: Ra-226 at 0.3 Bq/l and Po-210 at 0.05 Bq/l are each below their derived
    concentration, yet together the formula fails (0.6 + 0.5 = 1.1). -/
theorem each_below_but_sum_fails :
    idFormulaHolds [(.ra226, 300)] = true ∧ idFormulaHolds [(.po210, 50)] = true ∧
      idFormulaHolds [(.ra226, 300), (.po210, 50)] = false := by decide

/-! ### Monitoring frequencies (Art. 6(1), Annex II, point 6) -/

/-- Annex II, point 6: minimum number of samples a year for a supply zone distributing or
    producing `v` litres a day (yearly average). 0 stands for "frequency decided by the Member
    State" (Note 5, volumes up to 100 m3). "+ 1 for each ... m3/d and part thereof of the total
    volume" is a ceiling division of the total volume. -/
def minSamples (v : Nat) : Nat :=
  if v ≤ 100000 then 0
  else if v ≤ 1000000 then 1
  else if v ≤ 10000000 then 1 + (v + 3299999) / 3300000
  else if v ≤ 100000000 then 3 + (v + 9999999) / 10000000
  else 10 + (v + 24999999) / 25000000

/-- Annex II, Note 2: a Member State may use the population instead, at 200 l a day each. -/
def volumeOfPopulation (persons : Nat) : Nat := 200 * persons

/-- Above 100 m3 a day, the minimum frequency never decreases with the volume, including across
    the band boundaries (1 then 2 at 1 000 m3; 5 and 5 at 10 000 m3; 13 then 15 at
    100 000 m3). -/
theorem minSamples_mono {v w : Nat} (hv : 100000 < v) (h : v ≤ w) :
    minSamples v ≤ minSamples w := by
  unfold minSamples
  repeat' split
  all_goals omega

/-! ### Remedial action (Art. 7) -/

/-- The duties of Art. 7. -/
inductive Duty where
  /-- Art. 7(1): investigate the cause immediately. -/
  | investigate
  /-- Art. 7(2): assess whether there is a risk to health requiring action. -/
  | assessRisk
  /-- Art. 7(3)(a): take remedial action. -/
  | remedialAction
  /-- Art. 7(3)(b): notify and advise the public concerned. -/
  | informPublic
  deriving DecidableEq, Repr

/-- Art. 7: duties triggered by a failure to comply with a parametric value, depending on
    whether the assessment finds a risk requiring action. -/
def duties (failure risk : Bool) : List Duty :=
  if !failure then []
  else if risk then [.investigate, .assessRisk, .remedialAction, .informPublic]
  else [.investigate, .assessRisk]

/-- Remedial action and public information always go together (Art. 7(3)). -/
theorem remedial_with_information (f r : Bool) :
    (Duty.remedialAction ∈ duties f r) ↔ (Duty.informPublic ∈ duties f r) := by
  cases f <;> cases r <;> decide

/-- Art. 5(2): points of compliance by mode of supply. -/
inductive Supply where
  | network | tanker | bottled | foodUndertaking
  deriving DecidableEq, Repr

/-- Art. 5(2)(a) to (d): where compliance is assessed. -/
def pointOfCompliance : Supply → String
  | .network => "taps where the water is normally taken"
  | .tanker => "point at which it emerges from the tanker"
  | .bottled => "point at which the water is put into bottles or containers"
  | .foodUndertaking => "point where the water is used in the undertaking"

end DrinkingWater

/-! ## Directive 1999/3/EC: foods that may be treated with ionising radiation -/

namespace Irradiation

/-- Publication in the OJ: 13 March 1999. -/
def publication : Date := ⟨1999, 3, 13⟩

/-- Art. 5: entry into force on the seventh day following publication: 20 March 1999. -/
def entryIntoForce : Date := publication.addDays 7

/-- Art. 4: national measures permitting marketing and use by 20 September 2000. -/
def transposition : Date := ⟨2000, 9, 20⟩

/-- Foodstuff categories, as far as the Annex goes. -/
inductive Foodstuff where
  /-- The only Annex category: dried aromatic herbs, spices and vegetable seasonings. -/
  | driedHerbsSpicesSeasonings
  /-- Any other food or food ingredient. -/
  | other
  deriving DecidableEq, Repr

/-- Annex: maximum overall average absorbed dose, in Gy (10 kGy = 10 000 Gy); none for
    foodstuffs not on the list. -/
def maxDose : Foodstuff → Option Nat
  | .driedHerbsSpicesSeasonings => some 10000
  | .other => none

/-- Art. 1(3) and the Annex: treatment is authorised under the Community list when the
    foodstuff is listed and the overall average absorbed dose does not exceed the maximum. -/
def authorised (f : Foodstuff) (doseGy : Nat) : Bool :=
  match maxDose f with
  | some m => decide (doseGy ≤ m)
  | none => false

/-- Exactly 10 kGy is allowed; one gray more is not. -/
theorem ten_kGy_boundary :
    authorised .driedHerbsSpicesSeasonings 10000 = true ∧
      authorised .driedHerbsSpicesSeasonings 10001 = false := ⟨rfl, rfl⟩

/-- A lower dose of a listed foodstuff stays authorised. -/
theorem authorised_mono {f : Foodstuff} {d d' : Nat} (h : d' ≤ d) (ha : authorised f d = true) :
    authorised f d' = true := by
  cases f <;> simp_all [authorised, maxDose]
  omega

/-- Nothing outside the list is authorised under this Directive. -/
theorem other_never_authorised (d : Nat) : authorised .other d = false := rfl

/-- Art. 2: a Member State may not prohibit, restrict or hinder the marketing of a foodstuff on
    the ground that it was irradiated, if irradiated in accordance with the framework Directive
    1999/2/EC (an input) and this Directive. -/
def mayRestrictOnIrradiationGround (f : Foodstuff) (doseGy : Nat) (frameworkOk : Bool) : Bool :=
  !(frameworkOk && authorised f doseGy)

/-- Compliant irradiated spices are protected by Art. 2. -/
theorem spices_free_movement (d : Nat) (h : d ≤ 10000) :
    mayRestrictOnIrradiationGround .driedHerbsSpicesSeasonings d true = false := by
  simp [mayRestrictOnIrradiationGround, authorised, maxDose, h]

/-- Art. 3 of Directive 1999/3: the procedure for amending the Directive (and so the Annex
    list): that of Art. 100a of the EC Treaty (now the ordinary legislative procedure under
    Art. 114 TFEU), not a Commission act. -/
inductive AmendmentRoute where
  | art100aProcedure
  | commissionAct
  deriving DecidableEq, Repr

def amendmentLawful : AmendmentRoute → Bool
  | .art100aProcedure => true
  | .commissionAct => false

/-- Art. 3: the Commission alone cannot add a foodstuff to the list. -/
theorem no_commission_amendment : amendmentLawful .commissionAct = false := rfl

/-- Art. 6: the Directive is addressed to the Member States. -/
def addressedToMemberStates : Bool := true

end Irradiation

/-- Art. 10 of 32013L0051: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art10Addressees : List String := ["Member States"]

namespace DrinkingWater

/-! ### Subject matter, remaining definitions and general obligations (Arts. 1, 2(2) to (4), 4) -/

/-- Art. 1: what the Directive lays down. -/
inductive SubjectMatter where
  | healthProtectionRequirements | parametricValues | monitoringFrequencies | monitoringMethods
  deriving DecidableEq, Repr

def subjectMatter : List SubjectMatter :=
  [.healthProtectionRequirements, .parametricValues, .monitoringFrequencies, .monitoringMethods]

/-- Art. 2(2): a radioactive substance contains at least one radionuclide whose activity or
    concentration cannot be disregarded for radiation protection. -/
def radioactiveSubstance (nonNegligibleRadionuclides : Nat) : Bool :=
  decide (0 < nonNegligibleRadionuclides)

/-- Art. 2(3): sources of a detected radionuclide in a supply. -/
inductive IDContribution where
  | naturalOrArtificialOther | tritium | potassium40 | radon | shortLivedRadonProgeny
  deriving DecidableEq, Repr

/-- Art. 2(3): the indicative dose is the committed effective dose for one year of ingestion of
    all detected radionuclides, natural or artificial, except tritium, potassium-40, radon and
    short-lived radon decay products. -/
def countsInID : IDContribution → Bool
  | .naturalOrArtificialOther => true
  | _ => false

/-- Art. 2(3): the indicative dose from the yearly committed doses (µSv) of detected nuclides. -/
def indicativeDose (doses : List (IDContribution × Nat)) : Nat :=
  ((doses.filter (fun p => countsInID p.1)).map (·.2)).foldl (· + ·) 0

/-- Art. 2(4) and Art. 4: what exceeding a parametric value triggers: an assessment of the risk
    and, where necessary, remedial action. -/
inductive Consequence where
  | assessRisk | remedialAction
  deriving DecidableEq, Repr

def onExceedance (exceeds riskRequiresAction : Bool) : List Consequence :=
  if !exceeds then [] else if riskRequiresAction then [.assessRisk, .remedialAction]
  else [.assessRisk]

/-- Art. 4: the Member State's general obligation: an appropriate monitoring programme ensuring
    the assessment and, where necessary, remediation of any non-compliance; without prejudice
    to Art. 6(3)(a) of Directive 96/29 (now Directive 2013/59). -/
def art4Compliant (monitoringProgramme assessesNonCompliance remediesWhereNecessary : Bool) :
    Bool :=
  monitoringProgramme && assessesNonCompliance && remediesWhereNecessary

/-- Exceedance never skips the risk assessment. -/
theorem exceedance_assessed (r : Bool) : Consequence.assessRisk ∈ onExceedance true r := by
  cases r <;> simp [onExceedance]

end DrinkingWater

namespace MaxLevels

/-! ### Definitions, committee, report and repeal (Arts. 2, 5, 6 and 7 of Reg. 2016/52) -/

/-- Art. 2(1), third subparagraph: what is not food. -/
inductive NotFood where
  | feed | liveAnimalNotPrepared | plantBeforeHarvest | medicinalProduct | cosmetic | tobacco
  | narcotic | residuesAndContaminants | drinkingWater
  deriving DecidableEq, Repr

/-- Art. 2(1): food is any substance intended or reasonably expected to be ingested by humans
    (drink, chewing gum and substances incorporated during manufacture included), unless it falls
    in an excluded category; a live animal prepared for placing on the market for human
    consumption is food. -/
def isFood (ingestedByHumans : Bool) (excluded : Option NotFood) : Bool :=
  ingestedByHumans && excluded.isNone

/-- Art. 2(1)(i): drinking water is not food under 2016/52 (it is governed by Directive
    2013/51/Euratom, see `DrinkingWater`). -/
theorem water_not_food : isFood true (some .drinkingWater) = false := rfl

/-- Art. 2(5): a radiological emergency is a non-routine situation or event involving a radiation
    source that needs prompt action to mitigate serious adverse consequences (health, safety,
    quality of life, property, environment), or a hazard that could cause them. -/
def isRadiologicalEmergency (nonRoutine radiationSource promptActionNeeded : Bool) : Bool :=
  nonRoutine && radiationSource && promptActionNeeded

/-- Art. 5: the Standing Committee on Plants, Animals, Food and Feed; Art. 5(2): examination
    procedure (Art. 5 of Regulation 182/2011); Art. 5(3): immediately applicable acts (Art. 8 with
    Art. 5 of 182/2011), used for urgency under Art. 3(1). -/
inductive Procedure where
  | examination | immediatelyApplicable
  deriving DecidableEq, Repr

def procedureFor (imperativeUrgency : Bool) : Procedure :=
  if imperativeUrgency then .immediatelyApplicable else .examination

/-- Art. 6: a report to Parliament and Council is due after a nuclear accident or radiological
    emergency likely to lead, or having led, to significant contamination of food and feed; it
    covers the measures notified under Art. 4(2). -/
def reportDue (accidentOrEmergency significantContamination : Bool) : Bool :=
  accidentOrEmergency && significantContamination

/-- Art. 7: Regulation 3954/87 and Commission Regulations 944/89 and 770/90 are repealed;
    references are read through the correlation table of Annex IV (input mapping). -/
def repealed : List String := ["3954/87", "944/89", "770/90"]

def readReference (correlation : String → Option String) (old : String) : Option String :=
  if repealed.contains old then correlation old else none

end MaxLevels

end EuLaw.Nuclear.FoodWater
