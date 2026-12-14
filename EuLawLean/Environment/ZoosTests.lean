import EuLawLean.Environment.Zoos

/-! Tests for Directive 1999/22/EC on the keeping of wild animals in zoos. -/

namespace EuLaw.Environment.Zoos

open EuLaw.Time

-- Art. 2: definition and exemption.
#guard isZoo ⟨true, true, 7, .other⟩ == true
#guard isZoo ⟨true, true, 6, .other⟩ == false
#guard isZoo ⟨true, true, 365, .circus⟩ == false
#guard isZoo ⟨true, true, 365, .petShop⟩ == false
#guard isZoo ⟨false, true, 365, .other⟩ == false
#guard mayExempt true true == true
#guard mayExempt false true == false

-- Art. 3: the conservation measures.
#guard implements ⟨true, true, true, true, true⟩ == true
#guard implements ⟨true, true, true, true, false⟩ == false

-- Art. 4: licensing, inspection and enforcement.
#guard licenceYears == 4
#guard mayOpenNewZoo true == true
#guard mayOpenNewZoo false == false
#guard inspectionRequired true == true
#guard enforcement true true == true
#guard enforcement true false == false
#guard complianceYears == 2
#guard withdrawAfterPeriod true == false
#guard withdrawAfterPeriod false == true

-- Art. 5 and Art. 6.
#guard mayReplaceLicensing true == true
#guard mayReplaceLicensing false == false
#guard animalWelfareOnClosure true == true
#guard animalWelfareOnClosure false == false

-- Art. 7 and Art. 8.
#guard authorityDesignated true == true
#guard validPenalty ⟨true, true, true⟩ == true
#guard validPenalty ⟨true, false, true⟩ == false
#guard validPenalty ⟨true, true, false⟩ == false

-- Arts. 9 to 11.
#guard transpositionLimit == ⟨2002, 4, 9⟩
#guard communicateProvisions true == true
#guard entryOnPublication ⟨1999, 4, 9⟩ == ⟨1999, 4, 9⟩
#guard addressed "Member States" == true
#guard addressed "Third countries" == false

end EuLaw.Environment.Zoos
