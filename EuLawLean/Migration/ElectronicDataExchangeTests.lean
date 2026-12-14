import EuLawLean.Migration.ElectronicDataExchange

/-! Tests for Commission Implementing Regulation (EU) No 802/2014. -/

namespace EuLaw.Migration.ElectronicDataExchange

open EuLaw.Time

-- Arts. 2 and 3: system and structured data.
#guard systemName == "SFC2014"
#guard structuredPrevails true == true
#guard structuredPrevails false == true

-- Art. 4: separation of tasks and signature.
#guard separationOfTasks 1 2 == true
#guard separationOfTasks 1 1 == false
#guard electronicSignatureRequired false == true

-- Art. 5: six characteristics.
#guard characteristics.length == 6
#guard characteristics.contains .statusTracking == true

-- Art. 6: paper fallback and submission date.
#guard paperAllowed 2 true == true
#guard paperAllowed 1 true == false
#guard paperAllowed 6 false == true
#guard paperAllowed 5 false == false
#guard submissionDate true ⟨2026, 1, 5⟩ ⟨2026, 1, 3⟩ == (⟨2026, 1, 3⟩ : Date)
#guard submissionDate false ⟨2026, 1, 5⟩ ⟨2026, 1, 3⟩ == (⟨2026, 1, 5⟩ : Date)

-- Arts. 7 and 8: security policy and entry into force.
#guard securityPolicyEstablished == true
#guard published == (⟨2014, 7, 25⟩ : Date)
#guard entryIntoForce == (⟨2014, 7, 26⟩ : Date)

end EuLaw.Migration.ElectronicDataExchange
