import EuLawLean.Migration.CountryGroups

/-! Tests for Regulation (EU) No 351/2010 on groups of countries in migration statistics. -/

namespace EuLaw.Migration.CountryGroups

open EuLaw.Time

-- Art. 2: native-born and foreign-born.
#guard nativeBorn true == true
#guard foreignBorn false == true
#guard foreignBorn true == false

-- Art. 2: previous and next usual residence.
#guard reverse ⟨"A", "B"⟩ == ⟨"B", "A"⟩

-- Annex 1.1: allocation of multiple citizenship.
#guard allocate true true true == some .reportingCountry
#guard allocate false true true == some .otherMemberState
#guard allocate false false true == some .thirdCountry
#guard allocate false false false == none

-- Art. 3: Annex structure.
#guard groupLevels.length == 2
#guard appliesTo "citizenship" == true

end EuLaw.Migration.CountryGroups
