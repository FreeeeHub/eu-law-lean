import EuLawLean.InternalMarket.SwissInsuranceImplementation

/-! Tests for Directive 91/371/EEC on the implementation of the EEC-Switzerland insurance
Agreement. -/

namespace EuLaw.InternalMarket.SwissInsuranceImplementation

open EuLaw.Time

-- Art. 1: 24 months from notification.
#guard transpositionMonths == 24
#guard transpositionDeadline [] ⟨2026, 1, 5⟩ == (⟨2028, 1, 5⟩ : Date).toDays

-- Recital: first day of the year after the exchange of instruments.
#guard agreementEntryIntoForce ⟨2025, 6, 10⟩ == (⟨2026, 1, 1⟩ : Date)
#guard agreementEntryIntoForce ⟨2026, 12, 31⟩ == (⟨2027, 1, 1⟩ : Date)

-- Art. 2: the amendments follow the Agreement's entry into force.
#guard amendmentsInForce false == false
#guard amendmentsInForce true == true

-- Art. 3: addressees.
#guard addressed "Member States" == true
#guard addressed "Switzerland" == false

end EuLaw.InternalMarket.SwissInsuranceImplementation
