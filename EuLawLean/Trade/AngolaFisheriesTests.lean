import EuLawLean.Trade.AngolaFisheries

/-! Tests for Regulation (EEC) No 3620/87 on fishing off Angola. -/

namespace EuLaw.Trade.AngolaFisheries

open EuLaw.Time

-- Art. 1: approval.
#guard agreementApproved == true
#guard textAttached == true

-- Art. 2: signature.
#guard maySign true == true
#guard maySign false == false

-- Art. 3: entry into force on the day of publication.
#guard entryOnPublication ⟨1987, 12, 3⟩ == ⟨1987, 12, 3⟩
#guard needsTransposition "France" == false

end EuLaw.Trade.AngolaFisheries
