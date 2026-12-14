import EuLawLean.Food.SpecificGroups

/-!
# Consumer information on gluten, Implementing Regulation (EU) No 828/2014

Source: https://eur-lex.europa.eu/eli/reg_impl/2014/828/oj/eng (OJ L 228, 31 July 2014,
pp. 5 to 8). The act is in force. CELLAR lists 02014R0828-20140731 in Czech, Croatian and
Latvian only. The three language corrigenda do not affect the English text used here.
Croatian consolidation: https://eur-lex.europa.eu/eli/reg_impl/2014/828/2014-07-31/hrv

Arts. 1, 3 and 4 govern voluntary information to consumers on absence or reduced presence of
gluten. Each assessment covers one presentation of such information in the EU. Silence means
that no such information is given. Compulsory allergen declarations under Regulation
1169/2011 are a separate question. The fair-information assessment under that act, the
food's classification, its actual formulation, grain origin, contamination precautions and
measured gluten contents are facts supplied by the caller.

Annex A: the English, French and German texts include equality at 20 mg/kg for "gluten-free",
as does recital 11. The Croatian consolidation uses "manji od" (less than) for that finished
food statement. We follow the inclusive reading. Annex B sets an independent maximum for
the oats themselves. Quantities are exact non-negative rational concentrations.

Art. 4 refers to the definitions in Directive 2006/141/EC. The model reuses the formula
categories of Regulation 609/2013, Art. 2(2)(c), (d). For the replacement of the earlier
Directive see Delegated Regulation 2016/127, Arts. 13 and 14.
-/

namespace EuLaw.Food.GlutenStatements

open EuLaw.Time

/-- Art. 2(a), Annex A and B: measured mg/kg of the defined gluten fraction, as an exact ratio.
    Protein identification (including intolerance and insolubility in water and 0.5 M sodium
    chloride solution) is upstream of the measurement. -/
structure Concentration where
  numerator : Nat
  denominator : Nat
  positive : 0 < denominator
  deriving Repr

/-- Art. 3(1), Annex A and B: compare with an inclusive mg/kg limit without rounding. -/
def Concentration.atMost (c : Concentration) (limit : Nat) : Bool :=
  decide (c.numerator ≤ limit * c.denominator)

/-- Art. 3(1), Annex B: the oats' own gluten content and whether they were specially produced,
    prepared or processed to avoid contamination by wheat, rye, barley or their crosses. -/
structure Oats where
  gluten : Concentration
  precautionsTaken : Bool
  deriving Repr

/-- Art. 2(b), Annex A and B: wheat includes every Triticum species. Classify an ingredient
    by the grain from which it is made. An oat ingredient carries its Annex B findings. -/
inductive Source where
  | triticum | rye | barley | oats (findings : Oats) | crossbredOfListedGrains | other
  deriving Repr

/-- Art. 3(1), Annex A: special processing to reduce gluten in this ingredient is a factual
    requirement distinct from the Annex B handling of oats to prevent contamination. -/
structure Ingredient where
  source : Source
  speciallyProcessedToReduceGluten : Bool
  deriving Repr

/-- Art. 3(1), Annex A: one ingredient of the listed origins must qualify for "very low gluten". -/
def Ingredient.qualifiesForVeryLow (i : Ingredient) : Bool :=
  match i.source with
  | .other => false
  | _ => i.speciallyProcessedToReduceGluten

/-- Art. 3(1), Annex B: the precautions and the 20 mg/kg cap both apply to each oat ingredient. -/
def Ingredient.oatsComply (i : Ingredient) : Bool :=
  match i.source with
  | .oats oat => oat.precautionsTaken && oat.gluten.atMost 20
  | _ => true

/-- Arts. 3 and 4: the finished food as sold to the final consumer. The two formulation
    findings concern the purpose for which the food was specially produced, prepared or
    processed. A naturally gluten-free recipe need not satisfy either finding. -/
structure Food where
  asSold : Concentration
  ingredients : List Ingredient
  specialGroup : Option SpecificGroups.Kind := none
  reducedGlutenInIngredients : Bool := false
  replacedGlutenIngredientsWithNaturallyGlutenFree : Bool := false

/-- Art. 3(1), Annex A: the two permitted statements and any other wording purporting to
    state absence or reduced presence of gluten. Values represent wording in the relevant
    language. -/
inductive PrimaryStatement where
  | glutenFree | veryLowGluten | other
  deriving DecidableEq, Repr

/-- Art. 3(1), Annex A: both caps concern the *food as sold*. Only the higher cap has a
    qualifying-ingredient requirement. -/
def meetsAnnexA (food : Food) : PrimaryStatement → Bool
  | .glutenFree => food.asSold.atMost 20
  | .veryLowGluten => food.asSold.atMost 100 && food.ingredients.any Ingredient.qualifiesForVeryLow
  | .other => false

/-- Art. 3(2), (3): the four accompanying statements. -/
inductive Accompaniment where
  | suitableForPeopleIntolerantToGluten | suitableForCoeliacs
  | specificallyFormulatedForPeopleIntolerantToGluten | specificallyFormulatedForCoeliacs
  deriving DecidableEq, Repr

/-- Art. 3(2), (3)(a), (b): the latter pair requires special production, preparation or
    processing to reduce gluten in one or more gluten-containing ingredients or to replace
    gluten-containing ingredients with ones naturally free of gluten. -/
def accompanimentAllowed (food : Food) : Accompaniment → Bool
  | .suitableForPeopleIntolerantToGluten | .suitableForCoeliacs => true
  | .specificallyFormulatedForPeopleIntolerantToGluten | .specificallyFormulatedForCoeliacs =>
    food.reducedGlutenInIngredients || food.replacedGlutenIngredientsWithNaturallyGlutenFree

/-- Arts. 1, 3 and 4: wording used together on a presentation. Fair information practices
    are an external finding (Regulation 1169/2011, Art. 7, especially (1)(c), and recital 10
    of this act). Unlisted wording that itself states absence or reduction belongs in
    `primary` as `.other`. Empty lists represent silence on this subject. -/
structure Presentation where
  primary : List PrimaryStatement
  accompanying : List Accompaniment := []
  fairInformationPracticesMet : Bool

/-- Arts. 3 and 4, Annex A and B: whether the gluten information satisfies these requirements.
    Neither kind of formula may bear any absence/reduction information. An accompanying
    statement needs a permitted primary statement on the same presentation. -/
def presentationAllowed (food : Food) (p : Presentation) : Bool :=
  if p.primary.isEmpty then p.accompanying.isEmpty
  else
    !(food.specialGroup.any SpecificGroups.Kind.isFormula) &&
    p.fairInformationPracticesMet &&
    food.ingredients.all Ingredient.oatsComply &&
    p.primary.all (meetsAnnexA food) &&
    p.accompanying.all (accompanimentAllowed food)

/-- Art. 5, first paragraph: twentieth day following publication in OJ L 228, 31 July 2014. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2014, 7, 31⟩ (some .twentiethDay)

/-- Art. 5, second paragraph: uniform date of application in the Member States. -/
def appliesFrom : Date := ⟨2016, 7, 20⟩

/-- Arts. 1 and 5: `none` for information other than to consumers, or before this Regulation
    applied. Regulation 41/2009 was repealed from the same date (recital 4).
    A result concerns only the selected gluten information. -/
def assessOn (day : Date) (toConsumers : Bool) (food : Food) (p : Presentation) : Option Bool :=
  if toConsumers && decide (appliesFrom ≤ day) then some (presentationAllowed food p) else none

/-- Art. 5: the two dates are distinct. -/
theorem effective_dates : entryIntoForce = ⟨2014, 8, 20⟩ ∧ entryIntoForce < appliesFrom := by decide

/-- Art. 3(1), Annex A: below or at the lower cap the two statements have overlapping
    eligibility precisely when there is a specially processed listed ingredient. -/
theorem veryLow_at_glutenFree_limit (food : Food) (h : meetsAnnexA food .glutenFree = true) :
    meetsAnnexA food .veryLowGluten = food.ingredients.any Ingredient.qualifiesForVeryLow := by
  simp only [meetsAnnexA, Concentration.atMost, decide_eq_true_eq] at h
  have cap : food.asSold.numerator ≤ 100 * food.asSold.denominator := by omega
  simp [meetsAnnexA, Concentration.atMost, cap]

/-- Art. 3(1), Annex B: one non-compliant oat ingredient defeats every nonempty primary
    presentation, even if the finished food meets the relevant cap. -/
theorem noncompliant_ingredient_bars (food : Food) (p : Presentation) (i : Ingredient)
    (present : i ∈ food.ingredients) (bad : i.oatsComply = false) (claim : p.primary ≠ []) :
    presentationAllowed food p = false := by
  have failAll : food.ingredients.all Ingredient.oatsComply = false := by
    cases h : food.ingredients.all Ingredient.oatsComply with
    | false => rfl
    | true => have := List.all_eq_true.mp h i present; simp [bad] at this
  simp [presentationAllowed, claim, failAll]

/-- Art. 4: for either kind of formula, only silence on absence or reduction passes. -/
theorem formula_only_silence (food : Food) (p : Presentation)
    (formula : food.specialGroup.any SpecificGroups.Kind.isFormula = true) :
    presentationAllowed food p = (p.primary.isEmpty && p.accompanying.isEmpty) := by
  cases h : p.primary.isEmpty <;> simp [presentationAllowed, h, formula]

/-! ## Art. 2: definitions of gluten and wheat -/

/-- Art. 2(b): "wheat" means any Triticum species. A grain is identified by its genus, with
    the other cereals named in Art. 2(a). -/
inductive Grain where
  | triticum (species : String) | rye | barley | oats | crossbredOfListed | other
  deriving Repr, DecidableEq

/-- Art. 2(a) and (b): the cereals from which gluten is defined: wheat (any Triticum species),
    rye, barley, oats, or their crossbred varieties. -/
def Grain.listed : Grain → Bool
  | .triticum _ | .rye | .barley | .oats | .crossbredOfListed => true
  | .other => false

/-- Art. 2(a): the properties of a protein fraction that the definition of gluten requires.
    `fromDerivative` marks a fraction taken from a derivative of a listed cereal. -/
structure ProteinFraction where
  grain : Grain
  fromDerivative : Bool
  somePersonsIntolerant : Bool
  insolubleInWater : Bool
  insolubleIn05MSodiumChloride : Bool
  deriving Repr

/-- Art. 2(a): "gluten" means a protein fraction from wheat, rye, barley, oats or their
    crossbred varieties and derivatives thereof, to which some persons are intolerant and which
    is insoluble in water and 0,5 M sodium chloride solution. A fraction from a derivative
    counts if the derivative comes from a listed cereal. -/
def ProteinFraction.isGluten (f : ProteinFraction) : Bool :=
  f.grain.listed && f.somePersonsIntolerant && f.insolubleInWater &&
    f.insolubleIn05MSodiumChloride

/-- Art. 2(b): every Triticum species is wheat, whatever its species name (spelt, khorasan,
    durum), so its fraction is gluten on the same conditions. -/
theorem triticum_species_alike (a b : String) (f : ProteinFraction) :
    ({ f with grain := .triticum a }).isGluten = ({ f with grain := .triticum b }).isGluten := by
  simp [ProteinFraction.isGluten, Grain.listed]

/-- Art. 2(a): a fraction soluble in water, or in 0,5 M sodium chloride solution, is not
    gluten within the meaning of the Regulation, whatever its grain. -/
theorem soluble_not_gluten (f : ProteinFraction)
    (h : f.insolubleInWater = false ∨ f.insolubleIn05MSodiumChloride = false) :
    f.isGluten = false := by
  rcases h with h | h <;> simp [ProteinFraction.isGluten, h]

/-- Art. 2(a): a protein fraction from a cereal outside the list (for example maize or rice) is
    never gluten. -/
theorem unlisted_not_gluten (f : ProteinFraction) (h : f.grain = .other) :
    f.isGluten = false := by
  simp [ProteinFraction.isGluten, h, Grain.listed]

/-- Art. 2(a) and the `Source` used for Annex A and B: the grain of an ingredient source. -/
def Source.grain : Source → Grain
  | .triticum => .triticum ""
  | .rye => .rye
  | .barley => .barley
  | .oats _ => .oats
  | .crossbredOfListedGrains => .crossbredOfListed
  | .other => .other

/-- The sources treated as gluten-containing in Annex A and B are exactly the grains of
    Art. 2(a). -/
theorem source_listed (s : Source) : s.grain.listed = !(match s with | .other => true | _ => false) := by
  cases s <;> rfl

end EuLaw.Food.GlutenStatements
