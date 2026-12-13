import EuLawLean.InternalMarket.ServicesDirective
import EuLawLean.Institutions.Population2026

/-!
# Mutual recognition of goods lawfully marketed in another Member State

Regulation (EU) 2019/515, OJ L 91, 29.3.2019, p. 1,
<https://eur-lex.europa.eu/eli/reg/2019/515/oj/eng>. Original English text on CELLAR,
checked on 12 December 2026; no later English consolidation or amending text identified.
Commission guidance 2021/C 100/02, CELEX 52021XC0323(02), and the October 2026 evaluation,
SWD(2026) 307, distinguish the procedural Regulation from the wider Treaty principle.

The ordinary procedure concerns an individual unharmonised aspect. Cassis de Dijon,
120/78, EU:C:1979:42, paras 8, 14-15, illustrates why a destination standard alone
cannot justify exclusion. A declaration proves lawful marketing under Art. 5(4);
it does not decide the separate public-interest assessment. Factual inputs include the
applicable rules, actual end-user supply, adequacy of protection, seriousness of a risk,
proportionality, accreditation, and whether an authority acted without delay.

The core evaluator addresses EU Member States. EEA Joint Committee Decision 105/2020
<https://eur-lex.europa.eu/eli/dec/2023/1365/oj/eng> extends the act from 1 July 2023
(OJ C/2024/1926) with adaptations including product scope, Liechtenstein and the EFTA
Surveillance Authority for Art. 8. The EEA product and institutional adaptations are
outside the EU evaluator. Implementing Regulation 2020/1668 specifies ICSMS functions.
-/

namespace EuLaw.InternalMarket.GoodsRecognition

open EuLaw.Time
open EuLaw.Institutions (MemberState)
open EuLaw.InternalMarket.ServicesDirective (nthWorkingDayAfter)

/-- Art. 17: twentieth day after the 29 March 2019 publication. -/
def entryIntoForce : Date := (⟨2019, 3, 29⟩ : Date).addDays 20

/-- Art. 16 and Art. 17: application and repeal of 764/2008 on the same day. References to
    the old act are read as references to this Regulation from that date. -/
def application : Date := ⟨2020, 4, 19⟩

def appliesOn (d : Date) : Bool := d.Valid && decide (application ≤ d)

/-- Art. 3(1),(2),(13). Supply in commercial activity can be free. A professional end user
    counts, but distribution solely to intermediaries does not establish end-user supply. -/
inductive Recipient where
  | consumerInUnion | professionalEndUserInUnion | intermediary | other
  deriving DecidableEq, Repr

structure Marketing where
  origin : MemberState
  destination : MemberState
  relevantOriginRules : Bool
  compliesWithOriginRules : Bool
  commercialSupplyInOrigin : Bool
  recipient : Recipient
  deriving Repr

def Marketing.lawfulElsewhere (m : Marketing) : Bool :=
  m.origin != m.destination && (!m.relevantOriginRules || m.compliesWithOriginRules) &&
    m.commercialSupplyInOrigin &&
    (m.recipient == .consumerInUnion || m.recipient == .professionalEndUserInUnion)

/-- Art. 2(2),(3). For production methods, agricultural and human/animal consumption
    products have a special rule; methods for other goods must affect their characteristics. -/
inductive Requirement where
  | characteristics
  | productionProcess (agriculturalOrForConsumption affectsCharacteristics : Bool)
  | lifeCycle (protectsConsumerOrEnvironment significantlyInfluencesGoodsOrMarketing : Bool)
  | authorisationProcedureAlone | other
  deriving DecidableEq, Repr

def Requirement.qualifies : Requirement → Bool
  | .characteristics => true
  | .productionProcess special affects => special || affects
  | .lifeCycle protects affects => protects && affects
  | _ => false

structure TechnicalRule where
  unharmonisedAspect : Bool
  prohibitedOrCompulsoryInLawOrFact : Bool
  requirement : Requirement
  deriving Repr

def TechnicalRule.qualifies (r : TechnicalRule) : Bool :=
  r.unharmonisedAspect && r.prohibitedOrCompulsoryInLawOrFact && r.requirement.qualifies

/-- Art. 2(1),(4),(5), Art. 3(3)-(7). Effects may be direct or indirect; substantially
    equivalent administrative steps count, including a refusal of prior authorisation.
    The criminal exclusion is limited to judicial decisions of law enforcement in the
    specified investigations/prosecutions concerning the listed terms, symbols or references. -/
inductive Effect where
  | changeCharacteristics | additionalTesting | prohibitSupplyOrRetention
  | withdrawalInSupplyChain | recallFromEndUser | substantiallyEquivalent | noRestriction
  deriving DecidableEq, Repr

inductive DecisionMaker where
  | competentAdministrative | nationalCourtJudicial
  | lawEnforcementJudicial (specifiedCriminalInvestigationOrProsecution : Bool)
  deriving DecidableEq, Repr

structure Case where
  /-- Common reference for the individual goods or their type under assessment. -/
  goodsOrType : String
  marketing : Marketing
  article34Goods : Bool
  rule : TechnicalRule
  effect : Effect
  maker : DecisionMaker
  deriving Repr

/-- Art. 1(1)-(3), Art. 2(1)-(5). Test an envisaged or adopted decision. No agricultural
    exclusion. For judicial law-enforcement measures outside Art. 2(5)(b) the caller must
    separately establish competence and that the step has the requisite administrative effect.
    Lawful marketing may still need verification on opening an assessment. -/
def Case.candidate (c : Case) (day : Date) (competentDestinationStep : Bool) : Bool :=
  appliesOn day && c.marketing.origin != c.marketing.destination && c.article34Goods &&
    competentDestinationStep && c.rule.qualifies && c.effect != .noRestriction &&
    c.maker != .nationalCourtJudicial && c.maker != .lawEnforcementJudicial true

def Case.inScope (c : Case) (day : Date) (competentDestinationStep : Bool) : Bool :=
  c.candidate day competentDestinationStep && c.marketing.lawfulElsewhere

/-- Art. 2(6),(7): the assessment and suspension rules preserve these parallel powers,
    and the Regulation preserves the independent draft-notification duty under 2015/1535.
    Apply the relevant successor/transition at the material time: GPSR 2023/988 Art. 50,
    CAP Regulation 2021/2116 Art. 104 and Annex III. These are savings, not blanket
    exclusions of all foods, wine, consumer products or controls. -/
inductive PreservedProcedure where
  | productSafetyMeasures | foodAlertOrEmergency | wineChecks | officialControlNoncompliance
  | draftTechnicalRuleNotification
  deriving DecidableEq, Repr

def independentDutyRemains (_ : PreservedProcedure) (sectoralDutyApplies : Bool) : Bool :=
  sectoralDutyApplies

/-- Art. 3(8)-(12). The representative must be EU-established with a written mandate;
    an importer first makes third-country goods available on the Union market. A distributor
    is distinct from the producer/importer. Determine roles in relation to these goods. -/
inductive Role where | producer | representative | importer | distributor
  deriving DecidableEq, Repr

structure ActorFacts where
  makesOrCommissionsAndMarketsUnderOwnName : Bool
  modifiesLawfullyMarketedGoodsAffectingPossibleCompliance : Bool
  presentsAsProducerByDistinctiveMark : Bool
  euEstablished : Bool
  writtenProducerMandate : Bool
  firstUnionSupplyFromThirdCountry : Bool
  supplyChainMakesAvailable : Bool
  deriving Repr

def ActorFacts.isProducer (a : ActorFacts) : Bool :=
  a.makesOrCommissionsAndMarketsUnderOwnName || a.modifiesLawfullyMarketedGoodsAffectingPossibleCompliance ||
    a.presentsAsProducerByDistinctiveMark

def ActorFacts.hasRole (a : ActorFacts) : Role → Bool
  | .producer => a.isProducer
  | .representative => a.euEstablished && a.writtenProducerMandate
  | .importer => a.euEstablished && a.firstUnionSupplyFromThirdCountry
  | .distributor => a.supplyChainMakesAvailable && !a.isProducer &&
      !(a.euEstablished && a.firstUnionSupplyFromThirdCountry)

/-- Art. 4(1),(2) and the Annex. Roles have already been established under Art. 3.
    A mandate to represent is distinct from a mandate to draw up this declaration.
    Each signatory assumes responsibility under national law for its own part, including
    translated information. A single importer/distributor signing both must have evidence. -/
structure Signer where
  id : String
  role : Role
  mandatedToDeclare : Bool := false
  deriving DecidableEq, Repr

def Signer.producerSide (s : Signer) : Bool :=
  s.role == .producer || (s.role == .representative && s.mandatedToDeclare)

def Signer.trader (s : Signer) : Bool := s.role == .importer || s.role == .distributor

def signatoriesAllowed (one two : Signer) (canSupplySupportingEvidence : Bool) : Bool :=
  (one.producerSide && (two == one || two.trader)) ||
    (one.trader && two == one && canSupplySupportingEvidence)

/-- Art. 4(1), Annex, Part I. The option to provide a photo and genuinely optional additional
    information do not impose new requirements. A rule citation includes title and official
    publication reference. The conformity/test details identify the relevant body. -/
structure PartOne where
  uniqueIdentifier : Bool
  signatoryNamesAndAddresses : Bool
  traceableDescription : Bool
  originIdentified : Bool
  relevantRulesExist : Bool
  ruleCitations : Bool
  declaresNoRelevantRules : Bool
  priorAuthorisationApplied : Bool
  authorisationReference : Bool
  procedureOrTestsOccurred : Bool
  assessmentOrTestReferencesAndBody : Bool
  relevantAdditionalInformation : Bool
  responsibilityPlaceDateNameFunctionSignature : Bool
  deriving Repr

def PartOne.complete (x : PartOne) : Bool :=
  x.uniqueIdentifier && x.signatoryNamesAndAddresses && x.traceableDescription &&
    x.originIdentified && (if x.relevantRulesExist then x.ruleCitations else x.declaresNoRelevantRules) &&
    (!x.priorAuthorisationApplied || x.authorisationReference) &&
    (!x.procedureOrTestsOccurred || x.assessmentOrTestReferencesAndBody) &&
    x.relevantAdditionalInformation && x.responsibilityPlaceDateNameFunctionSignature

/-- Art. 4(1), Annex, Part II. Responsibility includes signatory name/address, place,
    date, name, function and signature. Record the date of first end-user availability. -/
structure PartTwo where
  describesEndUserAvailabilityInPartOneState : Bool
  supportingMarketingDetails : Bool
  firstAvailability : Date
  relevantAdditionalInformation : Bool
  signedResponsibility : Bool
  deriving Repr

def PartTwo.complete (x : PartTwo) (asOf : Date) : Bool :=
  x.describesEndUserAvailabilityInPartOneState && x.supportingMarketingDetails &&
    x.firstAvailability.Valid && asOf.Valid && decide (x.firstAvailability ≤ asOf) &&
    x.relevantAdditionalInformation && x.signedResponsibility

inductive Medium where
  | paper | electronic | online (identifiable easyNavigation monitoredAvailabilityAndAccess : Bool)
  deriving DecidableEq, Repr

def Medium.acceptable : Medium → Bool
  | .online a b c => a && b && c
  | _ => true

structure Declaration where
  goodsOrType : String
  claimedOrigin : MemberState
  first : Signer
  second : Signer
  canSupplySupportingEvidence : Bool
  partOne : PartOne
  partTwo : PartTwo
  unionOfficialLanguage : Bool
  destinationLanguageOrTranslation : Bool
  updated : Bool
  medium : Medium
  suppliedPerDestinationRequirements : Bool
  deriving Repr

/-- Art. 4(1)-(5): supply is voluntary. The signatories are responsible for accuracy,
    including translation; verification of the information is governed by Art. 5(4).
    The destination's requirements here concern how the declaration is supplied. -/
def Declaration.conforms (d : Declaration) (day : Date) : Bool :=
  signatoriesAllowed d.first d.second d.canSupplySupportingEvidence &&
    d.partOne.complete && d.partTwo.complete day && d.unionOfficialLanguage &&
    d.destinationLanguageOrTranslation && d.updated && d.medium.acceptable &&
    d.suppliedPerDestinationRequirements

/-- Art. 4(6): attaching the mutual-recognition declaration to a required EU declaration
    of conformity is optional and does not substitute for the latter. -/
def attachmentAvailable (unionActRequiresConformityDeclaration : Bool) : Bool :=
  unionActRequiresConformityDeclaration

/-- Art. 4(2): allocate responsibility for the content, accuracy and translations of each
    signed part; any liability is in accordance with national law. -/
def responsibleForPart (d : Declaration) (secondPart : Bool) : Signer :=
  if secondPart then d.second else d.first

/-- Art. 5(1),(2). Prompt contact identifies the goods and the applicable rule or
    authorisation procedure, the assessment and the voluntary declaration option. -/
structure OpeningNotice where
  contactedWithoutDelay : Bool
  assessmentAnnounced : Bool
  goodsIdentified : Bool
  ruleOrProcedureSpecified : Bool
  declarationOptionExplained : Bool
  deriving Repr

def OpeningNotice.complete (n : OpeningNotice) : Bool :=
  n.contactedWithoutDelay && n.assessmentAnnounced && n.goodsIdentified &&
    n.ruleOrProcedureSpecified && n.declarationOptionExplained

/-- Art. 5(4),(5): the declaration must cover this product/type and claimed origin.
    The evidentiary result concerns lawful marketing only. A necessary
    request to check a conforming declaration does not reopen the general evidence route.
    With no such request the declaration suffices by itself. -/
inductive EvidencePath where | generalAssessment | verificationOutstanding | sufficientLawfulMarketing
  deriving DecidableEq, Repr

def evidencePath (c : Case) (d : Option Declaration) (day : Date) (verificationRequested verified : Bool) :
    EvidencePath :=
  if d.any (fun x => x.goodsOrType == c.goodsOrType && x.claimedOrigin == c.marketing.origin && x.conforms day) then
    if verificationRequested && !verified then .verificationOutstanding else .sufficientLawfulMarketing
  else .generalAssessment

inductive Request where | verifyDeclaration | otherProofOfLawfulMarketing | goodsCharacteristicsForPublicInterest
  deriving DecidableEq, Repr

/-- Art. 5(4),(5),(7): when a declaration exists, other evidence cannot be demanded
    to prove lawful marketing. Separate inquiry into characteristics for protection of public
    interests is preserved (Art. 5(1)). -/
def mayRequest (path : EvidencePath) (kind : Request) (necessary : Bool) : Bool :=
  necessary && match kind with
    | .verifyDeclaration => path != .generalAssessment
    | .otherProofOfLawfulMarketing => path == .generalAssessment
    | .goodsCharacteristicsForPublicInterest => true

/-- Art. 5(7), Art. 10(3): the verification request can go directly to the origin
    authority or via its Product Contact Point when information supplied needs checking. -/
def mayContactOrigin (providedInformationNeedsVerification : Bool) : Bool :=
  providedInformationNeedsVerification

/-- Art. 5(8): take due account of every submitted assessment-body report or certificate.
    Accreditation must cover the appropriate field to bar refusal on competence grounds. -/
def reportTreatment (submitted tookDueAccount accreditedForField refusedForCompetence : Bool) : Bool :=
  !submitted || (tookDueAccount && !(accreditedForField && refusedForCompetence))

/-- Arts. 5(6),(9), 8(4), 9(4), 10(3). Deadlines exclude the triggering day and the
    applicable Saturdays, Sundays and public holidays (Regulation 1182/71, Arts. 2, 3).
    Use the calendar applicable to the institution/person taking the action. -/
def deadline (holidays : List Date) (trigger : Date) (workingDays : Nat) : Date :=
  Date.ofDays (nthWorkingDayAfter holidays trigger.toDays workingDays)

def within (holidays : List Date) (trigger event : Date) (workingDays : Nat) : Bool :=
  trigger.Valid && event.Valid && decide (trigger ≤ event ∧ event ≤ deadline holidays trigger workingDays)

/-- Art. 5(6): a minimum opportunity for documents, arguments or comments.
    Compare the allowed last day, not the date of an early voluntary submission. -/
def responseWindow (holidays : List Date) (request lastDayAllowed : Date) : Bool :=
  request.Valid && lastDayAllowed.Valid && decide (deadline holidays request 15 ≤ lastDayAllowed)

/-- Art. 3(14), Art. 5(1),(10),(11); Art. 36 TFEU and Cassis de Dijon, 120/78.
    The authorities determine equivalence of protection, legitimacy, suitability and necessity.
    A rule serving a legitimate end cannot justify a restriction if the goods already give
    adequate protection. Treaty prohibitions on discrimination/disguised restrictions apply. -/
structure Justification where
  legitimateGround : Bool
  alreadyAdequatelyProtected : Bool
  suitable : Bool
  necessary : Bool
  arbitraryDiscriminationOrDisguisedRestriction : Bool
  deriving Repr

def Justification.allowsRestriction (j : Justification) : Bool :=
  j.legitimateGround && !j.alreadyAdequatelyProtected && j.suitable && j.necessary &&
    !j.arbitraryDiscriminationOrDisguisedRestriction

/-- Art. 5(9)-(12): detailed reasons, including state-of-the-art changes when relevant,
    an operator's relevant arguments if any, proportionality evidence and both forms of redress. -/
structure Reasons where
  sufficientlyDetailed : Bool
  ruleAndPublicGround : Bool
  technicalOrScientificEvidence : Bool
  relevantChangesExist : Bool
  relevantChangesIncluded : Bool
  operatorMadeRelevantArguments : Bool
  argumentsSummarised : Bool
  suitabilityAndNecessityEvidence : Bool
  nationalRemediesAndTimeLimits : Bool
  solvitAndOpinionProcedure : Bool
  deriving Repr

def Reasons.complete (r : Reasons) : Bool :=
  r.sufficientlyDetailed && r.ruleAndPublicGround && r.technicalOrScientificEvidence &&
    (!r.relevantChangesExist || r.relevantChangesIncluded) &&
    (!r.operatorMadeRelevantArguments || r.argumentsSummarised) && r.suitabilityAndNecessityEvidence &&
    r.nationalRemediesAndTimeLimits && r.solvitAndOpinionProcedure

inductive AssessmentResult where
  | outsideProcedure | establishOriginMarketing | restrictionUnjustified
  | decisionDraftIncomplete | restrictionSupported
  deriving DecidableEq, Repr

/-- Arts. 2, 4 and 5(1),(4),(5),(8),(10)-(12). Evaluate a proposed restriction where
    other procedural safeguards (hearing and report treatment) are honoured. A conforming
    declaration with necessary verification completed establishes marketing without further
    proof. An operator can equally establish it by other evidence without a declaration.
    Protection and proportionality remain independent whichever evidence route was used.
    This result addresses the grounds and draft notice, before the Art. 5(9),(13) service. -/
def assessRestriction (c : Case) (day : Date) (competentStep : Bool) (d : Option Declaration)
    (verificationRequested verified alternativeMarketingEstablished : Bool)
    (j : Justification) (r : Reasons) : AssessmentResult :=
  if !c.candidate day competentStep then .outsideProcedure
  else
    let path := evidencePath c d day verificationRequested verified
    let established := path == .sufficientLawfulMarketing || alternativeMarketingEstablished
    if !established then .establishOriginMarketing
    else if !j.allowsRestriction then .restrictionUnjustified
    else if !r.complete then .decisionDraftIncomplete else .restrictionSupported

/-- Art. 6(1): serious risk requiring rapid intervention under normal or reasonably
    foreseeable use can have delayed effects. The second ground requires a general prohibition
    of the goods or type in the destination on public-morality or public-security grounds. -/
structure Suspension where
  assessing : Bool
  normalOrForeseeableUse : Bool
  seriousHealthSafetyOrEnvironmentalRisk : Bool
  rapidInterventionNeeded : Bool
  generallyProhibited : Bool
  moralityOrPublicSecurity : Bool
  deriving Repr

def Suspension.riskGround (s : Suspension) : Bool :=
  s.normalOrForeseeableUse && s.seriousHealthSafetyOrEnvironmentalRisk && s.rapidInterventionNeeded

def Suspension.permitted (s : Suspension) : Bool :=
  s.assessing && (s.riskGround || (s.generallyProhibited && s.moralityOrPublicSecurity))

/-- Art. 5(3),(9),(13). Before notification the decision has no effect; defective
    reasons/procedure and the availability of national review are distinct from this temporal
    bar. Notification is to the operator. Delayed notification to peers cannot advance it. -/
structure DecisionNotice where
  adopted : Date
  operatorNotified : Option Date
  deriving Repr

def DecisionNotice.reached (n : DecisionNotice) (asOf : Date) : Bool :=
  n.adopted.Valid && asOf.Valid && n.operatorNotified.any
    (fun d => decide (d.Valid ∧ n.adopted ≤ d ∧ d ≤ asOf))

inductive Access where
  | outsideProcedure | underPriorAuthorisation | temporarilySuspended | restrictionNotified
  | mayMarket
  deriving DecidableEq, Repr

/-- Art. 5(3),(13), Art. 6(1): ordinary supply continues during assessment, subject to
    an actual lawful suspension or the prior-authorisation exception. The latter only removes
    this interim entitlement; it does not determine the authorisation under national law.
    A notified decision includes one adopted on completion of this assessment. -/
def interimAccess (c : Case) (day : Date) (competentStep priorAuthorisation : Bool)
    (suspended : Option Suspension) (decision : Option DecisionNotice) : Access :=
  if !c.candidate day competentStep then .outsideProcedure
  else if decision.any (fun n => n.reached day) then .restrictionNotified
  else if suspended.any Suspension.permitted then .temporarilySuspended
  else if priorAuthorisation then .underPriorAuthorisation else .mayMarket

/-- Art. 5(9), Art. 6(2), Art. 7 and Art. 11: a RAPEX (now Safety Gate) or RASFF
    notification that is independently required may replace the ICSMS notification only
    when it expressly serves both purposes and includes the required supporting evidence.
    From 13 December 2024 see 2023/988 Arts. 25, 50 and Annex. ICSMS continues under
    2019/1020 Arts. 34, 39. The operator must still be notified. -/
structure PeerNotice where
  icsms : Bool
  requiredAlertActuallySent : Bool
  alertExpresslyDualPurpose : Bool
  supportingEvidenceIncluded : Bool
  deriving Repr

def PeerNotice.channel (n : PeerNotice) : Bool :=
  n.icsms || (n.requiredAlertActuallySent && n.alertExpresslyDualPurpose && n.supportingEvidenceIncluded)

def finalNotification (holidays : List Date) (n : DecisionNotice) (operatorWithoutDelay : Bool)
    (peersReceived : Date) (commissionAndOtherStates : Bool) (route : PeerNotice) : Bool :=
  n.operatorNotified.any (fun d => n.reached d) && operatorWithoutDelay &&
    within holidays n.adopted peersReceived 20 && commissionAndOtherStates && route.channel

def suspensionNotification (s : Suspension) (operatorImmediately peersImmediately
    detailedRiskJustification : Bool) (route : PeerNotice) : Bool :=
  operatorImmediately && peersImmediately && route.channel && (!s.riskGround || detailedRiskJustification)

/-- Art. 5(6): even a holiday-free response period cannot end fewer than fifteen calendar
    days after the authority's request. -/
theorem response_not_shorter_than_fifteen_days (h : List Date) (d : Date) :
    d.toDays + 15 ≤ (deadline h d 15).toDays := by
  simpa [deadline, Date.toDays_ofDays] using ServicesDirective.nthWorkingDayAfter_ge h d.toDays 15

/-- Art. 5(4): once a declaration establishes lawful marketing, the authority cannot
    demand independent proof of marketing from another economic operator. -/
theorem sufficient_excludes_other_marketing_proof (n : Bool) :
    mayRequest .sufficientLawfulMarketing .otherProofOfLawfulMarketing n = false := by
  simp [mayRequest]

/-- Art. 5(13): even adoption on a valid date cannot give an unnotified decision effect. -/
theorem unnotified_never_effective (adopted asOf : Date) :
    (DecisionNotice.mk adopted none).reached asOf = false := by simp [DecisionNotice.reached]

/-- Art. 6(1): urgency alone cannot suspend access under the risk limb. -/
theorem no_ground_no_suspension (s : Suspension) (risk : s.riskGround = false)
    (ban : s.generallyProhibited = false) : s.permitted = false := by
  simp [Suspension.permitted, risk, ban]

/-- Art. 8(1)-(3): either centre may request an opinion, following referral by the affected
    operator, while SOLVIT is handling the case. Both centres must provide the relevant file. -/
inductive Requester where | homeCentre | leadCentre | operatorDirectly | other
  deriving DecidableEq, Repr

def opinionTriggered (affectedOperatorReferred duringSolvit : Bool) (who : Requester) : Bool :=
  affectedOperatorReferred && duringSolvit && (who == .homeCentre || who == .leadCentre)

def opinionFile (homeProvided leadProvided notifiedDecisionAndSolvitFileConsidered : Bool) : Bool :=
  homeProvided && leadProvided && notifiedDecisionAndSolvitFileConsidered

/-- Art. 8(3),(4): a necessary request to the relevant centre for material from the operator
    or decision authority. Its promptness is a separate procedural duty. Only actual necessary
    waiting time is excluded. Other administrative delay cannot stop the clock. -/
structure InformationWait where
  requested : Date
  received : Option Date
  necessaryAndThroughRelevantCentre : Bool
  deriving Repr

/-- Art. 8(4): date-level convention for a necessary wait: exclude the working dates from
    the request inclusive until receipt exclusive, and count the receipt day. A same-day
    exchange takes no whole day. A pending request is assessed only through the observation
    date. Invalid or pre-referral episodes contribute no excluded days. -/
def InformationWait.daysThrough (w : InformationWait) (referral asOf : Date) : List Date :=
  if !w.necessaryAndThroughRelevantCentre || !w.requested.Valid ||
      !(referral ≤ w.requested) || !(w.requested ≤ asOf) ||
      !w.received.all (fun r => decide (r.Valid ∧ w.requested ≤ r)) then []
  else
    let stop := min (asOf.toDays + 1) ((w.received.map Date.toDays).getD (asOf.toDays + 1))
    (List.range (stop - w.requested.toDays)).map (fun i => Date.ofDays (w.requested.toDays + i))

/-- Art. 8(4). The deadline as ascertainable on a date. Overlapping waits cannot count
    the same day twice; days on which the institution does not work are already excluded.
    A later information request cannot revive an expired period. -/
def opinionDeadline (holidays : List Date) (receivedRequest asOf : Date)
    (waits : List InformationWait) : Date :=
  deadline (holidays ++ waits.flatMap (fun w => w.daysThrough receivedRequest asOf)) receivedRequest 45

inductive OpinionStatus where
  | outsideProcedure | noOpinionRequired | withinTime | late
  deriving DecidableEq, Repr

/-- Art. 8(4),(5). At issue (or on a monitoring date), distinguish the deadline from the
    exception when the Commission has been informed during the assessment that the case was
    solved. The obligation to issue an opinion does not depend on favourable merits. -/
def opinionStatus (triggered : Bool) (holidays : List Date) (receivedRequest asOf : Date)
    (waits : List InformationWait) (informedSolvedDuringAssessment : Bool) : OpinionStatus :=
  if !triggered || !receivedRequest.Valid || !asOf.Valid || !(receivedRequest ≤ asOf) then .outsideProcedure
  else if informedSolvedDuringAssessment then .noOpinionRequired
  else if asOf ≤ opinionDeadline holidays receivedRequest asOf waits then .withinTime else .late

/-- Art. 8(2)-(6). Additional material must be sought without undue delay when necessary.
    Where appropriate identify concerns or recommend solutions. Communicate via the centre
    to the operator and competent authorities, send to all States via ICSMS, and take account
    in SOLVIT. The opinion does not annul the national decision. -/
structure OpinionHandling where
  assessesCompatibilityWithPrincipleAndRegulation : Bool
  bothCentresProvidedRelevantDocuments : Bool
  consideredDecisionAndSolvitDocuments : Bool
  additionalMaterialNeeded : Bool
  promptlyRequestedViaRelevantCentre : Bool
  concernsOrRecommendationsAppropriate : Bool
  concernsOrRecommendationsIncluded : Bool
  viaCentreToOperatorAndRelevantAuthorities : Bool
  allStatesViaSystem : Bool
  takenIntoAccountInSolvit : Bool
  deriving Repr

def OpinionHandling.compliant (h : OpinionHandling) : Bool :=
  h.assessesCompatibilityWithPrincipleAndRegulation && h.bothCentresProvidedRelevantDocuments &&
    h.consideredDecisionAndSolvitDocuments && (!h.additionalMaterialNeeded || h.promptlyRequestedViaRelevantCentre) &&
    (!h.concernsOrRecommendationsAppropriate || h.concernsOrRecommendationsIncluded) &&
    h.viaCentreToOperatorAndRelevantAuthorities && h.allStatesViaSystem && h.takenIntoAccountInSolvit

/-- Art. 9(1),(2): designation, maintenance and sufficient capacity, delivery in accordance
    with the Single Digital Gateway Regulation and all three groups of online information. -/
structure ContactPoint where
  designatedAndMaintained : Bool
  adequatePowersAndResources : Bool
  gatewayCompliant : Bool
  recognitionAndAssessmentExplainedOnline : Bool
  directContactsIncludingSupervisoryAuthorities : Bool
  remediesAndProceduresIncludingSolvitOnline : Bool
  deriving Repr

def ContactPoint.compliant (c : ContactPoint) : Bool :=
  c.designatedAndMaintained && c.adequatePowersAndResources && c.gatewayCompliant &&
    c.recognitionAndAssessmentExplainedOnline && c.directContactsIncludingSupervisoryAuthorities &&
    c.remediesAndProceduresIncludingSolvitOnline

inductive Enquirer where | operator | authorityOfOtherState | other
  deriving DecidableEq, Repr

/-- Art. 9(3)-(5): necessary supplementary enquiries by operators or a foreign competent
    authority; useful product-specific national rules, procedures or prior authorisation
    information. Free response within 15 working days of receipt. -/
def contactReplyRequired (enquirer : Enquirer) (neededBeyondOnlineInformation : Bool) : Bool :=
  enquirer != .other && neededBeyondOnlineInformation

def contactReplyComplies (holidays : List Date) (receipt reply : Date) (feeCents : Nat)
    (providedUsefulSupplement : Bool) : Bool :=
  feeCents == 0 && providedUsefulSupplement && within holidays receipt reply 15

/-- Art. 10(1),(2): Commission coordinates exchange of information, best practices, officials,
    training and awareness and supports cross-border contact points; authorities and points
    from each Member State participate. -/
def cooperationDuties (coordinatesInformationAndBestPractice supportsPointsAndCrossBorderWork
    coordinatesOfficialsTrainingAndAwareness authoritiesParticipate pointsParticipate : Bool) : Bool :=
  coordinatesInformationAndBestPractice && supportsPointsAndCrossBorderWork &&
    coordinatesOfficialsTrainingAndAwareness && authoritiesParticipate && pointsParticipate

/-- Art. 10(3), Art. 5(7): once requested, origin authority must provide the relevant
    verification material within 15 working days, including if contact points assist.
    This is distinct from the period the operator is guaranteed by Art. 5(6). -/
def verificationReply (holidays : List Date) (receipt reply : Date) (relevantInformation : Bool) : Bool :=
  relevantInformation && within holidays receipt reply 15

/-- Art. 11(1),(2), Art. 15(1),(2): use ICSMS for Arts. 5, 6 and 10 subject to Art. 7;
    Commission specifies its details and functions by implementing act with the committee
    and the examination procedure in Art. 5 of Regulation 182/2011. See 2020/1668. -/
def implementingActComplies (specifiesSystemDetailsAndFunctions committeeAssists
    examinationProcedure : Bool) : Bool :=
  specifiesSystemDetailsAndFunctions && committeeAssists && examinationProcedure

inductive Activity where
  | awareness | educationOrTraining | exchangeOfficialsOrPractices | cooperationAndSupport
  | mutualRecognitionData | other
  deriving DecidableEq, Repr

/-- Art. 12(1)-(3): permitted purposes, direct implementation or eligible entrusted entity
    (Financial Regulation Art. 62(1)(c)), annual appropriation by the budgetary authority
    within the financial framework. See recast 2024/2509, Art. 279 and Annex II. -/
def financingAvailable (a : Activity) (directOrEligibleEntrusted financialRulesFollowed
    annualAppropriationWithinFramework : Bool) : Bool :=
  a != .other && directOrEligibleEntrusted && financialRulesFollowed && annualAppropriationWithinFramework

/-- Art. 13(1): prevent irregularities and conduct effective checks. Recover wrongly paid
    amounts if detected; appropriate administrative and financial penalties must be effective,
    proportionate and dissuasive. Controls do not themselves establish an irregularity. -/
def financialProtection (prevention effectiveChecks wronglyPaidDetected recovered
    penaltiesAppropriate penaltiesMeetStandards : Bool) : Bool :=
  prevention && effectiveChecks &&
    (!wronglyPaidDetected || recovered) && (!penaltiesAppropriate || penaltiesMeetStandards)

inductive AuditTarget where | grantBeneficiary | contractor | subcontractor | other
  deriving DecidableEq, Repr

/-- Art. 13(2)-(4): Commission/representatives and Court of Auditors may conduct
    documentary and on-site audits of all three recipient classes. OLAF can investigate
    suspected fraud, corruption or other illegal activity under 883/2013 and 2185/96.
    Required instruments expressly confer the powers of all three institutions. -/
def auditPower (target : AuditTarget) (receivedUnionFunds : Bool) : Bool :=
  target != .other && receivedUnionFunds

def olafMayInvestigate (connectedFundedGrantDecisionAgreementOrContract
    investigatesFraudCorruptionOrOtherIllegality financialInterestsAffected
    regulatoryProceduresFollowed : Bool) : Bool :=
  connectedFundedGrantDecisionAgreementOrContract && investigatesFraudCorruptionOrOtherIllegality &&
    financialInterestsAffected && regulatoryProceduresFollowed

def auditClause (coveredInternationalAgreementContractOrGrant expresslyEmpowersCommission
    expresslyEmpowersCourtOfAuditors expresslyEmpowersOLAF : Bool) : Bool :=
  !coveredInternationalAgreementContractOrGrant ||
    (expresslyEmpowersCommission && expresslyEmpowersCourtOfAuditors && expresslyEmpowersOLAF)

/-- Art. 14: fixed statutory evaluation dates; the first was 20 April 2025. Actual
    publication of the 2026 evaluation does not restart the four-year cycle. -/
def evaluationDate (cycle : Nat) : Date := ⟨2025 + 4 * cycle, 4, 20⟩

def evaluationComplies (cycle : Nat) (submitted : Date) (assessedObjectives usedSystemAndCollectedData
    parliament council economicAndSocialCommittee : Bool) : Bool :=
  submitted.Valid && decide (submitted ≤ evaluationDate cycle) && assessedObjectives &&
    usedSystemAndCollectedData && parliament && council && economicAndSocialCommittee

/-- Art. 14(2): additional national information on free movement, effectiveness or contact
    points may be requested; it is not a precondition for completing the evaluation. -/
def optionalEvaluationRequest (relevantEvidenceOrContactPointAssessment : Bool) : Bool :=
  relevantEvidenceOrContactPointAssessment

/-- Art. 9(4),(5): a timely and informative response still fails if the point charges a fee. -/
theorem fee_precludes_compliance (hol : List Date) (r d : Date) (cents : Nat)
    (positive : 0 < cents) (useful : Bool) : contactReplyComplies hol r d cents useful = false := by
  have h : cents ≠ 0 := Nat.ne_of_gt positive
  simp [contactReplyComplies, beq_eq_false_iff_ne.mpr h]

end EuLaw.InternalMarket.GoodsRecognition
