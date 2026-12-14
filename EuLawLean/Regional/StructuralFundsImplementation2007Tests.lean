import EuLawLean.Regional.StructuralFundsImplementation2007

/-! Tests for Regulation (EC) No 1828/2006 on the implementation of the 2007-2013 Structural
    Funds Regulation. -/

namespace EuLaw.Regional.StructuralFundsImplementation2007

open EuLaw.Time

-- Publicity.
#guard emblemShareBp == 2500
#guard emblemSufficient 2500 == true
#guard emblemSufficient 2499 == false
#guard contactPerson "MA" == true

-- Management and control.
#guard referenceNumber "op" == true
#guard auditTrail 5 5 == true
#guard auditTrail 4 5 == false
#guard descriptionSubmitted true == true
#guard assessed true == true

-- Irregularities.
#guard reportMonths == 2
#guard urgentReport true == true
#guard electronic true == true
#guard reportingThreshold == 10000
#guard belowThreshold 9999 == true
#guard belowThreshold 10000 == false
#guard dataProtected "x" == true
#guard correction 1000 5000 == 500
#guard correction 1000 0 == 0

-- Computer system and eligibility.
#guard systemName == "SFC2007"
#guard operates "MA" == true
#guard transmitted true == true
#guard eligible true == true
#guard inKindEligible true == true
#guard overheadsEligible true == true
#guard depreciationEligible true == true

-- Repeal and entry into force.
#guard repealedRegulations.length == 5
#guard repealedRegulations.contains "1685/2000" == true

end EuLaw.Regional.StructuralFundsImplementation2007
