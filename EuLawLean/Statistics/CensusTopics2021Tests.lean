import EuLawLean.Statistics.CensusTopics2021

/-! Tests for Commission Implementing Regulation (EU) 2017/543 on the 2021 census technical
specifications. -/

namespace EuLaw.Statistics.CensusTopics2021

open EuLaw.Time

-- Annex: place of usual residence.
#guard usualResidence .multipleResidences == .majorityResidence
#guard usualResidence .weeklyCommuter == .familyHome
#guard usualResidence .schoolPupil == .familyHome
#guard usualResidence .tertiaryStudent == .termTimeAddress
#guard usualResidence .institutionResident == .institution
#guard usualResidence .military == .dailyRestPlace
#guard usualResidence .homeless == .placeOfEnumeration
#guard institutionCounts 11 == false
#guard institutionCounts 12 == true

-- Annex: four breakdown levels.
#guard breakdownLevels.length == 4
#guard breakdownLevels.contains .national == true

-- Arts. 1 and 2: dates.
#guard published == (⟨2017, 3, 23⟩ : Date)
#guard entryIntoForce == (⟨2017, 4, 12⟩ : Date)
#guard referenceYearStart == (⟨2021, 1, 1⟩ : Date)

end EuLaw.Statistics.CensusTopics2021
