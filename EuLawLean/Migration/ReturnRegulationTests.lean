import EuLawLean.Migration.ReturnRegulation

/-! Tests for Regulation (EU) 2026/2280 on the common system for return. -/

namespace EuLaw.Migration.ReturnRegulation

open EuLaw.Time

-- Art. 29: grounds and decision.
#guard detentionGrounds.length == 6
#guard detentionGrounds.contains .riskAbsconding == true
#guard detentionAllowed [] == false
#guard detentionAllowed [.securityRisk] == true
#guard decisionLawful true true true true == true
#guard decisionLawful true true true false == false
#guard vulnerabilityConsidered true true == true
#guard vulnerabilityConsidered true false == false
#guard vulnerabilityConsidered false false == true

-- Art. 30: periods.
#guard maxDetentionMonths == 12
#guard maxExtendedMonths == 24
#guard maxAdditionalMonths == 6
#guard maxExtendedMonths + maxAdditionalMonths == 30
#guard mustRelease false == true
#guard mustRelease true == false
#guard additionalDetention true true == true
#guard additionalDetention false true == false
#guard changedCircumstances.length == 3

-- Art. 50: entry into force and application.
#guard published == (⟨2026, 10, 15⟩ : Date)
#guard entryIntoForce == (⟨2026, 10, 16⟩ : Date)
#guard firstApplicationDate == (⟨2026, 10, 16⟩ : Date)
#guard fullApplicationDate == (⟨2027, 10, 17⟩ : Date)

end EuLaw.Migration.ReturnRegulation
