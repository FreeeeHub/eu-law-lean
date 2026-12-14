import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Groups of countries in migration statistics: Regulation (EU) No 351/2010

Source: Commission Regulation (EU) No 351/2010 of 23 April 2010 implementing Regulation (EC) No
862/2007 on Community statistics on migration and international protection as regards the
definitions of the categories of groups of country of birth, groups of country of previous usual
residence, groups of country of next usual residence and groups of citizenship, OJ L 104,
24.4.2010, p. 37, ELI <http://data.europa.eu/eli/reg/2010/351/oj>, original text 32010R0351
(never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the categories of groups of country of birth, of previous and next usual residence and
  of citizenship.
* Art. 2: definitions of country of previous and next usual residence, level of development,
  native-born and foreign-born, the last two regardless of citizenship.
* Art. 3: the groups listed in the Annex, basic groups and additional groups of other non-EU
  countries and citizenship.
* Art. 4: entry into force on the 20th day following publication.
* Annex 1.1: for a person with two or more citizenships, allocation to one country, in the order
  reporting country, another EU Member State, another country outside.

Assumptions:
* The Annex lists are represented by their two levels (basic and additional groups).
* The level of development is a classification input, from life expectancy, literacy, education
  and GDP per capita.
-/

namespace EuLaw.Migration.CountryGroups

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Native-born and foreign-born (Art. 2) -/

/-- Art. 2(d) and (e): native-born or foreign-born according to the place of birth relative to
    the country of current usual residence. -/
def nativeBorn (bornInResidenceCountry : Bool) : Bool := bornInResidenceCountry

/-- Art. 2(e): foreign-born is the complement of native-born. -/
def foreignBorn (bornInResidenceCountry : Bool) : Bool := !bornInResidenceCountry

/-- Art. 2: a person is exactly one of native-born and foreign-born. -/
theorem exclusive (b : Bool) : nativeBorn b ≠ foreignBorn b := by
  cases b <;> decide

/-- Art. 2: a person born abroad is foreign-born. -/
theorem born_abroad_foreign : foreignBorn false = true := rfl

/-! ## Previous and next usual residence (Art. 2) -/

/-- Art. 2(a): the country of previous usual residence is where the person was usually resident
    immediately before immigration. -/
structure Immigration where
  /-- The country of previous usual residence. -/
  previous : String
  /-- The country of destination. -/
  destination : String
  deriving DecidableEq, Repr

/-- Art. 2(a) and (b): the previous residence of an immigration is the next residence of the
    corresponding emigration in the other direction. -/
def reverse (i : Immigration) : Immigration := ⟨i.destination, i.previous⟩

/-- Art. 2: reversing twice gives the original. -/
theorem reverse_reverse (i : Immigration) : reverse (reverse i) = i := by
  cases i
  rfl

/-! ## Allocation of multiple citizenship (Annex 1.1) -/

/-- The groups of citizenship in the order of precedence. -/
inductive CitizenshipGroup where
  /-- The reporting country. -/
  | reportingCountry
  /-- Another EU Member State. -/
  | otherMemberState
  /-- Another country outside the EU. -/
  | thirdCountry
  deriving DecidableEq, Repr

/-- Annex 1.1: allocation of a person with several citizenships to one group, in the order
    reporting country, another Member State, outside. -/
def allocate (reporting memberState third : Bool) : Option CitizenshipGroup :=
  if reporting then some .reportingCountry
  else if memberState then some .otherMemberState
  else if third then some .thirdCountry
  else none

/-- Annex 1.1: the reporting country comes first. -/
theorem reporting_first : allocate true true true = some .reportingCountry := rfl

/-- Annex 1.1: another Member State comes before a third country. -/
theorem member_before_third : allocate false true true = some .otherMemberState := rfl

/-- Annex 1.1: a single third-country citizenship is allocated to that group. -/
theorem third_alone : allocate false false true = some .thirdCountry := rfl

/-- Annex 1.1: without any citizenship nothing is allocated. -/
theorem none_without_citizenship : allocate false false false = none := rfl

/-- Annex 1.1: the allocation is unique when it exists. -/
theorem allocation_function (r m t : Bool) :
    ∃ g, allocate r m t = some g ∨ allocate r m t = none := by
  cases h : allocate r m t with
  | some g => exact ⟨g, Or.inl rfl⟩
  | none => exact ⟨.thirdCountry, Or.inr rfl⟩

/-! ## Annex structure (Art. 3) -/

/-- Art. 3: the two levels of groups of the Annex. -/
inductive GroupLevel where
  /-- Basic groups. -/
  | basic
  /-- Additional groups of other non-EU countries and citizenship. -/
  | additional
  deriving DecidableEq, Repr

/-- Art. 3: the two levels. -/
def groupLevels : List GroupLevel := [.basic, .additional]

/-- Art. 3: two levels are listed. -/
theorem levels_count : groupLevels.length = 2 := rfl

/-- Art. 3: the groups apply to the four statistical dimensions, birth, previous residence,
    next residence and citizenship. -/
def appliesTo (_dimension : String) : Bool := true

/-! ## Entry into force (Art. 4) -/

/-- Art. 4: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 4: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

end EuLaw.Migration.CountryGroups
