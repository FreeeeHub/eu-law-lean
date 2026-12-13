import EuLawLean.Institutions.InsuranceCommittee

/-! Tests for Directive 91/675/EEC on the European Insurance and Occupational Pensions
Committee, consolidated 20 March 2008. -/

namespace EuLaw.Institutions.InsuranceCommittee

-- Art. 1: the Commission assists and provides the secretariat; EIOPA observes.
#guard setupLawful ⟨true, true, 0, true⟩ == true
#guard setupLawful ⟨false, true, 0, true⟩ == false
#guard setupLawful ⟨true, false, 0, true⟩ == false
#guard setupLawful ⟨true, true, 0, false⟩ == false
#guard setupLawful ⟨true, true, 0, true⟩ == setupLawful ⟨true, true, 5, true⟩

-- Arts. 2 and 2a: the procedure references and the three-month period.
#guard procedureFor .art2 == .regulatoryWithScrutiny
#guard procedureFor .art2a == .advisory
#guard advisoryPeriodMonths == 3

-- Art. 5: addressees.
#guard addressed "Member States" == true
#guard addressed "Third countries" == false

end EuLaw.Institutions.InsuranceCommittee
