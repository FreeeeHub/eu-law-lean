import EuLawLean.Migration.EntryExitProgressive

/-! Tests for Regulation (EU) 2025/1534 on the progressive start of the Entry/Exit System. -/

namespace EuLaw.Migration.EntryExitProgressive

open EuLaw.Time

-- Arts. 2 and 3: 180 days, plan dates.
#guard progressiveDays == 180
#guard euLisaPlanDate == (⟨2025, 8, 25⟩ : Date)
#guard nationalPlanDate == (⟨2025, 9, 24⟩ : Date)
#guard monthlyReportStartDay == 30

-- Art. 4: the shares by day.
#guard requiredShare 0 == 0
#guard requiredShare 29 == 0
#guard requiredShare 30 == 10
#guard requiredShare 89 == 10
#guard requiredShare 90 == 35
#guard requiredShare 149 == 35
#guard requiredShare 150 == 50
#guard requiredShare 169 == 50
#guard requiredShare 170 == 100
#guard requiredShare 180 == 100

-- Art. 4: biometrics.
#guard decide (biometricsOptional 60) == true
#guard decide (biometricsOptional 61) == false
#guard decide (biometricsHalfRequired 90) == true
#guard decide (biometricsHalfRequired 89) == false
#guard decide (biometricsAllRequired 150) == true
#guard decide (biometricsAllRequired 149) == false

-- Art. 7: suspension.
#guard suspensionData false == .allExceptBiometrics
#guard suspensionData true == .none
#guard suspensionNoticeHours == 6
#guard maxPartialSuspensionHours == 6
#guard extensionApplies 79 == true
#guard extensionApplies 80 == false
#guard postProgressivePeriod 79 == 150
#guard postProgressivePeriod 80 == 90
#guard statisticsDay == 10
#guard commissionInfoDay == 30

-- Art. 8: entry into force and sunsets.
#guard published == (⟨2025, 7, 23⟩ : Date)
#guard entryIntoForce == (⟨2025, 7, 26⟩ : Date)
#guard art3AppliesFrom == entryIntoForce
def start : Date := ⟨2026, 1, 1⟩

#guard ceaseDate start == (⟨2026, 6, 30⟩ : Date)
#guard sunset210 start == (⟨2026, 7, 30⟩ : Date)
#guard sunset330 start == (⟨2026, 11, 27⟩ : Date)
#guard sunset360 start == (⟨2026, 12, 27⟩ : Date)
#guard sunsetLong start == (⟨2031, 6, 30⟩ : Date)

end EuLaw.Migration.EntryExitProgressive
