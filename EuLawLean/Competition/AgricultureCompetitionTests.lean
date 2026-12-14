import EuLawLean.Competition.AgricultureCompetition

/-! Tests for Regulation (EC) No 1184/2006 on competition in agriculture. -/

namespace EuLaw.Competition.AgricultureCompetition

open EuLaw.Time

-- Arts. 1 and 1a: scope.
#guard covered true == false
#guard covered false == true
#guard competitionApplies true == false

-- Art. 2(1): exemptions.
#guard conditionsMet false true == true
#guard conditionsMet false false == false
#guard noPriceObligation true == false
#guard noPriceObligation false == true
#guard exemptionHolds true true false == true
#guard exemptionHolds true true true == false

-- Art. 2(2) and (3): Commission power and publication.
#guard mayDetermine "Commission" == true
#guard mayDetermine "Member State" == false
#guard publish true == true

-- Arts. 3 and 4: State aid and repeal.
#guard stateAidApplies "x" == true
#guard repealedRegulation == "26"
#guard correlationTable == true

end EuLaw.Competition.AgricultureCompetition
