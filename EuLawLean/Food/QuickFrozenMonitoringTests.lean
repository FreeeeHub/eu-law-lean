import EuLawLean.Food.QuickFrozenMonitoring

namespace EuLaw.Food.QuickFrozenMonitoringTests

open EuLaw.Food.QuickFrozenMonitoring
open EuLaw.Time

-- Arts. 4 and 5: general entry on 2 February 2005, rail from 1 January 2006.
#guard !directive92_1Repealed ⟨2005, 2, 1⟩
#guard directive92_1Repealed ⟨2005, 2, 2⟩
#guard required ⟨2005, 2, 2⟩ true (.transport false false) == some .recorder
#guard required ⟨2005, 12, 31⟩ true (.transport true false) == none
#guard required ⟨2006, 1, 1⟩ true (.transport true false) == some .recorder
#guard required ⟨2006, 1, 1⟩ true (.transport true true) == some (.visibleThermometer false)
#guard required ⟨2026, 12, 13⟩ false .warehouse == none

def oldRecorder : Instrument := ⟨⟨2005, 12, 31⟩, false, false, true⟩
def modernRecorder : Instrument := ⟨⟨2006, 1, 1⟩, true, true, false⟩

-- Art. 2(2): check installation and use at both ends of the grandfathering period.
#guard oldRecorder.usable ⟨2009, 12, 31⟩
#guard !oldRecorder.usable ⟨2010, 1, 1⟩
#guard !({ oldRecorder with installed := ⟨2006, 1, 1⟩ } : Instrument).usable ⟨2009, 12, 31⟩
#guard !({ oldRecorder with installedUnderPreAdoptionLaw := false } : Instrument).usable ⟨2006, 1, 1⟩
#guard modernRecorder.usable ⟨2026, 12, 13⟩
#guard !({ modernRecorder with conformityDocumentsKept := false } : Instrument).usable ⟨2026, 12, 13⟩

def storageLog : Recording :=
  { dated := some ⟨2026, 12, 1⟩, availableUntil := ⟨2027, 12, 1⟩ }
def store : Evidence :=
  { instrument := modernRecorder, suitableAirRecorder := true, frequentRegularAirReadings := true,
    recording := storageLog, easilyVisibleAirThermometer := false,
    clearMaximumLoadLine := false, returnAirMeasuredAtLine := false }

-- Art. 2(3): a dated entry, the full calendar year, and the longer product-specific period.
#guard assess ⟨2026, 12, 13⟩ true .warehouse store == some true
#guard assess ⟨2026, 12, 13⟩ true .warehouse
  { store with recording := { storageLog with availableUntil := ⟨2027, 11, 30⟩ } } == some false
#guard assess ⟨2026, 12, 13⟩ true .warehouse
  { store with recording := { storageLog with productSpecificEnd := some ⟨2028, 6, 1⟩ } } == some false
#guard assess ⟨2026, 12, 13⟩ true .warehouse
  { store with recording := { storageLog with dated := none } } == some false
#guard retentionEnd ⟨2024, 2, 29⟩ none == ⟨2025, 2, 28⟩

def openFreezer : Evidence :=
  { store with
    suitableAirRecorder := false
    frequentRegularAirReadings := false
    easilyVisibleAirThermometer := true
    clearMaximumLoadLine := true
    returnAirMeasuredAtLine := true }

-- Art. 3(1): an open retail cabinet has two additional requirements. The ordinary recording
-- route is unnecessary for local distribution or for closed retail cabinets.
#guard assess ⟨2026, 12, 13⟩ true (.retailDisplay true) openFreezer == some true
#guard assess ⟨2026, 12, 13⟩ true (.retailDisplay true)
  { openFreezer with returnAirMeasuredAtLine := false } == some false
#guard assess ⟨2026, 12, 13⟩ true (.retailDisplay true)
  { openFreezer with clearMaximumLoadLine := false } == some false
#guard assess ⟨2026, 12, 13⟩ true (.retailDisplay false)
  { openFreezer with clearMaximumLoadLine := false, returnAirMeasuredAtLine := false } == some true
#guard assess ⟨2026, 12, 13⟩ true (.transport false true)
  { openFreezer with easilyVisibleAirThermometer := false } == some false

-- Art. 3(2): the authority has discretion for retail stock stores strictly below 10 m³.
#guard assess ⟨2026, 12, 13⟩ true (.retailStock 9.9999 true) openFreezer == some true
#guard assess ⟨2026, 12, 13⟩ true (.retailStock 9.9999 false) openFreezer == some false
#guard assess ⟨2026, 12, 13⟩ true (.retailStock 10 true) openFreezer == some false

end EuLaw.Food.QuickFrozenMonitoringTests
