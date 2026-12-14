import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 216/2009: nominal catch statistics for areas other than the North Atlantic

Regulation (EC) No 216/2009 of the European Parliament and of the Council of 11 March 2009 on the
submission of nominal catch statistics by Member States fishing in certain areas other than those
of the North Atlantic (recast) (OJ L 87, 31.3.2009, p. 1), ELI
<http://data.europa.eu/eli/reg/2009/216/oj>.

Source: consolidated version 02009R0216-20140110 (10 January 2014), retrieved from CELLAR on
11 December 2026. It includes the two amending acts recorded by CELLAR:
* M1, Council Regulation (EU) No 517/2013 (OJ L 158, 10.6.2013, p. 1): adds the line "Croatia
  HRV" to the country codes of Annex VI.
* M2, Regulation (EU) No 1350/2013 (OJ L 351, 21.12.2013, p. 1): Art. 2(5) and the block of
  Arts. 5 and 6 carry its marker; Art. 5 is the delegated-act procedure.
No later amending act is recorded. Pending proposals were not checked against their text; none
is modelled. CELLAR links no judgment of the Court of Justice to the act; none is relied on.

Units: weights in kilograms, submitted figures in tonnes; percentages compared exactly by cross
multiplication; conversion factors in basis points (10 000 = factor 1).

## Checked figures and rules

* Art. 1: each Member State submits data on the nominal catches of vessels registered in or
  flying its flag fishing in certain areas other than the North Atlantic. Nominal catches include
  all fishery products landed or transhipped at sea in whatever form, and exclude quantities
  discarded at sea, consumed on board or used as bait on board; they are recorded as the live
  weight equivalent of the landings or transhipments, to the nearest tonne.
* Art. 2(1): nominal catches in each major fishing area and subdivision of Annex I, for the
  species of Annex IV. Annex I lists five FAO major fishing areas: 34 (eastern central Atlantic,
  12 subdivisions), 37 (Mediterranean and Black Sea, 10), 41 (south-west Atlantic, 11), 47
  (south-east Atlantic, 11) and 51 (western Indian Ocean, 9): 53 subdivisions in all. Annex IV
  lists, per area, 184 (area 34), 188 (37), 164 (41), 283 (47) and 167 (51) species items.
* Art. 2(2): the data for each calendar year are submitted within six months of the end of the
  year.
* Art. 2(3): where no vessel fished in a major area in the year, the Member State informs the
  Commission; otherwise only species/subdivision combinations with recorded catches are required.
* Art. 2(4): species of minor importance may be aggregated in one item if its weight does not
  exceed 5 % of the total annual catch in that major area.
* Art. 2(5) (M2): delegated acts may amend Annexes I to IV (lists of areas, subdivisions and
  species), only where necessary for economic and technical developments and without imposing a
  significant additional burden; the Commission justifies them.
* Art. 3: sampling techniques are allowed, unless CFP provisions dictate otherwise, for the parts
  of the fleet where complete coverage would involve excessive administrative procedures; the
  sampling details and the proportion of data so derived go in the Art. 6(1) report.
* Art. 4: submission on magnetic medium in the Annex V format; or in the Annex VI format; or, with
  the prior approval of the Commission, in another form or on another medium.
* Art. 5 (M2): delegation for five years from 10 January 2014; report not later than nine months
  before the end of the period; tacit extension for identical periods unless the European
  Parliament or the Council opposes it not later than three months before the end of each
  period; revocation takes effect on the day following publication or on a later date specified;
  objection period of two months from notification, extended by two months at the initiative of
  either institution; earlier entry into force if both inform the Commission they will not object.
* Art. 6(1): detailed methodological report by 14 November 1996; Art. 6(2): changes notified
  within three months of their occurrence; Art. 6(3): annual examination with Member States.
* Art. 7: Regulation (EC) No 2597/95 is repealed; references to it are read in accordance with
  the correlation table in Annex VIII.
* Art. 8: entry into force on the 20th day following publication (31 March 2009), so 20 April
  2009.
* Annex V: fixed record of 26 bytes: country 1 to 4, year 5 to 6, major area 7 to 8, division 9
  to 15, species 16 to 18, catch 19 to 26 (right justified; all other fields left justified);
  less than half a unit is `-1`, unknown quantities `-2`.
* Annex VI: variable length records with fields separated by a colon; less than half a unit is
  `-1`; 34 country codes (28 Member States at the time, with GBR sub-codes GBRA, GBRB and GBRC,
  plus ISL, NOR and TUR).

## Assumptions

* Art. 2(2): the event is 31 December of the reference year, so the last day is 30 June of the
  following year; Regulation 1182/71 applies (Art. 3(4): a period ending on a Saturday, Sunday or
  public holiday ends on the next working day). The same reading is used for Art. 6(2).
* Art. 1 and Annexes V and VI: rounding to the nearest tonne takes exactly half a tonne up, since
  only "less than half a unit" is coded `-1`.
* Art. 1: the live weight conversion factors are not set by this Regulation; they are an input.
* Art. 2(4): the 5 % limit applies to the aggregated item (all minor species together) against
  the total annual catch of the Member State in that major area.
* Annex VI has no code for unknown quantities; an unknown quantity cannot be submitted in that
  format.
* Art. 5(2): the five-year period runs to 9 January 2019 inclusive, and 10 January 2019 is the
  first day of the next period (likewise for each tacitly extended period); the report and
  opposition deadlines are counted back from 10 January.
* Annexes V and VI: a sub-area without divisions (34.2, 47.3) is written with the sub-area number
  alone in the division field ("2", "3"); the Annexes only give the example "3.3".
* Art. 1: the live weight of each lot is truncated to the kilogram before the lots are summed.
* Art. 5(5): the objection period is counted in calendar months from notification, as in the
  other delegated-act modules of this library.

Not modelled: the geographical descriptions of Annex II and the maps of Annex III; Annex IV is a
representative subset (membership is only asserted, never denied); Regulation 1588/90 and
Regulation 223/2009 referred to in Arts. 1 and 2(5). The last sentence of Art. 5(3) and Art. 5(4)
are modelled in the last section.
-/

namespace EuLaw.Fisheries.CatchStatisticsOther

open EuLaw.Time

/-! ## Annex I: major fishing areas and subdivisions -/

/-- Art. 2(1) and Annex I: the five FAO major fishing areas covered. -/
inductive MajorArea where
  /-- Eastern central Atlantic (major fishing area 34). -/
  | a34
  /-- Mediterranean and Black Sea (major fishing area 37). -/
  | a37
  /-- South-west Atlantic (major fishing area 41). -/
  | a41
  /-- South-east Atlantic (major fishing area 47). -/
  | a47
  /-- Western Indian Ocean (major fishing area 51). -/
  | a51
  deriving DecidableEq, Repr

/-- Annex I: FAO number of each major fishing area. -/
def MajorArea.fao : MajorArea → Nat
  | .a34 => 34
  | .a37 => 37
  | .a41 => 41
  | .a47 => 47
  | .a51 => 51

/-- Annex I: English name of each major fishing area. -/
def MajorArea.name : MajorArea → String
  | .a34 => "Eastern central Atlantic"
  | .a37 => "Mediterranean and Black Sea"
  | .a41 => "South-west Atlantic"
  | .a47 => "South-east Atlantic"
  | .a51 => "Western Indian Ocean"

/-- Art. 2(1): the major area with a given FAO number, if covered by Annex I. -/
def MajorArea.ofFao : Nat → Option MajorArea
  | 34 => some .a34
  | 37 => some .a37
  | 41 => some .a41
  | 47 => some .a47
  | 51 => some .a51
  | _ => none

/-- Annex I: the five major areas. -/
def allAreas : List MajorArea := [.a34, .a37, .a41, .a47, .a51]

/-- Annex I: every major area is listed. -/
theorem mem_allAreas (a : MajorArea) : a ∈ allAreas := by
  cases a <;> decide

/-- Annex I: FAO numbers identify the major areas. -/
theorem ofFao_fao (a : MajorArea) : MajorArea.ofFao a.fao = some a := by
  cases a <;> rfl

/-- Annex I: distinct areas have distinct FAO numbers. -/
theorem fao_injective {a b : MajorArea} (h : a.fao = b.fao) : a = b := by
  have := congrArg MajorArea.ofFao h
  rw [ofFao_fao, ofFao_fao] at this
  exact Option.some.inj this

/-- Art. 2(1) and Annex I: FAO numbers 21 and 27 are not Annex I areas. -/
theorem northAtlantic_outside : MajorArea.ofFao 21 = none ∧ MajorArea.ofFao 27 = none :=
  ⟨rfl, rfl⟩

/-- Annex I: code of a subdivision: major area, sub-area and, where there is one, division
    (34.1.1 is `⟨.a34, 1, some 1⟩`, 34.2 is `⟨.a34, 2, none⟩`). -/
structure Code where
  /-- Major fishing area. -/
  area : MajorArea
  /-- Sub-area number. -/
  sub : Nat
  /-- Division number within the sub-area, if any. -/
  div : Option Nat
  deriving DecidableEq, Repr

/-- Annex I: the 53 subdivisions for which data are to be submitted, with their names. -/
def annexI : List (Code × String) := [
  (⟨.a34, 1, some 1⟩, "Morocco coastal division"),
  (⟨.a34, 1, some 2⟩, "Canaries/Madeira insular division"),
  (⟨.a34, 1, some 3⟩, "Sahara coastal division"),
  (⟨.a34, 2, none⟩, "Northern oceanic sub-area"),
  (⟨.a34, 3, some 1⟩, "Cape Verde coastal division"),
  (⟨.a34, 3, some 2⟩, "Cape Verde insular division"),
  (⟨.a34, 3, some 3⟩, "Sherbro division"),
  (⟨.a34, 3, some 4⟩, "Western Gulf of Guinea division"),
  (⟨.a34, 3, some 5⟩, "Central Gulf of Guinea division"),
  (⟨.a34, 3, some 6⟩, "Southern Gulf of Guinea division"),
  (⟨.a34, 4, some 1⟩, "South-west Gulf of Guinea division"),
  (⟨.a34, 4, some 2⟩, "South-west oceanic division"),
  (⟨.a37, 1, some 1⟩, "Balearic division"),
  (⟨.a37, 1, some 2⟩, "Gulf of Lions division"),
  (⟨.a37, 1, some 3⟩, "Sardinia division"),
  (⟨.a37, 2, some 1⟩, "Adriatic division"),
  (⟨.a37, 2, some 2⟩, "Ionian division"),
  (⟨.a37, 3, some 1⟩, "Aegean division"),
  (⟨.a37, 3, some 2⟩, "Levant division"),
  (⟨.a37, 4, some 1⟩, "Marmara Sea division"),
  (⟨.a37, 4, some 2⟩, "Black Sea division"),
  (⟨.a37, 4, some 3⟩, "Azov Sea division"),
  (⟨.a41, 1, some 1⟩, "Amazon division"),
  (⟨.a41, 1, some 2⟩, "Natal division"),
  (⟨.a41, 1, some 3⟩, "Salvador division"),
  (⟨.a41, 1, some 4⟩, "Northern oceanic division"),
  (⟨.a41, 2, some 1⟩, "Santos division"),
  (⟨.a41, 2, some 2⟩, "Rio Grande division"),
  (⟨.a41, 2, some 3⟩, "Platense division"),
  (⟨.a41, 2, some 4⟩, "Central Oceanic division"),
  (⟨.a41, 3, some 1⟩, "Northern Patagonian division"),
  (⟨.a41, 3, some 2⟩, "Southern Patagonian division"),
  (⟨.a41, 3, some 3⟩, "Southern oceanic division"),
  (⟨.a47, 1, some 1⟩, "Cape Palmeirinhas division"),
  (⟨.a47, 1, some 2⟩, "Cape Salinas division"),
  (⟨.a47, 1, some 3⟩, "Cunene division"),
  (⟨.a47, 1, some 4⟩, "Cape Cross division"),
  (⟨.a47, 1, some 5⟩, "Orange River division"),
  (⟨.a47, 1, some 6⟩, "Cape of Good Hope division"),
  (⟨.a47, 2, some 1⟩, "Middle Agulhas division"),
  (⟨.a47, 2, some 2⟩, "Eastern Agulhas division"),
  (⟨.a47, 3, none⟩, "Southern oceanic sub-area"),
  (⟨.a47, 4, none⟩, "Tristan da Cunha sub-area"),
  (⟨.a47, 5, none⟩, "St Helena and Ascension sub-area"),
  (⟨.a51, 1, none⟩, "Red Sea sub-area"),
  (⟨.a51, 2, none⟩, "Gulf sub-area"),
  (⟨.a51, 3, none⟩, "Western Arabian Sea sub-area"),
  (⟨.a51, 4, none⟩, "Eastern Arabian Sea, Laccadive and Sri Lanka sub-area"),
  (⟨.a51, 5, none⟩, "Somalia, Kenya and Tanzania sub-area"),
  (⟨.a51, 6, none⟩, "Madagascar and Mozambique Channel sub-area"),
  (⟨.a51, 7, none⟩, "Oceanic sub-area"),
  (⟨.a51, 8, some 1⟩, "Marion-Edward division"),
  (⟨.a51, 8, some 2⟩, "Zambesi division")
]

/-- Annex I: the codes of the listed subdivisions. -/
def annexICodes : List Code := annexI.map (·.1)

/-- Art. 2(1): the subdivisions of Annex I in a given major area. -/
def subdivisionsOf (a : MajorArea) : List Code := annexICodes.filter (·.area == a)

/-- Art. 2(1): a subdivision is one for which data are to be submitted. -/
def listed (c : Code) : Bool := annexICodes.contains c

/-- Annex I: name of a listed subdivision. -/
def subdivisionName (c : Code) : Option String := (annexI.find? (·.1 == c)).map (·.2)

/-- Annex I: 53 subdivisions in all. -/
theorem annexI_length : annexI.length = 53 := by decide

/-- Annex I: 12, 10, 11, 11 and 9 subdivisions in areas 34, 37, 41, 47 and 51. -/
theorem subdivisions_counts :
    (subdivisionsOf .a34).length = 12 ∧ (subdivisionsOf .a37).length = 10 ∧
    (subdivisionsOf .a41).length = 11 ∧ (subdivisionsOf .a47).length = 11 ∧
    (subdivisionsOf .a51).length = 9 := by decide

/-- Annex I: no subdivision is listed twice. -/
theorem annexICodes_nodup : annexICodes.Nodup := by decide

/-- Annexes V and VI: the division field without the major area ("3.3" for 34.3.3, "2" for
    34.2). -/
def divisionField (c : Code) : String :=
  match c.div with
  | some d => s!"{c.sub}.{d}"
  | none => s!"{c.sub}"

/-- Annex I: the full code as written in the Annex ("34.3.3", "47.3"). -/
def Code.toString (c : Code) : String := s!"{c.area.fao}.{divisionField c}"

/-! ## Annex IV: species (representative subset) -/

/-- Annex IV: a species item: 3-alpha identifier, English name and scientific name. -/
structure SpeciesItem where
  /-- 3-alpha identifier. -/
  alpha3 : String
  /-- English name. -/
  english : String
  /-- Scientific name. -/
  scientific : String
  deriving DecidableEq, Repr

/-- Annex IV: number of species items listed for each major area. -/
def annexIVCount : MajorArea → Nat
  | .a34 => 184
  | .a37 => 188
  | .a41 => 164
  | .a47 => 283
  | .a51 => 167

/-- Annex IV: a representative subset of the species items of each major area, copied from the
    Annex. It is not exhaustive: absence from this list says nothing. -/
def annexIVSample : MajorArea → List SpeciesItem
  | .a34 => [
      ⟨"SOL", "Common sole", "Solea solea"⟩,
      ⟨"HKE", "European hake", "Merluccius merluccius"⟩,
      ⟨"HKM", "Senegalese hake", "Merluccius senegalensis"⟩,
      ⟨"SAA", "Round sardinella", "Sardinella aurita"⟩,
      ⟨"PIL", "European pilchard (sardine)", "Sardina pilchardus"⟩,
      ⟨"ANE", "European anchovy", "Engraulis encrasicolus"⟩,
      ⟨"BFT", "Northern bluefin tuna", "Thunnus thynnus"⟩,
      ⟨"ALB", "Albacore", "Thunnus alalunga"⟩,
      ⟨"YFT", "Yellowfin tuna", "Thunnus albacares"⟩,
      ⟨"BET", "Big-eye tuna", "Thunnus obesus"⟩,
      ⟨"SWO", "Swordfish", "Xiphias gladius"⟩,
      ⟨"MZZ", "Marine fishes n.e.i.", "Osteichthyes"⟩,
      ⟨"DPS", "Deepwater rose shrimp", "Parapenaeus longirostris"⟩,
      ⟨"CTC", "Common cuttlefish", "Sepia officinalis"⟩,
      ⟨"OCC", "Common octopus", "Octopus vulgaris"⟩]
  | .a37 => [
      ⟨"SOL", "Common sole", "Solea solea"⟩,
      ⟨"HKE", "European hake", "Merluccius merluccius"⟩,
      ⟨"MUR", "Red mullet", "Mullus surmuletus"⟩,
      ⟨"PIL", "European pilchard (= Sardine)", "Sardina pilchardus"⟩,
      ⟨"ANE", "European anchovy", "Engraulis encrasicolus"⟩,
      ⟨"SKJ", "Skipjack tuna", "Katsuwonus pelamis"⟩,
      ⟨"BFT", "Northern bluefin tuna", "Thunnus thynnus"⟩,
      ⟨"ALB", "Albacore", "Thunnus alalunga"⟩,
      ⟨"SWO", "Swordfishes", "Xiphias gladius"⟩,
      ⟨"MZZ", "Marine fishes n.e.i.", "Osteichthyes"⟩,
      ⟨"DPS", "Deepwater rose shrimp", "Parapenaeus longirostris"⟩,
      ⟨"CTC", "Common cuttlefish", "Sepia officinalis"⟩,
      ⟨"OCC", "Common octopus", "Octopus vulgaris"⟩]
  | .a41 => [
      ⟨"HKP", "Argentine hake", "Merluccius hubbsi"⟩,
      ⟨"HKN", "Patagonian hake", "Merluccius australis"⟩,
      ⟨"TOP", "Patagonian toothfish", "Dissostichus eleginoides"⟩,
      ⟨"SKJ", "Skipjack tuna", "Katsuwonus pelamis"⟩,
      ⟨"BFT", "Northern bluefin tuna", "Thunnus thynnus"⟩,
      ⟨"ALB", "Albacore", "Thunnus alalunga"⟩,
      ⟨"YFT", "Yellowfin tuna", "Thunnus albacares"⟩,
      ⟨"SWO", "Swordfish", "Xiphias gladius"⟩,
      ⟨"MZZ", "Marine fishes n.e.i.", "Osteichthyes"⟩,
      ⟨"SQA", "Argentine shortfin squid", "Illex argentinus"⟩]
  | .a47 => [
      ⟨"HKC", "Cape hakes", "Merluccius capensis, M. paradoxus"⟩,
      ⟨"SKJ", "Skipjack tuna", "Katsuwonus pelamis"⟩,
      ⟨"BFT", "Northern bluefin tuna", "Thunnus thynnus"⟩,
      ⟨"ALB", "Albacore", "Thunnus alalunga"⟩,
      ⟨"YFT", "Yellowfin tuna", "Thunnus albacares"⟩,
      ⟨"SWO", "Swordfish", "Xiphias gladius"⟩,
      ⟨"MZZ", "Marine fishes n.e.i.", "Osteichthyes"⟩,
      ⟨"DPS", "Deepwater rose shrimp", "Parapenaeus longirostris"⟩]
  | .a51 => [
      ⟨"SKJ", "Skipjack tuna", "Katsuwonus pelamis"⟩,
      ⟨"ALB", "Albacore", "Thunnus alalunga"⟩,
      ⟨"SBF", "Southern bluefin tuna", "Thunnus maccoyii"⟩,
      ⟨"YFT", "Yellowfin tuna", "Thunnus albacares"⟩,
      ⟨"BET", "Big-eye tuna", "Thunnus obesus"⟩,
      ⟨"SWO", "Swordfish", "Xiphias gladius"⟩,
      ⟨"MZZ", "Marine fishes n.e.i.", "Osteichthyes"⟩]

/-- Art. 2(1) and Annex IV: the identifier is listed for the area according to the sample
    (`true` is conclusive; `false` only means "not in the sample"). -/
def knownListed (a : MajorArea) (alpha3 : String) : Bool :=
  (annexIVSample a).any (·.alpha3 == alpha3)

/-- Annex IV: the sample never exceeds the full list of an area. -/
theorem sample_le_count (a : MajorArea) : (annexIVSample a).length ≤ annexIVCount a := by
  cases a <;> decide

/-- Annex IV: 986 species items over the five areas (an identifier listed for several areas is
    counted once per area). -/
theorem annexIV_total :
    allAreas.foldr (fun a acc => annexIVCount a + acc) 0 = 986 := by decide

/-! ## Art. 1: nominal catches, live weight and the nearest tonne -/

/-- Art. 1: a vessel, with the State in which it is registered and the State whose flag it flies
    (3-alpha codes as in Annex VI). -/
structure Vessel where
  /-- State of registration. -/
  registeredIn : String
  /-- Flag State. -/
  flag : String
  deriving DecidableEq, Repr

/-- Art. 1: the catches of the vessel are reported by the Member State `ms` if the vessel is
    registered in or flies the flag of that Member State. -/
def reportedBy (ms : String) (v : Vessel) : Bool := v.registeredIn == ms || v.flag == ms

/-- Art. 1 second paragraph: what happened to a quantity after capture. -/
inductive Disposition where
  /-- Landed, in whatever form. -/
  | landed
  /-- Transhipped at sea. -/
  | transhippedAtSea
  /-- Discarded at sea. -/
  | discardedAtSea
  /-- Consumed on board. -/
  | consumedOnBoard
  /-- Used as bait on board. -/
  | usedAsBait
  deriving DecidableEq, Repr

/-- Art. 1 second paragraph: only landings and transhipments at sea count in the nominal catch. -/
def Disposition.counts : Disposition → Bool
  | .landed | .transhippedAtSea => true
  | .discardedAtSea | .consumedOnBoard | .usedAsBait => false

/-- Art. 1: a quantity of fishery products of one species from one subdivision. -/
structure Lot where
  /-- Subdivision of Annex I where it was caught. -/
  code : Code
  /-- Annex IV 3-alpha identifier. -/
  species : String
  /-- Product weight in kilograms, in the form landed or transhipped. -/
  productKg : Nat
  /-- Conversion factor to live weight, in basis points (10 000 = whole fish); an input. -/
  conversionBp : Nat
  /-- What happened to the quantity. -/
  disposition : Disposition
  deriving Repr

/-- Art. 1: live weight equivalent of a lot, in kilograms. -/
def Lot.liveKg (l : Lot) : Nat := l.productKg * l.conversionBp / 10000

/-- Art. 1: live weight counted in the nominal catch (zero for excluded quantities). -/
def Lot.nominalKg (l : Lot) : Nat := if l.disposition.counts then l.liveKg else 0

/-- Art. 1: nominal catch of a list of lots, in kilograms of live weight. -/
def nominalKg (ls : List Lot) : Nat := ls.foldr (fun l acc => l.nominalKg + acc) 0

/-- Art. 1: nominal catch of one species in one subdivision. -/
def nominalKgFor (ls : List Lot) (c : Code) (sp : String) : Nat :=
  nominalKg (ls.filter (fun l => l.code == c && l.species == sp))

/-- Art. 1: nominal catch of all species in one major area. -/
def areaTotalKg (ls : List Lot) (a : MajorArea) : Nat :=
  nominalKg (ls.filter (·.code.area == a))

/-- Art. 1: discarded, consumed and bait quantities never add to the nominal catch. -/
theorem excluded_adds_nothing (l : Lot) (ls : List Lot) (h : l.disposition.counts = false) :
    nominalKg (l :: ls) = nominalKg ls := by
  simp [nominalKg, Lot.nominalKg, h]

/-- Art. 1: the nominal catch is monotone in the lots recorded. -/
theorem nominalKg_cons_ge (l : Lot) (ls : List Lot) : nominalKg ls ≤ nominalKg (l :: ls) := by
  simp only [nominalKg, List.foldr_cons]
  omega

/-- Art. 1: kilograms to the nearest tonne (exactly half a tonne rounds up; see Assumptions). -/
def toTonnes (kg : Nat) : Nat := (kg + 500) / 1000

/-- Art. 1: rounding is monotone. -/
theorem toTonnes_mono {a b : Nat} (h : a ≤ b) : toTonnes a ≤ toTonnes b := by
  unfold toTonnes
  exact Nat.div_le_div_right (by omega)

/-- Art. 1: the rounded figure is within half a tonne of the weight. -/
theorem toTonnes_close (kg : Nat) :
    toTonnes kg * 1000 ≤ kg + 500 ∧ kg < toTonnes kg * 1000 + 500 := by
  unfold toTonnes
  omega

/-! ## Annexes V and VI: catch field -/

/-- Annexes V and VI: value of the catch field. -/
inductive CatchValue where
  /-- A quantity in tonnes. -/
  | tonnes (n : Nat)
  /-- Less than half a unit (`-1`). -/
  | lessThanHalf
  /-- Unknown quantity (`-2`, Annex V only). -/
  | unknown
  deriving DecidableEq, Repr

/-- Annexes V(b), (c) and VI(a), (b): the catch field for a recorded weight in kilograms, or
    `none` for no catch (Art. 2(3): no record is required). -/
def catchValue (kg : Nat) : Option CatchValue :=
  if kg = 0 then none else if kg < 500 then some .lessThanHalf else some (.tonnes (toTonnes kg))

/-- Annex V(c), (d): the number written in the catch field. -/
def CatchValue.annexV : CatchValue → Int
  | .tonnes n => n
  | .lessThanHalf => -1
  | .unknown => -2

/-- Annex VI(b): the number written in the catch field; Annex VI has no code for unknown
    quantities (see Assumptions). -/
def CatchValue.annexVI : CatchValue → Option Int
  | .tonnes n => some n
  | .lessThanHalf => some (-1)
  | .unknown => none

/-- Annex V(c): a positive weight below half a tonne is never written as zero tonnes. -/
theorem small_catch_coded (kg : Nat) (h1 : 0 < kg) (h2 : kg < 500) :
    catchValue kg = some .lessThanHalf := by
  unfold catchValue
  simp [Nat.pos_iff_ne_zero.mp h1, h2]

/-- Annex V: from half a tonne on, the figure is at least one tonne. -/
theorem half_tonne_counts (kg : Nat) (h : 500 ≤ kg) :
    ∃ n, catchValue kg = some (.tonnes n) ∧ 1 ≤ n := by
  refine ⟨toTonnes kg, ?_, ?_⟩
  · unfold catchValue
    have h1 : kg ≠ 0 := by omega
    have h2 : ¬ kg < 500 := by omega
    simp [h1, h2]
  · unfold toTonnes
    omega

/-! ## Art. 2(2): submission deadline -/

/-- Art. 2(2): the event from which the six months run: 31 December of the reference year. -/
def yearEnd (y : Nat) : Date := ⟨y, 12, 31⟩

/-- Art. 2(2): the end of the reference year is a valid date. -/
theorem yearEnd_valid {y : Nat} (hy : 1 ≤ y) : (yearEnd y).Valid := by
  simp only [Date.Valid, yearEnd]
  refine ⟨hy, by decide, by decide, by decide, ?_⟩
  simp [daysInMonth]

/-- Art. 2(2): day number of the last day for submitting the data of year `y` (six months from
    the end of the year, under Art. 3 of Regulation 1182/71). -/
def submissionDeadline (hol : List Date) (y : Nat) : Nat :=
  Reg1182_71.periodEnd hol (yearEnd y) (.months 6)

/-- Art. 2(2): the same, as a date. -/
def submissionDeadlineDate (hol : List Date) (y : Nat) : Date :=
  Date.ofDays (submissionDeadline hol y)

/-- Art. 2(2): six months from 31 December is 30 June of the following year. -/
theorem sixMonths_is_june30 (y : Nat) : (yearEnd y).addMonths 6 = ⟨y + 1, 6, 30⟩ := by
  have h1 : (y * 12 + (12 - 1) + 6) / 12 = y + 1 := by omega
  have h2 : (y * 12 + (12 - 1) + 6) % 12 + 1 = 6 := by omega
  simp only [yearEnd, Date.addMonths, h1, h2]
  simp [daysInMonth]

/-- Art. 2(2): the deadline is never before 30 June of the following year. -/
theorem june30_le_deadline (hol : List Date) (y : Nat) :
    (⟨y + 1, 6, 30⟩ : Date).toDays ≤ submissionDeadline hol y := by
  have h := Reg1182_71.lastDay_le_periodEnd hol (yearEnd y) (.months 6)
  simp only [Reg1182_71.Period.lastDay, sixMonths_is_june30] at h
  exact h

/-- Art. 2(2): a later reference year never has an earlier deadline. -/
theorem deadline_mono (hol : List Date) {y y' : Nat} (hy : 1 ≤ y) (h : y ≤ y') :
    submissionDeadline hol y ≤ submissionDeadline hol y' := by
  have hv := yearEnd_valid hy
  have hv' := yearEnd_valid (Nat.le_trans hy h)
  have hle : yearEnd y ≤ yearEnd y' := by
    show (yearEnd y).toDays ≤ (yearEnd y').toDays
    apply Date.toDays_le_of_key_le hv hv'
    simp only [Date.key, yearEnd]
    omega
  exact Reg1182_71.periodEnd_mono hv hv' hle hol _

/-- Art. 2(2): data for year `y` submitted on day `d` are on time. -/
def submittedInTime (hol : List Date) (y : Nat) (d : Date) : Bool :=
  decide (d.toDays ≤ submissionDeadline hol y)

/-! ## Art. 2(3) and (4): content of the return for one major area -/

/-- Art. 2(3): the return of a Member State for one major area and one year. -/
inductive AreaReturn where
  /-- Notice that its vessels did not fish in the area. -/
  | noFishing
  /-- Data rows: subdivision, species identifier and catch value. -/
  | data (rows : List (Code × String × CatchValue))
  deriving Repr

/-- Art. 2(3): what is required: a notice if the vessels did not fish in the area, otherwise one
    row for each species/subdivision combination with a recorded catch, given as `(code, species,
    kilograms)`. -/
def requiredReturn (fished : Bool) (combos : List (Code × String × Nat)) : AreaReturn :=
  if fished then
    .data (combos.filterMap fun (c, sp, kg) => (catchValue kg).map fun v => (c, sp, v))
  else .noFishing

/-- Art. 2(3): a combination without recorded catch gives no row. -/
theorem zero_catch_no_row (c : Code) (sp : String) (rest : List (Code × String × Nat)) :
    requiredReturn true ((c, sp, 0) :: rest) = requiredReturn true rest := by
  simp [requiredReturn, catchValue]

/-- Art. 2(4): the item aggregating species of minor importance is allowed if its weight does not
    exceed 5 % of the total annual catch in the major area. -/
def minorAggregationAllowed (aggregatedKg areaTotalKg : Nat) : Bool :=
  decide (100 * aggregatedKg ≤ 5 * areaTotalKg)

/-- Art. 2(4): aggregating less weight remains allowed. -/
theorem aggregation_antitone {a b t : Nat} (h : a ≤ b) (hb : minorAggregationAllowed b t = true) :
    minorAggregationAllowed a t = true := by
  simp only [minorAggregationAllowed, decide_eq_true_eq] at *
  omega

/-- Art. 2(4): exactly 5 % is still allowed ("does not exceed"). -/
theorem aggregation_boundary (t : Nat) : minorAggregationAllowed (5 * t) (100 * t) = true := by
  simp only [minorAggregationAllowed, decide_eq_true_eq]
  omega

/-! ## Art. 2(5) and Art. 5: delegated acts -/

/-- Art. 2(5), Art. 4 and Art. 7: the Annexes of the Regulation. -/
inductive Annex where
  | i | ii | iii | iv | v | vi | vii | viii
  deriving DecidableEq, Repr

/-- Art. 2(5) first subparagraph: delegated acts may amend Annexes I to IV only. -/
def Annex.delegable : Annex → Bool
  | .i | .ii | .iii | .iv => true
  | _ => false

/-- Art. 2(5): a proposed delegated amendment. The second and third subparagraph conditions are
    inputs. -/
structure DelegatedAmendment where
  /-- Annex amended. -/
  annex : Annex
  /-- Necessary to take account of economic and technical developments. -/
  necessary : Bool
  /-- Does not impose a significant additional burden on Member States or respondents. -/
  noSignificantBurden : Bool
  /-- Duly justified, where appropriate with a cost-effectiveness analysis. -/
  justified : Bool
  deriving Repr

/-- Art. 2(5): the Commission may adopt the amendment. -/
def DelegatedAmendment.allowed (d : DelegatedAmendment) : Bool :=
  d.annex.delegable && d.necessary && d.noSignificantBurden && d.justified

/-- Art. 2(5) and Art. 4: the record formats of Annexes V and VI cannot be changed by delegated
    act. -/
theorem formats_not_delegable (d : DelegatedAmendment) (h : d.annex = .v ∨ d.annex = .vi) :
    d.allowed = false := by
  rcases h with h | h <;> simp [DelegatedAmendment.allowed, h, Annex.delegable]

/-- Art. 5(2): start of the delegation, 10 January 2014. -/
def delegationStart : Date := ⟨2014, 1, 10⟩

/-- Art. 5(2): the Commission's report on period `k` (0 for the first) is due nine months before
    its end. -/
def reportDue (k : Nat) : Date := delegationStart.addMonths (60 * k + 51)

/-- Art. 5(2): last day for the European Parliament or the Council to oppose the extension
    after period `k`: three months before its end. -/
def oppositionDeadline (k : Nat) : Date := (reportDue k).addMonths 6

/-- Art. 5(2): end of the five-year period `k`. -/
def delegationPeriodEnd (k : Nat) : Date := (oppositionDeadline k).addMonths 3

/-- Helper for Art. 5(2): the start date is valid. -/
theorem delegationStart_valid : delegationStart.Valid := by decide

/-- Art. 5(2): the report comes before the opposition deadline, which comes before the end of
    the period. -/
theorem delegation_order (k : Nat) :
    reportDue k ≤ oppositionDeadline k ∧ oppositionDeadline k ≤ delegationPeriodEnd k := by
  have h1 : (reportDue k).Valid := Date.addMonths_valid delegationStart_valid _
  have h2 : (oppositionDeadline k).Valid := Date.addMonths_valid h1 _
  exact ⟨Date.toDays_le_addMonths h1 6, Date.toDays_le_addMonths h2 3⟩

/-- Art. 5(2) and (3): the power is held on day `d`, given the period `k` after which an
    extension was opposed in time (if any) and the date a revocation takes effect (if any). -/
def powerHeld (d : Date) (opposedAfter : Option Nat) (revokedFrom : Option Date) : Bool :=
  decide (delegationStart ≤ d) &&
  (match opposedAfter with
    | none => true
    | some k => decide (d < delegationPeriodEnd k)) &&
  (match revokedFrom with
    | none => true
    | some r => decide (d < r))

/-- Art. 5(2): an opposition counts only if made not later than three months before the end of
    the period. -/
def oppositionInTime (k : Nat) (opposedOn : Date) : Bool :=
  decide (opposedOn ≤ oppositionDeadline k)

/-- Art. 5(3): a revocation takes effect the day following publication of the decision, or on a
    later date specified in it. -/
def revocationEffective (published : Date) (specified : Option Date) : Date :=
  match specified with
  | some s => if published.addDays 1 ≤ s then s else published.addDays 1
  | none => published.addDays 1

/-- Art. 5(3): a revocation never takes effect on the day of its publication. -/
theorem revocation_after_publication (p : Date) (s : Option Date) :
    p < revocationEffective p s := by
  have hp : p < p.addDays 1 := by
    show p.toDays < (Date.ofDays (p.toDays + 1)).toDays
    rw [(Date.ofDays_spec _).2]
    omega
  cases s with
  | none => exact hp
  | some s =>
    simp only [revocationEffective]
    by_cases h : p.addDays 1 ≤ s
    · simp only [h, ite_true]
      exact Nat.lt_of_lt_of_le hp h
    · simp only [h, ite_false]
      exact hp

/-- Art. 5(5): end of the objection period: two months from notification, extended by two
    months at the initiative of the European Parliament or the Council. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  if extended then (notified.addMonths 2).addMonths 2 else notified.addMonths 2

/-- Art. 5(5): the delegated act may enter into force on day `d`: no objection, and either the
    period has expired or both institutions have said they will not object. -/
def mayEnterIntoForce (notified : Date) (extended objected bothWaived : Bool) (d : Date) : Bool :=
  !objected && (bothWaived || decide (objectionPeriodEnd notified extended < d))

/-- Art. 5(5): an objection blocks entry into force. -/
theorem objection_blocks (n : Date) (e w : Bool) (d : Date) :
    mayEnterIntoForce n e true w d = false := by
  simp [mayEnterIntoForce]

/-- Art. 5(5): the extension never shortens the objection period. -/
theorem extension_later (n : Date) (hn : n.Valid) :
    objectionPeriodEnd n false ≤ objectionPeriodEnd n true :=
  Date.toDays_le_addMonths (Date.addMonths_valid hn 2) 2

/-! ## Art. 3: sampling -/

/-- Art. 3: sampling may be used for a part of the fleet, unless CFP provisions dictate
    otherwise, where complete coverage would involve excessive administrative procedures. -/
def samplingPermitted (cfpRequiresFullCoverage excessiveBurden : Bool) : Bool :=
  !cfpRequiresFullCoverage && excessiveBurden

/-- Art. 3 and Art. 6(1): the methodological report as far as sampling is concerned. -/
structure MethodReport where
  /-- Details of the sampling procedures are included. -/
  samplingDetails : Bool
  /-- Proportion of the total data derived by sampling, in basis points, if stated. -/
  sampledShareBp : Option Nat
  deriving Repr

/-- Art. 3 second sentence: a Member State using sampling includes the details and the proportion
    of data derived by it in its report. -/
def MethodReport.complete (usesSampling : Bool) (r : MethodReport) : Bool :=
  !usesSampling || (r.samplingDetails && r.sampledShareBp.isSome)

/-! ## Art. 4: format and medium -/

/-- Art. 4: form of submission. -/
inductive Format where
  /-- Magnetic medium in the Annex V format (first paragraph). -/
  | annexV
  /-- The Annex VI format (second paragraph). -/
  | annexVI
  /-- Another form or medium (third paragraph). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 4: the format is acceptable; another form or medium needs the Commission's prior
    approval. -/
def formatAllowed (f : Format) (priorApproval : Bool) : Bool :=
  match f with
  | .annexV | .annexVI => true
  | .other => priorApproval

/-- Annex VI(c): the country codes, including Croatia (added by Regulation 517/2013). -/
def annexVICountries : List (String × String) := [
  ("AUT", "Austria"), ("BEL", "Belgium"), ("BGR", "Bulgaria"), ("CYP", "Cyprus"),
  ("CZE", "Czech Republic"), ("DEU", "Germany"), ("DNK", "Denmark"), ("ESP", "Spain"),
  ("EST", "Estonia"), ("FIN", "Finland"), ("FRA", "France"), ("GBR", "United Kingdom"),
  ("GBRA", "England and Wales"), ("GBRB", "Scotland"), ("GBRC", "Northern Ireland"),
  ("GRC", "Greece"), ("HRV", "Croatia"), ("HUN", "Hungary"), ("IRL", "Ireland"),
  ("ISL", "Iceland"), ("ITA", "Italy"), ("LTU", "Lithuania"), ("LUX", "Luxembourg"),
  ("LVA", "Latvia"), ("MLT", "Malta"), ("NLD", "Netherlands"), ("NOR", "Norway"),
  ("POL", "Poland"), ("PRT", "Portugal"), ("ROU", "Romania"), ("SVK", "Slovakia"),
  ("SVN", "Slovenia"), ("SWE", "Sweden"), ("TUR", "Turkey")
]

/-- Annex VI(c): 34 country codes. -/
theorem annexVICountries_length : annexVICountries.length = 34 := by decide

/-- Helper for Annex V: pad on the right with blanks to width `w` (left justified). -/
def padRight (s : String) (w : Nat) : String := s.pushn ' ' (w - s.length)

/-- Helper for Annex V: pad on the left with blanks to width `w` (right justified). -/
def padLeft (s : String) (w : Nat) : String := ("".pushn ' ' (w - s.length)) ++ s

/-- Annex V: two-digit year ("93" for 1993, "05" for 2005). -/
def twoDigitYear (y : Nat) : String :=
  let r := y % 100
  if r < 10 then s!"0{r}" else s!"{r}"

/-- Annex V: one fixed-length record (country 1 to 4, year 5 to 6, area 7 to 8, division 9 to 15,
    species 16 to 18, catch 19 to 26). -/
def recordV (country : String) (year : Nat) (c : Code) (species : String) (v : CatchValue) :
    String :=
  padRight country 4 ++ twoDigitYear year ++ padRight (toString c.area.fao) 2 ++
    padRight (divisionField c) 7 ++ padRight species 3 ++ padLeft (toString v.annexV) 8

/-- Annex VI: one variable-length record with colon separators, if the value can be coded. -/
def recordVI (country : String) (year : Nat) (c : Code) (species : String) (v : CatchValue) :
    Option String :=
  v.annexVI.map fun n =>
    ":".intercalate [country, toString year, toString c.area.fao, divisionField c, species,
      toString n]

/-! ## Art. 6: methodological report -/

/-- Art. 6(1): the detailed report was due by 14 November 1996. -/
def reportDeadline1996 : Date := ⟨1996, 11, 14⟩

/-- Art. 6(2): day number of the last day for informing the Commission of a change occurring on
    `change` (three months, under Regulation 1182/71). -/
def changeNoticeDeadline (hol : List Date) (change : Date) : Nat :=
  Reg1182_71.periodEnd hol change (.months 3)

/-- Art. 6(2): a later change never has an earlier deadline. -/
theorem changeNotice_mono (hol : List Date) {a b : Date} (ha : a.Valid) (hb : b.Valid)
    (h : a ≤ b) : changeNoticeDeadline hol a ≤ changeNoticeDeadline hol b :=
  Reg1182_71.periodEnd_mono ha hb h hol _

/-! ## Art. 7: repeal and correlation table (Annex VIII) -/

/-- Art. 7(2) and Annex VIII: provisions of Regulation (EC) No 2597/95 and their counterparts in
    this Regulation (`none` where there is none). The Art. 5 row refers to Art. 5 as it stood
    before Regulation 1350/2013. -/
def correlation : List (String × Option String) := [
  ("Article 1", some "Article 1"), ("Article 2", some "Article 2"),
  ("Article 3", some "Article 3"), ("Article 4, first paragraph", some "Article 4, first paragraph"),
  ("Article 4, second paragraph", some "Article 4, third paragraph"),
  ("Article 5(1) and (2)", some "Article 5(1) and (2)"), ("Article 5(3)", none),
  ("Article 6(1)", some "Article 6(1)"), ("Article 6(2)", some "Article 6(2)"),
  ("Article 6(3)", none), ("Article 6(4)", some "Article 6(3)"), ("Article 7", some "Article 8"),
  ("Annex 1", some "Annex I"), ("Annex 2", some "Annex II"), ("Annex 3", some "Annex III"),
  ("Annex 4", some "Annex IV"), ("Annex 5", some "Annex V")
]

/-- Art. 7(2): a reference to a provision of Regulation 2597/95 is read as a reference to its
    counterpart. -/
def readReference (old : String) : Option String :=
  (correlation.find? (·.1 == old)).bind (·.2)

/-! ## Art. 8: entry into force -/

/-- Art. 8: publication in the Official Journal, 31 March 2009. -/
def published : Date := ⟨2009, 3, 31⟩

/-- Art. 8: entry into force on the 20th day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 8: the Regulation entered into force on 20 April 2009. -/
theorem inForce_eq : inForce = ⟨2009, 4, 20⟩ := by decide

/-! ## Non-vacuity -/

/-- Non-vacuity: a Member State fishing in area 34 has a non-empty return, and a delegated
    amendment of Annex IV can be allowed. -/
theorem nonvacuous :
    (∃ rows, requiredReturn true [(⟨.a34, 1, some 1⟩, "OCC", 1200000)] = .data rows ∧
      rows.length = 1) ∧
    (∃ d : DelegatedAmendment, d.allowed = true) :=
  ⟨⟨_, rfl, rfl⟩, ⟨⟨.iv, true, true, true⟩, rfl⟩⟩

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

/-! ## Delegated amendments, sampling and annual examination completed (Arts. 2(5), 3 and 6) -/

/-- Art. 2(5): delegated acts may amend Annexes I to IV only where necessary for economic and
    technical developments, without a significant additional burden, and duly justified. -/
def annexAmendmentConditions (necessary noSignificantBurden justified : Bool) : Bool :=
  necessary && noSignificantBurden && justified

/-- Art. 3: the sampling details and the share of data derived go in the Art. 6(1) report. -/
def samplingReported (usesSampling detailsGiven shareGiven : Bool) : Bool :=
  !usesSampling || (detailsGiven && shareGiven)

/-- Art. 6(3): the topics of the annual examination with Member States. -/
inductive ExaminationTopic where
  | methodologicalReports | dataAvailability | dataReliability | otherIssues
  deriving DecidableEq, Repr

/-- Art. 6(1): the Commission summarises the national reports for discussion with Member
    States. -/
def summaryDrawnUp (reportsReceived : Nat) : Bool := reportsReceived > 0

end EuLaw.Fisheries.CatchStatisticsOther
