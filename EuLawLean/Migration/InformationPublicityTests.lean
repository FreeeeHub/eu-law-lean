import EuLawLean.Migration.InformationPublicity

/-! Tests for Commission Implementing Regulation (EU) No 1049/2014. -/

namespace EuLaw.Migration.InformationPublicity

open EuLaw.Time

-- Art. 1: the three elements.
#guard elements.length == 3
#guard required false .emblemAndUnionReference == true
#guard required false .fundReference == true
#guard required false .addedValueStatement == true
#guard required true .emblemAndUnionReference == false
#guard required true .fundReference == true
#guard required true .addedValueStatement == false

-- Art. 2: entry into force.
#guard published == (⟨2014, 10, 7⟩ : Date)
#guard entryIntoForce == (⟨2014, 10, 8⟩ : Date)

end EuLaw.Migration.InformationPublicity
