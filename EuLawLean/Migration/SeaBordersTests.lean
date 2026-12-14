import EuLawLean.Migration.SeaBorders

/-! Tests for Regulation (EU) No 656/2014 on surveillance of the external sea borders. -/

namespace EuLaw.Migration.SeaBorders

open EuLaw.Time

-- Art. 1: scope.
#guard inScope true true == true
#guard inScope true false == false
#guard inScope false true == false

-- Art. 2(12): place of safety.
def safePlace : PlaceOfSafety := ⟨true, true, true, true⟩

#guard isPlaceOfSafety safePlace == true
#guard isPlaceOfSafety { safePlace with safetyOfLife := false } == false
#guard isPlaceOfSafety { safePlace with nonRefoulement := false } == false

-- Art. 4: protection and non-refoulement.
def protection : ProtectionCase := ⟨false, false, true, true, true, true⟩

#guard mayDisembarkThirdCountry protection == true
#guard mayDisembarkThirdCountry { protection with seriousRisk := true } == false
#guard mayDisembarkThirdCountry { protection with awareOfPractices := true } == false
#guard mayDisembarkThirdCountry { protection with identified := false } == false
#guard mayDisembarkThirdCountry { protection with informed := false } == false
#guard mayDisembarkThirdCountry { protection with opportunityExpressed := false } == false
#guard vulnerabilities.length == 7
#guard vulnerabilities.contains .unaccompaniedMinors == true
#guard needAddressed true true == true
#guard needAddressed true false == false
#guard needAddressed false false == true
#guard mayExchangePersonalData false == true
#guard mayExchangePersonalData true == false

-- Art. 10: disembarkation.
#guard disembarkation .territorialSea false false false == .coastalMemberState
#guard disembarkation .contiguousZone false false false == .coastalMemberState
#guard disembarkation .highSeas true false false == .thirdCountryOfDeparture
#guard disembarkation .highSeas false false false == .hostMemberState
#guard disembarkation .searchAndRescue false true false == .placeOfSafety
#guard disembarkation .searchAndRescue false false false == .hostMemberState
#guard disembarkation .searchAndRescue false false true == .undetermined

-- Arts. 13 to 15: dates.
#guard reportDate == (⟨2015, 7, 18⟩ : Date)
#guard published == (⟨2014, 6, 27⟩ : Date)
#guard entryIntoForce == (⟨2014, 7, 17⟩ : Date)
#guard oldDecisionApplies false == true
#guard oldDecisionApplies true == false

end EuLaw.Migration.SeaBorders
