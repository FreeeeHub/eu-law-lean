import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 217/2009: catch and activity statistics for the north-west Atlantic

Regulation (EC) No 217/2009 of the European Parliament and of the Council of 11 March 2009 on
the submission of catch and activity statistics by Member States fishing in the north-west
Atlantic (recast) (OJ L 87, 31.3.2009, p. 42), ELI <http://data.europa.eu/eli/reg/2009/217/oj>.

Source: consolidated version 02009R0217-20140110 (10 January 2014), retrieved from CELLAR on
11 December 2026. It includes both amending acts recorded by CELLAR: M1, Council Regulation (EU)
No 517/2013 (OJ L 158, 10.6.2013, p. 1), which added Croatia (HRV) to the country codes of
Annex V, and M2, Regulation (EU) No 1350/2013 (OJ L 351, 21.12.2013, p. 1), which inserted the
empowerment of Art. 2(4) and the delegation rules of Art. 6. CELLAR records no later amending
act. Pending proposals were not checked against their text; none is modelled. CELLAR links no
judgment of the Court of Justice to the act; none is relied on.

The companion Regulation (EC) No 218/2009 (north-east Atlantic) is not modelled in this
repository yet, so this module is standalone.

Units: catches in kilograms of live weight equivalent, reported in tonnes; latitudes and
longitudes in minutes of arc (66°15′ is `3975`); gross tonnage in tenths of a tonne; time of
receipt and transmission in hours counted from any fixed origin.

## Checked figures and rules

* Art. 1: each Member State submits data on the catches by vessels registered in, or flying the
  flag of, that Member State fishing in the north-west Atlantic, with due regard to Regulation
  1588/90 on statistical confidentiality. Nominal catches include all fishery products landed or
  transhipped at sea in whatever form, and exclude quantities discarded at sea, consumed on
  board or used as bait on board; aquaculture production is excluded. Data are recorded as the
  live weight equivalent of the landings or transhipments, to the nearest tonne.
* Art. 2(1): two types of data: (a) annual nominal catches in tonnes live weight of each species
  of Annex I in each statistical fishing region of Annex II (defined in Annex III); (b) the same
  catches with the corresponding fishing activity, by calendar month of capture, fishing gear,
  vessel size and main species sought.
* Art. 2(2): (a) data by 31 May of the year following the reference year, may be preliminary
  (and should then be clearly identified as such); (b) data by 31 August of the year following
  the reference year, definitive. No submission is required for species and region
  combinations without catches. A Member State that did not fish in the north-west Atlantic in
  the preceding calendar year informs the Commission by 31 May of the following year.
* Art. 2(3): definitions and codes in Annex IV.
* Art. 2(4) (inserted by M2): delegated acts may amend Annexes I to IV only where necessary to
  take account of economic and technical developments, without changing the optional nature of
  the information and without a significant additional burden; duly justified.
* Art. 3: sampling is permitted, except where CFP provisions dictate otherwise, for those parts
  of the fleet where complete coverage would involve excessive administrative procedures; the
  sampling details and the proportion of the data so derived go in the Art. 7(1) report.
* Art. 4: data in the format of Annex V; Member States may use Annex VI; another form or medium
  needs the prior approval of the Commission.
* Art. 5: the Commission transmits the information to the Executive Secretary of NAFO within
  24 hours of receipt, whenever possible.
* Art. 6 (inserted by M2): delegation for five years from 10 January 2014, report nine months
  before the end, tacit extension for identical periods unless Parliament or Council opposes
  three months before the end; revocation takes effect the day following publication or at a
  later date specified; objection period of two months from notification, extended by two
  months.
* Art. 7: methodological report by 28 July 1994; modifications notified within three months of
  their introduction; yearly examination with the Member States.
* Art. 8: Regulation (EEC) No 2018/93 is repealed; references are read according to the
  correlation table of Annex VIII.
* Art. 9: entry into force on the twentieth day following publication (OJ of 31 March 2009),
  i.e. 20 April 2009.
* Annex I: 168 species entries in five groups; 37 are marked with an asterisk and must be
  reported individually; the others may be reported in aggregate categories; unlisted species
  may be reported if clearly identified. All 37 asterisked species are modelled, with a subset
  of the optional ones.
* Annex II: sub-areas 0 to 6 with their divisions, subdivisions, sub-units and "not known"
  divisions (sub-area 0 has none), modelled in full. Annex III: division counts per sub-area
  (2, 6, 3, 6, 6, 2, 8) and the latitude or longitude limits of the divisions of sub-areas 0, 1
  and 2, of the subdivisions of 4V and of divisions 6D to 6H.
* Annex IV: ISSCFG gear codes (subset), category A effort measures by gear, categories B and C,
  the percentage of estimated effort ((total catch - catch with effort recorded) x 100 / total
  catch), and the ISSCFV tonnage classes 02 to 07 and 00.
* Annex V: FAO major fishing area 21; record layouts of 26 bytes (Art. 2(1)(a)) and 56 bytes
  (Art. 2(1)(b)); quantities below half a unit are coded `-1`, unknown quantities `-2`.

## Assumptions

* Rounding to the nearest tonne (Art. 1, Annex V note (b)): a remainder of exactly 500 kg is
  rounded up.
* The fixed dates of Art. 2(2) (31 May, 31 August) and Art. 7(1) are calendar dates, not periods,
  so Art. 3(4) of Regulation 1182/71 does not move them.
* Points on a dividing parallel or meridian of Annex III belong to the southern (or, for
  sub-area 6, the eastern) division: e.g. a point on 68°50′ N is in 1B, not 1A, because 1A lies
  "north of" that parallel and 1B "between" the two parallels.
* Art. 6(2): the five-year period starting on 10 January 2014 ends on the same calendar day
  five years later (`addMonths 60`), as in the other modules of the repository.
* Art. 6(3): a later date specified in a revocation decision applies only if it is after the
  day following publication; otherwise the day following publication applies.
* Art. 2(2): "should be clearly identified" is checked separately from timeliness, since it is
  worded as "should".
* Art. 4: Annex V is the default format, Annex VI an equivalent alternative, any other format
  is acceptable only with prior approval.
* Art. 7(1): the 1994 date is carried over from Regulation 2018/93; the text sets no date for
  Member States that acceded later, so the model only takes it as a fixed date.
* Annex IV: a gear without a category A effort measure in the table (e.g. trammel nets,
  miscellaneous or unknown gear) has none; harpoons report categories B and C only.
-/

namespace EuLaw.Fisheries.CatchStatisticsNWA

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce)

/-! ## Scope and nominal catch (Art. 1) -/

/-- Art. 1, second subparagraph: what happened to a quantity of fish after capture. -/
inductive Disposition where
  /-- Landed, in whatever form. -/
  | landed
  /-- Transhipped at sea. -/
  | transhippedAtSea
  /-- Discarded at sea after capture. -/
  | discardedAtSea
  /-- Consumed on board. -/
  | consumedOnBoard
  /-- Used as bait on board. -/
  | baitOnBoard
  deriving DecidableEq, Repr

/-- Art. 1, second subparagraph: only landings and transhipments at sea count as nominal
    catch. -/
def Disposition.counts : Disposition → Bool
  | .landed | .transhippedAtSea => true
  | _ => false

/-- Art. 1, first subparagraph: the duty covers catches by vessels registered in, or flying the
    flag of, the Member State, fishing in the north-west Atlantic. -/
def inScope (registeredInMS flyingFlagOfMS fishingInNWA : Bool) : Bool :=
  (registeredInMS || flyingFlagOfMS) && fishingInNWA

/-- Art. 1: a lot of fishery products, in kilograms of live weight equivalent. -/
structure Lot where
  /-- What happened to the lot after capture. -/
  disposition : Disposition
  /-- Whether the lot is aquaculture production. -/
  aquaculture : Bool
  /-- Live weight equivalent in kilograms. -/
  liveWeightKg : Nat
  deriving DecidableEq, Repr

/-- Art. 1, second subparagraph: a lot is part of the nominal catch if it was landed or
    transhipped at sea and is not aquaculture production. -/
def Lot.counts (l : Lot) : Bool := l.disposition.counts && !l.aquaculture

/-- Art. 1, second subparagraph: nominal catch in kilograms of live weight equivalent. -/
def nominalCatchKg (lots : List Lot) : Nat :=
  (lots.filter Lot.counts).foldr (fun l acc => l.liveWeightKg + acc) 0

/-- Art. 1, second subparagraph, and Annex V note (b): live weight to the nearest tonne (see
    Assumptions for the half-way case). -/
def nearestTonne (kg : Nat) : Nat := (kg + 500) / 1000

/-- Art. 1: the rounding error is at most half a tonne. -/
theorem nearestTonne_error (kg : Nat) :
    kg ≤ 1000 * nearestTonne kg + 500 ∧ 1000 * nearestTonne kg ≤ kg + 500 := by
  unfold nearestTonne; omega

/-- Art. 1: more live weight never gives fewer reported tonnes. -/
theorem nearestTonne_mono {a b : Nat} (h : a ≤ b) : nearestTonne a ≤ nearestTonne b := by
  unfold nearestTonne; exact Nat.div_le_div_right (by omega)

/-- Art. 1: discards are never part of the nominal catch. -/
theorem discards_excluded (l : Lot) (h : l.disposition = .discardedAtSea) : l.counts = false := by
  simp [Lot.counts, h, Disposition.counts]

/-- Art. 1: aquaculture production is never part of the nominal catch. -/
theorem aquaculture_excluded (l : Lot) (h : l.aquaculture = true) : l.counts = false := by
  simp [Lot.counts, h]

/-! ## Species (Annex I, subset) -/

/-- Annex I: the five groups of the species list. -/
inductive Group where
  /-- Groundfish. -/
  | groundfish
  /-- Pelagic fish. -/
  | pelagic
  /-- Other fin fish. -/
  | otherFinFish
  /-- Invertebrates. -/
  | invertebrates
  /-- Seaweeds. -/
  | seaweeds
  /-- Seals. -/
  | seals
  deriving DecidableEq, Repr

/-- Annex I: the 37 species marked with an asterisk, plus a subset of the optional ones. -/
inductive Species where
  | COD | HAD | RED | HKS | HKR | POK | REG | REB | PLA | YEL | GHL | HAL | FLW | FLS | FLD
  | ANG | LIN | LUM | HKW | CAT | CAA | CAS
  | HER | MAC | MHA | SSM
  | CAP | DGS | DGX | POR | SKA
  | SQL | SQI | SQU | PRA | PEN | PAN
  -- optional species (subset)
  | WIT | FLX | WHB | USK | RNG | SWO | BFT | SEH | SEZ
  deriving DecidableEq, Repr

/-- Annex I: the species listed in this model. -/
def Species.all : List Species :=
  [.COD, .HAD, .RED, .HKS, .HKR, .POK, .REG, .REB, .PLA, .YEL, .GHL, .HAL, .FLW, .FLS, .FLD,
   .ANG, .LIN, .LUM, .HKW, .CAT, .CAA, .CAS, .HER, .MAC, .MHA, .SSM, .CAP, .DGS, .DGX, .POR,
   .SKA, .SQL, .SQI, .SQU, .PRA, .PEN, .PAN, .WIT, .FLX, .WHB, .USK, .RNG, .SWO, .BFT, .SEH,
   .SEZ]

/-- Annex I: the species is marked with an asterisk, so its nominal catch must be reported
    individually. -/
def Species.mandatory : Species → Bool
  | .WIT | .FLX | .WHB | .USK | .RNG | .SWO | .BFT | .SEH | .SEZ => false
  | _ => true

/-- Annex I: group of each species. -/
def Species.group : Species → Group
  | .HER | .MAC | .MHA | .SSM | .SWO | .BFT => .pelagic
  | .CAP | .DGS | .DGX | .POR | .SKA => .otherFinFish
  | .SQL | .SQI | .SQU | .PRA | .PEN | .PAN => .invertebrates
  | .SEH | .SEZ => .seals
  | _ => .groundfish

/-- Annex I: English name. -/
def Species.name : Species → String
  | .COD => "Atlantic cod" | .HAD => "Haddock" | .RED => "Atlantic redfishes n.e.i."
  | .HKS => "Silver hake" | .HKR => "Red hake" | .POK => "Saithe (= pollock)"
  | .REG => "Golden redfish" | .REB => "Beaked redfish" | .PLA => "American plaice (L. R. dab)"
  | .YEL => "Yellowtail flounder" | .GHL => "Greenland halibut" | .HAL => "Atlantic halibut"
  | .FLW => "Winter flounder" | .FLS => "Summer flounder" | .FLD => "Windowpane flounder"
  | .ANG => "American angler" | .LIN => "Ling" | .LUM => "Lumpfish (= lumpsucker)"
  | .HKW => "White hake" | .CAT => "Wolf-fishes n.e.i." | .CAA => "Atlantic wolf-fish"
  | .CAS => "Spotted wolf-fish" | .HER => "Atlantic herring" | .MAC => "Atlantic mackerel"
  | .MHA => "Atlantic menhaden" | .SSM => "Atlantic Spanish mackerel" | .CAP => "Capelin"
  | .DGS => "Spiny (= piked) dogfish" | .DGX => "Dogfishes n.e.i." | .POR => "Porbeagle"
  | .SKA => "Skates n.e.i." | .SQL => "Long-finned squid" | .SQI => "Short-finned squid"
  | .SQU => "Squids n.e.i." | .PRA => "Northern prawn" | .PEN => "Penaeus shrimps n.e.i."
  | .PAN => "Pink (= pandalid) shrimps" | .WIT => "Witch flounder" | .FLX => "Flatfishes n.e.i."
  | .WHB => "Blue whiting (= poutassou)" | .USK => "Cusk (= tusk)"
  | .RNG => "Roundnose grenadier" | .SWO => "Swordfish" | .BFT => "Northern bluefish tuna"
  | .SEH => "Harp seal" | .SEZ => "Hooded seal"

/-- Annex I: exactly 37 species are marked with an asterisk. -/
theorem mandatory_count : (Species.all.filter Species.mandatory).length = 37 := by decide

/-- Annex I: the model list has no duplicates. -/
theorem species_nodup : Species.all.Nodup := by decide

/-- Annex I, introductory note: how a catch of a species is reported. -/
inductive SpeciesReport where
  /-- Reported under the species' own 3-alpha code. -/
  | individually
  /-- Included in an aggregate category (e.g. "n.e.i."). -/
  | aggregate
  deriving DecidableEq, Repr

/-- Annex I, introductory note: asterisked species must be reported individually; the others may
    be included in aggregate categories. -/
def reportAllowed (s : Species) (r : SpeciesReport) : Bool :=
  r == .individually || !s.mandatory

/-- Annex I, introductory note: a species not in the list may be reported if clearly
    identified. -/
def unlistedAllowed (clearlyIdentified : Bool) : Bool := clearlyIdentified

/-- Annex I: cod may not be hidden in an aggregate category. -/
theorem cod_individual : reportAllowed .COD .aggregate = false := by decide

/-! ## Statistical areas (Annexes II and III) -/

/-- Annex II: level of a statistical area unit. -/
inductive Level where
  /-- A division. -/
  | division
  /-- A subdivision of a division. -/
  | subdivision
  /-- A sub-unit of a subdivision. -/
  | subunit
  /-- "NK (not known)": the division within the sub-area is not known. -/
  | notKnown
  deriving DecidableEq, Repr

/-- Annex II: the divisions, subdivisions and sub-units of the NAFO sub-areas 0 to 6. -/
inductive Area where
  | d0A | d0B
  | d1A | d1B | d1C | d1D | d1E | d1F | d1NK
  | d2G | d2H | d2J | d2NK
  | d3K | d3L | d3M | d3N | d3O | d3P | d3Pn | d3Ps | d3NK
  | d4R | d4S | d4T | d4V | d4Vn | d4Vs | d4W | d4X | d4NK
  | d5Y | d5Z | d5Ze | d5Zc | d5Zu | d5Zw | d5NK
  | d6A | d6B | d6C | d6D | d6E | d6F | d6G | d6H | d6NK
  deriving DecidableEq, Repr

/-- Annex II: every unit listed. -/
def Area.all : List Area :=
  [.d0A, .d0B, .d1A, .d1B, .d1C, .d1D, .d1E, .d1F, .d1NK, .d2G, .d2H, .d2J, .d2NK,
   .d3K, .d3L, .d3M, .d3N, .d3O, .d3P, .d3Pn, .d3Ps, .d3NK,
   .d4R, .d4S, .d4T, .d4V, .d4Vn, .d4Vs, .d4W, .d4X, .d4NK,
   .d5Y, .d5Z, .d5Ze, .d5Zc, .d5Zu, .d5Zw, .d5NK,
   .d6A, .d6B, .d6C, .d6D, .d6E, .d6F, .d6G, .d6H, .d6NK]

/-- Annex II: the NAFO sub-area (0 to 6) of each unit. -/
def Area.subArea : Area → Nat
  | .d0A | .d0B => 0
  | .d1A | .d1B | .d1C | .d1D | .d1E | .d1F | .d1NK => 1
  | .d2G | .d2H | .d2J | .d2NK => 2
  | .d3K | .d3L | .d3M | .d3N | .d3O | .d3P | .d3Pn | .d3Ps | .d3NK => 3
  | .d4R | .d4S | .d4T | .d4V | .d4Vn | .d4Vs | .d4W | .d4X | .d4NK => 4
  | .d5Y | .d5Z | .d5Ze | .d5Zc | .d5Zu | .d5Zw | .d5NK => 5
  | _ => 6

/-- Annex II: the unit one level up (subdivisions in their division, sub-units in their
    subdivision); `none` for divisions. -/
def Area.parent : Area → Option Area
  | .d3Pn | .d3Ps => some .d3P
  | .d4Vn | .d4Vs => some .d4V
  | .d5Ze | .d5Zw => some .d5Z
  | .d5Zc | .d5Zu => some .d5Ze
  | _ => none

/-- Annex II: level of each unit. -/
def Area.level : Area → Level
  | .d3Pn | .d3Ps | .d4Vn | .d4Vs | .d5Ze | .d5Zw => .subdivision
  | .d5Zc | .d5Zu => .subunit
  | .d1NK | .d2NK | .d3NK | .d4NK | .d5NK | .d6NK => .notKnown
  | _ => .division

/-- Annex II and Annex V: the code used in the "Division" field (e.g. "3Pn"). -/
def Area.code : Area → String
  | .d0A => "0A" | .d0B => "0B" | .d1A => "1A" | .d1B => "1B" | .d1C => "1C" | .d1D => "1D"
  | .d1E => "1E" | .d1F => "1F" | .d1NK => "1NK" | .d2G => "2G" | .d2H => "2H" | .d2J => "2J"
  | .d2NK => "2NK" | .d3K => "3K" | .d3L => "3L" | .d3M => "3M" | .d3N => "3N" | .d3O => "3O"
  | .d3P => "3P" | .d3Pn => "3Pn" | .d3Ps => "3Ps" | .d3NK => "3NK" | .d4R => "4R"
  | .d4S => "4S" | .d4T => "4T" | .d4V => "4V" | .d4Vn => "4Vn" | .d4Vs => "4Vs"
  | .d4W => "4W" | .d4X => "4X" | .d4NK => "4NK" | .d5Y => "5Y" | .d5Z => "5Z"
  | .d5Ze => "5Ze" | .d5Zc => "5Zc" | .d5Zu => "5Zu" | .d5Zw => "5Zw" | .d5NK => "5NK"
  | .d6A => "6A" | .d6B => "6B" | .d6C => "6C" | .d6D => "6D" | .d6E => "6E" | .d6F => "6F"
  | .d6G => "6G" | .d6H => "6H" | .d6NK => "6NK"

/-- Annex II: 47 units. -/
theorem area_count : Area.all.length = 47 ∧ Area.all.Nodup := by decide

/-- Annex III: number of divisions of a sub-area (excluding "not known"). -/
def divisionCount (sa : Nat) : Nat :=
  (Area.all.filter (fun a => a.subArea == sa && a.level == .division)).length

/-- Annex III: "Sub-area 0 is composed of two divisions", sub-area 1 of six, 2 of three, 3 of six,
    4 of six, 5 of two and 6 of eight. -/
theorem divisionCounts :
    [0, 1, 2, 3, 4, 5, 6].map divisionCount = [2, 6, 3, 6, 6, 2, 8] := by decide

/-- Annex II: sub-area 0 is the only one without a "not known" division. -/
theorem notKnown_subAreas :
    (Area.all.filter (·.level == .notKnown)).map Area.subArea = [1, 2, 3, 4, 5, 6] := by decide

/-- Annex II: a subdivision or sub-unit lies in the same sub-area as its parent. -/
theorem parent_same_subArea (a p : Area) (h : a.parent = some p) : p.subArea = a.subArea := by
  cases a <;> simp [Area.parent] at h <;> subst h <;> rfl

/-- Annex III, sub-area 0: 0A north of 66°15′ N, 0B south of it. -/
def subArea0Division (latMin : Nat) : Area := if latMin > 3975 then .d0A else .d0B

/-- Annex III, sub-area 1: 1A north of 68°50′, 1B to 66°15′, 1C to 64°15′, 1D to 62°30′,
    1E to 60°45′, 1F south of 60°45′ N. -/
def subArea1Division (latMin : Nat) : Area :=
  if latMin > 4130 then .d1A
  else if latMin > 3975 then .d1B
  else if latMin > 3855 then .d1C
  else if latMin > 3750 then .d1D
  else if latMin > 3645 then .d1E
  else .d1F

/-- Annex III, sub-area 2: 2G north of 57°40′, 2H between 55°20′ and 57°40′, 2J south of
    55°20′ N. -/
def subArea2Division (latMin : Nat) : Area :=
  if latMin > 3460 then .d2G else if latMin > 3320 then .d2H else .d2J

/-- Annex III, division 4V: 4Vn north of 45°40′ N, 4Vs south of it. -/
def division4VSub (latMin : Nat) : Area := if latMin > 2740 then .d4Vn else .d4Vs

/-- Annex III, sub-area 6: divisions 6D (west of 65° W, east of 70° W), 6E (to 60° W), 6F (to
    55° W), 6G (to 50° W) and 6H (to 42° W), by longitude west; `none` outside these bands
    (6A, 6B and 6C depend on latitude and the coast). -/
def subArea6EastDivision (lonWestMin : Nat) : Option Area :=
  if lonWestMin ≤ 2520 then none
  else if lonWestMin ≤ 3000 then some .d6H
  else if lonWestMin ≤ 3300 then some .d6G
  else if lonWestMin ≤ 3600 then some .d6F
  else if lonWestMin ≤ 3900 then some .d6E
  else if lonWestMin ≤ 4200 then some .d6D
  else none

/-- Annex III: the sub-area 1 classifier always returns a division of sub-area 1. -/
theorem subArea1_sound (lat : Nat) :
    (subArea1Division lat).subArea = 1 ∧ (subArea1Division lat).level = .division := by
  unfold subArea1Division; repeat' split
  all_goals decide

/-- Annex III, sub-area 1: rank of a division from north (1A, rank 0) to south (1F, rank 5). -/
def sub1Rank : Area → Nat
  | .d1A => 0 | .d1B => 1 | .d1C => 2 | .d1D => 3 | .d1E => 4 | _ => 5

/-- Annex III, sub-area 1: a point further north is never in a more southern division. -/
theorem subArea1_mono {a b : Nat} (h : a ≤ b) :
    sub1Rank (subArea1Division b) ≤ sub1Rank (subArea1Division a) := by
  unfold subArea1Division
  repeat' split
  all_goals simp only [sub1Rank]
  all_goals omega

/-! ## Gear, effort and vessel size (Annex IV) -/

/-- Annex IV(A): fishing gear categories (ISSCFG codes, subset). -/
inductive Gear where
  | TBB | OTB | OTB1 | OTB2 | PTB | TBS | OTM | PTM
  | SB | SDN | SSC | PS | PS1 | PS2
  | GNS | GND | GNF | GTR
  | LLS | LLD | LHP | LTL
  | FPN | FPO | FYK
  | DRB | HAR | MIS | NK
  deriving DecidableEq, Repr

/-- Annex IV(B), category A: effort measure by gear. -/
inductive EffortMeasure where
  /-- Number of sets (surrounding nets and beach seines). -/
  | sets
  /-- Number of hours fished (boat seines: sets times mean duration; boat dredges). -/
  | hoursFished
  /-- Number of hours the trawl was in the water or on the bottom and fishing. -/
  | trawlHours
  /-- Net length in 100-metre units times the number of sets (set or drift gillnets). -/
  | netLengthTimesSets
  /-- Net length in 100-metre units times the number of clearings (fixed gillnets). -/
  | netLengthTimesClearings
  /-- Days fished times units hauled (uncovered pound nets). -/
  | daysTimesUnitsHauled
  /-- Lifts times units (covered pots and fyke nets). -/
  | liftsTimesUnits
  /-- Thousands of hooks (longlines). -/
  | thousandsOfHooks
  /-- Number of line days (handlines, pole, troll, jig). -/
  | lineDays
  deriving DecidableEq, Repr

/-- Annex IV(B), category A: the effort measure of each gear; `none` for harpoons (categories B
    and C only) and for gears without a category A measure (see Assumptions). -/
def Gear.effortA : Gear → Option EffortMeasure
  | .TBB | .OTB | .OTB1 | .OTB2 | .PTB | .TBS | .OTM | .PTM => some .trawlHours
  | .SB | .PS | .PS1 | .PS2 => some .sets
  | .SDN | .SSC => some .hoursFished
  | .DRB => some .hoursFished
  | .GNS | .GND => some .netLengthTimesSets
  | .GNF => some .netLengthTimesClearings
  | .FPN => some .daysTimesUnitsHauled
  | .FPO | .FYK => some .liftsTimesUnits
  | .LLS | .LLD => some .thousandsOfHooks
  | .LHP | .LTL => some .lineDays
  | .GTR | .HAR | .MIS | .NK => none

/-- Annex IV(B), gillnets: effort units are the accumulated length of net in metres divided by
    100. -/
def gillnetEffortUnits (netMetres sets : Nat) : Nat := netMetres * sets / 100

/-- Annex IV(B), longlines: hooks fished divided by 1 000. -/
def longlineEffort (hooks : Nat) : Nat := hooks / 1000

/-- Annex IV(B): per cent of estimated effort, ((total catch - catch with recorded effort) x 100)
    / total catch, rounded down; 0 when there is no catch. -/
def percentEffortEstimated (totalCatch catchWithEffort : Nat) : Nat :=
  if totalCatch = 0 then 0 else (totalCatch - catchWithEffort) * 100 / totalCatch

/-- Annex IV(B): the percentage of estimated effort is at most 100. -/
theorem percentEffortEstimated_le (t c : Nat) : percentEffortEstimated t c ≤ 100 := by
  unfold percentEffortEstimated
  split
  · omega
  · exact Nat.div_le_of_le_mul (Nat.mul_le_mul_right 100 (Nat.sub_le t c))

/-- Annex IV(B): when effort was recorded for the whole catch, none is estimated. -/
theorem percentEffortEstimated_full (t : Nat) : percentEffortEstimated t t = 0 := by
  unfold percentEffortEstimated; split <;> simp

/-- Annex IV(C): ISSCFV vessel size codes by gross tonnage (in tenths of a tonne): 02 for 0 to
    49.9, 03 for 50 to 149.9, 04 for 150 to 499.9, 05 for 500 to 999.9, 06 for 1 000 to
    1 999.9, 07 for 2 000 to 99 999.9, 00 when not known; `none` above the table. -/
def sizeCode : Option Nat → Option String
  | none => some "00"
  | some gt =>
    if gt < 500 then some "02"
    else if gt < 1500 then some "03"
    else if gt < 5000 then some "04"
    else if gt < 10000 then some "05"
    else if gt < 20000 then some "06"
    else if gt < 1000000 then some "07"
    else none

/-- Annex IV(C): every known tonnage below 100 000 GT has a code other than 00. -/
theorem sizeCode_known (gt : Nat) (h : gt < 1000000) :
    ∃ c, sizeCode (some gt) = some c ∧ c ≠ "00" := by
  simp only [sizeCode]
  by_cases h1 : gt < 500
  · simp [h1]
  by_cases h2 : gt < 1500
  · simp [h1, h2]
  by_cases h3 : gt < 5000
  · simp [h1, h2, h3]
  by_cases h4 : gt < 10000
  · simp [h1, h2, h3, h4]
  by_cases h5 : gt < 20000
  · simp [h1, h2, h3, h4, h5]
  · simp [h1, h2, h3, h4, h5, h]

/-! ## Data to be submitted and deadlines (Art. 2) -/

/-- Art. 2(1): the two types of data. -/
inductive DataType where
  /-- Art. 2(1)(a): annual nominal catches by species and region. -/
  | nominalCatches
  /-- Art. 2(1)(b): catches and fishing activity by month, gear, vessel size and main species
      sought. -/
  | catchAndActivity
  deriving DecidableEq, Repr

/-- Art. 2(2): the deadline for data of reference year `y`: 31 May of year `y + 1` for (a),
    31 August of year `y + 1` for (b). -/
def deadline : DataType → Nat → Date
  | .nominalCatches, y => ⟨y + 1, 5, 31⟩
  | .catchAndActivity, y => ⟨y + 1, 8, 31⟩

/-- Art. 2(2): only data of type (a) may be preliminary; data of type (b) are definitive. -/
def mayBePreliminary : DataType → Bool
  | .nominalCatches => true
  | .catchAndActivity => false

/-- Helper for Art. 2(2): the deadlines are valid dates. -/
theorem deadline_valid (t : DataType) (y : Nat) : (deadline t y).Valid := by
  cases t <;> simp [deadline, Date.Valid, daysInMonth]

/-- Art. 2(2): for every reference year, the nominal catches are due before the catch and
    activity data. -/
theorem deadlines_ordered (y : Nat) : deadline .nominalCatches y < deadline .catchAndActivity y :=
  Date.toDays_lt_of_key_lt (deadline_valid _ y) (deadline_valid _ y)
    (by simp only [deadline, Date.key]; omega)

/-- Art. 2(2): deadlines move one year later with the reference year. -/
theorem deadline_next_year (t : DataType) (y : Nat) : deadline t y < deadline t (y + 1) :=
  Date.toDays_lt_of_key_lt (deadline_valid _ y) (deadline_valid _ (y + 1))
    (by cases t <;> simp only [deadline, Date.key] <;> omega)

/-- Art. 2(2): a submission of data for a reference year. -/
structure Submission where
  /-- Type of data (Art. 2(1)). -/
  dataType : DataType
  /-- Reference year. -/
  refYear : Nat
  /-- Date of submission to the Commission. -/
  submitted : Date
  /-- Whether the data are preliminary. -/
  preliminary : Bool
  /-- Whether preliminary data are clearly identified as such. -/
  identifiedAsPreliminary : Bool
  deriving DecidableEq, Repr

/-- Art. 2(2), first subparagraph: submitted by the deadline, and preliminary only for data of
    type (a). -/
def Submission.compliant (s : Submission) : Bool :=
  decide (s.submitted ≤ deadline s.dataType s.refYear) &&
    (!s.preliminary || mayBePreliminary s.dataType)

/-- Art. 2(2), second subparagraph: preliminary data "should" be clearly identified as such. -/
def Submission.properlyIdentified (s : Submission) : Bool :=
  !s.preliminary || s.identifiedAsPreliminary

/-- Art. 2(2): preliminary catch and activity data are never compliant. -/
theorem preliminary_activity_noncompliant (s : Submission)
    (h1 : s.dataType = .catchAndActivity) (h2 : s.preliminary = true) : s.compliant = false := by
  simp [Submission.compliant, h1, h2, mayBePreliminary]

/-- Art. 2(2), third subparagraph: a catch total per species and region. -/
structure CatchTotal where
  /-- Species (Annex I). -/
  species : Species
  /-- Statistical area (Annex II). -/
  area : Area
  /-- Live weight in kilograms. -/
  kg : Nat
  deriving DecidableEq, Repr

/-- Art. 2(2), third subparagraph: only combinations with catches recorded must be
    submitted. -/
def requiredCombinations (cs : List CatchTotal) : List (Species × Area) :=
  (cs.filter (·.kg > 0)).map (fun c => (c.species, c.area))

/-- Art. 2(2), third subparagraph: a combination with no catch is never required. -/
theorem zero_not_required (cs : List CatchTotal) (s : Species) (a : Area)
    (h : ∀ c ∈ cs, c.species = s → c.area = a → c.kg = 0) :
    (s, a) ∉ requiredCombinations cs := by
  intro hmem
  simp only [requiredCombinations, List.mem_map, List.mem_filter] at hmem
  obtain ⟨c, ⟨hc, hk⟩, he⟩ := hmem
  simp only [Prod.mk.injEq] at he
  have := h c hc he.1 he.2
  simp [this] at hk

/-- Art. 2(2), fourth subparagraph: a Member State that did not fish in the north-west Atlantic
    in year `y` informs the Commission by 31 May of year `y + 1`. -/
def nilNoticeDeadline (y : Nat) : Date := ⟨y + 1, 5, 31⟩

/-- Art. 2(2): the nil notice is due on the same day as the nominal catches. -/
theorem nilNotice_eq (y : Nat) : nilNoticeDeadline y = deadline .nominalCatches y := rfl

/-- Art. 2(1)(b): the breakdown of a catch and activity record. -/
structure ActivityKey where
  /-- Calendar month of capture, 1 to 12. -/
  month : Nat
  /-- Statistical area. -/
  area : Area
  /-- Fishing gear (Annex IV(A)). -/
  gear : Gear
  /-- Vessel size code (Annex IV(C)). -/
  sizeCode : String
  /-- Main species sought (Annex IV(D)). -/
  mainSpecies : Species
  deriving DecidableEq, Repr

/-- Art. 2(1)(b): the month is a calendar month. -/
def ActivityKey.valid (k : ActivityKey) : Bool := 1 ≤ k.month && k.month ≤ 12

/-- Art. 2(4): the annexes. -/
inductive Annex where
  | I | II | III | IV | V | VI | VII | VIII
  deriving DecidableEq, Repr

/-- Art. 2(4): a delegated act may amend Annexes I to IV only, where necessary to take account of
    economic and technical developments, without changing the optional nature of the
    information and without significant additional burden. The conditions are Boolean inputs. -/
def delegatedAmendmentAllowed (a : Annex) (necessary keepsOptional noSignificantBurden : Bool) :
    Bool :=
  (a == .I || a == .II || a == .III || a == .IV) && necessary && keepsOptional &&
    noSignificantBurden

/-- Art. 2(4): the formats of Annexes V and VI cannot be amended by delegated act. -/
theorem formats_not_delegated (n k b : Bool) :
    delegatedAmendmentAllowed .V n k b = false ∧ delegatedAmendmentAllowed .VI n k b = false := by
  simp [delegatedAmendmentAllowed]

/-! ## Sampling, formats and transmission to NAFO (Arts. 3 to 5) -/

/-- Art. 3: sampling is permitted unless CFP provisions dictate otherwise, for fleet parts whose
    complete coverage would involve excessive administrative procedures. -/
def samplingPermitted (cfpDictatesOtherwise excessiveAdministration : Bool) : Bool :=
  !cfpDictatesOtherwise && excessiveAdministration

/-- Art. 3, second sentence: the Art. 7(1) report includes the sampling details and the proportion
    of data derived by sampling. -/
def samplingReported (detailsIncluded proportionIncluded : Bool) : Bool :=
  detailsIncluded && proportionIncluded

/-- Art. 4: submission formats. -/
inductive Format where
  /-- Annex V format. -/
  | annexV
  /-- Annex VI format. -/
  | annexVI
  /-- A different form or medium. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 4: Annexes V and VI are always acceptable; another form or medium needs prior approval of
    the Commission. -/
def formatAcceptable (f : Format) (priorApproval : Bool) : Bool :=
  match f with
  | .annexV | .annexVI => true
  | .other => priorApproval

/-- Annex V(B): FAO major fishing area code of the north-west Atlantic. -/
def faoArea : Nat := 21

/-- Annex V(B): byte widths of a record for Art. 2(1)(a): country 4, year 2, FAO area 2,
    division 7, species 3, catch 8. -/
def recordAWidths : List Nat := [4, 2, 2, 7, 3, 8]

/-- Annex V(B): byte widths of a record for Art. 2(1)(b): country 4, year 2, month 2, FAO area 2,
    division 8, main species 3, gear 5, size class 2, average GT 6, average engine power 9,
    percentage effort estimated 2, unit 3, data 8. -/
def recordBWidths : List Nat := [4, 2, 2, 2, 8, 3, 5, 2, 6, 9, 2, 3, 8]

/-- Annex V(B): the records are 26 and 56 bytes long. -/
theorem record_lengths : recordAWidths.sum = 26 ∧ recordBWidths.sum = 56 := by decide

/-- Annex V(B), notes (b) to (d): the quantity field: unknown is `-2`, less than half a tonne is
    `-1`, otherwise the nearest tonne (0 for no catch). -/
def quantityCode : Option Nat → Int
  | none => -2
  | some kg => if kg = 0 then 0 else if kg < 500 then -1 else (nearestTonne kg : Int)

/-- Annex V(B): a known catch of at least half a tonne is coded as at least one tonne. -/
theorem quantityCode_pos (kg : Nat) (h : 500 ≤ kg) : 1 ≤ quantityCode (some kg) := by
  have : 1 ≤ nearestTonne kg := by unfold nearestTonne; omega
  simp only [quantityCode]
  repeat' split
  all_goals omega

/-- Art. 5: the Commission transmits to the NAFO Executive Secretary within 24 hours of receipt,
    whenever possible (hours from any fixed origin). -/
def nafoTransmissionTimely (receivedHour sentHour : Nat) (possible : Bool) : Bool :=
  !possible || decide (sentHour ≤ receivedHour + 24)

/-! ## Delegated acts (Art. 6) -/

/-- Art. 6(2): the delegation starts on 10 January 2014. -/
def delegationStart : Date := ⟨2014, 1, 10⟩

/-- Art. 6(2): end of the five-year period after `k` tacit extensions. -/
def delegationPeriodEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 6(2): the report is due nine months before the end of the period. -/
def delegationReportDue (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 9)

/-- Art. 6(2): Parliament or Council oppose the extension three months before the end. -/
def oppositionDue (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 3)

/-- Helper for Art. 6(2): adding more months gives a strictly larger key. -/
theorem addMonths_key_lt {d : Date} (hd : d.Valid) {a b : Nat} (h : a < b) :
    (d.addMonths a).key < (d.addMonths b).key := by
  have h5 := hd.2.2.2.2
  have h6 := daysInMonth_le d.year d.month
  simp only [Date.addMonths, Date.key]
  omega

/-- Helper for Art. 6(2): adding more months gives a strictly later date. -/
theorem addMonths_lt_of_lt {d : Date} (hd : d.Valid) {a b : Nat} (h : a < b) :
    d.addMonths a < d.addMonths b :=
  Date.toDays_lt_of_key_lt (Date.addMonths_valid hd a) (Date.addMonths_valid hd b)
    (addMonths_key_lt hd h)

/-- Art. 6(2): report, then deadline for opposition, then end of the period. -/
theorem delegation_order (k : Nat) :
    delegationReportDue k < oppositionDue k ∧ oppositionDue k < delegationPeriodEnd k := by
  have hv : delegationStart.Valid := by decide
  exact ⟨addMonths_lt_of_lt hv (by omega), addMonths_lt_of_lt hv (by omega)⟩

/-- Art. 6(2): the first period ends on 10 January 2019. -/
theorem first_period : delegationPeriodEnd 0 = ⟨2019, 1, 10⟩ ∧
    delegationReportDue 0 = ⟨2018, 4, 10⟩ ∧ oppositionDue 0 = ⟨2018, 10, 10⟩ := by decide

/-- Art. 6(3): date on which a revocation takes effect: the day following publication, or a later
    date specified in the decision. -/
def revocationEffective (published : Date) (specified : Option Date) : Date :=
  match specified with
  | some d => if published.addDays 1 ≤ d then d else published.addDays 1
  | none => published.addDays 1

/-- Art. 6(3): a revocation never takes effect on or before its publication. -/
theorem revocation_after_publication (p : Date) (s : Option Date) :
    p < revocationEffective p s := by
  have h1 : p.toDays < (p.addDays 1).toDays := by
    simp only [Date.addDays, (Date.ofDays_spec _).2]; omega
  show p.toDays < (revocationEffective p s).toDays
  cases s with
  | none => exact h1
  | some d =>
    simp only [revocationEffective]
    split
    · next hle => exact Nat.lt_of_lt_of_le h1 hle
    · exact h1

/-- Art. 6(5): day number on which the objection period ends: two months from notification,
    extended by two months at the initiative of Parliament or Council (Regulation 1182/71). -/
def objectionEnd (hol : List Date) (notified : Date) (extended : Bool) : Nat :=
  Reg1182_71.periodEnd hol notified (.months (if extended then 4 else 2))

/-- Helper for Art. 6(5): adding at least one month moves the key forward. -/
theorem key_lt_addMonths {d : Date} (hd : d.Valid) {n : Nat} (hn : 1 ≤ n) :
    d.key < (d.addMonths n).key := by
  obtain ⟨_, h2, h3, _, h5⟩ := hd
  have h6 := daysInMonth_le d.year d.month
  simp only [Date.addMonths, Date.key]
  omega

/-- Art. 6(5): the objection period ends after the notification. -/
theorem objection_after_notification (hol : List Date) {n : Date} (hn : n.Valid) (e : Bool) :
    n.toDays < objectionEnd hol n e := by
  have hm : 1 ≤ (if e then 4 else 2) := by split <;> omega
  have h1 := Date.toDays_lt_of_key_lt hn (Date.addMonths_valid hn _) (key_lt_addMonths hn hm)
  have h2 := Reg1182_71.lastDay_le_periodEnd hol n (.months (if e then 4 else 2))
  simp only [Reg1182_71.Period.lastDay] at h2
  unfold objectionEnd
  omega

/-- Art. 6(5): a delegated act enters into force only if no objection was expressed and the
    period expired or both institutions said they will not object. -/
def delegatedActInForce (objection periodExpired bothWaived : Bool) : Bool :=
  !objection && (periodExpired || bothWaived)

/-- Art. 6(5): an objection always blocks the delegated act. -/
theorem objection_blocks (e w : Bool) : delegatedActInForce true e w = false := by
  simp [delegatedActInForce]

/-! ## Methodological report, repeal and entry into force (Arts. 7 to 9) -/

/-- Art. 7(1): the detailed methodological report was due by 28 July 1994. -/
def methodReportDue : Date := ⟨1994, 7, 28⟩

/-- Art. 7(2): day number by which modifications of the report information are notified: three
    months after their introduction (Regulation 1182/71). -/
def modificationNoticeDue (hol : List Date) (introduced : Date) : Nat :=
  Reg1182_71.periodEnd hol introduced (.months 3)

/-- Art. 7(2): the notification deadline is never before the end of the three months. -/
theorem modificationNotice_after (hol : List Date) (d : Date) :
    (d.addMonths 3).toDays ≤ modificationNoticeDue hol d :=
  Reg1182_71.lastDay_le_periodEnd hol d (.months 3)

/-- Art. 7(3): the Commission examines the methodological reports and data with the Member
    States once a year; `true` if a review was held in the year. -/
def annualReviewHeld (reviewYears : List Nat) (y : Nat) : Bool := reviewYears.contains y

/-- Art. 8 and Annex VIII: provisions of the repealed Regulation (EEC) No 2018/93. -/
inductive OldProvision where
  | art1 | art2 | art3 | art4 | art5 | art6_1_2 | art6_3 | art7_1 | art7_2 | art7_3 | art7_4
  | art8 | art9 | annexI | annexII | annexIII | annexIV | annexV
  deriving DecidableEq, Repr

/-- Art. 8(2) and Annex VIII: the corresponding provision of this Regulation, if any. -/
def correlation : OldProvision → Option String
  | .art1 => some "Article 1" | .art2 => some "Article 2" | .art3 => some "Article 3"
  | .art4 => some "Article 4" | .art5 => some "Article 5"
  | .art6_1_2 => some "Article 6(1) and (2)" | .art6_3 => none
  | .art7_1 => some "Article 7(1)" | .art7_2 => some "Article 7(2)" | .art7_3 => none
  | .art7_4 => some "Article 7(3)" | .art8 => none | .art9 => some "Article 9"
  | .annexI => some "Annex I" | .annexII => some "Annex II" | .annexIII => some "Annex III"
  | .annexIV => some "Annex IV" | .annexV => some "Annex V"

/-- Art. 9: publication in the Official Journal, 31 March 2009. -/
def published : Date := ⟨2009, 3, 31⟩

/-- Art. 9: entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published none

/-- Art. 9: the Regulation entered into force on 20 April 2009. -/
theorem inForce_eq : inForce = ⟨2009, 4, 20⟩ := by decide

/-! ## Delegation completed: acts in force and simultaneous notification -/

/-- The last sentence of the revocation paragraph: revocation does not affect the validity of
    delegated acts already in force. An act is valid after a revocation if it entered into force
    before the revocation took effect. -/
def actSurvivesRevocation (actInForce revocationEffectiveOn : Date) : Bool :=
  decide (actInForce < revocationEffectiveOn)

theorem earlier_act_survives :
    actSurvivesRevocation ⟨2020, 1, 1⟩ ⟨2021, 1, 1⟩ = true := by decide

/-- Notification of a delegated act is made to Parliament and Council simultaneously; the
    objection period then runs from that common date. -/
def notificationSimultaneous (toParliament toCouncil : Date) : Bool := toParliament == toCouncil

/-! ## Confidentiality, NAFO transmission and annual examination (Arts. 1, 5 and 7) -/

/-- Art. 1, first subparagraph: data are submitted with due regard to the rules on statistical
    confidentiality (Regulation 1588/90, now Chapter V of Regulation 223/2009): confidential data
    are flagged as such when transmitted. -/
def submissionInOrder (containsConfidential flagged : Bool) : Bool := !containsConfidential || flagged

/-- Art. 5: the Commission transmits to NAFO within 24 hours of receipt "whenever possible":
    where possible the deadline is 24 hours, otherwise none is fixed (`none`). -/
def nafoDeadlineHours (possible : Bool) : Option Nat := if possible then some 24 else none

/-- Art. 7(3): the annual examination with Member States covers the methodological reports,
    data availability, data reliability and other relevant issues. -/
inductive ExaminationTopic where
  | methodologicalReports | dataAvailability | dataReliability | otherIssues
  deriving DecidableEq, Repr

/-- Art. 7(3): examinations held once a year: one per year. -/
def examinationsDue (years : Nat) : Nat := years

end EuLaw.Fisheries.CatchStatisticsNWA
