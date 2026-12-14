import EuLawLean.Migration.TravelDocumentReturn

/-! Tests for Regulation (EU) 2016/1953 on the European travel document for return. -/

namespace EuLaw.Migration.TravelDocumentReturn

open EuLaw.Time

-- Art. 3(1): four information groups.
#guard requiredFields.length == 4
#guard requiredFields.contains .personalData == true
#guard requiredFields.contains .photograph == true
#guard requiredFields.contains .issueData == true
#guard requiredFields.contains .departureArrival == true

-- Art. 3(2): official language, optional English and French.
#guard languagesProvided true false false == true
#guard languagesProvided true true false == true
#guard languagesProvided false true true == false

-- Art. 3(3): one journey, before arrival.
#guard journeyValid 1 false == true
#guard journeyValid 1 true == false
#guard journeyValid 2 false == false

-- Art. 4(2): specimen to the Commission and the Member States.
#guard specimenForwarded true true == true
#guard specimenForwarded false true == false
#guard specimenForwarded true false == false

-- Art. 5: free of charge.
#guard fee true == 0
#guard fee false == 0

-- Art. 6: delegation and objection.
#guard objectionMonths == 2
#guard extensionMonths == 2
#guard delegatedActInForce false false == true
#guard delegatedActInForce true false == false
#guard delegatedActInForce true true == true

-- Art. 7: repeal.
#guard oldRecommendationApplies false == true
#guard oldRecommendationApplies true == false

-- Arts. 8 and 9: dates.
#guard reviewDate == (⟨2018, 12, 8⟩ : Date)
#guard published == (⟨2016, 11, 17⟩ : Date)
#guard entryIntoForce == (⟨2016, 12, 7⟩ : Date)
#guard delegationFrom == entryIntoForce

end EuLaw.Migration.TravelDocumentReturn
