import EuLawLean.InternalMarket.ICSMSNotifications

/-! # Notification and erasure cases for Implementing Regulation 2020/1668 -/

namespace EuLaw.InternalMarket.ICSMSNotifications.Tests

open EuLaw.Time EuLaw.Institutions

private def today : Date := ⟨2026, 12, 12⟩
private def frenchAuthority : Body := ⟨.france, .competentAuthority, 13⟩
private def frenchPoint : Body := ⟨.france, .productContactPoint, 14⟩
private def germanAuthority : Body := ⟨.germany, .competentAuthority, 15⟩
private def germanPoint : Body := ⟨.germany, .productContactPoint, 16⟩
private def otherStates := allStates.filter (· != .france)
private def decision : Measure := .decision 650 11 .germany [8, 21]
private def suspend : Measure := .suspension 651 11 .germany [.seriousRiskRequiringRapidIntervention]
private def form : Form := ⟨some 650, some 11, some .germany, [.nationalPublicInterest 8, .nationalPublicInterest 21]⟩
private def temporary : Form := ⟨some 651, some 11, some .germany, [.temporarySuspension .seriousRiskRequiringRapidIntervention]⟩
private def direct : DirectNotice := ⟨frenchAuthority, form, true, otherStates⟩
private def alert : AlertNotice := ⟨true, true, true⟩

-- The French authority restricts a product claimed by its operator to have been marketed
-- in Germany. The operator's place of establishment need not be the claimed marketing State.
#guard entryIntoForce == OfficialJournal.entryIntoForce ⟨2020, 11, 11⟩ (some .twentiethDay)
#guard !appliesOn ⟨2020, 11, 30⟩
#guard appliesOn entryIntoForce
#guard !appliesOn ⟨2025, 2, 29⟩
#guard !((Broadcast.decision .france).requiresState .france)
#guard (Broadcast.decision .france).requiresState .germany
#guard (Broadcast.suspension .france).requiresCommission
#guard !Broadcast.commissionOpinion.requiresCommission
#guard Broadcast.commissionOpinion.delivered false allStates
#guard !Broadcast.commissionOpinion.delivered true otherStates
#guard (Broadcast.decision .france).delivered true otherStates
#guard !(Broadcast.decision .france).delivered false allStates
#guard !(Broadcast.suspension .france).delivered true [ .germany ]
#guard coveredExchange frenchAuthority germanPoint .verifyOperatorInformation
#guard !coveredExchange frenchPoint germanAuthority .verifyOperatorInformation
#guard coveredExchange germanPoint frenchAuthority .facilitateAuthorityContacts
#guard !coveredExchange germanPoint frenchAuthority .informationInResponse
#guard coveredExchange germanAuthority frenchAuthority .informationInResponse
#guard coveredExchange frenchPoint germanPoint .mutualRecognitionInformationAndBestPractices
#guard !coveredExchange frenchAuthority frenchPoint .mutualRecognitionInformationAndBestPractices
#guard !coveredExchange frenchAuthority germanPoint .other
#guard registrationDutyMet .france [frenchAuthority, frenchPoint, germanPoint]
  [frenchAuthority, frenchPoint] [frenchAuthority, frenchPoint]
#guard !registrationDutyMet .france [frenchAuthority, frenchPoint] [frenchAuthority] [frenchAuthority, frenchPoint]
#guard !registrationDutyMet .france [frenchAuthority, frenchPoint] [frenchAuthority, frenchPoint] [frenchAuthority]

#guard form.records decision
#guard !({form with uploadedCopy := some 651}).records decision
#guard !({form with uploadedCopy := none}).records decision
#guard !({form with enteredRule := none}).records decision
#guard !({form with enteredRule := some 15}).records decision
#guard !({form with enteredClaimedState := some .belgium}).records decision
#guard !({form with enteredGrounds := [.nationalPublicInterest 8]}).records decision
#guard temporary.records suspend
#guard !form.records suspend
#guard !({temporary with enteredGrounds := [.nationalPublicInterest 8]}).records suspend
#guard !({temporary with enteredGrounds := [.temporarySuspension .generalBanPublicSecurity]}).records suspend
#guard ({temporary with enteredGrounds := [.temporarySuspension .generalBanPublicMorality]}).records
  (.suspension 651 11 .germany [.generalBanPublicMorality])
#guard measureNoticeMet today .france decision (some direct) == some true
#guard measureNoticeMet ⟨2020, 11, 30⟩ .france decision (some direct) == none
#guard measureNoticeMet ⟨2025, 2, 29⟩ .france decision (some direct) == none
#guard measureNoticeMet today .france decision (some {direct with sender := germanAuthority}) == some false
#guard measureNoticeMet today .france decision (some {direct with sender := frenchPoint}) == some false
#guard measureNoticeMet today .france suspend (some {direct with form := temporary}) == some true
#guard measureNoticeMet today .france decision (some {direct with commissionReceived := false}) == some false
#guard measureNoticeMet today .france decision (some {direct with statesReceived := [.germany]}) == some false

-- A qualifying dual-purpose alert can discharge the separate inter-authority notification.
-- Missing evidence leaves the ICSMS obligation intact. Update duties depend on the
-- actual notified measure, not on its label as a SOLVIT case.
#guard measureNoticeMet today .france decision none alert == some true
#guard measureNoticeMet today .france suspend none alert == some true
#guard measureNoticeMet today .france decision none {} == some false
#guard measureNoticeMet today .france decision none {alert with requiredSupportingEvidenceIncluded := false} == some false
#guard measureNoticeMet today .france suspend none {alert with alsoNotifiedUnderMutualRecognition := false} == some false
#guard measureNoticeMet today .france decision none {alert with qualifyingMeasureActuallyNotifiedInRelevantAlertSystem := false} == some false
#guard changeEntryRequired decision true .annulled
#guard changeEntryRequired decision true .decisionWithdrawn
#guard !changeEntryRequired decision true .suspensionLifted
#guard !changeEntryRequired decision false .decisionWithdrawn
#guard changeEntryRequired suspend true .annulled
#guard changeEntryRequired suspend true .suspensionLifted
#guard !changeEntryRequired suspend true .decisionWithdrawn
#guard !changeEntryRequired suspend true .other

-- The notification and solution are different triggers. In a separate case the operator
-- referred its decision to SOLVIT before the authority notified its peers via ICSMS.
private def notified : Date := ⟨2021, 1, 11⟩
private def referred : Date := ⟨2021, 1, 14⟩
private def solved : Date := ⟨2022, 6, 15⟩
#guard communicationErasure (.suspension notified) true == .dueOn ⟨2026, 1, 11⟩
#guard communicationErasure (.decision notified none) true == .dueOn ⟨2026, 1, 11⟩
#guard communicationErasure (.decision notified (some (referred, .pending))) true == .awaitingTrigger
#guard communicationErasure (.decision notified (some (referred, .closedUnsolved solved))) true == .awaitingTrigger
#guard communicationErasure (.decision notified (some (referred, .solved solved))) true == .dueOn ⟨2027, 6, 15⟩
#guard communicationErasure (.decision referred (some (notified, .solved solved))) true == .dueOn ⟨2027, 6, 15⟩
#guard communicationErasure (.solvitCase referred (.solved solved)) true == .dueOn ⟨2027, 6, 15⟩
#guard communicationErasure (.solvitCase referred (.solved notified)) true == .invalidHistory
#guard communicationErasure (.solvitCase referred (.closedUnsolved notified)) true == .invalidHistory
#guard communicationErasure (.informationExchange notified [solved, referred]) true == .dueOn ⟨2027, 6, 15⟩
#guard communicationErasure (.informationExchange referred [notified]) true == .invalidHistory
#guard communicationErasure (.informationExchange notified []) false == .outsideRule
#guard communicationErasure (.suspension ⟨2024, 2, 29⟩) true == .dueOn ⟨2029, 2, 28⟩
#guard communicationErasure (.suspension ⟨2023, 2, 29⟩) true == .invalidHistory

-- A natural person leaves on 5 January, but the Commission learns of it on 31 January.
-- One month ends on Saturday 28 February 2026; the deadline is Monday 2 March unless
-- the Commission's calendar also marks Monday as a holiday.
#guard userErasure true (some ⟨2026, 1, 5⟩) (some ⟨2026, 1, 31⟩) == .dueOn ⟨2026, 3, 2⟩
#guard userErasure true (some ⟨2026, 1, 5⟩) (some ⟨2026, 1, 31⟩) [⟨2026, 3, 2⟩] == .dueOn ⟨2026, 3, 3⟩
#guard userErasure true (some ⟨2024, 1, 31⟩) (some ⟨2024, 1, 31⟩) == .dueOn ⟨2024, 2, 29⟩
#guard userErasure true (some notified) none == .awaitingTrigger
#guard userErasure true none none == .awaitingTrigger
#guard userErasure false (some notified) (some referred) == .outsideRule
#guard userErasure true (some referred) (some notified) == .invalidHistory
#guard userErasure true none (some notified) == .invalidHistory
#guard technicalSafeguardsMet true true true
#guard !technicalSafeguardsMet true true false
#guard technicalSafeguardsMet false true false
#guard !technicalSafeguardsMet false false true

end EuLaw.InternalMarket.ICSMSNotifications.Tests
