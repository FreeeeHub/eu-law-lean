import EuLawLean.Time.Calendar

/-!
# Regulation (EC) No 1907/2006 (REACH): registration, Arts. 5, 6, 12, 14 and 23

Source: consolidated version 02006R1907-20260622 (22 June 2026, the latest on 10 December 2026,
last amendment M85, Commission Regulation (EU) 2026/1168), retrieved from CELLAR
(<https://eur-lex.europa.eu/eli/reg/2006/1907/2026-06-22/eng>). The registration
articles modelled here (Arts. 5, 6, 12, 14(1), 23) are unchanged since 2006 except for the
word "preparation" replaced by "mixture" (M3, Regulation (EC) No 1272/2008).

## Status of the law in December 2026

* The comprehensive REACH revision announced in the 2020 Chemicals Strategy for
  Sustainability (registration validity, polymer registration, a mixture assessment factor,
  simplified authorisation) was never adopted as a proposal: a first draft was rejected by the
  Regulatory Scrutiny Board on 26 September 2025, and on 27 April 2026 Commissioner Roswall told
  the ENVI committee that the Commission would not table it, relying instead on a simplification
  exercise through Annex amendments (comitology) and enforcement measures
  (<https://natlawreview.com/article/commission-officially-sets-aside-plans-full-revision-reach>).
  Nothing of it is modelled.
* Later amendments include Regulation 2026/2382 (Art. 1 amending REACH Art. 2(3)) and
  Regulations 2026/2501 and 2026/2530 (Annex XVII). They do not change the calculation
  under Art. 6(1) or the Art. 7 duties discussed here.

## Provisions

* Art. 5 ("no data, no market"): subject to Arts. 6, 7, 21 and 23, substances on their own, in
  mixtures or in articles are not manufactured in the Community or placed on the market unless
  registered where this is required.
* Art. 6(1): any manufacturer or importer of a substance, on its own or in mixtures, in
  quantities of one tonne or more per year, submits a registration to ECHA.
* Art. 3(30): "per year" means per calendar year; for phase-in substances imported or
  manufactured for at least three consecutive years, the quantity per year is the average of the
  three preceding calendar years only under the historical rule. Implementing Regulation
  (EU) 2019/1692, Arts. 1 and 5, ended that method on 31 December 2019 and specifies
  calendar years after registration: <https://eur-lex.europa.eu/eli/reg_impl/2019/1692/oj/eng>.
* Art. 12(1): the technical dossier contains as a minimum (a) Annex VII at 1 tonne or more
  (non-phase-in substances, and phase-in substances meeting a criterion of Annex III); (b) only
  the physicochemical information of Annex VII, section 7, for phase-in substances between 1 and
  10 tonnes meeting neither criterion of Annex III; (c) Annexes VII and VIII at 10 tonnes or
  more; (d) Annexes VII and VIII and testing proposals for Annex IX at 100 tonnes or more;
  (e) Annexes VII and VIII and testing proposals for Annexes IX and X at 1 000 tonnes or more.
  Art. 12(2): reaching the next tonnage threshold triggers an immediate update.
* Art. 14(1): a chemical safety assessment and a chemical safety report (CSR) for all substances
  subject to registration in quantities of 10 tonnes or more per year per registrant.
* Art. 23: for pre-registered phase-in substances (Art. 28, pre-registration from 1 June to
  1 December 2008), Arts. 5, 6, 7(1), 17, 18 and 21 did not apply until (1) 1 December 2010 for
  CMR category 1 or 2 substances at 1 tonne or more, R50/53 substances at 100 tonnes or more and
  any substance at 1 000 tonnes or more; (2) 1 June 2013 at 100 tonnes or more; (3) 1 June 2018
  at 1 tonne or more (tonnage reached at least once after 1 June 2007). Art. 141(2): Title II
  applies from 1 June 2008, so non-phase-in substances (and phase-in substances not
  pre-registered) had to be registered before manufacture or import from that date.

## Units and rounding

Quantities are natural numbers of kilograms per year; 1 tonne = 1 000 kg. The three-year average
of Art. 3(30) is compared without division: `a + b + c ≥ 3 * threshold`.

## Assumptions

* Exemptions (Art. 2(7) and Annexes IV and V, Art. 2(8) intermediates under Arts. 17 and 18,
  PPORD under Art. 9, polymers under Art. 2(9)) are one input `exempt`.
* The Annex III criteria and the old Directive 67/548 classifications (CMR cat. 1 or 2, R50/53)
  used by Art. 23 are inputs.
* The Annex VII to X endpoint lists below give the column 1 standard information headings only;
  column 2 adaptations and Annex XI waivers are not modelled.

Not modelled: fees (Title IX and Commission Regulation (EC) No 340/2008 as amended; amounts not
checked), data sharing and SIEFs (Arts. 25 to 30), dossier
evaluation (Arts. 40 to 43), the polymer rule of Art. 6(3).
-/

namespace EuLaw.Chemicals.REACH.Registration

open EuLaw.Time

/-! ## Tonnage -/

/-- One tonne in kilograms. -/
def tonne : Nat := 1000

/-- Art. 6(1): the registration threshold, one tonne per year. -/
def registrationThreshold : Nat := 1 * tonne
/-- Art. 14(1): the CSR threshold, 10 tonnes per year. -/
def csrThreshold : Nat := 10 * tonne

/-- Art. 3(30): the historical three-year average compared exactly with a threshold in kg.
    This arithmetic helper does not select the applicable period. -/
def averageReaches (y1 y2 y3 threshold : Nat) : Bool := y1 + y2 + y3 ≥ 3 * threshold

/-- Art. 3(30). Volumes of the same substance for this actor in each of the three preceding
    calendar years, where it has been manufactured or imported for at least three consecutive
    years. Absence of such a history means the special condition is not met. -/
structure ThreeYearHistory where
  oldestKg : Nat
  middleKg : Nat
  latestKg : Nat
  deriving Repr

/-- Art. 3(30), Implementing Regulation 2019/1692, Arts. 1 and 5. The specific calculation
    ended on 31 December 2019. From the latter Regulation's entry into force on 30 October
    2019, a completed registration also expressly calls for calendar years. Inputs are
    valid dates and the one actor's total for the substance in the current calendar year. -/
def annualQuantityReaches (date : Date) (phaseIn registered : Bool) (currentKg threshold : Nat)
    (preceding : Option ThreeYearHistory) : Bool :=
  if phaseIn && date.year ≤ 2019 && !(registered && (⟨2019, 10, 30⟩ : Date) ≤ date) then
    match preceding with
    | some h => averageReaches h.oldestKg h.middleKg h.latestKg threshold
    | none => currentKg ≥ threshold
  else currentKg ≥ threshold

/-- Implementing Regulation 2019/1692, Art. 1. Starting with calendar year 2020,
    historical volumes and phase-in status cannot change the tonnage threshold decision. -/
theorem calendar_year_from_2020 (date : Date) (phaseIn registered : Bool) (kg limit : Nat)
    (history : Option ThreeYearHistory) (h : 2020 ≤ date.year) :
    annualQuantityReaches date phaseIn registered kg limit history = decide (limit ≤ kg) := by
  have hn : ¬ date.year ≤ 2019 := by omega
  simp [annualQuantityReaches, hn]

/-- Art. 6(1): test an already determined annual quantity at one tonne or more, unless
    exempt. `Situation.registrationRequired` selects the annual basis for dated facts. -/
def mustRegister (exempt : Bool) (kgPerYear : Nat) : Bool :=
  !exempt && kgPerYear ≥ registrationThreshold

/-- Art. 14(1): a chemical safety report is required for 10 tonnes or more per year. -/
def csrRequired (exempt : Bool) (kgPerYear : Nat) : Bool :=
  !exempt && kgPerYear ≥ csrThreshold

/-! ## Tonnage bands -/

/-- Tonnage bands of Art. 12(1). -/
inductive Band where
  | below1 | t1to10 | t10to100 | t100to1000 | t1000plus
  deriving DecidableEq, Repr

/-- Rank of a band, in increasing order of tonnage. -/
def Band.rank : Band → Nat
  | .below1 => 0 | .t1to10 => 1 | .t10to100 => 2 | .t100to1000 => 3 | .t1000plus => 4

/-- The band of a yearly quantity in kilograms (thresholds "or more"). -/
def band (kg : Nat) : Band :=
  if kg ≥ 1000 * tonne then .t1000plus
  else if kg ≥ 100 * tonne then .t100to1000
  else if kg ≥ 10 * tonne then .t10to100
  else if kg ≥ 1 * tonne then .t1to10
  else .below1

/-- The information annexes. -/
inductive InfoAnnex where
  | VII | VIII | IX | X
  deriving DecidableEq, Repr

/-- Art. 12(1)(a), (c), (d), (e): the annexes required for a band (IX and X as testing
    proposals). -/
def requiredAnnexes : Band → List InfoAnnex
  | .below1 => []
  | .t1to10 => [.VII]
  | .t10to100 => [.VII, .VIII]
  | .t100to1000 => [.VII, .VIII, .IX]
  | .t1000plus => [.VII, .VIII, .IX, .X]

/-- Art. 12(1)(d), (e): Annex IX and X information is first provided as testing proposals
    (Art. 40 evaluation) rather than as study results. -/
def viaTestingProposal : InfoAnnex → Bool
  | .IX | .X => true
  | _ => false

/-! ## Endpoints (column 1 headings of Annexes VII to X) -/

/-- A standard information requirement: section number and heading. -/
structure Endpoint where
  sec : String
  name : String
  deriving DecidableEq, Repr

/-- Endpoints introduced by each annex (each annex adds to the lower ones). -/
def annexEndpoints : InfoAnnex → List Endpoint
  | .VII =>
    [⟨"7.1", "State of the substance at 20 C and 101,3 kPa"⟩, ⟨"7.2", "Melting/freezing point"⟩,
     ⟨"7.3", "Boiling point"⟩, ⟨"7.4", "Relative density"⟩, ⟨"7.5", "Vapour pressure"⟩,
     ⟨"7.6", "Surface tension"⟩, ⟨"7.7", "Water solubility"⟩,
     ⟨"7.8", "Partition coefficient n-octanol/water"⟩, ⟨"7.9", "Flash-point"⟩,
     ⟨"7.10", "Flammability"⟩, ⟨"7.11", "Explosive properties"⟩,
     ⟨"7.12", "Self-ignition temperature"⟩, ⟨"7.13", "Oxidising properties"⟩,
     ⟨"7.14", "Granulometry"⟩, ⟨"7.14bis", "Dustiness"⟩,
     ⟨"8.1", "Skin corrosion/irritation (in vitro)"⟩,
     ⟨"8.2", "Serious eye damage/eye irritation (in vitro)"⟩, ⟨"8.3", "Skin sensitisation"⟩,
     ⟨"8.4.1", "In vitro gene mutation study in bacteria"⟩, ⟨"8.5.1", "Acute toxicity, oral"⟩,
     ⟨"9.1.1", "Short-term toxicity on invertebrates"⟩,
     ⟨"9.1.2", "Growth inhibition study aquatic plants"⟩, ⟨"9.2.1.1", "Ready biodegradability"⟩]
  | .VIII =>
    [⟨"8.4.2", "In vitro chromosomal aberration or micronucleus study"⟩,
     ⟨"8.4.3", "In vitro gene mutation study in mammalian cells"⟩,
     ⟨"8.5.2", "Acute toxicity, inhalation"⟩, ⟨"8.5.3", "Acute toxicity, dermal"⟩,
     ⟨"8.6.1", "Short-term repeated dose toxicity (28 days)"⟩,
     ⟨"8.7.1", "Screening for reproductive/developmental toxicity"⟩,
     ⟨"8.8.1", "Toxicokinetics assessment"⟩, ⟨"9.1.3", "Short-term toxicity on fish"⟩,
     ⟨"9.1.4", "Activated sludge respiration inhibition"⟩, ⟨"9.2.2.1", "Hydrolysis"⟩,
     ⟨"9.3.1", "Adsorption/desorption screening"⟩]
  | .IX =>
    [⟨"7.15", "Stability in organic solvents"⟩, ⟨"7.16", "Dissociation constant"⟩,
     ⟨"7.17", "Viscosity"⟩, ⟨"8.4.4", "In vivo somatic cell genotoxicity"⟩,
     ⟨"8.6.2", "Sub-chronic toxicity (90 days)"⟩,
     ⟨"8.7.2", "Pre-natal developmental toxicity, first species"⟩,
     ⟨"8.7.3", "Extended one-generation reproductive toxicity (if triggered)"⟩,
     ⟨"9.1.5", "Long-term toxicity on invertebrates"⟩, ⟨"9.1.6", "Long-term toxicity on fish"⟩,
     ⟨"9.2.1.2", "Simulation testing in surface water"⟩, ⟨"9.2.1.3", "Soil simulation testing"⟩,
     ⟨"9.2.1.4", "Sediment simulation testing"⟩, ⟨"9.2.3", "Degradation products"⟩,
     ⟨"9.3.2", "Bioaccumulation in aquatic species"⟩,
     ⟨"9.3.3", "Further adsorption/desorption"⟩,
     ⟨"9.4.1", "Short-term toxicity to terrestrial invertebrates"⟩,
     ⟨"9.4.2", "Effects on soil micro-organisms"⟩, ⟨"9.4.3", "Short-term toxicity to plants"⟩]
  | .X =>
    [⟨"8.4.6", "Second in vivo somatic cell genotoxicity (if triggered)"⟩,
     ⟨"8.6.3", "Long-term repeated toxicity (if proposed or required)"⟩,
     ⟨"8.7.2X", "Pre-natal developmental toxicity, second species"⟩,
     ⟨"8.7.3X", "Extended one-generation reproductive toxicity"⟩,
     ⟨"8.9.1", "Carcinogenicity (if proposed or required)"⟩,
     ⟨"9.3.4", "Further environmental fate and behaviour"⟩,
     ⟨"9.4.4", "Long-term toxicity to terrestrial invertebrates"⟩,
     ⟨"9.4.6", "Long-term toxicity to plants"⟩,
     ⟨"9.5.1", "Long-term toxicity to sediment organisms"⟩,
     ⟨"9.6.1", "Long-term or reproductive toxicity to birds"⟩]

/-- A substance as seen by one registrant. -/
structure Substance where
  /-- Art. 3(20). -/
  phaseIn : Bool := false
  /-- Art. 12(1)(a): one or both criteria of Annex III met (likely CMR cat. 1A/1B, or
      dispersive use and likely classification as hazardous). -/
  annexIII : Bool := false
  /-- Exemptions from registration (Art. 2, Annexes IV and V, PPORD). -/
  exempt : Bool := false
  deriving Repr

/-- Art. 12(1)(b): low-tier phase-in substances without an Annex III criterion need only
    Annex VII, section 7. -/
def physChemOnly (s : Substance) (kg : Nat) : Bool :=
  s.phaseIn && !s.annexIII && band kg == .t1to10

/-- Art. 12(1): the endpoints required for the substance at a yearly quantity. -/
def requiredEndpoints (s : Substance) (kg : Nat) : List Endpoint :=
  if s.exempt then []
  else if physChemOnly s kg then
    (annexEndpoints .VII).filter (fun e => e.sec.startsWith "7.")
  else (requiredAnnexes (band kg)).flatMap annexEndpoints

/-! ## Phase-in deadlines (Art. 23) -/

/-- Art. 23(1)(a), (b), (c), 23(2), 23(3): the registration deadline of a pre-registered
    phase-in substance, given the highest yearly quantity reached once after 1 June 2007 and the
    old classifications. `none` below one tonne. -/
def phaseInDeadline (cmr12 r5053 : Bool) (maxKg : Nat) : Option Date :=
  if (cmr12 && maxKg ≥ 1 * tonne) || (r5053 && maxKg ≥ 100 * tonne) || maxKg ≥ 1000 * tonne then
    some ⟨2010, 12, 1⟩
  else if maxKg ≥ 100 * tonne then some ⟨2013, 6, 1⟩
  else if maxKg ≥ 1 * tonne then some ⟨2018, 6, 1⟩
  else none

/-- Art. 141(2): Title II applies from 1 June 2008. -/
def titleIIApplies : Date := ⟨2008, 6, 1⟩

/-- The last phase-in deadline, Art. 23(3). -/
def lastPhaseInDeadline : Date := ⟨2018, 6, 1⟩

/-! ## No data, no market (Art. 5) -/

/-- A manufacturer's or importer's situation on a date. -/
structure Situation where
  substance : Substance
  /-- Total in the calendar year of the assessment date (kg). -/
  kgPerYear : Nat
  registered : Bool
  /-- Pre-registered under Art. 28. -/
  preRegistered : Bool := false
  cmr12 : Bool := false
  r5053 : Bool := false
  /-- Highest yearly quantity reached once after 1 June 2007 (Art. 23). -/
  maxKgSince2007 : Nat := 0
  date : Date
  precedingThreeYears : Option ThreeYearHistory := none

/-- Arts. 5, 6(1) and 3(30). Liability to registration under the applicable annual
    calculation, distinct from whether this actor has already registered. -/
def Situation.registrationRequired (x : Situation) : Bool :=
  !x.substance.exempt && annualQuantityReaches x.date x.substance.phaseIn x.registered
    x.kgPerYear registrationThreshold x.precedingThreeYears

/-- Art. 23: the transitional regime still covers the situation on its date. -/
def inTransition (x : Situation) : Bool :=
  x.substance.phaseIn && x.preRegistered &&
    match phaseInDeadline x.cmr12 x.r5053 x.maxKgSince2007 with
    | some d => decide (x.date < d)
    | none => false

/-- Art. 5: manufacture or placing on the market is lawful if registration is not required,
    the substance is registered, Title II does not yet apply, or Art. 23 still applies. -/
def mayManufactureOrPlace (x : Situation) : Bool :=
  !x.registrationRequired || x.registered ||
    decide (x.date < titleIIApplies) || inTransition x

/-! ## Theorems -/

/-- Art. 6(1): the registration duty is monotone in tonnage: a larger quantity is never exempt
    when a smaller one is caught. -/
theorem mustRegister_mono {e : Bool} {a b : Nat} (h : a ≤ b)
    (ha : mustRegister e a = true) : mustRegister e b = true := by
  unfold mustRegister registrationThreshold tonne at *
  cases e <;> simp_all <;> omega

/-- Art. 14(1): a substance needing a chemical safety report needs to be registered. -/
theorem csr_implies_registration {e : Bool} {a : Nat} (h : csrRequired e a = true) :
    mustRegister e a = true := by
  unfold csrRequired mustRegister csrThreshold registrationThreshold tonne at *
  cases e <;> simp_all <;> omega

/-- The CSR duty is monotone in tonnage too. -/
theorem csrRequired_mono {e : Bool} {a b : Nat} (h : a ≤ b)
    (ha : csrRequired e a = true) : csrRequired e b = true := by
  unfold csrRequired csrThreshold tonne at *
  cases e <;> simp_all <;> omega

/-- The tonnage band is monotone in the quantity. -/
theorem band_mono {a b : Nat} (h : a ≤ b) : (band a).rank ≤ (band b).rank := by
  unfold band tonne
  repeat' split
  all_goals (simp only [Band.rank]; omega)

/-- The band is "registration required" exactly when Art. 6(1) applies (no exemption). -/
theorem band_below1_iff (a : Nat) : band a = .below1 ↔ mustRegister false a = false := by
  unfold band mustRegister registrationThreshold tonne
  repeat' split
  all_goals simp_all <;> omega

/-- Art. 12(1): information requirements are cumulative: a higher band requires every annex of
    a lower band. -/
theorem requiredAnnexes_cumulative (a b : Band) (h : a.rank ≤ b.rank) :
    ∀ x, x ∈ requiredAnnexes a → x ∈ requiredAnnexes b := by
  intro x hx
  cases a <;> cases b <;> cases x <;> simp_all [Band.rank, requiredAnnexes]

/-- Cumulation in terms of quantities: more tonnage, at least the same annexes. -/
theorem requiredAnnexes_mono {a b : Nat} (h : a ≤ b) :
    ∀ x, x ∈ requiredAnnexes (band a) → x ∈ requiredAnnexes (band b) :=
  requiredAnnexes_cumulative _ _ (band_mono h)

/-- Outside the physchem-only case of Art. 12(1)(b), the endpoints are cumulative as well. -/
theorem requiredEndpoints_mono (s : Substance) {a b : Nat} (h : a ≤ b)
    (ha : physChemOnly s a = false) (hb : physChemOnly s b = false) :
    ∀ e, e ∈ requiredEndpoints s a → e ∈ requiredEndpoints s b := by
  intro e he
  unfold requiredEndpoints at *
  rw [ha] at he; rw [hb]
  cases hs : s.exempt <;> simp only [hs] at he ⊢
  · simp only [Bool.false_eq_true, ↓reduceIte, List.mem_flatMap] at he ⊢
    obtain ⟨x, hx, hex⟩ := he
    exact ⟨x, requiredAnnexes_mono h x hx, hex⟩
  · simp at he

/-- Art. 23: a higher tonnage never gets a later phase-in deadline (the deadline is earlier or
    equal), for the same classification. -/
theorem phaseInDeadline_antitone {c r : Bool} {a b : Nat} (h : a ≤ b) {da db : Date}
    (ha : phaseInDeadline c r a = some da) (hb : phaseInDeadline c r b = some db) :
    db ≤ da := by
  unfold phaseInDeadline tonne at ha hb
  repeat' split at ha
  all_goals (repeat' split at hb)
  all_goals (cases ha <;> cases hb)
  all_goals first | decide | (cases c <;> cases r <;> simp_all <;> omega)

/-- Every phase-in deadline is at the latest 1 June 2018. -/
theorem phaseInDeadline_le_last {c r : Bool} {a : Nat} {d : Date}
    (h : phaseInDeadline c r a = some d) : d ≤ lastPhaseInDeadline := by
  unfold phaseInDeadline at h
  repeat' split at h
  all_goals (cases h <;> decide)

/-- Art. 5 after the transitional period: from 1 June 2018, a substance requiring registration
    may be manufactured or placed on the market only if it is registered ("no data, no
    market"). -/
theorem noDataNoMarket (x : Situation) (hd : lastPhaseInDeadline ≤ x.date)
    (hr : x.registrationRequired = true) :
    mayManufactureOrPlace x = true ↔ x.registered = true := by
  have h1 : decide (x.date < titleIIApplies) = false := by
    have : titleIIApplies.toDays ≤ lastPhaseInDeadline.toDays := by decide
    simp only [decide_eq_false_iff_not]
    show ¬ x.date.toDays < titleIIApplies.toDays
    have : lastPhaseInDeadline.toDays ≤ x.date.toDays := hd
    omega
  have h2 : inTransition x = false := by
    unfold inTransition
    cases hp : phaseInDeadline x.cmr12 x.r5053 x.maxKgSince2007 with
    | none => simp
    | some d =>
      have hle := phaseInDeadline_le_last hp
      have : ¬ x.date < d := by
        show ¬ x.date.toDays < d.toDays
        have h3 : d.toDays ≤ lastPhaseInDeadline.toDays := hle
        have h4 : lastPhaseInDeadline.toDays ≤ x.date.toDays := hd
        omega
      simp [this]
  unfold mayManufactureOrPlace
  rw [hr, h1, h2]
  simp

end EuLaw.Chemicals.REACH.Registration
