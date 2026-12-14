import EuLawLean.Statistics.PopulationHousingCensus

/-! Tests for Regulation (EC) No 763/2008 on population and housing censuses. -/

namespace EuLaw.Statistics.PopulationHousingCensus

open EuLaw.Time

-- Arts. 1, 2 and 5: reference years and units.
#guard censusPeriodYears == 10
#guard referenceYear 0 == 2011
#guard referenceYear 1 == 2021
#guard countedAt true == true
#guard housingLevels.length == 3

-- Art. 4: data sources.
#guard dataSources.length == 6
#guard dataSources.contains "register-based census" == true

-- Art. 5: transmission.
#guard transmissionMonths == 27
#guard onRelease true == true

-- Arts. 6, 8 and 9: quality, committee and entry into force.
#guard qualityDimensions.length == 4
#guard dimensionMet true == true

end EuLaw.Statistics.PopulationHousingCensus
