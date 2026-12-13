import EuLawLean.Environment.WasteShipments

/-!
# Regulation (EC) No 1013/2006 on shipments of waste: the provisions that continue to apply

Source: consolidated version 02006R1013-20250101 (CELLAR,
<http://publications.europa.eu/resource/celex/02006R1013-20250101>), ELI
<http://data.europa.eu/eli/reg/2006/1013/oj>, OJ L 190, 12.7.2006, p. 1. The Regulation was
repealed by Article 85(1) of Regulation (EU) 2024/1157 with effect from 20 May 2024, but it
continued to apply until 21 May 2026, its Article 37 until 21 May 2027 and its Article 51 until
31 December 2025 (Article 85(2) of 2024/1157). Notifications acknowledged before 21 May 2026 stay
under it (Article 85(3)), a consent given under its Article 9 is carried out by 21 May 2027
(Article 85(5)), shipments under a pre-consent of its Article 14(2) by 21 May 2029 (Article
85(6)) and a pre-consent ceases to be valid by 20 May 2029 (Article 85(7)). The recast is modelled
in `EuLawLean/Environment/WasteShipments.lean`, which holds the dates and the switch of regime.

This module models what still applies: the consent procedure (Article 9), conditions (Article
10), objections to recovery (Article 12), pre-consented facilities (Article 14), interim
operations (Article 15) and the export procedure for Annex III or IIIA waste to countries to
which the OECD Decision does not apply (Article 37). The old Regulation is kept for pending
cases only; a shipment acknowledged on or after 21 May 2026 is under the recast.

Checked figures and rules:
* Art. 9(1): the authorities of destination, dispatch and transit have 30 days from the
  transmission of the acknowledgement of the authority of destination to consent, consent with
  conditions or object; only an authority of transit may be presumed to consent tacitly.
* Art. 9(4) and (5): a written consent expires one calendar year after issue, or on a later or
  shorter date indicated by the authorities; a tacit consent one calendar year after the 30-day
  period.
* Art. 9(6): the shipment takes place only after Art. 16(a) and (b) are met and during the
  validity of the consents of all authorities.
* Art. 9(7): recovery or disposal is completed within one calendar year of receipt, or a shorter
  period.
* Art. 9(8): consent shall be withdrawn on knowledge of the four grounds (a) to (d).
* Art. 10: conditions are laid down within the 30-day period, on the reasons of Art. 11 or 12;
  conditions on transport are not more stringent than for shipments wholly within the Member
  State; a condition may attach consent to the financial guarantee being applicable.
* Art. 12: eleven grounds of objection for destination and dispatch; transit only (b), (d), (e)
  and (f). Unresolved objections make the notification lapse, and a new notification is needed
  unless all authorities and the notifier agree otherwise.
* Art. 14(2): for a general notification the validity may be extended to three years.
  Art. 14(4) and (5): seven working days for a pre-consented facility, extendable to at most 30
  days after written information of the notifier.
* Art. 15(b): consent to an interim operation only where no ground for objection exists for the
  facilities carrying out later operations; (c) confirmation of receipt within three days;
  (d) certificate within 30 days of completion and at the latest one year after receipt;
  (e) later certificate within one year of delivery; (f) a new notification for a delivery in
  the country of dispatch, another Member State or a third country.
* Art. 37: a non-OECD Decision country may prohibit the export, require prior notification and
  consent or apply no control; a country that has not replied is treated as requiring prior
  notification (Art. 37(2)); with no control Art. 18 applies (Art. 37(3)); the facility in the
  country of destination must be authorised under its national law (Art. 37(4)); mixtures, waste
  not classified under a single entry and Annex IIIB waste always need prior notification
  (Art. 37(5)).

Assumptions:
* Dates of acknowledgement are inputs; time limits are computed with Regulation 1182/71
  (`periodEnd`) and working days with `addWorkingDays` and the holiday list.
* Annex listings and the country replies of Regulation 1418/2007 are summarised by the
  constructors of `Art37Listing` and `CountryControl`.
* Article 16 is modelled only through its Boolean conditions (a) contract and (b) financial
  guarantee.
-/

namespace EuLaw.Environment.WasteShipments2006

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.AccessToDocuments (addWorkingDays addWorkingDays_mono le_addWorkingDays)
open EuLaw.Environment.WasteShipments (Authority tacitConsent completionDeadline intraUnionRegime
  applicationDate nonOECDListDate oldConsentCompletionLimit)

/-! ## Which shipments are still governed (Art. 85 of Regulation 2024/1157) -/

/-- Art. 85(2) and (3) of Regulation 2024/1157: whether a shipment is still governed by
    Regulation 1013/2006. `ack` is the acknowledgement under Art. 8 of this Regulation, if any. -/
def pendingUnder1013 (ack : Option Date) (d : Date) : Bool :=
  decide (intraUnionRegime ack d = .reg1013_2006)

/-- Art. 85(2): before 21 May 2026 every shipment is under Regulation 1013/2006. -/
theorem pending_before_application (ack : Option Date) (d : Date) (hd : d < applicationDate) :
    pendingUnder1013 ack d = true := by
  unfold pendingUnder1013 intraUnionRegime
  simp [hd]

/-- Art. 85(3): a notification acknowledged before 21 May 2026 stays under Regulation
    1013/2006 whatever the date of the shipment. -/
theorem pending_old_ack (a d : Date) (ha : a < applicationDate) :
    pendingUnder1013 (some a) d = true := by
  unfold pendingUnder1013
  rw [WasteShipments.intraUnionRegime_old_ack a d ha]
  rfl

/-- Art. 85(3): from 21 May 2026 a shipment without an old acknowledgement is under the recast,
    not Regulation 1013/2006. -/
theorem not_pending_new (d : Date) (hd : applicationDate ≤ d) :
    pendingUnder1013 none d = false := by
  unfold pendingUnder1013
  rw [WasteShipments.intraUnionRegime_new d hd]
  rfl

/-! ## Consent (Art. 9) -/

/-- Art. 9(1): the last day (day number) of the 30-day period running from the transmission of
    the acknowledgement under Art. 8. -/
def decisionDeadline (hol : List Date) (ack : Date) : Nat :=
  periodEnd hol ack (.days 30)

/-- Art. 9(1): the 30-day period is at least 30 calendar days. -/
theorem decisionDeadline_ge (hol : List Date) (ack : Date) :
    ack.toDays + 30 ≤ decisionDeadline hol ack :=
  days_le_periodEnd hol ack 30

/-- Art. 9(4): a written consent expires one calendar year after issue, or on the date indicated
    by the authorities, later or shorter. -/
def writtenConsentExpiry (issued : Date) (indicated : Option Nat) : Nat :=
  indicated.getD (issued.addMonths 12).toDays

/-- Art. 9(4): without an indicated date, a written consent lasts one calendar year. -/
theorem writtenConsentExpiry_default (issued : Date) :
    writtenConsentExpiry issued none = (issued.addMonths 12).toDays := rfl

/-- Art. 9(4): an indicated date replaces the one-year default, in either direction. -/
theorem writtenConsentExpiry_indicated (issued : Date) (x : Nat) :
    writtenConsentExpiry issued (some x) = x := rfl

/-- Art. 9(5): a tacit consent expires one calendar year after the 30-day period. -/
def tacitConsentExpiry (hol : List Date) (ack : Date) : Nat :=
  ((Date.ofDays (decisionDeadline hol ack)).addMonths 12).toDays

/-- Art. 9(6): the facts of a pending shipment. -/
structure PendingShipment where
  /-- Art. 16(a): contract between notifier and consignee. -/
  contract : Bool
  /-- Art. 16(b): written confirmation that the financial guarantee is in place. -/
  guaranteeInPlace : Bool
  /-- Written consent of all authorities, or tacit consent of transit. -/
  allConsents : Bool
  /-- Start of the shipment. -/
  start : Date
  /-- Receipt by the facility. -/
  receipt : Date
  /-- Last day of validity of the consents (Art. 9(4) or (5)). -/
  expiry : Nat
  deriving DecidableEq, Repr

/-- Art. 9(6): the shipment may take place after Art. 16(a) and (b) are met, during the validity
    of all consents, and after receipt of the waste. -/
def mayShip (p : PendingShipment) : Bool :=
  p.contract && p.guaranteeInPlace && p.allConsents &&
    decide (p.start.toDays ≤ p.receipt.toDays) && decide (p.start.toDays ≤ p.expiry)

/-- Art. 9(6): no shipment before the contract and the guarantee. -/
theorem mayShip_needs_16 (p : PendingShipment) (h : p.contract = false) : mayShip p = false := by
  simp [mayShip, h]

/-- Art. 9(6): no shipment without all consents. -/
theorem mayShip_needs_consents (p : PendingShipment) (h : p.allConsents = false) :
    mayShip p = false := by
  simp [mayShip, h]

/-- Art. 9(6): no shipment outside the validity. -/
theorem mayShip_within_expiry (p : PendingShipment) (h : p.expiry < p.start.toDays) :
    mayShip p = false := by
  have hle : ¬ p.start.toDays ≤ p.expiry := Nat.not_le.mpr h
  simp [mayShip, hle]

/-- Art. 9(7) and Art. 85(5) of Regulation 2024/1157: the completion date, at most one year after
    receipt and at most 21 May 2027. -/
def completionDeadlineCapped (hol : List Date) (receipt : Date) (shorter : Option Nat) : Nat :=
  min (shorter.getD (completionDeadline hol receipt)) oldConsentCompletionLimit.toDays

/-- Art. 9(7): the capped date is still within the one-year (or shorter) limit of this
    Regulation. -/
theorem completion_le_art9 (hol : List Date) (receipt : Date) (shorter : Option Nat) :
    completionDeadlineCapped hol receipt shorter ≤ shorter.getD (completionDeadline hol receipt) :=
  Nat.min_le_left _ _

/-- Art. 85(5) of Regulation 2024/1157: the completion date never passes 21 May 2027. -/
theorem completion_le_transition (hol : List Date) (receipt : Date) (shorter : Option Nat) :
    completionDeadlineCapped hol receipt shorter ≤ oldConsentCompletionLimit.toDays :=
  Nat.min_le_right _ _

/-- Art. 9(8): the grounds on which consent shall be withdrawn. -/
inductive WithdrawalGround where
  /-- (a) -/
  | compositionNotAsNotified
  /-- (b) -/
  | conditionsNotRespected
  /-- (c) -/
  | notPerPermit
  /-- (d) -/
  | notPerDocuments
  deriving DecidableEq, Repr

/-- Art. 9(8): knowledge of one of the grounds obliges the authority to withdraw. -/
def WithdrawalGround.obliges (_ : WithdrawalGround) : Bool := true

/-- Art. 9(8): any non-empty list of known grounds obliges withdrawal. -/
def withdrawalObliged (known : List WithdrawalGround) : Bool := !known.isEmpty

/-- Art. 9(8): a known ground is never ignored. -/
theorem withdrawal_of_ground (g : WithdrawalGround) : withdrawalObliged [g] = true := rfl

/-! ## Conditions (Art. 10) -/

/-- Art. 10(1) to (5): the facts of a condition attached to a consent. -/
structure ConditionCase where
  /-- Laid down within the 30-day period of Art. 9(1). -/
  withinPeriod : Bool
  /-- Based on a reason of Art. 11 or 12. -/
  basedOnReason : Bool
  /-- On transport, more stringent than for a shipment wholly within the Member State. -/
  transportMoreStringent : Bool
  /-- The condition concerns transport (Art. 10(2)). -/
  isTransport : Bool
  /-- Attaches the consent to the guarantee being applicable at the start (Art. 10(3)). -/
  guaranteeCondition : Bool
  /-- Requires records of inputs, outputs and balances (Art. 10(5)). -/
  recordsCondition : Bool
  deriving DecidableEq, Repr

/-- Art. 10(1) to (3): a condition is laid down within the period and is never more stringent on
    transport than for purely national shipments. -/
def conditionsAllowed (c : ConditionCase) : Bool :=
  c.withinPeriod && !c.transportMoreStringent

/-- Art. 10(1): no condition after the 30-day period. -/
theorem conditions_need_period (c : ConditionCase) (h : c.withinPeriod = false) :
    conditionsAllowed c = false := by
  simp [conditionsAllowed, h]

/-- Art. 10(2): transport conditions are never more stringent than for similar shipments wholly
    within the Member State. -/
theorem transport_not_more_stringent (c : ConditionCase) (h : c.transportMoreStringent = true) :
    conditionsAllowed c = false := by
  simp [conditionsAllowed, h]

/-- Art. 10(1): a condition other than on transport needs a reason of Art. 11 or 12, or one of
    the special conditions of Art. 10(3) and (5). -/
def conditionNeedsReason (c : ConditionCase) : Bool :=
  !c.isTransport && !c.basedOnReason && !c.guaranteeCondition && !c.recordsCondition

/-! ## Objections to recovery (Art. 12) -/

/-- Art. 12(1): the grounds of objection to a shipment for recovery, points (a) to (k). -/
inductive ObjectionGround where
  /-- (a): contrary to the Waste Framework Directive 2006/12/EC. -/
  | wasteFrameworkDirective
  /-- (b): contrary to national law on the environment, public order, safety or health. -/
  | nationalLaw
  /-- (c): contrary to the national recovery legislation of the country of dispatch. -/
  | dispatchRecoveryStandards
  /-- (d): previous conviction for illegal shipment or another environmental offence. -/
  | conviction
  /-- (e): repeated failure to comply with Arts. 15 and 16. -/
  | repeatedFailures
  /-- (f): conflict with international conventions. -/
  | conventions
  /-- (g): recovery not justified economically or environmentally. -/
  | uneconomicRecovery
  /-- (h): waste destined for disposal and not recovery. -/
  | disguisedDisposal
  /-- (i): no best available techniques in a Directive 96/61/EC facility. -/
  | noBat
  /-- (j): not treated under binding environmental, recovery or recycling standards. -/
  | bindingStandards
  /-- (k): not treated under the waste management plans of Directive 2006/12/EC. -/
  | wastePlans
  deriving DecidableEq, Repr

/-- Art. 12(1): all eleven grounds, in the order of the text. -/
def allGrounds : List ObjectionGround :=
  [.wasteFrameworkDirective, .nationalLaw, .dispatchRecoveryStandards, .conviction,
   .repeatedFailures, .conventions, .uneconomicRecovery, .disguisedDisposal, .noBat,
   .bindingStandards, .wastePlans]

/-- Art. 12(1) and (2): which grounds an authority may invoke; transit only (b), (d), (e) and
    (f). -/
def mayObject : Authority → ObjectionGround → Bool
  | .transit, .nationalLaw | .transit, .conviction | .transit, .repeatedFailures
  | .transit, .conventions => true
  | .transit, _ => false
  | _, _ => true

/-- Art. 12(2): the authorities of transit have exactly four grounds, out of eleven. -/
theorem transit_grounds :
    (allGrounds.filter (mayObject .transit)).length = 4 ∧ allGrounds.length = 11 := by
  decide

/-- Art. 12(2): a transit authority never objects on ground (a), (c), (g), (h), (i), (j) or
    (k). -/
theorem transit_objects_only_four (g : ObjectionGround)
    (h : g = .wasteFrameworkDirective ∨ g = .dispatchRecoveryStandards ∨
      g = .uneconomicRecovery ∨ g = .disguisedDisposal ∨ g = .noBat ∨
      g = .bindingStandards ∨ g = .wastePlans) : mayObject .transit g = false := by
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

/-- Art. 12(1): the authorities of destination and dispatch may invoke every ground. -/
theorem all_grounds_destination (g : ObjectionGround) : mayObject .destination g = true := by
  cases g <;> rfl

/-- Art. 12(4): the notification ceases to be valid when the problems are not resolved within
    the 30-day period. -/
def notificationLapses (objected resolvedInTime : Bool) : Bool :=
  objected && !resolvedInTime

/-- Art. 12(4): after a lapse, a new notification is needed unless all authorities and the
    notifier agree otherwise. -/
def newNotificationRequired (lapsed allAgree : Bool) : Bool :=
  lapsed && !allAgree

/-- Art. 12(4): an unresolved objection without agreement forces a new notification. -/
theorem new_notification_of_lapse :
    newNotificationRequired (notificationLapses true false) false = true := rfl

/-! ## Pre-consented facilities (Art. 14) -/

/-- Art. 14(2): for a general notification the validity of a consent may be extended to at most
    three years. -/
def generalConsentExpiry (issued : Date) (extendedMonths : Nat) : Nat :=
  (issued.addMonths (min extendedMonths 36)).toDays

/-- Art. 14(2): the extension is capped at 36 months by the definition. -/
theorem generalConsent_cap (issued : Date) (m : Nat) :
    generalConsentExpiry issued m = (issued.addMonths (min m 36)).toDays := rfl

/-- Art. 14(4) and (5): seven working days, or at most the 30-day period when more time is
    needed and the notifier has been informed. -/
def preConsentedDecisionDeadline (hol : List Date) (ack : Date) (moreTime : Bool) : Nat :=
  if moreTime then decisionDeadline hol ack
  else min (addWorkingDays hol ack.toDays 7) (decisionDeadline hol ack)

/-- Art. 14(4) and (5): whatever the case, the pre-consented procedure ends within 30 days of the
    acknowledgement. -/
theorem preConsented_le_30 (hol : List Date) (ack : Date) (moreTime : Bool) :
    preConsentedDecisionDeadline hol ack moreTime ≤ decisionDeadline hol ack := by
  unfold preConsentedDecisionDeadline
  split
  · exact Nat.le_refl _
  · exact Nat.min_le_right _ _

/-- Art. 14(5): the seven working days for more time are counted from the acknowledgement. -/
def moreTimeNoticeDeadline (hol : List Date) (ack : Date) : Nat :=
  addWorkingDays hol ack.toDays 7

/-- Art. 14(4): a pre-consented facility is decided no later than a normal consent. -/
theorem preConsent_deadline_le (hol : List Date) (ack : Date) :
    preConsentedDecisionDeadline hol ack false ≤ decisionDeadline hol ack :=
  preConsented_le_30 hol ack false

/-! ## Interim operations (Art. 15) -/

/-- Art. 15(b): consent to an interim operation only if there is no ground for objection to
    the facilities carrying out later interim or non-interim operations. -/
def interimConsentAllowed (groundsForSubsequent : Bool) : Bool :=
  !groundsForSubsequent

/-- Art. 15(b): a ground for objection to a later facility blocks consent to the interim
    shipment. -/
theorem interim_blocked (g : Bool) (h : g = true) : interimConsentAllowed g = false := by
  simp [interimConsentAllowed, h]

/-- Art. 15(c): written confirmation of receipt within three days. -/
def interimReceiptDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.days 3)

/-- Art. 15(d): the interim certificate is due 30 days after completion and at the latest one
    year after receipt, or the shorter period of Art. 9(7). -/
def interimCertificateDeadline (hol : List Date) (receipt completion : Date)
    (shorter : Option Nat) : Nat :=
  min (periodEnd hol completion (.days 30)) (shorter.getD (periodEnd hol receipt (.years 1)))

/-- Art. 15(d): the certificate is never due later than one year after receipt (or the shorter
    period). -/
theorem interimCertificate_le_year (hol : List Date) (r c : Date) (s : Option Nat) :
    interimCertificateDeadline hol r c s ≤ s.getD (periodEnd hol r (.years 1)) :=
  Nat.min_le_right _ _

/-- Art. 15(d): the certificate is never due later than 30 days after completion. -/
theorem interimCertificate_le_30 (hol : List Date) (r c : Date) (s : Option Nat) :
    interimCertificateDeadline hol r c s ≤ periodEnd hol c (.days 30) :=
  Nat.min_le_left _ _

/-- Art. 15(e): a certificate of the later operation within one year of delivery. -/
def subsequentCertificateDeadline (hol : List Date) (delivery : Date) : Nat :=
  periodEnd hol delivery (.years 1)

/-- Art. 15(f): where the waste is delivered to a facility in the country of dispatch, another
    Member State or a third country. -/
inductive DeliveryPlace where
  /-- (f)(i): the initial country of dispatch or another Member State. -/
  | dispatchOrMemberState
  /-- (f)(ii): a third country. -/
  | thirdCountry
  deriving DecidableEq, Repr

/-- Art. 15(f): every delivery to a facility outside the initial notification requires a new
    notification. -/
def newNotificationForDelivery : DeliveryPlace → Bool
  | .dispatchOrMemberState => true
  | .thirdCountry => true

/-- Art. 15(f): a new notification is required in both cases. -/
theorem new_notification_delivery (p : DeliveryPlace) : newNotificationForDelivery p = true := by
  cases p <;> rfl

/-! ## Exports to non-OECD Decision countries (Art. 37) -/

/-- Art. 37(1) and (2): the control chosen by a country to which the OECD Decision does not
    apply, or no reply. -/
inductive CountryControl where
  /-- (a): prohibition. -/
  | prohibition
  /-- (b): prior written notification and consent. -/
  | priorNotification
  /-- (c): no control in the country of destination. -/
  | noControl
  /-- No confirmation received or no contact: paragraph 2 applies (b). -/
  | noReply
  deriving DecidableEq, Repr

/-- Art. 37(2): a country that has not replied is treated as requiring prior notification and
    consent. -/
def effectiveControl : CountryControl → CountryControl
  | .noReply => .priorNotification
  | c => c

/-- Art. 37(5): the listing of the waste. -/
inductive Art37Listing where
  /-- Waste classified under one entry of Annex III or IIIA. -/
  | annexIIIOrIIIA
  /-- A mixture, waste not classified under a single entry, or Annex IIIB waste. -/
  | mixtureOrUnclassifiedOrIIIB
  deriving DecidableEq, Repr

/-- Art. 37: the procedure for an export of Annex III or IIIA waste. -/
inductive ExportProcedure where
  | prohibited
  | notification
  | generalInformation
  deriving DecidableEq, Repr

/-- Art. 37(1) to (3) and (5): the procedure by country control and listing. -/
def art37Procedure (l : Art37Listing) (c : CountryControl) : ExportProcedure :=
  match effectiveControl c with
  | .prohibition => .prohibited
  | .priorNotification => .notification
  | .noControl =>
    match l with
    | .annexIIIOrIIIA => .generalInformation
    | .mixtureOrUnclassifiedOrIIIB => .notification
  | .noReply => .notification

/-- Art. 37(2): no reply means prior notification, whatever the listing. -/
theorem art37_no_reply (l : Art37Listing) :
    art37Procedure l .noReply = .notification := by
  cases l <;> rfl

/-- Art. 37(1)(a): a prohibition means no export. -/
theorem art37_prohibition (l : Art37Listing) :
    art37Procedure l .prohibition = .prohibited := by
  cases l <;> rfl

/-- Art. 37(3): with no control, a single-entry Annex III or IIIA shipment falls under Art. 18
    (general information). -/
theorem art37_no_control_green :
    art37Procedure .annexIIIOrIIIA .noControl = .generalInformation := rfl

/-- Art. 37(5): mixtures, unclassified waste and Annex IIIB waste need notification even where
    the country applies no control. -/
theorem art37_no_control_mixture :
    art37Procedure .mixtureOrUnclassifiedOrIIIB .noControl = .notification := rfl

/-- Art. 37(4): the facility in the country of destination must be authorised under its
    national law. -/
def art37MayExport (l : Art37Listing) (c : CountryControl) (facilityAuthorised : Bool) : Bool :=
  facilityAuthorised &&
    match art37Procedure l c with
    | .prohibited => false
    | _ => true

/-- Art. 37(4): no export to an unauthorised facility. -/
theorem art37_needs_facility (l : Art37Listing) (c : CountryControl) (h : facilityAuthorised = false) :
    art37MayExport l c facilityAuthorised = false := by
  simp [art37MayExport, h]

/-- Art. 37(1)(a) and (4): no export to a prohibiting country, even to an authorised
    facility. -/
theorem art37_no_export_prohibition (l : Art37Listing) :
    art37MayExport l .prohibition true = false := by
  cases l <;> rfl

/-- Art. 85(2)(b) of Regulation 2024/1157: Art. 37 continues to apply until 21 May 2027, when
    Regulation 1418/2007 is repealed. -/
def art37AppliesUntil : Date := nonOECDListDate

/-- Art. 85(2)(b) of Regulation 2024/1157: before 21 May 2027 the export follows Art. 37 of this
    Regulation. -/
def art37Governs (d : Date) : Bool := decide (d < art37AppliesUntil)

/-- Art. 85(2)(b): Art. 37 governs an export before 21 May 2027. -/
theorem art37_governs_before (d : Date) (h : d < art37AppliesUntil) : art37Governs d = true := by
  simp [art37Governs, h]

/-- Art. 85(2)(b): from 21 May 2027 Art. 37 no longer governs. -/
theorem art37_not_governs_after (d : Date) (h : art37AppliesUntil ≤ d) : art37Governs d = false := by
  have h' : ¬ d < art37AppliesUntil := Nat.not_lt.mpr h
  simp [art37Governs, h']

end EuLaw.Environment.WasteShipments2006
