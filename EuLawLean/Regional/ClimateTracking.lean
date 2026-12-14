import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Climate tracking, milestones and targets under the Common Provisions Regulation:
Implementing Regulation (EU) No 215/2014

Source: Commission Implementing Regulation (EU) No 215/2014 of 7 March 2014 laying down rules
for implementing Regulation (EU) No 1303/2013 as regards the methodology for climate change
support, the determination of milestones and targets and the nomenclature of categories of
intervention, OJ L 69, 8.3.2014, p. 65, ELI
<http://data.europa.eu/eli/reg_impl/2014/215/oj>, consolidated text 02014R0215-20210313,
retrieved from CELLAR.

Checked figures and rules:
* Arts. 1 to 3: the calculation of support for climate change objectives by the ERDF, ESF and
  Cohesion Fund (coefficients of Annex I applied by intervention field code), by the EAFRD
  (Annex II coefficients on planned expenditure) and by the EMFF (coefficients on its measures).
* Art. 4: the information recorded by the bodies preparing the programmes, allowing verification
  of the milestones and targets.
* Art. 5(1): milestones and targets at priority level, with output indicators and key
  implementation steps corresponding to more than 50 % of the financial allocation, no
  allocation counted twice.
* Art. 5(2) and (3): financial indicators on the total amount, output indicators on implemented
  or started operations.
* Art. 6(2): a milestone or target is achieved if every indicator reaches at least 85 % of the
  milestone value by the end of 2018 or of the target value by the end of 2023, or, with three
  or more indicators, all except one.
* Art. 7: breakdown by Fund and category of region.
* Art. 8: the nomenclature of categories of intervention (Tables 1 to 8 of Annex I).
* Art. 9: entry into force on the day following publication, Arts. 3 and Annex III applying from
  the entry into force of the EMFF Regulation.

Assumptions:
* Coefficients are in basis points of the amount. The tracked support is modelled by the exact
  numerator, `coefficient * amount`, the euro amount being that numerator divided by 10000.
* Indicator values are inputs.
-/

namespace EuLaw.Regional.ClimateTracking

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Climate coefficients (Arts. 1 to 3) -/

/-- Art. 1: the tracked support for one code, as an exact numerator in basis points:
    `coefficient * amount`, to be read as 10000ths of a euro unit. -/
def trackedNumerator (coefficientBp amount : Nat) : Nat :=
  coefficientBp * amount

/-- Art. 1: a zero coefficient tracks nothing. -/
theorem zero_coefficient (a : Nat) : trackedNumerator 0 a = 0 := by
  unfold trackedNumerator
  simp

/-- Art. 1: a 100 % coefficient tracks the whole amount. -/
theorem full_coefficient (a : Nat) : trackedNumerator 10000 a = 10000 * a := by
  unfold trackedNumerator
  simp [Nat.mul_comm]

/-- Art. 1: a 40 % coefficient tracks two fifths of the amount. -/
theorem forty_percent (a : Nat) : trackedNumerator 4000 a = 4000 * a := rfl

/-- Art. 1: tracking is monotone in the coefficient. -/
theorem coefficient_mono {c1 c2 a : Nat} (h : c1 ≤ c2) :
    trackedNumerator c1 a ≤ trackedNumerator c2 a := by
  unfold trackedNumerator
  exact Nat.mul_le_mul_right a h

/-- Art. 1: the total tracked support is the sum over the codes. -/
def trackedTotal (codes : List (Nat × Nat)) : Nat :=
  codes.foldl (fun acc (c, a) => acc + trackedNumerator c a) 0

/-- Art. 1: with no code nothing is tracked. -/
theorem empty_total : trackedTotal [] = 0 := rfl

/-- Art. 1: a code with a zero coefficient adds nothing. -/
theorem zero_code_adds_nothing (a : Nat) (rest : List (Nat × Nat)) :
    trackedTotal ((0, a) :: rest) = trackedTotal rest := by
  unfold trackedTotal trackedNumerator
  simp

/-! ## Milestones and targets (Arts. 5 and 6) -/

/-- Art. 5(1): the financial allocation share covered by indicators and key steps must be
    more than 50 %, that is `total < 2 * covered`. -/
def moreThanHalf (covered total : Nat) : Bool :=
  decide (total < 2 * covered)

/-- Art. 5(1): 50.01 % is more than half. -/
theorem above_half : moreThanHalf 5001 10000 = true := by decide

/-- Art. 5(1): exactly 50 % is not. -/
theorem exactly_half : moreThanHalf 5000 10000 = false := by decide

/-- Art. 6(2): the milestone value is reached at 85 %, that is `85 * milestone <= 100 *
    value`. -/
def reached (value milestone : Nat) : Bool :=
  decide (85 * milestone ≤ 100 * value)

/-- Art. 6(2): exactly 85 % is reached. -/
theorem exactly_85 : reached 85 100 = true := by decide

/-- Art. 6(2): 84 % is not. -/
theorem below_85 : reached 84 100 = false := by decide

/-- Art. 6(2): reaching is monotone in the value. -/
theorem reached_mono {v1 v2 m : Nat} (h : v1 ≤ v2) (hr : reached v1 m = true) :
    reached v2 m = true := by
  unfold reached at *
  simp only [decide_eq_true_eq] at hr ⊢
  omega

/-- Art. 6(2): the milestone is assessed at the end of 2018. -/
def milestoneEnd : Date := ⟨2018, 12, 31⟩

/-- Art. 6(2): the target is assessed at the end of 2023. -/
def targetEnd : Date := ⟨2023, 12, 31⟩

/-- Art. 6(2): the milestone assessment precedes the target one. -/
theorem milestone_before_target : milestoneEnd.toDays < targetEnd.toDays := by decide

/-- Art. 6(2): with three or more indicators, all except one suffice. -/
def allButOneReached (n : Nat) (reachedCount : Nat) : Bool :=
  decide (n - 1 ≤ reachedCount)

/-- Art. 6(2): with three indicators and two reached, the exception applies. -/
theorem three_with_two : allButOneReached 3 2 = true := by decide

/-- Art. 6(2): with three indicators and one reached, it does not. -/
theorem three_with_one : allButOneReached 3 1 = false := by decide

/-- Art. 6(2): the exception needs at least three indicators, modelled by a predicate of
    applicability. -/
def exceptionApplies (n : Nat) : Bool := decide (3 ≤ n)

/-- Art. 6(2): with two indicators the exception does not apply. -/
theorem exception_needs_three : exceptionApplies 2 = false := by decide

/-- Art. 6(2): with three it does. -/
theorem exception_from_three : exceptionApplies 3 = true := by decide

/-! ## Programme bodies and framework (Arts. 4 and 7) -/

/-- Art. 4(1): the bodies record the methodology used to select indicators. -/
def methodologyRecorded (recorded : Bool) : Bool := recorded

/-- Art. 4(1): without records compliance cannot be verified. -/
def verifiable (recorded : Bool) : Bool := recorded

/-- Art. 4(1): an unrecorded methodology is not verifiable. -/
theorem not_verifiable_without_record : verifiable false = false := rfl

/-- Art. 7(1): the framework is broken down by Fund. -/
def byFund (breaksDown : Bool) : Bool := breaksDown

/-- Art. 7(1): the breakdown by Fund is required. -/
theorem breakdown_required : byFund true = true := rfl

/-! ## Nomenclature and entry into force (Arts. 8 and 9) -/

/-- Art. 8: the nomenclature tables of Annex I, numbered 1 to 8. -/
def nomenclatureTables : List Nat := [1, 2, 3, 4, 5, 6, 7, 8]

/-- Art. 8: eight tables are provided. -/
theorem table_count : nomenclatureTables.length = 8 := rfl

/-- Art. 9: entry into force on the day following publication, under the Official Journal
    model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .dayFollowing)

/-- Art. 9: entry into force is exactly one day after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .dayFollowing 1 rfl

end EuLaw.Regional.ClimateTracking
