import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) 2024/3011 (Transfer of Proceedings in Criminal Matters)

Source: Regulation (EU) 2024/3011 of the European Parliament and of the Council of 27 November 2024
on the transfer of proceedings in criminal matters, OJ L, 2024/3011, 18.12.2024,
ELI <http://data.europa.eu/eli/reg/2024/3011/oj>, CELEX 32024R3011, consolidated version
`02024R3011-20241218`, as corrected in English by Corrigendum `32024R3011R(01)`
(OJ L, 2025/90860, 31.10.2025), which amends Art. 16(1) to three points (a), (b) and (c),
including providing the victim with a copy of the reasoned decision, and Art. 33(2) to
"from 1 February 2027" (instead of "after 7 January 2025").

## Checked figures and rules

* Art. 1: subject matter; applies to all transfers of criminal proceedings between Member States;
  no modification of the fundamental rights enshrined in Art. 6 TEU.
* Art. 2(1)-(6): definitions of requesting State, requested State, requesting authority (with
  validation of "other" authorities by a judge, court, investigating judge or public
  prosecutor), requested authority (with the common-law facilitating authority of the second
  paragraph), decentralised IT system, and victim (natural persons as in Directive 2012/29/EU
  plus legal persons that suffered harm or economic loss as a direct result of the offence).
* Art. 3(1)(a)-(e): the extended jurisdiction grounds; Art. 3(2): jurisdiction established
  exclusively under Art. 3(1) is exercised only pursuant to a transfer request.
* Art. 4: the requesting State may waive, suspend or discontinue proceedings to allow the
  transfer.
* Art. 5(1), (2)(a)-(k), (3): the transfer criteria; a proposal by a suspect, accused person or
  victim creates no obligation to request, transfer or consult.
* Art. 6: rights of the suspect or accused person; Art. 6(3) exceptions; Art. 6(4): the opinion
  is delivered no later than 10 days after being informed.
* Art. 7: rights of the victim; Art. 7(3): the opinion is delivered no later than 10 days.
* Art. 8: request form (Annex I), required content and translation; Art. 8(8): acknowledgement
  of receipt within 7 days; Art. 8(9): forwarding to the competent requested authority.
* Art. 9: information and translations after the transmission of the request.
* Art. 10: withdrawal at any time before the Art. 11(1) decision; Art. 10(4): the proceedings
  remain with the requesting authority.
* Art. 11: the requested authority decides to accept or refuse, in whole or in part; a decision
  to accept is duly reasoned; the case file is forwarded.
* Art. 12(1)(a)-(g): the mandatory grounds for refusal ("shall refuse"); Art. 12(2)(a)-(e): the
  optional grounds ("may refuse"); Art. 12(3): consultation before refusing; Art. 12(4):
  privilege or immunity and its waiver.
* Art. 13(1): the decision within 60 days of receipt by the competent requested authority;
  Art. 13(2): one extension of at most 30 days; Art. 13(3): with privilege or immunity the
  60-day clock starts only on waiver.
* Art. 14: consultations between the authorities, also before the request is issued.
* Art. 15: information to the suspect or accused person about the decision to accept or refuse.
* Art. 16(1), as corrected by 32024R3011R(01): information to the victim through three points,
  (a) the decision to accept, (b) a copy of the reasoned decision, (c) the right to an effective
  legal remedy including its time-limits; Arts. 16(2)-(4).
* Art. 17: the right to an effective legal remedy in the requested State; Art. 17(2): the
  remedy is sought within 15 days of receipt of the reasoned decision, has suspensive effect
  where the person is charged or indicted, and the final decision is taken within 60 days where
  possible.
* Art. 18: cooperation with Eurojust and the European Judicial Network at any stage.
* Art. 19: each Member State bears its own costs; Art. 19(2): cost-sharing proposal for large
  or exceptional translation costs.
* Art. 20: designation of central authorities for administrative transmission.
* Art. 21: effects in the requesting State: suspension or discontinuation on acceptance;
  Art. 21(5): reopening where the requested State discontinues, unless definitively barred.
* Art. 22: effects in the requested State, governed by its national law; Art. 22(5): evidence
  gathered in the requesting State is not denied admission only for that reason; Art. 22(8):
  where jurisdiction is exclusively based on Art. 3, the sentence is not more severe than the
  maximum under the requesting State's law.
* Art. 23: information to be provided by the requested authority, with translation.
* Art. 24: communication through the decentralised IT system, applied in stages per Art. 36,
  third paragraph.
* Art. 25(1): implementing acts establishing the decentralised IT system by 8 January 2027.
* Art. 26: reference implementation software, provided free of charge.
* Art. 27: costs of the decentralised IT system borne by Member States and Eurojust.
* Art. 28: statistics; Art. 28(5): transmitted from 1 February 2028; Art. 28(6): the Art. 28(2)
  statistics through the decentralised IT system within two years of the Art. 25(1) acts.
* Art. 29: delegated acts amending the request form and the other forms.
* Art. 30: exercise of the delegation; Art. 30(2): conferred from 1 February 2027;
  Art. 30(6): two-month scrutiny period, extendable by two months.
* Art. 31: committee procedure within the meaning of Regulation (EU) No 182/2011.
* Art. 32(1): notifications to the Commission by 1 February 2027.
* Art. 33(1): the 1972 and 1959 European Conventions replaced from 1 February 2027; Art. 33(2),
  as corrected by 32024R3011R(01): bilateral or multilateral agreements from 1 February 2027;
  Art. 33(3): agreements notified by 1 February 2027, new ones within three months of signing.
* Art. 34: the Commission report by 1 February 2033.
* Art. 35: applies to requests transmitted from 1 February 2027; earlier requests remain
  governed by existing instruments; alternative means of communication until Art. 24 applies.
* Art. 36: entry into force on 7 January 2025 (the twentieth day after publication on
  18.12.2024); application from 1 February 2027; Art. 24 applies from the first day of the
  month following two years from the entry into force of the Art. 25 implementing acts.

## Assumptions

* Day-counting follows Regulation 1182/71 Art. 3(1): the day of the event (receipt) does not
  count, so a period of `n` days from an event ends `n` days after it (`Period.lastDay`).
* Qualitative conditions (manifest breach, substantial grounds, efficient administration of
  justice, confidentiality of an investigation) are Boolean inputs.
* Art. 22(8): the mandatory cap (`min` of the two maxima) applies where jurisdiction is
  exclusively based on Art. 3; where the offence was committed in the requesting State the
  requesting maximum is only taken into account where beneficial to the accused.
-/

namespace EuLaw.CriminalProcedure.TransferOfProceedings

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Key dates (Arts. 25, 28, 30, 32, 33, 34, 35, 36) -/

/-- Publication in OJ L, 2024/3011 of 18 December 2024 (Art. 36, first paragraph). -/
def published : Date := ⟨2024, 12, 18⟩

/-- Art. 36, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := published.addDays 20

/-- Art. 36, first paragraph: the Regulation entered into force on 7 January 2025. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2025, 1, 7⟩ := by decide

/-- Art. 36, second paragraph, and Art. 35: application to requests transmitted from
    1 February 2027. -/
def applicationDate : Date := ⟨2027, 2, 1⟩

/-- Art. 33(1): the 1972 and 1959 European Conventions are replaced as from 1 February 2027. -/
def conventionsReplaced : Date := ⟨2027, 2, 1⟩

/-- Art. 33(2), as corrected by 32024R3011R(01): bilateral or multilateral agreements may be
    concluded or continued from 1 February 2027 (the corrigendum replaces "after
    7 January 2025"). -/
def bilateralAgreementsDate : Date := ⟨2027, 2, 1⟩

/-- Art. 32(1) and Art. 33(3): notifications to the Commission by 1 February 2027. -/
def notificationsDeadline : Date := ⟨2027, 2, 1⟩

/-- Art. 25(1): implementing acts establishing the decentralised IT system by 8 January 2027. -/
def implementingActsDeadline : Date := ⟨2027, 1, 8⟩

/-- Art. 30(2): the power to adopt delegated acts is conferred from 1 February 2027. -/
def delegatedPowerFrom : Date := ⟨2027, 2, 1⟩

/-- Art. 28(5): the statistics are transmitted from 1 February 2028. -/
def statisticsStart : Date := ⟨2028, 2, 1⟩

/-- Art. 34: the Commission report is due by 1 February 2033. -/
def commissionReportDeadline : Date := ⟨2033, 2, 1⟩

/-- Art. 36: publication, entry into force and application, in chronological order. -/
theorem publication_lt_entryIntoForce_lt_application :
    published < entryIntoForce ∧ entryIntoForce < applicationDate := by
  decide

/-- Arts. 25, 30(2), 32(1), 33(1)-(2) and 36(2): the 2027 milestones coincide on 1 February 2027
    and follow the 8 January 2027 implementing-acts deadline. -/
theorem milestones_2027_ordered :
    implementingActsDeadline < applicationDate ∧
    applicationDate = conventionsReplaced ∧
    conventionsReplaced = bilateralAgreementsDate ∧
    bilateralAgreementsDate = notificationsDeadline ∧
    notificationsDeadline = delegatedPowerFrom := by
  decide

/-- Arts. 28(5) and 34: the statistics start and the report deadline follow application. -/
theorem statistics_and_report_after_application :
    applicationDate < statisticsStart ∧ statisticsStart < commissionReportDeadline := by
  decide

/-- Chronological ordering of all key dates: publication (18.12.2024, Art. 36) < entry into
    force (7.1.2025, Art. 36) < implementing-acts deadline (8.1.2027, Art. 25(1)) <
    application, conventions replaced, bilateral agreements (as corrected by R(01)),
    notifications and delegated power (1.2.2027, Arts. 30(2), 32(1), 33, 35, 36(2)) <
    statistics (1.2.2028, Art. 28(5)) < Commission report (1.2.2033, Art. 34). -/
theorem allKeyDates_ordered :
    published < entryIntoForce ∧
    entryIntoForce < implementingActsDeadline ∧
    implementingActsDeadline < applicationDate ∧
    applicationDate = conventionsReplaced ∧
    applicationDate = bilateralAgreementsDate ∧
    applicationDate = notificationsDeadline ∧
    applicationDate = delegatedPowerFrom ∧
    applicationDate < statisticsStart ∧
    statisticsStart < commissionReportDeadline := by
  decide

/-! ## Art. 2: definitions -/

/-- Art. 2(3): the kind of requesting authority. -/
inductive RequestingAuthorityKind where
  /-- Art. 2(3)(a): a judge, court, investigating judge or public prosecutor. -/
  | judicial
  /-- Art. 2(3)(b): another competent authority designated by the requesting State, acting as
      an investigating authority, whose request is validated before transmission. -/
  | otherValidated
  deriving DecidableEq, Repr

/-- Art. 2(3)(b): a request of an "other" authority must be validated by a judge, court,
    investigating judge or public prosecutor before transmission; the validating authority may
    then also transmit the request. -/
def validationRequired (k : RequestingAuthorityKind) : Bool := k == .otherValidated

/-- Art. 2(4), second paragraph: in a common law legal system whose courts or public
    prosecutors cannot take measures other than the Art. 11(1) decision, another competent
    authority may take measures solely to facilitate that judicial decision-making, and
    subsequent measures under this Regulation. -/
def commonLawFacilitatingAuthority (commonLawSystem noJudicialMeasures : Bool) : Bool :=
  commonLawSystem && noJudicialMeasures

/-- Art. 2(6): the victim: a natural person as defined by Directive 2012/29/EU, or a legal
    person that suffered harm or economic loss as a direct result of the offence. -/
inductive VictimKind where
  | naturalPerson
  | legalPerson
  deriving DecidableEq, Repr

/-! ## Arts. 3 and 4: jurisdiction and waiver -/

/-- Art. 3(1)(a)-(e): the grounds on which the requested State has jurisdiction over an offence
    where its national law does not already provide for it. -/
inductive JurisdictionGround where
  /-- Art. 3(1)(a): refusal to surrender a national or resident under Art. 4(7)(b) of Framework
      Decision 2002/584/JHA. -/
  | refusalToSurrenderNational
  /-- Art. 3(1)(b): refusal to surrender under a European arrest warrant where surrender would
      entail a manifest breach of a fundamental right. -/
  | manifestBreachOfFundamentalRight
  /-- Art. 3(1)(c): most effects of the offence or a substantial part of the damage occurred in
      the requested State. -/
  | effectsOrDamageInRequestedState
  /-- Art. 3(1)(d): ongoing proceedings against the person for other facts, and the person is a
      national of or resident in the requested State. -/
  | ongoingProceedingsOtherFacts
  /-- Art. 3(1)(e): ongoing proceedings for the same, partially the same or related facts
      against other persons, and the person is a national of or resident in the requested
      State. -/
  | ongoingProceedingsRelatedFactsOtherPersons
  deriving DecidableEq, Repr

/-- Art. 3(2): jurisdiction established exclusively under Art. 3(1) may be exercised only
    pursuant to a request for transfer under this Regulation. -/
def mayExerciseArt3 (exclusiveArt3 requestMade : Bool) : Bool := !exclusiveArt3 || requestMade

/-- Art. 3(2): with exclusive Art. 3(1) jurisdiction, exercise without a request is barred. -/
theorem art3_requires_request :
    mayExerciseArt3 true false = false ∧ mayExerciseArt3 true true = true := by
  decide

/-- Art. 4: the action by which the requesting State waives, suspends or discontinues the
    proceedings to allow the transfer. -/
inductive RequestingStateAction where
  | waive
  | suspend
  | discontinue
  deriving DecidableEq, Repr

/-! ## Art. 5: criteria for requesting the transfer -/

/-- Art. 5(2)(a)-(k): the criteria the requesting authority takes into account. -/
inductive TransferCriterion where
  /-- Art. 5(2)(a): the offence was committed in the requested State or most effects or damage
      occurred there. -/
  | offenceOrEffectsInRequestedState
  /-- Art. 5(2)(b): suspects or accused persons are nationals of or residents in the requested
      State. -/
  | suspectNationalOrResident
  /-- Art. 5(2)(c): suspects or accused persons present in the requested State are not
      surrendered. -/
  | refusalToSurrenderPresentPerson
  /-- Art. 5(2)(d): persons under a European arrest warrant are not surrendered on
      manifest-breach grounds. -/
  | eaWManifestBreach
  /-- Art. 5(2)(e): most evidence or most witnesses are in the requested State. -/
  | evidenceOrWitnessesInRequestedState
  /-- Art. 5(2)(f): ongoing proceedings in the requested State against the person for the same
      or other facts. -/
  | ongoingProceedingsSamePerson
  /-- Art. 5(2)(g): ongoing proceedings in the requested State against other persons for the
      same, partially the same or related facts. -/
  | ongoingProceedingsOtherPersons
  /-- Art. 5(2)(h): the person is serving or to serve a custodial sentence in the requested
      State. -/
  | servingSentenceInRequestedState
  /-- Art. 5(2)(i): enforcement in the requested State is likely to improve rehabilitation. -/
  | rehabilitationProspects
  /-- Art. 5(2)(j): victims are nationals of or residents in the requested State (with due
      account of child victims and other vulnerable persons). -/
  | victimsNationalOrResident
  /-- Art. 5(2)(k): consensus on concentrating the proceedings in one Member State. -/
  | consensusOnConcentration
  deriving DecidableEq, Repr

/-- Art. 5(3): a proposal by a suspect, accused person or victim never creates an obligation to
    request the transfer, to transfer, or to consult. -/
def proposalCreatesObligation : Bool := false

/-- Art. 5(3): proposals create no obligation. -/
theorem proposal_no_obligation : proposalCreatesObligation = false := rfl

/-! ## Arts. 6 and 7: rights of the suspect or accused person and of the victim -/

/-- Arts. 6(4) and 7(3): the opinion is delivered no later than ten days after the person was
    informed and given the opportunity to state an opinion. -/
def opinionDays : Nat := 10

/-- Art. 6(3), second subparagraph: the requesting authority need not inform the suspect or
    accused person where confidentiality would be undermined, where the person cannot be
    located despite reasonable efforts, or where the request follows the person's own
    proposal under Art. 5(3). -/
def suspectInformingRequired (confidentiality unreachable ownProposal : Bool) : Bool :=
  !(confidentiality || unreachable || ownProposal)

/-- Art. 7(2), second subparagraph: the same exceptions for informing the victim (no
    "unreachable" exception for the victim). -/
def victimInformingRequired (confidentiality ownProposal : Bool) : Bool :=
  !(confidentiality || ownProposal)

/-! ## Arts. 8 to 10: the request, further information, withdrawal -/

/-- Art. 8(8): acknowledgement of receipt within 7 days of receipt of the request form. -/
def acknowledgementDays : Nat := 7

/-- Art. 8(8): the day number by which the acknowledgement is due (the day of receipt does not
    count, Regulation 1182/71 Art. 3(1)). -/
def acknowledgementDeadline (receipt : Date) : Nat :=
  (Period.days acknowledgementDays).lastDay receipt

/-- Art. 8(8): the acknowledgement deadline is exactly 7 days after receipt. -/
theorem acknowledgementDeadline_eq (r : Date) :
    acknowledgementDeadline r = r.toDays + acknowledgementDays := rfl

/-- Art. 10(1): the request may be withdrawn at any time before the Art. 11(1) decision is
    received. -/
def mayWithdraw (decisionReceived : Bool) : Bool := !decisionReceived

/-- Art. 10(4): after withdrawal the criminal proceedings remain with the requesting
    authority. -/
def proceedingsRemainWithRequesting (withdrawn decisionReceived : Bool) : Bool :=
  withdrawn && !decisionReceived

/-! ## Arts. 11 to 13: the decision, grounds for refusal, time-limits -/

/-- Art. 11(1): the decision of the requested authority on the transfer, in whole or in part. -/
inductive TransferDecision where
  | accept
  | refuse
  deriving DecidableEq, Repr

/-- Art. 11(1): a decision to accept the transfer is duly reasoned. -/
def decisionReasoned (d : TransferDecision) (reasoned : Bool) : Bool :=
  d == .refuse || reasoned

/-- Art. 12(1)(a)-(g): the mandatory grounds for refusal ("shall refuse"). -/
structure MandatoryRefusal where
  /-- Art. 12(1)(a): the conduct is not a criminal offence under the law of the requested
      State. -/
  notAnOffence : Bool := false
  /-- Art. 12(1)(b): taking over would be contrary to ne bis in idem. -/
  neBisInIdem : Bool := false
  /-- Art. 12(1)(c): the person cannot be held criminally liable due to age. -/
  underAge : Bool := false
  /-- Art. 12(1)(d): the prosecution is statute-barred under the law of the requested State. -/
  statuteBarred : Bool := false
  /-- Art. 12(1)(e): the conditions for prosecuting are not fulfilled. -/
  conditionsNotFulfilled : Bool := false
  /-- Art. 12(1)(f): the offence is covered by amnesty. -/
  amnesty : Bool := false
  /-- Art. 12(1)(g): the requested State has no jurisdiction, nationally or under Art. 3. -/
  noJurisdiction : Bool := false
  deriving Repr

/-- Art. 12(1): at least one mandatory ground applies. -/
def MandatoryRefusal.any (m : MandatoryRefusal) : Bool :=
  m.notAnOffence || m.neBisInIdem || m.underAge || m.statuteBarred ||
    m.conditionsNotFulfilled || m.amnesty || m.noJurisdiction

/-- Art. 12(2)(a)-(e): the optional grounds for refusal ("may refuse"). -/
structure OptionalRefusal where
  /-- Art. 12(2)(a): privilege or immunity makes it impossible to take action. -/
  privilegeOrImmunity : Bool := false
  /-- Art. 12(2)(b): the transfer is not in the interests of efficient and proper
      administration of justice. -/
  notInterestsOfJustice : Bool := false
  /-- Art. 12(2)(c): no territorial link and the person is not a national or resident. -/
  noTerritorialLinkNoNationality : Bool := false
  /-- Art. 12(2)(d): the request form is incomplete or manifestly incorrect and was not
      corrected. -/
  incompleteRequest : Bool := false
  /-- Art. 12(2)(e): the conduct is not an offence where it was committed and the requested
      State has no original jurisdiction. -/
  notOffenceAtPlaceNoOriginalJurisdiction : Bool := false
  deriving Repr

/-- Art. 12(2): at least one optional ground applies. -/
def OptionalRefusal.any (o : OptionalRefusal) : Bool :=
  o.privilegeOrImmunity || o.notInterestsOfJustice || o.noTerritorialLinkNoNationality ||
    o.incompleteRequest || o.notOffenceAtPlaceNoOriginalJurisdiction

/-- Art. 12(1): the requested authority shall refuse where a mandatory ground applies. -/
def mustRefuse (m : MandatoryRefusal) : Bool := m.any

/-- Arts. 12(1) and 12(2): the requested authority may refuse where a mandatory or an optional
    ground applies. -/
def mayRefuse (m : MandatoryRefusal) (o : OptionalRefusal) : Bool := m.any || o.any

/-- Art. 12(1): any mandatory ground forces refusal (and hence also permits it). -/
theorem mandatory_forces_refusal (m : MandatoryRefusal) (o : OptionalRefusal)
    (h : m.any = true) : mustRefuse m = true ∧ mayRefuse m o = true := by
  simp [mustRefuse, mayRefuse, h]

/-- Art. 12(2): an optional ground alone does not force refusal, but permits it. -/
theorem optional_does_not_force (m : MandatoryRefusal) (o : OptionalRefusal)
    (hm : m.any = false) (ho : o.any = true) :
    mustRefuse m = false ∧ mayRefuse m o = true := by
  simp [mustRefuse, mayRefuse, hm, ho]

/-- Art. 12(1) vs Art. 12(2), worked case: ne bis in idem forces refusal; "not in the
    interests of justice" alone does not. -/
theorem refusal_grounds_counterexample :
    mustRefuse ({ neBisInIdem := true } : MandatoryRefusal) = true ∧
    mustRefuse ({} : MandatoryRefusal) = false ∧
    mayRefuse ({} : MandatoryRefusal) ({ notInterestsOfJustice := true } : OptionalRefusal)
      = true := by
  decide

/-- Art. 13(1): the decision is communicated no later than 60 days after receipt by the
    competent requested authority. -/
def decisionDays : Nat := 60

/-- Art. 13(2): the time-limit may be extended by a maximum of 30 days. -/
def extensionDays : Nat := 30

/-- Art. 13(1) and (2): the longest possible decision period is 90 days. -/
def extendedDecisionDays : Nat := decisionDays + extensionDays

/-- Art. 13(1): the day number of the decision deadline. -/
def decisionDeadline (receipt : Date) : Nat := (Period.days decisionDays).lastDay receipt

/-- Art. 13(2): the day number of the extended decision deadline. -/
def extendedDecisionDeadline (receipt : Date) : Nat :=
  (Period.days extendedDecisionDays).lastDay receipt

/-- Art. 13(3): where privilege or immunity applies, the 60-day clock commences only from the
    day the requested authority is informed that it has been waived. -/
def decisionDeadlineWaiver (receipt waiver : Date) (privilege : Bool) : Nat :=
  (Period.days decisionDays).lastDay (if privilege then waiver else receipt)

/-- Art. 13(1): the decision deadline is exactly 60 days after receipt. -/
theorem decisionDeadline_eq (r : Date) : decisionDeadline r = r.toDays + decisionDays := rfl

/-- Art. 13(2): the extended deadline is exactly 90 days after receipt. -/
theorem extendedDecisionDeadline_eq (r : Date) :
    extendedDecisionDeadline r = r.toDays + extendedDecisionDays := rfl

/-- Art. 17(2): the time-limit for seeking an effective legal remedy is no longer than 15 days
    from receipt of the reasoned decision to accept. -/
def remedyDays : Nat := 15

/-- Art. 17(2): the final decision on the legal remedy is taken, where possible, within
    60 days. -/
def remedyDecisionDays : Nat := 60

/-- Art. 13: the acknowledgement limit (Art. 8(8), 7 days) precedes the decision limit
    (60 days), which precedes the extended limit (90 days); the opinion limit of Arts. 6(4)
    and 7(3) (10 days) and the remedy limit of Art. 17(2) (15 days) fit within them. -/
theorem timeLimits_ordered :
    acknowledgementDays < decisionDays ∧
    decisionDays < extendedDecisionDays ∧
    extendedDecisionDays = 90 ∧
    opinionDays ≤ decisionDays ∧
    remedyDays ≤ remedyDecisionDays := by
  decide

/-- Art. 13(1) and (2): the ordinary deadline never exceeds the extended deadline. -/
theorem decisionDeadline_le_extended (r : Date) :
    decisionDeadline r ≤ extendedDecisionDeadline r := by
  show r.toDays + decisionDays ≤ r.toDays + extendedDecisionDays
  have h : decisionDays ≤ extendedDecisionDays := by decide
  omega

/-- Art. 13: a later receipt never gives an earlier decision deadline. -/
theorem decisionDeadline_mono {a b : Date} (h : a ≤ b) :
    decisionDeadline a ≤ decisionDeadline b := by
  have h' : a.toDays ≤ b.toDays := h
  show a.toDays + decisionDays ≤ b.toDays + decisionDays
  omega

/-- Art. 13(3): where privilege or immunity is waived later than receipt, the deadline can only
    be postponed, never brought forward. -/
theorem waiver_postpones_deadline (r w : Date) (h : r ≤ w) :
    decisionDeadline r ≤ decisionDeadlineWaiver r w true := by
  have h' : r.toDays ≤ w.toDays := h
  show r.toDays + decisionDays ≤ w.toDays + decisionDays
  omega

/-! ## Arts. 14 to 18: consultations, information, remedy, Eurojust -/

/-- Art. 14: the requesting and requested authorities consult each other where necessary,
    answer consultation requests without undue delay, and may consult before the request. -/
def consultationsHeld (necessary answeredWithoutDelay : Bool) : Bool :=
  !necessary || answeredWithoutDelay

/-- Art. 15(1): on acceptance, the requested authority informs the suspect or accused person,
    provides a copy of the reasoned decision, and informs about the right to an effective legal
    remedy including its time-limits. -/
structure SuspectInfoAccept where
  /-- Art. 15(1)(a): inform about the decision to accept. -/
  informDecision : Bool := false
  /-- Art. 15(1)(b): provide a copy of the reasoned decision. -/
  provideReasonedCopy : Bool := false
  /-- Art. 15(1)(c): inform about the right to an effective legal remedy and its time-limits. -/
  informRemedy : Bool := false
  deriving Repr

/-- Art. 15(1): all three points are required. -/
def SuspectInfoAccept.complete (s : SuspectInfoAccept) : Bool :=
  s.informDecision && s.provideReasonedCopy && s.informRemedy

/-- Art. 16(1), as corrected by 32024R3011R(01): on acceptance, the requested authority, in a
    language the victim understands, (a) informs the victim about the decision to accept,
    (b) provides the victim with a copy of the reasoned decision, and (c) informs the victim
    about the right to an effective legal remedy in the requested State including the
    time-limits for such a remedy. -/
structure VictimInfoAccept where
  /-- Art. 16(1)(a): inform the victim about the decision to accept the transfer. -/
  informDecision : Bool := false
  /-- Art. 16(1)(b), inserted by 32024R3011R(01): provide a copy of the reasoned decision. -/
  provideReasonedCopy : Bool := false
  /-- Art. 16(1)(c): inform about the right to an effective legal remedy and its time-limits. -/
  informRemedy : Bool := false
  deriving Repr

/-- Art. 16(1) as corrected by R(01): all three points (a), (b) and (c) are required. -/
def VictimInfoAccept.complete (v : VictimInfoAccept) : Bool :=
  v.informDecision && v.provideReasonedCopy && v.informRemedy

/-- Art. 16(1) as corrected by R(01): completeness means exactly the three points (a), (b)
    and (c). -/
theorem victimInfo_complete_iff (v : VictimInfoAccept) :
    v.complete = true ↔ v.informDecision = true ∧ v.provideReasonedCopy = true ∧
      v.informRemedy = true := by
  simp [VictimInfoAccept.complete, Bool.and_eq_true, and_assoc]

/-- Art. 16(1) as corrected by R(01): without point (b) (the copy of the reasoned decision),
    or any other single point, the information is incomplete. -/
theorem victimInfo_incomplete_without_one_point :
    ({ informDecision := true, provideReasonedCopy := false, informRemedy := true } :
      VictimInfoAccept).complete = false ∧
    ({ informDecision := false, provideReasonedCopy := true, informRemedy := true } :
      VictimInfoAccept).complete = false ∧
    ({ informDecision := true, provideReasonedCopy := true, informRemedy := false } :
      VictimInfoAccept).complete = false := by
  decide

/-- Art. 17(2): the day number of the remedy deadline. -/
def remedyDeadline (receipt : Date) : Nat := (Period.days remedyDays).lastDay receipt

/-- Art. 17(2): the remedy deadline is exactly 15 days after receipt of the reasoned
    decision. -/
theorem remedyDeadline_eq (r : Date) : remedyDeadline r = r.toDays + remedyDays := rfl

/-- Art. 17(2): where the investigation is completed and the person charged or indicted, the
    remedy has suspensive effect (without affecting provisional measures to prevent
    absconding or preserve evidence). -/
def suspensiveEffect (chargedOrIndicted remedySought : Bool) : Bool :=
  chargedOrIndicted && remedySought

/-- Art. 17(2), fourth subparagraph: where the decision to accept is overturned, the criminal
    proceedings revert to the requesting authority. -/
def revertsToRequesting (overturned : Bool) : Bool := overturned

/-- Art. 18: the authorities may request the assistance of Eurojust or the European Judicial
    Network at any stage of the procedure. -/
def mayRequestEurojustEJN (assistanceRequested : Bool) : Bool := assistanceRequested

/-! ## Arts. 19 to 24: costs, central authorities, effects, communication -/

/-- Art. 19(1): each Member State bears its own costs of the transfer. -/
def bearsOwnCosts : Bool := true

/-- Art. 19(2): a proposal to share large or exceptional translation costs of the case file is
    possible only where those costs are large or exceptional. -/
def mayProposeCostSharing (largeOrExceptionalCosts : Bool) : Bool := largeOrExceptionalCosts

/-- Art. 20: a Member State may designate one or more central authorities for the
    administrative transmission and receipt of requests. -/
def hasCentralAuthority (designated : Bool) : Bool := designated

/-- Art. 21(1): upon the reasoned decision to accept (or the final decision on a legal remedy),
    the proceedings in the requesting State are suspended or discontinued, unless the case
    reverts to it. -/
def suspendedOrDiscontinued (accepted remedyReverts : Bool) : Bool :=
  accepted && !remedyReverts

/-- Art. 21(5) and (6): the requesting authority may continue or reopen the proceedings where
    the requested authority discontinues them, unless that decision definitively bars further
    prosecution after a determination on the merits. -/
def mayReopen (requestedDiscontinued definitiveBar : Bool) : Bool :=
  requestedDiscontinued && !definitiveBar

/-- Art. 22(1): the transferred criminal proceedings are governed by the national law of the
    requested State. -/
def governingLawIsRequestedState : Bool := true

/-- Art. 22(1): the proceedings are governed by the requested State's law. -/
theorem governing_law : governingLawIsRequestedState = true := rfl

/-- Art. 22(5): evidence transferred by the requesting authority is not denied admission in the
    requested State only on the ground that it was gathered in another Member State. -/
def foreignOriginNotADenialGround : Bool := true

/-- Art. 22(5): foreign origin is never, by itself, a ground for denying admission. -/
theorem evidence_origin_not_a_ground : foreignOriginNotADenialGround = true := rfl

/-- Art. 22(8): the maximum sentence the requested State may impose. Where jurisdiction is
    exclusively based on Art. 3, the sentence may not be more severe than the maximum under
    the requesting State's law; otherwise the requested State's own maximum applies. -/
def effectiveMaxPenalty (requestedDomesticMax requestingMax : Nat) (art3Exclusive : Bool) :
    Nat :=
  if art3Exclusive then min requestedDomesticMax requestingMax else requestedDomesticMax

/-- Art. 22(8): the effective maximum never exceeds the requested State's domestic maximum. -/
theorem effectiveMaxPenalty_le_domestic (d r : Nat) (b : Bool) :
    effectiveMaxPenalty d r b ≤ d := by
  unfold effectiveMaxPenalty
  split
  · exact Nat.min_le_left _ _
  · exact Nat.le_refl _

/-- Art. 22(8), last sentence: where jurisdiction is exclusively based on Art. 3, the
    effective maximum is capped at the requesting State's maximum. -/
theorem effectiveMaxPenalty_le_requesting (d r : Nat) :
    effectiveMaxPenalty d r true ≤ r := by
  show min d r ≤ r
  exact Nat.min_le_right _ _

/-- Art. 22(8), second sentence: where the offence was committed on the territory of the
    requesting State, the requested authority may take the requesting State's maximum into
    account where that would be to the benefit of the accused person. -/
def mayConsiderRequestingMax (offenceInRequestingState beneficialToAccused : Bool) : Bool :=
  offenceInRequestingState && beneficialToAccused

/-- Art. 23: the requested authority provides the requesting authority with information on the
    discontinuation or final decision and forwards a copy of the final written decision. -/
def informsOutcome (discontinuationOrFinalDecision : Bool) : Bool :=
  discontinuationOrFinalDecision

/-- Art. 24 and Art. 36, third paragraph: Art. 24 (communication through the decentralised IT
    system) applies from the first day of the month following the period of two years from the
    entry into force of the Art. 25(1) implementing acts. -/
def art24AppliesFrom (implementingActInForce : Date) : Date :=
  let m := implementingActInForce.addMonths 24
  (⟨m.year, m.month, 1⟩ : Date).addMonths 1

/-- Art. 36, third paragraph, worked: implementing acts in force on 8 January 2027, so
    Art. 24 applies from 1 February 2029. -/
theorem art24AppliesFrom_2027 : art24AppliesFrom ⟨2027, 1, 8⟩ = ⟨2029, 2, 1⟩ := by decide

/-! ## Arts. 25 to 36: implementation, statistics, delegation, notifications, final provisions -/

/-- Art. 28(6): the Art. 28(2) statistics are collected through the decentralised IT system
    within two years from the entry into force of the Art. 25(1) implementing acts. -/
def statisticsThroughItSystemBy (implementingActInForce : Date) : Date :=
  implementingActInForce.addMonths 24

/-- Art. 30(6): the scrutiny period of two months. -/
def scrutinyMonths : Nat := 2

/-- Art. 30(6): the scrutiny period may be extended by two months at the initiative of the
    European Parliament or of the Council. -/
def scrutinyExtensionMonths : Nat := 2

/-- Art. 30(6): the longest scrutiny period, four months. -/
def totalScrutinyMonths : Nat := scrutinyMonths + scrutinyExtensionMonths

/-- Art. 30(6): four months in total with the extension. -/
theorem scrutiny_total : totalScrutinyMonths = 4 := by decide

/-- Art. 30(6): the end of the scrutiny period after notification of a delegated act, with or
    without the two-month extension. -/
def scrutinyEnd (notification : Date) (extended : Bool) : Date :=
  notification.addMonths (if extended then totalScrutinyMonths else scrutinyMonths)

/-- Art. 33(3): a new bilateral or multilateral agreement is notified within three months of
    its signing. -/
def newAgreementNotificationDeadline (signing : Date) : Date := signing.addMonths 3

/-- Art. 35, first paragraph: requests received before 1 February 2027 remain governed by the
    existing instruments relating to the transfer of criminal proceedings. -/
def governedByExistingInstruments (received : Date) : Bool := received < applicationDate

end EuLaw.CriminalProcedure.TransferOfProceedings
