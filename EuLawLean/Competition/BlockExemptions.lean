import EuLawLean.Time.Reg1182_71
import EuLawLean.Competition.Antitrust

/-!
# Block exemption enabling regulations and the block exemption regulations adopted under them

Council enabling acts (empowering the Commission to apply Art. 101(3) TFEU by regulation):

* Regulation No 19/65/EEC of 2 March 1965 (vertical agreements and licences), OJ 36, 6.3.1965,
  p. 533, as amended by Regulation (EC) No 1215/1999 and Regulation (EC) No 1/2003; latest
  consolidated version 01965R0019-20040501 (CELLAR, retrieved 10 December 2026).
* Regulation (EEC) No 2821/71 of 20 December 1971 (standards, research and development,
  specialisation), OJ L 285, 29.12.1971, p. 46, as amended by Regulation 1/2003; consolidated
  version 01971R2821-20040501.
* Regulation (EEC) No 1534/91 of 31 May 1991 (insurance), OJ L 143, 7.6.1991, p. 1, as amended
  by Regulation 1/2003; consolidated version 01991R1534-20040501.
* Regulation (EC) No 246/2009 of 26 February 2009 (liner shipping consortia), OJ L 79,
  25.3.2009, p. 1, a codification of Regulation (EEC) No 479/92 (repealed by its Art. 7);
  never amended.

Regulation 1/2003 deleted the withdrawal articles of the enabling acts (Art. 7 of 19/65 as
amended, Art. 7 of 2821/71 and 1534/91); withdrawal now follows Art. 29 of Regulation 1/2003.
The transitional articles on agreements existing on 13 March 1962 or on accession dates
(Art. 4 of each act) and the reporting duties (Art. 8 of 19/65, Art. 8 of 1534/91) are spent.

## Status on 10 December 2026

All four enabling acts are in force (CELLAR: in force, no end of validity, which is right: an
enabling act does not lapse when no regulation is in force under it). The block exemption
regulations in force under them, checked against the texts in CELLAR:

| Enabling act | BER in force | Period |
|---|---|---|
| 19/65, Art. 1(1)(a) | Vertical BER (EU) 2022/720 | 1.6.2022 to 31.5.2034 |
| 19/65, Art. 1(1)(a) | Motor vehicle BER (EU) No 461/2010 as amended by (EU) 2023/822 | to 31.5.2028 |
| 19/65, Art. 1(1)(b) | TTBER (EU) 2026/877, replacing (EU) No 316/2014 | 1.5.2026 to 30.4.2038 |
| 2821/71, Art. 1(1)(b) | R&D BER (EU) 2023/1066 | 1.7.2023 to 30.6.2035 |
| 2821/71, Art. 1(1)(c) | Specialisation BER (EU) 2023/1067 | 1.7.2023 to 30.6.2035 |
| 1534/91 | none: IBER (EU) No 267/2010 expired 31.3.2017, not renewed | |
| 246/2009 | none: CBER (EC) No 906/2009 expired 25.4.2024, not renewed | |

There has never been a BER for standardisation (2821/71, Art. 1(1)(a)). Regulations 1534/91
and 246/2009 are therefore dormant but not spent: the Commission could adopt a new BER under
them. The expired IBER and CBER are modelled for agreements assessed for past periods.

Corrections to the brief: the 2022 VBER has a single grace period (two calendar years once
30 % is exceeded, Art. 8(d)), not the 30/35 % split of Regulation 330/2010; the 2026 TTBER
extends the grace period to three calendar years (Art. 8(e)); the 2023 R&D BER has no
"competition in innovation" alternative to the 25 % threshold (Art. 6), and its two-year
grace applies only after the seven-year period (Art. 6(5)).

## Modelled

* Enabling acts: categories (Art. 1(1)), number of parties under 19/65 (two or more at
  different levels for (a); only two for (b)), the price-fixing exclusion of 246/2009
  Art. 1(1), the content requirement (Art. 1(2)), the specified period (Art. 2; five years for
  246/2009), draft publication with comments for not less than one month (Art. 5), Advisory
  Committee consultation (Art. 6), and the six-month minimum for a regulation disapplying a BER
  to parallel networks (19/65 Art. 1a, VBER Art. 7, TTBER Art. 7).
* Market share thresholds with grace periods (a generic rule reused by every BER).
* VBER 2022/720: scope (Arts. 2(2) to 2(7), dual distribution, hybrid platforms, associations
  of retailers with the EUR 50 million turnover and the 10 % tolerance of Art. 9(2)), Art. 3,
  hardcore restrictions Art. 4, excluded restrictions Art. 5 (non-compete, post-term
  non-compete, brand boycott, wide parity), Art. 8, transitional period Art. 10.
* MVBER 461/2010: Arts. 3 to 5 and the expiry as amended by 2023/822.
* TTBER 2026/877: Arts. 2(2), 3, 4 (with Art. 4(3)), 5, 8(e), 10, 11.
* R&D BER 2023/1066: Arts. 3 to 6 (access, joint exploitation, thresholds and duration),
  Arts. 8 and 9 (with severability), 12, 13.
* Specialisation BER 2023/1067: Arts. 3 to 5, 8, 9.
* IBER 267/2010 (pools, Arts. 6 and 7) and CBER 906/2009 as amended (Arts. 4 to 7), expired.
* Link to `Antitrust`: an agreement covered by a BER is not prohibited (Art. 1(2) of 1/2003).

## Conventions and assumptions

* Market shares in basis points (10000 = 100 %); turnover in euros.
* A market share history is the list of yearly shares, oldest first, ending with the preceding
  calendar year (the reference year of every BER). An empty history (no preceding year, e.g. a
  new market) counts as within the threshold. The grace period runs from the first year in
  which the threshold was exceeded ("first exceeded"), so a second excess after a dip gets no
  new grace period.
* Whether a clause has a given object (price fixing, territorial restriction, ...) is an input.
* VBER non-compete with tacit renewal: the 2022 VBER dropped the 330/2010 rule that a tacitly
  renewable non-compete is indefinite; following the Vertical Guidelines (2022/C 248/01,
  para. 248) it counts as five years at most if the buyer can effectively renegotiate or
  terminate it at the end of each period.
* TTBER Art. 3 uses the current relationship. Its specific history check requires at least
  one assessment year on each relevant market. The first above-threshold assessment uses the
  preceding year's sales, and is followed by three further calendar years (2026 Technology
  Transfer Guidelines, paragraph 120, Example 2). Art. 4(3) freezes only the hardcore list.
* R&D BER: between the end of the R&D and the first marketing of jointly exploited results
  the exemption is treated as continuing on the conditions met at conclusion.
-/

namespace EuLaw.Competition.BlockExemptions

open EuLaw.Time

/-! ## Part I. The enabling regulations -/

/-- The four Council enabling regulations. -/
inductive EnablingAct where
  | reg19_65
  | reg2821_71
  | reg1534_91
  | reg246_2009
  deriving DecidableEq, Repr

/-- Categories of agreements that a BER may cover. -/
inductive Category where
  /-- 19/65 Art. 1(1)(a) as amended by 1215/1999: vertical agreements. -/
  | vertical
  /-- 19/65 Art. 1(1)(b): licences of industrial property rights and know-how. -/
  | ipLicence
  /-- 2821/71 Art. 1(1)(a): application of standards or types. -/
  | standards
  /-- 2821/71 Art. 1(1)(b): R&D up to industrial application and exploitation of results. -/
  | researchDevelopment
  /-- 2821/71 Art. 1(1)(c): specialisation. -/
  | specialisation
  /-- 1534/91 Art. 1(1)(a): common risk premium tariffs based on collective statistics. -/
  | insuranceTariffs
  /-- 1534/91 Art. 1(1)(b): common standard policy conditions. -/
  | insurancePolicyConditions
  /-- 1534/91 Art. 1(1)(c): common coverage of certain types of risks (pools). -/
  | insuranceCommonCoverage
  /-- 1534/91 Art. 1(1)(d): settlement of claims. -/
  | insuranceClaims
  /-- 1534/91 Art. 1(1)(e): testing and acceptance of security devices. -/
  | insuranceSecurityDevices
  /-- 1534/91 Art. 1(1)(f): registers of aggravated risks, with confidentiality. -/
  | insuranceAggravatedRisks
  /-- 246/2009 Art. 1(1): liner shipping consortia. -/
  | linerConsortium
  deriving DecidableEq, Repr

/-- Art. 1(1) of each enabling act: the categories it empowers the Commission to exempt. -/
def EnablingAct.empowers : EnablingAct → Category → Bool
  | .reg19_65, .vertical | .reg19_65, .ipLicence => true
  | .reg2821_71, .standards | .reg2821_71, .researchDevelopment
  | .reg2821_71, .specialisation => true
  | .reg1534_91, .insuranceTariffs | .reg1534_91, .insurancePolicyConditions
  | .reg1534_91, .insuranceCommonCoverage | .reg1534_91, .insuranceClaims
  | .reg1534_91, .insuranceSecurityDevices | .reg1534_91, .insuranceAggravatedRisks => true
  | .reg246_2009, .linerConsortium => true
  | _, _ => false

/-- A category of agreements a BER proposes to cover, as defined by its features. -/
structure CategoryDef where
  category : Category
  /-- Number of undertakings party to the agreements. -/
  parties : Nat
  /-- 19/65 Art. 1(1)(a): each party operates at a different level of the chain. -/
  differentLevels : Bool := false
  /-- 1534/91 Art. 1(1)(f): registers kept with proper protection of confidentiality. -/
  confidentiality : Bool := true
  /-- 246/2009 Art. 1(1): the arrangements include price fixing. -/
  priceFixing : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(1): the category is within the empowerment of the act. Under 19/65, point (a)
    requires two or more undertakings each at a different level of the production or
    distribution chain, point (b) only two undertakings; 1534/91 point (f) requires
    confidentiality; 246/2009 excludes price fixing from the consortia that may be exempted. -/
def EnablingAct.covers (act : EnablingAct) (c : CategoryDef) : Bool :=
  act.empowers c.category &&
    match c.category with
    | .vertical => decide (2 ≤ c.parties) && c.differentLevels
    | .ipLicence => c.parties == 2
    | .insuranceAggravatedRisks => c.confidentiality
    | .linerConsortium => !c.priceFixing
    | _ => true

/-- The procedure for adopting a BER under an enabling act. -/
structure Adoption where
  act : EnablingAct
  categories : List CategoryDef
  /-- Art. 1(2): the regulation defines the categories and specifies the clauses that may not
      (or must) appear and the other conditions. -/
  specifiesClauses : Bool
  /-- Art. 2(1): entry into force and end of the specified period (`none`: unlimited). -/
  entryIntoForce : Date
  expiry : Option Date
  /-- Art. 5: publication of the draft and the time limit fixed for comments. -/
  draftPublished : Date
  commentDeadline : Date
  /-- Art. 6: consultation of the Advisory Committee before publishing the draft and before
      adopting the regulation. -/
  consultedBeforeDraft : Bool
  consultedBeforeAdoption : Bool
  adopted : Date
  deriving DecidableEq, Repr

/-- Art. 5: the comment period is not less than one month. -/
def commentPeriodOk (published deadline : Date) : Bool :=
  decide (published.addMonths 1 ≤ deadline)

/-- Art. 2(1): a specified period; for 246/2009 exactly a period of five years from entry into
    force (read as: ending at the latest the day before the fifth anniversary). -/
def periodOk (act : EnablingAct) (start : Date) (expiry : Option Date) : Bool :=
  match expiry with
  | none => false
  | some e =>
    decide (start ≤ e) &&
      match act with
      | .reg246_2009 => decide (e < start.addMonths 60)
      | _ => true

/-- A BER adopted within the empowerment and following the procedure of Arts. 1, 2, 5, 6. -/
def Adoption.lawful (a : Adoption) : Bool :=
  a.categories.all a.act.covers && a.specifiesClauses &&
    periodOk a.act a.entryIntoForce a.expiry &&
    commentPeriodOk a.draftPublished a.commentDeadline &&
    decide (a.commentDeadline ≤ a.adopted) &&
    a.consultedBeforeDraft && a.consultedBeforeAdoption

/-- 19/65 Art. 1a, VBER Art. 7, TTBER Art. 7: where parallel networks of similar agreements
    cover more than 50 % of a relevant market, the Commission may by regulation disapply the BER
    to specific restraints on that market, from a date at least six months after adoption. -/
def disapplicationLawful (networkCoverage : Nat) (adopted applicable : Date) : Bool :=
  decide (5000 < networkCoverage) && decide (adopted.addMonths 6 ≤ applicable)

/-- 19/65 Art. 6(1)(b): for a regulation under Art. 1a, consultation before the draft is needed
    only if a Member State requests it; before adoption always. -/
def art1aConsultationOk (msRequested beforeDraft beforeAdoption : Bool) : Bool :=
  (!msRequested || beforeDraft) && beforeAdoption

/-- Spent Art. 4(1): months within which agreements existing on 13 March 1962 had to be
    modified to benefit from transitional relief (three under 19/65, six under 2821/71 and
    1534/91; 246/2009 Art. 4 concerns the 1995 accession only). -/
def art4ModificationMonths : EnablingAct → Option Nat
  | .reg19_65 => some 3
  | .reg2821_71 => some 6
  | .reg1534_91 => some 6
  | .reg246_2009 => none

/-! ## Part II. The block exemption regulations and their periods -/

/-- Block exemption regulations adopted under the four enabling acts (recent ones). -/
inductive BER where
  | vber2022_720
  | mvber461_2010
  | ttber316_2014
  | ttber2026_877
  | rnd2023_1066
  | spec2023_1067
  | iber267_2010
  | cber906_2009
  deriving DecidableEq, Repr

/-- The enabling act each BER is based on (its first citation). -/
def BER.basis : BER → EnablingAct
  | .vber2022_720 | .mvber461_2010 | .ttber316_2014 | .ttber2026_877 => .reg19_65
  | .rnd2023_1066 | .spec2023_1067 => .reg2821_71
  | .iber267_2010 => .reg1534_91
  | .cber906_2009 => .reg246_2009

/-- The main category each BER covers. -/
def BER.category : BER → Category
  | .vber2022_720 | .mvber461_2010 => .vertical
  | .ttber316_2014 | .ttber2026_877 => .ipLicence
  | .rnd2023_1066 => .researchDevelopment
  | .spec2023_1067 => .specialisation
  | .iber267_2010 => .insuranceCommonCoverage
  | .cber906_2009 => .linerConsortium

/-- Entry into force (or start of application). -/
def BER.start : BER → Date
  | .vber2022_720 => ⟨2022, 6, 1⟩
  | .mvber461_2010 => ⟨2010, 6, 1⟩
  | .ttber316_2014 => ⟨2014, 5, 1⟩
  | .ttber2026_877 => ⟨2026, 5, 1⟩
  | .rnd2023_1066 | .spec2023_1067 => ⟨2023, 7, 1⟩
  | .iber267_2010 => ⟨2010, 4, 1⟩
  | .cber906_2009 => ⟨2010, 4, 26⟩

/-- Last day of application: VBER Art. 11, MVBER Art. 8 as amended by 2023/822, TTBER 2014
    Art. 11, TTBER 2026 Art. 11, R&D BER Art. 13, Specialisation BER Art. 9, IBER Art. 9,
    CBER Art. 7 as amended by 2020/436. -/
def BER.lastDay : BER → Date
  | .vber2022_720 => ⟨2034, 5, 31⟩
  | .mvber461_2010 => ⟨2028, 5, 31⟩
  | .ttber316_2014 => ⟨2026, 4, 30⟩
  | .ttber2026_877 => ⟨2038, 4, 30⟩
  | .rnd2023_1066 | .spec2023_1067 => ⟨2035, 6, 30⟩
  | .iber267_2010 => ⟨2017, 3, 31⟩
  | .cber906_2009 => ⟨2024, 4, 25⟩

/-- The BER applies on day `d`. -/
def BER.inForce (b : BER) (d : Date) : Bool := decide (b.start ≤ d) && decide (d ≤ b.lastDay)

/-- All modelled BERs. -/
def BER.all : List BER :=
  [.vber2022_720, .mvber461_2010, .ttber316_2014, .ttber2026_877, .rnd2023_1066,
   .spec2023_1067, .iber267_2010, .cber906_2009]

/-- Some BER under the enabling act applies on day `d`. -/
def EnablingAct.active (act : EnablingAct) (d : Date) : Bool :=
  BER.all.any (fun b => b.basis == act && b.inForce d)

/-- The successive periods of the CBER: 906/2009 for five years, extended by 697/2014 for five
    years and by 2020/436 for four years. -/
def cberPeriods : List (Date × Date) :=
  [(⟨2010, 4, 26⟩, ⟨2015, 4, 25⟩), (⟨2015, 4, 26⟩, ⟨2020, 4, 25⟩),
   (⟨2020, 4, 26⟩, ⟨2024, 4, 25⟩)]

/-! ## Part III. Market share thresholds with grace periods (common rule) -/

/-- Generic grace rule (VBER Art. 8(d), TTBER Art. 8(e), R&D BER Art. 6(5), Specialisation
    BER Art. 4(d)): the share of the preceding calendar year (last of `hist`) is at most `t`;
    or the share was initially at most `t`, was first exceeded in year `f` (index), and the
    current year (index `hist.length`) is within the `grace` calendar years following `f`. -/
def withinThreshold (t grace : Nat) (hist : List Nat) : Bool :=
  match hist.getLast? with
  | none => true
  | some cur =>
    decide (cur ≤ t) ||
      match hist.head?, hist.findIdx? (fun x => decide (t < x)) with
      | some h, some f => decide (h ≤ t) && decide (hist.length ≤ f + grace)
      | _, _ => false

/-- Every market in the list is within the threshold. -/
def allWithin (t grace : Nat) (markets : List (List Nat)) : Bool :=
  markets.all (withinThreshold t grace)

/-! ## Part IV. Vertical BER (EU) 2022/720 -/

namespace Vertical

/-- Kinds of resale price restriction (Art. 4(a)). A maximum or recommended price that works as
    a fixed or minimum price through pressure or incentives is `fixedOrMinimum`. -/
inductive PriceKind where
  | fixedOrMinimum
  | maximum
  | recommended
  deriving DecidableEq, Repr

/-- Restrictions examined under Art. 4 (the 2022 text gives the same exceptions under the
    exclusive (b), selective (c) and free (d) systems, so the system is not a parameter). -/
inductive Restriction where
  /-- Art. 4(a). -/
  | resalePrice (k : PriceKind)
  /-- Restriction of active sales into a territory or customer group reserved to the supplier
      (`distributors = 0`) or allocated exclusively (`exclusive`) to `distributors` exclusive
      distributors, imposed on the buyer and, if `beyondDirectCustomers`, passed on beyond its
      direct customers. -/
  | activeSales (exclusive : Bool) (distributors : Nat) (beyondDirectCustomers : Bool)
  /-- Restriction of passive sales to a territory or customer group. -/
  | passiveSales
  /-- Restriction of sales to unauthorised distributors, located (or not) in a territory where
      the supplier operates a selective distribution system. -/
  | unauthorisedDistributors (inSelectiveTerritory : Bool)
  /-- Restriction of the buyer's place of establishment. -/
  | placeOfEstablishment
  /-- Restriction of sales to end users, by a buyer operating at wholesale level or not. -/
  | endUserSales (buyerIsWholesaler : Bool)
  /-- Restriction of sales of components to manufacturers of the same type of goods. -/
  | componentsToManufacturers
  /-- Restriction of cross-supplies between distributors (Art. 4(c)(ii)). -/
  | crossSupplies
  /-- Prevention of the effective use of the internet (Art. 4(e)). -/
  | internetPrevention
  /-- Other restriction of online sales (Art. 4(e)(i)). -/
  | otherOnlineSales
  /-- Restriction of online advertising, preventing an entire channel or not (Art. 4(e)(ii)). -/
  | onlineAdvertising (entireChannel : Bool)
  /-- Art. 4(f): supplier of components restricted from selling them as spare parts to end users
      or independent repairers. -/
  | componentSpareParts
  deriving DecidableEq, Repr

/-- Art. 4: the restriction is hardcore. -/
def Restriction.hardcore : Restriction → Bool
  | .resalePrice .fixedOrMinimum => true
  | .resalePrice _ => false
  | .activeSales excl n beyond => !(excl && decide (n ≤ 5) && !beyond)
  | .passiveSales => true
  | .unauthorisedDistributors inSel => !inSel
  | .placeOfEstablishment => false
  | .endUserSales wholesaler => !wholesaler
  | .componentsToManufacturers => false
  | .crossSupplies => true
  | .internetPrevention => true
  | .otherOnlineSales => false
  | .onlineAdvertising entire => entire
  | .componentSpareParts => true

/-- A non-compete obligation (Art. 1(1)(f), Art. 5(1)(a), 5(2)). -/
structure NonCompete where
  /-- Duration in months; `none` for indefinite. -/
  months : Option Nat
  /-- Art. 5(2): goods sold from premises owned or leased by the supplier (from unconnected
      third parties). -/
  supplierPremises : Bool := false
  /-- Period of occupancy of those premises by the buyer, in months. -/
  occupancyMonths : Nat := 0
  deriving DecidableEq, Repr

/-- A post-term non-compete (Art. 5(1)(b), 5(3)). -/
structure PostTerm where
  competingGoods : Bool
  limitedToPremises : Bool
  indispensableForKnowHow : Bool
  months : Nat
  deriving DecidableEq, Repr

/-- Obligations examined under Art. 5. -/
inductive Obligation where
  | nonCompete (n : NonCompete)
  | postTerm (p : PostTerm)
  /-- Art. 5(1)(c): members of a selective system not to sell brands of particular competing
      suppliers. -/
  | brandBoycott
  /-- Art. 5(1)(d): across-platform (wide) retail parity for online intermediation services. -/
  | wideParity
  /-- Narrow parity (direct sales channels): exempted, subject to withdrawal (Art. 6(1)). -/
  | narrowParity
  /-- Unlimited ban on using or disclosing know-how not in the public domain (Art. 5(3)). -/
  | knowHowConfidentiality
  deriving DecidableEq, Repr

/-- Art. 5. The premises exception in Art. 5(2) can relax the five-year ceiling.
    Shorter occupancy does not shorten that ordinary ceiling. -/
def Obligation.excluded : Obligation → Bool
  | .nonCompete n =>
    match n.months with
    | none => true
    | some m => decide (60 < m) && !(n.supplierPremises && decide (m ≤ n.occupancyMonths))
  | .postTerm p =>
    !(p.competingGoods && p.limitedToPremises && p.indispensableForKnowHow &&
      decide (p.months ≤ 12))
  | .brandBoycott => true
  | .wideParity => true
  | .narrowParity => false
  | .knowHowConfidentiality => false

/-- Art. 1(1)(f): a purchase obligation is a non-compete obligation if it covers more than
    80 % of the buyer's purchases of the contract goods and substitutes. -/
def isNonCompetePurchaseShare (bp : Nat) : Bool := decide (8000 < bp)

/-- Duration of a non-compete with tacit renewal (Guidelines para. 248): indefinite unless the
    buyer can effectively renegotiate or terminate at the end of each period. -/
def tacitDuration (initialMonths : Nat) (tacitRenewal buyerCanTerminate : Bool) : Option Nat :=
  if tacitRenewal && !buyerCanTerminate then none else some initialMonths

/-- Art. 2(2): an association of retailers; the yearly turnover history of each member
    (with connected undertakings), oldest first. -/
structure Association where
  allRetailers : Bool
  memberTurnovers : List (List Nat)
  deriving DecidableEq, Repr

/-- Trailing number of years above `t`. -/
def trailingAbove (t : Nat) (hist : List Nat) : Nat :=
  hist.foldl (fun run x => if t < x then run + 1 else 0) 0

/-- Arts. 2(2) and 9(2): each member's last turnover is at most EUR 50 million, or exceeds it by
    no more than 10 % for at most two consecutive financial years. -/
def turnoverOk (hist : List Nat) : Bool :=
  match hist.getLast? with
  | none => true
  | some cur =>
    decide (cur ≤ 50000000) ||
      (decide (cur ≤ 55000000) && decide (trailingAbove 50000000 hist ≤ 2))

/-- Art. 2(2). -/
def Association.ok (a : Association) : Bool := a.allRetailers && a.memberTurnovers.all turnoverOk

/-- A vertical agreement as assessed under the VBER. -/
structure Agreement where
  /-- Supplier's share on the market where it sells (history, basis points). -/
  supplierShares : List Nat
  /-- Buyer's share on the market where it purchases. -/
  buyerShares : List Nat
  /-- Art. 3(2): in a multi-party agreement, intermediate undertakings' shares as buyer and as
      supplier. -/
  intermediates : List (List Nat × List Nat) := []
  competitors : Bool := false
  nonReciprocal : Bool := true
  /-- Art. 2(4)(a) or (b): dual distribution (supplier upstream and downstream, buyer only
      downstream). -/
  dualDistribution : Bool := false
  /-- Art. 2(6): an online intermediation services provider competing on the market for the
      intermediated goods or services. -/
  hybridPlatform : Bool := false
  association : Option Association := none
  /-- Art. 2(3): IPR provisions are the primary object. -/
  ipPrimaryObject : Bool := false
  /-- Art. 2(3). An IP provision unrelated to use, sale or resale by the buyer or its
      customers, or having the same object as a non-exempt restraint. -/
  ipUnrelatedOrRestricted : Bool := false
  /-- Art. 2(7). Another BER covers this subject matter without providing otherwise. -/
  otherBER : Bool := false
  restrictions : List Restriction := []
  obligations : List Obligation := []
  deriving DecidableEq, Repr

/-- Art. 2: the agreement is within the scope of the exemption. -/
def Agreement.inScope (a : Agreement) : Bool :=
  !a.otherBER && !a.ipPrimaryObject && !a.ipUnrelatedOrRestricted &&
    (match a.association with
     | none => true
     | some as => as.ok) &&
    (!a.competitors || (a.nonReciprocal && a.dualDistribution && !a.hybridPlatform))

/-- Arts. 3 and 8: supplier and buyer each at most 30 %, with two years' grace. -/
def Agreement.sharesOk (a : Agreement) : Bool :=
  withinThreshold 3000 2 a.supplierShares && withinThreshold 3000 2 a.buyerShares &&
    a.intermediates.all (fun p => withinThreshold 3000 2 p.1 && withinThreshold 3000 2 p.2)

/-- Art. 4: no hardcore restriction. -/
def Agreement.noHardcore (a : Agreement) : Bool := a.restrictions.all (fun r => !r.hardcore)

/-- Art. 2 exemption of the agreement (excluded obligations are severed, see below). -/
def Agreement.exempt (a : Agreement) : Bool := a.inScope && a.sharesOk && a.noHardcore

/-- Art. 5: the obligations that remain exempted (excluded ones are severed, recital 17). -/
def Agreement.exemptObligations (a : Agreement) : List Obligation :=
  if a.exempt then a.obligations.filter (fun o => !o.excluded) else []

/-- Art. 10: agreements in force on 31 May 2022 meeting Regulation 330/2010 were exempt until
    31 May 2023. -/
def transitional (inForceOn31May2022 met330 : Bool) (d : Date) : Bool :=
  inForceOn31May2022 && met330 && decide (⟨2022, 6, 1⟩ ≤ d) && decide (d ≤ (⟨2023, 5, 31⟩ : Date))

/-- Exempt on day `d`: the VBER is in force and covers the agreement. -/
def Agreement.exemptOn (a : Agreement) (d : Date) : Bool := BER.vber2022_720.inForce d && a.exempt

end Vertical

/-! ## Part V. Motor vehicle BER (EU) No 461/2010 as amended by (EU) 2023/822 -/

namespace MotorVehicle

/-- Art. 5 hardcore restrictions specific to the aftermarket. -/
inductive Restriction where
  /-- (a) sales of spare parts by members of a selective system to independent repairers. -/
  | sparePartsToIndependentRepairers
  /-- (b) supplier of parts, tools or diagnostic equipment restricted from selling to
      distributors, repairers or end users. -/
  | partsSupplierSales
  /-- (c) component supplier restricted from placing its trade mark or logo effectively. -/
  | componentLogo
  deriving DecidableEq, Repr

/-- Aftermarket agreements: spare parts or repair and maintenance. -/
structure Aftermarket where
  vber : Vertical.Agreement
  restrictions : List Restriction := []
  /-- Arts. 3 and 4. Before June 2022, the conditions of Regulation 330/2010 were
      established for the day assessed. For transition use the two findings below. -/
  met330OnDay : Bool := false
  /-- Regulation 2022/720 Art. 10. The agreement was in force on 31 May 2022. -/
  inForceOn31May2022 : Bool := false
  /-- Regulation 2022/720 Art. 10. It met Regulation 330/2010 on that date. -/
  met330On31May2022 : Bool := false
  /-- Arts. 3 and 4. The benefit of the general exemption has been withdrawn or
      disapplied for this agreement, territory and day. -/
  generalBenefitRemoved : Bool := false
  /-- Regulation 2022/720 Art. 5, Vertical Guidelines para 246. All obligations excluded from
      the general exemption can be severed from the remainder of this agreement. -/
  excludedCanBeSevered : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 3 and 4. Apply the general rules for the date assessed. Conditions under
    Regulation 330/2010 are historical findings. Use Regulation 2022/720 from June 2022,
    including its Art. 10 transition through May 2023. See MotorVehicleAgreements. -/
def Aftermarket.generalConditions (a : Aftermarket) (d : Date) : Bool :=
  !a.generalBenefitRemoved &&
    if d < BER.vber2022_720.start then a.met330OnDay
    else (a.vber.exemptOn d && (a.excludedCanBeSevered ||
           !a.vber.obligations.any Vertical.Obligation.excluded)) ||
      Vertical.transitional a.inForceOn31May2022 a.met330On31May2022 d

/-- Arts. 4, 5 and 8. The general conditions alone do not excuse the additional
    aftermarket restrictions, including during the general transition. -/
def Aftermarket.exemptOn (a : Aftermarket) (d : Date) : Bool :=
  BER.mvber461_2010.inForce d && a.generalConditions d && a.restrictions.isEmpty

/-- Art. 4 and Regulation 2022/720 Art. 10. The prior finding must be used for
    assessments predating the replacement of the general regulation. -/
theorem before_replacement (a : Aftermarket) (d : Date) (h : d < BER.vber2022_720.start) :
    a.generalConditions d = (!a.generalBenefitRemoved && a.met330OnDay) := by
  simp [Aftermarket.generalConditions, h]

/-- Art. 3: from 1 June 2013, agreements for new motor vehicles fall under the general VBER
    only. -/
def newVehiclesUnderGeneralVBER (d : Date) : Bool := decide ((⟨2013, 6, 1⟩ : Date) ≤ d)

end MotorVehicle

/-! ## Part VI. Technology Transfer BER (EU) 2026/877 -/

namespace TechTransfer

/-- Restrictions examined under Art. 4. -/
inductive Restriction where
  /-- Restriction of a party's ability to set its prices to third parties. -/
  | price (k : Vertical.PriceKind)
  /-- Output limitation; `onlyLicensee`: imposed on the licensee in a non-reciprocal agreement
      or on only one licensee in a reciprocal agreement. -/
  | output (onlyLicensee : Bool)
  /-- Obligation not to produce in, or sell actively or passively into, the exclusive territory
      or customer group reserved for the other party (Art. 4(1)(c)(i)). -/
  | exclusiveTerritory
  /-- Restriction of the licensee's active sales into the territory of another licensee, which
      was (or not) a competitor of the licensor when it took its licence (Art. 4(1)(c)(ii)). -/
  | activeIntoOtherLicensee (otherWasCompetitor : Bool)
  /-- Restriction of the licensee's passive sales, into a territory reserved for the licensor
      or not (Art. 4(2)(b)(i)). -/
  | passiveSales (intoLicensorTerritory : Bool)
  /-- Production for own use with incorporation; spare part sales for own products allowed or not. -/
  | ownUse (sparePartsAllowed : Bool)
  /-- Art. 4(1)(c)(iii) and (2)(b)(ii): own use without incorporation into the licensee's
      products. The condition about spare-part sales arises only on incorporation. -/
  | ownUseWithoutIncorporation
  /-- Art. 4(1)(c) and (2)(b): market or customer allocation outside the specified
      exceptions. For non-competitors, state whether it restricts licensee passive sales. -/
  | otherAllocation (restrictsLicenseePassiveSales : Bool)
  /-- Production for a particular customer, to create an alternative source of supply or not. -/
  | particularCustomer (alternativeSource : Bool)
  /-- Restriction of a wholesaler's sales to end users. -/
  | wholesaleToEndUsers
  /-- Restriction of sales to unauthorised distributors in a selective system territory. -/
  | unauthorisedDistributors
  /-- Restriction of a selective retail member's active or passive sales to end users.
      A mere ban on operating at an unauthorised establishment is not such a restriction. -/
  | retailSelectiveEndUsers
  /-- Restriction of the licensee's ability to exploit its own technology rights. -/
  | ownTechnology
  /-- Restriction of R&D, indispensable to protect licensed know-how or not. -/
  | researchRestriction (indispensable : Bool)
  deriving DecidableEq, Repr

/-- Art. 4(1): hardcore between competitors. -/
def hardcoreCompetitors (reciprocal : Bool) : Restriction → Bool
  | .price _ => true
  | .output only => !only
  | .exclusiveTerritory => reciprocal
  | .activeIntoOtherLicensee wasComp => reciprocal || wasComp
  | .passiveSales intoLicensor => reciprocal || !intoLicensor
  | .ownUse spare => !spare
  | .ownUseWithoutIncorporation => false
  | .otherAllocation _ => true
  | .particularCustomer alt => reciprocal || !alt
  | .wholesaleToEndUsers => true
  | .unauthorisedDistributors => true
  | .retailSelectiveEndUsers => true
  | .ownTechnology => true
  | .researchRestriction ind => !ind

/-- Art. 4(2): hardcore between non-competitors (own-technology and R&D restrictions are
    excluded restrictions under Art. 5(2) instead). -/
def hardcoreNonCompetitors : Restriction → Bool
  | .price k => k == .fixedOrMinimum
  | .output _ => false
  | .exclusiveTerritory => false
  | .activeIntoOtherLicensee _ => false
  | .passiveSales intoLicensor => !intoLicensor
  | .ownUse spare => !spare
  | .ownUseWithoutIncorporation => false
  | .otherAllocation passive => passive
  | .particularCustomer alt => !alt
  | .wholesaleToEndUsers => false
  | .unauthorisedDistributors => false
  | .retailSelectiveEndUsers => true
  | .ownTechnology => false
  | .researchRestriction _ => false

/-- Art. 5(2): excluded (severable) between non-competitors. -/
def excludedNonCompetitors : Restriction → Bool
  | .ownTechnology => true
  | .researchRestriction ind => !ind
  | _ => false

/-- Art. 5(1) obligations. -/
inductive Obligation where
  /-- Exclusive grant-back or assignment (also partial) of the licensee's improvements or new
      applications to the licensor or its designee. -/
  | exclusiveGrantBack
  /-- Non-exclusive grant-back: exempted. -/
  | nonExclusiveGrantBack
  /-- No challenge to the validity of IP rights held in the Union by the other party. -/
  | noChallenge
  /-- Art. 5(1)(b), Guidelines para. 167: a challenge clause solely about know-how. -/
  | knowHowChallenge
  /-- Termination on challenge, in an exclusive licence or not. -/
  | terminationOnChallenge (exclusiveLicence : Bool)
  deriving DecidableEq, Repr

/-- Art. 5(1): the obligation is excluded. -/
def Obligation.excluded : Obligation → Bool
  | .exclusiveGrantBack => true
  | .nonExclusiveGrantBack => false
  | .noChallenge => true
  | .knowHowChallenge => false
  | .terminationOnChallenge excl => !excl

/-- Art. 1(1)(c). Production of contract products by the licensee or its subcontractors,
    or assignment for such production with some exploitation risk retained by the assignor. -/
inductive Transfer where
  | productionLicence
  | productionAssignment (assignorRetainsRisk : Bool)
  | other
  deriving DecidableEq, Repr

/-- Art. 1(1)(c). An outright sale transferring all exploitation risk is outside the BER. -/
def Transfer.qualifies : Transfer → Bool
  | .productionLicence => true
  | .productionAssignment risk => risk
  | .other => false

/-- Art. 2. A technology transfer agreement, assessed while in force. -/
structure Agreement where
  /-- Art. 1(1)(c): entered into between two undertakings. -/
  parties : Nat := 2
  /-- Competing undertakings at conclusion. -/
  competitorsAtConclusion : Bool
  /-- Competing now (Art. 3 is applied to the current relationship). -/
  competitorsNow : Bool
  /-- Art. 4(3): amended in a material respect after becoming competitors, including
      a new agreement between these parties for competing technology rights. -/
  materiallyAmended : Bool := false
  reciprocal : Bool := false
  /-- Art. 2(2): licensed rights not expired, lapsed or invalid, know-how secret (or disclosed
      by the licensee). -/
  rightsSubsist : Bool := true
  /-- Art. 9: licensing within R&D or specialisation agreements falling within the scope
      of 2023/1066 or 2023/1067, irrespective of individual eligibility under those BERs. -/
  withinOtherBER : Bool := false
  /-- Per relevant market, combined share history (competitors). -/
  combinedShares : List (List Nat) := []
  /-- One row per relevant market for non-competitors: the larger of the two parties'
      individual shares in each assessment year. -/
  individualShares : List (List Nat) := []
  restrictions : List Restriction := []
  obligations : List Obligation := []
  transfer : Transfer := .productionLicence
  /-- Art. 2(2): whether this agreement is in force at assessment. -/
  agreementInForce : Bool := true
  /-- Art. 5, Guidelines para. 155. The default assumes the excluded obligations can
      be severed. If any cannot be severed, the remainder cannot rely on the block exemption. -/
  excludedClausesSeverable : Bool := true
  deriving DecidableEq, Repr

/-- Art. 4(3): for current competitors the competitor list applies if they competed at
    conclusion, or became competitors and then materially amended the agreement. -/
def Agreement.competitorList (a : Agreement) : Bool :=
  a.competitorsNow && (a.competitorsAtConclusion || a.materiallyAmended)

/-- Art. 3 and Art. 8(b),(e), Guidelines paras. 107, 117 and 120, Example 2. Each
    relevant market has its own first excess. The year of that excess and the next three
    assessment years are protected if the threshold was initially satisfied. A positive
    result requires every supplied row to pass; a failure only concerns the tested scope.
    Rows start in the first year under the applicable threshold and end in the same year. -/
def marketsWithin (threshold : Nat) (markets : List (List Nat)) : Bool :=
  match markets with
  | [] => false
  | first :: rest =>
    !first.isEmpty && rest.all (fun m => m.length == first.length) &&
      markets.all (withinThreshold threshold (1 + 3))

/-- Art. 3 and Art. 8(e). Combined shares for current competitors. Each party's share
    separately for non-competitors. Rows must include every relevant market. -/
def Agreement.sharesOk (a : Agreement) : Bool :=
  if a.competitorsNow then marketsWithin 2000 a.combinedShares
  else marketsWithin 3000 a.individualShares

/-- Art. 4. -/
def Agreement.hardcore (a : Agreement) : Bool :=
  a.restrictions.any (fun r =>
    if a.competitorList then hardcoreCompetitors a.reciprocal r else hardcoreNonCompetitors r)

/-- Art. 5(1) and (2). Number of excluded clauses, to be assessed individually if
    severable. Paragraph 2 refers to non-competitors. The special rule in Art. 4(3)
    expressly concerns Art. 4(1) and (2), and is not extended here to Art. 5(2). -/
def Agreement.severedCount (a : Agreement) : Nat :=
  (a.obligations.filter Obligation.excluded).length +
    (if a.competitorsNow then 0 else (a.restrictions.filter excludedNonCompetitors).length)

/-- Art. 2, Art. 4, Art. 5 and Art. 9. Conditions independent of the market shares.
    Coverage concerns the remainder if excluded clauses can be severed (Guidelines para. 155). -/
def Agreement.eligibleAsideFromShares (a : Agreement) : Bool :=
  a.parties == 2 && a.transfer.qualifies && a.agreementInForce && a.rightsSubsist &&
    !a.withinOtherBER && !a.hardcore && (a.severedCount == 0 || a.excludedClausesSeverable)

/-- Art. 2 with Arts. 3, 4, 5 and 9. The agreement must also meet the share condition. -/
def Agreement.exempt (a : Agreement) : Bool :=
  a.eligibleAsideFromShares && a.sharesOk

/-- Art. 10. Legacy eligibility is a finding about 30 April 2026. Like the current BER,
    Art. 1(1)(c) of Regulation 316/2014 required a two-party technology transfer. -/
def Agreement.transitional (a : Agreement) (d : Date) (inForce30Apr2026 met316 : Bool) : Bool :=
  a.parties == 2 && a.transfer.qualifies && a.agreementInForce &&
    inForce30Apr2026 && met316 && decide (BER.ttber2026_877.start ≤ d) &&
    decide (d ≤ (⟨2027, 4, 30⟩ : Date))

/-- Arts. 10 and 11. Ordinary exemption or the one-year transition for agreements already
    in force and exempt under Regulation 316/2014 on 30 April 2026. -/
def Agreement.exemptOn (a : Agreement) (d : Date) (inForce30Apr2026 met316 : Bool) : Bool :=
  (BER.ttber2026_877.inForce d && a.exempt) || a.transitional d inForce30Apr2026 met316

end TechTransfer

/-! ## Part VII. R&D BER (EU) 2023/1066 -/

namespace RnD

/-- Art. 8 restrictions. -/
inductive Restriction where
  /-- (a) freedom of R&D in an unconnected field or after completion. -/
  | researchFreedom
  /-- (b)(i) production targets. -/
  | productionTargets
  /-- (b)(ii) sales targets. -/
  | salesTargets
  /-- (b)(iii) specialisation in the context of exploitation. -/
  | specialisationInExploitation
  /-- (b)(iv) non-compete during joint exploitation. -/
  | nonCompeteDuringExploitation
  /-- Any other limitation of output or sales. -/
  | otherOutputLimit
  /-- (c) price fixing; `immediateCustomers`: prices to immediate customers or licensees. -/
  | priceFixing (immediateCustomers : Bool)
  /-- (d) passive sales restriction; `exclusiveLicensing`: requirement to license the results
      exclusively to another party. -/
  | passiveSales (exclusiveLicensing : Bool)
  /-- (e) active sales restriction into territories or customers allocated exclusively by
      specialisation in exploitation, or not. -/
  | activeSales (exclusivelyAllocated : Bool)
  /-- (f) refusal to meet demand from customers who would market in other territories. -/
  | refuseParallelDemand
  /-- (g) making parallel purchases difficult. -/
  | impedeParallelTrade
  deriving DecidableEq, Repr

/-- How results are jointly exploited. -/
structure Exploitation where
  jointProduction : Bool := false
  /-- Joint distribution or licensing carried out by a joint team, organisation or undertaking
      or jointly entrusted to a third party. -/
  jointDistributionByJointEntity : Bool := false
  deriving DecidableEq, Repr

/-- Art. 8: the restriction is hardcore. -/
def Restriction.hardcore (e : Exploitation) : Restriction → Bool
  | .researchFreedom => true
  | .productionTargets => !e.jointProduction
  | .salesTargets => !e.jointDistributionByJointEntity
  | .specialisationInExploitation => false
  | .nonCompeteDuringExploitation => false
  | .otherOutputLimit => true
  | .priceFixing imm => !(imm && e.jointDistributionByJointEntity)
  | .passiveSales excl => !excl
  | .activeSales alloc => !alloc
  | .refuseParallelDemand => true
  | .impedeParallelTrade => true

/-- Art. 9 obligations. -/
inductive Obligation where
  /-- Art. 9(1)(a): a ban on challenges to party-held IPRs in the internal market
      relevant to the research after completion, or protecting the results after expiry. -/
  | noChallenge
  /-- Termination on challenge (Art. 9(2)): not excluded under Art. 9(1)(a). -/
  | terminationOnChallenge
  /-- Not to license third parties, where the results are not exploited by a party vis-a-vis
      third parties in the internal market (`exploitedByParty = false`). -/
  | noThirdPartyLicences (exploitedByParty : Bool)
  /-- Outside the listed Art. 9(1) obligations, without prejudice to the other BER conditions. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 9(1). -/
def Obligation.excluded : Obligation → Bool
  | .noChallenge => true
  | .terminationOnChallenge | .other => false
  | .noThirdPartyLicences exploited => !exploited

/-- Art. 3: access to the final results. -/
structure Access where
  /-- Access for every party to further research and exploitation, subject to the
      permitted limits in Art. 3(5) and (6). See ResearchAgreements for the party-level test. -/
  fullAccess : Bool
  includesIPRAndKnowHow : Bool
  assoonAsAvailable : Bool
  compensationNotImpeding : Bool := true
  deriving DecidableEq, Repr

/-- Art. 3(2) to (4). -/
def Access.ok (x : Access) : Bool :=
  x.fullAccess && x.includesIPRAndKnowHow && x.assoonAsAvailable && x.compensationNotImpeding

/-- An R&D agreement. -/
structure Agreement where
  /-- First day on which this agreement is in force. -/
  effectiveFrom : Date
  /-- Last day in force if the agreement is of limited duration. -/
  effectiveUntil : Option Date := none
  competitors : Bool
  /-- Combined share at conclusion (for paid-for R&D: of the financing party and all parties
      it contracted with for the same products or technologies), Art. 6(1). -/
  shareAtConclusion : Nat
  access : Access
  /-- Art. 4: when there is no joint exploitation, access to indispensable pre-existing
      know-how. -/
  preExistingKnowHow : Bool := true
  jointExploitation : Bool := false
  /-- Art. 5(1): jointly exploited results are indispensable and protected by IPRs or
      know-how. -/
  resultsIndispensableAndProtected : Bool := true
  /-- Art. 5(2): specialised producers must fulfil supply orders (unless an exception
      applies). -/
  supplyOrdersOk : Bool := true
  exploitation : Exploitation := {}
  rndEnd : Date
  /-- First marketing in the internal market of the product/technology for this market
      (Horizontal Guidelines 2023/C 259/01, para 103: separate clocks for separate markets). -/
  firstMarketing : Option Date := none
  /-- Combined shares in basis points for this market, indexed by assessment year starting in
      the year in which the seven-year period actually ends, including any working-day extension. Each entry is computed from preceding-year
      data under Art. 7(3). A missing observation does not establish a safe harbour. -/
  postPeriodShares : List Nat := []
  restrictions : List Restriction := []
  obligations : List Obligation := []
  /-- Art. 9(3): the excluded terms, if any, can be severed from the remainder. -/
  excludedTermsSeverable : Bool := false
  /-- Art. 12: the agreement under examination meets the conditions of Regulation 1217/2010. -/
  meetsPreviousRegulation : Bool := false
  /-- Art. 6(3) and Regulation 1182/71 Arts. 2-3: public holidays applicable to the
      marketing period. An empty list accounts for weekends only. -/
  marketingPeriodHolidays : List Date := []
  deriving DecidableEq, Repr

/-- Arts. 3 to 5. -/
def Agreement.conditionsOk (a : Agreement) : Bool :=
  a.access.ok &&
    (if a.jointExploitation then a.resultsIndispensableAndProtected && a.supplyOrdersOk
     else a.preExistingKnowHow)

/-- Art. 6(1), (2): the market share condition at conclusion. -/
def Agreement.initialOk (a : Agreement) : Bool := !a.competitors || decide (a.shareAtConclusion ≤ 2500)

/-- Art. 6(4)-(5): the current assessment year's share or the two calendar years following
    the first excess *after* a qualifying share at expiry. The first excess year itself keeps
    the benefit. The index is an assessment year using Art. 7(3) data, not the sales year. -/
def postPeriodWithinThreshold (shares : List Nat) (yearIndex : Nat) : Bool :=
  match shares[yearIndex]? with
  | none => false
  | some current =>
    decide (current ≤ 2500) ||
      (shares.head?.any (fun share => decide (share ≤ 2500)) &&
        ((shares.take (yearIndex + 1)).findIdx? (fun share => decide (2500 < share))).any
          (fun firstExcess => decide (yearIndex ≤ firstExcess + 2)))

/-- Art. 6(3) and Regulation 1182/71 Art. 3(1)-(5): the seven years triggered by first
    marketing run through the last hour of the corresponding day, clamped to the last day
    of February if necessary, with the working-day rule. Regulatory entry/expiry dates and
    actions prescribed for a specified date are governed separately by Arts. 4-5 of 1182/71.
    See C-171/03, Toeters, paras 30-42, for the corresponding-day rule. -/
def jointExploitationLastDay (firstMarketing : Date) (holidays : List Date) : Date :=
  Reg1182_71.periodEndDate holidays firstMarketing (.years 7)

/-- Art. 6(3): the seven-year anniversary, clamped to month end if necessary, cannot
    already be after the last protected day. -/
theorem anniversary_le_jointExploitationLastDay (firstMarketing : Date) (holidays : List Date) :
    firstMarketing.addMonths 84 ≤ jointExploitationLastDay firstMarketing holidays := by
  change (firstMarketing.addMonths 84).toDays ≤ (Date.ofDays _).toDays
  rw [Date.toDays_ofDays]
  exact Reg1182_71.lastDay_le_periodEnd holidays firstMarketing (.years 7)

/-- Art. 6: the exemption covers day `d`: during the R&D on the initial condition; for jointly
    exploited results, seven years from first marketing, then while the combined share stays at
    most 25 % (two years' grace, Art. 6(5)). -/
def Agreement.periodOk (a : Agreement) (d : Date) : Bool :=
  a.initialOk &&
    (decide (d ≤ a.rndEnd) ||
      (a.jointExploitation &&
        match a.firstMarketing with
        | none => true
        | some f =>
          let lastDay := jointExploitationLastDay f a.marketingPeriodHolidays
          decide (d ≤ lastDay) ||
            postPeriodWithinThreshold a.postPeriodShares (d.year - lastDay.year)))

/-- Art. 6(3): on the last day of the initial joint-exploitation period, missing or excessive
    post-period shares cannot defeat the duration test. The other BER conditions are separate. -/
theorem Agreement.periodOk_on_jointExploitationLastDay (a : Agreement) (f : Date)
    (hi : a.initialOk = true) (hj : a.jointExploitation = true) (hf : a.firstMarketing = some f) :
    a.periodOk (jointExploitationLastDay f a.marketingPeriodHolidays) = true := by
  have hd : jointExploitationLastDay f a.marketingPeriodHolidays ≤
      jointExploitationLastDay f a.marketingPeriodHolidays := Nat.le_refl _
  simp [Agreement.periodOk, hi, hj, hf, hd]

/-- Art. 8: no hardcore restriction. -/
def Agreement.noHardcore (a : Agreement) : Bool :=
  let mode := if a.jointExploitation then a.exploitation else {}
  a.restrictions.all fun r =>
    match r with
    | .nonCompeteDuringExploitation | .specialisationInExploitation | .activeSales true =>
      a.jointExploitation
    | _ => !r.hardcore mode

/-- Art. 12: transitional period, given the substantive conditions of Regulation 1217/2010.
    `Agreement.protectionOn` checks the agreement was already in force on 30 June 2023. -/
def transitional (met1217 : Bool) (d : Date) : Bool :=
  met1217 && decide ((⟨2023, 7, 1⟩ : Date) ≤ d) && decide (d ≤ (⟨2025, 6, 30⟩ : Date))

/-- Art. 12: protection under the previous BER is available if needed for an agreement
    in force on 30 June 2023 and still in force on the assessment day in the transition. -/
def transitionalForTerm (met1217 : Bool) (start : Date) (lastDay : Option Date) (day : Date) : Bool :=
  transitional met1217 day && decide (start ≤ (⟨2023, 6, 30⟩ : Date)) &&
    lastDay.all (fun last => decide (day ≤ last))

/-- Arts. 2, 9(3) and 12: distinguish protection of the agreement from that of its
    severable remainder, and from the transitional non-application of Art. 101(1) TFEU. -/
inductive Protection where
  | wholeAgreement | severableRemainder | transition | notEstablished
  deriving DecidableEq, Repr

/-- Arts. 2, 12: whether the agreement was in force on the assessment date. -/
def Agreement.inForceOn (a : Agreement) (d : Date) : Bool :=
  decide (a.effectiveFrom ≤ d) && a.effectiveUntil.all (fun lastDay => decide (d ≤ lastDay))

/-- Arts. 2-9, 12-13: assess the whole agreement first, including transitional protection.
    Art. 9(3) preserves a remainder only if the excluded obligations can actually be severed.
    Failure to establish the exemption does not decide Art. 101(1) or (3) TFEU individually. -/
def Agreement.protectionOn (a : Agreement) (d : Date) : Protection :=
  if !BER.rnd2023_1066.inForce d || !a.inForceOn d then .notEstablished
  else
    let current := a.conditionsOk && a.noHardcore && a.periodOk d
    if current && !a.obligations.any Obligation.excluded then .wholeAgreement
    else if transitionalForTerm a.meetsPreviousRegulation a.effectiveFrom a.effectiveUntil d then .transition
    else if current && a.excludedTermsSeverable then .severableRemainder
    else .notEstablished

/-- Arts. 2, 9(3) and 12: any protection, including protection of the severable remainder.
    Use `protectionOn` to distinguish its extent. -/
def Agreement.exemptOn (a : Agreement) (d : Date) : Bool :=
  a.protectionOn d != .notEstablished

end RnD

/-! ## Part VIII. Specialisation BER (EU) 2023/1067 -/

namespace Specialisation

/-- Kinds of specialisation agreement (Art. 1). -/
inductive Kind where
  | unilateral
  | reciprocal
  | jointProduction
  deriving DecidableEq, Repr

/-- Art. 5 restrictions. -/
inductive Restriction where
  | priceFixing (immediateCustomers : Bool)
  /-- (b)(i) agreed amount of products. -/
  | agreedAmount
  /-- (b)(ii) capacity and production volumes. -/
  | capacityVolumes
  /-- (b)(iii) sales targets. -/
  | salesTargets
  | otherOutputLimit
  | marketAllocation
  deriving DecidableEq, Repr

/-- A specialisation agreement. -/
structure Agreement where
  kind : Kind
  jointDistribution : Bool := false
  /-- Combined share history per market of the specialisation products. -/
  shares : List (List Nat)
  /-- Art. 3(2): intermediary products used captively for downstream products also sold. -/
  captive : Bool := false
  downstreamShares : List (List Nat) := []
  restrictions : List Restriction := []
  deriving DecidableEq, Repr

/-- Art. 5. -/
def Restriction.hardcore (a : Agreement) : Restriction → Bool
  | .priceFixing imm => !(imm && a.jointDistribution)
  | .agreedAmount => a.kind == .jointProduction
  | .capacityVolumes => a.kind != .jointProduction
  | .salesTargets => !a.jointDistribution
  | .otherOutputLimit => true
  | .marketAllocation => true

/-- Arts. 3 and 4: 20 % combined, also downstream for captive use, two years' grace. -/
def Agreement.sharesOk (a : Agreement) : Bool :=
  allWithin 2000 2 a.shares && (!a.captive || allWithin 2000 2 a.downstreamShares)

/-- Art. 2 on day `d`. -/
def Agreement.exemptOn (a : Agreement) (d : Date) : Bool :=
  BER.spec2023_1067.inForce d && a.sharesOk && a.restrictions.all (fun r => !Restriction.hardcore a r)

end Specialisation

/-! ## Part IX. Expired: Insurance BER (EU) No 267/2010 (pools) -/

namespace Insurance

/-- Split grace (IBER Art. 6(5) to (10)): above `t` up to `hi`, two years; above `hi`, one
    year after `hi` was first exceeded; in total at most two years. -/
def splitGrace (t hi : Nat) (hist : List Nat) : Bool :=
  match hist.getLast? with
  | none => true
  | some cur =>
    decide (cur ≤ t) ||
      match hist.head?, hist.findIdx? (fun x => decide (t < x)) with
      | some h, some f =>
        decide (h ≤ t) && decide (hist.length ≤ f + 2) &&
          match hist.findIdx? (fun x => decide (hi < x)) with
          | none => true
          | some g => decide (hist.length ≤ g + 1)
      | _, _ => false

/-- A co-insurance or co-reinsurance pool. -/
structure Pool where
  coReinsurance : Bool
  /-- Art. 6(1): created exclusively to cover new risks. -/
  newRisks : Bool
  established : Date
  /-- Combined share history of the participants (gross premium income). -/
  shares : List Nat
  /-- Art. 7(a) to (f), all satisfied. -/
  conditions : Bool
  deriving DecidableEq, Repr

/-- Arts. 5 to 7 on day `d`, while the IBER was in force. -/
def Pool.exemptOn (p : Pool) (d : Date) : Bool :=
  BER.iber267_2010.inForce d && p.conditions &&
    ((p.newRisks && decide (d < p.established.addMonths 36)) ||
      (if p.coReinsurance then splitGrace 2500 3000 p.shares else splitGrace 2000 2500 p.shares))

end Insurance

/-! ## Part X. Expired: Consortia BER (EC) No 906/2009 -/

namespace Consortia

/-- Art. 4 hardcore restrictions. -/
inductive Restriction where
  | priceFixing
  /-- Capacity limitation other than adjustments to supply and demand (Art. 3(2)). -/
  | capacityLimitation
  | capacityAdjustment
  | marketAllocation
  deriving DecidableEq, Repr

/-- Art. 4. -/
def Restriction.hardcore : Restriction → Bool
  | .capacityAdjustment => false
  | _ => true

/-- Art. 5(1), (3): year `i` of the history is compliant: at most 30 %, or at most 33 % in a
    run of at most two consecutive years above 30 %. -/
def yearOk (hist : List Nat) (i : Nat) : Bool :=
  let pre := hist.take (i + 1)
  match pre.getLast? with
  | none => true
  | some x => decide (x ≤ 3000) || (decide (x ≤ 3300) && decide (Vertical.trailingAbove 3000 pre ≤ 2))

/-- Art. 5(4): exempt in `month` of the current year if every past year complied, or the first
    breach was in the preceding year and we are within six months (twelve if due to the
    withdrawal of a non-member carrier) after its end. -/
def sharesOk (hist : List Nat) (month : Nat) (nonMemberWithdrawal : Bool) : Bool :=
  match (List.range hist.length).find? (fun i => !yearOk hist i) with
  | none => true
  | some i => decide (i + 1 = hist.length) && decide (month ≤ if nonMemberWithdrawal then 12 else 6)

/-- Art. 6: withdrawal right; notice and initial period in months, highly integrated or not. -/
def withdrawalOk (integrated : Bool) (noticeMonths initialMonths : Nat) (penalty : Bool) : Bool :=
  !penalty && decide (noticeMonths ≤ if integrated then 12 else 6) &&
    decide (initialMonths ≤ if integrated then 36 else 24)

/-- A consortium on day `d`. -/
structure Consortium where
  shares : List Nat
  nonMemberWithdrawal : Bool := false
  integrated : Bool := false
  noticeMonths : Nat
  initialMonths : Nat
  penalty : Bool := false
  restrictions : List Restriction := []
  deriving DecidableEq, Repr

/-- Arts. 3 to 6 on day `d`, while the CBER was in force. -/
def Consortium.exemptOn (c : Consortium) (d : Date) : Bool :=
  BER.cber906_2009.inForce d && c.restrictions.all (fun r => !r.hardcore) &&
    sharesOk c.shares d.month c.nonMemberWithdrawal &&
    withdrawalOk c.integrated c.noticeMonths c.initialMonths c.penalty

end Consortia

/-! ## Theorems -/

/-- Art. 1(1) of each act: every modelled BER covers a category its enabling act empowers. -/
theorem every_ber_empowered : ∀ b : BER, b.basis.empowers b.category = true := by
  intro b; cases b <;> rfl

/-- 19/65 Art. 1(1)(b): a licensing category with three parties is outside the empowerment,
    which is why the TTBER is limited to agreements between two undertakings. -/
theorem licence_two_parties_only (c : CategoryDef) (h : c.category = .ipLicence)
    (hp : c.parties ≠ 2) : EnablingAct.reg19_65.covers c = false := by
  simp [EnablingAct.covers, EnablingAct.empowers, h, hp]

/-- 246/2009 Art. 1(1): consortia with price fixing can never be block exempted. -/
theorem consortium_no_price_fixing (c : CategoryDef) (h : c.priceFixing = true) :
    EnablingAct.reg246_2009.covers c = false := by
  unfold EnablingAct.covers
  cases hc : c.category <;> simp [EnablingAct.empowers, h]

/-- Each act empowers only its own categories: no enabling act could found a BER for another
    act's category (e.g. 19/65 cannot found an insurance BER). -/
theorem empowerment_exclusive (a b : EnablingAct) (c : Category) (ha : a.empowers c = true)
    (hb : b.empowers c = true) : a = b := by
  cases a <;> cases b <;> cases c <;> simp_all [EnablingAct.empowers]

/-- Art. 2(1): an adoption without a specified period is unlawful. -/
theorem unlimited_unlawful (a : Adoption) (h : a.expiry = none) : a.lawful = false := by
  simp [Adoption.lawful, periodOk, h]

/-- Art. 6: an adoption without consultation of the Advisory Committee before adoption is
    unlawful. -/
theorem no_consultation_unlawful (a : Adoption) (h : a.consultedBeforeAdoption = false) :
    a.lawful = false := by
  simp [Adoption.lawful, h]

/-- Art. 2(1) of 246/2009: each successive CBER period lasted less than five years. -/
theorem cber_periods_within_five_years :
    cberPeriods.all (fun p => periodOk .reg246_2009 p.1 (some p.2)) = true := by decide

/-- Status on 10 December 2026: the Vertical, Motor Vehicle, TTBER 2026, R&D and
    Specialisation BERs apply; the TTBER 2014, IBER and CBER do not. -/
theorem status_2026_12_10 :
    BER.all.filter (fun b => b.inForce ⟨2026, 12, 10⟩) =
      [.vber2022_720, .mvber461_2010, .ttber2026_877, .rnd2023_1066, .spec2023_1067] := by
  decide

/-- On 10 December 2026, Regulations 1534/91 and 246/2009 are dormant: no BER applies under
    them; 19/65 and 2821/71 are active. -/
theorem dormant_2026_12_10 :
    EnablingAct.reg1534_91.active ⟨2026, 12, 10⟩ = false ∧
    EnablingAct.reg246_2009.active ⟨2026, 12, 10⟩ = false ∧
    EnablingAct.reg19_65.active ⟨2026, 12, 10⟩ = true ∧
    EnablingAct.reg2821_71.active ⟨2026, 12, 10⟩ = true := by decide

/-- The two TTBERs succeed each other without gap or overlap. -/
theorem ttber_succession :
    BER.ttber316_2014.lastDay.addDays 1 = BER.ttber2026_877.start := by decide

/-- Grace rule: a longer grace period never removes the benefit of the threshold. -/
theorem withinThreshold_mono_grace (t g g' : Nat) (hist : List Nat) (hg : g ≤ g')
    (h : withinThreshold t g hist = true) : withinThreshold t g' hist = true := by
  unfold withinThreshold at *
  split at h
  · rfl
  · rename_i cur _
    simp only [Bool.or_eq_true, decide_eq_true_eq] at h ⊢
    rcases h with h | h
    · exact Or.inl h
    · right
      split at h
      · simp only [Bool.and_eq_true, decide_eq_true_eq] at h ⊢
        exact ⟨h.1, by omega⟩
      · simp at h

/-- Grace rule: a share initially above the threshold gets no grace (only the preceding year's
    share counts). -/
theorem no_grace_if_initially_above (t g : Nat) (h0 : Nat) (rest : List Nat) (cur : Nat)
    (hl : (h0 :: rest).getLast? = some cur) (h : t < h0) :
    withinThreshold t g (h0 :: rest) = decide (cur ≤ t) := by
  simp only [withinThreshold, hl, List.head?_cons]
  split <;> simp_all <;> omega

/-- VBER Art. 4(a): a fixed or minimum resale price is hardcore whatever the other terms;
    maximum and recommended prices are not. -/
theorem vber_rpm :
    (Vertical.Restriction.resalePrice .fixedOrMinimum).hardcore = true ∧
    (Vertical.Restriction.resalePrice .maximum).hardcore = false ∧
    (Vertical.Restriction.resalePrice .recommended).hardcore = false := ⟨rfl, rfl, rfl⟩

/-- VBER Art. 4(b)(i): active sales may be restricted into a territory shared by at most five
    exclusive distributors; six is too many. -/
theorem vber_five_distributors (n : Nat) :
    (Vertical.Restriction.activeSales true n false).hardcore = !decide (n ≤ 5) := by
  simp [Vertical.Restriction.hardcore]

/-- VBER Art. 4: a hardcore restriction removes the exemption whatever the market shares. -/
theorem vber_hardcore_not_exempt (a : Vertical.Agreement) (r : Vertical.Restriction)
    (hr : r ∈ a.restrictions) (hh : r.hardcore = true) : a.exempt = false := by
  have : a.noHardcore = false := by
    simp only [Vertical.Agreement.noHardcore, List.all_eq_false]
    exact ⟨r, hr, by simp [hh]⟩
  simp [Vertical.Agreement.exempt, this]

/-- VBER Art. 2(4): an agreement between competitors outside dual distribution is not
    exempted. -/
theorem vber_competitors (a : Vertical.Agreement) (hc : a.competitors = true)
    (hd : a.dualDistribution = false) : a.exempt = false := by
  simp [Vertical.Agreement.exempt, Vertical.Agreement.inScope, hc, hd]

/-- VBER Art. 2(6): a hybrid platform competing with its business users is not exempted even in
    dual distribution. -/
theorem vber_hybrid (a : Vertical.Agreement) (hc : a.competitors = true)
    (hh : a.hybridPlatform = true) : a.exempt = false := by
  simp [Vertical.Agreement.exempt, Vertical.Agreement.inScope, hc, hh]

/-- VBER Art. 5(1)(a): a non-compete of at most five years (outside supplier premises) is
    exempted; one month more is excluded. -/
theorem vber_non_compete (m : Nat) :
    (Vertical.Obligation.nonCompete ⟨some m, false, 0⟩).excluded = decide (60 < m) := by
  simp [Vertical.Obligation.excluded]

/-- Art. 5(1)(a) and (2). For an ordinary fixed term of at most five years the length
    of occupancy cannot itself exclude the obligation. -/
theorem vber_short_term (m occupancy : Nat) (premises : Bool) (h : m ≤ 60) :
    (Vertical.Obligation.nonCompete ⟨some m, premises, occupancy⟩).excluded = false := by
  simp [Vertical.Obligation.excluded, Nat.not_lt.mpr h]

/-- VBER Art. 5(1)(a): an indefinite non-compete is always excluded outside Art. 5(2). -/
theorem vber_indefinite_excluded :
    (Vertical.Obligation.nonCompete ⟨none, false, 0⟩).excluded = true := rfl

/-- VBER Art. 5(3): a post-term non-compete is never exempted beyond one year. -/
theorem vber_post_term (p : Vertical.PostTerm) (h : 12 < p.months) :
    (Vertical.Obligation.postTerm p).excluded = true := by
  simp [Vertical.Obligation.excluded]
  intros; omega

/-- VBER Art. 5: excluded obligations are severed; the agreement keeps the exemption and every
    remaining obligation is not excluded. -/
theorem vber_severed (a : Vertical.Agreement) (o : Vertical.Obligation)
    (h : o ∈ a.exemptObligations) : o.excluded = false := by
  unfold Vertical.Agreement.exemptObligations at h
  split at h
  · simp at h; simp [h.2]
  · simp at h

/-- Regulation 1/2003, Art. 1(2): an agreement covered by the VBER is not prohibited by
    Art. 101, without any decision. -/
theorem vber_not_prohibited (a : Vertical.Agreement) (b : Antitrust.Agreement)
    (hb : b.blockExempted = a.exempt) (h : a.exempt = true) : b.prohibited = false := by
  simp [Antitrust.Agreement.prohibited, Antitrust.Agreement.exempt, hb, h]

/-- TTBER Art. 4: every restriction hardcore between non-competitors is also hardcore between
    competitors (the competitor list is stricter). -/
theorem ttber_competitor_list_stricter (rec : Bool) (r : TechTransfer.Restriction)
    (h : TechTransfer.hardcoreNonCompetitors r = true) :
    TechTransfer.hardcoreCompetitors rec r = true := by
  cases r <;> simp_all [TechTransfer.hardcoreNonCompetitors, TechTransfer.hardcoreCompetitors]

/-- TTBER Art. 4(3): parties that become competitors after conclusion keep the non-competitor
    list unless they amend the agreement in a material respect. -/
theorem ttber_later_competitors (a : TechTransfer.Agreement)
    (h1 : a.competitorsAtConclusion = false) (h2 : a.materiallyAmended = false) :
    a.competitorList = false := by
  simp [TechTransfer.Agreement.competitorList, h1, h2]

/-- TTBER Art. 1(1)(c): agreements between more than two undertakings are outside the TTBER. -/
theorem ttber_two_parties (a : TechTransfer.Agreement) (h : a.parties ≠ 2) : a.exempt = false := by
  simp [TechTransfer.Agreement.exempt, TechTransfer.Agreement.eligibleAsideFromShares, h]

/-- TTBER Art. 2(2): once the licensed rights have lapsed (and know-how is public), the
    exemption ends. -/
theorem ttber_rights_lapsed (a : TechTransfer.Agreement) (h : a.rightsSubsist = false) :
    a.exempt = false := by
  simp [TechTransfer.Agreement.exempt, TechTransfer.Agreement.eligibleAsideFromShares, h]

/-- R&D BER Art. 6(2): between non-competitors, the exemption covers the whole R&D period
    whatever the market shares. -/
theorem rnd_noncompetitors_during_rnd (a : RnD.Agreement) (d : Date) (hc : a.competitors = false)
    (hd : d ≤ a.rndEnd) : a.periodOk d = true := by
  have : decide (d ≤ a.rndEnd) = true := decide_eq_true hd
  simp [RnD.Agreement.periodOk, RnD.Agreement.initialOk, hc, this]

/-- R&D BER Art. 6(1): competitors above 25 % at conclusion never benefit. -/
theorem rnd_competitors_above (a : RnD.Agreement) (d : Date) (hc : a.competitors = true)
    (hs : 2500 < a.shareAtConclusion) : a.periodOk d = false := by
  have : decide (a.shareAtConclusion ≤ 2500) = false := by simp; omega
  simp [RnD.Agreement.periodOk, RnD.Agreement.initialOk, hc, this]

/-- R&D BER Art. 8(c): price fixing to third parties is hardcore unless prices to immediate
    customers are fixed in joint distribution by a joint entity. -/
theorem rnd_price_fixing (e : RnD.Exploitation) (h : e.jointDistributionByJointEntity = false)
    (imm : Bool) : (RnD.Restriction.priceFixing imm).hardcore e = true := by
  simp [RnD.Restriction.hardcore, h]

/-- Specialisation BER Art. 5(c): market allocation is always hardcore. -/
theorem spec_allocation (a : Specialisation.Agreement) :
    Specialisation.Restriction.marketAllocation.hardcore a = true := rfl

/-- Specialisation BER Art. 3(2): with captive use, exceeding 20 % downstream loses the
    exemption even if the specialisation market is below 20 %. -/
theorem spec_captive (a : Specialisation.Agreement) (hc : a.captive = true)
    (hd : allWithin 2000 2 a.downstreamShares = false) : a.sharesOk = false := by
  simp [Specialisation.Agreement.sharesOk, hc, hd]

/-- The expired IBER and CBER exempt nothing on 10 December 2026. -/
theorem expired_exempt_nothing (p : Insurance.Pool) (c : Consortia.Consortium) :
    p.exemptOn ⟨2026, 12, 10⟩ = false ∧ c.exemptOn ⟨2026, 12, 10⟩ = false := by
  constructor
  · have : BER.iber267_2010.inForce ⟨2026, 12, 10⟩ = false := by decide
    simp [Insurance.Pool.exemptOn, this]
  · have : BER.cber906_2009.inForce ⟨2026, 12, 10⟩ = false := by decide
    simp [Consortia.Consortium.exemptOn, this]

/-! ## Part IV. Enabling acts: amendment, retroactivity, transitional relief, review and repeal
    (Arts. 2(2), 3, 4 and 8 of 19/65, 2821/71 and 1534/91; Arts. 2(2), 3, 4, 7 and 8 of
    246/2009) -/

/-- Art. 2(2): a BER may be repealed or amended where the basic facts have changed; under
    19/65, 2821/71 and 1534/91 a period must then be fixed for modifying the agreements the
    earlier BER covered (246/2009 does not require it). -/
def amendmentLawful (act : EnablingAct) (circumstancesChanged modificationPeriodFixed : Bool) :
    Bool :=
  circumstancesChanged &&
    match act with
    | .reg246_2009 => true
    | _ => modificationPeriodFixed

/-- Art. 3: the agreement facts relevant to retroactive application of a BER. -/
structure RetroFacts where
  /-- 19/65, 2821/71, 1534/91: a retroactive decision under Art. 6 of Regulation No 17 would
      have applied at the BER's entry into force. -/
  reg17RetroDecisionWouldApply : Bool
  /-- 246/2009: the agreement existed at the BER's entry into force. -/
  existedAtEntryIntoForce : Bool
  /-- 246/2009: it complies with the BER's conditions. -/
  compliesWithBER : Bool
  deriving DecidableEq, Repr

/-- Art. 3: a BER providing for retroactive effect may reach the agreement. -/
def retroactivityAllowed (act : EnablingAct) (f : RetroFacts) : Bool :=
  match act with
  | .reg246_2009 => f.existedAtEntryIntoForce && f.compliesWithBER
  | _ => f.reg17RetroDecisionWouldApply

/-- Art. 4: the occasions of transitional relief: agreements existing on 13 March 1962, or
    caught by Art. 85(1) EEC (now 101(1) TFEU) by virtue of an accession. -/
inductive Occasion where
  | original1962
  | accession1973
  | accession1981
  | accession1986
  | accession1995
  deriving DecidableEq, Repr

/-- Art. 4(1): the reference date at which the agreement must already exist. -/
def Occasion.existingOn : Occasion → Date
  | .original1962 => ⟨1962, 3, 13⟩
  | .accession1973 => ⟨1973, 1, 1⟩
  | .accession1981 => ⟨1981, 1, 1⟩
  | .accession1986 => ⟨1986, 1, 1⟩
  | .accession1995 => ⟨1995, 1, 1⟩

/-- Art. 4(1): the occasions each act allows. 1534/91 speaks of "new Member States" generally;
    its own accessions are 1995 (adopted in 1991). 246/2009 covers the 1995 accession only. -/
def occasionAllowed : EnablingAct → Occasion → Bool
  | .reg246_2009, o => o == .accession1995
  | .reg1534_91, o => o == .original1962 || o == .accession1995
  | _, _ => true

/-- Art. 4(2): the date before which an agreement subject to notification under Arts. 5 and
    25 of Regulation No 17 must have been notified (`none`: no notification condition). For the
    1995 accession, within six months of accession. -/
def notificationDeadline : EnablingAct → Occasion → Option Date
  | .reg246_2009, _ => none
  | _, .original1962 => some ⟨1963, 2, 1⟩
  | _, .accession1973 => some ⟨1973, 7, 1⟩
  | _, .accession1981 => some ⟨1981, 7, 1⟩
  | _, .accession1986 => some ⟨1986, 7, 1⟩
  | _, .accession1995 => some ⟨1995, 7, 1⟩

/-- The facts of an agreement seeking transitional relief under Art. 4. -/
structure TransitionalCase where
  occasion : Occasion
  createdOn : Date
  /-- Art. 4(1): it does not satisfy Art. 85(3) as it stands. -/
  satisfiesArt85_3 : Bool := false
  /-- Art. 4(2): it had to be notified under Regulation No 17. -/
  notificationRequired : Bool := false
  notifiedOn : Option Date := none
  /-- Months after the BER's entry into force when it was modified to satisfy Art. 85(3). -/
  modifiedWithinMonths : Option Nat := none
  /-- Art. 4(1): the modification was notified to the Commission within the BER's time limit. -/
  modificationNotified : Bool := false
  /-- 1995 accession: it already fell under Art. 53(1) of the EEA Agreement. -/
  underEEA53 : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4(1) and (2): the agreement may benefit from transitional relief provided by a BER.
    The modification time limit is `art4ModificationMonths` (none for 246/2009, which only fixes
    a period in the BER). -/
def transitionalRelief (act : EnablingAct) (c : TransitionalCase) : Bool :=
  occasionAllowed act c.occasion && decide (c.createdOn ≤ c.occasion.existingOn) &&
    !c.satisfiesArt85_3 &&
    !(c.occasion == .accession1995 && c.underEEA53) &&
    (match art4ModificationMonths act with
      | none => true
      | some m =>
        (match c.modifiedWithinMonths with
          | some k => decide (k ≤ m)
          | none => false) && c.modificationNotified) &&
    (match notificationDeadline act c.occasion with
      | none => true
      | some dl =>
        !c.notificationRequired ||
          match c.notifiedOn with
          | some d => decide (d < dl)
          | none => false)

/-- Art. 4(3) (not in 246/2009): the relief cannot be invoked in actions pending at the BER's
    entry into force nor to claim damages from third parties. -/
def reliefInvocable (act : EnablingAct) (pendingAction damagesClaim : Bool) : Bool :=
  match act with
  | .reg246_2009 => true
  | _ => !pendingAction && !damagesClaim

/-- Art. 8 of 19/65: the Commission's proposal for amending the Regulation, before
    1 January 1970. -/
def reg19_65ProposalBefore : Date := ⟨1970, 1, 1⟩

/-- Art. 8 of 1534/91: report to Parliament and Council not later than six years after the
    entry into force of the Commission BER provided for in Art. 1. -/
def reg1534_91ReportDue (berEntryIntoForce : Date) : Date := berEntryIntoForce.addMonths 72

/-- Art. 7 of 246/2009: Regulation 479/92 is repealed; references to it read as references to
    246/2009 according to the correlation table of Annex II. -/
def readReference (actCited : String) : String :=
  if actCited == "479/92" then "246/2009" else actCited

/-- Art. 8 of 246/2009: entry into force on the twentieth day after publication
    (OJ L 79, 25 March 2009), i.e. 14 April 2009. -/
def reg246_2009Published : Date := ⟨2009, 3, 25⟩
def reg246_2009InForce : Date := reg246_2009Published.addDays 20

/-- Without a modification under Art. 4(1), no relief under the three older acts. -/
theorem no_relief_without_modification (act : EnablingAct) (c : TransitionalCase)
    (h : act ≠ .reg246_2009) (hm : c.modifiedWithinMonths = none) :
    transitionalRelief act c = false := by
  cases act <;> simp_all [transitionalRelief, art4ModificationMonths]

end EuLaw.Competition.BlockExemptions
