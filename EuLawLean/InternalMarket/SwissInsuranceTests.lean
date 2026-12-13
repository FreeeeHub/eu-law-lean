import EuLawLean.InternalMarket.SwissInsurance

/-! Tests for Regulation (EEC) No 2155/91 on the EEC-Switzerland insurance agreement. -/

namespace EuLaw.InternalMarket.SwissInsurance

open EuLaw.Time

-- Art. 1: the Commission represents the Community, with Member State assistance.
#guard represented ⟨true, 3⟩ == true
#guard represented ⟨true, 0⟩ == true
#guard represented ⟨false, 27⟩ == false

-- Art. 2: qualified majority.
#guard councilAdopts .qualifiedMajority == true
#guard councilAdopts .unanimity == false
#guard councilAdopts .simpleMajority == false

-- Art. 3: publication on 27 July 1991, entry into force the next day.
#guard published == (⟨1991, 7, 27⟩ : Date)
#guard entryIntoForce == (⟨1991, 7, 28⟩ : Date)
#guard directlyApplicable "France" == true
#guard directlyApplicable "Switzerland" == true

end EuLaw.InternalMarket.SwissInsurance
