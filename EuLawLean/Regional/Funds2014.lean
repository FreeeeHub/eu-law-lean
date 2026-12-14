import EuLawLean.Time.Calendar

/-!
# The 2014-2020 Fund-specific cohesion Regulations: ERDF 1301/2013, Cohesion Fund 1300/2013, ETC 1299/2013

Sources (texts retrieved from CELLAR on 10 December 2026):

* Regulation (EU) No 1301/2013 of the European Parliament and of the Council of 17 December 2013
  on the European Regional Development Fund and on specific provisions concerning the Investment
  for growth and jobs goal and repealing Regulation (EC) No 1080/2006, OJ L 347, 20.12.2013,
  p. 289, latest consolidated version 02013R1301-20200424 (amended by Regulation (EU, Euratom)
  2018/1046, Regulation (EU) 2020/460 (CRII) and Regulation (EU) 2020/558 (CRII+)).
* Regulation (EU) No 1300/2013 of the European Parliament and of the Council of 17 December 2013
  on the Cohesion Fund and repealing Council Regulation (EC) No 1084/2006, OJ L 347, 20.12.2013,
  p. 281. Never amended: the only consolidated version is 02013R1300-20131220.
* Regulation (EU) No 1299/2013 of the European Parliament and of the Council of 17 December 2013
  on specific provisions for the support from the European Regional Development Fund to the
  European territorial cooperation goal, OJ L 347, 20.12.2013, p. 259. Never amended: the only
  consolidated version is 02013R1299-20131220.

Context read alongside (not formalised here, cited where a rule of these three Regulations only
makes sense with it): the Common Provisions Regulation (EU) No 1303/2013, consolidated version
02013R1303-20240301 (last amended by Regulation (EU) 2024/795, STEP); Commission Implementing
Decision 2014/99/EU (eligible regions and Cohesion Fund Member States); Regulations (EU)
2021/1058 (ERDF and Cohesion Fund 2021-2027) and 2021/1059 (Interreg 2021-2027).

## Legal status on 10 December 2026

* **Not repealed.** The task brief said the three Regulations were "repealed by 2021/1058 and
  2021/1059 except for ongoing operations". That is not what the texts say: neither successor
  contains a repeal clause. Art. 15 of Regulation (EU) 2021/1058 reads "Regulations (EU)
  No 1300/2013 and (EU) No 1301/2013 or any act adopted thereunder shall continue to apply to
  programmes and operations supported by the ERDF or the Cohesion Fund under the 2014-2020
  programming period", and Art. 64 of Regulation (EU) 2021/1059 says the same of Regulation (EU)
  No 1299/2013. The successors simply do not govern the 2014-2020 programmes. CELLAR flags all
  three acts in force with no end of validity and no repealing act; that metadata is right.
* **Not spent either.** They are temporally exhausted for new programming (the eligibility period
  ended on 31 December 2023, CPR Art. 65(2)), but they still govern the closure of the 2014-2020
  programmes: the final accounting year ran from 1 July 2023 to 30 June 2024 (CPR Art. 141(1)),
  the final interim payment application was due by 31 July 2025 (CPR Art. 135(6), STEP), and the
  closure documents may be submitted until 15 February 2026 (CPR Art. 138, second subparagraph,
  STEP). On 10 December 2026 the Commission is examining closure packages, paying final balances
  and recovering amounts; the durability obligation (CPR Art. 71) and the legacy re-use of
  financial instrument resources (CPR Art. 45, at least eight years after the end of the
  eligibility period, so to 31 December 2031) still bite on operations financed under them.
* Their Commission empowerments (ERDF Art. 14(2), CF Art. 7(2), ETC Art. 29(2)) expired on
  31 December 2020; their review clauses (ERDF Art. 16, CF Art. 9, ETC Art. 31) fell due on the
  same date.
* No pending proposal concerns them. The Commission's July 2025 proposals for 2028-2034
  (National and Regional Partnership Plans) concern the next period only.

## Corrections to the task brief

* Repeal: see above (no repeal clause; "continue to apply" clauses).
* ETC total: Art. 4(1) of 1299/2013 (never amended) still reads 2,75 % = EUR 8 948 259 330, split
  74,05 % (EUR 6 626 631 760), 20,36 % (EUR 1 821 627 570) and 5,59 % (EUR 500 000 000). But
  CPR Art. 92(9), as amended by Regulation (EU) 2017/2305, now sets the ETC resources at 2,69 % =
  EUR 8 865 148 841. The later, specific CPR figure prevails for the total; the 1299 amounts are
  modelled as enacted and the gap (EUR 83 110 489) is a theorem. The three ETC percentages are
  roundings to the nearest basis point of the amounts, not exact shares (theorems below).
* Co-financing "max 85 %" for ETC is not in 1299/2013: it is CPR Art. 120(3), fourth
  subparagraph ("no higher than 85 %" per priority axis), with the ten-point increase of
  Art. 120(5) and the 100 % rates of CPR Art. 25a(1), (1a) and (1b) for the accounting years
  2020-2021, 2021-2022 and 2023-2024. Modelled here as the ETC ceiling, citing the CPR.
* Cohesion Fund eligibility: 15 Member States in 2014-2020, but Cyprus only "on a transitional
  and specific basis" (Implementing Decision 2014/99/EU, Annexes IV and V).

## Provisions modelled

ERDF (1301/2013): Art. 3(1) productive investment by enterprise size, the tourism ceilings
(EUR 10 m, EUR 20 m for UNESCO heritage), Art. 3(3) exclusions with the CRII+ carve-out for
undertakings in difficulty; Art. 4 thematic concentration: the region reclassification rules of
Art. 4(1) second and third subparagraphs, the 80/60/50 % and 20/15/12 % floors, the "two or
more" objectives, Art. 4(2) national compensation, Art. 4(3) counting Cohesion Fund resources
(pro rata by population, less developed floor raised to 15 %), the CRII+ disapplication (CPR
Art. 25a(5)); Art. 7(4) 5 % for sustainable urban development; Arts. 11 and 12 (specific
allocations outside Art. 4, permitted objectives, Mayotte 50 %); Art. 12(4) excluded uses;
Art. 6(2) target year; Arts. 13 to 17 dates.

Cohesion Fund (1300/2013): Art. 2(1) scope, Art. 2(2) exclusions (compared with the ERDF), Art. 3
EUR 10 000 000 000 to the CEF and its pro rata deduction (CPR Art. 92(6)), Art. 4 investment
priorities mapped to thematic objectives, eligible Member States (Decision 2014/99/EU), Arts. 6
to 10 dates.

ETC (1299/2013): components (Art. 2), cross-border eligibility and the 150 km maritime rule with
the outermost-region exception (Art. 3(1)), third countries (Art. 3(2), (4)), resources and
split (Art. 4(1)), outermost regions 150 % and EUR 50 m (Art. 4(2)), ENI/IPA matching (Art. 4(5)),
transfer option 15 % (Art. 5), thematic concentration 80 % on at most four objectives (Art. 6),
technical assistance caps (Art. 17), staff flat rate 20 % (Art. 19), location of operations 20 % /
30 % (Art. 20), partnership requirements for operations and sole beneficiaries (Art. 12(2) to
(4)), lead beneficiary location (Art. 13(4), (5)), annual reports (Art. 14 with CPR Art. 25a(9)),
time limits of one and three months (Arts. 8(13), 23(4), 25(2)), co-financing ceiling (CPR).

## Arithmetic and assumptions

* Amounts are natural numbers of euros; "at least p % of x" is `100 * a ≥ p * x` (no division).
  Basis-point rounding to nearest is `(2 * 10000 * a + x) / (2 * x)`.
* Art. 4 of 1301 is applied per category of region on the ERDF resources at national level for
  that category, excluding the specific additional allocations of Arts. 11 and 12 (as those
  articles say). Amounts for thematic objective 4 count also towards objectives 1 to 4.
* Art. 4(1), second subparagraph, applies only to regions classified "more developed" under CPR
  Art. 90(2)(c); the third subparagraph (islands, outermost regions) is applied first, so an
  outermost region is always "less developed" for Art. 4. That ordering matters only for a region
  meeting both, which is not a case in the 2014 lists.
* Art. 17 of 1299: for programmes up to EUR 50 m the cap is 7 % of the total, raised to
  EUR 1,5 m if lower and lowered to EUR 3 m if higher (the floor raises the cap, it is not a
  spending obligation). "Total amount allocated to a cooperation programme" is read as the ERDF
  allocation.
* CPR Art. 120(5) (+10 points for priority axes wholly through financial instruments or CLLD) is
  read as also raising the ETC 85 % ceiling (it refers to "the maximum co-financing rate under
  paragraph 3", which contains the ETC subparagraph), capped at 100 %.
* Region, programme and beneficiary facts (border type, distances, NUTS level, establishment) are
  inputs; NUTS lists and the cross-border area decisions (Commission Implementing Decision 2014/388/EU) are
  not reproduced.

Not modelled: investment priorities of ERDF Art. 5 beyond their thematic objective, the indicator
annexes (only the target year), the programme content requirements of ETC Art. 8 (only Art. 8(13)
and the EUR 15 m threshold of Art. 8(2)(c)), management and audit functions beyond designation
and time limits, ENI/IPA financing agreements, CPR rules generally (another module).
-/

namespace EuLaw.Regional.Funds2014

open EuLaw.Time

/-! ## The three acts, their dates and their status -/

/-- The three Fund-specific Regulations of the 2014-2020 period. -/
inductive Act where
  /-- Regulation (EU) No 1301/2013 (ERDF). -/
  | erdf
  /-- Regulation (EU) No 1300/2013 (Cohesion Fund). -/
  | cohesionFund
  /-- Regulation (EU) No 1299/2013 (European territorial cooperation). -/
  | etc
  deriving DecidableEq, Repr

/-- CELEX numbers. -/
def Act.celex : Act → String
  | .erdf => "32013R1301"
  | .cohesionFund => "32013R1300"
  | .etc => "32013R1299"

/-- Publication of all three in OJ L 347 of 20 December 2013. -/
def publication : Date := ⟨2013, 12, 20⟩

/-- ERDF Art. 17, CF Art. 10, ETC Art. 32: entry into force on the day following publication. -/
def entryIntoForce : Date := ⟨2013, 12, 21⟩

/-- ERDF Art. 17 (Art. 12(6), Mayotte) and ETC Art. 32 (Arts. 4, 27, 28): application with effect
    from 1 January 2014. -/
def retroactiveApplication : Date := ⟨2014, 1, 1⟩

/-- The programming periods: the 2014-2020 one and the 2021-2027 one. -/
inductive Period where
  | p2007_2013
  | p2014_2020
  | p2021_2027
  deriving DecidableEq, Repr

/-- The act that governs ERDF, Cohesion Fund or ETC support of a programme of a given period:
    the predecessor Regulations 1080/2006 and 1084/2006 keep governing 2007-2013 assistance until
    closure (ERDF Art. 13(1), CF Art. 6(1), ETC Art. 30(1)); the 2013 Regulations govern
    2014-2020 programmes, also after 2021 (Art. 15 of 2021/1058, Art. 64 of 2021/1059); they do
    not govern 2021-2027 programmes. -/
def governs (_a : Act) : Period → Bool
  | .p2014_2020 => true
  | _ => false

/-- Neither 2021/1058 nor 2021/1059 contains a repeal clause for these acts. -/
def repealingAct (_a : Act) : Option String := none

/-- The predecessor each act repealed with effect from 1 January 2014 (ERDF Art. 15, CF Art. 8);
    the ETC Regulation repealed nothing (ETC support was in 1080/2006). -/
def repeals : Act → Option String
  | .erdf => some "32006R1080"
  | .cohesionFund => some "32006R1084"
  | .etc => none

/-- CPR Art. 65(2): last day on which expenditure can be incurred and paid. -/
def eligibilityEnd : Date := ⟨2023, 12, 31⟩
/-- CPR Art. 65(2): expenditure is eligible from the submission of the programme or from
    1 January 2014, whichever is earlier. -/
def eligibilityStart (submission : Date) : Date :=
  if submission ≤ ⟨2014, 1, 1⟩ then submission else ⟨2014, 1, 1⟩
/-- CPR Art. 141(1): the final accounting year runs from 1 July 2023 to 30 June 2024. -/
def finalAccountingYearEnd : Date := ⟨2024, 6, 30⟩
/-- CPR Art. 135(6) (STEP, Reg. 2024/795): final application for interim payment. -/
def finalInterimApplication : Date := ⟨2025, 7, 31⟩
/-- CPR Art. 138, first subparagraph, with Art. 63(5) of the Financial Regulation: closure
    documents by 15 February 2025. -/
def closureDocumentsNormal : Date := ⟨2025, 2, 15⟩
/-- CPR Art. 138, second subparagraph (STEP): the Member State may submit them by
    15 February 2026. -/
def closureDocumentsExtended : Date := ⟨2026, 2, 15⟩
/-- CPR Art. 45: legacy resources of financial instruments re-used for at least eight years after
    the end of the eligibility period. -/
def legacyEnd : Date := ⟨2031, 12, 31⟩

/-- Phases of the life of a 2014-2020 programme. -/
inductive Phase where
  | beforeApplication
  | eligibility
  | finalAccountingYear
  | closure
  | legacy
  | over
  deriving DecidableEq, Repr

/-- The phase on a given day. "closure" runs while closure packages can still be submitted or
    examined and final balances paid; the end of examination depends on each programme, so we
    use the end of the legacy period as the outer bound and call the time from the extended
    closure deadline to it "legacy". -/
def phase (d : Date) : Phase :=
  if d < retroactiveApplication then .beforeApplication
  else if d ≤ eligibilityEnd then .eligibility
  else if d ≤ finalAccountingYearEnd then .finalAccountingYear
  else if d ≤ closureDocumentsExtended then .closure
  else if d ≤ legacyEnd then .legacy
  else .over

/-- Whether the act still has legal effects on a day (it is "spent" only once the legacy period
    is over). -/
def stillApplies (d : Date) : Bool := phase d != .over && phase d != .beforeApplication

/-- Final balance under CPR Art. 141(2): no later than three months after acceptance of the
    accounts of the final accounting year or one month after acceptance of the final
    implementation report, whichever is later. -/
def finalBalanceDeadline (accountsAccepted reportAccepted : Date) : Date :=
  let a := accountsAccepted.addMonths 3
  let b := reportAccepted.addMonths 1
  if a ≤ b then b else a

/-- ERDF Art. 14(2), CF Art. 7(2), ETC Art. 29(2): empowerment from 21 December 2013 to
    31 December 2020. -/
def delegationStart : Date := ⟨2013, 12, 21⟩
/-- End of the empowerment. -/
def delegationEnd : Date := ⟨2020, 12, 31⟩
/-- Whether the Commission may adopt a delegated act under these Regulations on a day. -/
def mayAdoptDelegated (d : Date) : Bool := decide (delegationStart ≤ d) && decide (d ≤ delegationEnd)

/-- ERDF Art. 14(5), CF Art. 7(5), ETC Art. 29(5): objection period of two months, extended by
    two months at the initiative of Parliament or Council. -/
def objectionPeriodMonths (extended : Bool) : Nat := if extended then 4 else 2

/-- ERDF Art. 16, CF Art. 9, ETC Art. 31: review by 31 December 2020. -/
def reviewDeadline : Date := ⟨2020, 12, 31⟩

/-- ERDF Art. 6(2), CF Art. 5(2), ETC Art. 16(2): target year for the output indicators. -/
def indicatorTargetYear : Nat := 2023

/-! ## Thematic objectives (CPR Art. 9, first paragraph) -/

/-- The eleven thematic objectives of CPR Art. 9, first paragraph, as numbered there. -/
inductive TO where
  | t1 | t2 | t3 | t4 | t5 | t6 | t7 | t8 | t9 | t10 | t11
  deriving DecidableEq, Repr

/-- All thematic objectives. -/
def allTOs : List TO := [.t1, .t2, .t3, .t4, .t5, .t6, .t7, .t8, .t9, .t10, .t11]

/-- The number of a thematic objective. -/
def TO.num : TO → Nat
  | .t1 => 1 | .t2 => 2 | .t3 => 3 | .t4 => 4 | .t5 => 5 | .t6 => 6
  | .t7 => 7 | .t8 => 8 | .t9 => 9 | .t10 => 10 | .t11 => 11

/-- An allocation of resources by thematic objective, in euros. -/
abbrev Alloc := TO → Nat

/-- Total of an allocation. -/
def Alloc.total (a : Alloc) : Nat := (allTOs.map a).sum

/-- Sum over a list of objectives. -/
def Alloc.sumOn (a : Alloc) (l : List TO) : Nat := (l.map a).sum

/-! ## ERDF: scope of support (1301/2013 Art. 3) -/

/-- Size of an enterprise (SME within the meaning of Recommendation 2003/361/EC). -/
inductive Size where
  | sme
  | large
  deriving DecidableEq, Repr

/-- A productive investment in an enterprise. `priority` is the number of the investment
    priority group of Art. 5 (equal to the thematic objective). -/
structure ProductiveInvestment where
  size : Size
  priority : Nat
  /-- Cooperation between large enterprises and SMEs (Art. 3(1)(b), for priority 2). -/
  largeSmeCooperation : Bool
  /-- Located in an outermost region (Art. 12(5)). -/
  outermost : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1)(a), (b) and Art. 12(5): productive investment is supported in SMEs; irrespective of
    size for priorities 1 and 4, and for priority 2 where it involves large-SME cooperation; in
    the outermost regions irrespective of size. -/
def ProductiveInvestment.eligible (p : ProductiveInvestment) : Bool :=
  p.size == .sme || p.priority == 1 || p.priority == 4 ||
    (p.priority == 2 && p.largeSmeCooperation) || p.outermost

/-- Art. 3(1), second subparagraph (as amended by 2018/1046): cultural and sustainable tourism
    infrastructure is small-scale if the ERDF contribution is at most EUR 10 m, EUR 20 m for
    cultural heritage within the 1972 UNESCO Convention. -/
def tourismCeiling (unescoHeritage : Bool) : Nat :=
  if unescoHeritage then 20000000 else 10000000

/-- Whether tourism infrastructure is small-scale and eligible. -/
def tourismEligible (erdfContribution : Nat) (unescoHeritage : Bool) : Bool :=
  decide (erdfContribution ≤ tourismCeiling unescoHeritage)

/-- Facts about an operation relevant to the exclusions of ERDF Art. 3(3) and CF Art. 2(2). -/
structure Operation where
  nuclearPowerStation : Bool
  /-- Reducing emissions of activities in Annex I to Directive 2003/87/EC (ETS). -/
  etsAnnexIReduction : Bool
  tobacco : Bool
  undertakingInDifficulty : Bool
  /-- The undertaking receives support under the COVID-19 Temporary Framework or the de minimis
      Regulations 1407/2013, 1408/2013, 717/2014 (ERDF Art. 3(3)(d) as amended by 2020/558). -/
  temporaryFrameworkOrDeMinimis : Bool
  airportInfrastructure : Bool
  /-- Related to environmental protection or accompanied by mitigation investment. -/
  airportEnvironmental : Bool
  housing : Bool
  /-- Housing investment promoting energy efficiency or renewable energy use. -/
  housingEnergy : Bool
  deriving DecidableEq, Repr

/-- ERDF Art. 3(3): the ERDF does not support the listed operations. Since CRII+ an undertaking
    receiving Temporary Framework or de minimis support is not "in difficulty" for this point. -/
def erdfExcluded (o : Operation) : Bool :=
  o.nuclearPowerStation || o.etsAnnexIReduction || o.tobacco ||
    (o.undertakingInDifficulty && !o.temporaryFrameworkOrDeMinimis) ||
    (o.airportInfrastructure && !o.airportEnvironmental)

/-- CF Art. 2(2): the Cohesion Fund does not support the listed operations; the Regulation was
    never amended, so there is no CRII+ carve-out, and housing is excluded unless it promotes
    energy efficiency or renewables. -/
def cfExcluded (o : Operation) : Bool :=
  o.nuclearPowerStation || o.etsAnnexIReduction || (o.housing && !o.housingEnergy) ||
    o.tobacco || o.undertakingInDifficulty ||
    (o.airportInfrastructure && !o.airportEnvironmental)

/-- Everything the ERDF may not support, the Cohesion Fund may not support either. -/
theorem erdfExcluded_imp_cfExcluded (o : Operation) (h : erdfExcluded o = true) :
    cfExcluded o = true := by
  cases o with
  | mk n e t u tf a ae ho he =>
    cases n <;> cases e <;> cases t <;> cases u <;> cases tf <;> cases a <;> cases ae <;>
      cases ho <;> cases he <;> simp_all [erdfExcluded, cfExcluded]

/-- The converse fails: an undertaking in difficulty with Temporary Framework support may get
    ERDF support (CRII+) but not Cohesion Fund support. -/
theorem cf_stricter_undertaking_in_difficulty :
    let o : Operation := ⟨false, false, false, true, true, false, false, false, false⟩
    erdfExcluded o = false ∧ cfExcluded o = true := by decide

/-- The converse fails for housing as well. -/
theorem cf_stricter_housing :
    let o : Operation := ⟨false, false, false, false, false, false, false, true, false⟩
    erdfExcluded o = false ∧ cfExcluded o = true := by decide

/-! ## ERDF: thematic concentration (1301/2013 Art. 4) -/

/-- Categories of region (CPR Art. 90(2)). -/
inductive Category where
  | lessDeveloped
  | transition
  | moreDeveloped
  deriving DecidableEq, Repr

/-- Facts about a NUTS 2 region relevant to Art. 4(1), second and third subparagraphs. -/
structure Region where
  /-- Its category under CPR Art. 90(2) (Decision 2014/99/EU). -/
  category : Category
  /-- GDP per capita below 75 % of the EU-25 average in 2007-2013, or phasing-out status in
      2007-2013. -/
  former2007Convergence : Bool
  /-- A region consisting solely of an island Member State or of islands of a Cohesion Fund
      Member State, or an outermost region. -/
  islandOrOutermost : Bool
  deriving DecidableEq, Repr

/-- Art. 4(1), second and third subparagraphs: the category used for thematic concentration. -/
def Region.art4Category (r : Region) : Category :=
  if r.islandOrOutermost then .lessDeveloped
  else if r.category == .moreDeveloped && r.former2007Convergence then .transition
  else r.category

/-- Art. 4(1)(a)(i), (b)(i), (c)(i): minimum percentage for thematic objectives 1 to 4. -/
def min1to4 : Category → Nat
  | .moreDeveloped => 80
  | .transition => 60
  | .lessDeveloped => 50

/-- Art. 4(1)(a)(ii), (b)(ii), (c)(ii) and Art. 4(3): minimum percentage for thematic objective
    4 (low-carbon economy); 15 % instead of 12 % in less developed regions where Cohesion Fund
    resources are counted. -/
def minTO4 (cfCounted : Bool) : Category → Nat
  | .moreDeveloped => 20
  | .transition => 15
  | .lessDeveloped => if cfCounted then 15 else 12

/-- The ERDF resources of one category of region at national level, and the Cohesion Fund
    resources for Art. 4(a) of 1300/2013 attributed to it (Art. 4(3); zero if not used). -/
structure CategoryAlloc where
  category : Category
  erdf : Alloc
  cfLowCarbon : Nat

/-- The four objectives of Art. 4(1)(i). -/
def to1to4 : List TO := [.t1, .t2, .t3, .t4]

/-- "Two or more of the thematic objectives" 1 to 4 receive resources. -/
def twoOrMore (a : Alloc) : Bool := 2 ≤ (to1to4.filter (fun t => 0 < a t)).length

/-- Art. 4(1) for one category, without compensation: two or more objectives among 1 to 4,
    their share at least the minimum, and the share of objective 4 (plus counted Cohesion Fund
    resources) at least its minimum. -/
def CategoryAlloc.meets (c : CategoryAlloc) (cfCounted : Bool) : Bool :=
  twoOrMore c.erdf &&
    decide (min1to4 c.category * c.erdf.total ≤ 100 * c.erdf.sumOn to1to4) &&
    decide (minTO4 cfCounted c.category * c.erdf.total ≤
      100 * (c.erdf .t4 + (if cfCounted then c.cfLowCarbon else 0)))

/-- Art. 4(3), last sentence: Cohesion Fund resources are attributed to the categories pro rata
    to their shares of the Member State's population (rounded down). -/
def proRataCF (cf popCategory popTotal : Nat) : Nat := cf * popCategory / popTotal

/-- Figures of one category for Art. 4(2): total ERDF, amount for objectives 1 to 4, amount for
    objective 4. -/
structure Figures where
  category : Category
  total : Nat
  to1to4 : Nat
  to4 : Nat
  deriving DecidableEq, Repr

/-- Art. 4(1) on the figures of one category (no "two or more" test, no CF counting). -/
def Figures.meets (f : Figures) : Bool :=
  decide (min1to4 f.category * f.total ≤ 100 * f.to1to4) &&
    decide (minTO4 false f.category * f.total ≤ 100 * f.to4)

/-- Required amount (times 100) for objectives 1 to 4 summed over categories. -/
def required1to4 (l : List Figures) : Nat := (l.map fun f => min1to4 f.category * f.total).sum
/-- Required amount (times 100) for objective 4 summed over categories. -/
def requiredTO4 (l : List Figures) : Nat := (l.map fun f => minTO4 false f.category * f.total).sum
/-- Amount for objectives 1 to 4 summed over categories. -/
def sum1to4 (l : List Figures) : Nat := (l.map (·.to1to4)).sum
/-- Amount for objective 4 summed over categories. -/
def sumTO4 (l : List Figures) : Nat := (l.map (·.to4)).sum

/-- Art. 4(2): a category may fall below its minimum if others compensate, so that the national
    sums are at least those that the minima would give. -/
def nationalMeets (l : List Figures) : Bool :=
  decide (required1to4 l ≤ 100 * sum1to4 l) && decide (requiredTO4 l ≤ 100 * sumTO4 l)

/-- Art. 4(2) only relaxes Art. 4(1): a Member State meeting every category minimum meets the
    national sums. -/
theorem nationalMeets_of_all (l : List Figures) (h : ∀ f ∈ l, f.meets = true) :
    nationalMeets l = true := by
  induction l with
  | nil => rfl
  | cons f l ih =>
    have hf := h f (List.mem_cons_self ..)
    have hl := ih (fun g hg => h g (List.mem_cons_of_mem _ hg))
    simp only [nationalMeets, Figures.meets, Bool.and_eq_true, decide_eq_true_eq] at hf hl ⊢
    simp only [required1to4, requiredTO4, sum1to4, sumTO4, List.map_cons, List.sum_cons] at hl ⊢
    constructor <;> omega

/-- The converse fails: a transition region below 60 % compensated by a more developed region
    above 80 % meets Art. 4(2) but not Art. 4(1). -/
theorem compensation_example :
    let md : Figures := ⟨.moreDeveloped, 1000, 950, 300⟩
    let tr : Figures := ⟨.transition, 1000, 550, 150⟩
    nationalMeets [md, tr] = true ∧ tr.meets = false := by decide

/-- Art. 4(3) is an option, not always an advantage: a less developed category with 13 % for
    objective 4 meets the 12 % floor, but if Cohesion Fund resources are counted and none is
    attributed to it, the floor becomes 15 % and it fails. -/
theorem cf_option_can_hurt :
    let a : Alloc := fun t => match t with
      | .t1 => 300 | .t2 => 100 | .t4 => 130 | .t7 => 470 | _ => 0
    let c : CategoryAlloc := ⟨.lessDeveloped, a, 0⟩
    c.meets false = true ∧ c.meets true = false := by decide

/-- The floors are ordered: more developed regions carry the highest concentration duty. -/
theorem floors_ordered :
    min1to4 .lessDeveloped < min1to4 .transition ∧ min1to4 .transition < min1to4 .moreDeveloped ∧
    minTO4 false .lessDeveloped < minTO4 false .transition ∧
    minTO4 false .transition < minTO4 false .moreDeveloped := by decide

/-- The objective 4 floor never exceeds the objectives 1 to 4 floor (so both can be met by the
    same euros). -/
theorem to4_floor_le (c : Category) (b : Bool) : minTO4 b c ≤ min1to4 c := by
  cases c <;> cases b <;> decide

/-- CPR Art. 25a(5) (CRII+): allocations in programme amendments submitted, or transfers
    notified, on or after 24 April 2020 are not subject to thematic concentration. -/
def crIIPlusDate : Date := ⟨2020, 4, 24⟩

/-- Whether Art. 4 applies to an allocation, given the date of the amendment request (none for
    the allocation of the original programme). -/
def concentrationApplies (amendment : Option Date) : Bool :=
  match amendment with
  | none => true
  | some d => decide (d < crIIPlusDate)

/-- Art. 11 (northernmost sparsely populated regions): Art. 4 does not apply to the specific
    additional allocation, which goes to objectives 1, 2, 3, 4 and 7. -/
def northernmostAllowed (t : TO) : Bool := t ∈ [.t1, .t2, .t3, .t4, .t7]

/-- Whether an allocation of the northernmost specific allocation is confined to its objectives. -/
def northernmostMeets (a : Alloc) : Bool := allTOs.all fun t => northernmostAllowed t || a t == 0

/-- Art. 12(6): Art. 4 does not apply to the ERDF part of Mayotte's envelope; at least 50 % of it
    goes to objectives 1, 2, 3, 4 and 6. -/
def mayotteMeets (a : Alloc) : Bool :=
  decide (50 * a.total ≤ 100 * a.sumOn [.t1, .t2, .t3, .t4, .t6])

/-- Art. 12(4): uses excluded from the outermost regions' specific additional allocation. -/
inductive OutermostUse where
  | thematicObjective
  | freightAndStartUpTransport
  | storageSizeHumanCapital
  | operatingAidPSO
  | annexIProducts
  | passengerTransportAid107_2a
  | taxOrSocialChargeExemption
  deriving DecidableEq, Repr

/-- Art. 12(1), (2), (4): whether the specific additional allocation may finance a use. -/
def outermostAllowed : OutermostUse → Bool
  | .annexIProducts | .passengerTransportAid107_2a | .taxOrSocialChargeExemption => false
  | _ => true

/-- Art. 7(4): at least 5 % of national ERDF resources under the Investment for growth and jobs
    goal to integrated sustainable urban development actions delegated to urban authorities. -/
def urbanMeets (urban nationalErdf : Nat) : Bool := decide (5 * nationalErdf ≤ 100 * urban)

/-! ## Cohesion Fund (1300/2013) -/

/-- Implementing Decision 2014/99/EU, Annex IV: Member States eligible for the Cohesion Fund. -/
def cfEligible : List String :=
  ["BG", "CZ", "EE", "EL", "HR", "LV", "LT", "HU", "MT", "PL", "PT", "RO", "SI", "SK"]

/-- Annex V: eligible on a transitional and specific basis. -/
def cfTransitional : List String := ["CY"]

/-- Whether a Member State receives Cohesion Fund support in 2014-2020. -/
def cfSupported (ms : String) : Bool := ms ∈ cfEligible || ms ∈ cfTransitional

/-- CF Art. 2(1): the three fields of support. -/
inductive CFField where
  | environment
  | tenT
  | technicalAssistance
  deriving DecidableEq, Repr

/-- CF Art. 4: the investment priorities (a) to (e) and their thematic objectives (4, 5, 6, 7,
    11): the Cohesion Fund supports no other objective. -/
def cfPriorityTO : Fin 5 → TO
  | 0 => .t4 | 1 => .t5 | 2 => .t6 | 3 => .t7 | 4 => .t11

/-- The thematic objectives the Cohesion Fund may support. -/
def cfObjectives : List TO := [.t4, .t5, .t6, .t7, .t11]

/-- CF Art. 3 and CPR Art. 92(6): EUR 10 000 000 000 of Cohesion Fund support to the Connecting
    Europe Facility. -/
def cefTransfer : Nat := 10000000000

/-- CPR Art. 92(6), second subparagraph: each Member State's contribution is pro rata to its
    Cohesion Fund allocation (rounded down). -/
def cefShare (msAllocation totalAllocation : Nat) : Nat := cefTransfer * msAllocation / totalAllocation

/-- The CEF shares never exceed the transfer. -/
theorem cefShare_le (m t : Nat) (h : m ≤ t) : cefShare m t ≤ cefTransfer := by
  unfold cefShare
  rcases Nat.eq_zero_or_pos t with ht | ht
  · subst ht; simp
  · exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm t]; exact Nat.mul_le_mul_left _ h)

/-- CPR Art. 120(3)(a): co-financing ceiling of the Cohesion Fund, in percent. -/
def cfCoFinancingMax : Nat := 85

/-! ## European territorial cooperation (1299/2013) -/

/-- Art. 2: the three components. -/
inductive Component where
  | crossBorder
  | transnational
  | interregional
  deriving DecidableEq, Repr

/-- Art. 4(1): resources for the ETC goal, as enacted (2,75 %). -/
def etcTotal1299 : Nat := 8948259330
/-- CPR Art. 92(9) as amended by Regulation (EU) 2017/2305: 2,69 %. -/
def etcTotalCPR : Nat := 8865148841

/-- Art. 4(1)(a) to (c): amounts per component. -/
def componentAmount : Component → Nat
  | .crossBorder => 6626631760
  | .transnational => 1821627570
  | .interregional => 500000000

/-- Art. 4(1)(a) to (c): percentages stated, in basis points. -/
def componentBp : Component → Nat
  | .crossBorder => 7405
  | .transnational => 2036
  | .interregional => 559

/-- The three components. -/
def components : List Component := [.crossBorder, .transnational, .interregional]

/-- Share of `a` in `x`, in basis points, rounded to nearest. -/
def bpNearest (a x : Nat) : Nat := (2 * 10000 * a + x) / (2 * x)

/-- Art. 4(1): the component amounts add up to the total. -/
theorem etc_split_sum : (components.map componentAmount).sum = etcTotal1299 := by decide

/-- Art. 4(1): the stated percentages add up to 100 %. -/
theorem etc_bp_sum : (components.map componentBp).sum = 10000 := by decide

/-- Art. 4(1): each percentage is the share of the amount rounded to the nearest basis point. -/
theorem etc_bp_rounded (c : Component) :
    bpNearest (componentAmount c) etcTotal1299 = componentBp c := by
  cases c <;> decide

/-- ... but not an exact share: the cross-border amount is not 74,05 % of the total (that would be
    about EUR 6 626 186 034). -/
theorem etc_bp_not_exact :
    componentAmount .crossBorder * 10000 ≠ etcTotal1299 * componentBp .crossBorder := by decide

/-- The CPR figure of 2017 is EUR 83 110 489 below the figure still printed in Art. 4(1). -/
theorem etc_total_gap : etcTotal1299 - etcTotalCPR = 83110489 := by decide

/-- Art. 4(2): EUR 50 m of the interregional allocation set aside for outermost regions'
    cooperation. -/
def outermostInterregional : Nat := 50000000

/-- Art. 4(2): outermost regions receive at least 150 % of their 2007-2013 ETC support. -/
def outermostMeets (received2014 received2007 : Nat) : Bool :=
  decide (150 * received2007 ≤ 100 * received2014)

/-- Art. 4(5): ERDF support to an ENI or IPA II programme requires at least an equivalent amount
    from the ENI or IPA II (up to the maximum set in that instrument). -/
def externalMatched (erdf external cap : Nat) : Bool := decide (min erdf cap ≤ external)

/-- Art. 4(7): reallocation date for non-submitted ENI/IPA programmes in a year (30 June of 2015,
    2016, and 2017 for the remaining years). -/
def externalReallocationDate (year : Nat) : Option Date :=
  if 2015 ≤ year ∧ year ≤ 2017 then some ⟨year, 6, 30⟩ else none

/-- Art. 5: a transfer of `t` from the allocation `source` of one of the cross-border and
    transnational components to the other is allowed up to 15 %. -/
def transferAllowed (source t : Nat) : Bool := decide (100 * t ≤ 15 * source)

/-- Art. 5: the result of a transfer; the transfer only moves money between the components. -/
def applyTransfer (source target t : Nat) : Nat × Nat := (source - t, target + t)

/-- A transfer preserves the Member State's total for the two components. -/
theorem transfer_preserves (s g t : Nat) (h : transferAllowed s t = true) :
    (applyTransfer s g t).1 + (applyTransfer s g t).2 = s + g := by
  simp [transferAllowed, applyTransfer] at *
  omega

/-- After an allowed transfer the source keeps at least 85 %. -/
theorem transfer_keeps_85 (s g t : Nat) (h : transferAllowed s t = true) :
    85 * s ≤ 100 * (applyTransfer s g t).1 := by
  simp [transferAllowed, applyTransfer] at *
  omega

/-! ### Geographical coverage (Art. 3) -/

/-- Kind of border of a NUTS 3 region. -/
inductive Border where
  | internalLand
  /-- External land border not covered by external instrument programmes (ENI, IPA II). -/
  | externalLand
  /-- External land border covered by ENI or IPA II programmes. -/
  | externalLandExternalInstrument
  | maritime
  | none
  deriving DecidableEq, Repr

/-- A NUTS 3 region for the cross-border test. -/
structure Nuts3 where
  border : Border
  /-- Distance across the maritime border, in km (only for `maritime`). -/
  maritimeKm : Nat
  outermost : Bool
  /-- Included by the Commission at the request of the Member State (fifth subparagraph). -/
  includedOnRequest : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1): maximum distance across a maritime border. -/
def maritimeMaxKm : Nat := 150

/-- Art. 3(1): whether a NUTS 3 region is eligible for cross-border cooperation (before the
    coherence adjustments of the first and fourth subparagraphs). -/
def Nuts3.crossBorderEligible (r : Nuts3) : Bool :=
  match r.border with
  | .internalLand | .externalLand => true
  | .maritime => decide (r.maritimeKm ≤ maritimeMaxKm) || (r.outermost && r.includedOnRequest)
  | _ => false

/-- Moving maritime regions closer never removes eligibility. -/
theorem crossBorder_mono_distance (r : Nuts3) (k : Nat) (hk : k ≤ r.maritimeKm)
    (h : r.crossBorderEligible = true) : ({ r with maritimeKm := k }).crossBorderEligible = true := by
  unfold Nuts3.crossBorderEligible at *
  cases hb : r.border <;> simp_all
  rcases h with h | h
  · left; omega
  · right; exact h

/-- An outermost region 151 km away qualifies only on request. -/
theorem outermost_beyond_150 :
    (Nuts3.crossBorderEligible ⟨.maritime, 151, true, false⟩) = false ∧
    (Nuts3.crossBorderEligible ⟨.maritime, 151, true, true⟩) = true := by decide

/-- Third countries and territories that cooperation programmes may cover. -/
inductive Partner where
  | norway | switzerland | liechtenstein | andorra | monaco | sanMarino
  /-- A third country or territory neighbouring an outermost region. -/
  | outermostNeighbour
  | faroeIslands | greenland
  /-- A region of a country covered by ENI or IPA II (including the relevant Russian regions). -/
  | eniIpa
  deriving DecidableEq, Repr

/-- Art. 3(2) (cross-border), Art. 3(4) (transnational), Art. 3(5) (interregional). -/
def mayCover : Component → Partner → Bool
  | .crossBorder, p => p ∉ [.faroeIslands, .greenland, .eniIpa]
  | .transnational, _ => true
  | .interregional, p => p != .eniIpa

/-! ### Thematic concentration (Art. 6) -/

/-- Art. 6(1): at least 80 % of the ERDF allocation of a cross-border or transnational programme
    on at most four thematic objectives; `chosen` are the objectives the programme concentrates
    on. Art. 6(2): no concentration for interregional cooperation. -/
def concentrationMeets (comp : Component) (a : Alloc) (chosen : List TO) : Bool :=
  match comp with
  | .interregional => true
  | _ => decide (chosen.length ≤ 4) && chosen.Nodup && decide (80 * a.total ≤ 100 * a.sumOn chosen)

/-- A programme using at most four objectives meets Art. 6(1) by choosing exactly them. -/
theorem concentration_of_four (comp : Component) (a : Alloc) (l : List TO) (hl : l.length ≤ 4)
    (hn : l.Nodup) (hsum : a.sumOn l = a.total) : concentrationMeets comp a l = true := by
  cases comp <;> simp [concentrationMeets, hl, hn, hsum] <;> omega

/-! ### Technical assistance, staff costs, location (Arts. 17, 19, 20) -/

/-- Art. 17: cap on ERDF technical assistance for a programme of total allocation `t`. -/
def taCap (t : Nat) : Nat :=
  if t ≤ 50000000 then
    (if 7 * t / 100 ≤ 1500000 then 1500000 else if 7 * t / 100 ≤ 3000000 then 7 * t / 100
      else 3000000)
  else 6 * t / 100

/-- Whether a technical assistance amount respects Art. 17. -/
def taMeets (t ta : Nat) : Bool := decide (ta ≤ taCap t)

/-- Art. 17: the cap grows with the programme: no cliff at EUR 50 m, since 6 % of 50 m is
    exactly the EUR 3 m ceiling. -/
theorem taCap_mono {s t : Nat} (h : s ≤ t) : taCap s ≤ taCap t := by
  have h7 : 7 * s / 100 ≤ 7 * t / 100 := Nat.div_le_div_right (by omega)
  have h6 : 6 * s / 100 ≤ 6 * t / 100 := Nat.div_le_div_right (by omega)
  unfold taCap
  (repeat' split) <;> omega

/-- Art. 17: for small programmes the cap lies between EUR 1,5 m and EUR 3 m. -/
theorem taCap_small_bounds (t : Nat) (h : t ≤ 50000000) :
    1500000 ≤ taCap t ∧ taCap t ≤ 3000000 := by
  unfold taCap
  (repeat' split) <;> omega

/-- Art. 19: staff costs at a flat rate of up to 20 % of the direct costs other than staff. -/
def staffFlatRateMeets (staff otherDirect : Nat) : Bool := decide (5 * staff ≤ otherDirect)

/-- Art. 20(2)(b): maximum share of the ERDF support at programme level for operations outside
    the Union part of the programme area: 20 %, 30 % if the Union part consists of outermost
    regions. -/
def outsideMaxPct (unionPartOutermost : Bool) : Nat := if unionPartOutermost then 30 else 20

/-- The conditions of Art. 20(2) and (3) for an operation located outside the Union part. -/
structure OutsideOperation where
  benefitsProgrammeArea : Bool
  /-- Management, control and audit obligations fulfilled or covered by agreements. -/
  obligationsCovered : Bool
  /-- Technical assistance, promotional activities or capacity-building (Art. 20(3)). -/
  taOrPromotion : Bool
  deriving DecidableEq, Repr

/-- Art. 20(2), (3): whether the managing authority may accept an operation outside the Union
    part, given the total (including it) already allocated outside and the programme's ERDF. -/
def outsideAllowed (o : OutsideOperation) (unionPartOutermost : Bool) (outsideTotal erdf : Nat) :
    Bool :=
  o.benefitsProgrammeArea && o.obligationsCovered &&
    (o.taOrPromotion || decide (100 * outsideTotal ≤ outsideMaxPct unionPartOutermost * erdf))

/-! ### Operations and beneficiaries (Arts. 12, 13) -/

/-- The partnership of an operation. -/
structure Partnership where
  /-- Number of participating countries of beneficiaries. -/
  countries : Nat
  /-- Of which Member States. -/
  memberStates : Nat
  deriving DecidableEq, Repr

/-- Type of programme for Art. 12(2). -/
inductive ProgrammeKind where
  | crossBorder
  | transnational
  /-- Interregional under point (3)(a) or (b) of Art. 2. -/
  | interregionalAB
  /-- Interregional under point (3)(c) or (d) (INTERACT, ESPON): beneficiaries defined by the
      programme (Art. 8(8)). -/
  | interregionalCD
  | peace
  deriving DecidableEq, Repr

/-- Art. 12(2): minimum partnership. -/
def partnershipMeets : ProgrammeKind → Partnership → Bool
  | .crossBorder, p | .transnational, p => decide (2 ≤ p.countries ∧ 1 ≤ p.memberStates)
  | .interregionalAB, p => decide (3 ≤ p.countries ∧ 2 ≤ p.memberStates)
  | .interregionalCD, _ | .peace, _ => true

/-- Art. 12(3): an EGTC or other legal body may be the sole beneficiary if set up by bodies from
    at least two (cross-border, transnational) or three (interregional) participating countries;
    a body implementing a financial instrument or fund of funds always may. -/
def soleBeneficiaryMeets (k : ProgrammeKind) (foundingCountries : Nat) (financialInstrument : Bool) :
    Bool :=
  financialInstrument ||
    match k with
    | .crossBorder | .transnational => decide (2 ≤ foundingCountries)
    | .interregionalAB | .interregionalCD => decide (3 ≤ foundingCountries)
    | .peace => true

/-- Art. 12(4): the four fields of cooperation. -/
structure Cooperation where
  development : Bool
  implementation : Bool
  staffing : Bool
  financing : Bool
  deriving DecidableEq, Repr

/-- Number of fields in which beneficiaries cooperate. -/
def Cooperation.count (c : Cooperation) : Nat :=
  [c.development, c.implementation, c.staffing, c.financing].countP id

/-- Art. 12(4): development and implementation, plus staffing or financing; for programmes between
    outermost regions and third countries, any two fields. CPR Art. 92b(13) (REACT-EU) also
    accepts two fields for operations funded by REACT-EU resources. -/
def cooperationMeets (twoFieldsEnough : Bool) (c : Cooperation) : Bool :=
  if twoFieldsEnough then decide (2 ≤ c.count)
  else c.development && c.implementation && (c.staffing || c.financing)

/-- The ordinary requirement implies the relaxed one. -/
theorem cooperation_relax (c : Cooperation) (h : cooperationMeets false c = true) :
    cooperationMeets true c = true := by
  cases c with
  | mk d i s f => cases d <;> cases i <;> cases s <;> cases f <;> simp_all [cooperationMeets, Cooperation.count]

/-- The relaxed requirement does not imply the ordinary one (staffing and financing only). -/
theorem cooperation_relax_strict :
    cooperationMeets true ⟨false, false, true, true⟩ = true ∧
    cooperationMeets false ⟨false, false, true, true⟩ = false := by decide

/-- Art. 13(4): the lead beneficiary is located in a participating Member State, or in a
    participating third country if the countries agree and the managing authority is satisfied. -/
def leadLocationMeets (inParticipatingMS inParticipatingThird agreed maSatisfied : Bool) : Bool :=
  inParticipatingMS || (inParticipatingThird && agreed && maSatisfied)

/-- Art. 13(5): a sole beneficiary is registered in a participating Member State, or in another
    Member State if Art. 12(3) is satisfied. -/
def soleRegistrationMeets (inParticipatingMS inOtherMS art12_3 : Bool) : Bool :=
  inParticipatingMS || (inOtherMS && art12_3)

/-! ### Time limits and reports (Arts. 8(13), 14, 23(4), 25(2)) -/

/-- Art. 14(1), (2) and CPR Art. 25a(9): deadline of the annual implementation report submitted
    in a year: 31 May from 2016 to 2023, 30 June in 2017 and 2019, 30 September in 2020 (report
    for 2019, COVID-19 derogation). -/
def airDeadline (year : Nat) : Option Date :=
  if year < 2016 ∨ 2023 < year then none
  else if year = 2017 ∨ year = 2019 then some ⟨year, 6, 30⟩
  else if year = 2020 then some ⟨2020, 9, 30⟩
  else some ⟨year, 5, 31⟩

/-- Art. 8(13): notification of a Member State amending decision within one month. -/
def amendmentNotificationDeadline (decision : Date) : Date := decision.addMonths 1

/-- Art. 23(4): verification of a beneficiary's expenditure within three months of submission. -/
def verificationDeadline (submission : Date) : Date := submission.addMonths 3

/-- Art. 25(2): group of auditors set up within three months of the approval decision. -/
def auditorsGroupDeadline (approval : Date) : Date := approval.addMonths 3

/-- Art. 8(2)(c), last sentence: result indicators for technical assistance axes are not required
    when the Union contribution to them is at most EUR 15 m. -/
def taResultIndicatorsRequired (unionContribution : Nat) : Bool := 15000000 < unionContribution

/-- Art. 21(1): single authorities, managing and audit authority in the same Member State. -/
def designationMeets (managingMS auditMS : String) (singleAuthorities : Bool) : Bool :=
  singleAuthorities && managingMS == auditMS

/-- Art. 28: the three methods of conversion into euro (one chosen for the programme). -/
inductive ConversionMonth where
  | incurred
  | submittedForVerification
  | reportedToLead
  deriving DecidableEq, Repr

/-! ### Co-financing of ETC priority axes (CPR Art. 120, Art. 25a) -/

/-- An accounting year, identified by the calendar year in which it starts (1 July). -/
abbrev AccountingYear := Nat

/-- Maximum ERDF co-financing rate of an ETC priority axis, in percent: 85 % (CPR Art. 120(3),
    fourth subparagraph), plus ten points if the whole axis is delivered through financial
    instruments or CLLD (Art. 120(5)), and 100 % at the Member State's request for the accounting
    years starting in 2020, 2021 and 2023 (Art. 25a(1), (1a), (1b)). -/
def etcCoFinancingMax (year : AccountingYear) (fiOrClld temporary100 : Bool) : Nat :=
  if temporary100 && (year == 2020 || year == 2021 || year == 2023) then 100
  else if fiOrClld then 95 else 85

/-- The ceiling never exceeds 100 % and is at least 85 %. -/
theorem etcCoFinancing_bounds (y : AccountingYear) (f t : Bool) :
    85 ≤ etcCoFinancingMax y f t ∧ etcCoFinancingMax y f t ≤ 100 := by
  unfold etcCoFinancingMax; (repeat' split) <;> decide

/-- The temporary 100 % rate was not available for the accounting year 2022-2023. -/
theorem no_100_in_2022 (f : Bool) : etcCoFinancingMax 2022 f true ≤ 95 := by
  cases f <;> decide

/-- ERDF contribution to a priority axis at a rate, rounded down. -/
def contribution (eligible rate : Nat) : Nat := eligible * rate / 100

/-- CPR Art. 120(6): the contribution from the Funds is at least 20 % of eligible public
    expenditure. -/
def minContributionMeets (contributionAmt eligiblePublic : Nat) : Bool :=
  decide (20 * eligiblePublic ≤ 100 * contributionAmt)

/-! ## Cohesion Fund Regulation 1300/2013: establishment, indicators and transition (Arts. 1, 5, 6) -/

/-- CF Art. 1(1): the Cohesion Fund is established to strengthen economic, social and
    territorial cohesion in the interest of sustainable development; Art. 1(2): the Regulation
    sets its tasks and the scope of its support under the Investment for growth and jobs goal
    (CPR Art. 89). The Fund supports no other goal. -/
inductive Goal where
  | investmentForGrowthAndJobs | europeanTerritorialCooperation
  deriving DecidableEq, Repr

def cfSupportsGoal : Goal → Bool
  | .investmentForGrowthAndJobs => true
  | .europeanTerritorialCooperation => false

/-- CF Art. 5(1): the kinds of indicator used. -/
inductive IndicatorKind where
  | commonOutput | programmeSpecificOutput | programmeSpecificResult
  deriving DecidableEq, Repr

/-- CF Art. 5(2) and (3): an indicator's baseline and target. -/
structure Indicator where
  kind : IndicatorKind
  baseline : Nat
  /-- The baseline uses the latest available data (result indicators). -/
  latestData : Bool
  targetYear : Nat
  /-- Cumulative quantified target (output indicators). -/
  cumulativeQuantified : Bool
  deriving DecidableEq, Repr

/-- CF Art. 5(2): output indicators have a zero baseline and a cumulative quantified target for
    2023; Art. 5(3): result indicators use the latest data and a 2023 target, quantitative or
    qualitative. -/
def Indicator.valid (i : Indicator) : Bool :=
  match i.kind with
  | .commonOutput | .programmeSpecificOutput =>
      i.baseline == 0 && i.targetYear == indicatorTargetYear && i.cumulativeQuantified
  | .programmeSpecificResult => i.latestData && i.targetYear == indicatorTargetYear

/-- CF Art. 5(4): delegated acts may amend the Annex I list of common output indicators only, to
    ensure effective assessment of progress. -/
def cfIndicatorDelegationAllowed (amendsAnnexICommonOutputs justified : Bool) : Bool :=
  amendsAnnexICommonOutputs && justified

/-- CF Art. 6(1): assistance approved under Regulation 1084/2006 (operational programmes and major
    projects), including its modification or cancellation, stays under that Regulation until
    closure; Art. 6(2): applications made or approved under it remain valid. -/
def cfGoverningAct (approvedUnder1084 : Bool) : String :=
  if approvedUnder1084 then "Regulation (EC) No 1084/2006" else "Regulation (EU) No 1300/2013"

def applicationUnder1084Valid (madeOrApproved : Bool) : Bool := madeOrApproved

/-- CF Art. 5(2): a non-zero baseline is never valid for an output indicator. -/
theorem output_baseline_zero (i : Indicator) (h1 : i.kind = .commonOutput) (h2 : i.baseline ≠ 0) :
    i.valid = false := by
  simp [Indicator.valid, h1, h2]

end EuLaw.Regional.Funds2014
