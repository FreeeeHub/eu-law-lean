import EuLawLean.Time.Calendar

/-!
# Technical specifications for population and housing censuses: Commission Regulation (EC) No 1201/2009

Source: Commission Regulation (EC) No 1201/2009 of 30 November 2009 implementing Regulation (EC)
No 763/2008 on population and housing censuses as regards the technical specifications of the
topics and of their breakdowns, OJ L 329, 15.12.2009, p. 29, ELI
<http://data.europa.eu/eli/reg/2009/1201/oj>, original text 32009R1201 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the technical specifications of the Annex apply to the data for the reference year
  2011.
* Annex, place of usual residence: (a) the residence where the majority of the year is spent,
  but weekly commuters keep the family home; (b) school pupils keep the family home;
  (c) tertiary students use the term-time address, with the family home exceptionally possible
  where the place of education is in the country; (d) an institution is the residence of
  residents who have spent or will spend 12 months or more there; (e) for military service and
  barracks, the rule of the place of daily rest; (f) for homeless persons, the place of
  enumeration.
* Annex: breakdowns with the highest, medium or lowest level of detail, marked H, M and L.
* Art. 2: entry into force on the twentieth day following publication (OJ, 15 December 2009, so
  4 January 2010).

Assumptions:
- The person's situation is one of the enumerated categories.
- The duration of stay in an institution is an input in months.

Not modelled: the technical specifications of the other census topics and their breakdowns.
-/

namespace EuLaw.Statistics.CensusTopics

open EuLaw.Time

/-! ## Usual residence (Annex) -/

/-- The situations listed in the Annex for usual residence. -/
inductive PersonSituation where
  /-- Spends the year in more than one residence. -/
  | multipleResidences
  /-- Works away during the week and returns at weekends. -/
  | weeklyCommuter
  /-- Primary or secondary school pupil. -/
  | schoolPupil
  /-- Tertiary student away from home. -/
  | tertiaryStudent
  /-- Resident of an institution. -/
  | institutionResident
  /-- Military service or barracks resident. -/
  | military
  /-- Homeless or roofless person. -/
  | homeless
  deriving DecidableEq, Repr

/-- The place of usual residence chosen by the Annex. -/
inductive ResidenceChoice where
  /-- Where most of the year is spent. -/
  | majorityResidence
  /-- The family home. -/
  | familyHome
  /-- The term-time address. -/
  | termTimeAddress
  /-- The institution. -/
  | institution
  /-- The place of the daily period of rest. -/
  | dailyRestPlace
  /-- The place of enumeration. -/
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

/-- Annex (a): a person with several residences uses the majority one. -/
theorem multiple_residences :
    usualResidence .multipleResidences = .majorityResidence := rfl

/-- Annex (b): a school pupil keeps the family home. -/
theorem school_pupil : usualResidence .schoolPupil = .familyHome := rfl

/-- Annex (c): a tertiary student uses the term-time address. -/
theorem tertiary_student : usualResidence .tertiaryStudent = .termTimeAddress := rfl

/-- Annex (d): an institution is the usual residence after at least 12 months. -/
def institutionCounts (months : Nat) : Bool :=
  decide (12 ≤ months)

/-- Annex (d): 11 months in an institution do not suffice. -/
theorem institution_11 : institutionCounts 11 = false := by decide

/-- Annex (d): 12 months suffice. -/
theorem institution_12 : institutionCounts 12 = true := by decide

/-- Annex (f): a homeless person's usual residence is the place of enumeration. -/
theorem homeless_enumeration :
    usualResidence .homeless = .placeOfEnumeration := rfl

/-! ## Breakdown levels (Annex) -/

/-- The levels of detail of a breakdown. -/
inductive BreakdownLevel where
  /-- H: the highest level of detail. -/
  | high
  /-- M: a medium level. -/
  | medium
  /-- L: the lowest level. -/
  | low
  deriving DecidableEq, Repr

/-- Annex: the three levels, from the most to the least detailed. -/
def breakdownLevels : List BreakdownLevel := [.high, .medium, .low]

/-- Annex: three levels. -/
theorem breakdownLevels_length : breakdownLevels.length = 3 := rfl

/-! ## Entry into force (Art. 2) -/

/-- OJ publication on 15 December 2009. -/
def published : Date := ⟨2009, 12, 15⟩

/-- Art. 2: the twentieth day following publication. -/
def entryIntoForce : Date := published.addDays 20

/-- Art. 2: 4 January 2010. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2010, 1, 4⟩ := by decide

/-- Art. 1: the specifications concern the 2011 reference year, after entry into force. -/
def referenceYearStart : Date := ⟨2011, 1, 1⟩

/-- The reference year starts after entry into force. -/
theorem reference_after_entry : entryIntoForce < referenceYearStart := by decide

end EuLaw.Statistics.CensusTopics
