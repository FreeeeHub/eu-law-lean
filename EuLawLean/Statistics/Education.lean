import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026

/-!
# Regulation (EC) No 452/2008: statistics on education and lifelong learning

## Legal status on 10 December 2026

Regulation (EC) No 452/2008 of 23 April 2008 (OJ L 145, 4.6.2008, p. 227) is **in force**. Its
only amendment is Art. 21 of Regulation (EU) 2019/1700 (the IESS framework regulation, OJ L 261 I,
14.10.2019, p. 1), applicable from 1 January 2021 (Art. 25 of 2019/1700). The latest consolidated
version is 02008R0452-20210101 (CELLAR, retrieved 10 December 2026; no later consolidation and no
other amending act in the CELLAR metadata). Regulation (EU) 2025/2458 on population and housing
statistics, whose 2023 proposal also touched Regulation 452/2008, was adopted without amending it.
No proposal to revise or repeal Regulation 452/2008 is pending.

So 452/2008 was **not replaced** by the IESS framework; it was **narrowed**. Before 2021 it had
three domains: (1) education and training systems (the UNESCO-UIS/OECD/Eurostat "UOE" data
collection), (2) participation of adults in lifelong learning (the Adult Education Survey, AES),
and (3) other statistics. Since 1 January 2021 the AES is collected under Regulation 2019/1700
(Art. 3(1)(b) "participation in education and training"), and Art. 3 of 452/2008 now has two
domains: Domain 1, education and training systems, and Domain 2, other statistics not covered by
Domain 1 or by 2019/1700. Art. 23 of 2019/1700 keeps the implementing measures adopted under
452/2008 before 1 January 2021 in force "until they have expired or have been replaced or
repealed", and keeps transmission obligations for reference periods falling before that date.

The basic act is a framework: the computable rules (data sets, reference periods, deadlines,
breakdowns) are in its implementing measures:

* **Commission Regulation (EU) No 912/2013** (Domain 1, UOE), in force and never amended
  (CELEX 32013R0912): Art. 3 reference periods and transmission deadlines, Art. 4 and Annex II
  the yearly quality report, Annex I the tables and breakdowns.
* **Commission Implementing Decision 2013/472/EU**: derogations from 912/2013 for BE, EL, ES,
  FR, IT, PL and PT, all ended by 31 December 2019 (spent).
* **Commission Regulation (EU) No 1175/2014** (old Domain 2, the second AES, 2016) and
  **Commission Implementing Decision 2014/773/EU** (its derogations for BE, IE, FR, MT, FI):
  formally in force, but spent: every deadline fell in 2017 or 2018.

## What is modelled

* Art. 3 (domains, before and after 2019/1700), Art. 4(1) (statistical actions, the six quality
  dimensions), Art. 4(3) (pilot studies), Art. 5 (micro-data), Art. 6 (implementing measures,
  cost-benefit condition, derogations) and Art. 7 (committee procedures).
* The Annex: Domain 1 subjects and annual periodicity; Domain 2 aspects and existing sources.
* Regulation 912/2013: data sets, reference periods, deadlines (30 September or 30 November of
  t+2, quality report 31 January of t+3), first transmissions, the "country of origin" switch,
  the 25 tables of Annex I with ISCED ranges and breakdowns, the three-month credit mobility
  threshold, the NUTS level, the quality report template.
* Decision 2013/472: the derogation table, with end dates.
* The 2016 AES (Regulation 1175/2014, Decision 2014/773): collection periods, age range,
  micro-data and quality report deadlines, and the five-yearly periodicity and 5 000 effective
  sample cap of the original Annex (Domain 2, pre-2021 text).

## Assumptions

* Deadlines in 912/2013 are fixed calendar dates ("by 30 September in year t+2"), not periods,
  so Art. 3(4) of Regulation 1182/71 (move to the next working day) is not applied to them. The
  AES deadlines ("within six months after the end of the national data collection period") are
  periods, computed with `Reg1182_71.periodEndDate` (no public holidays given).
* Annex I lists mobile students enrolled with the enrolment data and mobile graduates with the
  graduate data; the model gives them the deadlines of those data sets (30 September and
  30 November of t+2).
* Art. 3(5) of 912/2013 says "starting in 2016" for the new country of origin definition; the
  model reads 2016 as the year of transmission (data collection year), the convention of
  Art. 4(2) ("the 2014 data collection year (school/academic year 2012/2013)").
* A school year t/t+1 is identified by t; the calendar year of graduates is then t+1.
-/

namespace EuLaw.Statistics.Education

open EuLaw.Time

/-! ## Article 3: domains -/

/-- The domains of Art. 3. `adultLearning` (participation of adults in lifelong learning, the AES)
    was Domain 2 of the original text; it was moved to Regulation 2019/1700 on 1 January 2021. -/
inductive Domain where
  | educationSystems
  | adultLearning
  | other
  deriving DecidableEq, Repr

/-- Date of application of the amendments by Regulation 2019/1700 (its Art. 25). -/
def iessApplication : Date := ⟨2021, 1, 1⟩

/-- Art. 3: the domains covered on a given date. Three domains up to 31 December 2020, two from
    1 January 2021 (Art. 21(1) of Regulation 2019/1700). -/
def domainsOn (d : Date) : List Domain :=
  if d < iessApplication then [.educationSystems, .adultLearning, .other]
  else [.educationSystems, .other]

/-- Number of the domain in the text in force on the date (0 if not covered). -/
def domainNumber (d : Date) : Domain → Nat
  | .educationSystems => 1
  | .adultLearning => if d < iessApplication then 2 else 0
  | .other => if d < iessApplication then 3 else 2

/-- Domain 1 (education and training systems) is covered at every date. -/
theorem educationSystems_always (d : Date) : Domain.educationSystems ∈ domainsOn d := by
  unfold domainsOn; split <;> simp

/-- From 1 January 2021 the adult education survey is outside Regulation 452/2008. -/
theorem adultLearning_removed (d : Date) (h : iessApplication ≤ d) :
    Domain.adultLearning ∉ domainsOn d := by
  unfold domainsOn
  have : ¬ d < iessApplication := fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h' h)
  simp [this]

/-! ## Article 4: statistical actions and quality -/

/-- Art. 4(1): the individual statistical actions. -/
inductive Action where
  /-- (a) regular delivery by Member States within specified deadlines (Domain 1). -/
  | regularDelivery
  /-- (b) use of other information systems and surveys (Domain 2). -/
  | otherSources
  /-- (c) standards and manuals. -/
  | standards
  /-- (d) improvement of data quality. -/
  | quality
  deriving DecidableEq, Repr

/-- Art. 4(1)(a) and (b) as amended: the domain each data action serves. -/
def Action.domain : Action → Option Domain
  | .regularDelivery => some .educationSystems
  | .otherSources => some .other
  | .standards | .quality => none

/-- Art. 4(1)(d): the quality dimensions (also Annex II of Regulation 912/2013). -/
inductive QualityDimension where
  | relevance | accuracy | timeliness | accessibility | comparability | coherence
  deriving DecidableEq, Repr

/-- The six dimensions ("timeliness and punctuality" and "accessibility and clarity" count as
    one each). -/
def qualityDimensions : List QualityDimension :=
  [.relevance, .accuracy, .timeliness, .accessibility, .comparability, .coherence]

/-- Art. 4(3): pilot studies are carried out on a voluntary basis and need not lead to
    implementing measures. A Member State is never obliged to take part. -/
def pilotStudyMandatory : Bool := false

/-! ## Article 5: micro-data -/

/-- A proposed transmission of micro-data on individuals. -/
structure MicroData where
  /-- The data result from a sample survey (Art. 5 covers only those). -/
  fromSampleSurvey : Bool
  /-- Transmission is necessary for the production of Community statistics. -/
  necessary : Bool
  /-- The data permit direct identification of individuals. -/
  directlyIdentifying : Bool
  deriving DecidableEq, Repr

/-- Art. 5: confidential micro-data from sample surveys are transmitted when necessary, under the
    confidentiality rules of Regulation 223/2009 (successor of 322/97), and must not permit direct
    identification. -/
def MicroData.transmissible (m : MicroData) : Bool :=
  m.fromSampleSurvey && m.necessary && !m.directlyIdentifying

/-- Directly identifying micro-data are never transmissible. -/
theorem directlyIdentifying_not_transmissible (m : MicroData) (h : m.directlyIdentifying = true) :
    m.transmissible = false := by
  simp [MicroData.transmissible, h]

/-! ## Articles 6 and 7: implementing measures and procedure -/

/-- The measures of Art. 6. -/
inductive Measure where
  /-- Art. 6(1)(a) subjects and characteristics. -/
  | subjects
  /-- Art. 6(1)(b) breakdowns. -/
  | breakdowns
  /-- Art. 6(1)(c) observation period and transmission deadlines. -/
  | deadlines
  /-- Art. 6(1)(d) quality requirements. -/
  | qualityRequirements
  /-- Art. 6(1)(e) quality reporting framework. -/
  | qualityReporting
  /-- Art. 6(3) limited derogations and transition periods for Member States. -/
  | derogation
  deriving DecidableEq, Repr

/-- Comitology procedures of Art. 7 (Decision 1999/468/EC; by Art. 12 of Regulation 182/2011,
    Art. 5a of that Decision still applies to acts that refer to it; 452/2008 was not aligned to
    delegated acts). -/
inductive Procedure where
  /-- Art. 7(3): regulatory procedure with scrutiny. -/
  | regulatoryWithScrutiny
  /-- Art. 7(2): regulatory procedure. -/
  | regulatory
  deriving DecidableEq, Repr

/-- Art. 6(1) and 6(3): the procedure for each measure. -/
def Measure.procedure : Measure → Procedure
  | .derogation => .regulatory
  | _ => .regulatoryWithScrutiny

/-- Art. 7(2), second subparagraph: the period of Art. 5(6) of Decision 1999/468 is three months. -/
def regulatoryCouncilPeriodMonths : Nat := 3

/-- A draft implementing measure. -/
structure Draft where
  measure : Measure
  /-- It requires a significant enlargement of existing collections, or new collections. -/
  significantEnlargement : Bool
  /-- A cost-benefit analysis was carried out. -/
  costBenefit : Bool
  /-- For a derogation: it is limited and based on objective grounds. -/
  objectiveGrounds : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1) second subparagraph and 6(3): a draft may be adopted when a significant enlargement
    rests on a cost-benefit analysis, and a derogation is based on objective grounds. -/
def Draft.adoptable (d : Draft) : Bool :=
  (!d.significantEnlargement || d.costBenefit) &&
  (d.measure != .derogation || d.objectiveGrounds)

/-- A significant enlargement without cost-benefit analysis cannot be adopted. -/
theorem enlargement_needs_costBenefit (d : Draft) (h1 : d.significantEnlargement = true)
    (h2 : d.costBenefit = false) : d.adoptable = false := by
  simp [Draft.adoptable, h1, h2]

/-! ## Annex: content of the domains -/

/-- Annex, Domain 1, point 3: subjects covered. -/
inductive Subject where
  | enrolment | entrants | graduates | expenditure | personnel | foreignLanguages | classSizes
  deriving DecidableEq, Repr

/-- The seven subjects of Domain 1. -/
def domain1Subjects : List Subject :=
  [.enrolment, .entrants, .graduates, .expenditure, .personnel, .foreignLanguages, .classSizes]

/-- Annex, Domain 1, point 4: data and metadata are supplied annually unless otherwise specified. -/
def domain1PeriodicityYears : Nat := 1

/-- Annex, Domain 2 (as amended), point 2: the aspects of other statistics. -/
inductive Aspect where
  | economy | labourMarket | socialInclusion
  deriving DecidableEq, Repr

/-- Annex, Domain 2, point 2, last sentence: data are acquired from existing Community sources;
    Domain 2 never requires a new survey. -/
def domain2NewSurvey : Bool := false

/-- Original Annex, Domain 2 (AES), point 5: collected every five years, first year 2010 at the
    earliest. -/
def aesPeriodicityYears : Nat := 5
def aesFirstYear : Nat := 2010

/-- Original Annex, Domain 2, point 4: precision requirements must not require an effective
    national sample above 5 000 individuals (simple random sampling). -/
def aesMaxEffectiveSample : Nat := 5000

/-- Original Annex, Domain 2, point 4: a precision requirement is acceptable when the effective
    sample it needs does not exceed 5 000. -/
def aesSampleAcceptable (n : Nat) : Bool := n ≤ aesMaxEffectiveSample

/-! ## Regulation 912/2013: reference periods and deadlines (Art. 3 and 4) -/

/-- The data sets of Art. 3 of Regulation 912/2013. -/
inductive DataSet where
  /-- Enrolments, including mobile students enrolled (Art. 3(1)). -/
  | enrolments
  /-- New entrants (Art. 3(1)). -/
  | entrants
  /-- Personnel, including students adjusted to personnel (Art. 3(1)). -/
  | personnel
  /-- Graduates, including mobile graduates (Art. 3(2)). -/
  | graduates
  /-- Expenditure and students adjusted to expenditure (Art. 3(6)). -/
  | expenditure
  deriving DecidableEq, Repr

/-- All data sets. -/
def allDataSets : List DataSet := [.enrolments, .entrants, .personnel, .graduates, .expenditure]

/-- The reference period of a data set for index t. -/
inductive RefPeriod where
  /-- School or academic year t/t+1 as defined nationally. -/
  | schoolYear (t : Nat)
  /-- Calendar year. -/
  | calendarYear (y : Nat)
  /-- Financial year as defined nationally. -/
  | financialYear (y : Nat)
  deriving DecidableEq, Repr

/-- Art. 3(1), 3(2), 3(6): admissible reference periods for index t. Graduates may be reported for
    school year t/t+1 or calendar year t+1; expenditure for financial year t. -/
def refPeriods (ds : DataSet) (t : Nat) : List RefPeriod :=
  match ds with
  | .enrolments | .entrants | .personnel => [.schoolYear t]
  | .graduates => [.schoolYear t, .calendarYear (t + 1)]
  | .expenditure => [.financialYear t]

/-- Art. 3: the transmission deadline for index t: 30 September of t+2 (enrolments, entrants,
    personnel), 30 November of t+2 (graduates, expenditure). -/
def deadline (ds : DataSet) (t : Nat) : Date :=
  match ds with
  | .enrolments | .entrants | .personnel => ⟨t + 2, 9, 30⟩
  | .graduates | .expenditure => ⟨t + 2, 11, 30⟩

/-- Art. 4(2): the quality report (with the ISCED mapping) for index t is due by 31 January
    of t+3. -/
def qualityReportDeadline (t : Nat) : Date := ⟨t + 3, 1, 31⟩

/-- Annex II: the Commission supplies the pre-filled quality report template three months before
    the deadline of Art. 4(2), i.e. by 31 October of t+2. -/
def templateDate (t : Nat) : Date := ⟨t + 2, 10, 31⟩

/-- Art. 3(1), (3), (6): the first reference index t is 2012 (school year 2012/2013, calendar year
    2013, financial year 2012). Credit-mobile graduates (Art. 3(4)): see `firstIndex`. -/
def firstIndexGeneral : Nat := 2012

/-- Art. 3(4): first reference for graduates with a credit mobility stay: 2015/2016 (or 2016). -/
def firstIndexCreditMobility : Nat := 2015

/-- Art. 3(5): definition of "country of origin" of mobile students and graduates. -/
inductive OriginDefinition where
  /-- National definition (before 2016). -/
  | national
  /-- Country where the upper secondary diploma was awarded, or best national estimate. -/
  | upperSecondaryDiploma
  deriving DecidableEq, Repr

/-- Art. 3(5): definition applicable to a transmission in year `y` (assumption: 2016 is the year
    of transmission). -/
def originDefinition (transmissionYear : Nat) : OriginDefinition :=
  if transmissionYear < 2016 then .national else .upperSecondaryDiploma

private theorem valid_d (y m d : Nat) (hy : 1 ≤ y) (hm1 : 1 ≤ m) (hm2 : m ≤ 12)
    (hd1 : 1 ≤ d) (hd2 : d ≤ daysInMonth y m) : (⟨y, m, d⟩ : Date).Valid :=
  ⟨hy, hm1, hm2, hd1, hd2⟩

private theorem dim_sep (y : Nat) : daysInMonth y 9 = 30 := by simp [daysInMonth]
private theorem dim_oct (y : Nat) : daysInMonth y 10 = 31 := by simp [daysInMonth]
private theorem dim_nov (y : Nat) : daysInMonth y 11 = 30 := by simp [daysInMonth]
private theorem dim_jan (y : Nat) : daysInMonth y 1 = 31 := by simp [daysInMonth]

/-- Every deadline is an existing date. -/
theorem deadline_valid (ds : DataSet) (t : Nat) : (deadline ds t).Valid := by
  cases ds <;> simp only [deadline] <;>
    first
    | exact valid_d _ _ _ (by omega) (by omega) (by omega) (by omega) (by simp [dim_sep])
    | exact valid_d _ _ _ (by omega) (by omega) (by omega) (by omega) (by simp [dim_nov])

theorem qualityReportDeadline_valid (t : Nat) : (qualityReportDeadline t).Valid :=
  valid_d _ _ _ (by omega) (by omega) (by omega) (by omega) (by simp [dim_jan])

theorem templateDate_valid (t : Nat) : (templateDate t).Valid :=
  valid_d _ _ _ (by omega) (by omega) (by omega) (by omega) (by simp [dim_oct])

/-- Comparing dates by their lexicographic key. -/
private theorem lt_of_key {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a.key < b.key) :
    a < b := Date.toDays_lt_of_key_lt ha hb h

/-- Every data deadline falls in year t+2: two years after the start of the reference period. -/
theorem deadline_year (ds : DataSet) (t : Nat) : (deadline ds t).year = t + 2 := by
  cases ds <;> rfl

/-- Deadlines move forward with the reference index: data for a later year are due later. -/
theorem deadline_strictMono (ds : DataSet) {t u : Nat} (h : t < u) :
    deadline ds t < deadline ds u := by
  apply lt_of_key (deadline_valid ds t) (deadline_valid ds u)
  cases ds <;> simp only [deadline, Date.key] <;> omega

/-- Enrolments, entrants and personnel are due two months before graduates and expenditure. -/
theorem enrolments_before_graduates (t : Nat) :
    deadline .enrolments t < deadline .graduates t := by
  apply lt_of_key (deadline_valid _ t) (deadline_valid _ t)
  simp only [deadline, Date.key]; omega

/-- Art. 4(2): the quality report is due after every data set of the same reference index. -/
theorem data_before_qualityReport (ds : DataSet) (t : Nat) :
    deadline ds t < qualityReportDeadline t := by
  apply lt_of_key (deadline_valid ds t) (qualityReportDeadline_valid t)
  cases ds <;> simp only [deadline, qualityReportDeadline, Date.key] <;> omega

/-- Annex II: the template comes exactly three months before the quality report deadline (in the
    sense of `Date.addMonths`). -/
theorem template_three_months (t : Nat) :
    (templateDate t).addMonths 3 = qualityReportDeadline t := by
  simp only [templateDate, qualityReportDeadline, Date.addMonths]
  have h1 : ((t + 2) * 12 + (10 - 1) + 3) / 12 = t + 3 := by omega
  have h2 : ((t + 2) * 12 + (10 - 1) + 3) % 12 + 1 = 1 := by omega
  rw [h1, h2, dim_jan]; rfl

/-- The template arrives after the September data deadline and before the November one. -/
theorem template_between (t : Nat) :
    deadline .enrolments t < templateDate t ∧ templateDate t < deadline .graduates t := by
  constructor
  · apply lt_of_key (deadline_valid _ t) (templateDate_valid t)
    simp only [deadline, templateDate, Date.key]; omega
  · apply lt_of_key (templateDate_valid t) (deadline_valid _ t)
    simp only [deadline, templateDate, Date.key]; omega

/-- Once the national definition is abandoned, it never comes back. -/
theorem origin_definition_monotone {y z : Nat} (h : y ≤ z)
    (hy : originDefinition y = .upperSecondaryDiploma) :
    originDefinition z = .upperSecondaryDiploma := by
  unfold originDefinition at *
  split at hy
  · cases hy
  · simp [show ¬ z < 2016 by omega]

/-! ## Regulation 912/2013, Art. 2 and Annex I: tables and breakdowns -/

/-- Breakdowns used in Annex I. -/
inductive Breakdown where
  | sex | age | ageGroup | institutionType | intensity | field | nuts2 | language
  | numberOfLanguages | countryOfOrigin | countryOfDestination | mobilityScheme | mobilityType
  | employmentStatus | source | transaction | nature | resourceCategory
  deriving DecidableEq, Repr

/-- A table of Annex I. -/
structure Table where
  name : String
  dataSet : DataSet
  /-- Lowest ISCED 2011 level covered. -/
  iscedFrom : Nat
  /-- Highest ISCED 2011 level covered. -/
  iscedTo : Nat
  breakdowns : List Breakdown
  /-- The whole table is optional. -/
  optional : Bool := false
  /-- A credit mobility table (first reference 2015/2016, Art. 3(4)). -/
  creditMobility : Bool := false
  deriving Repr

open Breakdown DataSet in
/-- The tables of Annex I, in order. Optional sub-breakdowns (ISCED 01, 2-digit ISCED 6 and 7,
    optional transaction types) are not listed; wholly optional tables are flagged. -/
def annexI : List Table := [
  -- Data on enrolments
  { name := "enrolments by institution and intensity", dataSet := enrolments, iscedFrom := 0,
    iscedTo := 8, breakdowns := [institutionType, intensity, sex] },
  { name := "enrolments by age", dataSet := enrolments, iscedFrom := 0, iscedTo := 8,
    breakdowns := [sex, age] },
  { name := "enrolments by field", dataSet := enrolments, iscedFrom := 3, iscedTo := 8,
    breakdowns := [field, sex] },
  { name := "enrolments in combined school and work-based programmes", dataSet := enrolments,
    iscedFrom := 3, iscedTo := 5, breakdowns := [institutionType, intensity, sex] },
  { name := "enrolments by region", dataSet := enrolments, iscedFrom := 0, iscedTo := 8,
    breakdowns := [nuts2, sex] },
  { name := "enrolments by region and age", dataSet := enrolments, iscedFrom := 0, iscedTo := 8,
    breakdowns := [nuts2, sex, age] },
  { name := "modern foreign language studied", dataSet := enrolments, iscedFrom := 1,
    iscedTo := 3, breakdowns := [language] },
  { name := "number of modern foreign languages studied", dataSet := enrolments, iscedFrom := 1,
    iscedTo := 3, breakdowns := [numberOfLanguages] },
  -- Data on entrants
  { name := "new entrants by age", dataSet := entrants, iscedFrom := 3, iscedTo := 8,
    breakdowns := [sex, age] },
  { name := "new entrants by field", dataSet := entrants, iscedFrom := 3, iscedTo := 8,
    breakdowns := [sex, field] },
  -- Data on student mobility
  { name := "mobile students enrolled by field", dataSet := enrolments, iscedFrom := 5,
    iscedTo := 8, breakdowns := [field, sex] },
  { name := "mobile students enrolled by origin", dataSet := enrolments, iscedFrom := 5,
    iscedTo := 8, breakdowns := [countryOfOrigin, sex] },
  { name := "degree mobile graduates by origin", dataSet := graduates, iscedFrom := 5,
    iscedTo := 8, breakdowns := [countryOfOrigin, sex] },
  { name := "credit mobile graduates (3 months or more) by scheme", dataSet := graduates,
    iscedFrom := 5, iscedTo := 8, breakdowns := [mobilityScheme], creditMobility := true },
  { name := "credit mobile graduates (3 months or more) by destination", dataSet := graduates,
    iscedFrom := 5, iscedTo := 8, breakdowns := [countryOfDestination], creditMobility := true },
  { name := "credit mobile graduates (under 3 months)", dataSet := graduates, iscedFrom := 5,
    iscedTo := 8, breakdowns := [countryOfDestination, mobilityType], optional := true,
    creditMobility := true },
  -- Data on graduates
  { name := "graduates by age", dataSet := graduates, iscedFrom := 3, iscedTo := 8,
    breakdowns := [sex, age] },
  { name := "graduates by field", dataSet := graduates, iscedFrom := 3, iscedTo := 8,
    breakdowns := [field, sex] },
  -- Data on personnel (teachers ISCED 0 to 4, academic staff ISCED 5 to 8 aggregated)
  { name := "teachers and academic staff by age group", dataSet := personnel, iscedFrom := 0,
    iscedTo := 8, breakdowns := [sex, ageGroup] },
  { name := "teachers and academic staff by employment status", dataSet := personnel,
    iscedFrom := 0, iscedTo := 8, breakdowns := [institutionType, employmentStatus, sex] },
  { name := "students adjusted to personnel", dataSet := personnel, iscedFrom := 0, iscedTo := 8,
    breakdowns := [institutionType, intensity] },
  { name := "school-level management personnel", dataSet := personnel, iscedFrom := 0,
    iscedTo := 3, breakdowns := [employmentStatus, sex], optional := true },
  -- Data on expenditure
  { name := "expenditure by source and transaction", dataSet := expenditure, iscedFrom := 0,
    iscedTo := 8, breakdowns := [source, transaction] },
  { name := "expenditure by nature and resource category", dataSet := expenditure,
    iscedFrom := 0, iscedTo := 8, breakdowns := [nature, resourceCategory] },
  { name := "students adjusted to expenditure", dataSet := expenditure, iscedFrom := 0,
    iscedTo := 8, breakdowns := [institutionType, intensity] }
]

/-- First reference index of a table. -/
def Table.firstIndex (tb : Table) : Nat :=
  if tb.creditMobility then firstIndexCreditMobility else firstIndexGeneral

/-- Whether a table must be transmitted for reference index t. -/
def Table.requiredFor (tb : Table) (t : Nat) : Bool := !tb.optional && tb.firstIndex ≤ t

/-- Tables required for reference index t. -/
def requiredTables (t : Nat) : List Table := annexI.filter (·.requiredFor t)

/-- Deadline of a table for reference index t. -/
def Table.deadline (tb : Table) (t : Nat) : Date := EuLaw.Statistics.Education.deadline tb.dataSet t

/-- Mobility tables (origin, destination, scheme) cover tertiary education only (ISCED 5 to 8). -/
def Table.isMobility (tb : Table) : Bool :=
  tb.creditMobility || tb.breakdowns.contains .countryOfOrigin

/-- Annex I: 25 tables, 23 mandatory. -/
theorem annexI_counts :
    annexI.length = 25 ∧ (annexI.filter (!·.optional)).length = 23 := by decide

/-- All mobility tables cover only ISCED 5 to 8. -/
theorem mobility_tertiary_only :
    annexI.all (fun tb => !tb.isMobility || (tb.iscedFrom == 5 && tb.iscedTo == 8)) = true := by
  decide

/-- Every table stays within ISCED 2011 levels 0 to 8. -/
theorem isced_bounds :
    annexI.all (fun tb => tb.iscedFrom ≤ tb.iscedTo && tb.iscedTo ≤ 8) = true := by decide

/-- Not every table is broken down by sex: the foreign language tables, the credit mobility
    tables, the adjusted student counts and the expenditure tables are not. -/
theorem sex_not_universal :
    (annexI.filter (fun tb => !tb.breakdowns.contains .sex)).length = 9 := by decide

/-- Credit mobility tables become required two indices later than the rest. -/
theorem creditMobility_later :
    (requiredTables 2012).length = 21 ∧ (requiredTables 2014).length = 21 ∧
    (requiredTables 2015).length = 23 := by decide

/-- Requirements only grow with the reference index. -/
theorem requiredFor_mono (tb : Table) {t u : Nat} (h : t ≤ u) (ht : tb.requiredFor t = true) :
    tb.requiredFor u = true := by
  simp only [Table.requiredFor, Bool.and_eq_true, Bool.not_eq_true', decide_eq_true_eq] at *
  exact ⟨ht.1, Nat.le_trans ht.2 h⟩

/-- Annex I (graduates with credit mobility): a stay counts in the mandatory tables when it lasts
    at least three months; shorter stays go only in the optional table. -/
def creditMobilityMandatory (months : Nat) : Bool := months ≥ 3

/-- Annex I footnote: regional data at NUTS 2, except Germany at NUTS 1 (the United Kingdom,
    also NUTS 1, has left the Union). -/
def nutsLevel : EuLaw.Institutions.MemberState → Nat
  | .germany => 1
  | _ => 2

/-! ## Decision 2013/472/EU: derogations (Art. 6(3)) -/

/-- A derogation: Member State, the table concerned, end date. -/
structure Derogation where
  state : EuLaw.Institutions.MemberState
  item : String
  ends : Date
  deriving Repr

open EuLaw.Institutions.MemberState in
/-- Annex to Decision 2013/472/EU. -/
def derogations2013 : List Derogation := [
  ⟨belgium, "new entrants by age (ISCED 5 at 1 digit)", ⟨2015, 12, 31⟩⟩,
  ⟨belgium, "new entrants by field (ISCED 5 at 1 digit)", ⟨2015, 12, 31⟩⟩,
  ⟨greece, "mobile students enrolled by field", ⟨2016, 12, 31⟩⟩,
  ⟨greece, "mobile students enrolled by origin", ⟨2016, 12, 31⟩⟩,
  ⟨greece, "degree mobile graduates by origin", ⟨2016, 12, 31⟩⟩,
  ⟨spain, "new entrants ISCED 3 by sex and age", ⟨2016, 12, 31⟩⟩,
  ⟨spain, "new entrants ISCED 3 vocational by field", ⟨2016, 12, 31⟩⟩,
  ⟨spain, "country of origin as upper secondary diploma", ⟨2016, 12, 31⟩⟩,
  ⟨spain, "expenditure ISCED 3-4 at 2 digits", ⟨2016, 12, 31⟩⟩,
  ⟨france, "new entrants ISCED 4 to 6 by sex and age", ⟨2016, 12, 31⟩⟩,
  ⟨france, "new entrants ISCED 4 to 6 by field", ⟨2016, 12, 31⟩⟩,
  ⟨france, "degree mobile graduates by origin", ⟨2016, 12, 31⟩⟩,
  ⟨france, "graduates ISCED 4 to 7 by sex and age", ⟨2016, 12, 31⟩⟩,
  ⟨italy, "credit mobile graduates ISCED 8 by scheme", ⟨2019, 12, 31⟩⟩,
  ⟨italy, "credit mobile graduates ISCED 8 by destination", ⟨2019, 12, 31⟩⟩,
  ⟨poland, "degree mobile graduates ISCED 6 to 8 by origin", ⟨2018, 12, 31⟩⟩,
  ⟨poland, "credit mobile graduates ISCED 6 to 8 by scheme", ⟨2018, 12, 31⟩⟩,
  ⟨poland, "credit mobile graduates ISCED 6 to 8 by destination", ⟨2018, 12, 31⟩⟩,
  ⟨portugal, "new entrants ISCED 3 by sex and age", ⟨2016, 12, 31⟩⟩,
  ⟨portugal, "new entrants ISCED 3 vocational by field", ⟨2016, 12, 31⟩⟩
]

/-- The derogations of a Member State still running on date `d` (end date included). -/
def activeDerogations (ms : EuLaw.Institutions.MemberState) (d : Date) : List Derogation :=
  derogations2013.filter fun g => g.state == ms && decide (d ≤ g.ends)

/-- Seven Member States had derogations; 20 items in all. -/
theorem derogations_count : derogations2013.length = 20 := by decide

/-- The last derogation (Italy, credit mobility at ISCED 8) ended on 31 December 2019. -/
theorem derogations_end_by_2019 :
    derogations2013.all (fun g => decide (g.ends ≤ (⟨2019, 12, 31⟩ : Date))) = true := by
  decide

/-- On 10 December 2026 no derogation from Regulation 912/2013 is running: the Decision is spent. -/
theorem no_derogation_2026 :
    derogations2013.all (fun g => decide (g.ends < (⟨2026, 12, 10⟩ : Date))) = true := by decide

/-! ## The 2016 Adult Education Survey (Regulation 1175/2014, Decision 2014/773) -/

/-- A national AES data collection period. -/
structure AesCollection where
  start : Date
  stop : Date
  /-- Months allowed for the micro-data after the end of collection. -/
  microDataMonths : Nat
  deriving Repr

/-- Art. 1 and 6(1) of Regulation 1175/2014: collection from 1 July 2016 to 31 March 2017,
    micro-data within six months. -/
def aesDefault : AesCollection := ⟨⟨2016, 7, 1⟩, ⟨2017, 3, 31⟩, 6⟩

/-- Art. 1 of Decision 2014/773/EU: Ireland collects in calendar year 2017; France and Finland
    from 1 January to 30 June 2017; Belgium and Malta have nine months for the micro-data. -/
def aesCollection : EuLaw.Institutions.MemberState → AesCollection
  | .ireland => ⟨⟨2017, 1, 1⟩, ⟨2017, 12, 31⟩, 6⟩
  | .france | .finland => ⟨⟨2017, 1, 1⟩, ⟨2017, 6, 30⟩, 6⟩
  | .belgium | .malta => { aesDefault with microDataMonths := 9 }
  | _ => aesDefault

/-- Art. 6(1) of Regulation 1175/2014: deadline for clean micro-data files (Reg. 1182/71 Art. 3,
    no public holidays given). -/
def aesMicroDataDeadline (ms : EuLaw.Institutions.MemberState) : Date :=
  let c := aesCollection ms
  Reg1182_71.periodEndDate [] c.stop (.months c.microDataMonths)

/-- Art. 6(2): the quality report is due three months after the actual delivery of micro-data. -/
def aesQualityReportDeadline (delivered : Date) : Date :=
  Reg1182_71.periodEndDate [] delivered (.months 3)

/-- Art. 2 of Regulation 1175/2014: ages 25 to 64 are mandatory; 18 to 24 and 65 to 69 optional. -/
def aesAgeMandatory (age : Nat) : Bool := 25 ≤ age && age ≤ 64
def aesAgeOptional (age : Nat) : Bool := (18 ≤ age && age ≤ 24) || (65 ≤ age && age ≤ 69)

/-- The mandatory and optional age ranges do not overlap. -/
theorem aes_ages_disjoint (age : Nat) : !(aesAgeMandatory age && aesAgeOptional age) = true := by
  simp only [aesAgeMandatory, aesAgeOptional]
  by_cases h1 : 25 ≤ age <;> by_cases h2 : age ≤ 64 <;> by_cases h3 : 18 ≤ age <;>
    by_cases h4 : age ≤ 24 <;> by_cases h5 : 65 ≤ age <;> by_cases h6 : age ≤ 69 <;>
    simp_all <;> omega

/-- Art. 23 of Regulation 2019/1700: obligations of 452/2008 for reference periods falling wholly
    or partly before 1 January 2021 continue. -/
def obligationContinues (refStart : Date) : Bool := decide (refStart < iessApplication)

/-! ## Regulation 452/2008: subject matter, definitions and entry into force (Arts. 1, 2, 8) -/

/-- Art. 1: the Regulation establishes a common framework for the systematic production of
    Community statistics in the field of education and lifelong learning. -/
inductive Field where
  | education | lifelongLearning | other
  deriving DecidableEq, Repr

/-- Art. 1: the fields within the framework. -/
def Field.inFramework : Field → Bool
  | .education | .lifelongLearning => true
  | .other => false

/-- Art. 2(d): the elements of "education", organised and sustained communication designed to
    bring about learning. -/
structure Activity where
  organised : Bool
  sustained : Bool
  communication : Bool
  designedToBringAboutLearning : Bool
  deriving DecidableEq, Repr

/-- Art. 2(d): "education". -/
def Activity.isEducation (a : Activity) : Bool :=
  a.organised && a.sustained && a.communication && a.designedToBringAboutLearning

/-- Art. 2(e): "lifelong learning" is all learning activity undertaken throughout life with the
    aim of improving knowledge, skills and competences within a personal, civic, social or
    employment-related perspective. `learning` marks a learning activity; the perspectives are
    alternatives ("and/or"). -/
structure LearningActivity where
  learning : Bool
  aimsToImproveKnowledgeSkillsCompetences : Bool
  personal : Bool
  civic : Bool
  social : Bool
  employmentRelated : Bool
  deriving DecidableEq, Repr

/-- Art. 2(e): "lifelong learning". -/
def LearningActivity.isLifelongLearning (a : LearningActivity) : Bool :=
  a.learning && a.aimsToImproveKnowledgeSkillsCompetences &&
    (a.personal || a.civic || a.social || a.employmentRelated)

/-- Art. 2(e): education in the sense of Art. 2(d) that aims at improving competences in some
    perspective is lifelong learning; informal learning outside education can be too. -/
theorem informal_learning_counts (a : LearningActivity) (h1 : a.learning = true)
    (h2 : a.aimsToImproveKnowledgeSkillsCompetences = true) (h3 : a.civic = true) :
    a.isLifelongLearning = true := by
  simp [LearningActivity.isLifelongLearning, h1, h2, h3]

/-- Art. 2(a) to (c), (f), (g): terms defined by reference. Points (a) to (c) refer to the first
    three indents of Art. 2 of Regulation 322/97, now read as references to Regulation 223/2009
    (Art. 27 of that Regulation). -/
inductive DefinedByReference where
  | communityStatistics | productionOfStatistics | nationalAuthorities
  deriving DecidableEq, Repr

/-- Art. 2(a) to (c): the act whose definition applies today. -/
def DefinedByReference.source : DefinedByReference → String
  | _ => "Regulation (EC) No 223/2009, Art. 2 (replacing Regulation (EC) No 322/97)"

/-- Art. 2(f): "micro-data" are individual statistical records. Art. 2(g): "confidential
    data" are data which allow only indirect identification of the statistical units. -/
structure StatRecord where
  individual : Bool
  directIdentification : Bool
  indirectIdentification : Bool
  deriving DecidableEq, Repr

/-- Art. 2(f). -/
def StatRecord.isMicroData (r : StatRecord) : Bool := r.individual

/-- Art. 2(g): only indirect identification. -/
def StatRecord.isConfidential (r : StatRecord) : Bool :=
  r.indirectIdentification && !r.directIdentification

/-- Art. 2(g) with Art. 5: confidential micro-data never allow direct identification, which is
    what Art. 5 requires of transmitted micro-data. -/
theorem confidential_not_direct (r : StatRecord) (h : r.isConfidential = true) :
    r.directIdentification = false := by
  simp [StatRecord.isConfidential] at h; exact h.2

/-- Art. 8: published in OJ L 145 of 4 June 2008; entry into force on the 20th day following
    publication. -/
def published452 : Date := ⟨2008, 6, 4⟩

/-- Art. 8: 24 June 2008. -/
def entryIntoForce452 : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published452 (some .twentiethDay)

theorem entryIntoForce452_eq : entryIntoForce452 = ⟨2008, 6, 24⟩ := by decide

/-! ## Regulation 912/2013: subject matter, repeal and entry into force (Arts. 1, 5, 6) -/

/-- Art. 1 of Regulation 912/2013: it implements Regulation 452/2008 for the collection,
    transmission and processing of data in Domain 1 (education and training systems) only. -/
def reg912Domain : Domain := .educationSystems

/-- Art. 6 of Regulation 912/2013: published in OJ L 252 of 24 September 2013, in force on
    the twentieth day following publication. -/
def published912 : Date := ⟨2013, 9, 24⟩

/-- Art. 6: 14 October 2013. -/
def entryIntoForce912 : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published912 (some .twentiethDay)

theorem entryIntoForce912_eq : entryIntoForce912 = ⟨2013, 10, 14⟩ := by decide

/-- Art. 5 of Regulation 912/2013: Regulation 88/2011, the earlier implementing rules for
    Domain 1, is repealed from the entry into force of 912/2013. -/
def reg88_2011InForce (d : Date) : Bool := decide (d < entryIntoForce912)

/-- Art. 5: the two implementing Regulations never apply on the same day. -/
theorem no_overlap_88_912 (d : Date) :
    !(reg88_2011InForce d && decide (entryIntoForce912 ≤ d)) = true := by
  unfold reg88_2011InForce
  generalize entryIntoForce912 = e
  show (!(decide (d.toDays < e.toDays) && decide (e.toDays ≤ d.toDays))) = true
  by_cases h : d.toDays < e.toDays
  · simp [h, Nat.not_le.mpr h]
  · simp [h]

end EuLaw.Statistics.Education
