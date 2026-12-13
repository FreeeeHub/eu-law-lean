import EuLawLean.Social.EGFIrregularities

/-! # EGF reporting tests: threshold, evidence, exchanges and confidentiality -/

namespace EuLaw.Social.EGFIrregularitiesTests

open EuLaw.Social.EGFIrregularities

private def today : EuLaw.Time.Date := ⟨2026, 12, 12⟩
private def finding : Finding := ⟨true, true, true, true⟩
private def fraud : FraudProceedings := ⟨true, true⟩
private def declared : Exceptions := { voluntaryDisclosureByOperatorBeforeDetection := true }
private def corrected : Exceptions := { authorityDetectedAndCorrectedBeforeFinalStatement := true }
private def bankruptcy : Exceptions := { solelyNonFraudulentBankruptcyNonExecution := true }
private def assessment (fund : Rat) (linked : List CaseAmount := [])
    (proceedings : FraudProceedings := {}) (exceptions : Exceptions := {}) : InitialDuty :=
  initialDuty today true finding 21 ⟨fund, 25000, 1200⟩ linked proceedings exceptions false false

-- Both regulations were published on leap day and entered into force the next day.
#guard entryIntoForce == ⟨2024, 3, 1⟩
#guard !withinRegime ⟨2024, 2, 29⟩ true && withinRegime ⟨2024, 3, 1⟩ true
#guard !withinRegime ⟨2025, 2, 29⟩ true && !withinRegime today false
-- 2024/204 Arts. 2 and 3. Neither cash loss nor a criminal verdict is required.
#guard finding.primary && !({ finding with firstWrittenAssessment := false }).primary
#guard !({ finding with actualOrPotentialUnjustifiedChargeToUnionBudget := false }).primary
#guard initialDuty today true { finding with specificFactsPointToBreachByOperator := false }
  21 ⟨15000, 0, 0⟩ [] {} {} false false == .awaitingFinding
#guard !({ fraud with seekToEstablishIntentionalBehaviour := false }).suspected && fraud.suspected
-- A EUR 36,199.99 operation with a EUR 9,999.99 Fund contribution alone is under the limit.
#guard (Financing.mk (999999 / 100) 25000 1200).total == 3619999 / 100
#guard assessment (999999 / 100) == .excepted
#guard assessment 10000 == .report
#guard assessment 5000 [⟨22, 5000⟩] == .excepted
#guard assessment 5000 [⟨22, 500001 / 100⟩] == .report
#guard assessment 4000 [⟨22, 3000⟩, ⟨23, 3000⟩] == .excepted
#guard assessment 4000 [⟨22, 3000⟩, ⟨23, 3001⟩] == .report
#guard assessment 6000 [⟨21, 6000⟩] == .invalidAmounts
#guard assessment 4000 [⟨22, 4000⟩, ⟨22, 4000⟩] == .invalidAmounts
#guard assessment 4000 [⟨22, -1⟩] == .invalidAmounts
#guard assessment 15000 [] {} declared == .excepted
#guard assessment 15000 [] fraud declared == .report
#guard assessment 15000 [] fraud corrected == .report
#guard assessment 15000 [] {} corrected == .excepted
#guard assessment 15000 [] {} bankruptcy == .excepted
#guard assessment 9000 [] fraud == .excepted
#guard initialDuty today true finding 21 ⟨15000, 0, 0⟩ [] {} {} true false == .awaitingAuthorisation
#guard initialDuty today true finding 21 ⟨15000, 0, 0⟩ [] {} {} true true == .report

-- 2024/204 Art. 3(3)-(7) and 2024/203 Art. 2. Information about how an irregularity
-- was discovered is still being established: the report must go now and be completed later.
private def fields : FieldContext := ⟨false, false, false, false, false, fraud⟩
private def available (f : Field) : Bool := f != .discoveryMethod
#guard (requiredFields fields).contains .preventedPaymentBreakdown
#guard (requiredFields fields).contains .suspectedFraud
#guard !(requiredFields { fields with anyPublicContributionPaidToOperator := true }).contains .preventedPaymentBreakdown
#guard !(requiredFields fields).contains .identitiesAndRoles && (requiredFields fields).contains .vatNumbers
#guard (requiredFields { fields with olafCaseApplicable := true }).contains .olafNumber
#guard initialReportCompliant .report fields available available true true true
#guard !initialReportCompliant .report fields available (fun f => available f && f != .affectedBreakdown) true true true
#guard !initialReportCompliant .report fields (fun _ => false) (fun _ => false) true true true
#guard !initialReportCompliant .awaitingAuthorisation fields available available true true true
#guard !initialReportCompliant .report fields available available false true true
#guard !initialReportCompliant .report fields available available true false true
#guard !initialReportCompliant .report fields available available true true false
#guard outstandingFields fields available (fun f => f == .infringedProvisions) ==
  [.infringedProvisions, .discoveryMethod]
#guard followUpDue true [.discoveryMethod] .none false
#guard followUpDue true [] .abandoned false && !followUpDue false [] .abandoned false
#guard !procedureReportComplete .concluded true true true true false
#guard procedureReportComplete .outcome true true true true true
#guard followUpReportCompliant true [.discoveryMethod] (fun _ => true) .none false false false false false
  true true true true
#guard !followUpReportCompliant true [.discoveryMethod] (fun _ => false) .none false false false false false
  true true true true
#guard !followUpReportCompliant true [] (fun _ => true) .abandoned true false false false false
  true false true true
#guard correctTransmission .followUp true false true && !correctTransmission .followUp true true false
#guard commissionRequestDue true true && !commissionRequestDue false true
#guard correctTransmission .commissionRequest true false false

-- 2024/203 Art. 3. Rates in units of national currency per EUR. The first report is on
-- 15 April and a follow-up is on 12 June; these illustrative dates and rates are invented.
private def first : Moment := ⟨⟨2026, 4, 15⟩, 10⟩
private def follow : Moment := ⟨⟨2026, 6, 12⟩, 5⟩
private def rates : List Rate :=
  [⟨2026, 6, ⟨⟨2026, 6, 1⟩, 0⟩, 5⟩, ⟨2026, 4, ⟨⟨2026, 4, 15⟩, 11⟩, 6⟩,
   ⟨2026, 4, ⟨⟨2026, 4, 1⟩, 0⟩, 4⟩, ⟨2026, 3, ⟨⟨2026, 3, 1⟩, 0⟩, 3⟩]

#guard reportEuros (.nationalCurrency 30000) false (some ⟨⟨2026, 3, 20⟩, 0⟩) first follow rates == some 10000
#guard reportEuros (.nationalCurrency 30000) false (some ⟨⟨2026, 6, 5⟩, 0⟩) first follow rates == some 6000
#guard reportEuros (.nationalCurrency 30000) false none first follow rates == some 7500
#guard reportEuros (.nationalCurrency 30000) false (some ⟨follow.day, 5⟩) first follow rates == some 6000
#guard reportEuros (.nationalCurrency 30000) false (some ⟨follow.day, 6⟩) first follow rates == some 7500
#guard reportEuros (.nationalCurrency 30000) false (some ⟨⟨2026, 7, 1⟩, 0⟩) first follow rates == some 7500
#guard reportEuros (.nationalCurrency 30000) false none first first rates == some 7500
#guard reportEuros (.nationalCurrency 30000) false none ⟨first.day, 11⟩ follow rates == some 5000
#guard reportEuros (.nationalCurrency 30000) true none first follow rates == none
#guard reportEuros (.euro 30000) true none first follow [] == some 30000
#guard reportEuros (.nationalCurrency 30000) false none follow first rates == none
#guard reportEuros (.nationalCurrency 30000) false (some ⟨⟨2026, 2, 29⟩, 0⟩) first follow rates == none
#guard reportEuros (.nationalCurrency 30000) false (some ⟨⟨2026, 2, 28⟩, 0⟩) first follow rates == none
#guard reportEuros (.nationalCurrency 30000) false none first first [⟨2026, 3, first, 0⟩] == none
-- Identical amounts under two registration months give different mandatory reporting outcomes.
#guard (reportEuros (.nationalCurrency 30000) false (some ⟨⟨2026, 3, 20⟩, 0⟩) first follow rates).map
  (fun euros => assessment euros) == some .report
#guard (reportEuros (.nationalCurrency 30000) false (some ⟨⟨2026, 6, 5⟩, 0⟩) first follow rates).map
  (fun euros => assessment euros) == some .excepted

-- 2024/204 Art. 4: consent to release to an outsider does not authorise an unrelated use.
private def protectedData : Safeguards := ⟨true, true, true, true⟩
#guard processingPermitted protectedData .commissionRiskReport true false false false false
#guard !processingPermitted protectedData .commissionRiskReport false false false false false
#guard processingPermitted protectedData .otherUnionFinancialProtection false true true false false
#guard !processingPermitted protectedData .otherPurpose true false true true false
#guard !processingPermitted protectedData .otherPurpose true false true false true
#guard processingPermitted protectedData .otherPurpose true false true true true
#guard !processingPermitted { protectedData with nationalEquivalentProtection := false }
  .otherPurpose true false true true true

end EuLaw.Social.EGFIrregularitiesTests
