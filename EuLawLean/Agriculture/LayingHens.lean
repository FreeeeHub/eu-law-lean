import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Protection of laying hens, Directive 1999/74/EC

Council Directive 1999/74/EC of 19 July 1999 laying down minimum standards for the protection of
laying hens (OJ L 203, 3.8.1999, p. 53), ELI <http://data.europa.eu/eli/dir/1999/74/oj>,
consolidated version 01999L0074-20191214,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:01999L0074-20191214>, retrieved from
CELLAR in December 2026. Amendments checked: M1 Regulation (EC) No 806/2003 (committee, Art. 11),
M2 Directive 2013/64/EU (Mayotte derogation, Art. 5(3)), M3 Regulation (EU) 2017/625 (new Art. 8(2)
annual report; the consolidated text marks deletions before Art. 8(2), before Art. 8(3)(b) and
after it, and contains no Art. 9). CELLAR records no
amending act after the consolidated version. Pending proposals were not checked against their
text; none is modelled.

Units: lengths of feeders, drinkers and perches in millimetres, other lengths and heights in
centimetres, areas in cm2 (1 m2 = 10 000 cm2), slopes and shares in basis points (14 % = 1 400).
Per-hen minima are stated on totals (`10 cm per bird` becomes `total ≥ 100 mm × hens`), which
avoids division. No other Agriculture module is imported: Regulation 1/2005 (transport),
Regulation 1099/2009 (killing) and Regulation 2016/429 (animal health) govern other stages, and
the general farming Directive 98/58/EC, to which Arts. 1(2), 2(1) and 3 refer, is not modelled in
this repository.

## Checked figures and rules
* Art. 1(1): minimum standards for laying hens. Art. 1(2): not applicable to establishments with
  fewer than 350 laying hens nor to establishments rearing breeding laying hens; those remain
  subject to Directive 98/58/EC. (The consolidated text heads this article "Article l", so the
  CELLAR article list omits it.)
* Art. 2(2)(a): laying hens are Gallus gallus which have reached laying maturity and are kept for
  eggs not intended for hatching. Art. 2(2)(b): a nest has no wire mesh floor in contact with the
  birds. Art. 2(2)(d): usable area is at least 30 cm wide, slope at most 14 %, headroom at least
  45 cm; nesting areas are not usable area.
* Art. 3: owners and holders apply Directive 98/58/EC, the Annex and the chapter of the system
  adopted: Chapter I (alternative systems), II (unenriched cages) or III (enriched cages).
* Art. 4(1): from 1 January 2002 for newly built, rebuilt or first-used alternative systems;
  Art. 4(2): for all alternative systems from 1 January 2007. Point 1: (a) linear feeders 10 cm or
  circular feeders 4 cm per bird; (b) continuous troughs 2.5 cm or circular troughs 1 cm per hen,
  one nipple drinker or cup per 10 hens, two within reach of each hen where plumbed in; (c) one
  nest per 7 hens, group nests 1 m2 for at most 120 hens; (d) perches 15 cm per hen, no sharp
  edges, not above the litter, 30 cm between perches, 20 cm from the wall; (e) 250 cm2 of littered
  area per hen, litter at least one third of the ground surface. Point 2: floors support the
  forward-facing claws. Point 3(a): multi-level systems at most four levels, headroom 45 cm, equal
  access, droppings must not fall on lower levels. Point 3(b): popholes at least 35 cm high and
  40 cm wide along the entire length of the building, 2 m of opening per 1 000 hens, runs of an
  appropriate area with shelter. Point 4: at most 9 hens per m2 usable area; until 31 December
  2011 Member States may authorise 12 hens per m2 of available area where usable area is the
  available ground surface, for establishments applying the system on 3 August 1999.
* Art. 5(1): from 1 January 2003, unenriched cages provide (1) 550 cm2 per hen, (2) a feed trough
  of 10 cm per hen, (3) a continuous drinking channel as long as the trough unless nipples or cups
  are provided, two within reach of each cage where plumbed in, (4) height at least 40 cm over at
  least 65 % of the area and at least 35 cm everywhere, (5) floors supporting the claws, slope at
  most 14 % (steeper slopes permitted for non-rectangular mesh), (6) claw-shortening devices.
  Art. 5(2): rearing in such cages prohibited from 1 January 2012; none built or brought into
  service for the first time from 1 January 2003. Art. 5(3) (Directive 2013/64): in Mayotte until
  31 December 2017, no new cages from 1 January 2014, eggs only on the local market of Mayotte and
  specially marked.
* Art. 6: after 1 January 2002 enriched cages provide (1)(a) 750 cm2 per hen, 600 cm2 of it
  usable, height at least 20 cm outside the usable area, no cage under 2 000 cm2 in total; (b) a
  nest; (c) litter; (d) perches of 15 cm per hen; (2) a feed trough of 12 cm per hen; (3) an
  appropriate drinking system, two nipples or cups within reach of each hen; (4) aisles of 90 cm
  between tiers and 35 cm between the floor and the bottom tier; (5) claw-shortening devices.
* Art. 7: registration of the establishments in scope with a distinguishing number.
* Art. 8(2) (Regulation 2017/625): annual report on inspections by 31 August for the previous year.
* Art. 10: Commission report by 1 January 2005; the Council acts within 12 months of the proposals.
* Art. 11(2): Arts. 5 and 7 of Decision 1999/468/EC, period of three months.
* Art. 12: Directive 88/166/EEC repealed with effect from 1 January 2003.
* Art. 13(1): transposition by 1 January 2002. Art. 13(2): more stringent national provisions
  allowed within the Treaty, with information of the Commission.
* Art. 14: entry into force on the day of publication, 3 August 1999.
* Annex: daily inspection (1), noise (2), light, 24-hour rhythm with uninterrupted darkness
  (3), cleaning, daily removal of dead hens (4), escape (5), tiers (6), cage doors (7), no
  mutilation; beak trimming may be authorised by qualified staff on chickens under 10 days old
  intended for laying (8).

## Case law (operative parts read on CELLAR in this run)
* C-339/13 Commission v Italy (22 May 2014) and C-351/13 Commission v Greece (4 September 2014):
  by failing to ensure that from 1 January 2012 laying hens were no longer reared in unenriched
  cages, the Member State failed to fulfil its obligations under Arts. 3 and 5(2). Read in French
  (no English text on CELLAR). See `unenriched_banned_from_2012`.
* C-132/14 Parliament v Council (15 December 2015): actions dismissed; Directive 2013/64, which
  inserted the Mayotte derogation of Art. 5(3), was validly based on Art. 349 TFEU (para. 105).

## Assumptions
* Art. 1(2): "fewer than 350" counts the laying hens of the establishment; an establishment
  rearing breeding laying hens is excluded whatever its size.
* Art. 4(1)(1)(b): nipple drinkers or cups are an alternative to troughs (one per 10 hens).
* Art. 4(1)(1)(c): individual and group nests may be combined; capacity is 7 hens per nest plus
  120 hens per m2 of group nest.
* Art. 4(1)(3)(b): "several popholes" means at least two; 2 m per group of 1 000 hens is read
  proportionally (2 mm per hen).
* Art. 5(1)(5): "14 % or 8 %" is read as a 14 % limit (8 degrees is about 14 %).
* Art. 6: "after 1 January 2002" is read as from that date, the transposition date of Art. 13(1).
* Qualitative duties (adequate perches, appropriate run area, Annex points 2 to 7) are Boolean
  inputs.
-/

namespace EuLaw.Agriculture.LayingHens

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal

/-! ## Dates -/

/-- Art. 14 and title: adopted on 19 July 1999. -/
def adopted : Date := ⟨1999, 7, 19⟩

/-- Art. 14: published in OJ L 203 of 3 August 1999. -/
def published : Date := ⟨1999, 8, 3⟩

/-- Art. 14: entry into force on the day of publication. -/
def inForce : Date := entryIntoForce published (some .dayOfPublication)

/-- Art. 13(1): transposition deadline, 1 January 2002. -/
def transpositionDeadline : Date := ⟨2002, 1, 1⟩

/-- Art. 4(1), first subparagraph: new, rebuilt or first-used alternative systems from
    1 January 2002. -/
def altNewDate : Date := ⟨2002, 1, 1⟩

/-- Art. 4(2): all alternative systems from 1 January 2007. -/
def altAllDate : Date := ⟨2007, 1, 1⟩

/-- Art. 4(1)(4), second subparagraph: the 12 hens per m2 derogation runs until 31 December 2011. -/
def derogationEnd : Date := ⟨2011, 12, 31⟩

/-- Art. 4(1)(4), second subparagraph: reference date for establishments already applying the
    system ("on 3 August 1999"). -/
def derogationReference : Date := ⟨1999, 8, 3⟩

/-- Art. 5(1): the unenriched cage standards apply from 1 January 2003. -/
def cageStandardsDate : Date := ⟨2003, 1, 1⟩

/-- Art. 5(2): no unenriched cage built or brought into service for the first time from
    1 January 2003. -/
def noNewCagesDate : Date := ⟨2003, 1, 1⟩

/-- Art. 5(2): rearing in unenriched cages prohibited from 1 January 2012. -/
def cageBanDate : Date := ⟨2012, 1, 1⟩

/-- Art. 5(3), second subparagraph: no new unenriched cages in Mayotte from 1 January 2014. -/
def mayotteNoNewDate : Date := ⟨2014, 1, 1⟩

/-- Art. 5(3), first subparagraph: rearing in unenriched cages in Mayotte until 31 December 2017. -/
def mayotteEnd : Date := ⟨2017, 12, 31⟩

/-- Art. 6: enriched cage standards apply from 1 January 2002 (see Assumptions). -/
def enrichedDate : Date := ⟨2002, 1, 1⟩

/-- Art. 12: Directive 88/166/EEC repealed with effect from 1 January 2003. -/
def repealDate : Date := ⟨2003, 1, 1⟩

/-- Art. 10: Commission report not later than 1 January 2005. -/
def commissionReportDeadline : Date := ⟨2005, 1, 1⟩

/-- Helper for Arts. 4 to 6: `d` is on or after `start`. -/
def onOrAfter (start d : Date) : Bool := decide (start.toDays ≤ d.toDays)

/-- Helper for Arts. 4 and 5: `d` is on or before `last`. -/
def onOrBefore (last d : Date) : Bool := decide (d.toDays ≤ last.toDays)

/-- Art. 14: the Directive entered into force on 3 August 1999, which is also the reference date
    of the Art. 4(1)(4) derogation. -/
theorem inForce_eq : inForce = published ∧ derogationReference = published := by decide

/-- Arts. 4, 5, 12 and 13: the dates are in order. -/
theorem dates_in_order :
    published.toDays < transpositionDeadline.toDays ∧
    transpositionDeadline.toDays ≤ cageStandardsDate.toDays ∧
    cageStandardsDate.toDays < altAllDate.toDays ∧
    altAllDate.toDays < derogationEnd.toDays ∧
    derogationEnd.toDays + 1 = cageBanDate.toDays ∧
    cageBanDate.toDays < mayotteNoNewDate.toDays ∧
    mayotteNoNewDate.toDays < mayotteEnd.toDays ∧
    repealDate = cageStandardsDate := by decide

/-! ## Scope and definitions (Arts. 1 and 2) -/

/-- Art. 1(2): an establishment keeping laying hens. -/
structure Establishment where
  /-- Number of laying hens kept. -/
  hens : Nat
  /-- The establishment rears breeding laying hens. -/
  breeding : Bool
  deriving DecidableEq, Repr

/-- Art. 1(2): minimum size of an establishment in scope. -/
def scopeThreshold : Nat := 350

/-- Art. 1(2): the Directive applies unless the establishment has fewer than 350 laying hens or
    rears breeding laying hens. -/
def inScope (e : Establishment) : Bool := decide (scopeThreshold ≤ e.hens) && !e.breeding

/-- Art. 1(2), last sentence: the rules applicable to an establishment. -/
inductive Regime where
  /-- Directive 98/58/EC, the Annex and the chapter of the system (Art. 3). -/
  | thisDirective
  /-- Only the relevant requirements of Directive 98/58/EC (Art. 1(2)). -/
  | generalFarmingOnly
  deriving DecidableEq, Repr

/-- Art. 1(2): excluded establishments remain subject to Directive 98/58/EC. -/
def regime (e : Establishment) : Regime :=
  if inScope e then .thisDirective else .generalFarmingOnly

/-- Art. 1(2): adding hens never takes a non-breeding establishment out of scope. -/
theorem inScope_mono {e e' : Establishment} (h : inScope e = true) (hb : e'.breeding = e.breeding)
    (hn : e.hens ≤ e'.hens) : inScope e' = true := by
  unfold inScope scopeThreshold at *
  rw [hb]
  cases hbe : e.breeding
  · rw [hbe] at h
    simp only [Bool.not_false, Bool.and_true, decide_eq_true_eq] at h ⊢
    omega
  · rw [hbe] at h
    simp at h

/-- Art. 1(2): a breeding establishment is excluded whatever its size. -/
theorem breeding_excluded (e : Establishment) (h : e.breeding = true) : inScope e = false := by
  simp [inScope, h]

/-- Art. 2(2)(a): a bird kept on the holding. -/
structure Bird where
  /-- Of the species Gallus gallus. -/
  gallusGallus : Bool
  /-- Has reached laying maturity. -/
  layingMaturity : Bool
  /-- Its eggs are intended for hatching. -/
  eggsForHatching : Bool
  deriving DecidableEq, Repr

/-- Art. 2(2)(a): definition of laying hens. -/
def Bird.isLayingHen (b : Bird) : Bool := b.gallusGallus && b.layingMaturity && !b.eggsForHatching

/-- Art. 2(2)(d): a part of the floor of an installation. -/
structure Area where
  /-- Width in cm. -/
  widthCm : Nat
  /-- Floor slope in basis points. -/
  slopeBp : Nat
  /-- Headroom in cm. -/
  headroomCm : Nat
  /-- It is a nesting area. -/
  nesting : Bool
  deriving DecidableEq, Repr

/-- Art. 2(2)(d): usable area is at least 30 cm wide, slope at most 14 %, headroom at least
    45 cm, and not a nesting area. -/
def Area.usable (a : Area) : Bool :=
  decide (30 ≤ a.widthCm) && decide (a.slopeBp ≤ 1400) && decide (45 ≤ a.headroomCm) && !a.nesting

/-- Art. 2(2)(b): a separate space for egg laying, for one hen or a group (group nest). -/
structure Nest where
  /-- It is a separate space for egg laying. -/
  separateSpace : Bool
  /-- Its floor includes wire mesh that can come into contact with the birds. -/
  wireMeshInContact : Bool
  deriving DecidableEq, Repr

/-- Art. 2(2)(b): a nest has no floor of wire mesh in contact with the birds. -/
def Nest.isNest (n : Nest) : Bool := n.separateSpace && !n.wireMeshInContact

/-- Art. 2(2)(c): litter is any friable material enabling the hens to satisfy their ethological
    needs. -/
def isLitter (friable meetsEthologicalNeeds : Bool) : Bool := friable && meetsEthologicalNeeds

/-! ## Systems (Art. 3) -/

/-- Art. 3: the three systems, each governed by its own chapter. -/
inductive System where
  /-- Chapter I, Art. 4. -/
  | alternative
  /-- Chapter II, Art. 5. -/
  | unenriched
  /-- Chapter III, Art. 6. -/
  | enriched
  deriving DecidableEq, Repr

/-- Arts. 4(1)(4), 5(1)(1) and 6(1)(a): guaranteed minimum area per hen in cm2. For alternative
    systems it is the usable area implied by 9 hens per m2 (10 000 / 9, rounded down); for cages
    the cage area. -/
def minAreaPerHen : System → Nat
  | .alternative => 1111
  | .unenriched => 550
  | .enriched => 750

/-- Arts. 2(2)(d), 4(1)(4) and 6(1)(a): guaranteed minimum usable area per hen in cm2 (Art. 5
    sets no usable area). -/
def minUsablePerHen : System → Option Nat
  | .alternative => some 1111
  | .unenriched => none
  | .enriched => some 600

/-- Arts. 4 to 6: the minimum area per hen strictly increases from unenriched cages to enriched
    cages to alternative systems. -/
theorem minArea_order :
    minAreaPerHen .unenriched < minAreaPerHen .enriched ∧
    minAreaPerHen .enriched < minAreaPerHen .alternative := by decide

/-! ## Alternative systems (Art. 4) -/

/-- Art. 4(1)(1)(a): feeder type. -/
inductive FeederKind where
  /-- Linear feeders. -/
  | linear
  /-- Circular feeders. -/
  | circular
  deriving DecidableEq, Repr

/-- Art. 4(1)(1)(a): minimum feeder length per bird in mm (10 cm linear, 4 cm circular). -/
def FeederKind.mmPerBird : FeederKind → Nat
  | .linear => 100
  | .circular => 40

/-- Art. 4(1)(1)(b): drinker type. -/
inductive DrinkerKind where
  /-- Continuous drinking troughs. -/
  | continuous
  /-- Circular drinking troughs. -/
  | circular
  /-- Nipple drinkers or cups. -/
  | nippleOrCup
  deriving DecidableEq, Repr

/-- Art. 4(1)(1)(b): an alternative system with its equipment and number of hens. -/
structure AlternativeSystem where
  /-- Laying hens kept in the system. -/
  hens : Nat
  /-- Newly built, rebuilt or brought into use for the first time from 1 January 2002. -/
  newOrRebuilt : Bool := false
  /-- Art. 4(1)(1)(a): feeder type. -/
  feeder : FeederKind := .linear
  /-- Art. 4(1)(1)(a): total feeder length in mm. -/
  feederMm : Nat
  /-- Art. 4(1)(1)(b): drinker type. -/
  drinker : DrinkerKind := .continuous
  /-- Art. 4(1)(1)(b): total trough length in mm. -/
  troughMm : Nat := 0
  /-- Art. 4(1)(1)(b): number of nipple drinkers or cups. -/
  drinkingPoints : Nat := 0
  /-- Art. 4(1)(1)(b): drinking points are plumbed in. -/
  plumbedIn : Bool := false
  /-- Art. 4(1)(1)(b): two cups or nipples within reach of each hen. -/
  twoWithinReach : Bool := true
  /-- Art. 4(1)(1)(c): individual nests. -/
  nests : Nat := 0
  /-- Art. 4(1)(1)(c): group nest space in cm2. -/
  groupNestCm2 : Nat := 0
  /-- Art. 4(1)(1)(d): total perch length in mm. -/
  perchMm : Nat
  /-- Art. 4(1)(1)(d): perches adequate and without sharp edges. -/
  perchesAdequate : Bool := true
  /-- Art. 4(1)(1)(d): perches mounted above the litter. -/
  perchesAboveLitter : Bool := false
  /-- Art. 4(1)(1)(d): smallest horizontal distance between perches, cm. -/
  perchGapCm : Nat := 30
  /-- Art. 4(1)(1)(d): smallest horizontal distance between a perch and the wall, cm. -/
  perchWallCm : Nat := 20
  /-- Art. 4(1)(1)(e): littered area in cm2. -/
  litteredCm2 : Nat
  /-- Art. 4(1)(1)(e) and (4): ground surface in cm2. -/
  groundCm2 : Nat
  /-- Art. 4(1)(2): floors support each forward-facing claw. -/
  floorSupportsClaws : Bool := true
  /-- Art. 4(1)(3)(a): hens can move freely between levels. -/
  multiLevel : Bool := false
  /-- Art. 4(1)(3)(a)(i): number of levels. -/
  levels : Nat := 1
  /-- Art. 4(1)(3)(a)(ii): headroom between levels, cm. -/
  levelHeadroomCm : Nat := 45
  /-- Art. 4(1)(3)(a)(iii) and (iv): equal access to food and water, no droppings on lower levels. -/
  levelsArranged : Bool := true
  /-- Art. 4(1)(3)(b): hens have access to open runs. -/
  openRuns : Bool := false
  /-- Art. 4(1)(3)(b)(i): number of popholes. -/
  popholes : Nat := 0
  /-- Art. 4(1)(3)(b)(i): smallest pophole height, cm. -/
  popholeHeightCm : Nat := 0
  /-- Art. 4(1)(3)(b)(i): smallest pophole width, cm. -/
  popholeWidthCm : Nat := 0
  /-- Art. 4(1)(3)(b)(i): popholes extend along the entire length of the building. -/
  popholesAlongBuilding : Bool := false
  /-- Art. 4(1)(3)(b)(i): total opening, cm. -/
  openingCm : Nat := 0
  /-- Art. 4(1)(3)(b)(ii): run area appropriate, shelter and drinking troughs where necessary. -/
  runsAdequate : Bool := false
  /-- Art. 4(1)(4): usable area in cm2. -/
  usableCm2 : Nat
  /-- Art. 4(1)(4): usable area corresponds to the available ground surface. -/
  usableIsGround : Bool := false
  /-- Art. 4(1)(4): the establishment applied this system on 3 August 1999. -/
  appliedOn1999 : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4(1)(1)(a): feeders of 10 cm (linear) or 4 cm (circular) per bird. -/
def AlternativeSystem.feedingOk (s : AlternativeSystem) : Bool :=
  decide (s.feeder.mmPerBird * s.hens ≤ s.feederMm)

/-- Art. 4(1)(1)(b): troughs of 2.5 cm (continuous) or 1 cm (circular) per hen, or one nipple or
    cup per 10 hens; two within reach of each hen where plumbed in. -/
def AlternativeSystem.drinkingOk (s : AlternativeSystem) : Bool :=
  (match s.drinker with
    | .continuous => decide (25 * s.hens ≤ s.troughMm)
    | .circular => decide (10 * s.hens ≤ s.troughMm)
    | .nippleOrCup => decide (s.hens ≤ 10 * s.drinkingPoints)) &&
  (!s.plumbedIn || s.twoWithinReach)

/-- Art. 4(1)(1)(c): one nest per 7 hens; 1 m2 of group nest for at most 120 hens. -/
def AlternativeSystem.nestsOk (s : AlternativeSystem) : Bool :=
  decide (10000 * s.hens ≤ 70000 * s.nests + 120 * s.groupNestCm2)

/-- Art. 4(1)(1)(d): 15 cm of perch per hen, not above the litter, 30 cm between perches, 20 cm
    from the wall. -/
def AlternativeSystem.perchesOk (s : AlternativeSystem) : Bool :=
  decide (150 * s.hens ≤ s.perchMm) && s.perchesAdequate && !s.perchesAboveLitter &&
    decide (30 ≤ s.perchGapCm) && decide (20 ≤ s.perchWallCm)

/-- Art. 4(1)(1)(e): 250 cm2 of littered area per hen, litter on at least one third of the ground. -/
def AlternativeSystem.litterOk (s : AlternativeSystem) : Bool :=
  decide (250 * s.hens ≤ s.litteredCm2) && decide (s.groundCm2 ≤ 3 * s.litteredCm2)

/-- Art. 4(1)(3)(a): at most four levels, 45 cm headroom, equal access, no droppings below. -/
def AlternativeSystem.levelsOk (s : AlternativeSystem) : Bool :=
  !s.multiLevel ||
    (decide (s.levels ≤ 4) && decide (45 ≤ s.levelHeadroomCm) && s.levelsArranged)

/-- Art. 4(1)(3)(b): several popholes at least 35 cm high and 40 cm wide along the building,
    2 m of opening per 1 000 hens, adequate runs. -/
def AlternativeSystem.runsOk (s : AlternativeSystem) : Bool :=
  !s.openRuns ||
    (decide (2 ≤ s.popholes) && decide (35 ≤ s.popholeHeightCm) &&
      decide (40 ≤ s.popholeWidthCm) && s.popholesAlongBuilding &&
      decide (200 * s.hens ≤ 1000 * s.openingCm) && s.runsAdequate)

/-- Art. 4(1)(4), first subparagraph: at most 9 hens per m2 of usable area. -/
def AlternativeSystem.densityOk (s : AlternativeSystem) : Bool :=
  decide (10000 * s.hens ≤ 9 * s.usableCm2)

/-- Art. 4(1)(4), second subparagraph: the 12 hens per m2 derogation is available on `d` if the
    Member State authorised it, the usable area is the available ground surface, the
    establishment applied the system on 3 August 1999 and `d` is no later than 31 December 2011. -/
def AlternativeSystem.derogationAvailable (s : AlternativeSystem) (authorised : Bool) (d : Date) :
    Bool :=
  authorised && s.usableIsGround && s.appliedOn1999 && onOrBefore derogationEnd d

/-- Art. 4(1)(4): stocking density, with the derogation where available. -/
def AlternativeSystem.stockingOk (s : AlternativeSystem) (authorised : Bool) (d : Date) : Bool :=
  s.densityOk ||
    (s.derogationAvailable authorised d && decide (10000 * s.hens ≤ 12 * s.groundCm2))

/-- Art. 4(1), first subparagraph, and Art. 4(2): the requirements apply on `d` to new, rebuilt or
    first-used systems from 1 January 2002 and to all systems from 1 January 2007. -/
def art4Applies (newOrRebuilt : Bool) (d : Date) : Bool :=
  (newOrRebuilt && onOrAfter altNewDate d) || onOrAfter altAllDate d

/-- Art. 4(1): all the requirements of points 1 to 4. -/
def AlternativeSystem.meetsArt4 (s : AlternativeSystem) (authorised : Bool) (d : Date) : Bool :=
  s.feedingOk && s.drinkingOk && s.nestsOk && s.perchesOk && s.litterOk &&
    s.floorSupportsClaws && s.levelsOk && s.runsOk && s.stockingOk authorised d

/-- Arts. 3 and 4: an alternative system is compliant on `d` if Art. 4 does not yet apply to it
    or it meets Art. 4. -/
def AlternativeSystem.compliant (s : AlternativeSystem) (authorised : Bool) (d : Date) : Bool :=
  !art4Applies s.newOrRebuilt d || s.meetsArt4 authorised d

/-- Art. 4(2): once applicable, Art. 4 stays applicable. -/
theorem art4Applies_mono {n : Bool} {d₁ d₂ : Date} (h : d₁.toDays ≤ d₂.toDays)
    (h1 : art4Applies n d₁ = true) : art4Applies n d₂ = true := by
  cases n <;>
  simp only [art4Applies, onOrAfter, Bool.true_and, Bool.false_and, Bool.false_or,
    Bool.or_eq_true, decide_eq_true_eq] at h1 ⊢ <;> omega

/-- Art. 4(2): from 1 January 2007 Art. 4 applies to every alternative system. -/
theorem art4_applies_all (n : Bool) (d : Date) (h : altAllDate.toDays ≤ d.toDays) :
    art4Applies n d = true := by
  simp [art4Applies, onOrAfter, h]

/-- Art. 4(1)(4): 9 hens per m2 means at least 1 111 cm2 of usable area per hen. -/
theorem density_usable_per_hen (s : AlternativeSystem) (h : s.densityOk = true) :
    minAreaPerHen .alternative * s.hens ≤ s.usableCm2 := by
  simp only [AlternativeSystem.densityOk, decide_eq_true_eq] at h
  simp only [minAreaPerHen]
  omega

/-- Art. 4(1)(4): removing hens keeps a compliant density compliant. -/
theorem densityOk_antitone (s : AlternativeSystem) (n : Nat) (hn : n ≤ s.hens)
    (h : s.densityOk = true) : ({ s with hens := n }).densityOk = true := by
  simp only [AlternativeSystem.densityOk, decide_eq_true_eq] at *
  omega

/-- Art. 4(1)(4): the derogation density of 12 hens per m2 still gives at least 833 cm2 per hen. -/
theorem derogation_per_hen (s : AlternativeSystem) (h : 10000 * s.hens ≤ 12 * s.groundCm2) :
    833 * s.hens ≤ s.groundCm2 := by omega

/-- Art. 4(1)(4): the derogation ends on 31 December 2011. -/
theorem derogation_ended (s : AlternativeSystem) (a : Bool) (d : Date)
    (h : derogationEnd.toDays < d.toDays) : s.derogationAvailable a d = false := by
  simp only [AlternativeSystem.derogationAvailable, onOrBefore]
  have : ¬ d.toDays ≤ derogationEnd.toDays := by omega
  simp [this]

/-- Art. 4(1)(1)(c): with individual nests only, one nest per seven hens. -/
theorem nests_individual (s : AlternativeSystem) (hg : s.groupNestCm2 = 0) :
    s.nestsOk = true ↔ s.hens ≤ 7 * s.nests := by
  simp only [AlternativeSystem.nestsOk, hg, decide_eq_true_eq]
  omega

/-- Art. 4(1)(1)(c): with a group nest only, at most 120 hens per m2. -/
theorem nests_group (s : AlternativeSystem) (hn : s.nests = 0) :
    s.nestsOk = true ↔ 10000 * s.hens ≤ 120 * s.groupNestCm2 := by
  simp only [AlternativeSystem.nestsOk, hn, decide_eq_true_eq]
  omega

/-! ## Unenriched cages (Art. 5) -/

/-- Art. 5(1): an unenriched cage. -/
structure UnenrichedCage where
  /-- Laying hens in the cage. -/
  hens : Nat
  /-- Art. 5(1)(1): cage area usable without restriction, horizontal plane, cm2. -/
  areaCm2 : Nat
  /-- Art. 5(1)(2): feed trough length, mm. -/
  troughMm : Nat
  /-- Art. 5(1)(3): nipple drinkers or drinking cups are provided. -/
  nipplesOrCups : Bool := false
  /-- Art. 5(1)(3): continuous drinking channel length, mm. -/
  channelMm : Nat := 0
  /-- Art. 5(1)(3): drinking points are plumbed in. -/
  plumbedIn : Bool := false
  /-- Art. 5(1)(3): two nipples or cups within reach of each cage. -/
  twoWithinReach : Bool := true
  /-- Art. 5(1)(4): share of the cage area at least 40 cm high, basis points. -/
  highShareBp : Nat
  /-- Art. 5(1)(4): lowest height at any point, cm. -/
  minHeightCm : Nat
  /-- Art. 5(1)(5): the floor supports each forward-facing claw. -/
  floorSupportsClaws : Bool := true
  /-- Art. 5(1)(5): floor slope, basis points. -/
  slopeBp : Nat
  /-- Art. 5(1)(5): the floor uses other than rectangular wire mesh. -/
  nonRectangularMesh : Bool := false
  /-- Art. 5(1)(6): suitable claw-shortening devices. -/
  clawShortening : Bool := true
  deriving DecidableEq, Repr

/-- Art. 5(1)(1): minimum cage area per hen, cm2. -/
def unenrichedAreaPerHen : Nat := 550

/-- Art. 5(1)(1) to (6); `steeperPermitted` is the Member State's permission of Art. 5(1)(5). -/
def UnenrichedCage.meetsArt5 (c : UnenrichedCage) (steeperPermitted : Bool) : Bool :=
  decide (unenrichedAreaPerHen * c.hens ≤ c.areaCm2) &&
  decide (100 * c.hens ≤ c.troughMm) &&
  (c.nipplesOrCups || decide (c.troughMm ≤ c.channelMm)) &&
  (!c.plumbedIn || c.twoWithinReach) &&
  decide (6500 ≤ c.highShareBp) && decide (35 ≤ c.minHeightCm) &&
  c.floorSupportsClaws &&
  (decide (c.slopeBp ≤ 1400) || (c.nonRectangularMesh && steeperPermitted)) &&
  c.clawShortening

/-- Art. 5(2) and (3): rearing in unenriched cages is lawful on `d`: until 31 December 2011, or in
    Mayotte until 31 December 2017. -/
def unenrichedRearingLawful (mayotte : Bool) (d : Date) : Bool :=
  if mayotte then onOrBefore mayotteEnd d else !onOrAfter cageBanDate d

/-- Art. 5(2) and (3): an unenriched cage may be built or brought into service for the first time
    on `d`: before 1 January 2003, or in Mayotte before 1 January 2014. -/
def newUnenrichedCageAllowed (mayotte : Bool) (d : Date) : Bool :=
  if mayotte then !onOrAfter mayotteNoNewDate d else !onOrAfter noNewCagesDate d

/-- Art. 5(3), third subparagraph: eggs from Mayotte unenriched cages are placed only on the
    local market of Mayotte and bear the special mark. -/
def mayotteEggsLawful (localMarket marked : Bool) : Bool := localMarket && marked

/-- Arts. 3 and 5: an unenriched cage is compliant on `d`: rearing is still lawful and, from
    1 January 2003, the cage meets Art. 5(1). -/
def UnenrichedCage.compliant (c : UnenrichedCage) (mayotte steeperPermitted : Bool) (d : Date) :
    Bool :=
  unenrichedRearingLawful mayotte d &&
    (!onOrAfter cageStandardsDate d || c.meetsArt5 steeperPermitted)

/-- Art. 5(2), as applied in C-339/13 and C-351/13: outside Mayotte no hen may be reared in an
    unenriched cage from 1 January 2012, whatever the cage. -/
theorem unenriched_banned_from_2012 (c : UnenrichedCage) (s : Bool) (d : Date)
    (h : cageBanDate.toDays ≤ d.toDays) : c.compliant false s d = false := by
  simp [UnenrichedCage.compliant, unenrichedRearingLawful, onOrAfter, h]

/-- Art. 5(3): in Mayotte the derogation ends on 31 December 2017. -/
theorem mayotte_banned_from_2018 (c : UnenrichedCage) (s : Bool) (d : Date)
    (h : mayotteEnd.toDays < d.toDays) : c.compliant true s d = false := by
  have : ¬ d.toDays ≤ mayotteEnd.toDays := by omega
  simp [UnenrichedCage.compliant, unenrichedRearingLawful, onOrBefore, this]

/-- Art. 5(2): the prohibition, once in force, stays in force. -/
theorem rearing_ban_mono (m : Bool) {d₁ d₂ : Date} (h : d₁.toDays ≤ d₂.toDays)
    (h2 : unenrichedRearingLawful m d₂ = true) : unenrichedRearingLawful m d₁ = true := by
  cases m <;>
  simp only [unenrichedRearingLawful, onOrAfter, onOrBefore, Bool.false_eq_true, ↓reduceIte, Bool.not_eq_true', decide_eq_false_iff_not, decide_eq_true_eq] at h2 ⊢ <;> omega

/-- Art. 5(2): no new unenriched cage may be brought into service once rearing in them is banned. -/
theorem no_new_after_ban (m : Bool) (d : Date) (h : unenrichedRearingLawful m d = false) :
    newUnenrichedCageAllowed m d = false := by
  have e1 := (by decide : noNewCagesDate.toDays ≤ cageBanDate.toDays)
  have e2 := (by decide : mayotteNoNewDate.toDays ≤ mayotteEnd.toDays + 1)
  cases m <;>
  simp only [unenrichedRearingLawful, newUnenrichedCageAllowed, onOrAfter, onOrBefore,
    Bool.false_eq_true, ↓reduceIte, Bool.not_eq_false',
    decide_eq_true_eq, decide_eq_false_iff_not] at h ⊢ <;> omega

/-! ## Enriched cages (Art. 6) -/

/-- Art. 6: an enriched cage. -/
structure EnrichedCage where
  /-- Laying hens in the cage. -/
  hens : Nat
  /-- Art. 6(1)(a): cage area, cm2. -/
  areaCm2 : Nat
  /-- Art. 6(1)(a) and Art. 2(2)(d): usable part of the cage area, cm2. -/
  usableCm2 : Nat
  /-- Art. 6(1)(a): lowest height outside the usable area, cm. -/
  minHeightCm : Nat
  /-- Art. 6(1)(b): a nest. -/
  nest : Bool := true
  /-- Art. 6(1)(c): litter allowing pecking and scratching. -/
  litter : Bool := true
  /-- Art. 6(1)(d): total perch length, mm. -/
  perchMm : Nat
  /-- Art. 6(2): feed trough length, mm. -/
  troughMm : Nat
  /-- Art. 6(3): drinking system appropriate to the group size. -/
  drinkingAppropriate : Bool := true
  /-- Art. 6(3): nipple drinkers are provided. -/
  nipples : Bool := true
  /-- Art. 6(3): two nipples or cups within reach of each hen. -/
  twoWithinReach : Bool := true
  /-- Art. 6(4): aisle width between tiers, cm. -/
  aisleCm : Nat := 90
  /-- Art. 6(4): space between the floor of the building and the bottom tier, cm. -/
  bottomTierCm : Nat := 35
  /-- Art. 6(5): suitable claw-shortening devices. -/
  clawShortening : Bool := true
  deriving DecidableEq, Repr

/-- Art. 6(1)(a): 750 cm2 per hen, 600 cm2 of it usable, 20 cm height outside the usable area,
    2 000 cm2 in total. -/
def EnrichedCage.spaceOk (c : EnrichedCage) : Bool :=
  decide (750 * c.hens ≤ c.areaCm2) && decide (600 * c.hens ≤ c.usableCm2) &&
    decide (20 ≤ c.minHeightCm) && decide (2000 ≤ c.areaCm2)

/-- Art. 6(1)(b) to (d) and (2) to (5): nest, litter, 15 cm perches and 12 cm trough per hen,
    drinking system, 90 cm aisles, 35 cm under the bottom tier, claw-shortening devices. -/
def EnrichedCage.equipmentOk (c : EnrichedCage) : Bool :=
  c.nest && c.litter && decide (150 * c.hens ≤ c.perchMm) && decide (120 * c.hens ≤ c.troughMm) &&
    c.drinkingAppropriate && (!c.nipples || c.twoWithinReach) &&
    decide (90 ≤ c.aisleCm) && decide (35 ≤ c.bottomTierCm) && c.clawShortening

/-- Art. 6: all the requirements. -/
def EnrichedCage.meetsArt6 (c : EnrichedCage) : Bool := c.spaceOk && c.equipmentOk

/-- Arts. 3 and 6: an enriched cage is compliant on `d` if Art. 6 does not yet apply or it is met. -/
def EnrichedCage.compliant (c : EnrichedCage) (d : Date) : Bool :=
  !onOrAfter enrichedDate d || c.meetsArt6

/-- Helper for Art. 6(1)(a): the area facts of a compliant enriched cage. -/
theorem EnrichedCage.space_facts (c : EnrichedCage) (h : c.meetsArt6 = true) :
    750 * c.hens ≤ c.areaCm2 ∧ 600 * c.hens ≤ c.usableCm2 ∧ 2000 ≤ c.areaCm2 := by
  simp only [EnrichedCage.meetsArt6, EnrichedCage.spaceOk, Bool.and_eq_true,
    decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨h1, h2⟩, _⟩, h4⟩, _⟩ := h
  exact ⟨h1, h2, h4⟩

/-- Arts. 5(1)(1) and 6(1)(a): an enriched cage complying with Art. 6 gives each hen more cage
    area than the old Art. 5 minimum of 550 cm2 (for an empty cage, the 2 000 cm2 floor). -/
theorem enriched_more_space (c : EnrichedCage) (h : c.meetsArt6 = true) :
    unenrichedAreaPerHen * c.hens < c.areaCm2 := by
  have := c.space_facts h
  simp only [unenrichedAreaPerHen]
  omega

/-- Arts. 5(1)(1) and 6(1)(a): even its usable area alone exceeds the old Art. 5 minimum, and the
    total area exceeds it by at least 200 cm2 per hen. -/
theorem enriched_usable_more_space (c : EnrichedCage) (h : c.meetsArt6 = true) (hp : 0 < c.hens) :
    unenrichedAreaPerHen * c.hens < c.usableCm2 ∧
      unenrichedAreaPerHen * c.hens + 200 * c.hens ≤ c.areaCm2 := by
  have := c.space_facts h
  simp only [unenrichedAreaPerHen]
  omega

/-- Arts. 5(1)(1) and 6(1)(a): the area of an Art. 6 cage meets the area test of Art. 5(1)(1). -/
theorem enriched_meets_art5_area (c : EnrichedCage) (h : c.meetsArt6 = true) :
    unenrichedAreaPerHen * c.hens ≤ c.areaCm2 := by
  have := c.space_facts h
  simp only [unenrichedAreaPerHen]
  omega

/-- Art. 6(1)(a): a cage for one or two hens still needs 2 000 cm2. -/
theorem enriched_small_group (c : EnrichedCage) (h : c.meetsArt6 = true) : 2000 ≤ c.areaCm2 :=
  (c.space_facts h).2.2

/-- Arts. 4(1)(4) and 6(1)(a): a 9 hens per m2 alternative system gives each hen more usable area
    than the 600 cm2 of an enriched cage. -/
theorem alternative_more_usable (s : AlternativeSystem) (h : s.densityOk = true) (hp : 0 < s.hens) :
    600 * s.hens < s.usableCm2 := by
  have := density_usable_per_hen s h
  simp only [minAreaPerHen] at this
  omega

/-! ## Overall compliance (Art. 3 and the Annex) -/

/-- Annex: the requirements common to all systems. -/
structure AnnexCompliance where
  /-- Point 1: inspections of all hens per day. -/
  inspectionsPerDay : Nat := 1
  /-- Point 2: sound level minimised. -/
  noiseMinimised : Bool := true
  /-- Point 3: sufficient light, 24-hour rhythm, adequate uninterrupted darkness. -/
  lightingOk : Bool := true
  /-- Point 4: cleaning and disinfection, droppings removed as necessary. -/
  cleaningOk : Bool := true
  /-- Point 4: dead hens removed every day. -/
  deadRemovedDaily : Bool := true
  /-- Points 5 to 7: cages prevent escape, tiers can be inspected, doors allow removal. -/
  cageDesignOk : Bool := true
  /-- Point 8: mutilations other than authorised beak trimming. -/
  otherMutilation : Bool := false
  deriving DecidableEq, Repr

/-- Annex, point 8: beak trimming. -/
structure BeakTrimming where
  /-- Authorised by the Member State. -/
  authorised : Bool
  /-- Carried out by qualified staff. -/
  qualifiedStaff : Bool
  /-- Age of the chickens in days. -/
  ageDays : Nat
  /-- The chickens are intended for laying. -/
  forLaying : Bool
  deriving DecidableEq, Repr

/-- Annex, point 8, second subparagraph: beak trimming may be authorised if carried out by
    qualified staff on chickens less than 10 days old intended for laying. -/
def BeakTrimming.lawful (b : BeakTrimming) : Bool :=
  b.authorised && b.qualifiedStaff && decide (b.ageDays < 10) && b.forLaying

/-- Annex, points 1 to 8. -/
def AnnexCompliance.ok (a : AnnexCompliance) : Bool :=
  decide (1 ≤ a.inspectionsPerDay) && a.noiseMinimised && a.lightingOk && a.cleaningOk &&
    a.deadRemovedDaily && a.cageDesignOk && !a.otherMutilation

/-- Art. 3: the housing of the hens, under one of the three chapters. -/
inductive Housing where
  /-- Chapter I. -/
  | alternative (s : AlternativeSystem)
  /-- Chapter II. -/
  | unenriched (c : UnenrichedCage)
  /-- Chapter III. -/
  | enriched (c : EnrichedCage)
  deriving DecidableEq, Repr

/-- Art. 3: the chapter governing a housing. -/
def Housing.system : Housing → System
  | .alternative _ => .alternative
  | .unenriched _ => .unenriched
  | .enriched _ => .enriched

/-- Member State choices: derogation of Art. 4(1)(4), steeper slopes of Art. 5(1)(5), location in
    Mayotte (Art. 5(3)). -/
structure Options where
  /-- Art. 4(1)(4): 12 hens per m2 authorised. -/
  densityDerogation : Bool := false
  /-- Art. 5(1)(5): steeper slopes permitted for non-rectangular mesh. -/
  steeperSlopes : Bool := false
  /-- Art. 5(3): the establishment is in Mayotte. -/
  mayotte : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3: the chapter of the system adopted, together with the Annex. Directive 98/58/EC is not
    modelled. -/
def compliant (o : Options) (a : AnnexCompliance) (d : Date) : Housing → Bool
  | .alternative s => s.compliant o.densityDerogation d && a.ok
  | .unenriched c => c.compliant o.mayotte o.steeperSlopes d && a.ok
  | .enriched c => c.compliant d && a.ok

/-- Art. 3: each housing falls under exactly one chapter. -/
theorem system_exclusive (h : Housing) :
    (h.system = .alternative) ∨ (h.system = .unenriched) ∨ (h.system = .enriched) := by
  cases h <;> simp [Housing.system]

/-- Art. 5(2): outside Mayotte, from 2012 only alternative systems and enriched cages can comply. -/
theorem only_two_systems_from_2012 (o : Options) (a : AnnexCompliance) (d : Date) (h : Housing)
    (hm : o.mayotte = false) (hd : cageBanDate.toDays ≤ d.toDays) (hc : compliant o a d h = true) :
    h.system ≠ .unenriched := by
  cases h with
  | unenriched c =>
    have := unenriched_banned_from_2012 c o.steeperSlopes d hd
    simp [compliant, hm, this] at hc
  | alternative _ => simp [Housing.system]
  | enriched _ => simp [Housing.system]

/-- Art. 6(1)(a) and Art. 5(1)(4): Art. 6 does not repeat the 35 cm minimum height of Art. 5;
    outside the usable area 20 cm suffices, so an enriched cage is not better in every respect. -/
theorem enriched_lower_minimum_height :
    ∃ c : EnrichedCage, c.meetsArt6 = true ∧ c.minHeightCm < 35 :=
  ⟨{ hens := 10, areaCm2 := 7500, usableCm2 := 6000, minHeightCm := 20, perchMm := 1500,
     troughMm := 1200 }, by decide, by decide⟩

/-- Art. 4(1)(4): under the derogation an establishment may keep more hens on the same area than
    the 9 hens per m2 rule allows. -/
theorem derogation_counterexample :
    ∃ s : AlternativeSystem, s.densityOk = false ∧
      s.stockingOk true ⟨2010, 6, 1⟩ = true := by
  refine ⟨{ hens := 1200, feederMm := 0, perchMm := 0, litteredCm2 := 0, groundCm2 := 1000000,
            usableCm2 := 1000000, usableIsGround := true, appliedOn1999 := true }, ?_, ?_⟩ <;>
  decide

/-! ## Final provisions (Arts. 7 to 15) -/

/-- Art. 7: an establishment in scope is registered and has a distinguishing number. -/
def registrationOk (e : Establishment) (registered hasNumber : Bool) : Bool :=
  !inScope e || (registered && hasNumber)

/-- Art. 8(2): the annual inspection report on year `y` is due by 31 August of year `y + 1`. -/
def reportDeadline (y : Nat) : Date := ⟨y + 1, 8, 31⟩

/-- Art. 8(2): the report is due after the end of the year it covers. -/
theorem reportDeadline_after_year (y : Nat) :
    (⟨y, 12, 31⟩ : Date).key < (reportDeadline y).key := by
  simp only [Date.key, reportDeadline]
  omega

/-- Art. 10, last paragraph: the Council acts on the proposals within 12 months of submission. -/
def councilDeadline (submitted : Date) : Date := submitted.addMonths 12

/-- Art. 11(2): period of Art. 5(6) of Decision 1999/468/EC, in months. -/
def committeePeriodMonths : Nat := 3

/-- Art. 12: the cage rules in force on `d`. -/
inductive CageRules where
  /-- Directive 88/166/EEC, until 31 December 2002. -/
  | dir88_166
  /-- Art. 5 of this Directive, from 1 January 2003. -/
  | art5
  deriving DecidableEq, Repr

/-- Arts. 5(1) and 12: Directive 88/166/EEC governs unenriched cages until its repeal on
    1 January 2003, the date from which Art. 5(1) applies. -/
def cageRules (d : Date) : CageRules :=
  if onOrAfter repealDate d then .art5 else .dir88_166

/-- Arts. 5(1) and 12: no gap and no overlap between Directive 88/166 and Art. 5(1). -/
theorem cageRules_art5_iff (d : Date) :
    cageRules d = .art5 ↔ onOrAfter cageStandardsDate d = true := by
  unfold cageRules
  have : repealDate = cageStandardsDate := rfl
  rw [this]
  cases onOrAfter cageStandardsDate d <;> simp

/-- Art. 13(2): a more stringent national provision is allowed if it respects the Treaty; the
    Commission must be informed. -/
def stricterNationalRuleAllowed (respectsTreaty commissionInformed : Bool) : Bool :=
  respectsTreaty && commissionInformed

/-- Art. 15 of 31999L0074: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art15Addressees : List String := ["Member States"]

/-! ## Final provisions completed (Arts. 7, 8, 11 and 13) -/

/-- Art. 7, second paragraph: the implementing arrangements for registration were due before
    1 January 2002 under the Art. 11 procedure (Directive 2002/4/EC). -/
def registrationArrangementsDeadline : Date := ⟨2002, 1, 1⟩

/-- Art. 7: the distinguishing number is the medium for tracing eggs placed on the market for
    human consumption: an egg is traceable when it carries the number of a registered
    establishment. -/
def eggTraceable (registeredNumbers : List Nat) (eggNumber : Option Nat) : Bool :=
  match eggNumber with
  | some n => n ∈ registeredNumbers
  | none => false

/-- Art. 8(2): the report is complete with the analysis of the most serious non-compliance
    findings and a national action plan; the Commission circulates summaries to the Member
    States. -/
def annualReportComplete (seriousFindingsAnalysed actionPlan : Bool) : Bool :=
  seriousFindingsAnalysed && actionPlan

/-- Art. 8(3)(b): the proposals on the form, content and frequency of the reports were due before
    1 January 2002 under the Art. 11 procedure. -/
def reportHarmonisationDeadline : Date := ⟨2002, 1, 1⟩

/-- Art. 11(1), (2): the Standing Committee on the Food Chain and Animal Health assists the
    Commission under the regulatory procedure (Arts. 5 and 7 of Decision 1999/468/EC); the
    Council acts within three months of referral, after which the Commission adopts. Art. 11(3):
    the Committee adopts its rules of procedure. -/
def regulatoryOutcome (committeeInFavour : Bool) (councilActedWithin3Months councilOpposed : Bool) :
    Bool :=
  committeeInFavour || (!councilOpposed || !councilActedWithin3Months)

theorem council_silence_lets_commission_adopt : regulatoryOutcome false false false = true := rfl

/-- Art. 13(1): national measures, penalties included, in force by 1 January 2002, with a
    reference to the Directive; Art. 13(3): main provisions communicated. -/
def transpositionInOrder (inForce : Date) (penaltiesIncluded reference communicated : Bool) :
    Bool :=
  decide (inForce ≤ ⟨2002, 1, 1⟩) && penaltiesIncluded && reference && communicated

end EuLaw.Agriculture.LayingHens
