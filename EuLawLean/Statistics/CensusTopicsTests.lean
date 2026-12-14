import EuLawLean.Statistics.CensusTopics

/-! Tests for Commission Regulation (EC) No 1201/2009 on census technical specifications. -/

namespace EuLaw.Statistics.CensusTopics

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
#guard institutionCounts 24 == true

-- Annex: the three breakdown levels.
#guard breakdownLevels.length == 3
#guard breakdownLevels.contains .high == true

-- Arts. 1 and 2: dates.
#guard published == (⟨2009, 12, 15⟩ : Date)
#guard entryIntoForce == (⟨2010, 1, 4⟩ : Date)
#guard referenceYearStart == (⟨2011, 1, 1⟩ : Date)

end EuLaw.Statistics.CensusTopics
