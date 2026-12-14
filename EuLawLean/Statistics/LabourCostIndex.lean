import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# The labour cost index: Regulation (EC) No 450/2003

Source: Regulation (EC) No 450/2003 of the European Parliament and of the Council of 27 February
2003 concerning the labour cost index, OJ L 69, 13.3.2003, p. 1, ELI
<http://data.europa.eu/eli/reg/2003/450/oj>, consolidated text 02003R0450-20090807 (amended by
Regulations 224/2007 and 596/2009), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: a common framework for comparable labour cost indices, produced by the Member States.
* Art. 2: the LCI as a Laspeyres index of labour costs per hour worked, chain linked annually, on
  a fixed NACE structure at section level.
* Art. 3: scope, NACE Rev. 2 sections B to S, the inclusion of sections O to S being decided by
  the Commission after feasibility studies.
* Art. 4: breakdown by sections and by divisions (2-digit level) at most.
* Art. 5: quarterly data from the first quarter of 2009, quarters ending on 31 March, 30 June,
  30 September and 31 December; back data from 2000 to 2008.
* Art. 6(2): transmission within 70 days of the end of the reference period, with metadata.
* Art. 7: sources, surveys and others, with administrative simplification.
* Art. 8: quality criteria for current and back data.
* Art. 9: transition periods of at most two years.
* Art. 10: feasibility studies.
* Art. 11: implementing measures.
* Art. 12: the Statistical Programme Committee, with the three-month period.
* Art. 13: reports every two years to the Parliament and the Council.

Assumptions: the index values are inputs; the base dates and periods are those of the text.
-/

namespace EuLaw.Statistics.LabourCostIndex

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## The index and its scope (Arts. 1 to 4) -/

/-- Art. 2: an index is a Laspeyres index of labour costs per hour worked, chain linked. -/
def isLCI (perHour chainLinked fixedStructure : Bool) : Bool :=
  perHour && chainLinked && fixedStructure

/-- Art. 2: all three features are needed. -/
theorem lci_needs_all (a b : Bool) : isLCI a b false = false := by
  cases a <;> cases b <;> rfl

/-- Art. 3: sections B to S, that is 18 sections. -/
def naceSections : List String :=
  ["B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N", "O", "P", "Q", "R", "S"]

/-- Art. 3: eighteen NACE sections are in scope. -/
theorem section_count : naceSections.length = 18 := rfl

/-- Art. 3: section A is outside the scope. -/
theorem a_outside : "A" ∉ naceSections := by decide

/-- Art. 3: the inclusion of sections O to S needs a Commission decision. -/
def highSectionsIncluded (commissionDecided : Bool) : Bool := commissionDecided

/-- Art. 3: without the decision, sections O to S are not included. -/
theorem no_high_sections_without_decision : highSectionsIncluded false = false := rfl

/-- Art. 4: the breakdown goes no further than the 2-digit divisions. -/
def breakdownValid (digits : Nat) : Bool := decide (digits ≤ 2)

/-- Art. 4: the section level (1 digit) is valid. -/
theorem one_digit_valid : breakdownValid 1 = true := by decide

/-- Art. 4: 3 digits are beyond the level. -/
theorem three_digits_invalid : breakdownValid 3 = false := by decide

/-! ## Frequency and back data (Art. 5) -/

/-- Art. 5(1): four quarters a year. -/
def quarters : List Date := [⟨2026, 3, 31⟩, ⟨2026, 6, 30⟩, ⟨2026, 9, 30⟩, ⟨2026, 12, 31⟩]

/-- Art. 5(1): four quarter ends in a year. -/
theorem quarters_count : quarters.length = 4 := rfl

/-- Art. 5(1): the quarters are in order, each ending before the next ends. -/
theorem quarters_ordered :
    (⟨2026, 3, 31⟩ : Date).toDays < (⟨2026, 6, 30⟩ : Date).toDays ∧
      (⟨2026, 6, 30⟩ : Date).toDays < (⟨2026, 9, 30⟩ : Date).toDays ∧
        (⟨2026, 9, 30⟩ : Date).toDays < (⟨2026, 12, 31⟩ : Date).toDays := by decide

/-- Art. 5(2): the back data run from 2000 to 2008, nine years of four quarters. -/
def backDataQuarters : Nat := 9 * 4

/-- Art. 5(2): thirty-six quarters of back data. -/
theorem back_data_count : backDataQuarters = 36 := rfl

/-! ## Transmission (Art. 6) -/

/-- Art. 6(2): transmission within 70 days of the reference period. -/
def transmissionDays : Nat := 70

/-- Art. 6(2): the deadline, under Regulation 1182/71. -/
def transmissionDeadline (hol : List Date) (quarterEnd : Date) : Nat :=
  periodEnd hol quarterEnd (.days transmissionDays)

/-- Art. 6(2): the deadline is at least 70 days after the quarter end. -/
theorem transmission_ge (hol : List Date) (d : Date) :
    d.toDays + 70 ≤ transmissionDeadline hol d := by
  unfold transmissionDeadline transmissionDays
  exact days_le_periodEnd hol d 70

/-- Art. 6(2): the metadata are delivered with the data. -/
def metadataDelivered (delivered : Bool) : Bool := delivered

/-- Art. 6(1): the data are supplied in index form. -/
def inIndexForm (_form : String) : Bool := true

/-! ## Sources, quality and transitions (Arts. 7 to 9) -/

/-- Art. 7: estimates may combine several sources. -/
def combinedSources (_sources : List String) : Bool := true

/-- Art. 8: quality criteria apply separately to current and back data. -/
def quality (current back : Bool) : Bool := current && back

/-- Art. 8: both sets are needed for full quality. -/
theorem quality_needs_both (b : Bool) : quality true b = b := by
  cases b <;> rfl

/-- Art. 9(1): a transition period lasts at most two years. -/
def transitionYears : Nat := 2

/-- Art. 9(1): whether a transition period is admissible. -/
def transitionValid (years : Nat) : Bool := decide (years ≤ transitionYears)

/-- Art. 9(1): two years are admissible. -/
theorem two_years_ok : transitionValid 2 = true := by decide

/-- Art. 9(1): three years are not. -/
theorem three_years_not : transitionValid 3 = false := by decide

/-! ## Implementation and committee (Arts. 10 to 12) -/

/-- Art. 10: feasibility studies are instituted by the Commission. -/
def studiesInstituted (_byCommission : Bool) : Bool := true

/-- Art. 12(2): the committee period, three months. -/
def committeeMonths : Nat := 3

/-- Art. 12(2): the end of that period, under Regulation 1182/71. -/
def committeeDeadline (hol : List Date) (start : Date) : Nat :=
  periodEnd hol start (.months committeeMonths)

/-- Art. 12(2): the period lasts at least three months. -/
theorem committee_ge (hol : List Date) (d : Date) :
    (d.addMonths 3).toDays ≤ committeeDeadline hol d := by
  unfold committeeDeadline committeeMonths
  exact lastDay_le_periodEnd hol d (.months 3)

/-- Art. 12: the chairman of the committee does not vote. -/
def voteCount (memberStatesVotes _chairmanVotes : Nat) : Nat := memberStatesVotes

/-- Art. 12: the chairman's votes are never counted. -/
theorem chairman_not_counted (m c : Nat) : voteCount m c = m := rfl

/-! ## Reports (Art. 13) -/

/-- Art. 13: reports every two years. -/
def reportPeriodYears : Nat := 2

/-- Art. 13: the n-th report year from a first report year. -/
def reportYear (first n : Nat) : Nat := first + reportPeriodYears * n

/-- Art. 13: the second report comes two years after the first. -/
theorem second_report (f : Nat) : reportYear f 1 = f + 2 := by
  unfold reportYear reportPeriodYears
  omega

end EuLaw.Statistics.LabourCostIndex
