import EuLawLean.Social.EmploymentMeasures1984

/-! Tests for Regulation (EEC) No 1888/84 on employment measures. -/

namespace EuLaw.Social.EmploymentMeasures1984

open EuLaw.Time

-- Arts. 1 to 3: amount and eligibility.
#guard unitedKingdomAmount == 275
#guard createsOpportunities true == true
#guard earlyRetirement false == true
#guard eligible true true true == true
#guard eligible false true true == false

-- Art. 4: cap and time.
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
#guard documentYears == 3
#guard documentDeadline 2000 == 2003
#guard voteCount 10 3 == 10
#guard opinionAdopted true == true

-- Arts. 9 to 11: publicity, reports and entry into force.
#guard publicised "United Kingdom" == true
#guard reportMonths == 6
#guard entryOn ⟨1984, 7, 4⟩ == ⟨1984, 7, 4⟩

end EuLaw.Social.EmploymentMeasures1984
