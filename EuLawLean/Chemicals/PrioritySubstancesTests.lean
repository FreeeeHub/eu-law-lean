import EuLawLean.Chemicals.PrioritySubstances

/-! Tests for Commission Regulation (EC) No 1179/94 on the first priority list. -/

namespace EuLaw.Chemicals.PrioritySubstances

open EuLaw.Time

-- Art. 1: the list and the responsible Member States.
#guard sampleEntries.length == 4
#guard listed "benzene" == true
#guard listed "naphthalene" == true
#guard listed "ethanol" == false
#guard responsibleFor "benzene" == some "D"
#guard responsibleFor "trichloroethylene" == some "UK"
#guard responsibleFor "ethanol" == none

-- Art. 2: entry into force.
#guard published == (⟨1994, 5, 26⟩ : Date)
#guard entryIntoForce == (⟨1994, 6, 15⟩ : Date)

end EuLaw.Chemicals.PrioritySubstances
