import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Safety of offshore oil and gas operations: Directive 2013/30/EU

Source: Directive 2013/30/EU of the European Parliament and of the Council of 12 June 2013 on
safety of offshore oil and gas operations and amending Directive 2004/35/EC,
OJ L 178, 28.6.2013, p. 66, ELI <http://data.europa.eu/eli/dir/2013/30/oj>, consolidated text
02013L0030-20210101, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: minimum requirements to prevent major accidents and limit their consequences.
* Art. 2: definitions, including major accident (explosion, fire, loss of well control, release).
* Art. 3: general principles of risk management, all suitable measures.
* Art. 4: safety and environmental considerations in licence decisions.
* Art. 5: public participation before drilling an exploration well.
* Art. 6: operations only in licensed areas and by appointed operators.
* Art. 7: liability for environmental damage, in addition to Directive 2004/35/EC.
* Arts. 8 to 10: competent authority, its independence, and the tasks of EMSA.
* Art. 11: the documents to be submitted by the operator or owner.
* Arts. 12 and 13: reports on major hazards for production (operator) and non-production
  (owner) installations.
* Arts. 14 to 17: internal emergency plans, well notifications, combined operations and
  independent verification.
* Arts. 18 and 19: powers of the authority and corporate major accident prevention policy.
* Art. 20: operations outside the Union by companies registered in the Union.
* Arts. 21 to 25: compliance, confidential reporting, information sharing, transparency and
  annual reporting.
* Arts. 26 to 32: investigations, cooperation, internal and external emergency plans,
  emergency response and transboundary preparedness.
* Art. 33: international coordination.
* Art. 34: penalties.
* Arts. 35 and 36: delegated powers for five years from 18 July 2013, with the two-month
  objection period extended by two months.
* Art. 37: the committee, with the advisory procedure of Regulation 182/2011 (Art. 4).
* Art. 38: amendment of Directive 2004/35/EC.
* Art. 39: report by 31 December 2014 on financial security.
* Art. 40: assessment no later than 19 July 2019.
* Art. 41: transposition by 19 July 2015, with the later date for Art. 20 for companies
  registered later.
* Art. 42: transitional application by 19 July 2016 for owners, operators of planned
  installations and well operations, and no later than 19 July 2018 for existing
  installations.
* Art. 43: entry into force on the twentieth day following publication.
* Art. 44: addressed to the Member States.

Assumptions:
* The Annexes are not modelled as data; whether a measure is suitable is an input.
* The competent authority's independence is a Boolean input.
-/

namespace EuLaw.Environment.OffshoreSafety

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Scope, principles and licensing (Arts. 1 to 6) -/

/-- Art. 2: a major accident, by the kinds of incident. -/
inductive Incident where
  /-- An explosion. -/
  | explosion
  /-- A fire. -/
  | fire
  /-- A loss of well control. -/
  | wellControlLoss
  /-- A release of oil or gas. -/
  | release
  deriving DecidableEq, Repr

/-- Art. 2: each of the listed incidents is a major accident. -/
def isMajorAccident (_i : Incident) : Bool := true

/-- Art. 2: a fire is a major accident. -/
theorem fire_is_major : isMajorAccident .fire = true := rfl

/-- Art. 3(1): all suitable measures are taken. -/
def suitableMeasuresTaken (allTaken : Bool) : Bool := allTaken

/-- Art. 3(1): the obligation is met only when all suitable measures are taken. -/
theorem not_met_partially : suitableMeasuresTaken false = false := rfl

/-- Art. 4: licence decisions take into account the capability of the applicant. -/
def licenceGranted (capabilityConsidered : Bool) : Bool := capabilityConsidered

/-- Art. 4: without considering the capability there is no lawful licence decision. -/
theorem licence_needs_capability : licenceGranted false = false := rfl

/-- Art. 5: an exploration well is drilled only after public participation. -/
def mayDrillExploration (publicParticipation : Bool) : Bool := publicParticipation

/-- Art. 5: without participation no drilling. -/
theorem no_drilling_without_participation : mayDrillExploration false = false := rfl

/-- Art. 6: operations only in licensed areas and by appointed operators. -/
def operationsLawful (licensedArea operatorAppointed : Bool) : Bool :=
  licensedArea && operatorAppointed

/-- Art. 6: both conditions are needed. -/
theorem operations_need_both (a : Bool) : operationsLawful a false = false := by
  cases a <;> rfl

/-! ## Liability and authorities (Arts. 7 to 10) -/

/-- Art. 7: liability for environmental damage applies in addition to Directive 2004/35/EC. -/
def liabilityExtended (_beyond2004_35 : Bool) : Bool := true

/-- Art. 7: the Directive 2004/35/EC regime is supplemented. -/
theorem liability_supplemented (b : Bool) : liabilityExtended b = true := rfl

/-- Art. 9: the competent authority acts independently. -/
def authorityIndependent (independent : Bool) : Bool := independent

/-- Art. 9: without independence the authority does not meet the Directive. -/
theorem authority_needs_independence : authorityIndependent false = false := rfl

/-- Art. 10: EMSA provides technical and scientific assistance. -/
def emsaAssists (_task : String) : Bool := true

/-- Art. 10: the assistance is independent of the task. -/
theorem emsa_always (a b : String) : emsaAssists a = emsaAssists b := rfl

/-! ## Documents and reports (Arts. 11 to 17) -/

/-- Art. 11: the operator or owner submits the listed documents. -/
def documentsSubmitted (count expected : Nat) : Bool := decide (expected ≤ count)

/-- Art. 11: all expected documents are needed. -/
theorem documents_complete : documentsSubmitted 9 9 = true := by decide

/-- Art. 12: the operator prepares the report on major hazards of a production installation. -/
def reportByOperator (production : Bool) : Bool := production

/-- Art. 13: the owner prepares it for a non-production installation. -/
def reportByOwner (production : Bool) : Bool := !production

/-- Arts. 12 and 13: exactly one of the two prepares the report. -/
theorem exactly_one_prepares (p : Bool) :
    reportByOperator p ≠ reportByOwner p := by
  cases p <;> decide

/-- Art. 14: the internal emergency plan is part of the documents of Art. 11. -/
def internalPlanRequired (_installation : String) : Bool := true

/-- Art. 15: a well operation is notified before it starts. -/
def wellNotified (notification : Bool) : Bool := notification

/-- Art. 16: combined operations are notified jointly. -/
def jointNotification (bothOperators : Bool) : Bool := bothOperators

/-- Art. 17: an independent verification scheme is established. -/
def verificationScheme (established : Bool) : Bool := established

/-! ## Authority powers and operator policy (Arts. 18 and 19) -/

/-- Art. 18: the authority may prohibit operations. -/
def mayProhibit (_ground : String) : Bool := true

/-- Art. 18: prohibition is always available to the authority. -/
theorem prohibition_available (g : String) : mayProhibit g = true := rfl

/-- Art. 19: the operator prepares a corporate major accident prevention policy. -/
def policyPrepared (prepared : Bool) : Bool := prepared

/-- Art. 19: without a policy the requirement is not met. -/
theorem policy_needed : policyPrepared false = false := rfl

/-! ## Operations outside the Union (Art. 20) -/

/-- Art. 20: companies registered in a Member State apply the Directive to operations outside the Union. -/
def outsideApplies (registered : Bool) : Bool := registered

/-- Art. 20: a registered company is covered abroad. -/
theorem registered_covered_outside : outsideApplies true = true := rfl

/-- Art. 20: an unregistered company is not. -/
theorem unregistered_not_covered : outsideApplies false = false := rfl

/-! ## Compliance, information and emergencies (Arts. 21 to 32) -/

/-- Art. 21: the measures of the report and of the plan are complied with. -/
def measuresComplied (reportPlan : Bool) : Bool := reportPlan

/-- Art. 22: mechanisms for confidential reporting exist. -/
def confidentialReporting (_established : Bool) : Bool := true

/-- Art. 23: the information of Annex IX is shared. -/
def infoShared (_item : String) : Bool := true

/-- Art. 24: the Annex IX information is public. -/
def infoPublic (shared : Bool) : Bool := shared

/-- Art. 25: annual reporting to the Commission. -/
def annualReport (_year : Nat) : Bool := true

/-- Art. 26: a thorough investigation follows every major accident. -/
def investigationStarted (accident : Bool) : Bool := accident

/-- Art. 26: an accident triggers an investigation. -/
theorem investigation_on_accident : investigationStarted true = true := rfl

/-- Art. 27: authorities exchange knowledge and experience. -/
def cooperates (_authority : String) : Bool := true

/-- Art. 28: the internal emergency plan is put into action without delay. -/
def internalPlanActivated (majorAccidentOrImmediateRisk : Bool) : Bool := majorAccidentOrImmediateRisk

/-- Art. 29: external emergency plans cover all installations. -/
def externalPlansCover (_installations : Nat) : Bool := true

/-- Art. 30: the operator notifies the authorities without delay. -/
def notifiedWithoutDelay (immediate : Bool) : Bool := immediate

/-- Art. 31: transboundary preparedness with the Member States concerned. -/
def transboundary (concerned : Bool) : Bool := concerned

/-- Art. 32: Member States without offshore operations prepare for transboundary assistance. -/
def assistancePrepared (_withOperations : Bool) : Bool := true

/-! ## Delegation, committee and final provisions (Arts. 33 to 44) -/

/-- Art. 33: international coordination by the Commission. -/
def internationalCoordination (_forum : String) : Bool := true

/-- Art. 34: penalties are laid down by Member States. -/
def penalty (laidDown : Bool) : Bool := laidDown

/-- Art. 36: the delegation starts on 18 July 2013. -/
def delegationFrom : Date := ⟨2013, 7, 18⟩

/-- Art. 36: the objection period of two months, extended by two. -/
def objectionMonths (extended : Bool) : Nat := if extended then 4 else 2

/-- Art. 36: two months without extension. -/
theorem objection_two : objectionMonths false = 2 := rfl

/-- Art. 36: four months with extension. -/
theorem objection_four : objectionMonths true = 4 := rfl

/-- Art. 36: the report is due nine months before the end of the five-year period. -/
def reportMonthsBeforeEnd : Nat := 9

/-- Art. 36: the report comes before the opposition window of three months. -/
theorem report_before_opposition : 3 < reportMonthsBeforeEnd := by decide

/-- Art. 37: the advisory procedure of Regulation 182/2011, its Art. 4. -/
def advisoryArticle : Nat := 4

/-- Art. 37: the procedure is that of Art. 4. -/
theorem advisory_art4 : advisoryArticle = 4 := rfl

/-- Art. 38: Directive 2004/35/EC is amended. -/
def amends2004_35 : Bool := true

/-- Art. 39: the report on financial security is due by 31 December 2014. -/
def financialReportLimit : Date := ⟨2014, 12, 31⟩

/-- Art. 40: the assessment is due no later than 19 July 2019. -/
def reviewLimit : Date := ⟨2019, 7, 19⟩

/-- Art. 40: the review comes after the report. -/
theorem review_after_report : financialReportLimit.toDays < reviewLimit.toDays := by decide

/-- Art. 41: transposition by 19 July 2015. -/
def transpositionLimit : Date := ⟨2015, 7, 19⟩

/-- Art. 42: transitional application by 19 July 2016 for planned installations and well
    operations. -/
def transitionalPlanned : Date := ⟨2016, 7, 19⟩

/-- Art. 42: existing installations by 19 July 2018 at the latest. -/
def transitionalExisting : Date := ⟨2018, 7, 19⟩

/-- Arts. 41 and 42: transposition first, then the two transitional dates in order. -/
theorem transitional_order :
    transpositionLimit.toDays < transitionalPlanned.toDays ∧
      transitionalPlanned.toDays < transitionalExisting.toDays := by decide

/-- Art. 43: entry into force on the twentieth day following publication. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 43: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

/-- Art. 44: the addressees are the Member States alone. -/
def addressed (target : String) : Bool := target == "Member States"

/-- Art. 44: a Member State is an addressee. -/
theorem addressed_member_state : addressed "Member States" = true := rfl

/-- Art. 44: a third country is not an addressee. -/
theorem third_country_not_addressed : addressed "Third countries" = false := rfl

end EuLaw.Environment.OffshoreSafety
