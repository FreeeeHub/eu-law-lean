import EuLawLean.Transport.RailFreightCorridors

/-! Tests for Regulation (EU) No 913/2010 on the European rail freight network. -/

namespace EuLaw.Transport.RailFreightCorridors

open EuLaw.Time

-- Governance.
#guard governingBodies.length == 3
#guard objectivesDefined true == true
#guard intermediary true == true

-- Development.
#guard planInTime 7 == true
#guard planInTime 5 == false
#guard planTargets true true == true
#guard planTargets true false == false
#guard consulted "applicant" == true
#guard investmentPlanning true == true
#guard worksPublished true == true

-- Capacity and traffic.
#guard oneStopShop "application" == true
#guard reserved ⟨2026, 1, 10⟩ ⟨2026, 1, 10⟩ == true
#guard reserved ⟨2026, 1, 10⟩ ⟨2026, 1, 11⟩ == false
#guard authorisedApplicant true == true
#guard trafficCoordinated "RFC 1" == true
#guard priority true == true
#guard priority false == false

-- Information and monitoring.
#guard conditionsPublished true == true
#guard performanceMonitored true == true
#guard regulatoryOversight "body" == true
#guard internationalCooperation "CH" == true
#guard monitoringYears == 4
#guard analysisSent true == true
#guard reportSent true true == true

-- Transitional measures and entry into force.
#guard applies false == false
#guard applies true == true

end EuLaw.Transport.RailFreightCorridors
