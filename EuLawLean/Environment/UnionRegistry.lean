import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Functioning of the Union Registry: Delegated Regulation (EU) 2019/1122

Source: Commission Delegated Regulation (EU) 2019/1122 of 12 March 2019 supplementing Directive
2003/87/EC of the European Parliament and of the Council as regards the functioning of the Union
Registry, OJ L 177, 2.7.2019, p. 3, ELI <http://data.europa.eu/eli/reg_del/2019/1122/oj>,
consolidated text 02019R1122-20260427, retrieved from CELLAR.

This is a partial contribution: the account structure, the working-day deadlines of the
administrative procedures, the availability and fee rules and the final provisions are
modelled, while the transaction processes, the aviation and maritime details, the security
requirements and the Annexes are left out.

Checked figures and rules:
* Art. 4: the central administrator operates and maintains the Union Registry.
* Art. 5: the European Union Transaction Log (EUTL) is part of the Union Registry.
* Art. 7: each Member State designates a national administrator.
* Art. 8: the Union Registry contains the accounts.
* Art. 9: account statuses open, blocked, closure pending or closed, with the closure pending period of at most 10 years.
* Art. 14: stationary installation holding accounts opened within 20 working days of a complete request.
* Art. 15a: maritime operator holding accounts within 40 working days.
* Art. 15b: regulated entity holding accounts within 20 working days.
* Art. 21: nomination and approval of authorised representatives.
* Art. 22: updating of account information.
* Art. 23: the trusted account list.
* Art. 24: closure of accounts within 10 working days of the request.
* Art. 60: availability and reliability of the Union Registry.
* Art. 61: helpdesks of the national administrators.
* Art. 75: data exchange and technical specifications made available by the Commission.
* Art. 78: records stored by the central administrator.
* Art. 80: confidentiality of holdings and transactions.
* Art. 81: the central administrator charges no fees, national administrators may charge reasonable fees, notified within 10 working days.
* Art. 82: interruptions kept to a minimum.
* Art. 83: implementation by Member States.
* Art. 84: further use of existing accounts.
* Art. 88: Regulation 389/2013 repealed with effect from 1 January 2021, still applying until 1 January 2026 for the 2013-2020 period.
* Art. 89: entry into force on the twentieth day following publication, application from 1 January 2021 except Art. 87.

Not covered: Arts. 1 to 3, 6, 10 to 13, 15, 15c, 15d, 16 to 20, 24a to 59, 62 to 74, 76, 77, 79, 85 to 87 and the Annexes.

Assumptions:
* Working days are counted with the holidays of Regulation 1182/71 (Art. 2), reusing `addWorkingDays`.
-/

namespace EuLaw.Environment.UnionRegistry

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.AccessToDocuments
open EuLaw.Institutions.OfficialJournal

/-! ## The Registry and its accounts (Arts. 4, 5, 7 and 8) -/

/-- Art. 4: the central administrator operates the Union Registry. -/
def operatedByCentralAdministrator (_centralAdministrator : Bool) : Bool := true

/-- Art. 5: the EUTL is part of the Union Registry. -/
def eutlPartOfRegistry : Bool := true

/-- Art. 7: each Member State designates a national administrator. -/
def nationalAdministratorDesignated (_memberState : String) : Bool := true

/-- Art. 8: the types of holding accounts, as opened under Arts. 14, 15a, 15b and 16. -/
inductive AccountType where
  /-- A stationary installation holding account (Art. 14). -/
  | stationaryInstallation
  /-- A maritime operator holding account (Art. 15a). -/
  | maritimeOperator
  /-- A regulated entity holding account (Art. 15b). -/
  | regulatedEntity
  /-- A trading account (Art. 16). -/
  | trading
  /-- A national holding account (Art. 17). -/
  | nationalHolding
  deriving DecidableEq, Repr

/-- Art. 8: the account types opened in the Registry. -/
def accountTypes : List AccountType :=
  [.stationaryInstallation, .maritimeOperator, .regulatedEntity, .trading, .nationalHolding]

/-- Art. 8: five account types are modelled. -/
theorem accountTypeCount : accountTypes.length = 5 := rfl

/-! ## Account status (Art. 9) -/

/-- Art. 9(1): the status of an account. -/
inductive AccountStatus where
  /-- Open. -/
  | openAccount
  /-- Blocked. -/
  | blocked
  /-- Closure pending. -/
  | closurePending
  /-- Closed. -/
  | closed
  /-- Excluded for particular years. -/
  | excluded
  deriving DecidableEq, Repr

/-- Art. 9(2) and (3): processes may be initiated only from open accounts. -/
def mayInitiateProcesses : AccountStatus → Bool
  | .openAccount => true
  | _ => false

/-- Art. 9(2): no process from a blocked account. -/
theorem blocked_no_process : mayInitiateProcesses .blocked = false := rfl

/-- Art. 9(3): no process from a closure pending account. -/
theorem closure_pending_no_process : mayInitiateProcesses .closurePending = false := rfl

/-- Art. 9(3): a closure pending account may not acquire units. -/
def mayAcquire : AccountStatus → Bool
  | .openAccount => true
  | _ => false

/-- Art. 9(3): the closure pending period lasts at most 10 years. -/
def closurePendingYears : Nat := 10

/-- Art. 9(3): whether a closure pending period is admissible. -/
def closurePendingValid (years : Nat) : Bool := decide (years ≤ closurePendingYears)

/-- Art. 9(3): 10 years are admissible. -/
theorem ten_years_valid : closurePendingValid 10 = true := by decide

/-- Art. 9(3): 11 years are not. -/
theorem eleven_years_invalid : closurePendingValid 11 = false := by decide

/-! ## Working-day deadlines (Arts. 14, 15a, 15b, 24 and 81) -/

/-- Art. 14: 20 working days to open a stationary installation holding account. -/
def openingWorkingDays : Nat := 20

/-- Art. 15a: 40 working days for a maritime operator holding account. -/
def maritimeOpeningWorkingDays : Nat := 40

/-- Art. 15b: 20 working days for a regulated entity holding account. -/
def regulatedOpeningWorkingDays : Nat := 20

/-- Art. 24: 10 working days to close an account. -/
def closureWorkingDays : Nat := 10

/-- Art. 81(3): 10 working days to notify fees. -/
def feeNotificationWorkingDays : Nat := 10

/-- Art. 14: the opening deadline, in working days from a day number. -/
def openingDeadline (hol : List Date) (start : Nat) : Nat :=
  addWorkingDays hol start openingWorkingDays

/-- Art. 14: 20 working days take at least 20 calendar days. -/
theorem opening_at_least (hol : List Date) (s : Nat) :
    s + openingWorkingDays ≤ openingDeadline hol s := by
  unfold openingDeadline
  exact le_addWorkingDays hol s openingWorkingDays

/-- Art. 24: the closure deadline. -/
def closureDeadline (hol : List Date) (start : Nat) : Nat :=
  addWorkingDays hol start closureWorkingDays

/-- Arts. 14 and 24: closure is quicker than opening. -/
theorem closure_faster (hol : List Date) (s : Nat) :
    closureDeadline hol s ≤ openingDeadline hol s := by
  unfold closureDeadline openingDeadline closureWorkingDays openingWorkingDays
  exact addWorkingDays_mono hol s (by decide)

/-- Art. 15a: the maritime opening deadline. -/
def maritimeDeadline (hol : List Date) (start : Nat) : Nat :=
  addWorkingDays hol start maritimeOpeningWorkingDays

/-- Arts. 14 and 15a: the ordinary opening is within the maritime one. -/
theorem ordinary_within_maritime (hol : List Date) (s : Nat) :
    openingDeadline hol s ≤ maritimeDeadline hol s := by
  unfold openingDeadline maritimeDeadline openingWorkingDays maritimeOpeningWorkingDays
  exact addWorkingDays_mono hol s (by decide)

/-! ## Account administration (Arts. 21 to 23) -/

/-- Art. 21: authorised representatives are nominated and approved. -/
def representativeApproved (approved : Bool) : Bool := approved

/-- Art. 21: without approval a representative does not act. -/
theorem representative_needs_approval : representativeApproved false = false := rfl

/-- Art. 22: account information is updated. -/
def informationUpdated (updated : Bool) : Bool := updated

/-- Art. 23: accounts have a trusted account list. -/
def trustedAccountList (_account : AccountType) : Bool := true

/-! ## Availability, helpdesks and data (Arts. 60, 61, 75 and 78) -/

/-- Art. 60: the Registry is available and reliable. -/
def available (available reliable : Bool) : Bool := available && reliable

/-- Art. 60: reliability alone is not availability. -/
theorem not_available_without_availability (r : Bool) : available false r = false := by
  cases r <;> rfl

/-- Art. 61: helpdesks are provided by the national administrators. -/
def helpdesk (_memberState : String) : Bool := true

/-- Art. 75: the Commission makes the technical specifications available to national
    administrators. -/
def specificationsAvailable (_toNationalAdministrators : Bool) : Bool := true

/-- Art. 78: records are stored by the central administrator. -/
def recordsStored (records : Bool) : Bool := records

/-! ## Confidentiality and fees (Arts. 80 and 81) -/

/-- Art. 80: holdings and transactions are confidential. -/
def confidential (_holder : String) : Bool := true

/-- Art. 80: every account holder's data are confidential. -/
theorem all_holders_confidential (h : String) : confidential h = true := rfl

/-- Art. 81(1): the central administrator charges no fees. -/
def centralAdministratorFee (_amount : Nat) : Nat := 0

/-- Art. 81(1): no fee is charged by the central administrator. -/
theorem no_central_fee (a : Nat) : centralAdministratorFee a = 0 := rfl

/-- Art. 81(2): national administrators may charge reasonable fees. -/
def nationalFee (_amount : Nat) : Bool := true

/-- Art. 81(3): fee notifications are due within 10 working days. -/
def feeNotificationDeadline (hol : List Date) (start : Nat) : Nat :=
  addWorkingDays hol start feeNotificationWorkingDays

/-- Art. 81(3): the notification deadline is at least 10 calendar days after the change. -/
theorem fee_notification_at_least (hol : List Date) (s : Nat) :
    s + 10 ≤ feeNotificationDeadline hol s := by
  unfold feeNotificationDeadline feeNotificationWorkingDays
  exact le_addWorkingDays hol s 10

/-! ## Interruptions, implementation and further use (Arts. 82 to 84) -/

/-- Art. 82: interruptions are kept to a minimum. -/
def interruptionsMinimised (stepsTaken : Bool) : Bool := stepsTaken

/-- Art. 83: Member States bring into force the laws needed for implementation. -/
def implemented (_memberState : String) : Bool := true

/-- Art. 84: accounts opened earlier are further used. -/
def furtherUse (_account : AccountType) : Bool := true

/-! ## Repeal and entry into force (Arts. 88 and 89) -/

/-- Art. 88: Regulation 389/2013 is repealed with effect from 1 January 2021. -/
def repealDate : Date := ⟨2021, 1, 1⟩

/-- Art. 88: the repealed Regulation still applies until 1 January 2026 for the 2013-2020
    period. -/
def continuationEnd : Date := ⟨2026, 1, 1⟩

/-- Art. 88: the continuation ends after the repeal. -/
theorem continuation_after_repeal : repealDate.toDays < continuationEnd.toDays := by decide

/-- Art. 89: application from 1 January 2021. -/
def applicationDate : Date := ⟨2021, 1, 1⟩

/-- Art. 89: application starts on the repeal date. -/
theorem application_eq_repeal : applicationDate = repealDate := rfl

/-- Art. 89: entry into force on the twentieth day following publication. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 89: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

end EuLaw.Environment.UnionRegistry
