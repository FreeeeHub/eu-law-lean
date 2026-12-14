import EuLawLean.Migration.ResettlementFramework

/-! Tests for Regulation (EU) 2024/1350 on the Union Resettlement and Humanitarian Admission
Framework. -/

namespace EuLaw.Migration.ResettlementFramework

open EuLaw.Time

-- Art. 5: eligibility.
#guard eligible true true == true
#guard eligible false true == false
#guard eligible true false == false
#guard vulnerableGroups.length == 7
#guard vulnerableGroups.contains .minors == true
#guard familyEligible true == true
#guard familyEligible false == false

-- Art. 6: refusal grounds.
#guard refusalMandatory [.seriousCrime] == true
#guard refusalMandatory [] == false
#guard refusalOptional [.noConsent] == true
#guard refusalOptional [] == false
#guard refused true true false == true
#guard refused true false true == true
#guard refused true false false == false
#guard refused false false false == true

-- Art. 7: consent.
#guard implicitWithdrawal true true false false == true
#guard implicitWithdrawal true false false false == false
#guard implicitWithdrawal true true true false == false
#guard implicitWithdrawal true true false true == false
#guard consentHolds true false == true
#guard consentHolds true true == false
#guard consentHolds false false == false

-- Art. 8: the 60 % resettlement floor.
#guard resettlementAtLeast60 100 60 == true
#guard resettlementAtLeast60 100 59 == false
#guard resettlementAtLeast60 50 30 == true

-- Arts. 15 and 16: dates.
#guard reportDate == (⟨2028, 6, 12⟩ : Date)
#guard reviewDate == (⟨2030, 6, 12⟩ : Date)
#guard published == (⟨2024, 5, 22⟩ : Date)
#guard entryIntoForce == (⟨2024, 6, 11⟩ : Date)
#guard art9_24Date == (⟨2026, 6, 12⟩ : Date)

end EuLaw.Migration.ResettlementFramework
