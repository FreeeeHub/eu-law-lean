import EuLawLean.Customs.Nomenclature
import EuLawLean.Institutions.Languages
import EuLawLean.Institutions.Population2026

/-!
# Crystal glass marketing, Council Directive 69/493/EEC

OJ L 326, 29 December 1969, p. 36, <https://eur-lex.europa.eu/eli/dir/1969/493/oj/eng>.
English consolidation 01969L0493-20070101 (accessions, Directive 2006/96/EC and the
English Special Edition corrigendum), checked on 13 December 2026.
<https://eur-lex.europa.eu/eli/dir/1969/493/2007-01-01/eng>.
Regulation 836/2012 refers to these categories in a REACH exemption without changing them.
Case C-51/93, Meyhui, EU:C:1994:312, paragraphs 21-25:
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:61993CJ0051>.

The model takes results of the prescribed methods as evidence, and distinguishes an unresolved
finding from a product demonstrated to fall outside the categories. The assessed category is
the one claimed: the table uses cumulative minimum characteristics, rather than a rule that
always requires the highest possible designation. The inspector identifies the actual listed
words, languages, marks and market; the model applies their legal effects. It does not derive
a customs classification from the article's appearance or reproduce laboratory protocols.
-/

namespace EuLaw.Consumer.CrystalGlass

open EuLaw.Time EuLaw.Institutions EuLaw.Institutions.Languages

/-- Art. 1 and Art. 7. Use the eight-digit CN code of the goods. The destination of an
intra-Union sale is not an export outside the Union. -/
def inScope (cnCode : Nat) (intendedForExportOutsideUnion : Bool) : Bool :=
  EuLaw.Customs.Nomenclature.heading cnCode == 7013 && !intendedForExportOutsideUnion

/-- Art. 3, Annex I rows 1 to 4, in table order. -/
inductive Category where
  | fullLead | lead | crystallin | crystalline
  deriving DecidableEq, Repr

/-- Art. 6, Annex II. Incomplete evidence must not establish either suitability or a
negative classification for the purpose of the exact-nature alternative under Art. 4(2). -/
inductive Finding where
  | met | failed | unknown
  deriving DecidableEq, Repr

/-- Art. 3. All required chemical and physical characteristics must be met. -/
def Finding.both : Finding → Finding → Finding
  | .failed, _ | _, .failed => .failed
  | .met, .met => .met
  | _, _ => .unknown

/-- Art. 6, Annex II point 1. Four relevant oxide percentages, in parts per million by
mass. 10000 ppm = one percentage point. Measured values are taken at their supplied
precision without rounding down to tenths of a percent. -/
structure Oxides where
  lead : Nat
  barium : Nat
  potassium : Nat
  zinc : Nat
  deriving Repr

/-- Art. 3, Annex I columns (d)-(g). Row 4 excludes zinc; row 3 includes it. -/
def Oxides.amount (o : Oxides) : Category → Nat
  | .fullLead | .lead => o.lead
  | .crystallin => o.barium + o.lead + o.potassium + o.zinc
  | .crystalline => o.barium + o.lead + o.potassium

/-- Art. 3, Annex I column (d). Chemical threshold for the specified row, in ppm. -/
def Category.threshold : Category → Nat
  | .fullLead => 300000
  | .lead => 240000
  | .crystallin | .crystalline => 100000

/-- Art. 6, Annex II point 1.4. A first result below the limit by at most 0.1 percentage
point requires the average of at least three analyses. Read this as including the initial
analysis, since the text specifies three analyses rather than three *additional* analyses.
The average may fall short by at most 0.05 point. Compare exact sums, without rounding. -/
def oxideFinding (c : Category) (first : Oxides) (repeatAnalyses : List Oxides) : Finding :=
  let minimum := c.threshold
  let value := first.amount c
  if first.amount .crystallin > 1000000 then .unknown
  else if minimum ≤ value then .met
  else if value + 1000 < minimum then .failed
  else if repeatAnalyses.length < 2 || repeatAnalyses.any (fun o => o.amount .crystallin > 1000000)
    then .unknown
  else if (minimum - 500) * (1 + repeatAnalyses.length) ≤
      value + (repeatAnalyses.map (fun o => o.amount c)).sum then .met
  else .failed

/-- Art. 6, Annexes I and II. Density (g/cm³) and refractive index are recorded in
millionths. Hardness values are individual Vickers determinations in thousandths of HV.
The method finding covers the prescribed procedures, including a 50 g load for hardness,
and the precision for density (±0.01) and refractive index (±0.001). Those two precision
specifications do not lower the category thresholds. -/
structure Measurements where
  annexIIMethods : Bool
  first : Option Oxides
  repeats : List Oxides := []
  density : Option Nat := none
  refractiveIndex : Option Nat := none
  hardness : List Nat := []
  deriving Repr

/-- Art. 3, Annex I columns (e) and (f). A missing physical measurement is inconclusive. -/
def minimumFinding (value : Option Nat) (minimum : Nat) : Finding :=
  match value with
  | none => .unknown
  | some v => if minimum ≤ v then .met else .failed

/-- Art. 3 and Art. 6, Annex I row 4, Annex II point 2.3. Average of 15 determinations,
from 530 to 570 HV inclusive; individual replicates may lie outside that band. -/
def hardnessFinding (values : List Nat) : Finding :=
  if values.length != 15 then .unknown
  else if 530000 * 15 ≤ values.sum && values.sum ≤ 570000 * 15 then .met else .failed

/-- Art. 3 and Art. 6, Annex I. The two high-lead rows have a footnote in the index
column for an additional determination at import. Their ordinary classification uses
the density and lead oxide minima. -/
def Measurements.classify (m : Measurements) (c : Category) : Finding :=
  if !m.annexIIMethods then .unknown
  else
    let chemical := m.first.elim .unknown (fun o => oxideFinding c o m.repeats)
    let physical := match c with
      | .fullLead => minimumFinding m.density 3000000
      | .lead => minimumFinding m.density 2900000
      | .crystallin => (minimumFinding m.density 2450000).both
          (minimumFinding m.refractiveIndex 1520000)
      | .crystalline => (minimumFinding m.density 2400000).both (hardnessFinding m.hardness)
    chemical.both physical

/-- Art. 6, Annex I footnote (1). Separate non-destructive import criterion for categories
1 and 2. It supplies supplementary evidence, not an independent entitlement to either name. -/
def importIndexCheck (c : Category) (atImport : Bool) (m : Measurements) : Option Finding :=
  if atImport && (c == .fullLead || c == .lead) then
    some (if m.annexIIMethods then minimumFinding m.refractiveIndex 1545000 else .unknown)
  else none

/-- Art. 6. Results of a different laboratory method do not verify a claimed category. -/
theorem unprescribed_method_inconclusive (m : Measurements) (c : Category)
    (h : m.annexIIMethods = false) : m.classify c = .unknown := by simp [Measurements.classify, h]

/-- Art. 6, Annex II point 1.4. When a first result is too far below the statutory limit,
adding replicates does not open the special averaging route. -/
theorem outside_tolerance (c : Category) (o : Oxides) (others : List Oxides)
    (valid : o.amount .crystallin ≤ 1000000) (low : o.amount c + 1000 < c.threshold) :
    oxideFinding c o others = .failed := by
  have below : ¬ c.threshold ≤ o.amount c := by omega
  simp [oxideFinding, Nat.not_lt_of_ge valid, low, below]

/-- Art. 6, Annex II point 1.4. A valid initial result at the nominal threshold or above
needs no averaging, irrespective of how many other analyses have been supplied. -/
theorem first_at_threshold (c : Category) (o : Oxides) (others : List Oxides)
    (valid : o.amount .crystallin ≤ 1000000) (meets : c.threshold ≤ o.amount c) :
    oxideFinding c o others = .met := by
  simp [oxideFinding, Nat.not_lt_of_ge valid, meets]

/-- Art. 3, Annex I. All four categories must be ruled out to establish that the product
has none of their characteristics. Missing tests alone cannot establish this. -/
def allCategoriesExcluded (m : Measurements) : Bool :=
  [Category.fullLead, .lead, .crystallin, .crystalline].all (fun c => m.classify c == .failed)

/-- Art. 3, Annex I column (c), C-51/93, Meyhui. The decisive market is that of final
marketing to consumers. The languages used there are findings for that market. -/
structure Market where
  finalState : MemberState
  languages : List Lang
  deriving Repr

/-- Art. 3, Annex I column (b). A verified printed description, including the corresponding
percentage marking in the high-lead rows. The caller supplies the row(s) of the actual
wording in the applicable text. The Dutch entries with specific country footnotes have
dedicated constructors; SONOORGLAS is also a row-4 term. -/
inductive ListedName where
  | oneRow (row : Category) (language : Lang)
  | sharedLowerRows (language : Lang)
  | kristallijnglas
  | sonoorglas
  deriving Repr

/-- Art. 3, Annex I column (b). Look up common canonical wordings from the table. The
percentage is part of the key for rows 1 and 2. This convenience function expects the
table spelling, with one space before the percentage sign. Other listed languages and
typographic variants are supplied as a verified `ListedName`, not rejected as unlawful. -/
def canonicalName? (lang : Lang) (text : String) : Option ListedName :=
  match lang, text.toUpper with
  | .en, "FULL LEAD CRYSTAL 30 %" | .fr, "CRISTAL SUPÉRIEUR 30 %" | .fr, "CRISTAL SUPERIEUR 30 %"
  | .de, "HOCHBLEIKRISTALL 30 %" | .nl, "VOLLOODKRISTAL 30 %" => some (.oneRow .fullLead lang)
  | .en, "LEAD CRYSTAL 24 %" | .fr, "CRISTAL AU PLOMB 24 %" | .de, "BLEIKRISTALL 24 %"
  | .nl, "LOODKRISTAL 24 %" => some (.oneRow .lead lang)
  | .en, "CRYSTAL GLASS" | .en, "CRYSTALLIN" | .de, "KRISTALLGLAS" =>
    some (.sharedLowerRows lang)
  | .fr, "CRISTALLIN" => some (.oneRow .crystallin lang)
  | .fr, "VERRE SONORE" => some (.oneRow .crystalline lang)
  | .nl, "KRISTALLIJNGLAS" => some .kristallijnglas
  | .nl, "SONOORGLAS" => some .sonoorglas
  | _, _ => none

/-- Art. 3, Annex I columns (b) and (c), footnotes (2)-(3), and C-51/93. Names in rows 1
and 2 are free as to origin and destination. Lower-row words must be in a language of the
final market, even if a different-language word would be understood by consumers. -/
def ListedName.admits (name : ListedName) (c : Category) (market : Market) : Bool :=
  let lower := c == .crystallin || c == .crystalline
  match name with
  | .oneRow row lang =>
    row == c && (!lower || market.languages.contains lang) && !(row == .crystallin && lang == .nl)
  | .sharedLowerRows lang => lower && lang != .nl && market.languages.contains lang
  | .kristallijnglas => c == .crystallin && market.finalState == .belgium &&
      market.languages.contains .nl
  | .sonoorglas => market.languages.contains .nl &&
      (c == .crystalline || (c == .crystallin && market.finalState == .netherlands))

/-- Art. 3 and Art. 4(1). A legally usable column (b) name in the specific row. -/
def usableInRow (m : Measurements) (market : Market) (n : ListedName) (c : Category) : Bool :=
  m.classify c == .met && n.admits c market

/-- Art. 3, Annex I column (b). A spelling shared by two languages may be used if any
of its verified readings names the product in the final market. Searches the four
languages in the convenience table. For additional languages use `usableInRow`. -/
def canonicalUsableInRow (m : Measurements) (market : Market) (wording : String)
    (c : Category) : Bool :=
  [Lang.en, .fr, .de, .nl].any (fun lang =>
    (canonicalName? lang wording).any (fun name => usableInRow m market name c))

/-- Art. 3, Annex I column (c). The German-market exception names exactly two expressions,
in capital letters. The official German implementation, KrGlasKennzG §2(1)(3), confirms
the minimum reading of 18% and expressly requires nD ≥ 1.520 for pressed lead glass sold
in Germany. The latter is a German implementing condition for this German-only route.
Annex II point 1.4 names 30, 24 and 10 only. See
<https://www.gesetze-im-internet.de/krglaskennzg/__2.html>. -/
def germanPressed (market : Market) (m : Measurements) (pressed : Bool) (wording : String) : Bool :=
  market.finalState == .germany && pressed && m.annexIIMethods &&
    (wording == "PRESSBLEIKRISTALL" || wording == "BLEIKRISTALL GEPRESST") &&
    m.first.any (fun o => o.amount .crystallin ≤ 1000000 && 180000 ≤ o.lead) &&
    minimumFinding m.density 2700000 == .met && minimumFinding m.refractiveIndex 1520000 == .met

/-- Art. 3 and Art. 4. Distinguish the German column (c) exception from a listed column
(b) description. Other unreserved commercial wording is handled through the separate
inspection for potentially confusing marks or inscriptions. -/
inductive Description where
  | listed (name : ListedName)
  | germanPressedGlass (wording : String)
  deriving Repr

/-- Art. 3, Annex I. Any genuinely matching listed row can support a shared name. -/
def Description.permitted (d : Description) (m : Measurements) (market : Market)
    (pressed : Bool) : Bool :=
  match d with
  | .listed n => [Category.fullLead, .lead, .crystallin, .crystalline].any (usableInRow m market n)
  | .germanPressedGlass words => germanPressed market m pressed words

/-- Art. 4(1), Annex I columns (h)-(i). Size is the diameter of a circle or the side of
a square/equilateral triangle in micrometres. Other shapes and colours may not stand in
for the prescribed identifying symbol. -/
inductive Shape where
  | circle | square | equilateralTriangle | other
  deriving DecidableEq, Repr

inductive Colour where
  | gold | silver | other
  deriving DecidableEq, Repr

structure Symbol where
  shape : Shape
  colour : Colour
  sizeMicrometres : Nat
  deriving Repr

/-- Art. 4(1), Annex I. One-centimetre minima are inclusive for all three symbols. -/
def Symbol.matches (s : Symbol) (c : Category) : Bool :=
  let (shape, colour) := match c with
    | .fullLead | .lead => (Shape.circle, Colour.gold)
    | .crystallin => (.square, .silver)
    | .crystalline => (.equilateralTriangle, .silver)
  s.shape == shape && s.colour == colour && 10000 ≤ s.sizeMicrometres

/-- Art. 4(2). The trigger is a finding about the main part, adjective or root of a trade
mark, undertaking name or other inscription, including confusing variants. -/
inductive Prefix where
  | missing | exactNature (accurate : Bool) | designation (description : Description)
  deriving Repr

structure Inscription where
  triggersRule : Bool
  immediatelyPreceded : Bool
  veryProminent : Bool
  prefixUsed : Prefix
  deriving Repr

/-- Art. 4(2)(a)-(b). A description of the crystal product can qualify the mark. The
alternative exact-nature statement is for glass demonstrated to have none of the table's
characteristics as a category. Mere lack of sufficient tests does not establish that fact. -/
def Inscription.passes (i : Inscription) (m : Measurements) (market : Market) (pressed : Bool) :
    Bool :=
  !i.triggersRule || (i.immediatelyPreceded && i.veryProminent &&
    match i.prefixUsed with
    | .missing => false
    | .exactNature accurate => accurate && allCategoriesExcluded m
    | .designation d => d.permitted m market pressed)

/-- Art. 4(1). Only an actual column (b) name on the product can support a symbol in its
corresponding row. The exceptional German wording in column (c) cannot by itself do so. -/
def symbolSupported (s : Symbol) (names : List Description) (m : Measurements)
    (market : Market) : Bool :=
  names.any (fun d => match d with
    | .germanPressedGlass _ => false
    | .listed n => [Category.fullLead, .lead, .crystallin, .crystalline].any (fun c =>
        usableInRow m market n c && s.matches c))

/-- Art. 2, Art. 3 and Art. 4(2). Each presentation lists every commercial description
and potentially confusing inscription found in it. A qualifying prefix is itself a
commercial description and is checked and counted as such. -/
structure Presentation where
  descriptions : List Description
  inscriptions : List Inscription
  deriving Repr

/-- Art. 4(1)-(2). A category name printed as a brand qualifier is still a description
borne by the product. It need not be entered a second time in the list of ordinary names. -/
def Presentation.allDescriptions (p : Presentation) : List Description :=
  p.descriptions ++ p.inscriptions.filterMap (fun i => match i.prefixUsed with
    | .designation d => some d
    | _ => none)

def Presentation.passes (p : Presentation) (m : Measurements) (market : Market)
    (pressed : Bool) : Bool :=
  p.allDescriptions.all (fun d => d.permitted m market pressed) &&
    p.inscriptions.all (fun i => i.passes m market pressed)

/-- Art. 4(1) and Art. 5. A symbol is optional even for labelled crystal. The name
and symbol may occupy a single label or separate labels on the same product. -/
inductive SymbolPlacement where
  | sameLabel | separateLabel
  deriving Repr

/-- Arts. 1-7. The result concerns compliance evidence for these presentation rules.
Composition and manufacturing characteristics enter through tested results; the inventory
must include all publicity. An out-of-scope product is not assessed. -/
def assess (cnCode : Nat) (exportOutsideUnion : Bool) (market : Market) (pressed : Bool)
    (m : Measurements) (product : Presentation) (publicity : List Presentation)
    (symbols : List (Symbol × SymbolPlacement)) : Option Bool :=
  if !inScope cnCode exportOutsideUnion then none
  else some (product.passes m market pressed &&
    publicity.all (fun p => p.passes m market pressed) &&
    symbols.all (fun s => symbolSupported s.1 product.allDescriptions m market))

/-- Art. 4(1) and Art. 5. Moving an unchanged symbol between labels on one product has
no effect on the presentation assessment. -/
theorem placement_irrelevant (code : Nat) (exported pressed : Bool) (market : Market)
    (m : Measurements) (p : Presentation) (ads : List Presentation) (s : Symbol) :
    assess code exported market pressed m p ads [(s, .sameLabel)] =
    assess code exported market pressed m p ads [(s, .separateLabel)] := rfl

/-- Art. 4(1). A symbol with no listed product description cannot be authorised. -/
theorem unsupported_symbol (s : Symbol) (m : Measurements) (market : Market) :
    symbolSupported s [] m market = false := rfl

/-- Art. 8. Eighteen months after notification. EUR-Lex records notification on
16 December 1969 and the transposition date as 16 June 1971. -/
def transpositionDeadline (notification : Date) : Date := notification.addMonths 18

/-- Art. 8. States put the measures into force within eighteen months and immediately
inform the Commission. Subsequent drafts of the main national measures must be sent in
time for the Commission to offer observations, from notification of the Directive. -/
def implementation (notified effective : Date) (commissionInformedForthwith : Bool)
    (subsequentMainDraftsNotifiedInTime : List Bool) : Bool :=
  decide (notified.Valid ∧ effective.Valid ∧ effective ≤ transpositionDeadline notified) &&
    commissionInformedForthwith && subsequentMainDraftsNotifiedInTime.all id

/-- Art. 9. The Directive is addressed to the Member States. -/
def addressees : String := "Member States"

end EuLaw.Consumer.CrystalGlass
