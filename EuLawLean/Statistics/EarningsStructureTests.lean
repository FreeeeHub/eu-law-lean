import EuLawLean.Statistics.EarningsStructure

/-! Tests for Regulation (EC) No 2744/95 on the structure and distribution of earnings. -/

namespace EuLaw.Statistics.EarningsStructure

open EuLaw.Time

-- Arts. 2 to 4: reference period, scope and units.
#guard referenceYear == 1995
#guard validMonth 1 == true
#guard validMonth 12 == true
#guard validMonth 13 == false
#guard naceSections.length == 9
#guard sectionCovered "D" == true
#guard sectionCovered "A" == false
#guard localUnitCovered 10 == true
#guard localUnitCovered 9 == false

-- Arts. 6 and 7: survey and representativeness.
#guard trailerAllowed true == true
#guard withinPrecision 300 == true
#guard withinPrecision 301 == false

-- Arts. 8 and 9: processing and forwarding.
#guard comparable true == true
#guard forwardingMonths == 18
#guard confidentialForwarded true == true

-- Arts. 10 to 12: committee and entry into force.
#guard voteCount 10 3 == 10
#guard immediate true == true
#guard informsCouncil true == true

end EuLaw.Statistics.EarningsStructure
