import EuLawLean.Time.Calendar

/-!
# Census technical specifications for 2021: Commission Implementing Regulation (EU) 2017/543

Source: Commission Implementing Regulation (EU) 2017/543 of 22 March 2017 laying down rules for
the application of Regulation (EC) No 763/2008 on population and housing censuses as regards the
technical specifications of the topics and of their breakdowns, OJ L 78, 23.3.2017, p. 13, ELI
<http://data.europa.eu/eli/reg_impl/2017/543/oj>, original text 32017R0543 (never consolidated),
retrieved from CELLAR.

This is the 2021 successor of Regulation 1201/2009 (2011 census).

Checked figures and rules:
* Art. 1: the technical specifications of the Annex apply to the data for the reference year
  2021.
* Annex, place of usual residence: (a) the residence where the majority of the year is spent,
  but weekly commuters keep the family home; (b) primary and secondary school pupils keep the
  family home regardless of how often they return; (c) tertiary students use the term-time
  address, with the family home exceptionally possible where the place of education is in the
  country; (d) an institution is the residence of residents who have spent or will spend
  12 months or more there; (e) military service and barracks follow the place of daily rest;
  (f) homeless persons use the place of enumeration.
* Annex: breakdowns with the highest, medium, lowest and national levels, marked H, M, L and N.
* Art. 2: entry into force on the twentieth day following publication (OJ, 23 March 2017, so
  12 April 2017).

Assumptions:
- The person's situation is one of the enumerated categories.
- The duration of stay in an institution is an input in months.

Not modelled: the technical specifications of the other census topics and their breakdowns.
-/

namespace EuLaw.Statistics.CensusTopics2021

open EuLaw.Time

/-! ## Usual residence (Annex) -/

/-- The situations listed in the Annex for usual residence. -/
inductive PersonSituation where
  | multipleResidences
  | weeklyCommuter
  | schoolPupil
  | tertiaryStudent
  | institutionResident
  | military
  | homeless
  deriving DecidableEq, Repr

/-- The place of usual residence chosen by the Annex. -/
inductive ResidenceChoice where
  | majorityResidence
  | familyHome
  | termTimeAddress
  | institution
  | dailyRestPlace
  | placeOfEnumeration
  deriving DecidableEq, Repr

/-- Annex, points (a) to (f): the usual residence for each situation. -/
def usualResidence : PersonSituation → ResidenceChoice
  | .multipleResidences => .majorityResidence
  | .weeklyCommuter => .familyHome
  | .schoolPupil => .familyHome
  | .tertiaryStudent => .termTimeAddress
  | .institutionResident => .institution
  | .military => .dailyRestPlace
  | .homeless => .placeOfEnumeration

/-- Annex (a): the weekly commuter keeps the family home. -/
theorem weekly_commuter : usualResidence .weeklyCommuter = .familyHome := rfl

/-- Annex (a): several residences, the majority one. -/
theorem multiple_residences :
    usualResidence .multipleResidences = .majorityResidence := rfl

/-- Annex (b): a school pupil keeps the family home. -/
theorem school_pupil : usualResidence .schoolPupil = .familyHome := rfl

/-- Annex (c): a tertiary student uses the term-time address. -/
theorem tertiary_student : usualResidence .tertiaryStudent = .termTimeAddress := rfl

/-- Annex (d): an institution counts after at least 12 months. -/
def institutionCounts (months : Nat) : Bool :=
  decide (12 ≤ months)

/-- Annex (d): 11 months do not suffice. -/
theorem institution_11 : institutionCounts 11 = false := by decide

/-- Annex (d): 12 months suffice. -/
theorem institution_12 : institutionCounts 12 = true := by decide

/-- Annex (f): a homeless person's residence is the place of enumeration. -/
theorem homeless_enumeration : usualResidence .homeless = .placeOfEnumeration := rfl

/-! ## Breakdown levels (Annex) -/

/-- The levels of detail, including the national level of the 2021 specifications. -/
inductive BreakdownLevel where
  | high
  | medium
  | low
  | national
  deriving DecidableEq, Repr

/-- Annex: the four levels H, M, L and N. -/
def breakdownLevels : List BreakdownLevel := [.high, .medium, .low, .national]

/-- Annex: four levels. -/
theorem breakdownLevels_length : breakdownLevels.length = 4 := rfl

/-! ## Entry into force (Art. 2) -/

/-- OJ publication on 23 March 2017. -/
def published : Date := ⟨2017, 3, 23⟩

/-- Art. 2: the twentieth day following publication. -/
def entryIntoForce : Date := published.addDays 20

/-- Art. 2: 12 April 2017. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2017, 4, 12⟩ := by decide

/-- Art. 1: the 2021 reference year, after entry into force. -/
def referenceYearStart : Date := ⟨2021, 1, 1⟩

/-- The reference year starts after entry into force. -/
theorem reference_after_entry : entryIntoForce < referenceYearStart := by decide

end EuLaw.Statistics.CensusTopics2021
