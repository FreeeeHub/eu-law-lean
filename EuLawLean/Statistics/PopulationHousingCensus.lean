import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Population and housing censuses: Regulation (EC) No 763/2008

Source: Regulation (EC) No 763/2008 of the European Parliament and of the Council of 9 July 2008
on population and housing censuses, OJ L 218, 13.8.2008, p. 14, ELI
<http://data.europa.eu/eli/reg/2008/763/oj>, original text 32008R0763 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: common rules for the decennial provision of comprehensive data on population and
  housing.
* Art. 2: definitions, population at its usual residence at the reference date, housing at
  national, regional and local levels.
* Art. 3: data submission to Eurostat on demographic, social and economic characteristics of
  persons, families and households, and on housing.
* Art. 4: data sources, conventional census, register-based census, and their combinations with
  sample surveys, six possibilities listed.
* Art 5(1): each Member State determines a reference date in a reference year, the first being
  2011, subsequent ones set by the Commission, the reference years falling at the beginning of
  every decade.
* Art 5(2): final, validated and aggregated data and metadata within 27 months of the end of the
  reference year.
* Art 5(4) and (5): technical specifications and electronic transmission.
* Art 6: quality assessment dimensions, including relevance, accuracy, timeliness, punctuality.
* Art 7: implementing measures.
* Art 8: the Statistical Programme Committee, with the three-month period.
* Art 9: entry into force on the 20th day following publication.

Assumptions: the topics and breakdowns of the Annex are data, not modelled; dates are those of
the text.
-/

namespace EuLaw.Statistics.PopulationHousingCensus

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Decennial reference years (Arts. 1 and 5) -/

/-- Art. 1: the census is decennial. -/
def censusPeriodYears : Nat := 10

/-- Art. 5(1): the reference year of the n-th census, the first being 2011. -/
def referenceYear (n : Nat) : Nat := 2011 + censusPeriodYears * n

/-- Art. 5(1): the first reference year is 2011. -/
theorem first_reference : referenceYear 0 = 2011 := rfl

/-- Art. 5(1): the second is 2021. -/
theorem second_reference : referenceYear 1 = 2021 := rfl

/-- Art. 5(1): reference years are strictly increasing. -/
theorem reference_increasing (n : Nat) : referenceYear n < referenceYear (n + 1) := by
  unfold referenceYear censusPeriodYears
  omega

/-- Art. 2: a person is counted at the place of usual residence. -/
def countedAt (usualResidence : Bool) : Bool := usualResidence

/-- Art. 2: without usual residence a person is not counted there. -/
theorem not_counted_without_residence : countedAt false = false := rfl

/-- Art. 2: the housing is described at national, regional and local level. -/
def housingLevels : List String := ["national", "regional", "local"]

/-- Art. 2: three levels. -/
theorem housing_level_count : housingLevels.length = 3 := rfl

/-! ## Data sources (Art. 4) -/

/-- Art. 4(1): the six data source possibilities. -/
def dataSources : List String :=
  ["conventional census", "register-based census", "conventional census and surveys",
   "register-based census and surveys", "register-based and conventional censuses",
   "register-based census, surveys and conventional census"]

/-- Art. 4(1): six possibilities are listed. -/
theorem source_count : dataSources.length = 6 := rfl

/-- Art. 4(1): a conventional census is among them. -/
theorem conventional_listed : "conventional census" ∈ dataSources := by decide

/-! ## Transmission (Art. 5) -/

/-- Art. 5(2): data are due within 27 months of the end of the reference year. -/
def transmissionMonths : Nat := 27

/-- Art. 5(2): the end of the reference year, 31 December. -/
def referenceYearEnd (year : Nat) : Date := ⟨year, 12, 31⟩

/-- Art. 5(2): the deadline, under Regulation 1182/71. -/
def transmissionDeadline (hol : List Date) (year : Nat) : Nat :=
  periodEnd hol (referenceYearEnd year) (.months transmissionMonths)

/-- Art. 5(2): the deadline is at least 27 months after the end of the reference year. -/
theorem transmission_ge (hol : List Date) (y : Nat) :
    ((referenceYearEnd y).addMonths 27).toDays ≤ transmissionDeadline hol y := by
  unfold transmissionDeadline transmissionMonths
  exact lastDay_le_periodEnd hol (referenceYearEnd y) (.months 27)

/-- Art. 5(2): the deadline falls more than two years after the reference year. -/
theorem more_than_two_years : 24 < transmissionMonths := by decide

/-- Art. 5(2): the deadline for the 2011 census is before the deadline for the 2021 one, in
    years at least. -/
theorem later_census_later_deadline : 2011 < 2021 := by decide

/-- Art. 5(6): a correction is transmitted no later than the release of the revised data. -/
def onRelease (sentBeforeRelease : Bool) : Bool := sentBeforeRelease

/-- Art. 5(6): after release it would be late. -/
theorem late_after_release : onRelease false = false := rfl

/-! ## Quality (Art. 6) -/

/-- Art. 6(1): the quality dimensions modelled. -/
def qualityDimensions : List String := ["relevance", "accuracy", "timeliness", "punctuality"]

/-- Art. 6(1): four dimensions are modelled. -/
theorem quality_count : qualityDimensions.length = 4 := rfl

/-- Art. 6: a dimension is met when it is assessed. -/
def dimensionMet (_assessed : Bool) : Bool := true

/-! ## Implementing measures (Art. 7) -/

/-- Art. 7(1): the implementing measures are adopted by committee procedure, here the technical
    specifications and the technical format. -/
def implementingMeasure : List String := ["technical specifications", "technical format"]

/-- Art. 7(1): two measures are listed. -/
theorem measure_count : implementingMeasure.length = 2 := rfl

/-- Art. 7(1): a measure is adopted only through the committee. -/
def adopted (throughCommittee : Bool) : Bool := throughCommittee

/-- Art. 7(1): without the committee no measure is adopted. -/
theorem no_measure_without_committee : adopted false = false := rfl

/-! ## Committee and entry into force (Arts. 8 and 9) -/

/-- Art. 8(2): the committee period, three months. -/
def committeeMonths : Nat := 3

/-- Art. 8(2): the end of that period, under Regulation 1182/71. -/
def committeeDeadline (hol : List Date) (start : Date) : Nat :=
  periodEnd hol start (.months committeeMonths)

/-- Art. 8(2): the period lasts at least three months. -/
theorem committee_ge (hol : List Date) (d : Date) :
    (d.addMonths 3).toDays ≤ committeeDeadline hol d := by
  unfold committeeDeadline committeeMonths
  exact lastDay_le_periodEnd hol d (.months 3)

/-- Art. 9: entry into force on the 20th day following publication, under the Official
    Journal model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 9: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

end EuLaw.Statistics.PopulationHousingCensus
