import EuLawLean.Institutions.OfficialJournal
import Init.Data.Rat.Lemmas

/-!
# Irregularities concerning the European Globalisation Adjustment Fund for Displaced Workers

[Delegated Regulation (EU) 2024/204](https://eur-lex.europa.eu/eli/reg_del/2024/204/oj/eng)
and [Implementing Regulation (EU) 2024/203](https://eur-lex.europa.eu/eli/reg_impl/2024/203/oj/eng),
both published on 29 February 2024. The original texts are current. They jointly implement
the Member State's reporting duty in [Regulation (EU) 2021/691, Art. 23(1)](https://eur-lex.europa.eu/eli/reg/2021/691/oj/eng).
The reporting threshold uses the EGF contribution alone. Exact rational euros avoid premature
rounding at the threshold. National factual findings, legally established links, secrecy
authorisations and the assessment of undue delay are inputs. Independent OLAF or European
Public Prosecutor's Office notification duties remain distinct (2024/204, recital 10).
-/

namespace EuLaw.Social.EGFIrregularities

open EuLaw.Time

/-- 2024/203 Art. 4 and 2024/204 Art. 5: both apply directly from the day after publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2024, 2, 29⟩ (some .dayFollowing)

/-- 2024/203 Art. 1 and 2024/204 Art. 1: the format, criteria and data concern Member
    State reports on EGF irregularities, under the second subparagraph of Art. 23(1). -/
def withinRegime (asOf : Date) (concernsEGF : Bool) : Bool :=
  concernsEGF && decide (asOf.Valid ∧ entryIntoForce ≤ asOf)

/-- 2024/204 Art. 2(b), incorporating 2021/691 Art. 3(4): assessed facts pointing to a
    breach by act or omission of an operator involved in EGF implementation. Potential
    prejudice by unjustified expenditure suffices, even if the payment was prevented. -/
structure Finding where
  firstWrittenAssessment : Bool
  competentAdministrativeOrJudicialAuthority : Bool
  specificFactsPointToBreachByOperator : Bool
  actualOrPotentialUnjustifiedChargeToUnionBudget : Bool
  deriving Repr

/-- 2024/204 Art. 2(b), Art. 3(1): no final judgment or irrevocable factual finding is
    required. The initial assessment may be revised or withdrawn in later proceedings. -/
def Finding.primary (f : Finding) : Bool :=
  f.firstWrittenAssessment && f.competentAdministrativeOrJudicialAuthority &&
  f.specificFactsPointToBreachByOperator && f.actualOrPotentialUnjustifiedChargeToUnionBudget

/-- 2024/204 Art. 2(a): proceedings at national level to establish intentional conduct.
    The applicable definitions include the offences of Directive 2017/1371 or the Convention
    for non-bound States. Mere suspicion and a final finding of fraud have different roles. -/
structure FraudProceedings where
  administrativeOrJudicialProceedingsInitiated : Bool := false
  seekToEstablishIntentionalBehaviour : Bool := false
  deriving Repr

/-- 2024/204 Art. 2(a): classification for reporting, independently of final liability. -/
def FraudProceedings.suspected (p : FraudProceedings) : Bool :=
  p.administrativeOrJudicialProceedingsInitiated && p.seekToEstablishIntentionalBehaviour

/-- 2024/204 Art. 3(3)(o)-(q): monetary breakdown in euros. For the affected amount, the
    Fund part need not equal the public payment already made. National public and private
    co-financing are disjoint here and together give the national co-financing figure. -/
structure Financing where
  fund : Rat
  nationalPublic : Rat := 0
  nationalPrivate : Rat := 0
  deriving Repr

/-- 2024/204 Art. 3(3)(o)-(q): full expenditure includes the EGF and both domestic sources. -/
def Financing.total (f : Financing) : Rat := f.fund + f.nationalPublic + f.nationalPrivate

/-- 2024/204 Art. 3(2)(a): each element is a distinct irregularity linked to the assessed
    case, with its own EGF contribution in euros. The authority establishes the set of linked
    cases. Case identifiers prevent counting the principal case or a linked case twice. -/
structure CaseAmount where
  id : Nat
  fundEuros : Rat
  deriving Repr

/-- 2024/204 Art. 3(2)(a): the own contribution of exactly EUR 10 000 is reportable on
    amount. For a smaller own contribution the linked total must strictly exceed 10 000.
    None denotes contradictory evidence (duplicate identity or negative amount). -/
def meetsAmount (own : CaseAmount) (linked : List CaseAmount) : Option Bool :=
  let cases := own :: linked
  if (cases.map (·.id)).Nodup && cases.all (fun c => decide (0 ≤ c.fundEuros)) then
    some (decide (10000 ≤ own.fundEuros) || decide (10000 < (cases.map (·.fundEuros)).sum))
  else none

/-- 2024/204 Art. 3(2)(b)-(d): findings on the specified statutory exceptions. Voluntary
    disclosure must be by the operator to the managing or other competent authority before
    either detects the irregularity, regardless of payment. Authority detection and correction
    must precede inclusion in the statement of expenditure submitted with the final report. -/
structure Exceptions where
  solelyNonFraudulentBankruptcyNonExecution : Bool := false
  voluntaryDisclosureByOperatorBeforeDetection : Bool := false
  authorityDetectedAndCorrectedBeforeFinalStatement : Bool := false
  deriving Repr

/-- 2024/204 Art. 3(2): suspected fraud disapplies (c) and (d), without removing (a) or (b). -/
def Exceptions.excludes (e : Exceptions) (suspected : Bool) : Bool :=
  e.solelyNonFraudulentBankruptcyNonExecution || (!suspected &&
    (e.voluntaryDisclosureByOperatorBeforeDetection || e.authorityDetectedAndCorrectedBeforeFinalStatement))

/-- 2024/204 Art. 3(4): the requirement of authorisation is contingent on confidentiality
    under national law. The authorisation comes from the competent tribunal, court or body. -/
def mayTransmit (nationalInvestigationConfidentiality authorisationObtained : Bool) : Bool :=
  !nationalInvestigationConfidentiality || authorisationObtained

/-- 2024/204 Arts. 1-3 and 2024/203 Art. 2: primary finding on an EGF file assessed as of
    this date. Missing authorisation defers transmission without extinguishing the duty. -/
inductive InitialDuty where
  | outsideRegime | awaitingFinding | invalidAmounts | excepted | awaitingAuthorisation | report
  deriving DecidableEq, Repr

/-- 2024/204 Art. 3(1)-(4): determine the initial duty. The linked list is exhaustive for
    the related irregularities and uses their assessed (actual or potential) Fund contribution.
    National or private contributions in the principal expenditure never enter the threshold. -/
def initialDuty (asOf : Date) (concernsEGF : Bool) (finding : Finding) (id : Nat) (affected : Financing)
    (linked : List CaseAmount) (fraud : FraudProceedings) (exceptions : Exceptions)
    (confidential authorised : Bool) : InitialDuty := Id.run do
  if !withinRegime asOf concernsEGF then return .outsideRegime
  if !finding.primary then return .awaitingFinding
  match meetsAmount ⟨id, affected.fund⟩ linked with
  | none => return .invalidAmounts
  | some material =>
    if !material || exceptions.excludes fraud.suspected then return .excepted
    if !mayTransmit confidential authorised then return .awaitingAuthorisation
    return .report

/-- 2024/204 Art. 3(3)(a)-(r): information in the initial report. Data records refer to
    this case. Field checks concern information actually supplied; identifiers are never
    fabricated where none exists. The conditionality in (b) does not erase (c) or (d). -/
inductive Field where
  | caseMeasureOperation | identitiesAndRoles | nationalIDs | vatNumbers | region
  | infringedProvisions | firstSuspicionDateAndSource | practices | suspectedFraud
  | discoveryMethod | olafNumber | memberStatesInvolved | occurrencePeriodOrDate
  | primaryFindingDate | totalExpenditureBreakdown | affectedBreakdown
  | preventedPaymentBreakdown | natureOfExpenditure
  deriving DecidableEq, Repr

/-- 2024/204 Art. 3(3)(b),(i),(k),(l),(q): facts which govern the conditional fields.
    The assessing authority supplies the relevance and applicability findings for this file. -/
structure FieldContext where
  identitiesRelevant : Bool
  fraudIndicationAppropriate : Bool
  olafCaseApplicable : Bool
  statesInformationAppropriate : Bool
  anyPublicContributionPaidToOperator : Bool
  fraud : FraudProceedings
  deriving Repr

/-- 2024/204 Art. 3(3): (o), (p) and, where required, (q) each contain their own EU and
    national co-financing breakdown, including any private contributions. The prevented
    payment must be indicated in suspected fraud where no public contribution was paid. -/
def requiredFields (c : FieldContext) : List Field :=
  [Field.caseMeasureOperation] ++ (if c.identitiesRelevant then [.identitiesAndRoles] else []) ++
  [.nationalIDs, .vatNumbers, .region, .infringedProvisions, .firstSuspicionDateAndSource, .practices] ++
  (if c.fraudIndicationAppropriate || c.fraud.suspected then [.suspectedFraud] else []) ++ [.discoveryMethod] ++
  (if c.olafCaseApplicable then [.olafNumber] else []) ++
  (if c.statesInformationAppropriate then [.memberStatesInvolved] else []) ++
  [.occurrencePeriodOrDate, .primaryFindingDate, .totalExpenditureBreakdown, .affectedBreakdown] ++
  (if c.fraud.suspected && !c.anyPublicContributionPaidToOperator then [.preventedPaymentBreakdown] else []) ++
  [.natureOfExpenditure]

/-- 2024/204 Art. 3(3),(5): initial reports must include the information already available.
    A temporarily unavailable required field triggers follow-up when information is obtained;
    the first report need not wait for every investigation to finish. At least some
    case information must be available to establish an actual initial report. -/
def initialDataReady (c : FieldContext) (available suppliedCorrectly : Field → Bool) : Bool :=
  let fields := requiredFields c
  fields.any available && fields.all (fun f => !available f || suppliedCorrectly f)

/-- 2024/204 Art. 3(5): outstanding required fields, including corrections and complements.
    Once relevant information is obtained, it must be sent without delay under 2024/203
    Art. 2(3). A newly discovered error makes an already transmitted field outstanding again. -/
def outstandingFields (c : FieldContext) (reportedPreviously needsCorrectionOrComplement : Field → Bool) : List Field :=
  (requiredFields c).filter (fun f => !reportedPreviously f || needsCorrectionOrComplement f)

/-- 2024/204 Art. 3(6): proceedings imposing administrative measures or administrative or
    criminal penalties. Their initiation, conclusion, abandonment and outcomes are reportable.
    Penalty details include administrative/criminal nature and details, EU/national legal
    basis and whether fraud was established. -/
inductive ProcedureEvent where | none | initiated | concluded | abandoned | outcome deriving DecidableEq, Repr

/-- 2024/204 Art. 3(6): penalty information is additional to the information about the
    proceeding itself, including when a penalty was imposed without a final finding of fraud. -/
def procedureReportComplete (event : ProcedureEvent) (eventAndOutcomeAsApplicable : Bool)
    (penaltyImposed natureAndDetails legalBasis fraudOutcome : Bool) : Bool :=
  (event == .none || eventAndOutcomeAsApplicable) &&
    (!penaltyImposed || (natureAndDetails && legalBasis && fraudOutcome))

/-- 2024/203 Art. 2(1)-(3), 2024/204 Art. 3(3)-(7): different sources of the duty to
    transmit. A written Commission request may concern either one irregularity or a group. -/
inductive MessageKind where | initial | followUp | commissionRequest deriving DecidableEq, Repr

/-- 2024/203 Art. 2: sending to the Commission electronically via the dedicated IMS is
    required. For an initial report urgency runs from discovery, for a follow-up from
    obtaining the relevant information. The legislation sets no automatic day count.
    Art. 2 prescribes no separate 'without delay' rule for the Art. 3(7) request. -/
def correctTransmission (kind : MessageKind) (commissionViaElectronicIMS
    withoutDelayFromDiscovery withoutDelayFromNewInformation : Bool) : Bool :=
  commissionViaElectronicIMS && match kind with
  | .initial => withoutDelayFromDiscovery
  | .followUp => withoutDelayFromNewInformation
  | .commissionRequest => true

/-- 2024/204 Art. 3(5)-(7): duty to supply additional information. Routine updates concern
    a previously reported irregularity. The written, specific Commission request is a separate
    basis; confidentiality authorisation under Art. 3(4) remains applicable. -/
def followUpDue (alreadyReported : Bool) (outstandingNowAvailable : List Field)
    (event : ProcedureEvent) (penaltiesNowImposed : Bool) : Bool :=
  alreadyReported && (!outstandingNowAvailable.isEmpty || event != .none || penaltiesNowImposed)

/-- 2024/204 Art. 3(4)-(6), 2024/203 Art. 2(1),(3): complete and timely follow-up on the
    missing, corrected or supplementary information that has now been obtained and on any
    procedure or penalty update. The list excludes information still unavailable. -/
def followUpReportCompliant (alreadyReported : Bool) (outstandingNowAvailable : List Field)
    (suppliedCorrectly : Field → Bool) (event : ProcedureEvent) (eventAndOutcome : Bool)
    (penaltyImposed natureAndDetails legalBasis fraudOutcome : Bool)
    (confidential authorised commissionViaElectronicIMS withoutDelayFromNewInformation : Bool) : Bool :=
  followUpDue alreadyReported outstandingNowAvailable event penaltyImposed && mayTransmit confidential authorised &&
    outstandingNowAvailable.all suppliedCorrectly &&
    procedureReportComplete event eventAndOutcome penaltyImposed natureAndDetails legalBasis fraudOutcome &&
    correctTransmission .followUp commissionViaElectronicIMS false withoutDelayFromNewInformation

/-- 2024/204 Art. 3(7): a written request for information on a particular case or group. -/
def commissionRequestDue (written identifiesCaseOrGroup : Bool) : Bool := written && identifiesCaseOrGroup

/-- 2024/203 Art. 3(2): moments for publication of the Commission's monthly accounting
    rate and transmission. Within a day the ordering number records the actual sequence
    (the same number can describe the same moment). Dates refer to a consistent time basis. -/
structure Moment where
  day : Date
  order : Nat := 0
  deriving DecidableEq, Repr

/-- 2024/203 Art. 3(2): include rates already published at the instant of initial reporting. -/
def Moment.noLater (a b : Moment) : Bool :=
  decide (a.day < b.day ∨ (a.day = b.day ∧ a.order ≤ b.order))

/-- 2024/203 Art. 3(2): one applicable InforEuro monthly accounting rate, quoted in national
    currency units per euro. The caller supplies the Commission's electronically published
    series for the currency concerned. Separate entries may reflect published revisions. -/
structure Rate where
  year : Nat
  month : Nat
  published : Moment
  unitsPerEuro : Rat
  deriving Repr

/-- 2024/203 Art. 3(2): publication data must be valid and the exchange rate positive. -/
def Rate.valid (r : Rate) : Bool :=
  decide (0 < r.year ∧ 1 ≤ r.month ∧ r.month ≤ 12 ∧ r.published.day.Valid ∧ 0 < r.unitsPerEuro)

/-- 2024/203 Art. 3(2): the latest eligible publication, even if the data are not supplied
    in publication order. The official series has one effective value per publication moment
    for the requested currency and period. -/
def latestRate (rates : List Rate) (eligible : Rate → Bool) : Option Rate :=
  rates.foldl (fun best r =>
    if r.valid && eligible r && best.all (fun previous => previous.published.noLater r.published)
    then some r else best) none

/-- 2024/203 Art. 3(1)-(2): a report must be denominated in euro. Inputs in euro need no
    conversion. For a State outside the euro at submission, use the registration month where
    expenditure is registered by submission. For expenditure still unregistered, even on a
    follow-up, freeze the latest published rate at the initial report. Historic amounts in a
    former currency of a State already using the euro need separate lawful conversion. -/
inductive Amount where | euro (amount : Rat) | nationalCurrency (amount : Rat) deriving Repr

/-- 2024/203 Art. 3(2): input moment is the actual registration in the competent authority's
    accounting system. Each monetary item may have its own entry date. The timeline is
    assessed at the submission being prepared; subsequent registration is not retrospective.
    A conversion unavailable on these facts returns none, never a zero or an invented rate. -/
def reportEuros (value : Amount) (stateUsesEuroAtSubmission : Bool)
    (registered : Option Moment) (initial submitted : Moment) (rates : List Rate) : Option Rat := do
  guard (initial.day.Valid && submitted.day.Valid && initial.noLater submitted)
  match value with
  | .euro amount => return amount
  | .nationalCurrency amount =>
    guard (!stateUsesEuroAtSubmission)
    guard (registered.all (fun t => decide t.day.Valid))
    let booked := registered.filter (fun t => t.noLater submitted)
    let selected ← latestRate rates (fun r => match booked with
      | some t => r.year == t.day.year && r.month == t.day.month && r.published.noLater submitted
      | none => r.published.noLater initial)
    return amount / selected.unitsPerEuro

/-- 2024/203 Arts. 2-3, 2024/204 Art. 3: qualification of the reporting evidence and
    actual transmission are separate. Missing details to be supplied later are allowed,
    but a Member State cannot ignore the available information or the IMS and timing duties. -/
def initialReportCompliant (duty : InitialDuty) (c : FieldContext)
    (available suppliedCorrectly : Field → Bool) (commissionViaElectronicIMS
    withoutDelayFromDiscovery monetaryEntriesInEuro : Bool) : Bool :=
  duty == .report && monetaryEntriesInEuro && initialDataReady c available suppliedCorrectly &&
    correctTransmission .initial commissionViaElectronicIMS withoutDelayFromDiscovery false

/-- 2024/204 Art. 4(1): Commission risk analysis with IT support, and reports or systems
    based on the information received which serve better risk identification, are authorised
    uses. Other use is separately subject to Art. 4(2)-(4). -/
inductive Use where
  | commissionRiskAnalysis | commissionRiskReport | commissionRiskIdentificationSystem
  | otherUnionFinancialProtection | otherPurpose
  deriving DecidableEq, Repr

/-- 2024/204 Art. 4(2): professional secrecy, equivalent protection under the reporting
    State's law and applicable Union rules, and all necessary precautions by the Member
    States and Commission. These duties survive permission for a particular disclosure. -/
structure Safeguards where
  professionalSecrecy : Bool
  nationalEquivalentProtection : Bool
  unionInstitutionProtection : Bool
  necessaryConfidentialityPrecautions : Bool
  deriving Repr

/-- 2024/204 Art. 4(2): the four safeguards are cumulative. -/
def Safeguards.satisfied (s : Safeguards) : Bool :=
  s.professionalSecrecy && s.nationalEquivalentProtection && s.unionInstitutionProtection &&
    s.necessaryConfidentialityPrecautions

/-- 2024/204 Art. 4(1)-(4): disclosure and purpose have independent consent requirements.
    The recipient test means a person in a Member State or EU institution, agency, office
    or body whose duties require access. Both consents mean express consent of the State
    that provided the information, covering the disclosure or purpose actually in question.
    Risk reports and systems here are based on the received information for risk identification. -/
def processingPermitted (s : Safeguards) (purpose : Use) (isCommission currentRecipientNeedsAccess
    discloses consentToDisclosure consentToPurpose : Bool) : Bool :=
  let riskFunction := purpose == .commissionRiskAnalysis || purpose == .commissionRiskReport ||
    purpose == .commissionRiskIdentificationSystem
  s.satisfied && (!riskFunction || isCommission) && (!discloses || currentRecipientNeedsAccess || consentToDisclosure) &&
    (purpose != .otherPurpose || consentToPurpose)

/-- 2024/204 Art. 3(2)(a): in a consistent file with no interlinked cases, the
    individual case meets the amount test exactly when its EGF contribution is at least EUR 10 000. -/
theorem singleThreshold (id : Nat) (euros : Rat) (h : 0 ≤ euros) :
    meetsAmount ⟨id, euros⟩ [] = some (decide (10000 ≤ euros)) := by
  by_cases covers : 10000 ≤ euros
  · simp [meetsAmount, h, covers]
  · have below : ¬ 10000 < euros := fun strict => covers (Rat.le_of_lt strict)
    simp [meetsAmount, h, covers, Rat.add_zero, below]

/-- 2024/204 Art. 3(2)(c)-(d): a suspected-fraud case cannot be exempted solely by
    voluntary disclosure or correction before the final statement. -/
theorem fraudDisappliesDisclosureAndCorrection (e : Exceptions)
    (h : e.solelyNonFraudulentBankruptcyNonExecution = false) : e.excludes true = false := by
  simp [Exceptions.excludes, h]

/-- 2024/204 Art. 4(2)-(4): the supplying State's consents to disclosure and purpose do
    not dispense with professional secrecy or the other mandatory safeguards. -/
theorem processingRequiresProtection (s : Safeguards) (u : Use) (c n d cd cp : Bool)
    (h : processingPermitted s u c n d cd cp = true) : s.satisfied = true := by
  simp only [processingPermitted, Bool.and_eq_true] at h
  exact h.1.1.1

end EuLaw.Social.EGFIrregularities
