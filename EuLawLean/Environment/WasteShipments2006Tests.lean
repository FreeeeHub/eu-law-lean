import EuLawLean.Environment.WasteShipments2006

/-! Tests for the provisions of Regulation (EC) No 1013/2006 that continue to apply,
consolidated 02006R1013-20250101. -/

namespace EuLaw.Environment.WasteShipments2006

open EuLaw.Time
open EuLaw.Environment.WasteShipments (tacitConsent)

-- Which shipments remain under Regulation 1013/2006 (Art. 85 of 2024/1157).
#guard pendingUnder1013 none ⟨2026, 5, 20⟩ == true
#guard pendingUnder1013 none ⟨2026, 5, 21⟩ == false
#guard pendingUnder1013 (some ⟨2026, 5, 15⟩) ⟨2030, 1, 1⟩ == true
#guard pendingUnder1013 (some ⟨2026, 5, 22⟩) ⟨2026, 7, 1⟩ == false

-- Art. 9(1): 30 days from the acknowledgement, extended to the next working day.
#guard decisionDeadline [] ⟨2026, 1, 5⟩ == (⟨2026, 2, 4⟩ : Date).toDays
#guard decisionDeadline [] ⟨2026, 1, 2⟩ == (⟨2026, 2, 2⟩ : Date).toDays

-- Art. 9(1): tacit consent of transit only, and not after an objection in time.
#guard tacitConsent .transit none 100 101 == true
#guard tacitConsent .destination none 100 101 == false
#guard tacitConsent .dispatch none 100 101 == false
#guard tacitConsent .transit (some 100) 100 101 == false
#guard tacitConsent .transit (some 101) 100 102 == true
#guard tacitConsent .transit none 100 100 == false

-- Art. 9(4) and (5): one year for a written consent, or the indicated date; tacit consent one
-- year after the 30-day period.
#guard writtenConsentExpiry ⟨2026, 3, 10⟩ none == (⟨2027, 3, 10⟩ : Date).toDays
#guard writtenConsentExpiry ⟨2026, 3, 10⟩ (some (⟨2026, 6, 1⟩ : Date).toDays) ==
  (⟨2026, 6, 1⟩ : Date).toDays
#guard tacitConsentExpiry [] ⟨2026, 1, 5⟩ == (⟨2027, 2, 4⟩ : Date).toDays

-- Art. 9(6): contract, guarantee, consents, and receipt within validity.
def pending : PendingShipment :=
  ⟨true, true, true, ⟨2026, 1, 1⟩, ⟨2026, 2, 1⟩, (⟨2026, 3, 1⟩ : Date).toDays⟩

#guard mayShip pending == true
#guard mayShip { pending with contract := false } == false
#guard mayShip { pending with guaranteeInPlace := false } == false
#guard mayShip { pending with allConsents := false } == false
#guard mayShip { pending with expiry := (⟨2025, 12, 31⟩ : Date).toDays } == false
#guard mayShip { pending with receipt := ⟨2025, 12, 31⟩ } == false

-- Art. 9(7) with Art. 85(5) of 2024/1157: one year after receipt, but never after 21 May 2027.
#guard completionDeadlineCapped [] ⟨2026, 6, 1⟩ none == (⟨2027, 5, 21⟩ : Date).toDays
#guard completionDeadlineCapped [] ⟨2026, 1, 1⟩ none == (⟨2027, 1, 1⟩ : Date).toDays
#guard completionDeadlineCapped [] ⟨2026, 6, 1⟩ (some (⟨2026, 6, 11⟩ : Date).toDays) ==
  (⟨2026, 6, 11⟩ : Date).toDays

-- Art. 9(8): any known ground obliges withdrawal.
#guard withdrawalObliged [] == false
#guard withdrawalObliged [.compositionNotAsNotified] == true
#guard withdrawalObliged [.conditionsNotRespected, .notPerDocuments] == true

-- Art. 10: conditions within the period, never stricter on transport.
#guard conditionsAllowed ⟨true, true, false, true, false, false⟩ == true
#guard conditionsAllowed ⟨false, true, false, true, false, false⟩ == false
#guard conditionsAllowed ⟨true, true, true, true, false, false⟩ == false
#guard conditionNeedsReason ⟨true, true, false, false, false, false⟩ == false
#guard conditionNeedsReason ⟨true, false, false, false, false, false⟩ == true
#guard conditionNeedsReason ⟨true, false, false, false, true, false⟩ == false

-- Art. 12: eleven grounds, transit limited to (b), (d), (e) and (f).
#guard allGrounds.length == 11
#guard (allGrounds.filter (mayObject .transit)).length == 4
#guard mayObject .transit .nationalLaw == true
#guard mayObject .transit .conviction == true
#guard mayObject .transit .wasteFrameworkDirective == false
#guard mayObject .transit .uneconomicRecovery == false
#guard mayObject .destination .wasteFrameworkDirective == true
#guard mayObject .dispatch .wastePlans == true

-- Art. 12(4): unresolved objections lapse the notification and force a new one unless agreed.
#guard notificationLapses true false == true
#guard notificationLapses true true == false
#guard notificationLapses false false == false
#guard newNotificationRequired true false == true
#guard newNotificationRequired true true == false

-- Art. 14(2), (4) and (5): three-year cap, seven working days, at most 30 days.
#guard generalConsentExpiry ⟨2026, 1, 5⟩ 24 == (⟨2028, 1, 5⟩ : Date).toDays
#guard generalConsentExpiry ⟨2026, 1, 5⟩ 60 == (⟨2029, 1, 5⟩ : Date).toDays
#guard preConsentedDecisionDeadline [] ⟨2026, 1, 5⟩ false == (⟨2026, 1, 14⟩ : Date).toDays
#guard preConsentedDecisionDeadline [] ⟨2026, 1, 5⟩ true == (⟨2026, 2, 4⟩ : Date).toDays
#guard moreTimeNoticeDeadline [] ⟨2026, 1, 5⟩ == (⟨2026, 1, 14⟩ : Date).toDays

-- Art. 15: interim operations.
#guard interimConsentAllowed false == true
#guard interimConsentAllowed true == false
#guard interimReceiptDeadline [] ⟨2026, 1, 5⟩ == (⟨2026, 1, 8⟩ : Date).toDays
#guard interimCertificateDeadline [] ⟨2026, 1, 5⟩ ⟨2026, 2, 1⟩ none ==
  (⟨2026, 3, 3⟩ : Date).toDays
#guard interimCertificateDeadline [] ⟨2026, 1, 5⟩ ⟨2026, 2, 1⟩
  (some (⟨2026, 1, 20⟩ : Date).toDays) == (⟨2026, 1, 20⟩ : Date).toDays
#guard subsequentCertificateDeadline [] ⟨2026, 1, 5⟩ == (⟨2027, 1, 5⟩ : Date).toDays
#guard newNotificationForDelivery .dispatchOrMemberState == true
#guard newNotificationForDelivery .thirdCountry == true

-- Art. 37: country control, listing and the authorisation of the facility.
#guard art37Procedure .annexIIIOrIIIA .prohibition == .prohibited
#guard art37Procedure .annexIIIOrIIIA .priorNotification == .notification
#guard art37Procedure .annexIIIOrIIIA .noControl == .generalInformation
#guard art37Procedure .mixtureOrUnclassifiedOrIIIB .noControl == .notification
#guard art37Procedure .annexIIIOrIIIA .noReply == .notification
#guard art37Procedure .mixtureOrUnclassifiedOrIIIB .noReply == .notification
#guard art37MayExport .annexIIIOrIIIA .priorNotification true == true
#guard art37MayExport .annexIIIOrIIIA .priorNotification false == false
#guard art37MayExport .annexIIIOrIIIA .prohibition true == false
#guard art37Governs ⟨2027, 5, 20⟩ == true
#guard art37Governs ⟨2027, 5, 21⟩ == false

end EuLaw.Environment.WasteShipments2006
