import EuLawLean.Copyright.InfoSoc
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive (EU) 2019/789: online transmissions of broadcasters and retransmissions

Directive (EU) 2019/789 of the European Parliament and of the Council of 17 April 2019 laying
down rules on the exercise of copyright and related rights applicable to certain online
transmissions of broadcasting organisations and retransmissions of television and radio
programmes, and amending Council Directive 93/83/EEC (OJ L 130, 17.5.2019, p. 82), ELI
<http://data.europa.eu/eli/dir/2019/789/oj>. Version used: the base act, CELEX 32019L0789
(14 articles, none deleted). CELLAR records no amending act. Art. 9 (the amended definition of
cable retransmission in Art. 1(3) of Directive 93/83/EEC) is modelled in
`EuLaw.Copyright.InfoSoc` (`Retransmission.isCableRetransmission`) and reused here.

Reused modules: `InfoSoc` (Member States, the cable retransmission of 93/83, the claim period
and the mediation rule of Art. 11 of 93/83), `OfficialJournal.entryIntoForce` (Art. 13).

## Checked figures and rules

* Art. 2: ancillary online service (point (1)); retransmission (point (2)): simultaneous,
  unaltered and unabridged, for reception by the public, of an initial transmission from another
  Member State by wire or over the air including by satellite but not online, other than a cable
  retransmission under 93/83, by a party other than the initial broadcaster however it obtains
  the signals (point (2)(a)), and in a managed environment if over an internet access service
  (point (2)(b)); managed environment (point (3)); direct injection (point (4)).
* Art. 3(1): country of origin for the ancillary online service: radio programmes, and TV
  programmes that are news and current affairs or fully financed own productions; the TV limb
  does not apply to broadcasts of sports events and the works included in them (second
  subparagraph). The acts are deemed to occur solely in the Member State of the principal
  establishment. Art. 3(2): remuneration takes into account the features of the service
  (duration of online availability), the audience and the language versions; a share of the
  broadcaster's revenues remains possible. Art. 3(3): contractual limits consistent with Union
  law remain possible.
* Art. 4(1): retransmission rights of rightholders other than broadcasters only through a
  collective management organisation (CMO). Art. 4(2): an outsider is represented by the CMO
  managing the category; if several, the Member State where the operator seeks to clear the
  rights decides which (unlike Art. 9(2) of 93/83, where the rightholder chooses). Art. 4(3):
  same rights and obligations, claim period of at least three years from the retransmission.
* Art. 5: Art. 4 does not apply to a broadcaster's rights in its own transmission, its own or
  transferred to it; good faith negotiations between broadcasters and operators.
* Art. 6: mediators under Art. 11 of 93/83 where no agreement is concluded between a CMO and an
  operator, or between an operator and a broadcaster.
* Art. 7: option to apply Arts. 4 to 6 (and Chapter III of 93/83) where initial transmission and
  retransmission both take place in the territory of the Member State.
* Art. 8(1): direct injection: broadcaster and signal distributor participate in a single act of
  communication to the public and must each obtain authorisation, if the broadcaster does not
  itself transmit the signals simultaneously to the public. Art. 8(2): option to apply Arts. 4
  to 6 to the distributor's authorisation when it transmits by the means of Art. 1(3) of 93/83
  or Art. 2(2).
* Art. 10: Commission review by 7 June 2025. Art. 11: transitional rules, 7 June 2023 for
  agreements under Art. 3 and 7 June 2025 for authorisations under Art. 8, both for agreements
  in force on 7 June 2021 that expire after that date. Art. 12: transposition by 7 June 2021.
  Art. 13: entry into force on the twentieth day following publication on 17 May 2019, that is
  6 June 2019. Art. 14: addressed to the Member States.

## Assumptions

* Evaluative findings (news and current affairs, fully financed own production, sports event,
  secure environment, good faith, appropriate remuneration) are Boolean inputs.
* Art. 3(1): the country of origin applies only to acts "in the provision of" an ancillary
  online service; an online service that is not one (for example, a service offering only
  material unrelated to broadcasts) is outside Art. 3, and the location of the act is then not
  deemed; it is returned as the country of reception, the territorial reading of Art. 3 of
  2001/29 (C-607/11 ITV v TVCatchup for the act of communication itself).
* Art. 4(3): the claim period is a national number of months, counted with `Date.addMonths`.
* Art. 11: an agreement "in force on 7 June 2021" was concluded on or before that date and had
  not expired before it. Agreements concluded after it are subject to the transposed rules from
  conclusion. "Expire after that date" is read as strictly after the switch date.
* Member States are ISO codes, as in `InfoSoc.memberStates`; the EEA extension is not modelled.

Art. 1 (subject matter) is modelled as the three objects of the Directive. Not modelled: the
exact content of national transpositions and of the options of Arts. 7 and 8(2), taken as parameters.
-/

namespace EuLaw.Copyright.OnlineBroadcasting

open EuLaw.Time
open EuLaw.Copyright.InfoSoc (Country isMemberState)

/-! ## Dates (Arts. 10 to 13) -/

/-- Art. 13: publication in the Official Journal, OJ L 130, 17.5.2019. -/
def published : Date := ⟨2019, 5, 17⟩

/-- Art. 13: entry into force on the twentieth day following publication. -/
def inForce : Date := ⟨2019, 6, 6⟩

/-- Art. 13: the twentieth day following 17 May 2019 is 6 June 2019. -/
theorem inForce_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = inForce := by
  decide

/-- Art. 12(1): transposition deadline; also the reference date of Art. 11 for agreements and
    authorisations "in force on 7 June 2021". -/
def transposition : Date := ⟨2021, 6, 7⟩

/-- Art. 11(1): existing agreements become subject to Art. 3 from 7 June 2023. -/
def ancillarySwitch : Date := ⟨2023, 6, 7⟩

/-- Art. 11(2): existing authorisations become subject to Art. 8 from 7 June 2025. -/
def directInjectionSwitch : Date := ⟨2025, 6, 7⟩

/-- Art. 10(1): the Commission carries out a review and presents a report to the European
    Parliament, the Council and the European Economic and Social Committee by 7 June 2025;
    Art. 10(2): Member States provide the Commission with the information it needs. -/
def reviewDue : Date := ⟨2025, 6, 7⟩

/-- Art. 10(1): whether the review report was presented in time. -/
def reviewInTime (presented : Date) : Bool := decide (presented ≤ reviewDue)

/-- Art. 14: the act is addressed to the Member States. -/
def art14Addressees : List String := ["Member States"]

/-- Arts. 11 and 12: the dates are in order: entry into force, transposition, switch for
    ancillary online services, switch for direct injection and review. -/
theorem dates_in_order :
    inForce < transposition ∧ transposition < ancillarySwitch ∧
      ancillarySwitch < directInjectionSwitch ∧ directInjectionSwitch = reviewDue := by
  decide

/-! ## Ancillary online services and country of origin (Arts. 2(1) and 3) -/

/-- An online service of a broadcasting organisation (Art. 2, point (1)). -/
structure OnlineService where
  /-- Provided to the public by or under the control and responsibility of a broadcaster. -/
  byOrUnderControlOfBroadcaster : Bool
  /-- It offers the broadcaster's TV or radio programmes simultaneously with or for a defined
      period after their broadcast (simulcast, catch-up). -/
  programmesSimultaneousOrDefinedPeriod : Bool
  /-- Any other material it offers is ancillary to such broadcast (previews, extensions,
      supplements, reviews). -/
  otherMaterialAncillary : Bool
  deriving DecidableEq, Repr

/-- Art. 2, point (1): an ancillary online service. -/
def OnlineService.isAncillary (s : OnlineService) : Bool :=
  s.byOrUnderControlOfBroadcaster && s.programmesSimultaneousOrDefinedPeriod &&
    s.otherMaterialAncillary

/-- The medium of a programme. -/
inductive Medium where
  | radio
  | television
  deriving DecidableEq, Repr

/-- A programme made available in an ancillary online service. -/
structure Programme where
  medium : Medium
  /-- A news or current affairs programme (Art. 3(1)(b)(i)). -/
  newsOrCurrentAffairs : Bool := false
  /-- A production fully financed by the broadcaster itself (Art. 3(1)(b)(ii)). -/
  fullyFinancedOwnProduction : Bool := false
  /-- A broadcast of a sports event, or a work included in it (Art. 3(1), second
      subparagraph). -/
  sportsEvent : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(1): the programme falls under the country of origin principle: radio programmes
    (point (a)), and TV programmes that are news and current affairs or fully financed own
    productions (point (b)), point (b) not applying to sports events. -/
def Programme.countryOfOrigin (p : Programme) : Bool :=
  match p.medium with
  | .radio => true
  | .television => (p.newsOrCurrentAffairs || p.fullyFinancedOwnProduction) && !p.sportsEvent

/-- Art. 3(1): the Member State where the acts of communication, making available and the
    reproductions necessary for the ancillary online service are deemed to occur. Under the
    principle it is the broadcaster's principal establishment, whatever the country of
    reception; otherwise the acts occur where the public receives them. -/
def actLocation (s : OnlineService) (p : Programme) (principalEstablishment reception : Country) :
    Country :=
  if s.isAncillary && p.countryOfOrigin then principalEstablishment else reception

/-- Art. 3(1)(a): every radio programme of an ancillary online service is covered, sports
    included (the second subparagraph only concerns point (b)). -/
theorem radio_always_covered (p : Programme) (h : p.medium = .radio) : p.countryOfOrigin := by
  simp [Programme.countryOfOrigin, h]

/-- Art. 3(1), second subparagraph: a televised sports event is never covered, even if fully
    financed by the broadcaster. -/
theorem tv_sports_excluded (p : Programme) (hm : p.medium = .television) (hs : p.sportsEvent) :
    p.countryOfOrigin = false := by
  simp [Programme.countryOfOrigin, hm, hs]

/-- Art. 3(1): an entertainment TV programme bought in from a third party (neither news nor an
    own production) is not covered. -/
theorem tv_acquired_not_covered (p : Programme) (hm : p.medium = .television)
    (hn : p.newsOrCurrentAffairs = false) (hf : p.fullyFinancedOwnProduction = false) :
    p.countryOfOrigin = false := by
  simp [Programme.countryOfOrigin, hm, hn, hf]

/-- Art. 3(1): under the principle the location does not depend on the country of reception:
    one licence for the Member State of establishment covers the whole Union. -/
theorem location_independent_of_reception (s : OnlineService) (p : Programme)
    (e r₁ r₂ : Country) (hs : s.isAncillary) (hp : p.countryOfOrigin) :
    actLocation s p e r₁ = actLocation s p e r₂ := by
  simp [actLocation, hs, hp]

/-- Art. 3(1): the Member States in which rights must be cleared for a service received in
    `receptionStates`: only the principal establishment under the principle, otherwise each
    country of reception. -/
def statesToClear (s : OnlineService) (p : Programme) (principalEstablishment : Country)
    (receptionStates : List Country) : List Country :=
  if s.isAncillary && p.countryOfOrigin then [principalEstablishment] else receptionStates

/-- Art. 3(1): under the principle a single Member State has to be cleared. -/
theorem single_clearance (s : OnlineService) (p : Programme) (e : Country) (rs : List Country)
    (hs : s.isAncillary) (hp : p.countryOfOrigin) : (statesToClear s p e rs).length = 1 := by
  simp [statesToClear, hs, hp]

/-- Art. 3(2): what the parties took into account in setting the remuneration for rights
    subject to the country of origin principle. -/
structure RemunerationBasis where
  /-- Features of the service, including the duration of online availability. -/
  featuresAndDuration : Bool
  /-- The audience, including in Member States other than that of establishment. -/
  audience : Bool
  /-- The language versions provided. -/
  languageVersions : Bool
  /-- Calculated as a share of the broadcaster's revenues (Art. 3(2), second sentence). -/
  revenueShare : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(2): the remuneration takes into account all aspects of the service listed in the
    first sentence; a revenue-based calculation is not excluded but does not replace them. -/
def RemunerationBasis.compliant (b : RemunerationBasis) : Bool :=
  b.featuresAndDuration && b.audience && b.languageVersions

/-- Art. 3(2), second sentence: choosing a revenue share does not make a basis non-compliant. -/
theorem revenue_share_allowed (b : RemunerationBasis) :
    ({ b with revenueShare := true } : RemunerationBasis).compliant = b.compliant := rfl

/-- Art. 3(3): the parties may still agree, consistently with Union law, to limit the
    exploitation of the rights (for example to some territories). With a limit the service may
    be offered only where agreed; without one, in the whole Union. -/
def mayOfferIn (agreedTerritories : Option (List Country)) (c : Country) : Bool :=
  match agreedTerritories with
  | none => isMemberState c
  | some ts => isMemberState c && ts.contains c

/-! ## Retransmissions (Arts. 2(2), 2(3), 4 to 7) -/

/-- How the initial transmission reached the public (Art. 2, point (2)). -/
inductive InitialMeans where
  | wire
  | overTheAir
  | satellite
  | online
  deriving DecidableEq, Repr

/-- The environment of a retransmission service over an internet access service (Art. 2,
    point (3)). -/
structure Environment where
  /-- The operator provides a secure retransmission. -/
  secure : Bool
  /-- Only to authorised users. -/
  authorisedUsersOnly : Bool
  deriving DecidableEq, Repr

/-- Art. 2, point (3): a managed environment. -/
def Environment.managed (e : Environment) : Bool := e.secure && e.authorisedUsersOnly

/-- A candidate retransmission service (Art. 2, point (2)). -/
structure RetransmissionService where
  simultaneous : Bool
  unalteredUnabridged : Bool
  forPublic : Bool
  /-- Means of the initial transmission. -/
  initialMeans : InitialMeans
  initialFrom : Country
  retransmittedIn : Country
  /-- A cable retransmission within Art. 1(3) of 93/83 (cable or microwave), governed by that
      Directive instead (`InfoSoc.Retransmission.isCableRetransmission`). -/
  cableRetransmission93 : Bool
  /-- Carried out by the broadcaster that made the initial transmission, or under its control
      and responsibility. -/
  byInitialBroadcaster : Bool
  /-- Carried out over an internet access service (Regulation 2015/2120), that is over the
      open internet. -/
  overInternetAccess : Bool
  /-- The environment, relevant only over an internet access service. -/
  environment : Environment := ⟨false, false⟩
  deriving DecidableEq, Repr

/-- Art. 2, point (2), every condition except that the initial transmission comes from another
    Member State. How the operator obtains the signals does not matter (point (2)(a)), so it is
    not an input. -/
def RetransmissionService.qualifiesExceptBorder (r : RetransmissionService) : Bool :=
  r.simultaneous && r.unalteredUnabridged && r.forPublic &&
    r.initialMeans != .online &&
    isMemberState r.initialFrom &&
    !r.cableRetransmission93 &&
    !r.byInitialBroadcaster &&
    (!r.overInternetAccess || r.environment.managed)

/-- Art. 2, point (2): a retransmission, of an initial transmission from another Member State. -/
def RetransmissionService.isRetransmission (r : RetransmissionService) : Bool :=
  r.qualifiesExceptBorder && isMemberState r.retransmittedIn && r.initialFrom != r.retransmittedIn

/-- Art. 2, point (2): retransmitting a programme first transmitted only online is never a
    retransmission. -/
theorem online_origin_excluded (r : RetransmissionService) (h : r.initialMeans = .online) :
    r.isRetransmission = false := by
  simp [RetransmissionService.isRetransmission, RetransmissionService.qualifiesExceptBorder, h]

/-- Art. 2, point (2)(b): an open over-the-top service on the internet, outside a managed
    environment, is not a retransmission. -/
theorem open_internet_excluded (r : RetransmissionService) (hi : r.overInternetAccess)
    (he : r.environment.managed = false) : r.isRetransmission = false := by
  simp [RetransmissionService.isRetransmission, RetransmissionService.qualifiesExceptBorder, hi, he]

/-- Art. 2, point (2) and Art. 9: a cable retransmission stays under 93/83; the two regimes do
    not overlap. -/
theorem cable_under_93_83 (r : RetransmissionService) (h : r.cableRetransmission93) :
    r.isRetransmission = false := by
  simp [RetransmissionService.isRetransmission, RetransmissionService.qualifiesExceptBorder, h]

/-- Art. 9: the definition of cable retransmission used by `cableRetransmission93`, Art. 1(3)
    of 93/83 as replaced by Art. 9, is `InfoSoc.Retransmission.isCableRetransmission`, which
    has no input on how the operator obtains the signals. -/
def cableRetransmissionDefinition : EuLaw.Copyright.InfoSoc.Retransmission → Bool :=
  EuLaw.Copyright.InfoSoc.Retransmission.isCableRetransmission

/-- Art. 7: with the domestic option, a retransmission within one Member State (initial
    transmission and retransmission in the same territory) is treated like a cross-border one
    for Arts. 4 to 6. Returns whether Arts. 4 to 6 apply. -/
def arts4to6Apply (r : RetransmissionService) (domesticOption : Bool) : Bool :=
  r.isRetransmission ||
    (domesticOption && r.initialFrom == r.retransmittedIn && r.qualifiesExceptBorder)

/-- Art. 7: without the option, a purely domestic retransmission is outside Arts. 4 to 6. -/
theorem domestic_needs_option (r : RetransmissionService) (h : r.initialFrom = r.retransmittedIn) :
    arts4to6Apply r false = false := by
  simp [arts4to6Apply, RetransmissionService.isRetransmission, h]

/-- A rightholder in the programmes retransmitted (Arts. 4 and 5). -/
structure Rightholder where
  /-- A broadcasting organisation exercising rights in its own transmission, whether its own
      rights or rights transferred to it (Art. 5(1)). -/
  broadcasterOwnTransmission : Bool
  /-- The CMO to which management was transferred, if any. -/
  memberOf : Option String
  deriving DecidableEq, Repr

/-- Arts. 4(1) and 5(1): only a broadcaster for its own transmission may grant or refuse
    authorisation individually; all others only through a CMO. -/
def mayExerciseIndividually (h : Rightholder) : Bool := h.broadcasterOwnTransmission

/-- Art. 4(2): the CMO exercising the rightholder's retransmission right. `managing` lists the
    CMOs managing rights of that category in the Member State where the operator seeks to clear
    the rights; `stateDesignation` is that Member State's choice when there are several. -/
def mandatedCMO (h : Rightholder) (managing : List String) (stateDesignation : Option String) :
    Option String :=
  if h.broadcasterOwnTransmission then none
  else match h.memberOf with
    | some s => some s
    | none =>
      match managing with
      | [] => none
      | [s] => some s
      | _ :: _ :: _ =>
        match stateDesignation with
        | some c => if managing.contains c then some c else none
        | none => none

/-- Art. 4(2): with a single CMO managing the category, an outsider is represented by it. -/
theorem deemed_mandate (h : Rightholder) (s : String) (hb : h.broadcasterOwnTransmission = false)
    (hm : h.memberOf = none) (d : Option String) : mandatedCMO h [s] d = some s := by
  simp [mandatedCMO, hb, hm]

/-- Art. 5(1): Art. 4 does not apply to a broadcaster's own transmission. -/
theorem broadcaster_outside_art4 (h : Rightholder) (hb : h.broadcasterOwnTransmission)
    (managing : List String) (d : Option String) :
    mandatedCMO h managing d = none ∧ mayExerciseIndividually h := by
  simp [mandatedCMO, mayExerciseIndividually, hb]

/-- Art. 4(2) compared with Art. 9(2) of 93/83: with two CMOs, the outsider's own choice
    decides under 93/83 for cable, but the Member State's designation decides under 2019/789. -/
theorem choice_differs_from_cable :
    let h : Rightholder := ⟨false, none⟩
    let hc : EuLaw.Copyright.InfoSoc.CableRightholder :=
      { broadcasterOwnTransmission := false, memberOf := none, choice := some "B" }
    mandatedCMO h ["A", "B"] (some "A") = some "A" ∧
      EuLaw.Copyright.InfoSoc.mandatedSociety hc ["A", "B"] = some "B" := by
  decide

/-- Art. 4(3): the national period for an outsider to claim is at least three years from the
    date of the retransmission (in months). -/
def claimPeriodValid (months : Nat) : Bool := months ≥ 36

/-- Art. 4(3) uses the same minimum as Art. 9(2) of 93/83 for cable. -/
theorem claimPeriod_same_as_cable (m : Nat) :
    claimPeriodValid m = EuLaw.Copyright.InfoSoc.claimPeriodValid m := rfl

/-- Art. 4(3): last day for an outsider to claim, given the national period in months. -/
def claimDeadline (retransmission : Date) (months : Nat) : Date :=
  retransmission.addMonths months

/-- Art. 4(3): a claim made on the day of the retransmission is always in time. -/
theorem claim_on_retransmission_day (d : Date) (hd : d.Valid) (m : Nat) :
    d ≤ claimDeadline d m :=
  Date.toDays_le_addMonths hd m

/-- Art. 5(2): negotiations between a broadcaster and an operator of a retransmission service
    on the authorisation of a retransmission are conducted in good faith. -/
def negotiationLawful (goodFaith : Bool) : Bool := goodFaith

/-! ## Mediation (Art. 6) -/

/-- The parties to a failed negotiation on the authorisation of a retransmission. -/
inductive Parties where
  /-- A CMO and an operator of a retransmission service. -/
  | cmoAndOperator
  /-- An operator of a retransmission service and a broadcasting organisation. -/
  | operatorAndBroadcaster
  deriving DecidableEq, Repr

/-- Art. 6: either party may call upon mediators as provided for in Art. 11 of 93/83 where no
    agreement is concluded, whichever pair of parties is negotiating. -/
def mediationAvailable (_ : Parties) (agreementConcluded : Bool) : Bool := !agreementConcluded

/-- Art. 6 with Art. 11(3) of 93/83: the mediator's proposal is deemed accepted by all parties
    if none opposes it within three months of its service. -/
def proposalAccepted (served : Date) (oppositions : List Date) (today : Date) : Bool :=
  EuLaw.Copyright.InfoSoc.proposalAccepted served oppositions today

/-- Art. 6: mediation is available to both pairs of parties on the same terms. -/
theorem mediation_symmetric (b : Bool) :
    mediationAvailable .cmoAndOperator b = mediationAvailable .operatorAndBroadcaster b := rfl

/-! ## Direct injection (Arts. 2(4) and 8) -/

/-- A transmission chain from a broadcaster to a signal distributor (Art. 2, point (4), and
    Art. 8(1)). -/
structure Injection where
  /-- The broadcaster transmits its programme-carrying signals to an organisation other than a
      broadcasting organisation. -/
  toNonBroadcaster : Bool
  /-- The signals are not accessible to the public during that transmission. -/
  notAccessibleToPublic : Bool
  /-- The broadcaster simultaneously transmits the signals directly to the public itself. -/
  broadcasterAlsoTransmitsDirectly : Bool
  /-- The signal distributor transmits the signals to the public. -/
  distributorTransmitsToPublic : Bool
  /-- The distributor uses cable or microwave (Art. 1(3) of 93/83) or the means of Art. 2,
      point (2) of this Directive (Art. 8(2)). -/
  retransmissionMeans : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2, point (4): direct injection. -/
def Injection.isDirectInjection (i : Injection) : Bool :=
  i.toNonBroadcaster && i.notAccessibleToPublic

/-- Art. 8(1): the broadcaster and the signal distributor participate in a single act of
    communication to the public. -/
def Injection.singleAct (i : Injection) : Bool :=
  i.isDirectInjection && !i.broadcasterAlsoTransmitsDirectly && i.distributorTransmitsToPublic

/-- Who needs an authorisation from the rightholders in a direct injection chain. -/
inductive Participant where
  | broadcaster
  | signalDistributor
  deriving DecidableEq, Repr

/-- Art. 8(1): in a single act both participants must obtain authorisation from the
    rightholders for their participation. Outside Art. 8 the broadcaster's own broadcast and the
    distributor's act are assessed separately (the distributor's act may be a retransmission);
    `none` means Art. 8 does not settle it. -/
def needsAuthorisation (i : Injection) (_ : Participant) : Option Bool :=
  if i.singleAct then some true else none

/-- Art. 8(1): a single act binds both participants. -/
theorem both_authorise (i : Injection) (h : i.singleAct) :
    needsAuthorisation i .broadcaster = some true ∧
      needsAuthorisation i .signalDistributor = some true := by
  simp [needsAuthorisation, h]

/-- Art. 8(1): if the broadcaster also transmits the signals directly to the public, the chain
    is not a single act under Art. 8: the distributor's act is then a separate one, possibly a
    retransmission. -/
theorem simulcast_not_single (i : Injection) (h : i.broadcasterAlsoTransmitsDirectly) :
    i.singleAct = false := by
  simp [Injection.singleAct, h]

/-- Art. 8(2): with the national option, Arts. 4 to 6 (mandatory collective management, the
    broadcaster's carve-out and mediation) apply mutatis mutandis to the authorisation given to
    the signal distributor when it transmits by retransmission means. -/
def collectiveManagementForDistributor (i : Injection) (nationalOption : Bool) : Bool :=
  nationalOption && i.singleAct && i.retransmissionMeans

/-! ## Transitional provisions (Art. 11) -/

/-- Art. 11: whether an agreement concluded on `concluded` and expiring on `expiry` is subject
    to the new rule on `onDate`, where `switch` is 7 June 2023 (Art. 11(1), Art. 3) or
    7 June 2025 (Art. 11(2), Art. 8). An agreement in force on 7 June 2021 becomes subject to the
    rule from the switch date if it expires after it; an agreement concluded after
    7 June 2021 is subject to it from its conclusion. -/
def subjectToNewRule (switch concluded expiry onDate : Date) : Bool :=
  if transposition < concluded then decide (concluded ≤ onDate)
  else decide (transposition ≤ expiry) && decide (switch < expiry) && decide (switch ≤ onDate)
    && decide (onDate ≤ expiry)

/-- Art. 11(1): agreements on rights relevant to ancillary online services. -/
def art3Applies (concluded expiry onDate : Date) : Bool :=
  subjectToNewRule ancillarySwitch concluded expiry onDate

/-- Art. 11(2): authorisations for acts of communication to the public under Art. 8. -/
def art8Applies (concluded expiry onDate : Date) : Bool :=
  subjectToNewRule directInjectionSwitch concluded expiry onDate

/-- Art. 11(1): an existing agreement is not affected before the switch date. -/
theorem existing_untouched_before_switch (concluded expiry onDate : Date)
    (hc : ¬ transposition < concluded) (h : onDate < ancillarySwitch) :
    art3Applies concluded expiry onDate = false := by
  have : ¬ ancillarySwitch ≤ onDate := fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h')
  simp [art3Applies, subjectToNewRule, hc, this]

/-- Art. 11(1): an existing agreement that expires on or before the switch date is never
    subject to Art. 3. -/
theorem expiring_before_switch_exempt (concluded expiry onDate : Date)
    (hc : ¬ transposition < concluded) (he : expiry ≤ ancillarySwitch) :
    art3Applies concluded expiry onDate = false := by
  have : ¬ ancillarySwitch < expiry := fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h' he)
  simp [art3Applies, subjectToNewRule, hc, this]

/-! ## Subject matter (Art. 1) -/

/-- Art. 1: the three objects of the Directive, which aims to enhance cross-border access to
    more television and radio programmes by facilitating rights clearance. -/
inductive Object where
  /-- Online services ancillary to the broadcast of certain types of programmes (Art. 3). -/
  | ancillaryOnlineServices
  /-- Retransmission of television and radio programmes (Arts. 4 to 7). -/
  | retransmission
  /-- Transmission through direct injection (Art. 8). -/
  | directInjection
  deriving DecidableEq, Repr

/-- Art. 1: the operative articles that carry out each object. -/
def Object.articles : Object → List Nat
  | .ancillaryOnlineServices => [3]
  | .retransmission => [4, 5, 6, 7]
  | .directInjection => [8]

/-- Art. 1: the rules on rights clearance are Arts. 3 to 8, each serving exactly one object. -/
theorem objects_cover_arts3to8 :
    (Object.articles .ancillaryOnlineServices ++ Object.articles .retransmission ++
      Object.articles .directInjection) = [3, 4, 5, 6, 7, 8] := rfl


end EuLaw.Copyright.OnlineBroadcasting
