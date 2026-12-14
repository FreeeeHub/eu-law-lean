import EuLawLean.Environment.WasteNonOECD

/-! Tests for Regulation (EC) No 1420/1999 on shipments of waste to non-OECD countries. -/

namespace EuLaw.Environment.WasteNonOECD

open EuLaw.Time

-- Arts. 1 and 2: destination lists and the control procedure.
#guard exportProhibited .annexA == true
#guard exportProhibited .annexB == false
#guard exportProhibited .unlisted == false
#guard controlProcedure .annexB true == true
#guard controlProcedure .annexB false == false
#guard controlProcedure .annexA true == false
#guard controlProcedure .unlisted true == false

-- Art. 3: the periods and the exceptional circumstances.
#guard informationDays == 21
#guard submissionMonths == 3
#guard mayAmend .war == true
#guard mayAmend .unEmbargo == true

-- Arts. 4 to 6: reviews, alignment and entry into force.
#guard firstReviewMonths == 9
#guard alignedWith == "259/93"
#guard entryDays == 90
#guard entryDate [] ⟨2026, 1, 5⟩ == (⟨2026, 4, 6⟩ : Date).toDays
#guard needsTransposition "France" == false

end EuLaw.Environment.WasteNonOECD
