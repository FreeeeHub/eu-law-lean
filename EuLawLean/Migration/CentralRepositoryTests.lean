import EuLawLean.Migration.CentralRepository

/-! Tests for Commission Delegated Regulation (EU) 2021/2223, consolidated 12 March 2026. -/

namespace EuLaw.Migration.CentralRepository

open EuLaw.Time

-- Art. 1: critical identity data.
#guard criticalIdentityData.length == 6
#guard criticalIdentityData.contains .biometric == true
#guard criticalIdentityData.contains .email == true

-- Arts. 2, 4 and 5: storage and anonymisation.
#guard canRetrieveIdentityFile true == false
#guard extractionAllowed true == true
#guard extractionAllowed false == false
#guard extractionFrequencyDays == 1
#guard mayStore true == true
#guard mayStore false == false
#guard reversible true == false

-- Art. 6: access principles and logs.
#guard accessPrinciples.length == 3
#guard accessPrinciples.contains .leastPrivilege == true
#guard logRetentionMonths == 12

-- Arts. 7 and 8: purpose, traceability, processor.
#guard purposeAllowed true false == true
#guard purposeAllowed false true == true
#guard purposeAllowed false false == false
#guard changeTraceable true == true
#guard changeTraceable false == false
#guard dataProcessor true == true

-- Art. 9: entry into force.
#guard published == (⟨2021, 12, 15⟩ : Date)
#guard entryIntoForce == (⟨2022, 1, 4⟩ : Date)

end EuLaw.Migration.CentralRepository
