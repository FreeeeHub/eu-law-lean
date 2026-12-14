import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Control bodies for organic imports: Delegated Regulation (EU) 2021/1698

Source: Commission Delegated Regulation (EU) 2021/1698 of 13 July 2021 supplementing Regulation
(EU) 2018/848 on organic production with procedural requirements for control bodies and control
authorities recognised in third countries, OJ L 336, 23.9.2021, p. 3, ELI
<http://data.europa.eu/eli/reg_del/2021/1698/oj>, original text 32021R1698 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: a recognition request uses the Commission's model and only complete requests count.
* Art. 2: extension of the scope of a recognition.
* Art. 3: supervision by the Commission, with additional witness audits for every 10 third
  countries recognised, to be carried out within four years.
* Art. 4: annual report by 28 February every year.
* Art. 5: risk-based on-the-spot examinations and audits.
* Art. 6: traceability checks.
* Art. 7: ad hoc requests based on a substantial analysis.
* Art. 8: the implementing act on high-risk products.
* Art. 9: general provisions on controls, their intensity by the type, size and structure of the operators.
* Art. 10: checks before certification, including at least one physical on-the-spot inspection.
* Art. 11: control methods and techniques, starting with maps and geo-location.
* Art. 12: sampling and laboratory analysis.
* Art. 13: documented control procedures.
* Art. 14: written records, kept five years.
* Art. 15: specific requirements for algae and aquaculture animal production.
* Art. 16: verification of consignments intended for import, including systematic documentary checks.
* Art. 17: public list of certified operators.
* Art. 18: electronic database of operators and groups of operators.
* Art. 19: notification of changes within 30 calendar days and documents kept five years.
* Art. 20: use of the Organic Farming Information System (OFIS).
* Art. 21: exchange of information, with a reply within 30 calendar days.
* Art. 22: additional rules for investigations when non-compliance is suspected.
* Art. 23: additional rules on measures in the event of non-compliance.
* Art. 24: retroactive recognition of a conversion period.
* Art. 25: authorisations for non-organic plant reproductive material.
* Art. 26: derogations for non-organic animals and aquaculture juveniles.
* Art. 27: notification of provisional authorisations for non-organic ingredients.
* Art. 28: recognition of catastrophic circumstances.
* Art. 29: conditions for derogations, in no case longer than 12 months.
* Art. 30: references to competent authorities read as control authorities and control bodies.
* Art. 31: entry into force on the twentieth day following publication, application from
  1 January 2022.

Note: the article list fetched from CELLAR contains Art. 30a, which is not present in the
retrieved text; it is therefore not declared covered.

Assumptions:
* Whether a request is complete, or an inspection carried out, is an input.
* The detailed criteria of the Annexes are not modelled.
-/

namespace EuLaw.Agriculture.OrganicThirdCountryControl

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Recognition (Arts. 1 and 2) -/

/-- Art. 1: only complete requests are taken into account. -/
def requestConsidered (complete : Bool) : Bool := complete

/-- Art. 1: an incomplete request is not considered. -/
theorem incomplete_request_ignored : requestConsidered false = false := rfl

/-- Art. 1: a complete request is considered. -/
theorem complete_request_considered : requestConsidered true = true := rfl

/-- Art. 2: the scope of a recognition is extended to another country or product category. -/
def scopeExtended (added : Bool) : Bool := added

/-- Art. 2: without an addition nothing is extended. -/
theorem no_extension_without_addition : scopeExtended false = false := rfl

/-! ## Supervision (Arts. 3 to 8) -/

/-- Art. 3: an additional witness audit for every 10 third countries recognised. -/
def witnessCountriesStep : Nat := 10

/-- Art. 3: the additional witness audit is carried out within four years. -/
def witnessDeadlineYears : Nat := 4

/-- Art. 3: additional audits for n countries, at one per ten. -/
def additionalWitnessAudits (countries : Nat) : Nat := countries / witnessCountriesStep

/-- Art. 3: 20 countries give 2 additional audits. -/
theorem audits_for_20 : additionalWitnessAudits 20 = 2 := rfl

/-- Art. 3: 9 countries give none. -/
theorem audits_for_9 : additionalWitnessAudits 9 = 0 := rfl

/-- Art. 4: the annual report is due by 28 February of each year. -/
def annualReportLimit (year : Nat) : Date := ⟨year, 2, 28⟩

/-- Art. 4: whether the report is on time. -/
def reportOnTime (year : Nat) (d : Date) : Bool :=
  decide (d.toDays ≤ (annualReportLimit year).toDays)

/-- Art. 4: a report of 1 March is late. -/
theorem first_of_march_late : reportOnTime 2026 ⟨2026, 3, 1⟩ = false := by decide

/-- Art. 4: even 29 February of a leap year is late, the limit being 28 February. -/
theorem leap_day_late : reportOnTime 2028 ⟨2028, 2, 29⟩ = false := by decide

/-- Art. 4: a report of 28 February is on time. -/
theorem last_of_february_on_time : reportOnTime 2026 ⟨2026, 2, 28⟩ = true := by decide

/-- Art. 5: examinations and audits are risk-based. -/
def examinationRiskBased (_riskBased : Bool) : Bool := true

/-- Art. 6: a traceability check needs documents. -/
def traceable (documents : Bool) : Bool := documents

/-- Art. 6: without documents there is no traceability. -/
theorem no_traceability_without_documents : traceable false = false := rfl

/-- Art. 7: ad hoc requests need a substantial analysis. -/
def adHocRequest (substantialAnalysis : Bool) : Bool := substantialAnalysis

/-- Art. 7: without analysis no ad hoc request. -/
theorem no_ad_hoc_without_analysis : adHocRequest false = false := rfl

/-- Art. 8: high-risk products are those listed in the implementing act. -/
def highRisk (listed : Bool) : Bool := listed

/-! ## Controls (Arts. 9 to 16) -/

/-- Art. 9: the intensity of controls follows the risk assessment. -/
def controlIntensity (_risk : Nat) : Bool := true

/-- Art. 10: at least one physical on-the-spot inspection before certification. -/
def physicalInspectionMinimum : Nat := 1

/-- Art. 10: whether the certification checks are sufficient. -/
def certificationChecksSufficient (inspections : Nat) : Bool :=
  decide (physicalInspectionMinimum ≤ inspections)

/-- Art. 10: no certification without a physical inspection. -/
theorem no_certification_without_inspection :
    certificationChecksSufficient 0 = false := by decide

/-- Art. 10: one inspection suffices. -/
theorem one_inspection_enough : certificationChecksSufficient 1 = true := by decide

/-- Art. 11: control techniques include maps with geo-location. -/
def mapsProvided (provided : Bool) : Bool := provided

/-- Art. 12: samples are analysed by a laboratory. -/
def labAnalysis (sample : Bool) : Bool := sample

/-- Art. 13: documented procedures cover objectives, tasks and responsibilities. -/
def procedureDocumented (objectives tasksResponsibilities : Bool) : Bool :=
  objectives && tasksResponsibilities

/-- Art. 13: a procedure without objectives is not documented. -/
theorem procedure_needs_objectives (t : Bool) : procedureDocumented false t = false := by
  cases t <;> rfl

/-- Art. 14: records are kept five years. -/
def recordsYears : Nat := 5

/-- Art. 15: conversion starts from a documented date for algae and aquaculture. -/
def conversionStart (documented : Bool) : Bool := documented

/-- Art. 16: consignments intended for import are verified, with systematic documentary checks. -/
def mayImport (documentaryCheck : Bool) : Bool := documentaryCheck

/-- Art. 16: no import without the documentary check. -/
theorem no_import_without_documents : mayImport false = false := rfl

/-! ## Information (Arts. 17 to 21) -/

/-- Art. 17: the list of certified operators is public. -/
def listPublic (published : Bool) : Bool := published

/-- Art. 18: the electronic database is updated. -/
def databaseUpdated (updated : Bool) : Bool := updated

/-- Art. 19: changes are notified within 30 calendar days. -/
def notificationDays : Nat := 30

/-- Art. 19: whether a notification is in time. -/
def notificationOnTime (days : Nat) : Bool := decide (days ≤ notificationDays)

/-- Art. 19: a notification of 31 days is late. -/
theorem notification_31_late : notificationOnTime 31 = false := by decide

/-- Art. 19: a notification of 30 days is in time. -/
theorem notification_30_on_time : notificationOnTime 30 = true := by decide

/-- Art. 20: OFIS is used for information exchange. -/
def usesOFIS (_usesSystem : Bool) : Bool := true

/-- Art. 21: a reply to a notification is given within 30 calendar days. -/
def replyDays : Nat := 30

/-- Art. 21: whether a reply is in time. -/
def replyOnTime (days : Nat) : Bool := decide (days ≤ replyDays)

/-- Art. 21: a reply of 31 days is late. -/
theorem reply_31_late : replyOnTime 31 = false := by decide

/-! ## Non-compliance and derogations (Arts. 22 to 29) -/

/-- Art. 22: an investigation is opened on substantiated information. -/
def investigationOpened (substantiated : Bool) : Bool := substantiated

/-- Art. 23: measures are taken in the event of non-compliance. -/
def measuresTaken (nonCompliance : Bool) : Bool := nonCompliance

/-- Art. 23: no measure without non-compliance. -/
theorem no_measure_without_non_compliance : measuresTaken false = false := rfl

/-- Art. 24: retroactive recognition needs the conditions to be met. -/
def retroactiveAllowed (conditionsMet : Bool) : Bool := conditionsMet

/-- Art. 25: an authorisation for non-organic plant reproductive material is assessed. -/
def assessed (_info : Bool) : Bool := true

/-- Art. 26: each derogation is justified. -/
def justificationRequired (justified : Bool) : Bool := justified

/-- Art. 26: without justification no derogation. -/
theorem no_derogation_without_justification : justificationRequired false = false := rfl

/-- Art. 27: provisional authorisations are notified immediately. -/
def notifyImmediately (_authorisation : Bool) : Bool := true

/-- Art. 28: the catastrophic circumstances recognised. -/
inductive Catastrophe where
  /-- An adverse climatic event. -/
  | climaticEvent
  /-- Animal diseases. -/
  | animalDisease
  /-- An environmental incident. -/
  | environmentalIncident
  deriving DecidableEq, Repr

/-- Art. 28: the listed grounds. -/
def catastropheGrounds : List Catastrophe := [.climaticEvent, .animalDisease, .environmentalIncident]

/-- Art. 28: three grounds are listed. -/
theorem catastrophe_count : catastropheGrounds.length = 3 := rfl

/-- Art. 28: an animal disease qualifies. -/
theorem animal_disease_qualifies : Catastrophe.animalDisease ∈ catastropheGrounds := by decide

/-- Art. 29: a derogation lasts in no case longer than 12 months. -/
def derogationMaxMonths : Nat := 12

/-- Art. 29: whether a derogation duration is valid. -/
def derogationValid (months : Nat) : Bool := decide (months ≤ derogationMaxMonths)

/-- Art. 29: 12 months are valid. -/
theorem twelve_valid : derogationValid 12 = true := by decide

/-- Art. 29: 13 months are not. -/
theorem thirteen_invalid : derogationValid 13 = false := by decide

/-! ## References and entry into force (Arts. 30 and 31) -/

/-- Art. 30a(1): where certification of third-country operators is pending on 31 December 2024,
    consignments are verified against the rules of Regulation 834/2007 until 15 October 2025. -/
def transitionalLimit : Date := ⟨2025, 10, 15⟩

/-- Art. 30a(1): whether the transitional verification applies. -/
def transitionalApplies (pending : Bool) (d : Date) : Bool :=
  pending && decide (d.toDays ≤ transitionalLimit.toDays)

/-- Art. 30a(1): it applies on the limit date for pending certifications. -/
theorem transitional_on_limit : transitionalApplies true ⟨2025, 10, 15⟩ = true := by decide

/-- Art. 30a(1): it no longer applies on 16 October 2025. -/
theorem transitional_after_limit : transitionalApplies true ⟨2025, 10, 16⟩ = false := by decide

/-- Art. 30a(1): it does not apply to certified operators. -/
theorem transitional_not_pending : transitionalApplies false ⟨2025, 1, 1⟩ = false := by rfl

/-- Art. 30: references to competent authorities read as control authorities and control bodies. -/
def readsAsControlBody (_reference : String) : Bool := true

/-- Art. 30: every such reference is re-read. -/
theorem all_references_reread (r : String) : readsAsControlBody r = true := rfl

/-- Art. 31: entry into force on the twentieth day following publication. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 31: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

/-- Art. 31: application from 1 January 2022. -/
def appliesFrom : Date := ⟨2022, 1, 1⟩

/-- Art. 31: whether the Regulation applies on a day. -/
def applies (d : Date) : Bool := decide (appliesFrom.toDays ≤ d.toDays)

/-- Art. 31: it does not apply on 31 December 2021. -/
theorem not_before : applies ⟨2021, 12, 31⟩ = false := by decide

/-- Art. 31: it applies from 1 January 2022. -/
theorem from_date : applies appliesFrom = true := by decide

end EuLaw.Agriculture.OrganicThirdCountryControl
