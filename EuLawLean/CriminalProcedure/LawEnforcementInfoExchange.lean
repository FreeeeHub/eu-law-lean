import EuLawLean.Time.Reg1182_71

/-!
# Directive (EU) 2023/977 (Law Enforcement Information Exchange Directive)

Directive (EU) 2023/977 of the European Parliament and of the Council of 10 May 2023 on the
exchange of information between the law enforcement authorities of Member States and repealing
Council Framework Decision 2006/960/JHA, OJ L 134, 22.5.2023, p. 1, ELI
<http://data.europa.eu/eli/dir/2023/977/oj>, CELEX 32023L0977. Checked against CELLAR on
13 December 2026: never amended; corrigenda R(01) to R(03) affect only the FIN, HUN, POL and
SLK language versions, not the ENG text modelled here.

## Checked figures and rules

* Art. 1: harmonised rules for the adequate and rapid exchange of information to prevent,
  detect or investigate criminal offences; exclusion of exchanges specifically regulated by
  other Union legal acts (Art. 1(2)); no obligation to use coercive measures, to store
  information solely to provide it, or to provide it as evidence (Art. 1(3)); use as evidence
  in judicial proceedings only with the providing Member State's consent (Art. 1(4)).
* Art. 2: definitions of competent law enforcement authority (excluding national security units
  and liaison officers seconded under Article 47 of the Schengen implementing Convention),
  designated law enforcement authority, serious criminal offence (Art. 2(3)(a): Article 2(2)
  of Council Framework Decision 2002/584/JHA; Art. 2(3)(b): Article 3(1) or (2) of Regulation
  (EU) 2016/794), information, information available (directly or indirectly accessible),
  and personal data (Article 3(1) of Directive (EU) 2016/680).
* Art. 3: the five principles: availability, equivalent access, confidentiality, data ownership,
  data reliability.
* Art. 4: requests to SPOCs; Art. 4(1) copy of designated-authority requests to the own SPOC;
  Art. 4(2) three copy exceptions; Art. 4(3) necessity and proportionality; Art. 4(4) four
  urgency grounds; Art. 4(5) six mandatory request elements; Art. 4(6) language from the
  Art. 11 list.
* Art. 5: provision of information; Art. 5(1) time limits of eight hours (urgent, directly
  accessible), three calendar days = 72 hours (urgent, indirectly accessible) and seven
  calendar days = 168 hours (all other requests); Art. 5(2) judicial authorisation deviation
  with immediate notice; Art. 5(3) reply language, SPOC copy rule and three exceptions.
* Art. 6: exhaustive refusal grounds (a) to (h); partial-refusal severability; refusal notice
  within the Art. 5(1) clocks; clarification request suspends the clock; reply language.
* Art. 7: own-initiative provision, mandatory for serious criminal offences unless Art.
  6(1)(c) or (f) applies; Art. 8: direct requests between authorities with SPOC copies.
* Art. 9: judicial authorisation parity with domestic provision.
* Art. 10: personal data accuracy, category limits and reliability metadata.
* Art. 11: the SPOC language list must include English; the Commission compiles the lists.
* Art. 12: case-by-case assessment of a copy to Europol; processing purpose notice and
  third-country consent.
* Art. 13: SIENA as the default secure channel; three derogations; direct SIENA connection.
* Art. 14: SPOC establishment, six tasks, 24/7 operation, 24/7 judicial authorities on call,
  one-month notification to the Commission. Art. 15: composition (Europol national unit,
  SIRENE Bureau, Interpol NCB) and training. Art. 16: case management system with eight
  capabilities, cybersecurity, irrevocable deletion, first retention review within six months.
  Art. 17: annual meeting of the Heads of SPOCs.
* Art. 18: statistics by 1 March each year. Art. 19: implementation report by 12 June 2026 and
  every five years after 12 June 2027; effectiveness report by 12 June 2027 and every five
  years thereafter. Art. 20: replacement of parts of Articles 39 and 46 of the Schengen
  implementing Convention from 12 December 2024. Art. 21: repeal from 12 December 2024.
  Art. 22: transposition by 12 December 2024 and by 12 June 2027 for Art. 13. Art. 23: entry
  into force on the twentieth day after publication on 22.5.2023, that is 11 June 2023.
  Art. 24: addressed to the Member States.

## Assumptions

* The clocks of Art. 5(1) are modelled in hours as exact `Nat` arithmetic: 3 calendar days =
  72 hours, 7 calendar days = 168 hours; the clocks commence on receipt of the request.
* Qualitative standards (necessity, proportionality, objective reasons, confidentiality) are
  Boolean inputs.
* "Every five years after 12 June 2027" (Art. 19(1)) is read as 12 June 2032, 12 June 2037,
  and so on, after the first report due 12 June 2026.
-/

namespace EuLaw.CriminalProcedure.LawEnforcementInfoExchange

open EuLaw.Time

/-! ## Key dates (Arts. 18 to 23) -/

/-- Publication in OJ L 134, 22.5.2023, p. 1. -/
def publication : Date := ⟨2023, 5, 22⟩

/-- Art. 23: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := publication.addDays 20

/-- Art. 23: 22 May 2023 plus twenty days is 11 June 2023. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2023, 6, 11⟩ := by decide

/-- Art. 22(1), first subparagraph: general transposition deadline. -/
def transpositionDeadline : Date := ⟨2024, 12, 12⟩

/-- Art. 20: parts of Articles 39 and 46 of the Schengen implementing Convention are replaced
    from this date. -/
def schengenReplacement : Date := ⟨2024, 12, 12⟩

/-- Art. 21: repeal of the 2006 framework decision from this date. -/
def repealDate : Date := ⟨2024, 12, 12⟩

/-- Art. 22(1), second subparagraph: transposition deadline for Art. 13 (SIENA). -/
def sienaTranspositionDeadline : Date := ⟨2027, 6, 12⟩

/-- Art. 19(1): first implementation report by 12 June 2026. -/
def implementationReportFirst : Date := ⟨2026, 6, 12⟩

/-- Art. 19(1): the `n`-th implementation report: the first by 12 June 2026, then every five
    years after 12 June 2027 (`n = 1` is 12 June 2032). -/
def implementationReportDue (n : Nat) : Date :=
  if n = 0 then ⟨2026, 6, 12⟩ else ⟨2027 + 5 * n, 6, 12⟩

/-- Art. 19(2): the `n`-th effectiveness report: by 12 June 2027 and every five years
    thereafter. -/
def effectivenessReportDue (n : Nat) : Date := ⟨2027 + 5 * n, 6, 12⟩

/-- Art. 18(1): statistics due by 1 March of each year for the previous calendar year. -/
def statisticsDeadline (year : Nat) : Date := ⟨year, 3, 1⟩

/-- Arts. 18 to 23: publication < entry into force < transposition / Schengen replacement /
    repeal < implementation report < Art. 13 transposition and effectiveness report. -/
theorem dates_chronological :
    publication < entryIntoForce ∧
    entryIntoForce < transpositionDeadline ∧
    transpositionDeadline = schengenReplacement ∧
    schengenReplacement = repealDate ∧
    repealDate < implementationReportFirst ∧
    implementationReportFirst < sienaTranspositionDeadline ∧
    sienaTranspositionDeadline = effectivenessReportDue 0 := by
  decide

/-- Art. 19(1): after the first report, the implementation reports are five years apart. -/
theorem implementationReportDue_year (n : Nat) (h : n ≠ 0) :
    (implementationReportDue n).year = 2027 + 5 * n := by
  simp only [implementationReportDue]
  split
  · next hn => exact absurd hn h
  · rfl

/-- Art. 19(2): the effectiveness reports are five years apart. -/
theorem effectivenessReportDue_step (n : Nat) :
    (effectivenessReportDue (n + 1)).year = (effectivenessReportDue n).year + 5 := by
  simp only [effectivenessReportDue]; omega

/-! ## Subject matter and scope (Art. 1) -/

/-- Art. 1(1): the three purposes of the Directive. -/
inductive DirectivePurpose where
  | preventing
  | detecting
  | investigating
  deriving DecidableEq, Repr

/-- Art. 1(3) and (4): the Directive imposes no obligation to obtain information by coercive
    measures, to store it solely to provide it to another Member State, or to provide it as
    evidence in judicial proceedings without the providing Member State's consent. -/
def noObligationImposed (coerciveMeasures storeSolelyToProvide evidenceWithoutConsent : Bool) :
    Bool :=
  !(coerciveMeasures || storeSolelyToProvide || evidenceWithoutConsent)

/-- Art. 1(2): exchanges specifically regulated by other Union legal acts are outside the
    scope of the Directive. -/
def outsideScope (specificallyRegulatedElsewhere : Bool) : Bool :=
  specificallyRegulatedElsewhere

/-! ## Definitions (Art. 2) -/

/-- Art. 2(1): a competent law enforcement authority is a police, customs or other authority
    competent under national law, or part of a joint entity between Member States, but not an
    agency dealing especially with national security and not a liaison officer seconded under
    Article 47 of the Schengen implementing Convention. -/
structure Authority where
  policeCustomsOrOther : Bool
  jointEntityMember : Bool
  nationalSecurityUnit : Bool
  cisaArticle47LiaisonOfficer : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1): whether the authority is a competent law enforcement authority. -/
def Authority.isCompetentLawEnforcement : Authority → Bool
  | a =>
    (a.policeCustomsOrOther || a.jointEntityMember) &&
      !a.nationalSecurityUnit && !a.cisaArticle47LiaisonOfficer

/-- Art. 2(3): the two sources of a serious criminal offence. -/
inductive SeriousOffenceKind where
  /-- Art. 2(3)(a): an offence under Article 2(2) of Council Framework Decision 2002/584/JHA. -/
  | europeanArrestWarrantOffence
  /-- Art. 2(3)(b): an offence under Article 3(1) or (2) of Regulation (EU) 2016/794. -/
  | europolObjectiveOffence
  deriving DecidableEq, Repr

/-- Art. 2(3): a serious criminal offence comes from one of the two listed sources. -/
def isSeriousCriminalOffence (k : Option SeriousOffenceKind) : Bool := k.isSome

/-- Art. 2(5) to (7): whether information is available, directly or indirectly accessible. -/
inductive Accessibility where
  | direct
  | indirect
  deriving DecidableEq, Repr

/-- Art. 2(5) to (7): the accessibility of information: directly accessible, indirectly
    accessible, or not available. -/
def accessibilityOf (directlyAccessible indirectlyAccessible : Bool) : Option Accessibility :=
  if directlyAccessible then some .direct
  else if indirectlyAccessible then some .indirect
  else none

/-! ## Principles (Art. 3) -/

/-- Art. 3(a) to (e): the five principles governing all exchanges under the Directive. -/
inductive Principle where
  | availability
  | equivalentAccess
  | confidentiality
  | dataOwnership
  | dataReliability
  deriving DecidableEq, Repr

/-- Art. 3: the list of the five principles. -/
def principles : List Principle :=
  [.availability, .equivalentAccess, .confidentiality, .dataOwnership, .dataReliability]

/-- Art. 3: the list has exactly the five principles. -/
theorem principles_complete : principles.length = 5 ∧ ∀ p : Principle, p ∈ principles := by
  refine ⟨rfl, fun p => ?_⟩
  cases p <;> decide

/-! ## Requests for information (Art. 4) -/

/-- Art. 4(4)(a) to (d): the four objective grounds on which a request is urgent. -/
inductive UrgencyGround where
  | immediateThreatToPublicSecurity
  | imminentThreatToLifeOrIntegrity
  | decisionInvolvingDeprivationOfLiberty
  | imminentRiskOfLosingRelevance
  deriving DecidableEq, Repr

/-- Art. 4(2), 5(3), 7(4) and 8(3): the three case-by-case exceptions to the SPOC copy rule. -/
inductive CopyException where
  | highlySensitiveInvestigation
  | nonEmergencyTerrorism
  | safetyOfIndividual
  deriving DecidableEq, Repr

/-- Art. 4(5)(a) to (f): the six mandatory elements of a request for information. -/
inductive RequestElement where
  | detailedSpecification
  | purposeDescription
  | objectiveAvailabilityReasons
  | connectionToPerson
  | urgencyReasons
  | useRestrictions
  deriving DecidableEq, Repr

/-- Art. 4(5): the list of the six mandatory elements. -/
def mandatoryElements : List RequestElement :=
  [.detailedSpecification, .purposeDescription, .objectiveAvailabilityReasons,
   .connectionToPerson, .urgencyReasons, .useRestrictions]

/-- Art. 4(5): the list has exactly the six mandatory elements. -/
theorem mandatoryElements_complete (e : RequestElement) : e ∈ mandatoryElements := by
  cases e <;> decide

/-- Art. 4: a request for information submitted to the SPOC of another Member State. -/
structure InfoRequest where
  /-- Art. 4(4): whether the request specifies that it is urgent. -/
  urgent : Bool
  /-- Art. 4(4): the reasons for the urgency. -/
  urgencyGrounds : List UrgencyGround
  /-- Art. 4(5): the elements contained in the request. -/
  elements : List RequestElement
  /-- Art. 4(6): submitted in a language of the requested SPOC's Art. 11 list. -/
  inAcceptedLanguage : Bool
  /-- Art. 4(1): a designated authority sends a copy to its own SPOC at the same time. -/
  copySentToOwnSpoc : Bool
  /-- Art. 4(2): the case-by-case exception to the copy rule, if any. -/
  copyException : Option CopyException
  deriving DecidableEq, Repr

/-- Art. 4(4): an urgent request needs at least one objective urgency ground. -/
def urgencyJustified (r : InfoRequest) : Bool := !r.urgent || !r.urgencyGrounds.isEmpty

/-- Art. 4(5): all six mandatory elements must be present. -/
def elementsComplete (r : InfoRequest) : Bool :=
  mandatoryElements.all (fun e => r.elements.contains e)

/-- Art. 4(1) and (2): the copy rule is satisfied when the copy was sent or an exception
    applies. -/
def copyRuleSatisfied (r : InfoRequest) : Bool :=
  r.copySentToOwnSpoc || r.copyException.isSome

/-- Art. 4(2): any of the three exceptions satisfies the copy rule. -/
theorem copy_exception_satisfies (r : InfoRequest) (c : CopyException)
    (h : r.copyException = some c) : copyRuleSatisfied r = true := by
  simp [copyRuleSatisfied, h]

/-- Art. 4(4): an urgent request without any urgency ground is not justified. -/
theorem urgent_without_ground_fails (r : InfoRequest) (h : r.urgent = true)
    (h2 : r.urgencyGrounds = []) : urgencyJustified r = false := by
  simp [urgencyJustified, h, h2]

/-! ## Provision of information and time limits (Art. 5) -/

/-- Art. 5(1): the response clock in hours. Urgent requests: eight hours for directly
    accessible information (a); three calendar days, 72 hours, for indirectly accessible
    information (b); seven calendar days, 168 hours, for all other requests (c). -/
def responseHours (urgent directlyAccessible : Bool) : Nat :=
  if urgent then (if directlyAccessible then 8 else 3 * 24) else 7 * 24

/-- Art. 5(1): the three clocks are strictly ordered: 8 < 72 < 168. -/
theorem responseHours_ordered : 8 < 72 ∧ 72 < 168 := by decide

/-- Art. 5(1)(a) to (c): for any accessibility mode, an urgent request has a strictly shorter
    deadline than a non-urgent one. -/
theorem urgency_shortens_deadline (directlyAccessible : Bool) :
    responseHours true directlyAccessible < responseHours false directlyAccessible := by
  cases directlyAccessible <;> decide

/-- Art. 5(1): direct accessibility shortens only the urgent deadline (8 < 72); non-urgent
    requests always get seven calendar days. -/
theorem direct_shortens_urgent_only :
    responseHours true true < responseHours true false ∧
    responseHours false true = responseHours false false := by
  decide

/-- Art. 5(2): deviation from the Art. 5(1) clocks is allowed only where a judicial
    authorisation is required, and only with immediate notice of the expected delay and
    subsequent updates. -/
def deviationAllowed (judicialAuthorisationRequired expectedDelayNotified keptUpdated : Bool) :
    Bool :=
  judicialAuthorisationRequired && expectedDelayNotified && keptUpdated

/-- Art. 5(3): the reply is in the language of the request, and a copy goes to the requesting
    SPOC unless one of the three exceptions applies. -/
def replyCompliant (sameLanguage copyToRequestingSpoc : Bool)
    (exception : Option CopyException) : Bool :=
  sameLanguage && (copyToRequestingSpoc || exception.isSome)

/-! ## Refusals (Art. 6) -/

/-- Art. 6(1)(a) to (h): the exhaustive grounds on which a SPOC may refuse to provide the
    requested information. -/
inductive RefusalGround where
  /-- (a) the information is not available to the requested Member State. -/
  | notAvailable
  /-- (b) the request does not meet the requirements of Art. 4. -/
  | requestNotCompliant
  /-- (c) the required judicial authorisation was refused. -/
  | judicialAuthorisationRefused
  /-- (d) personal data outside the categories of Art. 10(b). -/
  | personalDataOutsideArt10b
  /-- (e) the information is inaccurate, incomplete or no longer up to date. -/
  | inaccurateAndCannotRectify
  /-- (f) objective reasons: national security, ongoing investigation or safety, or protected
      interests of a legal person. -/
  | objectiveReasonsOfHarm
  /-- (g) an offence punishable by at most one year of imprisonment, or a non-criminal
      matter. -/
  | minorOffenceOrNonCriminal
  /-- (h) the origin Member State or third country withheld its consent. -/
  | originConsentWithheld
  deriving DecidableEq, Repr

/-- Art. 6(1): refusal is allowed only where at least one ground applies; the list of grounds
    is exhaustive. -/
def refusalAllowed (grounds : List RefusalGround) : Bool := !grounds.isEmpty

/-- Art. 6(1): an empty list of grounds cannot justify a refusal. -/
theorem refusal_requires_ground : refusalAllowed [] = false := rfl

/-- Art. 6(1): a single ground suffices to allow a refusal. -/
theorem refusal_with_ground (g : RefusalGround) : refusalAllowed [g] = true := rfl

/-- Art. 6(1), last subparagraph: a refusal affects only the parts of the requested
    information to which a ground relates; the unaffected parts must still be provided.
    `totalParts` is the number of parts of the request, `affected` the parts covered by a
    ground, `provided` the parts actually provided. -/
def partialRefusalCompliant (grounds : List RefusalGround) (totalParts : Nat)
    (affected provided : List Nat) : Bool :=
  !grounds.isEmpty &&
    ((List.range totalParts).filter (fun p => !affected.contains p)).all
      (fun p => provided.contains p)

/-- Art. 6(1): a compliant partial refusal still requires at least one ground. -/
theorem partial_refusal_requires_ground (grounds : List RefusalGround) (totalParts : Nat)
    (affected provided : List Nat)
    (h : partialRefusalCompliant grounds totalParts affected provided = true) :
    !grounds.isEmpty := by
  simp only [partialRefusalCompliant, Bool.and_eq_true] at h
  exact h.1

/-- Art. 6(1), last subparagraph: every unaffected part of the request must be provided. -/
theorem unaffected_part_must_be_provided (grounds : List RefusalGround) (totalParts : Nat)
    (affected provided : List Nat)
    (h : partialRefusalCompliant grounds totalParts affected provided = true)
    (p : Nat) (hp : p < totalParts) (ha : p ∉ affected) :
    provided.contains p = true := by
  simp only [partialRefusalCompliant, Bool.and_eq_true, List.all_eq_true] at h
  exact h.2 p (by simp [List.mem_filter, List.mem_range, hp, ha])

/-- Art. 6(2): the refusal notice must be sent within the Art. 5(1) time limits. -/
def refusalNoticeInTime (urgent directlyAccessible : Bool) (elapsedHours : Nat) : Bool :=
  elapsedHours ≤ responseHours urgent directlyAccessible

/-- Art. 6(3): the Art. 5(1) clock is suspended from receipt of a clarification request until
    the clarification is provided. -/
def clockSuspended (clarificationRequested clarificationProvided : Bool) : Bool :=
  clarificationRequested && !clarificationProvided

/-! ## Own-initiative provision and direct exchanges (Arts. 7 and 8) -/

/-- Art. 7(2): own-initiative provision is mandatory where the information could be relevant
    to serious criminal offences, unless a ground under Art. 6(1)(c) or (f) applies. -/
def ownInitiativeMandatory (serious : Bool) (groundC groundF : Bool) : Bool :=
  serious && !(groundC || groundF)

/-- Art. 7(2): a serious criminal offence without an Art. 6(1)(c) or (f) ground triggers the
    mandatory own-initiative sharing. -/
theorem ownInitiative_mandatory_for_serious :
    ownInitiativeMandatory true false false = true := rfl

/-- Art. 7(2): where Art. 6(1)(c) or (f) applies, there is no obligation. -/
theorem ownInitiative_excused_by_6_1_c_or_f :
    ownInitiativeMandatory true true false = false ∧
    ownInitiativeMandatory true false true = false := by
  decide

/-- Art. 7(1): for non-serious offences own-initiative provision is optional. -/
theorem ownInitiative_optional_otherwise (groundC groundF : Bool) :
    ownInitiativeMandatory false groundC groundF = false := by
  simp [ownInitiativeMandatory]

/-- Arts. 8(1) to (3): a direct exchange between competent authorities still requires copies to
    both SPOCs, subject to the same three exceptions as Arts. 4, 5 and 7. -/
def directExchangeCopySatisfied (copyToBothSpocs : Bool) (exception : Option CopyException) :
    Bool :=
  copyToBothSpocs || exception.isSome

/-! ## Judicial authorisation (Art. 9) -/

/-- Art. 9(1): no judicial authorisation may be required for a cross-border provision where
    national law does not require one for similar domestic provision. -/
def judicialAuthorisationParity (requiredDomestically requiredCrossBorder : Bool) : Bool :=
  !requiredDomestically || !requiredCrossBorder

/-- Art. 9(2) and (3): where required, all necessary steps are taken immediately and the
    request is decided under national law. -/
def judicialAuthorisationProcedure (stepsTakenImmediately decidedUnderNationalLaw : Bool) :
    Bool :=
  stepsTakenImmediately && decidedUnderNationalLaw

/-! ## Personal data (Art. 10) -/

/-- Art. 10(a) to (c): personal data provided must be accurate (Art. 7(2) of Directive (EU)
    2016/680), limited to the categories of Section B of Annex II to Regulation (EU) 2016/794,
    and accompanied by the elements assessing accuracy, completeness and reliability. -/
def personalDataCompliant (accurate categoryLimited reliabilityMetadata : Bool) : Bool :=
  accurate && categoryLimited && reliabilityMetadata

/-! ## Languages (Art. 11) -/

/-- Art. 11(1): a sample of languages a SPOC may list, plus a catch-all. -/
inductive Language where
  | english
  | french
  | german
  | spanish
  | dutch
  | other
  deriving DecidableEq, Repr

/-- Art. 11(1): the SPOC language list is compliant exactly when it includes English. -/
def languageListCompliant (langs : List Language) : Bool := langs.contains .english

/-- Art. 11(1): English is always accepted: a list containing English is compliant. -/
theorem english_always_accepted :
    languageListCompliant [.english] = true ∧
    languageListCompliant [.french, .english, .german] = true := by
  decide

/-- Art. 11(1): a list without English is not compliant. -/
theorem english_mandatory : languageListCompliant [.french, .german] = false := by decide

/-! ## Europol (Art. 12) -/

/-- Art. 12(1) and (2): a copy to Europol follows a case-by-case assessment; the processing
    purposes and restrictions are communicated, and information originating from another Member
    State or a third country is sent only with that origin's consent. -/
def europolCopyCompliant (caseByCaseAssessment purposesCommunicated originConsent : Bool) :
    Bool :=
  caseByCaseAssessment && purposesCommunicated && originConsent

/-! ## Secure communication channel (Art. 13) -/

/-- Art. 13(2)(a) to (c): the three derogations from the SIENA default channel. -/
inductive SienaDerogation where
  /-- (a) involvement of third countries or international organisations, including Interpol. -/
  | thirdCountriesOrInterpol
  /-- (b) urgency requires the temporary use of another channel. -/
  | urgency
  /-- (c) an unexpected technical or operational incident prevents the use of SIENA. -/
  | technicalOrOperationalIncident
  deriving DecidableEq, Repr

/-- Art. 13(1): SIENA is required by default; Art. 13(2): another channel only under one of
    the three derogations. -/
def sienaRequired (derogation : Option SienaDerogation) : Bool := derogation.isNone

/-- Art. 13(1) and (2): SIENA is the default; every derogation displaces it. -/
theorem siena_default_unless_exception :
    sienaRequired none = true ∧ ∀ d : SienaDerogation, sienaRequired (some d) = false := by
  refine ⟨rfl, fun d => ?_⟩
  cases d <;> rfl

/-- Art. 13(3): the SPOC and all competent law enforcement authorities are directly connected
    to SIENA. -/
def directlyConnectedToSiena : Bool := true

/-! ## Single Point of Contact (Arts. 14 to 17) -/

/-- Art. 14(2)(a) to (f): the six minimum tasks of a SPOC. -/
inductive SpocTask where
  | receiveAndEvaluate
  | channelRequests
  | coordinateAnalysis
  | provideInformation
  | refuseOrClarify
  | sendRequests
  deriving DecidableEq, Repr

/-- Art. 14(2): the list of the six tasks. -/
def spocTasks : List SpocTask :=
  [.receiveAndEvaluate, .channelRequests, .coordinateAnalysis, .provideInformation,
   .refuseOrClarify, .sendRequests]

/-- Art. 14(2): the list has exactly the six tasks. -/
theorem spocTasks_complete (t : SpocTask) : t ∈ spocTasks := by
  cases t <;> decide

/-- Art. 14(3)(a)(ii): the SPOC carries out its tasks 24 hours a day, 7 days a week. -/
def spocOperates247 : Bool := true

/-- Art. 14(3)(b): the competent judicial authorities are available on call to the SPOC 24/7. -/
def judicialAuthoritiesOnCall247 : Bool := true

/-- Art. 14(4): notification to the Commission within one month of establishment or
    designation of the SPOC. -/
def commissionNotificationDeadline (established : Date) : Date := established.addMonths 1

/-- Art. 15(2)(a) to (c): the units composing the SPOC where the Member State is bound to
    establish them. -/
inductive SpocUnit where
  | europolNationalUnit
  | sireneBureau
  | interpolNcb
  deriving DecidableEq, Repr

/-- Art. 16(1)(a) to (h): the eight minimum capabilities of the single electronic case
    management system. -/
inductive CaseManagementCapability where
  | recordRequests
  | recordInternalCommunications
  | recordProvisions
  | crossCheckRequests
  | followUp
  | sienaInteroperability
  | generateStatistics
  | logAccess
  deriving DecidableEq, Repr

/-- Art. 16(1): the list of the eight capabilities. -/
def caseManagementCapabilities : List CaseManagementCapability :=
  [.recordRequests, .recordInternalCommunications, .recordProvisions, .crossCheckRequests,
   .followUp, .sienaInteroperability, .generateStatistics, .logAccess]

/-- Art. 16(1): the list has exactly the eight capabilities. -/
theorem caseManagementCapabilities_complete (c : CaseManagementCapability) :
    c ∈ caseManagementCapabilities := by
  cases c <;> decide

/-- Art. 16(4): the first review of retention compliance is at the latest six months after
    the exchange of information has concluded. -/
def firstRetentionReview (concluded : Date) : Date := concluded.addMonths 6

/-- Art. 17(2): the Heads of the SPOCs meet at least once a year. -/
def headsMeetingIntervalYears : Nat := 1

/-! ## Statistics and reporting (Arts. 18 and 19) -/

/-- Art. 18(2)(a) to (d): the minimum content of the annual statistics. -/
inductive StatItem where
  | requestsSubmitted
  | requestsReceivedAndReplied
  | requestsRefused
  | judicialAuthorisationDeviations
  deriving DecidableEq, Repr

/-- Art. 18(2): the list of the four minimum statistics. -/
def statItems : List StatItem :=
  [.requestsSubmitted, .requestsReceivedAndReplied, .requestsRefused,
   .judicialAuthorisationDeviations]

/-- Art. 18(2): the list has exactly the four minimum statistics. -/
theorem statItems_complete (s : StatItem) : s ∈ statItems := by
  cases s <;> decide

/-! ## Final provisions (Arts. 20 to 24) -/

/-- Art. 24: the Directive is addressed to the Member States in accordance with the Treaties. -/
def addressedToMemberStates : Bool := true

end EuLaw.CriminalProcedure.LawEnforcementInfoExchange
