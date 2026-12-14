import EuLawLean.Chemicals.SecondPrioritySubstances

/-! Tests for Commission Regulation (EC) No 2268/95 on the second priority list. -/

namespace EuLaw.Chemicals.SecondPrioritySubstances

open EuLaw.Time

-- Art. 1: the list and the responsible Member States.
#guard sampleEntries.length == 4
#guard listed "toluene" == true
#guard listed "chloroform" == true
#guard listed "ethanol" == false
#guard responsibleFor "toluene" == some "DK"
#guard responsibleFor "chloroform" == some "F"
#guard responsibleFor "ethanol" == none

-- Art. 2: entry into force.
#guard published == (⟨1995, 9, 28⟩ : Date)
#guard entryIntoForce == (⟨1995, 10, 18⟩ : Date)

end EuLaw.Chemicals.SecondPrioritySubstances
