import EuLawLean.Transport.InfrastructureSupport1889

/-! Tests for Regulation (EEC) No 1889/84 on special transport infrastructure measures. -/

namespace EuLaw.Transport.InfrastructureSupport1889

open EuLaw.Time

-- Art. 1: amounts.
#guard unitedKingdomAmount == 461
#guard germanyAmount == 10
#guard totalAmount == 471

-- Arts. 2 and 3: objectives and criteria.
#guard qualifies true false == true
#guard qualifies false false == false
#guard eligibilityCriteria.length == 5
#guard publiclyFinanced true == true

-- Art. 4: cap and eligibility in time.
#guard within 6000 600 1000 == true
#guard within 6000 601 1000 == false
#guard initiatedAfter ⟨1983, 1, 1⟩ == false
#guard initiatedAfter ⟨1983, 1, 2⟩ == true
#guard decisionsPublished == true

-- Art. 5: advances.
#guard advanceMaxBp == 9000
#guard firstAdvanceBp + furtherAdvanceBp == advanceMaxBp
#guard firstAdvanceBp + furtherAdvanceBp + balanceBp == 10000
#guard balancePaid true == true

-- Arts. 6 to 8: supervision and committee.
#guard supervised "project" == true
#guard voteCount 10 3 == 10
#guard opinionAdopted true == true

-- Arts. 9 to 11: publicity, reports and entry into force.
#guard publicised "France" == true
#guard reportMonths == 6
#guard entryOn ⟨1984, 7, 4⟩ == ⟨1984, 7, 4⟩

end EuLaw.Transport.InfrastructureSupport1889
