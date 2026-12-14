import EuLawLean.Trade.SwissAgreement1972

/-! Tests for Regulation (EEC) No 2840/72 on the EEC-Switzerland Agreement. -/

namespace EuLaw.Trade.SwissAgreement1972

open EuLaw.Time

-- Art. 1: the concluded texts.
#guard texts.length == 4
#guard texts.contains .liechtensteinAgreement == true

-- Art. 2: notification under Art. 36.
#guard notificationArticle == 36
#guard mayNotify true == true
#guard mayNotify false == false

-- Art. 3: the Joint Committee of Art. 29.
#guard jointCommitteeArticle == 29
#guard representationValid ⟨true, 1⟩ == true
#guard representationValid ⟨true, 0⟩ == false

-- Art. 4: fixed entry into force on 20 December 1972.
#guard inForce ⟨1972, 12, 19⟩ == false
#guard inForce ⟨1972, 12, 20⟩ == true
#guard inForceFrom.toDays < publication.toDays

end EuLaw.Trade.SwissAgreement1972
