import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Statistics on the structure and distribution of earnings: Regulation (EC) No 2744/95

Source: Council Regulation (EC) No 2744/95 of 27 November 1995 on statistics on the structure
and distribution of earnings, OJ L 288, 1.12.1995, p. 1, ELI
<http://data.europa.eu/eli/reg/1995/2744/oj>, original text 31995R2744 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the Member States and the Commission produce Community statistics on the structure and
  distribution of all employees' earnings.
* Art. 2: reference period, the 1995 financial year and a corresponding representative month.
* Art. 3: scope, NACE Rev. 1 sections C, D, E, F, G, H, I, J and K, i.e. nine sections.
* Art. 4: data based on the statistical units of Regulation 696/93, for employees in local units
  of 10 and more employees.
* Art. 5: characteristics of the required information (region of workplace, size, activity,
  form of financial and economic control, and the employee variables).
* Art. 6: a survey carried out by the national statistical services, with trailer surveys
  allowed on a sub-sample.
* Art. 7: representativeness, with a relative standard error not exceeding 3 % for average gross
  hourly earnings by NACE section at NUTS 1 level.
* Art. 8: processing of the results to obtain comparable results.
* Art. 9: forwarding within 18 months from the end of the calendar year of the reference period,
  including confidential data, under Regulation 1588/90.
* Art. 10: implementation arrangements.
* Art. 11: the Statistical Programme Committee, with the chairman not voting.
* Art. 12: entry into force on the twentieth day following publication.

Assumptions: the variables of Art. 5 are data of the Annex, not modelled individually.
-/

namespace EuLaw.Statistics.EarningsStructure

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Reference period and scope (Arts. 2 to 4) -/

/-- Art. 2: the reference year. -/
def referenceYear : Nat := 1995

/-- Art. 2: a representative month is between 1 and 12. -/
def validMonth (m : Nat) : Bool := decide (1 ≤ m && m ≤ 12)

/-- Art. 2: January is a valid month. -/
theorem january_valid : validMonth 1 = true := by decide

/-- Art. 2: December is a valid month. -/
theorem december_valid : validMonth 12 = true := by decide

/-- Art. 2: month 13 is not. -/
theorem month_13_invalid : validMonth 13 = false := by decide

/-- Art. 3: the NACE Rev. 1 sections covered. -/
def naceSections : List String := ["C", "D", "E", "F", "G", "H", "I", "J", "K"]

/-- Art. 3: nine sections are covered. -/
theorem section_count : naceSections.length = 9 := rfl

/-- Art. 3: the manufacturing section D is covered. -/
theorem d_covered : "D" ∈ naceSections := by decide

/-- Art. 3: a section is covered by membership. -/
def sectionCovered (s : String) : Bool := decide (s ∈ naceSections)

/-- Art. 3: section A is not covered. -/
theorem a_not_covered : sectionCovered "A" = false := by decide

/-- Art. 4: local units of 10 and more employees are covered. -/
def localUnitCovered (employees : Nat) : Bool := decide (10 ≤ employees)

/-- Art. 4: a unit of 10 employees is covered. -/
theorem ten_covered : localUnitCovered 10 = true := by decide

/-- Art. 4: a unit of 9 is not. -/
theorem nine_not_covered : localUnitCovered 9 = false := by decide

/-! ## Survey and representativeness (Arts. 6 and 7) -/

/-- Art. 6(2): trailer surveys on a sub-sample are allowed. -/
def trailerAllowed (_subsample : Bool) : Bool := true

/-- Art. 7: the relative standard error, 3 % in basis points. -/
def precisionCapBp : Nat := 300

/-- Art. 7: whether a standard error meets the precision requirement. -/
def withinPrecision (seBp : Nat) : Bool := decide (seBp ≤ precisionCapBp)

/-- Art. 7: exactly 3 % is accepted. -/
theorem exactly_3 : withinPrecision 300 = true := by decide

/-- Art. 7: 3.01 % is not. -/
theorem above_3 : withinPrecision 301 = false := by decide

/-- Art. 7: a smaller error is also accepted. -/
theorem smaller_ok (h : s ≤ 300) : withinPrecision s = true := by
  unfold withinPrecision precisionCapBp
  simp [h]

/-! ## Processing and forwarding (Arts. 8 and 9) -/

/-- Art. 8: the results are comparable. -/
def comparable (comparableResults : Bool) : Bool := comparableResults

/-- Art. 9: the results are forwarded within 18 months of the end of the reference year. -/
def forwardingMonths : Nat := 18

/-- Art. 9: the end of the reference year, 31 December 1995. -/
def referenceYearEnd : Date := ⟨1995, 12, 31⟩

/-- Art. 9: the deadline, under Regulation 1182/71. -/
def forwardingDeadline (hol : List Date) : Nat :=
  periodEnd hol referenceYearEnd (.months forwardingMonths)

/-- Art. 9: the deadline is at least 18 months after the reference year end. -/
theorem forwarding_ge (hol : List Date) :
    (referenceYearEnd.addMonths 18).toDays ≤ forwardingDeadline hol := by
  unfold forwardingDeadline forwardingMonths
  exact lastDay_le_periodEnd hol referenceYearEnd (.months 18)

/-- Art. 9: confidential data are forwarded too. -/
def confidentialForwarded (_confidential : Bool) : Bool := true

/-! ## Committee and entry into force (Arts. 10 to 12) -/

/-- Art. 11: the chairman of the Committee does not vote. -/
def voteCount (memberStatesVotes _chairmanVotes : Nat) : Nat := memberStatesVotes

/-- Art. 11: the chairman's votes are never counted. -/
theorem chairman_not_counted (m c : Nat) : voteCount m c = m := rfl

/-- Art. 11: the Commission adopts measures that apply immediately. -/
def immediate (_adopted : Bool) : Bool := true

/-- Art. 11: if the measures are not in accordance with the opinion, the Commission informs
    the Council. -/
def informsCouncil (notInAccordance : Bool) : Bool := notInAccordance

/-- Art. 12: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 12: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

end EuLaw.Statistics.EarningsStructure
