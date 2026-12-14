import EuLawLean.Trade.SwissTransit1987

/-! Tests for Regulation (EEC) No 3443/87 on the EEC-Switzerland transit amendment and
    Decision No 1/87. -/

namespace EuLaw.Trade.SwissTransit1987

open EuLaw.Time

-- Arts. 1, 2 and 4: the Regulation and its mandate.
#guard regulation.effective.toDays == (⟨1987, 11, 24⟩ : Date).toDays
#guard regulation.approves .transitAgreement ⟨1987, 11, 24⟩ == true
#guard regulation.approves .transitAgreement ⟨1987, 11, 23⟩ == false
#guard regulation.presidentialMandate .transitAgreement ⟨1987, 11, 24⟩ .designateSignatory == some .authorised
#guard regulation.presidentialMandate .transitAgreement ⟨1987, 11, 24⟩ .notifyCompletion == none

-- Art. 3: Decision No 1/87.
#guard decisionApplicable 1 == true
#guard decisionApplicable 2 == false
#guard annexes.length == 2

end EuLaw.Trade.SwissTransit1987
