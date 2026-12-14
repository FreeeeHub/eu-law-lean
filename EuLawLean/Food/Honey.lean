import EuLawLean.Food.FoodInformation
import EuLawLean.Food.Additives
import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Comitology

/-!
# Honey Directive 2001/110/EC

Council Directive 2001/110/EC of 20 December 2001 relating to honey (OJ L 10, 12.1.2002,
p. 47), ELI <http://data.europa.eu/eli/dir/2001/110/oj>.

Version used: consolidated version 02001L0110-20260614 (14 June 2026), retrieved from CELLAR.
CELLAR records two amending acts, both included in that version: Directive 2014/63/EU (M1,
OJ L 164, 3.6.2014: Art. 2(4)(a) "blend of EU honeys" wording, Art. 2 point 5 on pollen,
Arts. 4, 6 and 7) and Directive (EU) 2024/1438 (M2, OJ L, 2024/1438, 24.5.2024, one of the
"breakfast directives": Art. 2 introductory words and points 2 and 4, Arts. 3 and 4, new
Arts. 4a and 4b, deletion of Annex I point 2(b)(viii) "filtered honey", new fourth indent of
Annex I point 3), plus the corrigenda C1 (OJ L 52, 21.2.2007) and C2 (OJ L, 19.3.2026, to
2024/1438) as consolidated (the corrigenda themselves were not read). Read on CELLAR in this
run, for the dates of application and the earlier origin rules: Directive 2014/63/EU (Art. 1
in part, Arts. 2(2) and 3, recital 4), Directive 2024/1438 (Art. 1, Arts. 5 to 7, recitals 4
and 5) and the original text 32001L0110. Pending proposals were not checked against
their text; none is modelled.

Checked figures and rules:
* Art. 1: scope (the products of Annex I) and the duty to meet Annex II.
* Art. 2, introductory words: Regulation 1169/2011 applies subject to points 1 to 5.
* Art. 2, point 1: the term "honey" only for the product of Annex I, point 1.
* Art. 2, point 2: the names of Annex I, points 2 and 3, only for those products; replaceable
  by "honey" except comb honey, chunk honey or cut comb in honey and baker's honey; (a)
  "intended for cooking only" close to the name of baker's honey; (b) supplements (floral or
  vegetable origin if wholly or mainly from the source with its characteristics; regional,
  territorial or topographical origin if entirely from it; specific quality criteria), never
  for baker's honey.
* Art. 2, point 3: compound food may say "honey" in its name, the list of ingredients says
  "baker's honey".
* Art. 2, point 4(a) (as replaced by 2024/1438): country of harvest on the label; for blends,
  in the principal field of vision, in descending order of share in weight, each with its
  percentage, tolerance 5 % per share on the operator's traceability documentation; Member
  State option for more than four countries whose four largest shares exceed 50 % (only the
  top four with a percentage, the rest in descending order without); packages under 30 g may
  use ISO 3166-1 alpha-2 codes. Point 4(b): mandatory particulars under Art. 9 of Regulation
  1169/2011 (reused: `FoodInformation.Particular.origin`).
* Earlier versions of Art. 2, point 4(a): original text ("blend of EC honeys", "blend of non-EC
  honeys", "blend of EC and non-EC honeys" for honey from more than one Member State or third
  country) and Directive 2014/63, Art. 1(1) (same with "EU"), applicable from 24 June 2015
  (Art. 2(2) of 2014/63) with stocks placed on the market or labelled before then (Art. 3).
* Directive 2024/1438, Art. 5(1): transposition by 14 December 2025, application from
  14 June 2026; Art. 6: products placed on the market or labelled before 14 June 2026 may be
  marketed until stocks are exhausted; Art. 7: in force on the twentieth day after
  publication (13 June 2024).
* Art. 2, point 5: pollen is not an ingredient within Art. 2(2)(f) of Regulation 1169/2011.
* Art. 3: full name of baker's honey on bulk containers, packaging and sales documents.
* Art. 4: implementing acts on methods of analysis; methods to detect adulterated honey by
  14 June 2028; examination procedure; Codex methods until then.
* Art. 4a(1): delegated acts on (a) "mainly", (b) enzyme criteria (invertase), (c) pollen,
  (d) minimal pollen in baker's honey, (e) place of harvest and traceability; (b) to (e) by
  14 June 2029; Art. 4a(2): adaptation of Annex II.
* Art. 4b: the platform, its five member groups and four tasks, chaired by the Commission.
* Art. 5: no national provisions not provided for by the Directive.
* Art. 6(2), (4), (5): five-year delegation from 23 June 2014 (the day Directive 2014/63
  entered into force), tacit extension, report nine months and opposition three months
  before the end; two-month objection period, extendable by two months.
* Art. 7(2): examination procedure; no opinion means no adoption.
* Art. 8: Directive 74/409/EEC repealed from 1 August 2003.
* Art. 9: transposition before 1 August 2003; conforming products authorised from
  1 August 2003, non-conforming ones prohibited from 1 August 2004, except stocks labelled
  before 1 August 2004 under Directive 74/409/EEC.
* Art. 10: in force on the 20th day after publication (12 January 2002), so 1 February 2002.
* Art. 11: addressed to the Member States.
* Annex I: definition of honey (point 1), the seven main types (point 2, (i) to (vii); pressed
  honey with heat not exceeding 45 °C), baker's honey and its four possible defects (point 3).
* Annex II: the qualitative requirements and the full table of composition criteria (sugars,
  sucrose, moisture, water-insoluble content, electrical conductivity, free acid, diastase and
  HMF), transcribed in `annexIITable`; the general moisture limit (20 %) is the lowest.

Case law (read on CELLAR in this run):
* C-113/15 Breitsamer und Ulrich (22 September 2016), operative part: each portion-cup of
  honey packed in cartons for mass caterers is a pre-packaged foodstuff (Directive 2000/13)
  where the caterer sells portions separately or as part of meals for an all-inclusive price;
  grounds: Art. 2(4) of this Directive makes the origin an Art. 3 particular of 2000/13, so
  the small-packaging exemption (largest surface under 10 cm2) also covers it. Here:
  `portionIsPrepacked`, `origin_mandatory`, `origin_not_on_tiny`.
* C-442/09 Bablok (6 September 2011), operative part 2: honey containing GM pollen is food
  containing ingredients produced from GMOs under Regulation 1829/2003 (modelled in
  `EuLawLean.Food.GMFoodFeed`). Recital 4 of Directive 2014/63, which added Art. 2, point 5,
  states that providing that pollen is not an ingredient of honey does not affect that
  conclusion: honey containing GM pollen stays subject to Regulation 1829/2003. Here:
  `ingredientsForFIC`.

Assumptions:
* The 5 % tolerance of Art. 2(4)(a) is read as 5 percentage points (500 basis points) of the
  share in weight, either way, not a relative 5 %.
* The order of Art. 2(4)(a) is the order of the actual shares (traceability documents); ties
  may be listed in either order. The two-letter code replaces only the names: order and
  percentages stay.
* The Member State option is unavailable when a fifth or later share equals the fourth
  (recital 5 of 2024/1438). A label meeting the standard rule is compliant everywhere (recital
  5); under the option the remaining countries may still carry a correct percentage.
* For a single country of origin no percentage is required, and the principal field of vision
  rule of the second sentence applies only to blends.
* The date that decides which version of Art. 2(4) governs a product is the date it was placed
  on the market or labelled (Art. 6 of 2024/1438, Art. 3 of 2014/63); the original "EC" wording
  is used for dates before 24 June 2015.
* Art. 2(4)(b) makes the origin an Art. 9 particular, so the exemptions of Art. 16 of
  Regulation 1169/2011 (reusable glass bottles, largest surface under 10 cm2) apply to it, as
  the Court held for Directive 2000/13 in C-113/15 (grounds).
* Annex II: "With the exception of point 3 of Annex I" exempts baker's honey from all four
  qualitative bans of that sentence, the changed acidity included. Significant removal of
  pollen (Annex I, point 3, fourth indent) is open only to baker's honey; any other removal of
  pollen that is not unavoidable in removing foreign matter is barred for every product.
* Annex II, point 6: only the "in general" rows say "except baker's honey"; the low enzyme row
  of (a) and the tropical row of (b) are read as relaxations of those general rows, so baker's
  honey has no diastase or HMF criterion at all.
* Annex I, point 2: a honey may fit a type of (a) and a type of (b) at once (an extracted
  blossom honey); `Product` is the type whose name is used, and each name used is checked on
  its own.
* Annex II, point 4: the class of a honey for electrical conductivity (general, honeydew and
  chestnut, listed exceptions), and the facts "low natural enzyme content", "declared origin
  from regions with tropical climate", "wholly or mainly" (pending the delegated act of
  Art. 4a(1)(a)) are inputs.
* Art. 6 still refers to "Article 4(2)", which no longer exists since 2024/1438 replaced
  Art. 4; Art. 4a says delegated acts are adopted "in accordance with Article 6". The
  procedure of Art. 6 is applied to Art. 4a as written in Art. 4a; the reference itself is
  not repaired.
* Opposition and report deadlines "before the end" of a period are checked as "deadline plus
  the months stated is not after the end" with `Date.addMonths`.

Units: sugars and sucrose in tenths of g/100 g, moisture in tenths of a percent, water-insoluble
content in mg/100 g, electrical conductivity in µS/cm, free acid in tenths of milli-equivalents
per kg, diastase in tenths of Schade units, HMF in tenths of mg/kg, shares in basis points.
-/

namespace EuLaw.Food.Honey

open EuLaw.Time

/-! ## Annex I: names, product descriptions and definitions -/

/-- Annex I: the products of the Directive. Point 1 defines honey; point 2 lists the main types,
    (a) by origin ((i), (ii)) and (b) by mode of production or presentation ((iii) to (vii));
    point 3 defines baker's honey. Point 2(b)(viii), filtered honey, was deleted by Directive
    2024/1438. -/
inductive Product where
  /-- Annex I, point 1: honey. -/
  | honey
  /-- Annex I, point 2(a)(i): blossom honey or nectar honey. -/
  | blossom
  /-- Annex I, point 2(a)(ii): honeydew honey. -/
  | honeydew
  /-- Annex I, point 2(b)(iii): comb honey. -/
  | comb
  /-- Annex I, point 2(b)(iv): chunk honey or cut comb in honey. -/
  | chunk
  /-- Annex I, point 2(b)(v): drained honey. -/
  | drained
  /-- Annex I, point 2(b)(vi): extracted honey. -/
  | extracted
  /-- Annex I, point 2(b)(vii): pressed honey. -/
  | pressed
  /-- Annex I, point 3: baker's honey. -/
  | bakers
  deriving DecidableEq, Repr

/-- Annex I, point 2: the basis of a main type, (a) origin or (b) mode of production or
    presentation. -/
inductive Basis where
  /-- Annex I, point 2(a). -/
  | origin
  /-- Annex I, point 2(b). -/
  | production
  deriving DecidableEq, Repr

/-- Annex I, point 2: the basis of each main type; `none` for honey (point 1) and baker's honey
    (point 3). -/
def Product.basis : Product → Option Basis
  | .blossom | .honeydew => some .origin
  | .comb | .chunk | .drained | .extracted | .pressed => some .production
  | .honey | .bakers => none

/-- Annex I, point 2: the main types, in the order of the Annex. -/
def mainTypes : List Product :=
  [.blossom, .honeydew, .comb, .chunk, .drained, .extracted, .pressed]

/-- Annex I, point 2: seven main types since Directive 2024/1438 deleted filtered honey. -/
theorem mainTypes_length : mainTypes.length = 7 := rfl

/-- Annex I, point 2: a product is a main type exactly when it has a basis. -/
theorem mem_mainTypes_iff (p : Product) : p ∈ mainTypes ↔ p.basis.isSome = true := by
  cases p <;> decide

/-- Annex I, point 1: the elements of the definition of honey. -/
structure HoneyFacts where
  /-- Produced by Apis mellifera bees. -/
  apisMellifera : Bool
  /-- From the nectar of plants, from secretions of living parts of plants or from excretions
      of plant-sucking insects on the living parts of plants. -/
  fromNectarOrSecretions : Bool
  /-- Collected, transformed with specific substances of the bees' own, deposited, dehydrated,
      stored and left in honeycombs to ripen and mature. -/
  ripenedByBees : Bool
  deriving DecidableEq, Repr

/-- Annex I, point 1, with Art. 2, point 1: whether the product is honey, the only product
    that may bear the term "honey". -/
def isHoney (f : HoneyFacts) : Bool :=
  f.apisMellifera && f.fromNectarOrSecretions && f.ripenedByBees

/-- Annex I, point 1: a product of other bees (for example stingless bees) is not honey. -/
theorem not_apis_not_honey (n r : Bool) : isHoney ⟨false, n, r⟩ = false := by
  simp [isHoney]

/-- Annex I, point 2(b)(vii): pressed honey is obtained with or without moderate heat not
    exceeding 45 °C (`none`: no heat). -/
def pressedHeatOk : Option Nat → Bool
  | none => true
  | some c => decide (c ≤ 45)

/-! ## Annex I, point 3, and Annex II, first paragraphs: qualitative requirements -/

/-- Annex I, point 3, and Annex II, second and third paragraphs: the condition of a honey. -/
structure Condition where
  /-- Annex I, point 3, first indent: foreign taste or odour. -/
  foreignTasteOrOdour : Bool := false
  /-- Annex I, point 3, second indent: has begun to ferment or has fermented. -/
  fermented : Bool := false
  /-- Annex I, point 3, third indent: overheated (Annex II: heated so that the natural enzymes
      are destroyed or significantly inactivated). -/
  overheated : Bool := false
  /-- Annex I, point 3, fourth indent: significant removal of pollen when removing foreign
      inorganic or organic matter. -/
  pollenSignificantlyRemoved : Bool := false
  /-- Annex II, second paragraph: artificially changed acidity. -/
  acidityChanged : Bool := false
  /-- Annex II, second paragraph: any food ingredient, food additive or other addition other
      than honey. -/
  additions : Bool := false
  /-- Annex II, third paragraph: pollen or another constituent particular to honey removed
      where this was not unavoidable in removing foreign matter. -/
  avoidableRemoval : Bool := false
  deriving DecidableEq, Repr

/-- Annex I, point 3: the characteristics only baker's honey may have. -/
def Condition.bakersOnly (c : Condition) : Bool :=
  c.foreignTasteOrOdour || c.fermented || c.overheated || c.pollenSignificantlyRemoved

/-- Annex II, second and third paragraphs: no additions and no avoidable removal for any
    product; with the exception of baker's honey, no foreign taste or odour, fermentation,
    changed acidity, enzyme-destroying heat or significant removal of pollen. -/
def qualitativeOk (p : Product) (c : Condition) : Bool :=
  !c.additions && !c.avoidableRemoval &&
    (p == .bakers || (!c.bakersOnly && !c.acidityChanged))

/-- Annex I, point 3, with Annex II: a honey with a baker's honey characteristic may only be
    marketed as baker's honey. -/
theorem bakersOnly_excludes (p : Product) (c : Condition) (hc : c.bakersOnly = true)
    (hp : p ≠ .bakers) : qualitativeOk p c = false := by
  have : (p == .bakers) = false := by simpa using hp
  simp [qualitativeOk, hc, this]

/-- Annex II, second paragraph: no addition is lawful, not even in baker's honey. -/
theorem additions_barred (p : Product) (c : Condition) (h : c.additions = true) :
    qualitativeOk p c = false := by
  simp [qualitativeOk, h]

/-- Annex II, second paragraph, with Regulation 1333/2008, Annex II, Part A, Table 1, item 2:
    honey is also on the list of foods in which no food additive may be present
    (`Additives.table1`). -/
theorem honey_in_additives_table1 : Additives.Table1Item.honey ∈ Additives.table1 := by
  decide

/-! ## Art. 2, points 1 to 3, and Art. 3: names -/

/-- Art. 2, point 2: the sales name used, either the name of Annex I or the simple name
    "honey". -/
inductive SalesName where
  /-- The name of the product in Annex I. -/
  | of (p : Product)
  /-- The simple product name "honey". -/
  | simpleHoney
  deriving DecidableEq, Repr

/-- Art. 2, points 1 and 2: an Annex I name applies only to its product; the simple name
    "honey" may replace it except for comb honey, chunk honey or cut comb in honey and baker's
    honey. -/
def nameAllowed (p : Product) : SalesName → Bool
  | .of q => p == q
  | .simpleHoney => !(p == .comb || p == .chunk || p == .bakers)

/-- Art. 2, point 2: baker's honey never bears the simple name "honey". -/
theorem bakers_not_simple : nameAllowed .bakers .simpleHoney = false := rfl

/-- Art. 2, point 2: every main type of point 2(a) may be sold as "honey". -/
theorem origin_types_simple (p : Product) (h : p.basis = some .origin) :
    nameAllowed p .simpleHoney = true := by
  cases p <;> simp_all [Product.basis, nameAllowed]

/-- Art. 2, point 2(a): the label of baker's honey shows "intended for cooking only" close to
    the name. -/
def cookingOnlyOk (p : Product) (cookingOnlyNearName : Bool) : Bool :=
  p != .bakers || cookingOnlyNearName

/-- Art. 2, point 2(b): the information that may supplement the name. -/
inductive Supplement where
  /-- Floral or vegetable origin: the product comes wholly or mainly from the source (the
      criterion of "mainly" is for a delegated act, Art. 4a(1)(a)) and has its organoleptic,
      physico-chemical and microscopic characteristics. -/
  | floral (whollyOrMainly characteristics : Bool)
  /-- Regional, territorial or topographical origin: the product comes entirely from it. -/
  | regional (entirely : Bool)
  /-- Specific quality criteria. -/
  | quality
  deriving DecidableEq, Repr

/-- Art. 2, point 2(b): supplements are allowed under their conditions, never for baker's
    honey. -/
def supplementAllowed (p : Product) : Supplement → Bool
  | .floral w c => p != .bakers && w && c
  | .regional e => p != .bakers && e
  | .quality => p != .bakers

/-- Art. 2, point 2(b): no supplement for baker's honey. -/
theorem bakers_no_supplement (s : Supplement) : supplementAllowed .bakers s = false := by
  cases s <;> rfl

/-- Art. 2, point 3: the terms for baker's honey in a compound food. -/
inductive Term where
  /-- "honey". -/
  | honey
  /-- "baker's honey" (Annex I, point 3). -/
  | bakersHoney
  deriving DecidableEq, Repr

/-- Art. 2, point 3: in a compound food containing baker's honey the name of the food may use
    either term, the list of ingredients must use "baker's honey". -/
def compoundTermsOk (_nameTerm listTerm : Term) : Bool :=
  listTerm == .bakersHoney

/-- Art. 3: bulk containers, packaging and sales documentation of baker's honey show the full
    name of Annex I, point 3. -/
def art3Ok (p : Product) (fullNameShown : Bool) : Bool :=
  p != .bakers || fullNameShown

/-! ## Art. 2, point 4: origin labelling -/

/-- Art. 2, point 4(a): one country of harvest in the blend, with its share in weight
    (basis points) from the operator's traceability documentation. -/
structure Origin where
  /-- ISO 3166-1 alpha-2 code of the country. -/
  country : String
  /-- A Member State (for the earlier "blend of EU honeys" wordings). -/
  inEU : Bool
  /-- Share in weight, in basis points. -/
  shareBp : Nat
  deriving DecidableEq, Repr

/-- Art. 2, point 4(a): the countries of harvest of a honey. -/
abbrev Blend := List Origin

/-- Helper for Art. 2, point 4(a): a blend description is consistent (distinct countries,
    shares summing to 100 %). -/
def Blend.wf (b : Blend) : Bool :=
  decide (b.map Origin.country).Nodup && (b.map Origin.shareBp).sum == 10000

/-- Art. 2, point 4(a), third subparagraph: the full name of the country or, for packages
    under 30 g, the ISO 3166-1 alpha-2 code. -/
inductive NameForm where
  /-- The name of the country. -/
  | fullName
  /-- The two-letter code. -/
  | isoCode
  deriving DecidableEq, Repr

/-- Art. 2, point 4(a): one country on the label, with an optional percentage (basis
    points). -/
structure Entry where
  /-- The country, as ISO code. -/
  country : String
  /-- How the country is written. -/
  form : NameForm := .fullName
  /-- The percentage given, in basis points. -/
  percentBp : Option Nat := none
  deriving DecidableEq, Repr

/-- Original Art. 2(4)(a) and Art. 2, point 4(a), as replaced by Directive 2014/63: the blend
    wordings that could replace the list of countries. -/
inductive BlendWording where
  /-- "blend of EC honeys" / "blend of EU honeys". -/
  | eu
  /-- "blend of non-EC honeys" / "blend of non-EU honeys". -/
  | nonEU
  /-- "blend of EC and non-EC honeys" / "blend of EU and non-EU honeys". -/
  | mixed
  deriving DecidableEq, Repr

/-- Art. 2, point 4(a): the origin statement on the label. -/
inductive OriginStatement where
  /-- The countries, in the order shown. -/
  | countries (entries : List Entry)
  /-- A blend wording (abolished by Directive 2024/1438). -/
  | wording (w : BlendWording)
  deriving DecidableEq, Repr

/-- Art. 2, point 4(a): the origin labelling of a pack. -/
structure Label where
  /-- The origin statement. -/
  origin : OriginStatement
  /-- The countries are in the principal field of vision. -/
  principalField : Bool
  /-- Net quantity of honey in the package, in grammes. -/
  netGrams : Nat
  deriving DecidableEq, Repr

/-- The three versions of Art. 2, point 4(a). -/
inductive OriginRegime where
  /-- Original text (2001): "EC" blend wordings. -/
  | original2001
  /-- As replaced by Directive 2014/63: "EU" blend wordings. -/
  | dir2014_63
  /-- As replaced by Directive 2024/1438: countries in descending order with percentages. -/
  | dir2024_1438
  deriving DecidableEq, Repr

/-- Original Art. 2(4)(a) and Directive 2014/63, Art. 1(1): the text of the blend wordings. -/
def wordingText : OriginRegime → BlendWording → String
  | .original2001, .eu => "blend of EC honeys"
  | .original2001, .nonEU => "blend of non-EC honeys"
  | .original2001, .mixed => "blend of EC and non-EC honeys"
  | _, .eu => "blend of EU honeys"
  | _, .nonEU => "blend of non-EU honeys"
  | _, .mixed => "blend of EU and non-EU honeys"

/-- Original Art. 2(4)(a) and Directive 2014/63: the wording that fits a blend. -/
def expectedWording (b : Blend) : BlendWording :=
  if b.all Origin.inEU then .eu else if b.all (fun o => !o.inEU) then .nonEU else .mixed

/-- Art. 2, point 4(a): the share of a country in the blend (0 if absent). -/
def shareOf (b : Blend) (c : String) : Nat :=
  ((b.find? (fun o => o.country == c)).map Origin.shareBp).getD 0

/-- Art. 2, point 4(a): the label names exactly the countries of the blend, each once. -/
def countriesMatch (b : Blend) (es : List Entry) : Bool :=
  es.length == b.length && decide (es.map Entry.country).Nodup &&
    es.all (fun e => b.any (fun o => o.country == e.country))

/-- Helper for Art. 2, point 4(a): a list of shares is in descending order. -/
def nonIncreasing : List Nat → Bool
  | a :: b :: t => decide (b ≤ a) && nonIncreasing (b :: t)
  | _ => true

/-- Art. 2, point 4(a): the actual shares in the order of the label. -/
def sharesAlong (b : Blend) (es : List Entry) : List Nat :=
  es.map (fun e => shareOf b e.country)

/-- Art. 2, point 4(a), first subparagraph: the tolerance for each share, 5 % (read as 500
    basis points, see Assumptions). -/
def toleranceBp : Nat := 500

/-- Art. 2, point 4(a), first subparagraph: the declared percentage is within the tolerance
    of the actual share. -/
def withinTolerance (actual declared : Nat) : Bool :=
  decide (declared ≤ actual + toleranceBp) && decide (actual ≤ declared + toleranceBp)

/-- Art. 2, point 4(a), second subparagraph, with recital 5 of Directive 2024/1438: the Member
    State option is open for more than four countries whose four largest shares exceed 50 %
    and only when the fifth share is smaller than the fourth. -/
def optionAvailable (b : Blend) (es : List Entry) : Bool :=
  let s := sharesAlong b es
  decide (4 < es.length) && decide (5000 < (s.take 4).sum) && decide (s.getD 4 0 < s.getD 3 0)

/-- Art. 2, point 4(a): how many leading entries need a percentage: none for a single
    country, four under the Member State option, all otherwise. -/
def needUpTo (msOption : Bool) (b : Blend) (es : List Entry) : Nat :=
  if b.length ≤ 1 then 0 else if msOption && optionAvailable b es then 4 else es.length

/-- Art. 2, point 4(a): one entry is correct: the two-letter code only under 30 g, and the
    percentage present where needed and within the tolerance where given. -/
def entryOk (b : Blend) (small needPct : Bool) (e : Entry) : Bool :=
  (e.form == .fullName || small) &&
    match e.percentBp with
    | none => !needPct
    | some p => withinTolerance (shareOf b e.country) p

/-- Helper for Art. 2, point 4(a): all entries are correct, from position `i`. -/
def entriesOk (b : Blend) (small : Bool) (n : Nat) : Nat → List Entry → Bool
  | _, [] => true
  | i, e :: es => entryOk b small (decide (i < n)) e && entriesOk b small n (i + 1) es

/-- Art. 2, point 4(a), as replaced by Directive 2024/1438: compliance of the origin labelling,
    where `msOption` says whether the Member State of marketing used the option of the second
    subparagraph. -/
def compliant2024 (msOption : Bool) (b : Blend) (l : Label) : Bool :=
  match l.origin with
  | .wording _ => false
  | .countries es =>
      countriesMatch b es && nonIncreasing (sharesAlong b es) &&
        (decide (b.length ≤ 1) || l.principalField) &&
        entriesOk b (decide (l.netGrams < 30)) (needUpTo msOption b es) 0 es

/-- Original Art. 2(4)(a) and Directive 2014/63: the countries, or for honey from more than one
    country the fitting blend wording. -/
def compliantOld (b : Blend) (l : Label) : Bool :=
  match l.origin with
  | .countries es => countriesMatch b es
  | .wording w => decide (2 ≤ b.length) && w == expectedWording b

/-- Art. 2, point 4(a): compliance under a given version. -/
def compliantUnder (r : OriginRegime) (msOption : Bool) (b : Blend) (l : Label) : Bool :=
  match r with
  | .dir2024_1438 => compliant2024 msOption b l
  | _ => compliantOld b l

/-- Art. 2, point 4(a): a label meeting the 2024 rule also met the earlier rules. -/
theorem new_implies_old (ms : Bool) (b : Blend) (l : Label) (h : compliant2024 ms b l = true) :
    compliantOld b l = true := by
  unfold compliant2024 at h
  unfold compliantOld
  split at h
  · simp at h
  · rename_i es heq
    rw [heq]
    simp only [Bool.and_eq_true] at h
    exact h.1.1.1

/-- Art. 2, point 4(a): blend wordings are no longer allowed. -/
theorem wording_not_2024 (ms : Bool) (b : Blend) (w : BlendWording) (pf : Bool) (g : Nat) :
    compliant2024 ms b ⟨.wording w, pf, g⟩ = false := rfl

/-- Art. 2, point 4(a), second subparagraph: the option needs more than four countries. -/
theorem option_needs_five (b : Blend) (es : List Entry) (h : es.length ≤ 4) :
    optionAvailable b es = false := by
  simp [optionAvailable]
  omega

/-- Recital 5 of Directive 2024/1438: a fifth share equal to the fourth bars the option. -/
theorem option_tie_excluded (b : Blend) (es : List Entry)
    (h : (sharesAlong b es).getD 4 0 = (sharesAlong b es).getD 3 0) :
    optionAvailable b es = false := by
  unfold optionAvailable
  simp only [h, Nat.lt_irrefl]
  simp

/-- Helper for Art. 2, point 4(a): an entry correct with a percentage requirement is correct
    without it. -/
theorem entryOk_weaken (b : Blend) (small : Bool) (e : Entry) {p q : Bool}
    (hqp : q = true → p = true) (h : entryOk b small p e = true) :
    entryOk b small q e = true := by
  cases hp : e.percentBp <;> cases p <;> cases q <;> simp_all [entryOk]

/-- Helper for Art. 2, point 4(a): requiring percentages for fewer entries keeps compliance. -/
theorem entriesOk_mono (b : Blend) (small : Bool) {m n : Nat} (hmn : m ≤ n) :
    ∀ (i : Nat) (es : List Entry), entriesOk b small n i es = true →
      entriesOk b small m i es = true
  | _, [] => fun _ => rfl
  | i, e :: es => by
    intro h
    simp only [entriesOk, Bool.and_eq_true] at h ⊢
    refine ⟨entryOk_weaken b small e ?_ h.1, entriesOk_mono b small hmn (i + 1) es h.2⟩
    intro hq
    simp only [decide_eq_true_eq] at hq ⊢
    omega

/-- Helper for Art. 2, point 4(a): the option never asks for more percentages. -/
theorem needUpTo_le (b : Blend) (es : List Entry) : needUpTo true b es ≤ needUpTo false b es := by
  unfold needUpTo
  by_cases h1 : b.length ≤ 1
  · simp [h1]
  · simp only [h1]
    cases h2 : optionAvailable b es
    · simp
    · have : 4 < es.length := by
        simp only [optionAvailable, Bool.and_eq_true, decide_eq_true_eq] at h2
        exact h2.1.1
      simp <;> omega

/-- Art. 2, point 4(a), with recital 5 of Directive 2024/1438: a label meeting the standard
    rule is compliant also where the Member State used the option. -/
theorem standard_ok_under_option (b : Blend) (l : Label) (h : compliant2024 false b l = true) :
    compliant2024 true b l = true := by
  unfold compliant2024 at h ⊢
  split at h
  · simp at h
  · rename_i es heq
    simp only [Bool.and_eq_true] at h ⊢
    exact ⟨h.1, entriesOk_mono b _ (needUpTo_le b es) 0 es h.2⟩

/-- Art. 2, point 4(a): the two-letter code needs a package under 30 g. -/
theorem isoCode_needs_small (b : Blend) (n : Bool) (e : Entry) (he : e.form = .isoCode)
    (h : entryOk b false n e = true) : False := by
  simp [entryOk, he] at h

/-- Art. 2, point 4(a): a declared percentage more than 5 points off is not within the
    tolerance. -/
theorem tolerance_bound (a d : Nat) (h : withinTolerance a d = true) :
    d ≤ a + 500 ∧ a ≤ d + 500 := by
  unfold withinTolerance toleranceBp at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact h

/-! ## Application dates of the origin rules -/

/-- Directive 2014/63, Art. 2(2): application of the amended Directive from 24 June 2015. -/
def apply2015 : Date := ⟨2015, 6, 24⟩

/-- Directive 2024/1438, Art. 7: publication in the Official Journal, 24 May 2024. -/
def published2024 : Date := ⟨2024, 5, 24⟩

/-- Directive 2024/1438, Art. 7: entry into force on 13 June 2024. -/
def inForce2024 : Date := ⟨2024, 6, 13⟩

/-- Directive 2024/1438, Art. 5(1): transposition by 14 December 2025. -/
def transposition2024 : Date := ⟨2025, 12, 14⟩

/-- Directive 2024/1438, Art. 5(1): national measures apply from 14 June 2026. -/
def apply2026 : Date := ⟨2026, 6, 14⟩

/-- Art. 4, second paragraph: methods to detect adulterated honey by 14 June 2028. -/
def adulterationMethodsBy : Date := ⟨2028, 6, 14⟩

/-- Art. 4a(1), second subparagraph: delegated acts of points (b) to (e) by 14 June 2029. -/
def delegatedActsBy : Date := ⟨2029, 6, 14⟩

/-- Directive 2024/1438, Art. 7: the twentieth day after 24 May 2024 is 13 June 2024. -/
theorem inForce2024_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published2024 none = inForce2024 := by
  decide

/-- Directive 2024/1438 and Arts. 4 and 4a: the dates are in order. -/
theorem dates2024_ordered :
    inForce2024 < transposition2024 ∧ transposition2024 < apply2026 ∧
      apply2026 < adulterationMethodsBy ∧ adulterationMethodsBy < delegatedActsBy := by
  decide

/-- Art. 2, point 4(a), with Art. 3 of Directive 2014/63 and Art. 6 of Directive 2024/1438:
    the version governing a product placed on the market or labelled on date `d` (such
    products may be marketed until stocks are exhausted). -/
def regimeAt (d : Date) : OriginRegime :=
  if d < apply2015 then .original2001 else if d < apply2026 then .dir2014_63 else .dir2024_1438

/-- Art. 2, point 4(a): from 14 June 2026 the 2024 rule governs. -/
theorem regimeAt_new {d : Date} (h : apply2026 ≤ d) : regimeAt d = .dir2024_1438 := by
  have h15 : apply2015.toDays < apply2026.toDays := by decide
  have h' : apply2026.toDays ≤ d.toDays := h
  have h1 : ¬ d < apply2015 := fun h2 => by
    have : d.toDays < apply2015.toDays := h2
    omega
  have h2 : ¬ d < apply2026 := fun h3 => by
    have : d.toDays < apply2026.toDays := h3
    omega
  simp [regimeAt, h1, h2]

/-- Directive 2024/1438, Art. 6: may a product placed on the market or labelled on `d` be
    marketed (stocks included) with this label. -/
def mayMarket (d : Date) (msOption : Bool) (b : Blend) (l : Label) : Bool :=
  compliantUnder (regimeAt d) msOption b l

/-- Directive 2024/1438, Art. 6: a label meeting the new rule may be used at any date. -/
theorem new_label_always_ok (d : Date) (ms : Bool) (b : Blend) (l : Label)
    (h : compliant2024 ms b l = true) : mayMarket d ms b l = true := by
  unfold mayMarket compliantUnder
  split
  · exact h
  · exact new_implies_old ms b l h

/-! ## Art. 2, points 4(b) and 5: Regulation 1169/2011 -/

/-- Art. 2, point 4(b): the origin is a mandatory particular under Art. 9 of Regulation
    1169/2011 (`FoodInformation.Particular.origin`). -/
def asFood (f : FoodInformation.Food) : FoodInformation.Food :=
  { f with originRequired := true }

/-- Art. 2, point 4(b): on a prepacked honey whose largest surface is at least 10 cm2 and that
    is not in a marked reusable glass bottle, the origin is required. -/
theorem origin_mandatory (f : FoodInformation.Food) (h1 : f.reusableGlassBottle = false)
    (h2 : 1000 ≤ f.largestSurface) : (asFood f).requires .origin = true := by
  simp [asFood, FoodInformation.Food.requires, FoodInformation.Food.tiny, h1]
  omega

/-- Art. 2, point 4(b), with Art. 16(2) of Regulation 1169/2011 and C-113/15 (grounds): no
    origin on a package whose largest surface is under 10 cm2. -/
theorem origin_not_on_tiny (f : FoodInformation.Food) (h : f.largestSurface < 1000) :
    (asFood f).requires .origin = false := by
  simp [asFood, FoodInformation.Food.requires, FoodInformation.Food.tiny, h]

/-- C-113/15, operative part: a portion of honey in a sealed portion-cup supplied in cartons to
    mass caterers is pre-packaged where the caterer sells portions separately or offers them
    as part of meals for an all-inclusive price. -/
def portionIsPrepacked (soldSeparately partOfAllInclusiveMeal : Bool) : Bool :=
  soldSeparately || partOfAllInclusiveMeal

/-- Art. 2, point 5: the constituents of a honey. -/
inductive Constituent where
  /-- Pollen, a natural constituent particular to honey. -/
  | pollen
  /-- Sugars and the other constituents of honey. -/
  | honeyMatter
  deriving DecidableEq, Repr

/-- Art. 2, point 5: pollen is not an ingredient within Art. 2(2)(f) of Regulation 1169/2011
    (this is without prejudice to Regulation 1829/2003 and C-442/09 Bablok). -/
def ingredientsForFIC (cs : List Constituent) : List Constituent :=
  cs.filter (· != .pollen)

/-- Art. 2, point 5: pollen never appears among the ingredients. -/
theorem pollen_not_ingredient (cs : List Constituent) : Constituent.pollen ∉ ingredientsForFIC cs := by
  simp [ingredientsForFIC]

/-! ## Annex II: composition criteria -/

/-- Annex II: the parameters of the table. -/
inductive Param where
  /-- Point 1.1: fructose and glucose (sum), tenths of g/100 g. -/
  | fructoseGlucose
  /-- Point 1.2: sucrose, tenths of g/100 g. -/
  | sucrose
  /-- Point 2: moisture, tenths of a percent. -/
  | moisture
  /-- Point 3: water-insoluble content, mg/100 g. -/
  | insoluble
  /-- Point 4: electrical conductivity, µS/cm. -/
  | conductivity
  /-- Point 5: free acid, tenths of milli-equivalents per kg. -/
  | freeAcid
  /-- Point 6(a): diastase activity, tenths of Schade units. -/
  | diastase
  /-- Point 6(b): HMF, tenths of mg/kg. -/
  | hmf
  deriving DecidableEq, Repr

/-- Annex II: the kind of bound of a row. -/
inductive Bound where
  /-- "not less than". -/
  | atLeast
  /-- "not more than". -/
  | atMost
  /-- No criterion (the exceptions of point 4). -/
  | none
  deriving DecidableEq, Repr

/-- Annex II: one row of the table. -/
structure Row where
  /-- The parameter. -/
  param : Param
  /-- The category of honey, as in the Annex. -/
  category : String
  /-- The kind of bound. -/
  bound : Bound
  /-- The value, in the units of `Param`. -/
  value : Nat
  deriving DecidableEq, Repr

/-- Annex II, points 1 to 6: the composition criteria, row by row. -/
def annexIITable : List Row :=
  [ ⟨.fructoseGlucose, "blossom honey", .atLeast, 600⟩,
    ⟨.fructoseGlucose, "honeydew honey, blends of honeydew honey with blossom honey", .atLeast, 450⟩,
    ⟨.sucrose, "in general", .atMost, 50⟩,
    ⟨.sucrose, "false acacia, alfalfa, Menzies Banksia, French honeysuckle, red gum, leatherwood, Citrus spp.", .atMost, 100⟩,
    ⟨.sucrose, "lavender, borage", .atMost, 150⟩,
    ⟨.moisture, "in general", .atMost, 200⟩,
    ⟨.moisture, "heather (Calluna) and baker's honey in general", .atMost, 230⟩,
    ⟨.moisture, "baker's honey from heather (Calluna)", .atMost, 250⟩,
    ⟨.insoluble, "in general", .atMost, 100⟩,
    ⟨.insoluble, "pressed honey", .atMost, 500⟩,
    ⟨.conductivity, "honey not listed below, and blends of these honeys", .atMost, 800⟩,
    ⟨.conductivity, "honeydew and chestnut honey and blends of these except with those listed below", .atLeast, 800⟩,
    ⟨.conductivity, "exceptions: strawberry tree, bell heather, eucalyptus, lime, ling heather, manuka or jelly bush, tea tree", .none, 0⟩,
    ⟨.freeAcid, "in general", .atMost, 500⟩,
    ⟨.freeAcid, "baker's honey", .atMost, 800⟩,
    ⟨.diastase, "in general, except baker's honey", .atLeast, 80⟩,
    ⟨.diastase, "honeys with low natural enzyme content and HMF not more than 15 mg/kg", .atLeast, 30⟩,
    ⟨.hmf, "in general, except baker's honey", .atMost, 400⟩,
    ⟨.hmf, "honeys of declared origin from regions with tropical climate and blends of these honeys", .atMost, 800⟩ ]

/-- Annex II: 19 rows. -/
theorem annexIITable_length : annexIITable.length = 19 := rfl

/-- Annex II, point 2: the moisture rows. -/
def moistureRows : List Row := annexIITable.filter (·.param == .moisture)

/-- Annex II, point 2: the general moisture limit, 20 %, is the lowest moisture limit of the
    table. -/
theorem general_moisture_lowest :
    moistureRows.head?.map Row.value = some 200 ∧ moistureRows.all (fun r => decide (200 ≤ r.value)) = true := by
  decide

/-- Annex II, point 1.1: the origin class for the sugar criterion. -/
inductive SugarClass where
  /-- Blossom honey. -/
  | blossom
  /-- Honeydew honey and blends of honeydew honey with blossom honey. -/
  | honeydewOrBlend
  deriving DecidableEq, Repr

/-- Annex II, point 1.2: the sucrose class. -/
inductive SucroseClass where
  /-- In general. -/
  | general
  /-- False acacia, alfalfa, Menzies Banksia, French honeysuckle, red gum, leatherwood,
      Citrus spp. -/
  | tenGrams
  /-- Lavender, borage. -/
  | fifteenGrams
  deriving DecidableEq, Repr

/-- Annex II, point 4: the conductivity class. -/
inductive ConductivityClass where
  /-- Honey not listed below and blends of these honeys. -/
  | general
  /-- Honeydew and chestnut honey and blends of these (except with the listed exceptions). -/
  | honeydewChestnut
  /-- The listed exceptions (strawberry tree, bell heather, eucalyptus, lime, ling heather,
      manuka, tea tree). -/
  | exempt
  deriving DecidableEq, Repr

/-- Annex II: a honey and its analysis (after processing and blending for point 6). -/
structure Sample where
  /-- Annex I, point 3: baker's honey. -/
  bakers : Bool := false
  /-- Point 1.1 class. -/
  sugarClass : SugarClass := .blossom
  /-- Point 1.2 class. -/
  sucroseClass : SucroseClass := .general
  /-- Point 2: heather (Calluna). -/
  heather : Bool := false
  /-- Point 3: pressed honey. -/
  pressed : Bool := false
  /-- Point 4 class. -/
  conductivityClass : ConductivityClass := .general
  /-- Point 6(a): low natural enzyme content (for example citrus honeys). -/
  lowEnzyme : Bool := false
  /-- Point 6(b): declared origin from regions with tropical climate (or blends of these). -/
  tropical : Bool := false
  /-- Fructose and glucose, tenths of g/100 g. -/
  fructoseGlucose : Nat
  /-- Sucrose, tenths of g/100 g. -/
  sucrose : Nat
  /-- Moisture, tenths of a percent. -/
  moisture : Nat
  /-- Water-insoluble content, mg/100 g. -/
  insoluble : Nat
  /-- Electrical conductivity, µS/cm. -/
  conductivity : Nat
  /-- Free acid, tenths of milli-equivalents per kg. -/
  freeAcid : Nat
  /-- Diastase activity, tenths of Schade units. -/
  diastase : Nat
  /-- HMF, tenths of mg/kg. -/
  hmf : Nat
  deriving DecidableEq, Repr

/-- Annex II, point 1.1: the minimum of fructose and glucose. -/
def minFructoseGlucose : SugarClass → Nat
  | .blossom => 600
  | .honeydewOrBlend => 450

/-- Annex II, point 1.2: the maximum of sucrose. -/
def maxSucrose : SucroseClass → Nat
  | .general => 50
  | .tenGrams => 100
  | .fifteenGrams => 150

/-- Annex II, point 2: the maximum moisture: 20 % in general, 23 % for heather and for baker's
    honey, 25 % for baker's honey from heather. -/
def maxMoisture (bakers heather : Bool) : Nat :=
  if bakers && heather then 250 else if bakers || heather then 230 else 200

/-- Annex II, point 3: the maximum water-insoluble content. -/
def maxInsoluble (pressed : Bool) : Nat := if pressed then 500 else 100

/-- Annex II, point 4: the electrical conductivity criterion. -/
def conductivityOk : ConductivityClass → Nat → Bool
  | .general, c => decide (c ≤ 800)
  | .honeydewChestnut, c => decide (800 ≤ c)
  | .exempt, _ => true

/-- Annex II, point 5: the maximum free acid. -/
def maxFreeAcid (bakers : Bool) : Nat := if bakers then 800 else 500

/-- Annex II, point 6(a): diastase at least 8, or at least 3 for honeys with low natural enzyme
    content and HMF of at most 15 mg/kg; no criterion for baker's honey. -/
def diastaseOk (s : Sample) : Bool :=
  s.bakers || decide (80 ≤ s.diastase) ||
    (s.lowEnzyme && decide (s.hmf ≤ 150) && decide (30 ≤ s.diastase))

/-- Annex II, point 6(b): HMF at most 40 mg/kg, or 80 mg/kg for declared tropical origin; no
    criterion for baker's honey. -/
def hmfOk (s : Sample) : Bool :=
  s.bakers || decide (s.hmf ≤ if s.tropical then 800 else 400)

/-- Annex II, points 1 to 6: the composition criteria. -/
def compositionOk (s : Sample) : Bool :=
  decide (minFructoseGlucose s.sugarClass ≤ s.fructoseGlucose) &&
  decide (s.sucrose ≤ maxSucrose s.sucroseClass) &&
  decide (s.moisture ≤ maxMoisture s.bakers s.heather) &&
  decide (s.insoluble ≤ maxInsoluble s.pressed) &&
  conductivityOk s.conductivityClass s.conductivity &&
  decide (s.freeAcid ≤ maxFreeAcid s.bakers) &&
  diastaseOk s && hmfOk s

/-- Annex II, point 2: the general limit is the lowest moisture limit. -/
theorem maxMoisture_ge_general (b h : Bool) : 200 ≤ maxMoisture b h := by
  cases b <;> cases h <;> decide

/-- Annex II, point 2: the general limit applies to honey that is neither baker's honey nor
    heather honey. -/
theorem maxMoisture_general : maxMoisture false false = 200 := rfl

/-- Annex II, point 2: the moisture limit agrees with the table. -/
theorem maxMoisture_table :
    [maxMoisture false false, maxMoisture false true, maxMoisture true true] =
      moistureRows.map Row.value := by
  decide

/-- Annex II, point 2: the baker's honey limit is at least the limit for other honey. -/
theorem maxMoisture_bakers_ge (h : Bool) : maxMoisture false h ≤ maxMoisture true h := by
  cases h <;> decide

/-- Annex II, point 2: a drier honey also meets the moisture criterion. -/
theorem moisture_mono (b h : Bool) {m m' : Nat} (hm : m' ≤ m) (ok : m ≤ maxMoisture b h) :
    m' ≤ maxMoisture b h :=
  Nat.le_trans hm ok

/-- Annex II, point 4: conductivity is not monotone: 0,9 mS/cm fails in general but is required
    for honeydew honey. -/
theorem conductivity_not_monotone :
    conductivityOk .general 900 = false ∧ conductivityOk .honeydewChestnut 900 = true := by
  decide

/-- Annex II, point 6(a): below 8 Schade units a non-baker's honey complies only as a low
    enzyme honey with HMF of at most 15 mg/kg. -/
theorem low_diastase_needs_low_hmf (s : Sample) (hb : s.bakers = false) (hd : s.diastase < 80)
    (h : diastaseOk s = true) : s.lowEnzyme = true ∧ s.hmf ≤ 150 := by
  simp [diastaseOk, hb] at h
  rcases h with h | h
  · omega
  · exact ⟨h.1.1, h.1.2⟩

/-- Annex II: every criterion met by a honey is also met when the same honey is baker's
    honey (the baker's honey rows are never stricter). -/
theorem bakers_relaxes (s : Sample) (h : compositionOk { s with bakers := false } = true) :
    compositionOk { s with bakers := true } = true := by
  simp only [compositionOk, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  obtain ⟨⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, _⟩, _⟩ := h
  refine ⟨⟨⟨⟨⟨⟨⟨h1, h2⟩, Nat.le_trans h3 (maxMoisture_bakers_ge _)⟩, h4⟩, h5⟩, ?_⟩, ?_⟩, ?_⟩
  · exact Nat.le_trans h6 (by decide)
  · simp [diastaseOk]
  · simp [hmfOk]

/-- Annex II: a typical acacia honey (non-vacuity witness). -/
def acacia : Sample :=
  { sucroseClass := .tenGrams, fructoseGlucose := 710, sucrose := 62, moisture := 168,
    insoluble := 20, conductivity := 150, freeAcid := 105, diastase := 120, hmf := 85 }

/-- Annex II: the acacia honey meets the composition criteria. -/
theorem acacia_ok : compositionOk acacia = true := by decide

/-- Annex II, point 2: a heather honey at 21,5 % moisture complies, a blossom honey at the same
    moisture does not. -/
theorem heather_moisture :
    compositionOk { acacia with heather := true, moisture := 215 } = true ∧
      compositionOk { acacia with moisture := 215 } = false := by
  decide

/-- Art. 1: a product of Annex I must meet the requirements of Annex II (qualitative and
    composition criteria). -/
def meetsAnnexII (p : Product) (c : Condition) (s : Sample) : Bool :=
  qualitativeOk p c && compositionOk { s with bakers := p == .bakers }

/-! ## Arts. 4, 4a, 4b, 5, 6 and 7: implementing and delegated acts, platform -/

/-- Art. 4, fourth paragraph: the methods used until the implementing acts are adopted. -/
inductive MethodSource where
  /-- Methods laid down by implementing act (Art. 4, first and second paragraphs). -/
  | implementingAct
  /-- Internationally recognised validated methods, such as those of the Codex Alimentarius,
      whenever possible. -/
  | internationalValidated
  deriving DecidableEq, Repr

/-- Art. 4, fourth paragraph: Member States use international methods until the implementing
    act is adopted. -/
def methodSource (implementingActAdopted : Bool) : MethodSource :=
  if implementingActAdopted then .implementingAct else .internationalValidated

/-- Art. 4a(1): the subjects of the delegated acts. -/
inductive DelegatedSubject where
  /-- (a) the criterion of "mainly" for floral or vegetable origin. -/
  | mainly
  /-- (b) composition criteria against enzyme destruction (invertase index). -/
  | enzymes
  /-- (c) criteria on pollen removal and the pollen spectrum. -/
  | pollen
  /-- (d) minimal pollen content in baker's honey. -/
  | bakersPollen
  /-- (e) place of harvest and Union-wide traceability. -/
  | traceability
  deriving DecidableEq, Repr

/-- Art. 4a(1), second subparagraph: the deadline of each delegated act, 14 June 2029 for
    points (b) to (e), none for point (a). -/
def delegatedDeadline : DelegatedSubject → Option Date
  | .mainly => none
  | _ => some delegatedActsBy

/-- Art. 4b(1): the members of the platform. -/
inductive PlatformMember where
  /-- (a) Member States, competent authorities and designated laboratories. -/
  | memberStates
  /-- (b) stakeholders in the honey supply chain. -/
  | supplyChain
  /-- (c) civil society. -/
  | civilSociety
  /-- (d) experts appointed in a personal capacity. -/
  | personalCapacity
  /-- (e) academia. -/
  | academia
  deriving DecidableEq, Repr

/-- Art. 4b(2): the tasks of the platform. -/
inductive PlatformTask where
  /-- (a) data on methods to detect adulteration. -/
  | adulterationMethods
  /-- (b) recommendations for a Union traceability system. -/
  | traceability
  /-- (c) recommendations on updating the composition criteria. -/
  | compositionCriteria
  /-- (d) recommendations on a Union reference laboratory. -/
  | referenceLaboratory
  deriving DecidableEq, Repr

/-- Art. 4b(1): the five member groups. -/
def platformMembers : List PlatformMember :=
  [.memberStates, .supplyChain, .civilSociety, .personalCapacity, .academia]

/-- Art. 4b(2): the four tasks. -/
def platformTasks : List PlatformTask :=
  [.adulterationMethods, .traceability, .compositionCriteria, .referenceLaboratory]

/-- Art. 4b(1): every member group is listed. -/
theorem platformMembers_complete (m : PlatformMember) : m ∈ platformMembers := by
  cases m <;> decide

/-- Art. 4b(2): every task is listed. -/
theorem platformTasks_complete (t : PlatformTask) : t ∈ platformTasks := by
  cases t <;> decide

/-- Art. 4b(3): the platform is chaired by the Commission, which adopts its rules and may invite
    ad hoc experts. -/
def platformChair : String := "European Commission"

/-- Art. 5: a national provision on products of Annex I, either one the Directive provides for
    (the option of Art. 2, point 4(a), second subparagraph) or another. -/
inductive NationalProvision where
  /-- The Member State option for blends of more than four countries. -/
  | blendOption
  /-- Any other national provision. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 5: Member States adopt no national provisions not provided for by the Directive. -/
def nationalProvisionAllowed : NationalProvision → Bool
  | .blendOption => true
  | .other => false

/-- Art. 6(2): Directive 2014/63 was published on 3 June 2014. -/
def published2014 : Date := ⟨2014, 6, 3⟩

/-- Art. 6(2): the delegation runs from 23 June 2014. -/
def delegationStart : Date := ⟨2014, 6, 23⟩

/-- Art. 6(2): 23 June 2014 is the entry into force of Directive 2014/63 (twentieth day after
    publication). -/
theorem delegationStart_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published2014 none = delegationStart := by
  decide

/-- Art. 6(2): the end of the `k`th five-year period (k = 0 for the first). -/
def periodEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 6(2): the first period ends on 23 June 2019. -/
theorem periodEnd_zero : periodEnd 0 = ⟨2019, 6, 23⟩ := by decide

/-- Art. 6(2): the Commission's report is due no later than nine months before the end of the
    period. -/
def reportTimely (k : Nat) (report : Date) : Bool := decide (report.addMonths 9 ≤ periodEnd k)

/-- Art. 6(2): an opposition to the tacit extension is timely no later than three months
    before the end of the period. -/
def oppositionTimely (k : Nat) (opposition : Date) : Bool :=
  decide (opposition.addMonths 3 ≤ periodEnd k)

/-- Art. 6(5): the end of the objection period, two months after notification, extended by two
    months at the initiative of the Parliament or the Council. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 6(5): the objection period ends no earlier than the notification. -/
theorem notified_le_objectionEnd {n : Date} (hn : n.Valid) (e : Bool) :
    n ≤ objectionPeriodEnd n e :=
  Date.toDays_le_addMonths hn _

/-- Art. 6(5): a notification of 30 December 2026 is open to objection until 28 February 2027,
    or 30 April 2027 if extended. -/
theorem objection_example :
    objectionPeriodEnd ⟨2026, 12, 30⟩ false = ⟨2027, 2, 28⟩ ∧
      objectionPeriodEnd ⟨2026, 12, 30⟩ true = ⟨2027, 4, 30⟩ := by
  decide

/-- Art. 6(5): a delegated act enters into force only without objection, either after the
    period or once both institutions said they will not object. -/
def delegatedActEntersIntoForce (objection bothSaidNoObjection periodExpired : Bool) : Bool :=
  !objection && (periodExpired || bothSaidNoObjection)

/-- Art. 7(2): examination procedure (Art. 5 of Regulation 182/2011, reused from
    `Institutions.Comitology`): a positive opinion means adoption, a negative one bars it
    (Art. 5(3) of Regulation 182/2011), and where the committee delivers no opinion the
    Commission does not adopt the draft implementing act (Art. 7(2), second subparagraph, with
    the third subparagraph of Art. 5(4) of Regulation 182/2011). -/
def art7Outcome : EuLaw.Institutions.Comitology.Opinion → EuLaw.Institutions.Comitology.Outcome
  | .positive => .mustAdopt
  | .negative => .cannotAdopt
  | .noOpinion => .cannotAdopt

/-- Art. 7(2): only a positive opinion of the committee allows adoption. -/
theorem art7_only_positive (o : EuLaw.Institutions.Comitology.Opinion)
    (h : art7Outcome o ≠ .cannotAdopt) : o = .positive := by
  cases o <;> simp_all [art7Outcome]

/-! ## Arts. 8 to 11: repeal, transposition, entry into force -/

/-- Art. 10: the Directive was published on 12 January 2002 (OJ L 10). -/
def published2002 : Date := ⟨2002, 1, 12⟩

/-- Art. 10: in force on the 20th day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published2002 none

/-- Art. 10: the Directive entered into force on 1 February 2002. -/
theorem inForce_eq : inForce = ⟨2002, 2, 1⟩ := by decide

/-- Art. 8: Directive 74/409/EEC is repealed with effect from 1 August 2003; Art. 9: the date
    of transposition and of the authorisation of conforming products. -/
def from2003 : Date := ⟨2003, 8, 1⟩

/-- Art. 9: non-conforming products are prohibited from 1 August 2004. -/
def from2004 : Date := ⟨2004, 8, 1⟩

/-- Art. 9: the status of a product under the transitional rules. -/
inductive Status where
  /-- Marketing authorised under the Directive. -/
  | authorised
  /-- Marketing prohibited. -/
  | prohibited
  /-- Stocks labelled before 1 August 2004 under Directive 74/409/EEC, until they run out. -/
  | stocks
  /-- Not yet governed by the national measures (earlier law). -/
  | earlierLaw
  deriving DecidableEq, Repr

/-- Art. 9, second and third paragraphs: the status on date `d` of a product that conforms or
    not, and was or not labelled before 1 August 2004 under Directive 74/409/EEC. -/
def art9Status (d : Date) (conforms labelledUnder74Before2004 : Bool) : Status :=
  if conforms then (if from2003 ≤ d then .authorised else .earlierLaw)
  else if d < from2004 then .earlierLaw
  else if labelledUnder74Before2004 then .stocks else .prohibited

/-- Art. 8: references to Directive 74/409/EEC are read as references to this Directive. -/
def repealedAct : String := "Directive 74/409/EEC"

/-- Art. 11: the Directive is addressed to the Member States. -/
def addressees : String := "the Member States"

/-! ## Arts. 3, 4a and 6(3): baker's honey documents, delegated act conditions, revocation -/

/-- Art. 3: the three supports that must show the full name of baker's honey. -/
structure BakersSupports where
  bulkContainers : Bool
  packaging : Bool
  salesDocumentation : Bool
  deriving DecidableEq, Repr

/-- Art. 3: each support clearly indicates the full name of Annex I, point 3. -/
def art3AllSupports (p : Product) (s : BakersSupports) : Bool :=
  art3Ok p (s.bulkContainers && s.packaging && s.salesDocumentation)

/-- Art. 4a: a draft delegated act under paragraph 1 or 2. -/
structure DelegatedDraft where
  subject : DelegatedSubject
  adoptedOn : Date
  /-- Art. 4a(1), third subparagraph: feasibility study carried out beforehand. -/
  feasibilityStudy : Bool
  /-- For point (e): the study analyses digital solutions (e.g. a unique identifier code). -/
  digitalSolutionsAnalysed : Bool := false
  /-- Art. 4a(1), fourth subparagraph: transitional arrangements for products already on the
      market. -/
  transitionalArrangements : Bool
  deriving DecidableEq, Repr

/-- Art. 4a(1): the draft meets the conditions of the empowerment; the deadline is a duty of
    the Commission, so a late act is flagged separately (`DelegatedDraft.late`). -/
def DelegatedDraft.conditionsMet (d : DelegatedDraft) : Bool :=
  d.feasibilityStudy && d.transitionalArrangements &&
    (d.subject != .traceability || d.digitalSolutionsAnalysed)

/-- Art. 4a(1), second subparagraph: adopted after 14 June 2029 for points (b) to (e). -/
def DelegatedDraft.late (d : DelegatedDraft) : Bool :=
  match delegatedDeadline d.subject with
  | some dl => decide (dl < d.adoptedOn)
  | none => false

/-- Art. 4a(2): Annex II may be amended only to adapt its composition criteria to those of a
    delegated act under point (b) of paragraph 1. -/
def annexIIAmendmentAllowed (basedOnEnzymeAct : Bool) : Bool := basedOnEnzymeAct

/-- Art. 6(3): a revocation takes effect the day after its publication or on a later date it
    states; it does not affect delegated acts already in force. -/
def revocationTakesEffect (published : Date) (stated : Option Date) : Date :=
  match stated with
  | some d => if published.addDays 1 ≤ d then d else published.addDays 1
  | none => published.addDays 1

/-- Art. 6(3): a delegated act in force before the revocation takes effect stays valid. -/
def actStillValid (actInForce : Date) (published : Date) (stated : Option Date) : Bool :=
  decide (actInForce < revocationTakesEffect published stated)

end EuLaw.Food.Honey
