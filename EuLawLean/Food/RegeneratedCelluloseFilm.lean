import EuLawLean.Food.FoodContactMaterials
import EuLawLean.Institutions.OfficialJournal

/-!
# Food-contact articles made of regenerated cellulose film

[Commission Directive 2007/42/EC, OJ L 172, 30 June 2007](https://eur-lex.europa.eu/eli/dir/2007/42/oj/eng).
CELLAR gives the original codified text 32007L0042 in force, with no subsequent amendment
or corrigendum. For plastics, [Regulation 10/2011, Art. 21 and Annex VI](https://eur-lex.europa.eu/eli/reg/2011/10/2026-07-14/eng)
redirects Art. 4's references from 1 May 2011. The input for the applicable plastics rules
includes any transitional provisions and other applicable restrictions. The horizontal
[Regulation 1935/2004](https://eur-lex.europa.eu/eli/reg/2004/1935/oj/eng) also applies.

This is a legal assessment of a finished article. Listing and purity of a substance or
group in the applicable Annex II row, the full chemical specifications and any
substance-specific restrictions beyond the checks below are findings from its compliance
dossier. Measurements are exact rational numbers. Negative values are invalid. The
model does not determine a laboratory result or purport to certify all food-contact law.
-/

namespace EuLaw.Food.RegeneratedCelluloseFilm

open EuLaw.Time EuLaw.Institutions

/-- Art. 8: twentieth day following publication on 30 June 2007. -/
def entryIntoForce : Date := ⟨2007, 7, 20⟩

/-- Art. 1(2)-(3), Annex I: thin sheet from refined cellulose derived from unrecycled
    wood or cotton. Coating one or both faces does not exclude it. Synthetic casings are
    excluded even if made from qualifying cellulose and in contact with food. -/
structure Article where
  thinSheetFromAnnexISource : Bool
  intendedFoodContact : Bool
  foodContactByVirtueOfPurpose : Bool
  itselfFinishedOrPartOfFinishedProduct : Bool
  syntheticCasing : Bool
  deriving Repr

/-- Art. 1: a component of a finished article containing other materials is included. -/
def Article.inScope (a : Article) : Bool :=
  a.thinSheetFromAnnexISource && (a.intendedFoodContact || a.foodContactByVirtueOfPurpose) &&
    a.itselfFinishedOrPartOfFinishedProduct && !a.syntheticCasing

/-- Art. 2(a)-(c): the three permitted types. An in-scope sheet with a different
    coating fails the type test. -/
inductive FilmType where
  | uncoated | celluloseCoated | plasticCoated | other
  deriving DecidableEq, Repr

/-- Art. 3(1)-(2), Art. 4(1): for a listed ingredient the applicable row and restrictions
    are verified for its function and layer. The derogation is confined to *unlisted*
    dyes, pigments or adhesives, with no detectable migration by a validated method. -/
inductive Use where
  | listed (allRowRestrictionsMet : Bool)
  | unlistedColour (validatedNoDetectableTrace : Bool)
  | unlistedAdhesive (validatedNoDetectableTrace : Bool)
  | otherUnlisted
  deriving DecidableEq, Repr

/-- Art. 3(2): this derogation is from Art. 3(1); it cannot be applied to the
    plastic-coated base under Art. 4(1) or to a listed substance used outside its limits. -/
def Use.authorised (u : Use) (article3Derogation : Bool) : Bool :=
  match u with
  | .listed withinRestrictions => withinRestrictions
  | .unlistedColour noTrace | .unlistedAdhesive noTrace => article3Derogation && noTrace
  | .otherUnlisted => false

/-- Art. 3 and Art. 4(1), Annex II part I: mass percentages use the anhydrous *uncoated*
    film as denominator even where the finished film has a coating. The inputs refer to the
    same sample and the separate classes of constituents. We never round at a threshold. -/
structure BaseMass where
  anhydrousUncoated : Rat
  cellulose : Rat
  totalSofteners : Rat
  totalOtherAdditives : Rat
  deriving Repr

/-- Annex II part I A and B: at least 72% cellulose, at most 27% softeners and 1% other
    additives. The totals cannot exceed the mass of the sample. -/
def BaseMass.meetsLimits (b : BaseMass) : Bool :=
  decide (0 < b.anhydrousUncoated ∧ 0 ≤ b.cellulose ∧ 0 ≤ b.totalSofteners ∧ 0 ≤ b.totalOtherAdditives ∧
    b.cellulose + b.totalSofteners + b.totalOtherAdditives ≤ b.anhydrousUncoated ∧
    72 * b.anhydrousUncoated ≤ 100 * b.cellulose ∧
    100 * b.totalSofteners ≤ 27 * b.anhydrousUncoated ∧
    100 * b.totalOtherAdditives ≤ b.anhydrousUncoated)

/-- Annex II part I B.1: use of either of the two named glycols requires a film intended
    to be coated for food with no physically free water at its surface. Each result is
    mg/kg in the contacted food. The cap applies to their sum, not separately to each. -/
def glycolUseMet (eitherGlycolUsed intendedToBeCoated surfaceFreeWater : Bool)
    (diethyleneGlycolMgKg ethyleneGlycolMgKg : Rat) : Bool :=
  !eitherGlycolUsed || (intendedToBeCoated && !surfaceFreeWater &&
    decide (0 ≤ diethyleneGlycolMgKg ∧ 0 ≤ ethyleneGlycolMgKg ∧
      diethyleneGlycolMgKg + ethyleneGlycolMgKg ≤ 30))

/-- Annex II part I B.2: amounts in mg/dm² for substances in the same legal indent must
    be combined, including where split across supply records. Rows of a class carry unique
    identifiers from the legal table. The two special second-class rows have lower caps. -/
inductive Row where
  | firstClass (indent : Nat) | secondClass (indent : Nat)
  | distearate | aminostearamide | thirdClass (indent : Nat) | polyethyleneamines | fourthClass (indent : Nat)
  deriving DecidableEq, Repr

/-- Annex II part I B.2: these group numbers refer to the four legally separate classes. -/
def Row.classNumber : Row → Nat
  | .firstClass _ => 1
  | .secondClass _ | .distearate | .aminostearamide => 2
  | .thirdClass _ | .polyethyleneamines => 3
  | .fourthClass _ => 4

/-- Annex II part I B.2: 2 per first-class indent, 0.2 per ordinary second-class indent,
    0.05 for distearate of dihydroxyethyl diethylene triamine monoacetate and 0.1 for
    polyethylene-aminostearamide ethylsulphate. Classes III and IV instead have group totals.
    Other individual specifications are supplied in the corresponding authorised-use finding. -/
def Row.perIndentLimit : Row → Option Rat
  | .firstClass _ => some 2
  | .secondClass _ => some (1/5)
  | .distearate => some (1/20)
  | .aminostearamide => some (1/10)
  | .polyethyleneamines => some (3/4)
  | .thirdClass _ | .fourthClass _ => none

/-- Annex II part I B.2 and part II C.4.1: add amounts belonging to the selected rows.
    Input amounts are measured per dm², including the food-facing coating where required. -/
def amountFor (rows : List (Row × Rat)) (selected : Row → Bool) : Rat :=
  (rows.filter (fun r => selected r.1)).foldl (fun total r => total + r.2) 0

/-- Annex II part I B.2: the second-class group limit is 1 mg/dm² on top of each per-indent
    limit. Third-class total is 1 and fourth-class total is 0.01 mg/dm². No pooled class I
    limit of 2 is imposed; there is a separate 1% mass ceiling on other additives as a whole. -/
def areaLimitsMet (rows : List (Row × Rat)) : Bool :=
  rows.all (fun r => decide (0 ≤ r.2) &&
    (r.1.perIndentLimit.all (fun maximum => decide (amountFor rows (· == r.1) ≤ maximum)))) &&
    decide (amountFor rows (fun r => r.classNumber == 2) ≤ 1 ∧
      amountFor rows (fun r => r.classNumber == 3) ≤ 1 ∧
      amountFor rows (fun r => r.classNumber == 4) ≤ 1/100)

/-- Annex II part I B.1 and B.2: additional readings for specified ingredients actually used.
    Molecular weights are compared with the listed ranges. Free propanediol is percent of
    the substance; free formaldehyde and melamine are mg/dm² of the applicable film area. -/
inductive IngredientReading where
  | softenerPEG (meanWeight : Rat) | firstClassPEG (meanWeight : Rat)
  | softenerPPG (meanWeight freePropanediolPercent : Rat)
  | melamineResin (freeFormaldehyde freeMelamine : Rat) | ureaResin (freeFormaldehyde : Rat)
  deriving Repr

/-- Art. 3, Annex II part I B: the boundaries of the two PEG ranges are inclusive.
    The two listed melamine condensates share the same residue limits. -/
def IngredientReading.meetsLimits : IngredientReading → Bool
  | .softenerPEG w => decide (250 ≤ w ∧ w ≤ 1200)
  | .firstClassPEG w => decide (1200 ≤ w ∧ w ≤ 4000)
  | .softenerPPG w free => decide (0 < w ∧ w ≤ 400 ∧ 0 ≤ free ∧ free ≤ 1)
  | .melamineResin f m => decide (0 ≤ f ∧ f ≤ 1/2 ∧ 0 ≤ m ∧ m ≤ 3/10)
  | .ureaResin f => decide (0 ≤ f ∧ f ≤ 1/2)

/-- Annex II part II C.4.2: identification by legal indent for specific coating additives;
    the remaining authorised indents carry the common ceiling of 2 mg/dm². -/
inductive CoatingAdditive where
  | dimethylpolysiloxane | octadecyldiethyleneoxidePhosphates | bha | bht | tinMaleate
  | otherListedIndent (id : Nat)
  deriving DecidableEq, Repr

/-- Annex II part II C.4.2: separate limits for separate indents of the food-facing coat.
    The phosphate row groups both mono and bis forms together. -/
def CoatingAdditive.limit : CoatingAdditive → Rat
  | .dimethylpolysiloxane => 1
  | .octadecyldiethyleneoxidePhosphates => 1/5
  | .bha | .bht | .tinMaleate => 3/50
  | .otherListedIndent _ => 2

/-- Annex II part II C.4.2: split amounts within a single indent are added before testing. -/
def coatingIndentLimitsMet (rows : List (CoatingAdditive × Rat)) : Bool :=
  rows.all fun (kind, amount) =>
    let same := (rows.filter (fun r => r.1 == kind)).foldl (fun total r => total + r.2) 0
    decide (0 ≤ amount ∧ same ≤ kind.limit)

/-- Annex II part II C: group quantities in mg/dm² of the food-facing coating. For the
    C.4 total, include the uncoated film and its food-facing coating. Additional per-row
    limits, purity, permitted identities and uses are assessed below or in the coating-use evidence. -/
structure CoatingAmounts where
  polymers : Rat
  resins : Rat
  permittedResinCoatingType : Bool
  plasticisers : Rat
  dicyclohexylPhthalate : Rat
  combinedOtherAdditives : Rat
  solvents : Rat
  toluene : Rat
  deriving Repr

/-- Annex II part II C.1-5: total 50 mg/dm² polymers, 12.5 resins subject to the specified
    coating type, 6 plasticisers, 6 other additives and 0.6 solvents. Toluene has the
    additional 0.06 mg/dm² limit in the contacted coating. -/
def CoatingAmounts.meetsLimits (c : CoatingAmounts) : Bool :=
  decide (0 ≤ c.polymers ∧ c.polymers ≤ 50 ∧ 0 ≤ c.resins ∧ c.resins ≤ 25/2 ∧
    (c.resins = 0 ∨ c.permittedResinCoatingType = true) ∧
    0 ≤ c.plasticisers ∧ c.plasticisers ≤ 6 ∧ 0 ≤ c.dicyclohexylPhthalate ∧
    c.dicyclohexylPhthalate ≤ 4 ∧ c.dicyclohexylPhthalate ≤ c.plasticisers ∧ 0 ≤ c.combinedOtherAdditives ∧ c.combinedOtherAdditives ≤ 6 ∧
    0 ≤ c.solvents ∧ c.solvents ≤ 3/5 ∧ 0 ≤ c.toluene ∧ c.toluene ≤ 3/50 ∧ c.toluene ≤ c.solvents)

/-- Annex II part II C.3: for 2-ethylhexyl diphenyl phosphate either demonstration suffices.
    A test result must be present in at least one of the alternatives; units differ. -/
def phosphateLimitMet (foodMgKg coatingMgDm2 : Option Rat) : Bool :=
  foodMgKg.all (fun x => decide (0 ≤ x)) && coatingMgDm2.all (fun x => decide (0 ≤ x)) &&
    (foodMgKg.any (fun x => decide (x ≤ 12/5)) || coatingMgDm2.any (fun x => decide (x ≤ 2/5)))

/-- Art. 4 and Annex VI to Regulation 10/2011: Art. 2 of Directive 2002/72 corresponds to
    Art. 12, and its Arts. 7 and 8 correspond to Arts. 17 and 18 (expression and verification
    of migration). The old positive lists/specifications also follow the Annex VI mapping.
    The regime is selected by date, subject to the applicable transition and testing rules. -/
inductive PlasticsRegime where
  | directive2002 | regulation2011
  deriving DecidableEq, Repr

/-- Art. 4, Regulation 10/2011 Art. 21: changeover on 1 May 2011. -/
def plasticsRegimeOn (day : Date) : PlasticsRegime :=
  if day < (⟨2011, 5, 1⟩ : Date) then .directive2002 else .regulation2011

/-- Art. 4, Regulation 10/2011 Art. 22(5): previously compliant stock lawfully placed on
    the market before 1 May 2011 may still be placed on the market through 31 December 2012.
    The input is the evidenced date of lawful placing, not a manufacture date. -/
def previousPlasticsStockEligible (day : Date) (lawfullyPlaced : Option Date) : Bool :=
  decide (day.Valid ∧ (⟨2011, 5, 1⟩ : Date) ≤ day ∧ day ≤ (⟨2012, 12, 31⟩ : Date)) &&
    lawfullyPlaced.any (fun placed => decide (placed.Valid ∧ placed < (⟨2011, 5, 1⟩ : Date)))

/-- Art. 4(3), Regulation 10/2011 Art. 12: general limit 10 mg/dm² in simulant, replaced
    by 60 mg/kg of simulant for food intended for infants/young children. The typed unit
    prevents substituting an area result for a mass result. -/
inductive OverallMigration where
  | simulantMgDm2 (amount : Rat) | simulantMgKg (amount : Rat)
  deriving Repr

/-- Art. 4(3): the current overall migration limit for the relevant food category. -/
def overallMigrationMet (infantOrYoungChildFood : Bool) : OverallMigration → Bool
  | .simulantMgDm2 x => !infantOrYoungChildFood && decide (0 ≤ x ∧ x ≤ 10)
  | .simulantMgKg x => infantOrYoungChildFood && decide (0 ≤ x ∧ x ≤ 60)

/-- Arts. 3-4: finished-film compliance record. The base and any coating each have their
    own complete list of ingredient uses. Each listed-use finding verifies membership and
    restrictions in the legally applicable part, including purity and unmodelled individual
    specifications. Include each applicable ingredient reading with its measured value.
    For cellulosic coatings the base and relevant C.4.1 food-face additions are assembled
    from separate records. The coating-specific readings refer to C.4.2. -/
structure Dossier where
  baseMass : BaseMass
  baseUses : List Use
  baseRows : List (Row × Rat)
  restrictedIngredientReadings : List IngredientReading
  glycolUsed : Bool
  foodHasFreeSurfaceWater : Bool
  diethyleneGlycolMgKg : Rat
  ethyleneGlycolMgKg : Rat
  coatingUses : List Use
  coatingRows : List (Row × Rat)
  coatingSpecificRows : List (CoatingAdditive × Rat)
  coatingAmounts : CoatingAmounts
  phosphateUsed : Bool
  phosphateFoodMgKg : Option Rat
  phosphateCoatingMgDm2 : Option Rat
  plasticsRegimeAssessed : PlasticsRegime
  lawfullyPlacedUnderEarlierRules : Option Date := none
  plasticCoatingListAndRestrictionsMet : Bool
  applicableMigrationExpressionAndVerificationMet : Bool
  historicalOverallMigrationMet : Bool
  infantOrYoungChildFood : Bool
  overall : OverallMigration
  deriving Repr

/-- Arts. 3-4: assess the layer-specific route under the Directive. For a plastic-coated
    sheet, the base must satisfy part I without the Art. 3 dye/adhesive derogation.
    The plastics coating is assessed under the law applicable on the given date. The result
    for the old overall limit includes its former alternative measurement cases. -/
def compositionMet (day : Date) (kind : FilmType) (d : Dossier) : Bool :=
  d.baseMass.meetsLimits && areaLimitsMet d.baseRows && !d.baseUses.isEmpty &&
    d.restrictedIngredientReadings.all IngredientReading.meetsLimits &&
    glycolUseMet d.glycolUsed (kind != .uncoated) d.foodHasFreeSurfaceWater d.diethyleneGlycolMgKg d.ethyleneGlycolMgKg &&
    d.baseUses.all (fun u => u.authorised (kind != .plasticCoated)) &&
    match kind with
    | .uncoated => true
    | .celluloseCoated =>
      let combinedRows := d.baseRows ++ d.coatingRows
      let recordedOtherAdditives := amountFor combinedRows (fun _ => true) +
        d.coatingSpecificRows.foldl (fun total r => total + r.2) 0
      !d.coatingUses.isEmpty && d.coatingUses.all (fun u => u.authorised true) &&
        d.coatingAmounts.meetsLimits && areaLimitsMet combinedRows &&
        coatingIndentLimitsMet d.coatingSpecificRows &&
        decide (recordedOtherAdditives ≤ d.coatingAmounts.combinedOtherAdditives) &&
        (!d.phosphateUsed || phosphateLimitMet d.phosphateFoodMgKg d.phosphateCoatingMgDm2)
    | .plasticCoated =>
      (d.plasticsRegimeAssessed == plasticsRegimeOn day ||
        (d.plasticsRegimeAssessed == .directive2002 && previousPlasticsStockEligible day d.lawfullyPlacedUnderEarlierRules)) &&
        d.plasticCoatingListAndRestrictionsMet &&
        d.applicableMigrationExpressionAndVerificationMet &&
        (if d.plasticsRegimeAssessed == .regulation2011 then overallMigrationMet d.infantOrYoungChildFood d.overall
         else d.historicalOverallMigrationMet)
    | .other => false

/-- Art. 6(1)-(3): the declaration concerns intended food-contact materials at marketing
    stages other than retail. The exemption by nature is confined to the declaration.
    Any indicated special conditions must still appear on the applicable label. -/
structure Sale where
  retail : Bool
  foodContactClearByNature : Bool
  writtenDeclarationAccompanies : Bool
  supportingDocumentationAvailable : Bool
  specialConditionsIndicated : Bool
  labelledAccordingly : Bool
  deriving Repr

/-- Art. 6(1)-(2) read with Regulation 1935/2004 Art. 16(1): specific declaration requirement
    and underlying supporting documentation where the declaration is required. Other general
    documentation and traceability requirements are outside this check. -/
def Sale.declarationRequired (s : Sale) (intended : Bool) : Bool :=
  intended && !s.retail && !s.foodContactClearByNature

/-- Art. 6(3): this label obligation is independent of the marketing stage and of
    exemption from having to provide a declaration. -/
def Sale.marketingMet (s : Sale) (intended : Bool) : Bool :=
  FoodContactMaterials.declarationOk (s.declarationRequired intended) s.writtenDeclarationAccompanies
    s.supportingDocumentationAvailable && (!s.specialConditionsIndicated || s.labelledAccordingly)

/-- Arts. 1-6, Art. 8: ordinary EU assessment. A printed surface in actual contact with
    food is barred irrespective of the composition's compliance. Printing on the outer face
    alone does not contravene Art. 5. None indicates an invalid day or an out-of-scope case. -/
def articleMeets (day : Date) (a : Article) (kind : FilmType) (d : Dossier) (s : Sale)
    (printedSurfaceTouchesFood : Bool) : Option Bool := do
  guard (decide (day.Valid ∧ entryIntoForce ≤ day) && a.inScope)
  return !printedSurfaceTouchesFood && compositionMet day kind d && s.marketingMet a.intendedFoodContact

/-- Art. 7, Annex IV: corresponding provisions for references to Directive 93/10/EEC.
    The old Arts. 5, 6 and Annex III have no direct counterparts. Article 1 covers only
    the portions listed in the table for the three source provisions. -/
inductive OldProvision where
  | art1paras1And2 | art1para3IntroAndB | art1a | art2 | art2a | art3 | art4 | art5 | art6 | art7
  | annexI | annexII | annexIII
  deriving DecidableEq, Repr

/-- Art. 7: references to the predecessor are read in accordance with Annex IV. -/
def correspondingProvision : OldProvision → Option String
  | .art1paras1And2 => some "Art. 1(1)-(2)"
  | .art1para3IntroAndB => some "Art. 1(3)"
  | .art1a => some "Art. 2"
  | .art2 => some "Art. 3"
  | .art2a => some "Art. 4"
  | .art3 => some "Art. 5"
  | .art4 => some "Art. 6"
  | .art5 | .art6 | .annexIII => none
  | .art7 => some "Art. 9"
  | .annexI => some "Annex I"
  | .annexII => some "Annex II"

/-- Art. 7, Annex III B: date and effect of saved national implementation requirements
    for pre-codification measures. The 2006 prohibition concerns manufacture and import.
    Existing stocks are not declared unmarketable merely by that prohibition. -/
inductive SavedObligation where
  | transpose1993 | allowCompliant1993 | banNeither1993Nor1983ExceptJulyFilm
  | banJulyFilmUnder1992 | ban1983Only | transpose2004 | allowCompliant2004 | barManufactureImport2004
  deriving DecidableEq, Repr

/-- Art. 7 and Annex III B, footnotes 1-5: operative historical dates preserved by the
    repeal of Directive 93/10/EEC as amended by 93/111/EC and 2004/14/EC. No separate
    transposition date for 93/111/EC is listed. -/
def SavedObligation.day : SavedObligation → Date
  | .transpose1993 | .allowCompliant1993 | .banNeither1993Nor1983ExceptJulyFilm => ⟨1994, 1, 1⟩
  | .banJulyFilmUnder1992 => ⟨1994, 7, 1⟩
  | .ban1983Only => ⟨1995, 1, 1⟩
  | .transpose2004 | .allowCompliant2004 => ⟨2005, 7, 29⟩
  | .barManufactureImport2004 => ⟨2006, 1, 29⟩

/-- Art. 7 and Art. 8: the predecessor is repealed from the entry into force of the
    codification, without disturbing the historical obligations in Annex III B. -/
def predecessorReplaced (day : Date) : Bool := decide (day.Valid ∧ entryIntoForce ≤ day)

/-- Art. 9: the addressees are Member States. -/
def addressedToMemberState (isMemberState : Bool) : Bool := isMemberState

/-- Art. 1(3): synthetic cellulose casings are excluded, independently of food contact. -/
theorem synthetic_casing_excluded (a : Article) (h : a.syntheticCasing = true) : a.inScope = false := by
  simp [Article.inScope, h]

/-- Art. 3(2) and Art. 4(1): an unlisted adhesive with validated absence of detectable
    migration satisfies the narrow derogation only where the Art. 3 route is applicable. -/
theorem adhesive_derogation_limited : (Use.unlistedAdhesive true).authorised true = true ∧
    (Use.unlistedAdhesive true).authorised false = false := by decide

/-- Art. 5: where this Directive applies, direct food contact with the printed side
    defeats compliance even if every material and marketing check succeeds. -/
theorem printed_contact_fails (day : Date) (a : Article) (k : FilmType) (d : Dossier) (s : Sale)
    (hv : day.Valid) (hd : entryIntoForce ≤ day) (ha : a.inScope = true) :
    articleMeets day a k d s true = some false := by
  simp [articleMeets, hv, hd, ha, guard]

/-- Annex II part I B.1: passing individual readings cannot overcome the joint food
    limit if their sum exceeds 30 mg/kg. -/
theorem glycol_sum_above_limit (x y : Rat) (h : 30 < x + y) :
    glycolUseMet true true false x y = false := by
  simp [glycolUseMet, Rat.not_le.mpr h]

/-- Art. 6(2)-(3): at retail an indicated condition of use must still be labelled even
    though the Article 6(1) declaration is not required there. -/
theorem retail_special_label (s : Sale) (intended : Bool) (hr : s.retail = true)
    (hc : s.specialConditionsIndicated = true) :
    s.marketingMet intended = s.labelledAccordingly := by
  simp [Sale.marketingMet, Sale.declarationRequired, FoodContactMaterials.declarationOk, hr, hc]

end EuLaw.Food.RegeneratedCelluloseFilm
