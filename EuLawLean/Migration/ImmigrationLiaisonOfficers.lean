import EuLawLean.Time.Calendar

/-!
# European network of immigration liaison officers: Regulation (EU) 2019/1240

Source: Regulation (EU) 2019/1240 of the European Parliament and of the Council of 20 June 2019
on the creation of a European network of immigration liaison officers (recast), OJ L 198,
25.7.2019, p. 24, ELI <http://data.europa.eu/eli/reg/2019/1240/oj>, original text 32019R1240
(never consolidated), retrieved from CELLAR.

The Regulation coordinates immigration liaison officers deployed to third countries by
Member States, the Commission and Union agencies, and repeals Regulation (EC) No 377/2004.

Checked figures and rules:
* Art. 2(2): deployment to a diplomatic mission of a Member State, third-country authorities,
  an international organisation or a Union diplomatic mission.
* Art. 3(4): twelve information topics (a) to (l), without personal data. Art. 3(6): four
  assistance tasks (a) to (d).
* Art. 5(1): eight tasks of local or regional networks. Art. 5(2): the facilitator is the
  Commission where it deploys officers, otherwise a Union agency, otherwise an agreed officer.
* Art. 7(2): one representative per Member State, two of the Commission, one each of the
  European Border and Coast Guard Agency, Europol and EASO. Art. 7(3): associated Schengen
  countries without voting rights. Art. 7(6): the Commission chairs. Art. 7(7): at least two
  meetings a year. Art. 7(8): absolute majority of the members with voting rights.
* Art. 8(1): rules of procedure within three months of the first meeting. Art. 8(2) and (3):
  biennial work programme, activity report, list of deployments, capability support.
* Art. 9(2): the platform holds documents, work programmes, reports, member and contact lists
  and other documents. Art. 9(3): only the member and contact lists may contain personal data.
* Art. 10: processing limited to the tasks of Art. 3(6), erasure when no longer necessary,
  transfers under Chapter V of Regulation 2016/679.
* Art. 12: Commission report five years after adoption (20 June 2019, so 20 June 2024).
* Art. 13: repeal of Regulation 377/2004 and references read with the correlation table.
* Art. 14: entry into force on the twentieth day following publication (OJ, 25 July 2019, so
  14 August 2019).

Assumptions:
* Whether officers are deployed by an authority is a Boolean input.
* Tasks and topics are enumerated lists; the content of each is not modelled.
-/

namespace EuLaw.Migration.ImmigrationLiaisonOfficers

open EuLaw.Time

/-! ## Deployment (Art. 2) -/

/-- Art. 2(2): where an officer may be deployed. -/
inductive DeploymentLocation where
  /-- (a): a diplomatic mission of a Member State. -/
  | memberStateMission
  /-- (b): the competent authorities of a third country. -/
  | thirdCountryAuthorities
  /-- (c): an international organisation. -/
  | internationalOrganisation
  /-- (d): a diplomatic mission of the Union. -/
  | unionMission
  deriving DecidableEq, Repr

/-- Art. 2(2): the four deployment locations. -/
def deploymentLocations : List DeploymentLocation :=
  [.memberStateMission, .thirdCountryAuthorities, .internationalOrganisation, .unionMission]

/-- Art. 2(2): four locations. -/
theorem deploymentLocations_length : deploymentLocations.length = 4 := rfl

/-! ## Information topics and assistance (Art. 3) -/

/-- Art. 3(4): the twelve information topics. -/
inductive InfoTopic where
  | borderManagement
  | migratoryFlows
  | routes
  | criminalOrganisations
  | incidents
  | documentFraud
  | thirdCountryAssistance
  | preDeparture
  | returnAndReintegration
  | protectionAccess
  | legalImmigration
  | thirdCountryCapacity
  deriving DecidableEq, Repr

/-- Art. 3(4): the topics (a) to (l). -/
def infoTopics : List InfoTopic :=
  [.borderManagement, .migratoryFlows, .routes, .criminalOrganisations, .incidents,
   .documentFraud, .thirdCountryAssistance, .preDeparture, .returnAndReintegration,
   .protectionAccess, .legalImmigration, .thirdCountryCapacity]

/-- Art. 3(4): twelve topics. -/
theorem infoTopics_length : infoTopics.length = 12 := rfl

/-- Art. 3(4): every topic is listed. -/
theorem mem_infoTopics (t : InfoTopic) : t ∈ infoTopics := by
  cases t <;> decide

/-- Art. 3(4): information collected carries no personal data, save Art. 10(2). -/
def mayCarryPersonalData (exceptional : Bool) : Bool := exceptional

/-- Art. 3(4): information does not carry personal data outside the Art. 10 exception. -/
theorem info_no_personal_data : mayCarryPersonalData false = false := rfl

/-- Art. 3(6): the four assistance tasks. -/
inductive AssistanceTask where
  /-- (a): identity and nationality for return, reintegration. -/
  | returnIdentity
  /-- (b): identity for resettlement and pre-departure support. -/
  | resettlementIdentity
  /-- (c): identity for legal admission. -/
  | legalAdmission
  /-- (d): sharing information within the networks and with authorities. -/
  | informationSharing
  deriving DecidableEq, Repr

/-- Art. 3(6): the assistance tasks (a) to (d). -/
def assistanceTasks : List AssistanceTask :=
  [.returnIdentity, .resettlementIdentity, .legalAdmission, .informationSharing]

/-- Art. 3(6): four assistance tasks. -/
theorem assistanceTasks_length : assistanceTasks.length = 4 := rfl

/-! ## Local networks and facilitator (Art. 5) -/

/-- Art. 5(1): the eight tasks of local or regional networks. -/
inductive NetworkTask where
  | meet
  | exchangeInformation
  | exchangeProtectionExperience
  | coordinateCarriers
  | jointTraining
  | diplomaticTraining
  | commonApproach
  | contactsWithSimilarNetworks
  deriving DecidableEq, Repr

/-- Art. 5(1): the tasks (a) to (h). -/
def networkTasks : List NetworkTask :=
  [.meet, .exchangeInformation, .exchangeProtectionExperience, .coordinateCarriers,
   .jointTraining, .diplomaticTraining, .commonApproach, .contactsWithSimilarNetworks]

/-- Art. 5(1): eight tasks. -/
theorem networkTasks_length : networkTasks.length = 8 := rfl

/-- Art. 5(2): who facilitates the local network. -/
inductive Facilitator where
  /-- The Commission's immigration liaison officers. -/
  | commission
  /-- The officers of a Union agency. -/
  | unionAgency
  /-- An officer agreed by the network. -/
  | agreedOfficer
  deriving DecidableEq, Repr

/-- Art. 5(2): the facilitator, by the order Commission, Union agency, agreed officer. -/
def facilitator (commissionDeploys agencyDeploys agreedDeploys : Bool) : Option Facilitator :=
  if commissionDeploys then some .commission
  else if agencyDeploys then some .unionAgency
  else if agreedDeploys then some .agreedOfficer
  else none

/-- Art. 5(2): where the Commission deploys, it facilitates. -/
theorem commission_facilitates (a b : Bool) : facilitator true a b = some .commission := rfl

/-- Art. 5(2): without the Commission but with an agency, the agency facilitates. -/
theorem agency_facilitates (b : Bool) : facilitator false true b = some .unionAgency := rfl

/-- Art. 5(2): without the Commission or an agency, the agreed officer facilitates. -/
theorem agreed_facilitates : facilitator false false true = some .agreedOfficer := rfl

/-- Art. 5(2): with no deployment at all, there is no facilitator. -/
theorem no_facilitator : facilitator false false false = none := rfl

/-! ## Steering Board (Art. 7) -/

/-- Art. 7: the representation on the Steering Board. -/
structure SteeringBoard where
  /-- One representative of each Member State. -/
  memberStates : Nat
  /-- Two representatives of the Commission. -/
  commission : Nat
  /-- One representative of the European Border and Coast Guard Agency. -/
  frontex : Nat
  /-- One representative of Europol. -/
  europol : Nat
  /-- One representative of EASO. -/
  easo : Nat
  /-- Associated Schengen countries, without voting rights. -/
  associated : Nat
  deriving DecidableEq, Repr

/-- Art. 7(2): the composition required, given the number of Member States. -/
def requiredBoard (memberStates : Nat) : SteeringBoard :=
  ⟨memberStates, 2, 1, 1, 1, 0⟩

/-- Art. 7(2): two Commission representatives are required. -/
theorem commission_two : (requiredBoard 27).commission = 2 := rfl

/-- Art. 7(2): one representative of each agency. -/
theorem agencies_one : (requiredBoard 27).frontex = 1 ∧ (requiredBoard 27).europol = 1 ∧
    (requiredBoard 27).easo = 1 := by decide

/-- Art. 7(3): associated countries have no vote. -/
def hasVote (associated : Bool) : Bool :=
  !associated

/-- Art. 7(3): associated countries do not vote. -/
theorem associated_no_vote : hasVote true = false := rfl

/-- Art. 7(7): at least two meetings a year. -/
def minMeetings : Nat := 2

/-- Art. 7(8): absolute majority, more votes in favour than against. -/
def absoluteMajority (for_ against : Nat) : Bool :=
  against < for_

/-- Art. 7(8): a tie is not a majority. -/
theorem tie_no_majority (n : Nat) : absoluteMajority n n = false := by
  simp [absoluteMajority]

/-- Art. 8(1): the rules of procedure are adopted within three months of the first meeting. -/
def rulesProceduralMonths : Nat := 3

/-! ## Platform (Art. 9) -/

/-- Art. 9(2): the information exchanged on the platform. -/
inductive PlatformItem where
  | documents
  | workProgramme
  | activityReport
  | memberList
  | contactList
  | otherDocuments
  deriving DecidableEq, Repr

/-- Art. 9(3): only the member and contact lists may contain personal data. -/
def mayHoldPersonalData : PlatformItem → Bool
  | .memberList | .contactList => true
  | _ => false

/-- Art. 9(3): personal data is possible only in the member and contact lists. -/
theorem personal_data_only_lists (i : PlatformItem) (h : mayHoldPersonalData i = true) :
    i = .memberList ∨ i = .contactList := by
  cases i <;> simp_all [mayHoldPersonalData]

/-- Art. 9(3): access to the member and contact lists. -/
inductive Role where
  | immigrationLiaisonOfficer
  | steeringBoardMember
  | authorisedStaff
  | generalPublic
  deriving DecidableEq, Repr

/-- Art. 9(3): access is restricted to officers, Board members and authorised staff. -/
def listAccess : Role → Bool
  | .immigrationLiaisonOfficer | .steeringBoardMember | .authorisedStaff => true
  | .generalPublic => false

/-- Art. 9(3): the public has no access. -/
theorem public_no_access : listAccess .generalPublic = false := rfl

/-! ## Personal data (Art. 10) -/

/-- Art. 10(2): processing is allowed only for the tasks of Art. 3(6). -/
inductive Purpose where
  | tasks3_6
  | other
  deriving DecidableEq, Repr

/-- Art. 10(2) and (4): processing is allowed only for the Art. 3(6) tasks, within the necessary limits. -/
def processingAllowed (p : Purpose) (necessary : Bool) : Bool :=
  (p == .tasks3_6) && necessary

/-- Art. 10(2) and (4): no processing for other purposes. -/
theorem other_purpose_no (n : Bool) : processingAllowed .other n = false := by
  simp [processingAllowed]

/-- Art. 10(2): data are erased when no longer necessary. -/
def mustErase (necessary : Bool) : Bool :=
  !necessary

/-- Art. 10(2): necessary data are not erased. -/
theorem no_erase_when_necessary : mustErase true = false := rfl

/-- Art. 10(5): transfers to third countries respect Chapter V of Regulation 2016/679. -/
def transferLawful (chapterVRespected : Bool) : Bool :=
  chapterVRespected

/-- Art. 10(5): no transfer without Chapter V. -/
theorem transfer_needs_chapterV : transferLawful false = false := rfl

/-! ## Report, repeal and entry into force (Arts. 12 to 14) -/

/-- Adoption on 20 June 2019. -/
def adoptionDate : Date := ⟨2019, 6, 20⟩

/-- Art. 12(1): the Commission reports five years after adoption. -/
def reportDate : Date := adoptionDate.addMonths 60

/-- Art. 12(1): 20 June 2024. -/
theorem reportDate_eq : reportDate = ⟨2024, 6, 20⟩ := by decide

/-- Art. 13: Regulation 377/2004 applies only before its repeal. -/
def oldRegulationApplies (repealed : Bool) : Bool :=
  !repealed

/-- Art. 13: after the repeal the old Regulation does not apply. -/
theorem old_regulation_repealed : oldRegulationApplies true = false := rfl

/-- Art. 13: a reference to the old Regulation is read as a reference to this one. -/
def referenceResolvesToNew (oldReference : Bool) : Bool :=
  oldReference

/-- Art. 13: an old reference resolves to the new Regulation. -/
theorem old_reference_new : referenceResolvesToNew true = true := rfl

/-- OJ publication on 25 July 2019. -/
def published : Date := ⟨2019, 7, 25⟩

/-- Art. 14: the twentieth day following publication. -/
def entryIntoForce : Date := published.addDays 20

/-- Art. 14: 14 August 2019. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2019, 8, 14⟩ := by decide

/-- Art. 12 and 14: entry into force comes before the report. -/
theorem entry_before_report : entryIntoForce < reportDate := by decide

end EuLaw.Migration.ImmigrationLiaisonOfficers
