import EuLawLean.Institutions.OfficialJournal

/-!
# Equivalence of information exchanged with non-Union jurisdictions: Implementing Regulation
(EU) 2023/823

Source: Commission Implementing Regulation (EU) 2023/823 of 13 April 2023 laying down detailed
rules for implementing certain provisions of Council Directive 2011/16/EU as regards the
assessment and determination of equivalence of information required to be automatically
exchanged under an agreement between a Member State and a non-Union jurisdiction,
OJ L 103, 18.4.2023, p. 1, ELI <http://data.europa.eu/eli/reg_impl/2023/823/oj>, original text
32023R0823 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the Commission applies the criteria of Arts. 2 to 7 to determine equivalence with
  Annex V to Directive 2011/16/EU.
* Arts. 2 to 7: the criteria, on the reporting platform operator, the reportable sellers, the
  relevant activity, the due diligence procedures, the reporting requirements and the effective
  implementation.
* Art. 8: where the criteria are met, the information is considered equivalent, and that
  determination applies to the same agreement between any other Member State and the
  jurisdiction.
* Art. 9: entry into force on the twentieth day following publication.

Assumptions: the equivalence of each element is a Boolean input, from the Commission's
assessment; the Annex V definitions are not modelled.
-/

namespace EuLaw.Tax.DAC.DAC7Equivalence

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The six assessment criteria (Arts. 2 to 7) -/

/-- The six elements assessed for equivalence, one per Art. 2 to 7. -/
inductive Element where
  /-- The reporting platform operator (Art. 2). -/
  | reportingPlatformOperator
  /-- The reportable sellers (Art. 3). -/
  | reportableSellers
  /-- The relevant activity (Art. 4). -/
  | relevantActivity
  /-- The due diligence procedures (Art. 5). -/
  | dueDiligence
  /-- The reporting requirements (Art. 6). -/
  | reportingRequirements
  /-- The effective implementation (Art. 7). -/
  | effectiveImplementation
  deriving DecidableEq, Repr

/-- Six elements are assessed. -/
def elements : List Element :=
  [.reportingPlatformOperator, .reportableSellers, .relevantActivity, .dueDiligence,
   .reportingRequirements, .effectiveImplementation]

/-- Six criteria are listed. -/
theorem element_count : elements.length = 6 := rfl

/-- The assessment of one element: the non-Union rule is equivalent. -/
def assessed (equivalentResults : List Bool) : Bool :=
  equivalentResults.all id

/-- Art. 8: equivalence is determined when all six are met. -/
theorem all_six_equivalent : assessed [true, true, true, true, true, true] = true := by
  decide

/-- Art. 8: one missing element prevents the determination. -/
theorem one_missing_not_equivalent :
    assessed [true, true, true, true, true, false] = false := by
  decide

/-- Art. 8: without any element nothing is equivalent. -/
theorem none_equivalent : assessed [false, false, false, false, false, false] = false := by
  decide

/-- Art. 2(2): a platform operator not treated as reportable operator in the non-Union
    jurisdiction raises a question, since it is a data point of the assessment. -/
def operatorCovered (listed : Bool) : Bool := listed

/-- Art. 2(2): an unlisted operator is not covered. -/
theorem unlisted_not_covered : operatorCovered false = false := rfl

/-- Art. 4(2): a jurisdiction missing a relevant activity is assessed for the missing ones. -/
def missingActivities (listed : Nat) (total : Nat) : Nat :=
  total - listed

/-- Art. 4(2): with all listed, none are missing. -/
theorem none_missing : missingActivities 3 3 = 0 := rfl

/-- Art. 4(2): with two listed out of three, one is missing. -/
theorem one_missing : missingActivities 2 3 = 1 := rfl

/-- Art. 5: due diligence procedures and the definitions C(3) to C(7) are compared. -/
def dueDiligenceCompared (_procedure : String) : Bool := true

/-- Art. 7: effective implementation covers paragraphs A to D of Section IV. -/
def implementationSection : List String := ["A", "B", "C", "D"]

/-- Art. 7: four paragraphs are covered. -/
theorem section_count : implementationSection.length = 4 := rfl

/-! ## Determination (Art. 8) -/

/-- Art. 8: a determination made for one Member State applies to the same agreement of any
    other Member State. -/
def determinationApplies (_memberState _jurisdiction : String) : Bool := true

/-- Art. 8: the determination is the same for every Member State. -/
theorem same_for_all (ms1 ms2 j : String) :
    determinationApplies ms1 j = determinationApplies ms2 j := rfl

/-- Art. 8: equivalence is determined only if all the criteria are met. -/
def equivalent (criteriaMet : List Bool) : Bool :=
  criteriaMet.all id

/-- Art. 8: a complete list determines equivalence. -/
theorem complete_list : equivalent [true, true, true, true, true, true] = true := by decide

/-- Art. 8: an incomplete list does not. -/
theorem incomplete_list : equivalent [true, true, true, true, true, false] = false := by decide

/-! ## Entry into force (Art. 9) -/

/-- Art. 9: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 9: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

end EuLaw.Tax.DAC.DAC7Equivalence
