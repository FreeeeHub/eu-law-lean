import EuLawLean.Transport.InfrastructureSupport

/-! Tests for Regulation (EEC) No 3600/82 on limited support for transport infrastructure. -/

namespace EuLaw.Transport.InfrastructureSupport

open EuLaw.Time

-- Art. 1: projects, budget and cap.
#guard projects.length == 3
#guard projects.contains .crossChannel == true
#guard withinBudget 100 100 == true
#guard withinBudget 101 100 == false
#guard withinCap 150 1000 == true
#guard withinCap 151 1000 == false
#guard withinCap 300 2000 == true
#guard capApplies .domodossola == true
#guard capApplies .crossChannel == false

-- Art. 2: implementation and report.
#guard commissionMayAct true == true
#guard commissionMayAct false == false
#guard reportDue true == true
#guard reportDue false == false

end EuLaw.Transport.InfrastructureSupport
