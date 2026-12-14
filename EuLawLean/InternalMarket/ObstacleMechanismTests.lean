import EuLawLean.InternalMarket.ObstacleMechanism

/-! Tests for Regulation (EC) No 2679/98 on the obstacle mechanism. -/

namespace EuLaw.InternalMarket.ObstacleMechanism

open EuLaw.Time

-- Art. 1: the obstacle definition.
#guard isObstacle ⟨true, true, true, false⟩ == true
#guard isObstacle ⟨true, true, false, true⟩ == true
#guard isObstacle ⟨true, true, false, false⟩ == false
#guard isObstacle ⟨false, true, true, true⟩ == false

-- Art. 2: fundamental rights.
#guard affectsRights ⟨true, true, true, true⟩ == false
#guard strikePreserved == true

-- Art. 3: information.
#guard transmits true == true
#guard commissionRelays true == true
#guard responds true == true

-- Art. 4: measures.
#guard lawfulMeasure true true == true
#guard lawfulMeasure true false == false
#guard informsCommission "closure" == true

-- Arts. 5 and 5a.
#guard commissionRequest true true == true
#guard periodDays true < periodDays false
#guard mayPublish true == true
#guard appliesInEmergency true true == false
#guard appliesInEmergency false true == true
#guard earlierObligationsUnaffected true == true

end EuLaw.InternalMarket.ObstacleMechanism
