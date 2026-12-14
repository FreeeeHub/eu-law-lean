import EuLawLean.Economy.ExclusionDatabase

/-! Tests for Commission Regulation (EC, Euratom) No 1302/2008 on the central exclusion
database. -/

namespace EuLaw.Economy.ExclusionDatabase

open EuLaw.Time

-- Art. 3: warning data.
#guard warningData.length == 3
#guard warningData.contains .groundsAndDuration == true

-- Art. 10: registration durations.
#guard registrationMonths .provisional == 3
#guard registrationMonths .provisionalRenewed == 6
#guard registrationMonths .provisionalExceptional == 9
#guard registrationMonths .article93aOrD == 60
#guard registrationMonths .article94 == 6

-- Art. 11: removal.
#guard removed 3 3 == true
#guard removed 2 3 == false
#guard removed 60 60 == true
#guard earlyRemovalRequested true false == true
#guard earlyRemovalRequested false true == true
#guard earlyRemovalRequested false false == false

-- Art. 15: entry into force.
#guard published == (⟨2008, 12, 20⟩ : Date)
#guard entryIntoForce == published
#guard applicationDate == (⟨2009, 1, 1⟩ : Date)

end EuLaw.Economy.ExclusionDatabase
