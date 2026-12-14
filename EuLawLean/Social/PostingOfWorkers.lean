import EuLawLean.Social.SocialSecurity

/-!
# Posting of workers: Directive 96/71/EC as amended by Directive (EU) 2018/957

## Legal status at 11 December 2026

Directive 96/71/EC of the European Parliament and of the Council of 16 December 1996 concerning
the posting of workers in the framework of the provision of services, OJ L 18, 21.1.1997, p. 1,
ELI <http://data.europa.eu/eli/dir/1996/71/oj>.

Modelled from the latest consolidated text served by CELLAR, `01996L0071-20200730` (retrieved
on 11 December 2026), which incorporates Directive (EU) 2018/957 of 28 June 2018 (OJ L 173,
9.7.2018, p. 16, ELI <http://data.europa.eu/eli/dir/2018/957/oj>, with its corrigendum, OJ L 91,
29.3.2019, p. 77). Also read from CELLAR: the original text of Directive 2018/957 (`32018L0957`)
for its Arts. 3 and 4 (transposition, application, road transport, entry into force), and
Directive (EU) 2020/1057 of 15 July 2020 (`32020L1057`, OJ L 249, 31.7.2020, p. 49), whose
Art. 1 lays down the specific rules for posting drivers in the road transport sector and whose
Art. 9(1) fixes their application from 2 February 2022. Directive 2020/1057 does not amend the
text of Directive 96/71, which is why the consolidated version stays at 30 July 2020.

## As modelled

* Art. 1(1) and (3): undertakings established in a Member State that, in the framework of the
  transnational provision of services, post workers under a service contract (point (a)), to an
  establishment or group undertaking (point (b)), or hire them out as a temporary employment
  undertaking or placement agency (point (c)), with an employment relationship during the
  posting. Art. 1(3), second subparagraph: a worker hired out under point (c) and sent on by the
  user undertaking to another Member State is deemed posted by the agency. Art. 1(2): merchant
  navy seagoing personnel excluded. Art. 1(4): no more favourable treatment for undertakings of
  non-member States.
* Art. 2: a posted worker works for a limited period in a Member State other than the one where
  he normally works; the definition of worker is that of the host State.
* Art. 3(1): the matters (a) to (i) of the host State, remuneration (no longer only minimum
  rates of pay) and the limit of point (i) to journeys from the regular place of work in the
  host State. Art. 3(1a): after 12 months, or 18 on a motivated notification, all applicable
  terms of the host State except the procedures on conclusion and termination of the contract
  and supplementary occupational pension schemes; replacement workers performing the same task
  at the same place cumulate their durations. Art. 3(1b): terms of host temporary agency
  workers under Art. 5 of Directive 2008/104/EC.
* Art. 3(2) to (6): the eight-day exception for initial assembly or first installation (not for
  the building work of the Annex), the optional one-month exception from remuneration by law or
  by collective agreement, the optional exception for non-significant work, and the length of
  the posting counting the previous periods for which the post was filled.
* Art. 3(7): more favourable terms; allowances specific to the posting count as remuneration
  unless paid in reimbursement of expenditure, and where the applicable terms do not determine
  which part is which the whole allowance is deemed reimbursement.
* Art. 3(8): the collective agreements and arbitration awards that count.
* Art. 6: jurisdiction of the courts of the host State. Arts. 7 and 8: the 1999 and 2001 dates.
* Arts. 3 and 4 of Directive 2018/957: transposition and application from 30 July 2020, the
  original wording until then, application to road transport from 2 February 2022 (the date of
  application of Directive 2020/1057, recital 43 and Art. 9(1) of that Directive), entry into
  force on 29 July 2018.
* Art. 1(3) to (8) of Directive 2020/1057: drivers are not posted for bilateral operations,
  transit and the bilateral road leg of combined transport; cabotage is posting; for
  international carriage the posting ends when the driver leaves the host State and is not
  cumulated for the purpose of Art. 3(1a).
* Comparison with Art. 12 of Regulation (EC) No 883/2004 (module `SocialSecurity`): social
  security stays with the sending State for up to 24 months, and a replacement posting does not
  qualify in its current version, while the labour law of the host State applies in full after
  12 months and a replacement cumulates.

Not modelled: Art. 1(-1) and (-1a) (aims; fundamental rights), Art. 3(1), fourth to sixth
subparagraphs (publication on the single national website and its effect on penalties),
Art. 3(9) (further terms for agency workers), Art. 3(10) (public policy provisions), Art. 4
(cooperation on information), Art. 5 (monitoring, enforcement, penalties, abusive postings),
Art. 9 (addressees); Art. 1(9) (information on the terms), (10) (transport undertakings of
non-member States) and (11) to (16) (administrative requirements and control measures) of
Directive 2020/1057.

## Case law (read from CELLAR on 11 December 2026)

* C-341/05 Laval (judgment of 18 December 2007), paragraphs 80 and 81: under the original
  wording, the host State could require only the nucleus of Art. 3(1), first subparagraph,
  points (a) to (g); Art. 3(7) did not allow it to impose more favourable terms. The model's
  `Version.original` keeps that list as the only guaranteed matters.
* C-396/13 Sähköalojen ammattiliitto (judgment of 12 February 2015), operative part, point 2:
  under the original wording, a daily allowance paid on the same conditions as to local workers
  counts in the minimum wage, while coverage of accommodation costs and meal vouchers do not.
  Directive 2018/957 now states the rule for allowances in Art. 3(7), second and third
  subparagraphs, which `Pay.counted` models.

## Assumptions

* Evaluative facts are inputs: whether the work is for a limited period (Art. 2(1)), whether a
  person is a worker under host law (Art. 2(2)), whether a replacement performs "the same task
  at the same place" (Art. 3(1a), fifth subparagraph), whether an assembly is integral to the
  supply contract and done by skilled or specialist workers of the supplier (Art. 3(2)),
  whether work is non-significant under the national criteria (Art. 3(5)), whether a
  notification is motivated (Art. 3(1a), third subparagraph).
* Durations. The posting runs from its first day (`start`) to its last day (`lastDay`). The
  periods of the posted workers replaced on the same task at the same place are given in days
  (`priorDays`) and move the start of the posting back by that many days (a notional start).
  The 12 or 18 months run by calendar months from the notional start (`Date.addMonths` of
  `EuLaw.Time`, which takes the last day of a short month): a posting from 1 March 2026
  "exceeds 12 months" from 1 March 2027. Regulation 1182/71 is not used, since its periods run
  from an event whose day is not counted, while the first day of a posting is a day of work.
* The same `priorDays` serve for the length of Art. 3(6): previous periods for which the post
  was filled by a posted worker. The reference year of Art. 3(6), first subparagraph, only
  matters for long postings and is not modelled; the length of a posting under Art. 3(2) is
  counted in days and the month of Art. 3(3) and (4) by calendar from the notional start.
* Art. 3(2) to (5) derogate from Art. 3(1), first subparagraph, points (b) and (c) only. After
  the threshold of Art. 3(1a), "all the applicable terms" are guaranteed, so remuneration and
  paid leave apply again even where an Art. 3(5) exemption for non-significant work was used
  (the eight-day and one-month exceptions cannot coexist with a posting of 12 months).
* Directive 2018/957 has no transitional rule for postings in progress on 30 July 2020: the
  duration of a posting is a fact, so periods completed before that date count towards the
  12 months; before that date (2 February 2022 for road transport) the original wording
  applies: points (a) to (g), minimum rates of pay, no long-term posting.
* Road transport: a posting is in the road transport sector when it is a driver's posting; the
  specific rules of Art. 1 of Directive 2020/1057 apply from 2 February 2022 to drivers posted
  under point (a) of Art. 1(3) (its Art. 1(2)). The additional loading, unloading, picking up
  and setting down activities that Art. 1(3) and (4) of 2020/1057 allow are part of the input
  "bilateral operation". Art. 1(8) of 2020/1057 is read as excluding cumulation for drivers in
  international carriage other than cabotage; cabotage drivers cumulate under the general rule.
  Cross-trade operations are not named in Art. 1(3) to (7) of 2020/1057: the driver is posted
  under the general rule of Art. 2(1) of Directive 96/71.
* `guaranteed`, `longTerm` and `payCompliant` are evaluated on a day `d` of the posting
  (`start` to `lastDay`); they do not check it, and a day outside the posting is meaningless.
* Remuneration is compared per pay period in cents. The host benchmark is the minimum rate of
  pay under the original wording and the remuneration made mandatory by the host State (all
  constituent elements) under the amended wording; for workers hired out under point (c), the
  amended benchmark is also at least the pay of a host temporary agency worker under Art. 5 of
  Directive 2008/104/EC (Art. 3(1b)). The posted worker's pay is the base pay plus the part of
  any allowance specific to the posting that is not reimbursement of expenditure.
-/

namespace EuLaw.Social.PostingOfWorkers

open EuLaw.Time

/-- Helper (Art. 2(1)): the States, reused from the social security module (Regulation (EC)
    No 883/2004). -/
abbrev MemberState := EuLaw.Social.SocialSecurity.MemberState

/-! ## Dates (Arts. 7 and 8; Arts. 3 and 4 of Directive 2018/957) -/

/-- Directive 96/71/EC, adopted on 16 December 1996. -/
def adoption : Date := ⟨1996, 12, 16⟩

/-- Art. 7: transposition by 16 December 1999. -/
def transpositionDeadline : Date := ⟨1999, 12, 16⟩

/-- Art. 8: Commission review by 16 December 2001. -/
def reviewDeadline : Date := ⟨2001, 12, 16⟩

/-- Directive 2018/957, published in OJ L 173 of 9 July 2018. -/
def amendmentPublished : Date := ⟨2018, 7, 9⟩

/-- Art. 4 of Directive 2018/957: entry into force on the twentieth day following publication. -/
def amendmentInForce : Date := amendmentPublished.addDays 20

/-- Art. 3(1) of Directive 2018/957: transposition by, and application from, 30 July 2020. -/
def amendmentApplication : Date := ⟨2020, 7, 30⟩

/-- Art. 3(3) of Directive 2018/957 and Art. 9(1) of Directive 2020/1057: the amendments apply
    to road transport from 2 February 2022, the date of application of Directive 2020/1057. -/
def roadTransportApplication : Date := ⟨2022, 2, 2⟩

/-- Art. 2(1) of Directive 2018/957: Commission report by 30 July 2023. -/
def amendmentReview : Date := ⟨2023, 7, 30⟩

/-! ## Scope (Arts. 1 and 2) -/

/-- Art. 1(3): the three transnational measures. -/
inductive Measure where
  /-- Point (a): posting on the undertaking's account and under its direction, under a contract
      with the party for whom the services are intended, operating in the host State. -/
  | serviceContract
  /-- Point (b): posting to an establishment or to an undertaking owned by the group. -/
  | intraGroup
  /-- Point (c): a temporary employment undertaking or placement agency hiring out a worker to a
      user undertaking established or operating in the host State. -/
  | hireOut
  deriving DecidableEq, Repr

/-- Art. 1(3) to (7) of Directive 2020/1057: the operations of a driver in the road transport
    sector. -/
inductive DriverOperation where
  /-- Art. 1(3) of Directive 2020/1057: bilateral transport operation in respect of goods. -/
  | bilateralGoods
  /-- Art. 1(4) of Directive 2020/1057: bilateral operation in respect of passengers. -/
  | bilateralPassengers
  /-- Art. 1(5) of Directive 2020/1057: transit without loading, unloading, picking up or
      setting down. -/
  | transit
  /-- Art. 1(6) of Directive 2020/1057: initial or final road leg of a combined transport
      operation consisting of bilateral operations. -/
  | combinedRoadLeg
  /-- Art. 1(7) of Directive 2020/1057: cabotage. -/
  | cabotage
  /-- Other international carriage (cross-trade), posting under Art. 2(1) of Directive 96/71. -/
  | crossTrade
  deriving DecidableEq, Repr

/-- Art. 1(3) to (7) of Directive 2020/1057: whether the driver is posted. -/
def DriverOperation.posted : DriverOperation → Bool
  | .cabotage | .crossTrade => true
  | _ => false

/-- Art. 1(8) of Directive 2020/1057: international carriage, for which postings are not
    cumulated for the purpose of Art. 3(1a) of Directive 96/71. -/
def DriverOperation.international : DriverOperation → Bool
  | .cabotage => false
  | _ => true

/-- A posting of a worker (Arts. 1 and 2) with the facts used by Art. 3. -/
structure Situation where
  /-- Art. 1(3): the measure. -/
  measure : Measure
  /-- Art. 2(1): the State where the worker normally works. -/
  normalState : MemberState
  /-- Art. 2(1): the State to whose territory the worker is posted. -/
  host : MemberState
  /-- First day of the posting of this worker. -/
  start : Date
  /-- Last day of the posting of this worker. -/
  lastDay : Date
  /-- Art. 3(1a), fourth subparagraph, and Art. 3(6), second subparagraph: days during which
      the post was filled by posted workers this worker replaces, on the same task at the same
      place. -/
  priorDays : Nat := 0
  /-- Art. 3(1a), third subparagraph: the service provider submitted a motivated
      notification. -/
  motivatedNotification : Bool := false
  /-- Art. 1(1): the undertaking is established in a Member State. -/
  establishedInMemberState : Bool := true
  /-- Art. 1(3): an employment relationship with the posting undertaking (for point (c), the
      agency) during the posting. -/
  employmentRelationship : Bool := true
  /-- Art. 1(2): merchant navy undertaking, seagoing personnel. -/
  merchantNavySeagoing : Bool := false
  /-- Art. 2(1): the work is carried out for a limited period. -/
  limitedPeriod : Bool := true
  /-- Art. 2(2): the person is a worker under the law of the host State. -/
  workerUnderHostLaw : Bool := true
  /-- Art. 3(2): initial assembly or first installation of goods, integral to a supply contract,
      necessary to take the goods into use, by skilled or specialist workers of the supplier. -/
  initialAssembly : Bool := false
  /-- Art. 3(2), second subparagraph, and the Annex: building work. -/
  buildingWork : Bool := false
  /-- Art. 3(4): a collective agreement within Art. 3(8) exempts the sector from Art. 3(1)(c)
      for postings of up to one month. -/
  sectorAgreementExemption : Bool := false
  /-- Art. 3(5): the amount of work is not significant under the national criteria. -/
  nonSignificantWork : Bool := false
  /-- Directive 2020/1057, Art. 1(2): the operation of a driver posted in the road transport
      sector, if the worker is one. -/
  driver : Option DriverOperation := none
  deriving DecidableEq, Repr

/-- Member State options of Art. 3(3) to (5) and (8). Defaults: none used. -/
structure Options where
  /-- Art. 3(3): no Art. 3(1)(c) for postings under Art. 1(3)(a), (b) of up to one month. -/
  oneMonthException : Bool := false
  /-- Art. 3(4): the same exemption may be made by collective agreements for sectors. -/
  oneMonthByAgreement : Bool := false
  /-- Art. 3(5): exemptions from Art. 3(1)(b), (c) for non-significant work. -/
  nonSignificantException : Bool := false
  /-- Art. 3(8), second subparagraph, first indent: agreements generally applicable to all
      similar undertakings in the area and the profession or industry. -/
  generallyApplicable : Bool := false
  /-- Art. 3(8), second subparagraph, second indent: agreements of the most representative
      organisations at national level applied throughout national territory. -/
  mostRepresentative : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(3) of Directive 2018/957: the posting is in the road transport sector. -/
def Situation.roadTransport (s : Situation) : Bool := s.driver.isSome

/-- Art. 1(2) of Directive 2020/1057: its specific rules apply, from 2 February 2022 (its
    Art. 9(1)), to drivers posted under point (a) of Art. 1(3) of Directive 96/71. -/
def Situation.driverRules (s : Situation) (d : Date) : Bool :=
  s.roadTransport && s.measure == .serviceContract && decide (roadTransportApplication ≤ d)

/-- Arts. 1 and 2, with Art. 1(3) to (7) of Directive 2020/1057: the Directive applies to the
    posting on day `d`. -/
def Situation.inScope (s : Situation) (d : Date) : Bool :=
  s.establishedInMemberState && !s.merchantNavySeagoing && s.employmentRelationship &&
  s.limitedPeriod && s.normalState != s.host && s.workerUnderHostLaw &&
  (!s.driverRules d || (s.driver.map DriverOperation.posted).getD true)

/-- Art. 1(3), second subparagraph: a worker hired out by an agency to a user undertaking who
    works for the user in another Member State. -/
structure OnwardPosting where
  /-- The State where the worker normally works for the agency or for the user undertaking. -/
  normalState : MemberState
  /-- The State where the user undertaking has the work carried out. -/
  workState : MemberState
  /-- First and last day of the work. -/
  start : Date
  lastDay : Date
  /-- Art. 1(3), third subparagraph: the user informed the agency in due time. -/
  userInformedAgency : Bool := true
  deriving DecidableEq, Repr

/-- Art. 1(3), second subparagraph: the worker is posted to the work State only if it differs
    from the State where he normally works. -/
def OnwardPosting.posted (o : OnwardPosting) : Bool := o.normalState != o.workState

/-- Art. 1(3), second subparagraph: the worker is deemed posted by the agency, which is an
    undertaking under Art. 1(1); the posting is therefore one under point (c). -/
def OnwardPosting.toSituation (o : OnwardPosting) : Situation :=
  { measure := .hireOut, normalState := o.normalState, host := o.workState,
    start := o.start, lastDay := o.lastDay }

/-! ## Matters and versions (Art. 3(1) and (1a); Art. 3(1) of Directive 2018/957) -/

/-- Art. 3(1), first subparagraph, points (a) to (i), and the other terms of Art. 3(1a). -/
inductive Matter where
  /-- Art. 3(1)(a): maximum work periods and minimum rest periods. -/
  | workAndRest
  /-- Art. 3(1)(b): minimum paid annual leave. -/
  | paidLeave
  /-- Art. 3(1)(c): remuneration, including overtime rates. -/
  | remuneration
  /-- Art. 3(1)(d): conditions of hiring-out of workers. -/
  | hiringOut
  /-- Art. 3(1)(e): health, safety and hygiene at work. -/
  | healthSafety
  /-- Art. 3(1)(f): protective measures for pregnant women, children and young people. -/
  | protection
  /-- Art. 3(1)(g): equal treatment between men and women and non-discrimination. -/
  | nonDiscrimination
  /-- Art. 3(1)(h): accommodation provided by the employer away from the regular place of
      work. -/
  | accommodation
  /-- Art. 3(1)(i): allowances or reimbursement for travel, board and lodging. -/
  | travelAllowances
  /-- Art. 3(1a), second subparagraph, point (a): conclusion and termination of the contract,
      including non-competition clauses. -/
  | conclusionTermination
  /-- Art. 3(1a)(b) and Art. 3(1)(c): supplementary occupational retirement pension schemes. -/
  | supplementaryPension
  /-- Art. 3(1a), first subparagraph: any other applicable term of the host State. -/
  | otherTerm
  deriving DecidableEq, Repr

/-- Helper (Art. 3(1) and (1a)): every matter. -/
def allMatters : List Matter :=
  [.workAndRest, .paidLeave, .remuneration, .hiringOut, .healthSafety, .protection,
   .nonDiscrimination, .accommodation, .travelAllowances, .conclusionTermination,
   .supplementaryPension, .otherTerm]

/-- Art. 3(1) of Directive 2018/957: the wording of Directive 96/71 that applies. -/
inductive Version where
  /-- The original wording (until 29 July 2020; until 1 February 2022 for road transport). -/
  | original
  /-- The wording as amended by Directive 2018/957. -/
  | amended
  deriving DecidableEq, Repr

/-- Art. 3(1) and (3) of Directive 2018/957: the date from which the amended wording applies to
    the posting. -/
def Situation.amendedFrom (s : Situation) : Date :=
  if s.roadTransport then roadTransportApplication else amendmentApplication

/-- Art. 3(1), second subparagraph, of Directive 2018/957: the wording applicable on day `d`. -/
def Situation.versionOn (s : Situation) (d : Date) : Version :=
  if s.amendedFrom ≤ d then .amended else .original

/-- Art. 3(1), first subparagraph: the core matters. Points (h) and (i) were added by
    Directive 2018/957; under the original wording the core was points (a) to (g)
    (C-341/05 Laval, paragraph 81). -/
def Matter.isCore : Version → Matter → Bool
  | _, .workAndRest | _, .paidLeave | _, .remuneration | _, .hiringOut | _, .healthSafety
  | _, .protection | _, .nonDiscrimination => true
  | .amended, .accommodation | .amended, .travelAllowances => true
  | _, _ => false

/-- Art. 3(1a), second subparagraph: the matters to which the long-term rule does not apply. -/
def Matter.longTermExcluded : Matter → Bool
  | .conclusionTermination | .supplementaryPension => true
  | _ => false

/-! ## Long-term postings (Art. 3(1a)) -/

/-- Art. 3(1a), third subparagraph: 12 months, or 18 on a motivated notification. -/
def Situation.thresholdMonths (s : Situation) : Nat :=
  if s.motivatedNotification then 18 else 12

/-- Art. 1(8) of Directive 2020/1057: a driver in international carriage under the driver
    rules, whose postings are not cumulated for the purpose of Art. 3(1a). -/
def Situation.noCumulation (s : Situation) : Bool :=
  s.driverRules s.start && (s.driver.map DriverOperation.international).getD false

/-- Art. 3(1a), fourth subparagraph, with Art. 1(8) of Directive 2020/1057: the days of the
    replaced workers that count (none for drivers in international carriage once the driver
    rules apply). -/
def Situation.countedPrior (s : Situation) : Nat :=
  if s.noCumulation then 0 else s.priorDays

/-- Art. 3(1a), fourth subparagraph: the notional start of the posting, moved back by the days
    of the posted workers replaced. -/
def Situation.notionalStart (s : Situation) : Date := Date.ofDays (s.start.toDays - s.countedPrior)

/-- Art. 3(1a): the first day on which the effective duration exceeds 12 (or 18) months. -/
def Situation.longTermFrom (s : Situation) : Date := s.notionalStart.addMonths s.thresholdMonths

/-- Art. 3(1a): on day `d` the posting is a long-term posting under the amended wording. -/
def Situation.longTerm (s : Situation) (d : Date) : Bool :=
  s.versionOn d == .amended && decide (s.longTermFrom ≤ d)

/-! ## Exceptions (Art. 3(2) to (6)) -/

/-- Art. 3(6): the length of the posting in days, counting previous periods for which the post
    was filled by a posted worker. -/
def Situation.lengthDays (s : Situation) : Nat :=
  s.priorDays + (s.lastDay.toDays + 1 - s.start.toDays)

/-- Art. 3(3), (4) and (6): the posting does not exceed one month. -/
def Situation.withinOneMonth (s : Situation) : Bool :=
  decide (s.lastDay < (Date.ofDays (s.start.toDays - s.priorDays)).addMonths 1)

/-- Art. 3(2): initial assembly or first installation for at most eight days, not building
    work. -/
def Situation.assemblyException (s : Situation) : Bool :=
  s.initialAssembly && !s.buildingWork && decide (s.lengthDays ≤ 8)

/-- Art. 1(3)(a), (b): the measures to which Art. 3(3) to (5) may apply. -/
def Measure.aOrB : Measure → Bool
  | .serviceContract | .intraGroup => true
  | .hireOut => false

/-- Art. 3(3) and (4): the one-month exception from Art. 3(1)(c), by law or by collective
    agreement. -/
def Situation.oneMonthException (o : Options) (s : Situation) : Bool :=
  s.measure.aOrB && s.withinOneMonth &&
  (o.oneMonthException || (o.oneMonthByAgreement && s.sectorAgreementExemption))

/-- Art. 3(5): the exception from Art. 3(1)(b), (c) for non-significant work. -/
def Situation.nonSignificantException (o : Options) (s : Situation) : Bool :=
  o.nonSignificantException && s.measure.aOrB && s.nonSignificantWork

/-- Art. 3(2) to (5): the core matters exempted for the posting. -/
def Situation.exempt (o : Options) (s : Situation) : Matter → Bool
  | .paidLeave => s.assemblyException || s.nonSignificantException o
  | .remuneration => s.assemblyException || s.oneMonthException o || s.nonSignificantException o
  | _ => false

/-! ## The terms guaranteed (Art. 3(1) and (1a)) -/

/-- Art. 3(1) and (1a): the host State's terms on matter `m` must be guaranteed on day `d`:
    the core of Art. 3(1) unless exempted under Art. 3(2) to (5), and after the threshold every
    applicable term except those of Art. 3(1a), second subparagraph. -/
def Situation.guaranteed (o : Options) (s : Situation) (d : Date) (m : Matter) : Bool :=
  s.inScope d &&
  ((m.isCore (s.versionOn d) && !s.exempt o m) || (s.longTerm d && !m.longTermExcluded))

/-- Art. 3(1b): a worker hired out under Art. 1(3)(c) is also guaranteed the terms applying to
    host temporary agency workers under Art. 5 of Directive 2008/104/EC. -/
def Situation.agencyTerms (s : Situation) (d : Date) : Bool :=
  s.inScope d && s.measure == .hireOut && s.versionOn d == .amended

/-- Art. 3(1)(i), second subparagraph: the journeys for which the host State's allowances must
    be guaranteed. -/
inductive Journey where
  /-- To and from the regular place of work in the host State. -/
  | regularPlaceInHost
  /-- Temporarily sent from that regular place of work to another place of work. -/
  | sentToOtherPlace
  /-- Between the home State and the host State (reimbursed under the law applicable to the
      employment relationship, Art. 3(7), second subparagraph). -/
  | homeToHost
  deriving DecidableEq, Repr

/-- Art. 3(1)(i), second subparagraph: point (i) applies exclusively to journeys from or to the
    regular place of work in the host State. -/
def Journey.underPointI : Journey → Bool
  | .regularPlaceInHost | .sentToOtherPlace => true
  | .homeToHost => false

/-- Art. 3(8): the source of a term of the host State. -/
inductive Source where
  /-- Art. 3(1), first indent: law, regulation or administrative provision. -/
  | law
  /-- Art. 3(8), first subparagraph: collective agreement or arbitration award declared
      universally applicable. -/
  | universallyApplicable
  /-- Art. 3(8), second subparagraph, first indent. -/
  | generallyApplicable
  /-- Art. 3(8), second subparagraph, second indent. -/
  | mostRepresentative
  /-- Any other collective agreement (for instance one negotiated site by site). -/
  | otherAgreement
  deriving DecidableEq, Repr

/-- Art. 3(1) and (8): a term from this source binds undertakings under Art. 1(1). -/
def Source.counts (o : Options) : Source → Bool
  | .law | .universallyApplicable => true
  | .generallyApplicable => o.generallyApplicable
  | .mostRepresentative => o.mostRepresentative
  | .otherAgreement => false

/-- Art. 1(4): undertakings of non-member States must not be treated more favourably: every
    matter required of a Member State undertaking is required of them. -/
def noMoreFavourable (memberStateRule thirdCountryRule : Matter → Bool) : Bool :=
  allMatters.all fun m => !memberStateRule m || thirdCountryRule m

/-- Art. 6: proceedings to enforce Art. 3 may be brought in the host State (without prejudice
    to other jurisdiction under international conventions). -/
def Situation.jurisdiction (s : Situation) : MemberState := s.host

/-! ## Remuneration (Art. 3(1)(c), (1b) and (7)) -/

/-- Art. 3(1), third subparagraph, and Art. 3(1b): the host State's pay levels for the job, in
    cents per pay period. -/
structure HostPay where
  /-- Original Art. 3(1)(c): minimum rates of pay, including overtime rates. -/
  minimumRate : Nat
  /-- Art. 3(1)(c) as amended: all constituent elements of remuneration made mandatory. -/
  remuneration : Nat
  /-- Art. 3(1b): pay of a host temporary agency worker under Art. 5 of Directive
      2008/104/EC. -/
  agencyWorkerPay : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 3(7): the posted worker's pay, in cents per pay period. -/
structure Pay where
  /-- Pay other than allowances specific to the posting. -/
  base : Nat
  /-- Art. 3(7), second subparagraph: an allowance specific to the posting. -/
  allowance : Nat := 0
  /-- The part of the allowance paid in reimbursement of expenditure actually incurred, if the
      applicable terms determine it (Art. 3(7), third subparagraph). -/
  reimbursement : Option Nat := none
  deriving DecidableEq, Repr

/-- Art. 3(7), second and third subparagraphs: the pay counted as remuneration. The allowance
    counts except its reimbursement part; if that part is not determined, the whole allowance is
    deemed reimbursement. -/
def Pay.counted (p : Pay) : Nat :=
  p.base + match p.reimbursement with
    | none => 0
    | some r => p.allowance - r

/-- Art. 3(1)(c) and (1b): the host benchmark for the version and the measure. -/
def HostPay.benchmark (h : HostPay) : Version → Measure → Nat
  | .original, _ => h.minimumRate
  | .amended, .hireOut => max h.remuneration h.agencyWorkerPay
  | .amended, _ => h.remuneration

/-- Art. 3(1)(c), (1b) and (7): the pay complies on day `d` when remuneration is not guaranteed
    or the counted pay reaches the benchmark. Art. 3(7), first subparagraph: more favourable pay
    is always allowed. -/
def Situation.payCompliant (o : Options) (s : Situation) (d : Date) (h : HostPay) (p : Pay) :
    Bool :=
  !s.guaranteed o d .remuneration || decide (h.benchmark (s.versionOn d) s.measure ≤ p.counted)

/-! ## Theorems -/

/-- Art. 3(1): outside the long-term regime, only the core matters can be guaranteed. -/
theorem only_core_before_threshold (o : Options) (s : Situation) (d : Date) (m : Matter)
    (hd : d < s.longTermFrom) (h : s.guaranteed o d m = true) :
    m.isCore (s.versionOn d) = true := by
  have h1 : d.toDays < s.longTermFrom.toDays := hd
  have hn : decide (s.longTermFrom ≤ d) = false := by
    apply decide_eq_false; intro h'; have h2 : s.longTermFrom.toDays ≤ d.toDays := h'; omega
  simp only [Situation.guaranteed, Situation.longTerm, hn, Bool.and_false, Bool.false_and,
    Bool.or_false, Bool.and_eq_true] at h
  exact h.2.1

/-- Art. 3(1) of Directive 2018/957: under the original wording there is no long-term regime,
    so only points (a) to (g) can be guaranteed (C-341/05 Laval, paragraph 81). -/
theorem only_core_original (o : Options) (s : Situation) (d : Date) (m : Matter)
    (hv : s.versionOn d = .original) (h : s.guaranteed o d m = true) :
    m.isCore .original = true := by
  simp only [Situation.guaranteed, Situation.longTerm, hv] at h
  revert h; cases m <;> simp [Matter.isCore]

/-- Art. 3(1a): from the threshold, every applicable term of the host State is guaranteed,
    whatever the exceptions of Art. 3(2) to (5), except those of its second subparagraph. -/
theorem full_terms_after_threshold (o : Options) (s : Situation) (d : Date) (m : Matter)
    (hs : s.inScope d = true) (hv : s.versionOn d = .amended) (hd : s.longTermFrom ≤ d)
    (hm : m.longTermExcluded = false) : s.guaranteed o d m = true := by
  have : decide (s.longTermFrom ≤ d) = true := decide_eq_true hd
  simp [Situation.guaranteed, Situation.longTerm, hs, hv, this, hm]

/-- Art. 3(1a), second subparagraph: the conclusion and termination of the contract and
    supplementary pension schemes of the host State are never guaranteed. -/
theorem excluded_never_guaranteed (o : Options) (s : Situation) (d : Date) (m : Matter)
    (hm : m.longTermExcluded = true) : s.guaranteed o d m = false := by
  cases m <;> simp_all [Matter.longTermExcluded, Situation.guaranteed, Matter.isCore]

/-- Helper (Art. 3(1a)): adding more months never gives an earlier date. -/
theorem addMonths_le_of_le {d : Date} (hd : d.Valid) {a b : Nat} (h : a ≤ b) :
    d.addMonths a ≤ d.addMonths b := by
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hd a) (Date.addMonths_valid hd b)
  rcases Nat.eq_or_lt_of_le h with rfl | hlt
  · exact Nat.le_refl _
  · obtain ⟨_, _, _, _, h5⟩ := hd
    have l1 := daysInMonth_le d.year d.month
    simp only [Date.addMonths, Date.key]
    have e1 := Nat.min_le_left d.day (daysInMonth ((d.year * 12 + (d.month - 1) + a) / 12)
      ((d.year * 12 + (d.month - 1) + a) % 12 + 1))
    have hi : d.year * 12 + (d.month - 1) + a < d.year * 12 + (d.month - 1) + b := by omega
    generalize d.year * 12 + (d.month - 1) + a = ia at *
    generalize d.year * 12 + (d.month - 1) + b = ib at *
    omega

/-- Art. 3(1a), third subparagraph: a motivated notification never brings the threshold
    forward. -/
theorem notification_delays (s : Situation) :
    s.longTermFrom ≤ ({ s with motivatedNotification := true } : Situation).longTermFrom := by
  unfold Situation.longTermFrom
  have hv := Date.ofDays_valid (s.start.toDays - s.countedPrior)
  have : ({ s with motivatedNotification := true } : Situation).notionalStart = s.notionalStart :=
    rfl
  rw [this]
  apply addMonths_le_of_le hv
  by_cases hn : s.motivatedNotification = true <;> simp [Situation.thresholdMonths, hn]

/-- Art. 3(1a), fourth subparagraph: the more days the replaced workers completed, the earlier
    the threshold is reached. -/
theorem cumulation_antitone (s : Situation) {k₁ k₂ : Nat} (h : k₁ ≤ k₂) :
    ({ s with priorDays := k₂ } : Situation).longTermFrom ≤
      ({ s with priorDays := k₁ } : Situation).longTermFrom := by
  unfold Situation.longTermFrom Situation.notionalStart
  apply Date.addMonths_mono (Date.ofDays_valid _) (Date.ofDays_valid _)
  show (Date.ofDays _).toDays ≤ (Date.ofDays _).toDays
  rw [(Date.ofDays_spec _).2, (Date.ofDays_spec _).2]
  have e : ∀ k, ({ s with priorDays := k } : Situation).countedPrior =
      if s.noCumulation then 0 else k := fun _ => rfl
  rw [e, e]
  cases s.noCumulation <;> simp <;> omega

/-- Art. 3(1a), fourth subparagraph: counterexample to "each worker's own duration decides". A
    welder replacing a colleague posted from 1 March to 31 October 2026 (245 days) on the same
    task at the same place starts on 1 November 2026; on 1 March 2027 his own posting has lasted
    four months, yet the full host terms apply. -/
def replacementWelder : Situation :=
  { measure := .serviceContract, normalState := .PL, host := .DE,
    start := ⟨2026, 11, 1⟩, lastDay := ⟨2027, 6, 30⟩, priorDays := 245 }

/-- Art. 3(1a), fourth subparagraph: the welder's own duration has not reached 12 months on
    1 March 2027, but the cumulated duration has. -/
theorem own_duration_does_not_decide :
    ({ replacementWelder with priorDays := 0 } : Situation).longTerm ⟨2027, 3, 1⟩ = false ∧
    replacementWelder.longTerm ⟨2027, 3, 1⟩ = true ∧
    replacementWelder.guaranteed {} ⟨2027, 3, 1⟩ .otherTerm = true ∧
    ({ replacementWelder with priorDays := 0 } : Situation).guaranteed {} ⟨2027, 3, 1⟩
      .otherTerm = false := by
  set_option maxRecDepth 100000 in decide

/-- Art. 3(1a), fourth subparagraph (non-vacuity of `full_terms_after_threshold`): the threshold
    of the welder is 1 March 2027, the first anniversary of his predecessor's start. -/
theorem replacementWelder_threshold : replacementWelder.longTermFrom = ⟨2027, 3, 1⟩ := by
  set_option maxRecDepth 100000 in decide

/-- Art. 3(7), second and third subparagraphs: the counted pay is monotone in the base pay. -/
theorem counted_mono_base (p : Pay) {b : Nat} (h : p.base ≤ b) :
    p.counted ≤ ({ p with base := b } : Pay).counted := by
  unfold Pay.counted; cases p.reimbursement <;> simp <;> omega

/-- Art. 3(7), second subparagraph: the counted pay is monotone in an allowance whose
    reimbursement part is determined. -/
theorem counted_mono_allowance (p : Pay) {a : Nat} (h : p.allowance ≤ a) :
    p.counted ≤ ({ p with allowance := a } : Pay).counted := by
  unfold Pay.counted; cases p.reimbursement <;> simp <;> omega

/-- Art. 3(7), third subparagraph: where the split is not determined, the allowance counts for
    nothing. -/
theorem undetermined_allowance_ignored (b a : Nat) :
    ({ base := b, allowance := a } : Pay).counted = b := by
  simp [Pay.counted]

/-- Art. 3(1)(c) and (7): the remuneration comparison is monotone: a pay counted at least as
    high complies whenever the lower one does. -/
theorem payCompliant_mono_pay (o : Options) (s : Situation) (d : Date) (h : HostPay)
    {p q : Pay} (hpq : p.counted ≤ q.counted) (hp : s.payCompliant o d h p = true) :
    s.payCompliant o d h q = true := by
  simp only [Situation.payCompliant, Bool.or_eq_true, Bool.not_eq_true', decide_eq_true_eq]
    at hp ⊢
  rcases hp with hp | hp
  · exact Or.inl hp
  · exact Or.inr (Nat.le_trans hp hpq)

/-- Art. 3(1)(c) and (7): the comparison is antitone in the host benchmark. -/
theorem payCompliant_anti_host (o : Options) (s : Situation) (d : Date) {h k : HostPay}
    (hk : k.benchmark (s.versionOn d) s.measure ≤ h.benchmark (s.versionOn d) s.measure)
    (p : Pay) (hp : s.payCompliant o d h p = true) : s.payCompliant o d k p = true := by
  simp only [Situation.payCompliant, Bool.or_eq_true, Bool.not_eq_true', decide_eq_true_eq]
    at hp ⊢
  rcases hp with hp | hp
  · exact Or.inl hp
  · exact Or.inr (Nat.le_trans hk hp)

/-- Art. 3(1)(c) as amended by Directive 2018/957: the remuneration benchmark is at least as
    demanding as the old minimum rates when the host remuneration includes them. -/
theorem amended_benchmark_ge (h : HostPay) (m : Measure) (hr : h.minimumRate ≤ h.remuneration) :
    h.benchmark .original m ≤ h.benchmark .amended m := by
  cases m <;> simp [HostPay.benchmark] <;> omega

/-- Art. 3(1b): a worker hired out under Art. 1(3)(c) is entitled to at least the host agency
    worker's pay. -/
theorem hireOut_benchmark_ge_agency (h : HostPay) :
    h.agencyWorkerPay ≤ h.benchmark .amended .hireOut :=
  Nat.le_max_right _ _

/-- Art. 3(2): the eight-day assembly exception never covers building work. -/
theorem building_no_assembly_exception (s : Situation) (hb : s.buildingWork = true) :
    s.assemblyException = false := by
  simp [Situation.assemblyException, hb]

/-- Art. 3(2) to (5): the exceptions touch only paid leave and remuneration. -/
theorem exempt_only_b_c (o : Options) (s : Situation) (m : Matter) (h : s.exempt o m = true) :
    m = .paidLeave ∨ m = .remuneration := by
  cases m <;> simp_all [Situation.exempt]

/-- Art. 1(3), second subparagraph, and Art. 3(1b): a worker sent on by a user undertaking is
    posted by the agency and gets the terms of host agency workers. -/
theorem onward_posting_agency_terms (o : OnwardPosting) (d : Date) (hp : o.posted = true)
    (hv : amendmentApplication ≤ d) : o.toSituation.agencyTerms d = true := by
  have hv' : decide (amendmentApplication ≤ d) = true := decide_eq_true hv
  simp only [OnwardPosting.posted, bne_iff_ne, ne_eq] at hp
  simp [Situation.agencyTerms, OnwardPosting.toSituation, Situation.inScope,
    Situation.driverRules, Situation.roadTransport, Situation.versionOn, Situation.amendedFrom,
    bne_iff_ne, hp, hv]

/-- Art. 1(2): merchant navy seagoing personnel are never covered. -/
theorem merchant_navy_excluded (o : Options) (s : Situation) (d : Date) (m : Matter)
    (h : s.merchantNavySeagoing = true) : s.guaranteed o d m = false := by
  simp [Situation.guaranteed, Situation.inScope, h]

/-- Art. 1(3) to (5) of Directive 2020/1057: from 2 February 2022, a driver posted under
    Art. 1(3)(a) on a bilateral goods operation is not posted. -/
theorem bilateral_driver_not_posted (s : Situation) (d : Date)
    (hd : s.driver = some .bilateralGoods) (hm : s.measure = .serviceContract)
    (hr : roadTransportApplication ≤ d) : s.inScope d = false := by
  have : decide (roadTransportApplication ≤ d) = true := decide_eq_true hr
  simp [Situation.inScope, Situation.driverRules, Situation.roadTransport, hd, hm, this,
    DriverOperation.posted]

/-! ## Comparison with Art. 12 of Regulation (EC) No 883/2004 -/

/-- Art. 12 of Regulation (EC) No 883/2004 (version until 1 November 2028): the posting of the
    situation, for an anticipated duration in months, as seen by the social security rules. -/
def Situation.socialSecurityPosting (s : Situation) (months : Nat) :
    EuLaw.Social.SocialSecurity.Posting :=
  { sending := s.normalState, host := s.host, anticipatedMonths := months,
    replacing := decide (0 < s.priorDays) }

/-- Art. 3(1a) and Art. 12 of Regulation (EC) No 883/2004: a twenty-month posting of a Polish
    engineer to Germany from 1 March 2026. -/
def engineer : Situation :=
  { measure := .serviceContract, normalState := .PL, host := .DE,
    start := ⟨2026, 3, 1⟩, lastDay := ⟨2027, 10, 31⟩ }

/-- Art. 3(1a) against Art. 12 of Regulation (EC) No 883/2004: the two rules use different
    thresholds. During months 13 to 20 the engineer stays insured in Poland (Art. 12, up to 24
    months) while German labour law applies in full (Art. 3(1a), after 12 months). -/
theorem labour_and_social_security_diverge :
    EuLaw.Social.SocialSecurity.postingQualifiesCurrent (engineer.socialSecurityPosting 20) =
      true ∧
    engineer.guaranteed {} ⟨2027, 3, 1⟩ .otherTerm = true ∧
    engineer.guaranteed {} ⟨2027, 2, 28⟩ .otherTerm = false := by
  set_option maxRecDepth 100000 in decide

/-- Art. 3(1a), fourth subparagraph, against Art. 12(1) of Regulation (EC) No 883/2004: the
    replacement welder cumulates his predecessor's months under the Directive, while under the
    current Art. 12(1) a worker sent to replace another posted person does not qualify at all,
    so the host State's social security applies from the first day (Art. 11(3)(a)). -/
theorem replacement_treated_differently :
    EuLaw.Social.SocialSecurity.postingQualifiesCurrent
      (replacementWelder.socialSecurityPosting 8) = false ∧
    replacementWelder.guaranteed {} ⟨2026, 11, 1⟩ .otherTerm = false := by
  set_option maxRecDepth 100000 in decide

/-- Art. 9 of 31996L0071: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art9Addressees : List String := ["Member States"]

/-! ## Website, further terms, cooperation and enforcement (Arts. 3(1), 3(9), 3(10), 4 and 5) -/

/-- Art. 3(1), fourth and fifth subparagraphs: the single official national website of
    Art. 5 of Directive 2014/67/EU. -/
structure NationalWebsite where
  publishedWithoutUndueDelay : Bool
  transparent : Bool
  includesRemunerationElements : Bool
  includesLongTermTerms : Bool
  accurateAndUpToDate : Bool
  indicatesApplicableTerms : Bool
  deriving DecidableEq, Repr

def NationalWebsite.compliant (w : NationalWebsite) : Bool :=
  w.publishedWithoutUndueDelay && w.transparent && w.includesRemunerationElements &&
    w.includesLongTermTerms && w.accurateAndUpToDate && w.indicatesApplicableTerms

/-- Art. 3(1), sixth subparagraph: a website that does not indicate the applicable terms is
    taken into account in setting penalties, to keep them proportionate. -/
def websiteMitigates (w : NationalWebsite) : Bool := !w.indicatesApplicableTerms

/-- Art. 3(9): a host State may extend to agency workers posted under Art. 1(3)(c) further
    terms applying to temporary agency workers there, beyond those of Art. 3(1b). -/
def furtherAgencyTermsAllowed (s : Situation) (hostAgencyTerm : Bool) : Bool :=
  s.measure == .hireOut && hostAgencyTerm

/-- Art. 3(10): terms on other matters may be applied only as public policy provisions, in
    compliance with the Treaties and equally to national and foreign undertakings. -/
def publicPolicyTermAllowed (publicPolicy treatyCompliant equalTreatment : Bool) : Bool :=
  publicPolicy && treatyCompliant && equalTreatment

/-- Art. 4(1), (2) and (4): the cooperation duties of a Member State. -/
structure Cooperation where
  liaisonOfficeDesignated : Bool
  notifiedToStatesAndCommission : Bool
  answersReasonedRequests : Bool
  tacklesAbuses : Bool
  seeksMissingInformation : Bool
  freeOfCharge : Bool
  deriving DecidableEq, Repr

def Cooperation.compliant (c : Cooperation) : Bool :=
  c.liaisonOfficeDesignated && c.notifiedToStatesAndCommission && c.answersReasonedRequests &&
    c.tacklesAbuses && c.seeksMissingInformation && c.freeOfCharge

/-- Art. 4(2): persistent delays in providing information are reported to the Commission,
    which takes appropriate measures. -/
def commissionInformed (persistentDelay : Bool) : Bool := persistentDelay

/-- Art. 4(3): information on the terms of Art. 3 is made generally available. -/
def art4_3Met (informationGenerallyAvailable : Bool) : Bool := informationGenerallyAvailable

/-- Art. 5, first paragraph: monitoring, control and enforcement fall on both the host and the
    sending State. -/
def responsibleStates (s : Situation) : List MemberState :=
  if s.host == s.normalState then [s.host] else [s.host, s.normalState]

/-- Art. 5, second and third paragraphs: penalties effective, proportionate and dissuasive, and
    adequate procedures for workers or their representatives. -/
def art5Compliant (effective proportionate dissuasive proceduresForWorkers : Bool) : Bool :=
  effective && proportionate && dissuasive && proceduresForWorkers

/-- Art. 5, fourth and fifth paragraphs: where an overall assessment under Art. 4 of Directive
    2014/67/EU shows a sham posting, the worker gets the relevant law and practice, and never
    conditions less favourable than a posted worker's. -/
def shamPostingProtection (shamFound : Bool) (relevantLawLevel postedLevel : Nat) : Nat :=
  if shamFound then max relevantLawLevel postedLevel else postedLevel

theorem sham_not_less_favourable (r p : Nat) : p ≤ shamPostingProtection true r p := by
  simp [shamPostingProtection]; omega

end EuLaw.Social.PostingOfWorkers
