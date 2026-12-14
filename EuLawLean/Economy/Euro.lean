import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# The euro: conversion, changeover, coins, medals, cash transport and Pericles IV

Sources (texts retrieved from CELLAR on 10 December 2026):

* Council Regulation (EC) No 1103/97 of 17 June 1997 on certain provisions relating to the
  introduction of the euro, OJ L 162, 19.6.1997, p. 1, as amended by Regulation (EC)
  No 2595/2000 (consolidated version 01997R1103-20010101, the latest).
* Council Regulation (EC) No 974/98 of 3 May 1998 on the introduction of the euro, OJ L 139,
  11.5.1998, p. 1, as last amended by Council Regulation (EU) 2025/1408 of 8 July 2025
  (Bulgaria; consolidated version 01998R0974-20260101, the latest).
* Council Regulation (EC) No 2866/98 of 31 December 1998 on the conversion rates between the euro
  and the currencies of the Member States adopting the euro, OJ L 359, 31.12.1998, p. 1, as last
  amended by Council Regulation (EU) 2025/1409 of 8 July 2025 (BGN 1.95583; consolidated version
  01998R2866-20260101, the latest).
* Council Regulation (EC) No 2182/2004 of 6 December 2004 concerning medals and tokens similar to
  euro coins, OJ L 373, 21.12.2004, p. 1, as amended by Regulation (EC) No 46/2009
  (consolidated version 02004R2182-20090211, the latest).
* Council Regulation (EU) No 729/2014 of 24 June 2014 on denominations and technical
  specifications of euro coins intended for circulation (recast), OJ L 194, 2.7.2014, p. 1
  (never amended; it repealed Regulation (EC) No 975/98).
* Regulation (EU) No 651/2012 of the European Parliament and of the Council of 4 July 2012 on the
  issuance of euro coins, OJ L 201, 27.7.2012, p. 135 (never amended; its references to
  Regulation 975/98 are read as references to Regulation 729/2014, Art. 12 of the latter).
* Regulation (EU) No 1214/2011 of the European Parliament and of the Council of 16 November 2011
  on the professional cross-border transport of euro cash by road between euro-area Member
  States, OJ L 316, 29.11.2011, p. 1 (never amended; Council Regulation (EU) No 55/2013 extends
  it to a Member State between the abrogation of its derogation and its changeover, see
  `EuLawLean/Economy/Misc.lean`).
* Regulation (EU) 2021/840 of the European Parliament and of the Council of 20 May 2021
  establishing an exchange, assistance and training programme for the protection of the euro
  against counterfeiting for the period 2021-2027 (Pericles IV), OJ L 186, 27.5.2021, p. 1
  (never amended; extended to non-euro Member States by Council Regulation (EU) 2021/1696).

## Legal status on 10 December 2026

All eight acts are in force (CELLAR `resource_legal_in-force` true, end of validity 9999-12-31).
Regulation 1103/97 and the transitional parts of Regulation 974/98 still matter: they govern
every new changeover (Bulgaria on 1 January 2026) and the conversion of amounts in national
currency units found in legal instruments (Art. 14 of Regulation 974/98). Spent parts, kept for
the record: Art. 2 of 1103/97 (ECU, from 1 January 1999), Art. 5 of 2182/2004 (old medals usable
until the end of 2009), Art. 6(2) of 2182/2004 (1 July 2005). Pending, not modelled: the
Commission proposals of 28 June 2023 on the legal tender of euro banknotes and coins
(COM(2023) 364) and on the digital euro (COM(2023) 369); the Pericles IV period ends on
31 December 2027.

Corrections to the brief: the Pericles IV envelope is EUR 6 193 284 (Art. 3(1)), and the
exceptional co-financing rate is 90 %, not 85 % (Art. 8).

## Conventions

Amounts are natural numbers in minor units (euro cent, or the national sub-unit). A rate with
six significant figures is a mantissa `m` with 100 000 ≤ m ≤ 999 999 and a number of decimals
`d`: the rate is `m / 10^d` national units for one euro. All conversions are exact rational
computations followed by one rounding to the nearest unit, half-way rounded up
(`roundDiv`, Art. 5 of 1103/97). Lengths are in hundredths of a millimetre, masses in tenths of
a gram, conductivities in hundredths of a per cent IACS, magnetic moments in tenths of
μVs.cm, times of day in minutes after midnight.
-/

namespace EuLaw.Economy.Euro

open EuLaw.Time

/-! ## Rounding (Art. 5 of Regulation 1103/97) -/

/-- The fraction `a / b` rounded to the nearest integer, a result exactly half-way rounded up
    (Art. 5, last sentence, of Regulation 1103/97). -/
def roundDiv (a b : Nat) : Nat := (2 * a + b) / (2 * b)

/-- `roundDiv a b` is within half a unit of `a / b`: `|r - a/b| ≤ 1/2`, and a remainder of
    exactly one half is rounded up. -/
theorem roundDiv_spec (a b : Nat) (hb : 0 < b) :
    2 * b * roundDiv a b ≤ 2 * a + b ∧ 2 * a + b < 2 * b * roundDiv a b + 2 * b := by
  unfold roundDiv
  have h := Nat.div_add_mod (2 * a + b) (2 * b)
  have hr := Nat.mod_lt (2 * a + b) (show 0 < 2 * b by omega)
  constructor <;> omega

/-- Art. 5 determines the result: the only integer within half a unit of `a / b` (ties going
    up) is `roundDiv a b`. -/
theorem roundDiv_unique (a b r : Nat) (h1 : 2 * b * r ≤ 2 * a + b)
    (h2 : 2 * a + b < 2 * b * r + 2 * b) : roundDiv a b = r := by
  unfold roundDiv
  apply Nat.div_eq_of_lt_le
  · rw [Nat.mul_comm]; exact h1
  · have : (r + 1) * (2 * b) = 2 * b * r + 2 * b := by
      rw [Nat.add_mul, Nat.one_mul, Nat.mul_comm]
    omega

/-- Rounding is monotone: a larger amount never converts to a smaller one. -/
theorem roundDiv_mono {a a' : Nat} (b : Nat) (h : a ≤ a') : roundDiv a b ≤ roundDiv a' b :=
  Nat.div_le_div_right (by omega)

/-- An exact quotient is not changed by rounding. -/
theorem roundDiv_exact (q b : Nat) (hb : 0 < b) : roundDiv (q * b) b = q := by
  apply roundDiv_unique
  · rw [Nat.mul_assoc, Nat.mul_comm b q]; omega
  · rw [Nat.mul_assoc, Nat.mul_comm b q]; omega

/-- Round trip: converting `c` at the ratio `P / Q` and back at `Q / P`, rounding each time,
    gives `c` back whenever the target unit is at least as fine as the source unit (`Q ≤ P`). -/
theorem roundDiv_roundTrip (c P Q : Nat) (hQ : 0 < Q) (hQP : Q ≤ P) :
    roundDiv (roundDiv (c * P) Q * Q) P = c := by
  obtain ⟨h1, h2⟩ := roundDiv_spec (c * P) Q hQ
  generalize roundDiv (c * P) Q = N at h1 h2
  have e1 : 2 * Q * N = 2 * (N * Q) := by rw [Nat.mul_assoc, Nat.mul_comm Q N]
  have e2 : 2 * P * c = 2 * (c * P) := by rw [Nat.mul_assoc, Nat.mul_comm P c]
  apply roundDiv_unique
  · omega
  · by_cases hE : Q = P
    · subst hE
      have a1 : Q * (2 * N) ≤ Q * (2 * c + 1) := by
        rw [Nat.mul_add, Nat.mul_left_comm, Nat.mul_left_comm Q 2 c, Nat.mul_comm Q N,
          Nat.mul_comm Q c]
        omega
      have a2 : Q * (2 * c + 1) < Q * (2 * N + 2) := by
        rw [Nat.mul_add, Nat.mul_add, Nat.mul_left_comm, Nat.mul_left_comm Q 2 N,
          Nat.mul_comm Q N, Nat.mul_comm Q c]
        omega
      have b1 := Nat.le_of_mul_le_mul_left a1 hQ
      have b2 := Nat.lt_of_mul_lt_mul_left a2
      have : N = c := by omega
      subst this
      omega
    · omega

/-! ## The participating Member States and the conversion rates (Regulations 974/98, 2866/98) -/

/-- The 21 participating Member States listed in the Annex to Regulation 974/98, in the order of
    the Annex (protocol order). -/
inductive Country where
  | belgium | bulgaria | germany | estonia | ireland | greece | spain | france | croatia | italy
  | cyprus | latvia | lithuania | luxembourg | malta | netherlands | austria | portugal | slovenia
  | slovakia | finland
  deriving DecidableEq, Repr

namespace Country

/-- All participating Member States. -/
def all : List Country :=
  [belgium, bulgaria, germany, estonia, ireland, greece, spain, france, croatia, italy, cyprus,
   latvia, lithuania, luxembourg, malta, netherlands, austria, portugal, slovenia, slovakia,
   finland]

theorem mem_all (c : Country) : c ∈ all := by cases c <;> decide

/-- ISO 4217 code of the former national currency. -/
def currencyCode : Country → String
  | belgium => "BEF" | bulgaria => "BGN" | germany => "DEM" | estonia => "EEK"
  | ireland => "IEP" | greece => "GRD"
  | spain => "ESP" | france => "FRF" | croatia => "HRK" | italy => "ITL" | cyprus => "CYP"
  | latvia => "LVL"
  | lithuania => "LTL" | luxembourg => "LUF" | malta => "MTL" | netherlands => "NLG"
  | austria => "ATS" | portugal => "PTE"
  | slovenia => "SIT" | slovakia => "SKK" | finland => "FIM"

end Country

open Country

/-- A conversion rate `mant / 10^dec` national currency units for one euro. -/
structure Rate where
  mant : Nat
  dec : Nat
  deriving DecidableEq, Repr

/-- Art. 4(1) of Regulation 1103/97 and recital 12: six significant figures, i.e. counting
    from the first non-zero figure, six figures. -/
def Rate.SixSignificant (r : Rate) : Prop := 100000 ≤ r.mant ∧ r.mant ≤ 999999

instance (r : Rate) : Decidable r.SixSignificant := inferInstanceAs (Decidable (_ ∧ _))

/-- Art. 1 of Regulation 2866/98 as amended (last by 2025/1409): one euro equals ... -/
def rate : Country → Rate
  | belgium => ⟨403399, 4⟩   -- 40.3399 Belgian francs
  | bulgaria => ⟨195583, 5⟩   -- 1.95583 Bulgarian lev (2025/1409)
  | germany => ⟨195583, 5⟩   -- 1.95583 German marks
  | estonia => ⟨156466, 4⟩   -- 15.6466 Estonian kroons
  | ireland => ⟨787564, 6⟩   -- 0.787564 Irish pounds
  | greece => ⟨340750, 3⟩   -- 340.750 Greek drachmas
  | spain => ⟨166386, 3⟩   -- 166.386 Spanish pesetas
  | france => ⟨655957, 5⟩   -- 6.55957 French francs
  | croatia => ⟨753450, 5⟩   -- 7.53450 Croatian kuna
  | italy => ⟨193627, 2⟩   -- 1 936.27 Italian lire
  | cyprus => ⟨585274, 6⟩   -- 0.585274 Cyprus pounds
  | latvia => ⟨702804, 6⟩   -- 0.702804 Latvian lats
  | lithuania => ⟨345280, 5⟩   -- 3.45280 Lithuanian litas
  | luxembourg => ⟨403399, 4⟩   -- 40.3399 Luxembourg francs
  | malta => ⟨429300, 6⟩   -- 0.429300 Maltese liras
  | netherlands => ⟨220371, 5⟩   -- 2.20371 Dutch guilders
  | austria => ⟨137603, 4⟩   -- 13.7603 Austrian schillings
  | portugal => ⟨200482, 3⟩   -- 200.482 Portuguese escudos
  | slovenia => ⟨239640, 3⟩   -- 239.640 Slovenian tolars
  | slovakia => ⟨301260, 4⟩   -- 30.1260 Slovak korunas
  | finland => ⟨594573, 5⟩   -- 5.94573 Finnish marks

/-- Art. 4(1) of Regulation 1103/97: every rate in Regulation 2866/98 has six significant
    figures. -/
theorem rate_sixSignificant (c : Country) : (rate c).SixSignificant := by
  cases c <;> decide

/-- The Bulgarian lev was converted at the rate of the German mark (the currency board peg of
    1 lev to 1 mark, carried over to the euro). -/
theorem rate_BG_eq_DE : rate bulgaria = rate germany := rfl

/-- The Belgian and Luxembourg francs (monetary association) share one rate. -/
theorem rate_BE_eq_LU : rate belgium = rate luxembourg := rfl

/-- The four currencies worth more than one euro: Irish pound, Cyprus pound, Latvian lats,
    Maltese lira (rate below 1, i.e. `mant < 10^dec`). -/
def strongerThanEuro (c : Country) : Bool := (rate c).mant < 10 ^ (rate c).dec

theorem strongerThanEuro_iff (c : Country) :
    strongerThanEuro c = true ↔ c = ireland ∨ c = cyprus ∨ c = latvia ∨ c = malta := by
  cases c <;> decide

/-! ## Conversions (Arts. 4 and 5 of Regulation 1103/97)

Every legacy currency had a legal sub-unit of 1/100 (centime, stotinka, pfennig, penny, lepto,
centesimo, ...). Art. 5 rounds to the nearest sub-unit, or "according to national law or
practice" to a multiple of it, so the conversions take the number `s` of rounding steps per
national unit as a parameter (100: the sub-unit; 1: the unit, as for the lira in practice). -/

/-- National amount, in `1/s` units, of `c` euro cent: `c / 100 × rate`, rounded (Art. 4(3)
    conversion by multiplication by the rate, Art. 5 rounding). -/
def toNationalIn (k : Country) (s c : Nat) : Nat :=
  roundDiv (c * ((rate k).mant * s)) (10 ^ (rate k).dec * 100)

/-- Euro cent for `n` national `1/s` units: division by the rate itself (Art. 4(3): inverse
    rates shall not be used), rounded to the nearest cent (Art. 5). -/
def toEuroIn (k : Country) (s n : Nat) : Nat :=
  roundDiv (n * (10 ^ (rate k).dec * 100)) ((rate k).mant * s)

/-- Conversions at the sub-unit (`s = 100`). -/
def toNational (k : Country) (c : Nat) : Nat := toNationalIn k 100 c
def toEuro (k : Country) (n : Nat) : Nat := toEuroIn k 100 n

/-- Art. 4(4): from currency `a` to currency `b` via an intermediate euro amount rounded to
    `p` decimals (`p ≥ 3`), then converted into `b` and rounded (Art. 5). Amounts in sub-units. -/
def triangulate (p : Nat) (a b : Country) (n : Nat) : Nat :=
  let e := roundDiv (n * (10 ^ (rate a).dec * 10 ^ p)) ((rate a).mant * 100)
  roundDiv (e * ((rate b).mant * 100)) (10 ^ (rate b).dec * 10 ^ p)

/-- Art. 4(4) lawful precisions: not less than three decimals. -/
def LawfulPrecision (p : Nat) : Prop := 3 ≤ p

instance (p : Nat) : Decidable (LawfulPrecision p) := inferInstanceAs (Decidable (3 ≤ p))

/-- A forbidden method (Art. 4(3)): multiplying by an inverse rate `inv / 10^invDec` instead of
    dividing by the conversion rate. -/
def toEuroByInverse (inv invDec n : Nat) : Nat := roundDiv (n * inv) (10 ^ invDec)

/-- Art. 5: conversion is monotone, a larger euro amount never gives a smaller national one. -/
theorem toNationalIn_mono (k : Country) (s : Nat) {c c' : Nat} (h : c ≤ c') :
    toNationalIn k s c ≤ toNationalIn k s c' :=
  roundDiv_mono _ (Nat.mul_le_mul_right _ h)

/-- The same for conversions into euro. -/
theorem toEuroIn_mono (k : Country) (s : Nat) {n n' : Nat} (h : n ≤ n') :
    toEuroIn k s n ≤ toEuroIn k s n' :=
  roundDiv_mono _ (Nat.mul_le_mul_right _ h)

/-- Euro to national currency and back gives the same cent amount whenever one national
    rounding step is worth at most one cent (`10^dec × 100 ≤ mant × s`). -/
theorem euro_roundTrip (k : Country) (s c : Nat)
    (h : 10 ^ (rate k).dec * 100 ≤ (rate k).mant * s) :
    toEuroIn k s (toNationalIn k s c) = c :=
  roundDiv_roundTrip c _ _ (Nat.mul_pos (Nat.pow_pos (by decide)) (by decide)) h

/-- National currency to euro and back gives the same amount whenever one cent is worth at
    most one national rounding step (`mant × s ≤ 10^dec × 100`), e.g. the Irish penny. -/
theorem national_roundTrip (k : Country) (s n : Nat) (hs : 0 < s)
    (h : (rate k).mant * s ≤ 10 ^ (rate k).dec * 100) :
    toNationalIn k s (toEuroIn k s n) = n := by
  have : 0 < (rate k).mant := by have := (rate_sixSignificant k).1; omega
  exact roundDiv_roundTrip n _ _ (Nat.mul_pos this hs) h

/-- For the 17 currencies weaker than the euro, euro amounts survive the round trip through the
    national sub-unit. -/
theorem euro_roundTrip_sub (k : Country) (hk : strongerThanEuro k = false) (c : Nat) :
    toEuro k (toNational k c) = c := by
  apply euro_roundTrip
  unfold strongerThanEuro at hk
  have : ¬ (rate k).mant < 10 ^ (rate k).dec := by simpa using hk
  have := Nat.mul_le_mul_right 100 (Nat.le_of_not_lt this)
  exact this

/-- For the four currencies stronger than the euro, national amounts survive the round trip
    through the euro cent. -/
theorem national_roundTrip_sub (k : Country) (hk : strongerThanEuro k = true) (n : Nat) :
    toNational k (toEuro k n) = n := by
  apply national_roundTrip _ _ _ (by decide)
  unfold strongerThanEuro at hk
  exact Nat.mul_le_mul_right 100 (Nat.le_of_lt (by simpa using hk))

/-- Counterexample: the euro round trip fails for a stronger currency. EUR 0.02 is 1.575 Irish
    pence, rounded to 2 pence, which are EUR 0.0254, rounded to 3 cent. -/
theorem euro_roundTrip_fails_IE : toEuro ireland (toNational ireland 2) = 3 := by decide

/-- Counterexample: the national round trip fails for a weaker currency. DEM 0.03 is
    EUR 0.0153, rounded to 2 cent, which are DEM 0.039, rounded to 4 pfennig. -/
theorem national_roundTrip_fails_DE : toNational germany (toEuro germany 3) = 4 := by decide

/-- Art. 4(3): inverse rates give wrong results. With the inverse of the mark rate to six
    significant figures (0.511292), DEM 30.11 gives EUR 15.40 instead of EUR 15.39 (the exact
    quotient is 15.394998...). -/
theorem inverse_rate_differs_DE :
    toEuro germany 3011 = 1539 ∧ toEuroByInverse 511292 6 3011 = 1540 := by decide

/-- Art. 4(2): the rate shall not be rounded. Rounding the mark rate to 1.96 changes the
    conversion of EUR 0.12 (23.47 pfennig exactly, 23.52 with the rounded rate). -/
theorem rounded_rate_differs :
    toNational germany 12 = 23 ∧ roundDiv (12 * (196 * 100)) (10 ^ 2 * 100) = 24 := by decide

/-- Art. 4(4) leaves a margin: "not less than three decimals" lets two lawful precisions give
    different results. DEM 0.07 is EUR 0.0357904...; with three decimals it becomes EUR 0.036,
    i.e. FRF 0.2361..., rounded to 24 centimes; with six decimals EUR 0.035790 gives
    FRF 0.2347..., 23 centimes. -/
theorem triangulation_precision_matters :
    LawfulPrecision 3 ∧ LawfulPrecision 6 ∧
      triangulate 3 germany france 7 = 24 ∧ triangulate 6 germany france 7 = 23 := by decide

/-- The margin also bites on round amounts: DEM 100 is EUR 51.129188...; with three decimals,
    EUR 51.129 gives FRF 335.38, with six decimals FRF 335.39. -/
theorem triangulation_precision_matters_DEM100 :
    triangulate 3 germany france 10000 = 33538 ∧ triangulate 6 germany france 10000 = 33539 := by
  decide

/-- Art. 4(4) last sentence: a direct cross rate is an "alternative method" that does not
    produce the same results. The cross rate FRF/DEM to six figures, 3.35385, converts DEM 0.07
    into 23 centimes, against 24 by triangulation with three decimals. -/
theorem crossRate_differs :
    roundDiv (7 * 335385) 100000 = 23 ∧ triangulate 3 germany france 7 = 24 := by decide

/-- Lev and mark have the same rate, so triangulating between them with at least three
    decimals is the identity: a mill of a euro is finer than a pfennig or a stotinka. -/
theorem triangulate_BG_DE (p : Nat) (hp : LawfulPrecision p) (n : Nat) :
    triangulate p germany bulgaria n = n := by
  unfold triangulate
  simp only [show rate bulgaria = rate germany from rfl]
  apply roundDiv_roundTrip
  · decide
  · show 195583 * 100 ≤ 10 ^ 5 * 10 ^ p
    have : 10 ^ 3 ≤ 10 ^ p := Nat.pow_le_pow_right (by decide) hp
    have := Nat.mul_le_mul_left (10 ^ 5) this
    exact Nat.le_trans (by decide) this

/-! ## Continuity of legal instruments (Arts. 2 and 3 of Regulation 1103/97) -/

/-- Art. 2(1): one euro for one ECU (spent since 1 January 1999). Amounts in cent. -/
def ecuToEuro (ecuCent : Nat) : Nat := ecuCent

/-- A fixed-interest instrument: principal in sub-units of a national currency and a nominal
    rate in basis points. -/
structure FixedRateInstrument where
  country : Country
  principal : Nat
  rateBp : Nat
  deriving DecidableEq, Repr

/-- Redenomination of the principal into euro cent (Art. 8(4) of Regulation 974/98 and Art. 14). -/
def FixedRateInstrument.principalEuro (i : FixedRateInstrument) : Nat :=
  toEuro i.country i.principal

/-- Art. 3 of Regulation 1103/97 and recital 7: the introduction of the euro does not alter any
    term, in particular the nominal interest rate: redenomination changes only the unit. -/
def FixedRateInstrument.redenominate (i : FixedRateInstrument) : Nat × Nat :=
  (i.principalEuro, i.rateBp)

theorem redenominate_keeps_rate (i : FixedRateInstrument) : i.redenominate.2 = i.rateBp := rfl

/-! ## Regulation 974/98: dates, legal tender, coins -/

/-- Whether the Member State had a phasing-out period (Annex, fourth column). -/
inductive PhasingOut where
  | notApplicable | no | yes
  deriving DecidableEq, Repr

/-- Annex (Art. 1a): euro adoption date. -/
def adoption : Country → Date
  | belgium | germany | spain | france | ireland | italy | luxembourg | netherlands | austria
  | portugal | finland => ⟨1999, 1, 1⟩
  | greece => ⟨2001, 1, 1⟩
  | slovenia => ⟨2007, 1, 1⟩
  | cyprus | malta => ⟨2008, 1, 1⟩
  | slovakia => ⟨2009, 1, 1⟩
  | estonia => ⟨2011, 1, 1⟩
  | latvia => ⟨2014, 1, 1⟩
  | lithuania => ⟨2015, 1, 1⟩
  | croatia => ⟨2023, 1, 1⟩
  | bulgaria => ⟨2026, 1, 1⟩

/-- Art. 2 of Regulation 2866/98: entry into force on 1 January 1999, the adoption date of the
    eleven first participating Member States, so their rates were irrevocably fixed from the
    first day of the euro. -/
def reg2866InForce : Date := ⟨1999, 1, 1⟩

/-- Art. 2 of Regulation 2866/98: no Member State adopted the euro before the Regulation entered
    into force. -/
theorem reg2866_inForce_le_adoption (c : Country) : reg2866InForce ≤ adoption c := by
  cases c <;> decide

/-- Annex: cash changeover date (euro banknotes and coins become legal tender, Art. 1(e)). -/
def changeover : Country → Date
  | belgium | germany | spain | france | ireland | italy | luxembourg | netherlands | austria
  | portugal | finland | greece => ⟨2002, 1, 1⟩
  | k => adoption k

/-- Annex: phasing-out period. -/
def phasingOut : Country → PhasingOut
  | belgium | germany | spain | france | ireland | italy | luxembourg | netherlands | austria
  | portugal | finland | greece => .notApplicable
  | _ => .no

/-- Art. 1(h): the transitional period lasts three years at the most. -/
theorem transitional_le_three_years (k : Country) :
    changeover k ≤ (adoption k).addMonths 36 := by
  cases k <;> decide

/-- Art. 1(i): a phasing-out period can only apply where the euro adoption date and the cash
    changeover date coincide; the Annex marks it "n/a" exactly for the others. -/
theorem phasingOut_column (k : Country) :
    phasingOut k = .notApplicable ↔ adoption k ≠ changeover k := by
  cases k <;> decide

/-- No Member State has used a phasing-out period (Art. 9a). -/
theorem no_phasingOut (k : Country) : phasingOut k ≠ .yes := by cases k <;> decide

/-- Every Member State adopting the euro after the 2002 cash changeover did so "big bang":
    adoption and cash changeover on the same day. -/
theorem late_adopters_bigBang (k : Country) (h : ⟨2002, 1, 1⟩ < adoption k) :
    adoption k = changeover k := by
  cases k <;> first | rfl | exact absurd h (by decide)

/-- Art. 2: on date `t` the currency of `k` is the euro. -/
def isEuroArea (k : Country) (t : Date) : Bool := decide (adoption k ≤ t)

/-- The participating Member States on date `t`. -/
def euroArea (t : Date) : List Country := Country.all.filter (isEuroArea · t)

/-- Art. 10 and 11: euro banknotes and coins are legal tender from the cash changeover date. -/
def euroCashLegalTender (k : Country) (t : Date) : Bool := decide (changeover k ≤ t)

/-- Art. 15(1): the last possible day of legal tender of national banknotes and coins is the day
    before the end of six months from the cash changeover date; national law may shorten it.
    `natEnd` is the first day on which they are no longer legal tender. -/
def ValidDualEnd (k : Country) (natEnd : Date) : Prop :=
  changeover k ≤ natEnd ∧ natEnd ≤ (changeover k).addMonths 6

instance (k : Country) (d : Date) : Decidable (ValidDualEnd k d) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- National banknotes and coins are legal tender before `natEnd` (Arts. 9 and 15(1)). -/
def nationalCashLegalTender (natEnd t : Date) : Bool := decide (t < natEnd)

/-- Bulgarian law ended the legal tender of the lev at the end of 31 January 2026 (one month of
    dual circulation); Croatian law ended that of the kuna at the end of 14 January 2023. -/
def nationalEnd : Country → Option Date
  | bulgaria => some ⟨2026, 2, 1⟩
  | croatia => some ⟨2023, 1, 15⟩
  | _ => none

/-- Both national choices respect the six-month ceiling of Art. 15(1). -/
theorem nationalEnd_valid (k : Country) (d : Date) (h : nationalEnd k = some d) :
    ValidDualEnd k d := by
  cases k <;> simp [nationalEnd] at h <;> subst h <;> decide

/-- During dual circulation both cashes are legal tender: in Bulgaria on 15 January 2026. -/
theorem dual_circulation_BG :
    euroCashLegalTender bulgaria ⟨2026, 1, 15⟩ = true ∧
      nationalCashLegalTender ⟨2026, 2, 1⟩ ⟨2026, 1, 15⟩ = true := by decide

/-- Art. 11, last sentence: apart from the issuing authority and persons designated by the
    issuing Member State, no one is obliged to accept more than 50 coins in a single payment. -/
def mustAcceptCoins (coins : Nat) (issuerOrDesignated : Bool) : Bool :=
  issuerOrDesignated || coins ≤ 50

/-- The 50-coin limit: an ordinary payee may refuse 51 coins, never 50 or fewer. -/
theorem mustAcceptCoins_iff (n : Nat) : mustAcceptCoins n false = true ↔ n ≤ 50 := by
  simp [mustAcceptCoins]

/-- Art. 15(3): free exchange of national cash by credit institutions during dual circulation
    applies in Member States adopting the euro after 1 January 2002. -/
def freeExchangeDuty (k : Country) : Bool := decide (⟨2002, 1, 1⟩ < adoption k)

/-- The duty applies exactly to the big-bang Member States (Greece adopted in 2001). -/
theorem freeExchangeDuty_iff (k : Country) :
    freeExchangeDuty k = true ↔ phasingOut k = .no := by
  cases k <;> decide

/-- Art. 14 and Art. 9a: references to national currency units in existing legal instruments
    are read as references to the euro at the conversion rate, rounded under Regulation
    1103/97: a reference to `n` sub-units of `k`'s former currency means `toEuro k n` cent. -/
def readReference (k : Country) (n : Nat) : Nat := toEuro k n

/-! ## Regulation 729/2014: denominations and technical specifications -/

/-- Art. 1: eight denominations from 1 cent to 2 euro. -/
inductive Denomination where
  | c1 | c2 | c5 | c10 | c20 | c50 | e1 | e2
  deriving DecidableEq, Repr

namespace Denomination

def all : List Denomination := [c1, c2, c5, c10, c20, c50, e1, e2]

theorem mem_all (d : Denomination) : d ∈ all := by cases d <;> decide

/-- Face value in cent. -/
def face : Denomination → Nat
  | c1 => 1 | c2 => 2 | c5 => 5 | c10 => 10 | c20 => 20 | c50 => 50 | e1 => 100 | e2 => 200

/-- Annex I: diameter in hundredths of a millimetre. -/
def diameter : Denomination → Nat
  | e2 => 2575 | e1 => 2325 | c50 => 2425 | c20 => 2225 | c10 => 1975 | c5 => 2125
  | c2 => 1875 | c1 => 1625

/-- Annex I: thickness in hundredths of a millimetre. -/
def thickness : Denomination → Nat
  | e2 => 220 | e1 => 233 | c50 => 238 | c20 => 214 | c10 => 193 | c5 => 167 | c2 => 167
  | c1 => 167

/-- Annex I: weight in tenths of a gram. -/
def weight : Denomination → Nat
  | e2 => 85 | e1 => 75 | c50 => 78 | c20 => 57 | c10 => 41 | c5 => 39 | c2 => 30 | c1 => 23

/-- Annex I: edge. -/
inductive Edge where
  | lettering | interruptedMilled | fineScallops | plain | smooth | smoothGroove
  deriving DecidableEq, Repr

def edge : Denomination → Edge
  | e2 => .lettering | e1 => .interruptedMilled | c50 => .fineScallops | c20 => .plain
  | c10 => .fineScallops | c5 => .smooth | c2 => .smoothGroove | c1 => .smooth

/-- Annex I: the 20 cent coin has the "Spanish flower" shape, all others are round. -/
def spanishFlower (d : Denomination) : Bool := d == c20

end Denomination

open Denomination

/-- Art. 1: eight denominations. -/
theorem eight_denominations : Denomination.all.length = 8 := rfl

/-- The face values of the series. -/
theorem faces : Denomination.all.map face = [1, 2, 5, 10, 20, 50, 100, 200] := rfl

/-- Size does not follow value: the 5 cent coin is larger than the 10 cent coin, the 50 cent
    coin larger than the 1 euro coin. -/
theorem diameter_not_monotone :
    face c5 < face c10 ∧ diameter c10 < diameter c5 ∧
      face c50 < face e1 ∧ diameter e1 < diameter c50 := by decide

/-- The 2 euro coin is the largest and heaviest coin. -/
theorem e2_largest (d : Denomination) : diameter d ≤ diameter e2 ∧ weight d ≤ weight e2 := by
  cases d <;> decide

/-- Art. 9(3): commemorative coins may only have a face value of 2 euro. -/
def commemorativeFaceOk (d : Denomination) : Bool := d == e2

/-- Art. 7: changes of the national side of regular coins once every 15 years, save changes to
    prevent counterfeiting or a change of the Head of State shown on the coin (not a temporary
    vacancy or provisional occupation). -/
def designChangeAllowed (lastChangeYear year : Nat) (antiCounterfeit headOfStateChanged : Bool) :
    Bool :=
  decide (lastChangeYear + 15 ≤ year) || antiCounterfeit || headOfStateChanged

/-- Art. 7(1): without a special reason, a design changed in year `y` can next change in
    `y + 15`, not earlier. -/
theorem designChange_fifteen (y z : Nat) :
    designChangeAllowed y z false false = true ↔ y + 15 ≤ z := by
  simp [designChangeAllowed]

/-- Art. 8 and Art. 11(b): end of the transitional period for designs in use on 19 June 2012. -/
def designTransitionEnd : Date := ⟨2062, 6, 20⟩

/-- Art. 10(3): draft designs are submitted "in principle" at least three months before the
    planned issue date. -/
def timelySubmission (submission issue : Date) : Bool := decide (submission.addMonths 3 ≤ issue)

/-- Art. 10(4) to 10(6): last day for reasoned objections and the Commission's negative
    assessment (seven days following the submission, Regulation 1182/71), as a day number. -/
def objectionDeadline (hol : List Date) (submission : Date) : Nat :=
  Reg1182_71.periodEnd hol submission (.days 7)

/-- Art. 10(6): absent objection and negative assessment, approval is deemed adopted on the day
    following the expiry of the time limit. -/
def deemedApproval (hol : List Date) (submission : Date) : Date :=
  Date.ofDays (objectionDeadline hol submission + 1)

/-- The deemed approval never comes before the eighth day after the submission. -/
theorem deemedApproval_after (hol : List Date) (submission : Date) :
    submission.toDays + 8 ≤ objectionDeadline hol submission + 1 := by
  have := Reg1182_71.days_le_periodEnd hol submission 7
  unfold objectionDeadline
  omega

/-! ## Regulation 2182/2004: medals and tokens similar to euro coins -/

/-- Annex II, Section 1: the reference band, diameter 19.00 to 28.00 mm and edge height 7 % to
    12 % of the diameter (hundredths of a millimetre). -/
def inReferenceBand (diam edgeH : Nat) : Bool :=
  decide (1900 ≤ diam ∧ diam ≤ 2800 ∧ 7 * diam ≤ 100 * edgeH ∧
    100 * edgeH ≤ 12 * diam)

/-- Annex II, Section 2: the five diameter and edge-height ranges. -/
def section2Ranges : List ((Nat × Nat) × (Nat × Nat)) :=
  [((1945, 2005), (163, 223)), ((2195, 2255), (184, 244)), ((2295, 2355), (203, 263)),
   ((2395, 2455), (208, 268)), ((2545, 2605), (190, 250))]

def inSection2 (diam edgeH : Nat) : Bool :=
  section2Ranges.any fun ((d1, d2), (h1, h2)) =>
    decide (d1 ≤ diam ∧ diam ≤ d2 ∧ h1 ≤ edgeH ∧ edgeH ≤ h2)

/-- Annex II, Section 3: the diameter and metal-property ranges. `cond` in hundredths of a
    per cent IACS, `mag` in tenths of μVs.cm. The exception "unless the medal or token is of
    single alloy and its magnetic moment is outside 1.0 to 7.0" takes the object out of the
    range. -/
def inSection3 (diam cond : Nat) (singleAlloy : Bool) (mag : Nat) : Bool :=
  let magExcepted := singleAlloy && !decide (10 ≤ mag ∧ mag ≤ 70)
  let between (lo hi : Nat) := decide (lo ≤ cond ∧ cond ≤ hi)
  if 1900 ≤ diam ∧ diam ≤ 2194 then between 1400 1800
  else if 2195 ≤ diam ∧ diam ≤ 2455 then
    between 1400 1800 || (between 450 650 && !magExcepted)
  else if 2456 ≤ diam ∧ diam ≤ 2605 then
    between 1500 1800 || (between 1300 1500 && !magExcepted)
  else if 2606 ≤ diam ∧ diam ≤ 2800 then between 1300 1500 && !magExcepted
  else false

/-- Art. 1(d): gold, silver, platinum: millesimal fineness at least 375, 500, 850. -/
inductive Metal where
  | gold | silver | platinum | other
  deriving DecidableEq, Repr

def precious (m : Metal) (fineness : Nat) : Bool :=
  match m with
  | .gold => decide (375 ≤ fineness)
  | .silver => decide (500 ≤ fineness)
  | .platinum => decide (850 ≤ fineness)
  | .other => false

/-- A medal or token (Art. 1(c)). -/
structure Medal where
  diameter : Nat
  edgeHeight : Nat
  /-- Art. 2(1)(a): the terms "euro", "euro cent" or the euro symbol. -/
  euroTerms : Bool
  /-- Art. 3(1): an associated nominal value. -/
  nominalValue : Bool
  /-- Art. 2(1)(c)(i) to (iv): a design similar to euro coin designs, national sovereignty
      symbols, the edge, or the euro symbol. -/
  similarDesign : Bool
  /-- Art. 3(2)(a): central hole diameter (hundredths of a millimetre), 0 if none. -/
  hole : Nat
  /-- Art. 3(2)(a): number of edges if polygonal, 0 if round. -/
  polygonEdges : Nat
  metal : Metal
  fineness : Nat
  conductivity : Nat
  singleAlloy : Bool
  magneticMoment : Nat
  /-- Art. 4: Commission authorisation to use the terms or the symbol. -/
  authorised : Bool
  deriving DecidableEq, Repr

namespace Medal

def inBand (m : Medal) : Bool := inReferenceBand m.diameter m.edgeHeight

def outsideSection3 (m : Medal) : Bool :=
  !inSection3 m.diameter m.conductivity m.singleAlloy m.magneticMoment

/-- Art. 3(1): terms without nominal value, outside the band, no similar design. -/
def exemptTerms (m : Medal) : Bool := !m.nominalValue && !m.inBand && !m.similarDesign

/-- Art. 3(2): exemptions for medals inside the reference band. -/
def exemptSize (m : Medal) : Bool :=
  ((decide (600 < m.hole) || decide (3 ≤ m.polygonEdges ∧ m.polygonEdges ≤ 6))
      && m.outsideSection3)
    || precious m.metal m.fineness
    || (!inSection2 m.diameter m.edgeHeight && m.outsideSection3)

/-- Art. 2(1) with Arts. 3 and 4: production, sale, import and distribution are prohibited. -/
def prohibited (m : Medal) : Bool :=
  (m.euroTerms && !m.exemptTerms && !m.authorised)
    || (m.inBand && !m.exemptSize)
    || m.similarDesign

/-- Art. 2(1)(c): no exemption saves a medal with a design similar to euro coins. -/
theorem similarDesign_prohibited (m : Medal) (h : m.similarDesign = true) :
    m.prohibited = true := by
  simp [prohibited, h]

/-- A medal without euro terms or similar design, outside the reference band, is lawful. -/
theorem outside_band_lawful (m : Medal) (h1 : m.euroTerms = false) (h2 : m.inBand = false)
    (h3 : m.similarDesign = false) : m.prohibited = false := by
  simp [prohibited, h1, h2, h3]

end Medal

/-- Every euro coin from 5 cent up has a size inside the reference band; the 1 and 2 cent coins,
    below 19 mm, are outside it. -/
theorem coins_in_band (d : Denomination) :
    inReferenceBand (diameter d) (thickness d) = true ↔ d ≠ c1 ∧ d ≠ c2 := by
  cases d <;> decide

/-- The Section 2 ranges are the 10 cent, 20 cent, 1 euro, 50 cent and 2 euro coins' diameter
    and thickness, plus or minus 0.30 mm. -/
theorem section2_is_coins :
    section2Ranges = [c10, c20, e1, c50, e2].map fun d =>
      ((diameter d - 30, diameter d + 30), (thickness d - 30, thickness d + 30)) := by decide

/-- Art. 5: medals issued before 21 December 2004 could be used until the end of 2009. -/
def oldMedalsUsableUntil : Date := ⟨2009, 12, 31⟩

/-! ## Regulation 651/2012: issuance of euro coins -/

/-- Art. 3(2): circulation coins put on the market above face value: at most 5 % of the
    cumulated net value and of the cumulated net volume issued by the Member State. -/
def aboveFaceOk (valueAbove totalValue volumeAbove totalVolume : Nat) : Bool :=
  decide (20 * valueAbove ≤ totalValue ∧ 20 * volumeAbove ≤ totalVolume)

/-- Art. 4(2): the number of coins of one commemorative issue is within the higher of the two
    ceilings: (a) 0.1 % (2.0 % if raised) of the cumulated net number of 2 euro coins of all
    euro Member States, (b) 5.0 % of those of the issuing Member State, both counted up to the
    beginning of the year before the year of issue. -/
def commemorativeVolumeOk (n allEuro national : Nat) (raised : Bool) : Bool :=
  decide ((if raised then 1000 * n ≤ 20 * allEuro else 1000 * n ≤ allEuro) ∨
    100 * n ≤ 5 * national)

/-- The ceiling as a number of coins (rounded down). -/
def commemorativeCeiling (allEuro national : Nat) (raised : Bool) : Nat :=
  max (if raised then 20 * allEuro / 1000 else allEuro / 1000) (5 * national / 100)

/-- The test and the ceiling agree: an issue is lawful iff it does not exceed the ceiling. -/
theorem commemorativeVolumeOk_iff (n allEuro national : Nat) (raised : Bool) :
    commemorativeVolumeOk n allEuro national raised = true ↔
      n ≤ commemorativeCeiling allEuro national raised := by
  unfold commemorativeVolumeOk commemorativeCeiling
  cases raised <;> simp only [decide_eq_true_eq, Bool.false_eq_true, ite_false, ite_true] <;>
    rw [Nat.max_def] <;> split <;> omega

/-- The raised ceiling is never lower than the ordinary one. -/
theorem raised_ceiling_ge (allEuro national : Nat) :
    commemorativeCeiling allEuro national false ≤ commemorativeCeiling allEuro national true := by
  unfold commemorativeCeiling
  simp only [Bool.false_eq_true, ite_false, ite_true]
  have : allEuro / 1000 ≤ 20 * allEuro / 1000 := Nat.div_le_div_right (by omega)
  omega

/-- Art. 4(2)(a): after an issue under the raised ceiling in year `y`, no other raised issue in
    the subsequent four years. -/
def raisedAllowed (lastRaised : Option Nat) (year : Nat) : Bool :=
  match lastRaised with
  | none => true
  | some y => decide (y + 4 < year)

/-- Art. 4(1): at most two commemorative coins per year, not counting collective issues and
    issues on a vacancy or provisional occupation of the function of Head of State. -/
inductive CommemorativeKind where
  | national | collective | headOfStateVacancy
  deriving DecidableEq, Repr

def commemorativeCountOk (issues : List CommemorativeKind) : Bool :=
  decide ((issues.filter (· == .national)).length ≤ 2)

/-- Art. 5(2): collector coins must differ from circulation coins. `colour`, `diam`, `weight`
    say whether that characteristic differs significantly (outside the tolerance ranges). -/
def collectorCoinOk (faceCent : Nat) (similarToCommonSide easilyDifferentiated colour diam
    weight scallopsOrFlower : Bool) : Bool :=
  !(Denomination.all.map face).contains faceCent
    && !similarToCommonSide && easilyDifferentiated
    && decide (2 ≤ [colour, diam, weight].count true)
    && !scallopsOrFlower

/-- Art. 5(2)(a): a collector coin cannot have the face value of a circulation coin. -/
theorem collector_face_differs (d : Denomination) (a b c x y z : Bool) :
    collectorCoinOk (face d) a b c x y z = false := by
  cases d <;> simp [collectorCoinOk, Denomination.all, face]

/-! ## Regulation 1214/2011: cross-border transport of euro cash by road -/

/-- Art. 1(b): the Regulation covers a CIT vehicle's day when at most 20 % of the value carried
    is non-euro cash and either the majority of its deliveries and pick-ups are in the host
    Member State, or it is point-to-point transport between two participating Member States. -/
def citInScope (hostStops totalStops nonEuroValue totalValue : Nat)
    (pointToPointCrossBorder : Bool) : Bool :=
  decide (5 * nonEuroValue ≤ totalValue)
    && (pointToPointCrossBorder || decide (totalStops < 2 * hostStops))

/-- Art. 2: transports between central banks, printing works and mints, escorted by military or
    police (for coins only: also private security staff in separate vehicles), are excluded. -/
def citExcluded (centralBankChain onlyCoins militaryOrPolice privateEscort : Bool) : Bool :=
  centralBankChain && (militaryOrPolice || (onlyCoins && privateEscort))

/-- Art. 1(h): daytime is 06.00 to 22.00 (minutes after midnight). -/
def daytime (t : Nat) : Bool := decide (360 ≤ t ∧ t ≤ 1320)

/-- Art. 3: a journey is lawful if it is in daytime, starts from and returns to the Member State
    of origin on the same day; point-to-point transport may run in a 24-hour slot where all
    Member States concerned allow night transport. -/
def journeyOk (start finish : Nat) (sameDayReturn pointToPoint nightAllowedEverywhere : Bool) :
    Bool :=
  (daytime start && daytime finish && sameDayReturn) || (pointToPoint && nightAllowedEverywhere)

/-- Art. 4(2): a licence is valid for 5 years. -/
def licenceExpiry (issue : Date) : Date := issue.addMonths 60

/-- Art. 4(2)(a) to (d): conditions for the licence. -/
def licenceGranted (approvedAtHome noApprovalProcedure : Bool) (monthsExperience : Nat)
    (cleanRecord goodRepute insured compliant : Bool) : Bool :=
  (approvedAtHome || (noApprovalProcedure && decide (24 ≤ monthsExperience) && cleanRecord))
    && goodRepute && insured && compliant

/-- Art. 5(1): CIT security staff requirements: clean record, medical certificate, at least 200
    hours of initial training (firearms training not counted), further training at least every
    3 years. -/
def staffOk (cleanRecord medical : Bool) (trainingHours firearmsHours : Nat)
    (lastTraining today : Date) : Bool :=
  cleanRecord && medical && decide (200 ≤ trainingHours - firearmsHours)
    && decide (today ≤ lastTraining.addMonths 36)

/-- Art. 5(2): one crew member with at least A1 in the languages of the transit and host
    Member States, and radio contact with someone at least B1. -/
inductive CEFR where
  | none | A1 | A2 | B1 | B2 | C1 | C2
  deriving DecidableEq, Repr

def CEFR.rank : CEFR → Nat
  | .none => 0 | .A1 => 1 | .A2 => 2 | .B1 => 3 | .B2 => 4 | .C1 => 5 | .C2 => 6

def languageOk (crew : List CEFR) (controlCentre : CEFR) : Bool :=
  crew.any (fun l => decide (1 ≤ l.rank)) && decide (3 ≤ controlCentre.rank)

/-- Art. 6(2): what the law of the territory says on armed CIT staff. -/
inductive WeaponsLaw where
  | forbidden | allowed | required
  deriving DecidableEq, Repr

/-- Art. 6(2): weapons in the strong-box when entering a territory that forbids arms; they may
    be taken out where allowed, and must be where required. `inBox` is the state of the box. -/
def weaponsOk (law : WeaponsLaw) (inBox : Bool) : Bool :=
  match law with
  | .forbidden => inBox
  | .allowed => true
  | .required => !inBox

/-- Art. 6(5): the contact point decides on a weapons licence within 3 months of a complete
    application. -/
def weaponsLicenceDeadline (complete : Date) : Date := complete.addMonths 3

/-- Art. 12(1): the granting authority is told at least 2 months before cross-border activity
    starts. -/
def timelyNotice (notice start : Date) : Bool := decide (notice.addMonths 2 ≤ start)

/-- The transport options of Arts. 14 to 20. -/
inductive TransportOption where
  | art14UnarmouredOrdinaryIBNS
  | art15UnarmouredMarkedIBNS
  | art16CabinArmouredIBNS
  | art17FullyArmouredNoIBNS
  | art18FullyArmouredIBNS
  | art19CoinsUnarmoured
  | art20CoinsCabinArmoured
  deriving DecidableEq, Repr

namespace TransportOption

def all : List TransportOption :=
  [art14UnarmouredOrdinaryIBNS, art15UnarmouredMarkedIBNS, art16CabinArmouredIBNS,
   art17FullyArmouredNoIBNS, art18FullyArmouredIBNS, art19CoinsUnarmoured,
   art20CoinsCabinArmoured]

theorem mem_all (o : TransportOption) : o ∈ all := by cases o <;> decide

/-- Options for banknotes (Arts. 14 to 18) and for coins only (Arts. 19 and 20). -/
def forCoins : TransportOption → Bool
  | art19CoinsUnarmoured | art20CoinsCabinArmoured => true
  | _ => false

/-- Minimum CIT security staff per vehicle. -/
def minStaff : TransportOption → Nat
  | art17FullyArmouredNoIBNS => 3
  | _ => 2

end TransportOption

/-- Armouring of a CIT vehicle. -/
inductive Armour where
  | none | cabin | full
  deriving DecidableEq, Repr

/-- A CIT vehicle and its crew on a trip. -/
structure CITVehicle where
  armour : Armour
  ibns : Bool
  ordinaryAppearance : Bool
  ibnsMarkings : Bool
  coinMarkings : Bool
  vestsForAll : Bool
  staff : Nat
  uniforms : Bool
  onlyCoins : Bool
  deriving DecidableEq, Repr

open TransportOption in
/-- Arts. 14 to 20: the conditions of each option. -/
def complies (o : TransportOption) (v : CITVehicle) : Bool :=
  decide (o.minStaff ≤ v.staff) &&
  match o with
  | art14UnarmouredOrdinaryIBNS =>
      v.armour == .none && v.ibns && v.ordinaryAppearance && !v.uniforms
  | art15UnarmouredMarkedIBNS => v.armour == .none && v.ibns && v.ibnsMarkings
  | art16CabinArmouredIBNS => v.armour == .cabin && v.ibns && v.ibnsMarkings && v.vestsForAll
  | art17FullyArmouredNoIBNS => v.armour == .full && !v.ibns && v.vestsForAll
  | art18FullyArmouredIBNS => v.armour == .full && v.ibns && v.ibnsMarkings && v.vestsForAll
  | art19CoinsUnarmoured => v.armour == .none && v.onlyCoins && v.ordinaryAppearance && !v.uniforms
  | art20CoinsCabinArmoured =>
      v.armour == .cabin && v.onlyCoins && v.coinMarkings && v.vestsForAll

/-- Every option requires at least two CIT security staff. -/
theorem complies_two_staff (o : TransportOption) (v : CITVehicle) (h : complies o v = true) :
    2 ≤ v.staff := by
  unfold complies at h
  have h1 : o.minStaff ≤ v.staff := of_decide_eq_true ((Bool.and_eq_true _ _).mp h).1
  have : 2 ≤ o.minStaff := by cases o <;> decide
  omega

/-- Art. 17: a fully armoured vehicle without IBNS needs three staff; two are not enough. -/
theorem art17_three_staff (v : CITVehicle) (h : v.staff = 2) :
    complies .art17FullyArmouredNoIBNS v = false := by
  simp [complies, TransportOption.minStaff, h]

/-- Art. 13: a Member State's arrangements are valid if it allows at least one banknote option,
    the Art. 17 option (always applicable to point-to-point transport), and at least one coin
    option. -/
def arrangementsOk (allowed : List TransportOption) : Bool :=
  allowed.any (fun o => !o.forCoins) && allowed.contains .art17FullyArmouredNoIBNS
    && allowed.any TransportOption.forCoins

/-- Art. 13(3): mixed transports of banknotes and coins follow the banknote arrangements. -/
def availableOptions (allowed : List TransportOption) (onlyCoins : Bool) : List TransportOption :=
  allowed.filter fun o => if onlyCoins then o.forCoins else !o.forCoins

/-- Art. 13(5): arrangements take effect one month after publication of the information notice. -/
def arrangementsEffective (publication : Date) : Date := publication.addMonths 1

/-- Art. 22(1): suspension of the licence for 2 weeks to 2 months (days, with two months taken
    from the starting date), prohibition to reapply for up to 5 years. -/
def suspensionOk (start finish : Date) : Bool :=
  decide (start.toDays + 14 ≤ finish.toDays ∧ finish ≤ start.addMonths 2)

def reapplicationBanOk (years : Nat) : Bool := decide (years ≤ 5)

/-- Art. 22(3): a host or transit Member State may suspend for at most 2 months. -/
def hostSuspensionOk (start finish : Date) : Bool := decide (finish ≤ start.addMonths 2)

/-- Art. 23: temporary emergency measures for at most 4 weeks; prolongation needs prior
    Commission authorisation, decided within 72 hours. -/
def emergencyOk (days : Nat) (commissionAuthorised : Bool) : Bool :=
  decide (days ≤ 28) || commissionAuthorised

/-- Art. 24: the daily pay is the highest of the origin wage and the host minimum rates higher
    than it, for the whole working day. -/
def dailyPay (originWage : Nat) (hostMinima : List Nat) : Nat :=
  hostMinima.foldl max originWage

theorem dailyPay_ge_origin (w : Nat) (hs : List Nat) : w ≤ dailyPay w hs := by
  unfold dailyPay
  induction hs generalizing w with
  | nil => exact Nat.le_refl _
  | cons h t ih => exact Nat.le_trans (Nat.le_max_left w h) (ih (max w h))

/-- Art. 24: the pay is at least every host minimum rate. -/
theorem dailyPay_ge_host (w : Nat) (hs : List Nat) (h : Nat) (hm : h ∈ hs) :
    h ≤ dailyPay w hs := by
  unfold dailyPay
  induction hs generalizing w with
  | nil => cases hm
  | cons x t ih =>
    simp only [List.foldl_cons]
    rcases List.mem_cons.mp hm with rfl | hm'
    · exact Nat.le_trans (Nat.le_max_right w h) (dailyPay_ge_origin (max w h) t)
    · exact ih (max w x) hm'

/-- Art. 24, second paragraph: over 100 working days in a calendar year in a host Member State,
    Directive 96/71/EC applies in full. -/
def fullPostingRules (workingDaysInHost : Nat) : Bool := decide (100 < workingDaysInHost)

/-- Art. 26: Commission reports by 1 December 2016 and every 5 years thereafter. -/
def reviewDate (n : Nat) : Date := ⟨2016 + 5 * n, 12, 1⟩

/-- Art. 7(4): written evidence of IBNS approval within 48 hours of a request. -/
def ibnsEvidenceHours : Nat := 48

/-! ## Regulation 2021/840: Pericles IV -/

/-- Art. 1: the programme period. -/
def periclesStart : Date := ⟨2021, 1, 1⟩
def periclesEnd : Date := ⟨2027, 12, 31⟩

def inPericlesPeriod (t : Date) : Bool := decide (periclesStart ≤ t ∧ t ≤ periclesEnd)

/-- Art. 3(1): the financial envelope, EUR 6 193 284 in current prices. -/
def periclesEnvelope : Nat := 6193284

/-- Art. 8: maximum grant in cent for eligible costs in cent: 75 %, or 90 % in exceptional and
    duly justified cases defined in the work programme (rounded down). -/
def periclesMaxGrant (eligibleCosts : Nat) (exceptional : Bool) : Nat :=
  eligibleCosts * (if exceptional then 90 else 75) / 100

/-- Art. 8: the grant never exceeds the eligible costs, nor the applicable rate. -/
theorem periclesMaxGrant_le (c : Nat) (e : Bool) :
    periclesMaxGrant c e ≤ c ∧ 100 * periclesMaxGrant c e ≤ c * (if e then 90 else 75) := by
  unfold periclesMaxGrant
  constructor
  · cases e <;> simp only [Bool.false_eq_true, ite_false, ite_true] <;> omega
  · have := Nat.div_mul_le_self (c * (if e then 90 else 75)) 100
    rw [Nat.mul_comm] at this; exact this

/-- Art. 7(2): the purchase of equipment shall not be the sole component of a grant. -/
def grantComponentsOk (equipment otherActions : Bool) : Bool := !equipment || otherActions

/-- Art. 9: only competent national authorities (Art. 2(b) of Regulation 1338/2001) are
    eligible for funding. -/
def periclesEligible (competentNationalAuthority : Bool) : Bool := competentNationalAuthority

/-- Art. 13(1): the mid-term evaluation is due no later than four years after the start of
    implementation; Art. 13(2): the final evaluation no later than two years after the end of
    the period. -/
def midTermEvaluationDeadline : Date := periclesStart.addMonths 48
def finalEvaluationDeadline : Date := ⟨2029, 12, 31⟩

theorem pericles_evaluation_dates :
    midTermEvaluationDeadline = ⟨2025, 1, 1⟩ ∧ periclesEnd < finalEvaluationDeadline := by
  decide

/-- Art. 11(2): delegated powers from 1 January 2021 to 31 December 2027; Art. 11(6): objection
    period of three months, extendable by three. -/
def objectionPeriodMonths (extended : Bool) : Nat := if extended then 6 else 3

/-! ## Regulation 1103/97: definitions and entry into force (Arts. 1 and 6) -/

/-- Art. 1, first indent: the kinds of legal instrument. Banknotes and coins are excluded as
    payment instruments. -/
inductive Instrument1103 where
  | legislation
  | administrativeAct
  | judicialDecision
  | contract
  | unilateralAct
  | paymentInstrument
  | banknotesAndCoins
  | otherWithLegalEffect
  deriving DecidableEq, Repr

def Instrument1103.isLegalInstrument : Instrument1103 → Bool
  | .banknotesAndCoins => false
  | _ => true

/-- Art. 1, second indent: a participating Member State is one that adopts the single currency
    (on the adoption date of the Annex to Regulation 974/98). -/
def participatingOn (c : Country) (d : Date) : Bool := decide (adoption c ≤ d)

/-- Art. 1, fourth indent (as amended by 2595/2000): national currency units are those defined
    on the day before the start of the third stage, or the day before the euro replaces the
    currency of a later adopter. -/
def nationalUnitDefinedOn (c : Country) : Date := Date.ofDays ((adoption c).toDays - 1)

/-- Art. 1: for the first eleven, the national currency unit is as defined on
    31 December 1998; for Bulgaria, on 31 December 2025. -/
theorem nationalUnit_dates :
    nationalUnitDefinedOn .france = ⟨1998, 12, 31⟩ ∧
      nationalUnitDefinedOn .bulgaria = ⟨2025, 12, 31⟩ := by decide

/-- Art. 1, third indent: the conversion rates are those fixed by the Council (Regulation
    2866/98), the `rate` table above. -/
theorem conversionRates_fixed (c : Country) : (rate c).SixSignificant := by
  cases c <;> decide

/-- Art. 6: entry into force on the day following publication (OJ L 162, 19.6.1997). -/
def reg1103InForce : Date := (⟨1997, 6, 19⟩ : Date).addDays 1

theorem reg1103InForce_eq : reg1103InForce = ⟨1997, 6, 20⟩ := by decide

/-! ### Art. 17 of 31998R0974: entry into force -/

/-- Art. 17 of 31998R0974: entry into force on 1 January 1999, that is 1 January 1999. -/
def art17EntryIntoForce : EuLaw.Time.Date := ⟨1999, 1, 1⟩

/-! ### Art. 7 of 32012R0651: entry into force -/

/-- Art. 7 of 32012R0651: publication in the Official Journal on 27 July 2012. -/
def art7Publication : EuLaw.Time.Date := ⟨2012, 7, 27⟩

/-- Art. 7 of 32012R0651: entry into force on the twentieth day following its publication, that is 16 August 2012. -/
def art7EntryIntoForce : EuLaw.Time.Date := ⟨2012, 8, 16⟩

/-! ### Art. 17 of 32021R0840: entry into force -/

/-- Art. 17 of 32021R0840: publication in the Official Journal on 27 May 2021. -/
def art17Publication : EuLaw.Time.Date := ⟨2021, 5, 27⟩

/-- Art. 17 of 32021R0840: entry into force on the day of its publication, that is 27 May 2021. -/
def art17EntryIntoForce32021R0840 : EuLaw.Time.Date := ⟨2021, 5, 27⟩

/-- Art. 17 of 32021R0840: it applies from 1 January 2021. -/
def art17Application : EuLaw.Time.Date := ⟨2021, 1, 1⟩

/-! ### Art. 15 of 32021R0840: repeal -/

/-- Art. 15 of 32021R0840: Regulation (EU) No 331/2014 is repealed with effect from 1 January 2021. -/
def art15Repealed : String := "Regulation (EU) No 331/2014"

/-- Art. 15 of 32021R0840: the repeal takes effect on 1 January 2021. -/
def art15RepealEffective : EuLaw.Time.Date := ⟨2021, 1, 1⟩

/-! ## Regulation 2182/2004: definitions, sanctions, applicability, entry into force
    (Arts. 1, 6, 7 and 8) -/

/-- Art. 1(a): the euro is the currency of the participating Member States (Regulation 974/98,
    `Country`) and of participating third countries with a monetary agreement with the Union. -/
inductive EuroTerritory where
  | memberState (c : Country)
  | thirdCountryWithAgreement (name : String)
  deriving DecidableEq, Repr

/-- The third countries with a monetary agreement (Monaco, San Marino, Vatican City, Andorra). -/
def agreementCountries : List String := ["Monaco", "San Marino", "Vatican City", "Andorra"]

def euroIsLegalCurrency : EuroTerritory → Bool
  | .memberState _ => true
  | .thirdCountryWithAgreement n => agreementCountries.contains n

/-- Art. 1(b): the euro symbol of Annex I. -/
def euroSymbol : String := "€"

/-- Art. 1(c): an object is a medal or token if metallic, not a blank for coins, with the
    appearance or technical properties of a coin, and not issued under any coinage law (so not
    legal tender). -/
def isMedalOrToken (metallic coinBlank coinLike issuedAsCoin : Bool) : Bool :=
  metallic && !coinBlank && coinLike && !issuedAsCoin

/-- Art. 1(e): the ETSC, established by Commission Decision of 29 October 2004. -/
def etscEstablished : Date := ⟨2004, 10, 29⟩

/-- Art. 6(1): sanctions effective, proportionate and dissuasive; Art. 6(2): national rules
    by 1 July 2005, notified forthwith. -/
def sanctionsRulesBy : Date := ⟨2005, 7, 1⟩

def art6Compliant (effective proportionate dissuasive : Bool) (adopted : Date)
    (commissionInformed : Bool) : Bool :=
  effective && proportionate && dissuasive && decide (adopted ≤ sanctionsRulesBy) &&
    commissionInformed

/-- Art. 7: the Regulation applies in the participating Member States of Regulation 974/98
    (Regulation 2183/2004 extends it to the others). -/
def reg2182Applies (s : EuroTerritory) : Bool :=
  match s with
  | .memberState _ => true
  | .thirdCountryWithAgreement _ => false

/-- Art. 8: published in OJ L 373 of 21 December 2004, in force the day after. -/
def reg2182Published : Date := ⟨2004, 12, 21⟩
def reg2182InForce : Date := reg2182Published.addDays 1

end EuLaw.Economy.Euro
