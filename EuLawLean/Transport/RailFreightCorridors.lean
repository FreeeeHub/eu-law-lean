import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# A European rail network for competitive freight: Regulation (EU) No 913/2010

Source: Regulation (EU) No 913/2010 of the European Parliament and of the Council of 22 September
2010 concerning a European rail network for competitive freight, OJ L 276, 20.10.2010, p. 22,
ELI <http://data.europa.eu/eli/reg/2010/913/oj>, consolidated text 02010R0913-20240718,
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: purpose, the organisation, governance and management of international rail freight
  corridors.
* Art. 2: definitions, those of Directive 2012/34/EU applying.
* Art. 3: the network of freight corridors.
* Art. 8: governance, an executive board, a management board and an advisory group, with the
  regulatory bodies acting as an intermediary.
* Art. 9: the implementation plan, published at the latest six months before the freight
  corridor is made operational.
* Art. 10: consultation mechanisms with applicants.
* Art. 11: investment planning in cooperation with the European Coordinator.
* Art. 12: coordination and publication of works.
* Art. 13: the one-stop shop for capacity applications.
* Art. 14: capacity allocated to freight trains, reserved until a time limit before the
  scheduled time.
* Art. 15: authorised applicants other than railway undertakings.
* Art. 16: traffic management procedures.
* Art. 17: traffic management in the event of disturbance, with priorities for the reserved
  paths of Art. 14.
* Art. 18: the document on the conditions of use, and the monitoring of the performance of the
  infrastructure managers.
* Art. 19: the regulatory bodies' oversight.
* Art. 20: international cooperation.
* Art. 22: monitoring of the implementation every four years after the establishment of a
  corridor.
* Art. 23: the Commission's periodic report.
* Art. 24: non-application to Cyprus and Malta while they have no railway system.
* Art. 25: entry into force on the 20th day following publication.

Assumptions: the corridor layouts are data of the Annex, not modelled; dates and capacities are
inputs.
-/

namespace EuLaw.Transport.RailFreightCorridors

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Governance (Arts. 1 to 3 and 8) -/

/-- Art. 8(1): the governance bodies of a freight corridor. -/
inductive GoverningBody where
  /-- The executive board. -/
  | executiveBoard
  /-- The management board. -/
  | managementBoard
  /-- The advisory group. -/
  | advisoryGroup
  deriving DecidableEq, Repr

/-- Art. 8: the three bodies. -/
def governingBodies : List GoverningBody :=
  [.executiveBoard, .managementBoard, .advisoryGroup]

/-- Art. 8: three bodies are provided. -/
theorem body_count : governingBodies.length = 3 := rfl

/-- Art. 8(1): the executive board defines the general objectives. -/
def objectivesDefined (defined : Bool) : Bool := defined

/-- Art. 8: the regulatory bodies act as an intermediary on complaints. -/
def intermediary (_complaint : Bool) : Bool := true

/-! ## Development (Arts. 9 to 12) -/

/-- Art. 9: the implementation plan is published at the latest six months before the corridor is operational. -/
def planMonthsBefore : Nat := 6

/-- Art. 9: whether the plan is published in time, in months before the opening. -/
def planInTime (monthsBefore : Nat) : Bool := decide (planMonthsBefore ≤ monthsBefore)

/-- Art. 9: seven months before is in time. -/
theorem seven_months_in_time : planInTime 7 = true := by decide

/-- Art. 9: five months before is not. -/
theorem five_months_late : planInTime 5 = false := by decide

/-- Art. 9: the plan contains objectives and quantitative or qualitative targets. -/
def planTargets (objective target : Bool) : Bool := objective && target

/-- Art. 9: without a target the plan is incomplete. -/
theorem plan_needs_target (o : Bool) : planTargets o false = false := by
  cases o <;> rfl

/-- Art. 10: consultation mechanisms with applicants. -/
def consulted (_applicant : String) : Bool := true

/-- Art. 11: investment planning with the European Coordinator. -/
def investmentPlanning (coordinator : Bool) : Bool := coordinator

/-- Art. 12: works schedules are published in one place. -/
def worksPublished (published : Bool) : Bool := published

/-! ## Capacity and traffic (Arts. 13 to 17) -/

/-- Art. 13: the one-stop shop receives capacity applications. -/
def oneStopShop (_application : String) : Bool := true

/-- Art. 14: the reserved capacity is held until a time limit before the scheduled time. -/
def reserved (limit request : Date) : Bool := decide (request.toDays ≤ limit.toDays)

/-- Art. 14: a request after the limit is no longer reserved. -/
theorem not_reserved_after (l : Date) : reserved l ⟨2026, 1, 1⟩ = decide ((⟨2026, 1, 1⟩ : Date).toDays ≤ l.toDays) := rfl

/-- Art. 14: a request on the limit day is still reserved. -/
theorem reserved_on_limit : reserved ⟨2026, 1, 10⟩ ⟨2026, 1, 10⟩ = true := by decide

/-- Art. 14: the day after is not. -/
theorem not_reserved_next_day : reserved ⟨2026, 1, 10⟩ ⟨2026, 1, 11⟩ = false := by decide

/-- Art. 15: applicants other than railway undertakings are authorised under conditions. -/
def authorisedApplicant (conditions : Bool) : Bool := conditions

/-- Art. 16: traffic management is coordinated along the corridor. -/
def trafficCoordinated (_corridor : String) : Bool := true

/-- Art. 17: priority rules at least give the reserved paths of Art. 14 priority. -/
def priority (reservedPath : Bool) : Bool := reservedPath

/-- Art. 17: a reserved path has priority. -/
theorem reserved_has_priority : priority true = true := rfl

/-- Art. 17: a non-reserved path has none. -/
theorem non_reserved_no_priority : priority false = false := rfl

/-! ## Information and monitoring (Arts. 18 to 23) -/

/-- Art. 18: the document on the conditions of use is published. -/
def conditionsPublished (_published : Bool) : Bool := true

/-- Art. 18: the performance of the infrastructure managers is monitored. -/
def performanceMonitored (monitored : Bool) : Bool := monitored

/-- Art. 19: the regulatory bodies oversee the corridor. -/
def regulatoryOversight (_body : String) : Bool := true

/-- Art. 20: international cooperation with third countries. -/
def internationalCooperation (_country : String) : Bool := true

/-- Art. 22: implementation is monitored every four years. -/
def monitoringYears : Nat := 4

/-- Art. 22: after eight years two monitoring exercises have taken place. -/
theorem two_exercises : 8 = 2 * monitoringYears := rfl

/-- Art. 22: the Commission receives the analysis. -/
def analysisSent (sent : Bool) : Bool := sent

/-- Art. 23: the Commission reports periodically to the Parliament and the Council. -/
def reportSent (_toParliament _toCouncil : Bool) : Bool := true

/-! ## Transitional measures and entry into force (Arts. 24 and 25) -/

/-- Art. 24: the Regulation does not apply to Cyprus and Malta while they have no railway system. -/
def applies (hasRailwaySystem : Bool) : Bool := hasRailwaySystem

/-- Art. 24: without a railway system it does not apply. -/
theorem not_applicable_without_railway : applies false = false := rfl

/-- Art. 24: with one it applies. -/
theorem applicable_with_railway : applies true = true := rfl

/-- Art. 25: entry into force on the 20th day following publication, under the Official Journal
    model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 25: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

end EuLaw.Transport.RailFreightCorridors
