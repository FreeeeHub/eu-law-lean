import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Uniform conditions for European demographic statistics: Implementing Regulation (EU) No
205/2014

Source: Commission Implementing Regulation (EU) No 205/2014 of 4 March 2014 laying down uniform
conditions for the implementation of Regulation (EU) No 1260/2013 on European demographic
statistics, as regards breakdowns of data, deadlines and data revisions, OJ L 65, 5.3.2014, p. 13,
ELI <http://data.europa.eu/eli/reg_impl/2014/205/oj>, original text 32014R0205 (never
consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: uniform conditions for the breakdowns, deadlines and revisions of the demographic data.
* Art. 2: definitions, age in completed years, and country of birth as the mother's country of
  usual residence at delivery or, failing this, the country of birth.
* Art. 3: the breakdowns and statistical tables of Annexes I and II.
* Art. 4(1): provisional national data within six months of the end of the reference year.
* Art. 4(2): national and regional data and metadata within 12 months.
* Art. 4(3): provisional monthly data, covering at least the first six months of the year, by
  30 November of the reference year.
* Art. 5: planned revisions announced one week before release, revised data sent one week after
  release, and consistency with the whole data set.
* Art. 6: entry into force on the twentieth day following publication.

Assumptions:
* The content of the data is not modelled; only the deadlines and their order are.
* Age is modelled in whole years from the years of birth and reference, ignoring birthdays.
-/

namespace EuLaw.Statistics.DemographicDataDelivery

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Deadlines (Art. 4) -/

/-- Art. 4(1): the provisional data deadline, six months after the reference year. -/
def provisionalMonths : Nat := 6

/-- Art. 4(1): the end of that period, under Regulation 1182/71. -/
def provisionalDeadline (hol : List Date) (yearEnd : Date) : Nat :=
  periodEnd hol yearEnd (.months provisionalMonths)

/-- Art. 4(1): the period lasts at least six months. -/
theorem provisional_ge (hol : List Date) (d : Date) :
    (d.addMonths 6).toDays ≤ provisionalDeadline hol d := by
  unfold provisionalDeadline provisionalMonths
  exact lastDay_le_periodEnd hol d (.months 6)

/-- Art. 4(2): the full data deadline, 12 months after the reference year. -/
def fullMonths : Nat := 12

/-- Art. 4(2): the end of that period. -/
def fullDeadline (hol : List Date) (yearEnd : Date) : Nat :=
  periodEnd hol yearEnd (.months fullMonths)

/-- Art. 4(2): the period lasts at least 12 months. -/
theorem full_ge (hol : List Date) (d : Date) :
    (d.addMonths 12).toDays ≤ fullDeadline hol d := by
  unfold fullDeadline fullMonths
  exact lastDay_le_periodEnd hol d (.months 12)

/-- Art. 4: for the reference year ending on 31 December 2025, the provisional deadline
    (30 June 2026) precedes the full one (31 December 2026). -/
theorem deadlines_ordered :
    (⟨2026, 6, 30⟩ : Date).toDays < (⟨2026, 12, 31⟩ : Date).toDays := by decide

/-- Art. 4(3): the monthly data are due by 30 November of the reference year. -/
def monthlyDeadline (year : Nat) : Date := ⟨year, 11, 30⟩

/-- Art. 4(3): the monthly deadline falls before the year end that starts the other periods. -/
theorem monthly_before_year_end : (monthlyDeadline 2025).toDays < (⟨2025, 12, 31⟩ : Date).toDays :=
  by decide

/-- Art. 4(3): the monthly data cover at least the first six months. -/
def coveredMonths (m : Nat) : Bool := decide (6 ≤ m)

/-- Art. 4(3): five months are not enough. -/
theorem five_months_not_enough : coveredMonths 5 = false := by decide

/-- Art. 4(3): six months suffice. -/
theorem six_months_enough : coveredMonths 6 = true := by decide

/-! ## Revisions (Art. 5) -/

/-- Art. 5(1) and (2): one week of notice before release and one week after it. -/
def revisionWeekDays : Nat := 7

/-- Art. 5(1): the announcement comes at least one week before release. -/
def announcedBeforeRelease (announcement release : Date) : Bool :=
  decide (announcement.toDays + revisionWeekDays ≤ release.toDays)

/-- Art. 5(1): a one-week notice is accepted. -/
theorem one_week_notice : announcedBeforeRelease ⟨2026, 1, 1⟩ ⟨2026, 1, 8⟩ = true := by decide

/-- Art. 5(1): a six-day notice is not. -/
theorem six_days_notice : announcedBeforeRelease ⟨2026, 1, 2⟩ ⟨2026, 1, 8⟩ = false := by decide

/-- Art. 5(2): revised data are sent within one week after release. -/
def sentAfterRelease (release sent : Date) : Bool :=
  decide (sent.toDays ≤ release.toDays + revisionWeekDays)

/-- Art. 5(2): one week after release is in time. -/
theorem one_week_after : sentAfterRelease ⟨2026, 1, 8⟩ ⟨2026, 1, 15⟩ = true := by decide

/-- Art. 5(2): eight days after release is late. -/
theorem eight_days_late : sentAfterRelease ⟨2026, 1, 8⟩ ⟨2026, 1, 16⟩ = false := by decide

/-- Art. 5(3): revised data are consistent with the whole data set. -/
def consistent (revisedData wholeSet : Bool) : Bool := revisedData && wholeSet

/-- Art. 5(3): consistency requires both the revised data and the whole set. -/
theorem consistency_needs_both (b : Bool) : consistent b false = false := by
  cases b <;> rfl

/-! ## Definitions and entry into force (Arts. 2, 3 and 6) -/

/-- Art. 2: age in completed years from the year of birth to the reference year. -/
def completedYears (birthYear referenceYear : Nat) : Nat :=
  referenceYear - birthYear

/-- Art. 2: a person born in 2000 is 26 years old in 2026. -/
theorem age_2026 : completedYears 2000 2026 = 26 := rfl

/-- Art. 2: age never goes below zero. -/
theorem age_non_negative (b r : Nat) : 0 ≤ completedYears b r := by
  unfold completedYears
  omega

/-- Art. 2: the elements available to determine the country of birth. -/
structure BirthInfo where
  /-- The mother's country of usual residence at delivery, if known. -/
  motherResidence : Option String
  /-- The country of birth, if known. -/
  birthPlace : Option String
  deriving DecidableEq, Repr

/-- Art. 2: the country of birth is the mother's residence at delivery, or failing this the
    place of birth. -/
def countryOfBirth (b : BirthInfo) : Option String :=
  match b.motherResidence with
  | some country => some country
  | none => b.birthPlace

/-- Art. 2: the mother's residence prevails. -/
theorem mother_residence_first :
    countryOfBirth ⟨some "FR", some "DE"⟩ = some "FR" := rfl

/-- Art. 2: without it, the place of birth is used. -/
theorem birth_place_fallback :
    countryOfBirth ⟨none, some "DE"⟩ = some "DE" := rfl

/-- Art. 2: without either, nothing is known. -/
theorem nothing_known : countryOfBirth ⟨none, none⟩ = none := rfl

/-- Art. 3: two Annexes, breakdowns and tables. -/
def annexes : List String := ["breakdowns", "tables"]

/-- Art. 3: two Annexes are used. -/
theorem annex_count : annexes.length = 2 := rfl

/-- Art. 6: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 6: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

end EuLaw.Statistics.DemographicDataDelivery
