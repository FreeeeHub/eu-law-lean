import EuLawLean.Health.CrisisCountermeasures

/-! Tests for Regulation (EU) 2022/2372 on the emergency framework for medical
    countermeasures. -/

namespace EuLaw.Health.CrisisCountermeasures

open EuLaw.Time

-- Art. 3: activation and its six-month limit.
#guard activated true true true true == true
#guard activated false true true true == false
#guard activated true true false true == false
#guard withinActivation 6 == true
#guard withinActivation 7 == false

-- Art. 4: report, prolongation, expiry and deactivation.
#guard reportWeeksBeforeExpiry == 3
#guard reportDaysBeforeExpiry == 21
#guard prolongationMonths == 6
#guard measuresApply true == true
#guard active false == false

-- Arts. 5 and 6: the Board and interests.
#guard boardValid 27 ⟨true, 27⟩ == true
#guard boardValid 27 ⟨true, 26⟩ == false
#guard boardValid 27 ⟨false, 27⟩ == false
#guard mayTakePart true == false
#guard mayTakePart false == true

-- Art. 8: opt-out and support.
#guard optOutPossible 4 == false
#guard optOutPossible 5 == true
#guard enoughSupport 3 3 == true
#guard enoughSupport 2 3 == false

-- Arts. 7, 9 to 15: advice, inventories, research, funding, data and committee.
#guard listDrawn true == true
#guard inventoryExtended true == true
#guard researchActivated true == true
#guard emergencyFunding true == true
#guard dataProtectionMaintained false == true
#guard examinationArticle == 5
#guard adoptsWithoutOpinion true == true
#guard adoptsWithoutOpinion false == false

-- Arts. 16 and 17: review and entry into force.
#guard reviewLimit == ⟨2024, 12, 31⟩
#guard (entryDate ⟨2022, 12, 6⟩).toDays == (⟨2022, 12, 6⟩ : Date).toDays + 20

end EuLaw.Health.CrisisCountermeasures
