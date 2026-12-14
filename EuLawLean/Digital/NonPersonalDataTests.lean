import EuLawLean.Digital.NonPersonalData

/-!
# Tests for Regulation (EU) 2018/1807 (free flow of non-personal data)

Dates of the Regulation are checked against the Official Journal (OJ L 303, 28.11.2018).
Measures, data sets and requests are illustrative. Holiday lists are empty (weekends only).
2 March 2026 is a Monday; 30 May 2021 is a Sunday.
-/

namespace EuLaw.Digital.NonPersonalDataTests

open EuLaw.Time EuLaw.Digital.NonPersonalData
open EuLaw.GDPR.LawfulBasis (MemberState)

/-! ## Timeline (Arts. 4(3), 6(3), 8, 9) -/

#guard entryIntoForce = ⟨2018, 12, 18⟩
#guard applicationDate = ⟨2019, 5, 28⟩
#guard !applies ⟨2019, 5, 27⟩
#guard applies ⟨2019, 5, 28⟩
#guard guidanceDue = ⟨2019, 5, 29⟩
#guard repealDeadline = ⟨2021, 5, 30⟩
#guard evaluationDue = ⟨2022, 11, 29⟩
#guard reportOnTime ⟨2022, 11, 29⟩
#guard !reportOnTime ⟨2022, 11, 30⟩
-- Art. 6(3): stages expected of the codes of conduct.
#guard codesStageDue ⟨2019, 11, 28⟩ = 0
#guard codesStageDue ⟨2019, 11, 29⟩ = 1
#guard codesStageDue ⟨2020, 5, 29⟩ = 2

/-! ## Scope (Art. 2) and recital 9 -/

-- Sensor readings of an industrial machine: non-personal data, processed by a cloud provider
-- established in a third country for users in the Union.
def machineData : DataSet := { personal := false, nonPersonal := true }
def cloudForEU : Processing := { data := machineData, mode := .asService true }
#guard cloudForEU.inScope
#guard cloudForEU.nonPersonalPartOnly
-- Users outside the Union: Art. 2(1)(a) not met.
#guard !({ data := machineData, mode := .asService false } : Processing).inScope
-- Own needs of a company established in the Union.
#guard ({ data := machineData, mode := .ownNeeds true } : Processing).inScope
-- Paper records are not electronic data.
#guard !({ data := machineData, mode := .ownNeeds true, electronic := false } : Processing).inScope
-- Outside the scope of Union law (Art. 2(3)).
#guard !({ data := machineData, mode := .ownNeeds true, withinUnionLaw := false } : Processing).inScope
-- A customer list alone: personal data only.
def customerList : DataSet := { personal := true, nonPersonal := false }
#guard !({ data := customerList, mode := .asService true } : Processing).inScope
-- Mixed set, separable: this Regulation for the non-personal part.
def separable : DataSet := { personal := true, nonPersonal := true }
#guard !separable.gdprPrevails
#guard ({ data := separable, mode := .asService true } : Processing).nonPersonalPartOnly
-- Mixed set, inextricably linked: the GDPR is not prejudiced.
def linked : DataSet := { personal := true, nonPersonal := true, inextricablyLinked := true }
#guard linked.gdprPrevails
#guard ({ data := linked, mode := .asService true } : Processing).inScope
#guard !({ data := linked, mode := .asService true } : Processing).nonPersonalPartOnly
-- Recital 9: anonymised data are non-personal unless they can be re-identified.
#guard !({ relatesToIdentifiablePerson := true, anonymised := true } : Record).personal
#guard ({ relatesToIdentifiablePerson := true, anonymised := true, reidentifiable := true } : Record).personal
#guard ({ relatesToIdentifiablePerson := true } : Record).personal
#guard !({ relatesToIdentifiablePerson := false } : Record).personal

/-! ## Data localisation requirements (Arts. 3(5) and 4) -/

-- An accounting law requiring tax records to be stored on national territory, in force in 2018.
def taxRecordsLaw : Measure := { source := .generalAct, imposesLocalProcessing := true, existing := true }
#guard taxRecordsLaw.isLocalisationRequirement
#guard !prohibited taxRecordsLaw ⟨2019, 5, 27⟩
#guard !prohibited taxRecordsLaw ⟨2021, 5, 30⟩
#guard prohibited taxRecordsLaw ⟨2021, 5, 31⟩
#guard mustRepeal taxRecordsLaw
#guard repealedInTime taxRecordsLaw (some ⟨2021, 5, 30⟩)
#guard !repealedInTime taxRecordsLaw (some ⟨2021, 6, 1⟩)
#guard !repealedInTime taxRecordsLaw none
#guard mustPublish taxRecordsLaw
#guard !publicationCompliant taxRecordsLaw false false
#guard publicationCompliant taxRecordsLaw true false
#guard publicationCompliant taxRecordsLaw false true
-- A new law adopted in 2020: no transitional period.
def newLaw : Measure := { source := .generalAct, imposesLocalProcessing := true }
#guard prohibited newLaw ⟨2020, 1, 1⟩
#guard !mustRepeal newLaw
-- A public procurement practice requiring tenderers to host data in the country.
def tenderPractice : Measure := { source := .administrativePractice, hindersProcessingElsewhere := true, imposesLocalProcessing := false }
#guard prohibited tenderPractice ⟨2019, 6, 1⟩
#guard !mustPublish tenderPractice
-- An isolated decision is not a general and consistent practice.
#guard !({ source := .isolatedPractice, imposesLocalProcessing := true } : Measure).isLocalisationRequirement
-- A contractual hosting clause chosen by the parties.
#guard !({ source := .privateChoice, imposesLocalProcessing := true } : Measure).isLocalisationRequirement
-- Public security, proportionate: allowed; maintained existing measures are communicated.
def securityLaw : Measure := { source := .generalAct, imposesLocalProcessing := true, publicSecurity := true, proportionate := true, existing := true }
#guard !prohibited securityLaw ⟨2026, 3, 2⟩
#guard mustCommunicateMaintained securityLaw
#guard !mustRepeal securityLaw
-- Public security but disproportionate: prohibited.
#guard prohibited { securityLaw with proportionate := false } ⟨2026, 3, 2⟩
-- Based on existing Union law; internal allocation among public bodies (Art. 2(3)).
#guard !prohibited { newLaw with unionLawBasis := true } ⟨2026, 3, 2⟩
#guard !prohibited { newLaw with internalAllocation := true } ⟨2026, 3, 2⟩
-- Art. 4(3): the Commission examines within six months of receipt.
#guard Date.ofDays (examinationEnd [] ⟨2021, 5, 30⟩) = ⟨2021, 11, 30⟩
#guard Date.ofDays (examinationEnd [] ⟨2026, 3, 2⟩) = ⟨2026, 9, 2⟩

/-! ## Draft acts (Arts. 3(3) and 4(2)) -/

#guard mustCommunicateDraft { introducesRequirement := true }
#guard mustCommunicateDraft { changesRequirement := true }
#guard !mustCommunicateDraft {}
-- Already adopted: no longer a draft act.
#guard !mustCommunicateDraft { introducesRequirement := true, amendable := false }
-- Standstill under Directive 2015/1535: three months, four on a detailed opinion.
#guard draftStandstillLastDay { receipt := ⟨2026, 3, 2⟩ } = some (Date.toDays ⟨2026, 6, 2⟩)
#guard draftStandstillLastDay { receipt := ⟨2026, 3, 2⟩, detailedOpinion := true } = some (Date.toDays ⟨2026, 7, 2⟩)

/-! ## Competent authorities (Art. 5) -/

#guard !RefusalGround.processedInOtherMemberState.admissible
#guard RefusalGround.otherLawfulGround.admissible
#guard mayRequestAssistance {}
#guard !mayRequestAssistance { obtained := true }
#guard !mayRequestAssistance { cooperationMechanism := true }
#guard !mayRequestAssistance { requested := false }
-- Interim re-localisation from Monday 2 March 2026 for 240 days.
def interim : InterimMeasure := { abuseOfRights := true, urgency := true, strictlyProportionate := true, relocalisation := true, relocatedOn := ⟨2026, 3, 2⟩, durationDays := 240 }
#guard interim.permitted
#guard interim.mustCommunicate
-- Day 180 is Saturday 29 August 2026; Reg 1182/71 Art. 3(4) moves it to Monday 31 August.
#guard Date.ofDays (interim.communicationLastDay []) = ⟨2026, 8, 31⟩
#guard !({ interim with durationDays := 180 }).mustCommunicate
#guard ({ interim with durationDays := 181 }).mustCommunicate
#guard !({ interim with abuseOfRights := false }).permitted

/-! ## Porting of data (Art. 6) -/

#guard codeAspects.length = 4
#guard ({ processes := true, technicalRequirements := true, timeframes := true, charges := true } : PreContractInfo).complete
#guard !({ processes := true, technicalRequirements := true, timeframes := true, charges := false } : PreContractInfo).complete

/-! ## Cooperation (Art. 7) -/

def request : AssistanceRequest := { attempt := {}, matter := "tax audit 2026/17" }
#guard request.admissible
#guard responseJustified request .dataCommunicated
#guard !responseJustified request .conditionsNotMet
def noBases : AssistanceRequest := { request with legalBases := false }
#guard !noBases.admissible
#guard responseJustified noBases .conditionsNotMet
-- Sent directly to the provider rather than to the single point of contact.
#guard !({ request with toSinglePoint := false }).admissible
#guard useAllowed request "tax audit 2026/17"
#guard !useAllowed request "customs inquiry"
#guard assistanceReplyDays = none
#guard allDesignated MemberState.all
#guard !allDesignated (MemberState.all.filter (· != .MT))

-- Remaining duties of Arts. 5 to 8.
#guard penaltiesOk false false false false && !penaltiesOk true true false true
#guard codeStakeholders.length == 4
#guard !({ forwardsToCompetentAuthority := true, informsUsers := false } : ContactPointConduct).ok
#guard (commissionSteps { abuseOfRights := true, urgency := true, strictlyProportionate := true, relocalisation := true, durationDays := 200 }).length == 3
#guard commissionSteps { abuseOfRights := true, urgency := true, strictlyProportionate := true, relocalisation := true, durationDays := 90 } == []

end EuLaw.Digital.NonPersonalDataTests
