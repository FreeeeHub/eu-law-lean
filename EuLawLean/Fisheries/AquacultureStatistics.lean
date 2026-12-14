import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026
import EuLawLean.Institutions.Comitology
import EuLawLean.Fisheries.CatchStatistics

/-!
# Regulation (EC) No 762/2008 on aquaculture statistics

ELI <https://eur-lex.europa.eu/eli/reg/2008/762/oj>, OJ L 218, 13 August 2008, p. 1.
English consolidation <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02008R0762-20140110>
of 10 January 2014. Regulation (EU) No 1350/2013, Art. 1 and Annex point 4, changed
Arts. 6(3), 8(1), 9 and 10 and inserted Art. 9a. This model uses the amended procedures
for new cases. Art. 2 of the amending act saves procedures pending on 10 January 2014.
CELLAR checked on 12 December 2026 lists no subsequent amendment or repeal in force.

COM(2025) 435, procedure 2025/0246(COD), would replace this act. The Council announced a
provisional agreement on 12 November 2026. Formal adoption and repeal were not recorded at
the check date. The proposal supplies no rules here.
<https://oeil.europarl.europa.eu/oeil/en/procedure-file?reference=2025/0246(COD)>

## How to read the model

* The unit of observation is a Member State and calendar year. Use the shared MemberState
  enumeration as a territory identifier. Membership in the year concerned and classification
  as aquaculture under Art. 2(1)(b) are inputs. Salinity, trade status, statistical validation,
  disproportionality, quality judgements and the contents of legal instruments are facts
  supplied by the caller. Examples are hypothetical.
* The annexes distinguish production, wild inputs, early stages and capacity. We store exact
  kilograms and individual animals or eggs. Pairs of numerator and denominator preserve
  fractional tonnes, millions and monetary rates without rounding.
* Art. 3 is checked on national totals, with separate bases for volume and number. The
  species test always uses weight. Rows are national species totals before grouping.
  The reading of "without prejudice" and a stricter alternative are made explicit below.
* Arts. 4 and 5 address reference years even though application only begins in 2009.
  Dates use the common Gregorian calendar. Supply actual public holidays at the place
  of performance. Fixed dates are kept distinct from periods under Regulation 1182/71.
* Scope limits include external definitions, verification of FAO codes, individual
  derogation instruments, the complete table layouts, transmission formats, suggested
  Annex VI template and the substance of statistical assessments. The executable checks
  do not certify a complete national return.
-/

namespace EuLaw.Fisheries.AquacultureStatistics

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions

/-! ## Territorial scope and the statistical units -/

/-- Art. 1 and Art. 2(2), Annex I points 1 and 2. Brackish water with appreciable
salinity is saltwater even where the salinity varies. -/
inductive Water where
  | fresh | brackish | sea
  deriving DecidableEq, Repr

/-- Art. 4(a),(d), Annexes II and V. Select the saltwater column. -/
def Water.salt : Water → Bool
  | .fresh => false
  | .brackish | .sea => true

/-- Art. 1 and Art. 2(1)(b). A location outside Member State territory is represented by
`none`. Ownership and the location of the purchaser do not select the reporting State. -/
structure Activity where
  territory : Option MemberState
  water : Water
  aquaculture : Bool
  aquariumOrOrnamental : Bool := false
  deriving Repr

/-- Art. 1. Both water types are included in the obligation to report to the Commission. -/
def Activity.inScope (a : Activity) (ms : MemberState) : Bool :=
  a.aquaculture && a.territory == some ms

/-- Art. 1. A single territorial activity cannot be assigned to two different States. -/
theorem unique_reporter (a : Activity) (s t : MemberState)
    (hs : a.inScope s = true) (ht : a.inScope t = true) : s = t := by
  simp only [Activity.inScope, Bool.and_eq_true, beq_iff_eq] at hs ht
  exact Option.some.inj (hs.2.symm.trans ht.2)

/-- Art. 4(a) to (d) and Art. 5(1),(2). The constructors correspond to Annexes II to V. -/
inductive Dataset where
  | production | wildInput | earlyStages | structureData
  deriving DecidableEq, Repr

/-- Art. 2(1)(d), Annex I point 6 and Annex II note 2. First juvenile stages are
nursery production. Extracted eggs destined for consumption form a separate product. -/
inductive Product where
  | animal | mollusc | aquaticPlant | extractedFoodEggs | fertilisedEggs | juveniles
  deriving DecidableEq, Repr

/-- Art. 2(1)(d), Art. 4(a),(c), Annexes II and IV, note 1 in each. For hatcheries
and nurseries an offer for sale suffices. Other output counts at first sale. -/
def productionTable (ms : MemberState) (a : Activity) (p : Product)
    (firstSale offered : Bool) : Option Dataset :=
  if !a.inScope ms || a.aquariumOrOrnamental then none
  else match p with
    | .fertilisedEggs | .juveniles =>
      if firstSale || offered then some .earlyStages else none
    | _ => if firstSale then some .production else none

/-- Art. 2(1)(c), Art. 4(b) and Annex III note 1. The input must be collected in the
wild and subsequently used in aquaculture. Plants are excluded from this table. -/
def wildInputRequired (ms : MemberState) (a : Activity) (p : Product)
    (collectedWild usedForFarming : Bool) : Bool :=
  a.inScope ms && collectedWild && usedForFarming && !a.aquariumOrOrnamental &&
    p != .aquaticPlant && p != .extractedFoodEggs

/-- Art. 2(2), Annex I point 13 and Art. 4(a). Weights in kg. For molluscs the two
components together constitute live weight. The shell is recorded exactly once. -/
inductive Volume where
  | animal (liveKg : Nat)
  | mollusc (liveWithoutShellKg shellKg : Nat)
  | plant (wetKg : Nat)
  deriving DecidableEq, Repr

/-- Art. 4(a), Annex I point 13(a),(b). Common weight basis for the volume tests. -/
def Volume.kg : Volume → Nat
  | .animal k | .plant k => k
  | .mollusc flesh shell => flesh + shell

/-- Art. 4(a), Annex II. The column is in metric tonnes, including fractional tonnes. -/
def Volume.tonnes (v : Volume) : Nat × Nat := (v.kg, 1000)

/-- Art. 4(a),(b), Annex I point 14. National currency minor units per tonne. The
invoiced VAT is removed before division. Reject impossible invoices and zero volume. -/
def unitValue (gross vat kg : Nat) : Option (Nat × Nat) :=
  if vat ≤ gross ∧ 0 < kg then some ((gross - vat) * 1000, kg) else none

/-- Art. 4(b), Annex III note 2. A conversion factor is grams of live weight per
individual, as an exact ratio. Weight submissions already use live kg. -/
inductive CaptureInput where
  | weight (kg : Nat)
  | number (individuals : Nat) (gramsPerIndividual : Option (Nat × Nat))
  deriving DecidableEq, Repr

/-- Art. 4(b), Annex III note 2. A number alone is insufficient. We assume a
meaningful conversion factor has a strictly positive numerator and denominator. -/
def CaptureInput.liveKg : CaptureInput → Option (Nat × Nat)
  | .weight kg => some (kg, 1)
  | .number n (some (p, q)) =>
    if 0 < p ∧ 0 < q then some (n * p, 1000 * q) else none
  | .number _ none => none

/-- Art. 4(c), Annex I points 6, 11 and 12 and Annex IV note 2. Each life stage
has a mandatory total. The intended uses for on-growing and restocking are voluntary. -/
structure EarlyStage where
  individuals : Nat
  onGrowing : Option Nat := none
  restocking : Option Nat := none
  deriving Repr

/-- Art. 4(c), Annex IV. A count of 250 000 juveniles is 0.25 million, not zero. -/
def EarlyStage.millions (e : EarlyStage) : Nat × Nat := (e.individuals, 1000000)

/-- Art. 4(c), Annex IV. Consistency assumption for disjoint voluntary destinations.
Omitted destinations are unconstrained, and known uses need not exhaust production. -/
def EarlyStage.consistent (e : EarlyStage) : Bool :=
  decide (e.onGrowing.getD 0 + e.restocking.getD 0 ≤ e.individuals)

/-- Art. 4(d), Annex V notes 1 to 3. Units of potential capacity. -/
inductive CapacityUnit where
  | thousandCubicMetres | hectares | length
  deriving DecidableEq, Repr

/-- Art. 4(d), Annex V notes 1 to 3. This checks the general capacity and length
conditions only. Individual shaded cells are outside scope. -/
def capacityAllowed (ms : MemberState) (a : Activity) (molluscsOnRopes potential : Bool)
    (unit : CapacityUnit) : Bool :=
  a.inScope ms && !a.aquariumOrOrnamental && potential &&
    (unit != .length || molluscsOnRopes)

/-! ## Compilation and identification by species -/

/-- Art. 3(1). Volume and early-stage counts are distinct statistical populations. -/
inductive Basis where
  | kilograms | individuals
  deriving DecidableEq, Repr

/-- Art. 3(1),(4). A partition in one unit. `direct` is measured by surveys or other
statistically validated methods. The ordinary residual is separate from quantities
estimated under the special species permission. The three amounts are disjoint. -/
structure Collection (b : Basis) where
  direct : Nat
  residual : Nat
  special : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 3(1),(4). Reconstruct the total before any grouping or special treatment. -/
def Collection.total {b : Basis} (c : Collection b) : Nat :=
  c.direct + c.residual + c.special

/-- Art. 3(1), without prejudice to Art. 3(4). The default reading removes only the
specially estimated quantities from the ordinary base. The alternate reading retains
them in the denominator. A zero base passes vacuously. Neither test rounds percentages. -/
def Collection.covered {b : Basis} (c : Collection b) (strictTotal : Bool := false) : Bool :=
  let base := if strictTotal then c.total else c.direct + c.residual
  decide (90 * base ≤ 100 * c.direct)

/-- Art. 3(1). The ordinary 90% floor is exactly the 10% ceiling on the residual. -/
theorem coverage_iff_tenth {b : Basis} (c : Collection b) :
    c.covered false = true ↔ 10 * c.residual ≤ c.direct + c.residual := by
  simp [Collection.covered]
  omega

/-- Art. 3(1),(4). Keeping minor-species estimates in the denominator can only
tighten the coverage test. -/
theorem strict_implies_ordinary {b : Basis} (c : Collection b)
    (h : c.covered true = true) : c.covered false = true := by
  simp [Collection.covered, Collection.total] at h ⊢
  omega

/-- Art. 3(1). Moving any part of the ordinary residual to validated measurement
preserves compliance, in either unit. -/
theorem more_direct {b : Basis} (c : Collection b) (n : Nat) (hn : n ≤ c.residual)
    (h : c.covered false = true) :
    ({ c with direct := c.direct + n, residual := c.residual - n } : Collection b).covered false = true := by
  rw [coverage_iff_tenth] at h ⊢
  dsimp
  omega

/-- Art. 3(1). Sum only quantities with the same basis. -/
def combine {b : Basis} (rows : List (Collection b)) : Collection b :=
  rows.foldr (fun r acc =>
    ⟨r.direct + acc.direct, r.residual + acc.residual, r.special + acc.special⟩) ⟨0, 0, 0⟩

/-- Art. 3(1),(4). Grouping cannot make any part of national output disappear. -/
theorem combine_total {b : Basis} (rows : List (Collection b)) :
    (combine rows).total = (rows.map Collection.total).sum := by
  induction rows with
  | nil => rfl
  | cons r rs ih =>
    simp only [combine, List.foldr_cons, List.map_cons, List.sum_cons, Collection.total] at ih ⊢
    omega

/-- Art. 3(2). Any non-survey source, including one used only for an estimate,
needs an ex-post quality assessment. Validation is required for the measured part. -/
structure Sources where
  otherUsed : Bool
  otherUsedForDirect : Bool
  statisticallyValidated : Bool
  assessedExPost : Bool
  deriving Repr

/-- Art. 3(1),(2). The survey-only case has no additional source condition. -/
def Sources.acceptable (s : Sources) : Bool :=
  (!s.otherUsedForDirect || (s.otherUsed && s.statisticallyValidated)) &&
    (!s.otherUsed || s.assessedExPost)

/-- Art. 3(3). Summary data estimating total production are an option strictly
below 1 000 metric tonnes of annual production. Numbers are never added to kg. -/
def summaryAllowed (nationalKg : Nat) : Bool := decide (nationalKg < 1000000)

/-- Art. 3(4). Apply both inclusive ceilings per species to the Member State's
production by weight. Assume a positive denominator for use of the exception. -/
def minorSpecies (speciesKg nationalKg : Nat) : Bool :=
  decide (0 < nationalKg ∧ speciesKg ≤ 500000 ∧ 100 * speciesKg ≤ 5 * nationalKg)

/-- Art. 3(4). From 10 000 tonnes upwards the absolute limit is decisive. -/
theorem absolute_limit (s n : Nat) (h : 10000000 ≤ n) :
    minorSpecies s n = true ↔ s ≤ 500000 := by
  simp only [minorSpecies, decide_eq_true_eq]
  omega

/-- Art. 3(4). Up to 10 000 tonnes the relative limit is decisive. -/
theorem relative_limit (s n : Nat) (hp : 0 < n) (h : n ≤ 10000000) :
    minorSpecies s n = true ↔ 20 * s ≤ n := by
  simp only [minorSpecies, decide_eq_true_eq]
  omega

/-- Art. 3(4) and Annex I point 3. One internal row per ASFIS species code. Only
volume may be grouped in the submitted data. Early stages retain the species key
even where their number may be estimated. -/
structure SpeciesRow where
  code : String
  volume : Collection .kilograms
  early : Collection .individuals
  groupedVolume : Bool := false
  deriving Repr

/-- Art. 3(4). Both exceptions use the species' weight, even for millions of eggs.
The code is an input identifier. Checking membership in the FAO list is external. -/
def SpeciesRow.permitted (r : SpeciesRow) (nationalKg : Nat) : Bool :=
  !r.code.isEmpty &&
    ((!r.groupedVolume && r.volume.special == 0 && r.early.special == 0) ||
      minorSpecies r.volume.total nationalKg)

/-- Art. 3(4). The number of juveniles cannot itself qualify a species for estimation. -/
theorem special_count_needs_weight_test (r : SpeciesRow) (n : Nat)
    (he : 0 < r.early.special) (h : r.permitted n = true) :
    minorSpecies r.volume.total n = true := by
  have hn : r.early.special ≠ 0 := by omega
  simp [SpeciesRow.permitted, hn] at h
  exact h.2

/-- Art. 3(1),(4). Require a unique row per code so that splitting a large species
cannot circumvent a ceiling. Compute coverage across species separately in each
basis. The ordinary national return here assumes no sectors have been excluded. -/
def detailed (rows : List SpeciesRow) (strictTotal : Bool := false) : Bool :=
  let v := combine (rows.map SpeciesRow.volume)
  let e := combine (rows.map SpeciesRow.early)
  decide (rows.map SpeciesRow.code).Nodup && rows.all (·.permitted v.total) &&
    v.covered strictTotal && e.covered strictTotal

/-- Art. 3(1). Excess coverage by weight cannot offset a deficiency by number. -/
theorem count_shortfall (rows : List SpeciesRow) (strictTotal : Bool)
    (h : (combine (rows.map SpeciesRow.early)).covered strictTotal = false) :
    detailed rows strictTotal = false := by
  simp [detailed, h]

/-- Art. 3(1) to (4). A summary estimates the national total. This reads paragraph
3 as an alternative to detailed compilation, retaining the source quality rule.
It does not waive the reporting calendar, quality reports or structural data. -/
inductive Compilation where
  | summary (annualKg : Nat)
  | bySpecies (rows : List SpeciesRow)
  deriving Repr

/-- Art. 3(1) to (4). Choose one route. No application for a derogation by itself
changes these tests. Sector omissions are checked separately under Art. 8. -/
def Compilation.acceptable (c : Compilation) (sources : Sources) : Bool :=
  sources.acceptable && match c with
    | .summary annualKg => summaryAllowed annualKg
    | .bySpecies rows => detailed rows

/-- Art. 3(2),(3). A summary does not excuse an unassessed administrative source. -/
theorem unassessed_source (c : Compilation) (s : Sources)
    (hu : s.otherUsed = true) (ha : s.assessedExPost = false) :
    c.acceptable s = false := by
  simp [Compilation.acceptable, Sources.acceptable, hu, ha]

/-! ## Reporting cycles and quality -/

/-- Art. 4(a) to (d) and Art. 5(1),(2). The reference period is the calendar year.
All three annual streams start in 2008. The same anchor governs the three-year cycle. -/
def Dataset.required (table : Dataset) (year : Nat) : Bool :=
  decide (2008 ≤ year) && (table != .structureData || (year - 2008) % 3 == 0)

/-- Art. 5(2). Exactly the years 2008 + 3k require the structure return. -/
theorem structure_iff (y : Nat) :
    Dataset.structureData.required y = true ↔ ∃ k : Nat, y = 2008 + 3 * k := by
  simp [Dataset.required]
  constructor
  · intro h
    exact ⟨(y - 2008) / 3, by omega⟩
  · rintro ⟨k, hk⟩
    omega

/-- Art. 5(1),(2). A structural return never replaces the annual returns. -/
theorem annual_also_due (y : Nat) (h : Dataset.structureData.required y = true) :
    Dataset.production.required y = true ∧ Dataset.wildInput.required y = true ∧
    Dataset.earlyStages.required y = true := by
  simp [Dataset.required] at h ⊢
  exact h.1

/-- Art. 5(1),(2). Twelve months after year end, with weekends and supplied holidays
handled by Regulation 1182/71, Art. 3(2)(c),(4),(5). -/
def deadline (hol : List Date) (year : Nat) : Date :=
  periodEndDate hol ⟨year, 12, 31⟩ (.months 12)

/-- Art. 5(1),(2). A submission deadline is always a working day. -/
theorem deadline_working (hol : List Date) (y : Nat) :
    isWorkingDay hol (deadline hol y).toDays = true := by
  unfold deadline periodEndDate
  rw [Date.toDays_ofDays]
  exact periodEnd_isWorking _ _ _

/-- Art. 5(1),(2). Check one submission to Eurostat. Assume a complete annual
observation can first be submitted on the day after the reference year closes. -/
def onTime (hol : List Date) (table : Dataset) (y : Nat) (filed : Date) : Bool :=
  table.required y && decide (filed.Valid ∧ (⟨y, 12, 31⟩ : Date) < filed ∧ filed ≤ deadline hol y)

/-- Art. 4 and Art. 5. All tables required for the year must be present. The list
describes national data streams, including any nil returns, before sector exceptions. -/
def tablesPresent (y : Nat) (tables : List Dataset) : Bool :=
  decide (2008 ≤ y) && tables.contains .production && tables.contains .wildInput &&
    tables.contains .earlyStages && (!Dataset.structureData.required y || tables.contains .structureData)

/-- Art. 6(2) and Annex VI. Each flag records that the subject is addressed,
including an explicit statement of non-use where appropriate. -/
structure Methodology where
  collectionAndCompilation : Bool
  sampling : Bool
  estimation : Bool
  nonSurveySources : Bool
  qualityOfEstimates : Bool
  deriving Repr

/-- Art. 6(2). The proposed Annex VI layout is not a condition. -/
def Methodology.complete (m : Methodology) : Bool :=
  m.collectionAndCompilation && m.sampling && m.estimation && m.nonSurveySources &&
    m.qualityOfEstimates

/-- Art. 6(1),(2). The yearly data-quality report to Eurostat and methodological
report to the Commission are distinct duties. Only the latter is tied to submission. -/
def reportsProvided (annualQuality : Bool) (filed : Date) (methods : Option (Date × Methodology)) :
    Bool :=
  annualQuality && match methods with
    | none => false
    | some (d, m) => d == filed && m.complete

/-- Art. 6(3), as amended. Examine the reports and present conclusions to Member States. -/
def commissionReview (examined conclusionsPresented : Bool) : Bool :=
  examined && conclusionsPresented

/-- Art. 11, first paragraph. Deadline for the Commission's evaluation to both
legislators, indexed from zero. These are specified dates, including weekends. -/
def evaluationBy (k : Nat) : Date := ⟨2011 + 3 * k, 12, 31⟩

/-- Art. 11, both paragraphs. Content and recipients of the evaluation. -/
structure Evaluation where
  sent : Date
  toParliament : Bool
  toCouncil : Bool
  relevanceAndQuality : Bool
  costEffectiveness : Bool
  practicesToReduceWork : Bool
  practicesToImproveUsefulnessAndQuality : Bool
  deriving Repr

/-- Art. 11. The report for cycle k must reach both addressees by its deadline. -/
def Evaluation.complies (e : Evaluation) (k : Nat) : Bool :=
  decide (e.sent.Valid ∧ e.sent ≤ evaluationBy k) && e.toParliament && e.toCouncil &&
    e.relevanceAndQuality && e.costEffectiveness && e.practicesToReduceWork &&
    e.practicesToImproveUsefulnessAndQuality

/-- Art. 5(2) and Art. 11. Each evaluation deadline falls in a structure reference
year. The corresponding submission is due only after that year ends. -/
theorem evaluation_in_structure_year (k : Nat) :
    Dataset.structureData.required (evaluationBy k).year = true := by
  rw [structure_iff]
  exact ⟨k + 1, by unfold evaluationBy; dsimp; omega⟩

/-! ## Derogations and implementing acts -/

/-- Art. 8(2),(3). The request concerns a named sector in one Member State.
The problems report goes to the Commission. A change must cause unforeseen
difficulties for the late route. -/
structure Request where
  state : MemberState
  sector : String
  filed : Date
  problemsReport : Bool
  changeCausedUnforeseenDifficulties : Bool := false
  dulyJustified : Bool := false
  deriving Repr

/-- Art. 8(2),(3). Read "prior to" and "after" strictly, leaving the deadline day
itself outside both routes at day precision. Assume paragraph 3 relaxes timing only,
retaining the problems report required for any request. Use the first Art. 5 deadline
for a State on the ordinary timetable. -/
def Request.admissible (r : Request) (firstDue : Date) : Bool :=
  !r.sector.isEmpty && r.problemsReport && decide r.filed.Valid &&
    (decide (r.filed < firstDue) ||
      (decide (firstDue < r.filed) && r.changeCausedUnforeseenDifficulties && r.dulyJustified))

/-- Art. 3(1) and Art. 8(2),(3). The express route to seek relief for estimating
more than a tenth. A request at exactly one tenth is unnecessary under Art. 3(1).
Other grounds under Art. 8 remain independent of this threshold. -/
def maySeekExcess {b : Basis} (c : Collection b) (r : Request) (firstDue : Date) : Bool :=
  !c.covered false && r.admissible firstDue

/-- Art. 8(1) to (3). On a supported request with disproportionate difficulties the
Commission must grant sector relief by implementing act, subject to Art. 10(2). -/
def grantRequired (r : Request) (firstDue : Date) (disproportionate : Bool) : Bool :=
  r.admissible firstDue && disproportionate

/-- Art. 8(1). Record the effect of an implementing act actually in force, with
its scope supplied for the reference year in question. No grant is inferred from
an application, the size of the residual or a favourable committee opinion. -/
structure Exclusion where
  state : MemberState
  sector : String
  referenceYear : Nat
  deriving DecidableEq, Repr

/-- Art. 8(1). The State may leave out precisely the data covered by a grant.
No permission to report fictitious estimates for other sectors follows. -/
def mayOmit (grants : List Exclusion) (ms : MemberState) (year : Nat) (sector : String) : Bool :=
  grants.contains ⟨ms, sector, year⟩

/-- Art. 8(1). A derogation never travels with the species to another Member State. -/
theorem exclusion_local (g : Exclusion) (s : MemberState) (y : Nat) (sector : String)
    (h : g.state ≠ s) : mayOmit [g] s y sector = false := by
  cases g
  simp [mayOmit, Ne.symm h]

/-- Art. 8(1),(2). No request, however well supported, substitutes for the act. -/
theorem no_grant_no_omission (r : Request) (year : Nat) :
    mayOmit [] r.state year r.sector = false := by
  rfl

/-- Art. 8(1) and Art. 9(2). Both the sector exclusion and the submission format
are for implementing acts. -/
inductive ImplementingMeasure where
  | exclusion | submissionFormat
  deriving DecidableEq, Repr

/-- Art. 10(1),(2). The European Statistical System Committee uses the examination
procedure under Art. 5 of Regulation 182/2011. Both statistical matters are ordinary
subjects, without a specific no-opinion bar. Supply an appeal ballot only if referred. -/
def procedure (_ : ImplementingMeasure) (committee : Ballot) (appeal : Option Ballot) :
    Comitology.Outcome :=
  Comitology.finalOutcome {} committee appeal

/-- Art. 8(1), Art. 9(2) and Art. 10(2). A negative opinion blocks direct adoption
of either draft. An appeal or amended draft is a separate step. -/
theorem negative_blocks_direct (m : ImplementingMeasure) (b : Ballot)
    (h : Comitology.examinationOpinion true b = .negative) :
    procedure m b none = .cannotAdopt :=
  Comitology.negative_no_adoption {} b h

/-! ## Applying the rules to a filing -/

/-- Art. 1, Art. 4, Art. 5, Art. 6(1),(2) and Art. 8(1). A common practical case
is a single transmission to Eurostat of all tables due for a reference year.
The caller supplies the complete list of omissions and grants actually in force. -/
structure Filing where
  state : MemberState
  year : Nat
  tables : List Dataset
  filed : Date
  annualQuality : Bool
  methods : Option (Date × Methodology)
  omittedSectors : List String := []
  deriving Repr

/-- Art. 5(1),(2), Art. 6(1),(2) and Art. 8(1). Check a joint filing on the
ordinary timetable. All tables have the same twelve-month period, so check the date
once. A sector exclusion does not eliminate the obligation to submit a table.
The source and coverage checks on the underlying production remain separate. -/
def Filing.acceptable (f : Filing) (hol : List Date) (grants : List Exclusion) : Bool :=
  tablesPresent f.year f.tables && onTime hol .production f.year f.filed &&
    reportsProvided f.annualQuality f.filed f.methods &&
    f.omittedSectors.all (mayOmit grants f.state f.year)

/-- Art. 8(1). Every omitted sector in an acceptable filing has a matching grant
for that State and reference year. One grant cannot license an additional omission. -/
theorem every_omission_authorised (f : Filing) (hol : List Date) (grants : List Exclusion)
    (ok : f.acceptable hol grants = true) (sector : String) (h : sector ∈ f.omittedSectors) :
    (⟨f.state, sector, f.year⟩ : Exclusion) ∈ grants := by
  simp only [Filing.acceptable, Bool.and_eq_true, List.all_eq_true] at ok
  exact List.contains_iff_mem.mp (ok.2 sector h)

/-- Art. 5(2) and Art. 8(1). Even an authorised omission does not excuse a missing
structure table in a year of the three-year cycle. -/
theorem structure_still_required (f : Filing) (hol : List Date) (grants : List Exclusion)
    (ok : f.acceptable hol grants = true) (due : Dataset.structureData.required f.year = true) :
    Dataset.structureData ∈ f.tables := by
  simp only [Filing.acceptable, Bool.and_eq_true] at ok
  have ht := ok.1.1.1
  simp [tablesPresent, due] at ht
  exact ht.2

/-! ## Entry into force, application and the historical transition -/

/-- Art. 13, first paragraph. Twentieth day after OJ publication, not a filing period. -/
def inForce : Date :=
  OfficialJournal.entryIntoForce ⟨2008, 8, 13⟩ (some .twentiethDay)

/-- Art. 13, second paragraph. General date of direct application. -/
def appliesFrom : Date := ⟨2009, 1, 1⟩

/-- Art. 13. Entry into force precedes the general date of application. -/
theorem force_before_application : inForce = ⟨2008, 9, 2⟩ ∧ inForce < appliesFrom := by
  decide

/-- Art. 7(1),(2). Historical applications were for full calendar years starting
on 1 January 2009. The grant flag records an actual management-procedure decision
under the then applicable Art. 10(2). -/
structure Transition where
  filed : Date
  motivated : Bool
  majorAdaptations : Bool
  likelySignificantProblems : Bool
  years : Nat
  granted : Bool
  deriving Repr

/-- Art. 7(1),(2). Timely and substantiated applications can support one to three
full years. Without a grant no delay results. -/
def Transition.effectiveYears (t : Transition) : Nat :=
  if t.granted && t.motivated && t.majorAdaptations && t.likelySignificantProblems &&
      decide (t.filed.Valid ∧ t.filed ≤ (⟨2008, 12, 31⟩ : Date) ∧ 1 ≤ t.years ∧ t.years ≤ 3)
  then t.years else 0

/-- Art. 12(1),(3) and Art. 13. The ordinary changeover is postponed only for an
effective transitional grant. An invalid claim leaves the ordinary start in place. -/
def changeover (t : Option Transition) : Date :=
  ⟨appliesFrom.year + (t.map Transition.effectiveYears).getD 0, 1, 1⟩

/-- Art. 12(1),(3). The predecessor remains applicable until the changeover.
Evaluate only for dates in the life of the predecessor or later. -/
inductive Regime where
  | regulation788_96 | regulation762_2008
  deriving DecidableEq, Repr

/-- Art. 12(1),(3). Which provisions apply on a given day. -/
def regimeOn (t : Option Transition) (d : Date) : Regime :=
  if d < changeover t then .regulation788_96 else .regulation762_2008

/-- Art. 12(2). Once repeal applies, references to the predecessor point here. -/
def afterRepeal : Regime → Regime
  | .regulation788_96 | .regulation762_2008 => .regulation762_2008

/-- Art. 7(1) and Art. 12(3). No transitional grant can defer application beyond
1 January 2012. The bound also holds when no grant exists. -/
theorem latest_changeover (t : Option Transition) :
    changeover t ≤ (⟨2012, 1, 1⟩ : Date) := by
  cases t with
  | none => decide
  | some t =>
    have h : t.effectiveYears ≤ 3 := by
      unfold Transition.effectiveYears
      split
      · rename_i h
        simp only [Bool.and_eq_true, decide_eq_true_eq] at h
        exact h.2.2.2.2
      · decide
    change (⟨2009 + t.effectiveYears, 1, 1⟩ : Date) ≤ _
    generalize t.effectiveYears = n at *
    have : n = 0 ∨ n = 1 ∨ n = 2 ∨ n = 3 := by omega
    rcases this with rfl | rfl | rfl | rfl <;> decide

/-! ## Technical amendments

Art. 9(1) and Art. 9a share the safeguards and the calendar inserted in Regulation
218/2009 by the same amending act. Reuse those definitions from CatchStatistics.
Its annex list and the underlying catch data do not govern aquaculture.
-/

/-- Art. 9(1). Annex I has a narrower enabling clause than Annexes II to VI. -/
inductive AmendmentTarget where
  | definitions (technical alignsWithInternationalChange : Bool)
  | production | wildInputs | hatcheries | facilities | methodology
  deriving DecidableEq, Repr

/-- Art. 9(1), first subparagraph. The Annex I change must be technical and adapt
definitions to international changes. -/
def AmendmentTarget.withinPower : AmendmentTarget → Bool
  | .definitions technical aligns => technical && aligns
  | _ => true

/-- Art. 9a(2),(3). Period zero starts on 10 January 2014. `opposedAt` is the first
period whose renewal either legislator opposed in time. Revocation is specified
by publication date and an optional later effective date. -/
structure Delegation where
  period : Nat
  opposedAt : Option Nat := none
  revoked : Option (Date × Option Date) := none
  deriving Repr

/-- Art. 9a(2). The report is due nine months and opposition three months before
the next five-year period. These are backward offsets from the anniversary. -/
def reviewDates (k : Nat) : Date × Date :=
  (CatchStatistics.reportDue k, CatchStatistics.oppositionDeadline k)

/-- Art. 9a(2). A report submitted by its deadline is in time for scrutiny of renewal. -/
theorem report_precedes_opposition (k : Nat) :
    (reviewDates k).1 ≤ (reviewDates k).2 ∧
    (reviewDates k).2 ≤ CatchStatistics.periodStart (k + 1) :=
  CatchStatistics.art5_order k

/-- Art. 9a(2),(3). Test the power at adoption. Revocation operates from the next
day or a later date specified in the decision. There is no retrospective re-test
of delegated acts already in force. -/
def Delegation.active (p : Delegation) (d : Date) : Bool :=
  let revoked := match p.revoked with
    | none => false
    | some (pub, later) => decide (CatchStatistics.revocationEffect pub later ≤ d)
  decide (d.Valid ∧ CatchStatistics.periodStart p.period ≤ d ∧
    d < CatchStatistics.periodStart (p.period + 1)) &&
    CatchStatistics.delegationInPeriod p.opposedAt revoked p.period

/-- Art. 9(1) and Art. 9a(1) to (3). Apply the shared tests for necessity in light
of economic and technical developments, unchanged optionality, no significant
additional burden on States or respondents and due justification. The latter
includes relevant expert input where appropriate, costs and respondent burden. -/
def mayAmend (p : Delegation) (d : Date) (target : AmendmentTarget)
    (safeguards : CatchStatistics.AnnexAmendment) : Bool :=
  p.active d && target.withinPower && safeguards.permitted

/-- Art. 9(1), second subparagraph. Even a necessary change cannot make voluntary
information mandatory. -/
theorem optionality_protected (p : Delegation) (d : Date) (target : AmendmentTarget)
    (a : CatchStatistics.AnnexAmendment) (h : a.changesOptionalNature = true) :
    mayAmend p d target a = false := by
  simp [mayAmend, CatchStatistics.AnnexAmendment.permitted, h]

/-- Art. 9a(4),(5). Assume simultaneous notice to both legislators on adoption
(day precision). Objections and waivers are those made in time and known by `day`.
The ordinary two months become four at either institution's initiative. Early
clearance requires both waivers. This tests scrutiny only. -/
def scrutinyCleared (hol : List Date) (adopted day : Date) (a : CatchStatistics.DelegatedAct) :
    Bool :=
  adopted == a.notified && decide (adopted ≤ day) && CatchStatistics.mayEnterIntoForce hol a day

/-- Art. 9a(5). One objection suffices, even if the ordinary period has passed. -/
theorem one_objection_suffices (hol : List Date) (adopted day : Date)
    (a : CatchStatistics.DelegatedAct)
    (h : a.parliamentObjects = true ∨ a.councilObjects = true) :
    scrutinyCleared hol adopted day a = false := by
  simp [scrutinyCleared, CatchStatistics.objection_blocks hol a day h]

/-! ### Art. 51 of 32013R1380: entry into force -/

/-- Art. 51 of 32013R1380: publication in the Official Journal on 28 December 2013. -/
def art51Publication : EuLaw.Time.Date := ⟨2013, 12, 28⟩

/-- Art. 51 of 32013R1380: entry into force on the day following its publication, that is 29 December 2013. -/
def art51EntryIntoForce : EuLaw.Time.Date := ⟨2013, 12, 29⟩

/-- Art. 51 of 32013R1380: it applies from 1 January 2014. -/
def art51Application : EuLaw.Time.Date := ⟨2014, 1, 1⟩

/-! ## Definitions, data and technical provisions completed (Arts. 2, 4, 9 and 9a) -/

/-- Art. 2(1)(a): Community statistics (now European statistics under Regulation 223/2009);
    (b) aquaculture as in Art. 3(d) of Regulation 1198/2006 (now Art. 4(1)(25) of Regulation
    1380/2013); (c) capture-based aquaculture collects specimens from the wild for use in
    aquaculture; (d) production is the output at first sale, hatcheries and nurseries included.
    Art. 2(2): all other definitions are in Annex I (Annex data). -/
def isCaptureBased (collectedFromWild usedInAquaculture : Bool) : Bool :=
  collectedFromWild && usedInAquaculture

/-- Art. 2(1)(d): output counts as production only at first sale; hatchery and nursery output
    offered for sale is included. -/
def countsAsProduction (atFirstSale fromHatcheryOrNursery offeredForSale : Bool) : Bool :=
  atFirstSale || (fromHatcheryOrNursery && offeredForSale)

/-- Art. 4: the four data sets of each reference calendar year. -/
inductive DataSet where
  /-- Point (a): annual production, volume and unit value. -/
  | production
  /-- Point (b): annual input to capture-based aquaculture, volume and unit value. -/
  | captureInput
  /-- Point (c): annual production of hatcheries and nurseries. -/
  | hatcheries
  /-- Point (d): structure of the sector. -/
  | structure
  deriving DecidableEq, Repr

/-- Art. 4(a), (b): these data sets carry both a volume and a unit value. -/
def DataSet.needsValue : DataSet → Bool
  | .production | .captureInput => true
  | _ => false

/-- Art. 9(1): conditions on a delegated technical amendment: necessary for economic and
    technical developments, the optional nature of information unchanged, no significant
    additional burden, duly justified. Art. 9(2): the submission format by implementing act
    (examination procedure, Art. 10(2)). -/
def technicalAmendmentAllowed (necessary optionalityUnchanged noBurden justified : Bool) : Bool :=
  necessary && optionalityUnchanged && noBurden && justified

/-- Art. 9a(3): revocation does not affect delegated acts already in force. -/
def actSurvivesRevocation (actInForce revocationEffectiveOn : Date) : Bool :=
  decide (actInForce < revocationEffectiveOn)

/-- Art. 9a(4): simultaneous notification to Parliament and Council. -/
def notificationSimultaneous (toParliament toCouncil : Date) : Bool := toParliament == toCouncil

end EuLaw.Fisheries.AquacultureStatistics
