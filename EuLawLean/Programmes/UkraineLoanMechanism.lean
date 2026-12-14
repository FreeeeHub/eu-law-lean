import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Economy.Assistance

/-!
# Ukraine Loan Cooperation Mechanism: Regulation (EU) 2024/2773

Regulation (EU) 2024/2773 of the European Parliament and of the Council of 24 October 2024
establishing the Ukraine Loan Cooperation Mechanism and providing exceptional macro-financial
assistance to Ukraine, OJ L, 2024/2773, 28.10.2024, ELI
<http://data.europa.eu/eli/reg/2024/2773/oj>. Version used: the unamended original text
(32024R2773); CELLAR records no amending act and no consolidated version.

Amounts are in euro cents (EUR 45 000 000 000 is `4500000000000`). Dates are `EuLaw.Time.Date`.
Proportional allocations under Art. 5(2) round down (the cautious side for the recipient of a
share); the rounding is documented at `allocationShare`. Art. 6(2)(c) ("fully disbursed ... before
31 December 2027") is read strictly, as a disbursement date before 31 December 2027, while
Art. 5(3) ("not fully disbursed by 31 December 2027") includes the day itself; both readings are
modelled (`disbursedBeforeDeadline`, `disbursedByDeadline`).

## Checked figures and rules

* Art. 1 and Art. 2: subject matter and the six definitions (`unionSupport`, `BilateralLoan`,
  `eligibleBilateralLoan`, `MfaLoan`, `MfaLoanAgreement`, `otherRelatedCosts`).
* Art. 3 and Art. 4: purpose and financing (Annex XLI to Regulation (EU) No 833/2014 under
  Financial Regulation Art. 21(5); voluntary contributions under Art. 21(2)(a), (d), (e) with a
  contribution agreement and simultaneous notification of Parliament and Council).
* Art. 5: conditions of support (Arts. 6, 7, 8), proportional allocation against the sum of the
  principals with dynamic adjustment on full repayment and proportional reduction on late
  disbursement, the EUR 45 billion ceiling, euro currency, availability of resources, and no Union
  liability for bilateral loans.
* Art. 6: submission by 1 June 2025; the three cumulative criteria (not signed before
  20 September 2024, G7 ERA initiative counterparty, fully disbursed before 31 December 2027);
  the suspensive-condition carve-out; the implementing decision with the 20 September 2024
  C-series exchange rate; the combined ceiling; repeal if not in force by 30 June 2025;
  reasoned negative assessments.
* Art. 7: the ULCM Agreement as precondition, its nine mandatory elements (a) to (i), and
  amendment on new eligible bilateral loans.
* Art. 8: twice-yearly requests; the three assessment criteria, with the Art. 11(1) precondition
  applicable only to the MFA Loan; disbursement equal to available resources; the excess rule for
  the MFA Loan; exceptional bilateral-lender requests.
* Arts. 9 and 10: MFA Loan available until 31 December 2024, one instalment in tranches by
  31 December 2025; EUR 35 billion maximum reduced by the excess over EUR 45 billion of
  (35B + approved eligible bilateral loans + stated G7 intentions); reduction or cancellation on
  fundamentally decreased financing needs; 45-year maximum duration.
* Arts. 11 to 13: the precondition and its monitoring, the mandatory suspension of the MFA Loan
  and MFA-related Mechanism support (bilateral-loan support under Art. 8(2)(a) continues), the MoU
  consistent with Implementing Decision (EU) 2024/1447 plus the defence-industry commitment, and
  the release decision.
* Art. 14: borrowing on capital markets, no External Action Guarantee, 0 % provisioning, and the
  use of suspended Art. 11(5) amounts for Union borrowing repayment without releasing Ukraine.
* Art. 15: the MFA Loan Agreement elements and the four-step repayment waterfall of
  Art. 15(2)(f)(i) to (iv).
* Arts. 16 to 18: examination procedure, annual report by 30 June and ex post evaluation by
  31 December 2027, entry into force on 29 October 2024 and direct applicability.
-/

namespace EuLaw.Programmes.UkraineLoanMechanism

open EuLaw.Time
open EuLaw.Economy.Assistance (withinCeiling)

/-! ## Publication and key dates (Arts. 6, 9, 10, 17, 18) -/

/-- Art. 18: publication in the Official Journal, OJ L, 2024/2773, 28.10.2024. -/
def published : Date := ⟨2024, 10, 28⟩

/-- Art. 18: entry into force on the day following publication, that is 29 October 2024. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayFollowing)

/-- Art. 18: the Regulation entered into force on 29 October 2024. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2024, 10, 29⟩ := by decide

/-- Art. 6(2)(a) and Art. 6(5)(b): 20 September 2024, the signature cutoff and the date of the daily
    euro exchange rate published in the C series of the Official Journal used for conversion. -/
def signatureCutoff : Date := ⟨2024, 9, 20⟩

/-- Art. 6(1): Ukraine must submit the text of the bilateral loan agreement by 1 June 2025. -/
def submissionDeadline : Date := ⟨2025, 6, 1⟩

/-- Art. 6(7): repeal is possible if the agreement is not in force by 30 June 2025. -/
def repealDeadline : Date := ⟨2025, 6, 30⟩

/-- Art. 9(3): the MFA Loan is available until 31 December 2024. -/
def mfaAvailabilityEnd : Date := ⟨2024, 12, 31⟩

/-- Art. 9(3): all tranches of the single instalment are disbursed by 31 December 2025. -/
def trancheDeadline : Date := ⟨2025, 12, 31⟩

/-- Art. 6(2)(c) and Art. 5(3): full disbursement of a bilateral loan by 31 December 2027. -/
def disbursementDeadline : Date := ⟨2027, 12, 31⟩

/-- Art. 17(2): the annual implementation report is due by 30 June of each year. -/
def annualReportDeadline (year : Nat) : Date := ⟨year, 6, 30⟩

/-- Art. 17(3): the ex post evaluation report is due by 31 December 2027. -/
def expostEvaluationDeadline : Date := ⟨2027, 12, 31⟩

/-- Arts. 6, 9, 17 and 18: the key dates follow each other in order. -/
theorem dates_in_order :
    signatureCutoff < published ∧ published < entryIntoForce ∧
    entryIntoForce ≤ mfaAvailabilityEnd ∧ mfaAvailabilityEnd < submissionDeadline ∧
    submissionDeadline < repealDeadline ∧ repealDeadline < trancheDeadline ∧
    trancheDeadline < annualReportDeadline 2026 ∧ annualReportDeadline 2027 ≤ disbursementDeadline ∧
    disbursementDeadline = expostEvaluationDeadline := by decide

/-! ## Subject matter and definitions (Arts. 1 and 2) -/

/-- Art. 2(1) and Art. 2(4): the two components of Union support under Art. 1. -/
inductive UnionSupport where
  /-- Art. 2(4): the MFA Loan, exceptional macro-financial assistance in the form of a loan. -/
  | mfaLoan
  /-- Art. 2(1): non-repayable financial support available under the Mechanism. -/
  | nonRepayable
  deriving DecidableEq, Repr

/-- Art. 1 and Art. 2(1): Union support is exactly the MFA Loan plus the non-repayable support. -/
def unionSupport : List UnionSupport := [.mfaLoan, .nonRepayable]

/-- Art. 1 and Art. 2(1): there are exactly two components of Union support. -/
theorem unionSupport_complete (s : UnionSupport) : s ∈ unionSupport := by cases s <;> decide

/-- Art. 2(2): a bilateral loan given directly or indirectly by a third country as bilateral
    lender to the benefit of Ukraine. -/
structure BilateralLoan where
  /-- The third-country bilateral lender (abstracted as a name). -/
  lender : String
  /-- Art. 6(5)(b): the principal expressed in euro cents, converted at the daily euro exchange
      rate published in the C series of the Official Journal on 20 September 2024. -/
  principalEuro : Nat
  /-- The date the bilateral loan agreement was signed. -/
  signed : Date
  /-- Art. 6(2)(b): the counterparty acts under the G7 ERA Loans for Ukraine initiative. -/
  g7Initiative : Bool
  /-- The date by which the loan is to be fully disbursed to Ukraine (Art. 6(2)(c)). -/
  fullyDisbursedBy : Date
  /-- Art. 6(3): a suspensive condition linking entry into force to the Commission approval or
      to the ULCM Agreement. -/
  suspensiveCondition : Bool
  /-- The date the agreement entered into force, if it has. -/
  inForceOn : Option Date
  deriving DecidableEq, Repr

/-- Art. 2(6): other related costs are the costs or fees due under the MFA Loan and the respective
    bilateral loan, on top of principal and interest. -/
def otherRelatedCosts (principal interest costs : Nat) : Nat := principal + interest + costs

/-! ## Purpose and financing (Arts. 3 and 4) -/

/-- Art. 4(2): a contribution by a Member State, third country or other source requires a
    contribution agreement and simultaneous, without-delay notification of Parliament and
    Council. -/
structure Contribution where
  /-- Art. 4(2): the contribution agreement is concluded between the Commission and the
      contributor, with payment conditions. -/
  agreementConcluded : Bool
  /-- Art. 4(2): the Commission informed the European Parliament and the Council simultaneously
      and without delay. -/
  notified : Bool
  deriving DecidableEq, Repr

/-- Art. 4(1)(b) and 4(2): voluntary contributions endow the Mechanism only with a concluded
    agreement and the notification. -/
def Contribution.ok (c : Contribution) : Bool := c.agreementConcluded && c.notified

/-- Art. 4(1): the resources of the Mechanism: Annex XLI to Regulation (EU) No 833/2014 amounts
    (Art. 4(1)(a), external assigned revenue under Financial Regulation Art. 21(5)) plus
    contributions under Art. 4(1)(b). -/
def endowment (annexXLI contributions : Nat) : Nat := annexXLI + contributions

/-! ## Available support, allocation and ceilings (Art. 5) -/

/-- Art. 5(4): the overall ceiling of the principal of the MFA Loan plus all eligible bilateral
    loans: EUR 45 000 000 000, in euro cents. -/
def overallCap : Nat := 4500000000000

/-- Art. 5(4) and Art. 6(6): the combined principal of the MFA Loan and the eligible bilateral
    loans stays within the EUR 45 billion ceiling. -/
def combinedWithinCap (mfaPrincipal : Nat) (eligibleBilateral : List Nat) : Bool :=
  withinCeiling overallCap eligibleBilateral.sum mfaPrincipal

/-- Art. 5(4): the ceiling is exactly EUR 45 billion. -/
theorem overallCap_value : overallCap = 4500000000000 := rfl

/-- Art. 5(4): a combined principal within the cap is at most EUR 45 billion. -/
theorem combinedWithinCap_iff (m : Nat) (bs : List Nat) :
    combinedWithinCap m bs = true ↔ m + bs.sum ≤ overallCap := by
  simp [combinedWithinCap, withinCeiling, Nat.add_comm]

/-- Art. 5(2): the share of `resources` allocated to one loan of principal `principal` out of a
    total principal `total`. The division rounds down (documented rounding); with `total = 0`
    there is no loan and the share is 0. -/
def allocationShare (resources principal total : Nat) : Nat :=
  if total = 0 then 0 else resources * principal / total

/-- Art. 5(2): rounding down never overstates the proportional share: `share * total` is at most
    `resources * principal`. -/
theorem allocationShare_mul_le (r p t : Nat) : allocationShare r p t * t ≤ r * p := by
  unfold allocationShare
  split
  · simp
  · have h : (r * p / t) * t ≤ r * p := by
      have h' := Nat.mul_div_le (r * p) t
      rwa [Nat.mul_comm] at h'
    exact h

/-- Art. 5(2): a single loan never receives more than all the resources. -/
theorem allocationShare_le (r p t : Nat) (hp : p ≤ t) (ht : 0 < t) :
    allocationShare r p t ≤ r := by
  unfold allocationShare
  split
  · omega
  · rename_i hn
    have hle : r * p ≤ t * r := by
      rw [Nat.mul_comm t r]
      exact Nat.mul_le_mul_left r hp
    exact Nat.div_le_of_le_mul hle

/-- Art. 5(2): the allocation of `resources` between the MFA Loan and the eligible bilateral
    loans, in proportion to each principal against the sum of all principals. -/
def allocate (resources mfaPrincipal : Nat) (bilaterals : List Nat) : Nat × List Nat :=
  let total := mfaPrincipal + bilaterals.sum
  (allocationShare resources mfaPrincipal total,
   bilaterals.map (fun b => allocationShare resources b total))

/-- Art. 3 and Art. 5(2): equal access for bilateral lenders and the Union means that the
    allocation applies the same formula to the MFA Loan and to every eligible bilateral loan. -/
def equalAccess (resources mfaPrincipal : Nat) (bilaterals : List Nat) : Bool :=
  (allocate resources mfaPrincipal bilaterals).1 =
    allocationShare resources mfaPrincipal (mfaPrincipal + bilaterals.sum) &&
  (allocate resources mfaPrincipal bilaterals).2 =
    bilaterals.map (fun b => allocationShare resources b (mfaPrincipal + bilaterals.sum))

/-- Art. 3 and Art. 5(2): the allocation treats the Union (MFA Loan) exactly like the bilateral
    lenders. -/
theorem equalAccess_true (r m : Nat) (bs : List Nat) : equalAccess r m bs = true := by
  simp [equalAccess, allocate]

private theorem sum_map_eq_zero (f : Nat → Nat) (h : ∀ b, f b = 0) :
    ∀ l : List Nat, (l.map f).sum = 0 := by
  intro l
  induction l with
  | nil => simp
  | cons b bs ih => simp [h b, ih]

private theorem allocationShares_mul_le (r t : Nat) :
    ∀ l : List Nat, (l.map (fun b => allocationShare r b t)).sum * t ≤ r * l.sum := by
  intro l
  induction l with
  | nil => simp
  | cons b bs ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [Nat.add_mul, Nat.mul_add]
    have hb := allocationShare_mul_le r b t
    omega

/-- Art. 5(2): the allocated shares never sum to more than the resources available. -/
theorem allocate_sum_le (r m : Nat) (bs : List Nat) :
    (allocate r m bs).1 + (allocate r m bs).2.sum ≤ r := by
  simp only [allocate]
  by_cases ht : m + bs.sum = 0
  · have hz : ∀ b : Nat, allocationShare r b (m + bs.sum) = 0 := by
      intro b; simp [allocationShare, ht]
    have hsum0 : (bs.map (fun b => allocationShare r b (m + bs.sum))).sum = 0 :=
      sum_map_eq_zero _ hz bs
    simp [hz m, hsum0]
  · have h0 : 0 < m + bs.sum := by omega
    have h1 := allocationShare_mul_le r m (m + bs.sum)
    have h2 := allocationShares_mul_le r (m + bs.sum) bs
    have hsum : (allocationShare r m (m + bs.sum) +
        (bs.map (fun b => allocationShare r b (m + bs.sum))).sum) * (m + bs.sum) ≤
        r * m + r * bs.sum := by
      rw [Nat.add_mul]
      omega
    have hT : r * m + r * bs.sum = r * (m + bs.sum) := by rw [Nat.mul_add]
    rw [hT] at hsum
    exact Nat.le_of_mul_le_mul_right hsum h0

/-- Art. 5(2), second sentence: once a loan is fully repaid by Ukraine, including interest and
    other related costs, future resources are allocated to the remaining loans only. -/
def remainingPrincipals (loans : List (Nat × Bool)) : List Nat :=
  (loans.filter (fun p => !p.2)).map (·.1)

/-- Art. 5(2): no loan repaid, the whole list is the allocation base. -/
theorem remainingPrincipals_unrepaid (loans : List (Nat × Bool))
    (h : ∀ p ∈ loans, p.2 = false) : remainingPrincipals loans = loans.map (·.1) := by
  induction loans with
  | nil => simp [remainingPrincipals]
  | cons p ps ih =>
    have hp : p.2 = false := h p (by simp)
    have hps : ∀ q ∈ ps, q.2 = false := fun q hq => h q (by simp [hq])
    unfold remainingPrincipals at ih ⊢
    simp [hp, ih hps]

/-- Art. 5(2): a fully repaid loan drops out of the allocation base. -/
theorem remainingPrincipals_repaid_dropped (loans : List (Nat × Bool)) (p : Nat) :
    remainingPrincipals ((p, true) :: loans) = remainingPrincipals loans := by
  simp [remainingPrincipals]

private theorem sum_filter_fst_le (l : List (Nat × Bool)) :
    ((l.filter (fun p => !p.2)).map (·.1)).sum ≤ (l.map (·.1)).sum := by
  induction l with
  | nil => simp
  | cons p ps ih =>
    by_cases h : p.2
    · simp [h, List.map_cons, List.sum_cons]
      omega
    · simp [h, List.map_cons, List.sum_cons]
      omega

/-- Art. 5(2): fully repaid loans never increase the allocation base. -/
theorem remainingPrincipals_sum_le (loans : List (Nat × Bool)) :
    (remainingPrincipals loans).sum ≤ (loans.map (·.1)).sum := by
  unfold remainingPrincipals
  exact sum_filter_fst_le loans

/-- Art. 5(3), third sentence: if a bilateral loan is not fully disbursed by 31 December 2027, the
    Commission may proportionally reduce its allocation; modelled as a reduced principal never
    above the original. -/
def reducedPrincipal (original disbursed : Nat) : Nat := min original disbursed

/-- Art. 5(3): the proportional reduction never increases the allocation base of the loan. -/
theorem reducedPrincipal_le (o d : Nat) : reducedPrincipal o d ≤ o := Nat.min_le_left o d

/-- Art. 5(3): disbursed by 31 December 2027 includes the day itself. -/
def disbursedByDeadline (d : Date) : Bool := decide (d ≤ disbursementDeadline)

/-- Art. 5(5): the non-repayable support is carried out in euro. -/
def supportCurrency : String := "EUR"

/-- Art. 5(6): all payments are subject to the availability of the Art. 4(1) resources. -/
def paymentPossible (resourcesAvailable : Nat) (amount : Nat) : Bool := decide (amount ≤ resourcesAvailable)

/-- Art. 5(7): the Union assumes no liability for the repayment of eligible bilateral loans. -/
def unionLiableForBilateralLoans : Bool := false

/-! ## Eligibility of bilateral loans (Art. 6) -/

/-- Art. 6(1): timely submission of the agreement text. -/
def submittedInTime (submitted : Date) : Bool := decide (submitted ≤ submissionDeadline)

/-- Art. 6(2)(a): the agreement was not signed before 20 September 2024, that is, signed strictly
    after the cutoff day. -/
def signedAfterCutoff (signed : Date) : Bool := decide (signatureCutoff < signed)

/-- Art. 6(2)(c), read strictly: fully disbursed before 31 December 2027. -/
def disbursedBeforeDeadline (d : Date) : Bool := decide (d < disbursementDeadline)

/-- Art. 6(2) and (3): the three cumulative criteria. The suspensive condition of Art. 6(3) is
    deliberately not an input: it cannot prevent a positive assessment. -/
def criteriaMet (l : BilateralLoan) (submitted : Date) : Bool :=
  submittedInTime submitted && signedAfterCutoff l.signed && l.g7Initiative &&
    disbursedBeforeDeadline l.fullyDisbursedBy

/-- Art. 6(3): a suspensive condition never changes the assessment. -/
theorem suspensive_condition_irrelevant (l : BilateralLoan) (s : Date) :
    criteriaMet l s = criteriaMet { l with suspensiveCondition := !l.suspensiveCondition } s := rfl

/-- Art. 6(2)(a): a signature on 20 September 2024 itself fails the criterion. -/
theorem signed_on_cutoff_fails : signedAfterCutoff signatureCutoff = false := by decide

/-- Art. 6(2)(a): a signature on 21 September 2024 passes. -/
theorem signed_day_after_cutoff_ok : signedAfterCutoff ⟨2024, 9, 21⟩ = true := by decide

/-- Art. 6(1): submission on 1 June 2025 is timely, on 2 June 2025 not. -/
theorem submission_boundary :
    submittedInTime submissionDeadline = true ∧ submittedInTime ⟨2025, 6, 2⟩ = false := by decide

/-- Art. 6(2)(c) against Art. 5(3): 30 December 2027 passes both, 31 December 2027 passes only the
    Art. 5(3) reading. -/
theorem disbursement_boundary :
    disbursedBeforeDeadline ⟨2027, 12, 30⟩ = true ∧ disbursedBeforeDeadline disbursementDeadline = false ∧
    disbursedByDeadline disbursementDeadline = true := by decide

/-- Art. 6(7): the Commission may repeal the implementing decision if the agreement is not in
    force by 30 June 2025 (in force later than that day, or never). -/
def mayRepeal (inForceOn : Option Date) : Bool :=
  match inForceOn with
  | some d => decide (repealDeadline < d)
  | none => true

/-- Art. 6(7): in force on 30 June 2025 itself is still timely; 1 July 2025 or never allows the
    repeal. -/
theorem repeal_boundary :
    mayRepeal (some repealDeadline) = false ∧ mayRepeal (some ⟨2025, 7, 1⟩) = true ∧
    mayRepeal none = true := by decide

/-- Art. 2(3), Art. 6(4) and Art. 6(6): an eligible bilateral loan is one whose criteria are met and
    whose principal, together with the other approved bilateral loans and the MFA Loan, stays
    within the Art. 5(4) ceiling. -/
def eligibleBilateralLoan (l : BilateralLoan) (submitted : Date) (mfaPrincipal : Nat)
    (otherApproved : List Nat) : Bool :=
  criteriaMet l submitted &&
    withinCeiling overallCap (otherApproved.sum + l.principalEuro) mfaPrincipal

/-! ## The ULCM Agreement (Art. 7) -/

/-- Art. 7(2): the agreement for the implementation of the Mechanism (ULCM Agreement) with its
    nine mandatory elements (a) to (i). -/
structure UlcmAgreement where
  /-- Whether the agreement has been concluded with Ukraine (Art. 7(1)). -/
  concluded : Bool
  /-- Art. 7(2)(a): Ukraine must use the support to repay principal, interest and other related
      costs of the MFA Loan or eligible bilateral loans. -/
  useForRepayment : Bool
  /-- Art. 7(2)(b): bank account details of all bilateral lenders. -/
  lenderAccounts : Bool
  /-- Art. 7(2)(c): the Union directly repays the MFA Loan with the support made available for it. -/
  directRepayMfa : Bool
  /-- Art. 7(2)(d): dedicated provisions reflecting Art. 5(7): no Union liability for damage
      caused by Ukraine or third parties in the implementation of eligible bilateral loans. -/
  noUnionLiability : Bool
  /-- Art. 7(2)(e): Ukraine provides proof of entry into force and of discharge of each
      repayment obligation, with the conversion rate used. -/
  proofObligations : Bool
  /-- Art. 7(2)(f): amounts not immediately discharging repayment obligations stay available, with
      accrued interest, until the obligations fall due. -/
  amountsKeptAvailable : Bool
  /-- Art. 7(2)(g): each payment request comes with the remaining amounts due and the available
      amounts under point (f). -/
  requestDetails : Bool
  /-- Art. 7(2)(h): express authorisation for bilateral lenders to make exceptional requests
      under Art. 8(6). -/
  lenderExceptionalRequests : Bool
  /-- Art. 7(2)(i): any other requirements needed for the implementation of the Mechanism. -/
  otherRequirements : Bool
  deriving DecidableEq, Repr

/-- Art. 7(2): the nine mandatory elements (a) to (i) are all present. -/
def UlcmAgreement.complete (a : UlcmAgreement) : Bool :=
  a.useForRepayment && a.lenderAccounts && a.directRepayMfa && a.noUnionLiability &&
    a.proofObligations && a.amountsKeptAvailable && a.requestDetails &&
    a.lenderExceptionalRequests && a.otherRequirements

/-- Art. 7(1): non-repayable support is granted only after conclusion of a complete ULCM Agreement. -/
def supportGranted (a : UlcmAgreement) : Bool := a.concluded && a.complete

/-- Art. 7(1): an agreement missing one mandatory element grants no support. -/
theorem no_support_if_incomplete (a : UlcmAgreement) (h : a.useForRepayment = false) :
    supportGranted a = false := by
  simp [supportGranted, UlcmAgreement.complete, h]

/-- Art. 7(3): the ULCM Agreement must be amended when a new eligible bilateral loan arises. -/
def amendmentRequired (newEligibleBilateralLoan : Bool) : Bool := newEligibleBilateralLoan

/-! ## Disbursement of the non-repayable support (Art. 8) -/

/-- Art. 8(1): Ukraine may submit a request twice a year: at most two requests per calendar
    year. -/
def requestsPerYearOk (year : Nat) (requests : List Date) : Bool :=
  (requests.filter (fun r => r.year == year)).length ≤ 2

/-- Art. 8(2)(b): the total disbursements together with accrued interest must not exceed the total
    amount due to the lender. -/
def withinAmountDue (disbursed interest due : Nat) : Bool := decide (disbursed + interest ≤ due)

/-- Art. 8(2)(a), (c) and Art. 8(3): the release for the MFA Loan needs the Art. 11(1)
    precondition, available resources, the Art. 8(2)(b) check and ULCM Agreement compliance. -/
def mfaReleaseOk (preconditionMet resourcesAvailable : Bool) (disbursed interest due : Nat)
    (a : UlcmAgreement) : Bool :=
  preconditionMet && resourcesAvailable && withinAmountDue disbursed interest due &&
    supportGranted a

/-- Art. 8(2)(b), (c): the release for one eligible bilateral loan needs available resources, the
    Art. 8(2)(b) check and ULCM Agreement compliance. The Art. 11(1) precondition is NOT an input:
    under Art. 8(2)(a) it is applicable only as regards the MFA Loan. -/
def bilateralReleaseOk (resourcesAvailable : Bool) (disbursed interest due : Nat)
    (ulcmCompliant : Bool) : Bool :=
  resourcesAvailable && withinAmountDue disbursed interest due && ulcmCompliant

/-- Art. 8(2)(a) with Art. 11(5): a failed precondition suspends the MFA Loan and the MFA-related
    Mechanism release. -/
theorem precondition_suspends_mfa_release (res : Bool) (d i due : Nat) (a : UlcmAgreement) :
    mfaReleaseOk false res d i due a = false := by
  simp [mfaReleaseOk]

/-- Art. 8(2)(a) with Art. 11(5): the same failed precondition leaves the bilateral-loan releases
    unaffected (they do not depend on it); a fully compliant bilateral release is still
    possible. -/
theorem precondition_does_not_suspend_bilateral_release :
    bilateralReleaseOk true 100 5 105 true = true := by
  decide

/-- Art. 8(3): the amount disbursed equals the resources available under Art. 4(1). -/
def disbursedAmount (resourcesAvailable : Nat) : Nat := resourcesAvailable

/-- Art. 8(3): disbursement is capped by, and equal to, the available resources. -/
theorem disbursedAmount_eq (r : Nat) : disbursedAmount r = r := rfl

/-- Art. 8(4): where the amount made available for the MFA Loan exceeds the amount due, the excess
    (Nat subtraction, 0 when there is none) may be used for early repayment under Art. 15(2)(e)
    or retained exclusively for future MFA repayment. -/
def mfaExcess (allocated due : Nat) : Nat := allocated - due

/-- Art. 8(4): no excess when the allocation does not exceed the amount due. -/
theorem mfaExcess_eq_zero_of_le (a d : Nat) (h : a ≤ d) : mfaExcess a d = 0 := by
  unfold mfaExcess; omega

/-- Art. 8(6): exceptional requests for payment by bilateral lenders, for duly justified reasons. -/
def exceptionalLenderRequestAllowed (dulyJustified : Bool) : Bool := dulyJustified

/-! ## The MFA Loan (Arts. 9 and 10) -/

/-- Art. 9(3): the MFA Loan is available from entry into force until 31 December 2024. -/
def mfaAvailableOn (d : Date) : Bool := decide (entryIntoForce ≤ d) && decide (d ≤ mfaAvailabilityEnd)

/-- Art. 9(3): availability ends on 31 December 2024 and never resumes. -/
theorem mfa_availability_window :
    mfaAvailableOn entryIntoForce = true ∧ mfaAvailableOn mfaAvailabilityEnd = true ∧
    mfaAvailableOn ⟨2025, 1, 1⟩ = false := by
  rw [entryIntoForce_eq]; decide

/-- Art. 9(3): one instalment, disbursed in one or more tranches, all by 31 December 2025. -/
def tranchesTimely (disbursementDates : List Date) : Bool :=
  disbursementDates.all (fun d => decide (d ≤ trancheDeadline))

/-- Art. 10(1): the maximum amount of the MFA Loan: EUR 35 000 000 000, in euro cents. -/
def mfaMax : Nat := 3500000000000

/-- Art. 10(1): where (35 billion + approved eligible bilateral loans + stated G7 intentions)
    exceeds EUR 45 billion, the MFA Loan maximum is reduced by the value of the excess. Written
    as `overallCap + mfaMax - total`, which equals `mfaMax - (total - overallCap)` and clamps at
    0 when the excess exceeds EUR 35 billion (Nat subtraction). -/
def mfaEffectiveMax (approvedBilateral statedIntentions : Nat) : Nat :=
  if mfaMax + approvedBilateral + statedIntentions ≤ overallCap then mfaMax
  else overallCap + mfaMax - (mfaMax + approvedBilateral + statedIntentions)

/-- Art. 10(1) with Arts. 5(4) and 6(6): as long as the other loans and intentions alone stay
    within EUR 45 billion (which Art. 6(6) guarantees together with the MFA Loan), the reduced
    maximum keeps the combined sum within the EUR 45 billion ceiling. -/
theorem mfaEffectiveMax_within_cap (b i : Nat) (h : b + i ≤ overallCap) :
    mfaEffectiveMax b i + b + i ≤ overallCap := by
  simp only [mfaEffectiveMax, mfaMax, overallCap]
  by_cases hc : 3500000000000 + b + i ≤ 4500000000000
  · simp [hc]
  · simp [hc]
    have e : (4500000000000 + 3500000000000) - (3500000000000 + b + i) = 4500000000000 - (b + i) := by
      rw [show 3500000000000 + b + i = (b + i) + 3500000000000 by omega]
      omega
    have hbi : b + i ≤ 4500000000000 := by
      unfold overallCap at h; exact h
    rw [e, Nat.add_assoc, Nat.sub_add_cancel hbi]
    exact Nat.le_refl _

/-- Art. 10(1): when the other loans and intentions are at most EUR 10 billion, the excess is zero
    and the MFA Loan keeps its full EUR 35 billion maximum. -/
theorem mfaEffectiveMax_full (b i : Nat) (h : b + i ≤ overallCap - mfaMax) :
    mfaEffectiveMax b i = mfaMax := by
  simp only [overallCap, mfaMax] at h
  simp only [mfaEffectiveMax, mfaMax, overallCap]
  by_cases hc : 3500000000000 + b + i ≤ 4500000000000
  · simp [hc]
  · simp [hc]; omega

/-- Art. 10(1): with EUR 10 billion of approved bilateral loans and EUR 500 million of stated
    intentions, the excess over EUR 45 billion is EUR 500 million and the MFA maximum drops to
    EUR 34.5 billion. -/
theorem mfaEffectiveMax_reduced :
    mfaEffectiveMax 1000000000000 50000000000 = 3450000000000 := by decide

/-- Art. 10(1): the boundary: exactly EUR 10 billion of other loans keeps the full maximum, one
    euro cent more reduces it. -/
theorem mfaEffectiveMax_boundary :
    mfaEffectiveMax 1000000000000 0 = mfaMax ∧ mfaEffectiveMax 1000000000001 0 = mfaMax - 1 := by
  decide

/-- Art. 10(2): if financing needs decrease fundamentally, the Commission may reduce or cancel
    the MFA Loan; modelled as a reduction never above the original maximum. -/
def reducedMfa (original reduced : Nat) : Bool := decide (reduced ≤ original)

/-- Art. 10(3): the MFA Loan has a maximum duration of 45 years. -/
def maxDurationYears : Nat := 45

/-- Art. 10(3): the final repayment falls within 45 years of the disbursement. -/
def maturityOk (disbursed finalRepayment : Date) : Bool :=
  decide (finalRepayment ≤ disbursed.addMonths (12 * maxDurationYears))

/-- Art. 10(3): disbursed on 31 December 2025, the loan may run until 31 December 2070, not one
    day further. -/
theorem maturity_boundary :
    maturityOk ⟨2025, 12, 31⟩ ⟨2070, 12, 31⟩ = true ∧ maturityOk ⟨2025, 12, 31⟩ ⟨2071, 1, 1⟩ = false := by
  decide

/-! ## Precondition, memorandum and release decision (Arts. 11 to 13) -/

/-- Art. 11(1): the elements of the precondition for granting the MFA Loan. -/
structure Precondition where
  /-- Effective democratic mechanisms are upheld and respected. -/
  democraticMechanisms : Bool
  /-- Including a multi-party parliamentary system. -/
  multiPartyParliament : Bool
  /-- The rule of law. -/
  ruleOfLaw : Bool
  /-- Respect for human rights is guaranteed. -/
  humanRights : Bool
  /-- Including the rights of persons belonging to minorities. -/
  minorityRights : Bool
  deriving DecidableEq, Repr

/-- Art. 11(1): the precondition is met only if every element is. -/
def Precondition.met (p : Precondition) : Bool :=
  p.democraticMechanisms && p.multiPartyParliament && p.ruleOfLaw && p.humanRights &&
    p.minorityRights

/-- Art. 11(1): a precondition met in every respect (non-vacuity witness). -/
def Precondition.full : Precondition := ⟨true, true, true, true, true⟩

/-- Art. 11(1): the multi-party parliamentary system is indispensable. -/
theorem precondition_needs_multiparty (p : Precondition) (h : p.multiPartyParliament = false) :
    p.met = false := by
  simp [Precondition.met, h]

/-- Art. 11(5): where the precondition is not or no longer met, disbursements of the MFA Loan and
    the release of Mechanism support as it pertains to the MFA Loan are suspended. -/
def mfaSuspended (p : Precondition) : Bool := !p.met

/-- Art. 11(5): an unmet precondition suspends the MFA Loan and its Mechanism support. -/
theorem unmet_precondition_suspends (p : Precondition) (h : p.met = false) :
    mfaSuspended p = true := by
  simp [mfaSuspended, h]

/-- Art. 12(1) to (3): the memorandum of understanding with the policy conditions. -/
structure Mou where
  /-- Art. 12(2): consistency with the qualitative and quantitative steps in the Annex to
      Implementing Decision (EU) 2024/1447 and amendments. -/
  consistentWith2024_1447 : Bool
  /-- Art. 12(2): the commitment to promote cooperation on the recovery, reconstruction and
      modernisation of Ukraine's defence industry. -/
  defenceIndustry : Bool
  /-- Art. 12(3): approval of the MoU signature by implementing act under the examination
      procedure of Art. 16(2). -/
  examinationApproved : Bool
  deriving DecidableEq, Repr

/-- Art. 12(2) and (3): the MoU is in order. -/
def Mou.ok (m : Mou) : Bool :=
  m.consistentWith2024_1447 && m.defenceIndustry && m.examinationApproved

/-- Art. 13(2): the release of the instalment requires the Art. 11(1) precondition and the
    satisfactory fulfilment of the MoU policy conditions; Art. 13(3) allows alignment with Pillar I
    of the Ukraine Facility (not modelled further). -/
def releaseInstalmentOk (p : Precondition) (mouFulfilled : Bool) : Bool := p.met && mouFulfilled

/-- Art. 13(2)(a): no release of the instalment without the precondition. -/
theorem no_release_without_precondition (p : Precondition) (m : Bool) (h : p.met = false) :
    releaseInstalmentOk p m = false := by
  simp [releaseInstalmentOk, h]

/-! ## Borrowing and lending operations (Art. 14) -/

/-- Art. 14(1): the Commission borrows on the capital markets or from financial institutions on
    behalf of the Union (Financial Regulation Art. 224). -/
def borrowsOnCapitalMarkets : Bool := true

/-- Art. 14(2): the MFA Loan is not supported by the External Action Guarantee. -/
def externalActionGuarantee : Bool := false

/-- Art. 14(2): no provisioning for the MFA Loan; the rate is 0 %, in basis points. -/
def provisioningRateBp : Nat := 0

/-- Art. 14(3): amounts suspended under Art. 11(5) are available to support the repayment of
    Union borrowing operations. -/
def suspendedAmountsForBorrowing (suspended : Nat) : Nat := suspended

/-- Art. 14(3): using suspended amounts for Union borrowing repayment does not release Ukraine
    from its liability to repay the MFA Loan. -/
def ukraineLiabilityReleased : Bool := false

/-! ## The MFA Loan Agreement and the repayment waterfall (Art. 15) -/

/-- Art. 15(1) and 15(2): the MFA Loan Agreement with its required elements. -/
structure MfaLoanAgreement where
  /-- Art. 15(2)(a): the Ukraine Facility framework agreement rights, responsibilities and
      obligations apply. -/
  ukraineFacilityFramework : Bool
  /-- Art. 15(2)(b): the same management and control systems as in the Ukraine Plan. -/
  ukrainePlanSystems : Bool
  /-- Art. 15(2)(c): early repayment where fraud, corruption or other illegal activity
      detrimental to the Union's financial interests is established. -/
  earlyRepaymentFraud : Bool
  /-- Art. 15(2)(d): Ukraine continues to respect the Art. 11(1) precondition. -/
  preconditionRespected : Bool
  /-- Art. 15(2)(e): the Art. 8(4) excess may be used for early repayment at the Commission's
      initiative or, with its approval, on Ukraine's request. -/
  excessEarlyRepayment : Bool
  /-- Art. 15(2)(f): the detailed repayment arrangements based on the waterfall structure. -/
  waterfallDefined : Bool
  deriving DecidableEq, Repr

/-- Art. 15(2): all required elements are present. -/
def MfaLoanAgreement.ok (a : MfaLoanAgreement) : Bool :=
  a.ukraineFacilityFramework && a.ukrainePlanSystems && a.earlyRepaymentFraud &&
    a.preconditionRespected && a.excessEarlyRepayment && a.waterfallDefined

/-- Art. 15(2)(f): the four-step repayment waterfall applied to an amount `due`: returns the
    amounts covered by (i) ULCM non-repayable support, (ii) retained excess amounts, (iii) war
    reparations or an equivalent settlement, and (iv) Ukraine's residual liability. -/
def waterfall (due ulcm retained reparations : Nat) : Nat × Nat × Nat × Nat :=
  let s1 := min due ulcm
  let r1 := due - s1
  let s2 := min r1 retained
  let r2 := r1 - s2
  let s3 := min r2 reparations
  (s1, s2, s3, r2 - s3)

/-- Art. 15(2)(f): the four waterfall steps together cover exactly the amount due. -/
theorem waterfall_sum (d u r w : Nat) :
    (waterfall d u r w).1 + (waterfall d u r w).2.1 + (waterfall d u r w).2.2.1 +
      (waterfall d u r w).2.2.2 = d := by
  simp only [waterfall]
  omega

/-- Art. 15(2)(f)(ii): retained amounts are tapped only when the ULCM support is insufficient,
    that is when `ulcm < due`. -/
theorem waterfall_step2_only_after_step1 (d u r w : Nat)
    (h : 0 < (waterfall d u r w).2.1) : u < d := by
  simp only [waterfall] at h
  omega

/-- Art. 15(2)(f)(iii): war reparations are tapped only when steps (i) and (ii) are insufficient,
    that is when `ulcm + retained < due`. -/
theorem waterfall_step3_only_after_steps12 (d u r w : Nat)
    (h : 0 < (waterfall d u r w).2.2.1) : u + r < d := by
  simp only [waterfall] at h
  omega

/-- Art. 15(2)(f)(iv): Ukraine's residual liability is zero exactly when the first three steps
    suffice. -/
theorem waterfall_residual_iff (d u r w : Nat) :
    (waterfall d u r w).2.2.2 = 0 ↔ d ≤ u + r + w := by
  simp only [waterfall]
  omega

/-! ## Committee procedure, reporting and entry into force (Arts. 16 to 18) -/

/-- Art. 16(1) and (2): the Commission is assisted by a committee within the meaning of Regulation
    (EU) No 182/2011, and Art. 5 of that Regulation (examination procedure) applies. -/
def examinationProcedureApplies : Bool := true

/-- Art. 17(2): the annual report is due by 30 June; e.g. the 2025 report by 30 June 2025. -/
theorem annualReport_example : annualReportDeadline 2025 = ⟨2025, 6, 30⟩ := rfl

/-- Art. 17(3): the ex post evaluation is due by 31 December 2027. -/
theorem expostEvaluation_eq : expostEvaluationDeadline = ⟨2027, 12, 31⟩ := rfl

/-- Art. 18: the Regulation is binding in its entirety and directly applicable in all Member
    States. -/
def directlyApplicable : Bool := true

end EuLaw.Programmes.UkraineLoanMechanism
