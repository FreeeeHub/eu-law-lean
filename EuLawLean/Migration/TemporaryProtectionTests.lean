import EuLawLean.Migration.TemporaryProtection

/-!
# Tests: Temporary Protection Directive 2001/55/EC

Stylised cases: the Ukraine timeline from Implementing Decision 2022/382 to 2026/1912, the
literal and practice readings of Art. 4, residence permits after C-753/23, family
reunification, asylum, return, solidarity and exclusion.
-/

namespace EuLaw.Migration.TemporaryProtection.Tests

open EuLaw.Time EuLaw.Migration.TemporaryProtection

/-! ## Dates (Arts. 32, 33; Regulation (EU) 2024/1359) -/

#guard directiveInForce ⟨2001, 8, 7⟩ && !directiveInForce ⟨2001, 8, 6⟩
#guard directiveInForce ⟨2026, 12, 11⟩
#guard !crisisRegulationApplies ⟨2026, 6, 30⟩ && crisisRegulationApplies ⟨2026, 7, 1⟩
-- Ukraine activation with Art. 11 disapplied (statement of 4 March 2022): no mandatory offsets.
#guard !mandatoryOffsetsApply true true false
#guard mandatoryOffsetsApply false false false
#guard !mandatoryOffsetsApply false false true

/-! ## Art. 4: duration -/

#guard literalCapMonths == 36
#guard (Schedule.mk 0 []).totalMonths == 12
#guard (Schedule.mk 2 []).totalMonths == 24
#guard endDate ⟨2022, 3, 4⟩ ⟨0, []⟩ == ⟨2023, 3, 4⟩
#guard endDate ⟨2022, 3, 4⟩ ⟨1, []⟩ == ⟨2023, 9, 4⟩
-- A start on 31 August 2025: 18 months later is the last day of February 2027.
#guard endDate ⟨2025, 8, 31⟩ ⟨1, []⟩ == ⟨2027, 2, 28⟩
#guard !(Schedule.mk 3 []).literalValid
#guard !(Schedule.mk 2 [13]).literalValid
#guard (Schedule.mk 2 [6]).literalValid && (Schedule.mk 2 [6]).totalMonths == 30
#guard !(Schedule.mk 2 [12, 12]).literalValid && (Schedule.mk 2 [12, 12]).practiceValid

/-! ## Arts. 4 to 6: an activation and its end -/

/-- A stylised activation: one year from 1 June 2027, ended early by the Council on
    1 March 2028 (Art. 6(1)(b)). -/
def stylised : Activation := ⟨⟨2027, 6, 1⟩, ⟨0, []⟩, some ⟨2028, 3, 1⟩⟩

#guard stylised.active ⟨2027, 6, 1⟩ && stylised.active ⟨2028, 2, 29⟩
#guard !stylised.active ⟨2028, 3, 1⟩ && !stylised.active ⟨2027, 5, 31⟩
#guard stylised.endReason ⟨2028, 3, 1⟩ == some .councilDecision
#guard ({ stylised with terminatedFrom := none } : Activation).endReason ⟨2028, 6, 2⟩ ==
  some .maxDuration
#guard ({ stylised with terminatedFrom := none } : Activation).endReason ⟨2028, 6, 1⟩ == none

/-- Art. 5: a Council Decision without information on reception capacity is incomplete. -/
def decisionNoCapacity : CouncilDecision := ⟨true, true, true, some ⟨2022, 3, 4⟩, false, true⟩

#guard !decisionNoCapacity.valid
#guard ({ decisionNoCapacity with receptionCapacity := true } : CouncilDecision).valid

/-! ## Ukraine timeline -/

#guard ext2023.inForce == ⟨2023, 11, 13⟩
#guard ext2024.inForce == ⟨2024, 7, 23⟩
#guard ext2025.inForce == ⟨2025, 8, 13⟩
#guard ext2026.inForce == ⟨2026, 8, 5⟩
#guard ukraineEndOn ⟨2022, 3, 4⟩ == ⟨2024, 3, 4⟩
#guard ukraineEndOn ⟨2023, 11, 12⟩ == ⟨2024, 3, 4⟩
#guard ukraineEndOn ⟨2023, 11, 13⟩ == ⟨2025, 3, 4⟩
#guard ukraineEndOn ⟨2025, 8, 13⟩ == ⟨2027, 3, 4⟩
#guard ukraineEndOn ⟨2026, 8, 4⟩ == ⟨2027, 3, 4⟩
-- Position on 11 December 2026: protection runs until 4 March 2028.
#guard ukraineEndOn ⟨2026, 12, 11⟩ == ⟨2028, 3, 4⟩
#guard (ukraineSchedule 4).totalMonths == 72
#guard !(ukraineSchedule 4).literalValid && (ukraineSchedule 4).practiceValid

/-- A Ukrainian national who fled on 1 March 2022. -/
def fled2022 : Date := ⟨2022, 3, 1⟩

#guard ukraineCoverage .ukrainianNational fled2022 == .mandatory
#guard ukraineCoverage .permanentResident fled2022 == .decisionOrNational
#guard ukraineCoverage .otherLegalResident fled2022 == .optional
#guard ukraineCoverage .ukrainianNational ⟨2022, 2, 23⟩ == .notCovered

-- 2026/1912 Art. 2: new applicant in September 2026 with the extra condition unmet.
#guard !ukraineGrantAllowed ⟨2026, 9, 1⟩ false false
#guard ukraineGrantAllowed ⟨2026, 9, 1⟩ true false
#guard ukraineGrantAllowed ⟨2026, 9, 1⟩ false true
#guard ukraineGrantAllowed ⟨2026, 7, 30⟩ false false

-- Implementing Decision 2026/1912, Arts. 2 and 3, corrected in OJ L 2026/90680.
-- The old printed July boundary falls before the corrected date.
#guard ukraineGrantAllowed ⟨2026, 7, 31⟩ false false
#guard ukraineGrantAllowed ⟨2026, 8, 4⟩ false false
#guard !ukraineGrantAllowed ⟨2026, 8, 5⟩ false false
#guard ukraineEndOn ukraineConditionFrom == ⟨2028, 3, 4⟩

-- A continuous holder on 4 August qualifies even if status began after 30 July.
private def retained : Option ProtectionHistory := some ⟨⟨2026, 8, 4⟩, true⟩
#guard grantConditionMet ukraineConditionFrom retained false true false
#guard grantConditionMet ⟨2027, 3, 5⟩ retained false true false
#guard !grantConditionMet ⟨2026, 9, 1⟩ (some ⟨⟨2026, 8, 5⟩, true⟩) false false false
#guard !grantConditionMet ⟨2026, 9, 1⟩ (some ⟨⟨2022, 4, 1⟩, false⟩) false false false

-- No qualifying history. A document alone cannot substitute for compliance.
#guard grantConditionMet ⟨2026, 8, 4⟩ none false true false
#guard !grantConditionMet ukraineConditionFrom none false false true
#guard !grantConditionMet ukraineConditionFrom none true true false
#guard grantConditionMet ukraineConditionFrom none true true true
#guard grantConditionMet ukraineConditionFrom none true false false

/-! ## Arts. 8 to 16: treatment -/

/-- An activation ending on 4 March 2027 (one year from 4 March 2026). -/
def act2026 : Activation := ⟨⟨2026, 3, 4⟩, ⟨0, []⟩, none⟩

/-- Full treatment, permit and work until the end of protection. -/
def fullTreatment : Treatment :=
  ⟨some ⟨2027, 3, 4⟩, true, true, some ⟨2027, 3, 4⟩, true, true, true, true, true⟩

/-- A 15-year-old unaccompanied minor. -/
def minor : Person := { age := 15, unaccompanied := true }

#guard minor.displaced && minor.unaccompaniedMinor
#guard treatmentCompliant act2026 minor fullTreatment
-- Art. 8(1): a permit expiring before the end of protection does not comply.
#guard !treatmentCompliant act2026 {} { fullTreatment with permitUntil := some ⟨2026, 9, 4⟩ }
-- Art. 12: work authorisation ending before the protection does not comply; longer is fine.
#guard !employmentOk act2026 { fullTreatment with employmentUntil := some ⟨2026, 12, 31⟩ }
#guard employmentOk act2026 { fullTreatment with employmentUntil := some ⟨2027, 6, 1⟩ }
-- Art. 14: education for minors only.
#guard !treatmentCompliant act2026 minor { fullTreatment with educationAsNationals := false }
#guard treatmentCompliant act2026 {} { fullTreatment with educationAsNationals := false }
-- Art. 16: representation of unaccompanied minors.
#guard !treatmentCompliant act2026 minor { fullTreatment with minorRepresentation := false }

-- C-753/23: pending application in Germany is no ground; a permit held elsewhere is.
#guard !mayRefusePermit ⟨true, false⟩ && mayRefusePermit ⟨false, true⟩
#guard effectiveRemedyAgainstInadmissibility
#guard takeBackDue true false && !takeBackDue true true

/-! ## Art. 15: family reunification -/

#guard reunification .core true true true == .mandatory
#guard reunification .dependentRelative true true false == .discretionary
-- Not yet in a Member State and not in need of protection: no reunification under Art. 15(3).
#guard reunification .core true false false == .none
#guard reunification .core false true true == .none
#guard reunification .other true true true == .none

/-! ## Arts. 17 to 23: asylum and return -/

#guard canApplyForAsylum ⟨2026, 12, 11⟩ && examinationContinuesAfterEnd
#guard !enjoysTemporaryProtection true true true false
#guard enjoysTemporaryProtection true false true false
#guard !enjoysTemporaryProtection true false false true
#guard !mayEnforceReturn act2026 ⟨2026, 12, 11⟩ false false false
#guard mayEnforceReturn act2026 ⟨2027, 3, 5⟩ false false false
#guard !mayEnforceReturn act2026 ⟨2027, 3, 5⟩ true false false
-- Before protection starts, Art. 23 return rules are not engaged.
#guard !mayEnforceReturn act2026 ⟨2026, 1, 1⟩ false false false
#guard responsibleAfterTransfer (some "PL") == some "PL"
#guard !mayRejectSubsidiarySolelyForTP
#guard deferralLawful false true true true && !deferralLawful true true true true
#guard art7WithdrawalAllowed true true && !art7WithdrawalAllowed false true
#guard chapterIIIExtendedUntilReturn true true && !chapterIIIExtendedUntilReturn true false

/-! ## Arts. 7 and 24 to 29: solidarity and exclusion -/

#guard nationalExtensionAllowed true true && !nationalExtensionAllowed true false
#guard !solidarityApplies false
#guard councilMustExamine 120000 100000 && !councilMustExamine 90000 100000
#guard transferEffective true true && !transferEffective false true
#guard exclusionLawful (some .internationalCrime) true true
#guard !exclusionLawful (some .danger) true false
#guard !exclusionLawful (some .danger) false true
#guard legalChallengeAvailable true

end EuLaw.Migration.TemporaryProtection.Tests
