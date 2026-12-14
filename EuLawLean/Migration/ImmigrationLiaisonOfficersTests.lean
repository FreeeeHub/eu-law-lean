import EuLawLean.Migration.ImmigrationLiaisonOfficers

/-! Tests for Regulation (EU) 2019/1240 on the European network of immigration liaison
officers. -/

namespace EuLaw.Migration.ImmigrationLiaisonOfficers

open EuLaw.Time

-- Art. 2: deployment locations.
#guard deploymentLocations.length == 4
#guard deploymentLocations.contains .memberStateMission == true
#guard deploymentLocations.contains .unionMission == true

-- Art. 3: topics and assistance.
#guard infoTopics.length == 12
#guard infoTopics.contains .documentFraud == true
#guard assistanceTasks.length == 4
#guard mayCarryPersonalData false == false

-- Art. 5: network tasks and facilitator order.
#guard networkTasks.length == 8
#guard facilitator true false false == some .commission
#guard facilitator false true false == some .unionAgency
#guard facilitator false false true == some .agreedOfficer
#guard facilitator false false false == none

-- Art. 7: composition, votes, majority, meetings.
#guard (requiredBoard 27).commission == 2
#guard (requiredBoard 27).frontex == 1
#guard (requiredBoard 27).europol == 1
#guard (requiredBoard 27).easo == 1
#guard hasVote true == false
#guard hasVote false == true
#guard absoluteMajority 3 2 == true
#guard absoluteMajority 2 3 == false
#guard absoluteMajority 2 2 == false
#guard minMeetings == 2

-- Arts. 8 and 9: rules, platform, access.
#guard rulesProceduralMonths == 3
#guard mayHoldPersonalData .memberList == true
#guard mayHoldPersonalData .contactList == true
#guard mayHoldPersonalData .documents == false
#guard listAccess .immigrationLiaisonOfficer == true
#guard listAccess .steeringBoardMember == true
#guard listAccess .authorisedStaff == true
#guard listAccess .generalPublic == false

-- Art. 10: purpose limitation, erasure, transfers.
#guard processingAllowed .tasks3_6 true == true
#guard processingAllowed .tasks3_6 false == false
#guard processingAllowed .other true == false
#guard mustErase true == false
#guard mustErase false == true
#guard transferLawful true == true
#guard transferLawful false == false

-- Arts. 12 to 14: report, repeal, entry into force.
#guard reportDate == (⟨2024, 6, 20⟩ : Date)
#guard oldRegulationApplies false == true
#guard oldRegulationApplies true == false
#guard published == (⟨2019, 7, 25⟩ : Date)
#guard entryIntoForce == (⟨2019, 8, 14⟩ : Date)

end EuLaw.Migration.ImmigrationLiaisonOfficers
