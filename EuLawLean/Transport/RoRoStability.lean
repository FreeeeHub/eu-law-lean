import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Transport.PassengerShips

/-!
# Directive 2003/25/EC: specific stability requirements for ro-ro passenger ships

Source: Directive 2003/25/EC of the European Parliament and of the Council of 14 April 2003 on
specific stability requirements for ro-ro passenger ships, OJ L 123, 17.5.2003, p. 22,
ELI <http://data.europa.eu/eli/dir/2003/25/oj>, CELEX 32003L0025.

Version used: the consolidated text 02003L0025-20230604, retrieved from CELLAR, which includes
Commission Directive 2005/12/EC (M1, Annexes I and II: bulkhead heights and the revised model
test method), Regulation (EC) No 1137/2008 (M2), Regulation (EU) 2019/1243 (M3, Arts. 10 and
10a on delegated acts and the deletion of the committee article, Art. 11) and Directive (EU)
2023/946 (M4: the text under its markers in Arts. 2, 3, 5, 6, 8, 9 and 13a, the deletion of
Art. 7, Annex I sections A and B, parts of Annex II and Annex III). CELLAR records no amending act after Directive 2023/946. Pending proposals were not
checked against their text; none is modelled.

The consolidated text contains no phase-in of existing ships by A/Amax value, no 1 October 2004
cut-off for new ships and no age limit: Art. 6 is entirely under the Directive 2023/946 marker
and Art. 7 is shown as deleted by it (the original text was not read). The cut-off is
5 December 2024 (Art. 2(b)).

Reuses `Transport.PassengerShips` (Directive 2009/45/EC) for the passenger count, the
"more than 12 passengers" test and the "similar stage of construction" test, which are worded
identically, and `Time.Reg1182_71` and `Institutions.OfficialJournal` for the dates.

## Units

Lengths and heights in millimetres, areas in cm², masses in kg, probabilities in basis points,
subdivision indices in millionths (0,8368 is 836 800), angles in tenths of a degree, durations
in minutes or seconds as named. Heights of water on deck are kept exact as numerators over
4 250 000 (= 1 700 × 2 500), the product of the two interpolation denominators of Annex I,
section A, points 1.1 and 1.3, so that no rounding understates the water.

## Checked figures and rules

* Art. 1: purpose, survivability after collision damage.
* Art. 2(a): ro-ro passenger ship, more than 12 passengers and ro-ro cargo or special category
  spaces; Art. 2(b), (c): existing ship, keel laid or similar stage before 5 December 2024
  (at least 50 tonnes or 1 % of the structural material, whichever is less), new otherwise;
  Art. 2(d): passenger; Art. 2(f): regular service; Art. 2(i): Port State; Art. 2(j):
  international voyage; Art. 2(l), (m): significant wave height, residual freeboard.
* Art. 3(1): all ro-ro passenger ships on a regular service to or from a Member State port on
  an international voyage, whatever the flag; Art. 3(2): third-country ships comply before
  engaging; Art. 3(3): derogation for Member States without seaports and without such ships,
  communication by 5 December 2024, no flagging before transposition.
* Art. 4: Hs not exceeded with a probability of more than 10 % on a yearly basis.
* Art. 5(2): a route crossing several sea areas takes the highest Hs.
* Art. 6(1): new ships certified for more than 1 350 persons, SOLAS 2020 Chapter II-1 Part B;
  Art. 6(2): new ships for 1 350 or fewer, the company's choice of Annex I section A or B,
  notified within two months of the certificate with the Annex III details; Art. 6(4): existing
  ships above 1 350 introduced after 5 December 2024 and never certified, SOLAS 2020 or
  section A plus SOLAS 2009 Part B; Art. 6(5): the same ships at 1 350 or fewer, section A or
  B; Art. 6(6): existing ships engaged by 5 December 2024 keep the pre-2023/946 Annex I.
* Art. 8(1): certificate of compliance, Hs indicated for section A, valid in areas with the same
  or a lower Hs; Art. 8(2), (3): recognition of Member State and third-country certificates.
* Art. 9(1): notice one month before additional ships for a shorter period; Art. 9(2): rapid
  replacement under Directive 2017/2110 instead; Art. 9(3): seasonal service of at most six
  months a year, notice three months before; Art. 9(4): lower seasonal Hs; Art. 9(5):
  certificate.
* Art. 10, Art. 10a: delegation for five years from 26 July 2019, report nine months and
  opposition three months before the end, objection within two months extendable by two.
* Art. 12: effective, proportionate and dissuasive penalties. Art. 13: transposition before
  17 November 2004. Art. 13a: evaluation by 5 June 2033. Art. 14: entry into force on the day
  of publication, 17 May 2003. Art. 15: addressed to the Member States.
* Annex I, section A, point 1.1: 0,5 m of water if fr is 0,3 m or less, none if fr is 2,0 m or
  more, linear in between; point 1.3: none if Hs is 1,5 m or less, the full point 1.1 value if
  Hs is 4,0 m or more, linear in between, subject to points 1.3.4 and 1.3.5; point 2.3:
  bulkheads 8 hw high (at least 4 m when hw is 0,5 m), never under 2,2 m; point 2.5: freeing
  ports A ≥ 0,3 l, residual freeboard 1,0 m, within 0,6 m of the deck, lower edge within 2 cm,
  closing flaps. Appendix: model of at least 3 m or scale 1:40, hull at most 4 mm, damage
  within ± 35 % LBP, extra test within ± 10 %, heel at least 1°, Hs capped at 4 m, basin depth
  at least 1 m, at least 10 runs of at least 30 minutes, capsize above 30° roll or 20° steady
  heel for more than three minutes.
* Annex I, section B: R = 0,000088 N + 0,7488 below 1 000 persons, R = 0,0369 ln(N + 89,048)
  + 0,579 from 1 000 to 1 350.
* Annex III: notification details (8 general items, 8 for probabilistic requirements, 2 for
  section A).

## Assumptions

1. Annex I, section B: the plain text of the consolidated version drops the operators of both
   formulas ("0,000088 * N 0,7488", "ln (N 89,048 ) 0,579"). They are read as additions: the
   two branches then nearly meet at N = 1 000 (0,8368 and 0,8370).
2. Annex I, section B: the natural logarithm of the second branch is an input (in millionths),
   not computed here. R is truncated to whole millionths.
3. Art. 6: a ship is "engaged by 5 December 2024" if its first regular service to or from a
   Member State port began on or before that day, and "introduced after" otherwise. An existing
   ship introduced after that day that was already certified under the Directive falls under
   neither Art. 6(4), (5) nor Art. 6(6); `options` returns `none` for it.
4. Art. 6(6): the pre-2023/946 Annex I is a regime tag only; it was not read. Its section A
   points 1.1 to 2.6 carry the ▼B and ▼M1 markers in the consolidated text, so they are
   unchanged, and the certificate under that regime is treated like a section A certificate
   (Art. 8(1)).
5. Art. 9(1), (3): "not later than one (three) month(s) before" is met when the notice date
   plus one (three) month(s), computed with `Date.addMonths`, is on or before the start.
6. Annex I, section A, point 2.3: with hanging car decks the minimum height is the greater of
   2,2 m and the height to the underside of the lowered hanging deck, as in Annex II, Part I,
   paragraph 2.3(a) and (b).
7. Annex I, section A, point 1.3 is a power of the flag State: the reduction applies only when
   the flag State uses it and points 1.3.4 and 1.3.5 are met.
8. Directive 2023/946 entered into force on the twentieth day after its publication of
   15 May 2023, that is 4 June 2023, the date of the consolidated version (its own entry into
   force article was not read).
9. Annex I, section B: compliance means an attained index A not less than R, the rule of SOLAS
   Regulation II-1/B/6, which the Directive does not reproduce.

Not modelled: the SOLAS 90, 2009 and 2020 calculations themselves, the high-efficiency drainage
reduction (point 1.2, no figure), model test documentation and wave spectra (the peak period
formula of point 4.1 of the Appendix is missing from the plain text), and Annex II except as
cited.
-/

namespace EuLaw.Transport.RoRoStability

open EuLaw.Time
open EuLaw.Time.Reg1182_71 (Period periodEndDate)
open EuLaw.Institutions.OfficialJournal (entryIntoForce EntryIntoForceRule)

/-! ## Art. 1 and Art. 2: purpose and definitions -/

/-- Art. 1: the Directive lays down a uniform level of specific stability requirements to
    improve survivability after collision damage. -/
inductive Objective where
  /-- Art. 1: survivability of the ship in case of collision damage. -/
  | survivability
  /-- Art. 1: a high level of safety for passengers and crew. -/
  | safetyOfPersons
  deriving DecidableEq, Repr

/-- Art. 2(d): passengers are the persons on board other than the master, crew and persons
    employed on the ship's business and children under one year (same wording as Art. 2(k) of
    Directive 2009/45/EC, reused). -/
def passengersOf (p : PassengerShips.PersonsOnBoard) : Nat := p.passengers

/-- Art. 2(a): a ro-ro passenger ship carries more than 12 passengers and has ro-ro cargo
    spaces or special category spaces. -/
def isRoRoPassengerShip (passengers : Nat) (roRoOrSpecialCategorySpaces : Bool) : Bool :=
  PassengerShips.carriesPassengers passengers && roRoOrSpecialCategorySpaces

/-- Art. 2(b): the cut-off date, 5 December 2024. -/
def cutoff : Date := ⟨2024, 12, 5⟩

/-- Art. 2(b)(i) and (ii): a similar stage of construction is reached when construction
    identifiable with the ship has begun and at least 50 tonnes or 1 % of the estimated mass of
    structural material, whichever is less, is assembled (reused from Directive 2009/45). -/
def similarStageReached (identifiable : Bool) (assembledKg estimatedMassKg : Nat) : Bool :=
  PassengerShips.similarStage identifiable assembledKg estimatedMassKg

/-- Art. 2(b) and (c): a ship whose keel was laid, or which reached a similar stage, before
    5 December 2024 is existing; otherwise it is new. -/
def isNewByKeel (keelOrSimilarStage : Date) : Bool := decide (cutoff ≤ keelOrSimilarStage)

/-- Art. 2(f): the facts of a regular service. -/
structure ServiceFacts where
  /-- Art. 2(f): crossings between the same two or more ports, or voyages from and to the same
      port without intermediate calls. -/
  samePorts : Bool
  /-- Art. 2(f)(i): a published timetable. -/
  publishedTimetable : Bool
  /-- Art. 2(f)(ii): crossings so regular or frequent that they form a recognisable systematic
      series. -/
  systematicSeries : Bool
  deriving Repr

/-- Art. 2(f): a regular service. -/
def ServiceFacts.isRegular (s : ServiceFacts) : Bool :=
  s.samePorts && (s.publishedTimetable || s.systematicSeries)

/-- Art. 2(j): a port, with its State and whether that State is a Member State. -/
structure Port where
  /-- Art. 2(j): the State of the port. -/
  state : String
  /-- Art. 2(j): whether that State is a Member State. -/
  memberState : Bool
  deriving Repr

/-- Art. 2(j): an international voyage runs from a port of a Member State to a port outside
    that Member State, or the reverse. -/
def internationalVoyage (a b : Port) : Bool :=
  (a.memberState || b.memberState) && a.state != b.state

/-! ## Art. 3: scope -/

/-- Art. 3(1): the facts deciding scope. The flag is deliberately absent. -/
structure ScopeFacts where
  /-- Art. 2(d): passengers carried. -/
  passengers : Nat
  /-- Art. 2(a): ro-ro cargo spaces or special category spaces. -/
  roRoSpaces : Bool
  /-- Art. 2(f): the service. -/
  service : ServiceFacts
  /-- Art. 2(j): the voyage's ports. -/
  origin : Port
  /-- Art. 2(j): the voyage's ports. -/
  destination : Port
  deriving Repr

/-- Art. 3(1): the Directive applies to ro-ro passenger ships operating to or from a port of a
    Member State on a regular service, regardless of flag, on international voyages. -/
def inScope (f : ScopeFacts) : Bool :=
  isRoRoPassengerShip f.passengers f.roRoSpaces && f.service.isRegular &&
    internationalVoyage f.origin f.destination

/-- Art. 3(2): the Port State lets a ship flying the flag of a third country engage on regular
    service from or to its ports only if it complies fully with the Directive. Ships under a
    Member State flag are bound by Arts. 3(1), 6 and 8(1) in any event. -/
def thirdCountryShipMayEngage (compliesFully : Bool) : Bool := compliesFully

/-- Art. 3(3): a Member State without seaports and without in-scope ships under its flag may
    derogate. -/
def mayDerogate (hasSeaports hasInScopeShips : Bool) : Bool := !hasSeaports && !hasInScopeShips

/-- Art. 3(3): the derogation is communicated to the Commission by 5 December 2024. -/
def derogationCommunicationBy : Date := ⟨2024, 12, 5⟩

/-- Art. 3(3): a derogating Member State may not allow in-scope ships to fly its flag until it
    has transposed and implemented the Directive. -/
def mayAllowFlag (derogating transposed : Bool) : Bool := !derogating || transposed

/-! ## Arts. 4 and 5: significant wave heights and sea areas -/

/-- Art. 4: the Hs of an area is one not exceeded with a probability of more than 10 % on a
    yearly basis (probability in basis points). -/
def isDesignHs (exceedanceBp : Nat) : Bool := exceedanceBp ≤ 1000

/-- Art. 5(2): where a route crosses several sea areas the ship meets the requirements for the
    highest Hs (mm) of those areas. -/
def routeHs (areas : List Nat) : Nat := areas.foldr max 0

/-- Helper for Art. 5(2): the route value is at most `h` iff every area is. -/
theorem routeHs_le_iff (areas : List Nat) (h : Nat) :
    routeHs areas ≤ h ↔ ∀ a ∈ areas, a ≤ h := by
  induction areas with
  | nil => simp [routeHs]
  | cons x xs ih =>
    simp only [routeHs, List.foldr_cons, List.mem_cons] at *
    constructor
    · intro hle a ha
      have h1 : x ≤ h := Nat.le_trans (Nat.le_max_left _ _) hle
      have h2 : xs.foldr max 0 ≤ h := Nat.le_trans (Nat.le_max_right _ _) hle
      cases ha with
      | inl e => subst e; exact h1
      | inr m => exact (ih.mp h2) a m
    · intro hall
      exact Nat.max_le.mpr ⟨hall x (Or.inl rfl), ih.mpr (fun a m => hall a (Or.inr m))⟩

/-- Art. 5(2): every area of the route has an Hs at most the route value. -/
theorem le_routeHs (areas : List Nat) (a : Nat) (h : a ∈ areas) : a ≤ routeHs areas :=
  (routeHs_le_iff areas (routeHs areas)).mp (Nat.le_refl _) a h

/-- Art. 5(1) and (3): the Port State's list of sea areas is established, kept up to date,
    published on the maritime authority's website and notified to the Commission. -/
structure SeaAreaList where
  /-- Art. 5(1): established and kept updated. -/
  upToDate : Bool
  /-- Art. 5(3): published in a public database on the authority's website. -/
  published : Bool
  /-- Art. 5(3): location, updates and reasons notified to the Commission. -/
  notified : Bool
  deriving Repr

/-- Art. 5(1) and (3): the list duties are met. -/
def SeaAreaList.compliant (l : SeaAreaList) : Bool := l.upToDate && l.published && l.notified

/-! ## Art. 6: specific stability requirements -/

/-- Art. 6(1), (2), (4) and (5): the persons-on-board threshold, 1 350. -/
def personsThreshold : Nat := 1350

/-- Art. 6: the sets of specific stability requirements. -/
inductive Standard where
  /-- Art. 6(1), 6(4)(a): SOLAS 2020, Chapter II-1, Part B. -/
  | solas2020PartB
  /-- Art. 6(2)(a), 6(5)(a): Annex I, section A (water on deck, Stockholm Agreement). -/
  | sectionA
  /-- Art. 6(2)(b), 6(5)(b): Annex I, section B (SOLAS 2020 with the derogating index R). -/
  | sectionB
  /-- Art. 6(4)(b): Annex I, section A in addition to SOLAS 2009, Chapter II-1, Part B. -/
  | sectionAPlusSolas2009PartB
  /-- Art. 6(6): Annex I as it applied before Directive 2023/946 entered into force. -/
  | annexIPre2023
  deriving DecidableEq, Repr

/-- Art. 8(1) second subparagraph: the standards that apply the water-on-deck method of
    Annex I, section A, and whose certificate indicates an Hs (Assumption 4). -/
def Standard.usesWaterOnDeck : Standard → Bool
  | .sectionA | .sectionAPlusSolas2009PartB | .annexIPre2023 => true
  | .solas2020PartB | .sectionB => false

/-- Art. 2(b) and Art. 6: the facts that decide the applicable requirements. -/
structure RoRoShip where
  /-- Art. 2(b): date the keel was laid or a similar stage was reached. -/
  keelOrSimilarStage : Date
  /-- Art. 6: persons the ship is certified to carry. -/
  personsCertified : Nat
  /-- Art. 6(4) to (6): first engagement in regular service to or from a Member State port. -/
  firstRegularService : Date
  /-- Art. 6(4), (5): whether the ship was ever certified in accordance with the Directive. -/
  previouslyCertified : Bool
  deriving Repr

/-- Art. 2(b), (c): the ship is new. -/
def RoRoShip.isNew (s : RoRoShip) : Bool := isNewByKeel s.keelOrSimilarStage

/-- Art. 6(6): the ship was engaged in regular service by 5 December 2024 (Assumption 3). -/
def RoRoShip.engagedByCutoff (s : RoRoShip) : Bool := decide (s.firstRegularService ≤ cutoff)

/-- Art. 6(1), (2), (4) to (6): the standards among which the company may choose; `none` for
    an existing ship introduced after 5 December 2024 that was already certified, which no
    paragraph covers (Assumption 3). -/
def options (s : RoRoShip) : Option (List Standard) :=
  if s.isNew then
    if personsThreshold < s.personsCertified then some [.solas2020PartB]
    else some [.sectionA, .sectionB]
  else if s.engagedByCutoff then some [.annexIPre2023]
  else if s.previouslyCertified then none
  else if personsThreshold < s.personsCertified then
    some [.solas2020PartB, .sectionAPlusSolas2009PartB]
  else some [.sectionA, .sectionB]

/-- Art. 6: the ship complies if the standard it meets is one of its options. -/
def complies (s : RoRoShip) (met : Standard) : Bool :=
  match options s with
  | some l => l.contains met
  | none => false

/-- Art. 6(2): the flag State notifies the Commission of the choice for new ships of 1 350 or
    fewer persons. -/
def mustNotifyChoice (s : RoRoShip) : Bool :=
  s.isNew && decide (s.personsCertified ≤ personsThreshold)

/-- Art. 6(2): the notification is due two months from the issue of the Art. 8 certificate,
    computed under Regulation 1182/71 with the given public holidays. -/
def choiceNotificationDue (hol : List Date) (certificateIssued : Date) : Date :=
  periodEndDate hol certificateIssued (.months 2)

/-- Art. 6(2) and Annex III: the parts of the notification. -/
inductive AnnexIIIPart where
  /-- Annex III, part I: general data. -/
  | general
  /-- Annex III, part II: data for ships under the probabilistic requirements. -/
  | probabilistic
  /-- Annex III, part III: data for ships applying Annex I, section A. -/
  | sectionA
  deriving DecidableEq, Repr

/-- Annex III: number of items in each part. -/
def AnnexIIIPart.items : AnnexIIIPart → Nat
  | .general => 8
  | .probabilistic => 8
  | .sectionA => 2

/-- Art. 6(2) and Annex III: the parts to notify for the option chosen. -/
def notificationParts : Standard → List AnnexIIIPart
  | .sectionA => [.general, .sectionA]
  | .sectionB => [.general, .probabilistic]
  | _ => []

/-- Art. 6(3): the Annex II guidelines are used for section A in so far as practicable and
    compatible with the ship's design. -/
def guidelinesApply (standard : Standard) (practicable : Bool) : Bool :=
  standard.usesWaterOnDeck && practicable

/-! ## Annex I, section A: water on deck -/

/-- Annex I, section A: the common denominator 4 250 000 (= 1 700 × 2 500) of water heights. -/
def denom : Nat := 4250000

/-- Annex I, section A, point 1.1: height of water on deck as a function of the residual
    freeboard fr (mm), times 1 700: 0,5 m if fr is 0,3 m or less, nil if fr is 2,0 m or more,
    linear in between. -/
def hw11Num (fr : Nat) : Nat :=
  if fr ≤ 300 then 850000 else if 2000 ≤ fr then 0 else 500 * (2000 - fr)

/-- Annex I, section A, point 1.3: the significant wave height factor out of 2 500: nil at
    1,5 m or less, full at 4,0 m or more, linear in between. -/
def hsFactor (hs : Nat) : Nat :=
  if hs ≤ 1500 then 0 else if 4000 ≤ hs then 2500 else hs - 1500

/-- Annex I, section A, point 1.1: the water height over `denom`, without reduction. -/
def water11 (fr : Nat) : Nat := hw11Num fr * 2500

/-- Annex I, section A, point 1.3: the reduced water height over `denom` for an area of
    significant wave height `hs` (mm). -/
def water13 (fr hs : Nat) : Nat := hw11Num fr * hsFactor hs

/-- Annex I, section A, points 1.1 and 1.3: the facts of a damage case. -/
structure WaterOnDeckCase where
  /-- Art. 2(m), point 1.1: residual freeboard (mm). -/
  residualFreeboard : Nat
  /-- Point 1.3: the ship operates in a geographically defined restricted area. -/
  restrictedArea : Bool
  /-- Point 1.3: Hs defining the area (mm). -/
  areaHs : Nat
  /-- Point 1.3: the flag State uses its power to reduce. -/
  flagStateReduces : Bool
  /-- Point 1.3.4: the flag State is satisfied that the area is represented by an Hs not
      exceeded with a probability of more than 10 %. -/
  hsRepresentative : Bool
  /-- Point 1.3.5: the area and any part of the year are entered on the certificates. -/
  enteredOnCertificates : Bool
  deriving Repr

/-- Annex I, section A, point 1.3: the reduction is available (Assumption 7). -/
def WaterOnDeckCase.reductionApplies (c : WaterOnDeckCase) : Bool :=
  c.restrictedArea && c.flagStateReduces && c.hsRepresentative && c.enteredOnCertificates

/-- Annex I, section A, points 1.1 and 1.3: the assumed height of water on deck, over
    `denom`. -/
def WaterOnDeckCase.water (c : WaterOnDeckCase) : Nat :=
  if c.reductionApplies then water13 c.residualFreeboard c.areaHs
  else water11 c.residualFreeboard

/-- Helper for Annex I, section A, point 1.1: never more than 0,5 m. -/
theorem hw11Num_le (fr : Nat) : hw11Num fr ≤ 850000 := by
  unfold hw11Num
  by_cases h1 : fr ≤ 300 <;> by_cases h2 : 2000 ≤ fr <;> simp [h1, h2] <;> omega

/-- Annex I, section A, point 1.1: more residual freeboard, never more water. -/
theorem hw11Num_antitone {a b : Nat} (h : a ≤ b) : hw11Num b ≤ hw11Num a := by
  unfold hw11Num
  by_cases h1 : a ≤ 300 <;> by_cases h2 : 2000 ≤ a <;> by_cases h3 : b ≤ 300 <;>
    by_cases h4 : 2000 ≤ b <;> simp [h1, h2, h3, h4] <;> omega

/-- Helper for Annex I, section A, point 1.3: the factor is at most 2 500. -/
theorem hsFactor_le (hs : Nat) : hsFactor hs ≤ 2500 := by
  unfold hsFactor
  by_cases h1 : hs ≤ 1500 <;> by_cases h2 : 4000 ≤ hs <;> simp [h1, h2] <;> omega

/-- Annex I, section A, point 1.3: a higher Hs, never less water. -/
theorem hsFactor_mono {a b : Nat} (h : a ≤ b) : hsFactor a ≤ hsFactor b := by
  unfold hsFactor
  by_cases h1 : a ≤ 1500 <;> by_cases h2 : 4000 ≤ a <;> by_cases h3 : b ≤ 1500 <;>
    by_cases h4 : 4000 ≤ b <;> simp [h1, h2, h3, h4] <;> omega

/-- Annex I, section A, point 1.1: the water on deck never exceeds 0,5 m. -/
theorem water11_le (fr : Nat) : water11 fr ≤ 500 * denom := by
  unfold water11 denom
  have := hw11Num_le fr
  omega

/-- Annex I, section A, point 1.1: 0,5 m when fr is 0,3 m or less. -/
theorem water11_low {fr : Nat} (h : fr ≤ 300) : water11 fr = 500 * denom := by
  simp [water11, hw11Num, denom, h]

/-- Annex I, section A, point 1.1: no water when fr is 2,0 m or more. -/
theorem water11_high {fr : Nat} (h : 2000 ≤ fr) : water11 fr = 0 := by
  have : ¬ fr ≤ 300 := by omega
  simp [water11, hw11Num, this, h]

/-- Annex I, section A, point 1.3: the reduced water never exceeds the point 1.1 water. -/
theorem water13_le_water11 (fr hs : Nat) : water13 fr hs ≤ water11 fr :=
  Nat.mul_le_mul_left _ (hsFactor_le hs)

/-- Annex I, section A, point 1.3: monotone in the significant wave height. -/
theorem water13_mono_hs (fr : Nat) {a b : Nat} (h : a ≤ b) : water13 fr a ≤ water13 fr b :=
  Nat.mul_le_mul_left _ (hsFactor_mono h)

/-- Annex I, section A, point 1.3: antitone in the residual freeboard. -/
theorem water13_antitone_fr (hs : Nat) {a b : Nat} (h : a ≤ b) : water13 b hs ≤ water13 a hs :=
  Nat.mul_le_mul_right _ (hw11Num_antitone h)

/-- Annex I, section A, point 1.3.1: no water when Hs is 1,5 m or less. -/
theorem water13_calm (fr : Nat) {hs : Nat} (h : hs ≤ 1500) : water13 fr hs = 0 := by
  simp [water13, hsFactor, h]

/-- Annex I, section A, point 1.3.2: the point 1.1 value when Hs is 4,0 m or more. -/
theorem water13_rough (fr : Nat) {hs : Nat} (h : 4000 ≤ hs) : water13 fr hs = water11 fr := by
  have : ¬ hs ≤ 1500 := by omega
  simp [water13, water11, hsFactor, this, h]

/-- Annex I, section A, points 1.1 and 1.3: the assumed water never exceeds the unreduced
    point 1.1 water. -/
theorem water_le_water11 (c : WaterOnDeckCase) : c.water ≤ water11 c.residualFreeboard := by
  unfold WaterOnDeckCase.water
  by_cases h : c.reductionApplies = true
  · simp only [h, ite_true]; exact water13_le_water11 _ _
  · simp only [h]; exact Nat.le_refl _

/-! ### Annex I, section A, points 2.3 to 2.5: bulkheads and freeing ports -/

/-- Annex I, section A, point 2.3: the height (mm) of the underside of a lowered hanging car
    deck, if any, enters the minimum bulkhead height (Assumption 6). -/
def minBulkhead (hangingDeck : Option Nat) : Nat := max 2200 (hangingDeck.getD 0)

/-- Annex I, section A, point 2.3: a bulkhead of height `bh` (mm) confining water `water`
    (over `denom`) is high enough: at least 8 hw, at least the minimum. Point 2.4: other heights
    may be accepted on the basis of detailed model tests. -/
def bulkheadHighEnough (bh water : Nat) (hangingDeck : Option Nat) (modelTested : Bool) : Bool :=
  modelTested || (decide (8 * water ≤ bh * denom) && decide (minBulkhead hangingDeck ≤ bh))

/-- Annex I, section A, point 2.3: since the water is at most 0,5 m, 8 hw never asks for more
    than 4 m, so a 4 m bulkhead (above any hanging deck) always suffices. -/
theorem four_metres_suffice (fr : Nat) (hd : Option Nat) (h : hd.getD 0 ≤ 4000) :
    bulkheadHighEnough 4000 (water11 fr) hd false = true := by
  have hw := water11_le fr
  unfold denom at hw
  have hm : max 2200 (hd.getD 0) ≤ 4000 := Nat.max_le.mpr ⟨by omega, h⟩
  unfold bulkheadHighEnough minBulkhead denom
  rw [Bool.false_or, Bool.and_eq_true, decide_eq_true_iff, decide_eq_true_iff]
  exact ⟨by omega, hm⟩

/-- Annex I, section A, point 2.5: freeing ports of a compartment of the damaged ro-ro deck. -/
structure FreeingPorts where
  /-- Point 2.5.1: total area of freeing ports on each side (the smaller side, cm²). -/
  areaEachSide : Nat
  /-- Point 2.5.1: length of the compartment (mm). -/
  compartmentLength : Nat
  /-- Point 2.5.2: residual freeboard in the worst damage condition, without water (mm). -/
  residualFreeboard : Nat
  /-- Point 2.5.3: height of the top of the ports above the damaged deck (mm). -/
  upperEdge : Nat
  /-- Point 2.5.3: height of the lower edge above the damaged deck (mm). -/
  lowerEdge : Nat
  /-- Point 2.5.4: closing devices or flaps that let water drain out but not in. -/
  closingFlaps : Bool
  deriving Repr

/-- Annex I, section A, point 2.5: the accumulated water need not be taken into account for the
    compartment. A ≥ 0,3 l with A in m² and l in m is A(cm²) ≥ 3 l(mm). -/
def FreeingPorts.exempt (f : FreeingPorts) : Bool :=
  decide (3 * f.compartmentLength ≤ f.areaEachSide) && decide (1000 ≤ f.residualFreeboard) &&
    decide (f.upperEdge ≤ 600) && decide (f.lowerEdge ≤ 20) && f.closingFlaps

/-- Annex I, section A, points 1.1 and 2.5: the water assumed in a compartment. -/
def compartmentWater (c : WaterOnDeckCase) (ports : Option FreeingPorts) : Nat :=
  match ports with
  | some f => if f.exempt then 0 else c.water
  | none => c.water

/-- Annex I, section A, point 2.5: freeing ports never increase the water. -/
theorem compartmentWater_le (c : WaterOnDeckCase) (p : Option FreeingPorts) :
    compartmentWater c p ≤ c.water := by
  unfold compartmentWater
  cases p with
  | none => exact Nat.le_refl _
  | some f => by_cases h : f.exempt = true <;> simp [h]

/-! ### Annex I, section A, point 1.4 and Appendix: model tests -/

/-- Annex I, Appendix, point 4.1: the Hs of the model test is the area's, limited to 4 m. -/
def modelTestHs (areaHs : Nat) : Nat := min areaHs 4000

/-- Annex I, Appendix, point 3: the model and basin (lengths in mm). -/
structure ModelSetup where
  /-- Point 3.2.1: length of the ship between perpendiculars. -/
  shipLbp : Nat
  /-- Point 3.2.1: length of the model between perpendiculars. -/
  modelLbp : Nat
  /-- Point 3.2.2: hull thickness of flooded spaces. -/
  hullThickness : Nat
  /-- Point 3.1.1: distance of the damage centreline from midship, full scale. -/
  damageFromMidship : Nat
  /-- Point 3.1.2: an additional test within ± 10 % LBP was carried out. -/
  additionalMidshipTest : Bool
  /-- Point 3.3: additional heel towards damage, tenths of a degree. -/
  heelTowardsDamage : Nat
  /-- Point 4.1.2: basin depth. -/
  basinDepth : Nat
  deriving Repr

/-- Annex I, Appendix, points 3.1, 3.2.1, 3.2.2, 3.3 and 4.1.2: the setup meets the figures: model at
    least 3 m and at least scale 1:40, hull at most 4 mm, damage within ± 35 % LBP, an extra
    test within ± 10 % if the damage lies outside, heel at least 1°, basin depth at least 1 m. -/
def ModelSetup.ok (m : ModelSetup) : Bool :=
  decide (3000 ≤ m.modelLbp) && decide (m.shipLbp ≤ 40 * m.modelLbp) &&
    decide (m.hullThickness ≤ 4) && decide (100 * m.damageFromMidship ≤ 35 * m.shipLbp) &&
    (decide (100 * m.damageFromMidship ≤ 10 * m.shipLbp) || m.additionalMidshipTest) &&
    decide (10 ≤ m.heelTowardsDamage) && decide (1000 ≤ m.basinDepth)

/-- Annex I, Appendix, points 4.3 and 5: one experiment. -/
structure Run where
  /-- Point 4.3: duration at full scale (minutes). -/
  minutes : Nat
  /-- Point 5: a stationary state was reached. -/
  stationary : Bool
  /-- Point 5: largest roll angle (tenths of a degree). -/
  maxRoll : Nat
  /-- Point 5: steady (average) heel (tenths of a degree). -/
  steadyHeel : Nat
  /-- Point 5: how long that steady heel lasted (seconds, full scale). -/
  steadyHeelSeconds : Nat
  deriving Repr

/-- Annex I, Appendix, point 5: the model capsized: roll of more than 30° or a steady heel of more than
    20° for longer than three minutes, even with a stationary state. -/
def Run.capsized (r : Run) : Bool :=
  decide (300 < r.maxRoll) || (decide (200 < r.steadyHeel) && decide (180 < r.steadyHeelSeconds))

/-- Annex I, Appendix, points 4.3 and 5: the run counts: at least 30 minutes, stationary, no capsize. -/
def Run.survived (r : Run) : Bool := decide (30 ≤ r.minutes) && r.stationary && !r.capsized

/-- Annex I, section A, point 1.4 and Appendix, points 4.3 and 5: at least 10 experiments, all
    survived, with a compliant setup. -/
def modelTestPassed (m : ModelSetup) (runs : List Run) : Bool :=
  m.ok && decide (10 ≤ runs.length) && runs.all Run.survived

/-- Annex I, Appendix, point 4.3: fewer than ten runs never pass. -/
theorem modelTest_needs_ten (m : ModelSetup) (runs : List Run) (h : runs.length < 10) :
    modelTestPassed m runs = false := by
  have : ¬ 10 ≤ runs.length := by omega
  simp [modelTestPassed, this]

/-- Annex I, Appendix, point 4.1: the test Hs never exceeds 4 m. -/
theorem modelTestHs_le (hs : Nat) : modelTestHs hs ≤ 4000 := Nat.min_le_right _ _

/-! ## Annex I, section B: required subdivision index -/

/-- Annex I, section B: R for fewer than 1 000 persons, in millionths (0,000088 N + 0,7488,
    Assumption 1). -/
def rLinear (n : Nat) : Nat := 88 * n + 748800

/-- Annex I, section B: R from 1 000 to 1 350 persons, in millionths, given ln(N + 89,048) in
    millionths (0,0369 ln(N + 89,048) + 0,579, Assumptions 1 and 2). -/
def rLog (lnMicro : Nat) : Nat := 36900 * lnMicro / 1000000 + 579000

/-- Annex I, section B: the required subdivision index for N persons on board; none above
    1 350, where section B is not an option (Art. 6(2), (5)). -/
def requiredIndex (n lnMicro : Nat) : Option Nat :=
  if n < 1000 then some (rLinear n)
  else if n ≤ personsThreshold then some (rLog lnMicro)
  else none

/-- Annex I, section B: the ship meets the index if its attained index is not less than R
    (Assumption 9). -/
def meetsSectionB (n lnMicro attained : Nat) : Bool :=
  match requiredIndex n lnMicro with
  | some r => decide (r ≤ attained)
  | none => false

/-- Annex I, section B: below 1 000 persons, more persons, a higher R. -/
theorem rLinear_mono {a b : Nat} (h : a ≤ b) : rLinear a ≤ rLinear b := by
  unfold rLinear; omega

/-- Annex I, section B: below 1 000 persons R stays under 0,8368. -/
theorem rLinear_lt {n : Nat} (h : n < 1000) : rLinear n < 836800 := by
  unfold rLinear; omega

/-- Annex I, section B: R grows with the logarithm. -/
theorem rLog_mono {a b : Nat} (h : a ≤ b) : rLog a ≤ rLog b := by
  unfold rLog
  exact Nat.add_le_add_right (Nat.div_le_div_right (Nat.mul_le_mul_left _ h)) _

/-- Annex I, section B: no index above 1 350 persons. -/
theorem requiredIndex_none {n : Nat} (l : Nat) (h : personsThreshold < n) :
    requiredIndex n l = none := by
  have h1 : ¬ n < 1000 := by unfold personsThreshold at h; omega
  have h2 : ¬ n ≤ personsThreshold := by omega
  simp [requiredIndex, h1, h2]

/-! ## Art. 8: certificates -/

/-- Art. 8(1): the certificate of compliance. -/
structure Certificate where
  /-- Art. 6(4), (5), 8(1): the requirements applied, noted on the certificate. -/
  standard : Standard
  /-- Art. 8(1): the Hs (mm) up to which the ship meets section A, if indicated. -/
  hs : Option Nat
  deriving Repr

/-- Art. 8(1): a section A certificate indicates an Hs. -/
def Certificate.wellFormed (c : Certificate) : Bool := !c.standard.usesWaterOnDeck || c.hs.isSome

/-- Art. 8(1) third subparagraph: valid as long as the ship operates in an area with the same
    or a lower Hs. -/
def Certificate.validIn (c : Certificate) (areaHs : Nat) : Bool :=
  if c.standard.usesWaterOnDeck then
    match c.hs with
    | some h => decide (areaHs ≤ h)
    | none => false
  else true

/-- Art. 5(2) and Art. 8(1): valid on a route if valid for its highest Hs. -/
def Certificate.validOnRoute (c : Certificate) (areas : List Nat) : Bool :=
  c.validIn (routeHs areas)

/-- Art. 5(2) and Art. 8(1): valid on a route iff valid in each of its sea areas (for a
    well-formed section A certificate). -/
theorem validOnRoute_iff (c : Certificate) (h : Nat) (hc : c.hs = some h)
    (areas : List Nat) :
    c.validOnRoute areas = true ↔ ∀ a ∈ areas, c.validIn a = true := by
  unfold Certificate.validOnRoute Certificate.validIn
  cases hs : c.standard.usesWaterOnDeck
  · simp
  · simp only [ite_true, hc, decide_eq_true_eq]
    exact routeHs_le_iff areas h

/-- Art. 8(1): a certificate valid in rougher water stays valid in calmer water. -/
theorem validIn_mono (c : Certificate) {a b : Nat} (hab : a ≤ b) (h : c.validIn b = true) :
    c.validIn a = true := by
  unfold Certificate.validIn at *
  cases hs : c.standard.usesWaterOnDeck
  · simp
  · simp only [hs, ite_true] at *
    cases hh : c.hs with
    | none => simp [hh] at h
    | some x =>
      simp only [hh, decide_eq_true_eq] at *
      omega

/-- Art. 8(1) to (3): who issued the certificate. -/
inductive Issuer where
  /-- Art. 8(1), (2): the flag State, a Member State. -/
  | memberState
  /-- Art. 8(3): a third country. -/
  | thirdCountry
  deriving DecidableEq, Repr

/-- Art. 8(2), (3): the Port State recognises Member State certificates issued in compliance
    with the Directive and accepts third-country certificates certifying compliance. -/
def portStateAccepts (_issuer : Issuer) (certifiesCompliance : Bool) : Bool := certifiesCompliance

/-! ## Art. 9: seasonal and other short-time operations -/

/-- Art. 9(1) to (3): the kind of operation. -/
inductive ShortOperation where
  /-- Art. 9(1): additional ships on a year-round service for a shorter period. -/
  | additional
  /-- Art. 9(2): a rapid replacement after unforeseen circumstances. -/
  | replacement
  /-- Art. 9(3): a seasonal service for a shorter period (months per year). -/
  | seasonal (monthsPerYear : Nat)
  deriving DecidableEq, Repr

/-- Art. 9(3): a seasonal service lasts no more than six months a year. -/
def ShortOperation.eligible : ShortOperation → Bool
  | .seasonal m => decide (m ≤ 6)
  | _ => true

/-- Art. 9(1) and (3): months of notice to the Port State; none under Art. 9(2), where
    Art. 4(4) of Directive 2017/2110 and point 1.3 of Annex XVII to Directive 2009/16 apply
    instead. -/
def ShortOperation.noticeMonths : ShortOperation → Option Nat
  | .additional => some 1
  | .replacement => none
  | .seasonal _ => some 3

/-- Art. 9(1) to (3): the notice is in time (Assumption 5). -/
def noticeInTime (op : ShortOperation) (notified start : Date) : Bool :=
  op.eligible &&
    match op.noticeMonths with
    | some n => decide (notified.addMonths n ≤ start)
    | none => true

/-- Art. 9(1), (3): an earlier notice is also in time. -/
theorem noticeInTime_earlier (op : ShortOperation) {a b start : Date} (ha : a.Valid)
    (hb : b.Valid) (hab : a ≤ b) (h : noticeInTime op b start = true) :
    noticeInTime op a start = true := by
  unfold noticeInTime at *
  cases hn : op.noticeMonths with
  | none => simp only [hn] at h ⊢; exact h
  | some n =>
    simp only [hn, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
    exact ⟨h.1, Nat.le_trans (Date.addMonths_mono ha hb hab n) h.2⟩

/-- Art. 9(4): for a section A ship on a short operation, the agreed lower seasonal Hs may be
    used instead of the year-round Hs of the sea area. -/
def effectiveHs (standard : Standard) (yearRound seasonal : Nat) (shortOperation agreed : Bool) :
    Nat :=
  if standard.usesWaterOnDeck && shortOperation && agreed && decide (seasonal < yearRound) then
    seasonal
  else yearRound

/-- Art. 9(4): the seasonal value never raises the Hs. -/
theorem effectiveHs_le (s : Standard) (y v : Nat) (o a : Bool) : effectiveHs s y v o a ≤ y := by
  unfold effectiveHs
  split
  · rename_i h
    simp only [Bool.and_eq_true, decide_eq_true_eq] at h
    omega
  · exact Nat.le_refl _

/-- Art. 9(5): a ship on such operations carries a certificate under Art. 8(1). -/
def shortOperationLawful (portStateAgreed : Bool) (cert : Option Certificate) : Bool :=
  portStateAgreed && cert.isSome

/-! ## Arts. 10 and 10a: delegated acts -/

/-- Art. 10: the Commission may amend the Annexes by delegated acts to follow IMO developments
    and technical progress. -/
inductive DelegationPurpose where
  /-- Art. 10: developments at international level, in particular in the IMO. -/
  | internationalDevelopments
  /-- Art. 10: effectiveness in the light of experience and technical progress. -/
  | effectiveness
  deriving DecidableEq, Repr

/-- Art. 10a(2): start of the delegation, 26 July 2019. -/
def delegationStart : Date := ⟨2019, 7, 26⟩

/-- Art. 10a(2): end of the first five-year period. -/
def delegationFirstEnd : Date := delegationStart.addMonths 60

/-- Art. 10a(2): the report, nine months before the end of the first period. -/
def delegationReportBy : Date := ⟨2023, 10, 26⟩

/-- Art. 10a(2): opposition to the tacit extension, three months before the end. -/
def delegationOppositionBy : Date := ⟨2024, 4, 26⟩

/-- Art. 10a(6): end of the objection period: two months from notification, extended by two
    months at the initiative of the Parliament or the Council. -/
def objectionEnd (notified : Date) (extended : Bool) : Date :=
  if extended then (notified.addMonths 2).addMonths 2 else notified.addMonths 2

/-- Art. 10a(2): the first period ends on 26 July 2024; report and opposition dates fall nine
    and three months before it. -/
theorem delegation_dates :
    delegationFirstEnd = ⟨2024, 7, 26⟩ ∧ delegationReportBy.addMonths 9 = delegationFirstEnd ∧
    delegationOppositionBy.addMonths 3 = delegationFirstEnd := by decide

/-! ## Arts. 12 to 15: final provisions -/

/-- Art. 12: national penalties are effective, proportionate and dissuasive. -/
structure Penalties where
  /-- Art. 12: effective. -/
  effective : Bool
  /-- Art. 12: proportionate. -/
  proportionate : Bool
  /-- Art. 12: dissuasive. -/
  dissuasive : Bool
  deriving Repr

/-- Art. 12: the penalty rules meet the three requirements. -/
def Penalties.adequate (p : Penalties) : Bool := p.effective && p.proportionate && p.dissuasive

/-- Art. 13: transposition before 17 November 2004. -/
def transpositionDeadline : Date := ⟨2004, 11, 17⟩

/-- Art. 13: national measures in force on `d` are in time if `d` is before 17 November 2004. -/
def transposedInTime (d : Date) : Bool := decide (d < transpositionDeadline)

/-- Art. 13a: the Commission's evaluation by 5 June 2033. -/
def evaluationBy : Date := ⟨2033, 6, 5⟩

/-- Art. 14: publication in the Official Journal, 17 May 2003. -/
def published : Date := ⟨2003, 5, 17⟩

/-- Art. 14: entry into force on the day of publication. -/
def inForce : Date := entryIntoForce published (some .dayOfPublication)

/-- Art. 14: the Directive entered into force on 17 May 2003. -/
theorem inForce_eq : inForce = ⟨2003, 5, 17⟩ := by decide

/-- Art. 6(6): entry into force of Directive 2023/946, published on 15 May 2023, taken as the
    twentieth day after publication (Assumption 8). -/
def amend2023InForce : Date := entryIntoForce ⟨2023, 5, 15⟩ none

/-- Art. 6(6): Directive 2023/946 entered into force on 4 June 2023. -/
theorem amend2023InForce_eq : amend2023InForce = ⟨2023, 6, 4⟩ := by decide

/-- Art. 15: the addressees. -/
inductive Addressee where
  /-- Art. 15: the Member States. -/
  | memberStates
  deriving DecidableEq, Repr

/-! ## Theorems on Art. 6 -/

/-- Art. 2(b), (c): a keel laid on 5 December 2024 makes the ship new. -/
theorem keel_on_cutoff_new (s : RoRoShip) (h : s.keelOrSimilarStage = cutoff) : s.isNew = true := by
  simp [RoRoShip.isNew, isNewByKeel, h]; exact Nat.le_refl _

/-- Art. 6(1): a new ship above 1 350 persons has only SOLAS 2020, Part B. -/
theorem options_new_large (s : RoRoShip) (h1 : s.isNew = true)
    (h2 : personsThreshold < s.personsCertified) : options s = some [.solas2020PartB] := by
  simp [options, h1, h2]

/-- Art. 6(2): a new ship of 1 350 or fewer persons chooses section A or section B. -/
theorem options_new_small (s : RoRoShip) (h1 : s.isNew = true)
    (h2 : s.personsCertified ≤ personsThreshold) : options s = some [.sectionA, .sectionB] := by
  have : ¬ personsThreshold < s.personsCertified := by omega
  simp [options, h1, this]

/-- Art. 6(6): an existing ship engaged by 5 December 2024 keeps the pre-2023/946 Annex I. -/
theorem options_engaged (s : RoRoShip) (h1 : s.isNew = false) (h2 : s.engagedByCutoff = true) :
    options s = some [.annexIPre2023] := by
  simp [options, h1, h2]

/-- Art. 6: the pre-2023/946 Annex I is open exactly to existing ships engaged by
    5 December 2024. -/
theorem pre2023_iff (s : RoRoShip) :
    complies s .annexIPre2023 = true ↔ s.isNew = false ∧ s.engagedByCutoff = true := by
  unfold complies options
  cases h1 : s.isNew <;> cases h2 : s.engagedByCutoff <;> cases h3 : s.previouslyCertified <;>
    by_cases h4 : personsThreshold < s.personsCertified <;> simp [h4]

/-- Art. 6(1): SOLAS 2020 is never an option for a ship of 1 350 or fewer persons. -/
theorem solas2020_only_large (s : RoRoShip) (h : complies s .solas2020PartB = true) :
    personsThreshold < s.personsCertified := by
  revert h
  unfold complies options
  cases h1 : s.isNew <;> cases h2 : s.engagedByCutoff <;> cases h3 : s.previouslyCertified <;>
    by_cases h4 : personsThreshold < s.personsCertified <;> simp [h4]

/-- Art. 6(2), (5): section B is never an option above 1 350 persons. -/
theorem sectionB_only_small (s : RoRoShip) (h : complies s .sectionB = true) :
    s.personsCertified ≤ personsThreshold := by
  revert h
  unfold complies options
  cases h1 : s.isNew <;> cases h2 : s.engagedByCutoff <;> cases h3 : s.previouslyCertified <;>
    by_cases h4 : personsThreshold < s.personsCertified <;> simp [h4] <;> omega

/-- Art. 6: whenever a paragraph applies, it offers at least one standard and at most two. -/
theorem options_shape (s : RoRoShip) (l : List Standard) (h : options s = some l) :
    0 < l.length ∧ l.length ≤ 2 := by
  revert h
  unfold options
  cases h1 : s.isNew <;> cases h2 : s.engagedByCutoff <;> cases h3 : s.previouslyCertified <;>
    by_cases h4 : personsThreshold < s.personsCertified <;> simp [h4] <;> intro h <;>
    subst h <;> decide

/-- Art. 6: counterexample to "every in-scope existing ship has a standard": an existing ship
    first brought into Union regular service in 2025 that was already certified fits none of
    Art. 6(4) to (6) (Assumption 3). -/
theorem options_gap : ∃ s : RoRoShip, options s = none :=
  ⟨⟨⟨2010, 1, 15⟩, 900, ⟨2025, 4, 1⟩, true⟩, by decide⟩

/-- Art. 6(2): non-vacuity: a new ship for 1 000 persons complies by meeting section B. -/
theorem complies_witness : complies ⟨⟨2025, 3, 10⟩, 1000, ⟨2027, 6, 1⟩, false⟩ .sectionB = true := by
  decide

/-- Annex I, section A, point 1.3: non-vacuity: in an area of Hs 2,75 m the reduction is strict
    (0,125 m instead of 0,25 m for fr 1,15 m). -/
theorem water13_strict : water13 1150 2750 < water11 1150 := by decide

/-- Art. 6(2): the notified option is section A or B, and Annex III asks for the general data
    and the part matching the choice: 10 items for section A, 16 for section B. -/
theorem notification_items :
    ((notificationParts .sectionA).map AnnexIIIPart.items).foldr (· + ·) 0 = 10 ∧
    ((notificationParts .sectionB).map AnnexIIIPart.items).foldr (· + ·) 0 = 16 := by decide

/-! ## Sea areas agreed between States, Annex amendments and penalties (Arts. 5, 10 and 12) -/

/-- Art. 5(2): who defines the sea areas and their Hs: the Member States at both ends of the
    route, or, where applicable and possible, a Member State with the third country at the
    other end. -/
structure SeaAreaAgreement where
  endA : String
  endB : String
  endAMemberState : Bool
  endBMemberState : Bool
  agreedByBothEnds : Bool
  deriving DecidableEq, Repr

/-- Art. 5(2): the values are validly defined when agreed by the States at both ends; with a
    third country at one end, agreement is required "wherever applicable and possible", so a
    Member State may otherwise define the values alone (`thirdCountryAgreementPossible`). -/
def SeaAreaAgreement.valid (a : SeaAreaAgreement) (thirdCountryAgreementPossible : Bool) : Bool :=
  if a.endAMemberState && a.endBMemberState then a.agreedByBothEnds
  else a.agreedByBothEnds || !thirdCountryAgreementPossible

/-- Art. 5(3): an update of the list is notified to the Commission with its reasons. -/
structure ListUpdate where
  notifiedToCommission : Bool
  reasonsGiven : Bool
  deriving DecidableEq, Repr

def ListUpdate.compliant (u : ListUpdate) : Bool := u.notifiedToCommission && u.reasonsGiven

/-- Art. 5: the Port State's duties as a whole: the list, each update and the route values. -/
def art5Compliant (l : SeaAreaList) (updates : List ListUpdate) (agreements : List SeaAreaAgreement)
    (thirdCountryAgreementPossible : Bool) : Bool :=
  l.compliant && updates.all ListUpdate.compliant &&
    agreements.all (·.valid thirdCountryAgreementPossible)

/-- Art. 10: what a delegated act may amend: the Annexes only, and only for the two purposes. -/
def delegatedAmendmentAllowed (amendsAnnex : Bool) (_p : DelegationPurpose) : Bool := amendsAnnex

/-- Art. 10: an amendment of the articles needs the legislature. -/
theorem articles_not_delegated (p : DelegationPurpose) :
    delegatedAmendmentAllowed false p = false := rfl

/-- Art. 5(2): between two Member States there is no unilateral definition. -/
theorem two_member_states_need_agreement (a : SeaAreaAgreement) (b : Bool)
    (h1 : a.endAMemberState = true) (h2 : a.endBMemberState = true)
    (h3 : a.agreedByBothEnds = false) : a.valid b = false := by
  simp [SeaAreaAgreement.valid, h1, h2, h3]

end EuLaw.Transport.RoRoStability
