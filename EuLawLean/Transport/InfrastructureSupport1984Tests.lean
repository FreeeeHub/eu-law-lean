import EuLawLean.Transport.InfrastructureSupport1984

/-! Tests for Regulation (EEC) No 3620/84 on a specific transport infrastructure measure. -/

namespace EuLaw.Transport.InfrastructureSupport1984

open EuLaw.Time

-- Arts. 1 and 2: projects and criteria.
#guard projects1983.length == 4
#guard projectGroups.length == 3
#guard qualifies true false == true
#guard qualifies false false == false

-- Art. 3: caps.
#guard within 2500 250 1000 == true
#guard within 2500 251 1000 == false
#guard totalCommunityCapBp == 2 * supportCapBp
#guard supportCapBp <= totalCommunityCapBp

-- Art. 4: procedure periods.
#guard draftDays == 30
#guard commissionDays == 75
#guard referralDays == 30
#guard councilDays == 45
#guard commissionFinal true == false
#guard commissionFinal false == true

-- Art. 5: reduction and repayment.
#guard mayReduceOrCancel true == false
#guard mayReduceOrCancel false == true
#guard repaymentMonths == 12
#guard checkConducted true true == true
#guard checkConducted false true == false

-- Art. 6: entry into force.
#guard entryOn ⟨1984, 12, 21⟩ == ⟨1984, 12, 21⟩

end EuLaw.Transport.InfrastructureSupport1984
