import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 1059/2003: common classification of territorial units for statistics (NUTS)

Source: consolidated versions 02003R1059-20240101 and 02003R1059-20270101, retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02003R1059-20270101>). The act is in force on
10 December 2026 (CELLAR `resource_legal_in-force` true, no end of validity). The articles were
last amended by M10, Regulation (EU) 2017/2391 ("Tercet" Regulation, OJ L 350, 29.12.2017,
p. 1, in force on 18 January 2018), which inserted Arts. 4a (statistical grids), 4b (territorial
typologies), 7a (delegated acts) and rewrote Arts. 1, 3(4), 4(1), 5(4) and 5(5). The Annexes
(I NUTS classification, II existing administrative units, III local administrative units) are
replaced in full at each revision by a Commission act:

* M12, Delegated Regulation (EU) 2023/674 of 26 December 2022 (OJ L 87, 24.3.2023, p. 1):
  NUTS 2024, applying to data transmissions from 1 January 2024. This is the classification
  applying on 10 December 2026.
* M13, Delegated Regulation (EU) 2026/195 of 13 November 2025 (OJ L, 2026/195, 27.1.2026):
  NUTS 2027, in force since 16 February 2026, applying to data transmissions from
  1 January 2027 (its Art. 2), hence the CELLAR consolidation 02003R1059-20270101.

Correction of the brief: NUTS 2024 was established by Delegated Regulation 2023/674, not
2023/2465 (Delegated Regulation 2023/2465 of 17 August 2023 concerns marketing standards for
eggs under Regulation 1308/2013). The brief also omits NUTS 2027 (2026/195). The Art. 5(4)
wording is "in the second half of the calendar year, every three years at the earliest".

Acts adopted under the Regulation and modelled here where computable: Implementing Regulation
(EU) 2019/1130 (uniform conditions for the typologies of Art. 4b(5)) and Implementing
Regulation (EU) 2024/1961 (time series for the NUTS 2024 breakdown, Art. 5(5)). The Commission
report under Art. 7a(2) is COM(2022) 181 of 28 April 2022.

## What is modelled

* Art. 3(2): population thresholds per NUTS level, the class-average test, the small Member
  State rule, and the overlap of the ranges at 800 000 and 3 million.
* Art. 3(5): non-administrative units within thresholds, with the deviation for islands,
  outermost regions and other particular circumstances.
* Art. 2: hierarchical codes (parent is the code without its last character), Extra-Regio
  codes, name uniqueness and the country identifier; the size of NUTS 2024 and NUTS 2027.
* Art. 4(2), (3): LAU list transmission and publication dates.
* Art. 5(2): the 1 % population transfer test; Art. 5(3): the standard deviation test
  (variance compared exactly by cross-multiplication).
* Art. 5(4): adoption in the second half of the year, every three years at the earliest
  (calendar-year reading, with the counterexample showing the date reading contradicts the
  2016-2019 practice), the substantial reorganisation exception, the application date
  (1 January of the second year after adoption), and the classification applying on a date.
* Art. 5(5): time series due by 1 January of the fourth year after adoption, and the Annex of
  Implementing Regulation 2024/1961 (required starting years and mandatory years).
* Art. 7a: five-year delegation from 18 January 2018 with tacit extension, report and
  opposition deadlines, two-month objection period extendable by two months; entry into force
  of the base act, of the Tercet Regulation and of the NUTS delegated acts.
* Art. 4b and Implementing Regulation 2019/1130: grid typology, degree of urbanisation,
  functional urban areas, coastal areas, urban-rural, metropolitan and coastal NUTS 3 typologies.

Not modelled: the contents of Annexes I to III beyond counts and sample codes, the statistical
grids specification (Regulation 1089/2010), committee procedure (Art. 7).

Shares are represented as a part and a total (both `Nat`), and "at least 50 %" is
`2 * part ≥ total`, so the tests are exact. The average size of a class of administrative units
is the integer quotient of the total population by the number of units (rounded down).
-/

namespace EuLaw.Regional.NUTS

open EuLaw.Time

/-! ## Art. 3(2): population thresholds -/

/-- The three NUTS levels (Art. 2(2)). -/
inductive Level where
  | nuts1 | nuts2 | nuts3
  deriving DecidableEq, Repr

/-- Art. 3(2): minimum average population of a NUTS unit at each level. -/
def Level.minPop : Level → Nat
  | .nuts1 => 3000000
  | .nuts2 => 800000
  | .nuts3 => 150000

/-- Art. 3(2): maximum average population of a NUTS unit at each level. -/
def Level.maxPop : Level → Nat
  | .nuts1 => 7000000
  | .nuts2 => 3000000
  | .nuts3 => 800000

/-- Art. 3(2): a population (average size) "lies within" the thresholds of a level, bounds
    included. -/
def fits (l : Level) (pop : Nat) : Bool := l.minPop ≤ pop && pop ≤ l.maxPop

/-- All levels. -/
def Level.all : List Level := [.nuts1, .nuts2, .nuts3]

/-- The levels whose thresholds a given average size satisfies. -/
def fittingLevels (pop : Nat) : List Level := Level.all.filter (fun l => fits l pop)

/-- Average size of a class of administrative units (total population divided by the number of
    units, rounded down; 0 for an empty class). -/
def averageSize (pops : List Nat) : Nat := pops.sum / pops.length

/-- Art. 3(2), first subparagraph: a class of administrative units of a Member State may be
    classified at level `l` if its average size lies within the thresholds of `l`. -/
def classFits (l : Level) (pops : List Nat) : Bool := fits l (averageSize pops)

/-- Art. 3(2), second subparagraph: a Member State whose whole population is below the minimum
    of a level is one NUTS unit at that level. -/
def wholeStateOneUnit (l : Level) (statePop : Nat) : Bool := statePop < l.minPop

/-- The thresholds are contiguous: the NUTS 2 maximum is the NUTS 1 minimum. -/
theorem nuts2_max_eq_nuts1_min : Level.nuts2.maxPop = Level.nuts1.minPop := rfl

/-- The thresholds are contiguous: the NUTS 3 maximum is the NUTS 2 minimum. -/
theorem nuts3_max_eq_nuts2_min : Level.nuts3.maxPop = Level.nuts2.minPop := rfl

/-- Every level's range is non-empty (minimum below maximum). -/
theorem min_lt_max (l : Level) : l.minPop < l.maxPop := by cases l <;> decide

/-- Lower levels have smaller units: the minima strictly decrease from NUTS 1 to NUTS 3. -/
theorem minPop_decreasing :
    Level.nuts3.minPop < Level.nuts2.minPop ∧ Level.nuts2.minPop < Level.nuts1.minPop := by
  decide

/-- `fits` as a proposition. -/
theorem fits_iff (l : Level) (pop : Nat) :
    fits l pop = true ↔ l.minPop ≤ pop ∧ pop ≤ l.maxPop := by
  simp [fits]

/-- Coverage: every average size from 150 000 to 7 million fits at least one level. -/
theorem fits_some (pop : Nat) (h1 : 150000 ≤ pop) (h2 : pop ≤ 7000000) :
    ∃ l, fits l pop = true := by
  by_cases a : pop ≤ 800000
  · exact ⟨.nuts3, (fits_iff _ _).2 ⟨by simp only [Level.minPop]; omega,
      by simp only [Level.maxPop]; omega⟩⟩
  · by_cases b : pop ≤ 3000000
    · exact ⟨.nuts2, (fits_iff _ _).2 ⟨by simp only [Level.minPop]; omega,
        by simp only [Level.maxPop]; omega⟩⟩
    · exact ⟨.nuts1, (fits_iff _ _).2 ⟨by simp only [Level.minPop]; omega,
        by simp only [Level.maxPop]; omega⟩⟩

/-- Outside 150 000 to 7 million no level fits: smaller classes must be aggregated
    (Art. 3(5)), larger ones are not a suitable scale. -/
theorem fits_none (pop : Nat) (h : pop < 150000 ∨ 7000000 < pop) (l : Level) :
    fits l pop = false := by
  cases h' : fits l pop
  · rfl
  · have := (fits_iff l pop).1 h'
    cases l <;> simp only [Level.minPop, Level.maxPop] at this <;> omega

/-- The ranges overlap only at their common bounds: two different levels both fit only for an
    average of exactly 800 000 or exactly 3 million. -/
theorem fits_two_levels {l₁ l₂ : Level} {pop : Nat} (hne : l₁ ≠ l₂)
    (h₁ : fits l₁ pop = true) (h₂ : fits l₂ pop = true) : pop = 800000 ∨ pop = 3000000 := by
  have a := (fits_iff _ _).1 h₁
  have b := (fits_iff _ _).1 h₂
  cases l₁ <;> cases l₂ <;> simp only [Level.minPop, Level.maxPop] at a b <;>
    first | exact absurd rfl hne | omega

/-- Counterexample to uniqueness: a class averaging exactly 3 million fits both NUTS 1 and
    NUTS 2, so Art. 3(2) alone does not always fix the level. -/
theorem boundary_3m : fittingLevels 3000000 = [.nuts1, .nuts2] := by decide

/-- Likewise at 800 000, both NUTS 2 and NUTS 3. -/
theorem boundary_800k : fittingLevels 800000 = [.nuts2, .nuts3] := by decide

/-- A Member State that is one unit at NUTS 3 (below 150 000) is one unit at every level. -/
theorem wholeState_nuts3_all (p : Nat) (h : wholeStateOneUnit .nuts3 p = true) (l : Level) :
    wholeStateOneUnit l p = true := by
  have h' : p < 150000 := of_decide_eq_true h
  apply decide_eq_true
  cases l <;> simp only [Level.minPop] <;> omega

/-- A Member State that is one unit at NUTS 2 is one unit at NUTS 1. -/
theorem wholeState_nuts2_nuts1 (p : Nat) (h : wholeStateOneUnit .nuts2 p = true) :
    wholeStateOneUnit .nuts1 p = true := by
  have h' : p < 800000 := of_decide_eq_true h
  exact decide_eq_true (show p < Level.nuts1.minPop by simp only [Level.minPop]; omega)

/-! ## Art. 3(5): non-administrative units -/

/-- Art. 3(5), third subparagraph: grounds on which a non-administrative unit may deviate from
    the thresholds. -/
inductive DeviationGround where
  | geographical | socioeconomic | historical | cultural | environmental
  /-- "especially in the islands". -/
  | island
  /-- "and the outermost regions" (Art. 349 TFEU). -/
  | outermostRegion
  deriving DecidableEq, Repr

/-- Art. 3(5): the size of a non-administrative unit lies within the thresholds of its level,
    unless it deviates on one of the listed grounds. -/
def nonAdminUnitOk (l : Level) (pop : Nat) (ground : Option DeviationGround) : Bool :=
  fits l pop || ground.isSome

/-- Without a deviation ground, a non-administrative unit must respect the thresholds. -/
theorem nonAdmin_no_ground (l : Level) (pop : Nat) :
    nonAdminUnitOk l pop none = fits l pop := by simp [nonAdminUnitOk]

/-! ## Art. 2: hierarchical codes and names -/

/-- Level of a NUTS code: country code (2 letters) plus one character per level; 0 is the
    country itself. -/
def codeLevel (code : String) : Nat := code.length - 2

/-- The parent unit: the code without its last character (Art. 2(2), each unit is subdivided
    into units of the next level). -/
def parentCode (code : String) : String := (code.dropEnd 1).toString

/-- Extra-Regio units (territory not attached to a region, e.g. continental shelf) have `Z` as
    third character (`ATZ`, `ATZZ`, `ATZZZ`). -/
def isExtraRegio (code : String) : Bool := code.toList[2]? == some 'Z'

/-- Size of a NUTS classification: regular units and Extra-Regio units per level. -/
structure Size where
  nuts1 : Nat
  nuts2 : Nat
  nuts3 : Nat
  extraRegioPerLevel : Nat
  deriving DecidableEq, Repr

/-- NUTS 2024 (Annex I as replaced by 2023/674), counted from the consolidated text
    02003R1059-20240101: 92 NUTS 1, 244 NUTS 2 and 1 165 NUTS 3 regions, plus one Extra-Regio
    unit per Member State at each level. -/
def nuts2024 : Size := ⟨92, 244, 1165, 27⟩

/-- NUTS 2027 (Annex I as replaced by 2026/195), counted from 02003R1059-20270101: Belgium
    renumbers its Flemish provinces, Bulgaria regroups its NUTS 1 into one (BG5) with two new
    NUTS 2, Germany, Italy (Sardinia) and Poland add NUTS 3 units. -/
def nuts2027 : Size := ⟨91, 242, 1170, 27⟩

/-- NUTS 2027 has one NUTS 1 and two NUTS 2 regions fewer, and five NUTS 3 regions more, than
    NUTS 2024. -/
theorem nuts2027_vs_2024 :
    nuts2027.nuts1 + 1 = nuts2024.nuts1 ∧ nuts2027.nuts2 + 2 = nuts2024.nuts2 ∧
    nuts2024.nuts3 + 5 = nuts2027.nuts3 := by decide

/-- Each level subdivides the previous one, so (with 27 Member States) the counts increase. -/
theorem size_increasing :
    27 ≤ nuts2024.nuts1 ∧ nuts2024.nuts1 ≤ nuts2024.nuts2 ∧ nuts2024.nuts2 ≤ nuts2024.nuts3 ∧
    27 ≤ nuts2027.nuts1 ∧ nuts2027.nuts1 ≤ nuts2027.nuts2 ∧ nuts2027.nuts2 ≤ nuts2027.nuts3 := by
  decide

/-- A named unit: Member State, level and name. -/
structure NamedUnit where
  country : String
  level : Nat
  name : String
  deriving DecidableEq, Repr

/-- Art. 2(4), first sentence: at the same level, two different units in the same Member State
    may not have the same name. -/
def namesOk : List NamedUnit → Bool
  | [] => true
  | u :: us => us.all (fun v => !(v.country = u.country && v.level = u.level && v.name = u.name))
      && namesOk us

/-- Art. 2(4), second sentence: if units in different Member States share a name, the country
    identifier is added. -/
def displayName (all : List NamedUnit) (u : NamedUnit) : String :=
  if all.any (fun v => v.name = u.name && v.country ≠ u.country) then
    u.name ++ " (" ++ u.country ++ ")"
  else u.name

/-! ## Art. 4(2), (3): local administrative units -/

/-- Art. 4(2): reference date of the LAU list transmitted in year `y` (31 December of the
    previous year). -/
def lauReferenceDate (y : Nat) : Date := ⟨y - 1, 12, 31⟩

/-- Art. 4(2): the list is transmitted "within the first six months of each year", so by
    30 June. -/
def lauTransmissionDeadline (y : Nat) : Date := ⟨y, 6, 30⟩

/-- Art. 4(3): Eurostat publishes the LAU list by 31 December of each year. -/
def lauPublicationDeadline (y : Nat) : Date := ⟨y, 12, 31⟩

/-- Whether a transmission on date `d` in year `y` is within the first six months. -/
def lauTransmissionOnTime (y : Nat) (d : Date) : Bool :=
  d.year == y && d.month ≤ 6

/-- The LAU cycle is ordered: reference date, then transmission deadline, then publication
    deadline. -/
theorem lau_cycle_ordered (y : Nat) (hy : 2 ≤ y) :
    (lauReferenceDate y).key < (lauTransmissionDeadline y).key ∧
    (lauTransmissionDeadline y).key < (lauPublicationDeadline y).key := by
  simp only [lauReferenceDate, lauTransmissionDeadline, lauPublicationDeadline, Date.key]
  omega

/-! ## Art. 5(2), (3): what counts as an amendment -/

/-- Art. 5(2): a NUTS 3 boundary change due to changes of smaller administrative units is an
    amendment of NUTS only if the population transferred exceeds 1 % of the NUTS 3 units
    concerned (`pop`). -/
def boundaryChangeIsAmendment (transfer pop : Nat) : Bool := 100 * transfer > pop

/-- Art. 5(2)(a): a transfer of exactly 1 % is not an amendment. -/
theorem one_percent_not_amendment (pop : Nat) :
    boundaryChangeIsAmendment pop (100 * pop) = false := by
  simp [boundaryChangeIsAmendment]

/-- Art. 5(2): the test is monotone in the transferred population. -/
theorem boundaryChange_mono {t₁ t₂ pop : Nat} (h : t₁ ≤ t₂)
    (h₁ : boundaryChangeIsAmendment t₁ pop = true) : boundaryChangeIsAmendment t₂ pop = true := by
  simp_all [boundaryChangeIsAmendment]; omega

/-- Sum of squares. -/
def sumSq (xs : List Nat) : Nat := (xs.map (fun x => x * x)).sum

/-- `n² · variance` of a list of populations: `n Σx² - (Σx)²` (never negative). -/
def dispersion (xs : List Nat) : Nat := xs.length * sumSq xs - xs.sum * xs.sum

/-- Art. 5(3): an amendment of non-administrative units is allowed if it reduces the standard
    deviation of the population size of all EU units at that level. Since the standard
    deviation is the square root of `dispersion / n²`, the comparison is exact by
    cross-multiplication. -/
def reducesStdDev (before after : List Nat) : Bool :=
  dispersion after * (before.length * before.length) <
    dispersion before * (after.length * after.length)

/-- Art. 5(3): if all units at the level already have the same size, no amendment of
    non-administrative units can reduce the standard deviation. -/
theorem no_reduction_from_zero (before after : List Nat) (h : dispersion before = 0) :
    reducesStdDev before after = false := by
  simp [reducesStdDev, h]

/-! ## Art. 5(4): timing of amendments to Annex I -/

/-- Art. 5(4), first subparagraph: adoption "in the second half of the calendar year". -/
def inSecondHalf (d : Date) : Bool := 7 ≤ d.month

/-- Art. 5(4): "every three years at the earliest", read in calendar years: the adoption year is
    at least three years after the year of the previous amendment. -/
def intervalOk (previous adopted : Date) : Bool := previous.year + 3 ≤ adopted.year

/-- Alternative reading: three full years between the adoption dates. -/
def intervalOkByDate (previous adopted : Date) : Bool :=
  decide ((previous.addMonths 36) ≤ adopted)

/-- Art. 5(4): a delegated act amending Annex I is timely if adopted in the second half of the
    year and three calendar years after the previous one, or, in case of a substantial
    reorganisation of the administrative structure of a Member State, at a shorter interval
    (the second-half requirement still applies). -/
def amendmentTimely (previous adopted : Date) (substantialReorganisation : Bool) : Bool :=
  inSecondHalf adopted && (intervalOk previous adopted || substantialReorganisation)

/-- Art. 5(4), second subparagraph: regional data are based on the amended classification from
    1 January of the second year after adoption. -/
def applicationDate (adopted : Date) : Date := ⟨adopted.year + 2, 1, 1⟩

/-- Art. 5(5): time series for the new breakdown are due by 1 January of the fourth year after
    adoption. -/
def timeSeriesDeadline (adopted : Date) : Date := ⟨adopted.year + 4, 1, 1⟩

/-- The time series are due exactly two years after the new classification starts applying. -/
theorem timeSeries_two_years_after (a : Date) :
    (timeSeriesDeadline a).year = (applicationDate a).year + 2 ∧
    (timeSeriesDeadline a).month = 1 ∧ (timeSeriesDeadline a).day = 1 := by
  simp [timeSeriesDeadline, applicationDate]

/-- The amended classification never applies within the year of adoption nor the next one. -/
theorem application_after_next_year (a : Date) (ha : a.Valid) :
    a.key < (applicationDate a).key ∧ a.year + 1 < (applicationDate a).year := by
  obtain ⟨_, _, h3, _, h5⟩ := ha
  have := daysInMonth_le a.year a.month
  simp only [applicationDate, Date.key]
  omega

/-- Under the regular rule, successive classifications apply at least three years apart, so
    each regular classification applies for at least three calendar years. -/
theorem regular_classifications_three_years (previous adopted : Date)
    (h : amendmentTimely previous adopted false = true) :
    (applicationDate previous).year + 3 ≤ (applicationDate adopted).year := by
  simp [amendmentTimely, intervalOk] at h
  simp [applicationDate]; omega

/-- The substantial reorganisation exception only relaxes the interval: an adoption in the first
    half of the year is never timely. -/
theorem first_half_never_timely (previous adopted : Date) (r : Bool) (h : adopted.month < 7) :
    amendmentTimely previous adopted r = false := by
  simp [amendmentTimely, inSecondHalf]; omega

/-- A revision of the NUTS classification (the act replacing the Annexes). -/
structure Revision where
  act : String
  adopted : Date
  published : Date
  /-- Date from which the act states it applies to data transmissions. -/
  statedApplication : Date
  /-- Adopted under the substantial reorganisation exception. -/
  reorganisation : Bool
  deriving DecidableEq, Repr

/-- Commission Regulation (EU) No 1319/2013 of 9 December 2013 (NUTS 2013). -/
def reg1319_2013 : Revision :=
  ⟨"Regulation (EU) No 1319/2013", ⟨2013, 12, 9⟩, ⟨2013, 12, 18⟩, ⟨2015, 1, 1⟩, false⟩

/-- Commission Regulation (EU) No 868/2014 of 8 August 2014: Portugal, adopted eight months after
    1319/2013 under the substantial reorganisation exception (its recitals 3 and 5). -/
def reg868_2014 : Revision :=
  ⟨"Regulation (EU) No 868/2014", ⟨2014, 8, 8⟩, ⟨2014, 8, 13⟩, ⟨2016, 1, 1⟩, true⟩

/-- Commission Regulation (EU) 2016/2066 of 21 November 2016 (NUTS 2016). -/
def reg2016_2066 : Revision :=
  ⟨"Regulation (EU) 2016/2066", ⟨2016, 11, 21⟩, ⟨2016, 11, 29⟩, ⟨2018, 1, 1⟩, false⟩

/-- Delegated Regulation (EU) 2019/1755 of 8 August 2019 (NUTS 2021). -/
def reg2019_1755 : Revision :=
  ⟨"Delegated Regulation (EU) 2019/1755", ⟨2019, 8, 8⟩, ⟨2019, 10, 24⟩, ⟨2021, 1, 1⟩, false⟩

/-- Delegated Regulation (EU) 2023/674 of 26 December 2022 (NUTS 2024). -/
def reg2023_674 : Revision :=
  ⟨"Delegated Regulation (EU) 2023/674", ⟨2022, 12, 26⟩, ⟨2023, 3, 24⟩, ⟨2024, 1, 1⟩, false⟩

/-- Delegated Regulation (EU) 2026/195 of 13 November 2025 (NUTS 2027). -/
def reg2026_195 : Revision :=
  ⟨"Delegated Regulation (EU) 2026/195", ⟨2025, 11, 13⟩, ⟨2026, 1, 27⟩, ⟨2027, 1, 1⟩, false⟩

/-- Revisions since 2013, in order of adoption. -/
def revisions : List Revision :=
  [reg1319_2013, reg868_2014, reg2016_2066, reg2019_1755, reg2023_674, reg2026_195]

/-- Every revision since 2013 applies from 1 January of the second year after its adoption, as
    Art. 5(4) requires. -/
theorem revisions_application_dates :
    revisions.all (fun r => applicationDate r.adopted == r.statedApplication) = true := by decide

/-- Every revision since 2013 was adopted in the second half of the year and is timely: 868/2014
    through the reorganisation exception, the regular ones three calendar years after the
    previous regular revision. -/
theorem revisions_timely :
    amendmentTimely reg1319_2013.adopted reg868_2014.adopted true = true ∧
    amendmentTimely reg1319_2013.adopted reg2016_2066.adopted false = true ∧
    amendmentTimely reg2016_2066.adopted reg2019_1755.adopted false = true ∧
    amendmentTimely reg2019_1755.adopted reg2023_674.adopted false = true ∧
    amendmentTimely reg2023_674.adopted reg2026_195.adopted false = true := by decide

/-- An exceptional revision does not restart the three-year cycle: measured from 868/2014,
    NUTS 2016 (2016/2066) would have been two years too early, yet it followed the regular
    2013-2016 cycle. The interval is therefore counted from the previous regular revision. -/
theorem exceptional_revision_does_not_restart_cycle :
    intervalOk reg868_2014.adopted reg2016_2066.adopted = false ∧
    intervalOk reg1319_2013.adopted reg2016_2066.adopted = true := by decide

/-- 868/2014 needed the exception: without it, it would not be timely. -/
theorem reg868_needs_exception :
    amendmentTimely reg1319_2013.adopted reg868_2014.adopted false = false := by decide

/-- Counterexample to the date reading: 2019/1755 was adopted less than three years after
    2016/2066 (8 August 2019 against 21 November 2019), so reading "every three years" as three
    full years between adoption dates would make NUTS 2021 untimely. The calendar-year reading,
    consistent with the recital of 2019/1755 ("usually not more frequently than every three
    years") and the regular 2013-2016-2019-2022-2025 cycle, is the one modelled. -/
theorem date_reading_rejects_2019 :
    intervalOkByDate reg2016_2066.adopted reg2019_1755.adopted = false ∧
    intervalOk reg2016_2066.adopted reg2019_1755.adopted = true := by decide

/-- The NUTS versions applying to data transmissions. -/
inductive Version where
  | nuts2016 | nuts2021 | nuts2024 | nuts2027
  deriving DecidableEq, Repr

/-- The classification applying to data transmitted on date `d` (from 2018). -/
def versionOn (d : Date) : Version :=
  if d.key < reg2019_1755.statedApplication.key then .nuts2016
  else if d.key < reg2023_674.statedApplication.key then .nuts2021
  else if d.key < reg2026_195.statedApplication.key then .nuts2024
  else .nuts2027

/-- On 10 December 2026 NUTS 2024 applies; NUTS 2027 is in force but applies only from
    1 January 2027. -/
theorem version_10_december_2026 : versionOn ⟨2026, 12, 10⟩ = .nuts2024 := by decide

/-- From 1 January 2027, NUTS 2027 applies. -/
theorem version_2027 : versionOn ⟨2027, 1, 1⟩ = .nuts2027 := by decide

/-! ## Art. 5(5) and Implementing Regulation (EU) 2024/1961: time series for NUTS 2024 -/

/-- The statistical domains in the Annex to Implementing Regulation 2024/1961. -/
inductive Domain where
  | agricultureAnimalProduction | agricultureEconomicAccounts | businessDemography
  | demography | education | causesOfDeath | hospitalDischarges | labourMarket
  | regionalAccountsIndustry | regionalAccountsHouseholds | researchAndDevelopment
  | structuralBusinessStatistics | tourism | wasteFacilities
  deriving DecidableEq, Repr

/-- All domains of the Annex. -/
def Domain.all : List Domain :=
  [.agricultureAnimalProduction, .agricultureEconomicAccounts, .businessDemography,
   .demography, .education, .causesOfDeath, .hospitalDischarges, .labourMarket,
   .regionalAccountsIndustry, .regionalAccountsHouseholds, .researchAndDevelopment,
   .structuralBusinessStatistics, .tourism, .wasteFacilities]

/-- Annex: required starting year of the NUTS 2 time series. -/
def Domain.startNuts2 : Domain → Nat
  | .agricultureAnimalProduction => 2021
  | .agricultureEconomicAccounts => 2021
  | .businessDemography => 2022
  | .demography => 1990
  | .education => 2013
  | .causesOfDeath => 2013
  | .hospitalDischarges => 2023
  | .labourMarket => 2019
  | .regionalAccountsIndustry => 2000
  | .regionalAccountsHouseholds => 2000
  | .researchAndDevelopment => 2021
  | .structuralBusinessStatistics => 2022
  | .tourism => 2020
  | .wasteFacilities => 2018

/-- Annex: required starting year of the NUTS 3 time series (`none`: no NUTS 3 series). -/
def Domain.startNuts3 : Domain → Option Nat
  | .businessDemography => some 2022
  | .demography => some 1990
  | .labourMarket => some 2019
  | .regionalAccountsIndustry => some 2000
  | .tourism => some 2020
  | _ => none

/-- Annex footnotes: first reference year for which transmission is mandatory. Demography:
    "not mandatory for reference years 1990 to 2012" (both levels); labour market at NUTS 3:
    "not mandatory up to reference year 2020". -/
def mandatoryFrom (d : Domain) (l : Level) : Option Nat :=
  match l with
  | .nuts1 => none
  | .nuts2 => some (if d = .demography then 2013 else d.startNuts2)
  | .nuts3 => (d.startNuts3).map (fun s =>
      if d = .demography then 2013 else if d = .labourMarket then 2021 else s)

/-- Whether the time series value for reference year `y` must be transmitted. -/
def mustTransmit (d : Domain) (l : Level) (y : Nat) : Bool :=
  match mandatoryFrom d l with
  | some s => s ≤ y
  | none => false

/-- Due date of the NUTS 2024 time series: 1 January 2026 (fourth year after the adoption of
    2023/674 on 26 December 2022). -/
theorem nuts2024_timeSeries_due : timeSeriesDeadline reg2023_674.adopted = ⟨2026, 1, 1⟩ := rfl

/-- Due date of the NUTS 2027 time series: 1 January 2029 (no implementing act yet on
    10 December 2026). -/
theorem nuts2027_timeSeries_due : timeSeriesDeadline reg2026_195.adopted = ⟨2029, 1, 1⟩ := rfl

/-- Every domain with a NUTS 3 series has the same starting year at NUTS 2. -/
theorem nuts3_series_have_nuts2 :
    Domain.all.all (fun d => match d.startNuts3 with
      | some s => s == d.startNuts2
      | none => true) = true := by decide

/-- Mandatory years never start before the required starting year. -/
theorem mandatory_after_start :
    Domain.all.all (fun d => match mandatoryFrom d .nuts2 with
      | some s => d.startNuts2 ≤ s
      | none => false) = true := by decide

/-! ## Art. 7a: exercise of the delegation -/

/-- Art. 7a(2): first day after the `k`-th five-year delegation period (period 0 runs from
    18 January 2018, the entry into force of Regulation 2017/2391). -/
def delegationPeriodEnd (k : Nat) : Date := ⟨2023 + 5 * k, 1, 18⟩

/-- Art. 7a(2): the report is due "not later than nine months before the end" of the period. -/
def delegationReportDeadline (k : Nat) : Date := ⟨2022 + 5 * k, 4, 18⟩

/-- Art. 7a(2): Parliament or Council may oppose the tacit extension "not later than three
    months before the end of each period". -/
def oppositionDeadline (k : Nat) : Date := ⟨2022 + 5 * k, 10, 18⟩

/-- The report comes six months before the opposition deadline, which precedes the end of the
    period. -/
theorem delegation_deadlines_ordered (k : Nat) :
    (delegationReportDeadline k).key < (oppositionDeadline k).key ∧
    (oppositionDeadline k).key < (delegationPeriodEnd k).key := by
  simp only [delegationReportDeadline, oppositionDeadline, delegationPeriodEnd, Date.key]
  omega

/-- The report for the first period, COM(2022) 181, is dated 28 April 2022: ten days after the
    Art. 7a(2) deadline of 18 April 2022. -/
theorem report_2022_late :
    (delegationReportDeadline 0).addDays 10 = ⟨2022, 4, 28⟩ := by decide

/-- Period in force on 10 December 2026: the second (tacitly extended) period, ending on
    17 January 2028; its report is due by 18 April 2027. -/
theorem current_period :
    (delegationPeriodEnd 0).key ≤ (Date.key ⟨2026, 12, 10⟩) ∧
    (Date.key ⟨2026, 12, 10⟩) < (delegationPeriodEnd 1).key ∧
    delegationReportDeadline 1 = ⟨2027, 4, 18⟩ := by decide

/-- Art. 7a(6): end of the objection period, two months from notification, extended by two
    months at the initiative of Parliament or Council. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 7a(6): a delegated act may enter into force once the objection period has expired
    without objection, or earlier if both institutions said they will not object. -/
def mayEnterIntoForce (notified today : Date) (extended objection bothWaived : Bool) : Bool :=
  !objection && (bothWaived || decide (objectionPeriodEnd notified extended < today))

/-- An objection always prevents entry into force. -/
theorem objection_blocks (n t : Date) (e w : Bool) : mayEnterIntoForce n t e true w = false := by
  simp [mayEnterIntoForce]

/-- Entry into force of the base Regulation (published 21 June 2003): 11 July 2003 (Art. 9). -/
theorem base_inForce :
    EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2003, 6, 21⟩ none = ⟨2003, 7, 11⟩ := by decide

/-- The Tercet Regulation 2017/2391 (published 29 December 2017) entered into force on
    18 January 2018, the start of the Art. 7a(2) delegation. -/
theorem tercet_inForce :
    EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2017, 12, 29⟩ none = ⟨2018, 1, 18⟩ := by decide

/-- 2026/195 (published 27 January 2026) entered into force on 16 February 2026. -/
theorem reg2026_195_inForce :
    EuLaw.Institutions.OfficialJournal.entryIntoForce reg2026_195.published none = ⟨2026, 2, 16⟩ := by decide

/-- 2023/674 (published 24 March 2023) entered into force on 13 April 2023. -/
theorem reg2023_674_inForce :
    EuLaw.Institutions.OfficialJournal.entryIntoForce reg2023_674.published none = ⟨2023, 4, 13⟩ := by decide

/-! ## Art. 4b and Implementing Regulation (EU) 2019/1130: territorial typologies -/

/-- "At least 50 %": `2 * part ≥ total`. -/
def atLeastHalf (part total : Nat) : Bool := total ≤ 2 * part

/-- "More than 50 %". -/
def moreThanHalf (part total : Nat) : Bool := total < 2 * part

/-- "At least 80 %". -/
def atLeast80 (part total : Nat) : Bool := 4 * total ≤ 5 * part

/-- Grid-based typology (Art. 4b(2), Annex point 1 of 2019/1130). -/
inductive GridClass where
  | urbanCentre | urbanCluster | rural
  deriving DecidableEq, Repr

/-- A 1 km² grid cell: its density (inhabitants per km²), the population of the contiguous
    cluster of cells of at least 300/km² it belongs to (with diagonals) and of the contiguous
    cluster of cells of at least 1 500/km² (without diagonals, after gap filling). -/
structure Cell where
  density : Nat
  clusterPop : Nat
  centreClusterPop : Nat
  deriving DecidableEq, Repr

/-- Annex point 1: urban centre (≥ 1 500/km² and cluster ≥ 50 000), urban cluster (≥ 300/km²
    and cluster ≥ 5 000), otherwise rural grid cell. An urban centre lies within an urban
    cluster. -/
def classifyCell (c : Cell) : GridClass :=
  if c.density ≥ 300 && c.clusterPop ≥ 5000 then
    if c.density ≥ 1500 && c.centreClusterPop ≥ 50000 then .urbanCentre else .urbanCluster
  else .rural

/-- A cell below 300 inhabitants per km² is always rural. -/
theorem low_density_rural (c : Cell) (h : c.density < 300) : classifyCell c = .rural := by
  simp [classifyCell]; omega

/-- Population of a LAU or NUTS 3 region by grid class (urban centres are part of urban
    clusters; rural grid cells are all cells outside urban clusters). -/
structure Composition where
  /-- Population in urban centres. -/
  centres : Nat
  /-- Population in urban clusters that are not urban centres. -/
  otherClusters : Nat
  /-- Population in rural grid cells. -/
  rural : Nat
  deriving DecidableEq, Repr

/-- Total population. -/
def Composition.total (c : Composition) : Nat := c.centres + c.otherClusters + c.rural

/-- Population in urban clusters (including urban centres). -/
def Composition.clusters (c : Composition) : Nat := c.centres + c.otherClusters

/-- Degree of urbanisation labels (Art. 4b(3)(a)). -/
inductive Degurba where
  | city | townsAndSuburbs | rural
  deriving DecidableEq, Repr

/-- Annex point 2: city if at least 50 % lives in urban centres; rural area if at least 50 %
    lives in rural grid cells; towns and suburbs if less than 50 % in each. -/
def isCity (c : Composition) : Bool := atLeastHalf c.centres c.total
/-- Rural area label. -/
def isRuralArea (c : Composition) : Bool := atLeastHalf c.rural c.total
/-- Towns and suburbs label. -/
def isTownsAndSuburbs (c : Composition) : Bool :=
  !atLeastHalf c.centres c.total && !atLeastHalf c.rural c.total

/-- Every LAU receives at least one DEGURBA label. -/
theorem degurba_exhaustive (c : Composition) :
    (isCity c || isRuralArea c || isTownsAndSuburbs c) = true := by
  simp only [isCity, isRuralArea, isTownsAndSuburbs]
  cases atLeastHalf c.centres c.total <;> cases atLeastHalf c.rural c.total <;> rfl

/-- The city and rural labels overlap only when exactly half lives in urban centres and half in
    rural cells (the conditions of 2019/1130 do not resolve this tie). -/
theorem city_and_rural (c : Composition) (h1 : isCity c = true) (h2 : isRuralArea c = true) :
    c.otherClusters = 0 ∧ c.centres = c.rural := by
  have a : c.total ≤ 2 * c.centres := of_decide_eq_true h1
  have b : c.total ≤ 2 * c.rural := of_decide_eq_true h2
  simp only [Composition.total] at a b
  omega

/-- Counterexample: a 50/50 LAU is both a city and a rural area. -/
theorem degurba_tie : isCity ⟨5000, 0, 5000⟩ = true ∧ isRuralArea ⟨5000, 0, 5000⟩ = true := by
  decide

/-- Functional urban areas (Annex point 2): a LAU is in the commuting zone if at least 15 % of
    its employed population commutes to the city. -/
def inCommutingZone (commuters employed : Nat) : Bool := 3 * employed ≤ 20 * commuters

/-- Coastal areas (Annex point 2): border the sea, or at least 50 % of the surface within
    10 km of the sea, or a non-coastal enclave surrounded by coastal LAUs. -/
def isCoastalLau (bordersSea : Bool) (surfaceNear total : Nat) (enclave : Bool) : Bool :=
  bordersSea || atLeastHalf surfaceNear total || enclave

/-- Urban-rural typology of NUTS 3 regions (Art. 4b(4)(a)). -/
inductive UrbanRural where
  | predominantlyUrban | intermediate | predominantlyRural
  deriving DecidableEq, Repr

/-- Annex point 3: predominantly urban if at least 80 % lives in urban clusters; predominantly
    rural if at least 50 % lives in rural grid cells; intermediate otherwise (more than 50 %
    but less than 80 % in urban clusters). -/
def urbanRural (c : Composition) : UrbanRural :=
  if atLeast80 c.clusters c.total then .predominantlyUrban
  else if atLeastHalf c.rural c.total then .predominantlyRural
  else .intermediate

/-- The urban-rural classes are well defined because cluster and rural populations partition
    the total: intermediate means more than 50 % and less than 80 % in urban clusters. -/
theorem intermediate_iff (c : Composition) :
    urbanRural c = .intermediate ↔
      (moreThanHalf c.clusters c.total = true ∧ atLeast80 c.clusters c.total = false) := by
  have ht : c.total = c.clusters + c.rural := by
    simp only [Composition.total, Composition.clusters]
  unfold urbanRural moreThanHalf atLeast80 atLeastHalf
  by_cases h1 : 4 * c.total ≤ 5 * c.clusters
  · simp [h1]
  · by_cases h2 : c.total ≤ 2 * c.rural
    · simp only [h1, h2, decide_true, decide_false, Bool.false_eq_true, ite_false, ite_true]
      constructor
      · intro h; cases h
      · intro ⟨h, _⟩; have := of_decide_eq_true h; omega
    · simp only [h1, h2, decide_false, Bool.false_eq_true, ite_false]
      constructor
      · intro _; exact ⟨decide_eq_true (by omega), trivial⟩
      · intro _; trivial

/-- A region cannot be both predominantly urban and predominantly rural under the 2019/1130
    conditions (at least 80 % in clusters leaves at most 20 % rural), so the order of the tests
    in `urbanRural` does not matter. -/
theorem urban_not_rural (c : Composition) (h : atLeast80 c.clusters c.total = true)
    (hpos : 0 < c.total) : atLeastHalf c.rural c.total = false := by
  have a : 4 * c.total ≤ 5 * c.clusters := of_decide_eq_true h
  have ht : c.total = c.clusters + c.rural := by
    simp only [Composition.total, Composition.clusters]
  unfold atLeastHalf
  exact decide_eq_false (by omega)

/-- Metropolitan typology (Annex point 3): at least 50 % of the population lives in functional
    urban areas of at least 250 000 inhabitants. -/
def isMetropolitan (popInLargeFUAs total : Nat) : Bool := atLeastHalf popInLargeFUAs total

/-- Coastal typology (Annex point 3): borders the sea, or at least 50 % of the population lives
    within 50 km of the coastline, or is Hamburg (DE600). -/
def isCoastalRegion (code : String) (bordersSea : Bool) (popWithin50km total : Nat) : Bool :=
  bordersSea || atLeastHalf popWithin50km total || code == "DE600"

/-! ### Art. 7 of 32003R1059: committee procedure -/

/-- Art. 7(1) of 32003R1059: the Commission is assisted by the European Statistical System Committee, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art7Committee : String := "the European Statistical System Committee"

/-- Art. 7(2) of 32003R1059: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art7ExaminationProcedure : Bool := true

/-- Art. 7(2) of 32003R1059: no provision that a missing opinion bars adoption. -/
def art7NoOpinionBars : Bool := false

/-! ## Subject matter, statistical grids and management (Arts. 1, 4a and 6) -/

/-- Art. 1(1): the purpose of NUTS, the collection, compilation and dissemination of European
    statistics at different territorial levels. Art. 1(2) to (5): the classification (Annex I)
    and its three complements. -/
inductive Component where
  /-- Art. 1(2): the NUTS classification, Annex I. -/
  | nuts
  /-- Art. 1(3) and Art. 4: local administrative units. -/
  | lau
  /-- Art. 1(4) and Art. 4a: statistical grids, used for population-based typologies. -/
  | grids
  /-- Art. 1(5) and Art. 4b: Union territorial typologies attributing types to units. -/
  | typologies
  deriving DecidableEq, Repr

/-- Art. 1(3) to (5): the components that complement NUTS. -/
def complementsNuts : Component → Bool
  | .nuts => false
  | _ => true

/-- Art. 1(4): population-based territorial typologies are calculated from the statistical
    grids. -/
def typologyBasis (populationBased : Bool) : Option Component :=
  if populationBased then some .grids else none

/-- Art. 4a: the Commission (Eurostat) maintains and publishes the grids on its website, in
    conformity with Regulation 1089/2010 (INSPIRE interoperability). -/
structure GridSystem where
  maintained : Bool
  publishedOnEurostatSite : Bool
  conformsTo1089_2010 : Bool
  deriving DecidableEq, Repr

def GridSystem.compliant (g : GridSystem) : Bool :=
  g.maintained && g.publishedOnEurostatSite && g.conformsTo1089_2010

/-- Art. 6: measures of the Commission for the consistent management of NUTS, in particular
    explanatory notes and the examination of implementation problems; the list is open. -/
inductive ManagementMeasure where
  | explanatoryNotes | implementationProblems | other (description : String)
  deriving DecidableEq, Repr

/-- Art. 6: every such measure is within the Commission's management task, provided it serves
    the consistent management of the classification. -/
def managementMeasureAllowed (_m : ManagementMeasure) (servesConsistency : Bool) : Bool :=
  servesConsistency

/-- Art. 1(3) to (5): only the classification itself is not a complement. -/
theorem three_complements :
    ([Component.nuts, .lau, .grids, .typologies].filter complementsNuts).length = 3 := rfl

end EuLaw.Regional.NUTS
