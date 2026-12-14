import EuLawLean.Regional.SFC2014

/-! Tests for Implementing Regulation (EU) No 184/2014 on the electronic data exchange system. -/

namespace EuLaw.Regional.SFC2014

open EuLaw.Time

-- Arts. 1 and 2: establishment and content.
#guard established true == true
#guard usesSystem "managing authority" == true
#guard containsAtLeast 10 10 == true
#guard containsAtLeast 9 10 == false

-- Art. 3: separation of tasks.
#guard separationOfTasks true == false
#guard separationOfTasks false == true
#guard responsibleAuthority "certifying authority" == true

-- Art. 4: characteristics.
#guard complete ⟨true, true, true⟩ == true
#guard complete ⟨true, true, false⟩ == false

-- Art. 5: transmission.
#guard accessible true false == true
#guard accessible false true == true
#guard accessible false false == false

-- Art. 6: security.
#guard securityPolicy true == true
#guard officerDesignated 1 == true
#guard officerDesignated 0 == false

-- Arts. 7 and 8: Annex and entry into force.
#guard annexNomenclature == true
#guard (entryDate ⟨2014, 2, 28⟩).toDays == (⟨2014, 2, 28⟩ : Date).toDays + 1

end EuLaw.Regional.SFC2014
