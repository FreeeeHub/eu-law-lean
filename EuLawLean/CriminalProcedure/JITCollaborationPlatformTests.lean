import EuLawLean.CriminalProcedure.JITCollaborationPlatform

/-! Tests for Regulation (EU) 2023/969 on the JITs collaboration platform. -/

namespace EuLaw.CriminalProcedure.JITCollaborationPlatform

open EuLaw.Time

-- Art. 2: scope.
#guard inScope true false == true
#guard inScope true true == false
#guard inScope false false == false

-- Arts. 4 and 5: architecture and purposes.
#guard architecture.length == 3
#guard architecture.contains .communicationSoftware == true
#guard purposes.length == 5
#guard purposes.contains .traceability == true

-- Arts. 21 and 22: retention.
#guard operationalRetentionDays == 28
#guard operationalErased false 28 == true
#guard operationalErased false 27 == false
#guard operationalErased true 0 == true
#guard nonOperationalRetentionMonths == 60
#guard nonOperationalErased false 60 == true
#guard nonOperationalErased false 59 == false
#guard nonOperationalErased true 0 == true

-- Art. 28: start of operations.
#guard startOperationsDeadline == (⟨2025, 12, 7⟩ : Date)
#guard startDate ⟨2025, 1, 1⟩ == (⟨2025, 1, 1⟩ : Date)
#guard startDate ⟨2026, 1, 1⟩ == (⟨2025, 12, 7⟩ : Date)
#guard mayStart true true == true
#guard mayStart true false == false
#guard mayStart false true == false

-- Art. 31: entry into force.
#guard published == (⟨2023, 5, 17⟩ : Date)
#guard entryIntoForce == (⟨2023, 6, 6⟩ : Date)

end EuLaw.CriminalProcedure.JITCollaborationPlatform
