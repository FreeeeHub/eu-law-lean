import EuLawLean.CriminalProcedure.TransferOfProceedings

/-!
# Tests for Regulation (EU) 2024/3011 (Transfer of Proceedings in Criminal Matters)

Worked cases for `TransferOfProceedings.lean`: the key dates of Art. 36 and Arts. 25 to 34, the
Art. 8(8) and Art. 13 time-limits, the mandatory and optional refusal grounds of Art. 12, the
Art. 22(8) penalty cap, and the three points of Art. 16(1) as corrected by 32024R3011R(01).
-/

namespace EuLaw.CriminalProcedure.TransferOfProceedingsTests

open EuLaw.Time EuLaw.CriminalProcedure.TransferOfProceedings

/-! ## Key dates (Arts. 25, 28, 30, 32, 33, 34, 35, 36) -/

-- Art. 36: publication on 18.12.2024, entry into force on 7.1.2025 (twentieth day after).
#guard published == ⟨2024, 12, 18⟩
#guard entryIntoForce == ⟨2025, 1, 7⟩
example : entryIntoForce = ⟨2025, 1, 7⟩ := entryIntoForce_eq

-- Arts. 36(2), 35: application from 1.2.2027.
#guard applicationDate == ⟨2027, 2, 1⟩
-- Art. 25(1): implementing acts by 8.1.2027.
#guard implementingActsDeadline == ⟨2027, 1, 8⟩
-- Art. 33(1): the 1972/1959 Conventions replaced from 1.2.2027.
#guard conventionsReplaced == ⟨2027, 2, 1⟩
-- Art. 33(2) as corrected by R(01): bilateral agreements from 1.2.2027 (not after 7.1.2025).
#guard bilateralAgreementsDate == ⟨2027, 2, 1⟩
-- Art. 32(1) and Art. 33(3): notifications by 1.2.2027.
#guard notificationsDeadline == ⟨2027, 2, 1⟩
-- Art. 30(2): delegated power from 1.2.2027.
#guard delegatedPowerFrom == ⟨2027, 2, 1⟩
-- Art. 28(5): statistics from 1.2.2028.
#guard statisticsStart == ⟨2028, 2, 1⟩
-- Art. 34: Commission report by 1.2.2033.
#guard commissionReportDeadline == ⟨2033, 2, 1⟩

-- Chronological ordering of all key dates.
example : published < entryIntoForce ∧ entryIntoForce < applicationDate := by decide
example : implementingActsDeadline < applicationDate ∧ applicationDate < statisticsStart ∧
    statisticsStart < commissionReportDeadline := by decide
example := allKeyDates_ordered

/-! ## Art. 8(8) and Art. 13: time-limits -/

#guard acknowledgementDays == 7
#guard decisionDays == 60
#guard extensionDays == 30
#guard extendedDecisionDays == 90
#guard opinionDays == 10
#guard remedyDays == 15
#guard remedyDecisionDays == 60
example := timeLimits_ordered

-- Receipt on 1 March 2027: acknowledgement due 8 March, decision due 30 April (60 days),
-- extended decision due 30 May (90 days).
#guard acknowledgementDeadline ⟨2027, 3, 1⟩ == Date.toDays ⟨2027, 3, 8⟩
#guard decisionDeadline ⟨2027, 3, 1⟩ == Date.toDays ⟨2027, 4, 30⟩
#guard extendedDecisionDeadline ⟨2027, 3, 1⟩ == Date.toDays ⟨2027, 5, 30⟩
-- Art. 17(2): remedy due 16 March 2027 (15 days after receipt of the reasoned decision).
#guard remedyDeadline ⟨2027, 3, 1⟩ == Date.toDays ⟨2027, 3, 16⟩
-- Art. 13(3): privilege waived on 20 March 2027, so the 60-day clock ends on 19 May 2027.
#guard decisionDeadlineWaiver ⟨2027, 3, 1⟩ ⟨2027, 3, 20⟩ true == Date.toDays ⟨2027, 5, 19⟩
#guard decisionDeadlineWaiver ⟨2027, 3, 1⟩ ⟨2027, 3, 20⟩ false == Date.toDays ⟨2027, 4, 30⟩

example : decisionDeadline ⟨2027, 3, 1⟩ ≤ extendedDecisionDeadline ⟨2027, 3, 1⟩ := by
  decide
example : decisionDeadline ⟨2027, 3, 1⟩ ≤ decisionDeadline ⟨2027, 3, 10⟩ := by
  exact decisionDeadline_mono (by decide)
example : decisionDeadline ⟨2027, 3, 1⟩ ≤ decisionDeadlineWaiver ⟨2027, 3, 1⟩ ⟨2027, 3, 20⟩
    true := waiver_postpones_deadline _ _ (by decide)

/-! ## Art. 12: mandatory vs optional refusal grounds -/

-- Art. 12(1)(b): ne bis in idem forces refusal.
def mandatoryNeBis : MandatoryRefusal := { neBisInIdem := true }
#guard mandatoryNeBis.any
#guard mustRefuse mandatoryNeBis
#guard mayRefuse mandatoryNeBis {}

-- Art. 12(2)(b): "not in the interests of justice" alone permits but does not force refusal.
def optionalOnly : OptionalRefusal := { notInterestsOfJustice := true }
#guard ({} : MandatoryRefusal).any == false
#guard mustRefuse {} == false
#guard mayRefuse {} optionalOnly

-- Art. 12(1)(g): no jurisdiction also forces refusal.
#guard mustRefuse ({ noJurisdiction := true } : MandatoryRefusal)
-- Art. 12(2)(a): privilege or immunity alone does not force refusal.
#guard mustRefuse {} == false
#guard mayRefuse {} ({ privilegeOrImmunity := true } : OptionalRefusal)

example : mustRefuse ({ statuteBarred := true } : MandatoryRefusal) = true ∧
    mayRefuse ({ statuteBarred := true } : MandatoryRefusal) {} = true :=
  mandatory_forces_refusal _ _ (by decide)
example : mustRefuse ({} : MandatoryRefusal) = false ∧
    mayRefuse ({} : MandatoryRefusal) optionalOnly = true :=
  optional_does_not_force _ _ (by decide) (by decide)
example := refusal_grounds_counterexample

/-! ## Art. 22(8): the penalty cap -/

-- Jurisdiction exclusively based on Art. 3: capped at the requesting State's maximum.
#guard effectiveMaxPenalty 10 5 true == 5
#guard effectiveMaxPenalty 3 8 true == 3
-- No Art. 3-exclusive jurisdiction: the requested State's domestic maximum applies.
#guard effectiveMaxPenalty 10 5 false == 10

example : effectiveMaxPenalty 10 5 true ≤ 5 ∧ effectiveMaxPenalty 10 5 true ≤ 10 := by
  exact ⟨effectiveMaxPenalty_le_requesting 10 5, effectiveMaxPenalty_le_domestic 10 5 true⟩
example : ∀ d r : Nat, effectiveMaxPenalty d r true ≤ d ∧ effectiveMaxPenalty d r true ≤ r := by
  intro d r
  exact ⟨effectiveMaxPenalty_le_domestic d r true, effectiveMaxPenalty_le_requesting d r⟩

-- Art. 22(8), second sentence: the requesting maximum is considered only where the offence was
-- committed in the requesting State and that benefits the accused.
#guard mayConsiderRequestingMax true true
#guard !mayConsiderRequestingMax true false
#guard !mayConsiderRequestingMax false true

/-! ## Art. 16(1) as corrected by 32024R3011R(01): three points (a), (b), (c) -/

def fullVictimInfo : VictimInfoAccept :=
  { informDecision := true, provideReasonedCopy := true, informRemedy := true }
#guard fullVictimInfo.complete
-- Dropping any one of the three points breaks completeness.
#guard !({ fullVictimInfo with informDecision := false } : VictimInfoAccept).complete
#guard !({ fullVictimInfo with provideReasonedCopy := false } : VictimInfoAccept).complete
#guard !({ fullVictimInfo with informRemedy := false } : VictimInfoAccept).complete

example : fullVictimInfo.informDecision = true ∧ fullVictimInfo.provideReasonedCopy = true ∧
    fullVictimInfo.informRemedy = true :=
  (victimInfo_complete_iff fullVictimInfo).mp (by decide)
example := victimInfo_incomplete_without_one_point

-- Art. 15(1) for the suspect or accused person has the same three-point structure.
def fullSuspectInfo : SuspectInfoAccept :=
  { informDecision := true, provideReasonedCopy := true, informRemedy := true }
#guard fullSuspectInfo.complete
#guard !({ fullSuspectInfo with provideReasonedCopy := false } : SuspectInfoAccept).complete

/-! ## Arts. 2 to 11, 14 to 24, 26 to 35: further worked cases -/

-- Art. 2(3)(b): an "other" requesting authority needs validation before transmission.
#guard validationRequired .otherValidated
#guard !validationRequired .judicial
-- Art. 2(4), second paragraph: the common-law facilitating authority.
#guard commonLawFacilitatingAuthority true true
#guard !commonLawFacilitatingAuthority false true
#guard !commonLawFacilitatingAuthority true false

-- Art. 3(2): exclusive Art. 3 jurisdiction is exercised only on a transfer request.
#guard mayExerciseArt3 true true
#guard !mayExerciseArt3 true false
#guard mayExerciseArt3 false false
example := art3_requires_request

-- Art. 5(3): a proposal creates no obligation.
#guard !proposalCreatesObligation

-- Art. 6(3) exceptions: confidentiality, unreachable, own proposal.
#guard suspectInformingRequired false false false
#guard !suspectInformingRequired true false false
#guard !suspectInformingRequired false true false
#guard !suspectInformingRequired false false true
-- Art. 7(2): same for the victim, without the "unreachable" exception.
#guard victimInformingRequired false false
#guard !victimInformingRequired true false
#guard !victimInformingRequired false true

-- Art. 10: withdrawal possible only before the Art. 11(1) decision.
#guard mayWithdraw false
#guard !mayWithdraw true
#guard proceedingsRemainWithRequesting true false
#guard !proceedingsRemainWithRequesting true true

-- Art. 11(1): acceptance must be reasoned.
#guard decisionReasoned .accept true
#guard !decisionReasoned .accept false
#guard decisionReasoned .refuse false

-- Art. 14: consultation requests are answered without undue delay.
#guard consultationsHeld false false
#guard consultationsHeld true true
#guard !consultationsHeld true false

-- Art. 17(2): suspensive effect only where charged or indicted and a remedy is sought.
#guard suspensiveEffect true true
#guard !suspensiveEffect true false
#guard !suspensiveEffect false true
#guard revertsToRequesting true
#guard !revertsToRequesting false

-- Art. 19: own costs borne; sharing proposed only for large or exceptional costs.
#guard bearsOwnCosts
#guard mayProposeCostSharing true
#guard !mayProposeCostSharing false

-- Art. 20: central authorities.
#guard hasCentralAuthority true
#guard !hasCentralAuthority false

-- Art. 21(1): proceedings suspended or discontinued on acceptance, unless the case reverts.
#guard suspendedOrDiscontinued true false
#guard !suspendedOrDiscontinued true true
#guard !suspendedOrDiscontinued false false
-- Art. 21(5): reopening possible unless the discontinuation definitively bars prosecution.
#guard mayReopen true false
#guard !mayReopen true true
#guard !mayReopen false false

-- Art. 22(1) and (5): requested State's law governs; foreign origin is not a denial ground.
#guard governingLawIsRequestedState
#guard foreignOriginNotADenialGround

-- Art. 23: the requested authority informs the requesting authority of the outcome.
#guard informsOutcome true
#guard !informsOutcome false

-- Art. 24 with Art. 36, third paragraph: staged application of the decentralised IT system.
#guard art24AppliesFrom ⟨2027, 1, 8⟩ == ⟨2029, 2, 1⟩
example : art24AppliesFrom ⟨2027, 1, 8⟩ = ⟨2029, 2, 1⟩ := art24AppliesFrom_2027

-- Art. 28(6): statistics through the IT system within two years of the Art. 25(1) acts.
#guard statisticsThroughItSystemBy ⟨2027, 1, 8⟩ == ⟨2029, 1, 8⟩

-- Art. 30(6): two-month scrutiny, extendable by two months.
#guard scrutinyMonths == 2
#guard scrutinyExtensionMonths == 2
#guard totalScrutinyMonths == 4
#guard scrutinyEnd ⟨2027, 2, 1⟩ false == ⟨2027, 4, 1⟩
#guard scrutinyEnd ⟨2027, 2, 1⟩ true == ⟨2027, 6, 1⟩

-- Art. 33(3): new agreements notified within three months of signing.
#guard newAgreementNotificationDeadline ⟨2027, 5, 10⟩ == ⟨2027, 8, 10⟩

-- Art. 35: requests received before 1.2.2027 stay under the existing instruments.
#guard governedByExistingInstruments ⟨2027, 1, 31⟩
#guard !governedByExistingInstruments ⟨2027, 2, 1⟩
#guard !governedByExistingInstruments ⟨2028, 6, 1⟩

end EuLaw.CriminalProcedure.TransferOfProceedingsTests
