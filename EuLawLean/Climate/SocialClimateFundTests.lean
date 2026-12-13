import EuLawLean.Climate.SocialClimateFund

/-!
# Tests for Regulation (EU) 2023/955 (Social Climate Fund)

Annex II figures are those of the Regulation. The Plans, submission dates, payment requests and
annual caps below are illustrative, except for the reported Lithuanian Fund contribution
identified in the Art. 14 test.
-/

namespace EuLaw.Climate.SocialClimateFundTests

open EuLaw.Time
open EuLaw.Climate.SocialClimateFund
open EuLaw.Climate.EffortSharing (MemberState)

-- Art. 1 and Art. 29.
#guard inPeriod 2029 == true
#guard inPeriod 2033 == false
#guard inForce == ⟨2023, 6, 5⟩

-- Art. 10(1): the lower ceiling is specific to the Art. 30k energy-price derogation.
#guard maxAmount .base == 65000000000 * 100
#guard maxAmount .postponed == 54600000000 * 100
#guard current == Scenario.base
#guard maxAmount current == 65_000_000_000 * 100
#guard scenarioOf true == Scenario.postponed

-- Art. 10(1), second subparagraph: annual amounts (illustrative caps).
#guard annualAmountsOk .postponed [200000000000, 200000000000] [200000000000, 200000000000] == true
#guard annualAmountsOk .postponed [250000000000, 150000000000] [200000000000, 200000000000] == false
#guard annualAmountsOk .postponed [6000000000000] [6000000000000] == false

-- Annex II: selected Member States, in cents.
#guard maxAllocation .base .PL == 1143902644600
#guard maxAllocation .postponed .PL == 960878221500
#guard maxAllocation .base .DE == 531777851100
#guard maxAllocation .postponed .MT == 3822000000
#guard share .FR == 1119
#guard share .ES == 1052

-- Art. 14(2): requests up to the maximum allocation.
#guard requestOk .postponed .MT 3822000000 == true
#guard requestOk .postponed .MT 3822000001 == false
#guard requestOk .base .MT 3822000001 == true

-- The [Commission's Lithuanian plan summary](https://employment-social-affairs.ec.europa.eu/policies-and-activities/funding/social-climate-fund/social-climate-fund-national-plans/lithuanias-social-climate-plan_en)
-- reports EUR 662.9 million from the Fund. Only the ordinary Annex II ceiling admits it.
#guard requestOk current .LT (662_900_000 * 100)
#guard !requestOk .postponed .LT (662_900_000 * 100)
#guard !requestOk current .LT (664_171_367 * 100 + 1)

-- Art. 2, point (9): micro-enterprises.
#guard isMicroEnterprise 9 300000000 150000000 == true
#guard isMicroEnterprise 9 200000000 300000000 == true
#guard isMicroEnterprise 10 100000000 100000000 == false
#guard isMicroEnterprise 5 200000001 200000001 == false

-- Art. 8(1): eligibility of a measure.
def heatPumps : Measure :=
  { category := .heatingCoolingDecarbonisation, lastingImpact := true,
    principallyVulnerable := true, dnsh := true }
def fuelVouchers : Measure :=
  { category := .zeroLowEmissionVehicles, lastingImpact := true,
    principallyVulnerable := false, dnsh := true }
#guard heatPumps.eligible == true
#guard fuelVouchers.eligible == false
#guard MeasureCategory.buildings .heatingCoolingDecarbonisation == true
#guard MeasureCategory.mobility .heatingCoolingDecarbonisation == false
#guard MeasureCategory.mobility .informationAdvice == true

-- Art. 6(1): content of the Plan.
def allPresent : PlanElement → Bool := fun _ => true
def noneApply : PlanElement → Bool := fun _ => false
def missingG : PlanElement → Bool := fun x => x != .g
def missingH : PlanElement → Bool := fun x => x != .h
def gApplies : PlanElement → Bool := fun x => x == .g
#guard contentComplete allPresent noneApply == true
#guard contentComplete missingG noneApply == true
#guard contentComplete missingG gApplies == false
#guard contentComplete missingH noneApply == false
#guard allElements.length == 17

-- Plans (illustrative, in cents).
def spain : Plan :=
  { totalCosts := 900000000000, nationalContribution := 225000000000,
    incomeSupport := 337500000000, technicalAssistance := 22500000000 }
def tooMuchSupport : Plan := { spain with incomeSupport := 337500000001 }
def lowContribution : Plan := { spain with nationalContribution := 224999999999 }
def tooMuchAssistance : Plan := { spain with technicalAssistance := 22500000001 }
def lateCompletion : Plan := { spain with completion := ⟨2032, 8, 1⟩ }
def noMobility : Plan := { spain with mobilityMeasures := false }
def supportWithoutMeasures : Plan := { spain with measuresForSupported := false }
def smallMalta : Plan := { totalCosts := 4000000000, nationalContribution := 1000000000 }

-- Arts. 8(2), 8(3), 15, 4(4), 6(1)(h): limits met exactly, then exceeded by one cent.
#guard planOk .postponed .ES 0 spain == true
#guard planOk .postponed .ES 0 tooMuchSupport == false
#guard planOk .postponed .ES 0 lowContribution == false
#guard planOk .postponed .ES 0 tooMuchAssistance == false
#guard planOk .postponed .ES 0 lateCompletion == false
#guard planOk .postponed .ES 0 noMobility == false
#guard incomeSupportOk supportWithoutMeasures == false

-- Art. 11(2): 15 % of a maximum annual allocation; Art. 11(4): 4 % of the maximum allocation.
def withTransfer : Plan := { spain with transferPerYear := 15000000000 }
#guard transferOk 100000000000 withTransfer == true
#guard transferOk 99999999999 withTransfer == false
def withTsi : Plan := { spain with tsiInvestEU := 22974956360 }
#guard tsiInvestEUOk .postponed .ES withTsi == true
#guard tsiInvestEUOk .postponed .ES { withTsi with tsiInvestEU := 22974956361 } == false

-- Art. 17(3): allocation.
#guard fundShare spain == 675000000000
#guard allocated .postponed .ES true spain == 574373909000
#guard allocated .base .ES true spain == 675000000000
#guard allocated .postponed .ES false spain == 0
#guard allocated .postponed .MT true smallMalta == 3000000000

-- Arts. 16(1), 17(1): deadlines from a submission on 30 June 2025 (a Monday).
#guard observationsDeadline [] ⟨2025, 6, 30⟩ == ⟨2025, 9, 1⟩
#guard decisionDeadline [] ⟨2025, 6, 30⟩ == ⟨2025, 12, 1⟩
#guard decisionDeadline [] ⟨2026, 3, 31⟩ == ⟨2026, 8, 31⟩

-- Art. 18: amended Plans, appropriateness assessment and minor adjustments.
#guard amendedDecisionDeadline [] ⟨2026, 1, 30⟩ == ⟨2026, 4, 30⟩
#guard amendedObservationsDeadline [] ⟨2026, 7, 31⟩ == ⟨2026, 11, 2⟩
#guard appropriatenessDeadline == ⟨2029, 3, 15⟩
#guard minorAdjustment 1000 1049 == true
#guard minorAdjustment 1000 1050 == false
#guard minorAdjustment 1000 951 == true
#guard minorAdjustment 1000 950 == false
#guard minorAdjustment 1000 1000 == true

-- Art. 19(1): the agreement from 2026 in both scenarios.
#guard earliestAgreementYear .postponed 2028 == 2026
#guard earliestAgreementYear current EuLaw.Climate.ETS2.firstAuctionYear == 2026
#guard earliestAgreementYear current EuLaw.Climate.ETS2.firstAuctionYear != 2025

-- Art. 20(1), (3): payment rounds and decision windows.
#guard requestDeadline 2027 .july == ⟨2027, 7, 31⟩
#guard decisionWindowStart 2027 .july == ⟨2027, 9, 30⟩
#guard decisionWindowEnd [] 2027 .july == ⟨2027, 11, 1⟩
#guard decisionWindowStart 2027 .december == ⟨2028, 2, 29⟩
#guard decisionWindowEnd [] 2027 .december == ⟨2028, 3, 31⟩
#guard decisionTimely [] 2027 .july ⟨2027, 10, 15⟩ == true
#guard decisionTimely [] 2027 .july ⟨2027, 9, 29⟩ == false
#guard decisionTimely [] 2027 .july ⟨2027, 11, 2⟩ == false

-- Art. 20(4), (6), (7): suspension, reduction and termination.
#guard suspendedAmount 100000000000 2 10 == 20000000000
#guard suspensionObservationsDeadline [] ⟨2028, 1, 15⟩ == ⟨2028, 2, 15⟩
#guard reductionDue ⟨2028, 3, 1⟩ ⟨2028, 11, 30⟩ false == false
#guard reductionDue ⟨2028, 3, 1⟩ ⟨2028, 12, 1⟩ false == true
#guard reductionDue ⟨2028, 3, 1⟩ ⟨2029, 1, 1⟩ true == false
#guard reductionObservationsDeadline [] ⟨2029, 1, 10⟩ == ⟨2029, 3, 12⟩
#guard terminationDue ⟨2026, 1, 15⟩ ⟨2027, 4, 14⟩ false == false
#guard terminationDue ⟨2026, 1, 15⟩ ⟨2027, 4, 15⟩ false == true
#guard terminationDue ⟨2026, 1, 15⟩ ⟨2027, 4, 15⟩ true == false

-- Art. 20(8), (9): final payment date and pro rata payments.
#guard paymentInTime ⟨2033, 12, 31⟩ == true
#guard paymentInTime ⟨2034, 1, 2⟩ == false
#guard proRataAll 100 [60, 90] == [40, 60]
#guard proRataAll 100 [50, 50, 50] == [33, 33, 33]
#guard proRataAll 200 [60, 90] == [60, 90]

-- Arts. 21(2), 23(1): transparency.
#guard subcontractorDataRequired true true true 5000001 == true
#guard subcontractorDataRequired true false true 9000000 == false
#guard subcontractorDataRequired false true true 9000000 == false
#guard recipientDataPublished false false == true
#guard recipientDataPublished false true == false

end EuLaw.Climate.SocialClimateFundTests
