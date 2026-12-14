import EuLawLean.Procurement.Remedies

/-!
# Directive 92/13/EEC: review procedures in the utilities sectors (Utilities Remedies Directive)

Council Directive 92/13/EEC of 25 February 1992 coordinating the laws, regulations and
administrative provisions relating to the application of Community rules on the procurement
procedures of entities operating in the water, energy, transport and telecommunications sectors
(OJ L 76, 23.3.1992, p. 14), ELI <http://data.europa.eu/eli/dir/1992/13/oj>. Source: consolidated
text 01992L0013-20140417 (CELLAR, 11 December 2026), the latest consolidated version. Amendments
checked: Directive 2006/97/EC (M1, accession adaptation), Directive 2007/66/EC (M2, which rewrote
Arts. 1 and 2, inserted Arts. 2a to 2f, 3a, 3b, 8, 12 and 12a and deleted Chapter 4,
Conciliation), Directive 2014/23/EU (M3, references to Directives 2014/25/EU and 2014/23/EU),
and the 1994 and 2003 Acts of Accession. CELLAR records no amending act after Directive
2014/23/EU.

Chapter 2 still bears the heading "Attestation", but the attestation articles are absent from
the consolidated text: the chapter now holds only Arts. 3a and 3b. Chapter 4 (Conciliation) is
shown as deleted (M2). Neither is modelled.

The Directive is the utilities twin of Directive 89/665/EEC (`EuLaw.Procurement.Remedies`). This
module reuses the act-neutral machinery of that module: the Member State's transposition choices
(`Remedies.Transposition`, counting under Regulation 1182/71 or in plain calendar days, the
15-days-from-sending or 10-days-from-receipt choice for other means), the communication of a
decision (`Remedies.Communication`), the period ends (`Remedies.endOf`,
`Remedies.standstillEnd`), concerned tenderers and candidates, the VEAT notice
(`Remedies.VeatNotice`), overriding reasons (`Remedies.Reason`), the Art. 2f triggers and the
outcomes. It does not depend on the module for Directive 2014/25/EU: coverage by that Directive,
its exclusions and its Art. 15 thresholds are inputs.

Pending reform (not modelled): the Commission's proposal for a Public Procurement Act,
COM(2026) 590, is described in `Thresholds.lean`; its effect on this Directive is not modelled.

## Checked figures and rules

* Art. 1(1): the Directive applies to contracts referred to in Directive 2014/25/EU unless
  excluded under its Arts. 18 to 24, 27 to 30, 34 or 55, and to concessions awarded by
  contracting entities referred to in Directive 2014/23/EU unless excluded under its Arts. 10,
  12, 13, 14, 16, 17 and 25. Contracts include supply, works and service contracts, works and
  services concessions, framework agreements and dynamic purchasing systems.
* Art. 1(2): no discrimination between undertakings.
* Art. 1(3): review available at least to any person having or having had an interest in
  obtaining the contract who has been or risks being harmed.
* Art. 1(4): prior notification may be required, without affecting the standstill period or the
  Art. 2c time limits.
* Art. 1(5): where review must first be sought with the contracting entity, the application
  suspends conclusion until at least 10 calendar days from the day after the reply is sent by
  fax or electronic means, or otherwise 15 days from sending or 10 days from receipt.
* Art. 2(1): either (a) interim measures and (b) set-aside, or (c) other corrective measures,
  in particular an order to pay a particular sum; in both cases (d) damages. Option (c) may be
  chosen for all entities or for categories defined on objective criteria. Damages may require
  prior set-aside where national law so requires.
* Art. 2(2): powers may be conferred on separate bodies.
* Art. 2(3): where an independent first-instance body reviews the award decision, the contract
  cannot be concluded before the body has decided on interim measures or on the review; the
  suspension ends no earlier than the standstill of Art. 2a(2) and Art. 2d(4) and (5).
* Art. 2(3a): otherwise no automatic suspensive effect.
* Art. 2(4): interim measures may be refused where their negative consequences could exceed
  their benefits.
* Art. 2(5): the sum under Art. 2(1)(c) must be dissuasive; its payment may depend on a final
  decision that the infringement took place.
* Art. 2(6): after conclusion, a Member State may limit the review body to damages.
* Art. 2(7): for damages covering bid costs, the claimant proves only an infringement, a real
  chance of winning and that the chance was adversely affected.
* Art. 2(8): effective enforcement. Art. 2(9): non-judicial review bodies give written
  reasons and are subject to review by an independent court or tribunal.
* Art. 2a(2): standstill of at least 10 calendar days from the day after the award decision is
  sent by fax or electronic means; for other means 15 days from sending or 10 days from receipt;
  tenderers concerned unless definitively excluded, candidates concerned unless informed of the
  rejection before the award decision; summary of reasons (Art. 75(2) of Directive 2014/25/EU or
  Art. 40(1) of Directive 2014/23/EU) and the exact standstill period.
* Art. 2b: derogations where (a) no prior publication is required, (b) the only tenderer
  concerned is the awardee and there are no candidates concerned, (c) specific contracts under a
  dynamic purchasing system (Art. 52 of Directive 2014/25/EU). Unlike Art. 2b(c) of Directive
  89/665/EEC, framework call-offs are not covered. In case (c) the contract is ineffective where
  Art. 52(6) of Directive 2014/25/EU is infringed and the value reaches its Art. 15 threshold.
* Art. 2c: time limits for review at least the same 10 / 15 / 10-from-receipt pattern; at least
  10 days from publication for Art. 2(1)(b) decisions not notified individually.
* Art. 2d(1): ineffectiveness grounds (a) unlawful direct award, (b) breach of Art. 1(5), 2(3) or
  2a(2) depriving the applicant of pre-contractual remedies combined with an infringement of
  Directive 2014/25/EU or 2014/23/EU affecting its chances, (c) the dynamic purchasing system
  case of Art. 2b. Art. 2d(2): consequences under national law; prospective cancellation requires
  other penalties. Art. 2d(3): overriding reasons of general interest; economic interests directly
  linked to the contract never count. Art. 2d(4): voluntary ex ante transparency, 10 days from
  the day after publication. Art. 2d(5): the dynamic purchasing system exception.
* Art. 2e: other breaches of Arts. 1(5), 2(3), 2a(2): ineffectiveness or alternative penalties
  (fines on the contracting entity or shortening of the contract; damages are not a penalty).
* Art. 2f(1): at least 30 days from an award notice with justification or from information of
  the tenderers with reasons, and in any case at least six months from the conclusion;
  Art. 2f(2): otherwise national law subject to Art. 2c.
* Art. 3a: content of the VEAT notice. Art. 3b: Advisory Committee for Public Contracts.
* Art. 8: corrective mechanism of the Commission before conclusion, also for Art. 26(1) of
  Directive 2014/25/EU; reply within 21 calendar days of receipt.
* Art. 12: information on national review procedures; annual communication of Art. 2d(3)
  decisions. Art. 12a: Commission review by 20 December 2012.
* Art. 13: transposition before 1 January 1993; Spain by 30 June 1995; Greece and Portugal by
  30 June 1997. Art. 14: addressed to the Member States.

## Assumptions

* Counting, "before the expiry" and the long-stop: as in `EuLaw.Procurement.Remedies` (the
  Directive counts calendar days from the day following the event and does not refer to
  Regulation 1182/71; whether the 1182/71 extension applies is a transposition choice; the
  contract may be concluded only on a day after the last day of the period; six months from the
  day following the conclusion is read as six months from the conclusion).
* Art. 1(1): coverage by Directive 2014/25/EU or 2014/23/EU (activities, entities, thresholds)
  is an input; an exclusion counts only if it rests on one of the articles listed in Art. 1(1).
* Art. 2b(c): `Remedies.Transposition.derogationCallOff` is read as the Member State's adoption
  of the dynamic purchasing system derogation.
* Facts that need a legal assessment (prior publication required, infringement of Directive
  2014/25/EU, effect on the applicant's chances, overriding reasons, dissuasive level of the sum)
  are inputs.
* No CJEU case is cited: none was read on CELLAR for this module.
-/

namespace EuLaw.Procurement.UtilitiesRemedies

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Procurement

/-! ## Scope and standing (Art. 1) -/

/-- Art. 1(1) second subparagraph: the contracts within the Directive. -/
inductive Instrument where
  | supply
  | works
  | services
  | worksConcession
  | servicesConcession
  | frameworkAgreement
  | dynamicPurchasingSystem
  deriving DecidableEq, Repr

/-- Art. 1(1): the act under which the contract falls. -/
inductive Basis where
  /-- Directive 2014/25/EU (first subparagraph). -/
  | utilities
  /-- Directive 2014/23/EU, concessions awarded by contracting entities (third subparagraph). -/
  | concession
  deriving DecidableEq, Repr

/-- Art. 1(1): the articles of Directive 2014/25/EU or 2014/23/EU whose exclusions take a
    contract out of this Directive. -/
def excludingArticles : Basis → List String
  | .utilities => ["18", "19", "20", "21", "22", "23", "24", "27", "28", "29", "30", "34", "55"]
  | .concession => ["10", "12", "13", "14", "16", "17", "25"]

/-- Art. 1(1): a contract is within the Directive when covered by the act (`covered`, an input)
    and not excluded under one of the articles listed for that act (`excludedUnder` is the
    article invoked, if any). -/
def inScope (b : Basis) (covered : Bool) (excludedUnder : Option String) : Bool :=
  covered &&
    match excludedUnder with
    | none => true
    | some art => !(excludingArticles b).contains art

/-- Art. 1(3): standing: an interest (present or past) in obtaining the contract and harm,
    actual or threatened (same wording as Art. 1(3) of Directive 89/665/EEC). -/
def hasStanding (interest : Bool) (h : Remedies.Harm) : Bool :=
  Remedies.hasStanding interest h

/-- Art. 1(4): a requirement of prior notification is allowed only if it does not affect the
    standstill period or the Art. 2c time limits. -/
def priorNotificationAllowed (affectsStandstillOrLimits : Bool) : Bool :=
  !affectsStandstillOrLimits

/-- Art. 1(5) third subparagraph: the last day of the suspension after the entity's reply to an
    application for review made to it (same pattern as Art. 2a(2)). -/
def suspensionEnd (m : Remedies.Transposition) (reply : Remedies.Communication) : Nat :=
  Remedies.standstillEnd m reply

/-! ## Powers of review bodies (Art. 2) -/

/-- Art. 2(1): the Member State's choice between points (a) and (b) and point (c). -/
inductive PowerOption where
  /-- Art. 2(1)(a) and (b): interim measures and set-aside. -/
  | annulment
  /-- Art. 2(1)(c): other corrective measures, in particular payment orders. -/
  | payment
  deriving DecidableEq, Repr

/-- Art. 2(1): the powers of review bodies. -/
inductive Power where
  | interimMeasures
  | setAside
  | correctiveMeasures
  | paymentOrder
  | damages
  deriving DecidableEq, Repr

/-- Art. 2(1)(a) to (d): the powers required under each option; damages in both cases. -/
def requiredPowers : PowerOption → List Power
  | .annulment => [.interimMeasures, .setAside, .damages]
  | .payment => [.correctiveMeasures, .paymentOrder, .damages]

/-- Art. 2(1)(c) second subparagraph: the option may be chosen per category of contracting
    entities defined on objective criteria; `choice` gives the option for each category. -/
def powersFor (choice : Nat → PowerOption) (category : Nat) : List Power :=
  requiredPowers (choice category)

/-- Art. 2(3a): review has automatic suspensive effect only in the cases of Art. 2(3)
    (independent first-instance review of the award decision) and Art. 1(5) (review first
    sought with the entity). -/
def automaticSuspension (firstInstanceReview reviewWithEntity : Bool) : Bool :=
  firstInstanceReview || reviewWithEntity

/-- Art. 2(4): where the Member State so provides, interim measures may be refused when their
    probable negative consequences (`cost`) could exceed their benefits (`benefit`). -/
def mayRefuseInterim (option : Bool) (cost benefit : Nat) : Bool :=
  Remedies.mayRefuseInterim option cost benefit

/-- Art. 2(5) first sentence: the sum ordered under Art. 2(1)(c) must be at least the level
    needed to dissuade the entity (`dissuasiveLevel`, an input). -/
def sumDissuasive (sum dissuasiveLevel : Nat) : Bool :=
  decide (dissuasiveLevel ≤ sum)

/-- Art. 2(5) second sentence: payment may be made to depend on a final decision that the
    infringement took place. -/
def sumPayable (conditionalOnFinalDecision infringementEstablished : Bool) : Bool :=
  !conditionalOnFinalDecision || infringementEstablished

/-- Art. 2(1)(d) second subparagraph: damages for an unlawful decision may require that the
    decision first be set aside or declared illegal, where national law so requires. -/
def damagesAvailable (setAsideFirstRequired setAside : Bool) : Bool :=
  !setAsideFirstRequired || setAside

/-- Art. 2(6) second subparagraph: after conclusion in accordance with Arts. 1(5), 2(3) or 2a to
    2f, a Member State may limit the review body to damages. -/
def availablePowers (o : PowerOption) (limitAfterConclusion concluded : Bool) : List Power :=
  if limitAfterConclusion && concluded then [.damages] else requiredPowers o

/-- Art. 2(7): a claim for the costs of preparing a bid or participating in the procedure
    succeeds on proof of an infringement, a real chance of winning, and that the infringement
    adversely affected that chance. -/
def bidCostClaim (infringement realChance chanceAffected : Bool) : Bool :=
  infringement && realChance && chanceAffected

/-- Art. 2(9): a review body that is not judicial in character must give written reasons, and
    its decisions must be open to review by an independent court or tribunal. -/
def nonJudicialBodyCompliant (judicial writtenReasons judicialReview : Bool) : Bool :=
  judicial || (writtenReasons && judicialReview)

/-! ## Award facts (Arts. 1(5), 2(3), 2a to 2e) -/

/-- The facts of an award under Directive 2014/25/EU or 2014/23/EU (Arts. 1(5), 2(3), 2a to
    2e). -/
structure Award where
  /-- Directive 2014/25/EU or 2014/23/EU requires prior publication of a notice (Arts. 2b(a),
      2d(1)(a)). -/
  noticeRequired : Bool := true
  noticePublished : Bool := true
  /-- The award decision sent to the tenderers and candidates concerned (Art. 2a(2)), if any. -/
  decision : Option Remedies.Communication := none
  /-- The decision carried the summary of reasons (Art. 2a(2), Art. 2d(5)). -/
  summaryOfReasons : Bool := true
  concluded : Date
  otherTenderers : List Remedies.Tenderer := []
  candidates : List Remedies.Candidate := []
  /-- A specific contract based on a dynamic purchasing system (Art. 2b(c), Art. 52 of
      Directive 2014/25/EU). -/
  dpsContract : Bool := false
  /-- A call-off under a framework agreement: no derogation under this Directive (Art. 2b). -/
  frameworkCallOff : Bool := false
  /-- Infringement of Art. 52(6) of Directive 2014/25/EU (Art. 2b second subparagraph). -/
  dpsInfringement : Bool := false
  /-- The value reaches the Art. 15 threshold of Directive 2014/25/EU (Art. 2b second
      subparagraph); an input. -/
  aboveThreshold : Bool := true
  /-- Art. 2d(4) and 2d(5) first indents: the entity considers the award lawful. -/
  entityConsidersLawful : Bool := false
  veat : Option Remedies.VeatNotice := none
  /-- Art. 1(5): reply of the entity to an application for review made to it, if any. -/
  entityReply : Option Remedies.Communication := none
  /-- Art. 2(3): date of the decision of an independent first-instance body on interim measures
      or on the review, where an application was made before conclusion. -/
  reviewDecision : Option Date := none
  /-- Art. 2d(1)(b): the breach deprived the applicant of pre-contractual remedies. -/
  deprivedOfRemedies : Bool := false
  /-- Art. 2d(1)(b): an infringement of Directive 2014/25/EU or 2014/23/EU. -/
  substantiveInfringement : Bool := false
  /-- Art. 2d(1)(b): that infringement affected the applicant's chances. -/
  affectedChances : Bool := false
  /-- Art. 2d(3): the reason invoked for maintaining the contract. -/
  reason : Remedies.Reason := .noReason
  deriving Repr

/-- Art. 2b(b): the only tenderer concerned is the awardee and there are no candidates
    concerned (Art. 2a(2) second and third subparagraphs). -/
def soleTenderer (a : Award) : Bool :=
  a.otherTenderers.all (fun t => !t.concerned) && a.candidates.all (fun c => !c.concerned)

/-- Art. 2b(a) to (c): a derogation from the standstill period adopted by the Member State
    applies. Point (c) covers dynamic purchasing systems only. -/
def derogation (m : Remedies.Transposition) (a : Award) : Bool :=
  (m.derogationNoNotice && !a.noticeRequired) ||
  (m.derogationSoleTenderer && soleTenderer a) ||
  (m.derogationCallOff && a.dpsContract)

/-- Art. 2a(2): the standstill period was respected. Without an award decision sent, it is
    respected only if nobody is concerned. -/
def standstillRespected (m : Remedies.Transposition) (a : Award) : Bool :=
  match a.decision with
  | none => soleTenderer a
  | some c => Remedies.afterStandstill m c a.concluded

/-- Art. 2a(2) with Art. 2b: the standstill obligation was breached. -/
def standstillBreach (m : Remedies.Transposition) (a : Award) : Bool :=
  !derogation m a && !standstillRespected m a

/-- Art. 1(5): the contract was concluded during the suspension following an application for
    review to the entity. -/
def breach15 (m : Remedies.Transposition) (a : Award) : Bool :=
  match a.entityReply with
  | none => false
  | some r => !Remedies.afterStandstill m r a.concluded

/-- Art. 2(3): conclusion during first-instance review is lawful only after the review body's
    decision and after the standstill period. -/
def mayConcludeDuringReview (m : Remedies.Transposition) (a : Award) (decided : Date) : Bool :=
  decide (decided.toDays ≤ a.concluded.toDays) &&
    match a.decision with
    | none => true
    | some c => Remedies.afterStandstill m c a.concluded

/-- Art. 2(3): the automatic suspension was breached. -/
def breach23 (m : Remedies.Transposition) (a : Award) : Bool :=
  match a.reviewDecision with
  | none => false
  | some d => !mayConcludeDuringReview m a d

/-! ## Ineffectiveness and penalties (Arts. 2d, 2e) -/

/-- Art. 2d(4): the entity considers the direct award lawful, published a notice as described
    in Art. 3a, and concluded the contract after at least 10 calendar days from the day after
    publication. -/
def veatSaves (m : Remedies.Transposition) (a : Award) : Bool :=
  a.entityConsidersLawful &&
    match a.veat with
    | none => false
    | some v => v.complete && decide (Remedies.endOf m v.published (.days 10) < a.concluded.toDays)

/-- Art. 2d(1)(a) with Art. 2d(4): an unlawful direct award not saved by a VEAT notice. -/
def groundA (m : Remedies.Transposition) (a : Award) : Bool :=
  a.noticeRequired && !a.noticePublished && !veatSaves m a

/-- Art. 2d(1)(b): a breach of Art. 1(5), 2(3) or 2a(2) that deprived the applicant of
    pre-contractual remedies, combined with an infringement of Directive 2014/25/EU or 2014/23/EU
    that affected its chances. -/
def groundB (m : Remedies.Transposition) (a : Award) : Bool :=
  (breach15 m a || breach23 m a || standstillBreach m a) &&
    a.deprivedOfRemedies && a.substantiveInfringement && a.affectedChances

/-- Art. 2d(5): the dynamic purchasing system exception: the entity considers the award in
    accordance with Art. 52(6) of Directive 2014/25/EU, sent the award decision with a summary of
    reasons, and waited for the standstill period. -/
def dpsSaved (m : Remedies.Transposition) (a : Award) : Bool :=
  a.entityConsidersLawful && a.summaryOfReasons &&
    match a.decision with
    | none => false
    | some c => Remedies.afterStandstill m c a.concluded

/-- Art. 2d(1)(c) with Art. 2b second subparagraph and Art. 2d(5): the derogation for dynamic
    purchasing systems was invoked, Art. 52(6) of Directive 2014/25/EU was infringed and the
    value reaches the threshold. -/
def groundC (m : Remedies.Transposition) (a : Award) : Bool :=
  m.derogationCallOff && a.dpsContract && a.dpsInfringement && a.aboveThreshold &&
    !dpsSaved m a

/-- Art. 2d(1): a ground of ineffectiveness. -/
def ineffectivenessGround (m : Remedies.Transposition) (a : Award) : Bool :=
  groundA m a || groundB m a || groundC m a

/-- Arts. 2d(1), 2d(3) and 2e(1): the outcome for the contract (`Remedies.Outcome`). -/
def outcome (m : Remedies.Transposition) (a : Award) : Remedies.Outcome :=
  if ineffectivenessGround m a then
    if m.generalInterest && a.reason.overriding then .alternativePenalties else .ineffective
  else if breach15 m a || breach23 m a || standstillBreach m a then .ineffectiveOrPenalties
  else .effective

/-! ## Time limits (Arts. 2c, 2f) -/

/-- Art. 2c: the last day of the minimum time limit for applying for review of a decision
    communicated to the applicant. -/
def reviewLimitEnd (m : Remedies.Transposition) (c : Remedies.Communication) : Nat :=
  Remedies.standstillEnd m c

/-- Art. 2c last sentence: decisions under Art. 2(1)(b) not individually notified: at least
    10 calendar days from publication. -/
def publishedDecisionLimitEnd (m : Remedies.Transposition) (published : Date) : Nat :=
  Remedies.endOf m published (.days 10)

/-- Art. 2f(1): the last day of the shortest time limit a Member State may set for applying for
    ineffectiveness: 30 days from an adequate trigger (award notice with justification, or
    information with reasons, including the dynamic purchasing system case), and in any case six
    months from conclusion. -/
def ineffectivenessLimitEnd (m : Remedies.Transposition) (trigger : Option Remedies.Trigger)
    (concluded : Date) : Nat :=
  Remedies.ineffectivenessLimitEnd m trigger concluded

/-- Art. 2f(1): an application for ineffectiveness made on or before this day is in time under
    any lawful transposition. -/
def ineffectivenessInTime (m : Remedies.Transposition) (trigger : Option Remedies.Trigger)
    (concluded filed : Date) : Bool :=
  decide (filed.toDays ≤ ineffectivenessLimitEnd m trigger concluded)

/-! ## Corrective mechanism (Art. 8) and final provisions (Arts. 3b, 12 to 14) -/

/-- Art. 8(1): the Commission may invoke the mechanism before conclusion for a serious
    infringement in a procedure within Directive 2014/25/EU or 2014/23/EU, or in relation to
    Art. 26(1) of Directive 2014/25/EU. -/
def commissionMayInvoke (concluded serious inScope art26 : Bool) : Bool :=
  !concluded && serious && (inScope || art26)

/-- Art. 8(3): the last day for the Member State's reply: 21 calendar days from receipt of the
    notification. -/
def replyDeadline (m : Remedies.Transposition) (receipt : Date) : Nat :=
  Remedies.endOf m receipt (.days 21)

/-- Art. 8(4) and 8(5): a further communication is due after a reasoned submission relying on
    pending review proceedings (their result) or after a suspension (when lifted). -/
def followUpDue (r : Remedies.Reply) (reliesOnPendingReview : Bool) : Bool :=
  match r with
  | .corrected => false
  | .reasonedNoCorrection => reliesOnPendingReview
  | .suspended => true

/-- Art. 3b(1): the committee assisting the Commission, set up by Decision 71/306/EEC;
    Art. 3b(2): advisory procedure (Arts. 3 and 7 of Decision 1999/468/EC). -/
def committee : String := "Advisory Committee for Public Contracts"

/-- Art. 12(2): Member States communicate annually the decisions taken under Art. 2d(3). -/
def annualCommunicationOf2d3 : Bool := true

/-- Art. 12a: the Commission's review report was due no later than 20 December 2012. -/
def reviewReportDue : Date := ⟨2012, 12, 20⟩

/-- Art. 13(1): the transposition deadlines by Member State group. -/
inductive Addressee where
  | general
  | spain
  | greece
  | portugal
  deriving DecidableEq, Repr

/-- Art. 13(1): measures before 1 January 1993 (so the last day is 31 December 1992); Spain not
    later than 30 June 1995; Greece and Portugal not later than 30 June 1997. -/
def transpositionDeadline : Addressee → Date
  | .general => ⟨1992, 12, 31⟩
  | .spain => ⟨1995, 6, 30⟩
  | .greece => ⟨1997, 6, 30⟩
  | .portugal => ⟨1997, 6, 30⟩

/-- Art. 14: the Directive is addressed to the Member States. -/
def addressedToMemberStates : Bool := true

/-! ## Theorems -/

/-- Art. 2(1)(d): damages are a required power under either option. -/
theorem damages_always (o : PowerOption) : Power.damages ∈ requiredPowers o := by
  cases o <;> decide

/-- Art. 2(1): set-aside is required only under the annulment option (a) and (b). -/
theorem setAside_only_annulment : Power.setAside ∉ requiredPowers .payment := by decide

/-- Art. 2a(2): without an Art. 2b derogation, a contract concluded on or before the last day of
    the standstill period breaches the standstill. -/
theorem no_conclusion_before_standstill_end (m : Remedies.Transposition) (a : Award)
    (c : Remedies.Communication) (hdec : a.decision = some c) (hder : derogation m a = false)
    (hin : a.concluded.toDays ≤ Remedies.standstillEnd m c) : standstillBreach m a = true := by
  simp only [standstillBreach, standstillRespected, hdec, Remedies.afterStandstill, hder]
  simp only [Bool.not_false, Bool.true_and, Bool.not_eq_true', decide_eq_false_iff_not]
  omega

/-- Art. 2a(2): a lawful conclusion (no derogation, no breach) comes more than 10 days after the
    award decision was sent, whatever the means. -/
theorem lawful_conclusion_after_ten (m : Remedies.Transposition) (a : Award)
    (c : Remedies.Communication) (hdec : a.decision = some c)
    (hr : c.sent.toDays ≤ c.received.toDays) (hder : derogation m a = false)
    (h : standstillBreach m a = false) : c.sent.toDays + 10 < a.concluded.toDays := by
  have hs : standstillRespected m a = true := by
    simpa [standstillBreach, hder] using h
  simp only [standstillRespected, hdec] at hs
  exact Remedies.afterStandstill_gt_10 m c _ hr hs

/-- Art. 2a(2): with the 15-day rule for other means, the standstill runs 15 days from the day
    after sending, and never ends before sending plus 15 days. -/
theorem fifteen_days_other_means (m : Remedies.Transposition) (c : Remedies.Communication)
    (hrule : m.otherRule = .fifteenFromSending) (hm : c.means = .other) :
    Remedies.standstillEnd m c = Remedies.endOf m c.sent (.days 15) ∧
      c.sent.toDays + 15 ≤ Remedies.standstillEnd m c := by
  have h : Remedies.standstillEnd m c = Remedies.endOf m c.sent (.days 15) := by
    simp only [Remedies.standstillEnd, Remedies.minPeriod, hrule, hm]
  refine ⟨h, ?_⟩
  rw [h]
  exact Remedies.endOf_days_ge m c.sent 15

/-- Art. 2a(2): fax or electronic means give 10 days from the day after sending. -/
theorem ten_days_electronic (m : Remedies.Transposition) (c : Remedies.Communication)
    (hm : c.means = .electronic) :
    Remedies.standstillEnd m c = Remedies.endOf m c.sent (.days 10) := by
  simp only [Remedies.standstillEnd, Remedies.minPeriod, hm]

/-- Counterexample (Art. 2a(2)): the 15-day floor is not universal for other means. Under the
    10-days-from-receipt rule with plain calendar counting, a letter received the day after it
    was sent ends the standstill before sending plus 15 days. -/
theorem receipt_rule_shorter (m : Remedies.Transposition) (c : Remedies.Communication)
    (hcal : m.counting = .calendar) (hrule : m.otherRule = .tenFromReceipt)
    (hm : c.means = .other) (hr : c.received.toDays = c.sent.toDays + 1) :
    Remedies.standstillEnd m c < c.sent.toDays + 15 := by
  simp only [Remedies.standstillEnd, Remedies.minPeriod, Remedies.endOf, hrule, hm, hcal,
    Period.lastDay]
  omega

/-- Art. 2f(1): the ineffectiveness time limits are ordered: with an adequate trigger the
    minimum limit ends no later than the 30-day period and no later than the six-month
    long-stop. -/
theorem ineffectiveness_limits_ordered (m : Remedies.Transposition) (t : Remedies.Trigger)
    (d : Date) (ht : t.adequate = true) :
    ineffectivenessLimitEnd m (some t) d ≤ Remedies.endOf m t.date (.days 30) ∧
      ineffectivenessLimitEnd m (some t) d ≤ Remedies.longStopEnd m d := by
  simp only [ineffectivenessLimitEnd, Remedies.ineffectivenessLimitEnd, ht, ite_true]
  exact ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩

/-- Art. 2f(1): the 30-day period from an adequate trigger lasts at least 30 days, whatever the
    counting. -/
theorem thirty_days_at_least (m : Remedies.Transposition) (t : Remedies.Trigger) :
    t.date.toDays + 30 ≤ Remedies.endOf m t.date (.days 30) :=
  Remedies.endOf_days_ge m t.date 30

/-- Art. 2f(1)(a): without an adequate trigger only the six-month long-stop applies. -/
theorem no_trigger_longStop (m : Remedies.Transposition) (d : Date) :
    ineffectivenessLimitEnd m none d = Remedies.longStopEnd m d := rfl

/-- Art. 2b: a framework call-off with a prior notice required and concerned competitors gets
    no derogation under this Directive, unlike Art. 2b(c) of Directive 89/665/EEC. -/
theorem frameworkCallOff_no_derogation (m : Remedies.Transposition) (a : Award)
    (hn : a.noticeRequired = true) (hs : soleTenderer a = false) (hd : a.dpsContract = false) :
    derogation m a = false := by
  simp [derogation, hn, hs, hd]

/-- Contrast (Art. 2b(c) of Directive 89/665/EEC): there, a call-off under a framework agreement
    does benefit from the derogation where the Member State adopted it. -/
theorem contrast_89_665_callOff (m : Remedies.Transposition) (a : Remedies.Award)
    (hm : m.derogationCallOff = true) (hc : a.callOff = true) :
    Remedies.derogation m a = true := by
  simp [Remedies.derogation, hm, hc]

/-- Art. 2d(5): where the entity sent the award decision with reasons and waited for the
    standstill, the dynamic purchasing system ground (c) does not apply. -/
theorem dpsSaved_removes_groundC (m : Remedies.Transposition) (a : Award)
    (h : dpsSaved m a = true) : groundC m a = false := by
  simp [groundC, h]

/-- Art. 2d(4): a VEAT notice meeting its three conditions removes ground (a). -/
theorem veat_removes_groundA (m : Remedies.Transposition) (a : Award)
    (h : veatSaves m a = true) : groundA m a = false := by
  simp [groundA, h]

/-- Art. 2d(4) third indent: a VEAT notice is no help if the contract is concluded within
    10 days of its publication. -/
theorem veat_too_early (m : Remedies.Transposition) (a : Award) (v : Remedies.VeatNotice)
    (hv : a.veat = some v) (h : a.concluded.toDays ≤ v.published.toDays + 10) :
    veatSaves m a = false := by
  have := Remedies.endOf_days_ge m v.published 10
  simp only [veatSaves, hv, Bool.and_eq_false_iff]
  right; right
  simp only [decide_eq_false_iff_not]
  omega

/-- Art. 2d(3): where overriding reasons are accepted, a contract with a ground of
    ineffectiveness is maintained with alternative penalties instead. -/
theorem overriding_gives_penalties (m : Remedies.Transposition) (a : Award)
    (hg : ineffectivenessGround m a = true) (hm : m.generalInterest = true)
    (hr : a.reason.overriding = true) : outcome m a = .alternativePenalties := by
  simp [outcome, hg, hm, hr]

/-- Art. 2(7): a bid-cost claim fails without a real chance of winning. -/
theorem bidCost_needs_realChance (i c : Bool) : bidCostClaim i false c = false := by
  cases i <;> rfl

/-- Art. 2(6): before conclusion the full set of powers remains available. -/
theorem powers_before_conclusion (o : PowerOption) (lim : Bool) :
    availablePowers o lim false = requiredPowers o := by
  simp [availablePowers]

/-- Non-vacuity witness (Art. 2d(1)(a)): a direct award without the required notice and without
    a VEAT notice. -/
def directAward : Award := { noticePublished := false, concluded := ⟨2026, 12, 18⟩ }

/-- Non-vacuity (Art. 2d(1)(a)): the direct award is ineffective under any transposition, no
    reason having been invoked under Art. 2d(3). -/
theorem directAward_ineffective (m : Remedies.Transposition) :
    groundA m directAward = true ∧ outcome m directAward = .ineffective := by
  have hg : groundA m directAward = true := by
    simp [groundA, veatSaves, directAward]
  refine ⟨hg, ?_⟩
  have hi : ineffectivenessGround m directAward = true := by simp [ineffectivenessGround, hg]
  have hr : directAward.reason.overriding = false := rfl
  simp only [outcome, hi, hr, Bool.and_false, ite_true]
  rfl

/-! ## Non-discrimination, separate bodies, enforcement, committee and information
(Arts. 1(2), 2(2), 2(8), 3b and 12) -/

/-- Art. 1(2): the source of the rule a claim for harm relies on. -/
inductive RuleSource where
  | nationalImplementingUnionLaw | otherNational
  deriving DecidableEq, Repr

/-- Art. 1(2): the conditions for a claim in respect of harm (standing, remedies, time limits),
    as a level of access; no discrimination between undertakings on account of the source of the
    rule: the access granted must be the same for both. -/
def noDiscrimination (access : RuleSource → Nat) : Bool :=
  access .nationalImplementingUnionLaw == access .otherNational

theorem lesser_access_for_union_rules_discriminates :
    noDiscrimination (fun | .nationalImplementingUnionLaw => 1 | .otherNational => 2) = false := by
  decide

/-- Art. 2(2): the powers of Art. 2(1) and Arts. 2d and 2e, and the bodies exercising them. A
    Member State may spread them over separate bodies; what matters is that every power is held
    by some body. -/
inductive ReviewPower where
  | interimMeasures | setAside | otherMeasuresOrPayment | damages | ineffectiveness | penalties
  deriving DecidableEq, Repr

/-- Art. 2(2): every power held by at least one body, separate bodies allowed. -/
def powersConferred (bodies : List (List ReviewPower)) (required : List ReviewPower) : Bool :=
  required.all (fun p => bodies.any (p ∈ ·))

theorem separate_bodies_suffice :
    powersConferred [[.interimMeasures, .setAside], [.damages]]
      [.interimMeasures, .setAside, .damages] = true := by decide

/-- Art. 2(8): review decisions can be effectively enforced; a remedy that cannot be enforced
    does not satisfy the Directive whatever the powers conferred. -/
def effectiveRemedy (powersOk enforceable : Bool) : Bool := powersOk && enforceable

/-- Art. 3b(2): the committee procedure is the advisory procedure (Arts. 3 and 7 of Decision
    1999/468/EC, now Art. 4 of Regulation 182/2011 under its Art. 13(1)(b)): the Commission takes
    the utmost account of the opinion, which does not bind it. -/
def advisoryBinding : Bool := false

/-- Art. 12(1): the Commission may request, after consulting the Committee, information on the
    operation of national review procedures. -/
def informationRequestValid (committeeConsulted : Bool) : Bool := committeeConsulted

/-- Art. 12(2): each year the text of every Art. 2d(3) decision, with its reasons, is
    communicated; a communication is complete when every decision of the year is in it. -/
def communicationComplete (decisionsOfYear communicated : List Nat) (reasonsGiven : Bool) : Bool :=
  decisionsOfYear.all (· ∈ communicated) && reasonsGiven

end EuLaw.Procurement.UtilitiesRemedies
