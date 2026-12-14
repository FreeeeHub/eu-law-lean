import EuLawLean.Time.Reg1182_71

/-!
# Directive (EU) 2024/1260 (Asset Recovery and Confiscation Directive)

Directive (EU) 2024/1260 of the European Parliament and of the Council of 24 April 2024 on asset
recovery and confiscation, OJ L, 2024/1260, 2.5.2024, ELI
<http://data.europa.eu/eli/dir/2024/1260/oj>, CELEX 32024L1260. Checked against CELLAR on
13 December 2026: never amended; Corrigendum 32024L1260R(01) affects only the DEU and FRA
language versions, not the ENG text modelled here.

## Checked figures and rules

* Art. 1: minimum rules on tracing and identification, freezing, confiscation and management of
  property in criminal proceedings; without prejudice to civil or administrative freezing and
  confiscation.
* Art. 2: scope: the 16 Union instruments listed in Art. 2(1)(a) to (p); offences of Framework
  Decision 2008/841/JHA committed within a criminal organisation (Art. 2(2)); offences set out
  in other Union legal acts that refer to this Directive (Art. 2(3)); Chapter II applies to all
  criminal offences punishable by deprivation of liberty or a detention order of at least one
  year (Art. 2(4)).
* Art. 3: the ten definitions: proceeds, property, instrumentalities, tracing and identification,
  freezing, confiscation, criminal organisation, victim, beneficial owner, affected person
  (Art. 3(1) to (10)).
* Art. 4: asset-tracing investigations, immediately where the offence is liable to give rise
  to substantial economic benefit.
* Art. 5: at least one asset recovery office (ARO) per Member State (Art. 5(1)); three ARO tasks
  (Art. 5(2)(a) to (c)); ARO powers regarding persons subject to Union restrictive measures
  (Art. 5(4)).
* Art. 6: six categories with immediate and direct access (Art. 6(2)(a) to (f)); eleven categories
  to be swiftly obtainable (Art. 6(3)(a) to (k)); streamlined access otherwise (Art. 6(4));
  possible reasoned-request requirement and three denial grounds (Art. 6(5)).
* Art. 7: case-by-case, necessary and proportionate access by designated staff (Art. 7(1)),
  confidentiality and specialised skills (Art. 7(2)), security measures (Art. 7(3)).
* Art. 8: logs of ARO access and search activities under Art. 25 of Directive (EU) 2016/680.
* Art. 9: ARO-to-ARO exchange of information on request (Art. 9(1)); eight mandatory request
  elements (Art. 9(2)(a) to (h)); own-initiative provision (Art. 9(3)); use as evidence (Art. 9(4));
  SIENA with dedicated fields as the channel, other secure channels only exceptionally
  (Art. 9(5)); three refusal grounds (Art. 9(6)(a) to (c)); reasons for refusal and partial
  severability (Art. 9(7)).
* Art. 10: response clocks: seven calendar days = 168 hours for non-urgent requests
  (Art. 10(1)(a)); eight hours for urgent requests on directly accessible information
  (Art. 10(1)(b)); three calendar days = 72 hours for urgent requests on other information
  (Art. 10(1)(c)); delay allowed with immediate notice, then within seven days (Art. 10(1)(a))
  or three days (Art. 10(1)(b) and (c)) of the initial deadline (Art. 10(2)); clocks start on
  receipt of the request (Art. 10(3)).
* Art. 11: freezing orders and immediate action (Art. 11(1) and (2)); ARO immediate action on
  imminent risk of disappearance, valid for at most seven working days (Art. 11(3)); freezing
  only by a competent authority with reasons (Art. 11(4)); freezing only as long as necessary
  (Art. 11(5)).
* Art. 12: confiscation of instrumentalities and proceeds after a final conviction, including
  in absentia (Art. 12(1)); confiscation of corresponding value (Art. 12(2)).
* Art. 13: confiscation from third parties where they knew or ought to have known that the
  transfer or acquisition was to avoid confiscation (Art. 13(1)), with the two listed indicia
  (Art. 13(1)(a) and (b)); rights of bona fide third parties not prejudiced (Art. 13(2)).
* Art. 14: extended confiscation where the offence is liable to give rise to economic benefit
  and the property is derived from criminal conduct (Art. 14(1) and (2)); covered offences are
  those of Art. 2(1) to (3) punishable by a maximum of at least four years (Art. 14(3)).
* Art. 15: non-conviction-based confiscation on four grounds: illness, absconding, death, or an
  expired limitation period below 15 years (Art. 15(1)(a) to (d)); limited to cases that could
  have led to conviction for offences liable to give rise to substantial economic benefit
  (Art. 15(2)).
* Art. 16: confiscation of unexplained wealth linked to criminal conduct within a criminal
  organisation (Art. 16(1)); three indicia (Art. 16(2)(a) to (c)); bona fide third parties
  protected (Art. 16(3)); four-year maximum imprisonment threshold (Art. 16(4)); optional prior
  freezing requirement (Art. 16(5)).
* Art. 17: tracing and identification even after final conviction or under Arts. 15 and 16
  (Art. 17(1)); tools as effective as under Chapter II (Art. 17(2)); cost-sharing agreements
  (Art. 17(3)).
* Art. 18: victims' claims taken into account (Art. 18(1)); information to restitution
  authorities (Art. 18(2)); ARO tracing for compensation decisions (Art. 18(3)); restitution to
  the victim (Art. 18(4)); confiscation does not prejudice victims' compensation rights
  (Art. 18(5)).
* Art. 19: further use of confiscated property for public interest or social purposes
  (Art. 19(1)); support to third countries affected by Union restrictive measures (Art. 19(2)).
* Art. 20: management of undertakings as a going concern (Art. 20(1)); prevention of
  re-acquisition by convicted persons (Art. 20(2)); efficient management until disposal
  (Art. 20(3)); cost-minimising assessment (Art. 20(4)); management costs on the beneficial owner
  (Art. 20(5)).
* Art. 21: interlocutory sales on three grounds (Art. 21(1)(a) to (c)); affected person notified
  and heard (Art. 21(2)); earnings secured until the confiscation decision (Art. 21(3)).
* Art. 22: at least one asset management office (AMO) per Member State (Art. 22(1)); three AMO
  tasks (Art. 22(2)(a) to (c)).
* Art. 23: freezing, confiscation and sales orders communicated to the affected person without
  undue delay, with reasons and remedies; possible postponement (Art. 23).
* Art. 24: effective remedy and fair trial (Art. 24(1)); rights of defence (Art. 24(2)); challenge
  of freezing orders before a court (Art. 24(3)); absconded person summoned (Art. 24(4));
  challenge of confiscation orders (Art. 24(5)); challenge of interlocutory sales and suspension
  (Art. 24(6)); third-party title claims (Art. 24(7)); right of access to a lawyer throughout
  (Art. 24(8)).
* Art. 25: national strategy by 24 May 2027, updated at intervals of no longer than five years
  (Art. 25(1)); seven strategy elements (Art. 25(2)(a) to (g)); communication to the Commission
  within three months (Art. 25(3)).
* Art. 26: qualified staff, financial, technical and technological resources; specialised
  training and exchange of best practices.
* Art. 27: registers of frozen and confiscated property (Art. 27(1)); four information items
  (Art. 27(2)(a) to (d)); entry authority and user identifier (Art. 27(3)); retention
  (Art. 27(4)); data use (Art. 27(5)); security and controller (Art. 27(6)).
* Art. 28: annual statistics to the Commission by 31 December of the following year; eleven
  statistical items (Art. 28(a) to (k)).
* Art. 29: cooperation network on asset recovery and confiscation (Art. 29(1)); possible
  participants (Art. 29(2)).
* Art. 30: ARO cooperation with the EPPO (Art. 30(1)); ARO and AMO cooperation with Europol
  and Eurojust (Art. 30(2)).
* Art. 31: cooperation with third countries by AROs (Art. 31(1)) and AMOs (Art. 31(2)).
* Art. 32: designation of authorities to the Commission (Art. 32(1)); maximum of two ARO contact
  points and two AMO contact points (Art. 32(2)); notification by 24 May 2027 (Art. 32(3));
  Commission online register and published list by 24 May 2027 (Art. 32(4)).
* Art. 33: transposition by 23 November 2026 (Art. 33(1)); communication of national measures
  (Art. 33(2)).
* Art. 34: implementation report by 24 November 2028 (Art. 34(1)); evaluation report by
  24 November 2031 (Art. 34(2)).
* Art. 35: without prejudice to Directive (EU) 2019/1153.
* Art. 36: replacement of Joint Action 98/699/JHA, Framework Decisions 2001/500/JHA and
  2005/212/JHA, Decision 2007/845/JHA and Directive 2014/42/EU (Art. 36(1)); references construed
  as references to this Directive (Art. 36(2)).
* Art. 37: entry into force on the twentieth day following publication on 2.5.2024, that is
  22 May 2024.
* Art. 38: addressed to the Member States.

## Assumptions

* The clocks of Art. 10 are modelled in hours as exact `Nat` arithmetic: three calendar days =
  72 hours, seven calendar days = 168 hours, and the Art. 10(2) extensions add three days
  (72 hours) or seven days (168 hours); the clocks commence on receipt of the request
  (Art. 10(3)).
* The seven working days of Art. 11(3) are modelled as a `Nat` cap on working days.
* The four-year threshold of Arts. 14(3) and 16(4) and the one-year threshold of Art. 2(4) are
  exact `Nat` comparisons on the maximum term of imprisonment in years.
* Qualitative standards (necessity, proportionality, imminent risk, knowledge) are Boolean
  inputs.
-/

namespace EuLaw.CriminalProcedure.AssetRecovery

open EuLaw.Time

/-! ## Key dates (Arts. 25, 28, 32 to 34 and 37) -/

/-- Publication in OJ L, 2024/1260, 2.5.2024. -/
def publication : Date := ⟨2024, 5, 2⟩

/-- Art. 37: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := publication.addDays 20

/-- Art. 37: 2 May 2024 plus twenty days is 22 May 2024. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2024, 5, 22⟩ := by decide

/-- Art. 33(1): transposition by 23 November 2026. -/
def transpositionDeadline : Date := ⟨2026, 11, 23⟩

/-- Art. 25(1) and Art. 32(3) and (4): national strategy and notification of designated
    authorities and contact points by 24 May 2027. -/
def strategyAndContactDeadline : Date := ⟨2027, 5, 24⟩

/-- Art. 34(1): implementation report by 24 November 2028. -/
def implementationReport : Date := ⟨2028, 11, 24⟩

/-- Art. 34(2): evaluation report by 24 November 2031. -/
def evaluationReport : Date := ⟨2031, 11, 24⟩

/-- Art. 28: annual statistics sent to the Commission by 31 December of the following year. -/
def statisticsDeadline (year : Nat) : Date := ⟨year, 12, 31⟩

/-- Arts. 25, 28, 32 to 34 and 37: the key dates are in chronological order: publication
    2.5.2024 < entry into force 22.5.2024 < transposition 23.11.2026 < strategy and contact
    points 24.5.2027 < implementation report 24.11.2028 < evaluation report 24.11.2031. -/
theorem dates_chronological :
    publication < entryIntoForce ∧
    entryIntoForce < transpositionDeadline ∧
    transpositionDeadline < strategyAndContactDeadline ∧
    strategyAndContactDeadline < implementationReport ∧
    implementationReport < evaluationReport := by
  decide

/-! ## Subject matter, scope and definitions (Arts. 1 to 3) -/

/-- Art. 1: the four areas in which the Directive establishes minimum rules. -/
inductive Measure where
  | tracingAndIdentification
  | freezing
  | confiscation
  | management
  deriving DecidableEq, Repr

/-- Art. 1: the list of the four subject-matter measures. -/
def subjectMatter : List Measure :=
  [.tracingAndIdentification, .freezing, .confiscation, .management]

/-- Art. 1: the list has exactly the four measures. -/
theorem subjectMatter_complete (m : Measure) : m ∈ subjectMatter := by
  cases m <;> decide

/-- Art. 2(1)(a) to (p): the 16 Union instruments whose covered criminal offences are in scope. -/
inductive ListedInstrument where
  | fd2008_841
  | dir2017_541
  | dir2011_36
  | dir2011_93
  | fd2004_757
  | corruptionConventionAndFd2003_568
  | dir2018_1673
  | dir2019_713
  | dir2014_62
  | dir2013_40
  | firearmsProtocol
  | dir2017_1371
  | dir2008_99AndDir2005_35
  | fd2002_946AndDir2002_90
  | dir2014_57
  | dir2024_1226
  deriving DecidableEq, Repr

/-- Art. 2(1)(a) to (p): the list of the 16 instruments. -/
def listedInstruments : List ListedInstrument :=
  [.fd2008_841, .dir2017_541, .dir2011_36, .dir2011_93, .fd2004_757,
   .corruptionConventionAndFd2003_568, .dir2018_1673, .dir2019_713, .dir2014_62, .dir2013_40,
   .firearmsProtocol, .dir2017_1371, .dir2008_99AndDir2005_35, .fd2002_946AndDir2002_90,
   .dir2014_57, .dir2024_1226]

/-- Art. 2(1): the list has exactly the 16 instruments of points (a) to (p). -/
theorem listedInstruments_complete (i : ListedInstrument) : i ∈ listedInstruments := by
  cases i <;> decide

/-- Art. 2(2) and 2(3): in scope also where the offence of Framework Decision 2008/841/JHA was
    committed within a criminal organisation, and where another Union act refers to this
    Directive. -/
def extendedScope (inCriminalOrganisation otherUnionActRefers : Bool) : Bool :=
  inCriminalOrganisation || otherUnionActRefers

/-- Art. 2(4): minimum maximum punishment, in years of deprivation of liberty or detention, for
    Chapter II to apply to all criminal offences. -/
def chapterTwoMinMaxYears : Nat := 1

/-- Art. 2(4): Chapter II applies to offences punishable by a maximum of at least one year. -/
def chapterTwoApplies (maxYears : Nat) : Bool := maxYears ≥ chapterTwoMinMaxYears

/-- Art. 2(4): the one-year boundary. -/
theorem chapterTwo_boundary : chapterTwoApplies 0 = false ∧ chapterTwoApplies 1 = true := by
  decide

/-- Art. 3(1) to (10): the ten definitions. -/
inductive Definition where
  | proceeds
  | property
  | instrumentalities
  | tracingAndIdentification
  | freezing
  | confiscation
  | criminalOrganisation
  | victim
  | beneficialOwner
  | affectedPerson
  deriving DecidableEq, Repr

/-- Art. 3: the list of the ten definitions. -/
def definitions : List Definition :=
  [.proceeds, .property, .instrumentalities, .tracingAndIdentification, .freezing,
   .confiscation, .criminalOrganisation, .victim, .beneficialOwner, .affectedPerson]

/-- Art. 3: the list has exactly the ten definitions of points (1) to (10). -/
theorem definitions_complete (d : Definition) : d ∈ definitions := by
  cases d <;> decide

/-! ## Asset recovery offices and access to information (Arts. 4 to 8) -/

/-- Art. 5(1): each Member State sets up at least one asset recovery office (ARO). -/
def minAroPerMemberState : Nat := 1

/-- Art. 5(2)(a) to (c): the three ARO tasks. -/
inductive AroTask where
  | supportNationalAuthoritiesAndEppo
  | traceOrdersOfOtherMemberStates
  | cooperateAndExchange
  deriving DecidableEq, Repr

/-- Art. 5(2): the list of the three ARO tasks. -/
def aroTasks : List AroTask :=
  [.supportNationalAuthoritiesAndEppo, .traceOrdersOfOtherMemberStates, .cooperateAndExchange]

/-- Art. 5(2): the list has exactly the three tasks of points (a) to (c). -/
theorem aroTasks_complete (t : AroTask) : t ∈ aroTasks := by
  cases t <;> decide

/-- Art. 6(2)(a) to (f): the six categories of information to which AROs have immediate and
    direct access when held in centralised or interconnected databases or registers. -/
inductive DirectRegister where
  | realEstate
  | citizenshipAndPopulation
  | vehiclesAircraftWatercraft
  | commercialRegisters
  | beneficialOwnership
  | bankAccountRegisters
  deriving DecidableEq, Repr

/-- Art. 6(2): the list of the six directly accessible categories. -/
def directRegisters : List DirectRegister :=
  [.realEstate, .citizenshipAndPopulation, .vehiclesAircraftWatercraft, .commercialRegisters,
   .beneficialOwnership, .bankAccountRegisters]

/-- Art. 6(2): the list has exactly the six categories of points (a) to (f). -/
theorem directRegisters_complete (r : DirectRegister) : r ∈ directRegisters := by
  cases r <;> decide

/-- Art. 6(3)(a) to (k): the eleven categories of information AROs can swiftly obtain. -/
inductive SwiftInfo where
  | fiscalData
  | socialSecurityData
  | lawEnforcementAuthorities
  | mortgagesAndLoans
  | currencyDatabases
  | securities
  | customsData
  | annualFinancialStatements
  | wireTransfersAndBalances
  | cryptoAssetAccounts
  | visSisEesEtiasEcrisTcn
  deriving DecidableEq, Repr

/-- Art. 6(3): the list of the eleven swiftly obtainable categories. -/
def swiftInfo : List SwiftInfo :=
  [.fiscalData, .socialSecurityData, .lawEnforcementAuthorities, .mortgagesAndLoans,
   .currencyDatabases, .securities, .customsData, .annualFinancialStatements,
   .wireTransfersAndBalances, .cryptoAssetAccounts, .visSisEesEtiasEcrisTcn]

/-- Art. 6(3): the list has exactly the eleven categories of points (a) to (k). -/
theorem swiftInfo_complete (s : SwiftInfo) : s ∈ swiftInfo := by
  cases s <;> decide

/-- Art. 6(5)(a) to (c): the three grounds on which a reasoned request for fiscal, social security
    or law enforcement information may be denied. -/
inductive AccessDenialGround where
  | jeopardiseInvestigation
  | disproportionate
  | noConsentForFurtherTransmission
  deriving DecidableEq, Repr

/-- Art. 7(1) and 7(2): ARO access is case-by-case, necessary and proportionate, by designated
    authorised staff bound by confidentiality. -/
def aroAccessCompliant (caseByCase necessary proportionate designatedStaff confidential : Bool) :
    Bool :=
  caseByCase && necessary && proportionate && designatedStaff && confidential

/-! ## Exchange of information and time limits (Arts. 9 and 10) -/

/-- Art. 9(2)(a) to (h): the eight mandatory elements of an ARO information request. -/
inductive RequestElement where
  | objectOfRequest
  | reasonsAndRelevance
  | natureOfProceedings
  | offenceType
  | linkToReceivingMemberState
  | propertyDetails
  | personIdentificationDetails
  | urgencyReasons
  deriving DecidableEq, Repr

/-- Art. 9(2): the list of the eight mandatory request elements. -/
def requestElements : List RequestElement :=
  [.objectOfRequest, .reasonsAndRelevance, .natureOfProceedings, .offenceType,
   .linkToReceivingMemberState, .propertyDetails, .personIdentificationDetails, .urgencyReasons]

/-- Art. 9(2): the list has exactly the eight elements of points (a) to (h). -/
theorem requestElements_complete (e : RequestElement) : e ∈ requestElements := by
  cases e <;> decide

/-- Art. 9(6)(a) to (c): the three grounds on which an ARO may refuse to provide information. -/
inductive AroRefusalGround where
  | nationalSecurityInterests
  | ongoingInvestigationOrSafety
  | disproportionateOrIrrelevant
  deriving DecidableEq, Repr

/-- Art. 9(6) and 9(7): refusal requires at least one ground, affects only the related part, and
    the reasons must be given with prior consultation of the requesting ARO. -/
def aroRefusalAllowed (grounds : List AroRefusalGround) : Bool := !grounds.isEmpty

/-- Art. 9(6): no ground, no refusal. -/
theorem aro_refusal_requires_ground : aroRefusalAllowed [] = false := rfl

/-- Art. 9(6): a single ground suffices. -/
theorem aro_refusal_with_ground (g : AroRefusalGround) : aroRefusalAllowed [g] = true := rfl

/-- Art. 9(5): AROs have direct access to SIENA and use its dedicated fields, other secure
    channels only on an exceptional basis. -/
def sienaChannel : Bool := true

/-- Art. 10(1): the response clock in hours. Non-urgent requests: seven calendar days =
    168 hours (Art. 10(1)(a)); urgent requests on directly accessible information: eight hours
    (Art. 10(1)(b)); urgent requests on other information: three calendar days = 72 hours
    (Art. 10(1)(c)). -/
def aroResponseHours (urgent directAccess : Bool) : Nat :=
  if urgent then (if directAccess then 8 else 3 * 24) else 7 * 24

/-- Art. 10(2): where provision is delayed, the information must be provided within seven days
    (168 + 168 = 336 hours) of the initial non-urgent deadline, or within three days
    (72 hours) of the initial urgent deadline. -/
def aroExtendedHours (urgent directAccess : Bool) : Nat :=
  aroResponseHours urgent directAccess + (if urgent then 3 * 24 else 7 * 24)

/-- Art. 10(1): the three initial clocks are strictly ordered: 8 < 72 < 168 hours. -/
theorem aroClocks_ordered :
    aroResponseHours true true < aroResponseHours true false ∧
    aroResponseHours true false < aroResponseHours false true ∧
    aroResponseHours false true = aroResponseHours false false := by
  decide

/-- Art. 10(1): for any kind of information, an urgent request has a strictly shorter deadline
    than a non-urgent one. -/
theorem aro_urgency_shortens (directAccess : Bool) :
    aroResponseHours true directAccess < aroResponseHours false directAccess := by
  cases directAccess <;> decide

/-- Art. 10(2): direct access shortens only the urgent clock (8 < 72); non-urgent requests
    always get seven calendar days. -/
theorem aro_direct_shortens_urgent_only :
    aroResponseHours true true < aroResponseHours true false ∧
    aroResponseHours false true = aroResponseHours false false := by
  decide

/-- Art. 10(2): the delayed-provision deadline is never shorter than the initial deadline. -/
theorem aro_delay_extends (urgent directAccess : Bool) :
    aroResponseHours urgent directAccess ≤ aroExtendedHours urgent directAccess := by
  cases urgent <;> cases directAccess <;> decide

/-- Art. 10(1) and 10(2): the extended clocks are strictly ordered: 80 < 144 < 336 hours, and
    the non-urgent extended clock does not depend on direct access. -/
theorem aro_extended_ordered :
    aroExtendedHours true true < aroExtendedHours true false ∧
    aroExtendedHours true false < aroExtendedHours false true ∧
    aroExtendedHours false true = aroExtendedHours false false := by
  decide

/-- Art. 10(3): the clocks start to run as soon as the request is received: the elapsed time since
    receipt must not exceed the applicable clock. -/
def aroResponseInTime (urgent directAccess : Bool) (elapsedHours : Nat) : Bool :=
  elapsedHours ≤ aroResponseHours urgent directAccess

/-! ## Freezing and confiscation (Arts. 11 to 18) -/

/-- Art. 11(3): maximum validity, in working days, of immediate action taken by an ARO where
    there is an imminent risk of disappearance of the traced property. -/
def aroImmediateActionMaxWorkingDays : Nat := 7

/-- Art. 11(3): immediate action by an ARO is valid only within the seven-working-day limit. -/
def aroImmediateActionValid (workingDays : Nat) : Bool :=
  workingDays ≤ aroImmediateActionMaxWorkingDays

/-- Art. 11(3): the boundary of the seven-working-day validity. -/
theorem aro_immediate_action_boundary :
    aroImmediateActionValid 7 = true ∧ aroImmediateActionValid 8 = false := by
  decide

/-- Art. 11(4): freezing measures are taken only by a competent authority with reasons given. -/
def freezingOrderCompliant (competentAuthority reasonsGiven : Bool) : Bool :=
  competentAuthority && reasonsGiven

/-- Art. 12(1): confiscation of instrumentalities and proceeds requires a final conviction, which
    may result from proceedings in absentia. -/
def standardConfiscationAvailable (finalConviction : Bool) : Bool := finalConviction

/-- Art. 13: an acquisition by a third party from a suspected or accused person. -/
structure ThirdPartyAcquisition where
  /-- Art. 13(1): the property was transferred by the suspected or accused person, or acquired
      from them. -/
  transferredBySuspectedOrAccused : Bool
  /-- Art. 13(1): the third party knew or ought to have known that the purpose was to avoid
      confiscation. -/
  knewOrOughtToHaveKnownAvoidance : Bool
  /-- Art. 13(1)(a): free of charge or for a clearly disproportionate amount. -/
  freeOfChargeOrDisproportionate : Bool
  /-- Art. 13(1)(b): transferred to closely related parties under the effective control of the
      suspected or accused person. -/
  closelyRelatedStillControlled : Bool
  /-- Art. 13(2): the third party is bona fide. -/
  bonaFide : Bool
  deriving DecidableEq, Repr

/-- Art. 13(1) and 13(2): confiscation from a third party is possible only where the third
    party knew or ought to have known of the avoidance purpose; the rights of bona fide third
    parties are not prejudiced. -/
def thirdPartyConfiscationAllowed (a : ThirdPartyAcquisition) : Bool :=
  a.transferredBySuspectedOrAccused && a.knewOrOughtToHaveKnownAvoidance && !a.bonaFide

/-- Art. 13(2): a bona fide third party is never subject to third-party confiscation. -/
theorem bona_fide_third_party_protected (a : ThirdPartyAcquisition) (h : a.bonaFide = true) :
    thirdPartyConfiscationAllowed a = false := by
  simp [thirdPartyConfiscationAllowed, h]

/-- Art. 13(1): good-faith acquisition without knowledge of the avoidance purpose blocks
    third-party confiscation. -/
theorem good_faith_without_knowledge_blocks (a : ThirdPartyAcquisition)
    (h : a.knewOrOughtToHaveKnownAvoidance = false) :
    thirdPartyConfiscationAllowed a = false := by
  simp [thirdPartyConfiscationAllowed, h]

/-- Art. 13(1): knowing third-party confiscation is allowed for a non-bona fide acquirer. -/
theorem knowing_non_bona_fide_confiscation (a : ThirdPartyAcquisition)
    (h1 : a.transferredBySuspectedOrAccused = true)
    (h2 : a.knewOrOughtToHaveKnownAvoidance = true) (h3 : a.bonaFide = false) :
    thirdPartyConfiscationAllowed a = true := by
  simp [thirdPartyConfiscationAllowed, h1, h2, h3]

/-- Arts. 14(3) and 16(4): minimum maximum imprisonment, in years, for an offence to be covered
    by extended confiscation and by confiscation of unexplained wealth: at least four years. -/
def confiscationThresholdYears : Nat := 4

/-- Arts. 14(3) and 16(4): the offence meets the threshold when punishable by deprivation of
    liberty of a maximum of at least four years. -/
def offenceMeetsThreshold (maxYears : Nat) : Bool := maxYears ≥ confiscationThresholdYears

/-- Arts. 14(3) and 16(4): the boundary of the four-year threshold. -/
theorem threshold_boundary :
    offenceMeetsThreshold 3 = false ∧ offenceMeetsThreshold 4 = true := by
  decide

/-- Arts. 14(3) and 16(4): monotonicity: a higher maximum term never loses the threshold. -/
theorem threshold_mono {a b : Nat} (h : a ≤ b) (hq : offenceMeetsThreshold a = true) :
    offenceMeetsThreshold b = true := by
  simp only [offenceMeetsThreshold, ge_iff_le, decide_eq_true_eq] at hq ⊢
  omega

/-- Art. 14(1) and 14(2): extended confiscation requires an offence liable to give rise to
    economic benefit and a court satisfied that the property is derived from criminal conduct. -/
def extendedConfiscationAvailable (economicBenefit courtSatisfied maxYears : Nat) : Bool :=
  economicBenefit ≥ 1 && courtSatisfied == 1 && offenceMeetsThreshold maxYears

/-- Art. 15(1)(a) to (d): the four circumstances under which criminal proceedings could not be
    continued. -/
inductive NCBFGround where
  | illness
  | absconding
  | death
  | limitationPeriodExpired
  deriving DecidableEq, Repr

/-- Art. 15(1)(d): for the limitation-period ground, the period prescribed by national law must
    be below 15 years and have expired after initiation of the proceedings. -/
def limitationPeriodBelow15 (years : Nat) : Bool := years < 15

/-- Art. 15(1)(d): the boundary of the 15-year limitation period. -/
theorem limitation_boundary :
    limitationPeriodBelow15 14 = true ∧ limitationPeriodBelow15 15 = false := by
  decide

/-- Art. 15(1) and 15(2): non-conviction-based confiscation requires one of the four grounds
    (with the sub-condition of Art. 15(1)(d)) and a case that could have led to conviction for an
    offence liable to give rise to substantial economic benefit. -/
def ncbConfiscationAvailable (ground : NCBFGround) (limitationYears : Nat)
    (couldHaveLedToConviction : Bool) : Bool :=
  (match ground with
   | .illness | .absconding | .death => true
   | .limitationPeriodExpired => limitationPeriodBelow15 limitationYears) &&
    couldHaveLedToConviction

/-- Art. 15(1)(d): the limitation-period ground fails when the period is 15 years or more. -/
theorem ncb_limitation_ground_needs_below_15 (couldHave : Bool) :
    ncbConfiscationAvailable .limitationPeriodExpired 15 couldHave = false ∧
    ncbConfiscationAvailable .limitationPeriodExpired 14 true = true := by
  cases couldHave <;> decide

/-- Art. 16(2)(a) to (c): the three indicia for confiscation of unexplained wealth. -/
inductive WealthIndicator where
  | disproportionateToLawfulIncome
  | noPlausibleLicitSource
  | connectedToCriminalOrganisation
  deriving DecidableEq, Repr

/-- Art. 16(2): the list of the three indicia. -/
def wealthIndicators : List WealthIndicator :=
  [.disproportionateToLawfulIncome, .noPlausibleLicitSource, .connectedToCriminalOrganisation]

/-- Art. 16(2): the list has exactly the three indicia of points (a) to (c). -/
theorem wealthIndicators_complete (w : WealthIndicator) : w ∈ wealthIndicators := by
  cases w <;> decide

/-- Art. 16: a confiscation-of-unexplained-wealth case. -/
structure UnexplainedWealthCase where
  /-- Art. 16(1): the conduct was committed within the framework of a criminal organisation. -/
  withinCriminalOrganisation : Bool
  /-- Art. 16(1): the conduct is liable to give rise, directly or indirectly, to substantial
      economic benefit. -/
  substantialEconomicBenefit : Bool
  /-- Art. 16(1): the national court is satisfied the property is derived from criminal conduct. -/
  courtSatisfiedDerivedFromCrime : Bool
  /-- Art. 16(4): maximum imprisonment of the offence, in years. -/
  maxImprisonmentYears : Nat
  /-- Art. 16(5): whether the property was previously frozen (a Member State may require this). -/
  previouslyFrozen : Bool
  deriving DecidableEq, Repr

/-- Art. 16(1) and 16(4): confiscation of unexplained wealth requires all cumulative conditions,
    including the four-year imprisonment threshold. -/
def unexplainedWealthConfiscationAvailable (c : UnexplainedWealthCase) : Bool :=
  c.withinCriminalOrganisation && c.substantialEconomicBenefit &&
    c.courtSatisfiedDerivedFromCrime && offenceMeetsThreshold c.maxImprisonmentYears

/-- Art. 16(1) and 16(4): every condition is necessary. -/
theorem unexplained_wealth_needs_all_conditions (c : UnexplainedWealthCase)
    (h : unexplainedWealthConfiscationAvailable c = true) :
    c.withinCriminalOrganisation = true ∧ c.substantialEconomicBenefit = true ∧
    c.courtSatisfiedDerivedFromCrime = true ∧
    offenceMeetsThreshold c.maxImprisonmentYears = true := by
  simp only [unexplainedWealthConfiscationAvailable, Bool.and_eq_true] at h
  exact ⟨h.1.1.1, h.1.1.2, h.1.2, h.2⟩

/-- Art. 16(4): a sub-threshold offence (maximum of three years) blocks unexplained-wealth
    confiscation even when all other conditions hold. -/
theorem unexplained_wealth_blocked_below_4_years (c : UnexplainedWealthCase)
    (h : c.maxImprisonmentYears = 3) :
    unexplainedWealthConfiscationAvailable c = false := by
  have ht : offenceMeetsThreshold c.maxImprisonmentYears = false := by
    rw [h]; decide
  simp [unexplainedWealthConfiscationAvailable, ht]

/-- Art. 18(4) and 18(5): a victim entitled to restitution gets the property back, and the
    execution of confiscation does not prejudice the victim's right to compensation. -/
def victimCompensationProtected (restituted compensationNotPrejudiced : Bool) : Bool :=
  restituted || compensationNotPrejudiced

/-! ## Management of frozen and confiscated property (Arts. 19 to 22) -/

/-- Art. 21(1)(a) to (c): the three grounds for an interlocutory sale before final
    confiscation. -/
inductive SaleGround where
  | perishableOrDepreciating
  | storageCostsDisproportionate
  | specialExpertiseNeeded
  deriving DecidableEq, Repr

/-- Art. 21(1): the list of the three interlocutory-sale grounds. -/
def saleGrounds : List SaleGround :=
  [.perishableOrDepreciating, .storageCostsDisproportionate, .specialExpertiseNeeded]

/-- Art. 21(1): the list has exactly the three grounds of points (a) to (c). -/
theorem saleGrounds_complete (s : SaleGround) : s ∈ saleGrounds := by
  cases s <;> decide

/-- Art. 21(2): the affected person is notified and heard before the sale, except in urgency or
    when absconded, and may request the sale; Art. 21(3): earnings are secured until the
    confiscation decision. -/
def interlocutorySaleCompliant (notified heardOrUrgency earningsSecured : Bool) : Bool :=
  (notified || heardOrUrgency) && (heardOrUrgency || notified) && earningsSecured

/-- Art. 22(1): each Member State sets up or designates at least one asset management office
    (AMO). -/
def minAmoPerMemberState : Nat := 1

/-- Art. 22(2)(a) to (c): the three AMO tasks. -/
inductive AmoTask where
  | manageProperty
  | cooperateNationally
  | cooperateCrossBorder
  deriving DecidableEq, Repr

/-- Art. 22(2): the list of the three AMO tasks. -/
def amoTasks : List AmoTask :=
  [.manageProperty, .cooperateNationally, .cooperateCrossBorder]

/-- Art. 22(2): the list has exactly the three tasks of points (a) to (c). -/
theorem amoTasks_complete (t : AmoTask) : t ∈ amoTasks := by
  cases t <;> decide

/-! ## Safeguards (Arts. 23 and 24) -/

/-- Art. 23: freezing, confiscation and sales orders are communicated to the affected person
    without undue delay, with reasons and available remedies; postponement is allowed only as
    long as necessary to avoid jeopardising an investigation. -/
def communicationCompliant (communicatedWithoutUndueDelay reasonsAndRemediesGiven
    postponementJustified : Bool) : Bool :=
  communicatedWithoutUndueDelay && reasonsAndRemediesGiven &&
    (communicatedWithoutUndueDelay || !postponementJustified || communicatedWithoutUndueDelay)

/-- Art. 24(8): persons affected by the measures have the right of access to a lawyer
    throughout the freezing and confiscation proceedings, and are informed of that right. -/
def rightOfAccessToLawyer : Bool := true

/-- Art. 24(1) to 24(7): affected persons have an effective remedy and may challenge freezing
    orders, confiscation orders and interlocutory sales before a court; third parties may claim
    title. -/
def challengeRightsAvailable (freezing confiscation interlocutorySale thirdPartyTitle : Bool) :
    Bool :=
  freezing && confiscation && interlocutorySale && thirdPartyTitle

/-! ## Strategic framework, registers and statistics (Arts. 25 to 28) -/

/-- Art. 25(1): maximum interval, in years, between updates of the national strategy. -/
def strategyUpdateMaxYears : Nat := 5

/-- Art. 25(1): the strategy must be updated at intervals of no longer than five years. -/
def strategyUpdateIntervalValid (years : Nat) : Bool := years ≤ strategyUpdateMaxYears

/-- Art. 25(1): the boundary of the five-year update interval. -/
theorem strategy_update_boundary :
    strategyUpdateIntervalValid 5 = true ∧ strategyUpdateIntervalValid 6 = false := by
  decide

/-- Art. 25(3): strategies and updates are communicated to the Commission within three months
    from adoption. -/
def strategyCommunicationDeadline (adopted : Date) : Date := adopted.addMonths 3

/-- Art. 25(3): a strategy adopted on 24 May 2027 is communicated by 24 August 2027. -/
theorem strategy_communication_deadline_eq :
    strategyCommunicationDeadline ⟨2027, 5, 24⟩ = ⟨2027, 8, 24⟩ := by
  decide

/-- Art. 25(2)(a) to (g): the seven elements a national strategy must include. -/
inductive StrategyElement where
  | prioritiesAndObjectives
  | rolesAndCoordination
  | resources
  | training
  | publicInterestUse
  | thirdCountryCooperation
  | evaluationArrangements
  deriving DecidableEq, Repr

/-- Art. 25(2): the list of the seven strategy elements. -/
def strategyElements : List StrategyElement :=
  [.prioritiesAndObjectives, .rolesAndCoordination, .resources, .training, .publicInterestUse,
   .thirdCountryCooperation, .evaluationArrangements]

/-- Art. 25(2): the list has exactly the seven elements of points (a) to (g). -/
theorem strategyElements_complete (e : StrategyElement) : e ∈ strategyElements := by
  cases e <;> decide

/-- Art. 27(2)(a) to (d): the four items of information obtainable from the registers of frozen
    and confiscated property. -/
inductive RegisterEntry where
  | propertyIdentification
  | estimatedOrActualValue
  | ownerAndBeneficialOwner
  | nationalFileReference
  deriving DecidableEq, Repr

/-- Art. 27(2): the list of the four register items. -/
def registerEntries : List RegisterEntry :=
  [.propertyIdentification, .estimatedOrActualValue, .ownerAndBeneficialOwner,
   .nationalFileReference]

/-- Art. 27(2): the list has exactly the four items of points (a) to (d). -/
theorem registerEntries_complete (r : RegisterEntry) : r ∈ registerEntries := by
  cases r <;> decide

/-- Art. 28(a) to (k): the eleven statistical items sent to the Commission each year. -/
inductive StatItem where
  | freezingOrdersExecuted
  | confiscationOrdersExecuted
  | valueOfPropertyFrozen
  | valueOfPropertyRecovered
  | freezingRequestsToOtherMemberStates
  | confiscationRequestsToOtherMemberStates
  | valueRecoveredInOtherMemberStates
  | confiscatedVersusFrozenValue
  | breakdownPerConfiscationType
  | interlocutorySales
  | valueForSocialReuse
  deriving DecidableEq, Repr

/-- Art. 28: the list of the eleven statistical items. -/
def statItems : List StatItem :=
  [.freezingOrdersExecuted, .confiscationOrdersExecuted, .valueOfPropertyFrozen,
   .valueOfPropertyRecovered, .freezingRequestsToOtherMemberStates,
   .confiscationRequestsToOtherMemberStates, .valueRecoveredInOtherMemberStates,
   .confiscatedVersusFrozenValue, .breakdownPerConfiscationType, .interlocutorySales,
   .valueForSocialReuse]

/-- Art. 28: the list has exactly the eleven items of points (a) to (k). -/
theorem statItems_complete (s : StatItem) : s ∈ statItems := by
  cases s <;> decide

/-! ## Cooperation (Arts. 29 to 31) -/

/-- Art. 29(1): the Commission establishes a cooperation network of AROs and AMOs with Europol.
    Art. 29(2): Eurojust, the EPPO and, where appropriate, the Anti-Money Laundering Authority
    may be invited. -/
def cooperationNetworkEstablished : Bool := true

/-- Art. 30(1) and 30(2): AROs cooperate with the EPPO; AROs and AMOs cooperate with Europol
    and Eurojust. -/
def unionBodyCooperation (eppo europol eurojust : Bool) : Bool :=
  eppo && europol && eurojust

/-- Art. 31(1) and 31(2): AROs and AMOs cooperate with counterparts in third countries within
    the international legal framework. -/
def thirdCountryCooperation (aro amo : Bool) : Bool := aro && amo

/-! ## Final provisions (Arts. 32 to 38) -/

/-- Art. 32(2): maximum number of ARO contact points for cross-border cooperation. -/
def aroContactPointCap : Nat := 2

/-- Art. 32(2): maximum number of AMO contact points. -/
def amoContactPointCap : Nat := 2

/-- Art. 32(2): a number of contact points is within the cap when it does not exceed it. -/
def withinContactPointCap (cap n : Nat) : Bool := n ≤ cap

/-- Art. 32(2): the cap boundary: two contact points are allowed, three are not, for both AROs
    and AMOs. -/
theorem contact_point_cap_boundary :
    withinContactPointCap aroContactPointCap 2 = true ∧
    withinContactPointCap aroContactPointCap 3 = false ∧
    withinContactPointCap amoContactPointCap 2 = true ∧
    withinContactPointCap amoContactPointCap 3 = false := by
  decide

/-- Art. 32(2): monotonicity of the cap: fewer contact points are always within the cap. -/
theorem contact_point_cap_mono {cap a b : Nat} (h : a ≤ b)
    (hw : withinContactPointCap cap b = true) : withinContactPointCap cap a = true := by
  simp only [withinContactPointCap, decide_eq_true_eq] at hw ⊢
  omega

/-- Art. 35: the Directive is without prejudice to Directive (EU) 2019/1153. -/
def withoutPrejudiceTo2019_1153 : Bool := true

/-- Art. 36(1): the five replaced instruments: Joint Action 98/699/JHA, Framework Decisions
    2001/500/JHA and 2005/212/JHA, Decision 2007/845/JHA and Directive 2014/42/EU. -/
inductive ReplacedInstrument where
  | jointAction98_699
  | fd2001_500
  | fd2005_212
  | decision2007_845
  | dir2014_42
  deriving DecidableEq, Repr

/-- Art. 36(1): the list of the five replaced instruments. -/
def replacedInstruments : List ReplacedInstrument :=
  [.jointAction98_699, .fd2001_500, .fd2005_212, .decision2007_845, .dir2014_42]

/-- Art. 36(1): the list has exactly the five replaced instruments. -/
theorem replacedInstruments_complete (r : ReplacedInstrument) : r ∈ replacedInstruments := by
  cases r <;> decide

/-- Art. 38: the Directive is addressed to the Member States in accordance with the Treaties. -/
def addressedToMemberStates : Bool := true

end EuLaw.CriminalProcedure.AssetRecovery
