import EuLawLean.Environment.LeadScreening

/-! Tests for Directive 77/312/EEC on biological screening of the population for lead. -/

namespace EuLaw.Environment.LeadScreening

open EuLaw.Time

-- Art. 6: reference levels.
#guard referenceLevels.length == 3
#guard maxLevel 50 == some 20
#guard maxLevel 90 == some 30
#guard maxLevel 98 == some 35
#guard maxLevel 75 == none

-- Arts. 2 and 5: programme and campaigns.
#guard programmeYears == 4
#guard campaignsSufficient 1 == false
#guard campaignsSufficient 2 == true
#guard separationMonths == 24

-- Art. 4: groups and the analyses rate.
#guard isUrban 500001 == true
#guard isUrban 500000 == false
#guard groupSufficient 99 == false
#guard groupSufficient 100 == true
#guard meetsRate 50 1000000 == true
#guard meetsRate 49 1000000 == false
#guard meetsRate 100 2000000 == true

-- Art. 8: individual action.
#guard individualActionLevel == 35
#guard needsIndividualAction 36 == true
#guard needsIndividualAction 35 == false

-- Arts. 9 to 11: designation, anonymity, meetings and reports.
#guard designationMonths == 6
#guard anonymous true == true
#guard meetingsSufficient 1 == false
#guard meetingsSufficient 2 == true
#guard reports.length == 2

-- Arts. 12 and 13: entry into force and addressees.
#guard transpositionMonths == 12
#guard addressed "Member States" == true
#guard addressed "Third countries" == false

end EuLaw.Environment.LeadScreening
