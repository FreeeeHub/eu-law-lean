import EuLawLean.Trade.SwissTransitAmendment

/-! Tests for Regulation (EEC) No 1291/77 amending the EEC-Switzerland transit Agreement. -/

namespace EuLaw.Trade.SwissTransitAmendment

open EuLaw.Time

-- Arts. 1 and 2: the Regulation and the presidential mandate.
#guard regulation.effective.toDays == (⟨1977, 6, 21⟩ : Date).toDays
#guard regulation.approves .transitAgreement ⟨1977, 6, 21⟩ == true
#guard regulation.approves .transitAgreement ⟨1977, 6, 20⟩ == false
#guard regulation.presidentialMandate .transitAgreement ⟨1977, 6, 21⟩ .designateSignatory == some .authorised
#guard regulation.presidentialMandate .transitAgreement ⟨1977, 6, 21⟩ .notifyCompletion == none
#guard regulation.presidentialMandate .transitAgreement ⟨1977, 6, 20⟩ .designateSignatory == none

-- Art. 3: the Joint Committee Decision takes effect with the Agreement.
#guard decisionEffective ⟨2026, 5, 1⟩ ⟨2026, 5, 1⟩ == true
#guard decisionEffective ⟨2026, 5, 1⟩ ⟨2026, 6, 1⟩ == true
#guard decisionEffective ⟨2026, 5, 1⟩ ⟨2026, 4, 30⟩ == false
#guard annexes.length == 2

end EuLaw.Trade.SwissTransitAmendment
