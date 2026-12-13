import EuLawLean.Social.SocialSecurity
import EuLawLean.Institutions.AccessToDocuments

/-!
# General provisions of Regulation (EC) No 987/2009 (Title I)

Definitions, exchanges between institutions and with persons, legal value of documents,
provisional application of legislation and provisional benefits, provisional calculation,
administrative arrangements, prevention of overlapping, residence and aggregation of periods.

Source: Regulation (EC) No 987/2009 laying down the procedure for implementing Regulation (EC)
No 883/2004 (the implementing Regulation), <https://eur-lex.europa.eu/eli/reg/2009/987/oj>,
Arts. 1 to 11 and Art. 12(1) and (2), in the consolidated text `02009R0987-20261101`
retrieved from CELLAR on 12 December 2026, and the previous consolidated text
`02009R0987-20180101` for the provisions whose amended version does not apply yet. "Basic
Regulation" means Regulation (EC) No 883/2004.

## Versions

Regulation (EU) 2026/2359 (OJ L, 2026/2359, 27.10.2026) entered into force on 1 November 2026
and amended these articles with two dates of application, set out in Art. 97, second paragraph,
of the implementing Regulation as amended:

* from 1 November 2026 (point (1)): Art. 1(2), with the new points (ea) fraud and (eb)
  business trip; Art. 2(2a), (5) and (6); Art. 3(3) (deleted);
* from 2 November 2028 (point (2)(a)): Art. 5(2) to (5);
* not amended by Regulation 2026/2359: Art. 1(1), Art. 1(2)(a) to (e) and (f), Art. 2(1) to
  (4), Art. 3(1), (2) and (4), Art. 4, Art. 5(1), Arts. 6 to 12.

Until 1 November 2028 Art. 5 has four paragraphs (old Art. 5(2) doubt procedure, (3)
verification, (4) Administrative Commission); from 2 November 2028 it has five (new Art. 5(2)
missing mandatory information, (3) doubt procedure "without prejudice to Article 19a", (4)
verification, (5) Administrative Commission). In this module "Art. 5(4) (old)" and
"Art. 5(5) (new)" name the same rule. The 2 November 2028 stage is selected with `versionOn` of
`EuLawLean/Social/SocialSecurity.lean`; the 1 November 2026 stage with `firstStageDate`.

## What is modelled

1. Art. 1(2)(ea) and (eb): fraud and business trip, applicable from 1 November 2026; Art. 1(1)
   (the two Regulations, and the definitions of the basic Regulation for every other term) and
   Art. 1(2)(a) to (f) (access point, liaison body, document, Structured Electronic Document,
   transmission by electronic means, Audit Board).
2. Art. 2(2a), (3), (4) and (6): the exchange of data to detect changes and inaccuracies (from
   1 November 2026), the date of a claim submitted to an institution of the wrong Member State,
   the start of time limits where data go through a liaison body, decisions based on exchanged
   data.
3. Art. 3: the duty of the Member States to inform and provide user friendly services
   (para. 1), what a person must forward (para. 2), the data protection paragraph until
   31 October 2026 (para. 3, old), the time limit for forwarding information and issuing
   documents to persons and the content of a notice refusing benefits (para. 4); Art. 4(2) and
   (3), first sentence: transmissions between institutions or liaison bodies by electronic means,
   directly or through access points, under a common secure framework, and the preference for
   electronic means in communications with persons.
4. Art. 5: acceptance of documents (para. 1) with the case law of the Court of Justice on the
   binding effect of E 101 and A1 certificates; missing mandatory information (new para. 2, 30
   working days); which procedure applies to a doubt (Art. 5 or, from 2 November 2028, Art. 19a
   for documents on the applicable legislation); who verifies; the Administrative Commission
   (one month, six months).
5. Art. 6: the order of priority for the provisional legislation (para. 1), the provisional
   benefits (para. 2), the Administrative Commission (para. 3), retroactive competence (para. 4)
   and the reimbursement of benefits in kind (para. 5).
6. Art. 7: provisional award or calculation on request, recalculation.
7. Arts. 8 and 9: which administrative arrangements and agreed procedures apply.
8. Art. 10: division of the amounts not paid under strict application of anti-overlapping rules.
9. Art. 11: residence by common agreement on the centre of interests, the person's intention
   failing agreement (with Case C-255/13 I).
10. Art. 12(1) and (2): the institutions contacted, and the aggregation of periods without
    counting overlapping months twice.

Case law, fetched from CELLAR (operative parts read): C-2/05 Herbosch Kiere (26 January 2006),
C-620/15 A-Rosa Flussschiff (27 April 2017), C-359/16 Altun (Grand Chamber, 6 February 2018),
C-527/16 Alpenrind (6 September 2018), Joined Cases C-370/17 and C-37/18 Vueling (Grand
Chamber, 2 April 2020), C-255/13 I (5 June 2014). Only Alpenrind interprets Art. 5(1) of the
implementing Regulation; the others interpret Art. 11(1) and Art. 12a of Regulation (EEC)
No 574/72 (E 101 certificates).

Time limits: the day of the event does not count and months are calendar months under
Regulation (EEC, Euratom) No 1182/71 (Arts. 3(1), 3(2)(c), 3(4)), as in
`EuLawLean/Time/Reg1182_71.lean`; working days follow its Art. 2(2), counted with
`addWorkingDays` of `EuLawLean/Institutions/AccessToDocuments.lean`. Public holidays are an
input.

Assumptions (also stated at each definition):
* Regulation 1182/71 is applied to the time limits of the implementing Regulation, which has no
  rule of its own; the public holidays are those of the Member State of the institution that
  must act (Art. 2(1) of Regulation 1182/71), given as a list.
* "No earlier than one month following the date" (Art. 5(4) (old), 5(5) (new), Art. 6(3)) is
  read as: from the day after the end of the one-month period. The reading "on the same date one
  month later" gives a date at least one day earlier (`referral_after_month`).
* Art. 5(2) (new): the 30 working days run from the notification by the receiving institution.
* Art. 5(1) and the case law: the binding effect of an E 101 certificate on the institutions and
  courts of the host State, and the exception for fraud (Altun, Vueling), are assumed to carry
  over to A1 certificates under Art. 5(1) of the implementing Regulation; Alpenrind confirms the
  binding effect, not the fraud exception. Whether the issuing institution failed to decide
  "within a reasonable time" is an input: the 30 working days of Art. 19a(2) are not equated
  with it.
* Art. 6(1): the order of priority may designate a Member State whose institutions are not part
  of the difference of views; the text is silent and the model returns that State
  (`provisional_outside_dispute`).
* Art. 10 is read as dividing each benefit's own reduction under strict application by the
  number of benefits reduced, suspended or withdrawn, rounded down (in favour of the person). The
  other reading, pooling all reductions and sharing them equally, would not reduce the total and
  is shown to differ (`pooledReduction`).
* Art. 11: the assessments of the institutions are inputs; there is common agreement when they
  all designate the same Member State.
* Art. 12(2): periods are whole months, numbered from an arbitrary origin; a month covered by
  periods under two legislations is counted once ("provided that these periods do not
  overlap"). Which legislation keeps it is Art. 12(3) to (5), in
  `EuLawLean/Social/PensionProcedure.lean`.

Not modelled: Art. 2(1), (2) and (5) (principles and general duties); Art. 4(1) and (3),
second sentence (structure, content, format and practical arrangements of exchanges, laid down
by the Administrative Commission); the financial
settlement of Art. 6(5), first subparagraph, under Title IV, Chapter III; the content of
Annex 1 (input); the national rules on reduction, suspension or withdrawal (input to Art. 10).
The procedures for the applicable legislation (Arts. 15 to 21) are in
`EuLawLean/Social/ApplicableLegislationProcedure.lean`; Art. 12(3) to (6) in
`EuLawLean/Social/PensionProcedure.lean`; Art. 13 in `EuLawLean/Social/PeriodConversion.lean`;
Art. 14 in `EuLawLean/Social/SocialSecurity.lean`.
-/

namespace EuLaw.Social.ImplementingGeneralProvisions

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Social.SocialSecurity
open EuLaw.Institutions.AccessToDocuments (addWorkingDays addWorkingDays_mono le_addWorkingDays)

/-! ## Dates of application and time limits -/

/-- Art. 97, second paragraph, point (1): 1 November 2026, from which Art. 1(2), Art. 2(2a), (5)
    and (6), Art. 3(3) and Art. 19(2) and (3) apply in the version amended by Regulation (EU)
    2026/2359 (which entered into force on the same day). -/
def firstStageDate : Date := ⟨2026, 11, 1⟩

/-- The provisions of Art. 97, second paragraph, point (1), apply on the date. -/
def firstStageApplies (d : Date) : Bool := decide (firstStageDate ≤ d)

/-- The first stage applies before the second (`reformDate`, 2 November 2028). -/
theorem firstStage_of_reformed (d : Date) (h : versionOn d = .reformed) :
    firstStageApplies d = true := by
  unfold versionOn at h
  by_cases hd : reformDate ≤ d
  · have : firstStageDate ≤ d := Nat.le_trans (by decide) hd
    simp [firstStageApplies, this]
  · simp [hd] at h

/-- The day number at whose end a period of `n` months from `event` expires (Regulation
    1182/71, Arts. 3(2)(c) and 3(4)), with the public holidays `hol`. -/
def monthsEnd (hol : List Date) (event : Date) (n : Nat) : Nat := periodEnd hol event (.months n)

/-- The day number at whose end a period of `n` working days from `event` expires: the `n`-th
    working day after the day of the event (Regulation 1182/71, Arts. 2(2) and 3(1)). -/
def workingDaysEnd (hol : List Date) (event : Date) (n : Nat) : Nat :=
  addWorkingDays hol event.toDays n

/-- Assumption: "no earlier than one month following the date" (Art. 5(4) (old), Art. 5(5)
    (new), Art. 6(3)): the first day after the end of the one-month period. -/
def earliestReferral (hol : List Date) (event : Date) : Nat := monthsEnd hol event 1 + 1

/-- Art. 5(4) (old), Art. 5(5) (new), Art. 6(3): the Administrative Commission endeavours or
    seeks to reconcile the points of view within six months of the date on which the matter was
    brought before it; the day number at whose end that period expires. -/
def reconciliationEnd (hol : List Date) (referral : Date) : Nat := monthsEnd hol referral 6

/-- Art. 5(4) (old), 5(5) (new), 6(3): the matter may be brought before the Administrative
    Commission on day `day` (a day number). -/
def mayRefer (hol : List Date) (event : Date) (day : Nat) : Bool :=
  decide (earliestReferral hol event ≤ day)

/-- The reading adopted never allows a referral before the same date one month later. -/
theorem referral_after_month (hol : List Date) (event : Date) :
    (event.addMonths 1).toDays < earliestReferral hol event := by
  have := lastDay_le_periodEnd hol event (.months 1)
  simp only [Period.lastDay] at this
  simp only [earliestReferral, monthsEnd]
  omega

/-- A referral is never allowed on the day of the event or the following month's same day. -/
theorem no_referral_within_month (hol : List Date) (event : Date) (day : Nat)
    (h : day ≤ (event.addMonths 1).toDays) : mayRefer hol event day = false := by
  have := referral_after_month hol event
  simp only [mayRefer, decide_eq_false_iff_not]
  omega

/-! ## Art. 1: definitions -/

/-- Art. 1(2)(ea): the aim of an act or omission that may amount to fraud. -/
inductive FraudAim where
  /-- To obtain or receive social security benefits. -/
  | obtainBenefits
  /-- To avoid paying social security contributions. -/
  | avoidContributions
  /-- Any other aim. -/
  | other
  deriving DecidableEq, Repr

/-- An act or an omission to act. -/
structure Conduct where
  intentional : Bool
  aim : FraudAim
  /-- Contrary to the law of the Member State concerned, to the basic Regulation or to the
      implementing Regulation. -/
  unlawful : Bool
  deriving DecidableEq, Repr

/-- Art. 1(2)(ea), applicable from 1 November 2026 (Art. 97, second paragraph, point (1)(a)):
    fraud is any intentional act or omission, in order to obtain or receive benefits or to avoid
    paying contributions, contrary to national law, the basic or the implementing Regulation.
    Before that date the implementing Regulation had no definition: `none`. -/
def isFraud (d : Date) (c : Conduct) : Option Bool :=
  if firstStageApplies d then some (c.intentional && c.aim != .other && c.unlawful) else none

/-- The content of a temporary activity, for Art. 1(2)(eb). -/
inductive TripPurpose where
  | businessMeeting
  /-- Cultural and scientific events, conferences and seminars (for example academic
      research). -/
  | eventOrConference
  | training
  /-- Provision of services. -/
  | services
  /-- Delivery of goods. -/
  | goodsDelivery
  /-- Any other activity related to the business interests. -/
  | otherBusiness
  deriving DecidableEq, Repr

/-- A temporary activity as an employed or self-employed person in another Member State. -/
structure Trip where
  /-- Temporary and limited in time. -/
  limitedInTime : Bool
  /-- Related to the business interests of the employer or, for a self-employed person, of the
      person concerned. -/
  businessInterest : Bool
  purpose : TripPurpose
  deriving DecidableEq, Repr

/-- Art. 1(2)(eb), applicable from 1 November 2026: a business trip is a temporary activity
    limited in time and related to the business interests, excluding the provision of services
    or the delivery of goods, but including meetings, events, conferences, seminars and
    training. -/
def isBusinessTrip (d : Date) (t : Trip) : Bool :=
  firstStageApplies d && t.limitedInTime && t.businessInterest &&
    t.purpose != .services && t.purpose != .goodsDelivery

/-- Art. 1(2)(eb): providing services is never a business trip, however short. -/
theorem services_not_business_trip (d : Date) (t : Trip) (h : t.purpose = .services) :
    isBusinessTrip d t = false := by
  simp [isBusinessTrip, h]

/-- Art. 1(2)(ea): an unintentional error is never fraud. -/
theorem unintentional_not_fraud (d : Date) (c : Conduct) (h : c.intentional = false) :
    isFraud d c = none ∨ isFraud d c = some false := by
  unfold isFraud; split <;> simp [h]

/-- Art. 1(1)(a) and (b): the two Regulations that the implementing Regulation names. -/
inductive CoordinationRegulation where
  /-- Art. 1(1)(a): "basic Regulation", Regulation (EC) No 883/2004. -/
  | basic
  /-- Art. 1(1)(b): "implementing Regulation", Regulation (EC) No 987/2009 itself. -/
  | implementing
  deriving DecidableEq, Repr

/-- Art. 1(1)(a) and (b): the year and number of each Regulation. -/
def CoordinationRegulation.yearNumber : CoordinationRegulation → Nat × Nat
  | .basic => (2004, 883)
  | .implementing => (2009, 987)

/-- The terms used in the implementing Regulation: those that its Art. 1(2) defines, and any
    other term (`basicTerm`), for example "competent institution" or "member of the family". -/
inductive Art1Term where
  | accessPoint
  | liaisonBody
  | document
  | structuredElectronicDocument
  | electronicTransmission
  | fraud
  | businessTrip
  | auditBoard
  | basicTerm
  deriving DecidableEq, Repr

/-- Art. 1(1)(c) and (2): where a term is defined. Paragraph 2 gives definitions "in addition to"
    those of paragraph 1, so every other term takes the definition set out in the basic
    Regulation (Art. 1 of Regulation 883/2004). Fraud and business trip are defined only from
    1 November 2026 (`isFraud`, `isBusinessTrip`). -/
def Art1Term.definedIn : Art1Term → CoordinationRegulation
  | .basicTerm => .basic
  | _ => .implementing

/-- Art. 1(2)(a): the services offered by an entity. -/
structure RoutingEntity where
  /-- Point (i): an electronic contact point. -/
  electronicContactPoint : Bool
  /-- Point (ii): automatic routing based on the address. -/
  addressRouting : Bool
  /-- Point (iii): intelligent routing based on software that enables automatic checking and
      routing (for example an artificial intelligence application) and/or human intervention. -/
  intelligentRouting : Bool
  deriving DecidableEq, Repr

/-- Art. 1(2)(a): an access point is an entity providing all three services of points (i) to
    (iii) ("and"). -/
def isAccessPoint (e : RoutingEntity) : Bool :=
  e.electronicContactPoint && e.addressRouting && e.intelligentRouting

/-- Art. 1(2)(a): a mere electronic mailbox with address routing, without intelligent routing, is
    not an access point. -/
theorem mailbox_not_accessPoint (e : RoutingEntity) (h : e.intelligentRouting = false) :
    isAccessPoint e = false := by
  simp [isAccessPoint, h]

/-- Art. 1(2)(b): a body that may be a liaison body. -/
structure CandidateBody where
  /-- Designated by the competent authority of a Member State. -/
  designatedByCompetentAuthority : Bool
  /-- The number of branches of social security referred to in Art. 3 of the basic Regulation
      for which it is designated. -/
  branches : Nat
  /-- It responds to requests for information and assistance for the purposes of the
      application of the two Regulations. -/
  answersRequests : Bool
  /-- It has to fulfil the tasks assigned to it under Title IV of the implementing Regulation
      (financial provisions). -/
  titleIVTasks : Bool
  deriving DecidableEq, Repr

/-- Art. 1(2)(b): a liaison body is designated by the competent authority for one or more of the
    branches of Art. 3 of the basic Regulation, to respond to requests for information and
    assistance, and has to fulfil the tasks of Title IV. -/
def isLiaisonBody (b : CandidateBody) : Bool :=
  b.designatedByCompetentAuthority && decide (1 ≤ b.branches) && b.answersRequests &&
    b.titleIVTasks

/-- Art. 1(2)(b): a body that the competent authority did not designate is never a liaison body,
    whatever its tasks. -/
theorem undesignated_not_liaison (b : CandidateBody)
    (h : b.designatedByCompetentAuthority = false) : isLiaisonBody b = false := by
  simp [isLiaisonBody, h]

/-- Art. 1(2)(c) and (d): a set of data. -/
structure DataSet where
  /-- Structured in such a way that it can be exchanged electronically. -/
  structuredForExchange : Bool
  /-- Must be communicated in order to enable the operation of the basic Regulation and the
      implementing Regulation. -/
  requiredForOperation : Bool
  /-- In a format designed for the electronic exchange of information between Member States. -/
  interStateFormat : Bool
  /-- Held on an electronic medium (otherwise, for example, on paper). -/
  electronicMedium : Bool
  deriving DecidableEq, Repr

/-- Art. 1(2)(c): a document is a set of data, irrespective of the medium used, structured so
    that it can be exchanged electronically and which must be communicated to enable the
    operation of the two Regulations. -/
def isDocument (x : DataSet) : Bool := x.structuredForExchange && x.requiredForOperation

/-- Art. 1(2)(d): a Structured Electronic Document is any structured document in a format
    designed for the electronic exchange of information between Member States. -/
def isStructuredElectronicDocument (x : DataSet) : Bool := isDocument x && x.interStateFormat

/-- Art. 1(2)(c): "irrespective of the medium used": a document on paper is still a document. -/
theorem document_medium_irrelevant (x : DataSet) (b : Bool) :
    isDocument { x with electronicMedium := b } = isDocument x := rfl

/-- Art. 1(2)(c) and (d): every Structured Electronic Document is a document. -/
theorem sed_is_document (x : DataSet) (h : isStructuredElectronicDocument x = true) :
    isDocument x = true := by
  simp only [isStructuredElectronicDocument, Bool.and_eq_true] at h
  exact h.1

/-- Art. 1(2)(e): the carrier employed by a transmission. -/
inductive Carrier where
  | wires
  | radio
  | optical
  /-- Any other electromagnetic means. -/
  | otherElectromagnetic
  /-- A physical carrier such as post or courier. -/
  | physical
  deriving DecidableEq, Repr

/-- Art. 1(2)(e): a transmission of data. -/
structure Transmission where
  /-- The data are processed (including digital compression) by electronic equipment. -/
  electronicProcessing : Bool
  carrier : Carrier
  deriving DecidableEq, Repr

/-- Art. 1(2)(e): transmission by electronic means uses electronic equipment for the processing of
    data and employs wires, radio transmission, optical technologies or any other electromagnetic
    means. -/
def isElectronicTransmission (t : Transmission) : Bool :=
  t.electronicProcessing && t.carrier != .physical

/-- Art. 1(2)(f): the Audit Board is the body referred to in Art. 74 of the basic Regulation. -/
def auditBoardArticle : Nat := 74

/-! ## Art. 2: exchanges between institutions -/

/-- Art. 2(3): information, documents or claims submitted by a person. -/
structure Submission where
  /-- The Member State of the institution to which the person submitted them. -/
  submittedIn : MemberState
  /-- The Member State of the institution designated in accordance with the implementing
      Regulation. -/
  designatedIn : MemberState
  submittedOn : Date
  /-- The date on which the designated institution received them, after forwarding. -/
  receivedOn : Date
  deriving DecidableEq, Repr

/-- Art. 2(3): the submission was made in another Member State and must be forwarded without
    delay, indicating the date of initial submission. -/
def mustForward (s : Submission) : Bool := s.submittedIn != s.designatedIn

/-- Art. 2(3): the date binding on the designated institution: the date of initial
    submission. -/
def bindingDate (s : Submission) : Date := s.submittedOn

/-- Art. 2(3): a late transmission by another Member State's institution never counts against
    the person: the binding date does not depend on the date of receipt. -/
theorem bindingDate_ignores_forwarding (s : Submission) (r : Date) :
    bindingDate { s with receivedOn := r } = bindingDate s := rfl

/-- Art. 2(3), last sentence: an institution is not held liable, nor deemed to have taken a
    decision by its failure to act, where the failure results from the late transmission by
    another Member State's institution. `deemedByNationalLaw`: national law would treat the
    silence as a decision. -/
def deemedDecision (deemedByNationalLaw lateTransmission : Bool) : Bool :=
  deemedByNationalLaw && !lateTransmission

/-- Art. 2(4): the day from which the time limit for responding to a claim runs: receipt by the
    liaison body of the Member State of destination where the data are transferred through it,
    as if the institution had received the claim. -/
def responseLimitStart (viaLiaisonBody : Bool) (liaisonReceipt institutionReceipt : Date) :
    Date :=
  if viaLiaisonBody then liaisonReceipt else institutionReceipt

/-- Art. 2(2a), applicable from 1 November 2026: an exchange of data to detect changes in
    circumstances or inaccuracies, individual or on many persons at once, is allowed if the
    request and the response are necessary and proportionate. Before that date the paragraph
    did not exist. -/
def verificationExchangeAllowed (d : Date) (necessary proportionate : Bool) : Bool :=
  firstStageApplies d && necessary && proportionate

/-- Art. 2(6), second subparagraph (from 1 November 2026): a decision based on data from such an
    exchange must rest on sufficient evidence and be subject to effective remedies. -/
def exchangeDecisionLawful (sufficientEvidence effectiveRemedy : Bool) : Bool :=
  sufficientEvidence && effectiveRemedy

/-! ## Art. 3: persons concerned and institutions -/

/-- Art. 3(3) (old), on the protection of personal data, applies until 31 October 2026; it is
    deleted from 1 November 2026 (Art. 97, second paragraph, point (1)(c)). -/
def oldArt3_3Applies (d : Date) : Bool := !firstStageApplies d

/-- Art. 3(4), second subparagraph: a decision notified to a claimant residing or staying in
    another Member State. -/
structure DecisionNotice where
  refusal : Bool
  statesReasons : Bool
  statesRemedies : Bool
  statesAppealPeriods : Bool
  /-- Notified directly or through the liaison body of the Member State of residence or
      stay. -/
  notifiedDirectlyOrViaLiaison : Bool
  copyToOtherInstitutions : Bool
  deriving DecidableEq, Repr

/-- Art. 3(4): the notice is complete; a refusal also states the reasons, the remedies and the
    periods allowed for appeals. -/
def noticeComplete (n : DecisionNotice) : Bool :=
  n.notifiedDirectlyOrViaLiaison && n.copyToOtherInstitutions &&
    (!n.refusal || (n.statesReasons && n.statesRemedies && n.statesAppealPeriods))

/-- Art. 3(1): what a Member State provides to the persons concerned. -/
structure PublicInformation where
  /-- The necessary information on the changes introduced by the two Regulations, to enable the
      persons to assert their rights. -/
  informationOnChanges : Bool
  /-- User friendly services. -/
  userFriendlyServices : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1): the Member State meets its duty when it provides both. -/
def art3_1Met (p : PublicInformation) : Bool := p.informationOnChanges && p.userFriendlyServices

/-- Art. 3(2): the purposes for which a person may need to forward information, documents or
    supporting evidence to the relevant institution. -/
inductive EvidencePurpose where
  /-- To establish the person's situation or that of the family. -/
  | establishSituation
  /-- To establish or maintain the person's rights and obligations. -/
  | establishOrMaintainRights
  /-- To determine the applicable legislation and the person's obligations under it. -/
  | applicableLegislation
  /-- Any other purpose. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(2): a person to whom the basic Regulation applies is required to forward the
    information, documents or supporting evidence that are necessary for one of the purposes
    listed. -/
def personMustForward (purpose : EvidencePurpose) (necessary : Bool) : Bool :=
  necessary && purpose != .other

/-- Art. 3(2): nothing that is not necessary has to be forwarded, whatever the purpose. -/
theorem unnecessary_not_required (p : EvidencePurpose) : personMustForward p false = false := rfl

/-- Art. 3(4), first subparagraph: the relevant institutions forward the information and issue the
    documents to the persons concerned, to the extent necessary for the application of the two
    Regulations, without delay and in all cases within any time limit specified under the
    legislation of the Member State in question (`nationalLimit`, the last day allowed; `none`
    if that legislation sets none: "without delay" has no figure). -/
def issuedInTime (nationalLimit : Option Date) (issued : Date) : Bool :=
  match nationalLimit with
  | some l => decide (issued ≤ l)
  | none => true

/-- Art. 3(4), first subparagraph: a document issued after the national time limit is late. -/
theorem issued_after_limit_late (l issued : Date) (h : l < issued) :
    issuedInTime (some l) issued = false := by
  have h' : ¬ issued ≤ l := fun h2 => by
    have a : l.toDays < issued.toDays := h
    have b : issued.toDays ≤ l.toDays := h2
    omega
  simp [issuedInTime, h']

/-! ## Art. 4: format and method of exchanging data -/

/-- Art. 4: who takes part in an exchange. -/
inductive ExchangeParty where
  | institution
  | liaisonBody
  /-- A person concerned. -/
  | person
  deriving DecidableEq, Repr

/-- Art. 4(2): the route of a transmission between institutions or liaison bodies: direct, or
    indirect through an access point (Art. 1(2)(a)). -/
inductive ExchangeRoute where
  | direct
  | viaAccessPoint (e : RoutingEntity)
  deriving DecidableEq, Repr

/-- Art. 4: an exchange of data. -/
structure DataExchange where
  sender : ExchangeParty
  receiver : ExchangeParty
  transmission : Transmission
  route : ExchangeRoute := .direct
  /-- Carried out under a common secure framework that can guarantee the confidentiality and
      protection of exchanges of data. -/
  secureFramework : Bool
  deriving DecidableEq, Repr

/-- Art. 4(2) covers the transmission of data "between the institutions or the liaison bodies":
    neither party is a person concerned. -/
def betweenInstitutions (x : DataExchange) : Bool := x.sender != .person && x.receiver != .person

/-- Art. 4(2): an indirect route goes through an entity that is an access point. -/
def routeValid : ExchangeRoute → Bool
  | .direct => true
  | .viaAccessPoint e => isAccessPoint e

/-- Art. 4(2): the transmission between institutions or liaison bodies is carried out by
    electronic means (Art. 1(2)(e)), directly or indirectly through the access points, under a
    common secure framework. Art. 4 was not amended by Regulation (EU) 2026/2359. -/
def art4_2Compliant (x : DataExchange) : Bool :=
  !betweenInstitutions x ||
    (isElectronicTransmission x.transmission && routeValid x.route && x.secureFramework)

/-- Art. 4(2): sending data between two institutions by post is never compliant. -/
theorem post_between_institutions_noncompliant (x : DataExchange)
    (hs : x.sender = .institution) (hr : x.receiver = .institution)
    (hp : x.transmission.carrier = .physical) : art4_2Compliant x = false := by
  simp [art4_2Compliant, betweenInstitutions, isElectronicTransmission, hs, hr, hp]

/-- Art. 4(2): an electronic transmission outside the common secure framework is not compliant,
    even directly between two liaison bodies. -/
theorem insecure_noncompliant (x : DataExchange) (hb : betweenInstitutions x = true)
    (h : x.secureFramework = false) : art4_2Compliant x = false := by
  simp [art4_2Compliant, hb, h]

/-- Art. 4(3): the means used by an institution in a communication with a person concerned. -/
inductive PersonMeans where
  | electronic
  | other
  deriving DecidableEq, Repr

/-- Art. 4(3), first sentence: in their communications with the persons concerned, the relevant
    institutions use the arrangements appropriate to each case and favour electronic means as far
    as possible. `electronicPossible`: electronic means are possible and appropriate in the case.
    The practical arrangements laid down by the Administrative Commission (second sentence) are
    not modelled. -/
def personMeans (electronicPossible : Bool) : PersonMeans :=
  if electronicPossible then .electronic else .other

/-- Art. 4(3): unlike exchanges between institutions (para. 2), a communication with a person may
    use other means where electronic means are not appropriate. -/
theorem person_may_get_paper : personMeans false = .other := rfl

/-! ## Art. 5: legal value of documents -/

/-- A document issued by an institution of a Member State showing the position of a person
    (Art. 1(2)(c), Art. 5(1)). -/
structure Document where
  issuer : MemberState
  /-- A document showing the situation of a person for the applicable legislation (an A1
      attestation under Art. 19(2)), which from 2 November 2028 has its own procedure in
      Art. 19a. -/
  applicableLegislation : Bool := false
  withdrawn : Bool := false
  declaredInvalid : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(1): the institutions of the other Member States accept the document and its
    supporting evidence as long as it has not been withdrawn or declared invalid by the Member
    State in which it was issued. -/
def accepted (doc : Document) : Bool := !doc.withdrawn && !doc.declaredInvalid

/-- A court finding of fraud against a certificate, with what the Court of Justice requires
    before the court may disregard it (C-359/16 Altun, operative part; C-370/17 and C-37/18
    Vueling, point 1 of the operative part). -/
structure FraudFinding where
  /-- The court finds fraud on the evidence, with the safeguards of a fair trial (Altun). -/
  courtFindsFraud : Bool
  /-- The host institution promptly asked the issuing institution to review the certificate,
      with concrete evidence (Vueling: the procedure was promptly initiated). -/
  reviewRequestedPromptly : Bool
  /-- The issuing institution failed to review the certificate and to decide on the evidence
      within a reasonable time (Vueling), or failed to take it into consideration (Altun). -/
  issuerFailedToReview : Bool
  deriving DecidableEq, Repr

/-- No finding of fraud. -/
def noFraud : FraudFinding := ⟨false, false, false⟩

/-- An E 101 or A1 certificate as it stands before the institutions and courts of the host
    Member State. -/
structure Certificate where
  doc : Document
  /-- The Administrative Commission held that the certificate was incorrectly issued and should
      be withdrawn (C-527/16 Alpenrind, point 2). -/
  adminCommissionAgainst : Bool := false
  /-- The conditions under which the person works clearly do not fall within the provision
      under which it was issued (C-620/15 A-Rosa). -/
  clearlyWrong : Bool := false
  /-- Issued only after the host State had found the worker compulsorily insured under its own
      legislation (Alpenrind, point 2, second paragraph). -/
  issuedAfterHostAffiliation : Bool := false
  fraud : FraudFinding := noFraud
  deriving DecidableEq, Repr

/-- Assumption (Altun and Vueling, decided on E 101 certificates, carried over to A1): a court of
    the host State may disregard the certificate only on all three conditions. -/
def courtMayDisregard (f : FraudFinding) : Bool :=
  f.courtFindsFraud && f.reviewRequestedPromptly && f.issuerFailedToReview

/-- Art. 5(1) with C-2/05 Herbosch Kiere, C-620/15 A-Rosa, C-527/16 Alpenrind: the certificate
    binds the institutions and the courts of the host Member State as long as it is not
    withdrawn or declared invalid by the issuing State, unless a court may disregard it for
    fraud. The new Art. 5(2) (missing mandatory information, from 2 November 2028) is not taken
    into account here; see `acceptedOn`. -/
def bindsHostState (c : Certificate) : Bool := accepted c.doc && !courtMayDisregard c.fraud

/-- C-527/16 Alpenrind, point 2: the view of the Administrative Commission that the certificate
    should be withdrawn does not end its binding effect. -/
theorem binding_despite_adminCommission (c : Certificate) :
    bindsHostState { c with adminCommissionAgainst := true } = bindsHostState c := rfl

/-- C-620/15 A-Rosa: even a certificate whose conditions are clearly not met binds the host
    State's institutions and courts. -/
theorem binding_despite_clear_error (c : Certificate) :
    bindsHostState { c with clearlyWrong := true } = bindsHostState c := rfl

/-- Alpenrind, point 2, second paragraph: a certificate issued after the host State insured the
    worker still binds it, with retroactive effect where appropriate. -/
theorem binding_despite_late_issue (c : Certificate) :
    bindsHostState { c with issuedAfterHostAffiliation := true } = bindsHostState c := rfl

/-- Vueling, point 1: a finding of fraud alone is not enough; without a prompt request for
    review to the issuing institution the certificate still binds. -/
theorem fraud_needs_prompt_review (c : Certificate) (ha : accepted c.doc = true)
    (h : c.fraud.reviewRequestedPromptly = false) : bindsHostState c = true := by
  simp [bindsHostState, courtMayDisregard, ha, h]

/-- Art. 5(1): once withdrawn by the issuing State, the document no longer binds. -/
theorem withdrawn_not_binding (c : Certificate) (h : c.doc.withdrawn = true) :
    bindsHostState c = false := by
  simp [bindsHostState, accepted, h]

/-- Art. 5(2) (new, from 2 November 2028): the receiving institution notified the issuing
    institution that mandatory information was missing. -/
structure MissingInformation where
  notifiedOn : Date
  /-- The date on which the missing information was provided, if it was. -/
  providedOn : Option Date
  /-- Public holidays at the issuing institution (assumption). -/
  holidays : List Date := []
  deriving DecidableEq, Repr

/-- Art. 5(2) (new): the end of the 30 working days, counted from the notification
    (assumption). -/
def missingInformationEnd (m : MissingInformation) : Nat :=
  workingDaysEnd m.holidays m.notifiedOn 30

/-- Art. 5(2) (new): on day `day`, the receiving institution may proceed as if the document had
    never been issued (and must inform the issuing institution) if the information was not
    provided within 30 working days. The paragraph applies from 2 November 2028; before, the old
    Art. 5 has no such rule. -/
def mayTreatAsNeverIssued (m : MissingInformation) (day : Nat) : Bool :=
  versionOn m.notifiedOn == .reformed && decide (missingInformationEnd m < day) &&
    match m.providedOn with
    | none => true
    | some p => decide (missingInformationEnd m < p.toDays)

/-- Art. 5(1) and (2) (new): the document is accepted on day `day`, unless the receiving
    institution may proceed as if it had never been issued for lack of mandatory information. -/
def acceptedOn (doc : Document) (missing : Option MissingInformation) (day : Nat) : Bool :=
  accepted doc &&
    match missing with
    | none => true
    | some m => !mayTreatAsNeverIssued m day

/-- Until 1 November 2028 missing information never ends the acceptance of a document. -/
theorem acceptedOn_current (doc : Document) (m : MissingInformation) (day : Nat)
    (h : versionOn m.notifiedOn = .current) : acceptedOn doc (some m) day = accepted doc := by
  simp [acceptedOn, mayTreatAsNeverIssued, h]

/-- Art. 5(2) (new): never before the 30 working days have run. -/
theorem neverIssued_after_30_working_days (m : MissingInformation) (day : Nat)
    (h : mayTreatAsNeverIssued m day = true) : m.notifiedOn.toDays + 30 < day := by
  have hl := le_addWorkingDays m.holidays m.notifiedOn.toDays 30
  simp only [mayTreatAsNeverIssued, Bool.and_eq_true, decide_eq_true_eq] at h
  simp only [missingInformationEnd, workingDaysEnd] at h
  omega

/-- The procedure that applies to a doubt about the validity of a document or the accuracy of
    the facts on which it is based. -/
inductive DoubtProcedure where
  /-- Art. 5(2) to (4) (old) or Art. 5(3) to (5) (new). -/
  | art5
  /-- Art. 19a, applicable from 2 November 2028, for documents showing the situation of a person
      for the purposes of the applicable legislation ("Notwithstanding Article 5"). -/
  | art19a
  deriving DecidableEq, Repr

/-- Art. 5(3) (new) "without prejudice to Article 19a" and Art. 19a(1). -/
def doubtProcedure (v : Version) (doc : Document) : DoubtProcedure :=
  match v with
  | .reformed => if doc.applicableLegislation then .art19a else .art5
  | .current => .art5

/-- Until 1 November 2028 every doubt, including on an A1 attestation, follows Art. 5. -/
theorem doubt_current_art5 (doc : Document) : doubtProcedure .current doc = .art5 := rfl

/-- Art. 5(2) (old), Art. 5(3) (new): what the receiving institution may ask the issuing
    institution for, besides clarification: withdrawal, and from 2 November 2028 also
    rectification. -/
def mayAskRectification : Version → Bool
  | .current => false
  | .reformed => true

/-- The institution that verifies information or a document at the request of the competent
    institution. -/
inductive Verifier where
  /-- Art. 5(3) (old): the institution of the place of stay or residence. -/
  | placeOfStayOrResidence
  /-- Art. 5(4) (new): any institution concerned. -/
  | anyInstitutionConcerned
  deriving DecidableEq, Repr

/-- Art. 5(3) (old), Art. 5(4) (new), insofar as this is possible. -/
def verifier : Version → Verifier
  | .current => .placeOfStayOrResidence
  | .reformed => .anyInstitutionConcerned

/-- Art. 5(4) (old), Art. 5(5) (new): with no agreement, the competent authorities may bring the
    matter before the Administrative Commission no earlier than one month after the receiving
    institution submitted its request. -/
def documentReferralAllowed (hol : List Date) (requestOn : Date) (day : Nat) : Bool :=
  mayRefer hol requestOn day

/-! ## Art. 6: provisional application and provisional benefits -/

/-- Art. 6(1): a difference of views between institutions or authorities on the applicable
    legislation. -/
structure LegislationDispute where
  /-- The Member States whose institutions or authorities disagree. -/
  disputing : List MemberState
  residence : MemberState
  /-- The Member States in which the person actually pursues an employed or self-employed
      activity (empty: neither employed nor self-employed). -/
  activityStates : List MemberState
  /-- The Member State whose legislation's application was first requested. -/
  firstRequested : MemberState
  deriving DecidableEq, Repr

/-- Art. 6(1): the order of priority for the legislation to which the person is provisionally
    subject: (a) the only Member State of activity; (b) the Member State of residence if the
    person works in two or more Member States including it, or is neither employed nor
    self-employed; (c) otherwise the Member State whose legislation was first requested. -/
def provisionalLegislation (c : LegislationDispute) : MemberState :=
  match dedup c.activityStates with
  | [] => c.residence
  | [s] => s
  | ds => if c.residence ∈ ds then c.residence else c.firstRequested

/-- Art. 6(1)(a): activity in a single Member State gives its legislation, wherever the person
    resides. -/
theorem provisional_single_state (c : LegislationDispute) (s : MemberState)
    (h : dedup c.activityStates = [s]) : provisionalLegislation c = s := by
  simp [provisionalLegislation, h]

/-- The order of priority may designate a Member State that is not part of the difference of
    views: here France and Belgium disagree about a person working only in Luxembourg. -/
theorem provisional_outside_dispute :
    ∃ c : LegislationDispute, provisionalLegislation c ∉ c.disputing :=
  ⟨⟨[.FR, .BE], .FR, [.LU], .FR⟩, by decide⟩

/-- Art. 6(2): a difference of views on which institution provides benefits in cash or in
    kind. -/
structure BenefitDispute where
  concerned : List MemberState
  residence : MemberState
  /-- The Member State of the institution to which the request was first submitted. -/
  firstSubmitted : MemberState
  /-- The person could claim benefits if there were no dispute. -/
  entitledAbsentDispute : Bool
  deriving DecidableEq, Repr

/-- Art. 6(2): the legislation under which provisional benefits are provided: that of the
    institution of the place of residence or, if the person does not reside in one of the
    Member States concerned, that of the institution to which the request was first
    submitted. -/
def provisionalBenefits (b : BenefitDispute) : Option MemberState :=
  if b.entitledAbsentDispute then
    some (if b.residence ∈ b.concerned then b.residence else b.firstSubmitted)
  else none

/-- Art. 6(2): a person who could claim benefits is never left without provisional benefits. -/
theorem provisional_benefits_exist (b : BenefitDispute) (h : b.entitledAbsentDispute = true) :
    (provisionalBenefits b).isSome = true := by
  simp [provisionalBenefits, h]

/-- Art. 6(3): the matter may be brought before the Administrative Commission no earlier than
    one month after the difference of views arose; the Commission seeks to reconcile the points
    of view within six months of the referral (`reconciliationEnd`). -/
def disputeReferralAllowed (hol : List Date) (arose : Date) (day : Nat) : Bool :=
  mayRefer hol arose day

/-- Art. 6(4): the institution identified as competent is deemed retroactively competent as if
    there had been no dispute, at the latest from the date of provisional membership or of the
    first provisional granting of the benefits. `absentDispute`: the date from which it would
    have been competent without the dispute. -/
def deemedCompetentFrom (absentDispute provisionalStart : Date) : Date :=
  if absentDispute ≤ provisionalStart then absentDispute else provisionalStart

/-- Art. 6(4): retroactive competence never starts after the provisional period began. -/
theorem deemedCompetent_le (a p : Date) : deemedCompetentFrom a p ≤ p := by
  unfold deemedCompetentFrom; split
  · assumption
  · exact Nat.le_refl _

/-- Art. 6(5), second subparagraph: benefits in kind granted provisionally under para. 2 are
    reimbursed by the competent institution, under Title IV, to the institution that granted
    them; nothing is due if it was itself competent. Amounts in cents. -/
def inKindReimbursement (provider competent : MemberState) (cost : Nat) : Nat :=
  if provider = competent then 0 else cost

/-! ## Art. 7: provisional calculation -/

/-- Art. 7(1): the person is eligible for a benefit, or liable to a contribution, but the
    competent institution lacks information on the situation in another Member State. -/
structure ProvisionalCase where
  eligibleOrLiable : Bool
  /-- The person concerned asked for a provisional award or calculation. -/
  requested : Bool
  /-- A calculation is possible on the information at the institution's disposal. -/
  calculable : Bool
  /-- The provisional amount the institution computes (cents). -/
  provisionalAmount : Nat
  deriving DecidableEq, Repr

/-- Art. 7(1): the institution awards the benefit or calculates the contribution on a
    provisional basis, on request, if a calculation is possible. -/
def provisionalAward (c : ProvisionalCase) : Option Nat :=
  if c.eligibleOrLiable && c.requested && c.calculable then some c.provisionalAmount else none

/-- Art. 7(1): no provisional award without the request of the person concerned. -/
theorem provisional_needs_request (c : ProvisionalCase) (h : c.requested = false) :
    provisionalAward c = none := by
  simp [provisionalAward, h]

/-- Art. 7(2): after recalculation, the amount still due to the person (benefit) or by the
    person (contribution) on the definitive amount. -/
def balanceDue (provisional definitive : Nat) : Nat := definitive - provisional

/-- Art. 7(2): the amount paid or charged in excess on the provisional basis. -/
def excess (provisional definitive : Nat) : Nat := provisional - definitive

/-- Art. 7(2): the recalculation leaves at most one balance, and the provisional amount plus the
    balance less the excess is the definitive amount. -/
theorem recalculation_settles (p d : Nat) :
    (balanceDue p d = 0 ∨ excess p d = 0) ∧ p + balanceDue p d - excess p d = d := by
  simp only [balanceDue, excess]; omega

/-! ## Arts. 8 and 9: administrative arrangements and other procedures -/

/-- Art. 8(1): the provisions of an arrangement for applying a convention referred to in
    Art. 8(1) of the basic Regulation continue to apply, instead of being replaced by the
    implementing Regulation, only if the convention is listed in Annex II to the basic
    Regulation and the provisions are included in Annex 1 to the implementing Regulation. -/
def arrangementContinues (conventionInAnnexII includedInAnnex1 : Bool) : Bool :=
  conventionInAnnexII && includedInAnnex1

/-- Art. 8(2): an arrangement for applying a convention referred to in Art. 8(2) of the basic
    Regulation is allowed if it does not adversely affect the persons concerned and is included
    in Annex 1. -/
def newArrangementAllowed (adverse includedInAnnex1 : Bool) : Bool :=
  !adverse && includedInAnnex1

/-- Art. 9(1): two or more Member States may agree other procedures if they do not adversely
    affect the rights or obligations of the persons concerned. Art. 9(2) requires the agreement
    to be notified to the Administrative Commission and listed in Annex 1 (`agreementRecorded`);
    whether a missing listing invalidates it is not stated. -/
def otherProcedureAllowed (adverse : Bool) : Bool := !adverse

/-- Art. 9(2). -/
def agreementRecorded (notified listedInAnnex1 : Bool) : Bool := notified && listedInAnnex1

/-- Art. 9(3): the day preceding the entry into force of the implementing Regulation
    (1 May 2010, Art. 97, first paragraph). -/
def dayBeforeEntryIntoForce : Date := ⟨2010, 4, 30⟩

/-- Art. 9(3): an implementing agreement included in Annex 5 to Regulation (EEC) No 574/72
    continues to apply between the Member States concerned if it was in force on 30 April 2010
    and is also included in Annex 1. -/
def oldAgreementContinues (inForceFrom : Date) (inAnnex5Of574 inAnnex1 : Bool) : Bool :=
  decide (inForceFrom ≤ dayBeforeEntryIntoForce) && inAnnex5Of574 && inAnnex1

/-! ## Art. 10: prevention of overlapping -/

/-- Art. 10: the reduction applied to one benefit: its own reduction under strict application of
    the national rules on reduction, suspension or withdrawal, divided by the number `n` of
    benefits so reduced, suspended or withdrawn (assumption: rounded down). -/
def art10Reduction (n strict : Nat) : Nat := strict / n

/-- Art. 10: the amount paid for a benefit of amount `amount` whose strict reduction is
    `strict`. -/
def art10Paid (n amount strict : Nat) : Nat := amount - art10Reduction n strict

/-- The reductions of all the benefits concerned, in the reading adopted. -/
def art10Reductions (strict : List Nat) : List Nat := strict.map (art10Reduction strict.length)

/-- The other reading: pooling the strict reductions and sharing them equally. -/
def pooledReduction (strict : List Nat) : Nat := total strict / strict.length

/-- Art. 10: a benefit is never reduced more than under strict application. -/
theorem art10_le_strict (n strict : Nat) : art10Reduction n strict ≤ strict :=
  Nat.div_le_self _ _

/-- Art. 10: the person is never paid less than under strict application. -/
theorem art10_paid_ge (n amount strict : Nat) : amount - strict ≤ art10Paid n amount strict := by
  have := art10_le_strict n strict
  simp only [art10Paid]; omega

theorem total_map_le (f : Nat → Nat) (hf : ∀ x, f x ≤ x) (l : List Nat) :
    total (l.map f) ≤ total l := by
  induction l with
  | nil => exact Nat.le_refl _
  | cons x l ih =>
    have := hf x
    simp only [List.map, total] at ih ⊢
    omega

/-- Art. 10: the total reduction is never more than under strict application. -/
theorem art10_total_le (strict : List Nat) : total (art10Reductions strict) ≤ total strict :=
  total_map_le _ (fun x => art10_le_strict _ x) strict

/-! ## Art. 11: residence -/

/-- Art. 11(1): the facts that may enter the overall assessment of the centre of interests. -/
inductive ResidenceFactor where
  /-- (a) duration and continuity of presence. -/
  | presence
  /-- (b)(i) nature and characteristics of the activity: habitual place, stability, duration of
      the work contract. -/
  | activity
  /-- (b)(ii) family status and family ties. -/
  | family
  /-- (b)(iii) any non-remunerated activity. -/
  | nonRemunerated
  /-- (b)(iv) for students, the source of their income. -/
  | studentIncome
  /-- (b)(v) housing situation, in particular how permanent it is. -/
  | housing
  /-- (b)(vi) the Member State of residence for tax purposes. -/
  | taxResidence
  deriving DecidableEq, Repr

/-- Art. 11(1): the institutions reach common agreement when their overall assessments all
    designate the same Member State (assumption). -/
def commonAgreement : List MemberState → Option MemberState
  | [] => none
  | s :: l => if l.all (· == s) then some s else none

/-- Art. 11(1) and (2): the place of residence: the centre of interests established by common
    agreement or, failing agreement, the Member State the person intends as his or her actual
    residence, as it appears from the facts (in particular the reasons for moving). One Member
    State only (C-255/13 I: a person cannot have two habitual residences at the same time). -/
def residence (assessments : List MemberState) (intention : MemberState) : MemberState :=
  (commonAgreement assessments).getD intention

/-- Art. 11(2): the intention is decisive only where the institutions do not agree. -/
theorem residence_agreed (assessments : List MemberState) (s i : MemberState)
    (h : commonAgreement assessments = some s) : residence assessments i = s := by
  simp [residence, h]

/-- Art. 11(2): when the institutions disagree, the person's intention decides, whichever
    institution's view it matches. -/
theorem intention_decides_without_agreement :
    residence [.DE, .IE] .IE = .IE ∧ residence [.DE, .IE] .DE = .DE := by decide

/-! ## Art. 12(1) and (2): aggregation of periods -/

/-- Art. 12(1): the institutions to contact to determine all the periods: those of the Member
    States, other than the competent one, to whose legislation the person has also been
    subject. -/
def institutionsToContact (competent : MemberState) (history : List MemberState) :
    List MemberState :=
  dedup (history.filter (· ≠ competent))

theorem mem_dedup (s : MemberState) (l : List MemberState) : s ∈ dedup l ↔ s ∈ l := by
  induction l generalizing s with
  | nil => simp [dedup]
  | cons x l ih =>
    simp only [dedup]
    split
    · rename_i h
      rw [ih]; simp only [List.mem_cons]
      constructor
      · exact Or.inr
      · intro hx; cases hx with
        | inl e => exact e ▸ (ih x).mp h
        | inr hx => exact hx
    · simp [ih]

/-- Art. 12(1): every other Member State in the person's history is contacted, and the
    competent one is not. -/
theorem contact_iff (competent s : MemberState) (history : List MemberState) :
    s ∈ institutionsToContact competent history ↔ s ∈ history ∧ s ≠ competent := by
  simp [institutionsToContact, mem_dedup]

/-- A period completed under the legislation of a Member State, in whole months
    `[start, stop)`. -/
structure Period where
  state : MemberState
  start : Nat
  stop : Nat
  deriving DecidableEq, Repr

/-- The number of months of the period. -/
def Period.length (p : Period) : Nat := p.stop - p.start

/-- The period covers month `m`. -/
def Period.covers (p : Period) (m : Nat) : Bool := decide (p.start ≤ m) && decide (m < p.stop)

/-- The number of months `m < n` for which `f m` holds. -/
def countBelow (f : Nat → Bool) : Nat → Nat
  | 0 => 0
  | n + 1 => countBelow f n + if f n then 1 else 0

/-- The months below `n` covered by at least one of the periods. -/
def coveredBelow (ps : List Period) (n : Nat) : Nat := countBelow (fun m => ps.any (·.covers m)) n

/-- A month after which no period runs. -/
def horizon (ps : List Period) : Nat := ps.foldr (fun p acc => max p.stop acc) 0

/-- Art. 12(2): the periods completed under the legislations of all the Member States, added up,
    a month covered by two or more periods being counted once. -/
def aggregatedMonths (ps : List Period) : Nat := coveredBelow ps (horizon ps)

/-- Art. 12(2) with Art. 6 of the basic Regulation: periods of other Member States are added
    insofar as necessary, that is when the periods under the legislation of the competent
    Member State fall short of the requirement. -/
def qualifies (minimum : Nat) (competent : MemberState) (ps : List Period) : Bool :=
  decide (minimum ≤ aggregatedMonths (ps.filter (·.state == competent))) ||
    decide (minimum ≤ aggregatedMonths ps)

theorem countBelow_or_le (f g : Nat → Bool) (n : Nat) :
    countBelow (fun m => f m || g m) n ≤ countBelow f n + countBelow g n := by
  induction n with
  | zero => simp [countBelow]
  | succ n ih =>
    simp only [countBelow]
    by_cases hf : f n = true <;> by_cases hg : g n = true <;> simp [hf, hg] <;> omega

theorem countBelow_or_disjoint (f g : Nat → Bool) (n : Nat) (h : ∀ m, f m = true → g m = false) :
    countBelow (fun m => f m || g m) n = countBelow f n + countBelow g n := by
  induction n with
  | zero => simp [countBelow]
  | succ n ih =>
    simp only [countBelow]
    have hn := h n
    by_cases hf : f n = true <;> by_cases hg : g n = true <;> simp_all <;> omega

theorem countBelow_covers (p : Period) (n : Nat) :
    countBelow p.covers n = min n p.stop - p.start := by
  induction n with
  | zero => simp [countBelow]
  | succ n ih =>
    simp only [countBelow, ih, Period.covers]
    by_cases h1 : p.start ≤ n <;> by_cases h2 : n < p.stop <;> simp [h1, h2] <;> omega

theorem countBelow_false (n : Nat) : countBelow (fun _ => false) n = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [countBelow, ih]

/-- Art. 12(2): the aggregated total never exceeds the sum of the periods. -/
theorem coveredBelow_le (ps : List Period) (n : Nat) :
    coveredBelow ps n ≤ total (ps.map (·.length)) := by
  induction ps with
  | nil => simp [coveredBelow, List.any, countBelow_false]
  | cons p ps ih =>
    have h1 := countBelow_or_le p.covers (fun m => ps.any (·.covers m)) n
    have h2 := countBelow_covers p n
    simp only [coveredBelow, List.any_cons] at ih h1 ⊢
    simp only [List.map, total, Period.length] at ih ⊢
    omega

/-- Two periods that do not overlap. -/
def Period.disjoint (p q : Period) : Prop := p.stop ≤ q.start ∨ q.stop ≤ p.start

theorem covers_disjoint (p : Period) (ps : List Period) (h : ∀ q ∈ ps, p.disjoint q) (m : Nat)
    (hm : p.covers m = true) : ps.any (·.covers m) = false := by
  simp only [Period.covers, Bool.and_eq_true, decide_eq_true_eq] at hm
  simp only [List.any_eq_false, Period.covers, Bool.and_eq_true, decide_eq_true_eq, not_and,
    Nat.not_lt]
  intro q hq h1
  have := h q hq
  unfold Period.disjoint at this
  omega

/-- Art. 12(2): when no two periods overlap, and `n` is past all of them, the aggregated total
    is exactly the sum of the periods. -/
theorem coveredBelow_disjoint (ps : List Period) (n : Nat)
    (hd : ps.Pairwise Period.disjoint) (hn : ∀ p ∈ ps, p.stop ≤ n) :
    coveredBelow ps n = total (ps.map (·.length)) := by
  induction ps with
  | nil => simp [coveredBelow, List.any, countBelow_false, total]
  | cons p ps ih =>
    rw [List.pairwise_cons] at hd
    have h1 := countBelow_or_disjoint p.covers (fun m => ps.any (·.covers m)) n
      (covers_disjoint p ps hd.1)
    have h2 := countBelow_covers p n
    have hp := hn p (by simp)
    have ih' := ih hd.2 (fun q hq => hn q (by simp [hq]))
    simp only [coveredBelow, List.any_cons] at ih' h1 ⊢
    simp only [List.map, total, Period.length] at ih' ⊢
    omega

/-- Art. 12(2): aggregation never counts less than any single period. -/
theorem period_le_coveredBelow (p : Period) (ps : List Period) (n : Nat) (hp : p ∈ ps) :
    countBelow p.covers n ≤ coveredBelow ps n := by
  induction n with
  | zero => simp [countBelow, coveredBelow]
  | succ n ih =>
    simp only [coveredBelow, countBelow] at ih ⊢
    cases hc : p.covers n
    · simp only [Bool.false_eq_true, ↓reduceIte]; omega
    · have : ps.any (·.covers n) = true := List.any_eq_true.mpr ⟨p, hp, hc⟩
      simp only [this, ↓reduceIte]; omega

end EuLaw.Social.ImplementingGeneralProvisions
