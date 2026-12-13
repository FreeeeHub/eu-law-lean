import EuLawLean.Company.MultipleVoteShares

/-! Tests for Directive (EU) 2024/2810 on multiple-vote share structures. -/

namespace EuLaw.Company.MultipleVoteShares

open EuLaw.Time

-- Arts. 1 and 2: scope and MVS structure.
#guard inScope true false false == true
#guard inScope true true false == false
#guard inScope true false true == false
#guard inScope false false false == false
#guard identificationDutyApplies true true == true
#guard identificationDutyApplies true false == false
#guard mvsStructure [] == false
#guard mvsStructure [5] == false
#guard mvsStructure [5, 5] == false
#guard mvsStructure [5, 10] == true
#guard mvsStructure [10, 5] == true
#guard mvsStructure [1, 1, 1] == false
#guard mvsStructure [1, 2, 3] == true

-- Art. 3: adoption.
def adoption : Adoption := ⟨false, true, true, true, true, false⟩

#guard adoptionLawful adoption == true
#guard adoptionLawful { adoption with alreadyListed := true } == false
#guard adoptionLawful { adoption with generalMeeting := false } == false
#guard adoptionLawful { adoption with qualifiedMajority := false } == false
#guard adoptionLawful { adoption with separateClassVote := false } == false
#guard adoptionLawful { adoption with affectedClass := false, separateClassVote := false } == true
#guard adoptionLawful { adoption with enhancedEconomicRightsRequired := true } == false
#guard admissionRefused true true == false
#guard admissionRefused true false == true
#guard admissionRefused false true == false
#guard enhancedVotesEffective false true == false
#guard enhancedVotesEffective false false == true
#guard enhancedVotesEffective true true == true

-- Art. 4: safeguards.
#guard impactLimited [] == false
#guard impactLimited [.maxRatio] == true
#guard safeguardsAdequate ⟨true, true, [.enhancedMajority]⟩ == true
#guard safeguardsAdequate ⟨true, true, []⟩ == false
#guard safeguardsAdequate ⟨true, false, [.maxRatio]⟩ == false
#guard safeguardsAdequate ⟨false, true, [.separateClassVote]⟩ == false
#guard enhancedVotesEnd none true == false
#guard enhancedVotesEnd (some .timeBased) true == true
#guard enhancedVotesEnd (some .eventBased) false == false

-- Art. 5: transparency.
#guard identityRequired 0 == false
#guard identityRequired 500 == false
#guard identityRequired 501 == true
#guard identityRequired 1000 == true
def smeDisclosure : DisclosureCase := ⟨true, true, true, false⟩

#guard prospectusDisclosure smeDisclosure == true
#guard prospectusDisclosure { smeDisclosure with prospectusPublished := false } == false
#guard annualReportDisclosure smeDisclosure == false
#guard annualReportDisclosure { smeDisclosure with changed := true } == true
#guard annualReportDisclosure { smeDisclosure with smeGrowthMarket := false } == false
#guard annualReportDisclosure
  { smeDisclosure with smeGrowthMarket := false, previouslyPublished := false } == true
#guard sharesIdentified true true == true
#guard sharesIdentified true false == false
#guard sharesIdentified false true == false

-- Arts. 6 to 9: dates and addressees.
#guard esmaRtsDate == (⟨2025, 12, 5⟩ : Date)
#guard admissionCutoff == (⟨2026, 12, 4⟩ : Date)
#guard transpositionDate == (⟨2026, 12, 5⟩ : Date)
#guard memberStateInfoDate == (⟨2027, 12, 5⟩ : Date)
#guard commissionReportDate == (⟨2028, 12, 5⟩ : Date)
#guard published == (⟨2024, 11, 14⟩ : Date)
#guard entryIntoForce == (⟨2024, 12, 4⟩ : Date)
#guard addressed "Member States" == true
#guard addressed "Third countries" == false

end EuLaw.Company.MultipleVoteShares
