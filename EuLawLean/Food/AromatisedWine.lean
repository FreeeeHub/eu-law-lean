import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Agriculture.CMO.MarketingStandards
import EuLawLean.Food.FoodInformation

/-!
# Aromatised wine products, Regulation (EU) No 251/2014

Regulation (EU) No 251/2014 of the European Parliament and of the Council of 26 February 2014
on the definition, description, presentation and labelling of aromatised wine products and
repealing Council Regulation (EEC) No 1601/91 (OJ L 84, 20.3.2014, p. 14), corrected by the
corrigendum OJ L 105, 8.4.2014, p. 12, ELI <http://data.europa.eu/eli/reg/2014/251/oj>.

Version used: consolidated version 02014R0251-20260318, retrieved from CELLAR. It includes both
amending acts recorded by CELLAR, read in this run in their own text:
* M1 Regulation (EU) 2021/2117 (OJ L 435, 6.12.2021), Art. 3: new title and Art. 1(1) (the
  geographical indications leave the Regulation), Art. 2 point 3 deleted, Art. 5(4) replaced and
  Art. 5(6), (7) added, Art. 6a inserted, Art. 8(2) replaced, Art. 9 and Chapter III (Arts. 10
  to 30) deleted, Art. 33 amended, Annex I point 1(a)(iv) (spirit drinks) added, vermouth no
  longer requires added alcohol, Annex II B(14) "Wino ziołowe" added. Art. 5(3) of 2021/2117:
  pending geographical indication files received before 7 December 2021 stay under the old
  rules. Art. 5(8): products meeting the labelling rules applicable before 8 December 2023 and
  produced and labelled before that date may be marketed until stocks are exhausted. Art. 6:
  Art. 3, point (5) (the new Art. 6a) applies from 8 December 2023. Its Art. 2 moves the
  register of aromatised wine geographical indications into Regulation (EU) No 1151/2012.
* M2 Regulation (EU) 2026/471 (OJ L, 2026/471, 26.2.2026), Art. 2: Art. 3(5) (de-alcoholised
  products), Art. 5(1a), Art. 6a(5), Art. 6b, Art. 8(1) replaced, Annex II B(8) Glühwein,
  B(9) Viiniglögi and B(12) Pelin replaced. Art. 6: entry into force on the twentieth day after
  publication (18 March 2026); the deferred dates (19 September 2027, 19 March 2030) concern
  only its Art. 1 (Regulation 1308/2013), whose Art. 119(1)(a) and (k) Art. 5(1a) here refers
  to. Its Art. 5 (stocks labelled before 19 September 2027) names grapevine products only.
CELLAR links one judgment interpreting the act, C-216/23 (8 May 2024), whose operative part was
read in this run (`cocktail_beer_excluded`). Pending proposals were not checked against their
text; none is modelled.

The figures in the task prompt were checked against the text. Arts. 10 to 30 (geographical
indications) do not exist any more: Chapter III was deleted by Regulation 2021/2117, so the
Regulation now only lets a geographical indication protected under Regulation 1151/2012
supplement or replace the sales denomination (Art. 5(4)) and fixes its language (Art. 8(2));
registration is outside this module. The 14.5 to 22 % and 4.5 to 14.5 % ranges are those of
Art. 3(2)(g) and (3)(g), not of Annex II.

Reuse: the Art. 119(1)(a) and (k) terms referred to by Art. 5(1a) come from
`EuLaw.Agriculture.CMO.MarketingStandards` (`term`, `producedByDealcRequired`); the Art. 9(1)
particulars, the Annex II allergens and `Food.allergens` of Regulation 1169/2011 (Art. 1(2),
Art. 6a) come from `EuLaw.Food.FoodInformation`; dates use `EuLaw.Time` and
`OfficialJournal.entryIntoForce`.

Units: alcoholic strengths in hundredths of % vol (as in `MarketingStandards`; note that
`FoodInformation` uses tenths); sugar (as invert sugar) and total acidity (as tartaric acid) in
tenths of a gram per litre; egg yolk in grams per litre; shares in basis points (1 % = 100).

## Checked figures and rules
* Art. 1(1), (3): definition, description, presentation and labelling of aromatised wine
  products placed on the Union market, wherever produced, and of those produced in the Union for
  export. Art. 1(2): Regulation 1169/2011 applies save as otherwise provided.
* Art. 2: sales denomination and description (point 3, geographical indication, deleted).
* Art. 3(1): three categories. Art. 3(2): aromatised wine: grapevine products of point 5 of
  Part IV of Annex II and points 1 and 3 to 9 of Part II of Annex VII to Regulation 1308/2013
  (not Retsina), at least 75 % of the volume, alcohol may be added, actual strength not less
  than 14.5 % and less than 22 % vol, total strength not less than 17.5 % vol. Art. 3(3):
  aromatised wine-based drink: points 1, 2 and 4 to 9 (not wines with added alcohol, not
  Retsina), at least 50 %, no added alcohol except where Annex II provides, actual strength not
  less than 4.5 % and less than 14.5 % vol. Art. 3(4): aromatised wine-product cocktail: points
  1, 2 and 4 to 11, at least 50 %, no added alcohol, actual strength more than 1.2 % and less
  than 10 % vol. Art. 3(5): products from de-alcoholised grapevine products may go below the
  minimum actual and total strengths of Art. 3 and Annex II.
* Art. 4(1): production according to Annexes I and II; Art. 4(3), (4): methods of analysis
  (OIV, national methods pending Union ones) and the oenological practices of Arts. 74, 75(4)
  and 80 of Regulation 1308/2013 (inputs).
* Art. 5(1): the Annex II denominations must be used, only for complying products; customary
  name may supplement. Art. 5(1a): terms of Art. 119(1)(a)(i), (ii) and (k) of Regulation
  1308/2013 for de-alcoholised products. Art. 5(2): only one denomination, except where Annex II
  provides otherwise. Art. 5(3): no "like", "type", "style", "made", "flavour" for
  non-complying beverages. Art. 5(4): a protected geographical indication may supplement or
  replace the denomination. Art. 5(5): no wine PDO or PGI as a supplement. Art. 5(6): additional
  export denominations allowed by the Member State. Art. 5(7): delegated acts on Annex II.
* Art. 6(1): extra-dry (sugar less than 30 g/l; for aromatised wines a minimum total strength
  of 15 % vol), dry (less than 50 g/l; 16 % vol), semi-dry (50 to less than 90 g/l), semi-sweet
  (90 to less than 130 g/l), sweet (130 g/l or more), as invert sugar; only semi-sweet and sweet
  may carry the sugar content. Art. 6(2): "sparkling": at least 95 % sparkling wine. Art. 6(3):
  main flavouring.
* Art. 6a(1) to (3): nutrition declaration and list of ingredients (Art. 9(1)(l) and (b) of
  Regulation 1169/2011); energy value only on the package with the full declaration by
  electronic means; ingredients by electronic means with allergens on the package as "contains";
  no user data collected or tracked, no marketing information. Art. 6a(4), (5): delegated acts.
* Art. 6b: mandatory particulars once per packaging.
* Art. 7: indicated provenance is the place of production, "produced in (...)".
* Art. 8(1): italic denominations of Annex II are not translated; the particulars of Arts. 6 and
  6a and the Art. 5(1a) terms, in words, in one or more official languages. Art. 8(2): the
  geographical indication in its registered language(s); a non-Latin name may also appear in
  official languages.
* Art. 31: Member States carry out the checks; Commission implementing acts on checks.
* Art. 32: exchange of information; delegated and implementing acts.
* Art. 33(2): delegations of Arts. 4(2), 32(2), 36(1) for five years from 27 March 2014;
  Art. 33(2a): Art. 5(7) from 7 December 2021, Art. 6a(4) from 8 December 2023; report nine
  months before the end, tacit extension unless opposed three months before the end.
  Art. 33(5): objection period of two months, extendable by two months.
* Art. 34: committee on aromatised wine products, examination procedure; no-opinion clause for
  the methods of analysis of Art. 4(3).
* Art. 35: Regulation 1601/91 repealed from 28 March 2015.
* Art. 36(1): transitional delegated measures until 28 March 2018. Art. 36(2), (3): stocks
  produced before 28 March 2015.
* Art. 37: entry into force on the seventh day after publication (27 March 2014); application
  from 28 March 2015; Art. 36(1) and (3) from 27 March 2014.
* Annex I: point 1 flavourings by category (spirit drinks up to 1 % of the volume for
  aromatised wines only), point 2 sweetening, point 3 alcohols that may be added, point 7
  alcoholic strength definitions.
* Annex II: the 24 sales denominations (6 aromatised wines, 14 aromatised wine-based drinks, 4
  cocktails) with their strengths, sugar, acidity, egg yolk and share conditions and the local
  reservation of Sangría/Sangria, Clarea and Aromatizovaný dezert.

## Findings
* Art. 6a(5) (inserted by Regulation 2026/471) empowers the Commission, but Art. 33(2a), (3) and
  (5) still list only Art. 6a(4): no duration, revocation or objection rule is stated for that
  power (`Power.start`).
* Dangling references to deleted provisions: Art. 5(5) ("Without prejudice to Article 26"),
  Art. 33(2), (3), (5) (Art. 28), Art. 34(2) (Art. 29(1)(b)) and Art. 36(3) (Art. 9).
* In the CELLAR markup of Annex II, "Wino ziołowe" (point B(14)) and "Vermouth" are not in
  italics, so by the letter of Art. 8(1) they may be translated (`Denomination.italic`).
* Annex II B(6) bitter soda is obtained from "bitter vino", itself an aromatised wine, and B(5)
  Zurra from Sangría or Clarea, although Art. 3(3)(a) lists only grapevine products as bases.
* The sugar particulars overlap (extra-dry products are also dry) and, for aromatised wines, an
  extra-dry product between 15 and 16 % vol total strength cannot be called dry
  (`extraDry_not_dry`).
* From 19 September 2027 a partially de-alcoholised aromatised wine less than 30 % below 14.5 %
  vol gets no Art. 119(1)(a) term (`dealc_gap`).

## Assumptions
* Art. 6(1)(a), (b): the lower total strengths apply to an aromatised wine that bears the
  particular and qualifies for it by its sugar content.
* Art. 3(5) removes all minimum strengths, including those of Art. 6(1)(a), (b); maxima stay.
* Art. 5(1a): the "minimum actual alcoholic strength of the category" of Art. 119(1)(a) is the
  minimum of the sales denomination used (Annex II where it sets one, otherwise Art. 3); for
  cocktails ("more than 1.2 %") the smallest admissible value 1.21 % vol.
* C-216/23 is applied to cocktails (Art. 3(4)(c)) only; for wine-based drinks the addition of
  other alcoholic drinks is left to the `alcoholAdded` input.
* Annex II A(5): "more than 200 grams" of sugar is read per litre. B(11): "maximum 5 % sugar
  sweetening" is read as a share by volume. B(13): "90-130 grams" is inclusive. B(9): a blend of
  colours is allowed (the colour terms are required only for single-colour products).
* Art. 6(2): the 95 % is read as a share of the grapevine products used; it also applies to the
  denomination "sparkling wine cocktail", which includes the word.
* Art. 6(1), third subparagraph: other particulars may not carry the sugar content.
* Sangría, Clarea and Aromatizovaný dezert produced in a third country may not use those names
  (the text only provides for other Member States).
* Art. 8(2): a Latin-alphabet geographical indication appears only in its registered languages.
* Art. 33: "five years from" a date ends on the same calendar date five years later.
* Art. 34(2): Art. 5(4) of Regulation 182/2011 was not read in this run; for acts other than the
  methods of analysis, a draft without an opinion is taken as adoptable (`mayAdopt`).
* The module states the law as in force from 18 March 2026: Art. 3(5) and Art. 5(1a) (Regulation
  2026/471) are not gated on that date; Art. 6a is gated on 8 December 2023 (`art6aRequired`).
* Arts. 5(4) and 8(2) still cite Regulation 1151/2012, which Regulation 2024/1143 repealed (see
  `Agriculture.GeographicalIndications`); its correlation rule was not read in this run.
* The names of the points of Annex VII, Part II, to Regulation 1308/2013 (wine, new wine still
  in fermentation, liqueur wine, sparkling wines, semi-sparkling wines, grape must, partially
  fermented grape must) are used only as labels; the module works with point numbers.
-/

namespace EuLaw.Food.AromatisedWine

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce EntryIntoForceRule Language)
open EuLaw.Agriculture.CMO.MarketingStandards (DealcTerm oldTerm newTerm term
  producedByDealcRequired newTermsDate)

/-! ## Dates (Arts. 33, 35 to 37; Regulations 2021/2117 and 2026/471) -/

/-- Art. 37: publication in OJ L 84 of 20 March 2014. -/
def published : Date := ⟨2014, 3, 20⟩

/-- Art. 37, first paragraph: entry into force on the seventh day following publication. -/
def inForce : Date := entryIntoForce published (some (.nthDayFollowing 7))

/-- Art. 37: in force on 27 March 2014 (also the start date in Art. 33(2)). -/
theorem inForce_eq : inForce = ⟨2014, 3, 27⟩ := by decide

/-- Art. 37, second paragraph, and Art. 35: application from 28 March 2015. -/
def application : Date := ⟨2015, 3, 28⟩

/-- Art. 37, second paragraph: Art. 36(1) and (3) apply from entry into force, the rest from
    28 March 2015. -/
def applies (art36_1or3 : Bool) (d : Date) : Bool :=
  if art36_1or3 then inForce.toDays ≤ d.toDays else application.toDays ≤ d.toDays

/-- Art. 37: what applies from 28 March 2015 also applies under the earlier rule. -/
theorem applies_mono (d : Date) (h : applies false d = true) : applies true d = true := by
  unfold applies at h ⊢
  simp at h ⊢
  have : inForce.toDays ≤ application.toDays := by decide
  omega

/-- Art. 35: Regulation (EEC) No 1601/91 applies to dates before 28 March 2015. -/
def reg1601Applies (d : Date) : Bool := d.toDays < application.toDays

/-- Art. 36(1): transitional delegated measures remain in force until 28 March 2018. -/
def transitionalMeasuresEnd : Date := ⟨2018, 3, 28⟩

/-- Art. 36(1): whether a transitional delegated measure is in force on `d`. -/
def transitionalMeasureInForce (d : Date) : Bool :=
  inForce.toDays ≤ d.toDays && d.toDays ≤ transitionalMeasuresEnd.toDays

/-- Art. 36(2), (3): a product produced before 28 March 2015 under the old rules (for (3):
    complying with Arts. 1 to 6 and 9 and otherwise with Regulation 1601/91) may be placed on
    the market until stocks are exhausted. -/
def oldStockMarketable (produced : Date) (compliesOldRules : Bool) : Bool :=
  compliesOldRules && produced.toDays < application.toDays

/-- Regulation 2021/2117, Art. 6: its Art. 3, point (5) (Art. 6a here) applies from
    8 December 2023. -/
def labellingRulesDate : Date := ⟨2023, 12, 8⟩

/-- Regulation 2021/2117, Art. 5(3): geographical indication files received before
    7 December 2021 under Regulation 251/2014 stay under the old rules (Art. 5(4) and Art. 8(2)
    now refer to Regulation 1151/2012). -/
def oldGIRulesApply (received : Date) : Bool := received.toDays < (⟨2021, 12, 7⟩ : Date).toDays

/-- Regulation 2026/471, Art. 6: published 26 February 2026, in force on the twentieth day, so
    Art. 3(5), Art. 5(1a), Art. 6a(5), Art. 6b and the new Art. 8(1) apply from 18 March 2026. -/
def reg2026_471InForce : Date := entryIntoForce ⟨2026, 2, 26⟩ none

/-- Regulation 2026/471, Art. 6: 18 March 2026. -/
theorem reg2026_471InForce_eq : reg2026_471InForce = ⟨2026, 3, 18⟩ := by decide

/-! ## Art. 1: scope -/

/-- Art. 1(3): where the product goes. -/
inductive Destination where
  /-- Placed on the market in the Union. -/
  | unionMarket
  /-- Exported to a third country without being placed on the Union market. -/
  | forExport
  deriving DecidableEq, Repr

/-- Art. 1(3): products placed on the Union market (from Member States or third countries) and
    products produced in the Union for export. -/
def inScope (producedInUnion : Bool) : Destination → Bool
  | .unionMarket => true
  | .forExport => producedInUnion

/-! ## Art. 3: categories -/

/-- Art. 3(1): the three categories of aromatised wine products. -/
inductive Category where
  /-- Art. 3(1)(a), (2). -/
  | aromatisedWine
  /-- Art. 3(1)(b), (3). -/
  | wineBasedDrink
  /-- Art. 3(1)(c), (4). -/
  | cocktail
  deriving DecidableEq, Repr

/-- Art. 3(2)(a), (3)(a), (4)(a): the grapevine products used. `annexVII n` is point `n` of
    Part II of Annex VII to Regulation 1308/2013 (1 wine, 2 new wine still in fermentation,
    3 liqueur wine, 4 to 7 sparkling wines, 8 and 9 semi-sparkling wines, 10 grape must,
    11 partially fermented grape must). -/
inductive GrapevineProduct where
  /-- Point 5 of Part IV of Annex II to Regulation 1308/2013 (Art. 3(2)(a) only). -/
  | annexIIPartIVPoint5
  | annexVII (point : Nat)
  deriving DecidableEq, Repr

/-- Colour of a wine used (Annex II, B(2), (4), (8), (9), (11) to (13)). -/
inductive Colour where
  | red | white | rose
  deriving DecidableEq, Repr

/-- Art. 3(2)(a), (3)(a), (4)(a): one grapevine product used as a base. -/
structure Base where
  kind : GrapevineProduct
  colour : Option Colour := none
  /-- 'Retsina' wine, excluded in all three categories. -/
  retsina : Bool := false
  /-- A wine produced with the addition of alcohol, excluded in Art. 3(3)(a) and (4)(a). -/
  alcoholAddedWine : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(2)(a), (3)(a), (4)(a): whether a base is admissible for the category. -/
def eligibleBase : Category → Base → Bool
  | .aromatisedWine, b => !b.retsina && match b.kind with
      | .annexIIPartIVPoint5 => true
      | .annexVII n => n == 1 || (3 ≤ n && n ≤ 9)
  | .wineBasedDrink, b => !b.retsina && !b.alcoholAddedWine && match b.kind with
      | .annexIIPartIVPoint5 => false
      | .annexVII n => n == 1 || n == 2 || (4 ≤ n && n ≤ 9)
  | .cocktail, b => !b.retsina && !b.alcoholAddedWine && match b.kind with
      | .annexIIPartIVPoint5 => false
      | .annexVII n => n == 1 || n == 2 || (4 ≤ n && n ≤ 11)

/-- Art. 3(2)(b), (3)(b), (4)(b): minimum share of the grapevine products, basis points. -/
def Category.minShare : Category → Nat
  | .aromatisedWine => 7500
  | .wineBasedDrink => 5000
  | .cocktail => 5000

/-- Art. 6(1): the particulars on sugar content. -/
inductive SugarTerm where
  | extraDry | dry | semiDry | semiSweet | sweet
  deriving DecidableEq, Repr

/-- Art. 6(1), first subparagraph: sugar ranges, as invert sugar, in tenths of g/l. -/
def SugarTerm.allowed : SugarTerm → Nat → Bool
  | .extraDry, s => s < 300
  | .dry, s => s < 500
  | .semiDry, s => 500 ≤ s && s < 900
  | .semiSweet, s => 900 ≤ s && s < 1300
  | .sweet, s => 1300 ≤ s

/-- Art. 6(1), third subparagraph: only semi-sweet and sweet may carry the sugar content. -/
def SugarTerm.mayShowContent : SugarTerm → Bool
  | .semiSweet | .sweet => true
  | _ => false

/-- Annex II A(4): main bitter flavouring of a bitter aromatised wine. -/
inductive BitterSubstance where
  /-- 'Quinquina wine': natural quinine flavouring. -/
  | quinine
  /-- 'Bitter vino': natural gentian flavouring (and yellow and/or red colour). -/
  | gentian
  /-- 'Americano': natural wormwood and gentian flavouring (and yellow and/or red colours). -/
  | wormwoodGentian
  | other
  deriving DecidableEq, Repr

/-- Annex II: qualitative facts about the product, taken as inputs. -/
inductive Trait where
  /-- A(3): characteristic taste from Artemisia species. -/
  | artemisia
  /-- A(4): characteristic bitter flavour. -/
  | bitterTaste
  /-- A(5): good-quality egg yolk or extracts added. -/
  | eggYolkAdded
  /-- A(6): characteristic taste from cloves and/or cinnamon. -/
  | clovesCinnamonTaste
  /-- B(8), (9): flavoured mainly with cinnamon or cloves, or both. -/
  | mainlyCinnamonCloves
  /-- B(2), first variant: dried grape distillate added. -/
  | driedGrapeDistillate
  /-- B(2), first variant: flavoured exclusively by cardamom extract. -/
  | cardamomOnly
  /-- B(2), second variant: preparations from spices, ginseng, nuts, citrus essences, herbs. -/
  | spicesGinsengNutsCitrusHerbs
  /-- B(3), (4): natural citrus-fruit extracts or essences. -/
  | citrusExtracts
  /-- B(5): brandy or wine spirit added to Sangría/Sangria and Clarea. -/
  | brandyOnSangriaOrClarea
  /-- B(6): carbon dioxide or carbonated water added. -/
  | carbonated
  /-- B(7): natural lemon substances or extracts. -/
  | lemon
  /-- B(10): predominant taste of Galium odoratum. -/
  | galiumPredominant
  /-- B(11): Galium odoratum with oranges and/or other fruits. -/
  | galiumWithFruit
  /-- B(12): a specific mixture of herbs. -/
  | herbMixture
  /-- B(13): dessert spices mixture. -/
  | dessertSpices
  /-- B(14)(b): flavoured exclusively with preparations from herbs or spices or both. -/
  | herbsSpicesOnly
  /-- C(3): carbon dioxide exclusively from fermentation. -/
  | co2FromFermentation
  /-- C(4): mixed with sparkling wine. -/
  | mixedWithSparklingWine
  deriving DecidableEq, Repr

/-- Art. 7 and Annex II B(3), (4), (13): place of production. -/
inductive Place where
  | es | pt | cz | otherMemberState | thirdCountry
  deriving DecidableEq, Repr

/-- Art. 3 and Annex II: an aromatised wine product (or candidate) as produced. -/
structure Product where
  bases : List Base
  /-- Share of the grapevine products in the total volume, basis points. -/
  grapevineShare : Nat
  /-- Alcohol added (Annex I, point 3). -/
  alcoholAdded : Bool := false
  /-- An alcoholic drink that is not a grapevine product (for example beer) added (C-216/23). -/
  otherAlcoholicDrinkAdded : Bool := false
  /-- Actual alcoholic strength, hundredths of % vol. -/
  actual : Nat
  /-- Total alcoholic strength, hundredths of % vol. -/
  total : Nat := 0
  /-- Sugar as invert sugar, tenths of g/l. -/
  sugar : Nat := 0
  /-- Art. 6(1) particular borne (it lowers the Art. 3(2)(g) total minimum). -/
  sugarTerm : Option SugarTerm := none
  /-- Art. 3(5): obtained from grapevine products de-alcoholised in whole or in part. -/
  dealcoholised : Bool := false
  sweetened : Bool := false
  coloured : Bool := false
  place : Place := .otherMemberState
  traits : List Trait := []
  mainBitter : Option BitterSubstance := none
  /-- Annex II A(5): egg yolk used, g/l. -/
  eggYolk : Nat := 0
  /-- Annex II A(5): share of PDO 'Marsala' wine, basis points. -/
  marsalaShare : Nat := 0
  /-- Annex II B(7): sparkling wine in the finished product, basis points. -/
  sparklingShareOfProduct : Nat := 0
  /-- Art. 6(2): sparkling wine in the grapevine products used, basis points. -/
  sparklingShareOfWine : Nat := 0
  /-- Art. 6(2): the particular 'sparkling' is used. -/
  sparklingParticular : Bool := false
  /-- Annex II B(6): 'bitter vino' in the finished product, basis points. -/
  bitterVinoShare : Nat := 0
  /-- Annex II C(2): concentrated grape must in the finished product, basis points. -/
  concentratedMustShare : Nat := 0
  /-- Annex II B(12), (13): total acidity as tartaric acid, tenths of g/l. -/
  acidity : Nat := 0
  /-- Annex II B(11): sugar sweetening, basis points. -/
  sugarSweetening : Nat := 0
  /-- Annex II B(8): water added beyond that of Annex I. -/
  waterAdded : Bool := false
  /-- Annex I, point 1(a)(iv): spirit drinks used for flavouring, basis points of the volume. -/
  spiritDrinkShare : Nat := 0
  deriving DecidableEq, Repr

/-- Annex II: whether the product has a qualitative trait. -/
def Product.has (p : Product) (t : Trait) : Bool := p.traits.contains t

/-- Art. 3(5): a minimum strength `m` is met, or lifted for de-alcoholised products. -/
def Product.minOk (p : Product) (m : Nat) : Bool := p.dealcoholised || m ≤ p.actual

/-- Annex II: obtained (only) from wine, point 1 of Part II of Annex VII to Reg. 1308/2013. -/
def Product.onlyWine (p : Product) : Bool :=
  !p.bases.isEmpty && p.bases.all (·.kind == .annexVII 1)

/-- Annex II: obtained exclusively from wine of the colour `c`. -/
def Product.onlyColour (p : Product) (c : Colour) : Bool :=
  p.onlyWine && p.bases.all (·.colour == some c)

/-- Annex II B(8), (9), (12): obtained from red, white or rosé wine (or a combination). -/
def Product.colouredWines (p : Product) : Bool := p.onlyWine && p.bases.all (·.colour.isSome)

/-- Annex II B(7): wine, semi-sparkling or aerated semi-sparkling wine (points 1, 8, 9) mixed
    with sparkling or aerated sparkling wine (points 4, 7). -/
def Product.kalteEnteBases (p : Product) : Bool :=
  let still := fun (b : Base) => b.kind == .annexVII 1 || b.kind == .annexVII 8 ||
    b.kind == .annexVII 9
  let sparkling := fun (b : Base) => b.kind == .annexVII 4 || b.kind == .annexVII 7
  p.bases.all (fun b => still b || sparkling b) && p.bases.any still && p.bases.any sparkling

/-! ## Annex II: sales denominations -/

/-- Art. 2(1) and Annex II: the sales denominations, Part A (aromatised wines), Part B (aromatised wine-based
    drinks), Part C (aromatised wine-product cocktails). -/
inductive Denomination where
  /-- A(1) to A(6). -/
  | aromatisedWine | wineBasedAperitif | vermouth | bitterAromatisedWine | eggBased
  | vakevaViiniglogi
  /-- B(1) to B(14). -/
  | aromatisedWineBasedDrink | fortifiedWineBasedDrink | sangria | clarea | zurra | bitterSoda
  | kalteEnte | gluhwein | viiniglogi | maiwein | maitrank | pelin | aromatizovanyDezert
  | winoZiolowe
  /-- C(1) to C(4). -/
  | aromatisedWineProductCocktail | wineBasedCocktail | semiSparklingGrapeCocktail
  | sparklingWineCocktail
  deriving DecidableEq, Repr

/-- Annex II: all 24 denominations. -/
def allDenominations : List Denomination :=
  [.aromatisedWine, .wineBasedAperitif, .vermouth, .bitterAromatisedWine, .eggBased,
   .vakevaViiniglogi, .aromatisedWineBasedDrink, .fortifiedWineBasedDrink, .sangria, .clarea,
   .zurra, .bitterSoda, .kalteEnte, .gluhwein, .viiniglogi, .maiwein, .maitrank, .pelin,
   .aromatizovanyDezert, .winoZiolowe, .aromatisedWineProductCocktail, .wineBasedCocktail,
   .semiSparklingGrapeCocktail, .sparklingWineCocktail]

/-- Annex II has 24 denominations. -/
theorem allDenominations_length : allDenominations.length = 24 := rfl

/-- Annex II: the Part of each denomination. -/
def Denomination.category : Denomination → Category
  | .aromatisedWine | .wineBasedAperitif | .vermouth | .bitterAromatisedWine | .eggBased
  | .vakevaViiniglogi => .aromatisedWine
  | .aromatisedWineProductCocktail | .wineBasedCocktail | .semiSparklingGrapeCocktail
  | .sparklingWineCocktail => .cocktail
  | _ => .wineBasedDrink

/-- Annex II A(1), B(1), C(1): the generic denomination of a category. -/
def Category.generic : Category → Denomination
  | .aromatisedWine => .aromatisedWine
  | .wineBasedDrink => .aromatisedWineBasedDrink
  | .cocktail => .aromatisedWineProductCocktail

/-- Annex II and Art. 3: minimum actual strength of the denomination (hundredths of % vol);
    for cocktails ("more than 1.2 %") the smallest admissible value. -/
def Denomination.minActual (d : Denomination) : Nat :=
  match d with
  | .fortifiedWineBasedDrink | .kalteEnte | .gluhwein | .viiniglogi | .maiwein | .maitrank
  | .winoZiolowe => 700
  | .zurra | .aromatizovanyDezert => 900
  | .bitterSoda => 800
  | .pelin => 850
  | _ => match d.category with
    | .aromatisedWine => 1450
    | .wineBasedDrink => 450
    | .cocktail => 121

/-- Annex II and Art. 3: maximum actual strength (strictly below), hundredths of % vol. -/
def Denomination.maxActual (d : Denomination) : Nat :=
  match d with
  | .sangria | .clarea | .aromatizovanyDezert => 1200
  | .zurra => 1400
  | .bitterSoda => 1050
  | .wineBasedCocktail => 700
  | .semiSparklingGrapeCocktail => 400
  | _ => match d.category with
    | .aromatisedWine => 2200
    | .wineBasedDrink => 1450
    | .cocktail => 1000

/-- Art. 8(1): denominations in italics in Annex II (CELLAR markup of the consolidated text). -/
def Denomination.italic : Denomination → Bool
  | .vakevaViiniglogi | .sangria | .clarea | .zurra | .bitterSoda | .kalteEnte | .gluhwein
  | .viiniglogi | .maiwein | .maitrank | .pelin | .aromatizovanyDezert => true
  | _ => false

/-- Annex II, with Art. 2(2) (the description is the list of specific characteristics): the
    specific requirements of each denomination, beyond the category definition and the strength
    range of `minActual` and `maxActual`. -/
def Denomination.specific (d : Denomination) (p : Product) : Bool :=
  match d with
  | .aromatisedWine | .wineBasedAperitif | .aromatisedWineBasedDrink
  | .aromatisedWineProductCocktail => true
  | .vermouth => p.has .artemisia
  | .bitterAromatisedWine => p.has .bitterTaste && p.alcoholAdded
  | .eggBased => p.alcoholAdded && p.has .eggYolkAdded && 2000 < p.sugar && 10 ≤ p.eggYolk
  | .vakevaViiniglogi => p.alcoholAdded && p.has .clovesCinnamonTaste
  | .fortifiedWineBasedDrink => p.alcoholAdded && p.sweetened &&
      ((p.onlyColour .white && p.has .driedGrapeDistillate && p.has .cardamomOnly) ||
       (p.onlyColour .red && p.has .spicesGinsengNutsCitrusHerbs))
  | .sangria => p.onlyWine && p.has .citrusExtracts && !p.coloured
  | .clarea => p.onlyColour .white && p.has .citrusExtracts && !p.coloured
  | .zurra => p.alcoholAdded && p.has .brandyOnSangriaOrClarea
  | .bitterSoda => 5000 ≤ p.bitterVinoShare && p.has .carbonated
  | .kalteEnte => p.kalteEnteBases && p.has .lemon && 2500 ≤ p.sparklingShareOfProduct
  | .gluhwein => p.colouredWines && p.has .mainlyCinnamonCloves && !p.waterAdded
  | .viiniglogi => p.colouredWines && p.has .mainlyCinnamonCloves
  | .maiwein => p.onlyWine && p.has .galiumPredominant
  | .maitrank => p.onlyColour .white && p.has .galiumWithFruit && p.sugarSweetening ≤ 500
  | .pelin => p.colouredWines && p.has .herbMixture && p.sugar ≤ 500 && 30 ≤ p.acidity
  | .aromatizovanyDezert => p.onlyWine &&
      p.bases.all (fun b => b.colour == some .white || b.colour == some .red) &&
      p.has .dessertSpices && p.sweetened && 900 ≤ p.sugar && p.sugar ≤ 1300 &&
      25 ≤ p.acidity
  | .winoZiolowe => p.onlyWine && 8500 ≤ p.grapevineShare && p.has .herbsSpicesOnly &&
      !p.coloured
  | .wineBasedCocktail => p.concentratedMustShare ≤ 1000 && p.sugar < 800
  | .semiSparklingGrapeCocktail => !p.bases.isEmpty &&
      p.bases.all (·.kind == .annexVII 10) && p.has .co2FromFermentation
  | .sparklingWineCocktail => p.has .mixedWithSparklingWine

/-- Art. 3(3)(c): alcohol may be added to an aromatised wine-based drink only where Annex II
    provides, that is for products meeting B(2) aromatised fortified wine-based drink (at least
    7 % vol) or B(5) Zurra (9 to less than 14 % vol). -/
def annexIIAllowsAlcohol (p : Product) : Bool :=
  (Denomination.specific .fortifiedWineBasedDrink p && p.minOk 700) ||
    (Denomination.specific .zurra p && p.minOk 900 && p.actual < 1400)

/-- Art. 6(1)(a), (b): minimum total strength of an aromatised wine, lowered to 15 % vol
    (extra-dry) or 16 % vol (dry) when the particular is borne and the sugar content allows it;
    otherwise 17.5 % vol (Art. 3(2)(g)). -/
def totalMin (p : Product) : Nat :=
  match p.sugarTerm with
  | some .extraDry => if SugarTerm.allowed .extraDry p.sugar then 1500 else 1750
  | some .dry => if SugarTerm.allowed .dry p.sugar then 1600 else 1750
  | _ => 1750

/-- Art. 3(2)(g), (3)(g), (4)(f), with Art. 3(5): the strength conditions of the category. -/
def strengthOk (c : Category) (p : Product) : Bool :=
  (p.dealcoholised || (p.actual ≥ (Category.generic c).minActual &&
      (c != .aromatisedWine || totalMin p ≤ p.total))) &&
    p.actual < (Category.generic c).maxActual

/-- Art. 3(2)(c), (3)(c), (4)(c), with C-216/23 for cocktails. -/
def alcoholOk (c : Category) (p : Product) : Bool :=
  match c with
  | .aromatisedWine => true
  | .wineBasedDrink => !p.alcoholAdded || annexIIAllowsAlcohol p
  | .cocktail => !p.alcoholAdded && !p.otherAlcoholicDrinkAdded

/-- Art. 4(1) with Annex I, point 1(a)(iv): spirit drinks may flavour aromatised wines up to
    1 % of the volume and are not authorised for the other categories (point 1(b)). -/
def flavouringOk (c : Category) (p : Product) : Bool :=
  match c with
  | .aromatisedWine => p.spiritDrinkShare ≤ 100
  | _ => p.spiritDrinkShare == 0

/-- Art. 3(2)(a), (b), (3)(a), (b), (4)(a), (b): bases and their share. -/
def basesOk (c : Category) (p : Product) : Bool :=
  !p.bases.isEmpty && p.bases.all (eligibleBase c) && c.minShare ≤ p.grapevineShare

/-- Art. 3 with Art. 4(1): the product belongs to category `c`. -/
def meetsCategory (c : Category) (p : Product) : Bool :=
  basesOk c p && alcoholOk c p && flavouringOk c p && strengthOk c p

/-- Art. 5(1) with Annex II: the product complies with the requirements of denomination `d`. -/
def meets (d : Denomination) (p : Product) : Bool :=
  meetsCategory d.category p && p.minOk d.minActual && p.actual < d.maxActual && d.specific p

/-! ### Properties of the categories -/

/-- Helper for Art. 3: the strength conditions follow from category membership. -/
theorem strength_of_meetsCategory {c : Category} {p : Product}
    (h : meetsCategory c p = true) : strengthOk c p = true := by
  simp only [meetsCategory, Bool.and_eq_true] at h
  exact h.2

/-- Helper for Art. 3: without de-alcoholisation, the Art. 3 minimum and maximum hold. -/
theorem range_of_strength {c : Category} {p : Product} (h : strengthOk c p = true)
    (hd : p.dealcoholised = false) :
    (Category.generic c).minActual ≤ p.actual ∧ p.actual < (Category.generic c).maxActual := by
  simp only [strengthOk, hd, Bool.false_or, Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1.1, h.2⟩

/-- Art. 3(2)(g), (3)(g): aromatised wines and aromatised wine-based drinks are disjoint
    (14.5 % vol is the boundary), unless de-alcoholised (Art. 3(5)). -/
theorem wine_drink_disjoint (p : Product) (hd : p.dealcoholised = false)
    (h1 : meetsCategory .aromatisedWine p = true) (h2 : meetsCategory .wineBasedDrink p = true) :
    False := by
  have a := range_of_strength (strength_of_meetsCategory h1) hd
  have b := range_of_strength (strength_of_meetsCategory h2) hd
  simp [Category.generic, Denomination.minActual, Denomination.maxActual,
    Denomination.category] at a b
  omega

/-- Art. 3(2)(g), (4)(f): aromatised wines and cocktails are disjoint, unless de-alcoholised. -/
theorem wine_cocktail_disjoint (p : Product) (hd : p.dealcoholised = false)
    (h1 : meetsCategory .aromatisedWine p = true) (h2 : meetsCategory .cocktail p = true) :
    False := by
  have a := range_of_strength (strength_of_meetsCategory h1) hd
  have b := range_of_strength (strength_of_meetsCategory h2) hd
  simp [Category.generic, Denomination.minActual, Denomination.maxActual,
    Denomination.category] at a b
  omega

/-- Art. 3(3), (4): counterexample to exclusivity: a sweetened white-wine drink at 8 % vol meets
    both the aromatised wine-based drink and the cocktail definitions (Art. 5(2) then allows
    only one denomination). -/
def overlapDrink : Product :=
  { bases := [⟨.annexVII 1, some .white, false, false⟩], grapevineShare := 6000, actual := 800,
    sugar := 600 }

/-- Art. 3(3), (4): `overlapDrink` is in both categories. -/
theorem drink_cocktail_overlap :
    meetsCategory .wineBasedDrink overlapDrink = true ∧
    meetsCategory .cocktail overlapDrink = true := by decide

/-- Art. 3(5): a de-alcoholised product at 9 % vol meets the aromatised wine definition and the
    wine-based drink definition at once (the disjointness needs the minima). -/
def dealcWine : Product :=
  { bases := [⟨.annexVII 1, some .white, false, false⟩], grapevineShare := 8000, actual := 900,
    dealcoholised := true }

/-- Art. 3(5): `dealcWine` is in both categories. -/
theorem dealc_breaks_disjointness :
    meetsCategory .aromatisedWine dealcWine = true ∧
    meetsCategory .wineBasedDrink dealcWine = true := by decide

/-- Art. 3(4)(c) as interpreted by C-216/23 (operative part, points 1 and 2): an alcoholic drink
    that is not a grapevine product, such as beer, may not be added to a cocktail, even as a
    flavouring foodstuff and whatever its effect on the alcoholic strength. -/
theorem cocktail_beer_excluded (p : Product) (h : p.otherAlcoholicDrinkAdded = true) :
    meetsCategory .cocktail p = false := by
  simp [meetsCategory, alcoholOk, h]

/-- Annex II: every denomination implies the generic denomination of its category (so
    denominations are not unique and Art. 5(2) selects one). -/
theorem meets_generic (d : Denomination) (p : Product) (h : meets d p = true) :
    meets (Category.generic d.category) p = true := by
  have hc : (Category.generic d.category).category = d.category := by cases d <;> rfl
  have hs : (Category.generic d.category).specific p = true := by cases d <;> rfl
  have hcat : meetsCategory d.category p = true := by
    simp only [meets, Bool.and_eq_true] at h
    exact h.1.1.1
  have hst := strength_of_meetsCategory hcat
  simp only [strengthOk, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at hst
  unfold meets
  rw [hc, hs, hcat]
  simp only [Bool.true_and, Bool.and_true, Bool.and_eq_true, Product.minOk, Bool.or_eq_true,
    decide_eq_true_eq]
  rcases hst with ⟨h1, h2⟩
  refine ⟨?_, h2⟩
  rcases h1 with h1 | h1
  · exact Or.inl h1
  · exact Or.inr h1.1

/-- Art. 3(3)(c) with Annex II B(2), B(5): an aromatised wine-based drink with added alcohol is
    an aromatised fortified wine-based drink or a Zurra (as far as their specific conditions and
    minimum strengths go). -/
theorem drink_alcohol_exclusive (p : Product) (h : meetsCategory .wineBasedDrink p = true)
    (ha : p.alcoholAdded = true) : annexIIAllowsAlcohol p = true := by
  simp only [meetsCategory, alcoholOk, ha, Bool.and_eq_true, Bool.not_true, Bool.false_or]
    at h
  exact h.1.1.2

/-- Annex II and Art. 3: no denomination sets a minimum below, or a maximum above, the range of
    its category. -/
theorem denomination_within_category (d : Denomination) :
    (Category.generic d.category).minActual ≤ d.minActual ∧
    d.maxActual ≤ (Category.generic d.category).maxActual := by
  cases d <;> decide

/-! ## Art. 6(1): sugar particulars -/

/-- Art. 6(1)(a), (b): every extra-dry product is also dry by sugar content. -/
theorem extraDry_imp_dry (s : Nat) (h : SugarTerm.allowed .extraDry s = true) :
    SugarTerm.allowed .dry s = true := by
  simp [SugarTerm.allowed] at *
  omega

/-- Art. 6(1): some particular fits every sugar content. -/
theorem sugar_exhaustive (s : Nat) :
    SugarTerm.allowed .dry s = true ∨ SugarTerm.allowed .semiDry s = true ∨
    SugarTerm.allowed .semiSweet s = true ∨ SugarTerm.allowed .sweet s = true := by
  simp [SugarTerm.allowed]
  omega

/-- Art. 6(1)(b) to (e): dry, semi-dry, semi-sweet and sweet are mutually exclusive. -/
theorem sugar_exclusive (s : Nat) (t₁ t₂ : SugarTerm) (h₁ : t₁ ≠ .extraDry)
    (h₂ : t₂ ≠ .extraDry) (a₁ : t₁.allowed s = true) (a₂ : t₂.allowed s = true) : t₁ = t₂ := by
  cases t₁ <;> cases t₂ <;> simp_all [SugarTerm.allowed] <;> omega

/-- Art. 6(1)(a), (b): the derogating total minima are ordered 15 < 16 < 17.5 % vol. -/
theorem totalMin_le (p : Product) : 1500 ≤ totalMin p ∧ totalMin p ≤ 1750 := by
  unfold totalMin
  split <;> (try split) <;> decide

/-- Art. 6(1)(a), (b): counterexample to nesting: an aromatised wine with 20 g/l of sugar and
    a total strength of 15.5 % vol may be called extra-dry but not dry. -/
def extraDryVermouth : Product :=
  { bases := [⟨.annexVII 1, some .white, false, false⟩], grapevineShare := 8000,
    alcoholAdded := true, actual := 1500, total := 1550, sugar := 200,
    sugarTerm := some .extraDry, traits := [.artemisia] }

/-- Art. 6(1)(a), (b): `extraDryVermouth` is a vermouth as extra-dry but not as dry. -/
theorem extraDry_not_dry :
    meets .vermouth extraDryVermouth = true ∧
    meets .vermouth { extraDryVermouth with sugarTerm := some .dry } = false := by decide

/-! ## Annex II: names, local reservations and supplementary terms -/

/-- Annex II B(3), (4), (13): how a name may be used, depending on the place of production. -/
inductive NameUse where
  /-- As the sales denomination. -/
  | asDenomination
  /-- Only to supplement 'aromatised wine-based drink', with 'produced in ...'. -/
  | supplementWithProducedIn
  | notAllowed
  deriving DecidableEq, Repr

/-- Annex II B(3) Sangría/Sangria (Spain, Portugal), B(4) Clarea (Spain), B(13) Aromatizovaný
    dezert (Czech Republic); other denominations are not reserved. -/
def nameUse (d : Denomination) (place : Place) : NameUse :=
  let home : Place → Bool := match d with
    | .sangria => fun q => q == .es || q == .pt
    | .clarea => fun q => q == .es
    | .aromatizovanyDezert => fun q => q == .cz
    | _ => fun _ => true
  if home place then .asDenomination
  else if place == .thirdCountry then .notAllowed
  else .supplementWithProducedIn

/-- Annex II B(3): a sangria made in France may only supplement 'aromatised wine-based drink'. -/
theorem sangria_outside_iberia :
    nameUse .sangria .otherMemberState = .supplementWithProducedIn ∧
    nameUse .sangria .pt = .asDenomination ∧ nameUse .clarea .pt = .supplementWithProducedIn := by
  decide

/-- Annex II B(8), (9), (12): the supplementary colour terms. -/
inductive ColourTerm where
  | none | white | red | rose
  /-- 'made from ...' followed by the colours used. -/
  | madeFrom (colours : List Colour)
  deriving DecidableEq, Repr

/-- Helper for Annex II B(8), (9), (12): the colours of the wines used, in a fixed order. -/
def Product.colours (p : Product) : List Colour :=
  [Colour.red, .white, .rose].filter fun c => p.bases.any (·.colour == some c)

/-- Annex II B(8): Glühwein from white wine only: 'white'; from rosé only: 'rosé'; from a
    combination: 'made from ...'; from red only: no term. -/
def gluhweinTerm (p : Product) : ColourTerm :=
  match p.colours with
  | [.white] => .white
  | [.rose] => .rose
  | [.red] => .none
  | cs => .madeFrom cs

/-- Annex II B(8), fourth subparagraph: a Glühwein from a combination of colours never bears
    'rosé'. -/
theorem gluhwein_blend_not_rose (p : Product) (h : 2 ≤ p.colours.length) :
    gluhweinTerm p ≠ .rose := by
  unfold gluhweinTerm
  split <;> simp_all

/-- Annex II B(9): Viiniglögi from a single colour bears 'white', 'red' or 'rosé'. -/
def viiniglogiTerm (p : Product) : ColourTerm :=
  match p.colours with
  | [.white] => .white
  | [.rose] => .rose
  | [.red] => .red
  | _ => .none

/-- Annex II B(12): Pelin from a combination: 'made from ...' (and never 'rosé'). -/
def pelinTerm (p : Product) : ColourTerm :=
  match p.colours with
  | [_] => .none
  | cs => .madeFrom cs

/-- Annex II B(8), last subparagraph: 'Glühwein' for a fermented beverage from fruit wine:
    cinnamon or cloves, no added water, at least 5 % vol, with 'fruit' or the fruit name. -/
def fruitGluhweinAllowed (fromFruitWine mainlyCinnamonCloves waterAdded : Bool)
    (actual : Nat) (fruitTermShown : Bool) : Bool :=
  fromFruitWine && mainlyCinnamonCloves && !waterAdded && 500 ≤ actual && fruitTermShown

/-- Annex II A(4): supplementary or replacing term for a bitter aromatised wine. -/
def bitterTerm (p : Product) : Option String :=
  match p.mainBitter with
  | some .quinine => some "Quinquina wine"
  | some .gentian => if p.coloured then some "Bitter vino" else none
  | some .wormwoodGentian => if p.coloured then some "Americano" else none
  | _ => none

/-- Annex II A(5): 'cremovo' with at least 80 % PDO Marsala wine. -/
def cremovo (p : Product) : Bool := meets .eggBased p && 8000 ≤ p.marsalaShare

/-- Annex II A(5): 'cremovo zabaione' with at least 80 % Marsala and 60 g/l of egg yolk. -/
def cremovoZabaione (p : Product) : Bool := cremovo p && 60 ≤ p.eggYolk

/-- Annex II A(5): 'cremovo zabaione' implies 'cremovo'. -/
theorem zabaione_imp_cremovo (p : Product) (h : cremovoZabaione p = true) :
    cremovo p = true := by
  simp only [cremovoZabaione, Bool.and_eq_true] at h
  exact h.1

/-! ## Art. 5(1a): de-alcoholised products -/

/-- Art. 5(1a) with Art. 119(1)(a)(i), (ii) of Regulation 1308/2013 (as in force on the date
    `d`): the term supplementing the denomination of a de-alcoholised product. -/
def dealcTerm (d : Date) (den : Denomination) (p : Product) : Option DealcTerm :=
  if p.dealcoholised then term d den.minActual p.actual else none

/-- Art. 5(1a) with Art. 119(1)(k): 'produced by de-alcoholisation' from 19 September 2027. -/
def producedByDealcStatement (d : Date) (p : Product) : Bool :=
  p.dealcoholised && producedByDealcRequired d

/-- Art. 5(1a): an aromatised wine at 12 % vol from partly de-alcoholised wine is 'partially
    de-alcoholised' until 18 September 2027 and has no term from 19 September 2027 (12 % is
    less than 30 % below 14.5 %); at 10 % vol it becomes 'reduced alcohol'. -/
theorem dealc_gap :
    dealcTerm ⟨2027, 9, 18⟩ .aromatisedWine { dealcWine with actual := 1200 } =
      some .partiallyDealcoholised ∧
    dealcTerm ⟨2027, 9, 19⟩ .aromatisedWine { dealcWine with actual := 1200 } = none ∧
    dealcTerm ⟨2027, 9, 19⟩ .aromatisedWine { dealcWine with actual := 1000 } =
      some .reducedAlcohol := by decide

/-! ## Arts. 5 to 8: the label -/

/-- Art. 5(4): use of a geographical indication protected under Regulation 1151/2012. -/
inductive GIUse where
  | supplements | replaces
  deriving DecidableEq, Repr

/-- Arts. 5 to 8: the presentation and labelling of the product. -/
structure Label where
  /-- Sales denominations shown, the main one first. -/
  denominations : List Denomination
  gi : Option GIUse := none
  /-- Art. 5(5): a PDO or PGI for wine products supplements the denomination. -/
  winePdoPgi : Bool := false
  /-- Art. 6(1), third subparagraph: the sugar content in g/l is shown. -/
  sugarContentShown : Bool := false
  /-- Art. 7: 'produced in ...'. -/
  provenance : Option Place := none
  /-- Art. 8(1): denominations shown in translation. -/
  translated : List Denomination := []
  deriving DecidableEq, Repr

/-- Art. 5(1), (2), (4) and Annex II B(3), (4), (13): the denominations shown are complied with,
    and only one is used, except 'aromatised wine-based drink' supplemented by a reserved name
    with 'produced in ...'; without a denomination, a geographical indication replaces it. -/
def denominationsOk (p : Product) (l : Label) : Bool :=
  l.denominations.all (meets · p) &&
  match l.denominations with
  | [] => l.gi == some .replaces
  | [d] => nameUse d p.place == .asDenomination
  | [.aromatisedWineBasedDrink, d] =>
      nameUse d p.place == .supplementWithProducedIn && l.provenance == some p.place
  | _ => false

/-- Art. 6(1): the sugar particular fits and only semi-sweet and sweet show the content. -/
def sugarParticularOk (p : Product) (l : Label) : Bool :=
  match p.sugarTerm with
  | none => !l.sugarContentShown
  | some t => t.allowed p.sugar && (!l.sugarContentShown || t.mayShowContent)

/-- Art. 6(2): 'sparkling' (as a particular or in the denomination) needs at least 95 %
    sparkling wine. -/
def sparklingOk (p : Product) (l : Label) : Bool :=
  !(p.sparklingParticular || l.denominations.contains .sparklingWineCocktail) ||
    9500 ≤ p.sparklingShareOfWine

/-- Art. 7: an indicated provenance is the place of production. -/
def provenanceOk (p : Product) (l : Label) : Bool := l.provenance.all (· == p.place)

/-- Art. 8(1), first subparagraph: italic denominations are not translated. -/
def translationOk (l : Label) : Bool := l.translated.all (!·.italic)

/-- Arts. 5 to 8: the label of an aromatised wine product complies. -/
def labelOk (p : Product) (l : Label) : Bool :=
  denominationsOk p l && !l.winePdoPgi && sugarParticularOk p l && sparklingOk p l &&
    provenanceOk p l && translationOk l

/-- Art. 5(3): a beverage not complying with the Regulation may not be associated with a
    denomination by 'like', 'type', 'style', 'made', 'flavour' or a similar term. -/
def associationLawful (complies usesAssociatingTerm : Bool) : Bool :=
  complies || !usesAssociatingTerm

/-- Art. 5(6): additional export denominations required by the third country, allowed by the
    Member State, for products produced in the Union. -/
def exportDenominationOk (producedInUnion forExport thirdCountryRequires memberStateAllows :
    Bool) : Bool :=
  producedInUnion && forExport && thirdCountryRequires && memberStateAllows

/-- Art. 8(1), second subparagraph: particulars of Arts. 6 and 6a and terms of Art. 5(1a), in
    words, in at least one official language (`none` stands for another language). -/
def wordsLanguageOk (shownIn : List (Option Language)) : Bool := shownIn.any Option.isSome

/-- Art. 8(2): a geographical indication appears in its registered language(s); a non-Latin
    name may also appear in official languages. -/
def giLanguageOk (registered shown : List Language) (latin : Bool) : Bool :=
  registered.all shown.contains && (!latin || shown.all registered.contains)

/-- Art. 5(2): a label with two non-reserved denominations is refused, even if both are met. -/
theorem two_denominations_refused (p : Product) (l : Label)
    (h : l.denominations = [.aromatisedWine, .vermouth]) : denominationsOk p l = false := by
  simp [denominationsOk, h]

/-- Art. 5(4): with a geographical indication replacing it, no denomination is needed. -/
theorem gi_replaces (p : Product) : denominationsOk p { denominations := [], gi := some .replaces }
    = true := by
  simp [denominationsOk]

/-! ## Art. 6a: nutrition declaration and list of ingredients -/

/-- Art. 6a(1)(a), (2): what the package shows of the nutrition declaration. -/
inductive NutritionOnPack where
  | full | energyOnly | absent
  deriving DecidableEq, Repr

/-- Art. 6a: the nutrition and ingredient information. -/
structure Labelling where
  nutrition : NutritionOnPack
  /-- Art. 6a(1)(b): the list of ingredients is on the package. -/
  ingredientsOnPack : Bool
  /-- Art. 6a(2), (3): the full declaration and/or the list by electronic means identified on
      the package. -/
  electronic : Bool := false
  /-- Art. 6a(2), (3)(a): user data collected or tracked. -/
  userDataTracked : Bool := false
  /-- Art. 6a(2), (3)(b): shown with sales or marketing information. -/
  marketingMixed : Bool := false
  /-- Art. 21(1)(b) of Regulation 1169/2011: allergens emphasised in the list on the package. -/
  emphasised : List FoodInformation.Allergen := []
  /-- Art. 6a(3)(c): 'contains' followed by the Annex II name, on the package. -/
  contains : List FoodInformation.Allergen := []
  deriving DecidableEq, Repr

/-- Art. 6a(2), (3)(a), (b): conditions of the electronic route. -/
def Labelling.electronicOk (l : Labelling) : Bool :=
  l.electronic && !l.userDataTracked && !l.marketingMixed

/-- Art. 6a(1) to (3): the nutrition declaration and the list of ingredients are given, on the
    package or by the electronic route, with the allergens of `f` (Art. 9(1)(c) of Regulation
    1169/2011) on the package. -/
def art6aOk (f : FoodInformation.Food) (l : Labelling) : Bool :=
  (match l.nutrition with
    | .full => true
    | .energyOnly => l.electronicOk
    | .absent => false) &&
  (if l.ingredientsOnPack then f.allergens.all l.emphasised.contains
   else l.electronicOk && f.allergens.all l.contains.contains)

/-- Art. 6a(1) with Regulation 2021/2117, Arts. 5(8) and 6: required for products placed on the
    market from 8 December 2023, except stocks complying with the earlier rules and produced and
    labelled before that date. -/
def art6aRequired (placed produced labelled : Date) (oldRulesMet : Bool) : Bool :=
  labellingRulesDate.toDays ≤ placed.toDays &&
    !(oldRulesMet && produced.toDays < labellingRulesDate.toDays &&
      labelled.toDays < labellingRulesDate.toDays)

/-- Art. 6a: once required, the obligation stays for later placings of the same product. -/
theorem art6aRequired_mono {a b produced labelled : Date} {o : Bool}
    (hab : a.toDays ≤ b.toDays) (h : art6aRequired a produced labelled o = true) :
    art6aRequired b produced labelled o = true := by
  simp only [art6aRequired, Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨by omega, h.2⟩

/-- Art. 6a(1) against Art. 16(4) of Regulation 1169/2011: a beverage above 1.2 % vol is exempt
    from the nutrition declaration under the general rule, yet an aromatised wine product without
    it fails Art. 6a. -/
theorem art6a_overrides_art16_4 (f : FoodInformation.Food) (h : f.alcoholic = true)
    (l : Labelling) (hl : l.nutrition = .absent) :
    f.nutritionRequired = false ∧ art6aOk f l = false := by
  refine ⟨?_, ?_⟩
  · simp [FoodInformation.Food.nutritionRequired, h]
  · simp [art6aOk, hl]

/-- Art. 6a(3)(c): with the list of ingredients by electronic means, every allergen is on the
    package as 'contains ...'. -/
theorem electronic_list_needs_contains (f : FoodInformation.Food) (l : Labelling)
    (hl : l.ingredientsOnPack = false) (h : art6aOk f l = true)
    (a : FoodInformation.Allergen) (ha : a ∈ f.allergens) : a ∈ l.contains := by
  simp only [art6aOk, hl, Bool.false_eq_true, ite_false, Bool.and_eq_true, List.all_eq_true]
    at h
  have := h.2.2 a ha
  simpa using this

/-- Art. 6b: the mandatory particulars appear once on a given packaging; repetition is not
    required (`count` is the number of indications). -/
def particularsOnceOk (count : Nat) : Bool := 1 ≤ count

/-! ## Annex I -/

/-- Annex I, point 3: products that may be added as alcohol (some aromatised wines and some
    aromatised wine-based drinks). -/
inductive AddedAlcohol where
  | ethylAgricultural | wineOrDriedGrapeAlcohol | wineOrDriedGrapeDistillate
  | agriculturalDistillate | wineSpirit | grapeMarcSpirit | driedGrapeSpirit
  | other
  deriving DecidableEq, Repr

/-- Annex I, point 3: whether an alcohol is authorised. -/
def AddedAlcohol.authorised : AddedAlcohol → Bool
  | .other => false
  | _ => true

/-- Annex I, point 1: flavourings. -/
inductive Flavouring where
  /-- Natural flavouring substances or flavouring preparations (Art. 3(2)(c), (d) of Regulation
      1334/2008). -/
  | naturalOrPreparation
  /-- Flavourings identical to vanillin, or smelling or tasting of almonds, apricots or eggs. -/
  | vanillinAlmondApricotEgg
  /-- Other flavouring substances (Art. 3(2)(b) of Regulation 1334/2008). -/
  | otherSubstance
  /-- Aromatic herbs, spices, flavouring foodstuffs. -/
  | herbsSpicesFoodstuffs
  /-- Spirit drinks (point 1(a)(iv)). -/
  | spiritDrink
  deriving DecidableEq, Repr

/-- Annex I, point 1(a) (aromatised wines) and (b) (the other two categories). -/
def flavouringAuthorised : Category → Flavouring → Bool
  | .aromatisedWine, .otherSubstance => false
  | .aromatisedWine, _ => true
  | _, .spiritDrink => false
  | _, _ => true

/-! ## Arts. 31 to 34: checks, information, delegation, committee -/

/-- Arts. 4(3), 31(2), 32(3): implementing acts adopted under the examination procedure. -/
inductive ImplementingAct where
  /-- Art. 4(3): methods of analysis. -/
  | methodsOfAnalysis
  /-- Art. 31(2): administrative and physical checks by Member States (Member States are
      responsible for the checks, Art. 31(1)). -/
  | checks
  /-- Art. 32(3): notifications and exchange of information. -/
  | information
  deriving DecidableEq, Repr

/-- Committee opinion under Art. 5 of Regulation 182/2011. -/
inductive Opinion where
  | positive | negative | noOpinion
  deriving DecidableEq, Repr

/-- Art. 34(2): examination procedure; for methods of analysis (Art. 4(3)) the Commission may
    not adopt the act without an opinion. For the other acts the no-opinion case is left to
    Art. 5(4) of Regulation 182/2011 (see Assumptions). -/
def mayAdopt (a : ImplementingAct) : Opinion → Bool
  | .positive => true
  | .negative => false
  | .noOpinion => a != .methodsOfAnalysis

/-- Art. 33: the delegated powers in force. -/
inductive Power where
  /-- Art. 4(2): authorised production processes. -/
  | art4_2
  /-- Art. 5(7): supplementing Annex II. -/
  | art5_7
  /-- Art. 6a(4): indication and designation of ingredients. -/
  | art6a_4
  /-- Art. 6a(5): electronic means (Regulation 2026/471). -/
  | art6a_5
  /-- Art. 32(2): notifications. -/
  | art32_2
  /-- Art. 36(1): transitional measures. -/
  | art36_1
  deriving DecidableEq, Repr

/-- Art. 33(2), (2a): start of the five-year period; Art. 6a(5) is not listed (`none`). -/
def Power.start : Power → Option Date
  | .art4_2 | .art32_2 | .art36_1 => some ⟨2014, 3, 27⟩
  | .art5_7 => some ⟨2021, 12, 7⟩
  | .art6a_4 => some ⟨2023, 12, 8⟩
  | .art6a_5 => none

/-- Art. 33(2), (2a): end of the `k`-th tacit extension (`k = 0`: the first period). -/
def periodEnd (start : Date) (k : Nat) : Date := start.addMonths (60 * (k + 1))

/-- Art. 33(2), (2a): the report is due nine months before the end of the five-year period. -/
def reportDue (start : Date) : Date := start.addMonths 51

/-- Art. 33(2), (2a): opposition to the extension at the latest three months before the end of
    the period `k`. -/
def oppositionDeadline (start : Date) (k : Nat) : Date := start.addMonths (60 * (k + 1) - 3)

/-- Art. 33(5): end of the objection period, two months from notification, extended by two
    months on request. -/
def objectionEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 33(2): the first period of the 2014 powers ended on 27 March 2019; the report was due
    by 27 June 2018. -/
theorem first_period_2014 :
    periodEnd ⟨2014, 3, 27⟩ 0 = ⟨2019, 3, 27⟩ ∧ reportDue ⟨2014, 3, 27⟩ = ⟨2018, 6, 27⟩ ∧
    oppositionDeadline ⟨2014, 3, 27⟩ 0 = ⟨2018, 12, 27⟩ := by decide

/-- Art. 33(2a): the Art. 6a(4) power runs to 8 December 2028 before any extension. -/
theorem art6a_4_period : periodEnd ⟨2023, 12, 8⟩ 0 = ⟨2028, 12, 8⟩ := by decide

/-- Art. 33 after Regulation 2026/471: the Art. 6a(5) power has no stated period. -/
theorem art6a_5_no_period : Power.start .art6a_5 = none := rfl

/-- Art. 33(5): the objection period ends no earlier than the notification. -/
theorem objection_after_notification (n : Date) (hn : n.Valid) (e : Bool) :
    n.toDays ≤ (objectionEnd n e).toDays :=
  Date.toDays_le_addMonths hn _

/-- Art. 33(5): notified on 15 January 2027, the period ends on 15 March 2027, or on
    15 May 2027 if extended. -/
theorem objection_example :
    objectionEnd ⟨2027, 1, 15⟩ false = ⟨2027, 3, 15⟩ ∧
    objectionEnd ⟨2027, 1, 15⟩ true = ⟨2027, 5, 15⟩ := by decide

/-! ## Production processes, checks and information completed (Arts. 4, 31 and 32) -/

/-- Art. 4(3): the method of analysis to use. Union methods are based on OIV methods unless
    these would be ineffective or inappropriate; pending Union methods, those allowed by the
    Member State apply. -/
inductive Method where
  | unionBasedOnOIV | unionOther | national
  deriving DecidableEq, Repr

/-- Art. 4(3). -/
def methodToUse (unionMethodAdopted oivRelevantAndEffective : Bool) : Method :=
  if !unionMethodAdopted then .national
  else if oivRelevantAndEffective then .unionBasedOnOIV else .unionOther

theorem national_pending : methodToUse false true = .national := rfl

/-- Art. 4(2): the Commission takes account of consumers' expectations and of the OIV processes
    when establishing authorised production processes. -/
def processDelegatedActInOrder (consumerExpectations oivProcessesConsidered : Bool) : Bool :=
  consumerExpectations && oivProcessesConsidered

/-- Art. 4(1) and (4): a product complies when made under Annexes I and II and when its
    grapevine products respect the oenological practices and restrictions of Arts. 74, 75(4)
    and 80 of Regulation 1308/2013. -/
def productionCompliant (annexesIandII oenologicalPractices1308 : Bool) : Bool :=
  annexesIandII && oenologicalPractices1308

/-- Art. 31(1): each Member State is responsible for checks and designates the competent
    authority or authorities under Regulation 882/2004 (now Regulation 2017/625). -/
def checksOrganised (competentAuthorityDesignated measuresTaken : Bool) : Bool :=
  competentAuthorityDesignated && measuresTaken

/-- Art. 32(1): who may receive information notified between Member States and the Commission. -/
inductive Recipient where
  | memberStateOrCommission | thirdCountryAuthority | generalPublic
  deriving DecidableEq, Repr

/-- Art. 32(1): the information is notified between Member States and the Commission; where
    appropriate it may also go to third-country authorities or be made public. -/
def mayReceive (appropriate : Bool) : Recipient → Bool
  | .memberStateOrCommission => true
  | _ => appropriate

/-- Art. 32(2)(a) to (d): the matters a delegated act on notifications may lay down. -/
inductive NotificationRule where
  | natureAndType | methods | accessRights | publication
  deriving DecidableEq, Repr

/-- Art. 32(3)(a) to (c): the matters of the implementing acts on information. -/
inductive InformationImplementing where
  | providing | managementContentFormTiming | transmissionAndAvailability
  deriving DecidableEq, Repr

end EuLaw.Food.AromatisedWine
