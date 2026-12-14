import EuLawLean.Migration.ResponsibleAuthorities

/-! Tests for Commission Delegated Regulation (EU) No 1042/2014, consolidated
16 October 2018. -/

namespace EuLaw.Migration.ResponsibleAuthorities

open EuLaw.Time

-- Art. 5: delegation.
#guard delegationElements.length == 6
#guard delegationElements.contains .supervisionMechanism == true
#guard delegationLawful ⟨true, 6, false, false⟩ == true
#guard delegationLawful ⟨true, 6, false, true⟩ == false
#guard delegationLawful ⟨true, 6, true, true⟩ == true
#guard delegationLawful ⟨false, 6, true, false⟩ == false
#guard delegationLawful ⟨true, 5, true, false⟩ == false
#guard communicationDelegable true == false
#guard remainsResponsible true == true

-- Arts. 12 and 13: independence and outsourcing.
#guard functionallyIndependent ⟨false, true⟩ == true
#guard functionallyIndependent ⟨true, true⟩ == false
#guard functionallyIndependent ⟨false, false⟩ == false
#guard mayOutsourceAudit true == true
#guard mayOutsourceAudit false == false
#guard auditAuthorityResponsible true == true

-- Art. 15: entry into force.
#guard published == (⟨2014, 10, 3⟩ : Date)
#guard entryIntoForce == (⟨2014, 10, 4⟩ : Date)

end EuLaw.Migration.ResponsibleAuthorities
