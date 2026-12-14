import EuLawLean.CivilJustice.ServiceOfDocuments2007

/-! Tests for the continuing provisions of Regulation (EC) No 1393/2007, consolidated
1 July 2013. -/

namespace EuLaw.CivilJustice.ServiceOfDocuments2007

open EuLaw.Time
open EuLaw.CivilJustice.ServiceOfDocuments (oldArticleRepealed application)

-- Art. 4: faithful and legible transmission, no legalisation, duplicate for a copy.
#guard transmissionSound true true == true
#guard transmissionSound true false == false
#guard legalisationRequired true == false
#guard copyReturned true == true
#guard copyReturned false == false

-- Art. 6: receipt and outcome.
#guard receiptDeadline [] ⟨2026, 1, 5⟩ == (⟨2026, 1, 12⟩ : Date).toDays
#guard receiptOutcome true false false == .returned
#guard receiptOutcome false true false == .returned
#guard receiptOutcome false false true == .forwarded
#guard receiptOutcome false false false == .kept

-- Art. 36 of the recast: Arts. 4 and 6 are repealed together, the others on application.
#guard art4Repealed ⟨2022, 3, 23⟩ == oldArticleRepealed 6 ⟨2022, 3, 23⟩
#guard oldArticleRepealed 7 ⟨2022, 3, 23⟩ == application

end EuLaw.CivilJustice.ServiceOfDocuments2007
