import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Transport.ShipPollution
import EuLawLean.Transport.COSS

/-!
# Regulation (EU) No 530/2012: accelerated phasing-in of double-hull requirements for single-hull oil tankers

Source: Regulation (EU) No 530/2012 of the European Parliament and of the Council of 13 June 2012
on the accelerated phasing-in of double-hull or equivalent design requirements for single-hull
oil tankers (recast), OJ L 172, 30.6.2012, p. 3, ELI <http://data.europa.eu/eli/reg/2012/530/oj>,
CELEX 32012R0530.

Version used: the Official Journal text, retrieved from CELLAR. CELLAR records no amending act
and no corrigendum, so the original text is the text in force. CELLAR links no judgment of the
Court of Justice to the act; none is cited. Pending proposals were not checked against their
text; none is modelled.

The Regulation is listed in point (w) of Art. 2(2) of Regulation (EC) No 2099/2002 (COSS),
reused from `Transport.COSS`; the exclusion of State ships reuses `Transport.ShipPollution`.

## Units

Deadweight in tonnes; density at 15 °C in tenths of kg/m3; kinematic viscosity at 50 °C in
tenths of mm2/s. Dates with `EuLaw.Time.Date`.

## Checked figures and rules

* Art. 1: purpose: accelerated phasing-in of the MARPOL double-hull requirements and ban on the
  transport of heavy grade oil in single-hull tankers to or from Member State ports.
* Art. 2(1): oil tankers of 5 000 tonnes deadweight and above, (a) flying the flag of a Member
  State or (b) whatever their flag, entering or leaving a port or offshore terminal or anchoring
  in an area under Member State jurisdiction; 600 tonnes deadweight for Art. 4(3).
  Art. 2(2): warships, naval auxiliaries and other State ships on government non-commercial
  service are excluded (the endeavour clause is not modelled).
* Art. 3(4) to (6): Category 1 (20 000 tonnes deadweight or above carrying crude oil, fuel oil,
  heavy diesel oil or lubricating oil, or 30 000 tonnes or above carrying other oil, not meeting
  the listed MARPOL regulations), Category 2 (same sizes, meeting them and fitted with SBT/PL),
  Category 3 (5 000 tonnes or above but below those sizes).
* Art. 3(7), (8): single-hull and double-hull oil tankers; Art. 3(8)(b) for tankers of 600 to
  under 5 000 tonnes. Art. 3(9): age counted in years from delivery.
* Art. 3(12): heavy grade oil: (a) crude oil of a density at 15 °C over 900 kg/m3, (b) other oil
  of a density at 15 °C over 900 kg/m3 or a kinematic viscosity at 50 °C over 180 mm2/s,
  (c) bitumen, tar and their emulsions.
* Art. 4(1): no oil tanker may operate under a Member State flag, and none may enter a port or
  offshore terminal under Member State jurisdiction, unless it is a double-hull oil tanker.
  Art. 4(2): Category 2 and 3 tankers with double bottoms, double sides or double-hulled spaces
  over the whole cargo tank length could continue until the anniversary of delivery in 2015 or
  the 25th anniversary, whichever is sooner. Art. 4(3): heavy grade oil only in double-hull
  tankers, for the flag and for entering, leaving or anchoring. Art. 4(4): optional exemption
  from Art. 4(3) for tankers operated exclusively in ports and inland navigation and certified
  under inland waterway legislation.
* Art. 5: a single-hull oil tanker above 15 years of age may not enter, leave or anchor unless it
  complies with the Condition Assessment Scheme. Art. 6: the CAS is Resolution MEPC 94(46) of
  27 April 2001 as amended by MEPC 99(48) of 11 October 2002 and MEPC 112(50) of
  4 December 2003.
* Art. 7: after the anniversary of delivery in 2015, no continued operation of Category 2 and 3
  tankers under Regulation 20.5 of MARPOL Annex I, under a Member State flag or into Member State
  ports.
* Art. 8: derogation from Arts. 4, 5 and 7 for an individual ship, in exceptional
  circumstances, to enter, leave or anchor: (a) a tanker in difficulty seeking a place of
  refuge, (b) an unloaded tanker proceeding to a port of repair.
* Art. 9: notification to the IMO of denials of entry under Art. 7 (Reg. 20.8.2) and of flag
  decisions on Category 1 and 2 tankers (Reg. 20.8.1).
* Art. 10(1): delegated acts limited to non-substantial alignments that do not broaden the
  scope; Art. 10(2): MARPOL amendments may be excluded under Art. 5 of Regulation 2099/2002.
* Art. 11: delegation for five years from 20 July 2012, report nine months and opposition three
  months before the end of each period, tacit extension; revocation effective the day after
  publication or a later stated date; objection period of two months, extendable by two.
* Art. 12: repeal of Regulation (EC) No 417/2002. Art. 13: entry into force on the twentieth day
  after publication on 30 June 2012, that is 20 July 2012.

## Assumptions

1. Art. 3(4) and (5): the cargo class that decides the category is a fact of the tanker's trade
   (`Tanker.cargo`); whether it meets the listed MARPOL regulations and has SBT/PL are Boolean
   inputs. A tanker of the Category 1 and 2 sizes that meets the listed regulations but has no
   SBT/PL falls in no category on the literal text (`category_gap`).
2. Art. 3(7) and (8) are applied literally: a tanker meeting only Regulation 20.1.3 is both a
   "single-hull" (Art. 3(7)) and a "double-hull" oil tanker (Art. 3(8)(a)) (`hull_overlap`).
   Art. 4 uses the double-hull definition, Art. 5 the single-hull one.
3. Art. 3(9), Art. 4(2), Art. 5, Art. 7: an anniversary of delivery falls on the same day and
   month; for a delivery on 29 February it falls on 28 February in a common year. A tanker is
   "above 15 years of age" from the day after its 15th anniversary of delivery. Art. 4(2) needs
   a delivery in or before 2015.
4. Art. 4(1) and (3): "operate under" and "fly" the flag are the same activity (`flyFlag`), and
   it is relevant only for a Member State flag; Art. 4(1) does not cover leaving or anchoring.
5. Art. 4(4) and Art. 8 are discretionary ("may"): the decision of the Member State or of the
   competent authority is an input; Art. 8 helps only for entering, leaving or anchoring, never
   for the flag, and the "unloaded" condition is read as carrying no oil cargo.
6. Art. 7 overlaps with Art. 4(1) and (2); it is modelled as a separate breach for a tanker
   declared to operate under Regulation 20.5 of MARPOL Annex I.
7. Art. 2(2): the State ship exclusion follows `ShipPollution.Ship.excluded` (warships and naval
   auxiliaries always; other State ships only on government non-commercial service).
-/

namespace EuLaw.Transport.SingleHullTankers

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce)

/-! ## Art. 13: dates -/

/-- Art. 13: publication in OJ L 172, 30.6.2012, p. 3. -/
def published : Date := ⟨2012, 6, 30⟩

/-- Art. 13: entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published none

/-- Art. 13: the Regulation entered into force on 20 July 2012. -/
theorem inForce_eq : inForce = ⟨2012, 7, 20⟩ := by decide

/-- Art. 12, with Art. 2(2) of Regulation 2099/2002: the Regulation is point (w) of the COSS
list, with the same OJ date. -/
theorem listed_in_COSS : (COSS.MaritimeAct.w).info.year = 2012 ∧
    (COSS.MaritimeAct.w).info.number = 530 ∧ (COSS.MaritimeAct.w).info.ojDate = published := by
  decide

/-- Art. 12: the repealed act. -/
def repealed : String := "Regulation (EC) No 417/2002"

/-! ## Art. 3(12): heavy grade oil -/

/-- Art. 3(12): the three kinds of oil distinguished by the definition. -/
inductive OilKind where
  /-- Art. 3(12)(a): crude oil. -/
  | crude
  /-- Art. 3(12)(b): oil other than crude oil. -/
  | other
  /-- Art. 3(12)(c): bitumen and tar and emulsions thereof. -/
  | bitumenOrTar
  deriving DecidableEq, Repr

/-- Art. 3(12): an oil cargo with its measured properties. -/
structure Oil where
  /-- Art. 3(12): kind of oil. -/
  kind : OilKind
  /-- Art. 3(12)(a), (b): density at 15 °C, in tenths of kg/m3. -/
  densityDeci : Nat
  /-- Art. 3(12)(b): kinematic viscosity at 50 °C, in tenths of mm2/s. -/
  viscosityDeci : Nat
  deriving DecidableEq, Repr

/-- Art. 3(12)(a), (b): the density threshold, 900 kg/m3, in tenths. -/
def densityLimit : Nat := 9000

/-- Art. 3(12)(b): the viscosity threshold, 180 mm2/s, in tenths. -/
def viscosityLimit : Nat := 1800

/-- Art. 3(12): heavy grade oil, from the kind, density and viscosity. -/
def heavyGradeOf (k : OilKind) (density viscosity : Nat) : Bool :=
  match k with
  | .crude => decide (density > densityLimit)
  | .other => decide (density > densityLimit) || decide (viscosity > viscosityLimit)
  | .bitumenOrTar => true

/-- Art. 3(12): the oil is heavy grade oil. -/
def Oil.heavyGrade (o : Oil) : Bool := heavyGradeOf o.kind o.densityDeci o.viscosityDeci

/-- Art. 3(12): a denser oil of the same kind and viscosity stays heavy grade. -/
theorem heavyGradeOf_mono_density (k : OilKind) {d₁ d₂ : Nat} (v : Nat) (h₁ : d₁ ≤ d₂)
    (h : heavyGradeOf k d₁ v = true) : heavyGradeOf k d₂ v = true := by
  cases k <;> simp [heavyGradeOf, densityLimit, viscosityLimit] at * <;> omega

/-- Art. 3(12)(b): a more viscous oil of the same kind and density stays heavy grade. -/
theorem heavyGradeOf_mono_viscosity (k : OilKind) (d : Nat) {v₁ v₂ : Nat} (h₁ : v₁ ≤ v₂)
    (h : heavyGradeOf k d v₁ = true) : heavyGradeOf k d v₂ = true := by
  cases k <;> simp [heavyGradeOf, densityLimit, viscosityLimit] at * <;> omega

/-- Art. 3(12)(c): bitumen and tar are heavy grade whatever their properties. -/
theorem bitumen_heavyGrade (d v : Nat) : heavyGradeOf .bitumenOrTar d v = true := rfl

/-- Art. 3(12)(a): viscosity does not count for crude oil; a light, very viscous crude is not
heavy grade, while another oil with the same figures is (counterexample). -/
theorem crude_viscosity_irrelevant :
    heavyGradeOf .crude 8500 5000 = false ∧ heavyGradeOf .other 8500 5000 = true := by decide

/-- Art. 3(12): exactly 900 kg/m3 is not "over" 900 kg/m3. -/
theorem density_limit_strict :
    heavyGradeOf .crude 9000 0 = false ∧ heavyGradeOf .crude 9001 0 = true := by decide

/-! ## Art. 2 and Art. 3: tankers, categories and hulls -/

/-- Art. 3(4), (5): the cargo classes relevant to the categories. -/
inductive CargoClass where
  /-- Art. 3(4), (5): crude oil, fuel oil, heavy diesel oil or lubricating oil as cargo. -/
  | persistent
  /-- Art. 3(4), (5): oil other than the above. -/
  | otherOil
  deriving DecidableEq, Repr

/-- Art. 3(4), (5): size from which a tanker is of Category 1 or 2 (20 000 or 30 000 tonnes
deadweight). -/
def largeThreshold : CargoClass → Nat
  | .persistent => 20000
  | .otherOil => 30000

/-- Art. 2(1): the general size threshold, 5 000 tonnes deadweight. -/
def generalThreshold : Nat := 5000

/-- Art. 2(1), second subparagraph: the size threshold for Art. 4(3), 600 tonnes deadweight. -/
def heavyOilThreshold : Nat := 600

/-- Art. 2 and Art. 3: an oil tanker with the facts the Regulation uses. -/
structure Tanker where
  /-- Art. 2(2): kind and use of the ship, and its flag (reused from Directive 2005/35). -/
  ship : ShipPollution.Ship := {}
  /-- Art. 3(2): an oil tanker within Regulation 1.5 of MARPOL Annex I. -/
  oilTanker : Bool := true
  /-- Art. 3(3): deadweight in tonnes. -/
  deadweight : Nat
  /-- Art. 3(4), (5): the cargo class carried (Assumption 1). -/
  cargo : CargoClass := .persistent
  /-- Art. 3(4), (5): meets Regulations 18.1 to 18.9, 18.12 to 18.15, 30.4, 33.1 to 33.3 and
      35.1 to 35.3 of MARPOL Annex I. -/
  listedRegs : Bool := false
  /-- Art. 3(5): fitted with segregated ballast tanks protectively located (SBT/PL). -/
  sbtPL : Bool := false
  /-- Art. 3(7), (8)(a): meets the double-hull or equivalent design requirements in Regulations
      19 and 28.6 of MARPOL Annex I. -/
  doubleHullDesign : Bool := false
  /-- Art. 3(8)(a): meets Regulation 20.1.3 of MARPOL Annex I. -/
  reg20_1_3 : Bool := false
  /-- Art. 3(8)(b): double-bottom tanks under Regulation 19.6.1 and wing tanks under Regulation
      19.3.1 with distance w under Regulation 19.6.2. -/
  smallDoubleHull : Bool := false
  /-- Art. 4(2): only double bottoms, double sides or double-hulled spaces not used for oil over
      the whole cargo tank length, not exempt from Regulation 20.1.3. -/
  partialProtection : Bool := false
  /-- Art. 3(9): date of delivery. -/
  delivery : Date
  /-- Art. 4(4): operated exclusively in ports and inland navigation. -/
  portsAndInlandOnly : Bool := false
  /-- Art. 4(4): duly certified under inland waterway legislation. -/
  inlandCertified : Bool := false
  /-- Art. 4(4): the Member State has granted the exemption (Assumption 5). -/
  art4_4Granted : Bool := false
  /-- Art. 5 and Art. 6: complies with the Condition Assessment Scheme. -/
  casCompliant : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(4) to (6): the three categories of oil tanker. -/
inductive Category where
  /-- Art. 3(4): Category 1. -/
  | cat1
  /-- Art. 3(5): Category 2. -/
  | cat2
  /-- Art. 3(6): Category 3. -/
  | cat3
  deriving DecidableEq, Repr

/-- Art. 3(4) to (6): the category of a tanker, if any (Assumption 1). -/
def Tanker.category (t : Tanker) : Option Category :=
  if t.deadweight < generalThreshold then none
  else if t.deadweight < largeThreshold t.cargo then some .cat3
  else if t.listedRegs = false then some .cat1
  else if t.sbtPL then some .cat2
  else none

/-- Art. 3(4) to (6): every categorised tanker is of 5 000 tonnes deadweight or above. -/
theorem category_ge (t : Tanker) (c : Category) (h : t.category = some c) :
    generalThreshold ≤ t.deadweight := by
  unfold Tanker.category at h
  by_cases h1 : t.deadweight < generalThreshold
  · simp [h1] at h
  · omega

/-- Art. 3(6): Category 3 is exactly the band from 5 000 tonnes to the Category 1 and 2 size. -/
theorem cat3_iff (t : Tanker) : t.category = some .cat3 ↔
    (generalThreshold ≤ t.deadweight ∧ t.deadweight < largeThreshold t.cargo) := by
  unfold Tanker.category
  by_cases h1 : t.deadweight < generalThreshold
  · simp [h1]; omega
  · by_cases h2 : t.deadweight < largeThreshold t.cargo
    · simp [h1, h2]; omega
    · cases hm : t.listedRegs <;> cases hs : t.sbtPL <;> simp_all

/-- Art. 3(4), (5): a tanker of the large sizes that meets the listed regulations but has no
SBT/PL is in no category on the literal text (Assumption 1). -/
theorem category_gap :
    ({ deadweight := 100000, delivery := ⟨1990, 3, 1⟩, listedRegs := true } : Tanker).category
      = none := by decide

/-- Art. 3(7): a single-hull oil tanker does not meet Regulations 19 and 28.6. -/
def Tanker.isSingleHull (t : Tanker) : Bool := !t.doubleHullDesign

/-- Art. 3(8): a double-hull oil tanker, (a) of 5 000 tonnes or above, (b) of 600 to under
5 000 tonnes. -/
def Tanker.isDoubleHull (t : Tanker) : Bool :=
  (decide (generalThreshold ≤ t.deadweight) && (t.doubleHullDesign || t.reg20_1_3)) ||
  (decide (heavyOilThreshold ≤ t.deadweight) && decide (t.deadweight < generalThreshold) &&
    t.smallDoubleHull)

/-- Art. 3(7), (8)(a): a large tanker meeting Regulations 19 and 28.6 is double-hull and not
single-hull. -/
theorem doubleHullDesign_not_single (t : Tanker) (h : t.doubleHullDesign = true)
    (hd : generalThreshold ≤ t.deadweight) : t.isDoubleHull = true ∧ t.isSingleHull = false := by
  simp [Tanker.isDoubleHull, Tanker.isSingleHull, h, hd]

/-- Art. 3(7), (8)(a): a tanker meeting only Regulation 20.1.3 is both single-hull and
double-hull on the literal definitions (Assumption 2). -/
theorem hull_overlap :
    let t : Tanker := { deadweight := 40000, delivery := ⟨1995, 5, 10⟩, reg20_1_3 := true }
    t.isSingleHull = true ∧ t.isDoubleHull = true := by decide

/-! ## Anniversaries of delivery (Art. 3(9), Art. 4(2), Art. 5, Art. 7) -/

/-- Art. 3(9): the anniversary of the date of delivery in year `y` (Assumption 3). -/
def anniversaryIn (d : Date) (y : Nat) : Date := ⟨y, d.month, min d.day (daysInMonth y d.month)⟩

/-- Helper for Art. 3(9): an anniversary of a valid delivery date is a valid date. -/
theorem anniversaryIn_valid {d : Date} (hd : d.Valid) {y : Nat} (hy : 1 ≤ y) :
    (anniversaryIn d y).Valid := by
  obtain ⟨_, h2, h3, h4, _⟩ := hd
  have hp := daysInMonth_pos y d.month h2 h3
  show 1 ≤ y ∧ 1 ≤ d.month ∧ d.month ≤ 12 ∧ 1 ≤ min d.day (daysInMonth y d.month) ∧
    min d.day (daysInMonth y d.month) ≤ daysInMonth y d.month
  exact ⟨hy, h2, h3, Nat.le_min.mpr ⟨h4, hp⟩, Nat.min_le_right _ _⟩

/-- Art. 4(2) and Art. 7: the first day after 2015. -/
def jan2016 : Date := ⟨2016, 1, 1⟩

/-- Art. 4(2) and Art. 7: every anniversary in 2015 falls before 1 January 2016. -/
theorem anniversary2015_lt (d : Date) (hd : d.Valid) :
    (anniversaryIn d 2015).toDays < jan2016.toDays := by
  apply Date.toDays_lt_of_key_lt (anniversaryIn_valid hd (by decide)) (by decide)
  have h3 := hd.2.2.1
  have hm := Nat.min_le_right d.day (daysInMonth 2015 d.month)
  have hl := daysInMonth_le 2015 d.month
  simp only [Date.key, anniversaryIn, jan2016]
  omega

/-- Helper for Art. 4(2): the earlier of two dates. -/
def earlier (a b : Date) : Date := if a ≤ b then a else b

/-- Helper for Art. 4(2): the earlier date is not after the first. -/
theorem earlier_le_left (a b : Date) : (earlier a b).toDays ≤ a.toDays := by
  unfold earlier
  split
  · exact Nat.le_refl _
  · rename_i h; change ¬ a.toDays ≤ b.toDays at h; omega

/-- Helper for Art. 4(2): the earlier date is not after the second. -/
theorem earlier_le_right (a b : Date) : (earlier a b).toDays ≤ b.toDays := by
  unfold earlier
  split
  · rename_i h; exact h
  · exact Nat.le_refl _

/-- Art. 4(2): the last day of continued operation, the anniversary of delivery in 2015 or the
25th anniversary, whichever is sooner. -/
def Tanker.art4_2Deadline (t : Tanker) : Date :=
  earlier (anniversaryIn t.delivery 2015) (anniversaryIn t.delivery (t.delivery.year + 25))

/-- Art. 5: the tanker is above 15 years of age on `date` (Assumption 3). -/
def Tanker.above15 (t : Tanker) (date : Date) : Bool :=
  decide (anniversaryIn t.delivery (t.delivery.year + 15) < date)

/-- Art. 5: once above 15 years of age, a tanker stays so. -/
theorem above15_mono (t : Tanker) {a b : Date} (hab : a ≤ b) (h : t.above15 a = true) :
    t.above15 b = true := by
  unfold Tanker.above15 at *
  rw [decide_eq_true_eq] at *
  exact Nat.lt_of_lt_of_le h hab

/-! ## Art. 4, 5, 7 and 8: activities and breaches -/

/-- Art. 2(1), Art. 4, Art. 5: what the tanker does. -/
inductive Activity where
  /-- Art. 2(1)(a), Art. 4(1), (3): operate under, or fly, the flag of a Member State
      (Assumption 4). -/
  | flyFlag
  /-- Art. 2(1)(b), Art. 4(1), (3), Art. 5: enter a port or offshore terminal under Member State
      jurisdiction. -/
  | enterPort
  /-- Art. 2(1)(b), Art. 4(3), Art. 5: leave such a port or offshore terminal. -/
  | leavePort
  /-- Art. 2(1)(b), Art. 4(3), Art. 5: anchor in an area under Member State jurisdiction. -/
  | anchor
  deriving DecidableEq, Repr

/-- Art. 8: the two grounds of derogation. -/
inductive Art8Ground where
  /-- Art. 8(a): the tanker is in difficulty and in search of a place of refuge. -/
  | placeOfRefuge
  /-- Art. 8(b): an unloaded tanker is proceeding to a port of repair. -/
  | toRepair
  deriving DecidableEq, Repr

/-- Art. 8: a permission given by the competent authority of the Member State. -/
structure Art8Permission where
  /-- Art. 8(a), (b): the ground. -/
  ground : Art8Ground
  /-- Art. 8: exceptional circumstances, as found by the authority. -/
  exceptional : Bool
  deriving DecidableEq, Repr

/-- Art. 4, 5, 7 and 8: one activity of a tanker on a date. -/
structure Situation where
  /-- Art. 2(1), Art. 4, Art. 5: the activity. -/
  activity : Activity
  /-- Art. 4(2), Art. 5, Art. 7: the date. -/
  date : Date
  /-- Art. 4(3), Art. 8(b): the oil carried as cargo; `none` if unloaded. -/
  cargo : Option Oil := none
  /-- Art. 7: the tanker relies on continued operation under Regulation 20.5 of MARPOL
      Annex I (Assumption 6). -/
  reg20_5 : Bool := false
  /-- Art. 8: the permission of the competent authority, if any. -/
  art8 : Option Art8Permission := none
  deriving DecidableEq, Repr

/-- Art. 2(1)(a), (b): the activity connects the tanker to a Member State; flying the flag
counts only for a Member State flag (Assumption 4). -/
def connected (t : Tanker) : Activity → Bool
  | .flyFlag => t.ship.flag == .memberState
  | _ => true

/-- Art. 2: the Regulation applies to the tanker for the activity, with the size threshold
`minDwt` (5 000 tonnes, or 600 tonnes for Art. 4(3)). -/
def inScope (t : Tanker) (a : Activity) (minDwt : Nat) : Bool :=
  t.oilTanker && !t.ship.excluded && connected t a && decide (minDwt ≤ t.deadweight)

/-- Art. 2(2): an excluded State ship is never in scope. -/
theorem excluded_not_inScope (t : Tanker) (a : Activity) (m : Nat) (h : t.ship.excluded = true) :
    inScope t a m = false := by
  simp [inScope, h]

/-- Art. 2(1): scope at 5 000 tonnes implies scope at 600 tonnes. -/
theorem inScope_heavyOil_of_general (t : Tanker) (a : Activity)
    (h : inScope t a generalThreshold = true) : inScope t a heavyOilThreshold = true := by
  simp only [inScope, Bool.and_eq_true, decide_eq_true_eq] at *
  refine ⟨h.1, ?_⟩
  simp only [generalThreshold, heavyOilThreshold] at *
  omega

/-- Art. 4(2): the transitional continued operation is available on the situation's date. -/
def art4_2Active (t : Tanker) (s : Situation) : Bool :=
  (t.category == some .cat2 || t.category == some .cat3) && t.partialProtection &&
    decide (t.delivery.year ≤ 2015) && decide (s.date ≤ t.art4_2Deadline)

/-- Art. 4(2): the continued operation ended at the latest with 2015. -/
theorem art4_2_expired (t : Tanker) (s : Situation) (hv : t.delivery.Valid)
    (h : jan2016 ≤ s.date) : art4_2Active t s = false := by
  have h1 := anniversary2015_lt t.delivery hv
  have h2 := earlier_le_left (anniversaryIn t.delivery 2015)
    (anniversaryIn t.delivery (t.delivery.year + 25))
  have h3 : ¬ (s.date ≤ t.art4_2Deadline) := by
    intro h3
    change s.date.toDays ≤ (t.art4_2Deadline).toDays at h3
    change jan2016.toDays ≤ s.date.toDays at h
    unfold Tanker.art4_2Deadline at h3
    omega
  simp [art4_2Active, h3]

/-- Art. 4(1), with Art. 4(2): breach of the double-hull requirement. -/
def art4_1Breach (t : Tanker) (s : Situation) : Bool :=
  (s.activity == .flyFlag || s.activity == .enterPort) && inScope t s.activity generalThreshold &&
    !t.isDoubleHull && !art4_2Active t s

/-- Art. 4(4): the exemption from Art. 4(3) is effective. -/
def Tanker.art4_4Exempt (t : Tanker) : Bool :=
  t.art4_4Granted && t.portsAndInlandOnly && t.inlandCertified

/-- Art. 4(3): breach of the heavy grade oil ban, subject to Art. 4(4). -/
def art4_3Breach (t : Tanker) (s : Situation) : Bool :=
  (match s.cargo with | some o => o.heavyGrade | none => false) &&
    inScope t s.activity heavyOilThreshold && !t.isDoubleHull && !t.art4_4Exempt

/-- Art. 5: breach of the Condition Assessment Scheme requirement. -/
def art5Breach (t : Tanker) (s : Situation) : Bool :=
  s.activity != .flyFlag && inScope t s.activity generalThreshold && t.isSingleHull &&
    t.above15 s.date && !t.casCompliant

/-- Art. 7: breach of the final date for continued operation under Regulation 20.5. -/
def art7Breach (t : Tanker) (s : Situation) : Bool :=
  (s.activity == .flyFlag || s.activity == .enterPort) && inScope t s.activity generalThreshold &&
    (t.category == some .cat2 || t.category == some .cat3) && s.reg20_5 &&
    decide (anniversaryIn t.delivery 2015 < s.date)

/-- Art. 4, 5 and 7: the provisions that can be breached. -/
inductive Breach where
  /-- Art. 4(1). -/
  | art4_1
  /-- Art. 4(3). -/
  | art4_3
  /-- Art. 5. -/
  | art5
  /-- Art. 7. -/
  | art7
  deriving DecidableEq, Repr

/-- Art. 4, 5 and 7: the provisions breached by the situation. -/
def breaches (t : Tanker) (s : Situation) : List Breach :=
  (if art4_1Breach t s then [.art4_1] else []) ++ (if art4_3Breach t s then [.art4_3] else []) ++
  (if art5Breach t s then [.art5] else []) ++ (if art7Breach t s then [.art7] else [])

/-- Art. 8: a valid derogation for the situation (Assumption 5). -/
def art8Applies (s : Situation) : Bool :=
  match s.art8 with
  | none => false
  | some p =>
    p.exceptional && s.activity != .flyFlag &&
      (match p.ground with
       | .placeOfRefuge => true
       | .toRepair => s.cargo.isNone)

/-- Arts. 4, 5, 7 and 8: the activity is allowed. -/
def allowed (t : Tanker) (s : Situation) : Bool :=
  (breaches t s).isEmpty || art8Applies s

/-- Art. 8: no derogation for flying the flag. -/
theorem art8_not_flag (s : Situation) (h : s.activity = .flyFlag) : art8Applies s = false := by
  unfold art8Applies
  cases s.art8 <;> simp [h]

/-- Art. 8(b): no derogation for a loaded tanker going to repair. -/
theorem art8_repair_needs_unloaded (s : Situation) (o : Oil) (e : Bool) (h : s.cargo = some o)
    (hp : s.art8 = some ⟨.toRepair, e⟩) : art8Applies s = false := by
  simp [art8Applies, hp, h]

/-- Art. 4(1): a breach without an Art. 8 derogation makes the activity unlawful. -/
theorem art4_1_not_allowed (t : Tanker) (s : Situation) (h : art4_1Breach t s = true)
    (h8 : art8Applies s = false) : allowed t s = false := by
  simp [allowed, breaches, h, h8]

/-- Art. 4(3): a heavy grade oil breach without an Art. 8 derogation makes the activity
unlawful. -/
theorem art4_3_not_allowed (t : Tanker) (s : Situation) (h : art4_3Breach t s = true)
    (h8 : art8Applies s = false) : allowed t s = false := by
  simp [allowed, breaches, h, h8]

/-- Art. 8: a valid derogation allows entering, leaving or anchoring whatever the breach. -/
theorem art8_allows (t : Tanker) (s : Situation) (h : art8Applies s = true) :
    allowed t s = true := by
  simp [allowed, h]

/-- Art. 3(8), Art. 4(1): a double-hull tanker never breaches Art. 4(1). -/
theorem doubleHull_no_art4_1 (t : Tanker) (s : Situation) (h : t.isDoubleHull = true) :
    art4_1Breach t s = false := by
  simp [art4_1Breach, h]

/-- Art. 3(8), Art. 4(3): a double-hull tanker never breaches Art. 4(3). -/
theorem doubleHull_no_art4_3 (t : Tanker) (s : Situation) (h : t.isDoubleHull = true) :
    art4_3Breach t s = false := by
  simp [art4_3Breach, h]

/-- Art. 4(3): no heavy grade oil, no Art. 4(3) breach. -/
theorem no_heavyOil_no_art4_3 (t : Tanker) (s : Situation) (h : s.cargo = none) :
    art4_3Breach t s = false := by
  simp [art4_3Breach, h]

/-- Art. 4(1) and (2): from 2016, an in-scope tanker that is not double-hull may neither fly a
Member State flag nor enter a Member State port. -/
theorem not_doubleHull_banned_from_2016 (t : Tanker) (s : Situation) (hv : t.delivery.Valid)
    (hact : s.activity = .flyFlag ∨ s.activity = .enterPort)
    (hs : inScope t s.activity generalThreshold = true) (hdh : t.isDoubleHull = false)
    (hd : jan2016 ≤ s.date) : art4_1Breach t s = true := by
  have he := art4_2_expired t s hv hd
  unfold art4_1Breach
  rw [he, hs, hdh]
  rcases hact with h | h <;> simp [h]

/-- Art. 4(4): the tanker with the inland exemption granted and its conditions met. -/
def exemptInland (t : Tanker) : Tanker :=
  { t with art4_4Granted := true, portsAndInlandOnly := true, inlandCertified := true }

/-- Art. 4(4): the inland exemption does not affect Art. 4(1). -/
theorem art4_4_not_art4_1 (t : Tanker) (s : Situation) :
    art4_1Breach (exemptInland t) s = art4_1Breach t s := by
  rfl

/-- Art. 4(4): an effective inland exemption removes the Art. 4(3) breach. -/
theorem art4_4_exempts (t : Tanker) (s : Situation) (h : t.art4_4Exempt = true) :
    art4_3Breach t s = false := by
  simp [art4_3Breach, h]

/-- Art. 5: a CAS-compliant tanker never breaches Art. 5. -/
theorem cas_no_art5 (t : Tanker) (s : Situation) (h : t.casCompliant = true) :
    art5Breach t s = false := by
  simp [art5Breach, h]

/-- Art. 5: the CAS requirement does not concern flying the flag. -/
theorem art5_not_flag (t : Tanker) (s : Situation) (h : s.activity = .flyFlag) :
    art5Breach t s = false := by
  simp [art5Breach, h]

/-- Art. 5: a breach on one date persists on any later date for the same activity. -/
theorem art5Breach_mono (t : Tanker) (s : Situation) {d : Date} (hd : s.date ≤ d)
    (h : art5Breach t s = true) : art5Breach t { s with date := d } = true := by
  unfold art5Breach at *
  simp only [Bool.and_eq_true] at *
  exact ⟨⟨h.1.1, above15_mono t hd h.1.2⟩, h.2⟩

/-! ## Art. 6: Condition Assessment Scheme -/

/-- Art. 6: the IMO resolutions that make up the Condition Assessment Scheme. -/
def casResolutions : List String :=
  ["MEPC 94(46) of 27 April 2001", "MEPC 99(48) of 11 October 2002",
   "MEPC 112(50) of 4 December 2003"]

/-! ## Art. 9: notification to the IMO -/

/-- Art. 9(2): the flag State decisions to notify. -/
inductive FlagDecision where
  /-- Art. 9(2): allows the operation. -/
  | allows
  /-- Art. 9(2): suspends it. -/
  | suspends
  /-- Art. 9(2): withdraws it. -/
  | withdraws
  /-- Art. 9(2): declines it. -/
  | declines
  deriving DecidableEq, Repr

/-- Art. 9(2): a flag decision must be notified to the IMO for a Category 1 or 2 tanker. -/
def mustNotifyFlagDecision (t : Tanker) (_d : FlagDecision) : Bool :=
  t.category == some .cat1 || t.category == some .cat2

/-- Art. 9(1): a denial of entry under Art. 7 to tankers under Regulation 20.5 must be
notified to the IMO (on the basis of Regulation 20.8.2). -/
def mustNotifyDenial (deniesUnderArt7 : Bool) : Bool := deniesUnderArt7

/-- Art. 9(2): no notification for a Category 3 tanker. -/
theorem cat3_no_flag_notification (t : Tanker) (d : FlagDecision) (h : t.category = some .cat3) :
    mustNotifyFlagDecision t d = false := by
  simp [mustNotifyFlagDecision, h]

/-! ## Art. 10 and Art. 11: amendments and delegated acts -/

/-- Art. 10(1): a delegated act may align a reference only to a non-substantial IMO amendment
that does not broaden the scope. -/
def alignmentAllowed (nonSubstantial broadensScope : Bool) : Bool :=
  nonSubstantial && !broadensScope

/-- Art. 10(2), with Arts. 4 and 5 of Regulation 2099/2002: a MARPOL amendment applies unless
excluded. -/
def marpolAmendmentApplies (s : COSS.AmendmentStatus) : Bool := s.applies

/-- Art. 10(2): an excluded MARPOL amendment does not apply. -/
theorem excluded_amendment (s : COSS.AmendmentStatus) (h : s.excluded = true) :
    marpolAmendmentApplies s = false := COSS.excluded_not_applies s h

/-- Art. 11(2): the delegation runs from 20 July 2012. -/
def delegationStart : Date := ⟨2012, 7, 20⟩

/-- Art. 11(2) and Art. 13: the delegation starts on the date of entry into force. -/
theorem delegationStart_eq_inForce : delegationStart = inForce := by decide

/-- Art. 11(2): end of the period number `k` (0 for the first five years; tacit extension). -/
def delegationPeriodEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 11(2): the Commission's report is due nine months before the end of period `k`. -/
def reportDeadline (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 9)

/-- Art. 11(2): Parliament or Council may oppose extension until three months before the end. -/
def oppositionDeadline (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 3)

/-- Art. 11(2): the first period ends on 20 July 2017; report by 20 October 2016; opposition by
20 April 2017. -/
theorem first_period :
    delegationPeriodEnd 0 = ⟨2017, 7, 20⟩ ∧ reportDeadline 0 = ⟨2016, 10, 20⟩ ∧
      oppositionDeadline 0 = ⟨2017, 4, 20⟩ := by decide

/-- Helper for Art. 11(2): every month has at least 20 days. -/
theorem twenty_le_daysInMonth (y m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) : 20 ≤ daysInMonth y m := by
  unfold daysInMonth; repeat' split
  all_goals omega

/-- Helper for Art. 11(2): the key of `delegationStart.addMonths n` (no day clamping). -/
theorem delegation_key (n : Nat) : (delegationStart.addMonths n).key =
    ((2012 * 12 + 6 + n) / 12) * 10000 + ((2012 * 12 + 6 + n) % 12 + 1) * 100 + 20 := by
  have h := twenty_le_daysInMonth ((2012 * 12 + 6 + n) / 12) ((2012 * 12 + 6 + n) % 12 + 1)
    (by omega) (by omega)
  simp only [Date.addMonths, Date.key, delegationStart]
  rw [Nat.min_eq_left (by simpa using h)]

/-- Helper for Art. 11(2): dates counted in months from the start are ordered like the counts. -/
theorem delegation_mono {a b : Nat} (h : a ≤ b) :
    delegationStart.addMonths a ≤ delegationStart.addMonths b := by
  have hv : delegationStart.Valid := by decide
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hv a) (Date.addMonths_valid hv b)
  rw [delegation_key, delegation_key]
  omega

/-- Art. 11(2): in every period the report comes before the opposition deadline, which comes
before the end of the period. -/
theorem delegation_deadlines_ordered (k : Nat) :
    reportDeadline k ≤ oppositionDeadline k ∧ oppositionDeadline k ≤ delegationPeriodEnd k :=
  ⟨delegation_mono (by omega), delegation_mono (by omega)⟩

/-- Art. 11(3): the revocation takes effect the day after publication or on a later date stated
in it. -/
def revocationEffective (pub : Date) (stated : Option Date) : Date :=
  match stated with
  | some d => if pub.addDays 1 ≤ d then d else pub.addDays 1
  | none => pub.addDays 1

/-- Art. 11(5): the end of the objection period, two months from notification, extended by two
months at the initiative of Parliament or Council. -/
def objectionEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 11(5): a delegated act may enter into force if no objection was raised within the
period, or earlier if both institutions declared they will not object. -/
def delegatedActMayEnterIntoForce (notified today : Date) (extended objection
    bothDeclaredNoObjection : Bool) : Bool :=
  !objection && (bothDeclaredNoObjection || decide (objectionEnd notified extended < today))

/-- Art. 11(5): the extension never shortens the objection period. -/
theorem objectionEnd_extended_later (n : Date) (hn : n.Valid) :
    objectionEnd n false ≤ objectionEnd n true := by
  unfold objectionEnd
  show n.addMonths 2 ≤ n.addMonths 4
  have h1 := Date.addMonths_valid hn 2
  have h2 := Date.addMonths_valid hn 4
  apply Date.toDays_le_of_key_le h1 h2
  obtain ⟨_, _, _, h4, h5⟩ := hn
  have l1 := Nat.min_le_left n.day (daysInMonth ((n.year * 12 + (n.month - 1) + 2) / 12)
    ((n.year * 12 + (n.month - 1) + 2) % 12 + 1))
  have l2 := Nat.min_le_right n.day (daysInMonth ((n.year * 12 + (n.month - 1) + 2) / 12)
    ((n.year * 12 + (n.month - 1) + 2) % 12 + 1))
  have l3 := daysInMonth_le ((n.year * 12 + (n.month - 1) + 2) / 12)
    ((n.year * 12 + (n.month - 1) + 2) % 12 + 1)
  simp only [Date.addMonths, Date.key]
  have hc : ((n.year * 12 + (n.month - 1) + 2) / 12) * 10000 +
      ((n.year * 12 + (n.month - 1) + 2) % 12 + 1) * 100 + 31 <
      ((n.year * 12 + (n.month - 1) + 4) / 12) * 10000 +
      ((n.year * 12 + (n.month - 1) + 4) % 12 + 1) * 100 := by omega
  omega

/-! ## Purpose (Art. 1) -/

/-- Art. 1: the two aims of the Regulation. -/
inductive Purpose where
  /-- An accelerated phasing-in of the double-hull or equivalent design requirements of
      MARPOL 73/78 for single-hull oil tankers. -/
  | acceleratedPhasingIn
  /-- A ban on transporting heavy grade oil to or from Member State ports in single-hull oil
      tankers. -/
  | heavyGradeOilBan
  deriving DecidableEq, Repr

/-- Art. 1: the ships concerned by both aims are single-hull oil tankers. -/
def purposeConcerns (singleHullOilTanker : Bool) (_p : Purpose) : Bool := singleHullOilTanker

/-- Art. 1: a double-hull tanker is outside both aims. -/
theorem doubleHull_outside (p : Purpose) : purposeConcerns false p = false := rfl

end EuLaw.Transport.SingleHullTankers
