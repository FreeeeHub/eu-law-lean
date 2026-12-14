import EuLawLean.Time.Calendar

/-!
# Central repository for reporting and statistics: Commission Delegated Regulation (EU) 2021/2223

Source: Commission Delegated Regulation (EU) 2021/2223 of 30 September 2021 supplementing
Regulation (EU) 2019/817 with detailed rules on the operation of the central repository for
reporting and statistics, OJ L 448, 15.12.2021, p. 7, ELI
<http://data.europa.eu/eli/reg_del/2021/2223/oj>, consolidated version 02021R2223-20260312 (as
amended by Delegated Regulation (EU) 2026/49), retrieved from CELLAR.

Checked figures and rules:
* Art. 1(4): critical identity data are names, travel document number, address, telephone and
  IP address, email addresses and biometric data.
* Art. 2: the central repository holds statistical data and reports, technical reports and a
  unique reference number that cannot be used to retrieve the underlying identity files.
* Art. 3: the technical solution and reporting tool, hosted at eu-LISA's technical site and at
  the backup site.
* Art. 4: read-only copies, extracted at least daily, by one-way extraction.
* Art. 5: only anonymised data are stored; the anonymisation of critical identity data is
  irreversible.
* Art. 6: access by authorised staff through user profiles, logs with at least a timestamp, the
  authority and the report type, logs kept one year then erased, and the principles of
  need-to-know, least privilege and segregation of duties.
* Art. 7: eu-LISA is the data processor for the anonymisation.
* Art. 8: the data are consulted only for reporting and statistics, with integrity and
  traceable changes.
* Art. 9: entry into force on the twentieth day following publication (OJ, 15 December 2021, so
  4 January 2022).

Assumptions:
- The user profiles and log entries are inputs.

Not modelled: the detailed report catalogue of Art. 2(5) and the data quality feedback tool of
Art. 6(8).
-/

namespace EuLaw.Migration.CentralRepository

open EuLaw.Time

/-! ## Definitions (Art. 1) -/

/-- Art. 1(4): the kinds of critical identity data. -/
inductive CriticalIdentityDatum where
  | name
  | travelDocumentNumber
  | address
  | phoneOrIp
  | email
  | biometric
  deriving DecidableEq, Repr

/-- Art. 1(4): the six kinds (a) to (f). -/
def criticalIdentityData : List CriticalIdentityDatum :=
  [.name, .travelDocumentNumber, .address, .phoneOrIp, .email, .biometric]

/-- Art. 1(4): six kinds. -/
theorem criticalIdentityData_length : criticalIdentityData.length = 6 := rfl

/-! ## Storage and anonymisation (Arts. 2, 4 and 5) -/

/-- Art. 2(4): the unique reference number cannot retrieve the underlying identity files. -/
def canRetrieveIdentityFile (_referenceNumber : Bool) : Bool :=
  false

/-- Art. 2(4): the reference number never retrieves an identity file. -/
theorem no_identity_retrieval : canRetrieveIdentityFile true = false := rfl

/-- Art. 4: extraction is one-way and at least daily. -/
def extractionAllowed (oneWay : Bool) : Bool :=
  oneWay

/-- Art. 4: a two-way extraction is not allowed. -/
theorem one_way_only : extractionAllowed false = false := rfl

/-- Art. 4: the minimum extraction frequency is daily. -/
def extractionFrequencyDays : Nat := 1

/-- Art. 5(1): only anonymised data are stored in the central repository. -/
def mayStore (anonymised : Bool) : Bool :=
  anonymised

/-- Art. 5(1): no storage of non-anonymised data. -/
theorem only_anonymised_stored : mayStore false = false := rfl

/-- Art. 5(2): anonymisation is irreversible. -/
def reversible (_ : Bool) : Bool :=
  false

/-- Art. 5(2): no reversal of the anonymisation. -/
theorem irreversible : reversible true = false := rfl

/-! ## Access and logs (Art. 6) -/

/-- Art. 6(7): the access principles. -/
inductive AccessPrinciple where
  | needToKnow
  | leastPrivilege
  | segregationOfDuties
  deriving DecidableEq, Repr

/-- Art. 6(7): the three principles (a) to (c). -/
def accessPrinciples : List AccessPrinciple :=
  [.needToKnow, .leastPrivilege, .segregationOfDuties]

/-- Art. 6(7): three principles. -/
theorem accessPrinciples_length : accessPrinciples.length = 3 := rfl

/-- Art. 6(5): a log entry has at least a timestamp, an authority and a report type. -/
structure LogEntry where
  timestamp : Date
  authority : String
  reportType : String
  deriving DecidableEq, Repr

/-- Art. 6(6): logs are kept one year, then erased automatically. -/
def logRetentionMonths : Nat := 12

/-- Art. 6(6): the retention is one year. -/
theorem logRetention_eq : logRetentionMonths = 12 := rfl

/-! ## Data protection (Arts. 7 and 8) -/

/-- Art. 8(1): the data are consulted only for reporting and statistics. -/
def purposeAllowed (reporting statistics : Bool) : Bool :=
  reporting || statistics

/-- Art. 8(1): no consultation for another purpose. -/
theorem no_other_purpose : purposeAllowed false false = false := rfl

/-- Art. 8(2): changes to the data are traceable. -/
def changeTraceable (traceable : Bool) : Bool :=
  traceable

/-- Art. 8(2): an untraceable change is not acceptable. -/
theorem traceable_required : changeTraceable false = false := rfl

/-- Art. 7: eu-LISA is the data processor for the anonymisation. -/
def dataProcessor (euLisa : Bool) : Bool :=
  euLisa

/-- Art. 7: eu-LISA is the processor. -/
theorem eulisa_processor : dataProcessor true = true := rfl

/-! ## Entry into force (Art. 9) -/

/-- OJ publication on 15 December 2021. -/
def published : Date := ⟨2021, 12, 15⟩

/-- Art. 9: the twentieth day following publication. -/
def entryIntoForce : Date := published.addDays 20

/-- Art. 9: 4 January 2022. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2022, 1, 4⟩ := by decide

end EuLaw.Migration.CentralRepository
