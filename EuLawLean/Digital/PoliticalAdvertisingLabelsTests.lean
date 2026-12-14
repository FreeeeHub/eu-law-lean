import EuLawLean.Digital.PoliticalAdvertisingLabels

/-! Tests for Implementing Regulation (EU) 2025/1410 on political advertising labels. -/

namespace EuLaw.Digital.PoliticalAdvertisingLabels

open EuLaw.Time

-- Art. 1: Annexes and validity.
#guard labelAnnexes.length == 2
#guard noticeAnnexes.length == 3
#guard labelCompliant true == true
#guard noticeCompliant true == true
#guard labelValid true true true == true
#guard labelValid true false true == false
#guard accessible "print" == true

-- Art. 2: entry into force and application.
#guard entryDate ⟨2025, 7, 16⟩ == ⟨2025, 8, 5⟩
#guard applicationDate == ⟨2025, 10, 10⟩
#guard (entryDate ⟨2025, 7, 16⟩).toDays < applicationDate.toDays

end EuLaw.Digital.PoliticalAdvertisingLabels
