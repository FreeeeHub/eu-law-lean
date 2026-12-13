import EuLawLean.Finance.CreditServicers

/-!
# Directive (EU) 2021/2167 (credit servicers and credit purchasers): tests

Invented but realistic servicers, purchasers and borrowers, checked with `#guard`: dates and
grandfathering (Arts. 16(7), 30 to 33), scope (Arts. 1 to 3), authorisation and withdrawal
(Arts. 4 to 9), communications (Art. 10), agreements, records and outsourcing (Arts. 11 and 12),
cross-border services (Arts. 13 and 14), purchasers (Arts. 15 and 17 to 20), penalties and
complaints (Arts. 23 and 24), and the amendments (Arts. 27 and 28). Holiday lists are
hypothetical inputs.
-/

namespace EuLaw.Finance.CreditServicers.Tests

open EuLaw.Time EuLaw.Finance.CreditServicers

/-! ## Dates and grandfathering (Arts. 16(7), 30 to 33) -/

#guard entryIntoForceDate == ⟨2021, 12, 28⟩
#guard transpositionDate.addDays 1 == applicationDate
#guard evaluationDue == ⟨2026, 12, 29⟩ && reviewDue == ⟨2023, 12, 29⟩
-- A servicer active under national law on 30 December 2023, authorised on 15 March 2024.
#guard mayContinue true false (some ⟨2024, 3, 15⟩) ⟨2024, 3, 14⟩
#guard !mayContinue true false (some ⟨2024, 3, 15⟩) ⟨2024, 3, 15⟩
-- Never authorised: until 29 June 2024 only.
#guard mayContinue true false none ⟨2024, 6, 29⟩ && !mayContinue true false none ⟨2024, 6, 30⟩
#guard mayContinue false true none ⟨2025, 1, 1⟩
#guard mayServe (some ⟨2024, 3, 15⟩) true false ⟨2025, 1, 1⟩
#guard !mayServe none true false ⟨2024, 7, 1⟩
#guard !mayServe none false false ⟨2024, 1, 2⟩
#guard templateRequired ⟨2019, 5, 1⟩ ⟨2022, 3, 1⟩
#guard !templateRequired ⟨2018, 6, 30⟩ ⟨2022, 3, 1⟩
#guard !templateRequired ⟨2019, 5, 1⟩ ⟨2021, 12, 28⟩

/-! ## Scope (Arts. 1 to 3) -/

#guard ({} : ScopeFacts).inScope
#guard !({ servicer := .creditInstitution } : ScopeFacts).inScope
#guard !({ servicer := .fundManager } : ScopeFacts).inScope
#guard !({ nonPerforming := false } : ScopeFacts).inScope
#guard !({ issuedByEUCreditInstitution := false } : ScopeFacts).inScope
#guard !({ transferred := ⟨2023, 6, 1⟩ } : ScopeFacts).inScope
#guard ({ servicer := .legalProfession } : ScopeFacts).inScope
#guard !({ servicer := .legalProfession, legalProfessionExempt := true } : ScopeFacts).inScope
#guard isCreditPurchaser false && !isCreditPurchaser true
#guard nationalRestrictionUnaffected 60 true && !nationalRestrictionUnaffected 120 true
#guard nationalRestrictionUnaffected 120 false

/-! ## Authorisation and withdrawal (Arts. 4 to 9) -/

/-- Art. 5(1): an applicant meeting every requirement, holding funds where allowed. -/
def fullApplicant : Applicant :=
  { legalPersonSeated := true, managementRepute := true, managementKnowledge := true,
    shareholdersRepute := true, governance := true, borrowerPolicy := true,
    complaintProcedures := true, disclosure := true, intendsToHoldFunds := true,
    separateAccount := true }

#guard fullApplicant.meetsRequirements .allowed
#guard !({ fullApplicant with separateAccount := false } : Applicant).meetsRequirements .allowed
-- Art. 6(3): no account needed where funds are prohibited.
#guard ({ fullApplicant with separateAccount := false } : Applicant).meetsRequirements .prohibited
#guard !({ fullApplicant with obligedEntity := true } : Applicant).meetsRequirements .allowed
#guard !({ fullApplicant with managementRepute := false } : Applicant).meetsRequirements .allowed
#guard holdingFundsInfringes .prohibited true && !holdingFundsInfringes .allowed true
-- Art. 7(3): received on Monday 3 June 2024; the 45 days end on Thursday 18 July 2024.
#guard Date.ofDays (completenessDeadline [] ⟨2024, 6, 3⟩) == ⟨2024, 7, 18⟩
-- Complete on 3 June 2024: 90 days end on Sunday 1 September, moved to Monday 2 September.
#guard Date.ofDays (decisionDeadline [] ⟨2024, 6, 3⟩) == ⟨2024, 9, 2⟩
#guard !appealOpen [] ⟨2024, 6, 3⟩ false (some ⟨2024, 9, 2⟩) ⟨2024, 10, 1⟩
#guard appealOpen [] ⟨2024, 6, 3⟩ false (some ⟨2024, 9, 3⟩) ⟨2024, 10, 1⟩
#guard appealOpen [] ⟨2024, 6, 3⟩ false none ⟨2024, 9, 3⟩
#guard !appealOpen [] ⟨2024, 6, 3⟩ false none ⟨2024, 9, 2⟩
#guard appealOpen [] ⟨2024, 6, 3⟩ true (some ⟨2024, 7, 1⟩) ⟨2024, 7, 2⟩
-- Art. 8(1)(a): granted 1 February 2024, never used by 2 February 2025.
#guard ({ granted := ⟨2024, 2, 1⟩ } : ServicerFacts).grounds ⟨2025, 2, 2⟩ == [.notUsed]
#guard !({ granted := ⟨2024, 2, 1⟩ } : ServicerFacts).mayWithdraw ⟨2025, 2, 1⟩
#guard !({ granted := ⟨2024, 2, 1⟩, firstUse := some ⟨2024, 5, 1⟩ } : ServicerFacts).mayWithdraw
  ⟨2026, 1, 1⟩
-- Art. 8(1)(c): inactive since 1 March 2025.
#guard ({ granted := ⟨2024, 2, 1⟩, firstUse := some ⟨2024, 5, 1⟩, lastActivity := some ⟨2025, 3, 1⟩ }
          : ServicerFacts).grounds ⟨2026, 3, 2⟩ == [.ceased]
#guard !({ granted := ⟨2024, 2, 1⟩, firstUse := some ⟨2024, 5, 1⟩, lastActivity := some ⟨2025, 3, 1⟩ }
          : ServicerFacts).mayWithdraw ⟨2026, 3, 1⟩
#guard ({ granted := ⟨2024, 2, 1⟩, firstUse := some ⟨2024, 5, 1⟩, seriousInfringement := true }
          : ServicerFacts).grounds ⟨2026, 1, 1⟩ == [.seriousInfringement]
#guard registerEntries false true && !registerEntries false false

/-! ## Communications (Art. 10) -/

#guard ({} : Conduct).ok && !({ noHarassment := false } : Conduct).ok
#guard (firstCommunicationItems true false).length == 8
#guard (firstCommunicationItems false false).length == 6
#guard (firstCommunicationItems true true).length == 9
#guard communicationComplete (laterCommunicationItems false) [.contactPoint, .amountsDue]
#guard !communicationComplete (laterCommunicationItems true) [.contactPoint]
#guard !communicationComplete (firstCommunicationItems false false)
  [.transfer, .purchaser, .contactPoint, .amountsDue, .lawStatement]
#guard communicationDue true true false && communicationDue false false true
#guard !communicationDue true false false

/-! ## Agreements, records and outsourcing (Arts. 11 and 12) -/

#guard ({ activities := true, remuneration := true, representation := true, compliance := true,
          fairTreatment := true, outsourcingNotice := true } : ServicingAgreement).ok
#guard !({ activities := true, remuneration := true } : ServicingAgreement).ok
#guard retentionYears 3 == 5 && retentionYears 7 == 7 && retentionYears 20 == 10
#guard retentionEnd ⟨2025, 3, 31⟩ 3 == ⟨2030, 3, 31⟩
#guard ({ performed := [.collecting, .informing], outsourced := [.informing] } : Outsourcing).ok
#guard !({ performed := [.collecting, .informing], outsourced := [.informing, .collecting] }
          : Outsourcing).ok
#guard !({ performed := [.collecting, .informing], outsourced := [.informing],
           authoritiesInformed := false } : Outsourcing).ok
#guard !providerMayHoldFunds
#guard allActivities.length == 4

/-! ## Cross-border services (Arts. 13 and 14) -/

#guard Date.ofDays (transmissionDeadline [] ⟨2025, 1, 6⟩) == ⟨2025, 2, 20⟩
-- Submitted to the host on 10 March 2025: acknowledged on 2 April, or two months by default.
#guard startDay ⟨2025, 3, 10⟩ (some ⟨2025, 4, 2⟩) == ⟨2025, 4, 2⟩
#guard startDay ⟨2025, 3, 10⟩ none == ⟨2025, 5, 10⟩
#guard startDay ⟨2025, 3, 10⟩ (some ⟨2025, 6, 1⟩) == ⟨2025, 5, 10⟩
#guard homeReplyDue ⟨2025, 12, 31⟩ == ⟨2026, 2, 28⟩
#guard hostMayAct true true false true && !hostMayAct true false true true
#guard !hostMayAct true true false false

/-! ## Credit purchasers (Arts. 15 and 17 to 20) -/

#guard reportingMonths false == 6 && reportingMonths true == 3
#guard mustAppoint true false false .consumer && !mustAppoint true false false .sme
#guard mustAppoint false false false .sme && mustAppoint false false false .professionalNaturalPerson
#guard !mustAppoint false true false .consumer
#guard !mustAppoint false false false .other && mustAppoint false false true .other
#guard representativeRequired false && !representativeRequired true
#guard appointmentNotifiedInTime ⟨2025, 4, 1⟩ ⟨2025, 4, 1⟩
#guard !appointmentNotifiedInTime ⟨2025, 4, 2⟩ ⟨2025, 4, 1⟩

/-! ## Penalties and complaints (Arts. 23 and 24) -/

#guard toolkitOk [.pecuniary, .withdrawal, .ceaseAndDesist]
#guard !toolkitOk [.pecuniary, .withdrawal]
#guard penaltyDecisionOk true true true && !penaltyDecisionOk false true true
#guard !administrativePenaltyNeeded true true && administrativePenaltyNeeded true false
#guard complaintFee == 0

/-! ## Amendments (Arts. 27 and 28) -/

#guard art27Applies ⟨2024, 5, 1⟩ && !art27Applies ⟨2026, 12, 1⟩
#guard forbearanceMeasures.length == 9
#guard assignmentNoticeDue false && !assignmentNoticeDue true
#guard changeInformationItems == 5

end EuLaw.Finance.CreditServicers.Tests
