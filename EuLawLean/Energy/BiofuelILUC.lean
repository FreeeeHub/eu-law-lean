import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# High and low indirect land-use change risk of biofuels: Delegated Regulation (EU) 2019/807

Source: Commission Delegated Regulation (EU) 2019/807 of 13 March 2019 supplementing Directive
(EU) 2018/2001 as regards the determination of the high indirect land-use change-risk feedstock
for which there is a significant expansion of production into land with high carbon stock and the
certification of low indirect land-use change-risk biofuels, bioliquids and biomass fuels,
OJ L 133, 21.5.2019, p. 1, ELI <http://data.europa.eu/eli/reg_del/2019/807/oj>, original text
32019R0807 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: criteria for high ILUC-risk feedstock and certification of low ILUC-risk fuels.
* Art. 2: definitions, oil crops, and unused land as land not cultivated for at least 5
  consecutive years.
* Art. 3: cumulative criteria for high ILUC risk: (a) an average annual expansion since 2008
  higher than 1 % and affecting more than 100 000 ha; (b) a share of expansion into high-carbon
  stock land higher than 10 %; productivity factors of 1,7 for maize, 2,5 for palm oil, 3,2 for
  sugar beet, 2,2 for sugar cane and 1 for other crops.
* Art. 4: certification only if sustainability and greenhouse gas criteria are met, additionality
  measures are taken and the evidence is documented.
* Art. 5: additionality measures meeting at least one condition, with the small-holder provision.
* Art. 6: auditing and verification.
* Art. 7: review by 30 June 2021.
* Art. 8: entry into force on the twentieth day following publication.

Assumptions: the Annex data are inputs; the percentages are compared exactly in basis points.
-/

namespace EuLaw.Energy.BiofuelILUC

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Definitions (Art. 2) -/

/-- Art. 2: oil crops are food and feed crops that are not starch rich or sugar crops. -/
def isOilCrop (starchRich sugar : Bool) : Bool :=
  !starchRich && !sugar

/-- Art. 2: a non-starch, non-sugar crop is an oil crop. -/
theorem oil_crop_when_neither : isOilCrop false false = true := rfl

/-- Art. 2: a starch rich crop is not an oil crop. -/
theorem starch_not_oil (s : Bool) : isOilCrop true s = false := by
  cases s <;> rfl

/-- Art. 2: unused land is not cultivated for at least five consecutive years. -/
def unusedYears : Nat := 5

/-- Art. 2: whether a land qualifies as unused, by its uncultivated years. -/
def isUnused (years : Nat) : Bool := decide (unusedYears ≤ years)

/-- Art. 2: five years suffice. -/
theorem five_unused : isUnused 5 = true := by decide

/-- Art. 2: four years do not. -/
theorem four_not_unused : isUnused 4 = false := by decide

/-! ## High ILUC-risk criteria (Art. 3) -/

/-- Art. 3(a): the expansion share must be strictly higher than 1 %, in basis points. -/
def expansionAbove (shareBp : Nat) : Bool := decide (100 < shareBp)

/-- Art. 3(a): 1.01 % qualifies. -/
theorem above_one : expansionAbove 101 = true := by decide

/-- Art. 3(a): exactly 1 % does not, the text saying "higher than". -/
theorem exactly_one : expansionAbove 100 = false := by decide

/-- Art. 3(a): the area threshold, 100 000 ha, strictly exceeded. -/
def areaAbove (hectares : Nat) : Bool := decide (100000 < hectares)

/-- Art. 3(a): 100 001 ha qualifies. -/
theorem area_above : areaAbove 100001 = true := by decide

/-- Art. 3(a): exactly 100 000 ha does not. -/
theorem area_exactly : areaAbove 100000 = false := by decide

/-- Art. 3(b): the share into high-carbon stock must be strictly higher than 10 %, in basis
    points. -/
def highCarbonAbove (shareBp : Nat) : Bool := decide (1000 < shareBp)

/-- Art. 3(b): 10.01 % qualifies. -/
theorem above_ten : highCarbonAbove 1001 = true := by decide

/-- Art. 3(b): exactly 10 % does not. -/
theorem exactly_ten : highCarbonAbove 1000 = false := by decide

/-- Art. 3: the criteria are cumulative. -/
def highILUCRisk (expanded area highCarbon : Bool) : Bool :=
  expanded && area && highCarbon

/-- Art. 3: with all three criteria the feedstock is high-risk. -/
theorem high_risk : highILUCRisk true true true = true := rfl

/-- Art. 3: without the high-carbon share it is not. -/
theorem not_high_risk_without_share (e a : Bool) : highILUCRisk e a false = false := by
  cases e <;> cases a <;> rfl

/-- Art. 3: the productivity factor, in tenths, by crop. -/
def productivityFactor : String → Nat
  | "maize" => 17
  | "palm oil" => 25
  | "sugar beet" => 32
  | "sugar cane" => 22
  | _ => 10

/-- Art. 3: palm oil has a factor of 2,5. -/
theorem palm_25 : productivityFactor "palm oil" = 25 := rfl

/-- Art. 3: sugar beet has the highest factor. -/
theorem sugar_beet_highest :
    productivityFactor "sugar beet" > productivityFactor "palm oil" := by decide

/-- Art. 3: palm oil exceeds sugar cane, maize and other crops. -/
theorem palm_order :
    productivityFactor "palm oil" > productivityFactor "sugar cane" ∧
      productivityFactor "sugar cane" > productivityFactor "maize" ∧
        productivityFactor "maize" > productivityFactor "other" := by decide

/-- Art. 3: other crops have a factor of 1 (10 tenths). -/
theorem other_factor : productivityFactor "wheat" = 10 := rfl

/-! ## Certification (Arts. 4 to 6) -/

/-- Art. 4(1): the certification requires sustainability, additionality and documentation. -/
def certifiable (sustainable additionality documented : Bool) : Bool :=
  sustainable && additionality && documented

/-- Art. 4(1): a certified fuel needs all three. -/
theorem certification_needs_all (a d : Bool) : certifiable true a d = (a && d) := by
  cases a <;> cases d <;> rfl

/-- Art. 5(1): additionality measures must meet at least one condition. -/
def additionality (conditionsMet : Nat) : Bool := decide (1 ≤ conditionsMet)

/-- Art. 5(1): one condition suffices. -/
theorem one_condition : additionality 1 = true := by decide

/-- Art. 5(1): none does not. -/
theorem no_condition : additionality 0 = false := by decide

/-- Art. 6(1): independent auditing is required. -/
def audited (independent : Bool) : Bool := independent

/-- Art. 6(1): without independence the audit is not adequate. -/
theorem audit_needs_independence : audited false = false := rfl

/-! ## Review and entry into force (Arts. 7 and 8) -/

/-- Art. 7: the review is due by 30 June 2021. -/
def reviewLimit : Date := ⟨2021, 6, 30⟩

/-- Art. 7: a review after the limit is late. -/
def reviewOnTime (d : Date) : Bool := decide (d.toDays ≤ reviewLimit.toDays)

/-- Art. 7: on 30 June 2021 the review is in time. -/
theorem review_last_day : reviewOnTime ⟨2021, 6, 30⟩ = true := by decide

/-- Art. 7: on 1 July 2021 it is late. -/
theorem review_late : reviewOnTime ⟨2021, 7, 1⟩ = false := by decide

/-- Art. 8: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 8: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

end EuLaw.Energy.BiofuelILUC
