import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Fisheries.LandingObligation

/-!
# Regulation (EC) No 2347/2002: access to deep-sea stocks (largely repealed)

Council Regulation (EC) No 2347/2002 of 16 December 2002 establishing specific access
requirements and associated conditions applicable to fishing for deep-sea stocks (OJ L 351,
28.12.2002, p. 6), ELI <http://data.europa.eu/eli/reg/2002/2347/oj>.

Source: consolidated version 02002R2347-20150601 (1 June 2015), retrieved from CELLAR on
11 December 2026. It includes the two amending acts recorded by CELLAR: M1, Council Regulation
(EC) No 2269/2004 (OJ L 396, 31.12.2004, p. 1), and M2, Regulation (EU) 2015/812 (OJ L 133,
29.5.2015, p. 1), which inserted the definition of unintended catches (Art. 2(f)) and the third
subparagraph of Art. 3(1) on the landing obligation. CELLAR records no later amending act.
Pending proposals were not checked against their text; none is modelled. CELLAR links no
judgment of the Court of Justice to the act; none is relied on.

## Repeal

Regulation (EU) 2016/2336 (OJ L 354, 23.12.2016, p. 1), read in its original OJ text (CELLAR
records no act amending it), provides in Art. 20:
(1) Regulation 2347/2002 is repealed; (2) references to it are construed as references to
Regulation 2016/2336; (3) by way of derogation, Arts. 3, 7 and 9 of Regulation 2347/2002
continue to apply to Union fishing vessels carrying out fishing activities in the Regulatory
Area of NEAFC; (4) special fishing permits issued under Regulation 2347/2002 remain valid for a
maximum period of one year after 12 January 2017. Art. 21 of Regulation 2016/2336: entry into
force on the twentieth day following publication, that is 12 January 2017 (`repealInForce`).
Recital 11 of Regulation 2016/2336 explains the derogation: continuity of the permit, designated
port and information rules for NEAFC waters. CELLAR still lists all 12 articles of Regulation
2347/2002 as in force, presumably because of the derogation; its article list does not reflect
the partial repeal. Only Arts. 20 and 21 of Regulation 2016/2336 are modelled here; the
rest of that Regulation is a separate act.

Units: catches and landings in kilograms; engine power in kW; volume in gross tonnage; time in
minutes or hours as stated.

Reuse: deadlines use `EuLaw.Time.Reg1182_71.periodEndDate` (Regulation 1182/71); entry into
force uses `Institutions.OfficialJournal.entryIntoForce`; the landing obligation of Art. 3(1),
third subparagraph, is `Fisheries.LandingObligation` (Art. 15 of Regulation 1380/2013).

## Checked figures and rules

* Art. 1: Union fishing vessels fishing in ICES sub-areas I to XIV inclusive and Union waters of
  CECAF areas 34.1.1, 34.1.2, 34.1.3 and 34.2, leading to catches of Annex I species.
* Art. 2: (a) deep-sea species are the species of Annex I; (b) deep-sea fishing permit (special
  fishing permit under Art. 7 of Regulation 1627/94); (c) power in kW; (d) volume in gross
  tonnage; (e) kilowatt-fishing days are power times days with gear deployed; (f) unintended
  catches that must be landed and counted against quotas under Art. 15 of Regulation 1380/2013.
* Art. 3(1): a deep-sea fishing permit is required for catches and retention on board of more
  than 10 tonnes each calendar year of deep-sea species. Without a permit a vessel may not fish
  more than 100 kg of deep-sea species per sea trip; the excess is not retained, trans-shipped or
  landed; this does not apply to unintended catches under the landing obligation, which are
  landed and counted against quotas. Art. 3(2), (3): specific measures for seasonal or artisanal
  fisheries (procedural, not computed).
* Art. 4(1): aggregate power and volume of the vessels that landed more than 10 tonnes of any
  mixture of deep-sea species in any one of 1998, 1999 or 2000; catch records within thirty days
  of a written Commission request. Art. 4(2): permits only if the aggregate power (a) and/or the
  aggregate volume (b) of the permit fleet does not exceed the reference. Art. 4(3): reference
  years 2000, 2001 or 2002 for the Member States that acceded in 2004.
* Art. 5 and Annex III: logbook data for long-lines, fixed nets and towed gear.
* Art. 6: VMS failure: position reports every two hours (para. 1); no departure from port after
  the trip until the device works (para. 2); repeated non-compliance is a serious infringement
  (para. 3); para. 4 procedural.
* Art. 7: from 1 March 2003 no landing of more than 100 kg of any mixture of deep-sea species
  outside designated ports (para. 1, 2); port list within 60 days of entry into force and
  procedures within 30 days thereafter (para. 3).
* Art. 8: observers under a sampling plan (para. 1, 2), plan approved within six months after
  entry into force (para. 2); observer report within 20 days after the observation period, copy
  to the Commission within 30 days after a written request (para. 4(b)); five independence
  exclusions (para. 5).
* Art. 9: half-yearly information within three months of the end of the half year: catches and
  effort in kilowatt-fishing days by quarter, gear, species (with Annex II species) and ICES
  rectangle or CECAF subdivision.
* Art. 10: Commission report before 30 June 2005 (spent).
* Art. 11: committee; the period of Art. 4(3) of Decision 1999/468/EC is three months.
* Art. 12: entry into force on the seventh day following publication (4 January 2003);
  application from 1 January 2003.
* Annex I: 24 entries; Annex II: 22 entries; spellings as in the text (Apristuris spp., Molva
  dypterigia, Marcrourus berglax, Raja nidarosiensus, Chaecon (Geryon) affinis).

## Assumptions

* Art. 20(3) of Regulation 2016/2336 keeps Arts. 3, 7 and 9 only; the definitions of Art. 2 and
  Annexes I and II are read as surviving with them, since those articles cannot apply without
  them. Arts. 5 and 8 (logbook data and observer reports on which Art. 9 draws) do not survive.
* The NEAFC Regulatory Area is an input (`Venue.neafcRA`); its geography is not modelled.
* Art. 20(4): two readings (`PermitReading`): either every permit issued before 12 January 2017
  lapses at the latest on 12 January 2018, or the lapse concerns only permits used outside the
  NEAFC Regulatory Area, where Art. 3 no longer applies. A permit issued from 12 January 2017
  can only be one under the surviving Art. 3 for NEAFC. "One year after 12 January 2017" is
  read as up to and including 12 January 2018.
* Art. 3(1), first subparagraph: every retained catch of deep-sea species counts towards the 10
  tonnes, unintended catches included; for the 100 kg trip limit unintended catches under the
  landing obligation are left out (third subparagraph). The species is subject to the landing
  obligation in the non-Mediterranean area of `LandingObligation`.
* Art. 4(2) "and/or" is ambiguous: `CeilingReading` gives both readings (either ceiling
  respected, or both).
* Art. 6(3): "repeated" is read as at least two instances.
* Art. 7(3): the 30 days for the procedures run from the transmission of the list.
* Art. 12: applied as written from 1 January 2003 although the Regulation entered into force on
  4 January 2003.
-/

namespace EuLaw.Fisheries.DeepSea

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.OfficialJournal (entryIntoForce EntryIntoForceRule)

/-! ## Dates, Art. 12 and Art. 20 of Regulation 2016/2336 -/

/-- Art. 12: publication in the Official Journal (OJ L 351, 28.12.2002). -/
def published : Date := ⟨2002, 12, 28⟩

/-- Art. 12, first paragraph: entry into force on the seventh day following publication. -/
def inForce : Date := entryIntoForce published (some (.nthDayFollowing 7))

/-- Art. 12, second paragraph: application from 1 January 2003. -/
def applicationDate : Date := ⟨2003, 1, 1⟩

/-- Art. 12: entry into force on 4 January 2003. -/
theorem inForce_eq : inForce = ⟨2003, 1, 4⟩ := by decide

/-- Art. 12: the application date precedes entry into force by three days. -/
theorem applicationDate_lt_inForce : applicationDate < inForce := by decide

/-- Art. 21 of Regulation 2016/2336: publication on 23 December 2016 (OJ L 354). -/
def repealPublished : Date := ⟨2016, 12, 23⟩

/-- Art. 21 of Regulation 2016/2336: entry into force, hence the repeal of Art. 20(1), on the
    twentieth day following publication. -/
def repealInForce : Date := entryIntoForce repealPublished none

/-- Art. 21 of Regulation 2016/2336: the repeal takes effect on 12 January 2017, the date named
    in Art. 20(4). -/
theorem repealInForce_eq : repealInForce = ⟨2017, 1, 12⟩ := by decide

/-- Art. 20(4) of Regulation 2016/2336: last day of validity of permits issued under this
    Regulation, one year after 12 January 2017. -/
def permitValidityEnd : Date := repealInForce.addMonths 12

/-- Art. 20(4) of Regulation 2016/2336: permits lapse at the latest on 12 January 2018. -/
theorem permitValidityEnd_eq : permitValidityEnd = ⟨2018, 1, 12⟩ := by
  rw [permitValidityEnd, repealInForce_eq]; decide

/-! ## Scope, Art. 1 -/

/-- Art. 1: CECAF areas named in the scope. -/
inductive CecafArea where
  | a3411
  | a3412
  | a3413
  | a342
  | other
  deriving DecidableEq, Repr

/-- Art. 1: where the fishing takes place. ICES sub-areas are numbered 1 to 14 (I to XIV). -/
inductive FishingArea where
  | ices (subarea : Nat)
  | cecaf (area : CecafArea) (unionWaters : Bool)
  | elsewhere
  deriving DecidableEq, Repr

/-- Art. 1: ICES sub-areas I to XIV inclusive and Union waters of CECAF 34.1.1, 34.1.2, 34.1.3
    and 34.2. -/
def inScopeArea : FishingArea → Bool
  | .ices n => 1 ≤ n && n ≤ 14
  | .cecaf a u => u && a != .other
  | .elsewhere => false

/-- Art. 1 and Art. 20(3) of Regulation 2016/2336: the vessel and the waters of an activity. -/
structure Venue where
  /-- Art. 1: a Union fishing vessel. -/
  unionVessel : Bool
  /-- Art. 1: the fishing area. -/
  area : FishingArea
  /-- Art. 20(3) of Regulation 2016/2336: the activity is in the Regulatory Area of NEAFC. -/
  neafcRA : Bool
  deriving DecidableEq, Repr

/-- Art. 1: the activity is within the original scope (Union vessel, listed waters). -/
def Venue.art1 (v : Venue) : Bool := v.unionVessel && inScopeArea v.area

/-! ## Which articles apply, Art. 12 and Art. 20 of Regulation 2016/2336 -/

/-- Art. 20(3) of Regulation 2016/2336: the articles kept after the repeal. -/
def survivingArticles : List Nat := [3, 7, 9]

/-- Art. 12 and Art. 20(1), (3) of Regulation 2016/2336: article `art` of this Regulation applies
    on `d` to the activity `v`. Before the repeal: the Art. 1 scope, from 1 January 2003; after
    it: only Arts. 3, 7 and 9, for Union vessels in the NEAFC Regulatory Area. -/
def applies (art : Nat) (d : Date) (v : Venue) : Bool :=
  if d < applicationDate then false
  else if d < repealInForce then v.art1 && 1 ≤ art && art ≤ 12
  else v.unionVessel && v.neafcRA && survivingArticles.contains art

/-- Helper for Art. 20 of Regulation 2016/2336: the application date precedes the repeal. -/
theorem applicationDate_le_repeal : applicationDate ≤ repealInForce := by decide

/-- Art. 20(1), (3) of Regulation 2016/2336: after the repeal an article applies only if it is
    Art. 3, 7 or 9 and the activity is in the NEAFC Regulatory Area. -/
theorem after_repeal {art : Nat} {d : Date} {v : Venue} (hd : repealInForce ≤ d)
    (h : applies art d v = true) : art ∈ survivingArticles ∧ v.neafcRA = true := by
  have h0 : applicationDate.toDays ≤ repealInForce.toDays := applicationDate_le_repeal
  have hd' : repealInForce.toDays ≤ d.toDays := hd
  have h1 : ¬ d < repealInForce := fun h' => by
    have : d.toDays < repealInForce.toDays := h'
    omega
  have h2 : ¬ d < applicationDate := fun h' => by
    have : d.toDays < applicationDate.toDays := h'
    omega
  simp only [applies, h1, h2, ↓reduceIte] at h
  simp only [Bool.and_eq_true, List.contains_iff_mem] at h
  exact ⟨h.2, h.1.2⟩

/-- Art. 20(1) of Regulation 2016/2336: the observer rules (Art. 8) no longer apply anywhere. -/
theorem art8_lapsed (v : Venue) : applies 8 ⟨2026, 12, 11⟩ v = false := by
  cases h : applies 8 ⟨2026, 12, 11⟩ v
  · rfl
  · have := (after_repeal (by decide) h).1
    simp [survivingArticles] at this

/-- Art. 20(3) of Regulation 2016/2336: non-vacuity: the designated ports rule (Art. 7) still
    applies to a Union vessel in the NEAFC Regulatory Area. -/
theorem art7_survives_in_neafc :
    applies 7 ⟨2026, 12, 11⟩ ⟨true, .ices 12, true⟩ = true := by decide

/-! ## Species, Art. 2(a) and Annexes I and II -/

/-- Annex I: list of deep-sea species (24 entries). -/
inductive AnnexI where
  | aphanopusCarbo | apristurisSpp | argentinaSilus | beryxSpp
  | centrophorusGranulosus | centrophorusSquamosus | centroscylliumFabricii
  | centroscymnusCoelolepis | coryphaenoidesRupestris | dalatiasLicha | deaniaCalceus
  | etmopterusPrinceps | etmopterusSpinax | galeusMelastomus | galeusMurinus
  | hoplostethusAtlanticus | molvaDypterigia | phycisBlennoides | centroscymnusCrepidater
  | scymnodonRingens | hexanchusGriseus | chlamydoselachusAnguineus | oxynotusParadoxus
  | somniosusMicrocephalus
  deriving DecidableEq, Repr

/-- Annex I: every entry, in the order of the Annex. -/
def AnnexI.all : List AnnexI :=
  [.aphanopusCarbo, .apristurisSpp, .argentinaSilus, .beryxSpp, .centrophorusGranulosus,
   .centrophorusSquamosus, .centroscylliumFabricii, .centroscymnusCoelolepis,
   .coryphaenoidesRupestris, .dalatiasLicha, .deaniaCalceus, .etmopterusPrinceps,
   .etmopterusSpinax, .galeusMelastomus, .galeusMurinus, .hoplostethusAtlanticus,
   .molvaDypterigia, .phycisBlennoides, .centroscymnusCrepidater, .scymnodonRingens,
   .hexanchusGriseus, .chlamydoselachusAnguineus, .oxynotusParadoxus, .somniosusMicrocephalus]

/-- Annex I: scientific names, spelled as in the text. -/
def AnnexI.scientificName : AnnexI → String
  | .aphanopusCarbo => "Aphanopus carbo"
  | .apristurisSpp => "Apristuris spp."
  | .argentinaSilus => "Argentina silus"
  | .beryxSpp => "Beryx spp."
  | .centrophorusGranulosus => "Centrophorus granulosus"
  | .centrophorusSquamosus => "Centrophorus squamosus"
  | .centroscylliumFabricii => "Centroscyllium fabricii"
  | .centroscymnusCoelolepis => "Centroscymnus coelolepis"
  | .coryphaenoidesRupestris => "Coryphaenoides rupestris"
  | .dalatiasLicha => "Dalatias licha"
  | .deaniaCalceus => "Deania calceus"
  | .etmopterusPrinceps => "Etmopterus princeps"
  | .etmopterusSpinax => "Etmopterus spinax"
  | .galeusMelastomus => "Galeus melastomus"
  | .galeusMurinus => "Galeus murinus"
  | .hoplostethusAtlanticus => "Hoplostethus atlanticus"
  | .molvaDypterigia => "Molva dypterigia"
  | .phycisBlennoides => "Phycis blennoides"
  | .centroscymnusCrepidater => "Centroscymnus crepidater"
  | .scymnodonRingens => "Scymnodon ringens"
  | .hexanchusGriseus => "Hexanchus griseus"
  | .chlamydoselachusAnguineus => "Chlamydoselachus anguineus"
  | .oxynotusParadoxus => "Oxynotus paradoxus"
  | .somniosusMicrocephalus => "Somniosus microcephalus"

/-- Annex I has 24 entries. -/
theorem annexI_length : AnnexI.all.length = 24 := rfl

/-- Annex I: `AnnexI.all` lists every entry. -/
theorem annexI_complete (s : AnnexI) : s ∈ AnnexI.all := by
  cases s <;> decide

/-- Annex II: additional list of deep-sea species referred to in Art. 9 (22 entries). -/
inductive AnnexII where
  | pagellusBogaraveo | chimaeraMonstrosa | macrourusBerglax | moraMoro | antimoraRostrata
  | epigonusTelescopus | helicolenusDactylopterus | congerConger | lepidopusCaudatus
  | alepocephalusBairdii | lycodesEsmarkii | rajaHyperborea | sebastesViviparus
  | hoplostethusMediterraneus | trachyscorpiaCristulata | rajaNidarosiensis | chaeconAffinis
  | rajaFyllae | hydrolagusMirabilis | rhinochimaeraAtlantica | alepocephalusRostratus
  | polyprionAmericanus
  deriving DecidableEq, Repr

/-- Annex II: every entry, in the order of the Annex. -/
def AnnexII.all : List AnnexII :=
  [.pagellusBogaraveo, .chimaeraMonstrosa, .macrourusBerglax, .moraMoro, .antimoraRostrata,
   .epigonusTelescopus, .helicolenusDactylopterus, .congerConger, .lepidopusCaudatus,
   .alepocephalusBairdii, .lycodesEsmarkii, .rajaHyperborea, .sebastesViviparus,
   .hoplostethusMediterraneus, .trachyscorpiaCristulata, .rajaNidarosiensis, .chaeconAffinis,
   .rajaFyllae, .hydrolagusMirabilis, .rhinochimaeraAtlantica, .alepocephalusRostratus,
   .polyprionAmericanus]

/-- Annex II: scientific names, spelled as in the text. -/
def AnnexII.scientificName : AnnexII → String
  | .pagellusBogaraveo => "Pagellus bogaraveo"
  | .chimaeraMonstrosa => "Chimaera monstrosa"
  | .macrourusBerglax => "Marcrourus berglax"
  | .moraMoro => "Mora moro"
  | .antimoraRostrata => "Antimora rostrata"
  | .epigonusTelescopus => "Epigonus telescopus"
  | .helicolenusDactylopterus => "Helicolenus dactylopterus"
  | .congerConger => "Conger conger"
  | .lepidopusCaudatus => "Lepidopus caudatus"
  | .alepocephalusBairdii => "Alepocephalus bairdii"
  | .lycodesEsmarkii => "Lycodes esmarkii"
  | .rajaHyperborea => "Raja hyperborea"
  | .sebastesViviparus => "Sebastes viviparus"
  | .hoplostethusMediterraneus => "Hoplostethus mediterraneus"
  | .trachyscorpiaCristulata => "Trachyscorpia cristulata"
  | .rajaNidarosiensis => "Raja nidarosiensus"
  | .chaeconAffinis => "Chaecon (Geryon) affinis"
  | .rajaFyllae => "Raja fyllae"
  | .hydrolagusMirabilis => "Hydrolagus mirabilis"
  | .rhinochimaeraAtlantica => "Rhinochimaera atlantica"
  | .alepocephalusRostratus => "Alepocephalus rostratus"
  | .polyprionAmericanus => "Polyprion americanus"

/-- Annex II has 22 entries. -/
theorem annexII_length : AnnexII.all.length = 22 := rfl

/-- Annex II: `AnnexII.all` lists every entry. -/
theorem annexII_complete (s : AnnexII) : s ∈ AnnexII.all := by
  cases s <;> decide

/-- Art. 2(a) and Annexes I and II: a species caught. -/
inductive Species where
  | annexI (s : AnnexI)
  | annexII (s : AnnexII)
  | other
  deriving DecidableEq, Repr

/-- Art. 2(a): deep-sea species are those of Annex I only. -/
def Species.isDeepSea : Species → Bool
  | .annexI _ => true
  | _ => false

/-- Art. 9: species on which information is communicated (Annex I and Annex II). -/
def Species.reportable : Species → Bool
  | .other => false
  | _ => true

/-- Art. 2(a): an Annex II species is not a deep-sea species. -/
theorem annexII_not_deepSea (s : AnnexII) : (Species.annexII s).isDeepSea = false := rfl

/-- Art. 2(a) and Art. 9: every deep-sea species is reportable. -/
theorem deepSea_reportable (s : Species) (h : s.isDeepSea = true) : s.reportable = true := by
  cases s <;> simp_all [Species.isDeepSea, Species.reportable]

/-! ## Units, Art. 2(c) to (e) -/

/-- Art. 2(e): kilowatt-fishing days, the power (Art. 2(c)) times the days with gear in the
    water. -/
def kwFishingDays (kw days : Nat) : Nat := kw * days

/-- Art. 2(e): kilowatt-fishing days grow with the days fished. -/
theorem kwFishingDays_mono (kw : Nat) {a b : Nat} (h : a ≤ b) :
    kwFishingDays kw a ≤ kwFishingDays kw b := Nat.mul_le_mul_left kw h

/-! ## Deep-sea fishing permit, Art. 3 -/

/-- Art. 3(1), first subparagraph: 10 tonnes, in kilograms. -/
def annualThresholdKg : Nat := 10000

/-- Art. 3(1), second subparagraph, and Art. 7(1): 100 kg. -/
def tripLimitKg : Nat := 100

/-- Art. 3(1), first subparagraph: a permit is required for catches and retention on board of
    more than 10 tonnes of deep-sea species in a calendar year. -/
def permitRequired (annualRetainedKg : Nat) : Bool := annualRetainedKg > annualThresholdKg

/-- Art. 3(1): exactly 10 tonnes do not require a permit. -/
theorem permit_not_required_at_threshold : permitRequired 10000 = false := by decide

/-- Art. 3(1): the permit requirement is monotone in the annual catch. -/
theorem permitRequired_mono {a b : Nat} (h : a ≤ b) (ha : permitRequired a = true) :
    permitRequired b = true := by
  simp only [permitRequired, annualThresholdKg, decide_eq_true_eq, gt_iff_lt] at *
  omega

/-- Art. 3(1) and Art. 2(f): one catch on a sea trip. -/
structure Catch where
  /-- The species. -/
  species : Species
  /-- Live weight retained, in kilograms. -/
  kg : Nat
  /-- Art. 2(f): an incidental catch. -/
  incidental : Bool
  /-- Art. 15(1) of Regulation 1380/2013: the regulatory status of the species. -/
  loStatus : LandingObligation.Species
  /-- Art. 15(4) of Regulation 1380/2013: an exemption from the landing obligation. -/
  exemption : Option LandingObligation.Exemption
  deriving Repr

/-- Art. 2(f) and Art. 3(1), third subparagraph: an unintended catch of a deep-sea species that
    must be landed under Art. 15 of Regulation 1380/2013. -/
def Catch.unintendedUnderLO (c : Catch) : Bool :=
  c.species.isDeepSea && c.incidental &&
    !LandingObligation.mayDiscard .other c.loStatus c.exemption false

/-- Art. 3(1), second subparagraph: the catch counts towards the 100 kg trip limit. -/
def Catch.countsForTripLimit (c : Catch) : Bool :=
  c.species.isDeepSea && !c.unintendedUnderLO

/-- Art. 3(1), second subparagraph: kilograms of deep-sea species counting towards the trip
    limit. -/
def limitedKg : List Catch → Nat
  | [] => 0
  | c :: cs => (if c.countsForTripLimit then c.kg else 0) + limitedKg cs

/-- Art. 3(1), third subparagraph: kilograms of unintended deep-sea catches to be landed and
    counted against quotas. -/
def obligedKg : List Catch → Nat
  | [] => 0
  | c :: cs => (if c.unintendedUnderLO then c.kg else 0) + obligedKg cs

/-- Art. 3(1), first subparagraph: all deep-sea species retained on the trip, the measure that
    counts towards the annual 10 tonnes. -/
def deepSeaKg : List Catch → Nat
  | [] => 0
  | c :: cs => (if c.species.isDeepSea then c.kg else 0) + deepSeaKg cs

/-- Art. 3(1): on any trip, deep-sea catches split into those under the trip limit and the
    unintended catches under the landing obligation. -/
theorem deepSeaKg_split (cs : List Catch) : deepSeaKg cs = limitedKg cs + obligedKg cs := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    simp only [deepSeaKg, limitedKg, obligedKg, Catch.countsForTripLimit,
      Catch.unintendedUnderLO]
    rw [ih]
    by_cases h1 : c.species.isDeepSea = true <;> by_cases h2 : c.incidental = true <;>
      by_cases h3 : LandingObligation.mayDiscard .other c.loStatus c.exemption false = true <;>
      simp_all <;> omega

/-- Art. 3(1), second subparagraph: a vessel without a permit may retain at most 100 kg of
    deep-sea species counting towards the limit, plus every unintended catch under the landing
    obligation (third subparagraph). -/
def retainableWithoutPermit (cs : List Catch) : Nat :=
  min (limitedKg cs) tripLimitKg + obligedKg cs

/-- Art. 3(1), second subparagraph: kilograms that may not be retained, trans-shipped or landed
    by a vessel without a permit. -/
def excessKg (cs : List Catch) : Nat := limitedKg cs - tripLimitKg

/-- Art. 3(1): what may be retained and the excess together make up the deep-sea catch. -/
theorem retainable_add_excess (cs : List Catch) :
    retainableWithoutPermit cs + excessKg cs = deepSeaKg cs := by
  rw [deepSeaKg_split]
  simp only [retainableWithoutPermit, excessKg, tripLimitKg]
  omega

/-- Art. 3(1), second subparagraph: a trip is lawful with a permit, or if the deep-sea catch
    counting towards the limit does not exceed 100 kg. -/
def tripLawful (hasPermit : Bool) (cs : List Catch) : Bool :=
  hasPermit || limitedKg cs ≤ tripLimitKg

/-- Art. 3(1): a lawful trip without a permit leaves no excess. -/
theorem lawful_no_excess (cs : List Catch) (h : tripLawful false cs = true) : excessKg cs = 0 := by
  simp only [tripLawful, Bool.false_or] at h
  have h' := of_decide_eq_true h
  simp only [excessKg]
  omega

/-- Art. 3(1): the trip limit and the annual threshold are separate: 101 lawful trips of 100 kg
    each exceed the 10 tonnes that require a permit. -/
theorem trips_can_cross_annual : permitRequired (101 * tripLimitKg) = true := by decide

/-- Art. 3(1) and Art. 20(3) of Regulation 2016/2336: the trip limit binds only where Art. 3
    applies. -/
def tripLawfulOn (d : Date) (v : Venue) (hasPermit : Bool) (cs : List Catch) : Bool :=
  !applies 3 d v || tripLawful hasPermit cs

/-! ## Effort restriction (capacity ceiling), Art. 4 -/

/-- Art. 4(1), (3): reference years, depending on accession in 2004. -/
def referenceYears (acceded2004 : Bool) : List Nat :=
  if acceded2004 then [2000, 2001, 2002] else [1998, 1999, 2000]

/-- Art. 4(1): a vessel of the Member State with its power, volume and landings. -/
structure FleetVessel where
  /-- Art. 2(c): power in kW. -/
  kw : Nat
  /-- Art. 2(d): volume in gross tonnage. -/
  gt : Nat
  /-- Landings of any mixture of deep-sea species, as (year, kilograms). -/
  landings : List (Nat × Nat)
  deriving DecidableEq, Repr

/-- Art. 4(1), (3): the vessel landed more than 10 tonnes in one of the reference years. -/
def FleetVessel.qualifies (acceded2004 : Bool) (v : FleetVessel) : Bool :=
  v.landings.any (fun p => (referenceYears acceded2004).contains p.1 && p.2 > annualThresholdKg)

/-- Art. 4(1): aggregate power of the qualifying vessels. -/
def aggregatePower (acceded2004 : Bool) : List FleetVessel → Nat
  | [] => 0
  | v :: vs => (if v.qualifies acceded2004 then v.kw else 0) + aggregatePower acceded2004 vs

/-- Art. 4(1): aggregate volume of the qualifying vessels. -/
def aggregateVolume (acceded2004 : Bool) : List FleetVessel → Nat
  | [] => 0
  | v :: vs => (if v.qualifies acceded2004 then v.gt else 0) + aggregateVolume acceded2004 vs

/-- Art. 4(1): a further vessel never lowers the aggregate power. -/
theorem aggregatePower_cons (acc : Bool) (v : FleetVessel) (vs : List FleetVessel) :
    aggregatePower acc vs ≤ aggregatePower acc (v :: vs) := by
  simp only [aggregatePower]
  omega

/-- Art. 4: power and volume of a fleet. -/
structure Capacity where
  /-- Art. 2(c): kW. -/
  kw : Nat
  /-- Art. 2(d): gross tonnage. -/
  gt : Nat
  deriving DecidableEq, Repr

/-- Art. 4(1): the reference ceiling of a Member State. -/
def ceiling (acceded2004 : Bool) (vs : List FleetVessel) : Capacity :=
  ⟨aggregatePower acceded2004 vs, aggregateVolume acceded2004 vs⟩

/-- Art. 4(2): readings of "and/or". -/
inductive CeilingReading where
  /-- Either the power or the volume ceiling is respected. -/
  | either
  /-- Both ceilings are respected. -/
  | both
  deriving DecidableEq, Repr

/-- Art. 4(2): the Member State may issue permits to a fleet of capacity `fleet`. -/
def mayIssuePermits (r : CeilingReading) (ref fleet : Capacity) : Bool :=
  match r with
  | .either => fleet.kw ≤ ref.kw || fleet.gt ≤ ref.gt
  | .both => fleet.kw ≤ ref.kw && fleet.gt ≤ ref.gt

/-- Art. 4(2): the strict reading implies the lenient one. -/
theorem both_implies_either (ref fleet : Capacity)
    (h : mayIssuePermits .both ref fleet = true) : mayIssuePermits .either ref fleet = true := by
  simp only [mayIssuePermits, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at *
  exact Or.inl h.1

/-- Art. 4(2): counterexample: a fleet within the power ceiling but above the volume ceiling
    passes only the lenient reading. -/
theorem either_not_both :
    mayIssuePermits .either ⟨1000, 500⟩ ⟨900, 600⟩ = true ∧
    mayIssuePermits .both ⟨1000, 500⟩ ⟨900, 600⟩ = false := by decide

/-- Art. 4(2): a smaller permit fleet stays within the ceiling. -/
theorem mayIssue_antitone (r : CeilingReading) (ref f g : Capacity) (hk : g.kw ≤ f.kw)
    (hg : g.gt ≤ f.gt) (h : mayIssuePermits r ref f = true) : mayIssuePermits r ref g = true := by
  cases r <;> simp only [mayIssuePermits, Bool.and_eq_true, Bool.or_eq_true,
    decide_eq_true_eq] at * <;> omega

/-- Art. 4(1), third subparagraph: catch records are due within thirty days of the written
    request (Regulation 1182/71). -/
def catchRecordsDeadline (hol : List Date) (request : Date) : Date :=
  periodEndDate hol request (.days 30)

/-! ## Logbook, Art. 5 and Annex III -/

/-- Annex III: gear categories. -/
inductive GearCategory where
  | longLine
  | fixedNet
  | towed
  deriving DecidableEq, Repr

/-- Annex III: items of information. -/
inductive Field where
  | averageHooks
  | timeInSeaPer24h
  | shotsPer24h
  | haulsPer24h
  | fishingDepth
  | meshSize
  | averageNetLength
  | averageNetHeight
  deriving DecidableEq, Repr

/-- Annex III, points 1 to 3: information to record for each gear category. -/
def annexIIIFields : GearCategory → List Field
  | .longLine => [.averageHooks, .timeInSeaPer24h, .shotsPer24h, .fishingDepth]
  | .fixedNet => [.meshSize, .averageNetLength, .averageNetHeight, .timeInSeaPer24h,
                  .haulsPer24h, .fishingDepth]
  | .towed => [.meshSize, .timeInSeaPer24h, .haulsPer24h, .fishingDepth]

/-- Art. 5: the master of a vessel holding a permit records every Annex III item. -/
def logbookCompliant (hasPermit : Bool) (g : GearCategory) (recorded : List Field) : Bool :=
  !hasPermit || (annexIIIFields g).all (fun f => recorded.contains f)

/-- Annex III: fishing depth is recorded for every gear. -/
theorem depth_always (g : GearCategory) : Field.fishingDepth ∈ annexIIIFields g := by
  cases g <;> decide

/-- Annex III: mesh size is not required for long-lines. -/
theorem no_mesh_for_longlines : Field.meshSize ∉ annexIIIFields .longLine := by decide

/-! ## Vessel monitoring system, Art. 6 -/

/-- Art. 6(1): position reports every two hours, in minutes. -/
def maxReportIntervalMinutes : Nat := 120

/-- Art. 6(1): the intervals between position reports during a failure are at most two hours. -/
def vmsReportsCompliant (intervals : List Nat) : Bool :=
  intervals.all (· ≤ maxReportIntervalMinutes)

/-- Art. 6(2): after a trip with a failure, the vessel may leave port only once the device
    functions. -/
def mayLeavePort (failedDuringTrip functioning : Bool) : Bool :=
  !failedDuringTrip || functioning

/-- Art. 6(3): repeated non-compliance (at least two instances) is a serious infringement. -/
def seriousInfringement (instances : Nat) : Bool := instances ≥ 2

/-! ## Designated ports, Art. 7 -/

/-- Art. 7(1): the landing rule applies from 1 March 2003. -/
def portRuleStart : Date := ⟨2003, 3, 1⟩

/-- Art. 7(1), (2): a landing of `kg` of any mixture of deep-sea species is lawful if before
    1 March 2003, if not more than 100 kg, or in a designated port. -/
def landingAllowed (d : Date) (kg : Nat) (designatedPort : Bool) : Bool :=
  decide (d < portRuleStart) || kg ≤ tripLimitKg || designatedPort

/-- Art. 7(1): a smaller landing is allowed wherever a larger one is. -/
theorem landingAllowed_mono (d : Date) {a b : Nat} (h : a ≤ b) (p : Bool)
    (hb : landingAllowed d b p = true) : landingAllowed d a p = true := by
  simp only [landingAllowed, tripLimitKg, Bool.or_eq_true, decide_eq_true_eq] at *
  rcases hb with (h1 | h2) | h3
  · exact Or.inl (Or.inl h1)
  · exact Or.inl (Or.inr (decide_eq_true (Nat.le_trans h (of_decide_eq_true h2))))
  · exact Or.inr h3

/-- Art. 7(3): the list of designated ports is due within 60 days of entry into force. -/
def portListDeadline (hol : List Date) : Date := periodEndDate hol inForce (.days 60)

/-- Art. 7(3): the inspection and surveillance procedures are due within 30 days after the list
    was transmitted. -/
def proceduresDeadline (hol : List Date) (listSent : Date) : Date :=
  periodEndDate hol listSent (.days 30)

/-- Art. 7(1), (3): the landing prohibition started (1 March 2003) before the list of designated
    ports was due (5 March 2003, without public holidays). -/
theorem prohibition_before_list : portRuleStart < portListDeadline [] := by decide

/-- Art. 7(3): an earlier list gives an earlier (or equal) procedures deadline. -/
theorem proceduresDeadline_mono (hol : List Date) {a b : Date} (h : a ≤ b) :
    periodEnd hol a (.days 30) ≤ periodEnd hol b (.days 30) :=
  periodEnd_days_mono h hol 30

/-! ## Observers, Art. 8 -/

/-- Art. 8(2): the sampling plan is approved within six months after entry into force. -/
def samplingPlanDeadline (hol : List Date) : Date := periodEndDate hol inForce (.months 6)

/-- Art. 8(4)(b): the observer report is due within 20 days after the observation period. -/
def observerReportDeadline (hol : List Date) (observationEnd : Date) : Date :=
  periodEndDate hol observationEnd (.days 20)

/-- Art. 8(4)(b): the copy to the Commission is due within 30 days after receipt of a written
    request. -/
def copyToCommissionDeadline (hol : List Date) (requestReceived : Date) : Date :=
  periodEndDate hol requestReceived (.days 30)

/-- Art. 8(5): links between a candidate observer and the vessel. -/
structure ObserverLinks where
  /-- (a) relative of the master or of another officer serving on the vessel. -/
  relativeOfMasterOrOfficer : Bool
  /-- (b) employee of the master. -/
  employeeOfMaster : Bool
  /-- (c) employee of the master's representative. -/
  employeeOfRepresentative : Bool
  /-- (d) employee of a company controlled by the master or his representative. -/
  employeeOfControlledCompany : Bool
  /-- (e) relative of the master's representative. -/
  relativeOfRepresentative : Bool
  deriving DecidableEq, Repr

/-- Art. 8(5): the observer has none of the five excluded links. -/
def ObserverLinks.eligible (o : ObserverLinks) : Bool :=
  !(o.relativeOfMasterOrOfficer || o.employeeOfMaster || o.employeeOfRepresentative ||
    o.employeeOfControlledCompany || o.relativeOfRepresentative)

/-- Art. 8(5): any single link disqualifies; here point (d). -/
theorem controlled_company_disqualifies (o : ObserverLinks)
    (h : o.employeeOfControlledCompany = true) : o.eligible = false := by
  simp [ObserverLinks.eligible, h]

/-- Art. 8(5): non-vacuity: an observer with no link is eligible. -/
theorem independent_eligible : (ObserverLinks.mk false false false false false).eligible = true :=
  rfl

/-! ## Information, Art. 9 -/

/-- Art. 9: last day of half year `h` (1 or 2) of year `y`. -/
def halfYearEnd (y h : Nat) : Date := if h = 1 then ⟨y, 6, 30⟩ else ⟨y, 12, 31⟩

/-- Art. 9: the information is due within three months of the expiry of the half year
    (Regulation 1182/71). -/
def infoDeadline (hol : List Date) (y h : Nat) : Date :=
  periodEndDate hol (halfYearEnd y h) (.months 3)

/-- Art. 9 with Art. 3(4) of Regulation 1182/71: the deadline is a working day. -/
theorem infoDeadline_working (hol : List Date) (y h : Nat) :
    isWorkingDay hol (periodEnd hol (halfYearEnd y h) (.months 3)) = true :=
  periodEnd_isWorking hol _ _

/-- Art. 9: one line of the half-yearly information. -/
structure InfoLine where
  /-- Quarter of the year, 1 to 4. -/
  quarter : Nat
  /-- Type of gear. -/
  gear : GearCategory
  /-- Species (Annex I, or Annex II). -/
  species : Species
  /-- ICES statistical rectangle or CECAF subdivision. -/
  rectangle : String
  /-- Catches in kilograms. -/
  catchKg : Nat
  /-- Art. 2(e): effort in kilowatt-fishing days. -/
  kwDays : Nat
  deriving DecidableEq, Repr

/-- Art. 9: a line is broken down by quarter, species of Annex I or II, and statistical area. -/
def InfoLine.wellFormed (l : InfoLine) : Bool :=
  1 ≤ l.quarter && l.quarter ≤ 4 && l.species.reportable && !l.rectangle.isEmpty

/-- Art. 9: total effort communicated, in kilowatt-fishing days. -/
def totalEffort (ls : List InfoLine) : Nat := ls.foldr (fun l s => l.kwDays + s) 0

/-! ## Follow-up and committee, Arts. 10 and 11 -/

/-- Art. 10: the Commission report on the scheme was due before 30 June 2005 (spent). -/
def followUpReportTimely (d : Date) : Bool := decide (d < (⟨2005, 6, 30⟩ : Date))

/-- Art. 11(2): the period of Art. 4(3) of Decision 1999/468/EC is three months. -/
def committeePeriodMonths : Nat := 3

/-! ## Permits issued before the repeal, Art. 20(4) of Regulation 2016/2336 -/

/-- Art. 20(4) of Regulation 2016/2336: readings of the lapse of permits (see Assumptions). -/
inductive PermitReading where
  /-- Every permit issued before 12 January 2017 lapses at the latest on 12 January 2018. -/
  | lapseEverywhere
  /-- The lapse concerns only activities outside the NEAFC Regulatory Area. -/
  | lapseOutsideNEAFC
  deriving DecidableEq, Repr

/-- Art. 3 of this Regulation and Art. 20(3), (4) of Regulation 2016/2336: a permit issued under
    this Regulation on `issued` still covers the activity `v` on `d`. Validity under its own terms
    (which may end earlier) is not modelled. -/
def permitValid (r : PermitReading) (issued d : Date) (v : Venue) : Bool :=
  if issued < repealInForce then
    (r == .lapseOutsideNEAFC && v.unionVessel && v.neafcRA) || decide (d ≤ permitValidityEnd)
  else v.unionVessel && v.neafcRA

/-- Art. 20(4) of Regulation 2016/2336: under either reading, a permit issued before the repeal
    is valid on 12 January 2018. -/
theorem permit_valid_last_day (r : PermitReading) {issued : Date} (v : Venue)
    (hi : issued < repealInForce) : permitValid r issued ⟨2018, 1, 12⟩ v = true := by
  have h : decide ((⟨2018, 1, 12⟩ : Date) ≤ permitValidityEnd) = true := by decide
  simp only [permitValid, hi, h, ↓reduceIte, Bool.or_true]

/-- Art. 20(4) of Regulation 2016/2336: outside the NEAFC Regulatory Area a permit issued before
    the repeal has lapsed on 13 January 2018, under either reading. -/
theorem permit_lapsed_outside (r : PermitReading) {issued : Date} (v : Venue)
    (hi : issued < repealInForce) (hv : v.neafcRA = false) :
    permitValid r issued ⟨2018, 1, 13⟩ v = false := by
  have h : decide ((⟨2018, 1, 13⟩ : Date) ≤ permitValidityEnd) = false := by decide
  simp only [permitValid, hi, h, hv, ↓reduceIte, Bool.and_false, Bool.or_false]

/-! ## Detailed rules, observer duties, follow-up and committee (Arts. 6, 8, 10 and 11) -/

/-- Arts. 6(4) and 8(3): detailed rules are adopted under the procedure of Art. 11(2), the
    management procedure (Arts. 4 and 7 of Decision 1999/468/EC): measures apply at once, but
    if not in accordance with the committee opinion the Council may take a different decision
    within three months of communication. -/
def managementOutcome (inAccordanceWithOpinion councilDecidedWithin3Months : Bool) : Bool :=
  inAccordanceWithOpinion || !councilDecidedWithin3Months

/-- Art. 11(1), (3): the committee of Art. 17 of Regulation 3760/92 (now Art. 47 of Regulation
    1380/2013), which adopts its rules of procedure. -/
def committeeOf : String := "Committee for Fisheries and Aquaculture"

/-- Art. 8(4): the observer's three duties: an independent logbook of the Art. 5 information,
    the report within 20 days (copy to the Commission on request within 30 days), and the
    additional duties of the sampling plan. -/
structure ObserverDuties where
  independentLogbook : Bool
  reportWithin20Days : Bool
  copyWithin30DaysOnRequest : Bool
  samplingPlanDuties : Bool
  deriving DecidableEq, Repr

def ObserverDuties.fulfilled (d : ObserverDuties) : Bool :=
  d.independentLogbook && d.reportWithin20Days && d.copyWithin30DaysOnRequest &&
    d.samplingPlanDuties

/-- Art. 8(1), (2): observers are assigned to permit vessels under a sampling plan that ensures
    representative data and is approved by the Commission. -/
def observerAssignmentValid (permitVessel planApproved representative : Bool) : Bool :=
  permitVessel && planApproved && representative

/-- Art. 10: on the basis of the report the Commission proposes any necessary amendments; a
    proposal is due only where the report finds amendments necessary. -/
def amendmentProposalDue (reportFindsNeed : Bool) : Bool := reportFindsNeed

/-- Art. 6(1): the report goes to both the flag and the coastal Member State. -/
def positionReportRecipients (flag coastal : String) : List String := [flag, coastal]

end EuLaw.Fisheries.DeepSea
