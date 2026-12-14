import EuLawLean.Environment.CITESImplementation

/-! Tests for Regulation (EC) No 865/2006 on the implementation of the CITES Regulation. -/

namespace EuLaw.Environment.CITESImplementation

open EuLaw.Time

-- Arts. 1, 4, 5 and 8: documents.
#guard documentComplete 5 5 == true
#guard documentComplete 4 5 == false
#guard formCompleted true == true
#guard speciesCode "A" == true
#guard documentUsed true == true

-- Art. 10: validity.
#guard importValidityMonths == 12
#guard exportValidityMonths == 6
#guard importPermitValid true == true
#guard importPermitValid false == false
#guard caviarBound 10 12 == 10
#guard caviarBound 12 10 == 10
#guard reexportBound 6 30 == 24
#guard reexportBound 6 20 == 20

-- Arts. 13, 20, 20a and 26a: applications and customs.
#guard applicationBeforeCustoms true true == true
#guard applicationBeforeCustoms false true == false
#guard boxesCompleted 10 10 == true
#guard boxesCompleted 9 10 == false
#guard mayReject true == true
#guard mayRejectExport true == true

-- Arts. 51 to 53: amendments, labels and customs offices.
#guard mayAmend true == true
#guard labelConforms "label" == true
#guard otherOfficeAllowed true == true

-- Arts. 64, 65 and 69: marking and data.
#guard markedOnImport true == true
#guard markedOnExport true == true
#guard dataCollected "export" == true

-- Arts. 74 and 75: repeal and entry into force.
#guard repealedRegulation == "1808/2001"
#guard correlationTable == true
#guard (entryDate ⟨2006, 6, 19⟩).toDays == (⟨2006, 6, 19⟩ : Date).toDays + 20

end EuLaw.Environment.CITESImplementation
