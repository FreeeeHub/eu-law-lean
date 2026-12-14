import EuLawLean.Statistics.DemographicDataDelivery

/-! Tests for Implementing Regulation (EU) No 205/2014 on demographic statistics. -/

namespace EuLaw.Statistics.DemographicDataDelivery

open EuLaw.Time

-- Art. 4: deadlines.
#guard provisionalMonths == 6
#guard fullMonths == 12
#guard (⟨2026, 6, 30⟩ : Date).toDays < (⟨2026, 12, 31⟩ : Date).toDays
#guard monthlyDeadline 2025 == ⟨2025, 11, 30⟩
#guard coveredMonths 5 == false
#guard coveredMonths 6 == true

-- Art. 5: revisions.
#guard revisionWeekDays == 7
#guard announcedBeforeRelease ⟨2026, 1, 1⟩ ⟨2026, 1, 8⟩ == true
#guard announcedBeforeRelease ⟨2026, 1, 2⟩ ⟨2026, 1, 8⟩ == false
#guard sentAfterRelease ⟨2026, 1, 8⟩ ⟨2026, 1, 15⟩ == true
#guard sentAfterRelease ⟨2026, 1, 8⟩ ⟨2026, 1, 16⟩ == false
#guard consistent true true == true
#guard consistent true false == false

-- Arts. 2 and 3: definitions and Annexes.
#guard completedYears 2000 2026 == 26
#guard countryOfBirth ⟨some "FR", some "DE"⟩ == some "FR"
#guard countryOfBirth ⟨none, some "DE"⟩ == some "DE"
#guard countryOfBirth ⟨none, none⟩ == none
#guard annexes.length == 2

end EuLaw.Statistics.DemographicDataDelivery
