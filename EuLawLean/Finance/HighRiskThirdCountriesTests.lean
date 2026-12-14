import EuLawLean.Finance.HighRiskThirdCountries

/-! Tests for Commission Delegated Regulation (EU) 2016/1675, consolidated 29 January 2026. -/

namespace EuLaw.Finance.HighRiskThirdCountries

open EuLaw.Time

-- Art. 1 and Annex: the four groups and the sample entries.
#guard listingGroups.length == 4
#guard sampleEntries.length == 4
#guard isHighRisk sampleEntries "Afghanistan" == true
#guard isHighRisk sampleEntries "Iran" == true
#guard isHighRisk sampleEntries "Democratic People's Republic of Korea" == true
#guard isHighRisk sampleEntries "Russian Federation" == true
#guard isHighRisk sampleEntries "Switzerland" == false
#guard requiresEnhancedDueDiligence .politicalCommitment == true
#guard requiresEnhancedDueDiligence .suspendedMembership == true

-- Art. 2: entry into force.
#guard published == (⟨2016, 9, 20⟩ : Date)
#guard entryIntoForce == (⟨2016, 9, 23⟩ : Date)

end EuLaw.Finance.HighRiskThirdCountries
