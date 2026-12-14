import EuLawLean.Environment.UnionRegistry

/-! Tests for Delegated Regulation (EU) 2019/1122 on the Union Registry. -/

namespace EuLaw.Environment.UnionRegistry

open EuLaw.Time

-- Arts. 4 to 8: the Registry and its accounts.
#guard operatedByCentralAdministrator true == true
#guard eutlPartOfRegistry == true
#guard nationalAdministratorDesignated "France" == true
#guard accountTypes.length == 5

-- Art. 9: statuses and closure pending.
#guard mayInitiateProcesses .openAccount == true
#guard mayInitiateProcesses .blocked == false
#guard mayInitiateProcesses .closurePending == false
#guard mayAcquire .openAccount == true
#guard mayAcquire .closed == false
#guard closurePendingValid 10 == true
#guard closurePendingValid 11 == false

-- Arts. 14, 15a, 15b, 24 and 81: working-day deadlines.
#guard openingWorkingDays == 20
#guard maritimeOpeningWorkingDays == 40
#guard closureWorkingDays == 10
#guard openingDeadline [] 0 == 28
#guard maritimeDeadline [] 0 == 56
#guard feeNotificationDeadline [] 0 == 14

-- Arts. 21 to 23.
#guard representativeApproved true == true
#guard informationUpdated true == true
#guard trustedAccountList .trading == true

-- Arts. 60, 61, 75 and 78.
#guard available true true == true
#guard available true false == false
#guard helpdesk "France" == true
#guard specificationsAvailable true == true
#guard recordsStored true == true

-- Arts. 80 and 81.
#guard confidential "holder" == true
#guard centralAdministratorFee 100 == 0
#guard nationalFee 100 == true

-- Arts. 82 to 84.
#guard interruptionsMinimised true == true
#guard implemented "France" == true
#guard furtherUse .trading == true

-- Arts. 88 and 89.
#guard repealDate == ⟨2021, 1, 1⟩
#guard continuationEnd == ⟨2026, 1, 1⟩
#guard applicationDate == repealDate

end EuLaw.Environment.UnionRegistry
