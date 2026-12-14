import EuLawLean.Trade.ForcedLabour

/-!
# Regulation (EU) 2024/3015: tests

Hypothetical cases (no real dispute is encoded). Working-day limits are computed without public
holidays (`[]`), so weekends are the only non-working days.
-/

namespace EuLaw.Trade.ForcedLabourTests

open EuLaw.Trade.ForcedLabour EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1(2) and Art. 3: scope of the prohibition and of withdrawal -/

-- A product that reached end users in the Union market is not covered for withdrawal, even in
-- violation of Art. 3.
#guard endUserWithdrawalCovered true true == false
#guard endUserWithdrawalCovered true false == true
#guard withdrawalOrderCovered true == false
example : endUserWithdrawalCovered true true = false := by decide
example (b : Bool) : prohibited b = true ↔ b = true := prohibited_iff b
-- Art. 1(3): no additional due diligence obligations.
#guard additionalDueDiligenceRequired == false

/-! ## Art. 2, Art. 4 -/

#guard madeWithForcedLabour true == true
#guard madeWithForcedLabour false == false
#guard deemedMadeAvailable true == true
#guard !deemedMadeAvailable false

/-! ## Art. 15: allocation of investigations -/

#guard leadAuthority true == .commission
#guard leadAuthority false == .memberState
example (b : Bool) : leadAuthority b ≠ leadAuthority (!b) := leadAuthority_partition b

/-! ## Art. 19: third-country field inspections -/

/-- Consent given, government notified, no objection. -/
def inspectionOk : ThirdCountryInspection := ⟨true, true, false⟩

/-- No operator consent. -/
def inspectionNoConsent : ThirdCountryInspection := ⟨false, true, false⟩

/-- The third-country government objects. -/
def inspectionObjected : ThirdCountryInspection := ⟨true, true, true⟩

#guard thirdCountryInspectionPermitted inspectionOk
#guard !thirdCountryInspectionPermitted inspectionNoConsent
#guard !thirdCountryInspectionPermitted inspectionObjected
example : thirdCountryInspectionPermitted inspectionOk = true ∧
    thirdCountryInspectionPermitted inspectionNoConsent = false ∧
    thirdCountryInspectionPermitted inspectionObjected = false := by decide
example (i : ThirdCountryInspection) (h : thirdCountryInspectionPermitted i = true) :
    i.operatorConsent = true ∧ i.governmentOfficiallyNotified = true ∧
      i.governmentObjection = false :=
  thirdCountryInspection_requires_both i h

/-! ## Art. 18(4): the 30 to 60 working-day submission window -/

#guard submissionWindowOk 30 && submissionWindowOk 45 && submissionWindowOk 60
#guard !(submissionWindowOk 29) && !(submissionWindowOk 61)
example (d : Nat) (h : submissionWindowOk d = true) : 30 ≤ d ∧ d ≤ 60 :=
  submissionWindow_bounds d h
example : submissionWindowOk 30 = true ∧ submissionWindowOk 60 = true ∧
    submissionWindowOk 29 = false ∧ submissionWindowOk 61 = false := by decide

/-! ## Art. 20(4), 20(5): orders of a violation decision -/

#guard immediateDisposalOrdered .dispose == true
#guard immediateDisposalOrdered .withhold == false
#guard immediateDisposalOrdered .prohibit == false
example : immediateDisposalOrdered .withhold = false := by decide

/-! ## Art. 22(1)(b): compliance time limits -/

#guard complianceFloor false == 30 && complianceFloor true == 10
example : complianceFloor true < complianceFloor false := by decide
#guard complianceDeadlineOk 30 false && !complianceDeadlineOk 29 false
#guard complianceDeadlineOk 10 true && !complianceDeadlineOk 9 true

/-! ## Art. 25: manner of disposal -/

#guard disposalMethodAllowed false .recycle && disposalMethodAllowed false .renderInoperable
#guard !disposalMethodAllowed false .donate && disposalMethodAllowed true .donate
example (m : DisposalMethod) (h : disposalMethodAllowed false m = true) : m ≠ .donate :=
  donate_requires_perishable m h

/-! ## Art. 29(1): customs release window -/

#guard releaseWindow false == 4 && releaseWindow true == 2
example : releaseWindow true < releaseWindow false := by decide
-- Suspended on a Monday; 4 working days later, no maintenance requested: condition (a) holds.
#guard releaseConditionA false 4 false
#guard !releaseConditionA false 5 false
-- Perishable product: 2 working days, not 4.
#guard releaseConditionA true 2 false && !releaseConditionA true 3 false
-- A maintenance request blocks condition (a), but approval (b) still releases.
#guard !releaseConditionA false 2 true
#guard releasePermitted false 2 true true
#guard releasePermitted true 2 false false
#guard !releasePermitted false 5 false false

/-! ## Art. 30(2): refusal notice -/

#guard refusalNotice.contains "Product made with forced labour"
#guard refusalNotice.contains "Regulation (EU) 2024/3015"

/-! ## Working-day clocks (Arts. 16(5), 17(2), 17(3), 18(1), 21(2)) -/

-- Monday 5 January 2026: 3 working days end on Thursday 8 January 2026 (Art. 18(1)).
#guard workingDaysPeriodEnd [] ⟨2026, 1, 5⟩ 3 == Date.toDays ⟨2026, 1, 8⟩
-- 20 working days end on Monday 2 February 2026 (Art. 16(5)).
example : workingDaysPeriodEnd [] ⟨2026, 1, 5⟩ 20 = Date.toDays ⟨2026, 2, 2⟩ := by decide
-- 30 working days end on Monday 16 February 2026 (Arts. 17(2), 17(3), 21(2)).
example : workingDaysPeriodEnd [] ⟨2026, 1, 5⟩ 30 = Date.toDays ⟨2026, 2, 16⟩ := by decide
-- A period of `n` working days is never shorter than `n` calendar days.
example : (Period.days 20).lastDay ⟨2026, 1, 5⟩ ≤ workingDaysPeriodEnd [] ⟨2026, 1, 5⟩ 20 :=
  days_le_workingDays [] ⟨2026, 1, 5⟩ 20

/-! ## Art. 7: interconnection deadlines -/

example : customsInterconnectionDeadline ⟨2027, 6, 30⟩ = ⟨2029, 6, 30⟩ := by decide
example : singleWindowInterconnectionDeadline ⟨2027, 6, 30⟩ = ⟨2031, 6, 30⟩ := by decide
example (a : Date) (ha : a.Valid) :
    customsInterconnectionDeadline a ≤ singleWindowInterconnectionDeadline a :=
  customsInterconnection_le_singleWindow a ha

/-! ## Art. 6(7), Art. 11, Art. 12, Art. 14(3), Art. 37(2): enumerations -/

#guard NetworkTask.all.length == 15
#guard GuidelineTopic.all.length == 10
#guard PortalItem.all.length == 8
#guard InformationSource.all.length == 6
#guard PenaltyFactor.all.length == 4
#guard earlyArticles.length == 8
example (t : NetworkTask) : t ∈ NetworkTask.all := NetworkTask.mem_all t
example (t : GuidelineTopic) : t ∈ GuidelineTopic.all := GuidelineTopic.mem_all t
example (p : PortalItem) : p ∈ PortalItem.all := PortalItem.mem_all p
example (f : PenaltyFactor) : f ∈ PenaltyFactor.all := PenaltyFactor.mem_all f

/-! ## Art. 8, Art. 9 -/

#guard databaseDisclosureOk false && !databaseDisclosureOk true
#guard submissionRetained false false false
#guard !submissionRetained true false false
#guard !submissionRetained false true false
#guard !submissionRetained false false true
#guard whistleblowerProtectionApplies

/-! ## Art. 33(6): objection period -/

-- Notified on Friday 13 December 2024: 2 months end on Thursday 13 February 2025; extended by
-- 2 months, on Sunday 13 April 2025, moved to Monday 14 April 2025 (Regulation 1182/71 Art. 3(4)).
example : objectionDeadline [] ⟨2024, 12, 13⟩ false = Date.toDays ⟨2025, 2, 13⟩ := by decide
example : objectionDeadline [] ⟨2024, 12, 13⟩ true = Date.toDays ⟨2025, 4, 14⟩ := by decide
example : objectionPeriodMonths false ≤ objectionPeriodMonths true := by decide

/-! ## Art. 38: evaluation every 5 years -/

#guard nthEvaluation 0 == ⟨2029, 12, 14⟩
#guard nthEvaluation 1 == ⟨2034, 12, 14⟩
#guard nthEvaluation 2 == ⟨2039, 12, 14⟩

/-! ## Art. 39: staged application dates -/

example : inForce = ⟨2024, 12, 13⟩ := by decide
example : inForce = earlyApplication := by decide
example : appliesFrom 5 = ⟨2024, 12, 13⟩ := by decide
example : appliesFrom 7 = ⟨2024, 12, 13⟩ := by decide
example : appliesFrom 9 = ⟨2024, 12, 13⟩ := by decide
example : appliesFrom 37 = ⟨2024, 12, 13⟩ := by decide
example : appliesFrom 3 = ⟨2027, 12, 14⟩ := by decide
example : appliesFrom 20 = ⟨2027, 12, 14⟩ := by decide
example (a : Nat) (h : a ∈ earlyArticles) : appliesFrom a = earlyApplication :=
  early_articles_apply_early a h
example (a : Nat) (h : a ∉ earlyArticles) : appliesFrom a = generalApplication :=
  other_articles_apply_general a h
example :
    inForce.toDays < competentAuthorityNotificationDeadline.toDays ∧
    competentAuthorityNotificationDeadline.toDays < databasePublicDeadline.toDays ∧
    databasePublicDeadline.toDays = guidelinesDeadline.toDays ∧
    guidelinesDeadline.toDays < penaltiesNotificationDeadline.toDays ∧
    penaltiesNotificationDeadline.toDays < generalApplication.toDays ∧
    generalApplication.toDays < firstEvaluationDeadline.toDays :=
  staged_dates_ordering
#guard competentAuthorityNotificationDeadline == ⟨2025, 12, 14⟩
#guard databasePublicDeadline == ⟨2026, 6, 14⟩
#guard guidelinesDeadline == ⟨2026, 6, 14⟩
#guard penaltiesNotificationDeadline == ⟨2026, 12, 14⟩
#guard generalApplication == ⟨2027, 12, 14⟩
#guard firstEvaluationDeadline == ⟨2029, 12, 14⟩
#guard delegationStart == ⟨2024, 12, 13⟩

end EuLaw.Trade.ForcedLabourTests
