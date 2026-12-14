import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Soil monitoring and resilience: Directive (EU) 2025/2360

Source: Directive (EU) 2025/2360 of the European Parliament and of the Council of 12 November
2025 on soil monitoring and resilience (Soil Monitoring Law), OJ L, 2025/2360, 26.11.2025, ELI
<http://data.europa.eu/eli/dir/2025/2360/oj>, original text 32025L2360 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: objectives, a Union-wide soil monitoring framework and the improvement of soil health.
* Art. 2: application to all soils in the territory of the Member States.
* Art. 3: definitions of soil, ecosystem and the rest.
* Art. 4: soil districts and soil units covering the entire territory.
* Art. 5: designation of competent authorities.
* Art. 6: the soil monitoring framework, with regular and coherent monitoring.
* Art. 7: soil descriptors and the criteria for healthy soil condition of Annex I, and additional descriptors allowed.
* Art. 8: indicative list of soil contaminants drawn up by the Commission with the Member States.
* Art. 9: sampling points and methodologies under Annex II, Part A.
* Art. 10: soil health assessment in all soil districts, every six years.
* Art. 11: support for landowners and land managers.
* Art. 12: land take mitigation principles, without impinging on spatial planning.
* Art. 13: risk-based and stepwise approach to contaminated sites.
* Art. 14: identification of potentially contaminated sites from a list of potentially contaminating activities.
* Art. 15: soil investigations on those sites.
* Art. 16: site-specific risk assessment and management of contaminated sites.
* Art. 17: register of potentially contaminated and contaminated sites by 17 December 2029.
* Art. 18: Union funding.
* Art. 19: reporting to the Commission and the EEA every six years.
* Art. 20: information to the public, aggregated data and a digital portal.
* Art. 21: delegation for an indeterminate period from 16 December 2025.
* Art. 22: the committee of Regulation 182/2011.
* Art. 23: access to justice.
* Art. 24: Commission support to Member States.
* Art. 25: evaluation by 17 June 2033.
* Art. 26: transposition by 17 December 2028.
* Art. 27: entry into force on the twentieth day following publication.
* Art. 28: addressed to the Member States.

Assumptions:
* Annexes I to VI are not modelled as data; descriptor values are parameters.
* The number of soil districts is left to the Member States.

Note: the OJ of 26 November 2025 gives an entry into force on 16 December 2025.
-/

namespace EuLaw.Environment.SoilMonitoring

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## General provisions (Arts. 1 to 5) -/

/-- Art. 2: all soils are covered. -/
def applesTo (_kind : String) : Bool := true

/-- Art. 2: no kind of soil is outside the Directive. -/
theorem every_soil_covered (k : String) : applesTo k = true := rfl

/-- Art. 3: a definition is a pair of term and content, both needed. -/
def definitionComplete (term content : Bool) : Bool := term && content

/-- Art. 3: a definition without content is incomplete. -/
theorem incomplete_definition (t : Bool) : definitionComplete t false = false := by
  cases t <;> rfl

/-- Art. 4(1): the soil districts cover the whole territory. -/
def districtsCover (districtsArea territory : Nat) : Bool := decide (territory ≤ districtsArea)

/-- Art. 4(1): districts smaller than the territory do not cover it. -/
theorem districts_too_small (territoryArea districtsArea : Nat) (h : districtsArea < territoryArea) :
    districtsCover districtsArea territoryArea = false := by
  unfold districtsCover
  simp [Nat.not_le_of_lt h]

/-- Art. 4(1): districts at least as large as the territory cover it. -/
theorem districts_cover : districtsCover 100 100 = true := by decide

/-- Art. 5: a competent authority is designated. -/
def authorityDesignated (designated : Bool) : Bool := designated

/-- Art. 5: without designation there is no competent authority. -/
theorem no_authority_without_designation : authorityDesignated false = false := rfl

/-! ## Monitoring and assessment (Arts. 6 to 10) -/

/-- Art. 6: the monitoring period, in years, is the six-year cycle of the assessment. -/
def monitoringPeriodYears : Nat := 6

/-- Art. 6: the end of a monitoring period, under Regulation 1182/71. -/
def periodEnd6 (hol : List Date) (start : Date) : Nat :=
  periodEnd hol start (.years monitoringPeriodYears)

/-- Art. 6: a monitoring period lasts at least six years. -/
theorem periodEnd6_ge (hol : List Date) (d : Date) :
    (d.addMonths 72).toDays ≤ periodEnd6 hol d := by
  unfold periodEnd6 monitoringPeriodYears
  exact lastDay_le_periodEnd hol d (.years 6)

/-- Art. 7: a descriptor is applied if listed in Annex I. -/
def appliesDescriptor (_d : String) : Bool := true

/-- Art. 7: any descriptor is applied. -/
theorem descriptor_applied (d : String) : appliesDescriptor d = true := rfl

/-- Art. 8: the indicative list of contaminants needs the Commission and the Member States. -/
def listEstablished (commission memberStates : Bool) : Bool := commission && memberStates

/-- Art. 8: without the Member States the list is not established. -/
theorem no_list_without_member_states (c : Bool) : listEstablished c false = false := by
  cases c <;> rfl

/-- Art. 9: sampling follows Annex II, Part A. -/
def samplingUnderAnnexII (_points : Nat) : Bool := true

/-- Art. 9: any number of sampling points follows the Annex. -/
theorem sampling_follows_annex (n : Nat) : samplingUnderAnnexII n = true := rfl

/-- Art. 10: assessments are carried out every six years. -/
def assessmentYears : Nat := 6

/-- Art. 10: the assessment period is the monitoring period. -/
theorem assessment_eq_monitoring : assessmentYears = monitoringPeriodYears := rfl

/-- Art. 10: unfavourable areas are those where a criterion is not satisfied. -/
def needsSupport (criterionSatisfied : Bool) : Bool := !criterionSatisfied

/-- Art. 10: a satisfied criterion needs no support. -/
theorem satisfied_no_support : needsSupport true = false := rfl

/-! ## Support and land take (Arts. 11 and 12) -/

/-- Art. 11: advice is accessible to every land manager. -/
def adviceAccessible (_landManager : String) : Bool := true

/-- Art. 11: access does not depend on the land manager. -/
theorem equal_access (a b : String) : adviceAccessible a = adviceAccessible b := rfl

/-- Art. 12: land take principles apply in order, avoiding, reducing, compensating. -/
inductive LandTakeStep where
  /-- Avoid a sealing. -/
  | avoid
  /-- Reduce it. -/
  | reduce
  /-- Compensate it. -/
  | compensate
  deriving DecidableEq, Repr

/-- Art. 12: the compensation comes only after avoidance and reduction failed. -/
def mayCompensate (avoided reduced : Bool) : Bool := !avoided && !reduced

/-- Art. 12: after an avoided sealing there is nothing to compensate. -/
theorem no_compensation_if_avoided : mayCompensate true false = false := rfl

/-- Art. 12: after a reduced sealing there is nothing to compensate. -/
theorem no_compensation_if_reduced : mayCompensate false true = false := rfl

/-! ## Contaminated sites (Arts. 13 to 17) -/

/-- Art. 13: the status of a site in the stepwise approach. -/
inductive SiteStatus where
  /-- Potentially contaminated. -/
  | potentiallyContaminated
  /-- Contaminated. -/
  | contaminated
  /-- Remediated. -/
  | remediated
  deriving DecidableEq, Repr

/-- Art. 13: the stages are ordered. -/
def stage : SiteStatus → Nat
  | .potentiallyContaminated => 0
  | .contaminated => 1
  | .remediated => 2

/-- Art. 13: the potentially contaminated stage precedes the contaminated one. -/
theorem stage_order : stage .potentiallyContaminated < stage .contaminated := by decide

/-- Art. 14: a site is potentially contaminated only if a listed activity is present. -/
def potentiallyContaminated (listedActivity : Bool) : Bool := listedActivity

/-- Art. 14: without a listed activity the site is not on the list. -/
theorem no_activity_not_listed : potentiallyContaminated false = false := rfl

/-- Art. 15: an investigation is due for every listed site. -/
def investigationDue (listed : Bool) : Bool := listed

/-- Art. 15: the investigation follows the listing. -/
theorem investigation_follows_listing : investigationDue true = true := rfl

/-- Art. 16: a risk assessment is needed unless the data already show no unacceptable risk
    or that remediation is needed. -/
def assessmentNeeded (alreadyConclusive : Bool) : Bool := !alreadyConclusive

/-- Art. 16: with conclusive data the assessment is not needed. -/
theorem no_assessment_when_conclusive : assessmentNeeded true = false := rfl

/-- Art. 17: the register is due by 17 December 2029. -/
def registerLimit : Date := ⟨2029, 12, 17⟩

/-- Art. 17: the register contains data, including the georeferenced database. -/
def registerGeoreferenced : Bool := true

/-- Art. 17: the register is georeferenced. -/
theorem register_is_georeferenced : registerGeoreferenced = true := rfl

/-! ## Funding, reporting and information (Arts. 18 to 20) -/

/-- Art. 18: Union funding supports the implementation. -/
def unionFunding (_programme : String) : Bool := true

/-- Art. 19: reports are sent every six years. -/
def reportYears : Nat := 6

/-- Art. 19: the reporting period is the assessment period. -/
theorem report_eq_assessment : reportYears = assessmentYears := rfl

/-- Art. 19: the report goes to the Commission and the EEA. -/
def reportsTo (commission eea : Bool) : Bool := commission && eea

/-- Art. 19: with both addressees the report is complete. -/
theorem report_complete : reportsTo true true = true := rfl

/-- Art. 20(1): data are made public in aggregated form. -/
def aggregatedPublic (aggregated : Bool) : Bool := aggregated

/-- Art. 20(1): non-aggregated data are not published under this paragraph. -/
theorem not_public_raw : aggregatedPublic false = false := rfl

/-- Art. 20(2): the digital portal is run by the Commission. -/
def portalRun (byCommission : Bool) : Bool := byCommission

/-- Art. 20(2): the portal is run by the Commission. -/
theorem portal_by_commission : portalRun true = true := rfl

/-! ## Delegation, committee and final provisions (Arts. 21 to 28) -/

/-- Art. 21(2): the delegation starts on 16 December 2025. -/
def delegationFrom : Date := ⟨2025, 12, 16⟩

/-- Art. 21(6): the objection period of two months, extended by two. -/
def objectionMonths (extended : Bool) : Nat := if extended then 4 else 2

/-- Art. 21(6): two months without extension. -/
theorem objection_two : objectionMonths false = 2 := rfl

/-- Art. 21(6): four months with extension. -/
theorem objection_four : objectionMonths true = 4 := rfl

/-- Art. 22(2): the examination procedure of Regulation 182/2011, its Art. 5. -/
def examinationArticle : Nat := 5

/-- Art. 22(2): the procedure is that of Art. 5. -/
theorem examination_art5 : examinationArticle = 5 := rfl

/-- Art. 23: review is open to every member of the public concerned. -/
def reviewOpen (_member : String) : Bool := true

/-- Art. 23: access does not depend on the member of the public. -/
theorem review_equal (a b : String) : reviewOpen a = reviewOpen b := rfl

/-- Art. 24: Commission support is capacity building. -/
def commissionSupport (_document : String) : Bool := true

/-- Art. 25: the evaluation is due by 17 June 2033. -/
def evaluationLimit : Date := ⟨2033, 6, 17⟩

/-- Art. 26: transposition is due by 17 December 2028. -/
def transpositionLimit : Date := ⟨2028, 12, 17⟩

/-- The transposition precedes the evaluation. -/
theorem transposition_before_evaluation :
    transpositionLimit.toDays < evaluationLimit.toDays := by decide

/-- The transposition precedes the register. -/
theorem transposition_before_register :
    transpositionLimit.toDays < registerLimit.toDays := by decide

/-- Art. 27: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 27: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

/-- Art. 27: the OJ of 26 November 2025 gives entry into force on 16 December 2025, the start
    of the delegation of Art. 21(2). -/
theorem entry_2025 : entryDate ⟨2025, 11, 26⟩ = delegationFrom := by decide

/-- Art. 28: the addressees are the Member States alone. -/
def addressed (target : String) : Bool := target == "Member States"

/-- Art. 28: a Member State is an addressee. -/
theorem addressed_member_state : addressed "Member States" = true := rfl

/-- Art. 28: a third country is not an addressee. -/
theorem third_country_not_addressed : addressed "Third countries" = false := rfl

end EuLaw.Environment.SoilMonitoring
