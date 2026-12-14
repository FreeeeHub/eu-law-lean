import EuLawLean.Institutions.Comitology
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Time.Reg1182_71

/-!
# Road freight statistics, Regulation (EU) No 70/2012 (recast)

Source: <https://eur-lex.europa.eu/eli/reg/2012/70/oj>, OJ L 32, 3.2.2012, p. 1.
Consolidated text of 1 July 2013 (CELEX 02012R0070-20130701):
<https://eur-lex.europa.eu/eli/reg/2012/70/2013-07-01/eng/pdf>.
Regulation 517/2013 adapted Annex VII for Croatia. This model concerns EU Member States,
without the separate EEA adaptations.

Art. 1 determines the survey population, not which individual vehicles must be sampled.
Art. 2 supplies the vehicle categories and weights. The competent authorities' permitted
loads are inputs in kg, before conversion to the 100 kg reporting units in Annex I.
The Member State's ordinary returns and Malta's annual count are separate obligations.
Eurostat is the Commission department for Union statistics (Art. 2(n)).
The data checks cover Arts. 3 to 7 and selected Annex I and III rules. They abstract
from detailed classification codes, technical precision standards and file formats.
For the detached tractor and transit coding see Eurostat's Road freight
transport methodology (2025 revised edition), sections 10.1.2 and 10.1.3:
<https://ec.europa.eu/eurostat/cache/metadata/Annexes/road_go_esms_an_Road_freight_transport_methodo.pdf>.
-/

namespace EuLaw.Statistics.RoadFreight

open EuLaw.Institutions EuLaw.Time

/-! ## Registration, configurations and mandatory exclusions -/

/-- Art. 2(b)-(j). Classify road vehicles by design, not actual load. A motor unit
runs solely on its engine and normally carries persons or goods or draws vehicles.
A lorry is rigid and designed primarily or exclusively to carry goods. A road tractor
is designed mainly to draw non-powered vehicles. In an articulated vehicle it supports
a semi-trailer without a front axle and bears a substantial share of its laden weight.
A lorry or articulated vehicle towing a further goods trailer forms a road train.
Use `other` for vehicles outside these definitions. Capacities follow Art. 2(l).
A detached tractor is not a single goods carrier (Eurostat, Road freight transport
methodology, 2025 revised edition, section 10.1.2). Its empty mileage may still be
reported for an observed vehicle under Annex I, A1(8.2). -/
inductive Configuration where
  | lorry (capacityKg : Nat)
  | articulated (capacityKg : Nat)
  | lorryTrain (lorryKg trailerKg : Nat)
  | articulatedTrain (capacityKg : Nat)
  | tractorAlone | trailerAlone | semiTrailerAlone | other
  deriving DecidableEq, Repr

/-- Art. 2(a), (d), (i)-(l). Only a lorry with trailer has the statutory addition rule.
For the other combinations use the authorised capacity of the whole configuration.
Absence of a goods carrier is distinct from an authorised capacity of zero. -/
def Configuration.loadKg : Configuration → Option Nat
  | .lorry kg | .articulated kg | .articulatedTrain kg => some kg
  | .lorryTrain l t => some (l + t)
  | _ => none

/-- Art. 1(2)(b). A public undertaking, including a public railway undertaking, is
distinguished from a department of central or local government. -/
inductive Owner where
  | centralAdministration | localAdministration | publicUndertaking | publicRailway | other
  deriving DecidableEq, Repr

/-- Art. 1(2) and Art. 2(k)-(m). The motor unit's official register entry is independent
of a plate. `none` means no Member State registration. Towed units may have their own
registrations. Ready weight is for the entire configuration, stationary and ready for the
road. The excess flags compare authorisations with normal limits in the States concerned. -/
structure Vehicle where
  config : Configuration
  motorRegister : Option MemberState
  plateIssued : Bool
  towedRegisters : List (Option MemberState) := []
  readyKg : Nat
  excessWeight : Bool := false
  excessDimensions : Bool := false
  agricultural : Bool := false
  military : Bool := false
  owner : Owner := .other
  deriving Repr

/-- Art. 1(2)(a),(b). The undertaking exception concerns ownership only. An independent
agricultural, military, excess weight or dimension ground still excludes the vehicle. -/
def Vehicle.excluded (v : Vehicle) : Bool :=
  v.excessWeight || v.excessDimensions || v.agricultural || v.military ||
    v.owner == .centralAdministration || v.owner == .localAdministration

/-- Art. 1(2)(b). Changing from a public railway to an ordinary private owner cannot change any
mandatory exclusion, even if another ground applies. -/
theorem railway_like_private (v : Vehicle) :
    { v with owner := .publicRailway }.excluded = { v with owner := .other }.excluded := by
  rfl

/-! ## The optional national cut-off -/

/-- Art. 1(2), second subparagraph. Read "or" and "a certain limit" as a choice of one
measure per vehicle class. A State may also choose no exclusion at all. -/
inductive Limit where
  | none
  | capacity (kg : Nat)
  | maxWeight (kg : Nat)
  deriving DecidableEq, Repr

/-- Art. 1(2), second subparagraph. The two ceilings apply to single motor vehicles.
The provision states no corresponding numerical ceiling for combinations. -/
def Limit.permittedForSingle : Limit → Bool
  | .none => true
  | .capacity kg => kg ≤ 3500
  | .maxWeight kg => kg ≤ 6000

/-- Art. 1(2), second subparagraph. Invalid single-vehicle limits cannot enter a policy.
A limit for combinations is supplied separately and never inferred from the single limit. -/
structure Policy where
  single : Limit
  combination : Limit
  lawful : single.permittedForSingle = true

/-- Art. 1(2) and Art. 2(l),(m). The test is strictly below the limit. Maximum permissible
weight adds the permissible load to the road-ready weight, regardless of actual cargo. -/
def Limit.excludes (limit : Limit) (loadKg readyKg : Nat) : Bool :=
  match limit with
  | .none => false
  | .capacity kg => loadKg < kg
  | .maxWeight kg => readyKg + loadKg < kg

/-- Art. 1(2). A single vehicle at or above both ceilings survives every lawful choice. -/
theorem survives_all_single_limits (p : Policy) {load ready : Nat}
    (hc : 3500 ≤ load) (hw : 6000 ≤ ready + load) :
    p.single.excludes load ready = false := by
  have h := p.lawful
  cases e : p.single <;> simp [e, Limit.permittedForSingle, Limit.excludes] at h ⊢ <;> omega

/-- Art. 1(2) and Art. 2(l),(m). At a fixed road-ready weight, increasing permissible
load cannot turn an included vehicle into an excluded one under the same cut-off. -/
theorem survives_larger_load (limit : Limit) {a b ready : Nat} (hab : a ≤ b)
    (h : limit.excludes a ready = false) : limit.excludes b ready = false := by
  cases limit <;> simp [Limit.excludes] at h ⊢ <;> omega

/-- Art. 1(2) and Art. 2(d),(l). Select the limit for the actual configuration. -/
def Policy.admits (p : Policy) (v : Vehicle) : Bool :=
  match v.config.loadKg with
  | none => false
  | some kg =>
    let limit := match v.config with
      | .lorry _ => p.single
      | _ => p.combination
    !limit.excludes kg v.readyKg

/-- Art. 1(2) and Art. 2(l). Even a lorry below the chosen combination threshold
qualifies on capacity if its trailer makes up the shortfall. -/
theorem trailer_closes_gap (p : Policy) (v : Vehicle) (l t k : Nat)
    (h : p.combination = .capacity k) (enough : k - l ≤ t) :
    p.admits { v with config := .lorryTrain l t } = true := by
  simp [Policy.admits, Configuration.loadKg, h, Limit.excludes]
  omega

/-! ## Responsibility and the Maltese derogation -/

/-- Art. 1(3). The count is of Maltese-registered goods road transport vehicles licensed
for international carriage of goods by road, not the entire fleet or vehicles sampled. -/
def ordinaryRegime (state : MemberState) (licensedMT : Nat) : Bool :=
  state != .malta || 400 < licensedMT

/-- Art. 1(1)-(3) and Art. 2(k). The State of the powered unit compiles statistics on
carriage and journeys, including unladen journeys, independently of the route. -/
def inScope (state : MemberState) (licensedMT : Nat) (p : Policy) (v : Vehicle) : Bool :=
  ordinaryRegime state licensedMT && v.motorRegister == some state &&
    !v.excluded && p.admits v

/-- Art. 1(2). Neither registration nor the choice to survey all sizes can
override a mandatory exclusion. -/
theorem exclusion_prevails (s : MemberState) (n : Nat) (p : Policy) {v : Vehicle}
    (h : v.excluded = true) : inScope s n p v = false := by
  simp [inScope, h]

/-- Art. 1(1) and Art. 2(k). Neither a change of plate status nor any foreign registration
of the trailer or semi-trailer transfers responsibility for the combination. -/
theorem registration_invariant (s : MemberState) (n : Nat) (p : Policy) (v : Vehicle)
    (plate : Bool) (towed : List (Option MemberState)) :
    inScope s n p { v with plateIssued := plate, towedRegisters := towed } =
      inScope s n p v := by
  rfl

/-- Art. 1(1) and Art. 2(k). Two States with different cut-offs cannot both be
responsible for the same vehicle. -/
theorem unique_state {s t : MemberState} {p q : Policy} {n : Nat} {v : Vehicle}
    (hs : inScope s n p v = true) (ht : inScope t n q v = true) : s = t := by
  simp only [inScope, Bool.and_eq_true, beq_iff_eq] at hs ht
  exact Option.some.inj (hs.1.1.2.symm.trans ht.1.1.2)

/-- Art. 1(3). At 400 or fewer, no vehicle is in Malta's ordinary survey population. -/
theorem malta_exempt {n : Nat} (h : n ≤ 400) (p : Policy) (v : Vehicle) :
    inScope .malta n p v = false := by
  simp [inScope, ordinaryRegime, Nat.not_lt.mpr h]

/-- Art. 1(3). Malta must send the actual count to Eurostat every year even when exempt.
Read the end of March as a fixed calendar date in the following year. Dates of submission
must be valid and follow the completed reference year. -/
def maltaCountCompliant (year licensedMT : Nat) (sent : Date) (reported : Nat) : Bool :=
  reported == licensedMT && decide sent.Valid && sent.year == year + 1 && sent.month ≤ 3

/-! ## Collection and applicable variables -/

/-- Art. 3(2), Annex I, A1, successive configurations. When the observed lorry or
tractor changes configuration, vehicle data must follow each journey. If that cannot
be recorded, the first laden journey's initial configuration or the most used one
may represent the survey period. -/
inductive ConfigurationReport where
  | perJourney | firstLaden | mostUsed | other
  deriving DecidableEq, Repr

/-- Art. 3(2), Annex I, A1. Applied only where configurations change. -/
def ConfigurationReport.acceptable (report : ConfigurationReport) (canRecord : Bool) : Bool :=
  match report with
  | .perJourney => true
  | .firstLaden | .mostUsed => !canRecord
  | .other => false

/-- Art. 3(1)-(2), Annex I, A2 and A3. Empty packaging counts as goods.
A mixed consignment containing dangerous goods uses the dangerous category. -/
inductive Cargo where
  | empty | emptyPackaging | ordinary | dangerous
  deriving DecidableEq, Repr

/-- Art. 3(2), Annex I, A2 and A3, Annex III. For a laden journey, count operations
beyond the first. A recognised collection or distribution round has its own code even
when represented by a single notional operation. -/
def journeyCode (cargo : Cargo) (additionalOperations : Nat) (round : Bool) : Nat :=
  if cargo == .empty then 4
  else if round then 3
  else if additionalOperations == 0 then 1 else 2

/-- Art. 3(2), Annex I, A2(5) and A3(7). Exclude kilometres carried by another mode
(e.g. a ferry). The second distance is a component of the first. -/
def roadKm (total carried : Nat) : Nat := total - carried

/-- Art. 3(2), Annex I, A2(5) and A3(7). Adding a ferry leg alone cannot increase
the distance reported for the road movement. -/
theorem ferry_invariant (total carried ferry : Nat) :
    roadKm (total + ferry) (carried + ferry) = roadKm total carried := by
  unfold roadKm
  omega

/-- Art. 3(2), Annex I, A2(7). At most five transit countries are coded per journey.
For longer lists use Eurostat's A2.7 guidance (section 10.1.3, p. 196): retain the
first two and last three in travel order. Input codes are assumed valid under Annex VII. -/
def transitCodes (codes : List String) : List String :=
  if codes.length ≤ 5 then codes else codes.take 2 ++ codes.drop (codes.length - 3)

/-- Art. 3(2), Annex I, A2(7). The cap limits the return, not the route. -/
theorem transit_count (codes : List String) :
    (transitCodes codes).length = min codes.length 5 := by
  unfold transitCodes
  split
  · omega
  · simp only [List.length_append, List.length_take, List.length_drop]
    omega

/-- Art. 3(1)-(2) and Art. 5(1), Annex I, Part 1. Groups of fields that may be required.
A field is listed in a return if supplied in every applicable record. Journey and
operation weights are gross weights, the latter by type of goods and loading pair.
Optional variables, including empty mileage, are not prerequisites. -/
inductive Field where
  -- A1(3)-(5), (7)-(9)
  | age | permissibleWeight | capacity | transportType | loadedKm | samplingWeight
  -- A2(1)-(7)
  | journeyType | journeyWeight | journeyStart | journeyEnd | journeyDistance
  | tonneKm | transitCountries
  -- A3(1)-(3), (5)-(7)
  | goodsDivision | goodsWeight | dangerCategory | goodsStart | goodsEnd | goodsDistance
  deriving DecidableEq, Repr

/-- Art. 3(1)-(2) and Art. 5(1), Annex I, A1-A3. The survey design and actual journeys
are inputs independent of the submitted fields. Unladen journeys need A2 data but
generate no A3 operation. Random sampling calls for a vehicle weighting. -/
def requiredFields (randomSample : Bool) (journeys : List Cargo) : List Field :=
  [.age, .permissibleWeight, .capacity, .transportType, .loadedKm] ++
  (if randomSample then [.samplingWeight] else []) ++
  (if journeys.isEmpty then [] else
    [.journeyType, .journeyWeight, .journeyStart, .journeyEnd, .journeyDistance,
     .tonneKm, .transitCountries]) ++
  (if journeys.any (· != .empty) then
    [.goodsDivision, .goodsWeight, .goodsStart, .goodsEnd, .goodsDistance] else []) ++
  (if journeys.contains .dangerous then [.dangerCategory] else [])

/-- Art. 3(3) and Art. 4, first paragraph. The method must avoid formalities at
intra-EU frontiers. Adequacy of precision given the national transport structure is
an external assessment under the technical rules, not inferred from sample size. -/
def methodCompliant (intraEUFormalities sufficientPrecision : Bool) : Bool :=
  !intraEUFormalities && sufficientPrecision

/-! ## Quarterly returns to Eurostat and dissemination -/

/-- Art. 5(3). A calendar quarter, numbered from one. -/
inductive Quarter where
  | q1 | q2 | q3 | q4
  deriving DecidableEq, Repr

/-- Art. 5(3). Observation period, separate from the date of transmission. -/
structure Observation where
  year : Nat
  quarter : Quarter
  deriving DecidableEq, Repr

/-- Art. 5(3). End of the observation quarter. -/
def Observation.lastDay (o : Observation) : Date :=
  match o.quarter with
  | .q1 => ⟨o.year, 3, 31⟩
  | .q2 => ⟨o.year, 6, 30⟩
  | .q3 => ⟨o.year, 9, 30⟩
  | .q4 => ⟨o.year, 12, 31⟩

/-- Art. 1(3) and Art. 5(1),(3). The series starts in Q1 1999, carried over from
Regulation 1172/98. This is not a reconstruction of past EU membership. -/
def returnDue (s : MemberState) (licensedMT : Nat) (o : Observation) : Bool :=
  ordinaryRegime s licensedMT && 1999 ≤ o.year

/-- Art. 5(3). Five calendar months, under Art. 3 of Regulation 1182/71, including
the last-day rule for a shorter month and the adjustment for non-working days. -/
def Observation.transmitBy (o : Observation) (hol : List Date) : Nat :=
  Reg1182_71.periodEnd hol o.lastDay (.months 5)

/-- Art. 6, first paragraph. The twelve months for dissemination run from the end of
the reference period itself, independently of when Eurostat received the data. -/
def disseminateBy (periodEnd : Date) (hol : List Date) : Nat :=
  Reg1182_71.periodEnd hol periodEnd (.months 12)

/-- Art. 5(3). Non-working days can never shorten the five-month allowance. -/
theorem full_five_months (o : Observation) (hol : List Date) :
    (o.lastDay.addMonths 5).toDays ≤ o.transmitBy hol :=
  Reg1182_71.lastDay_le_periodEnd hol o.lastDay (.months 5)

/-- Art. 5(3) and Art. 6. With the same holiday calendar, even shifts to working
days cannot reverse the order of transmission and dissemination deadlines. -/
theorem transmission_before_dissemination (o : Observation) (hol : List Date)
    (valid : o.lastDay.Valid) : o.transmitBy hol ≤ disseminateBy o.lastDay hol := by
  have raw : (o.lastDay.addMonths 5).toDays ≤ (o.lastDay.addMonths 12).toDays := by
    apply Date.toDays_le_of_key_le (Date.addMonths_valid valid 5) (Date.addMonths_valid valid 12)
    have h := Nat.le_trans (Date.addMonths_valid valid 5).2.2.2.2
      (daysInMonth_le (o.lastDay.addMonths 5).year (o.lastDay.addMonths 5).month)
    simp only [Date.key, Date.addMonths] at h ⊢
    omega
  have h := Reg1182_71.nextWorkingDay_mono hol raw
  have extend (a b c : Nat) (hab : a ≤ b) : max a c ≤ max b c := by omega
  exact extend _ _ (Reg1182_71.secondWorkingDay hol o.lastDay) h

/-- Art. 5(1),(3). Evidence for one quarter's transmission to Eurostat. The three
prohibited identifiers are checked independently. The date is that of the submission
for the completed observation period. -/
structure Return where
  sent : Date
  verified : Bool
  individual : Bool
  namePresent : Bool
  addressPresent : Bool
  registrationNumberPresent : Bool
  fields : List Field
  revisions : List Observation
  deriving Repr

/-- Art. 5(1). Aggregate-only or unverified returns fail even if anonymous. -/
def Return.dataOK (r : Return) : Bool :=
  r.verified && r.individual && !r.namePresent && !r.addressPresent && !r.registrationNumberPresent

/-- Art. 5(1),(3) and Art. 3(1)-(2). For a required return, check the date, records
and every applicable variable. `revisionsDue` is the set of previous quarters whose
provisional returns need updating on this occasion. Duplicates cannot fill gaps. -/
def Return.compliant (r : Return) (o : Observation) (hol : List Date)
    (randomSample : Bool) (journeys : List Cargo) (revisionsDue : List Observation) : Bool :=
  r.dataOK && decide r.sent.Valid && decide (o.lastDay < r.sent) &&
    decide (r.sent.toDays ≤ o.transmitBy hol) &&
    (requiredFields randomSample journeys).all (r.fields.contains ·) &&
    revisionsDue.all (r.revisions.contains ·)

/-- Art. 5(1). Timeliness and complete revisions cannot cure disclosure of even
one of the three prohibited identifiers. -/
theorem no_identifiers {r : Return} {o : Observation} {hol : List Date}
    {sample : Bool} {journeys : List Cargo} {due : List Observation}
    (h : r.compliant o hol sample journeys due = true) :
    r.namePresent = false ∧ r.addressPresent = false ∧ r.registrationNumberPresent = false := by
  simp only [Return.compliant, Return.dataOK, Bool.and_eq_true, Bool.not_eq_true'] at h
  grind

/-- Art. 5(1), second subparagraph. No required provisional quarter may be omitted. -/
theorem revision_included {r : Return} {o prev : Observation} {hol : List Date}
    {sample : Bool} {journeys : List Cargo} {due : List Observation}
    (h : r.compliant o hol sample journeys due = true) (hp : prev ∈ due) :
    prev ∈ r.revisions := by
  simp only [Return.compliant, Bool.and_eq_true, List.all_eq_true, List.contains_iff_mem] at h
  exact h.2 prev hp

/-- Art. 1(3) and Art. 5(1),(3). Failing to send a return is permissible only outside
the quarterly duty. This checks the duty, not the lawfulness of voluntary disclosures. -/
def quarterSatisfied (s : MemberState) (licensedMT : Nat) (o : Observation)
    (hol : List Date) (randomSample : Bool) (journeys : List Cargo)
    (revisionsDue : List Observation) (submission : Option Return) : Bool :=
  !returnDue s licensedMT o ||
    submission.any (fun r => r.compliant o hol randomSample journeys revisionsDue)

/-- Art. 1(3) and Art. 5(1),(3). For a quarter in the series the Maltese exception
is the only route to satisfying the duty without a transmission. -/
theorem no_return_iff (s : MemberState) (n : Nat) (o : Observation) (hy : 1999 ≤ o.year)
    (hol : List Date) (sample : Bool) (journeys : List Cargo) (due : List Observation) :
    quarterSatisfied s n o hol sample journeys due none = true ↔ s = .malta ∧ n ≤ 400 := by
  simp [quarterSatisfied, returnDue, ordinaryRegime, hy]

/-! ## Methodology, annual quality information and implementation reports -/

/-- Art. 7(1). The methods report to Eurostat is due no later than the actual first
quarterly transmission, even if that is early. Details of any substantial changes must
also be sent. This paragraph sets no separate numerical deadline for those details. -/
def methodsReported (firstReturn report : Date) (substantialChange detailsSent : Bool) : Bool :=
  decide firstReturn.Valid && decide report.Valid && decide (report ≤ firstReturn) &&
    (!substantialChange || detailsSent)

/-- Art. 7(2). For each year, the main results' reliability must be given to Eurostat
as standard error or confidence intervals. Both are acceptable together. -/
def annualQualityInfo (sampleSizes nonResponseRates standardError intervals : Bool) : Bool :=
  sampleSizes && nonResponseRates && (standardError || intervals)

/-- Art. 7(3). Commission reports to Parliament and Council recur every three years.
Index zero refers to the first report, due by the end of 2014. -/
def implementationReportDue (index : Nat) : Date := ⟨2014 + 3 * index, 12, 31⟩

/-- Art. 7(3). The evaluation covers data quality, collection methods and burdens
on both States and respondents. Where appropriate the report must include proposals
to revise the variables in light of related projects, including work on emissions. -/
def implementationReportContent (quality methods stateBurden respondentBurden
    proposalsAppropriate proposalsIncluded : Bool) : Bool :=
  quality && methods && stateBurden && respondentBurden &&
    (!proposalsAppropriate || proposalsIncluded)

/-! ## Delegated and implementing acts -/

/-- Art. 11. The recast entered into force on the twentieth day following publication,
independently of the earlier start of the series under Art. 5(3). -/
def inForceFrom : Date :=
  OfficialJournal.entryIntoForce ⟨2012, 2, 3⟩ (some .twentiethDay)

/-- Art. 3(4). The Commission may update the list of variables in Part 1 of Annex I
without changing optionality, or adapt Annexes II-VII. The methodological appendix
in Part 2 is outside this power. -/
inductive Amendment where
  | variableList (changesOptionality : Bool)
  | methodology
  | classification (annex : Nat)
  deriving DecidableEq, Repr

/-- Art. 3(4). Assume necessity for economic and technical developments is assessed
externally. Significant additional burdens on either group bar the amendment. -/
def Amendment.withinPower (a : Amendment) (necessaryForDevelopments
    burdensStates burdensRespondents : Bool) : Bool :=
  necessaryForDevelopments && !burdensStates && !burdensRespondents &&
    match a with
    | .variableList change => !change
    | .methodology => false
    | .classification n => 2 ≤ n && n ≤ 7

/-- Art. 8(2). Index zero is the first five-year term from 23 February 2012.
Use the five-year anniversary for each nominal end. The nine- and three-month
cut-offs are counted backwards without working-day adjustment. The report recurs
with each renewal, consistent with COM(2026) 238, CELEX 52026DC0238, which records
two renewals and no exercise of this power as of that report. -/
def delegationTermEnd (term : Nat) : Date := inForceFrom.addMonths (60 * term + 60)

/-- Art. 8(2). The Commission reports nine months before each term ends. -/
def delegationReportBy (term : Nat) : Date := inForceFrom.addMonths (60 * term + 51)

/-- Art. 8(2). Either institution can prevent tacit renewal. The earliest objection
by Parliament or Council, if any, must come at least three months before expiry.
Assume the power is still in force and all dates supplied here are valid. -/
def tacitRenewal (term : Nat) (firstOpposition : Option Date) : Bool :=
  !firstOpposition.any (fun d => decide (d ≤ inForceFrom.addMonths (60 * term + 57)))

/-- Art. 8(3). Revocation by Parliament or Council ends the specified power on the
day after publication or a specified later day. It leaves acts already in force intact. -/
def revocationEffective (published : Date) (specified : Option Date) : Nat :=
  max (published.toDays + 1) ((specified.map Date.toDays).getD 0)

/-- Art. 8(4)-(5). From the simultaneous notification to Parliament and Council
upon adoption, allow two months, extended once by a further two at either's request. -/
def objectionDeadline (hol : List Date) (notification : Date)
    (parliamentExtends councilExtends : Bool) : Nat :=
  Reg1182_71.periodEnd hol notification
    (.months (if parliamentExtends || councilExtends then 4 else 2))

/-- Art. 8(5). On the day of assessment after notification, an objection lodged in
time by either institution blocks entry. Before the period expires both must have
expressly waived objection. The flags describe responses already made by then. -/
def scrutinyCleared (today : Date) (deadline : Nat)
    (timelyObjection parliamentWaives councilWaives : Bool) : Bool :=
  !timelyObjection && (deadline < today.toDays || (parliamentWaives && councilWaives))

/-- Art. 8(5). One waiver alone never suffices while the period is running. -/
theorem both_waivers_required {today : Date} {deadline : Nat} {objection ep council : Bool}
    (running : today.toDays ≤ deadline)
    (cleared : scrutinyCleared today deadline objection ep council = true) :
    ep = true ∧ council = true := by
  simp [scrutinyCleared, Nat.not_lt.mpr running] at cleared
  exact cleared.2

/-- Art. 4, second paragraph, Art. 5(2) and Art. 6, second paragraph. The Commission
must adopt implementing rules on precision, transmission arrangements (including
tables where appropriate), and dissemination (including structure and content). -/
inductive ImplementingRule where
  | precision | transmission | dissemination
  deriving DecidableEq, Repr

/-- Art. 9(1)-(2). For each mandate the European Statistical System Committee uses
the examination procedure in Art. 5 of Regulation 182/2011. Ordinary statistical
measures have no special bar on adoption in the absence of an opinion. -/
def ImplementingRule.outcome (_rule : ImplementingRule) (committee : Ballot)
    (appeal : Option Ballot := none) : Comitology.Outcome :=
  Comitology.finalOutcome { subject := .other } committee appeal

/-! ## Repeal and references -/

/-- Art. 10 and Annex IX. After the repeal of Regulation 1172/98, map a reference
to an old article (and, where split, a paragraph or indent) to the recast article.
For Art. 2, positions 1-14 correspond to letters (a)-(n). Zero denotes an unsplit
article. No counterpart is inferred just because the new numbering overlaps. -/
def successor (article part : Nat) : Option (Nat × Nat) :=
  match article with
  | 1 | 3 | 4 | 6 => some (article, part)
  | 2 => if 1 ≤ part && part ≤ 14 then some (2, part) else none
  | 5 => if 1 ≤ part && part ≤ 3 then some (5, part) else none
  | 7 => if 1 ≤ part && part ≤ 2 then some (7, part) else none
  | 10 => if 1 ≤ part && part ≤ 2 then some (9, part) else none
  | 12 => some (11, part)
  | _ => none

/-- Art. 10 and Annex IX. Annexes A-G of Regulation 1172/98 map to Annexes I-VII. -/
def successorAnnex (letter : Char) : Option Nat :=
  if 'A' ≤ letter && letter ≤ 'G' then some (letter.toNat - 'A'.toNat + 1) else none

/-! ## Areas, precision and notification (Arts. 3, 4 and 8, completed) -/

/-- Art. 3(1): the three areas for which data are compiled; Art. 3(2): their variables,
    definitions and breakdown levels are in Annexes I to VII (Annex data). -/
inductive Area where
  | vehicle | journey | goods
  deriving DecidableEq, Repr

/-- Art. 3(1): the fields of `Field` grouped by area (Annex I, A1 to A3). -/
def Field.area : Field → Area
  | .age | .permissibleWeight | .capacity | .transportType | .loadedKm | .samplingWeight => .vehicle
  | .journeyType | .journeyWeight | .journeyStart | .journeyEnd | .journeyDistance | .tonneKm
  | .transitCountries => .journey
  | .goodsDivision | .goodsWeight | .dangerCategory | .goodsStart | .goodsEnd
  | .goodsDistance => .goods

/-- Art. 4, first paragraph: the qualities the results must allow the Commission to have. -/
inductive Quality where
  | comparable | reliable | synchronised | regular | comprehensive
  deriving DecidableEq, Repr

/-- Art. 4, first paragraph: results are sufficiently precise when all five qualities are met,
    account being taken of the structure of road transport in the Member State (an input to
    the assessment under the implementing rules). -/
def sufficientlyPrecise (met : List Quality) : Bool :=
  [Quality.comparable, .reliable, .synchronised, .regular, .comprehensive].all (· ∈ met)

theorem precision_needs_all :
    sufficientlyPrecise [.comparable, .reliable, .synchronised, .regular] = false := by decide

/-- Art. 8(4): a delegated act is notified to Parliament and Council simultaneously; the
    objection period of Art. 8(5) runs from that common date. -/
def notificationSimultaneous (toParliament toCouncil : Date) : Bool := toParliament == toCouncil

/-- Art. 8(4) and (5): the period runs from the common notification date only when it is
    simultaneous; otherwise the Commission has not complied with Art. 8(4). -/
def scrutinyStart (toParliament toCouncil : Date) : Option Date :=
  if notificationSimultaneous toParliament toCouncil then some toParliament else none

end EuLaw.Statistics.RoadFreight
