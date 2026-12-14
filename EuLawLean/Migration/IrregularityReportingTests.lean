import EuLawLean.Migration.IrregularityReporting

/-! Tests for Commission Implementing Regulation (EU) 2015/1977. -/

namespace EuLaw.Migration.IrregularityReporting

open EuLaw.Time

-- Art. 2: quarterly deadline and immediate report.
#guard initialDeadline [] ⟨2026, 1, 31⟩ == (⟨2026, 3, 31⟩ : Date).toDays
#guard immediateReport true == true
#guard immediateReport false == false

-- Art. 3: electronic IMS reporting.
#guard reportingMeans true true == true
#guard reportingMeans false true == false
#guard reportingMeans true false == false

-- Art. 4: euro and conversion.
#guard inEuro "EUR" == true
#guard inEuro "CHF" == false
#guard conversionRate false 10 11 == 11
#guard conversionRate true 10 11 == 10

-- Art. 5: entry into force.
#guard published == (⟨2015, 11, 10⟩ : Date)
#guard entryIntoForce == (⟨2015, 11, 11⟩ : Date)

end EuLaw.Migration.IrregularityReporting
