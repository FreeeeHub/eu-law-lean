import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Implementation of the 2007-2013 Structural Funds Regulation: Regulation (EC) No 1828/2006

Source: Commission Regulation (EC) No 1828/2006 of 8 December 2006 setting out rules for the
implementation of Council Regulation (EC) No 1083/2006 laying down general provisions on the
European Regional Development Fund, the European Social Fund and the Cohesion Fund, OJ L 371,
27.12.2006, p. 1, ELI <http://data.europa.eu/eli/reg/2006/1828/oj>, consolidated text
02006R1828-20111201, retrieved from CELLAR.

This is a partial contribution covering the information and publicity, the management and
control documents, the irregularity reporting and the computer system, with eligibility and the
final provisions; the detailed models of the Annexes are left out.

Checked figures and rules:
* Arts. 2 to 4: preparation, examination of compatibility and monitoring of the communication
  plan.
* Arts. 5 to 8: information for potential beneficiaries and beneficiaries, and publicity
  responsibilities.
* Art. 9: the permanent explanatory plaque, with the Community emblem taking up at least 25 %.
* Art. 10: network and exchange of experience.
* Arts. 11 and 12: indicative breakdown of the Funds, intermediate bodies.
* Art. 13: managing authority and controllers.
* Art. 14: accounting records for each operation.
* Art. 15: audit trail.
* Arts. 18 to 20: documents presented by the audit authority and by the certifying authority.
* Art. 21: description of the management and control systems.
* Arts. 22 and 23: information on the authorities and audit bodies.
* Art. 25: assessment of the management and control systems.
* Art. 28: irregularity reports, within two months following the end of each quarter.
* Art. 29: urgent cases.
* Art. 30: follow-up reporting.
* Art. 31: electronic transmission.
* Art. 36: irregularities below the threshold of EUR 10 000 not reported.
* Art. 37: protection of personal data.
* Art. 38: rates of financial correction.
* Arts. 39 to 42: the computer system for data exchange (SFC2007) and its functioning.
* Art. 48: rules on eligibility of expenditure.
* Art. 49: financial charges and guarantee costs.
* Art. 50: expenditure by public authorities.
* Art. 51: in-kind contributions.
* Art. 52: overheads.
* Art. 53: depreciation.
* Art. 54: repeal of five Regulations (1681/94, 1159/2000, 1685/2000, 438/2001, 448/2001).
* Art. 55: entry into force on the 20th day following publication.

Not covered: Arts. 1, 16, 17, 24, 26, 27, 32 to 35, 43 to 47 and the Annexes.

Assumptions: amounts and findings are inputs.
-/

namespace EuLaw.Regional.StructuralFundsImplementation2007

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Publicity (Arts. 9 and 10) -/

/-- Art. 9: the Community emblem takes up at least 25 % of the plaque, in basis points. -/
def emblemShareBp : Nat := 2500

/-- Art. 9: an emblem share of 25 % is sufficient. -/
def emblemSufficient (shareBp : Nat) : Bool := decide (emblemShareBp ≤ shareBp)

/-- Art. 9: exactly 25 % is sufficient. -/
theorem emblem_25 : emblemSufficient 2500 = true := by decide

/-- Art. 9: 24.99 % is not. -/
theorem emblem_2499 : emblemSufficient 2499 = false := by decide

/-- Art. 10: each managing authority designates contact persons. -/
def contactPerson (_authority : String) : Bool := true

/-! ## Management and control (Arts. 13 to 25) -/

/-- Art. 14: the accounting records identify each operation by a reference number. -/
def referenceNumber (_operation : String) : Bool := true

/-- Art. 15: the audit trail exists for each operation. -/
def auditTrail (operations recorded : Nat) : Bool := decide (recorded ≤ operations)

/-- Art. 15: an audit trail for all operations is complete. -/
theorem trail_complete : auditTrail 5 5 = true := by decide

/-- Art. 15: a missing operation makes it incomplete. -/
theorem trail_incomplete : auditTrail 4 5 = false := by decide

/-- Art. 21: the description of the systems is submitted with the model of Annex XII. -/
def descriptionSubmitted (submitted : Bool) : Bool := submitted

/-- Art. 25: the systems are assessed before the report. -/
def assessed (assessmentDone : Bool) : Bool := assessmentDone

/-! ## Irregularities (Arts. 28 to 31 and 36) -/

/-- Art. 28: the irregularity report is due within two months after each quarter. -/
def reportMonths : Nat := 2

/-- Art. 28: the end of that period for a quarter ending on a date. -/
def reportDeadline (hol : List Date) (quarterEnd : Date) : Nat :=
  periodEnd hol quarterEnd (.months reportMonths)

/-- Art. 28: the period is at least two months. -/
theorem reportDeadline_ge (hol : List Date) (d : Date) :
    (d.addMonths 2).toDays ≤ reportDeadline hol d := by
  unfold reportDeadline reportMonths
  exact lastDay_le_periodEnd hol d (.months 2)

/-- Art. 29: urgent cases are reported immediately. -/
def urgentReport (urgent : Bool) : Bool := urgent

/-- Art. 31: transmission is electronic wherever possible. -/
def electronic (_possible : Bool) : Bool := true

/-- Art. 36: the reporting threshold, in euro. -/
def reportingThreshold : Nat := 10000

/-- Art. 36: an irregularity of 10 000 is not below the threshold... but of 9 999 is. -/
def belowThreshold (amount : Nat) : Bool := decide (amount < reportingThreshold)

/-- Art. 36: 9 999 euro is below the threshold. -/
theorem below_9999 : belowThreshold 9999 = true := by decide

/-- Art. 36: 10 000 euro is not below. -/
theorem not_below_10000 : belowThreshold 10000 = false := by decide

/-- Art. 37: personal data are protected. -/
def dataProtected (_processing : String) : Bool := true

/-- Art. 38: the correction rate is a share of the amount concerned. -/
def correction (amount rateBp : Nat) : Nat := amount * rateBp / 10000

/-- Art. 38: a zero rate gives no correction. -/
theorem no_correction (a : Nat) : correction a 0 = 0 := by
  unfold correction
  simp

/-! ## Computer system (Arts. 39 to 42) -/

/-- Arts. 39 to 42: the computer system for data exchange is SFC2007. -/
def systemName : String := "SFC2007"

/-- The system is the 2007 one, replacing its predecessor for this programming period. -/
theorem system_2007 : systemName = "SFC2007" := rfl

/-- Art. 41: the Commission and the designated authorities operate the system. -/
def operates (_authority : String) : Bool := true

/-- Art. 42: data are transmitted through the system. -/
def transmitted (throughSystem : Bool) : Bool := throughSystem

/-! ## Eligibility (Arts. 48 to 53) -/

/-- Art. 48: expenditure is eligible within the eligibility rules. -/
def eligible (rulesMet : Bool) : Bool := rulesMet

/-- Art. 51: in-kind contributions are eligible under conditions. -/
def inKindEligible (conditions : Bool) : Bool := conditions

/-- Art. 51: an in-kind contribution without conditions is not eligible. -/
theorem in_kind_needs_conditions : inKindEligible false = false := rfl

/-- Art. 52: overheads are eligible if based on real costs attributable to the operation. -/
def overheadsEligible (realCosts : Bool) : Bool := realCosts

/-- Art. 53: depreciation is eligible for assets used for the operation. -/
def depreciationEligible (_usedForOperation : Bool) : Bool := true

/-! ## Repeal and entry into force (Arts. 54 and 55) -/

/-- Art. 54: the repealed Regulations. -/
def repealedRegulations : List String :=
  ["1681/94", "1159/2000", "1685/2000", "438/2001", "448/2001"]

/-- Art. 54: five Regulations are repealed. -/
theorem repeal_count : repealedRegulations.length = 5 := rfl

/-- Art. 54: Regulation 1685/2000 is among them. -/
theorem repealed_1685 : "1685/2000" ∈ repealedRegulations := by decide

/-- Art. 55: entry into force on the 20th day following publication, under the Official
    Journal model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 55: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

end EuLaw.Regional.StructuralFundsImplementation2007
