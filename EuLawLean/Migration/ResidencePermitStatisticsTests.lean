import EuLawLean.Migration.ResidencePermitStatistics

/-! Tests for Regulation (EU) No 216/2010 on residence-permit reasons in migration statistics. -/

namespace EuLaw.Migration.ResidencePermitStatistics

open EuLaw.Time

-- Art. 1: the Annex categories.
#guard familyCategories.length == 6
#guard educationCategories.length == 2
#guard remuneratedCategories.length == 4
#guard otherCategories.length == 3
#guard allCategories.length == 15
#guard allCategories.contains "researcher" == true
#guard permitted "student" == true
#guard permitted "holiday" == false

-- Art. 2: entry into force.
#guard entryDate ⟨2010, 3, 16⟩ == ⟨2010, 4, 5⟩

end EuLaw.Migration.ResidencePermitStatistics
