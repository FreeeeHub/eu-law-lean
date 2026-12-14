import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Aviation.GroundHandling

/-!
# Directive 2009/12/EC: airport charges

Source: Directive 2009/12/EC of the European Parliament and of the Council of 11 March 2009 on
airport charges, OJ L 70, 14.3.2009, p. 11, ELI <http://data.europa.eu/eli/dir/2009/12/oj>,
CELEX 32009L0012.

Version used: the CELLAR consolidated version 02009L0012-20240520, which incorporates Decision
(EU) 2024/1254 of 24 April 2024 (M1). M1 changes only Art. 1(3), which it deletes. CELLAR records
no later amending act. Pending proposals were not checked against their text; none is modelled.

The module reuses `EuLaw.Time` (dates, Regulation 1182/71 for the periods running from the
referral to the independent supervisory authority), `EuLaw.Institutions.OfficialJournal` for
entry into force, and `EuLaw.Aviation.GroundHandling.Category` (the Annex to Directive 96/67/EC)
for the groundhandling charges excluded by Art. 1(4). Amounts are in euro cents.

## Checked figures and rules

* Art. 1(2): airports in a territory subject to the Treaty, open to commercial traffic, with
  annual traffic over five million passenger movements, and the airport with the highest
  passenger movement in each Member State. Art. 1(3): deleted by M1.
* Art. 1(4): not applicable to air navigation charges under Regulation 1794/2006, to
  groundhandling charges for the services in the Annex to Directive 96/67/EC, or to PRM
  assistance charges under Regulation 1107/2006.
* Art. 1(5): additional national measures not incompatible with the Directive (price caps,
  approval of charging systems).
* Art. 2(3): airport user; Art. 2(4): airport charge (levy for the benefit of the managing body,
  paid by airport users, for facilities and services exclusively provided by it and related to
  landing, take-off, lighting and parking of aircraft and processing of passengers and freight);
  Art. 2(5): airport network designated by the Member State and operated by the same body.
* Art. 3: no discrimination among airport users; modulation for public and general interest,
  including environmental issues, on relevant, objective and transparent criteria.
* Art. 4: common and transparent charging system over an airport network, if the Member State
  allows it. Art. 5: common and transparent system at airports serving the same city or
  conurbation, after informing the Commission, if each airport complies with Art. 7.
* Art. 6(1): consultation at least once a year, unless agreed otherwise in the latest
  consultation; as foreseen in a multi-annual agreement; Member States may request more.
* Art. 6(2): proposal with reasons no later than four months before entry into force, unless
  justified exceptional circumstances; decision normally published no later than two months
  before entry into force; justification against users' views where there is no agreement.
* Art. 6(3): either party may refer a disagreement to the independent supervisory authority.
  Art. 6(4): a referred modification does not take effect until the authority has examined the
  matter; interim decision within four weeks unless the final decision is taken within them.
* Art. 6(5): Art. 6(3) and (4) may be disapplied where the authority determines or approves the
  charges (a), or examines whether airports face effective competition (b); the procedures must
  be relevant, objective, non-discriminatory and transparent.
* Art. 7(1): information (a) to (h) from the managing body; Art. 7(2): information (a) to (d)
  from airport users, before each consultation.
* Art. 8: consultation before plans for new infrastructure are finalised.
* Art. 9: negotiation of service level agreements, possibly within the Art. 6(1) consultations.
* Art. 10(1): differentiated services and charges according to quality, scope and costs or any
  other objective and transparent justification, without prejudice to Art. 3. Art. 10(2): access
  for every user wishing it; under capacity constraints, relevant, objective, transparent and
  non-discriminatory criteria, which the Member State may require the authority to endorse.
* Art. 11(1) to (3): nomination, delegation and independence of the authority (legally distinct
  and functionally independent of managing bodies and air carriers; no ownership functions).
* Art. 11(5): funding, possibly by a charge on airport users and managing bodies.
* Art. 11(6): dispute procedure; dismissal of complaints not properly justified or adequately
  documented; non-discriminatory, transparent and objective procedures.
* Art. 11(7): final decision within four months of the referral, extendable by two months in
  exceptional and duly justified cases; decisions binding. Art. 11(8): annual report.
* Art. 12(1): Commission report by 15 March 2013. Art. 13(1): transposition by 15 March 2011.
* Art. 14: entry into force on the day following publication, 15 March 2009.

## Case law (operative parts read on CELLAR, 11 December 2026)

* C-176/09 Luxembourg v Parliament and Council, 12 May 2011: the action for annulment against the
  Directive, directed at the scope rule of Art. 1(2), was dismissed.
* C-379/18 Deutsche Lufthansa, 21 November 2019, point 1: Art. 3, Art. 6(5)(a) and Art. 11(1) and
  (7) preclude a national provision allowing the managing body to agree with an airport user
  charges different from those set and approved by the authority. Point 2: an airport user must
  be able to challenge directly the authority's decision approving the charging system.
* C-204/23 Autorità di regolazione dei trasporti, 25 April 2024: Art. 11(5) does not preclude a
  contribution levied on airport users that does not correlate to the cost of the authority's
  services, nor one levied on users not established in the Member State, in so far as the
  principles of proportionality and non-discrimination are complied with.
* C-680/24 WizzAir Hungary, 12 February 2026 (provisional text): point 1, the Art. 2(3) concept
  of airport user precludes consulting under Art. 6(2) only users that regularly use the airport;
  point 2, where the authority determines or approves charges under a mandatory procedure, it
  must consult the airport users the managing body did not duly consult.

## Assumptions

1. Art. 1(2), "over five million" is strict: exactly 5 000 000 passenger movements does not
   reach the threshold.
2. Art. 1(2), the largest airport is compared with the other airports of the same Member State
   that are in the Treaty territory and open to commercial traffic, on the same annual figures;
   airports tied for the highest figure are all covered. The reference year is an input.
3. Art. 6(1), "at least once a year" is read as a rolling period: the next consultation is due
   no later than twelve months (`addMonths 12`) after the previous one.
4. Art. 6(2), the backward notice periods are checked forwards: the proposal is in time if four
   months from its submission (`addMonths 4`) do not pass the entry into force, and the
   publication if two months do not. No working-day roll-over applies, since it would shorten
   the notice.
5. Art. 6(2), "normally" publish two months ahead is a soft rule: a later publication breaches it
   only if no justification is recorded.
6. Art. 6(4) and Art. 11(7), the four-week and four-month periods run from the day the matter is
   brought before the authority, under Regulation 1182/71; the extension "by two months" gives a
   six-month period from the same day, not two months added to the end of the four-month period.
7. Art. 8, "before plans ... are finalised" is strict: consultation on the day of finalisation is
   too late.
8. Qualitative standards (relevance, objectivity, transparency, independence, impartiality) are
   Boolean inputs.
-/

namespace EuLaw.Aviation.AirportCharges

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-! ## Art. 1(2): scope -/

/-- Art. 1(2): the passenger-movement threshold, five million a year (exceeded strictly,
    Assumption 1). -/
def threshold : Nat := 5000000

/-- Art. 1(2): an airport, with its annual passenger movements in the reference year. -/
structure Airport where
  /-- Art. 1(2): name, for tests. -/
  name : String
  /-- Art. 1(2): annual passenger movements. -/
  passengers : Nat
  /-- Art. 1(2): open to commercial traffic. -/
  commercial : Bool := true
  /-- Art. 1(2): located in a territory subject to the Treaty. -/
  treatyTerritory : Bool := true
  deriving DecidableEq, Repr

/-- Art. 1(2): the conditions every covered airport meets, location and commercial traffic. -/
def Airport.eligible (a : Airport) : Bool := a.commercial && a.treatyTerritory

/-- Art. 1(2), first limb: annual traffic over five million passenger movements. -/
def Airport.overThreshold (a : Airport) : Bool := decide (threshold < a.passengers)

/-- Art. 1(2), second limb: `a` has the highest passenger movement among the eligible airports
    `ms` of its Member State (Assumption 2; `ms` may or may not contain `a`). -/
def highest (ms : List Airport) (a : Airport) : Bool :=
  ms.all (fun b => !b.eligible || decide (b.passengers ≤ a.passengers))

/-- Art. 1(2): the Directive applies to airport `a` of a Member State whose airports are `ms`. -/
def inScope (ms : List Airport) (a : Airport) : Bool :=
  a.eligible && (a.overThreshold || highest ms a)

/-- Art. 1(2): the airports of a Member State covered by the Directive. -/
def covered (ms : List Airport) : List Airport := ms.filter (inScope ms)

/-- Art. 1(2): an airport over the threshold is covered whatever the other airports. -/
theorem inScope_of_over (ms : List Airport) (a : Airport) (he : a.eligible = true)
    (h : threshold < a.passengers) : inScope ms a = true := by
  simp [inScope, he, Airport.overThreshold, h]

/-- Art. 1(2): adding the airport itself to the comparison list changes nothing. -/
theorem highest_cons_self (ms : List Airport) (a : Airport) :
    highest (a :: ms) a = highest ms a := by
  simp [highest]

/-- Art. 1(2): the same for the whole scope test. -/
theorem inScope_cons_self (ms : List Airport) (a : Airport) :
    inScope (a :: ms) a = inScope ms a := by
  simp only [inScope, highest_cons_self]

/-- Art. 1(2): scope is monotone in the airport's own traffic: more passengers never take a
    covered airport out of scope, the other airports being unchanged. -/
theorem inScope_mono (ms : List Airport) (a : Airport) (p : Nat) (hp : a.passengers ≤ p)
    (h : inScope ms a = true) : inScope ms { a with passengers := p } = true := by
  simp only [inScope, Airport.eligible, Airport.overThreshold, highest, Bool.and_eq_true,
    Bool.or_eq_true, decide_eq_true_eq, List.all_eq_true, Bool.not_eq_true'] at h ⊢
  refine ⟨h.1, ?_⟩
  rcases h.2 with h2 | h2
  · left; omega
  · right
    intro b hb
    rcases h2 b hb with h3 | h3
    · left; exact h3
    · right; omega

/-- Art. 1(2): monotonicity stated on the full list of a Member State's airports, where the
    airport itself is replaced by its grown version. -/
theorem inScope_mono_cons (others : List Airport) (a : Airport) (p : Nat) (hp : a.passengers ≤ p)
    (h : inScope (a :: others) a = true) :
    inScope ({ a with passengers := p } :: others) { a with passengers := p } = true := by
  rw [inScope_cons_self] at h ⊢
  exact inScope_mono others a p hp h

/-- Helper for Art. 1(2): a non-empty list of airports has one with the highest traffic. -/
theorem exists_max : ∀ (l : List Airport), l ≠ [] →
    ∃ a ∈ l, ∀ b ∈ l, b.passengers ≤ a.passengers
  | [], h => absurd rfl h
  | [x], _ => ⟨x, by simp, by intro b hb; simp at hb; subst hb; exact Nat.le_refl _⟩
  | x :: y :: rest, _ => by
    obtain ⟨m, hm, hmax⟩ := exists_max (y :: rest) (by simp)
    by_cases hx : x.passengers ≤ m.passengers
    · refine ⟨m, List.mem_cons_of_mem _ hm, ?_⟩
      intro b hb
      rcases List.mem_cons.mp hb with hb | hb
      · subst hb; exact hx
      · exact hmax b hb
    · refine ⟨x, by simp, ?_⟩
      intro b hb
      rcases List.mem_cons.mp hb with hb | hb
      · subst hb; exact Nat.le_refl _
      · have := hmax b hb; omega

/-- Art. 1(2), second limb: every Member State with at least one eligible airport has at least
    one airport covered by the Directive (non-vacuity of the scope rule). -/
theorem exists_covered (ms : List Airport) (h : ms.filter (·.eligible) ≠ []) :
    ∃ a ∈ ms, inScope ms a = true := by
  obtain ⟨a, ha, hmax⟩ := exists_max _ h
  have ha' := List.mem_filter.mp ha
  refine ⟨a, ha'.1, ?_⟩
  simp only [inScope, ha'.2, Bool.true_and, Bool.or_eq_true]
  right
  simp only [highest, List.all_eq_true, Bool.or_eq_true, Bool.not_eq_true', decide_eq_true_eq]
  intro b hb
  cases hbe : b.eligible
  · left; rfl
  · right; exact hmax b (List.mem_filter.mpr ⟨hb, hbe⟩)

/-- Art. 1(2): a covered airport is eligible. -/
theorem eligible_of_inScope {ms : List Airport} {a : Airport} (h : inScope ms a = true) :
    a.eligible = true := by
  simp only [inScope, Bool.and_eq_true] at h
  exact h.1

/-! ## Art. 1(4) and Art. 2(4): airport charges -/

/-- Art. 2(4): the operations an airport charge relates to. -/
inductive Purpose where
  /-- Art. 2(4): landing. -/
  | landing
  /-- Art. 2(4): take-off. -/
  | takeOff
  /-- Art. 2(4): lighting. -/
  | lighting
  /-- Art. 2(4): parking of aircraft. -/
  | parking
  /-- Art. 2(4): processing of passengers. -/
  | passengerProcessing
  /-- Art. 2(4): processing of freight. -/
  | freightProcessing
  /-- Art. 2(4): anything else (retail, car parks, rents), not an airport charge. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 1(4): charges outside the Directive. -/
inductive Excluded where
  /-- Art. 1(4): en route and terminal air navigation charges under Regulation 1794/2006. -/
  | airNavigation
  /-- Art. 1(4): groundhandling charges for a service in the Annex to Directive 96/67/EC. -/
  | groundhandling (c : EuLaw.Aviation.GroundHandling.Category)
  /-- Art. 1(4): charges funding assistance to PRM under Regulation 1107/2006. -/
  | reducedMobility
  deriving DecidableEq, Repr

/-- Art. 2(4) and Art. 1(4): a levy collected at an airport. -/
structure Levy where
  /-- Art. 2(4): collected for the benefit of the airport managing body. -/
  forManagingBody : Bool
  /-- Art. 2(4): paid by airport users. -/
  paidByUsers : Bool
  /-- Art. 2(4): for facilities and services exclusively provided by the managing body. -/
  exclusivelyProvided : Bool
  /-- Art. 2(4): what the levy relates to. -/
  purpose : Purpose
  /-- Art. 1(4): an excluded category, if any. -/
  excluded : Option Excluded := none
  deriving DecidableEq, Repr

/-- Art. 2(4): the levy is an airport charge. -/
def Levy.isAirportCharge (l : Levy) : Bool :=
  l.forManagingBody && l.paidByUsers && l.exclusivelyProvided && l.purpose != .other

/-- Art. 1(4) and Art. 2(4): the levy is governed by the Directive. -/
def Levy.governed (l : Levy) : Bool := l.isAirportCharge && l.excluded.isNone

/-- Art. 1(4): an excluded charge is never governed, whatever its other features. -/
theorem excluded_not_governed (l : Levy) (e : Excluded) (h : l.excluded = some e) :
    l.governed = false := by
  simp [Levy.governed, h]

/-! ## Art. 2(3), Art. 6(2): airport users and who must be consulted -/

/-- Art. 2(3): a person dealing with the airport. -/
structure User where
  /-- Name, for tests. -/
  name : String
  /-- Art. 2(3): responsible for carriage of passengers, mail or freight by air to or from the
      airport. -/
  carriesByAir : Bool
  /-- National criterion of regular use (C-680/24): irrelevant to Art. 2(3). -/
  regular : Bool := true
  deriving DecidableEq, Repr

/-- Art. 2(3): airport user. Regular use plays no part (C-680/24, point 1). -/
def User.isAirportUser (u : User) : Bool := u.carriesByAir

/-- Art. 2(3), C-680/24 point 1: whether a person is an airport user does not depend on how
    regularly it uses the airport. -/
theorem isAirportUser_regular_irrelevant (u : User) (r : Bool) :
    ({ u with regular := r } : User).isAirportUser = u.isAirportUser := rfl

/-- Art. 6(2) read with Art. 2(3): the airport users not among those consulted. -/
def notConsulted (users : List User) (consulted : List String) : List User :=
  users.filter (fun u => u.isAirportUser && !consulted.contains u.name)

/-- Art. 6(2): the consultation reached every airport user. -/
def consultationComplete (users : List User) (consulted : List String) : Bool :=
  (notConsulted users consulted).isEmpty

/-- Art. 6(2): a national rule consulting only regular users (precluded by C-680/24, point 1). -/
def regularOnly (users : List User) : List String :=
  (users.filter (fun u => u.isAirportUser && u.regular)).map (·.name)

/-- Art. 6(2), C-680/24 point 1: if an occasional airport user exists whose name no regular user
    shares, consulting only regular users is incomplete. -/
theorem regularOnly_incomplete (users : List User) (u : User) (hu : u ∈ users)
    (ha : u.isAirportUser = true) (hfresh : (regularOnly users).contains u.name = false) :
    consultationComplete users (regularOnly users) = false := by
  unfold consultationComplete notConsulted
  cases h : (List.filter (fun u => u.isAirportUser && !(regularOnly users).contains u.name)
      users).isEmpty
  · rfl
  · have hmem : u ∈ List.filter
        (fun u => u.isAirportUser && !(regularOnly users).contains u.name) users :=
      List.mem_filter.mpr ⟨hu, by rw [ha, hfresh]; rfl⟩
    rw [List.isEmpty_iff] at h
    rw [h] at hmem
    simp at hmem

/-- Art. 11(7) with Art. 6(5), C-680/24 point 2: when the authority determines or approves the
    charges under a mandatory procedure, the users it must itself consult. -/
def authorityMustConsult (users : List User) (consultedByManager : List String) : List User :=
  notConsulted users consultedByManager

/-! ## Art. 3 and Art. 10(1): non-discrimination and differentiation -/

/-- Art. 3, second and third sentences: a modulation for public and general interest. -/
structure Modulation where
  /-- Label of the modulation (e.g. noise category). -/
  label : String
  /-- Art. 3: public and general interest, including environmental issues. -/
  publicInterest : Bool
  /-- Art. 3: criteria relevant. -/
  relevant : Bool
  /-- Art. 3: criteria objective. -/
  objective : Bool
  /-- Art. 3: criteria transparent. -/
  transparent : Bool
  deriving DecidableEq, Repr

/-- Art. 3: the modulation meets the third sentence. -/
def Modulation.valid (m : Modulation) : Bool :=
  m.publicInterest && m.relevant && m.objective && m.transparent

/-- Art. 10(1): a tier of tailored services or a dedicated terminal. -/
structure Tier where
  /-- Name of the tier, for tests. -/
  name : String
  /-- Art. 10(1): differentiated according to quality, scope and costs. -/
  qualityScopeCost : Bool := true
  /-- Art. 10(1): or any other objective and transparent justification. -/
  otherObjectiveTransparent : Bool := false
  deriving DecidableEq, Repr

/-- Art. 10(1): the differentiation of the tier is justified. -/
def Tier.justified (t : Tier) : Bool := t.qualityScopeCost || t.otherObjectiveTransparent

/-- Art. 3 and Art. 10(1): the charge a user pays for one service. -/
structure Charge where
  /-- Art. 2(3): the user. -/
  user : String
  /-- Art. 10(1): the service tier. -/
  tier : Tier
  /-- Art. 3: a modulation, if any. -/
  modulation : Option Modulation := none
  /-- C-379/18, point 1: a rate agreed bilaterally with the managing body. -/
  bilateral : Bool := false
  /-- Amount in euro cents. -/
  amount : Nat
  deriving DecidableEq, Repr

/-- Art. 3 and Art. 10(1): every charge rests on admissible grounds. -/
def Charge.admissible (c : Charge) : Bool :=
  !c.bilateral && c.tier.justified && c.modulation.all Modulation.valid

/-- Art. 3: two charges must be equal when the tier and the modulation are the same. -/
def sameBasis (c d : Charge) : Bool := c.tier == d.tier && c.modulation == d.modulation

/-- Art. 3 and Art. 10(1): a charging schedule does not discriminate among airport users. -/
def nonDiscriminatory (cs : List Charge) : Bool :=
  cs.all Charge.admissible &&
    cs.all (fun c => cs.all (fun d => !sameBasis c d || c.amount == d.amount))

/-- Art. 3, C-379/18 point 1: a bilaterally agreed rate makes the schedule non-compliant. -/
theorem bilateral_discriminates (cs : List Charge) (c : Charge) (hc : c ∈ cs)
    (hb : c.bilateral = true) : nonDiscriminatory cs = false := by
  cases h : nonDiscriminatory cs
  · rfl
  · simp only [nonDiscriminatory, Bool.and_eq_true, List.all_eq_true] at h
    have := h.1 c hc
    simp [Charge.admissible, hb] at this

/-- Art. 3: two users on the same basis paying different amounts is discrimination. -/
theorem unequal_discriminates (cs : List Charge) (c d : Charge) (hc : c ∈ cs) (hd : d ∈ cs)
    (hs : sameBasis c d = true) (hne : c.amount ≠ d.amount) : nonDiscriminatory cs = false := by
  cases h : nonDiscriminatory cs
  · rfl
  · simp only [nonDiscriminatory, Bool.and_eq_true, List.all_eq_true] at h
    have := h.2 c hc d hd
    simp [hs, hne] at this

/-- Art. 10(2): the allocation of tailored services or a dedicated terminal. -/
structure AccessRule where
  /-- Art. 10(2): number of users wishing access. -/
  applicants : Nat
  /-- Art. 10(2): number that capacity allows. -/
  capacity : Nat
  /-- Art. 10(2): criteria relevant, objective, transparent and non-discriminatory. -/
  criteriaSound : Bool
  /-- Art. 10(2): the Member State requires the authority to endorse the criteria. -/
  endorsementRequired : Bool := false
  /-- Art. 10(2): the authority endorsed them. -/
  endorsed : Bool := false
  deriving DecidableEq, Repr

/-- Art. 10(2): access is lawful: everyone if capacity allows, otherwise on sound (and, where
    required, endorsed) criteria. -/
def AccessRule.lawful (r : AccessRule) : Bool :=
  decide (r.applicants ≤ r.capacity) ||
    (r.criteriaSound && (!r.endorsementRequired || r.endorsed))

/-! ## Art. 4 and Art. 5: common charging systems -/

/-- Art. 4, Art. 5 and Art. 2(5): a proposed common charging system over several airports. -/
structure CommonSystem where
  /-- Art. 4, Art. 5: the Member State allows it. -/
  allowed : Bool
  /-- Art. 4, Art. 5: the system is transparent. -/
  transparent : Bool
  /-- Art. 2(5): the airports are designated as a network by the Member State. -/
  designatedNetwork : Bool := false
  /-- Art. 2(5): the airports are operated by the same managing body. -/
  sameManagingBody : Bool := false
  /-- Art. 5: the airports serve the same city or conurbation. -/
  sameConurbation : Bool := false
  /-- Art. 5: the Commission was informed. -/
  commissionInformed : Bool := false
  /-- Art. 5: each airport fully complies with Art. 7 transparency. -/
  eachArt7Compliant : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(5): an airport network. -/
def CommonSystem.isNetwork (s : CommonSystem) : Bool := s.designatedNetwork && s.sameManagingBody

/-- Art. 4: a common system over an airport network. -/
def CommonSystem.art4 (s : CommonSystem) : Bool := s.allowed && s.transparent && s.isNetwork

/-- Art. 5: a common system at airports serving the same city or conurbation. -/
def CommonSystem.art5 (s : CommonSystem) : Bool :=
  s.allowed && s.transparent && s.sameConurbation && s.commissionInformed && s.eachArt7Compliant

/-- Art. 4 and Art. 5: the common system is lawful under one of the two routes. -/
def CommonSystem.lawful (s : CommonSystem) : Bool := s.art4 || s.art5

/-- Art. 4 and Art. 5: without the Member State's permission there is no common system. -/
theorem common_needs_permission (s : CommonSystem) (h : s.allowed = false) :
    s.lawful = false := by
  simp [CommonSystem.lawful, CommonSystem.art4, CommonSystem.art5, h]

/-! ## Art. 7: transparency -/

/-- Art. 7(1): information the managing body gives before each consultation. -/
structure ManagerInfo where
  /-- Art. 7(1)(a): services and infrastructure provided. -/
  services : Bool
  /-- Art. 7(1)(b): methodology. -/
  methodology : Bool
  /-- Art. 7(1)(c): overall cost structure. -/
  costStructure : Bool
  /-- Art. 7(1)(d): revenue and total cost. -/
  revenueAndCost : Bool
  /-- Art. 7(1)(e): public financing. -/
  publicFinancing : Bool
  /-- Art. 7(1)(f): forecasts of charges, traffic and investments. -/
  forecasts : Bool
  /-- Art. 7(1)(g): actual use of infrastructure. -/
  actualUse : Bool
  /-- Art. 7(1)(h): predicted capacity effects of major investments. -/
  investmentOutcome : Bool
  deriving DecidableEq, Repr

/-- Art. 7(1): all eight items are provided. -/
def ManagerInfo.complete (i : ManagerInfo) : Bool :=
  i.services && i.methodology && i.costStructure && i.revenueAndCost && i.publicFinancing &&
    i.forecasts && i.actualUse && i.investmentOutcome

/-- Art. 7(2): information airport users submit before each consultation. -/
structure UserInfo where
  /-- Art. 7(2)(a): traffic forecasts. -/
  traffic : Bool
  /-- Art. 7(2)(b): fleet composition and use. -/
  fleet : Bool
  /-- Art. 7(2)(c): development projects. -/
  projects : Bool
  /-- Art. 7(2)(d): requirements at the airport. -/
  requirements : Bool
  deriving DecidableEq, Repr

/-- Art. 7(2): all four items are submitted. -/
def UserInfo.complete (i : UserInfo) : Bool := i.traffic && i.fleet && i.projects && i.requirements

/-! ## Art. 6(1): regular consultation -/

/-- Art. 6(1): the basis on which the next consultation is due. -/
inductive ConsultationBasis where
  /-- Art. 6(1): at least once a year (Assumption 3). -/
  | annual
  /-- Art. 6(1): an interval in months agreed in the latest consultation. -/
  | agreedInterval (months : Nat)
  /-- Art. 6(1): the next date foreseen in a multi-annual agreement. -/
  | multiAnnual (next : Date)
  deriving DecidableEq, Repr

/-- Art. 6(1): latest date of the next consultation without a Member State request. -/
def baseDue (last : Date) : ConsultationBasis → Date
  | .annual => last.addMonths 12
  | .agreedInterval n => last.addMonths n
  | .multiAnnual next => next

/-- Art. 6(1), last sentence: a Member State request for more frequent consultations, every
    `k` months, brings the due date forward. -/
def nextDue (last : Date) (b : ConsultationBasis) (request : Option Nat) : Date :=
  match request with
  | none => baseDue last b
  | some k => if last.addMonths k < baseDue last b then last.addMonths k else baseDue last b

/-- Art. 6(1): a request for more frequent consultations never postpones the due date. -/
theorem nextDue_le_base (last : Date) (b : ConsultationBasis) (r : Option Nat) :
    nextDue last b r ≤ baseDue last b := by
  cases r with
  | none => exact Nat.le_refl _
  | some k =>
    simp only [nextDue]
    split
    · next h => exact Nat.le_of_lt h
    · exact Nat.le_refl _

/-! ## Art. 6(2): proposals and decisions to change charges -/

/-- Art. 6(2): minimum notice of a proposal, in months. -/
def proposalNoticeMonths : Nat := 4

/-- Art. 6(2): normal publication of the decision, in months before entry into force. -/
def publicationMonths : Nat := 2

/-- Art. 6(2): a change to the system or level of airport charges. -/
structure Change where
  /-- Art. 6(2): date the proposal and reasons were submitted to users. -/
  proposed : Date
  /-- Art. 6(2): date the decision or recommendation was published. -/
  published : Date
  /-- Art. 6(2): planned entry into force. -/
  entryIntoForce : Date
  /-- Art. 6(2): exceptional circumstances justified to airport users. -/
  exceptional : Bool := false
  /-- Art. 6(2), "normally": a recorded reason for a later publication (Assumption 5). -/
  latePublicationJustified : Bool := false
  /-- Art. 6(2): agreement reached with the airport users. -/
  agreed : Bool := false
  /-- Art. 6(2): decision justified with regard to users' views. -/
  justified : Bool := false
  /-- Art. 6(2): all airport users consulted (see `consultationComplete`). -/
  allConsulted : Bool := true
  deriving DecidableEq, Repr

/-- Art. 6(2): the proposal respects the four-month notice (Assumption 4). -/
def Change.noticeOk (c : Change) : Bool :=
  c.exceptional || decide (c.proposed.addMonths proposalNoticeMonths ≤ c.entryIntoForce)

/-- Art. 6(2): publication two months ahead, or a recorded reason (Assumptions 4 and 5). -/
def Change.publicationOk (c : Change) : Bool :=
  c.latePublicationJustified ||
    decide (c.published.addMonths publicationMonths ≤ c.entryIntoForce)

/-- Art. 6(2): the procedure for the change complies. -/
def Change.compliant (c : Change) : Bool :=
  c.noticeOk && c.publicationOk && c.allConsulted && (c.agreed || c.justified)

/-- Art. 6(2): submitting the proposal earlier never breaks the four-month notice. -/
theorem noticeOk_earlier (c : Change) (d : Date) (hd : d.Valid) (hc : c.proposed.Valid)
    (hle : d ≤ c.proposed) (h : c.noticeOk = true) : ({ c with proposed := d }).noticeOk = true := by
  simp only [Change.noticeOk, Bool.or_eq_true, decide_eq_true_eq] at h ⊢
  rcases h with h | h
  · left; exact h
  · right
    have := Date.addMonths_mono hd hc hle proposalNoticeMonths
    exact Nat.le_trans this h

/-- Art. 6(2): exceptional circumstances dispense with the four-month notice. -/
theorem exceptional_noticeOk (c : Change) (h : c.exceptional = true) : c.noticeOk = true := by
  simp [Change.noticeOk, h]

/-! ## Art. 6(3) to (5), Art. 11(7): the independent supervisory authority -/

/-- Helper for Art. 11(7): adding more months gives a later or equal key. -/
theorem addMonths_key_le (d : Date) {n m : Nat} (h : n ≤ m) :
    (d.addMonths n).key ≤ (d.addMonths m).key := by
  have l1 := daysInMonth_le ((d.year * 12 + (d.month - 1) + n) / 12)
    ((d.year * 12 + (d.month - 1) + n) % 12 + 1)
  have l2 := daysInMonth_le ((d.year * 12 + (d.month - 1) + m) / 12)
    ((d.year * 12 + (d.month - 1) + m) % 12 + 1)
  simp only [Date.addMonths, Date.key]
  have m1 := Nat.min_le_right d.day (daysInMonth ((d.year * 12 + (d.month - 1) + n) / 12)
    ((d.year * 12 + (d.month - 1) + n) % 12 + 1))
  have m2 := Nat.min_le_right d.day (daysInMonth ((d.year * 12 + (d.month - 1) + m) / 12)
    ((d.year * 12 + (d.month - 1) + m) % 12 + 1))
  rcases Nat.lt_or_eq_of_le h with h | h
  · omega
  · subst h; exact Nat.le_refl _

/-- Helper for Art. 11(7): adding more months gives a later or equal date. -/
theorem addMonths_le_of_le {d : Date} (hd : d.Valid) {n m : Nat} (h : n ≤ m) :
    (d.addMonths n).toDays ≤ (d.addMonths m).toDays :=
  Date.toDays_le_of_key_le (Date.addMonths_valid hd n) (Date.addMonths_valid hd m)
    (addMonths_key_le d h)

/-- Art. 6(4): period for the interim decision, four weeks. -/
def interimPeriod : Period := .weeks 4

/-- Art. 11(7): period for the final decision, four months, or six with the two-month extension
    (Assumption 6). -/
def finalPeriod (extended : Bool) : Period := .months (if extended then 6 else 4)

/-- Art. 6(4): last day for the interim decision, as a day number. -/
def interimDeadline (hol : List Date) (brought : Date) : Nat :=
  periodEnd hol brought interimPeriod

/-- Art. 11(7): last day for the final decision, as a day number. -/
def finalDeadline (hol : List Date) (brought : Date) (extended : Bool) : Nat :=
  periodEnd hol brought (finalPeriod extended)

/-- Helper for Art. 11(7): a period of at least one month is computed with the Art. 3(5) floor. -/
theorem periodEnd_months (hol : List Date) (ev : Date) (k : Nat) (hk : 1 ≤ k) :
    periodEnd hol ev (.months k) =
      max (nextWorkingDay hol (Period.lastDay ev (.months k))) (secondWorkingDay hol ev) := by
  unfold periodEnd
  simp [Period.twoDaysOrMore, hk]

/-- Art. 11(7): the extension never shortens the period. -/
theorem finalDeadline_extension (hol : List Date) {brought : Date} (hv : brought.Valid) :
    finalDeadline hol brought false ≤ finalDeadline hol brought true := by
  have e1 : finalPeriod false = .months 4 := rfl
  have e2 : finalPeriod true = .months 6 := rfl
  unfold finalDeadline
  rw [e1, e2, periodEnd_months hol brought 4 (by decide),
    periodEnd_months hol brought 6 (by decide)]
  have h1 : Period.lastDay brought (.months 4) ≤ Period.lastDay brought (.months 6) :=
    addMonths_le_of_le hv (by decide)
  have h2 := nextWorkingDay_mono hol h1
  omega

/-- Art. 11(7): the final deadline always falls on a working day (Regulation 1182/71,
    Art. 3(4)). -/
theorem finalDeadline_working (hol : List Date) (brought : Date) (e : Bool) :
    isWorkingDay hol (finalDeadline hol brought e) = true :=
  periodEnd_isWorking hol brought _

/-- Art. 11(7): the extension requires exceptional and duly justified circumstances. -/
structure Referral where
  /-- Art. 6(3), Art. 11(7): day the matter was brought before the authority. -/
  brought : Date
  /-- Art. 11(7): exceptional and duly justified case. -/
  exceptional : Bool := false
  /-- Art. 11(7): the authority extended the period. -/
  extended : Bool := false
  /-- Art. 6(4): date of the authority's examination (interim or final decision), if any. -/
  examined : Option Date := none
  /-- Art. 6(4): that decision lets the modification take effect. -/
  allowsEntry : Bool := false
  /-- Art. 11(7): date of the final decision, if any. -/
  finalDecision : Option Date := none
  deriving DecidableEq, Repr

/-- Art. 11(7): the extension is lawful only in exceptional, duly justified cases. -/
def Referral.extensionLawful (r : Referral) : Bool := !r.extended || r.exceptional

/-- Art. 11(7): the final decision, if taken, is in time. -/
def Referral.finalInTime (hol : List Date) (r : Referral) : Bool :=
  r.extensionLawful &&
    r.finalDecision.all (fun d => decide (d.toDays ≤ finalDeadline hol r.brought r.extended))

/-- Art. 6(4): an interim decision is needed unless the final one comes within four weeks. -/
def Referral.interimNeeded (hol : List Date) (r : Referral) : Bool :=
  match r.finalDecision with
  | some d => decide (interimDeadline hol r.brought < d.toDays)
  | none => true

/-- Art. 6(5): the special regimes allowing a Member State to disapply Art. 6(3) and (4). -/
inductive Art65Regime where
  /-- No special regime. -/
  | none
  /-- Art. 6(5)(a): the authority determines or approves the charges or their maximum. -/
  | determinedByAuthority
  /-- Art. 6(5)(b): the authority examines whether the airport is subject to effective
      competition. -/
  | competitionExamination
  deriving DecidableEq, Repr

/-- Art. 6(5): whether Art. 6(3) and (4) apply at the airport. The disapplication also needs
    relevant, objective, non-discriminatory and transparent procedures. -/
def remedyApplies (regime : Art65Regime) (memberStateOptsOut proceduresSound : Bool) : Bool :=
  regime == .none || !memberStateOptsOut || !proceduresSound

/-- Art. 6(4): whether a modification planned for `planned` may be applied on day `d`. -/
def mayTakeEffect (planned d : Date) (referral : Option Referral) (remedy : Bool) : Bool :=
  decide (planned ≤ d) &&
    match referral with
    | none => true
    | some r =>
      !remedy || (r.allowsEntry && r.examined.any (fun e => decide (e ≤ d)))

/-- Art. 6(4): a referral never brings the modification forward. -/
theorem referral_only_delays (planned d : Date) (r : Option Referral) (remedy : Bool)
    (h : mayTakeEffect planned d r remedy = true) : mayTakeEffect planned d none remedy = true := by
  simp only [mayTakeEffect, Bool.and_eq_true] at h ⊢
  exact ⟨h.1, trivial⟩

/-- Art. 6(4): an unexamined referral blocks the modification while Art. 6(4) applies. -/
theorem unexamined_blocks (planned d : Date) (r : Referral) (h : r.examined = none) :
    mayTakeEffect planned d (some r) true = false := by
  simp [mayTakeEffect, h]

/-! ## Art. 11: the authority itself -/

/-- Art. 11(1) to (3): features of the national independent supervisory authority. -/
structure Authority where
  /-- Art. 11(3): legally distinct from any managing body and air carrier. -/
  legallyDistinct : Bool
  /-- Art. 11(3): functionally independent of them. -/
  functionallyIndependent : Bool
  /-- Art. 11(3): holds functions relating to State ownership or control of airports or
      carriers. -/
  ownershipFunctions : Bool := false
  /-- Art. 11(3): exercises its powers impartially and transparently. -/
  impartialTransparent : Bool := true
  /-- Art. 11(4): notified to the Commission. -/
  notified : Bool := true
  /-- Art. 11(8): publishes an annual report. -/
  annualReport : Bool := true
  deriving DecidableEq, Repr

/-- Art. 11(3): independence. -/
def Authority.independent (a : Authority) : Bool :=
  a.legallyDistinct && a.functionallyIndependent && !a.ownershipFunctions && a.impartialTransparent

/-- Art. 11(3), (4) and (8): the authority complies. -/
def Authority.compliant (a : Authority) : Bool := a.independent && a.notified && a.annualReport

/-- Art. 11(3): an authority vested with ownership functions is never independent. -/
theorem ownership_breaks_independence (a : Authority) (h : a.ownershipFunctions = true) :
    a.independent = false := by
  simp [Authority.independent, h]

/-- Art. 11(2): delegation to another independent supervisory authority. -/
def delegationLawful (delegate : Authority) (underSupervision sameStandards : Bool) : Bool :=
  delegate.independent && underSupervision && sameStandards

/-- Art. 11(5): a funding charge for the authority. -/
structure FundingCharge where
  /-- Art. 11(5): levied on airport users and/or managing bodies. -/
  onUsersOrManagers : Bool := true
  /-- C-204/23 point 1: proportionate. -/
  proportionate : Bool
  /-- C-204/23 point 1: non-discriminatory. -/
  nonDiscriminatory : Bool
  /-- C-204/23 point 1: the amount correlates to the cost of the authority's services. -/
  costCorrelated : Bool := false
  /-- C-204/23 point 2: levied also on users not established in the Member State. -/
  onNonEstablished : Bool := false
  deriving DecidableEq, Repr

/-- Art. 11(5) as interpreted in C-204/23: the charge is allowed. -/
def FundingCharge.allowed (f : FundingCharge) : Bool :=
  f.onUsersOrManagers && f.proportionate && f.nonDiscriminatory

/-- Art. 11(5), C-204/23: neither cost correlation nor the establishment of the payers matters. -/
theorem funding_correlation_irrelevant (f : FundingCharge) (c e : Bool) :
    ({ f with costCorrelated := c, onNonEstablished := e } : FundingCharge).allowed =
      f.allowed := rfl

/-- Art. 11(6)(b): a complaint is admissible only if properly justified and adequately
    documented. -/
def complaintAdmissible (justified documented : Bool) : Bool := justified && documented

/-- Art. 11(7), C-379/18 point 2: the routes of review open to an airport user against an
    approval of the charging system. -/
inductive ReviewRoute where
  /-- Direct challenge of the authority's decision. -/
  | directChallenge
  /-- Only a civil action against the managing body pleading inequitable charges. -/
  | civilInequityOnly
  deriving DecidableEq, Repr

/-- Art. 11(7), C-379/18 point 2: the review route is adequate. -/
def ReviewRoute.adequate : ReviewRoute → Bool
  | .directChallenge => true
  | .civilInequityOnly => false

/-! ## Art. 8 and Art. 9: infrastructure and service quality -/

/-- Art. 8: users were consulted before the plans for new infrastructure were finalised
    (Assumption 7). -/
def infrastructureConsulted (consulted finalised : Date) : Bool := decide (consulted < finalised)

/-- Art. 9(1): negotiations on a service level agreement may take place within the Art. 6(1)
    consultations; Art. 9(2): the agreement reflects the charges and the level of service. -/
structure ServiceLevelAgreement where
  /-- Art. 9(1): negotiated within the Art. 6(1) consultation. -/
  withinConsultation : Bool
  /-- Art. 9(2): takes the system or level of charges into account. -/
  reflectsCharges : Bool
  /-- Art. 9(2): fixes the level of service users are entitled to. -/
  fixesServiceLevel : Bool
  deriving DecidableEq, Repr

/-- Art. 9(2): the agreement has the required content. -/
def ServiceLevelAgreement.wellFormed (s : ServiceLevelAgreement) : Bool :=
  s.reflectsCharges && s.fixesServiceLevel

/-! ## Arts. 12 to 14: dates -/

/-- Art. 14: publication in the Official Journal, 14 March 2009. -/
def published : Date := ⟨2009, 3, 14⟩

/-- Art. 14: entry into force on the day following publication. -/
def inForce : Date :=
  Institutions.OfficialJournal.entryIntoForce published (some .dayFollowing)

/-- Art. 13(1): transposition deadline, 15 March 2011. -/
def transpositionDeadline : Date := ⟨2011, 3, 15⟩

/-- Art. 12(1): Commission report due by 15 March 2013. -/
def reportDeadline : Date := ⟨2013, 3, 15⟩

/-- Art. 14: the Directive entered into force on 15 March 2009. -/
theorem inForce_eq : inForce = ⟨2009, 3, 15⟩ := by decide

/-- Art. 13(1) and Art. 14: transposition falls after entry into force. -/
theorem inForce_before_transposition : inForce < transpositionDeadline := by decide

/-- Art. 15 of 32009L0012: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art15Addressees : List String := ["Member States"]

/-! ## Confidentiality of the information and freedom to set differentiated charges
(Arts. 7(3) and 10(1)) -/

/-- Art. 7(3): subject to national law, the information exchanged under Art. 7 is treated as
    confidential or economically sensitive; a listed managing body also complies with stock
    exchange rules. -/
def informationHandled (treatedConfidential listed stockExchangeRulesMet : Bool) : Bool :=
  treatedConfidential && (!listed || stockExchangeRulesMet)

theorem listed_needs_exchange_rules : informationHandled true true false = false := rfl

/-- Art. 10(1), last sentence: without prejudice to Art. 3, the managing body remains free to set
    any such differentiated charge: a justified differentiated charge that respects Art. 3 is
    lawful whatever its level. -/
def differentiatedChargeLawful (justified respectsArt3 : Bool) (_level : Nat) : Bool :=
  justified && respectsArt3

theorem level_free (j r : Bool) (a b : Nat) :
    differentiatedChargeLawful j r a = differentiatedChargeLawful j r b := rfl

/-- Art. 9(1): Member States must allow the negotiations; the agreement itself is optional. -/
def slaMandatory : Bool := false

end EuLaw.Aviation.AirportCharges
