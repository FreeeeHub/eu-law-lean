import EuLawLean.Programmes.UkraineLoanMechanism

/-!
# Ukraine Loan Cooperation Mechanism: tests

Worked cases for `UkraineLoanMechanism.lean` (Regulation (EU) 2024/2773, original text
32024R2773). Amounts are in euro cents; the dates, amounts and scenarios are illustrative.
-/

namespace EuLaw.Programmes.UkraineLoanMechanism.Tests

open EuLaw.Time EuLaw.Programmes.UkraineLoanMechanism

/-! ## Dates (Arts. 6, 9, 10, 17, 18) -/

#guard published == ⟨2024, 10, 28⟩
#guard entryIntoForce == ⟨2024, 10, 29⟩
example : entryIntoForce = ⟨2024, 10, 29⟩ := entryIntoForce_eq
example : signatureCutoff < published ∧ published < entryIntoForce ∧
    entryIntoForce ≤ mfaAvailabilityEnd ∧ mfaAvailabilityEnd < submissionDeadline ∧
    submissionDeadline < repealDeadline ∧ repealDeadline < trancheDeadline ∧
    trancheDeadline < annualReportDeadline 2026 ∧ annualReportDeadline 2027 ≤ disbursementDeadline ∧
    disbursementDeadline = expostEvaluationDeadline := dates_in_order
#guard mfaAvailableOn ⟨2024, 10, 29⟩
#guard mfaAvailableOn ⟨2024, 12, 31⟩
#guard !mfaAvailableOn ⟨2025, 1, 1⟩
#guard tranchesTimely [⟨2024, 12, 20⟩, ⟨2025, 12, 31⟩]
#guard !tranchesTimely [⟨2026, 1, 1⟩]
#guard annualReportDeadline 2026 == ⟨2026, 6, 30⟩
#guard expostEvaluationDeadline == ⟨2027, 12, 31⟩
#guard maturityOk ⟨2025, 12, 31⟩ ⟨2070, 12, 31⟩
#guard !maturityOk ⟨2025, 12, 31⟩ ⟨2071, 1, 1⟩

/-! ## Definitions and financing (Arts. 1 to 4) -/

#guard unionSupport.length == 2
#guard UnionSupport.mfaLoan ∈ unionSupport
#guard UnionSupport.nonRepayable ∈ unionSupport
#guard otherRelatedCosts 1000 40 5 == 1045
#guard endowment 4500000000000 100 == 4500000000100
#guard Contribution.ok ⟨true, true⟩
#guard !Contribution.ok ⟨true, false⟩
#guard !Contribution.ok ⟨false, true⟩

/-! ## Ceilings and the Art. 10(1) reduction (Arts. 5, 6, 10) -/

#guard overallCap == 4500000000000
#guard mfaMax == 3500000000000
#guard combinedWithinCap mfaMax [1000000000000]
#guard !combinedWithinCap (mfaMax + 1) [1000000000000]
#guard !combinedWithinCap mfaMax [1000000000001]

-- Other loans and intentions at most EUR 10 billion: full EUR 35 billion.
#guard mfaEffectiveMax 1000000000000 0 == mfaMax
#guard mfaEffectiveMax 999999999999 1 == mfaMax
-- EUR 10 billion plus one euro cent of other loans: reduced by one cent.
#guard mfaEffectiveMax 1000000000001 0 == mfaMax - 1
-- EUR 10 billion of loans plus EUR 500 million of intentions: excess EUR 500 million, MFA
-- maximum EUR 34.5 billion.
#guard mfaEffectiveMax 1000000000000 50000000000 == 3450000000000
-- EUR 10 billion of loans plus EUR 5 billion of intentions: excess EUR 5 billion, MFA maximum
-- EUR 30 billion.
#guard mfaEffectiveMax 1000000000000 500000000000 == 3000000000000
-- The reduced maximum always keeps the combined sum within EUR 45 billion (given that the
-- other loans and intentions alone stay within EUR 45 billion, as Art. 6(6) ensures).
example (b i : Nat) (h : b + i ≤ overallCap) : mfaEffectiveMax b i + b + i ≤ overallCap :=
  mfaEffectiveMax_within_cap b i h
example : mfaEffectiveMax 4500000000000 0 + 4500000000000 + 0 ≤ overallCap :=
  mfaEffectiveMax_within_cap _ _ (by decide)

/-! ## Allocation (Art. 5(2)) -/

-- EUR 9 billion of resources over EUR 35 billion MFA plus EUR 10 billion bilateral.
def allocExample : Nat × List Nat := allocate 900000000000 mfaMax [1000000000000]
#guard allocExample.1 == 700000000000
#guard allocExample.2 == [200000000000]
example : equalAccess 900000000000 mfaMax [1000000000000] = true :=
  equalAccess_true 900000000000 mfaMax [1000000000000]
#guard (allocate 1100000000000 mfaMax [1000000000000, 1000000000000]).1 == 700000000000
#guard (allocate 1100000000000 mfaMax [1000000000000, 1000000000000]).2 == [200000000000, 200000000000]
-- Rounding down: 1 cent of resources over principals 3 and 1 gives 0 to the small loan.
#guard allocate 1 3 [1] == (0, [0])
#guard allocationShare 1 3 4 == 0
-- The shares never exceed the resources.
example (r m : Nat) (bs : List Nat) : (allocate r m bs).1 + (allocate r m bs).2.sum ≤ r :=
  allocate_sum_le r m bs
-- A single loan never gets more than all the resources.
example (r p t : Nat) (h : p ≤ t) (ht : 0 < t) : allocationShare r p t ≤ r :=
  allocationShare_le r p t h ht
-- Dynamic adjustment: a fully repaid loan leaves the allocation base.
#guard remainingPrincipals [(mfaMax, true), (1000000000000, false)] == [1000000000000]
#guard remainingPrincipals [(1000000000000, false)] == [1000000000000]
example (loans : List (Nat × Bool)) :
    (remainingPrincipals loans).sum ≤ (loans.map (·.1)).sum := remainingPrincipals_sum_le loans
#guard disbursedByDeadline ⟨2027, 12, 31⟩
#guard !disbursedByDeadline ⟨2028, 1, 1⟩
#guard supportCurrency == "EUR"
#guard paymentPossible 100 100
#guard !paymentPossible 100 101
#guard unionLiableForBilateralLoans == false

/-! ## Bilateral loan eligibility (Art. 6) -/

def goodLoan : BilateralLoan :=
  { lender := "G7 third country", principalEuro := 1000000000000, signed := ⟨2024, 9, 21⟩,
    g7Initiative := true, fullyDisbursedBy := ⟨2027, 6, 30⟩, suspensiveCondition := true,
    inForceOn := some ⟨2025, 3, 1⟩ }

#guard criteriaMet goodLoan ⟨2025, 6, 1⟩
#guard !criteriaMet goodLoan ⟨2025, 6, 2⟩
#guard !criteriaMet { goodLoan with signed := ⟨2024, 9, 20⟩ } ⟨2025, 6, 1⟩
#guard !criteriaMet { goodLoan with g7Initiative := false } ⟨2025, 6, 1⟩
#guard !criteriaMet { goodLoan with fullyDisbursedBy := ⟨2027, 12, 31⟩ } ⟨2025, 6, 1⟩
#guard criteriaMet { goodLoan with fullyDisbursedBy := ⟨2027, 12, 30⟩ } ⟨2025, 6, 1⟩
-- Art. 6(3): the suspensive condition never matters.
#guard criteriaMet goodLoan ⟨2025, 6, 1⟩ ==
  criteriaMet { goodLoan with suspensiveCondition := false } ⟨2025, 6, 1⟩
example : criteriaMet goodLoan ⟨2025, 6, 1⟩ =
    criteriaMet { goodLoan with suspensiveCondition := false } ⟨2025, 6, 1⟩ :=
  suspensive_condition_irrelevant goodLoan ⟨2025, 6, 1⟩
-- Boundary dates.
#guard signedAfterCutoff ⟨2024, 9, 20⟩ == false
#guard signedAfterCutoff ⟨2024, 9, 21⟩ == true
#guard submittedInTime ⟨2025, 6, 1⟩
#guard !submittedInTime ⟨2025, 6, 2⟩
#guard disbursedBeforeDeadline ⟨2027, 12, 30⟩
#guard !disbursedBeforeDeadline ⟨2027, 12, 31⟩
-- Art. 6(6) with Art. 5(4): the approved loan plus the MFA Loan stays within EUR 45 billion.
#guard eligibleBilateralLoan goodLoan ⟨2025, 6, 1⟩ mfaMax []
#guard !eligibleBilateralLoan goodLoan ⟨2025, 6, 1⟩ mfaMax [500000000001]
-- Art. 6(7): repeal boundaries.
#guard mayRepeal (some ⟨2025, 6, 30⟩) == false
#guard mayRepeal (some ⟨2025, 7, 1⟩)
#guard mayRepeal none

/-! ## ULCM Agreement (Art. 7) -/

def fullUlcm : UlcmAgreement :=
  { concluded := true, useForRepayment := true, lenderAccounts := true, directRepayMfa := true,
    noUnionLiability := true, proofObligations := true, amountsKeptAvailable := true,
    requestDetails := true, lenderExceptionalRequests := true, otherRequirements := true }

#guard supportGranted fullUlcm
#guard !supportGranted { fullUlcm with concluded := false }
#guard !supportGranted { fullUlcm with lenderAccounts := false }
#guard !supportGranted { fullUlcm with otherRequirements := false }
example : supportGranted { fullUlcm with useForRepayment := false } = false :=
  no_support_if_incomplete { fullUlcm with useForRepayment := false } rfl
#guard amendmentRequired true
#guard !amendmentRequired false

/-! ## Disbursement requests (Art. 8) -/

#guard requestsPerYearOk 2025 [⟨2025, 3, 1⟩, ⟨2025, 9, 1⟩]
#guard !requestsPerYearOk 2025 [⟨2025, 3, 1⟩, ⟨2025, 6, 1⟩, ⟨2025, 9, 1⟩]
#guard requestsPerYearOk 2026 [⟨2025, 3, 1⟩]
#guard withinAmountDue 100 5 105
#guard !withinAmountDue 100 6 105
#guard mfaReleaseOk true true 100 5 105 fullUlcm
#guard !mfaReleaseOk false true 100 5 105 fullUlcm
#guard !mfaReleaseOk true true 100 6 105 fullUlcm
#guard !mfaReleaseOk true true 100 5 105 { fullUlcm with concluded := false }
-- Art. 8(2)(a) with Art. 11(5): the failed precondition suspends only the MFA release.
#guard bilateralReleaseOk true 100 5 105 true
#guard !bilateralReleaseOk false 100 5 105 true
#guard !bilateralReleaseOk true 100 6 105 true
#guard !bilateralReleaseOk true 100 5 105 false
example (res : Bool) (d i due : Nat) (a : UlcmAgreement) :
    mfaReleaseOk false res d i due a = false := precondition_suspends_mfa_release res d i due a
example : bilateralReleaseOk true 100 5 105 true = true :=
  precondition_does_not_suspend_bilateral_release
#guard disbursedAmount 700 == 700
#guard mfaExcess 110 100 == 10
#guard mfaExcess 100 100 == 0
#guard mfaExcess 90 100 == 0
example (a d : Nat) (h : a ≤ d) : mfaExcess a d = 0 := mfaExcess_eq_zero_of_le a d h
#guard exceptionalLenderRequestAllowed true
#guard !exceptionalLenderRequestAllowed false

/-! ## Precondition, MoU and release (Arts. 11 to 13) -/

#guard Precondition.full.met
#guard !({ Precondition.full with ruleOfLaw := false } : Precondition).met
example : ({ Precondition.full with multiPartyParliament := false } : Precondition).met = false :=
  precondition_needs_multiparty _ rfl
#guard mfaSuspended Precondition.full == false
#guard mfaSuspended { Precondition.full with humanRights := false }
example : mfaSuspended { Precondition.full with minorityRights := false } = true :=
  unmet_precondition_suspends _ rfl
#guard Mou.ok ⟨true, true, true⟩
#guard !Mou.ok ⟨true, false, true⟩
#guard !Mou.ok ⟨false, true, true⟩
#guard !Mou.ok ⟨true, true, false⟩
#guard releaseInstalmentOk Precondition.full true
#guard !releaseInstalmentOk Precondition.full false
#guard !releaseInstalmentOk { Precondition.full with democraticMechanisms := false } true
example : releaseInstalmentOk { Precondition.full with democraticMechanisms := false } true = false :=
  no_release_without_precondition _ true rfl

/-! ## Borrowing (Art. 14) -/

#guard borrowsOnCapitalMarkets
#guard !externalActionGuarantee
#guard provisioningRateBp == 0
#guard suspendedAmountsForBorrowing 500 == 500
#guard ukraineLiabilityReleased == false

/-! ## MFA Loan Agreement and the waterfall (Art. 15) -/

def fullMfaAgreement : MfaLoanAgreement :=
  ⟨true, true, true, true, true, true⟩

#guard fullMfaAgreement.ok
#guard !({ fullMfaAgreement with waterfallDefined := false } : MfaLoanAgreement).ok
#guard !({ fullMfaAgreement with earlyRepaymentFraud := false } : MfaLoanAgreement).ok

-- Waterfall: EUR 100 due, EUR 60 ULCM support, EUR 30 retained, EUR 20 reparations.
#guard waterfall 10000000000 6000000000 3000000000 2000000000 ==
  (6000000000, 3000000000, 1000000000, 0)
-- Steps (i) and (ii) exhausted: reparations cover the next step.
#guard waterfall 10000000000 6000000000 3000000000 5000000000 ==
  (6000000000, 3000000000, 1000000000, 0)
#guard (waterfall 10000000000 6000000000 3000000000 500000000).2.2.2 == 500000000
-- Everything insufficient: Ukraine remains liable for the residual.
#guard waterfall 10000000000 0 0 0 == (0, 0, 0, 10000000000)
example (d u r w : Nat) :
    (waterfall d u r w).1 + (waterfall d u r w).2.1 + (waterfall d u r w).2.2.1 +
      (waterfall d u r w).2.2.2 = d := waterfall_sum d u r w
example (d u r w : Nat) (h : 0 < (waterfall d u r w).2.1) : u < d :=
  waterfall_step2_only_after_step1 d u r w h
example (d u r w : Nat) (h : 0 < (waterfall d u r w).2.2.1) : u + r < d :=
  waterfall_step3_only_after_steps12 d u r w h
-- A tapped step 2 means the ULCM support alone was insufficient.
#guard (waterfall 10000000000 6000000000 3000000000 2000000000).2.1 == 3000000000
#guard (waterfall 10000000000 10000000000 3000000000 2000000000).2.1 == 0
example (d u r w : Nat) : (waterfall d u r w).2.2.2 = 0 ↔ d ≤ u + r + w :=
  waterfall_residual_iff d u r w
#guard (waterfall 100 60 30 20).2.2.2 == 0
#guard ¬ ((waterfall 100 60 30 5).2.2.2 == 0)

/-! ## Governance and final provisions (Arts. 16 to 18) -/

#guard examinationProcedureApplies
#guard directlyApplicable
#guard annualReportDeadline 2025 == ⟨2025, 6, 30⟩
#guard expostEvaluationDeadline == ⟨2027, 12, 31⟩

end EuLaw.Programmes.UkraineLoanMechanism.Tests
