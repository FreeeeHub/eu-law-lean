import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Use of the euro for the Structural Funds: Regulation (EC) No 643/2000

Source: Commission Regulation (EC) No 643/2000 of 28 March 2000 on arrangements for using the
euro for the purposes of the budgetary management of the Structural Funds, OJ L 78, 29.3.2000,
p. 4, ELI <http://data.europa.eu/eli/reg/2000/643/oj>, original text 32000R0643 (never
consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): development plans, financing plans, applications for assistance, programme
  complements and annual and final implementation reports are submitted in euro.
* Art. 1(2): the euro amounts in the reports correspond to those obtained under Art. 2.
* Art. 2(1): statements of expenditure certified by the paying authority are in euro.
* Art. 2(2): Member States without the euro convert at the rates in force on the last but one
  working day at the Commission of the month preceding the month in which the expenditure was
  recorded.
* Art. 2(3): after the euro becomes the currency of a Member State, the same procedure applies to
  expenditure recorded before the fixed conversion rate.
* Art. 3: repeal of Regulation 1866/90, without prejudice to the transitional provisions of
  Art. 52 of Regulation 1260/1999.
* Art. 4: entry into force on the third day following publication.

Assumptions:
* The conversion rate itself is an input; only the choice of the reference day is modelled.
* The working days are those of the Commission, under Regulation 1182/71.
-/

namespace EuLaw.Regional.EuroBudgetManagement

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Submission in euro (Art. 1) -/

/-- Art. 1(1): a document is validly submitted only in euro. -/
def submittedInEuro (euro : Bool) : Bool := euro

/-- Art. 1(1): a document in national currency is not validly submitted. -/
theorem nationalCurrency_not_accepted : submittedInEuro false = false := rfl

/-- Art. 1(1): a document in euro is validly submitted. -/
theorem euro_accepted : submittedInEuro true = true := rfl

/-- Art. 1(2): report amounts must match the converted statement amounts. -/
def amountsConsistent (report statement : Nat) : Bool := decide (report = statement)

/-- Art. 1(2): an inconsistent pair of amounts is refused. -/
theorem inconsistent_refused : amountsConsistent 100 99 = false := by decide

/-! ## Conversion reference day (Art. 2) -/

/-- Art. 2(2): the month preceding the month of recording. -/
def precedingMonth (month : Nat) : Nat := month - 1

/-- Art. 2(2): the preceding month is earlier, for a real month. -/
theorem preceding_earlier (month : Nat) (h : 0 < month) : precedingMonth month < month := by
  unfold precedingMonth
  omega

/-- Art. 2(2): the last but one working day of a month, from its last working day. -/
def lastButOneWorkingDay (lastWorkingDay : Nat) : Nat := lastWorkingDay - 1

/-- Art. 2(2): the last but one working day precedes the last one. -/
theorem lastButOne_before (d : Nat) (h : 0 < d) : lastButOneWorkingDay d < d := by
  unfold lastButOneWorkingDay
  omega

/-- Art. 2(2): the last but one working day is not the last one. -/
theorem lastButOne_ne (d : Nat) (h : 0 < d) : lastButOneWorkingDay d ≠ d := by
  unfold lastButOneWorkingDay
  omega

/-- Art. 2(3): the conversion procedure continues for expenditure recorded before the fixed
    conversion rate. -/
def continuesAfterAdoption (recordedBefore : Bool) : Bool := recordedBefore

/-- Art. 2(3): expenditure recorded before adoption keeps the old procedure. -/
theorem before_adoption_continues : continuesAfterAdoption true = true := rfl

/-- Art. 2(3): expenditure recorded after adoption does not. -/
theorem after_adoption_not : continuesAfterAdoption false = false := rfl

/-! ## Repeal (Art. 3) -/

/-- Art. 3: the repealed Regulation. -/
def repealedRegulation : String := "1866/90"

/-- Art. 3: Regulation 1866/90 is repealed. -/
theorem repealed : repealedRegulation = "1866/90" := rfl

/-- Art. 3: the transitional provisions of Art. 52 of Regulation 1260/1999 are preserved. -/
def transitionalRulesPreserved : Bool := true

/-! ## Entry into force (Art. 4) -/

/-- Art. 4: the third day following publication. -/
def entryIntoForceDays : Nat := 3

/-- Art. 4: the day of entry into force, under Regulation 1182/71. -/
def entryIntoForce (hol : List Date) (publication : Date) : Nat :=
  periodEnd hol publication (.days entryIntoForceDays)

/-- Art. 4: entry into force is at least three days after publication. -/
theorem entryIntoForce_ge (hol : List Date) (publication : Date) :
    publication.toDays + 3 ≤ entryIntoForce hol publication := by
  unfold entryIntoForce entryIntoForceDays
  exact days_le_periodEnd hol publication 3

end EuLaw.Regional.EuroBudgetManagement
