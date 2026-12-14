import EuLawLean.Security.InternalSecurityFund

/-! Tests for Regulation (EU) No 513/2014 on the Internal Security Fund, police cooperation. -/

namespace EuLaw.Security.InternalSecurityFund

open EuLaw.Time

-- Art. 1: period and no double funding.
#guard programmeStart == (⟨2014, 1, 1⟩ : Date)
#guard programmeEnd == (⟨2020, 12, 31⟩ : Date)
#guard noDoubleFunding false == true
#guard noDoubleFunding true == false

-- Art. 3: objectives and fundamental rights.
#guard specificObjectives.length == 2
#guard operationalObjectives.length == 7
#guard operationalObjectives.contains .victims == true
#guard fundamentalRightsRespected true true true == true
#guard fundamentalRightsRespected true false true == false
#guard vulnerableAttention true true true == true
#guard vulnerableAttention true true false == false
#guard vulnerableAttention false true false == true

-- Art. 5: resources and minimum shares.
#guard totalResources == 1004
#guard nationalProgrammesAmount == 662
#guard unionActionsAmount == 342
#guard nationalProgrammesAmount + unionActionsAmount == totalResources
#guard allocationLawful 20 10 false == true
#guard allocationLawful 19 10 false == false
#guard allocationLawful 20 9 false == false
#guard allocationLawful 19 9 true == true
#guard allocationLawful 30 20 false == true

-- Arts. 12 to 16: application and dates.
#guard horizontalRegulationApplies true == true
#guard oldDecisionApplies false == true
#guard oldDecisionApplies true == false
#guard decommitmentDate == (⟨2017, 12, 31⟩ : Date)
#guard exPostEvaluationDate == (⟨2015, 12, 31⟩ : Date)
#guard reviewDate == (⟨2020, 6, 30⟩ : Date)
#guard published == (⟨2014, 5, 20⟩ : Date)
#guard entryIntoForce == (⟨2014, 5, 21⟩ : Date)

end EuLaw.Security.InternalSecurityFund
