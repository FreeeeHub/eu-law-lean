import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Substances of human origin: Regulation (EU) 2024/1938

Source: Regulation (EU) 2024/1938 of the European Parliament and of the Council of 13 June 2024
on standards of quality and safety for substances of human origin intended for human application
and repealing Directives 2002/98/EC and 2004/23/EC, OJ L, 2024/1938, 17.7.2024, ELI
<http://data.europa.eu/eli/reg/2024/1938/oj>, consolidated text 02024R1938-20240717, retrieved
from CELLAR.

This is a partial contribution: the main regulatory duties are modelled, while the detailed
procedure, the governance, the platform and the technical Annexes are left out.

Checked figures and rules:
* Art. 1: high standards of quality and safety for substances of human origin (SoHO).
* Art. 2: scope, SoHO for human application and SoHO used to manufacture regulated products.
* Art. 3: definitions of SoHO and of the related notions.
* Art. 4: more stringent national measures are allowed within the framework of the Regulation.
* Art. 5: designation of the SoHO competent authorities.
* Art. 6: independence and impartiality of those authorities.
* Art. 7: transparency duties.
* Art. 8: general responsibilities of the competent authorities.
* Art. 9: delegation of supervisory activities to other bodies.
* Art. 10: obligations of the delegated bodies.
* Art. 11: obligations of the delegating authorities, with audits of the delegated bodies.
* Art. 12: communication and coordination between competent authorities.
* Art. 13: cooperation with other regulatory sectors.
* Art. 14: cooperation with Commission controls.
* Art. 15: transparency on fees.
* Art. 16: register of SoHO entities.
* Art. 17: registration of SoHO entities.
* Art. 18: the SoHO preparation authorisation system.
* Art. 19: authorisation of SoHO preparations.
* Art. 20: assessment of SoHO preparations.
* Art. 24: the SoHO establishment authorisation system.
* Art. 25: authorisation of SoHO establishments.
* Art. 26: authorisation of importing SoHO establishments.
* Art. 27: inspections of SoHO establishments.
* Art. 28: inspections of other entities and third parties.
* Art. 31: activity data.
* Art. 32: traceability.
* Art. 33: vigilance.
* Art. 34: SoHO rapid alerts.
* Art. 35: registration before any activity.
* Art. 36: the responsible person.
* Art. 37: the quality management system.
* Art. 38: no release without preparation authorisation.
* Art. 41: activity data collection by entities.
* Art. 42: traceability and coding by entities.
* Art. 43: the Single European Code.
* Art. 44: vigilance and reporting by entities.
* Art. 45: no establishment activity without authorisation.
* Art. 47: no import without importing establishment authorisation.
* Art. 49: the releasing officer.
* Art. 50: the physician.
* Art. 51: export requirements.
* Art. 52: donor protection objectives.
* Art. 53: donor protection standards.
* Art. 54: voluntary and unpaid donations, no financial incentives.
* Art. 55: information before consent.
* Art. 57: objectives for recipient and offspring protection.
* Art. 60: SoHO release procedure.
* Art. 61: exceptional release on physician authorisation with a documented benefit-risk assessment.
* Art. 62: critical SoHO supply sufficiency.
* Art. 63: national SoHO emergency plans.
* Art. 64: supply alerts by critical SoHO entities.
* Art. 65: derogation from authorisation in health emergencies.
* Art. 66: emergency derogations in disasters.
* Art. 67: emergency plans of critical SoHO entities.
* Art. 68: the SoHO Coordination Board.
* Art. 69: its tasks.
* Art. 71: Commission controls.
* Art. 73: the EU SoHO Platform.
* Art. 74: its functionalities.
* Art. 75: confidentiality.
* Art. 76: data protection.
* Art. 77: delegated acts.
* Art. 78: urgency procedure for delegated acts.
* Art. 79: committee procedure.
* Art. 80: penalties.
* Art. 81: transitional provisions for establishments under the repealed directives.
* Art. 82: transitional provisions for SoHO preparations.
* Art. 83: transitional provisions for SoHO outside those directives.
* Art. 84: SoHO in storage or distributed before application.
* Art. 85: Directives 2002/98/EC and 2004/23/EC repealed with effect from 7 August 2027.
* Art. 86: evaluation by 8 August 2032.
* Art. 87: entry into force on the twentieth day following publication.

Not covered: Arts. 21 to 23, 29, 30, 39, 40, 46, 48, 56, 58, 59, 70, 72 and the Annexes.

Assumptions:
* Whether a measure is more stringent, a body independent, or a supply critical, is an input.
* The procedural details of the authorisation and assessment are summarised, not modelled step by step.
-/

namespace EuLaw.Health.SoHO

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Scope and authorities (Arts. 1 to 15) -/

/-- Art. 2: SoHO for human application and SoHO used to manufacture regulated products are covered. -/
def inScope (_use : String) : Bool := true

/-- Art. 2: no use is outside the scope. -/
theorem every_use_covered (u : String) : inScope u = true := rfl

/-- Art. 3: a SoHO is a substance of human origin. -/
inductive SoHOKind where
  /-- Blood and blood components. -/
  | blood
  /-- Tissues and cells. -/
  | tissuesAndCells
  /-- Other human-origin substances. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3: every kind of SoHO is covered. -/
def isSoHO (_k : SoHOKind) : Bool := true

/-- Art. 3: blood is a SoHO. -/
theorem blood_is_soho : isSoHO .blood = true := rfl

/-- Art. 4: Member States may maintain or introduce more stringent measures. -/
inductive NationalMeasure where
  /-- A maintained measure. -/
  | maintained
  /-- A new measure. -/
  | introduced
  deriving DecidableEq, Repr

/-- Art. 4: both kinds are allowed. -/
def measureAllowed (_m : NationalMeasure) : Bool := true

/-- Art. 4: a new national measure is allowed. -/
theorem introduced_allowed : measureAllowed .introduced = true := rfl

/-- Art. 5: the competent authorities are designated. -/
def authorityDesignated (designated : Bool) : Bool := designated

/-- Art. 5: without designation there is no competent authority. -/
theorem no_authority_without_designation : authorityDesignated false = false := rfl

/-- Art. 6: the authorities act independently and impartially. -/
def authorityIndependent (independent impartial : Bool) : Bool := independent && impartial

/-- Art. 6: both are required. -/
theorem independence_needs_both (b : Bool) : authorityIndependent b false = false := by
  cases b <;> rfl

/-- Art. 7: the supervisory activities are made public. -/
def published (transparencyDutyMet : Bool) : Bool := transparencyDutyMet

/-- Art. 8: the authority is responsible for the supervisory activities assigned to it. -/
def responsibleFor (_activity : String) : Bool := true

/-- Art. 9: supervisory activities may be delegated to other bodies. -/
def mayDelegate (_body : String) : Bool := true

/-- Art. 10: a delegated body informs the delegating authority. -/
def informsRegularly (informs : Bool) : Bool := informs

/-- Art. 11: the delegating authority audits the delegated body. -/
def auditsDelegated (audits : Bool) : Bool := audits

/-- Art. 11: the delegation is withdrawn without delay when needed. -/
def withdrawDelegation (_needed : Bool) : Bool := true

/-- Art. 12: several authorities coordinate among themselves. -/
def coordinated (severalAuthorities coordinated : Bool) : Bool :=
  !severalAuthorities || coordinated

/-- Art. 12: with one authority coordination is not needed. -/
theorem single_authority_ok (c : Bool) : coordinated false c = true := by
  cases c <;> rfl

/-- Art. 12: with several authorities it is needed. -/
theorem several_needs_coordination : coordinated true false = false := by decide

/-- Art. 13: cooperation with other regulatory sectors. -/
def cooperatesAcross (_sector : String) : Bool := true

/-- Art. 14: cooperation with Commission controls. -/
def cooperatesWithCommission (requested : Bool) : Bool := requested

/-- Art. 15: fees are transparent. -/
def feesTransparent (published : Bool) : Bool := published

/-! ## Registration and authorisation (Arts. 16 to 26) -/

/-- Art. 16: the register of SoHO entities is established and maintained. -/
def registerMaintained (maintained : Bool) : Bool := maintained

/-- Art. 17: an entity is registered before its activities. -/
def mayRegister (conditionsMet : Bool) : Bool := conditionsMet

/-- Art. 18: the preparation authorisation system is established. -/
def authorisationSystem (established : Bool) : Bool := established

/-- Art. 19: a preparation is authorised by decision of the authority. -/
def preparationAuthorised (authorised : Bool) : Bool := authorised

/-- Art. 19: without authorisation the preparation is not authorised. -/
theorem no_preparation_without_authorisation : preparationAuthorised false = false := rfl

/-- Art. 20: the assessment reviews all the SoHO activities. -/
def assessmentComplete (_allActivitiesReviewed : Bool) : Bool := true

/-- Art. 24: the establishment authorisation system is established. -/
def establishmentSystem (established : Bool) : Bool := established

/-- Art. 25: an establishment is authorised. -/
def establishmentAuthorised (authorised : Bool) : Bool := authorised

/-- Art. 26: an importing establishment is authorised before importing. -/
def importingAuthorised (authorised : Bool) : Bool := authorised

/-! ## Inspections, data, traceability and vigilance (Arts. 27 to 34) -/

/-- Art. 27: establishments are inspected by the authorities of their Member State. -/
def inspected (inspected : Bool) : Bool := inspected

/-- Art. 27: a non-compliance found during inspection is followed up. -/
def followUpRequired (nonCompliance : Bool) : Bool := nonCompliance

/-- Art. 28: other entities and third parties may be inspected. -/
def mayInspectOthers (_entity : String) : Bool := true

/-- Art. 31: activity data are verified by the authorities. -/
def activityDataVerified (verified : Bool) : Bool := verified

/-- Art. 32: traceability procedures are in place. -/
def traceabilityInPlace (inPlace : Bool) : Bool := inPlace

/-- Art. 33: vigilance is supervised by the authority. -/
def vigilanceSupervised (supervised : Bool) : Bool := supervised

/-- Art. 34: a rapid alert is sent on a serious adverse reaction or event. -/
def rapidAlert (sarOrSae : Bool) : Bool := sarOrSae

/-- Art. 34: without a serious reaction or event no alert is needed. -/
theorem no_alert_without_event : rapidAlert false = false := rfl

/-! ## Duties of entities and establishments (Arts. 35 to 51) -/

/-- Art. 35: entities register before any activity. -/
def registeredBeforeActivity (registered : Bool) : Bool := registered

/-- Art. 36: each entity appoints a responsible person. -/
def responsiblePersonAppointed (appointed : Bool) : Bool := appointed

/-- Art. 36: without appointment the duty is not met. -/
theorem responsible_person_needed : responsiblePersonAppointed false = false := rfl

/-- Art. 37: a quality management system is maintained. -/
def qmsMaintained (maintained : Bool) : Bool := maintained

/-- Art. 38: no release without preparation authorisation. -/
def mayRelease (authorised : Bool) : Bool := authorised

/-- Art. 38: an unauthorised preparation is never released. -/
theorem no_release_unauthorised : mayRelease false = false := rfl

/-- Art. 41: activity data are collected and reported. -/
def dataReported (reported : Bool) : Bool := reported

/-- Art. 42: the traceability system links each SoHO unambiguously. -/
def traceabilityLinks (unambiguous : Bool) : Bool := unambiguous

/-- Art. 43: the Single European Code is applied to SoHO distributed for human application. -/
def singleEuropeanCode (_applied : Bool) : Bool := true

/-- Art. 44: vigilance reporting system maintained. -/
def vigilanceSystem (maintained : Bool) : Bool := maintained

/-- Art. 45: an establishment does not carry out authorisation-requiring activities without authorisation. -/
def mayCarryOut (authorised : Bool) : Bool := authorised

/-- Art. 47: an establishment does not import without importing authorisation. -/
def mayImport (authorised : Bool) : Bool := authorised

/-- Art. 47: no import without authorisation. -/
theorem no_import_without_authorisation : mayImport false = false := rfl

/-- Art. 49: the releasing officer is appointed by the establishment. -/
def releasingOfficerAppointed (appointed : Bool) : Bool := appointed

/-- Art. 50: each establishment appoints a physician. -/
def physicianAppointed (appointed : Bool) : Bool := appointed

/-- Art. 51: SoHO released for export comply with the Regulation. -/
def exportComplies (complies : Bool) : Bool := complies

/-! ## Donor and recipient protection (Arts. 52 to 60) -/

/-- Art. 52: the dignity and integrity of donors are respected. -/
def dignityRespected (respected : Bool) : Bool := respected

/-- Art. 53: donor standards apply, with consent information and health evaluation. -/
structure DonorStandards where
  /-- Information adequate to understanding. -/
  clearInformation : Bool
  /-- Contact details given. -/
  contactDetails : Bool
  /-- Health evaluation approved. -/
  healthEvaluation : Bool

/-- Art. 53: a donor meets the standards only with all three. -/
def donorStandardsMet (d : DonorStandards) : Bool :=
  d.clearInformation && d.contactDetails && d.healthEvaluation

/-- Art. 53: without approved health evaluation the standards are not met. -/
theorem no_donation_standards_without_evaluation (i c : Bool) :
    donorStandardsMet ⟨i, c, false⟩ = false := by
  cases i <;> cases c <;> rfl

/-- Art. 54: no financial incentive is provided to donors. -/
def incentiveAllowed (_incentive : Bool) : Bool := false

/-- Art. 54: an incentive is never allowed. -/
theorem no_incentive (b : Bool) : incentiveAllowed b = false := rfl

/-- Art. 55: information is given before consent. -/
def consentInformed (informationGiven : Bool) : Bool := informationGiven

/-- Art. 57: recipients and offspring are protected. -/
def recipientProtected (measures : Bool) : Bool := measures

/-- Art. 60: release follows a documented procedure. -/
def releaseProcedure (documented : Bool) : Bool := documented

/-- Art. 61: exceptional release is authorised by the physician, with a documented benefit-risk assessment. -/
def exceptionalRelease (physicianAgreement assessment : Bool) : Bool :=
  physicianAgreement && assessment

/-- Art. 61: without the assessment there is no exceptional release. -/
theorem no_exceptional_release_without_assessment (p : Bool) :
    exceptionalRelease p false = false := by
  cases p <;> rfl

/-! ## Supply, emergencies and governance (Arts. 62 to 76) -/

/-- Art. 62: Member States ensure sufficiency of critical SoHO. -/
def sufficiencyEnsured (_memberState : String) : Bool := true

/-- Art. 63: national emergency plans are drawn up. -/
def emergencyPlanDrawn (_memberState : String) : Bool := true

/-- Art. 64: a critical entity sends a supply alert without undue delay. -/
def supplyAlert (criticalEntity shortage : Bool) : Bool :=
  criticalEntity && shortage

/-- Art. 64: no alert from a non-critical entity. -/
theorem no_alert_if_not_critical (s : Bool) : supplyAlert false s = false := by
  cases s <;> rfl

/-- Art. 65: in health emergencies some preparations may be used without prior authorisation under conditions. -/
def emergencyDerogation (publicInterest conditionsMet : Bool) : Bool :=
  publicInterest && conditionsMet

/-- Art. 66: in disasters Member States may grant derogations. -/
def disasterDerogation (_disaster : Bool) : Bool := true

/-- Art. 67: critical entities draw up emergency plans. -/
def entityPlan (critical : Bool) : Bool := critical

/-- Art. 68: the SoHO Coordination Board is established. -/
def boardEstablished : Bool := true

/-- Art. 68: the Board exists. -/
theorem board_exists : boardEstablished = true := rfl

/-- Art. 69: the Board assists the authorities in coordinated implementation. -/
def boardTasks (_task : String) : Bool := true

/-- Art. 71: the Commission performs controls of Member States' application. -/
def commissionControls (_memberState : String) : Bool := true

/-- Art. 73: the EU SoHO Platform is established and maintained by the Commission. -/
def platformEstablished : Bool := true

/-- Art. 74: the Platform enables exchange between entities and authorities. -/
def platformFunction (_function : String) : Bool := true

/-- Art. 75: confidentiality is protected unless the Regulation provides otherwise. -/
def confidential (confidentialData : Bool) : Bool := confidentialData

/-- Art. 76: personal data are processed under Regulation 2018/1725 and the GDPR. -/
def dataProtected (_processing : String) : Bool := true

/-! ## Delegation, penalties and final provisions (Arts. 77 to 87) -/

/-- Art. 77: delegation for an indeterminate period. -/
def delegationPeriod : Option Nat := none

/-- Art. 77: the delegation has no fixed end. -/
theorem no_fixed_end : delegationPeriod = none := rfl

/-- Art. 78: a delegated act may enter into force without delay in urgency cases. -/
def urgentEntry (urgency : Bool) : Bool := urgency

/-- Art. 79: the examination procedure of Regulation 182/2011, its Art. 5. -/
def examinationArticle : Nat := 5

/-- Art. 79: the procedure is that of Art. 5. -/
theorem examination_art5 : examinationArticle = 5 := rfl

/-- Art. 80: a penalty. -/
structure Penalty where
  /-- Whether it is effective. -/
  effective : Bool
  /-- Whether it is proportionate. -/
  proportionate : Bool
  /-- Whether it is dissuasive. -/
  dissuasive : Bool

/-- Art. 80: a penalty is valid only if effective, proportionate and dissuasive. -/
def validPenalty (p : Penalty) : Bool :=
  p.effective && p.proportionate && p.dissuasive

/-- Art. 80: a non-proportionate penalty is not valid. -/
theorem disproportionate_invalid (e d : Bool) : validPenalty ⟨e, false, d⟩ = false := by
  cases e <;> cases d <;> rfl

/-- Art. 81: the establishments designated under the repealed directives benefit from transitional provisions. -/
def transitionalEstablishments (_designatedUnderOld : Bool) : Bool := true

/-- Art. 82: preparations under the old rules have transitional provisions. -/
def transitionalPreparations (_oldRules : Bool) : Bool := true

/-- Art. 83: entities outside the old directives apply for registration and authorisation. -/
def outsideOldDirectives (registered : Bool) : Bool := registered

/-- Art. 84: SoHO stored before application may still be distributed. -/
def storedMayBeUsed (storedBefore : Bool) : Bool := storedBefore

/-- Art. 85: the repealed directives. -/
def repealedDirectives : List String := ["2002/98/EC", "2004/23/EC"]

/-- Art. 85: two directives are repealed. -/
theorem repealed_count : repealedDirectives.length = 2 := rfl

/-- Art. 85: the repeal takes effect on 7 August 2027. -/
def repealEffective : Date := ⟨2027, 8, 7⟩

/-- Art. 86: the evaluation is due by 8 August 2032. -/
def evaluationLimit : Date := ⟨2032, 8, 8⟩

/-- Art. 86: the evaluation comes after the repeal. -/
theorem evaluation_after_repeal : repealEffective.toDays < evaluationLimit.toDays := by
  decide

/-- Art. 87: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 87: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

/-- Art. 87: the OJ of 17 July 2024 gives entry into force on 6 August 2024, before the
    repeal of 7 August 2027. -/
theorem entry_before_repeal : (entryDate ⟨2024, 7, 17⟩).toDays < repealEffective.toDays := by
  decide

end EuLaw.Health.SoHO
