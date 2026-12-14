import EuLawLean.Consumer.GeoBlocking
import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) 2017/1128: cross-border portability of online content services

Source: <https://eur-lex.europa.eu/eli/reg/2017/1128/oj> and consolidated text
<https://eur-lex.europa.eu/eli/reg/2017/1128/2017-06-30/eng> (02017R1128-20170630).
CELLAR lists no amending act. English corrigendum 32017R1128R(01) corrected the dates in
Arts. 9(2), 10 and 11(2); 32017R1128R(02) is an Italian corrigendum.

The case is evaluated for the consumer's actual and stable Member State of residence and a
particular stay. Territorial application on that date and the limited nature of the stay
are facts; the Regulation sets no uniform number of travel days. The checks concern the
provider's obligations. Network operation and the full data protection framework are outside
scope. Considerations such as the effectiveness of evidence and adequate notice are findings.
-/

namespace EuLaw.Consumer.OnlineContentPortability

open EuLaw.Time EuLaw.Time.Reg1182_71

/-- Art. 11(1): entry into force on the twentieth day following OJ publication, 30 June 2017. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce ⟨2017, 6, 30⟩ (some .twentiethDay)

/-- Art. 11(2) as corrected: first day of application. -/
def applicationDate : Date := ⟨2018, 4, 1⟩

/-- Art. 1(1), Art. 2(3),(4): position relative to the subscriber's actual and stable home
    Member State. Another covered State counts only for a stay of limited duration. -/
inductive Location where
  | atHome | temporarilyInAnotherMemberState | permanentMove | outsideCoveredStates
  deriving DecidableEq, Repr

/-- Art. 2(5): an audiovisual media service, or a service whose main feature is access to
    and use of protected works, other protected subject matter or broadcasts. -/
inductive ContentKind where
  | audiovisualMedia | protectedContentAsMainFeature | other
  deriving DecidableEq, Repr

/-- Arts. 2(1), 3(1), 6 and recital 18: monetary consideration may be paid through a bundle.
    A mandatory public broadcasting fee alone does not count as paying for this online service. -/
inductive Payment where
  | direct | throughBundle | mandatoryBroadcastFeeOnly | free
  deriving DecidableEq, Repr

/-- Art. 3(1) and recital 18: services provided against payment of money. -/
def Payment.paid : Payment → Bool
  | .direct | .throughBundle => true
  | .mandatoryBroadcastFeeOnly | .free => false

/-- Arts. 1 and 2: one consumer contract and the service supplied on agreed terms in the
    home State. Only the natural-person and private-purpose criteria of `Customer` are used. -/
structure Subscription where
  customer : GeoBlocking.Customer
  contractEntitlesAccessAtHome : Bool
  lawfulOnlineServiceWithinArts56And57 : Bool
  portableInHomeState : Bool
  contentKind : ContentKind
  payment : Payment
  freeProviderOptedIn : Bool := false
  deriving Repr

/-- Art. 2(1),(2),(5),(6): the consumer's subscription to a lawfully supplied service that
    can already be accessed away from a fixed location in the home State. -/
def Subscription.coveredAtHome (s : Subscription) : Bool :=
  s.customer.isConsumer && s.contractEntitlesAccessAtHome && s.lawfulOnlineServiceWithinArts56And57 &&
    s.portableInHomeState && s.contentKind != .other

/-- Art. 1(1),(2), Art. 2 and Art. 11(2): this subscriber and the online service qualify
    for consideration on this trip. Taxation is outside the Regulation. -/
def Subscription.inScope (s : Subscription) (on : Date) (place : Location) (taxation : Bool) : Bool :=
  decide (applicationDate ≤ on) && !taxation && place == .temporarilyInAnotherMemberState && s.coveredAtHome

/-- Art. 5(1),(2), Art. 9(2): occasions for verifying residence. A subsequent repeat check
    on this basis requires reasonable doubts. It is not a new check on every trip. -/
inductive Occasion where
  | conclusion | renewal | existingContracts | duringContract (reasonableDoubts : Bool)
  deriving DecidableEq, Repr

/-- Art. 5(1)(a) to (k): evidence actually used. The basic instruments are those meeting the
    statutory descriptions (e.g. identity evidence confirming residence, a utility bill
    linked to the subscriber). IP evidence here concerns only the legal category of evidence. -/
inductive Means where
  | identity | paymentDetails | installedDevice | otherLicenceFee | communicationsContract
  | electoralRoll (publiclyAvailable : Bool) | localTaxes (publiclyAvailable : Bool) | utilityBill
  | billingAddress | postalAddress (inPublicOfficialRegister : Bool) | subscriberDeclaration
  | ipStateCheck (binaryResultOnly : Bool) | other
  deriving DecidableEq, Repr

/-- Art. 5(1)(a) to (h): evidence which can be used without another means; restricted
    electoral and tax information cannot be used. -/
def Means.primary : Means → Bool
  | .identity | .paymentDetails | .installedDevice | .otherLicenceFee | .communicationsContract
  | .utilityBill => true
  | .electoralRoll publicRecord | .localTaxes publicRecord => publicRecord
  | _ => false

/-- Art. 5(1),(2): conditions on each individual item. A non-public postal address may
    still accompany a primary means. Point (k) yields binary data only. -/
def Means.permitted : Means → Bool
  | .electoralRoll publicRecord | .localTaxes publicRecord => publicRecord
  | .ipStateCheck binary => binary
  | .other => false
  | _ => true

/-- Art. 5(1),(2): one or two reasonable, proportionate and effective means. Points (i)
    to (k) require a primary means unless the postal address used is in a public official
    register. On reasonable doubts during the contract, point (k) alone also suffices.
    The list contains one entry per means actually relied upon. -/
def verificationPermitted (occasion : Occasion) (means : List Means) (reasonableProportionateEffective : Bool) : Bool :=
  let occasionAllowed := match occasion with | .duringContract doubts => doubts | _ => true
  occasionAllowed && reasonableProportionateEffective && !means.isEmpty && decide (means.length ≤ 2) &&
    means.all Means.permitted && (means.any Means.primary || means.contains (.postalAddress true) ||
      (occasion == .duringContract true && means == [.ipStateCheck true]))

/-- Art. 5(1): a lawful verification never uses more than two means. -/
theorem at_most_two_means (occasion : Occasion) (ms : List Means) (r : Bool)
    (ok : verificationPermitted occasion ms r = true) : ms.length ≤ 2 := by
  simp only [verificationPermitted, Bool.and_eq_true, decide_eq_true_eq] at ok
  exact ok.1.1.2

/-- Art. 5(4),(5) and recital 29: the authorisation of each relevant rights holder and any
    withdrawal effective after reasonable notice. A contractual restriction on withdrawal
    cannot prevent the exercise of that right. -/
structure RightsPermission where
  authorised : Bool
  withdrawalEffectiveAfterReasonableNotice : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(4), recital 29: the subscriber contract is sufficient only if all rights holders
    for the content used by this provider have authorised portability without verification.
    `some` supplies the complete rights inventory. A missing or empty inventory supplies no
    affirmative authorisation. -/
def contractSuffices (holders : Option (List RightsPermission)) : Bool :=
  holders.any (fun hs => !hs.isEmpty && hs.all (fun h => h.authorised && !h.withdrawalEffectiveAfterReasonableNotice))

/-- Art. 5(4) and recital 29: each holder in a portfolio permitting reliance on the
    contract must have granted authorisation that has not been effectively withdrawn. -/
theorem contract_waiver_requires_each_holder {hs : List RightsPermission} {h : RightsPermission}
    (ok : contractSuffices (some hs) = true) (member : h ∈ hs) :
    h.authorised = true ∧ h.withdrawalEffectiveAfterReasonableNotice = false := by
  simp only [contractSuffices, Option.any_some, Bool.and_eq_true] at ok
  have found := List.all_eq_true.mp ok.2 h member
  simpa using found

/-- Arts. 5(1),(4), 6(1),(3) and 11(2): the provider must verify at conclusion and at
    each renewal of a covered subscription even without a current trip. An effective waiver
    permits the contract to establish residence. A free provider must have opted in. -/
def verificationDueAtConclusionOrRenewal (s : Subscription) (on : Date)
    (holders : Option (List RightsPermission)) : Bool :=
  decide (applicationDate ≤ on) && s.coveredAtHome && (s.payment.paid || s.freeProviderOptedIn) &&
    !contractSuffices holders

/-- Art. 5(3): on a lawful check, distinguish failure to provide necessary information that
    prevents verification from an inconclusive result, including a failure by the provider.
    At renewal and for existing contracts, recital 27 requires using sufficient information
    already held instead of requesting it again. -/
inductive CheckFinding where
  | confirmsResidence | nonProvisionOfNecessaryInformationPreventedVerification | inconclusive
  deriving DecidableEq, Repr

/-- Art. 5: evidence already valid for the current stage, or an assessment of an actual
    verification. No particular document or check must be requested on each trip. -/
inductive ResidenceEvidence where
  | alreadyEstablished | notYetEstablished
  | check (occasion : Occasion) (means : List Means) (reasonableProportionateEffective : Bool) (finding : CheckFinding)
  deriving Repr

/-- Art. 5(3),(4): the residence assessment, including whether the Regulation itself bars
    enabling access because the subscriber's non-provision prevented verification. -/
inductive ResidenceResult where
  | established | unresolved | barredByNonProvision
  deriving DecidableEq, Repr

/-- Art. 5(1) to (5): all rights holders' authorisation permits reliance on the contract.
    Otherwise the bar in para. 3 requires a lawful request and the specified causal failure. -/
def residenceResult (holders : Option (List RightsPermission)) (evidence : ResidenceEvidence) : ResidenceResult :=
  if contractSuffices holders then .established else match evidence with
  | .alreadyEstablished => .established
  | .notYetEstablished => .unresolved
  | .check occasion ms reasonable finding =>
    if !verificationPermitted occasion ms reasonable then .unresolved else match finding with
    | .confirmsResidence => .established
    | .nonProvisionOfNecessaryInformationPreventedVerification => .barredByNonProvision
    | .inconclusive => .unresolved

/-- Arts. 1, 3, 5 and 6: distinguish a provider outside the scheme, an outstanding residence
    assessment, the specific subscriber-caused bar, and an established portability duty. -/
inductive Portability where
  | outsideScope | freeServiceNotOptedIn | residenceUnresolved | mustNotEnableUnderRegulation | mustEnable
  deriving DecidableEq, Repr

/-- Arts. 3(1), 5(3),(4), 6(1),(3), 9(1) and 11(2): assess access on the date of use;
    an existing contract or an earlier licence does not itself exempt the service. An
    unresolved determination does not establish a right to refuse the subscriber under Art. 5(3). -/
def portability (s : Subscription) (on : Date) (place : Location) (taxation : Bool)
    (holders : Option (List RightsPermission)) (evidence : ResidenceEvidence) : Portability :=
  if !s.inScope on place taxation then .outsideScope
  else if !s.payment.paid && !s.freeProviderOptedIn then .freeServiceNotOptedIn
  else match residenceResult holders evidence with
    | .established => .mustEnable
    | .unresolved => .residenceUnresolved
    | .barredByNonProvision => .mustNotEnableUnderRegulation

/-- Art. 4: deemed sole place of provision, access and use when the service is supplied
    under the Regulation. The argument identifies the subscriber's home State in this case. -/
def deemedLocation {State : Type} (decision : Portability) (providedAccessedOrUsed : Bool)
    (home : State) : Option State :=
  if decision == .mustEnable && providedAccessedOrUsed then some home else none

/-- Art. 3(1): the portable contractual offer, compared with the offer under the same home
    subscription. Counts refer to allowed devices and users; the lists name domestic
    entitlements. Separately licensed extras are outside this comparison. -/
structure Offer where
  catalogue : List String
  deviceKinds : List String
  devices : Nat
  users : Nat
  functions : List String
  deriving Repr

/-- Art. 3(1): each home entitlement must remain accessible. Extra titles or capacity do
    not compensate for an unavailable domestic entitlement. -/
def Offer.retains (abroad home : Offer) : Bool :=
  home.catalogue.all abroad.catalogue.contains && home.deviceKinds.all abroad.deviceKinds.contains &&
    decide (home.devices ≤ abroad.devices) && decide (home.users ≤ abroad.users) &&
    home.functions.all abroad.functions.contains

/-- Art. 3(2) to (4): any extra portability fee (minor currency units), express agreement on
    home delivery quality, provider action and the required advance information. -/
structure Delivery where
  offer : Offer
  extraFee : Nat
  homeQualityExpresslyAgreed : Bool
  homeQualityMet : Bool
  providerActedToReduceQuality : Bool
  priorQualityInformationBasedOnAvailableFacts : Bool
  informationByAdequateProportionateMeans : Bool
  deriving Repr

/-- Art. 3 and Art. 6(3): evaluate delivery where portability is owed. Ordinary variation
    in quality is treated separately from a provider's action to reduce it. -/
def deliveryComplies (decision : Portability) (home : Offer) (d : Delivery) : Option Bool :=
  if decision != .mustEnable then none else some (d.offer.retains home && d.extraFee == 0 &&
    (!d.homeQualityExpresslyAgreed || d.homeQualityMet) && !d.providerActedToReduceQuality &&
    d.priorQualityInformationBasedOnAvailableFacts && d.informationByAdequateProportionateMeans)

/-- Art. 3(2): a compliant delivery under the Regulation cannot impose any portability fee. -/
theorem compliant_delivery_no_extra_charge (home : Offer) (d : Delivery)
    (h : deliveryComplies .mustEnable home d = some true) : d.extraFee = 0 := by
  simp [deliveryComplies] at h
  exact h.1.1.1.1.2

/-- Art. 6(2): opting in requires adequate, proportionate advance notice to subscribers,
    copyright and related-rights holders and holders of other rights in the content. -/
def freeOptInNoticeOK (priorToProvision subscribers copyrightAndRelated otherRights adequateProportionate : Bool) : Bool :=
  priorToProvision && subscribers && copyrightAndRelated && otherRights && adequateProportionate

/-- Arts. 5(5) and 7: terms contrary to the Regulation include bans, a fixed travel cap
    or a restriction preventing a holder from withdrawing authorisation on reasonable notice.
    The rule concerns applicable subscriber/provider or rights-holder/provider contracts
    irrespective of the law chosen; other defects in a contract are not assessed. -/
inductive ContractTerm where
  | bansPortability | fixedTimeCap | restrictsWithdrawal | otherwiseContrary | compatible
  deriving DecidableEq, Repr

/-- Art. 7(1),(2): whether this term of a covered contract is unenforceable on this ground. -/
def unenforceableTerm (term : ContractTerm) : Bool := term != .compatible

/-- Art. 8(2),(3): what has happened to the data collected under Art. 5. Once verification
    is complete, destruction must be immediate and irreversible. -/
structure VerificationData where
  onlyUsedToVerifyResidence : Bool
  disclosedToRightsHolderOrThirdParty : Bool
  retained : Bool
  stillNecessaryForVerification : Bool
  verificationComplete : Bool
  destroyedImmediatelyAndIrreversibly : Bool
  deriving Repr

/-- Art. 8(2),(3): purpose, recipients, retention and destruction of Art. 5 data. General
    data-processing law and the wider necessity and proportionality test of Art. 8(1) are
    additional requirements. -/
def VerificationData.complies (d : VerificationData) : Bool :=
  d.onlyUsedToVerifyResidence && !d.disclosedToRightsHolderOrThirdParty &&
    (!d.retained || d.stillNecessaryForVerification) &&
    (!d.verificationComplete || (!d.retained && d.destroyedImmediatelyAndIrreversibly))

/-- Art. 9(2) and corrigendum 32017R1128R(01): the fixed deadline for the paid-service
    transitional check is 2 June 2018. Art. 5(1) separately applies when a contract is
    concluded or renewed after application begins. For a free service the period runs from
    its first provision under Art. 6, for contracts predating that first provision. -/
def existingContractDeadline (holidays : List Date) (payment : Payment) (contractOn : Date)
    (firstProvisionUnderArt6 : Option Date) : Option Date :=
  if payment.paid then
    let deadline : Date := ⟨2018, 6, 2⟩
    if contractOn < deadline then some deadline else none
  else firstProvisionUnderArt6.bind fun first =>
    if applicationDate ≤ first ∧ contractOn < first then some (periodEndDate holidays first (.months 2)) else none

/-- Art. 10, first paragraph and corrigendum 32017R1128R(01): the Commission's first
    report has a fixed deadline. Subsequent assessments are required as needed. -/
def firstReviewDeadline : Date := ⟨2021, 4, 2⟩

/-- Art. 10: findings about a Commission assessment and the report submitted to both
    institutions. The assessment takes account of legal, technological and economic
    developments. The verification review covers new technology, standards and practices.
    Dates refer to the submission of the assessed report, including any accompanying proposal. -/
structure ReviewReport where
  assessedApplicationInLightOfDevelopments : Bool
  assessedResidenceVerification : Bool
  consideredSMEs : Bool
  consideredDataProtection : Bool
  reviewConsiderationNecessary : Bool
  consideredNeedForReview : Bool
  proposalAppropriate : Bool
  accompaniedByProposal : Bool
  parliament : Option Date
  council : Option Date
  deriving Repr

/-- Art. 10, second paragraph: the two conditional obligations have separate triggers. -/
def ReviewReport.contentsMet (r : ReviewReport) : Bool :=
  r.assessedApplicationInLightOfDevelopments && r.assessedResidenceVerification &&
    r.consideredSMEs && r.consideredDataProtection &&
    (!r.reviewConsiderationNecessary || r.consideredNeedForReview) &&
    (!r.proposalAppropriate || r.accompaniedByProposal)

/-- Art. 10: publishing a report or sending it to just one institution is insufficient. -/
def ReviewReport.firstReviewMet (r : ReviewReport) : Bool :=
  r.contentsMet && r.parliament.any (fun d => decide (d ≤ firstReviewDeadline)) &&
    r.council.any (fun d => decide (d ≤ firstReviewDeadline))

/-- Art. 10: when a proposal is appropriate, timely submission alone cannot suffice. -/
theorem first_review_requires_proposal (r : ReviewReport) (h : r.firstReviewMet = true)
    (appropriate : r.proposalAppropriate = true) : r.accompaniedByProposal = true := by
  simp [ReviewReport.firstReviewMet, ReviewReport.contentsMet, appropriate] at h
  exact h.1.1.2

/-! ## Art. 8 as a whole -/

/-- Art. 8(1): processing under the Regulation, in particular for verification, complies with
    the data protection rules (Directive 95/46 now read as the GDPR, and Directive 2002/58) and
    is limited to what is necessary and proportionate. -/
def processingLawful (dataProtectionCompliant necessaryAndProportionate : Bool) : Bool :=
  dataProtectionCompliant && necessaryAndProportionate

/-- Art. 8(1) to (3): the general requirements and the specific rules on Art. 5 data together. -/
def art8Complies (dataProtectionCompliant necessaryAndProportionate : Bool)
    (d : VerificationData) : Bool :=
  processingLawful dataProtectionCompliant necessaryAndProportionate && d.complies

/-- Art. 8(1): compliance with the specific rules does not cure disproportionate processing. -/
theorem proportionality_required (d : VerificationData) (b : Bool) :
    art8Complies b false d = false := by
  simp [art8Complies, processingLawful]

end EuLaw.Consumer.OnlineContentPortability
