import EuLawLean.Trade.SwissTransit1982

/-! Tests for Regulation (EEC) No 161/82 amending the EEC-Switzerland transit Agreement. -/

namespace EuLaw.Trade.SwissTransit1982

open EuLaw.Time

-- Arts. 1, 2 and 4: the Regulation and its mandate.
#guard regulation.effective.toDays == (⟨1982, 1, 28⟩ : Date).toDays
#guard regulation.approves .transitAgreement ⟨1982, 1, 28⟩ == true
#guard regulation.approves .transitAgreement ⟨1982, 1, 27⟩ == false
#guard regulation.presidentialMandate .transitAgreement ⟨1982, 1, 28⟩ .designateSignatory == some .authorised
#guard regulation.presidentialMandate .transitAgreement ⟨1982, 1, 28⟩ .notifyCompletion == none

-- Art. 3: the unit of account.
#guard usesOldDefinition ⟨1982, 6, 30⟩ == true
#guard usesOldDefinition ⟨1982, 7, 1⟩ == false
#guard usesOldDefinition ⟨1995, 1, 1⟩ == false

end EuLaw.Trade.SwissTransit1982
