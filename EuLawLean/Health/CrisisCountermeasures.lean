import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Emergency framework for medical countermeasures: Regulation (EU) 2022/2372

Source: Council Regulation (EU) 2022/2372 of 24 October 2022 on a framework of measures for
ensuring the supply of crisis-relevant medical countermeasures in the event of a public health
emergency at Union level, OJ L 314, 6.12.2022, p. 64, ELI
<http://data.europa.eu/eli/reg/2022/2372/oj>, original text 32022R2372 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the emergency framework and its five components (Board, monitoring and procurement,
  research and innovation plans, emergency funding, production and supply measures), usable only
  as appropriate to the economic situation with a high level of health protection.
* Art. 2: definitions, the public health emergency being recognised under Art. 23 of Regulation
  2022/2371.
* Art. 3: activation by a Council regulation on a Commission proposal after recognition of the
  emergency, with the measures listed in it, for a maximum of six months.
* Art. 4: a report no later than three weeks before expiry, prolongation for up to six months,
  repeated, the expiry ending the measures, and automatic deactivation when the emergency is
  terminated.
* Art. 5: the Health Crisis Board, composed of the Commission and one representative per Member
  State, co-chaired by the Commission and the rotating presidency.
* Art. 6: declarations of interest, with exclusion from the relevant discussions and decisions.
* Art. 7: monitoring of crisis-relevant medical countermeasures and raw materials.
* Art. 8: procurement and purchase, with the Commission as central purchasing body on mandate,
  and an opt-out right of at least five days.
* Art. 9: emergency research and innovation measures.
* Art. 10: inventory of production and production facilities.
* Art. 11: extension of the inventory to raw materials and other items on a shortage risk.
* Art. 12: measures to ensure availability and supply.
* Art. 13: emergency funding under Regulation 2016/369.
* Art. 14: the Health Crisis Implementing Committee, with the examination procedure and the
  urgency procedure of Regulation 182/2011.
* Art. 15: personal data protection under Regulations 2016/679 and 2018/1725.
* Art. 16: the review by 2024 at the latest.
* Art. 17: entry into force on the twentieth day following publication.

Assumptions:
* The number of Member States is a parameter of the Board's validity.
* Whether a measure is appropriate to the economic situation is a Boolean input.
-/

namespace EuLaw.Health.CrisisCountermeasures

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Activation (Arts. 1 to 3) -/

/-- Art. 3(1): activation needs a recognised emergency, a Council regulation, a Commission
    proposal and appropriateness to the economic situation. -/
def activated (emergencyRecognised councilRegulation commissionProposal appropriate : Bool) :
    Bool :=
  emergencyRecognised && councilRegulation && commissionProposal && appropriate

/-- Art. 3(1): without a recognised emergency there is no activation. -/
theorem no_activation_without_emergency (c p a : Bool) :
    activated false c p a = false := by
  cases c <;> cases p <;> cases a <;> rfl

/-- Art. 3(1): with everything in place the framework is activated. -/
theorem activated_when_all : activated true true true true = true := rfl

/-- Art. 3(4): activation lasts at most six months. -/
def activationMonths : Nat := 6

/-- Art. 3(4): whether a duration is within the activation limit. -/
def withinActivation (months : Nat) : Bool := decide (months ≤ activationMonths)

/-- Art. 3(4): seven months exceed the limit. -/
theorem seven_months_exceed : withinActivation 7 = false := by decide

/-- Art. 3(4): six months are within the limit. -/
theorem six_months_ok : withinActivation 6 = true := by decide

/-! ## Prolongation and expiry (Art. 4) -/

/-- Art. 4(1): the report is submitted no later than three weeks before expiry. -/
def reportWeeksBeforeExpiry : Nat := 3

/-- Art. 4(1): the end of that window, in days before expiry. -/
def reportDaysBeforeExpiry : Nat := 7 * reportWeeksBeforeExpiry

/-- Art. 4(1): the report is due 21 days before expiry. -/
theorem report_days : reportDaysBeforeExpiry = 21 := rfl

/-- Art. 4(1): the report is submitted before the expiry it assesses. -/
theorem report_before_expiry : 0 < reportDaysBeforeExpiry := by decide

/-- Art. 4(2): a prolongation lasts up to six months. -/
def prolongationMonths : Nat := 6

/-- Art. 4(2): a prolongation may be as long as the initial activation. -/
theorem prolongation_eq_initial : prolongationMonths = activationMonths := rfl

/-- Art. 4(4): measures cease at expiry. -/
def measuresApply (withinPeriod : Bool) : Bool := withinPeriod

/-- Art. 4(4): nothing applies at expiry. -/
theorem no_measures_at_expiry : measuresApply false = false := rfl

/-- Art. 4(5): the measures are automatically deactivated when the emergency is terminated. -/
def active (emergencyInForce : Bool) : Bool := emergencyInForce

/-- Art. 4(5): no measure survives the termination of the emergency. -/
theorem terminated_emergency_no_measures : active false = false := rfl

/-! ## Health Crisis Board (Arts. 5 and 6) -/

/-- Art. 5(3): the composition of the Board. -/
structure Board where
  /-- Whether the Commission is represented. -/
  commission : Bool
  /-- The number of Member State representatives. -/
  memberStates : Nat
  deriving DecidableEq, Repr

/-- Art. 5(3): the Board is valid with the Commission and one representative per Member State. -/
def boardValid (expectedMemberStates : Nat) (b : Board) : Bool :=
  b.commission && decide (expectedMemberStates ≤ b.memberStates)

/-- Art. 5(3): with all Member States and the Commission the Board is valid. -/
theorem board_valid_with_all : boardValid 27 ⟨true, 27⟩ = true := by decide

/-- Art. 5(3): without the Commission the Board is not valid. -/
theorem board_invalid_without_commission (n : Nat) : boardValid 27 ⟨false, n⟩ = false := by
  cases n <;> rfl

/-- Art. 5(3): with fewer Member States than expected the Board is not valid. -/
theorem board_invalid_incomplete : boardValid 27 ⟨true, 26⟩ = false := by decide

/-- Art. 6(2): a member with a prejudicial interest is excluded. -/
def mayTakePart (hasPrejudicialInterest : Bool) : Bool := !hasPrejudicialInterest

/-- Art. 6(2): no participation with a prejudicial interest. -/
theorem excluded_with_interest : mayTakePart true = false := rfl

/-- Art. 6(2): participation without one. -/
theorem participates_without_interest : mayTakePart false = true := rfl

/-! ## Procurement (Art. 8) -/

/-- Art. 8(5): the minimum opt-out period, five days. -/
def optOutDays : Nat := 5

/-- Art. 8(5): whether an opt-out period is sufficient. -/
def optOutPossible (days : Nat) : Bool := decide (optOutDays ≤ days)

/-- Art. 8(5): four days are not enough. -/
theorem four_days_not_enough : optOutPossible 4 = false := by decide

/-- Art. 8(5): five days suffice. -/
theorem five_days_enough : optOutPossible 5 = true := by decide

/-- Art. 8(4): negotiations start only with enough Member State support. -/
def enoughSupport (supporting required : Nat) : Bool := decide (required ≤ supporting)

/-- Art. 8(4): without the required support no negotiation starts. -/
theorem no_negotiation_below_support (r : Nat) (h : 0 < r) :
    enoughSupport (r - 1) r = false := by
  unfold enoughSupport
  simp [Nat.not_le_of_lt (Nat.sub_one_lt_of_lt h)]

/-! ## Monitoring and inventories (Arts. 7, 10 and 11) -/

/-- Art. 7(1): the Commission draws up the monitoring list after seeking the Board's advice. -/
def listDrawn (boardAdvised : Bool) : Bool := boardAdvised

/-- Art. 7(1): without advice the list is not drawn. -/
theorem no_list_without_advice : listDrawn false = false := rfl

/-- Art. 11: the inventory extends only on a shortage risk. -/
def inventoryExtended (shortageRisk : Bool) : Bool := shortageRisk

/-- Art. 11: without a shortage risk there is no extension. -/
theorem no_extension_without_risk : inventoryExtended false = false := rfl

/-! ## Research, funding and data (Arts. 9, 13 and 15) -/

/-- Art. 9(1): the emergency research aspects are activated after consulting the Board. -/
def researchActivated (boardConsulted : Bool) : Bool := boardConsulted

/-- Art. 13: emergency funding is activated when the requirements of Regulation 2016/369
    are met. -/
def emergencyFunding (requirementsMet : Bool) : Bool := requirementsMet

/-- Art. 15: personal data processing stays under the GDPR and Regulation 2018/1725. -/
def dataProtectionMaintained (_personalData : Bool) : Bool := true

/-- Art. 15: protection is maintained for any processing. -/
theorem data_protected (b : Bool) : dataProtectionMaintained b = true := rfl

/-! ## Committee, review and entry into force (Arts. 14, 16 and 17) -/

/-- Art. 14(2): the examination procedure of Regulation 182/2011, its Art. 5. -/
def examinationArticle : Nat := 5

/-- Art. 14(2): the procedure is that of Art. 5 of Regulation 182/2011. -/
theorem examination_art5 : examinationArticle = 5 := rfl

/-- Art. 14(2): without an opinion the Commission does not adopt the draft. -/
def adoptsWithoutOpinion (opinionDelivered : Bool) : Bool := opinionDelivered

/-- Art. 14(2): no adoption without an opinion. -/
theorem no_adoption_without_opinion : adoptsWithoutOpinion false = false := rfl

/-- Art. 16: the review is carried out by 2024 at the latest (end of 2024). -/
def reviewLimit : Date := ⟨2024, 12, 31⟩

/-- Art. 17: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 17: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

end EuLaw.Health.CrisisCountermeasures
