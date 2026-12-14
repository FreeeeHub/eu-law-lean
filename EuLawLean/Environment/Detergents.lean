import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Detergents and surfactants: Regulation (EU) 2026/405

Source: Regulation (EU) 2026/405 of the European Parliament and of the Council on detergents
and surfactants, and repealing Regulation (EC) No 648/2004, OJ L, 2026/405, ELI
<http://data.europa.eu/eli/reg/2026/405/oj>, original text 32026R0405 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: free movement of detergents and surfactants with a high level of health and
  environmental protection, without prejudice to other Union acts.
* Art. 2: definitions, including the detergent definition, data carrier and unique product
  identifier by reference to Regulation 2024/1781.
* Art. 3: only compliant products are made available, and Member States do not restrict
  compliant ones.
* Art. 4: surfactant biodegradability (Annex I, Part A), exception for biocidal active
  substances, films and polymers by 23 March 2032 (Part B), and intentionally added organic
  substances of at least 10 %w/w by 23 March 2034.
* Art. 5: detergents containing micro-organisms (Annex II).
* Art. 6: limitations on phosphates and other phosphorus compounds (Annex III).
* Art. 7: non-animal testing, with the consequences of animal testing for compliance.
* Arts. 8 to 15: obligations of manufacturers, authorised representatives, importers,
  distributors, refill, cases where importers act as manufacturers, repackaging and
  identification of economic operators.
* Art. 16: confidentiality of the ingredients data sheet.
* Arts. 17 to 20: labelling, forms of labelling (physical, digital with a physical duplicate),
  digital labelling requirements, distance sales.
* Arts. 21 to 25: the digital product passport, its technical design, data carriers and
  identifiers, the registry and customs controls.
* Arts. 26 to 29: national market surveillance procedure, the Union safeguard procedure,
  compliant products posing a risk, and formal non-compliance.
* Arts. 30 and 31: delegated powers, with the five-year delegation from 22 March 2026 and the
  two-month objection extended by two.
* Art. 32: the detergents Committee under Regulation 182/2011.
* Art. 33: penalties that are effective, proportionate and dissuasive.
* Art. 34: the report by 23 March 2033.
* Art. 35: repeal of Regulation 648/2004 with effect from 23 September 2029.
* Art. 36: products placed on the market before 23 September 2029 may continue to be made
  available.
* Art. 37: entry into force on the twentieth day following publication, application from
  23 September 2029 except Art. 4(3) and (4).

Assumptions:
* The Annexes are parameters, not data; phosphorus limits and biodegradability tests are not
  modelled as data.
* Whether a product complies is an input.
-/

namespace EuLaw.Environment.Detergents

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Market rules (Arts. 1 to 3) -/

/-- Art. 3(1): a product is made available only if it complies. -/
def mayBeMadeAvailable (compliant : Bool) : Bool := compliant

/-- Art. 3(1): a non-compliant product is not made available. -/
theorem non_compliant_not_available : mayBeMadeAvailable false = false := rfl

/-- Art. 3(2): a compliant product may not be restricted by a Member State. -/
def mayRestrict (compliant : Bool) : Bool := !compliant

/-- Art. 3(2): a compliant product is never restricted. -/
theorem compliant_not_restricted : mayRestrict true = false := rfl

/-- Art. 1: the Regulation does not affect the application of the other Union acts. -/
def otherActsAffected (_act : String) : Bool := false

/-- Art. 1: no other Union act is affected. -/
theorem no_other_act_affected (a : String) : otherActsAffected a = false := rfl

/-! ## Biodegradability (Art. 4) -/

/-- Art. 4(3): films and polymers must comply by 23 March 2032. -/
def filmsLimit : Date := ⟨2032, 3, 23⟩

/-- Art. 4(4): intentionally added organic substances of at least 10 %w/w by 23 March 2034. -/
def organicLimit : Date := ⟨2034, 3, 23⟩

/-- Art. 4: the 2032 deadline precedes the 2034 deadline. -/
theorem deadlines_ordered : filmsLimit.toDays < organicLimit.toDays := by decide

/-- Art. 4(4): the concentration threshold, 10 %w/w, in basis points. -/
def organicThresholdBp : Nat := 1000

/-- Art. 4(4): whether the threshold is met. -/
def aboveThreshold (bp : Nat) : Bool := decide (organicThresholdBp ≤ bp)

/-- Art. 4(4): exactly 10 % meets the threshold. -/
theorem ten_percent_meets : aboveThreshold 1000 = true := by decide

/-- Art. 4(4): 9.99 % does not. -/
theorem below_ten_not : aboveThreshold 999 = false := by decide

/-- Art. 4(1): surfactants must be biodegradable under Annex I, Part A. -/
def biodegradable (meetsAnnexI : Bool) : Bool := meetsAnnexI

/-- Art. 4(1): a non-biodegradable surfactant does not comply. -/
theorem non_biodegradable_fails : biodegradable false = false := rfl

/-! ## Phosphorus and micro-organisms (Arts. 5 and 6) -/

/-- Art. 6: the phosphorus limit of Annex III for a product, in grams per wash. -/
def phosphorusLimit (_product : String) : Nat := 0

/-- Art. 6: a product is within the limit when its content is at most the limit. -/
def withinLimit (content limit : Nat) : Bool := decide (content ≤ limit)

/-- Art. 6: above the limit is not within it. -/
theorem above_not_within : withinLimit 1 0 = false := by decide

/-- Art. 5: a micro-organism detergent must meet Annex II. -/
def microOrganismsOk (meetsAnnexII : Bool) : Bool := meetsAnnexII

/-- Art. 5: without Annex II it does not comply. -/
theorem micro_organisms_need_annexII : microOrganismsOk false = false := rfl

/-! ## Animal testing (Art. 7) -/

/-- Art. 7(1): compliance is established by validated non-animal methods. -/
def validatedMethod (nonAnimal validated : Bool) : Bool := nonAnimal && validated

/-- Art. 7(1): an animal method is not a valid route. -/
theorem animal_method_invalid (v : Bool) : validatedMethod false v = false := by
  cases v <;> rfl

/-! ## Obligations of economic operators (Arts. 8 to 15) -/

/-- Art. 8: the manufacturer ensures compliance and draws up the technical documentation. -/
def manufacturerDiligent (compliant documentation : Bool) : Bool :=
  compliant && documentation

/-- Art. 8: without documentation the manufacturer is not diligent. -/
theorem manufacturer_needs_documentation (c : Bool) : manufacturerDiligent c false = false := by
  cases c <;> rfl

/-- Art. 9: the authorised representative acts under a written mandate, accepted in writing. -/
def representativeValid (writtenMandate accepted : Bool) : Bool := writtenMandate && accepted

/-- Art. 9: an unwritten mandate is invalid. -/
theorem representative_needs_written_mandate (a : Bool) : representativeValid false a = false := by
  cases a <;> rfl

/-- Art. 10: the importer places only compliant products on the market. -/
def importerMayPlace (compliant assessed : Bool) : Bool := compliant && assessed

/-- Art. 10: a non-compliant product is never placed. -/
theorem importer_not_non_compliant (a : Bool) : importerMayPlace false a = false := by
  cases a <;> rfl

/-- Art. 11: the distributor acts with due care. -/
def distributorDiligent (checked : Bool) : Bool := checked

/-- Art. 11: without checking there is no due care. -/
theorem distributor_needs_check : distributorDiligent false = false := rfl

/-- Art. 12: refill is allowed, subject to safety and hygiene requirements. -/
def refillAllowed (_product : String) : Bool := true

/-- Art. 13: an importer acts as a manufacturer when it markets under its own name. -/
def actsAsManufacturer (ownName : Bool) : Bool := ownName

/-- Art. 13: with its own name the importer has manufacturer obligations. -/
theorem own_name_manufacturer : actsAsManufacturer true = true := rfl

/-- Art. 14: the repackager marks the package as packaged by it. -/
def mustMarkPackager (repackages : Bool) : Bool := repackages

/-- Art. 14: a repackager must mark the package. -/
theorem repackager_marks : mustMarkPackager true = true := rfl

/-- Art. 15: operators identify their suppliers and recipients on request. -/
def mustIdentify (requested : Bool) : Bool := requested

/-- Art. 15: on request the identification is due. -/
theorem identify_on_request : mustIdentify true = true := rfl

/-- Art. 16: the ingredients data sheet is confidential, used only for medical purposes and
    similar needs. -/
def dataSheetUse (medical : Bool) : Bool := medical

/-- Art. 16: the data sheet is not used for anything but the listed purposes. -/
theorem data_sheet_medical_only : dataSheetUse false = false := rfl

/-! ## Labelling (Arts. 17 to 20) -/

/-- Art. 17: every product is accompanied by a label. -/
def labelled (_packaged : Bool) : Bool := true

/-- Art. 18: a digital label is duplicated on a physical one, except for the information of
    Part C. -/
def physicalDuplicateNeeded (partC : Bool) : Bool := !partC

/-- Art. 18: Part C information needs no physical duplicate. -/
theorem no_duplicate_for_partC : physicalDuplicateNeeded true = false := rfl

/-- Art. 19: the digital label is complete. -/
def digitalLabelComplete (partA partB : Bool) : Bool := partA && partB

/-- Art. 20: a distance sale shows the label information and the identifier. -/
def distanceSaleValid (labelInfo identifier : Bool) : Bool := labelInfo && identifier

/-- Art. 20: without the identifier the offer is invalid. -/
theorem no_offer_without_identifier (l : Bool) : distanceSaleValid l false = false := by
  cases l <;> rfl

/-! ## Digital product passport (Arts. 21 to 25) -/

/-- Art. 21: the passport is created before placement on the market. -/
def passportNeeded (beforePlacement : Bool) : Bool := beforePlacement

/-- Art. 22: the passport is interoperable. -/
def interoperable (_withOtherPassports : Bool) : Bool := true

/-- Art. 23: the unique identifiers are the same as those under Regulation 2024/1781. -/
def sameIdentifiers (underEspr : Bool) : Bool := underEspr

/-- Art. 24: identifiers are uploaded to the registry before placement. -/
def uploadedToRegistry (uploaded : Bool) : Bool := uploaded

/-- Art. 25: customs verifies the passport on entry. -/
def customsVerifies (_passport : Bool) : Bool := true

/-! ## Market surveillance (Arts. 26 to 29) -/

/-- Art. 26: an authority may evaluate a product. -/
def mayEvaluate (_product : String) : Bool := true

/-- Art. 27: the Union safeguard procedure, a national measure objected to by the Commission. -/
def safeguard (objections : Bool) : Bool := objections

/-- Art. 28: a compliant product posing a risk may be restricted. -/
def riskRestriction (posesRisk : Bool) : Bool := posesRisk

/-- Art. 28: without a risk there is no restriction for risk. -/
theorem no_restriction_without_risk : riskRestriction false = false := rfl

/-- Art. 29: formal non-compliance, for example a passport not drawn up. -/
def formalNonCompliance (passportDrawn : Bool) : Bool := !passportDrawn

/-- Art. 29: without a passport there is formal non-compliance. -/
theorem missing_passport_non_compliance : formalNonCompliance false = true := rfl

/-! ## Delegation and committee (Arts. 30 to 32) -/

/-- Art. 31(2): the delegation starts on 22 March 2026. -/
def delegationFrom : Date := ⟨2026, 3, 22⟩

/-- Art. 31(2): the delegation lasts five years. -/
def delegationYears : Nat := 5

/-- Art. 31(2): the report is due nine months before the end. -/
def reportMonthsBeforeEnd : Nat := 9

/-- Art. 31(2): opposition is possible three months before the end. -/
theorem report_before_opposition : 3 < reportMonthsBeforeEnd := by decide

/-- Art. 31(6): the objection period, two months extended by two. -/
def objectionMonths (extended : Bool) : Nat := if extended then 4 else 2

/-- Art. 31(6): two months without extension. -/
theorem objection_two : objectionMonths false = 2 := rfl

/-- Art. 31(6): four months with extension. -/
theorem objection_four : objectionMonths true = 4 := rfl

/-- Art. 32(2): the examination procedure of Regulation 182/2011, its Art. 5. -/
def examinationArticle : Nat := 5

/-- Art. 32(2): the procedure is that of Art. 5. -/
theorem examination_art5 : examinationArticle = 5 := rfl

/-! ## Penalties, review, repeal and entry into force (Arts. 33 to 37) -/

/-- Art. 33: a penalty. -/
structure Penalty where
  /-- Whether it is effective. -/
  effective : Bool
  /-- Whether it is proportionate. -/
  proportionate : Bool
  /-- Whether it is dissuasive. -/
  dissuasive : Bool

/-- Art. 33: a penalty is valid only if effective, proportionate and dissuasive. -/
def validPenalty (p : Penalty) : Bool :=
  p.effective && p.proportionate && p.dissuasive

/-- Art. 33: a non-dissuasive penalty is not valid. -/
theorem not_dissuasive_invalid (e pr : Bool) : validPenalty ⟨e, pr, false⟩ = false := by
  cases e <;> cases pr <;> rfl

/-- Art. 34: the report is due by 23 March 2033. -/
def reportLimit : Date := ⟨2033, 3, 23⟩

/-- Art. 35: Regulation 648/2004 is repealed with effect from 23 September 2029. -/
def repealDate : Date := ⟨2029, 9, 23⟩

/-- Art. 37: the Regulation applies from 23 September 2029, the repeal date. -/
def applicationDate : Date := ⟨2029, 9, 23⟩

/-- The application starts on the repeal date. -/
theorem application_eq_repeal : applicationDate = repealDate := rfl

/-- Art. 36: a product placed on the market before the repeal date may continue to be made
    available. -/
def mayContinue (placedBefore : Bool) : Bool := placedBefore

/-- Art. 36: a product placed before 23 September 2029 may continue. -/
theorem placed_before_continues : mayContinue true = true := rfl

/-- Art. 36: a product placed after the repeal date does not benefit from the transitional
    rule. -/
theorem placed_after_does_not : mayContinue false = false := rfl

/-- Art. 37: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 37: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

/-- Art. 37: the report of Art. 34 comes after the application date. -/
theorem report_after_application : applicationDate.toDays < reportLimit.toDays := by decide

end EuLaw.Environment.Detergents
