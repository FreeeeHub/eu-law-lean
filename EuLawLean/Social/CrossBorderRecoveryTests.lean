import EuLawLean.Social.CrossBorderRecovery

/-!
# Tests: assistance with cross-border recovery under Regulation (EC) No 987/2009 (Arts. 75 to
86a, Art. 94a(3))

Concrete cases checked at build time. Amounts are illustrative amounts in euros, not actual
national figures; no minimum threshold has been checked against an actual decision or
implementing act. No public holiday is assumed (`[]`).
-/

namespace EuLaw.Social.CrossBorderRecoveryTests

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social.CrossBorderRecovery

/-! ## Dates and versions -/

-- A Belgian institution asks a Portuguese institution to recover contributions on
-- 12 December 2026: the old Section 3 applies (Art. 94a(3)); on 2 November 2028, the new one.
#guard sectionVersion ⟨2026, 12, 12⟩ == .current
#guard sectionVersion ⟨2028, 11, 2⟩ == .reformed
-- Art. 75(4) and Art. 85a already apply on 12 December 2026, not on 31 October 2026.
#guard mayInformOfRefund ⟨2026, 12, 12⟩ true
#guard !mayInformOfRefund ⟨2026, 10, 31⟩ true
-- The minimum threshold: Administrative Commission until 31 October 2026, then the
-- Commission (Art. 86a(1)(f)).
#guard thresholdBody ⟨2026, 10, 31⟩ == .administrativeCommission
#guard thresholdBody ⟨2026, 11, 1⟩ == .commission
-- With an illustrative threshold of 350, a claim of 350 may be the subject of a request, one
-- of 349 may not; without a threshold, any amount.
#guard reachesThreshold (some 350) 350
#guard !reachesThreshold (some 350) 349
#guard reachesThreshold none 1

/-! ## Art. 75(1): the claim -/

-- Unduly paid unemployment benefit of 4200, with 180 of interest and a fine of 300.
def benefitClaim : Claim :=
  { kind := .undueBenefits, principal := 4200, interest := 180, penalties := 300,
    dueDate := ⟨2027, 2, 28⟩ }
#guard benefitClaim.amount == 4680

/-! ## Arts. 76 and 77 -/

#guard ({} : InfoRequest).conditionsMet
-- Information the requested party could not obtain for its own claims.
#guard !({ obtainableForOwnClaims := false } : InfoRequest).conditionsMet
-- Old text: any complete request for notification; new text: only if the applicant party
-- cannot notify itself, or only with disproportionate difficulties.
#guard ({} : NotificationRequest).conditionsMet .current
#guard !({} : NotificationRequest).conditionsMet .reformed
#guard ({ unableToNotify := true } : NotificationRequest).conditionsMet .reformed
#guard directNotificationProvided .reformed && !directNotificationProvided .current

/-! ## Art. 78: request for recovery -/

-- A French institution made a request on 15 March 2027, domestic procedures having been
-- applied and being insufficient: admissible under the old text.
def oldRequest : RecoveryRequest := { made := ⟨2027, 3, 15⟩ }
#guard oldRequest.admissible
-- The same domestic procedures would have paid in full: inadmissible under the old text,
-- admissible under the new one (request made on 15 March 2029).
#guard !{ oldRequest with domesticInsufficient := false }.admissible
#guard { oldRequest with made := ⟨2029, 3, 15⟩, domesticInsufficient := false }.admissible
-- New text: no domestic procedure applied, no assets in France, a bank account known in
-- Luxembourg: admissible.
def noAssets : RecoveryRequest :=
  { made := ⟨2029, 3, 15⟩, domesticApplied := false, noAssetsAtHome := true,
    assetsInRequestedState := true }
#guard noAssets.admissible
-- Without the information on assets in Luxembourg: not admissible.
#guard !{ noAssets with assetsInRequestedState := false }.admissible
-- Under the old text, not applying domestic procedures was never admissible.
#guard !{ noAssets with made := ⟨2027, 3, 15⟩ }.admissible
-- A contested claim, recovery requested under Art. 81(2) and allowed by both laws: enough
-- under the old text, the new text also requires reasons.
def contestedRequest : RecoveryRequest :=
  { made := ⟨2029, 3, 15⟩, contested := true, contestedRecoveryAllowed := true }
#guard !contestedRequest.admissible
#guard { contestedRequest with reasoned := true }.admissible
#guard { contestedRequest with made := ⟨2027, 3, 15⟩ }.admissible
-- Limitation expired under the applicant party's legislation.
#guard !{ oldRequest with limitationExpired := true }.admissible

/-! ## Arts. 79 and 80 -/

-- Old text: request received on Monday 15 March 2027, recognition to be completed if
-- possible by Tuesday 15 June 2027. New text: no recognition.
#guard (recognitionDeadline [] .current ⟨2027, 3, 15⟩).map Date.ofDays == some ⟨2027, 6, 15⟩
#guard recognitionDeadline [] .reformed ⟨2029, 3, 15⟩ == none
#guard !mayRefuseRecognition .current true && mayRefuseRecognition .current false
#guard !mayRefuseRecognition .reformed false
-- A uniform instrument without the period during which enforcement is possible.
def instrument : UniformInstrument :=
  { person := true, office := true, initialInstrument := true, description := true,
    notificationDate := true, enforcementPeriod := false }
#guard !instrument.complete
#guard { instrument with enforcementPeriod := true }.complete
-- Late-payment interest: from recognition on 1 June 2027 (old), from receipt of the request
-- on 15 March 2029 (new).
#guard lateInterestFrom .current ⟨2027, 3, 15⟩ ⟨2027, 6, 1⟩ == ⟨2027, 6, 1⟩
#guard lateInterestFrom .reformed ⟨2029, 3, 15⟩ ⟨2029, 6, 1⟩ == ⟨2029, 3, 15⟩
-- Time to pay without consulting the applicant party: only under the new text.
#guard !timeToPayAllowed .current true false
#guard timeToPayAllowed .reformed true false

-- 3000 recovered, costs of 200 of which 50 recovered from the debtor.
def proceeds : Proceeds := { recovered := 3000, costs := 200, costsFromDebtor := 50 }
-- Old text: 3000 remitted, the requested party bears 150.
#guard proceeds.remitted .current == 3000
#guard proceeds.borneByRequested .current == 150
-- New text: 150 deducted, 2850 remitted, nothing borne by the requested party.
#guard proceeds.deducted .reformed == 150
#guard proceeds.remitted .reformed == 2850
#guard proceeds.borneByRequested .reformed == 0
-- Only 100 recovered: 100 deducted, the applicant party reimburses the remaining 50.
#guard { proceeds with recovered := 100 }.remitted .reformed == 0
#guard { proceeds with recovered := 100 }.reimbursed .reformed == 50
-- The parties agreed to waive the reimbursement: 3000 remitted, 150 borne by the requested
-- party.
#guard { proceeds with agreement := .waived }.remitted .reformed == 3000
#guard { proceeds with agreement := .waived }.borneByRequested .reformed == 150
-- Old text: a specific arrangement for 100 where the recovery posed a specific problem.
#guard { proceeds with agreement := .specific 100, specialCase := true }.reimbursed .current
  == 100

/-! ## Arts. 81 and 81a -/

#guard forum .reformed .requestedNotification == some .requestedState
#guard forum .current .requestedNotification == none
#guard forum .current .claim == some .applicantState
#guard enforcementSuspended true false
#guard !enforcementSuspended true true
-- The debtor wins: the applicant party reimburses 2000 recovered and 120 of compensation.
#guard applicantReimbursement true 2000 120 == 2120
-- Amendment after the instrument was held invalid: measures cannot continue on the revised
-- instrument; another amendment reducing the claim to 800: measures continue up to 800.
#guard Amendment.continuation (.decision true) == .stop
#guard Amendment.continuation (.decision false) == .mayContinue
#guard Amendment.continuation .other == .continues
#guard continuedMeasures 2500 800 == 800

/-! ## Art. 82: age of the claim -/

-- Claim due on 15 January 2022, instrument established on 1 March 2025, never contested.
def age : ClaimAge := { dueDate := ⟨2022, 1, 15⟩, instrumentDate := ⟨2025, 3, 1⟩ }
-- Initial request on 1 November 2028 (old text): five years from 1 March 2025, not too old.
#guard !age.tooOld (sectionVersion ⟨2028, 11, 1⟩) ⟨2028, 11, 1⟩
-- Initial request on 2 November 2028 (new text): more than five years after the due date.
#guard age.tooOld (sectionVersion ⟨2028, 11, 2⟩) ⟨2028, 11, 2⟩
-- New text: exactly five years after the due date is not "more than five years".
#guard !age.tooOld .reformed ⟨2027, 1, 15⟩
#guard age.tooOld .reformed ⟨2027, 1, 16⟩
-- New text: an instalment plan accepted until 31 December 2026 moves the start; a request on
-- 1 March 2030 is in time, but the ten-year cap from the due date ends on 15 January 2032.
def planned : ClaimAge := { age with planEnd := some ⟨2026, 12, 31⟩ }
#guard !planned.tooOld .reformed ⟨2030, 3, 1⟩
#guard planned.tooOld .reformed ⟨2032, 1, 16⟩
-- Still contested at the request: under the old text no five-year limit runs yet; under the
-- new text, the ten-year cap still applies.
def pending : ClaimAge := { age with contestPending := true }
#guard !pending.tooOld .current ⟨2040, 1, 1⟩
#guard pending.tooOld .reformed ⟨2032, 1, 16⟩
-- Hardship releases from recovery, not from information.
#guard !obliged .recovery true true age ⟨2027, 6, 1⟩
#guard obliged .information true true age ⟨2027, 6, 1⟩

/-! ## Arts. 83, 84, 85(3) and 85a -/

#guard limitationLaw .enforcementMeasures == .requestedState
-- Old text: a reasoned request, measures permitted by the requested State's law.
#guard ({ made := ⟨2027, 6, 1⟩, reasoned := true } : PrecautionaryRequest).conditionsMet
-- New text: the same request for an uncontested claim with an instrument is outside Art. 84.
#guard !({ made := ⟨2029, 6, 1⟩, reasoned := true } : PrecautionaryRequest).conditionsMet
def contestedPrecaution : PrecautionaryRequest :=
  { made := ⟨2029, 6, 1⟩, reasoned := true, contested := true }
#guard contestedPrecaution.conditionsMet
#guard unfoundedLiability true 300 1200 == 1500
-- Presence of officials by agreement and with written authority, from 1 November 2026.
def presence : Presence := { agreed := true, writtenAuthority := true }
#guard presence.allows ⟨2026, 12, 12⟩ .offices
#guard !presence.allows ⟨2026, 10, 1⟩ .offices
#guard !presence.allows ⟨2026, 12, 12⟩ .interviews
#guard { presence with interviewsAgreed := true, requestedLawPermits := true }.allows
  ⟨2026, 12, 12⟩ .interviews

end EuLaw.Social.CrossBorderRecoveryTests
