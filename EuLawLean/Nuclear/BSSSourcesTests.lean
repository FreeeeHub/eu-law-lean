import EuLawLean.Nuclear.BSSSources

/-!
# Control of radioactive sources (Arts. 85 to 91 of Directive 2013/59/Euratom): tests
-/

namespace EuLaw.Nuclear.BSSSourcesTests

open EuLaw.Nuclear.BSS.Sources

-- A significant spill in a nuclear medicine department is notified (Art. 85(3)); a minor one
-- is not.
#guard mustNotify .unsealed (.spill true)
#guard !mustNotify .unsealed (.spill false)
-- A leaking Ir-192 radiography HASS is notified even if the leak is small (Annex XV(d)).
#guard mustNotify .hass (.leakage false)
#guard !mustNotify .sealedSource (.leakage false)
#guard mustNotify .sealedSource (.leakage true)

-- Discharge appears only in the records of unsealed sources (Arts. 85(2), 86(2)).
#guard (requiredRecordItems .unsealed).contains .discharge
#guard !(requiredRecordItems .sealedSource).contains .discharge
#guard transferReported .hass false && !transferReported .sealedSource false

-- Authorisation needs both arrangements and financial security (Art. 87).
#guard mayAuthorise ⟨true, true⟩
#guard !mayAuthorise ⟨true, false⟩
#guard !mayAuthorise ⟨false, true⟩

-- A licence silent on disused sources is incomplete (Art. 88(g)).
#guard licenceComplete licenceItems
#guard !licenceComplete (licenceItems.erase .disusedSources)

-- Records (Art. 89) and register (Art. 90).
#guard withoutUndueDelay .recordCreated && !withoutUndueDelay .periodicInterval
#guard mustNameRecipient .closedAfterTransfer && !mustNameRecipient .closedNoSourcesLeft
#guard registeredActivity ⟨none, none, some 7⟩ == some 7
#guard registeredActivity ⟨some 9, some 8, some 7⟩ == some 9
#guard registeredActivity ⟨none, none, none⟩ == none

-- Holder duties (Art. 91): one missing duty is enough.
#guard holderCompliant ⟨true, true, true, true, true, true, true, true⟩
#guard !holderCompliant ⟨true, true, true, true, true, false, true, true⟩
#guard destinationAllowed .supplier false && destinationAllowed .other true

end EuLaw.Nuclear.BSSSourcesTests
