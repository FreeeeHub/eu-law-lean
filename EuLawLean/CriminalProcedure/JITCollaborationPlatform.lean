import EuLawLean.Time.Calendar

/-!
# JITs collaboration platform: Regulation (EU) 2023/969

Source: Regulation (EU) 2023/969 of the European Parliament and of the Council of 10 May 2023
establishing a collaboration platform to support the functioning of joint investigation teams
and amending Regulation (EU) 2018/1726, OJ L 132, 17.5.2023, p. 1, ELI
<http://data.europa.eu/eli/reg/2023/969/oj>, original text 32023R0969 (never consolidated),
retrieved from CELLAR.

The Regulation sets up a voluntary IT platform for joint investigation teams (JITs), with the
centralised information system hosted by eu-LISA, secure communication software, and rules on
access, data protection and retention.

Checked figures and rules:
* Art. 1: the platform is used on a voluntary basis; the Regulation covers responsibilities,
  access and data protection.
* Art. 2: scope over the operational and post-operational phases, from the signature of the JIT
  agreement until all data are removed from the centralised information system.
* Art. 3: ten definitions, including operational and non-operational data.
* Art. 4: three architecture components (centralised information system, communication
  software, connection to the JIT Network tools), hosted by eu-LISA.
* Art. 5: five purposes (coordination and management, exchange and temporary storage,
  secure communications, traceability, evaluation).
* Art. 21: operational data stored at most four weeks from upload, erased after download or at
  expiry.
* Art. 22: non-operational data stored at most five years from entry, erased after the
  evaluation or at expiry.
* Art. 28: the Commission determines the start of operations, not later than 7 December 2025.
* Art. 31: entry into force on the twentieth day following publication (OJ, 17 May 2023, so
  6 June 2023).

Assumptions:
* The retention dates are inputs; the periods are fixed by the Regulation.
* Whether all users have completed downloading is a Boolean input.

Not modelled: the implementing acts and technical architecture details (Arts. 4, 6), the
responsibilities of eu-LISA, Member States, Union bodies and the JITs Network Secretariat
(Arts. 7 to 10), the Programme Management Board and Advisory Group (Arts. 11, 12), the
creation of JIT collaboration spaces and administrators (Arts. 13, 14), the detailed access
rules (Arts. 15 to 18), security and liability (Arts. 19, 20), the data protection articles
beyond retention (Arts. 23 to 25), monitoring (Art. 26), costs (Art. 27) and the amendment of
Regulation 2018/1726 (Art. 30).
-/

namespace EuLaw.CriminalProcedure.JITCollaborationPlatform

open EuLaw.Time

/-! ## Scope and architecture (Arts. 1 to 5) -/

/-- Art. 2(2): in scope from the signature of the JIT agreement until the data are removed. -/
def inScope (agreementSigned dataRemoved : Bool) : Bool :=
  agreementSigned && !dataRemoved

/-- Art. 2(2): the platform's rules stop applying once all data are removed. -/
theorem out_after_removal (a : Bool) : inScope a true = false := by
  cases a <;> rfl

/-- Art. 4: the architecture components. -/
inductive Component where
  | centralisedInformationSystem
  | communicationSoftware
  | connectionToJITNetworkTools
  deriving DecidableEq, Repr

/-- Art. 4: the three components. -/
def architecture : List Component :=
  [.centralisedInformationSystem, .communicationSoftware, .connectionToJITNetworkTools]

/-- Art. 4: three components. -/
theorem architecture_length : architecture.length = 3 := rfl

/-- Art. 5: the purposes of the platform. -/
inductive Purpose where
  | coordination
  | exchangeAndStorage
  | secureCommunication
  | traceability
  | evaluation
  deriving DecidableEq, Repr

/-- Art. 5: the five purposes (a) to (e). -/
def purposes : List Purpose :=
  [.coordination, .exchangeAndStorage, .secureCommunication, .traceability, .evaluation]

/-- Art. 5: five purposes. -/
theorem purposes_length : purposes.length = 5 := rfl

/-! ## Retention (Arts. 21 and 22) -/

/-- Art. 21(1): four weeks, in days. -/
def operationalRetentionDays : Nat := 28

/-- Art. 21(2): operational data are erased once every user has downloaded them or at the latest
    at expiry of the retention period. -/
def operationalErased (allDownloaded : Bool) (daysSinceUpload : Nat) : Bool :=
  allDownloaded || decide (operationalRetentionDays ≤ daysSinceUpload)

/-- Art. 21: at four weeks, the data are erased. -/
theorem erased_at_four_weeks : operationalErased false 28 = true := by decide

/-- Art. 21: before four weeks, they are kept unless downloaded. -/
theorem kept_before (d : Nat) (h : d < 28) : operationalErased false d = false := by
  have h' : ¬ operationalRetentionDays ≤ d := Nat.not_le.mpr h
  simp [operationalErased, h']

/-- Art. 21: after download, the data are erased at once. -/
theorem erased_after_download (d : Nat) : operationalErased true d = true := by
  simp [operationalErased]

/-- Art. 22(1): five years, in months. -/
def nonOperationalRetentionMonths : Nat := 60

/-- Art. 22(2): non-operational data are erased after the evaluation or at the latest at expiry
    of the retention period. -/
def nonOperationalErased (evaluated : Bool) (monthsSinceEntry : Nat) : Bool :=
  evaluated || decide (nonOperationalRetentionMonths ≤ monthsSinceEntry)

/-- Art. 22: at five years, the data are erased. -/
theorem erased_at_five_years : nonOperationalErased false 60 = true := by decide

/-- Art. 22: before five years, they are kept unless the evaluation is done. -/
theorem non_operational_kept (m : Nat) (h : m < 60) : nonOperationalErased false m = false := by
  have h' : ¬ nonOperationalRetentionMonths ≤ m := Nat.not_le.mpr h
  simp [nonOperationalErased, h']

/-- Art. 22: after the evaluation, the data are erased at once. -/
theorem erased_after_evaluation (m : Nat) : nonOperationalErased true m = true := by
  simp [nonOperationalErased]

/-! ## Start of operations and entry into force (Arts. 28 and 31) -/

/-- Art. 28(1): the platform starts not later than 7 December 2025. -/
def startOperationsDeadline : Date := ⟨2025, 12, 7⟩

/-- Art. 28(1): the actual start, capped at the deadline. -/
def startDate (determined : Date) : Date :=
  if determined ≤ startOperationsDeadline then determined else startOperationsDeadline

/-- Art. 28(1): the start never comes after the deadline. -/
theorem start_le_deadline (d : Date) : startDate d ≤ startOperationsDeadline := by
  unfold startDate
  split
  · assumption
  · exact Nat.le_refl _

/-- Art. 28(1): the start needs the implementing acts and a successful test. -/
def mayStart (implementingActsAdopted testPassed : Bool) : Bool :=
  implementingActsAdopted && testPassed

/-- Art. 28(1): no start without the test. -/
theorem no_start_without_test (a : Bool) : mayStart a false = false := by
  cases a <;> rfl

/-- OJ publication on 17 May 2023. -/
def published : Date := ⟨2023, 5, 17⟩

/-- Art. 31: the twentieth day following publication. -/
def entryIntoForce : Date := published.addDays 20

/-- Art. 31: 6 June 2023. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2023, 6, 6⟩ := by decide

/-- Art. 28 and 31: entry into force comes before the start deadline. -/
theorem entry_before_start : entryIntoForce < startOperationsDeadline := by decide

end EuLaw.CriminalProcedure.JITCollaborationPlatform
