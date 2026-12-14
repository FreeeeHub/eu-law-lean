import EuLawLean.Energy.ElectricityTransparency

/-! Tests for Regulation (EU) No 543/2013 on the transparency of electricity market data. -/

namespace EuLaw.Energy.ElectricityTransparency

open EuLaw.Time

-- Arts. 3 to 5: platform and submission.
#guard operatedByEntsoE true == true
#guard submitted true == true
#guard manual true == true

-- Arts. 6 to 17: data categories and thresholds.
#guard totalLoad "FR" == true
#guard reportable 100 == true
#guard reportable 99 == false
#guard marginForecast "FR" == true
#guard networkChanges "line" == true
#guard offeredCapacity true == true
#guard useReported true == true
#guard redispatchReported true == true
#guard forecastGeneration 100 == true
#guard actualGeneration 100 == true
#guard actualGeneration 99 == false
#guard balancingInfo "rules" == true

-- Art. 18: liability.
#guard liable false false == false
#guard liable true false == true
#guard liable false true == true

end EuLaw.Energy.ElectricityTransparency
