import EuLawLean.Time.Reg1182_71Periods
import EuLawLean.Institutions.Comitology
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2024/3015: products made with forced labour

Regulation (EU) 2024/3015 of the European Parliament and of the Council of 27 November 2024 on
prohibiting products made with forced labour on the Union market and amending Directive (EU)
2019/1937, OJ L, 2024/3015, 12.12.2024, ELI: http://data.europa.eu/eli/reg/2024/3015/oj.

Version used: the original unamended OJ text 32024R3015. CELLAR records no amending act and no
consolidated version. Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 1: prohibition of placing, making available and exporting products made with forced
  labour; Art. 1(2): no withdrawal of products which have reached end users in the Union
  market; Art. 1(3): no additional due diligence obligations beyond Union or national law.
* Art. 2: definitions; forced labour under ILO Convention No 29 including forced child labour
  (Art. 2(1)) and state-imposed forced labour under ILO Convention No 105 (Art. 2(2)); a
  product is made with forced labour if forced labour was used in whole or in part at any
  stage, including any stage of the supply chain (Art. 2(7), 2(8)); substantiated concern
  (Art. 2(16)).
* Art. 3: the core prohibition. Art. 4: distance sales deemed made available where the offer
  is targeted at end users in the Union, i.e. the operator directs its activities to a Member
  State by any means.
* Art. 5: competent authorities; notification of names, contact details and areas of
  competence by 14 December 2025 (Art. 5(3)); penalty power (Art. 5(7)).
* Art. 6: the Union Network Against Forced Labour Products, with 15 tasks (a) to (o).
* Art. 7: the ICSMS of Art. 34 of Regulation (EU) 2019/1020; customs risk management
  interconnection within 2 years of the Art. 7(7)(b) implementing act (Art. 7(3)); EU Single
  Window Environment for Customs interconnection within 4 years of the Art. 7(7)(a) implementing
  act (Art. 7(5)).
* Art. 8: database of forced labour risk areas or products, public in all official languages by
  14 June 2026, never naming economic operators directly (Art. 8(2), 8(3)).
* Art. 9: single information submission point; manifestly incomplete, unfounded or bad-faith
  submissions discarded (Art. 9(3)); whistleblower protection of Directive (EU) 2019/1937
  (Art. 9(7)).
* Art. 10: SME support measures and contact points. Art. 11: Commission guidelines by
  14 June 2026 with topics (a) to (j). Art. 12: Forced Labour Single Portal with items (a) to
  (h). Art. 13: structured international cooperation with third countries.
* Art. 14: risk-based prioritisation criteria (a) to (c) and six information sources (a) to (f);
  focus on the supply-chain step closest to the likely forced labour, with SME proportionality
  (Art. 14(4)).
* Art. 15: Commission leads where the suspected forced labour is outside the Union territory;
  the Member State competent authority leads where it is inside that Member State's territory.
* Art. 16: mutual assistance answer within 20 working days (Art. 16(5)); refusal only where it
  would substantially impair the authority's own activities (Art. 16(7)).
* Art. 17: preliminary phase; operator response within 30 working days (Art. 17(2)); conclusion
  within 30 working days of receipt (Art. 17(3)); facts-available shortcut (Art. 17(4));
  closure without investigation (Art. 17(5), 17(6)).
* Art. 18: investigation notice within 3 working days (Art. 18(1)); information submission
  deadline of at least 30 and at most 60 working days (Art. 18(4)); interviews by consent
  (Art. 18(5)).
* Art. 19: field inspections; outside the Union territory only with the economic operator's
  consent AND official notification of the third-country government raising no objection
  (Art. 19(3)).
* Art. 20: violation decision, endeavour within 9 months (Art. 20(1)); facts-available grounds
  (a) to (e) (Art. 20(2)); orders (a) prohibition, (b) withdrawal subject to Art. 1(2), (c)
  disposal (Art. 20(4)); critical supply-chain withholding instead of immediate disposal
  (Art. 20(5)); EU-wide recognition and enforcement (Art. 20(8)).
* Art. 21: review decision within 30 working days (Art. 21(2)); urgency implementing acts valid
  at most 12 months (Art. 21(4)); judicial review (Art. 21(5)).
* Art. 22: compliance time limits of at least 30 working days, or at least 10 working days for
  perishable goods, animals and plants (Art. 22(1)(b)).
* Arts. 23 to 25: enforcement on non-compliance, penalties under Art. 37 (Art. 23); coordination
  with market surveillance authorities (Art. 24); disposal by recycling or, when impossible,
  rendering inoperable, perishables donated for charitable or public interest purposes when
  possible (Art. 25).
* Arts. 26 to 31: customs controls and communication of decisions (Art. 26); delegated-act product
  identification with the urgency procedure of Art. 34 for products named in an Art. 20 decision
  (Art. 27); suspension with immediate notification (Art. 28); release within 4 working days, or
  2 working days for perishable products, animals and plants, absent a request to maintain the
  suspension, or on approval (Art. 29); refusal with the prescribed notice and disposal or
  seizure (Art. 30); cooperation and information exchange (Art. 31).
* Art. 32: confidentiality; summary disclosure only where it does not identify the provider.
* Art. 33: indeterminate delegation from 13 December 2024; objection period of 2 months,
  extendable by 2 months (Art. 33(6)). Art. 34: urgency delegated acts, repealed on objection.
* Art. 35: committee procedure, Art. 5 and Art. 8 of Regulation (EU) No 182/2011.
* Art. 36: point (iv) added to Part I.C.1 of the Annex to Directive (EU) 2019/1937.
* Art. 37: effective, proportionate, dissuasive penalties with factors (a) to (d); Member State
  notification by 14 December 2026 (Art. 37(3)).
* Art. 38: evaluation by 14 December 2029 and every 5 years thereafter.
* Art. 39: entry into force on 13 December 2024 (day following publication on 12 December
  2024); general application from 14 December 2027; early application of Arts. 5(3), 7, 8,
  9(2), 11, 33, 35 and 37(3) from 13 December 2024.

## Assumptions

* Qualitative findings (necessity, Union interest, bad faith, valid justification, whether
  forced labour was used, state-imposed risk) are Boolean inputs.
* Time limits expressed in working days are counted with Regulation 1182/71
  (`workingDaysPeriodEnd`); the day of the event does not count and weekends and listed public
  holidays are skipped (Art. 3(1), 3(3) of that Regulation). Time limits in months are calendar
  periods (`periodEnd`, `addMonths`).
* The staged dates of Arts. 5(3), 8(3), 11, 37(3), 38(1) and 39 are fixed calendar dates.
-/

namespace EuLaw.Trade.ForcedLabour

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions

/-! ## Art. 1: subject matter, objective and scope -/

/-- Art. 1(2): the Regulation does not cover the withdrawal of products which have reached end
users in the Union market. -/
def withdrawalCovered (reachedEndUser : Bool) : Bool := !reachedEndUser

/-- Art. 1(2) read with Art. 3: even a product in violation of Art. 3 is not covered for
withdrawal once it has reached end users in the Union market. -/
def endUserWithdrawalCovered (violation : Bool) (reachedEndUser : Bool) : Bool :=
  violation && withdrawalCovered reachedEndUser

/-- Art. 1(2): a violating product that has reached end users is excluded from withdrawal. -/
theorem endUser_violation_not_covered : endUserWithdrawalCovered true true = false := rfl

/-- Art. 1(3): the Regulation creates no additional due diligence obligations for economic
operators beyond those already provided for in Union or national law. -/
def additionalDueDiligenceRequired : Bool := false

/-! ## Art. 2: definitions -/

/-- Art. 2(1) and 2(2): the two bases of forced labour. -/
inductive ForcedLabourBasis where
  /-- Art. 2(1): forced or compulsory labour as defined in Article 2 of ILO Convention No 29,
  including forced child labour. -/
  | ilo29
  /-- Art. 2(2): forced labour imposed by state authorities, as described in Article 1 of ILO
  Convention No 105. -/
  | ilo105
  deriving DecidableEq, Repr

/-- Art. 2(7) with Art. 2(8): a product is made with forced labour when forced labour was used
in whole or in part at any stage of its extraction, harvest, production or manufacture,
including in the working or processing related to the product at any stage of its supply
chain. Use at a single stage suffices. -/
def madeWithForcedLabour (forcedLabourUsedAtAnyStage : Bool) : Bool := forcedLabourUsedAtAnyStage

/-- Art. 2(7): use of forced labour at any single stage makes the product a forced-labour
product. -/
theorem any_stage_suffices : madeWithForcedLabour true = true := rfl

/-- Art. 2(16): a substantiated concern is a reasonable indication, based on objective, factual
and verifiable information, that it is likely that a product was made with forced labour. -/
def substantiatedConcern (objectiveVerifiableIndication : Bool) : Bool :=
  objectiveVerifiableIndication

/-! ## Art. 3: prohibition; Art. 4: distance sales -/

/-- Art. 3: economic operators shall not place or make available on the Union market products
made with forced labour, nor export such products. -/
def prohibited (madeWithForcedLabour : Bool) : Bool := madeWithForcedLabour

/-- Art. 3: the prohibition bites exactly the products made with forced labour. -/
theorem prohibited_iff (b : Bool) : prohibited b = true ↔ b = true := by
  simp [prohibited]

/-- Art. 4: an offer for sale online or through other means of distance sales is deemed made
available on the market if targeted at end users in the Union, which holds where the economic
operator directs, by any means, its activities to a Member State. -/
def deemedMadeAvailable (directsActivitiesToMemberState : Bool) : Bool :=
  directsActivitiesToMemberState

/-! ## Art. 5: competent authorities -/

/-- Art. 5(3): Member States notify the Commission and the other Member States, through the
Art. 7(1) system, of the names, addresses, contact details and areas of competence of their
competent authorities no later than 14 December 2025, and keep the information updated. -/
def competentAuthorityNotificationDeadline : Date := ⟨2025, 12, 14⟩

/-- Art. 5(7): Member States confer on their competent authorities the power to impose
penalties in accordance with Art. 37. -/
def penaltyPowerConferred : Bool := true

/-! ## Art. 6: Union Network Against Forced Labour Products -/

/-- Art. 6(7): the fifteen tasks of the Network, points (a) to (o). -/
inductive NetworkTask where
  /-- Point (a): common enforcement priorities. -/
  | commonPriorities
  /-- Point (b): coordination of investigations. -/
  | coordinateInvestigations
  /-- Point (c): follow-up on Art. 20 decisions. -/
  | followUpDecisions
  /-- Point (d): contribution to the Art. 11 guidelines. -/
  | contributeGuidelines
  /-- Point (e): collection and exchange of information, expertise and best practices. -/
  | exchangeInformation
  /-- Point (f): uniform risk-based approaches and administrative practices. -/
  | uniformRiskApproaches
  /-- Point (g): best practices in Art. 37 penalties. -/
  | penaltyBestPractices
  /-- Point (h): cooperation with Commission services, Union bodies and Member State
  authorities. -/
  | cooperateBodies
  /-- Point (i): cooperation, exchange of personnel and visiting programmes. -/
  | personnelExchange
  /-- Point (j): training and capacity building. -/
  | trainingCapacity
  /-- Point (k): assistance on the coordinated third-country approach of Art. 13. -/
  | assistThirdCountryApproach
  /-- Point (l): monitoring of systemic use of forced labour. -/
  | monitorSystemic
  /-- Point (m): information and awareness-raising campaigns. -/
  | awarenessCampaigns
  /-- Point (n): collaboration on new technologies for enforcement and traceability. -/
  | newTechnologies
  /-- Point (o): data on remediation linked to decisions and evaluation of their
  effectiveness. -/
  | remediationData
  deriving DecidableEq, Repr

/-- Art. 6(7): all fifteen tasks, in the order of the Article. -/
def NetworkTask.all : List NetworkTask :=
  [.commonPriorities, .coordinateInvestigations, .followUpDecisions, .contributeGuidelines,
   .exchangeInformation, .uniformRiskApproaches, .penaltyBestPractices, .cooperateBodies,
   .personnelExchange, .trainingCapacity, .assistThirdCountryApproach, .monitorSystemic,
   .awarenessCampaigns, .newTechnologies, .remediationData]

/-- Art. 6(7): the list of tasks is complete. -/
theorem NetworkTask.mem_all (t : NetworkTask) : t ∈ NetworkTask.all := by
  cases t <;> simp [NetworkTask.all]

/-- Art. 6(7): there are exactly fifteen tasks. -/
theorem NetworkTask.count : NetworkTask.all.length = 15 := by decide

/-! ## Art. 7: information and communication systems -/

/-- Art. 7(3): the interconnection for automated communication of Art. 26(3) decisions to the
customs risk management environment starts operating no later than 2 years from the adoption
of the implementing act referred to in Art. 7(7)(b). -/
def customsInterconnectionDeadline (adoption : Date) : Date := adoption.addMonths 24

/-- Art. 7(5): the interconnection between the Art. 7(1) system and the EU Single Window
Environment for Customs is established at the latest within 4 years from the adoption of the
implementing act referred to in Art. 7(7)(a). -/
def singleWindowInterconnectionDeadline (adoption : Date) : Date := adoption.addMonths 48

/-- One more month never gives an earlier key: the month term gains at least 100, the year
term possibly 10000, while the clamped day loses at most 31. -/
theorem addMonths_succ_key_le {d : Date} (hd : d.Valid) (n : Nat) :
    (d.addMonths n).key ≤ (d.addMonths (n + 1)).key := by
  have h31 := daysInMonth_le d.year d.month
  obtain ⟨_, _, _, _, h5⟩ := hd
  have dayle (k : Nat) : (d.addMonths k).day ≤ d.day := by
    simp only [Date.addMonths]; exact Nat.min_le_left _ _
  have d1 : (d.addMonths n).day ≤ 31 := by
    have := dayle n; omega
  have d2 : (d.addMonths (n + 1)).day ≤ 31 := by
    have := dayle (n + 1); omega
  simp only [Date.addMonths, Date.key] at d1 d2 ⊢
  omega

/-- Adding months is monotone in the number of months (same calendar day, clamped). -/
theorem addMonths_mono_right {d : Date} (hd : d.Valid) {m n : Nat} (h : m ≤ n) :
    d.addMonths m ≤ d.addMonths n := by
  have keymono : ∀ k, (d.addMonths m).key ≤ (d.addMonths (m + k)).key := by
    intro k
    induction k with
    | zero => exact Nat.le_refl _
    | succ k ih => exact Nat.le_trans ih (addMonths_succ_key_le hd (m + k))
  obtain ⟨k, hk⟩ : ∃ k, n = m + k := ⟨n - m, by omega⟩
  rw [hk]
  exact Date.toDays_le_of_key_le (Date.addMonths_valid hd m) (Date.addMonths_valid hd _)
    (keymono k)

/-- Art. 7(3) with Art. 7(5): the customs interconnection deadline (2 years) never falls after
the Single Window deadline (4 years). -/
theorem customsInterconnection_le_singleWindow (a : Date) (ha : a.Valid) :
    customsInterconnectionDeadline a ≤ singleWindowInterconnectionDeadline a :=
  addMonths_mono_right ha (by decide)

/-! ## Art. 8: database of forced labour risk areas or products -/

/-- Art. 8(3): the database is made publicly available, in all official languages of the
institutions of the Union, by 14 June 2026. -/
def databasePublicDeadline : Date := ⟨2026, 6, 14⟩

/-- Art. 8(2): the database shall not publicly disclose information that names economic
operators directly. -/
def databaseDisclosureOk (namesEconomicOperator : Bool) : Bool := !namesEconomicOperator

/-- Art. 8(2): a disclosure naming an economic operator directly is never allowed. -/
theorem database_never_names_operators (b : Bool) (h : b = true) :
    databaseDisclosureOk b = false := by
  simp [databaseDisclosureOk, h]

/-! ## Art. 9: single information submission point -/

/-- Art. 9(3): submissions that are manifestly incomplete, unfounded or made in bad faith are
discarded; the rest are distributed to the lead competent authority under Art. 15. -/
def submissionRetained (manifestlyIncomplete unfounded badFaith : Bool) : Bool :=
  !(manifestlyIncomplete || unfounded || badFaith)

/-- Art. 9(7): Directive (EU) 2019/1937 applies to the reporting of breaches of this Regulation
and the protection of persons reporting such breaches. -/
def whistleblowerProtectionApplies : Bool := true

/-! ## Art. 10: support measures for SMEs -/

/-- Art. 10: competent authorities designate contact points providing information and possibly
assistance to SMEs on the application of this Regulation. -/
def smeContactPointDesignated (information assistance : Bool) : Bool :=
  information || assistance

/-! ## Art. 11: guidelines -/

/-- Art. 11 first paragraph: the topics of the Commission guidelines, points (a) to (j). -/
inductive GuidelineTopic where
  /-- Point (a): due diligence guidance for economic operators. -/
  | dueDiligence
  /-- Point (b): best practices for bringing to an end and remediating forced labour. -/
  | remediation
  /-- Point (c): practical implementation guidance for competent authorities, in particular
  Arts. 8, 17 and 18. -/
  | authorityImplementation
  /-- Point (d): practical implementation of Art. 27 and Chapter V, Section II for customs
  authorities and economic operators. -/
  | customsGuidance
  /-- Point (e): risk indicators of forced labour. -/
  | riskIndicators
  /-- Point (f): due diligence regarding forced labour imposed by state authorities. -/
  | stateImposed
  /-- Point (g): dialogue between economic operators, product suppliers and competent
  authorities under Chapter III. -/
  | dialogue
  /-- Point (h): how to submit information under Art. 9. -/
  | submissions
  /-- Point (i): method for calculating financial penalties for Member States. -/
  | penaltyCalculation
  /-- Point (j): further information facilitating implementation and compliance. -/
  | further
  deriving DecidableEq, Repr

/-- Art. 11: all ten topics, in the order of the Article. -/
def GuidelineTopic.all : List GuidelineTopic :=
  [.dueDiligence, .remediation, .authorityImplementation, .customsGuidance, .riskIndicators,
   .stateImposed, .dialogue, .submissions, .penaltyCalculation, .further]

/-- Art. 11: the list of topics is complete. -/
theorem GuidelineTopic.mem_all (t : GuidelineTopic) : t ∈ GuidelineTopic.all := by
  cases t <;> simp [GuidelineTopic.all]

/-- Art. 11: there are exactly ten topics. -/
theorem GuidelineTopic.count : GuidelineTopic.all.length = 10 := by decide

/-- Art. 11 first paragraph: the guidelines are made available by 14 June 2026 and regularly
updated. -/
def guidelinesDeadline : Date := ⟨2026, 6, 14⟩

/-! ## Art. 12: Forced Labour Single Portal -/

/-- Art. 12: the items made available on the Forced Labour Single Portal, in all official
languages, points (a) to (h). -/
inductive PortalItem where
  /-- Point (a): names, addresses and contact details of the competent authorities. -/
  | competentAuthorities
  /-- Point (b): the guidelines. -/
  | guidelines
  /-- Point (c): the database. -/
  | database
  /-- Point (d): publicly available information sources, including disaggregated data. -/
  | informationSources
  /-- Point (e): the single information submission point. -/
  | submissionPoint
  /-- Point (f): any decision to ban a product. -/
  | banDecisions
  /-- Point (g): any withdrawal of a ban. -/
  | banWithdrawals
  /-- Point (h): the result of reviews. -/
  | reviewResults
  deriving DecidableEq, Repr

/-- Art. 12: all eight items, in the order of the Article. -/
def PortalItem.all : List PortalItem :=
  [.competentAuthorities, .guidelines, .database, .informationSources, .submissionPoint,
   .banDecisions, .banWithdrawals, .reviewResults]

/-- Art. 12: the list of items is complete. -/
theorem PortalItem.mem_all (p : PortalItem) : p ∈ PortalItem.all := by
  cases p <;> simp [PortalItem.all]

/-- Art. 12: there are exactly eight items. -/
theorem PortalItem.count : PortalItem.all.length = 8 := by decide

/-! ## Art. 13: international cooperation -/

/-- Art. 13(2): structured cooperation with third countries, for example in existing human
rights, trade and sustainable development or development cooperation dialogues, possibly with
ad hoc dialogues; exchange of risk, best-practice and ban-decision information. -/
def structuredCooperation (dialogueBased adHoc exchangeRisk exchangeDecisions : Bool) : Bool :=
  dialogueBased || adHoc || exchangeRisk || exchangeDecisions

/-! ## Art. 14: risk-based approach -/

/-- Art. 14(2): the criteria for prioritising products suspected to have been made with forced
labour. -/
structure PrioritisationCriteria where
  /-- Art. 14(2)(a): scale and severity of the suspected forced labour. -/
  scaleSeverity : Bool
  /-- Art. 14(2)(a): whether forced labour imposed by state authorities could be a concern. -/
  stateImposedConcern : Bool
  /-- Art. 14(2)(b): quantity or volume of products placed or made available on the Union
  market. -/
  volume : Nat
  /-- Art. 14(2)(c): share of the part of the product suspected to have been made with forced
  labour in the final product, in basis points. -/
  forcedLabourShareBp : Nat
  deriving DecidableEq, Repr

/-- Art. 14(2)(a): the state-imposed flag forms part of the scale-and-severity criterion. -/
def PrioritisationCriteria.criterionA (c : PrioritisationCriteria) : Bool :=
  c.scaleSeverity || c.stateImposedConcern

/-- Art. 14(3): the information sources for the assessment of the likelihood of an Art. 3
violation, points (a) to (f). -/
inductive InformationSource where
  /-- Point (a): information and decisions in the Art. 7(1) system, including previous
  compliance or non-compliance. -/
  | icsms
  /-- Point (b): the Art. 8 database. -/
  | database
  /-- Point (c): the risk indicators and other information under Art. 11(e). -/
  | riskIndicators
  /-- Point (d): submissions of information under Art. 9. -/
  | submissions
  /-- Point (e): information from other relevant authorities. -/
  | otherAuthorities
  /-- Point (f): issues from meaningful consultations with stakeholders. -/
  | stakeholderConsultations
  deriving DecidableEq, Repr

/-- Art. 14(3): all six information sources, in the order of the Article. -/
def InformationSource.all : List InformationSource :=
  [.icsms, .database, .riskIndicators, .submissions, .otherAuthorities,
   .stakeholderConsultations]

/-- Art. 14(3): the list of sources is complete. -/
theorem InformationSource.mem_all (s : InformationSource) : s ∈ InformationSource.all := by
  cases s <;> simp [InformationSource.all]

/-- Art. 14(3): there are exactly six information sources. -/
theorem InformationSource.count : InformationSource.all.length = 6 := by decide

/-- Art. 14(4): the preliminary investigation focuses on the operators and product suppliers
closest to where the forced labour is likely occurring and with the highest leverage, taking
into account the size and economic resources of the operators, in particular SMEs. -/
def leverageFocusOk (closestStep highestLeverage smeConsidered : Bool) : Bool :=
  closestStep && highestLeverage && smeConsidered

/-! ## Art. 15: allocation of investigations -/

/-- Art. 15: the two possible lead competent authorities (Art. 2(17)). -/
inductive LeadAuthority where
  /-- The Commission. -/
  | commission
  /-- A Member State competent authority. -/
  | memberState
  deriving DecidableEq, Repr

/-- Art. 15(1) and 15(2): where the suspected forced labour is taking place outside the
territory of the Union, the Commission is the lead competent authority; where it is taking
place in the territory of a Member State, a competent authority of that Member State is. -/
def leadAuthority (suspectedForcedLabourOutsideUnion : Bool) : LeadAuthority :=
  if suspectedForcedLabourOutsideUnion then .commission else .memberState

/-- Art. 15(1): outside the Union territory, the Commission leads. -/
theorem leadAuthority_outside : leadAuthority true = .commission := rfl

/-- Art. 15(2): inside a Member State's territory, that Member State's authority leads. -/
theorem leadAuthority_inside : leadAuthority false = .memberState := rfl

/-- Art. 15: the allocation is an exclusive and exhaustive partition: exactly one of the
Commission and a Member State competent authority leads, whichever side of the border the
suspected forced labour is on. -/
theorem leadAuthority_partition (outside : Bool) :
    leadAuthority outside ≠ leadAuthority (!outside) := by
  cases outside <;> decide

/-! ## Art. 16: coordination of investigations and mutual assistance -/

/-- Art. 16(5): an answer to a request for information received through the Art. 7(1) system is
provided within 20 working days of receipt. -/
def mutualAssistanceReplyDeadline (hol : List Date) (receipt : Date) : Nat :=
  workingDaysPeriodEnd hol receipt 20

/-- Art. 16(7): a competent authority may refuse to comply with a request for information only
where compliance would substantially impair the execution of its own activities. -/
def refusalPermitted (substantiallyImpairsOwnActivities : Bool) : Bool :=
  substantiallyImpairsOwnActivities

/-! ## Art. 17: preliminary phase of investigations -/

/-- Art. 17(2): economic operators respond to the Art. 17(1) request within 30 working days of
the day they received it. -/
def preliminaryResponseDeadline (hol : List Date) (request : Date) : Nat :=
  workingDaysPeriodEnd hol request 30

/-- Art. 17(3): the lead competent authority concludes the preliminary phase, on whether there
is a substantiated concern, within 30 working days from receipt of the operators' information.
-/
def preliminaryConclusionDeadline (hol : List Date) (receipt : Date) : Nat :=
  workingDaysPeriodEnd hol receipt 30

/-- Art. 17(4): the substantiated concern may be concluded on any other facts available where
the authority refrained from requesting information, or in the Art. 20(2)(a) to (e)
situations (including an identified risk of state-imposed forced labour). -/
def factsAvailableConclusion (refrainedFromRequest art202Situation : Bool) : Bool :=
  refrainedFromRequest || art202Situation

/-! ## Art. 18: investigations -/

/-- Art. 18(1): economic operators are informed of the initiation of the investigation within
3 working days of the decision to initiate it. -/
def investigationNotificationDeadline (hol : List Date) (initiation : Date) : Nat :=
  workingDaysPeriodEnd hol initiation 3

/-- Art. 18(4): the deadline set for submitting the requested information is at least 30
working days and no longer than 60 working days (extensions possible with a justification,
considering the operator's size and resources, in particular SMEs). -/
def submissionWindowOk (d : Nat) : Bool := decide (30 ≤ d ∧ d ≤ 60)

/-- Art. 18(4): the window criterion in logical form. -/
theorem submissionWindowOk_iff (d : Nat) : submissionWindowOk d = true ↔ 30 ≤ d ∧ d ≤ 60 := by
  simp [submissionWindowOk]

/-- Art. 18(4): both bounds of the submission window are attainable. -/
theorem submissionWindow_bounds_attainable :
    submissionWindowOk 30 = true ∧ submissionWindowOk 60 = true := by
  decide

/-- Art. 18(4): the submission window bounds are tight: 29 and 61 working days are outside. -/
theorem submissionWindow_bounds_tight :
    submissionWindowOk 29 = false ∧ submissionWindowOk 61 = false := by
  decide

/-- Art. 18(4): any admissible submission deadline lies between 30 and 60 working days. -/
theorem submissionWindow_bounds (d : Nat) (h : submissionWindowOk d = true) :
    30 ≤ d ∧ d ≤ 60 :=
  (submissionWindowOk_iff d).mp h

/-- Art. 18(5): the lead competent authority may collect information from or interview any
person who consents. -/
def interviewPermitted (consent : Bool) : Bool := consent

/-! ## Art. 19: field inspections -/

/-- Art. 19(3): the conditions for checks and inspections where the risk of forced labour is
located outside the territory of the Union. -/
structure ThirdCountryInspection where
  /-- The economic operators concerned give their consent. -/
  operatorConsent : Bool
  /-- The government of the third country has been officially notified. -/
  governmentOfficiallyNotified : Bool
  /-- The third-country government raises no objection. -/
  governmentObjection : Bool
  deriving DecidableEq, Repr

/-- Art. 19(3): the Commission may carry out checks and inspections outside the Union territory
only provided that the economic operators concerned give their consent AND the third-country
government has been officially notified and raises no objection. -/
def thirdCountryInspectionPermitted (i : ThirdCountryInspection) : Bool :=
  i.operatorConsent && i.governmentOfficiallyNotified && !i.governmentObjection

/-- Art. 19(3): without the operator's consent there is no third-country inspection. -/
theorem no_consent_no_inspection (i : ThirdCountryInspection) (h : i.operatorConsent = false) :
    thirdCountryInspectionPermitted i = false := by
  simp [thirdCountryInspectionPermitted, h]

/-- Art. 19(3): without official notification of the third-country government there is no
third-country inspection. -/
theorem no_notification_no_inspection (i : ThirdCountryInspection)
    (h : i.governmentOfficiallyNotified = false) :
    thirdCountryInspectionPermitted i = false := by
  simp [thirdCountryInspectionPermitted, h]

/-- Art. 19(3): an objection by the third-country government bars the inspection. -/
theorem objection_blocks_inspection (i : ThirdCountryInspection)
    (h : i.governmentObjection = true) :
    thirdCountryInspectionPermitted i = false := by
  simp [thirdCountryInspectionPermitted, h]

/-- Art. 19(3): a permitted third-country inspection requires BOTH the operator's consent AND
the government's official notification with no objection. -/
theorem thirdCountryInspection_requires_both (i : ThirdCountryInspection)
    (h : thirdCountryInspectionPermitted i = true) :
    i.operatorConsent = true ∧ i.governmentOfficiallyNotified = true ∧
      i.governmentObjection = false := by
  simp only [thirdCountryInspectionPermitted, Bool.and_eq_true, Bool.not_eq_true'] at h
  rcases h with ⟨⟨h1, h2⟩, h3⟩
  exact ⟨h1, h2, h3⟩

/-! ## Art. 20: decisions regarding the violation of Article 3 -/

/-- Art. 20(1): the lead competent authority endeavours to adopt the Art. 20(4) decision or
close the investigation within 9 months from the initiation of the investigation. -/
def decisionEndeavourDeadline (hol : List Date) (initiation : Date) : Nat :=
  periodEnd hol initiation (.months 9)

/-- Art. 20(2): the facts-available grounds on which an Art. 3 violation may be established
without the information of Art. 17(1) and 18(3), points (a) to (e). -/
inductive FactsAvailableGround where
  /-- Point (a): refusal to provide the requested information without a valid justification. -/
  | refusalWithoutJustification
  /-- Point (b): failure to provide the requested information within the prescribed time limit
  without a valid justification. -/
  | lateWithoutJustification
  /-- Point (c): incomplete or incorrect information provided with the objective of blocking
  the investigation. -/
  | blockingInformation
  /-- Point (d): misleading information. -/
  | misleadingInformation
  /-- Point (e): otherwise impeding the investigation, including where a risk of
  state-imposed forced labour is identified. -/
  | impedesInvestigation
  deriving DecidableEq, Repr

/-- Art. 20(4) and 20(5): the possible orders of a violation decision. -/
inductive DecisionOrder where
  /-- Art. 20(4)(a): prohibition on placing or making available on the Union market and on
  exporting. -/
  | prohibit
  /-- Art. 20(4)(b): withdrawal of products already placed or made available, or removal of
  online content referring to them; subject to the Art. 1(2) end-user exclusion. -/
  | withdraw
  /-- Art. 20(4)(c): disposal of the products (or of replaceable violating parts) under
  Art. 25. -/
  | dispose
  /-- Art. 20(5): withholding of the product for a defined period, at the operator's cost,
  instead of an immediate disposal order, to prevent disruptions to a strategic or critical
  supply chain. -/
  | withhold
  deriving DecidableEq, Repr

/-- Whether an order imposes an immediate disposal of the product. -/
def immediateDisposalOrdered (o : DecisionOrder) : Bool := o == .dispose

/-- Art. 20(5): where the product is withheld for a defined period under the critical
supply-chain derogation, no immediate disposal is ordered; disposal under Art. 20(4)(c)
applies only if forced labour is not eliminated during that period. -/
theorem withholding_prevents_immediate_disposal :
    immediateDisposalOrdered .withhold = false := by decide

/-- Art. 20(4)(c): a disposal order does impose an immediate disposal. -/
theorem disposal_is_immediate : immediateDisposalOrdered .dispose = true := by decide

/-- Art. 20(4)(b) subject to Art. 1(2): the withdrawal order does not cover products which have
reached end users in the Union market. -/
def withdrawalOrderCovered (reachedEndUser : Bool) : Bool := withdrawalCovered reachedEndUser

/-- Art. 20(4)(b) with Art. 1(2): a violating product that has reached end users is not covered
by the withdrawal order. -/
theorem endUser_withdrawal_excluded : withdrawalOrderCovered true = false := rfl

/-! ## Art. 21: review of decisions -/

/-- Art. 21(2): the lead competent authority decides on a review request within 30 working days
of receipt. -/
def reviewDecisionDeadline (hol : List Date) (receipt : Date) : Nat :=
  workingDaysPeriodEnd hol receipt 30

/-- Art. 21(4): immediately applicable implementing acts adopted under the urgency procedure
remain in force for a period not exceeding 12 months. -/
def urgencyActMaxValidity (adoption : Date) : Nat := Comitology.art8ValidityEnd adoption 12

/-- Art. 21(4): the 12-month validity cap as a calendar period from adoption. -/
theorem urgencyActMaxValidity_eq (adoption : Date) :
    urgencyActMaxValidity adoption = (Period.months 12).lastDay adoption := rfl

/-! ## Art. 22: content of decisions -/

/-- Art. 22(1)(b): the floor of the compliance time limit, in working days: at least 30 working
days, or at least 10 working days for perishable goods, animals and plants. -/
def complianceFloor (perishable : Bool) : Nat := if perishable then 10 else 30

/-- Art. 22(1)(b): a compliance time limit of `d` working days is admissible if it is at least
the floor. -/
def complianceDeadlineOk (d : Nat) (perishable : Bool) : Bool :=
  decide (complianceFloor perishable ≤ d)

/-- Art. 22(1)(b): the floors are exactly 30 and 10 working days. -/
theorem complianceFloor_values : complianceFloor false = 30 ∧ complianceFloor true = 10 := by
  decide

/-- Art. 22(1)(b): the perishable floor (10 working days) is strictly shorter than the general
floor (30 working days). -/
theorem perishable_floor_strictly_shorter : complianceFloor true < complianceFloor false := by
  decide

/-- Art. 22(1)(b): the floors themselves are admissible deadlines, and one working day below
them is not. -/
theorem compliance_floor_admissible :
    complianceDeadlineOk 30 false = true ∧ complianceDeadlineOk 29 false = false ∧
    complianceDeadlineOk 10 true = true ∧ complianceDeadlineOk 9 true = false := by
  decide

/-! ## Art. 23: enforcement of decisions -/

/-- Art. 23(1): where the economic operator failed to comply within the Art. 22(1)(b) time
limit, the competent authorities enforce the decision: prohibition, withdrawal from the Union
market, disposal at the operator's expense, and restriction of access to the products and
listings. Art. 23(2): penalties under Art. 37 are imposed. -/
def enforcementMeasuresOk (prohibition withdrawal disposalAtCost accessRestriction : Bool) :
    Bool :=
  prohibition && withdrawal && disposalAtCost && accessRestriction

/-! ## Art. 24: withdrawal and disposal; Art. 25: manner of disposal -/

/-- Art. 24(1), 24(2): the withdrawal and disposal order is communicated through the Art. 7(1)
system to the market surveillance authorities and enforced by the competent authority in
coordination with the other relevant authorities. -/
def withdrawalEnforcementCoordinated (communicated coordinated : Bool) : Bool :=
  communicated && coordinated

/-- Art. 25: the manner of disposal of products made with forced labour. -/
inductive DisposalMethod where
  /-- Recycling, first in the waste hierarchy. -/
  | recycle
  /-- Rendering the products inoperable, when recycling is not possible. -/
  | renderInoperable
  /-- Donation for charitable or public interest purposes, for perishable products only (when
  donation is not possible, they are rendered inoperable). -/
  | donate
  deriving DecidableEq, Repr

/-- Art. 25: a disposal method is allowed for a product; donation is allowed only for
perishable products, animals and plants. -/
def disposalMethodAllowed (perishable : Bool) : DisposalMethod → Bool
  | .recycle | .renderInoperable => true
  | .donate => perishable

/-- Art. 25: donation is never an allowed disposal method for non-perishable products. -/
theorem donate_requires_perishable (m : DisposalMethod)
    (h : disposalMethodAllowed false m = true) : m ≠ .donate := by
  cases m <;> simp [disposalMethodAllowed] at h ⊢

/-! ## Art. 26: controls by customs authorities -/

/-- Art. 26(3), 26(5): decisions under Art. 20, and their withdrawal or changes under
Art. 21, are communicated to the customs authorities of the Member States without delay. -/
def customsCommunicationPrompt (withoutDelay : Bool) : Bool := withoutDelay

/-! ## Art. 27: additional information for customs authorities -/

/-- Art. 27(4): where a specific product is identified in an Art. 20 decision, the urgency
procedure of Art. 34 applies to the delegated act adopted under Art. 27(1) identifying products
or product groups. -/
def urgencyProcedureApplies (productIdentifiedInArt20Decision : Bool) : Bool :=
  productIdentifiedInArt20Decision

/-! ## Art. 28: suspension -/

/-- Art. 28: where the risk management system indicates that a product might be in violation of
Art. 3 according to an Art. 26(3) decision, customs authorities suspend the release and
immediately notify the competent authorities of their Member State with all relevant
information. -/
def suspensionDutyFulfilled (riskIndication immediateNotification : Bool) : Bool :=
  riskIndication && immediateNotification

/-! ## Art. 29: release for free circulation or export -/

/-- Art. 29(1)(a): the release window after a suspension, in working days: 4 working days, or
2 working days for perishable products, animals and plants. -/
def releaseWindow (perishable : Bool) : Nat := if perishable then 2 else 4

/-- Art. 29(1)(a): the release windows are exactly 4 and 2 working days. -/
theorem releaseWindow_values : releaseWindow false = 4 ∧ releaseWindow true = 2 := by decide

/-- Art. 29(1)(a): the perishable release window (2 working days) is strictly shorter than the
general one (4 working days). -/
theorem perishable_window_strictly_shorter : releaseWindow true < releaseWindow false := by
  decide

/-- Art. 29(1)(a): condition (a) for release: within the release window of the suspension, the
competent authorities have not requested the maintenance of the suspension. -/
def releaseConditionA (perishable : Bool) (daysSinceSuspension : Nat)
    (maintenanceRequested : Bool) : Bool :=
  decide (daysSinceSuspension ≤ releaseWindow perishable) && !maintenanceRequested

/-- Art. 29(1): release where all other requirements are fulfilled and either condition (a)
holds or the competent authorities approved the release (condition (b)). Art. 29(2): such a
release is not deemed proof of compliance with this Regulation. -/
def releasePermitted (perishable : Bool) (daysSinceSuspension : Nat)
    (maintenanceRequested approved : Bool) : Bool :=
  releaseConditionA perishable daysSinceSuspension maintenanceRequested || approved

/-! ## Art. 30: refusal to release -/

/-- Art. 30(2): the exact notice included in the customs data-processing system, and where
possible on the commercial invoice and other accompanying documents, when release is refused. -/
def refusalNotice : String :=
  "Product made with forced labour - release for free circulation/export not authorised - Regulation (EU) 2024/3015"

/-! ## Art. 31: exchange of information and cooperation -/

/-- Art. 31: the Commission, competent authorities and customs authorities cooperate closely
and exchange risk-related information, with the Commission taking on a coordination role. -/
def riskInformationExchange (cooperation coordinationRole : Bool) : Bool :=
  cooperation && coordinationRole

/-! ## Art. 32: confidentiality -/

/-- Art. 32(3): general information may be disclosed in a summary form only provided it does
not contain information allowing the identification of the provider. -/
def summaryDisclosureOk (allowsIdentificationOfProvider : Bool) : Bool :=
  !allowsIdentificationOfProvider

/-! ## Art. 33: exercise of the delegation; Art. 34: urgency procedure -/

/-- Art. 33(2): the power to adopt delegated acts under Art. 27(1) is conferred on the
Commission for an indeterminate period of time from 13 December 2024. -/
def delegationStart : Date := ⟨2024, 12, 13⟩

/-- Art. 33(6): the objection period is 2 months from notification, extended by 2 months at the
initiative of the European Parliament or of the Council. -/
def objectionPeriodMonths (extended : Bool) : Nat := if extended then 4 else 2

/-- Art. 33(6): the extension never shortens the objection period. -/
theorem objection_period_extended : objectionPeriodMonths false ≤ objectionPeriodMonths true := by
  decide

/-- Art. 33(6): the last day for an objection to a delegated act notified on `notification`. -/
def objectionDeadline (hol : List Date) (notification : Date) (extended : Bool) : Nat :=
  periodEnd hol notification (.months (objectionPeriodMonths extended))

/-- Art. 34(1), 34(2): a delegated act adopted under the urgency procedure enters into force
without delay and is repealed immediately on objection by the European Parliament or the
Council. -/
def urgencyActRepealedOnObjection (objectionExpressed : Bool) : Bool := objectionExpressed

/-! ## Art. 35: committee procedure -/

/-- Art. 35(2): where reference is made to Art. 35(2), Article 5 of Regulation (EU) No 182/2011
applies (examination procedure; where the committee delivers no opinion the draft may not be
adopted, Art. 5(4)(b) of that Regulation). -/
def examinationContext : Comitology.Context := { noOpinionBars := true }

/-- Art. 35(3): where reference is made to Art. 35(3), Article 8 of Regulation (EU) No 182/2011,
in conjunction with Article 5 thereof, applies (urgency procedure). -/
def urgencySubmissionDeadline (hol : List Date) (adoption : Date) : Nat :=
  Comitology.art8SubmissionDeadline hol adoption

/-! ## Art. 36: amendment to Directive (EU) 2019/1937 -/

/-- Art. 36: the point added to Part I.C.1 of the Annex to Directive (EU) 2019/1937. -/
def whistleblowerAnnexEntry : String :=
  "(iv) Regulation (EU) 2024/3015 of the European Parliament and of the Council of 27 November 2024 on prohibiting products made with forced labour on the Union market"

/-! ## Art. 37: penalties -/

/-- Art. 37(2): the factors to which due regard is given when applying penalties, points (a) to
(d). -/
inductive PenaltyFactor where
  /-- Point (a): gravity and duration of the non-compliance. -/
  | gravityDuration
  /-- Point (b): any relevant previous non-compliance by the operator. -/
  | previousNonCompliance
  /-- Point (c): degree of cooperation with the competent authorities. -/
  | cooperation
  /-- Point (d): any other mitigating or aggravating factor, such as financial benefits,
  gains or losses avoided. -/
  | otherMitigatingOrAggravating
  deriving DecidableEq, Repr

/-- Art. 37(2): all four factors, in the order of the Article. -/
def PenaltyFactor.all : List PenaltyFactor :=
  [.gravityDuration, .previousNonCompliance, .cooperation, .otherMitigatingOrAggravating]

/-- Art. 37(2): the list of factors is complete. -/
theorem PenaltyFactor.mem_all (f : PenaltyFactor) : f ∈ PenaltyFactor.all := by
  cases f <;> simp [PenaltyFactor.all]

/-- Art. 37(2): there are exactly four factors. -/
theorem PenaltyFactor.count : PenaltyFactor.all.length = 4 := by decide

/-- Art. 37(2): the penalties provided for shall be effective, proportionate and dissuasive. -/
def penaltiesQualitiesOk (effective proportionate dissuasive : Bool) : Bool :=
  effective && proportionate && dissuasive

/-- Art. 37(3): Member States notify the Commission of the penalty rules and measures by
14 December 2026, and of any subsequent amendment without delay. -/
def penaltiesNotificationDeadline : Date := ⟨2026, 12, 14⟩

/-! ## Art. 38: evaluation and review -/

/-- Art. 38(1): the first evaluation of the enforcement and implementation of this Regulation
is carried out by 14 December 2029. -/
def firstEvaluationDeadline : Date := ⟨2029, 12, 14⟩

/-- Art. 38(1): later evaluations follow every 5 years (60 months). -/
def evaluationIntervalMonths : Nat := 60

/-- Art. 38(1): the `k`-th evaluation, by 14 December 2029 and every 5 years thereafter. -/
def nthEvaluation (k : Nat) : Date :=
  firstEvaluationDeadline.addMonths (evaluationIntervalMonths * k)

/-! ## Art. 39: entry into force and date of application -/

/-- Art. 39: publication in the Official Journal of the European Union on 12 December 2024. -/
def published : Date := ⟨2024, 12, 12⟩

/-- Art. 39 first paragraph: entry into force on the day following publication, i.e.
13 December 2024. -/
def inForce : Date := OfficialJournal.entryIntoForce published (some .dayFollowing)

/-- Art. 39: the Regulation entered into force on 13 December 2024. -/
theorem inForce_eq : inForce = ⟨2024, 12, 13⟩ := by decide

/-- Art. 39 third paragraph: early application from 13 December 2024 of Arts. 5(3), 7, 8, 9(2),
11, 33, 35 and 37(3). -/
def earlyApplication : Date := ⟨2024, 12, 13⟩

/-- Art. 39 second paragraph: the Regulation applies from 14 December 2027. -/
def generalApplication : Date := ⟨2027, 12, 14⟩

/-- Art. 39 third paragraph: the articles (by number) that apply early, from
13 December 2024. -/
def earlyArticles : List Nat := [5, 7, 8, 9, 11, 33, 35, 37]

/-- Art. 39: the date from which article `a` applies: 13 December 2024 for the early articles,
14 December 2027 for all others. -/
def appliesFrom (a : Nat) : Date :=
  if a ∈ earlyArticles then earlyApplication else generalApplication

/-- Art. 39: each early article applies from 13 December 2024. -/
theorem early_articles_apply_early (a : Nat) (h : a ∈ earlyArticles) :
    appliesFrom a = earlyApplication := by
  simp [appliesFrom, h]

/-- Art. 39: every other article applies from 14 December 2027. -/
theorem other_articles_apply_general (a : Nat) (h : a ∉ earlyArticles) :
    appliesFrom a = generalApplication := by
  simp [appliesFrom, h]

/-- Art. 39: entry into force coincides with the early application date. -/
theorem inForce_eq_earlyApplication : inForce = earlyApplication := by decide

/-- Art. 39 with Arts. 5(3), 8(3), 11, 37(3) and 38(1): the staged application dates are
strictly ordered: entry into force and early application (13 December 2024), competent
authority designation (14 December 2025), database and guidelines (14 June 2026), penalties
notification (14 December 2026), general application (14 December 2027), first evaluation
(14 December 2029). -/
theorem staged_dates_ordering :
    inForce.toDays < competentAuthorityNotificationDeadline.toDays ∧
    competentAuthorityNotificationDeadline.toDays < databasePublicDeadline.toDays ∧
    databasePublicDeadline.toDays = guidelinesDeadline.toDays ∧
    guidelinesDeadline.toDays < penaltiesNotificationDeadline.toDays ∧
    penaltiesNotificationDeadline.toDays < generalApplication.toDays ∧
    generalApplication.toDays < firstEvaluationDeadline.toDays := by
  decide

end EuLaw.Trade.ForcedLabour
