import EuLawLean.Institutions.OfficialJournal

/-!
# The 2009 EU-SILC module on material deprivation: Regulation (EC) No 362/2008

Source: Council Regulation (EC) No 362/2008 of 14 April 2008 implementing Regulation (EC) No
1177/2003 concerning Community statistics on income and living conditions (EU-SILC) as regards
the 2009 list of target secondary variables on material deprivation, OJ L 112, 24.4.2008, p. 1,
ELI <http://data.europa.eu/eli/reg/2008/362/oj>, original text 32008R0362 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the list of target secondary variables, the variable codes and the definitions for the
  2009 module on material deprivation are those of the Annex.
* Art. 2: entry into force on the twentieth day following publication.
* Annex, point 1: the target variables relate to three types of unit. Housing, environment,
  financial stress and durables (except mobile phones) are asked at household level; mobile
  phone possession, basic needs, unmet needs and leisure and social activities (adult items) for
  each household member or selected respondent aged 16 and over; children's items for members
  under 16.

Assumptions: the variables themselves are data of the Annex, not modelled individually.
-/

namespace EuLaw.Statistics.MaterialDeprivationModule

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Units of the module (Annex, point 1) -/

/-- Annex, point 1: the three types of unit. -/
inductive Unit where
  /-- The household. -/
  | household
  /-- A household member aged 16 or over. -/
  | adult
  /-- A household member under 16. -/
  | child
  deriving DecidableEq, Repr

/-- Annex, point 1: the three units. -/
def units : List Unit := [.household, .adult, .child]

/-- Annex, point 1: three types of unit. -/
theorem unit_count : units.length = 3 := rfl

/-- Annex, point 1: an adult is a member aged 16 or over. -/
def isAdult (age : Nat) : Bool := decide (16 ≤ age)

/-- Annex, point 1: a child is a member under 16. -/
def isChild (age : Nat) : Bool := decide (age < 16)

/-- Annex, point 1: every member is an adult or a child. -/
theorem adult_or_child (age : Nat) : isAdult age = true ∨ isChild age = true := by
  unfold isAdult isChild
  by_cases h : 16 ≤ age
  · left
    exact decide_eq_true h
  · right
    exact decide_eq_true (by omega)

/-- Annex, point 1: 16 is an adult, not a child. -/
theorem sixteen_adult : isAdult 16 = true ∧ isChild 16 = false := by decide

/-- Annex, point 1: 15 is a child, not an adult. -/
theorem fifteen_child : isAdult 15 = false ∧ isChild 15 = true := by decide

/-! ## Household-level variables (Annex, point 1) -/

/-- Annex, point 1: the topics asked at household level. -/
def householdTopics : List String :=
  ["housing", "environment", "financial stress", "durables"]

/-- Annex, point 1: four topics at household level. -/
theorem household_count : householdTopics.length = 4 := rfl

/-- Annex, point 1: mobile phone possession is the exception, asked at individual level. -/
def mobilePhoneAtHousehold : Bool := false

/-- Annex, point 1: mobile phones are not asked at household level. -/
theorem mobile_phone_exception : mobilePhoneAtHousehold = false := rfl

/-! ## Individual-level variables (Annex, point 1) -/

/-- Annex, point 1: the adult items. -/
def adultItems : List String :=
  ["mobile phone", "basic needs", "unmet needs", "leisure and social activities"]

/-- Annex, point 1: four adult items, including mobile phones. -/
theorem adult_item_count : adultItems.length = 4 := rfl

/-- Annex, point 1: mobile phones belong to the adult items. -/
theorem mobile_phone_adult : "mobile phone" ∈ adultItems := by decide

/-- Annex, point 1: an adult item applies to an adult only. -/
def appliesToAdult (age : Nat) : Bool := isAdult age

/-- Annex, point 1: a child does not answer the adult items. -/
theorem child_not_adult_item : appliesToAdult 10 = false := by decide

/-! ## Data collection (Annex) -/

/-- Annex: a data collection mode is described, together with its reference period. -/
structure CollectionMode where
  /-- The mode's name. -/
  name : String
  /-- Whether the reference period is specified. -/
  referencePeriodSpecified : Bool

/-- Annex: a mode is valid only if its reference period is specified. -/
def modeValid (m : CollectionMode) : Bool := m.referencePeriodSpecified

/-- Annex: personal interview with a specified reference period is valid. -/
theorem interview_valid : modeValid ⟨"personal interview", true⟩ = true := rfl

/-- Annex: a mode without a reference period is not valid. -/
theorem no_mode_without_period : modeValid ⟨"any", false⟩ = false := rfl

/-! ## Entry into force (Art. 2) -/

/-- Art. 2: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 2: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

end EuLaw.Statistics.MaterialDeprivationModule
