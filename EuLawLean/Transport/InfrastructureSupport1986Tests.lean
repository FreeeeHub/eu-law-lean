import EuLawLean.Transport.InfrastructureSupport1986

/-! Tests for Regulation (EEC) No 4059/86 on financial support to transport infrastructure. -/

namespace EuLaw.Transport.InfrastructureSupport1986

open EuLaw.Time

-- Art. 1: groups and budget.
#guard projectGroups.length == 4
#guard withinBudget 100 100 == true
#guard withinBudget 101 100 == false

-- Art. 2: caps.
#guard within 2500 250 1000 == true
#guard within 2500 251 1000 == false
#guard within 5000 500 1000 == true
#guard standardSupportCapBp < studySupportCapBp
#guard studySupportCapBp <= totalCommunityCapBp
#guard advanceCapBp == 4000
#guard commissionMayAct true == true

-- Art. 3: reduction, repayment and checks.
#guard mayReduceOrCancel true == false
#guard mayReduceOrCancel false == true
#guard repaymentMonths == 12
#guard checkConducted true true == true
#guard checkConducted true false == false
#guard checkPurposes.length == 4
#guard suspendPayment true == true

-- Art. 4: entry into force.
#guard entryOn ⟨1986, 12, 31⟩ == ⟨1986, 12, 31⟩

end EuLaw.Transport.InfrastructureSupport1986
