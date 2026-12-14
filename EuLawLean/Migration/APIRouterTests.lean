import EuLawLean.Migration.APIRouter

/-! Tests for Regulation (EU) 2025/12 on advance passenger information. -/

namespace EuLaw.Migration.APIRouter

open EuLaw.Time

-- Arts. 1 and 2: scope and stages.
#guard inScope true true == true
#guard inScope true false == false
#guard inScope false true == false
#guard stages.length == 3

-- Art. 4: data categories.
#guard passengerData.length == 8
#guard passengerData.contains .pnrRecordLocator == true
#guard flightInformation.length == 9
#guard flightInformation.contains .arrivalTime == true
#guard transferringCarrier true true == true
#guard transferringCarrier false true == true
#guard transferringCarrier true false == false

-- Art. 8: retention.
#guard retentionHours == 48
#guard extensionHours == 48
#guard mayRetain 24 false == true
#guard mayRetain 48 true == true
#guard mayRetain 72 false == false
#guard mayRetain 72 true == true
#guard mayRetain 96 true == true
#guard mayRetain 97 true == false

-- Art. 46: entry into force and application.
#guard published == (⟨2025, 1, 8⟩ : Date)
#guard entryIntoForce == (⟨2025, 1, 28⟩ : Date)
#guard applicationDate ⟨2025, 7, 1⟩ == (⟨2027, 7, 1⟩ : Date)

end EuLaw.Migration.APIRouter
