import EuLawLean.Customs.ClassificationVehicles

/-! Tests for Commission Regulation (EC) No 718/2009 on tariff classification. -/

namespace EuLaw.Customs.ClassificationVehicles

open EuLaw.Time

-- Art. 1 and Annex: the two classifications.
#guard classifications.length == 2
#guard classifications.all (fun c => c.cnCode == "8703 10 18") == true
#guard heading8713Eligible false == false
#guard codeFor "Four-wheeled electric vehicle" == some "8703 10 18"
#guard codeFor "Three-wheeled electric vehicle" == some "8703 10 18"
#guard codeFor "Bicycle" == none

-- Art. 2: binding tariff information for three months.
#guard btiTransitionMonths == 3
#guard btiInvocable true 2 false == true
#guard btiInvocable true 3 false == false
#guard btiInvocable true 12 true == true
#guard btiInvocable false 12 false == true

-- Art. 3: entry into force.
#guard published == (⟨2009, 8, 7⟩ : Date)
#guard entryIntoForce == (⟨2009, 8, 27⟩ : Date)

end EuLaw.Customs.ClassificationVehicles
