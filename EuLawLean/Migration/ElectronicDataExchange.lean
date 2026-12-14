import EuLawLean.Time.Calendar

/-!
# Electronic data exchange with the Commission: Commission Implementing Regulation (EU) No 802/2014

Source: Commission Implementing Regulation (EU) No 802/2014 of 24 July 2014 establishing models
for national programmes and establishing the terms and conditions of the electronic data
exchange system between the Commission and Member States pursuant to Regulation (EU) No 514/2014,
OJ L 219, 25.7.2014, p. 22, ELI <http://data.europa.eu/eli/reg_impl/2014/802/oj>, original text
32014R0802 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the national programme model is in the Annex.
* Art. 2: the Commission establishes SFC2014 for all official exchanges.
* Art. 3(2): structured data prevail over non-structured data in case of inconsistency.
* Art. 4(1) and (2): the parties enter the data, and a person other than the one who entered
  them verifies and submits them.
* Art. 4(4): a compulsory electronic signature.
* Art. 5: six characteristics (interactive forms, automatic calculations, embedded controls,
  alerts, status tracking, historical data).
* Art. 6(3): paper exchange in case of force majeure, malfunction or lack of connection
  exceeding one working day in the last week before a deadline, or five working days at other
  times; the data are entered afterwards.
* Art. 6(4): for paper, the post stamp date is the submission date.
* Art. 7: the Commission establishes the SFC IT security policy.
* Art. 8: entry into force on the day following publication (OJ, 25 July 2014, so 26 July 2014).

Assumptions:
- The downtime is an input in working days.
- The identity of the persons entering and submitting is an input.

Not modelled: the Annex model of the national programme and the details of the IT security
policy.
-/

namespace EuLaw.Migration.ElectronicDataExchange

open EuLaw.Time

/-! ## The system (Arts. 2 and 3) -/

/-- Art. 2: the electronic data exchange system is SFC2014. -/
def systemName : String := "SFC2014"

/-- Art. 3(2): in case of inconsistency, the structured data are used. -/
def structuredPrevails (_nonStructured : Bool) : Bool :=
  true

/-- Art. 3(2): structured data always prevail. -/
theorem structured_wins (b : Bool) : structuredPrevails b = true := rfl

/-! ## Operation (Art. 4) -/

/-- Art. 4(2): the person who enters the data is not the person who submits them. -/
def separationOfTasks (enteredBy submittedBy : Nat) : Bool :=
  enteredBy != submittedBy

/-- Art. 4(2): the same person may not enter and submit. -/
theorem same_person_not_allowed (n : Nat) : separationOfTasks n n = false := by
  simp [separationOfTasks]

/-- Art. 4(2): two different persons satisfy the rule. -/
theorem different_persons : separationOfTasks 1 2 = true := by decide

/-- Art. 4(4): the electronic signature is compulsory. -/
def electronicSignatureRequired (_ : Bool) : Bool :=
  true

/-- Art. 4(4): the signature is required. -/
theorem signature_required : electronicSignatureRequired false = true := rfl

/-! ## Characteristics (Art. 5) -/

/-- Art. 5: the six characteristics. -/
inductive Characteristic where
  | interactiveForms
  | automaticCalculations
  | embeddedControls
  | alerts
  | statusTracking
  | historicalData
  deriving DecidableEq, Repr

/-- Art. 5: the six characteristics (a) to (f). -/
def characteristics : List Characteristic :=
  [.interactiveForms, .automaticCalculations, .embeddedControls, .alerts, .statusTracking,
   .historicalData]

/-- Art. 5: six characteristics. -/
theorem characteristics_length : characteristics.length = 6 := rfl

/-! ## Transmission (Art. 6) -/

/-- Art. 6(3): paper exchange is allowed when the downtime exceeds one working day in the last
    week before a deadline, or five working days otherwise. -/
def paperAllowed (downtimeWorkingDays : Nat) (lastWeekBeforeDeadline : Bool) : Bool :=
  if lastWeekBeforeDeadline then decide (1 < downtimeWorkingDays)
  else decide (5 < downtimeWorkingDays)

/-- Art. 6(3): two working days of downtime in the last week allow paper. -/
theorem paper_last_week : paperAllowed 2 true = true := by decide

/-- Art. 6(3): one working day in the last week does not. -/
theorem no_paper_one_day : paperAllowed 1 true = false := by decide

/-- Art. 6(3): six working days at other times allow paper. -/
theorem paper_other_times : paperAllowed 6 false = true := by decide

/-- Art. 6(3): five working days at other times do not. -/
theorem no_paper_five_days : paperAllowed 5 false = false := by decide

/-- Art. 6(4): for paper, the post stamp date is the submission date. -/
def submissionDate (paper : Bool) (electronic postStamp : Date) : Date :=
  if paper then postStamp else electronic

/-- Art. 6(4): the paper submission date is the post stamp. -/
theorem paper_date : submissionDate true ⟨2026, 1, 5⟩ ⟨2026, 1, 3⟩ = ⟨2026, 1, 3⟩ := rfl

/-- Art. 6(2): the electronic submission date is the transmission date. -/
theorem electronic_date : submissionDate false ⟨2026, 1, 5⟩ ⟨2026, 1, 3⟩ = ⟨2026, 1, 5⟩ := rfl

/-! ## Security and entry into force (Arts. 7 and 8) -/

/-- Art. 7: the Commission establishes the IT security policy. -/
def securityPolicyEstablished : Bool := true

/-- Art. 7: the policy is established. -/
theorem policy_established : securityPolicyEstablished = true := rfl

/-- OJ publication on 25 July 2014. -/
def published : Date := ⟨2014, 7, 25⟩

/-- Art. 8: entry into force on the day following publication. -/
def entryIntoForce : Date := published.addDays 1

/-- Art. 8: 26 July 2014. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2014, 7, 26⟩ := by decide

end EuLaw.Migration.ElectronicDataExchange
