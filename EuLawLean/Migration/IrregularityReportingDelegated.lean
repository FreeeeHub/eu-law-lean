import EuLawLean.Time.Calendar

/-!
# Specific provisions on irregularity reporting: Commission Delegated Regulation (EU) 2015/1973

Source: Commission Delegated Regulation (EU) 2015/1973 of 8 July 2015 supplementing Regulation
(EU) No 514/2014 with specific provisions on the reporting of irregularities concerning the
Asylum, Migration and Integration Fund and the instrument for financial support for police
cooperation, preventing and combating crime, and crisis management, OJ L 293, 10.11.2015, p. 15,
ELI <http://data.europa.eu/eli/reg_del/2015/1973/oj>, original text 32015R1973 (never
consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: which irregularities are reported and which data are provided.
* Art. 2: definitions of suspected fraud and of a primary administrative or judicial finding.
* Art. 3(1): an irregularity is reported when it exceeds EUR 10 000 of Union contribution and
  has been the subject of a primary finding.
* Art. 3(2): sixteen data items (a) to (p), including the identity of the persons, the region,
  the infringed provision, the practices, the amounts and the suspension or recovery.
* Art. 3(3): three cases are not reported (bankruptcy of the beneficiary, voluntary disclosure
  before detection, correction before the statement of expenditure), but suspected fraud and
  cases preceding a bankruptcy are reported.
* Art. 3(4): confidential investigations need the authorisation of the competent body.
* Art. 4: follow-up reports on missing information and on the procedures and their outcome.
* Art. 6: entry into force on the day following publication (OJ, 10 November 2015, so
  11 November 2015).

Assumptions:
- The amount of the Union contribution and the existence of a primary finding are inputs.
- The derogation grounds are Boolean inputs.

Not modelled: the use and processing of information (Art. 5) beyond its purpose limitation.
-/

namespace EuLaw.Migration.IrregularityReportingDelegated

open EuLaw.Time

/-! ## Threshold and finding (Art. 3) -/

/-- Art. 3(1)(a): the reporting threshold for the Union contribution, in euros. -/
def reportingThreshold : Nat := 10000

/-- Art. 3(1): an irregularity is reported when the amount exceeds EUR 10 000 and a primary
    finding exists. -/
def mustReport (amount : Nat) (primaryFinding : Bool) : Bool :=
  decide (reportingThreshold < amount) && primaryFinding

/-- Art. 3(1)(a): exactly EUR 10 000 does not exceed the threshold. -/
theorem exactly_10000_not_reported (p : Bool) : mustReport 10000 p = false := by
  cases p <;> rfl

/-- Art. 3(1)(a): EUR 10 001 exceeds it. -/
theorem above_10000_reported : mustReport 10001 true = true := by decide

/-- Art. 3(1)(b): without a primary finding, no report. -/
theorem no_finding_no_report (a : Nat) : mustReport a false = false := by
  simp [mustReport]

/-! ## Initial report data (Art. 3(2)) -/

/-- Art. 3(2): the data items of the initial report. -/
inductive DataItem where
  | programmeAndProject
  | personsConcerned
  | region
  | infringedProvision
  | firstInformation
  | practices
  | suspectedFraud
  | discovery
  | memberStatesInvolved
  | periodOrDate
  | findingDate
  | totalExpenditure
  | affectedAmount
  | undulyPaid
  | natureOfExpenditure
  | suspensionOrRecovery
  deriving DecidableEq, Repr

/-- Art. 3(2): the sixteen items (a) to (p). -/
def dataItems : List DataItem :=
  [.programmeAndProject, .personsConcerned, .region, .infringedProvision, .firstInformation,
   .practices, .suspectedFraud, .discovery, .memberStatesInvolved, .periodOrDate, .findingDate,
   .totalExpenditure, .affectedAmount, .undulyPaid, .natureOfExpenditure,
   .suspensionOrRecovery]

/-- Art. 3(2): sixteen items. -/
theorem dataItems_length : dataItems.length = 16 := rfl

/-! ## Derogations (Art. 3(3)) -/

/-- Art. 3(3): the three cases not reported. -/
inductive DerogationGround where
  /-- (a): failure to execute the project because of the bankruptcy of the beneficiary. -/
  | bankruptcy
  /-- (b): voluntary disclosure by the beneficiary before detection. -/
  | voluntaryDisclosure
  /-- (c): detection and correction before the statement of expenditure. -/
  | correctedBeforeStatement
  deriving DecidableEq, Repr

/-- Art. 3(3): the three grounds. -/
def derogationGrounds : List DerogationGround :=
  [.bankruptcy, .voluntaryDisclosure, .correctedBeforeStatement]

/-- Art. 3(3): the three grounds. -/
theorem derogationGrounds_length : derogationGrounds.length = 3 := rfl

/-- Art. 3(3): a reported case, unless one of the grounds applies without suspected fraud. -/
def reportable (base : Bool) (ground : Option DerogationGround) (suspectedFraud : Bool) : Bool :=
  base && (!ground.isSome || suspectedFraud)

/-- Art. 3(3): a ground avoids the report. -/
theorem ground_avoided (b : Bool) : reportable b (some .bankruptcy) false = false := by
  cases b <;> rfl

/-- Art. 3(3): suspected fraud overrides the ground. -/
theorem fraud_overrides (b : Bool) (g : DerogationGround) :
    reportable b (some g) true = b := by
  cases b <;> rfl

/-- Art. 3(4): a confidential investigation is disclosed only with authorisation. -/
def mayCommunicate (confidential authorised : Bool) : Bool :=
  !confidential || authorised

/-- Art. 3(4): without authorisation, confidential information is not communicated. -/
theorem confidential_needs_authorisation : mayCommunicate true false = false := by
  simp [mayCommunicate]

/-! ## Follow-up (Art. 4) -/

/-- Art. 4(1): a follow-up report is needed when information is missing or to be corrected. -/
def followUpNeeded (missingOrWrong : Bool) : Bool :=
  missingOrWrong

/-- Art. 4(2): the outcome of the procedures is reported, including whether a penalty was
    administrative or criminal and whether fraud was established. -/
structure FollowUpOutcome where
  penaltyImposed : Bool
  criminal : Bool
  fraudEstablished : Bool
  deriving DecidableEq, Repr

/-- Art. 4(2): a criminal penalty is a penalty. -/
theorem criminal_is_penalty : FollowUpOutcome.penaltyImposed ⟨true, true, false⟩ = true := rfl

/-! ## Entry into force (Art. 6) -/

/-- OJ publication on 10 November 2015. -/
def published : Date := ⟨2015, 11, 10⟩

/-- Art. 6: entry into force on the day following publication. -/
def entryIntoForce : Date := published.addDays 1

/-- Art. 6: 11 November 2015. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2015, 11, 11⟩ := by decide

end EuLaw.Migration.IrregularityReportingDelegated
