import EuLawLean.Institutions.Comitology
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026
import EuLawLean.Time.Reg1182_71

/-!
# Directive 2006/1/EC on goods vehicles hired without drivers

OJ L 33, 4.2.2006, p. 82, CELEX 32006L0001, <https://eur-lex.europa.eu/eli/dir/2006/1/oj>.
Consolidated text 02006L0001-20220605, <https://eur-lex.europa.eu/eli/dir/2006/1/2022-06-05/eng>,
as amended by Directive (EU) 2022/738, <https://eur-lex.europa.eu/eli/dir/2022/738/oj>.
The amended regime is modelled throughout. The transposition deadline was 6 August 2023
(Art. 2(1) of Directive 2022/738). The old own-account weight exception has disappeared.

* Art. 1 and Art. 2 distinguish the hiring transaction, the substantive conditions of use and
  the evidence available at a check. Applicability and compliance under Regulations 1071/2009
  and 1072/2009 are separate inputs. No licence or cabotage entitlement is inferred.
* Art. 3 gives equal treatment at home. Only the State of establishment may invoke the four
  options, and only for a vehicle registered or put into circulation under another Member
  State's law. The place of signing the contract plays no role. A failed minimum is reported
  separately from a use outside a lawful national limit.
* Art. 4 preserves more liberal rules. The result concerns hire alone. The subjects reserved by
  Art. 5 (market organisation and capacity, carriage prices and conditions, hire prices, imports
  and access to the lessor's occupation) are listed, without prejudice to Arts. 2 and 3.
* Art. 3a distinguishes register and cooperation duties from permission to drive. Art. 5a,
  Art. 5b and Art. 7 cover reporting, the advisory procedure and entry into force. Art. 5 (reserved
  subjects), Art. 6 (repeal of 84/647 with Annex I, Part B) and Art. 8 (addressees) close the
  module. The technical implementing specifications and the detail of the Annex II correlation
  table are omitted.

The clock for Art. 3(2)(a) is one continuous spell for this undertaking and vehicle within
one calendar year. Use the first day of the current annual spell, starting a fresh assessment
in a new year. National rules for aggregating interrupted spells are outside the model.
For both duration options the event day is excluded and the anniversary is included
(Regulation 1182/71, Art. 3(1) and (2)). No working-day extension is applied to periods of use
or hire. A term runs from its own start, which can differ from first circulation and first use.
-/

namespace EuLaw.Transport.HiredVehicles

open EuLaw.Time
open EuLaw.Time.Reg1182_71 (Period periodEndDate)
open EuLaw.Institutions

/-! ## The transaction and the evidence -/

/-- Art. 1(a). The four eligible forms still have to be intended exclusively for goods. -/
inductive VehicleKind where
  | motor | trailer | semiTrailer | combination | other
  deriving DecidableEq, Repr

/-- Art. 1(b). Both forms of carriage of goods by road qualify. -/
inductive Carriage where
  | hireOrReward | ownAccount | other
  deriving DecidableEq, Repr

/-- Art. 1(b). A determined hire term, with an inclusive last day. -/
structure Term where
  start : Date
  last : Date

/-- Art. 1(b) and Art. 2(1)(c). Check that the use takes place during a real hire term. -/
def Term.active (t : Term) (day : Date) : Bool :=
  decide (t.start.Valid ∧ t.last.Valid ∧ day.Valid ∧ t.start ≤ day ∧ day ≤ t.last)

/-- Art. 1(a) and (b). A missing term denotes an indefinite arrangement. -/
structure Hire where
  home : MemberState
  kind : VehicleKind
  goodsOnly : Bool
  carriage : Carriage
  suppliedUnderContract : Bool
  forPayment : Bool
  term : Option Term

/-- Art. 1. The contract is with the undertaking making the vehicle available. -/
def Hire.inScope (h : Hire) (day : Date) : Bool :=
  h.kind != .other && h.goodsOnly && h.carriage != .other &&
    h.suppliedUnderContract && h.forPayment && h.term.any (·.active day)

/-- Art. 2(1)(a). A Regulation that does not apply creates no additional condition. -/
inductive Compliance where
  | inapplicable | met | breached
  deriving DecidableEq, Repr

/-- Art. 2(1)(a) to (d). `state` identifies the law under which the vehicle is currently
registered or put into circulation. `none` means that no compliant EU basis is established. -/
structure Use where
  hire : Hire
  day : Date
  state : Option MemberState
  reg1071 : Compliance
  reg1072 : Compliance
  vehicleAloneWithoutDriver : Bool
  sameSupplierDrivingService : Bool
  sameSupplierAccompanyingService : Bool
  exclusiveThroughout : Bool
  drivenByUserPersonnel : Bool

/-- Art. 2(1). Substantive conditions, independently of what the driver can present. -/
def Use.qualifies (u : Use) : Bool :=
  u.hire.inScope u.day && u.state.isSome && u.reg1071 != .breached &&
    u.reg1072 != .breached && u.vehicleAloneWithoutDriver &&
    !u.sameSupplierDrivingService && !u.sameSupplierAccompanyingService &&
    u.exclusiveThroughout && u.drivenByUserPersonnel

/-- Art. 2(2)(a) and (b). The parties are lessor and lessee or employer and employee. -/
structure Extract where
  certified : Bool
  bothPartiesNamed : Bool
  dated : Bool
  durationGiven : Bool

/-- Art. 2(2)(a) and (b). The common particulars of a certified extract. -/
def Extract.complete (e : Extract) : Bool :=
  e.certified && e.bothPartiesNamed && e.dated && e.durationGiven

/-- Art. 2(2), final sentence. The authority must be competent and the substitute equivalent. -/
structure Substitute where
  needed : Bool
  equivalent : Bool
  issuedByCompetentAuthority : Bool

/-- Art. 2(2), final sentence. Substitution is available only if needed. -/
def Substitute.accepted (s : Substitute) : Bool :=
  s.needed && s.equivalent && s.issuedByCompetentAuthority

/-- Art. 2(2)(a). Only the hire extract needs a vehicle identifier. -/
inductive HireProof where
  | contract
  | extract (details : Extract) (vehicleIdentified : Bool)
  | substitute (document : Substitute)

/-- Art. 2(2)(b). A recent pay slip is an alternative to employment papers. -/
inductive DriverProof where
  | employmentContract
  | extract (details : Extract)
  | paySlip (recent : Bool)
  | substitute (document : Substitute)

/-- Art. 2(2)(a) and final sentence. -/
def HireProof.accepted : HireProof → Bool
  | .contract => true
  | .extract e identified => e.complete && identified
  | .substitute s => s.accepted

/-- Art. 2(2)(b) and final sentence. -/
def DriverProof.accepted : DriverProof → Bool
  | .employmentContract => true
  | .extract e => e.complete
  | .paySlip recent => recent
  | .substitute s => s.accepted

/-- Art. 2(2). Each document presented on board can have its own medium. -/
inductive OnBoard (α : Type) where
  | missing
  | paper (doc : α)
  | electronic (doc : α)

/-- Art. 2(2). The same content test applies in both media. -/
def OnBoard.check {α : Type} (accept : α → Bool) : OnBoard α → Bool
  | .missing => false
  | .paper doc | .electronic doc => accept doc

/-- Art. 2(2). The driver's identity relative to the hirer determines the second burden. -/
structure Evidence where
  hire : OnBoard HireProof
  driverIsHirer : Bool
  driver : OnBoard DriverProof

/-- Art. 2(2)(a) and (b). The driver who hired the vehicle still needs the hire document. -/
def Evidence.sufficient (e : Evidence) : Bool :=
  e.hire.check HireProof.accepted && (e.driverIsHirer || e.driver.check DriverProof.accepted)

/-- Art. 2(2)(b). Only the hirer can satisfy the test with no employment evidence on board. -/
theorem without_driver_papers (h : OnBoard HireProof) (same : Bool) :
    (Evidence.mk h same .missing).sufficient = true ↔
      h.check HireProof.accepted = true ∧ same = true := by
  simp [Evidence.sufficient, OnBoard.check]

/-- Art. 2(1)(b). A separate personnel service from the supplier defeats a bare hire even
if the hire agreement itself covers no driver. -/
theorem service_excludes (u : Use)
    (h : u.sameSupplierDrivingService = true ∨ u.sameSupplierAccompanyingService = true) :
    u.qualifies = false := by
  rcases h with h | h <;> simp [Use.qualifies, h]

/-! ## The two fleet counts -/

/-- Art. 3(2)(c). Each vehicle in the undertaking's overall fleet at a given date.
Eligibility means a goods vehicle at its disposal under Regulation 1071/2009, Art. 5(1)(g).
The State of registration or lawful circulation is a separate filter. -/
structure FleetVehicle where
  eligibleGoodsVehicle : Bool
  state : Option MemberState

/-- Art. 3(2)(c), first and last clauses. Only qualifying home vehicles form the denominator. -/
def domesticCount (home : MemberState) (fleet : List FleetVehicle) : Nat :=
  fleet.countP fun v => v.eligibleGoodsVehicle && v.state == some home

/-- Art. 3(2)(c). The State chooses the reference date for the domestic denominator. -/
inductive Census where
  | priorYearEnd | firstUse
  deriving DecidableEq, Repr

/-- Art. 3(2)(c). The previous year is relative to the beginning of use. -/
def Census.date (firstUse : Date) : Census → Date
  | .priorYearEnd => ⟨firstUse.year - 1, 12, 31⟩
  | .firstUse => firstUse

/-- Art. 3(2)(c). Integer reading of "at least 25 %". The least whole number meeting the
inequality is the ceiling. The separate one-vehicle guarantee concerns overall fleets of
two or three, even when the counted domestic fleet is empty. -/
def minimumHires (domestic overall : Nat) : Nat :=
  max ((domestic + 3) / 4) (if 1 < overall ∧ overall < 4 then 1 else 0)

/-- Art. 3(2)(c). Exact equivalence to the percentage and the small-fleet proviso.
This also proves minimality among all permissible whole-number ceilings. -/
theorem cap_iff (domestic overall cap : Nat) :
    minimumHires domestic overall ≤ cap ↔
      domestic ≤ 4 * cap ∧ (1 < overall ∧ overall < 4 → 1 ≤ cap) := by
  unfold minimumHires
  split <;> omega

/-- Art. 3(2)(c). Rounding a non-integral quarter down always falls short. -/
theorem rounding_down_fails (domestic overall : Nat) (h : domestic % 4 ≠ 0) :
    domestic / 4 < minimumHires domestic overall := by
  unfold minimumHires
  omega

/-- Art. 3(2)(c). More eligible domestic vehicles cannot lower the floor at fixed overall size. -/
theorem minimum_mono {a b : Nat} (overall : Nat) (h : a ≤ b) :
    minimumHires a overall ≤ minimumHires b overall := by
  unfold minimumHires
  omega

/-- Art. 3(2)(c). For a domestic subset of a two- or three-vehicle fleet the floor is exactly
one. The subset hypothesis matters if the two counts come from different dates. -/
theorem small_fleet (domestic overall : Nat) (sub : domestic ≤ overall)
    (lo : 1 < overall) (hi : overall < 4) : minimumHires domestic overall = 1 := by
  unfold minimumHires
  split <;> omega

/-- Art. 3(2)(c). A national ceiling in whole vehicles for the undertaking being assessed. -/
structure FleetLimit where
  census : Census
  cap : Nat

/-- Art. 3(2). The observations for one vehicle and undertaking. `firstUse` is the first day
of use, `annualStart` starts this year's continuous spell in the home territory and
`circulation` starts the period before home registration. `foreignHires` includes the
vehicle under assessment. Fleet snapshots contain each vehicle once. -/
structure History where
  firstUse : Date
  annualStart : Date
  circulation : Date
  foreignHires : Nat
  fleet : Date → List FleetVehicle

/-- Art. 3(2)(c). We read the date choice as qualifying the domestic denominator and assess
the undertaking's overall size at first use. A historical domestic count need not be a
subset of that later fleet. -/
def FleetLimit.minimum (f : FleetLimit) (home : MemberState) (h : History) : Nat :=
  let domestic := domesticCount home (h.fleet (f.census.date h.firstUse))
  minimumHires domestic (h.fleet h.firstUse).length

/-! ## Optional national restrictions -/

/-- Art. 3(2)(a) and (b). A State choosing a period may separately cap the hire term at
that period. The units are whole consecutive months in (a) and calendar days in (b). -/
structure Limit where
  length : Nat
  capContract : Bool

/-- Art. 3(2)(a) and (b). Compare the spell and, only if required, the entire contract
to the same national period measured from their respective starting dates. -/
def Limit.permits (l : Limit) (unit : Nat → Period) (since day : Date) (term : Term) : Bool :=
  let p := unit l.length
  decide (since.Valid ∧ since ≤ day ∧ day.toDays ≤ p.lastDay since) &&
    (!l.capContract || decide (term.last.toDays ≤ p.lastDay term.start))

/-- Art. 3(2)(a) and (b). Without the additional national choice, a longer agreement cannot
change the result of the period test. Scope and actual use during the term are checked apart. -/
theorem no_contract_cap (n : Nat) (unit : Nat → Period) (since day : Date) (a b : Term) :
    (Limit.mk n false).permits unit since day a =
      (Limit.mk n false).permits unit since day b := by
  simp [Limit.permits]

/-- Art. 3(2)(b). A mandatory contract cap tied to registration entails a day bound
even if actual circulation in the State lasts only one day. -/
theorem registration_cap_bounds_term (n : Nat) (since day : Date) (t : Term)
    (h : (Limit.mk n true).permits Period.days since day t = true) :
    t.last.toDays ≤ t.start.toDays + n := by
  simp [Limit.permits, Period.lastDay] at h
  exact of_decide_eq_true h.2

/-- Art. 3(2)(a) to (d). Absence of each option leaves that aspect unrestricted. The
own-account option records whether the particular operation falls under a national limit. -/
structure Policy where
  useMonths : Option Limit := none
  registrationDays : Option Limit := none
  fleetLimit : Option FleetLimit := none
  ownAccountExcluded : Bool := false

/-- Art. 3(2)(a) to (c). Audit the State's choices before applying them to this undertaking.
The consecutive-month unit rules out adding together unrelated short windows. -/
def Policy.respectsMinima (p : Policy) (home : MemberState) (h : History) : Bool :=
  p.useMonths.all (fun l => decide (2 ≤ l.length)) &&
    p.registrationDays.all (fun l => decide (30 ≤ l.length)) &&
    p.fleetLimit.all (fun f => decide (f.minimum home h ≤ f.cap))

/-- Art. 3(2)(a) to (d). Apply the individual restrictions while the vehicle is foreign.
Re-registration at home changes the current State in `Use` and takes it out of this test. -/
def Policy.permits (p : Policy) (u : Use) (h : History) (t : Term) : Bool :=
  p.useMonths.all (fun l =>
    h.annualStart.year == u.day.year && l.permits Period.months h.annualStart u.day t) &&
  p.registrationDays.all (fun l => l.permits Period.days h.circulation u.day t) &&
  p.fleetLimit.all (fun f => decide (h.foreignHires ≤ f.cap)) &&
  !(p.ownAccountExcluded && u.hire.carriage == .ownAccount)

/-- Art. 3(2)(c). Under a lawful ceiling even the smallest compliant allowance suffices
for any proposed count up to the guaranteed minimum. Other options remain independent. -/
theorem lawful_cap_protects (p : Policy) (home : MemberState) (h : History) (f : FleetLimit)
    (chosen : p.fleetLimit = some f) (valid : p.respectsMinima home h = true)
    (within : h.foreignHires ≤ f.minimum home h) : h.foreignHires ≤ f.cap := by
  simp [Policy.respectsMinima, chosen] at valid
  exact Nat.le_trans within valid.2

/-- Art. 3(2)(d). An own-account restriction cannot affect carriage for hire or reward. -/
theorem own_account_only (p : Policy) (u : Use) (h : History) (t : Term)
    (reward : u.hire.carriage = .hireOrReward) :
    { p with ownAccountExcluded := true }.permits u h t = p.permits u h t := by
  have distinct : (Carriage.hireOrReward == Carriage.ownAccount) = false := by decide
  simp [Policy.permits, reward, distinct]

/-! ## Whose obligation, and on what terms? -/

/-- Art. 2 and Art. 3. A missing guarantee is not a prohibition. In particular a defective
national rule does not decide the outcome under a corrected rule. -/
inductive Treatment where
  | outsideConditions | evidenceMissing | admit | likeOwned | invalidHistory | invalidPolicy | limited
  deriving DecidableEq, Repr

/-- Art. 3(2)(a) to (c). Input checks for the observations each selected rule actually uses.
A zero count cannot include the vehicle being assessed. Incoherent inputs do not establish
a breach by the State or a restriction on the undertaking. -/
def Policy.coherent (p : Policy) (u : Use) (h : History) (t : Term) : Bool :=
  p.useMonths.all (fun _ => decide (h.annualStart.Valid ∧ t.start ≤ h.annualStart ∧
    h.annualStart ≤ u.day ∧ h.annualStart.year = u.day.year)) &&
  p.registrationDays.all (fun _ => decide (h.circulation.Valid ∧ t.start ≤ h.circulation ∧
    h.circulation ≤ u.day)) &&
  p.fleetLimit.all (fun _ => decide (h.firstUse.Valid ∧ t.start ≤ h.firstUse ∧
    h.firstUse ≤ u.day ∧ 1 ≤ h.foreignHires))

/-- Art. 2(1) and (2) and Art. 3(1) and (2). Assess a documented use in the territory of
`authority`. A host State cannot invoke the establishment State's options. At home the same
conditions as for owned vehicles apply, subject to valid options for foreign vehicles. -/
def assess (authority : MemberState) (u : Use) (e : Evidence) (p : Policy) (h : History) :
    Treatment :=
  if !u.qualifies then .outsideConditions
  else if !e.sufficient then .evidenceMissing
  else if authority != u.hire.home then .admit
  else if u.state == some u.hire.home then .likeOwned
  else if !u.hire.term.any (p.coherent u h) then .invalidHistory
  else if !p.respectsMinima u.hire.home h then .invalidPolicy
  else if u.hire.term.any (p.permits u h) then .likeOwned
  else .limited

/-- Art. 2(1) and (2). Every documented qualifying use in a host State is protected,
irrespective of registration in the State of establishment or any national options. -/
theorem host_must_admit (authority : MemberState) (u : Use) (e : Evidence)
    (p : Policy) (h : History) (host : authority ≠ u.hire.home)
    (q : u.qualifies = true) (docs : e.sufficient = true) :
    assess authority u e p h = .admit := by
  simp [assess, q, docs, host]

/-- Art. 3(1). A home-registered vehicle cannot be subjected to the foreign-vehicle limits. -/
theorem domestic_parity (u : Use) (e : Evidence) (p : Policy) (h : History)
    (localVehicle : u.state = some u.hire.home) (q : u.qualifies = true)
    (docs : e.sufficient = true) :
    assess u.hire.home u e p h = .likeOwned := by
  simp [assess, q, docs, localVehicle]

/-- Art. 3(1) and (2). In the absence of national options, the documented home right is
independent of the registering Member State, fleet size and duration of the hire. -/
theorem unrestricted_parity (u : Use) (e : Evidence) (h : History)
    (q : u.qualifies = true) (docs : e.sufficient = true) :
    assess u.hire.home u e {} h = .likeOwned := by
  cases ht : u.hire.term with
  | none => simp [Use.qualifies, Hire.inScope, ht] at q
  | some t => simp [assess, q, docs, Policy.coherent, Policy.respectsMinima, Policy.permits, ht]

/-- Art. 4, read with Art. 2 and Art. 3. Is there a positive basis for using a hired vehicle?
`ownedAllowed` gives the ordinary result for an owned vehicle. `moreLiberal` supplies an
independent favourable national rule. False means no positive basis was established here. -/
def Treatment.protectedUse (r : Treatment) (ownedAllowed moreLiberal : Bool) : Bool :=
  moreLiberal || r == .admit || (r == .likeOwned && ownedAllowed)

/-- Art. 4. A less restrictive national basis survives every result of the Directive test. -/
theorem liberal_rule_preserved (r : Treatment) (ownedAllowed : Bool) :
    r.protectedUse ownedAllowed true = true := by
  simp [Treatment.protectedUse]

/-! ## Registration, assistance and review -/

/-- Art. 3a(1). The number must be recorded for hire or reward. An own-account operation
alone creates no such duty. The undertaking can also carry for reward on other journeys. -/
def registerRequired (u : Use) (alsoForReward : Bool) : Bool :=
  u.hire.inScope u.day && (u.hire.carriage == .hireOrReward || alsoForReward)

/-- Art. 3a(1), (3), (7) and (9). The Art. 16 processing safeguards refer to Regulation
1071/2009, Art. 16(2)(g), third and fifth subparagraphs of (2), and (3) and (4). -/
structure Register where
  numberEntered : Bool
  roadsideAccess : Bool
  article16Safeguards : Bool
  exchanged : Bool
  throughERRU : Bool

/-- Art. 3a(1), (3), (7) and (9). Entry and access are independent of whether the
registration data were actually exchanged through the interconnected registers. -/
def Register.compliant (r : Register) (u : Use) (alsoForReward : Bool) : Bool :=
  !registerRequired u alsoForReward ||
    (r.numberEntered && r.roadsideAccess && r.article16Safeguards &&
      (!r.exchanged || r.throughERRU))

/-- Art. 3a(1) and (9). Entering a number without making it accessible at roadside checks
cannot discharge the register duty. -/
theorem roadside_access_required (r : Register) (u : Use) (alsoForReward : Bool)
    (required : registerRequired u alsoForReward = true)
    (ok : r.compliant u alsoForReward = true) : r.roadsideAccess = true := by
  simp [Register.compliant, required] at ok
  exact ok.1.1.2

/-- Art. 3a(2) and (4) to (6). Facts about an instance of mutual assistance. -/
structure Assistance where
  contactPointDesignated : Bool
  promptHelpAndInformation : Bool
  chargeInCents : Nat
  usedOnlyAsRequested : Bool
  processesPersonalData : Bool
  directivePurposeOnly : Bool
  gdprCompliant : Bool
  requestBlocksLawfulMeasures : Bool

/-- Art. 3a(2) and (4) to (6). Purpose limitation for requested information is general.
The additional processing conditions attach to personal data. A request cannot block
lawful investigation or prevention measures. -/
def Assistance.compliant (a : Assistance) : Bool :=
  a.contactPointDesignated && a.promptHelpAndInformation && a.chargeInCents == 0 &&
    a.usedOnlyAsRequested && (!a.processesPersonalData ||
      (a.directivePurposeOnly && a.gdprCompliant)) && !a.requestBlocksLawfulMeasures

/-- Art. 3a(8). Fourteen months run from adoption of the common risk formula on 2 May 2022
(Implementing Regulation (EU) 2022/695, <https://eur-lex.europa.eu/eli/reg_impl/2022/695/oj>).
Apply Regulation 1182/71, Art. 3(4) and (5), using the Commission's holiday calendar. -/
def implementationDeadline (holidays : List Date) : Date :=
  periodEndDate holidays ⟨2022, 5, 2⟩ (.months 14)

/-- Art. 3a(8) and Art. 5b(1) and (2). The committee under Regulation 165/2014, Art. 42(1),
acts under Regulation 182/2011, Art. 4. A negative advisory opinion is not a veto. -/
def committeeResult (ballot : Ballot) : Comitology.Opinion × Comitology.Outcome :=
  (Comitology.advisoryOpinion ballot, Comitology.advisoryOutcome ballot)

/-- Art. 3a(8) and Art. 5b. Check timely adoption of minimum register data requirements
and roadside access functions. Conformity with Regulation 1071/2009, Art. 16(6), and proper
consultation of the Art. 42(1) committee, including consideration of its advice, are inputs. -/
def implementingActsCompliant (holidays : List Date) (adopted : Date)
    (minimumData roadsideFunctions art16Conformity consulted : Bool) : Bool :=
  decide (adopted.Valid ∧ adopted ≤ implementationDeadline holidays) &&
    minimumData && roadsideFunctions && art16Conformity && consulted

/-- Art. 5a. The Commission must report to both recipients, address the listed effects,
then assess the need for further measures. No particular legislative proposal is prescribed. -/
structure Review where
  submitted : Date
  toParliament : Bool
  toCouncil : Bool
  implementationAndEffects : Bool
  vehiclesHiredInOtherStates : Bool
  roadSafety : Bool
  environment : Bool
  taxRevenue : Bool
  cabotageEnforcement : Bool
  needForMeasuresAssessed : Bool

/-- Art. 5a. The fixed date of 7 August 2027 governs submission. No separate deadline
is inferred for the subsequent assessment. -/
def Review.compliant (r : Review) : Bool :=
  decide (r.submitted.Valid ∧ r.submitted ≤ (⟨2027, 8, 7⟩ : Date)) &&
    r.toParliament && r.toCouncil && r.implementationAndEffects &&
    r.vehiclesHiredInOtherStates && r.roadSafety && r.environment &&
    r.taxRevenue && r.cabotageEnforcement && r.needForMeasuresAssessed

/-- Art. 7. Twentieth day after publication of the codifying Directive in OJ L 33. -/
def entryIntoForce : Date :=
  OfficialJournal.entryIntoForce ⟨2006, 2, 4⟩ (some .twentiethDay)

/-- Art. 7. This is the original entry into force, before the amendment of 2022. -/
theorem original_entry : entryIntoForce = ⟨2006, 2, 24⟩ := by decide

/-! ## Reserved subjects, repeal and addressees (Arts. 5, 6 and 8) -/

/-- Art. 5: the subjects whose rules the Directive does not affect, without prejudice to
    Arts. 2 and 3. -/
inductive ReservedSubject where
  /-- Market organisation for carriage for hire or reward and on own account, in particular
      market access and quota restrictions on road capacities. -/
  | marketOrganisation
  /-- Prices and conditions for the carriage of goods by road. -/
  | carriagePricesAndConditions
  /-- The formation of hire prices. -/
  | hirePrices
  /-- The import of vehicles. -/
  | vehicleImports
  /-- Access to the activity or occupation of road-vehicle lessor. -/
  | lessorAccess
  deriving DecidableEq, Repr

/-- Art. 5: the five reserved subjects. -/
def reservedSubjects : List ReservedSubject :=
  [.marketOrganisation, .carriagePricesAndConditions, .hirePrices, .vehicleImports, .lessorAccess]

/-- Art. 5: a national rule on a reserved subject is not affected by the Directive, unless it
    restricts the use of hired vehicles in a way that Arts. 2 and 3 forbid ("without prejudice
    to Articles 2 and 3"). `conflictsWithArts2And3` is that finding. -/
def nationalRuleUnaffected (_s : ReservedSubject) (conflictsWithArts2And3 : Bool) : Bool :=
  !conflictsWithArts2And3

/-- Art. 5: the reservation never protects a rule contrary to Arts. 2 and 3. -/
theorem reserved_yields_to_arts2_3 (s : ReservedSubject) :
    nationalRuleUnaffected s true = false := rfl

/-- Art. 6 and Annex I, Part A: Directive 84/647/EEC, as amended by Directive 90/398/EEC, is
    repealed. Part B: the transposition time limits that the repeal leaves intact. -/
inductive RepealedDirective where
  | d84_647 | d90_398
  deriving DecidableEq, Repr

/-- Annex I, Part B: time limits for transposition. -/
def RepealedDirective.transpositionLimit : RepealedDirective → Date
  | .d84_647 => ⟨1986, 6, 30⟩
  | .d90_398 => ⟨1990, 12, 31⟩

/-- Art. 6, first paragraph: the repeal is without prejudice to the Member States' obligations
    on those time limits: a failure to transpose before them remains a breach. -/
def breachedOldDeadline (d : RepealedDirective) (transposedOn : Date) : Bool :=
  decide (d.transpositionLimit < transposedOn)

/-- Art. 6, second paragraph and Annex II: references to Directive 84/647/EEC are read as
    references to this Directive, through the correlation table. -/
def referenceTarget (toRepealed : Bool) : String :=
  if toRepealed then "Directive 2006/1/EC (Annex II correlation table)" else "unchanged"

/-- Art. 8: the Directive is addressed to the Member States. -/
def addressees : List String := ["Member States"]

/-- Annex I, Part B: the amending Directive had the later time limit. -/
theorem amendment_later : RepealedDirective.d84_647.transpositionLimit <
    RepealedDirective.d90_398.transpositionLimit := by decide

end EuLaw.Transport.HiredVehicles
