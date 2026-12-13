import EuLawLean.Programmes.ISF

/-!
# Tests: Internal Security Fund, Regulation (EU) 2021/1149
-/

namespace EuLaw.Programmes.ISF.Tests

open EuLaw.Time EuLaw.Programmes EuLaw.Programmes.ISF
open EuLaw.Institutions (MemberState)

/-! ## Dates and participation (Arts. 1, 35, recitals 66 and 67) -/

#guard entryIntoForce == ⟨2021, 7, 15⟩
#guard inPeriod ⟨2021, 1, 1⟩ && inPeriod ⟨2027, 12, 31⟩
#guard !inPeriod ⟨2028, 1, 1⟩ && !inPeriod ⟨2020, 12, 31⟩
#guard !participates .denmark && participates .ireland
#guard participants.length == 26

/-! ## Scope (Art. 5) -/

#guard eligible [] false
#guard !eligible [.publicOrder] false
#guard eligible [.publicOrder] true
#guard !eligible [.publicOrder, .coerciveEquipment] true
#guard !eligible [.flashMoneyOutsideEmpact] true
#guard complementaryUseOk 100 30 && !complementaryUseOk 100 31

/-! ## Budget (Arts. 7, 8 and 10) -/

#guard envelope == 193100000000
#guard programmesAmount + thematicAmount == envelope
#guard annexIAmount + midTermAmount == programmesAmount
#guard technicalAssistanceOk 1622040000 && !technicalAssistanceOk 1622040001
#guard transferInOk .erdf 1000 50 && !transferInOk .erdf 1000 51
#guard thematicAfterMidTerm 20000000000 == 60400000000
#guard thematicAfterMidTerm midTermAmount == thematicAmount
#guard selectable false && !selectable true

/-! ## Pre-financing and co-financing (Arts. 11 and 12, Annex IV) -/

#guard cumulativePrefinancingBp 2021 2021 == 400
#guard cumulativePrefinancingBp 2022 2022 == 700
#guard cumulativePrefinancingBp 2021 2026 == 2700
#guard maxRateBp .standard == 7500
#guard maxRateBp .specificAction == 9000 && maxRateBp .annexIV == 9000
#guard maxRateBp .operatingSupport == 10000 && maxRateBp .emergency == 10000
#guard maxRateBp .memberStateTA == 10000
#guard contributionOk .standard .total 60 40 75 && !contributionOk .standard .total 60 40 76
#guard !contributionOk .standard .publicOnly 60 40 75
#guard projectRateBp (some .cybercrime) == 9000 && projectRateBp none == 7500

/-! ## Programmes (Art. 13) -/

#guard objectiveSharesOk 1000 100 100 false false
#guard !objectiveSharesOk 1000 99 300 false false
#guard objectiveSharesOk 1000 50 300 true false
#guard !objectiveSharesOk 1000 300 50 true false
#guard equipmentOk 100 35 false && !equipmentOk 100 36 false && equipmentOk 100 60 true

/-! ## Mid-term review (Art. 14) -/

#guard midTermEffective == ⟨2025, 1, 1⟩
#guard midTermEligible 100 95 && !midTermEligible 100 90
#guard referenceYear false == 2019 && referenceYear true == 2023

/-! ## Specific actions, operating support (Arts. 15, 16, Annex VII) -/

#guard specificFundingReuseOk false false && !specificFundingReuseOk true false
#guard operatingSupportOk 100 20 && !operatingSupportOk 100 21
#guard opCostEligible .information .ictMaintenance false
#guard !opCostEligible .cooperation .ictMaintenance false
#guard opCostEligible .capabilities .equipmentMaintenance false
#guard opCostEligible .cooperation .staff false && !opCostEligible .cooperation .staff true
#guard !opCostEligible .information .other false

/-! ## International organisations, entities (Arts. 17 and 19) -/

#guard !verificationsRequired ⟨true, true, false⟩
#guard verificationsRequired ⟨true, false, false⟩ && verificationsRequired ⟨true, true, true⟩
#guard ioAccountsDeadline 2026 == ⟨2026, 10, 15⟩
#guard entityEligible .memberState none
#guard entityEligible .listedThirdCountry (some ⟨2, 1⟩)
#guard !entityEligible .listedThirdCountry (some ⟨2, 0⟩) && !entityEligible .listedThirdCountry none
#guard !entityEligible .naturalPerson none

/-! ## Emergency assistance (Arts. 22, 25 and 26) -/

#guard commissionTARateBp == 10000 && emergencyPrefinancingBp == 9500
#guard emergencyCostEligibleInTime ⟨2021, 1, 1⟩ ⟨2021, 3, 1⟩
#guard !emergencyCostEligibleInTime ⟨2020, 12, 31⟩ ⟨2021, 3, 1⟩
-- 18 months from 31 August 2025 end on 28 February 2027.
#guard emergencyDecisionInForce ⟨2025, 8, 31⟩ ⟨2027, 2, 28⟩
#guard !emergencyDecisionInForce ⟨2025, 8, 31⟩ ⟨2027, 3, 1⟩

/-! ## Reporting and acts (Arts. 27, 29, 30, 32 to 34) -/

#guard milestoneAndTargetYears == (2024, 2029)
#guard midTermEvaluationDeadline == ⟨2024, 12, 31⟩
#guard aprDeadline 2023 == some ⟨2023, 2, 15⟩ && aprDeadline 2031 == some ⟨2031, 2, 15⟩
#guard aprDeadline 2022 == none && aprDeadline 2032 == none
-- Report received Friday 13 February 2026: observations up to Monday 13 April 2026.
#guard !deemedAccepted [] ⟨2026, 2, 13⟩ (some ⟨2026, 4, 13⟩)
#guard deemedAccepted [] ⟨2026, 2, 13⟩ (some ⟨2026, 4, 14⟩)
#guard deemedAccepted [] ⟨2026, 2, 13⟩ none
#guard delegationEnd == ⟨2027, 12, 31⟩
-- Notified 10 March 2026: two months end on Sunday 10 May, moved to Monday 11 May.
#guard Date.ofDays (objectionEnd [] ⟨2026, 3, 10⟩ false) == ⟨2026, 5, 11⟩
#guard !mayAdoptWithoutOpinion .examination && mayAdoptWithoutOpinion .advisory
#guard phasedMayContinue ⟨true, 50000001, true, true, true, true⟩
#guard !phasedMayContinue ⟨true, 50000000, true, true, true, true⟩
#guard !phasedMayContinue ⟨false, 90000000, true, true, true, true⟩

/-! ## Allocation key (Annex I) -/

/-- Annex I point (2): three illustrative Member States (GDP per head in PPS, population,
    territory in km²); `stateB` is twice as rich as `stateA` with the same size. -/
def stateA : Data := ⟨20000, 10000000, 50000⟩

/-- Annex I point (2): see `stateA`. -/
def stateB : Data := ⟨40000, 10000000, 50000⟩

/-- Annex I point (2): see `stateA`. -/
def stateC : Data := ⟨30000, 20000000, 100000⟩

/-- Annex I point (2): the three illustrative Member States. -/
def three : List Data := [stateA, stateB, stateC]

-- On a pot of EUR 10 000: 45 % by inverse GDP, 40 % population, 15 % territory.
#guard criteriaAllocation 1000000 stateA three == 345192
#guard criteriaAllocation 1000000 stateB three == 241346
#guard criteriaAllocation 1000000 stateC three == 413461
#guard criteriaAllocation 1000000 stateA three + criteriaAllocation 1000000 stateB three +
  criteriaAllocation 1000000 stateC three ≤ 1000000
#guard invGdp 0 == 0
#guard remaining 26 == 91900000000
#guard initialAllocation stateA three == 800000000 + criteriaAllocation (remaining 3) stateA three
#guard midTermAllocation stateC three == criteriaAllocation midTermAmount stateC three

end EuLaw.Programmes.ISF.Tests
