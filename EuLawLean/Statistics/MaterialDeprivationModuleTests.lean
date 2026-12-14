import EuLawLean.Statistics.MaterialDeprivationModule

/-! Tests for Regulation (EC) No 362/2008 on the 2009 material deprivation module. -/

namespace EuLaw.Statistics.MaterialDeprivationModule

open EuLaw.Time

-- Annex, point 1: units and ages.
#guard units.length == 3
#guard isAdult 16 == true
#guard isChild 16 == false
#guard isAdult 15 == false
#guard isChild 15 == true

-- Annex, point 1: household and individual variables.
#guard householdTopics.length == 4
#guard mobilePhoneAtHousehold == false
#guard adultItems.length == 4
#guard adultItems.contains "mobile phone" == true
#guard appliesToAdult 10 == false

-- Annex: collection modes.
#guard modeValid ⟨"personal interview", true⟩ == true
#guard modeValid ⟨"any", false⟩ == false

end EuLaw.Statistics.MaterialDeprivationModule
