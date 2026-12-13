import EuLawLean.Migration.AsylumProcedureDirective2005

/-!
# Council Directive 2005/85/EC (first Asylum Procedures Directive): tests

Invented but realistic applications, checked with `#guard`: dates and the instrument governing
an application (Arts. 42 to 46 with Art. 52 of Directive 2013/32/EU and Arts. 78 and 79 of
Regulation 2024/1348), access and decisions (Arts. 3, 7, 9), guarantees (Arts. 10, 12, 15, 17),
detention and withdrawal (Arts. 18 to 20), the examination procedure (Art. 23),
inadmissibility and safe countries (Arts. 25 to 31, 36), subsequent applications (Arts. 32 to
34), border procedures (Art. 35), withdrawal of status (Arts. 37, 38) and remedies (Art. 39).
Holiday lists and Ireland's binding date are hypothetical inputs.
-/

namespace EuLaw.Migration.AsylumProcedureDirective2005.Tests

open EuLaw.Time EuLaw.Migration.AsylumProcedureDirective2005

/-! ## Dates and the governing instrument (Arts. 42 to 46) -/

#guard entryIntoForceDate == ⟨2006, 1, 2⟩
#guard transpositionDate.addMonths 12 == article15TranspositionDate
#guard !appliesTo ⟨2007, 12, 1⟩ && appliesTo ⟨2007, 12, 2⟩
#guard reportIntervalOk 24 && !reportIntervalOk 25
-- Art. 44: an application lodged on 1 December 2007 still followed the earlier national law.
#guard instrumentFor none .other ⟨2007, 12, 1⟩ == .none
#guard instrumentFor none .other ⟨2007, 12, 2⟩ == .dir2005_85
-- Art. 52 of the recast: 19 July 2015 versus 20 July 2015.
#guard instrumentFor none .other ⟨2015, 7, 19⟩ == .dir2005_85
#guard instrumentFor none .other ⟨2015, 7, 20⟩ == .dir2013_32
-- Art. 79(3) of Regulation 2024/1348.
#guard instrumentFor none .other ⟨2026, 6, 11⟩ == .dir2013_32
#guard instrumentFor none .other ⟨2026, 6, 12⟩ == .reg2024_1348
-- Ireland, not bound by the Regulation: an application lodged in December 2026.
#guard instrumentFor none .ireland ⟨2026, 12, 13⟩ == .dir2005_85
-- Ireland, with a hypothetical binding date of 1 March 2027.
#guard instrumentFor (some ⟨2027, 3, 1⟩) .ireland ⟨2027, 2, 28⟩ == .dir2005_85
#guard instrumentFor (some ⟨2027, 3, 1⟩) .ireland ⟨2027, 3, 1⟩ == .reg2024_1348
#guard instrumentFor none .unitedKingdom ⟨2020, 12, 31⟩ == .dir2005_85
#guard instrumentFor none .unitedKingdom ⟨2021, 1, 1⟩ == .none
#guard instrumentFor none .denmark ⟨2010, 1, 1⟩ == .none

/-! ## Access, right to remain and decisions (Arts. 3, 6, 7, 8 and 9) -/

#guard inScope .territory && inScope .borderOrTransit && !inScope .representation
#guard dependantIncluded true && !dependantIncluded false
#guard mayRemain false none && !mayRemain true none
#guard !mayRemain false (some .extraditionToThirdCountry)
#guard !lateOnlyRejectionAllowed
#guard ({ rejected := true, reasonsStated := true, challengeInfo := true } : Decision).formOk
#guard !({ rejected := true, challengeInfo := true } : Decision).formOk
-- Art. 9(2): an equivalent status dispenses with the reasons, earlier information with the
-- information on challenge.
#guard ({ rejected := true, equivalentStatus := true, challengeInfoEarlier := true } : Decision).formOk
#guard ({} : Decision).formOk && !({ written := false } : Decision).formOk

/-! ## Guarantees (Arts. 10, 12, 15 and 17) -/

#guard interpreterPublicFunds true true && !interpreterPublicFunds false true
#guard appealGuarantees.length == 3
#guard interviewDue none && !interviewDue (some .notPracticable)
#guard InterviewOmission.priorMeeting.noAdverseEffect && !InterviewOmission.positiveDecision.noAdverseEffect
-- Art. 15: a rejected applicant with sufficient resources in a means-testing Member State.
#guard ({} : LegalAidRequest).due []
#guard !({ sufficientResources := true } : LegalAidRequest).due [.meansTest]
#guard ({ sufficientResources := true } : LegalAidRequest).due [.firstAppealOnly]
#guard !({ onwardAppeal := true } : LegalAidRequest).due [.meansTest, .firstAppealOnly]
#guard !({ negativeDecision := false } : LegalAidRequest).due []
-- Art. 17: a 15-year-old needs a representative; a 17-year-old in a Member State with a 2005
-- exception does not, unless unable to proceed alone.
#guard ({} : MinorFacts).representativeRequired
#guard !({ age := 17, law2005Exception := true } : MinorFacts).representativeRequired
#guard ({ age := 17, law2005Exception := true, unableAlone := true } : MinorFacts).representativeRequired
#guard !({ age := 15, law2005Exception := true, married := true } : MinorFacts).representativeRequired
#guard ({ age := 15, law2005Exception := true } : MinorFacts).representativeRequired
#guard ({ informed := true, consent := true } : AgeExamination).allowed
#guard !({ informed := true } : AgeExamination).allowed
#guard !rejectionSolelyOnRefusalAllowed

/-! ## Other guarantees (Arts. 2, 11, 13, 14, 16, 21 and 22) -/

#guard isApplicant true false && !isApplicant true true
#guard isUnaccompaniedMinor 17 false && !isUnaccompaniedMinor 18 false
#guard Duty.photograph.allowed true false && !Duty.recording.allowed true false
#guard Duty.recording.allowed true true && !Duty.search.allowed false true
#guard !familyPresent false && interviewLanguageOk false true && !interviewLanguageOk false false
#guard decisionPossibleAfterRefusal
#guard adviserFileAccess true false && !adviserFileAccess true true
#guard unhcrInfoAccess true && !unhcrInfoAccess false
#guard !contactWithPersecutorAllowed true && contactWithPersecutorAllowed false

/-! ## Detention, withdrawal and abandonment (Arts. 18 to 20) -/

#guard !detentionAllowed true && detentionAllowed false && speedyReviewRequired true
#guard explicitOutcomeAllowed false .reject && !explicitOutcomeAllowed false .discontinueWithoutDecision
#guard explicitOutcomeAllowed true .discontinueWithoutDecision
#guard ({ failedToCooperate := true } : AbandonmentFacts).mayAssume
#guard !({ failedToCooperate := true, beyondControl := true } : AbandonmentFacts).mayAssume
#guard ({ absconded := true } : AbandonmentFacts).mayAssume
#guard reopeningRight false false && !reopeningRight true false && !reopeningRight false true

/-! ## Examination procedure (Art. 23) -/

-- Lodged on Monday 5 January 2009: six months end on Monday 6 July 2009.
#guard Date.ofDays (sixMonthMark [] ⟨2009, 1, 5⟩) == ⟨2009, 7, 6⟩
#guard !delayInformationDue [] ⟨2009, 1, 5⟩ (some ⟨2009, 7, 6⟩)
#guard delayInformationDue [] ⟨2009, 1, 5⟩ (some ⟨2009, 7, 7⟩)
#guard delayInformationDue [] ⟨2009, 1, 5⟩ none
#guard AccelerationGround.unconvincing.interviewOmissible
#guard !AccelerationGround.late.interviewOmissible
#guard AccelerationGround.late.manifestlyUnfoundedBasis
-- C-175/11 H.I.D.: a category of nationals prioritised, Chapter II respected.
#guard accelerationGroundOk true none false false true
#guard !accelerationGroundOk false (some .danger) false false false
#guard !accelerationGroundOk true none false false false

/-! ## Inadmissibility and safe countries (Arts. 25 to 31 and 36) -/

#guard ({ recognised := true, readmitted := true } : FirstCountryFacts).applies
#guard !({ recognised := true } : FirstCountryFacts).applies
#guard ({ noThreat := true, nonRefoulement := true, noRemovalToTorture := true,
          canRequestStatus := true, connection := true } : SafeThirdFacts).applies
-- No connection with the third country (Art. 27(2)(a)).
#guard !({ noThreat := true, nonRefoulement := true, noRemovalToTorture := true,
           canRequestStatus := true } : SafeThirdFacts).applies
#guard ({ admitted := false } : SafeThirdFacts).accessToProcedure
#guard !commonListsExist
-- Art. 29(5) and (7): a notification on 10 March 2009 suspends until 11 June 2009.
#guard suspensionEnd ⟨2009, 3, 10⟩ == ⟨2009, 6, 11⟩
#guard Designation.annexII.allowed false && !Designation.legacyCountry.allowed false
#guard Designation.legacyPartOrGroup.allowed true
#guard ({ designated := true, national := true } : SafeOriginFacts).safeFor
#guard !({ designated := true, national := true, seriousGrounds := true } : SafeOriginFacts).safeFor
#guard ({ designated := true, statelessResident := true } : SafeOriginFacts).safeFor
#guard !mustBeUnfounded { designated := true, national := true }
#guard ({ geneva := true, asylumProcedure := true, echr := true, legacyNationalDesignation := true }
          : EuropeanSafeThirdFacts).applies
#guard !({ geneva := true, asylumProcedure := true, echr := true } : EuropeanSafeThirdFacts).applies
#guard meritsOutcome true (some .late) true == .founded
#guard meritsOutcome false (some .late) true == .manifestlyUnfounded
#guard meritsOutcome false (some .late) false == .unfounded
#guard meritsOutcome false none true == .unfounded

/-! ## Subsequent applications (Arts. 32 to 34) -/

#guard ({ newElements := true, significantlyAdd := true } : SubsequentFacts).furtherExamined
#guard !({ newElements := true } : SubsequentFacts).furtherExamined
#guard ({ otherReasons := true } : SubsequentFacts).furtherExamined
#guard !({ newElements := true, significantlyAdd := true, noFaultCondition := true, noFault := false }
          : SubsequentFacts).furtherExamined
#guard failureToAppearProcedure true && !failureToAppearProcedure false
#guard preliminaryGuarantees.length == 5

/-! ## Border procedures (Art. 35) -/

-- Made at the airport on Wednesday 4 March 2009: four weeks end on Wednesday 1 April 2009.
#guard Date.ofDays (borderDeadline [] ⟨2009, 3, 4⟩) == ⟨2009, 4, 1⟩
#guard !entryGranted [] ⟨2009, 3, 4⟩ (some ⟨2009, 4, 1⟩)
#guard entryGranted [] ⟨2009, 3, 4⟩ (some ⟨2009, 4, 2⟩)
#guard entryGranted [] ⟨2009, 3, 4⟩ none
-- A hypothetical public holiday on 1 April 2009 moves the end to 2 April (Reg 1182/71).
#guard !entryGranted [⟨2009, 4, 1⟩] ⟨2009, 3, 4⟩ (some ⟨2009, 4, 2⟩)
#guard derogatingBorderAllowed false true && !derogatingBorderAllowed true true
#guard !derogatingBorderAllowed false false
#guard ({ remain := true, informed := true, interpreter := true, interviewed := true,
          legalAdviser := true, minorRepresented := true } : BorderGuarantees).ok
#guard !({ remain := true, informed := true } : BorderGuarantees).ok

/-! ## Withdrawal of refugee status (Arts. 37 and 38) -/

#guard withdrawalMayStart true && !withdrawalMayStart false
#guard !withdrawalGuaranteesApply .voluntaryCessation true
#guard withdrawalGuaranteesApply .voluntaryCessation false
#guard !withdrawalGuaranteesApply .renunciation true
#guard withdrawalGuaranteesApply .changeOfCircumstances true
#guard withdrawalGuaranteesApply .otherWithdrawal true

/-! ## Remedies (Art. 39) -/

#guard Contested.entryRefused.listed && !Contested.accelerationChoice.listed
-- C-69/10 Samba Diouf.
#guard !separateActionNeeded .accelerationChoice true
#guard separateActionNeeded .accelerationChoice false
#guard separateActionNeeded .inadmissibility true
-- C-239/14 Tall.
#guard !suspensiveEffectRequired .subsequentNotExamined true
#guard suspensiveEffectRequired .decisionOnApplication true
#guard insufficientInterestOk true && !insufficientInterestOk false

end EuLaw.Migration.AsylumProcedureDirective2005.Tests
