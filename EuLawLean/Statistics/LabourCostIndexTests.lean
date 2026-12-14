import EuLawLean.Statistics.LabourCostIndex

/-! Tests for Regulation (EC) No 450/2003 on the labour cost index. -/

namespace EuLaw.Statistics.LabourCostIndex

open EuLaw.Time

-- Arts. 2 to 4: index and scope.
#guard isLCI true true true == true
#guard isLCI true true false == false
#guard naceSections.length == 18
#guard naceSections.contains "S" == true
#guard highSectionsIncluded true == true
#guard breakdownValid 2 == true
#guard breakdownValid 3 == false

-- Art. 5: frequency and back data.
#guard quarters.length == 4
#guard backDataQuarters == 36

-- Art. 6: transmission.
#guard transmissionDays == 70
#guard metadataDelivered true == true
#guard inIndexForm "index" == true

-- Arts. 7 to 9: sources, quality and transitions.
#guard combinedSources ["survey"] == true
#guard quality true true == true
#guard quality true false == false
#guard transitionValid 2 == true
#guard transitionValid 3 == false

-- Arts. 10 to 13: studies, committee and reports.
#guard studiesInstituted true == true
#guard voteCount 10 3 == 10
#guard reportPeriodYears == 2

end EuLaw.Statistics.LabourCostIndex
