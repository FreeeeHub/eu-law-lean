import EuLawLean.Migration.ClearanceOfAccounts

/-! Tests for Commission Implementing Regulation (EU) 2015/378, consolidated 26 April 2017. -/

namespace EuLaw.Migration.ClearanceOfAccounts

open EuLaw.Time

-- Art. 1: clearance.
#guard mayClear false == true
#guard mayClear true == false

-- Art. 2: reply and extension.
#guard replyMonths == 2
#guard extensionMonths == 2
#guard replyMonths + extensionMonths == 4
#guard extensionGranted true == true
#guard extensionGranted false == false

-- Art. 3: skipping the procedure.
#guard maySkipProcedure 50000 2 == true
#guard maySkipProcedure 50000 3 == false
#guard maySkipProcedure 50001 2 == false
#guard maySkipProcedure 1000 1 == true

-- Art. 3a: serious deficiency.
#guard criticalKeys.length == 7
#guard criticalKeys.contains 8 == true
#guard seriousDeficiency true 0 == true
#guard seriousDeficiency false 2 == true
#guard seriousDeficiency false 1 == false

-- Art. 3b: flat rates and levels.
#guard FlatRate.percent .completeFailure == 100
#guard FlatRate.percent .extremelySerious == 25
#guard FlatRate.percent .highProportion == 10
#guard FlatRate.percent .significantProportion == 5
#guard nextLevel .significantProportion == .highProportion
#guard nextLevel .highProportion == .extremelySerious
#guard nextLevel .extremelySerious == .completeFailure

-- Art. 4: entry into force.
#guard published == (⟨2015, 3, 7⟩ : Date)
#guard entryIntoForce == (⟨2015, 3, 8⟩ : Date)

end EuLaw.Migration.ClearanceOfAccounts
