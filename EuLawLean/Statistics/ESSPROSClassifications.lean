import EuLawLean.Statistics.ESSPROSTransmission

/-!
# Commission Regulation (EC) No 10/2008: ESSPROS definitions, classifications and dissemination

ELI: https://eur-lex.europa.eu/eli/reg/2008/10/oj/eng
OJ L 5, 9 January 2008, p. 3. In force. The text used on 13 December 2026 is the original English
text, CELEX 32008R0010, retrieved from CELLAR. The act has never been amended. CELLAR also lists
a corrigendum (32008R0010R(01), 5 April 2008) and a consolidated version (02008R0010-20080129),
but both exist in Swedish only, so the English text is unaffected.

The act implements Art. 7(3) of Regulation (EC) No 458/2007 (ESSPROS), modelled in
`EuLawLean/Statistics/ESSPROS.lean`, whose types are reused here (`Risk`, `BenefitForm`,
`Expenditure`, `Receipt`, `Pension`, `PensionRow`, `Payment`, `pensionReport`, `SchemeLevel`,
`PensionPublication`). That module already uses Annex 2 point 2.1 (`Pension.risk`, `PensionRow`)
and Annex 3 point 2.1 (`PensionPublication`) of this act, with the conformity of an aggregate
as an input; this module makes those inputs concrete. The list of schemes of Regulation (EC)
No 1322/2007 (`EuLawLean/Statistics/ESSPROSTransmission.lean`) records five classification codes
per scheme; `SchemeClass.codes` gives them for the criteria defined here.

## What is modelled

1. Art. 1: the implementing measures are those of Annexes 1 to 3; each point is below.
2. Annex 1 point 1.1 and Annex 2 point 1.1: the five criteria for classifying schemes and their
   classes, the scope rule (whole population, workers, specific sections), groupings of schemes
   by criteria, and the reconciliation of a breakdown by any criterion with the total.
3. Annex 2 point 1.2.1: receipts by type (four headings, eight items) and by origin (the seven
   ESA 95 sectors), with the identities between the totals.
4. Annex 2 points 1.2.2 and 1.2.3: the expenditure headings, each the sum of the headings below
   it, and benefits by function reconciled with benefits by type.
5. Annex 1 points 1.3.1 and 1.3.2: a classifier that puts a benefit in a function, a means-test
   group and a form (periodic cash, lump sum, in kind), giving a cell of the core return.
6. Annex 1 points 2.1 and 2.2: the conditions of each of the seven pension categories, the legal
   or standard retirement age, where the categories exclude each other and where they overlap.
7. Annex 2 point 2: the 25 rows of the pension beneficiaries table, their completeness, and the
   supplementary information.
8. Annex 3: what specific users and Eurostat may publish.
9. Art. 2: entry into force.

## Assumptions

* Annex 3 points 1.1.2 and 2.2: "Specific users will be allowed to publish data by schemes or by
  groups of schemes for those countries not giving explicit assent to full dissemination for
  confidentiality reasons." Read literally, single-scheme data could be published exactly where
  the Member State has not assented, which defeats the stated confidentiality purpose. The
  model reads it as: data by single scheme only with the Member State's explicit assent to full
  dissemination; otherwise groups of schemes complying with its dissemination rules (an input).
  `literalRepublication` gives the other reading and `readings_differ` shows where they differ.
* Annex 1 point 1.3.1: health care belongs to the sickness/health care function "irrespective
  of the origin of the disorder", including for the survivors', unemployment and housing
  functions, whose definitions lack the words "except health care".
* Annex 1 points 1.3.2.1 and 1.3.2.2: a payment that requires evidence of actual expenditure is
  a reimbursement, hence a benefit in kind, not a cash benefit. Health care, a service, is
  always in kind: facts describing health care paid in cash without evidence of expenditure
  are rejected (`none`) rather than classified.
* Annex 1 points 2.1.1 and 2.1.2 refer to the age "established in the reference scheme" and
  point 2.2 to the scheme "that paid the pension": both are read as the paying scheme. Ages are
  in months. The disability condition is tested on the reference date, the conditions on
  retirement at the date of retirement.
* "Older workers", "elderly persons", "support of limited duration", the minimum level of
  incapacity and the ceiling for partial pensions are inputs: the act does not quantify them.

## Not modelled

* The ESSPROS Manual (Annex 1 point 3, Annex 2 point 1.2): the detailed definitions and
  classifications below the first level, the function-specific benefit items, and any rule that
  decides between pension categories whose definitions overlap (see `early_fits_anticipated`).
* The descriptive content of the definitions of receipts and expenditure (Annex 1 points 1.2,
  1.3.3 to 1.3.5): whether a payment is unrequited, or a cost of administration, is an input.
* The content of national dissemination rules, and what "adequate support" for qualitative
  information means (Annex 3 points 1.1.2, 1.2 and 2.2).
* The EEA adaptations: EEA Joint Committee Decisions No 92/2008 of 4 July 2008 and No 224/2022
  of 8 July 2022, amending Annex XXI (Statistics) to the EEA Agreement, which CELLAR records as
  citing this Regulation.
* The classification codes of the ESSPROS Manual: `SchemeClass.codes` numbers the classes in
  the order of Annex 2 point 1.1, as an illustration.
-/

namespace EuLaw.Statistics.ESSPROS.Classifications

open EuLaw.Time EuLaw.Statistics.ESSPROS

/-! ## Entry into force (Art. 2) -/

/-- Art. 2: the twentieth day following publication in OJ L 5 of 9 January 2008. -/
def entryDate : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2008, 1, 9⟩ (some .twentiethDay)

/-- Art. 2: in force on Tuesday 29 January 2008 (the date of CELLAR's consolidation), after the
    basic Regulation (Regulation 458/2007, Art. 9) and before the first data, for reference year
    2008, were due under its Art. 4(2) and Annex II point 2. -/
theorem entry_date :
    entryDate = ⟨2008, 1, 29⟩ ∧ entryDate.weekday = .tuesday ∧
      ESSPROS.entryDate < entryDate ∧ entryDate < Series.pensions.transmission 2008 := by
  decide

/-- Art. 2: binding and directly applicable in all Member States from entry into force. -/
def inForceOn (d : Date) : Bool := decide (d.Valid ∧ entryDate ≤ d)

/-! ## Sums over finite lists -/

/-- The sum of `amt` over the elements of `L` that satisfy `p`. -/
def sumIf {ι : Type} (L : List ι) (amt : ι → Nat) (p : ι → Bool) : Nat :=
  (L.map fun l => if p l then amt l else 0).sum

/-- An indicator scaled by an amount. -/
theorem sum_ite_mul {ι : Type} (cs : List (ι → Bool)) (l : ι) (a : Nat) :
    (cs.map fun c => if c l then a else 0).sum =
      a * (cs.map fun c => if c l then 1 else 0).sum := by
  induction cs with
  | nil => simp
  | cons c cs ih =>
    simp only [List.map_cons, List.sum_cons, ih, Nat.mul_add]
    cases c l <;> simp

/-- Splitting a sum over two summands, for a list of functions. -/
theorem sum_map_add' {α : Type} (cs : List α) (f g : α → Nat) :
    (cs.map fun c => f c + g c).sum = (cs.map f).sum + (cs.map g).sum := by
  induction cs with
  | nil => simp
  | cons c cs ih => simp only [List.map_cons, List.sum_cons, ih]; omega

/-- A sum of zeros. -/
theorem sum_map_zero {α : Type} (cs : List α) : (cs.map fun _ => (0 : Nat)).sum = 0 := by
  induction cs with
  | nil => rfl
  | cons _ _ ih => simp only [List.map_cons, List.sum_cons, ih]

/-- If every element satisfying `p` satisfies exactly one of the predicates `cs`, and no other
    element satisfies any of them, the sum over `p` is the sum of the sums over `cs`. This is
    what makes a heading equal to the sum of the headings below it. -/
theorem sumIf_split {ι : Type} (L : List ι) (amt : ι → Nat) (p : ι → Bool)
    (cs : List (ι → Bool))
    (h : ∀ l ∈ L, (if p l then 1 else 0) = (cs.map fun c => if c l then 1 else 0).sum) :
    sumIf L amt p = (cs.map fun c => sumIf L amt c).sum := by
  induction L with
  | nil => simp only [sumIf, List.map_nil, List.sum_nil]; exact (sum_map_zero cs).symm
  | cons l L ih =>
    have hl := h l (List.mem_cons_self ..)
    have hL : ∀ x ∈ L, (if p x then 1 else 0) = (cs.map fun c => if c x then 1 else 0).sum :=
      fun x hx => h x (List.mem_cons_of_mem _ hx)
    have step : ∀ c : ι → Bool, sumIf (l :: L) amt c =
        (if c l then amt l else 0) + sumIf L amt c := by
      intro c; simp [sumIf]
    rw [step, ih hL]
    simp only [step]
    rw [sum_map_add', sum_ite_mul, ← hl]
    cases p l <;> simp

/-- `sumIf_split` restricted by a mask `m` applied to the heading and to every child. -/
theorem sumIf_split_mask {ι : Type} (L : List ι) (amt : ι → Nat) (p m : ι → Bool)
    (cs : List (ι → Bool))
    (h : ∀ l ∈ L, (if p l then 1 else 0) = (cs.map fun c => if c l then 1 else 0).sum) :
    sumIf L amt (fun l => p l && m l) =
      (cs.map fun c => sumIf L amt (fun l => c l && m l)).sum := by
  have key := sumIf_split L amt (fun l => p l && m l) (cs.map fun c l => c l && m l) (by
    intro l hl
    simp only [List.map_map, Function.comp_def]
    by_cases hm : m l = true
    · simpa only [hm, Bool.and_true] using h l hl
    · have hf : m l = false := by simpa using hm
      simp only [hf, Bool.and_false, Bool.false_eq_true, ite_false]
      exact (sum_map_zero cs).symm)
  simpa only [List.map_map, Function.comp_def] using key

/-! ## Classification of schemes (Annex 1 point 1.1, Annex 2 point 1.1) -/

/-- Annex 1 point 1.1.1: the unit that takes the most important decisions (level of benefits,
    terms of payment, financing). -/
inductive DecisionMaking where
  | governmentControlled | notGovernmentControlled
  deriving DecidableEq, Repr

/-- Annex 1 point 1.1.2: membership as laid down by legislation. -/
inductive LegalEnforcement where
  | compulsory | nonCompulsory
  deriving DecidableEq, Repr

/-- Annex 1 point 1.1.3: whether eligibility is conditional on payment of contributions. -/
inductive Entitlement where
  | contributory | nonContributory
  deriving DecidableEq, Repr

/-- Annex 2 point 1.1, criterion "Scope". -/
inductive SchemeScope where
  | universal | general | special
  deriving DecidableEq, Repr

/-- Annex 1 point 1.1.5: basic or supplementary protection. -/
inductive ProtectionLevel where
  | basic | supplementary
  deriving DecidableEq, Repr

/-- Annex 1 point 1.1.4: the part of the population which is protected. -/
inductive Population where
  | wholePopulation | allOrMajorityOfWorkers | specificSections
  deriving DecidableEq, Repr

/-- Annex 1 point 1.1.4 read with Annex 2 point 1.1: the three populations give, in the same
    order, the universal, general and special classes. -/
def SchemeScope.ofPopulation : Population → SchemeScope
  | .wholePopulation => .universal
  | .allOrMajorityOfWorkers => .general
  | .specificSections => .special

/-- Annex 1 point 1.1: facts about a scheme that the five criteria look at. -/
structure SchemeFacts where
  decidedByGeneralGovernment : Bool
  membershipCompulsoryByLegislation : Bool
  conditionalOnContributions : Bool
  population : Population
  supplementary : Bool
  deriving Repr

/-- Annex 2 point 1.1: one class under each of the five criteria. -/
structure SchemeClass where
  decision : DecisionMaking
  enforcement : LegalEnforcement
  entitlement : Entitlement
  scope : SchemeScope
  level : ProtectionLevel
  deriving DecidableEq, Repr

/-- Annex 1 point 1.1 and Annex 2 point 1.1: classify a scheme under each criterion. -/
def SchemeFacts.classify (f : SchemeFacts) : SchemeClass where
  decision := if f.decidedByGeneralGovernment then .governmentControlled
    else .notGovernmentControlled
  enforcement := if f.membershipCompulsoryByLegislation then .compulsory else .nonCompulsory
  entitlement := if f.conditionalOnContributions then .contributory else .nonContributory
  scope := .ofPopulation f.population
  level := if f.supplementary then .supplementary else .basic

/-- Annex 1 point 1.1.4: a scheme protecting only some workers that are not the majority falls
    under "specific sections", so it is special, never general. -/
theorem general_iff (f : SchemeFacts) :
    f.classify.scope = .general ↔ f.population = .allOrMajorityOfWorkers := by
  cases h : f.population <;> simp [SchemeFacts.classify, SchemeScope.ofPopulation, h]

/-- Annex 2 point 1.1 and Regulation 1322/2007, Annex I point 1.1(4): the five classes as the
    codes of the list of schemes, in the order of the criteria. Neither act sets the codes, which
    come from the ESSPROS Manual: numbering each class from 1 in the order of Annex 2 point 1.1
    is an illustrative convention of this model. -/
def SchemeClass.codes (c : SchemeClass) : List Nat :=
  [ match c.decision with | .governmentControlled => 1 | .notGovernmentControlled => 2,
    match c.enforcement with | .compulsory => 1 | .nonCompulsory => 2,
    match c.entitlement with | .contributory => 1 | .nonContributory => 2,
    match c.scope with | .universal => 1 | .general => 2 | .special => 3,
    match c.level with | .basic => 1 | .supplementary => 2 ]

/-- Regulation 1322/2007, Annex I point 1.1: a named scheme classified under this act gives a
    well-formed row of the list of schemes. -/
theorem codes_wellFormed (c : SchemeClass) (serial : Nat) (name : String)
    (abbreviation : Option String) (hn : name.isEmpty = false) :
    (Transmission.SchemeEntry.mk serial name abbreviation c.codes).wellFormed = true := by
  simp [Transmission.SchemeEntry.wellFormed, SchemeClass.codes, Transmission.criteriaCount, hn]

/-- Annex 1 point 1.1, Annex 2 point 1.1: the five criteria. -/
inductive Criterion where
  | decisionMaking | legalEnforcement | entitlement | scope | level
  deriving DecidableEq, Repr

/-- Annex 3 point 1.1.1: a grouping of schemes by criteria fixes the class under some criteria
    (`some`) and leaves the others open (`none`). -/
structure CriteriaGroup where
  decision : Option DecisionMaking := none
  enforcement : Option LegalEnforcement := none
  entitlement : Option Entitlement := none
  scope : Option SchemeScope := none
  level : Option ProtectionLevel := none
  deriving DecidableEq, Repr

/-- Annex 3 point 1.1.1: a scheme belongs to a grouping if it has every class the grouping
    fixes. -/
def CriteriaGroup.contains (g : CriteriaGroup) (c : SchemeClass) : Bool :=
  g.decision.all (· == c.decision) && g.enforcement.all (· == c.enforcement) &&
    g.entitlement.all (· == c.entitlement) && g.scope.all (· == c.scope) &&
    g.level.all (· == c.level)

/-- Annex 2 point 1.1: the groupings by one criterion, one per class of that criterion. -/
def Criterion.groups : Criterion → List CriteriaGroup
  | .decisionMaking => [{ decision := some .governmentControlled },
                        { decision := some .notGovernmentControlled }]
  | .legalEnforcement => [{ enforcement := some .compulsory },
                          { enforcement := some .nonCompulsory }]
  | .entitlement => [{ entitlement := some .contributory },
                     { entitlement := some .nonContributory }]
  | .scope => [{ scope := some .universal }, { scope := some .general },
               { scope := some .special }]
  | .level => [{ level := some .basic }, { level := some .supplementary }]

/-- Annex 2 point 1.1: under each criterion every scheme has exactly one class. -/
theorem one_group (k : Criterion) (c : SchemeClass) :
    ((k.groups.map fun g => if g.contains c then 1 else 0).sum) = 1 := by
  cases k <;> cases c with
  | mk d e n s l => cases d <;> cases e <;> cases n <;> cases s <;> cases l <;> decide

/-- Annex 3 point 1.1.1 with Annex 2 point 1.1: data published by grouping schemes under any one
    criterion add up to the total over all schemes, each scheme being counted once. -/
theorem criterion_reconciles {α : Type} (k : Criterion) (schemes : List α)
    (cls : α → SchemeClass) (amt : α → Nat) :
    (k.groups.map fun g => sumIf schemes amt (fun s => g.contains (cls s))).sum =
      (schemes.map amt).sum := by
  have h := sumIf_split schemes amt (fun _ => true)
    (k.groups.map fun g => fun s => g.contains (cls s))
    (fun s _ => by simp only [List.map_map]; exact (one_group k (cls s)).symm)
  simp only [List.map_map] at h
  have total : sumIf schemes amt (fun _ => true) = (schemes.map amt).sum := by simp [sumIf]
  rw [← total, h]
  rfl

/-! ## Receipts (Annex 1 point 1.2, Annex 2 point 1.2.1) -/

/-- Annex 2 point 1.2.1.1: the eight items under the four types of receipts. The last item,
    "Other receipts" under the heading of the same name, is `otherItem`. -/
inductive ReceiptItem where
  | employers | protectedPersons | earmarkedTaxes | generalRevenue
  | reroutedContributions | otherResidentTransfers | propertyIncome | otherItem
  deriving DecidableEq, Repr

/-- Annex 2 point 1.2.1.1: the items in the order of the text. -/
def ReceiptItem.all : List ReceiptItem :=
  [.employers, .protectedPersons, .earmarkedTaxes, .generalRevenue,
   .reroutedContributions, .otherResidentTransfers, .propertyIncome, .otherItem]

/-- Annex 1 points 1.2.1 to 1.2.4 and Annex 2 point 1.2.1.1: the type each item belongs to.
    Re-routed contributions are transfers from other schemes (point 1.2.3), not contributions. -/
def ReceiptItem.type : ReceiptItem → Receipt
  | .employers | .protectedPersons => .socialContributions
  | .earmarkedTaxes | .generalRevenue => .generalGovernmentContributions
  | .reroutedContributions | .otherResidentTransfers => .transfersFromOtherSchemes
  | .propertyIncome | .otherItem => .other

/-- Annex 2 point 1.2.1.1: the four types in the order of the text. -/
def Receipt.all : List Receipt :=
  [.socialContributions, .generalGovernmentContributions, .transfersFromOtherSchemes, .other]

/-- Annex 2 point 1.2.1.1: a type of receipts is the sum of its items. -/
def receiptsOfType (amt : ReceiptItem → Nat) (t : Receipt) : Nat :=
  sumIf ReceiptItem.all amt (fun i => i.type == t)

/-- Annex 2 point 1.2.1.1: total receipts are the sum of the items and the sum of the types. -/
theorem total_receipts (amt : ReceiptItem → Nat) :
    (ReceiptItem.all.map amt).sum = (Receipt.all.map (receiptsOfType amt)).sum := by
  simp [ReceiptItem.all, Receipt.all, receiptsOfType, sumIf, ReceiptItem.type]
  omega

/-- Annex 2 point 1.2.1.1 and Regulation 458/2007, Annex I points 1.1.2.1 to 1.1.2.4: a scheme
    return agrees with detailed receipts if each type is the sum of its items. -/
def receiptsAgree (r : SchemeReturn) (amt : ReceiptItem → Nat) : Bool :=
  Receipt.all.all fun t => r.receipts t == receiptsOfType amt t

/-- Annex 2 point 1.2.1.2: the institutional sectors of ESA 95 from which receipts originate. -/
inductive Sector where
  | corporations | centralGovernment | stateAndLocalGovernment | socialSecurityFunds
  | households | nonProfitServingHouseholds | restOfWorld
  deriving DecidableEq, Repr

/-- Annex 2 point 1.2.1.2: the sectors in the order of the text. -/
def Sector.all : List Sector :=
  [.corporations, .centralGovernment, .stateAndLocalGovernment, .socialSecurityFunds,
   .households, .nonProfitServingHouseholds, .restOfWorld]

/-- Annex 2 point 1.2.1: receipts by item and by originating sector. The act sets no rule
    linking a type to a sector, so every combination is allowed. -/
def byOrigin (amt : ReceiptItem → Sector → Nat) (s : Sector) : Nat :=
  (ReceiptItem.all.map fun i => amt i s).sum

/-- Annex 2 point 1.2.1: receipts by type, all sectors together. -/
def byItem (amt : ReceiptItem → Sector → Nat) (i : ReceiptItem) : Nat :=
  (Sector.all.map (amt i)).sum

/-- Annex 2 point 1.2.1: the classification by type and the classification by origin are two
    breakdowns of the same receipts, so their totals agree. -/
theorem origin_reconciles (amt : ReceiptItem → Sector → Nat) :
    (Sector.all.map (byOrigin amt)).sum = (Receipt.all.map (receiptsOfType (byItem amt))).sum := by
  rw [← total_receipts]
  simp [Sector.all, ReceiptItem.all, byOrigin, byItem]
  omega

/-! ## Expenditure (Annex 1 point 1.3, Annex 2 points 1.2.2 and 1.2.3) -/

/-- Annex 2 point 1.2.3: the eight functions in the order of the text. -/
def functions : List Risk :=
  [.sicknessOrHealthCare, .disability, .oldAge, .survivors, .familyOrChildren,
   .unemployment, .housing, .socialExclusionNEC]

/-- Annex 2 point 1.2.3: the list of functions is exhaustive and has eight distinct entries. -/
theorem functions_complete (r : Risk) : r ∈ functions ∧ functions.length = 8 ∧ functions.Nodup := by
  cases r <;> decide

/-- Annex 2 point 1.2.2: the leaves of the classification of expenditure. A benefit cell is
    the one of `Expenditure.benefit`; transfers are split into re-routed contributions and other
    transfers to resident schemes. -/
inductive ExpenditureItem where
  | benefit (risk : Risk) (meansTested : Bool) (form : BenefitForm)
  | administration | reroutedContributions | otherResidentTransfers | other
  deriving DecidableEq, Repr

/-- Annex 2 point 1.2.2: every leaf, benefits first (by function, non means-tested first, then
    periodic cash, lump sum and in kind). -/
def ExpenditureItem.all : List ExpenditureItem :=
  (functions.flatMap fun r => [false, true].flatMap fun t =>
    [BenefitForm.periodicCash, .lumpSum, .inKind].map fun f => .benefit r t f) ++
  [.administration, .reroutedContributions, .otherResidentTransfers, .other]

/-- Annex 2 point 1.2.2: 8 functions times 2 means-test groups times 3 forms, plus 4 items. -/
theorem expenditure_items : ExpenditureItem.all.length = 52 ∧ ExpenditureItem.all.Nodup := by
  decide

/-- Regulation 458/2007, Annex I point 1.1.1: the cell of the aggregated return of a leaf. -/
def ExpenditureItem.cell : ExpenditureItem → Expenditure
  | .benefit r t f => .benefit r t f
  | .administration => .administration
  | .reroutedContributions | .otherResidentTransfers => .transfersToOtherSchemes
  | .other => .other

/-- Annex 2 point 1.2.2: the headings of the classification of expenditure, in the order of the
    text; the boolean of a benefit heading is the means test. -/
inductive Heading where
  | total | benefits | byMeansTest (tested : Bool) | cash (tested : Bool)
  | periodic (tested : Bool) | lumpSum (tested : Bool) | inKind (tested : Bool)
  | administration | transfers | rerouted | otherTransfers | other
  deriving DecidableEq, Repr

/-- Annex 2 point 1.2.2: whether a leaf lies under a heading. -/
def Heading.covers : Heading → ExpenditureItem → Bool
  | .total, _ => true
  | .benefits, .benefit _ _ _ => true
  | .byMeansTest t, .benefit _ t' _ => t == t'
  | .cash t, .benefit _ t' f => t == t' && f != .inKind
  | .periodic t, .benefit _ t' f => t == t' && f == .periodicCash
  | .lumpSum t, .benefit _ t' f => t == t' && f == .lumpSum
  | .inKind t, .benefit _ t' f => t == t' && f == .inKind
  | .administration, .administration => true
  | .transfers, .reroutedContributions | .transfers, .otherResidentTransfers => true
  | .rerouted, .reroutedContributions => true
  | .otherTransfers, .otherResidentTransfers => true
  | .other, .other => true
  | _, _ => false

/-- Annex 2 point 1.2.2: the headings immediately below a heading. -/
def Heading.children : Heading → List Heading
  | .total => [.benefits, .administration, .transfers, .other]
  | .benefits => [.byMeansTest false, .byMeansTest true]
  | .byMeansTest t => [.cash t, .inKind t]
  | .cash t => [.periodic t, .lumpSum t]
  | .transfers => [.rerouted, .otherTransfers]
  | _ => []

/-- Annex 2 point 1.2.2: the headings in the order of the text. -/
def Heading.all : List Heading :=
  [.total, .benefits, .byMeansTest false, .cash false, .periodic false, .lumpSum false,
   .inKind false, .byMeansTest true, .cash true, .periodic true, .lumpSum true, .inKind true,
   .administration, .transfers, .rerouted, .otherTransfers, .other]

/-- Annex 2 point 1.2.3: whether a leaf is in the selected functions; items other than benefits
    are not split by function. -/
def inScope (scope : Risk → Bool) : ExpenditureItem → Bool
  | .benefit r _ _ => scope r
  | _ => true

/-- Annex 2 point 1.2.2: the amount under a heading, for the benefits of the functions selected
    by `scope` (Annex 2 point 1.2.3). -/
def Heading.amount (amt : ExpenditureItem → Nat) (scope : Risk → Bool) (h : Heading) : Nat :=
  sumIf ExpenditureItem.all amt fun l => h.covers l && inScope scope l

/-- The check behind `heading_reconciles`: for every heading with children, every leaf lies under
    the heading exactly as often as under its children. -/
def treeChecks : Bool :=
  Heading.all.all fun h => h.children.isEmpty || ExpenditureItem.all.all fun l =>
    (if h.covers l then 1 else 0) == (h.children.map fun c => if c.covers l then 1 else 0).sum

theorem treeChecks_true : treeChecks = true := by decide

/-- Annex 2 point 1.2.2: each heading is the sum of the headings immediately below it, for any
    selection of functions. In particular total expenditure is benefits plus administration
    costs, transfers and other expenditure, and a cash heading is periodic plus lump sum. -/
theorem heading_reconciles (amt : ExpenditureItem → Nat) (scope : Risk → Bool) (h : Heading)
    (hh : h ∈ Heading.all) (hc : h.children ≠ []) :
    h.amount amt scope = (h.children.map (Heading.amount amt scope)).sum := by
  have hcheck := treeChecks_true
  simp only [treeChecks, List.all_eq_true] at hcheck
  have hh' := hcheck h hh
  have hne : h.children.isEmpty = false := by
    cases hx : h.children with
    | nil => exact absurd hx hc
    | cons _ _ => rfl
  simp only [hne, Bool.false_or, List.all_eq_true, beq_iff_eq] at hh'
  have key := sumIf_split_mask ExpenditureItem.all amt (fun l => h.covers l) (inScope scope)
    (h.children.map fun c l => c.covers l) (by simpa only [List.map_map, Function.comp_def])
  simp only [List.map_map, Function.comp_def] at key
  exact key

/-- The check behind `functions_reconcile`: every benefit leaf has exactly one function. -/
def functionChecks : Bool :=
  ExpenditureItem.all.all fun l =>
    (if Heading.benefits.covers l then 1 else 0) ==
      (functions.map fun r => if Heading.benefits.covers l && inScope (· == r) l then 1 else 0).sum

theorem functionChecks_true : functionChecks = true := by decide

/-- Annex 2 points 1.2.2 and 1.2.3: benefits by function add up to total benefits. -/
theorem functions_reconcile (amt : ExpenditureItem → Nat) :
    (functions.map fun r => Heading.benefits.amount amt (· == r)).sum =
      Heading.benefits.amount amt (fun _ => true) := by
  have hcheck := functionChecks_true
  simp only [functionChecks, List.all_eq_true, beq_iff_eq] at hcheck
  have key := sumIf_split_mask ExpenditureItem.all amt (fun l => Heading.benefits.covers l)
    (inScope fun _ => true)
    (functions.map fun r l => Heading.benefits.covers l && inScope (· == r) l) (by
      intro l hl
      simpa only [List.map_map, Function.comp_def] using hcheck l hl)
  have hs : ∀ l, inScope (fun _ => true) l = true := by intro l; cases l <;> rfl
  simp only [List.map_map, Function.comp_def, hs, Bool.and_true] at key
  exact key.symm

/-- Annex 2 point 1.2.2 and Regulation 458/2007, Annex I point 1.1.1: a scheme return agrees with
    detailed expenditure if each of its cells is the sum of the leaves under it. -/
def expenditureAgrees (r : SchemeReturn) (amt : ExpenditureItem → Nat) : Bool :=
  ExpenditureItem.all.all fun l =>
    r.expenditure l.cell == sumIf ExpenditureItem.all amt (fun l' => l'.cell == l.cell)

/-! ## Classifying a benefit (Annex 1 points 1.3.1 and 1.3.2) -/

/-- Annex 1 points 1.3.2.1 and 1.3.2.2: how a benefit is provided. A money payment states
    whether it is periodic and whether it requires evidence of actual expenditure. -/
inductive Delivery where
  | payment (periodic : Bool) (evidenceOfExpenditure : Bool)
  | goodsOrServices
  deriving DecidableEq, Repr

/-- Annex 1 points 1.3.2.1 and 1.3.2.2 with Annex 2 point 1.2.2: a cash benefit does not require
    evidence of actual expenditure; a reimbursement and goods or services are in kind. -/
def Delivery.form : Delivery → BenefitForm
  | .payment true false => .periodicCash
  | .payment false false => .lumpSum
  | .payment _ true => .inKind
  | .goodsOrServices => .inKind

/-- Annex 1 point 1.3.2.2: a reimbursement is never a cash benefit. -/
theorem reimbursement_in_kind (periodic : Bool) :
    (Delivery.payment periodic true).form = .inKind := by
  cases periodic <;> rfl

/-- Annex 1 point 1.3: facts about one benefit. `purpose` is the risk the benefit is primarily
    for, among the seven functions other than social exclusion (`none` if none applies);
    `institutional` is the risk under which national legislation or the paying institution
    places it. -/
structure BenefitFacts where
  delivery : Delivery
  healthCare : Bool
  purpose : Option Risk
  combatsSocialExclusion : Bool
  incomeOrWealthCondition : Bool
  institutional : Option Risk
  deriving Repr

/-- Annex 1 point 1.3.1: the function. Health care goes to sickness/health care irrespective of
    the origin of the disorder (point 1.3.1.1); social exclusion only applies where no other
    function covers the benefit (point 1.3.1.8). -/
def BenefitFacts.function (b : BenefitFacts) : Option Risk :=
  if b.healthCare then some .sicknessOrHealthCare
  else match b.purpose with
    | some r => if r == .socialExclusionNEC then none else some r
    | none => if b.combatsSocialExclusion then some .socialExclusionNEC else none

/-- Annex 1 points 1.3.1 and 1.3.2: the cell of the core return for a benefit, or `none` if the
    facts fit no function. Health care is in kind (point 1.3.2.2); outside health care the
    sickness function covers income maintenance and support in cash only (point 1.3.1.1). -/
def BenefitFacts.classify (b : BenefitFacts) : Option Expenditure :=
  match b.function with
  | none => none
  | some r =>
    if b.healthCare && b.delivery.form != .inKind then none
    else if r == .sicknessOrHealthCare && !b.healthCare && b.delivery.form == .inKind then none
    else some (.benefit r b.incomeOrWealthCondition b.delivery.form)

/-- Annex 1 points 1.3.1 and 1.3.2: a classified benefit has the function of its facts, their
    means test and the form of its delivery. -/
theorem classify_cell (b : BenefitFacts) (r : Risk) (t : Bool) (f : BenefitForm)
    (hc : b.classify = some (.benefit r t f)) :
    b.function = some r ∧ t = b.incomeOrWealthCondition ∧ f = b.delivery.form := by
  unfold BenefitFacts.classify at hc
  cases hfn : b.function with
  | none => simp [hfn] at hc
  | some r' =>
    simp only [hfn] at hc
    split at hc
    · contradiction
    · split at hc
      · contradiction
      · simp only [Option.some.injEq, Expenditure.benefit.injEq] at hc
        exact ⟨by rw [hc.1], hc.2.1.symm, hc.2.2.symm⟩

/-- Annex 1 point 1.3.1: the function is the primary purpose "irrespective of legislative or
    institutional provisions". -/
theorem classify_ignores_institution (b : BenefitFacts) (r : Option Risk) :
    ({ b with institutional := r } : BenefitFacts).classify = b.classify := rfl

/-- Annex 1 point 1.3.1.1: health care, whatever the risk behind it, is classified only as a
    benefit in kind of the sickness/health care function. -/
theorem health_care_cell (b : BenefitFacts) (h : b.healthCare = true) (r : Risk) (t : Bool)
    (f : BenefitForm) (hc : b.classify = some (.benefit r t f)) :
    r = .sicknessOrHealthCare ∧ f = .inKind := by
  have hcell := classify_cell b r t f hc
  have hr : r = .sicknessOrHealthCare := by
    have h1 := hcell.1
    simp only [BenefitFacts.function, h, ite_true, Option.some.injEq] at h1
    exact h1.symm
  refine ⟨hr, ?_⟩
  unfold BenefitFacts.classify at hc
  cases hfn : b.function with
  | none => simp [hfn] at hc
  | some r' =>
    simp only [hfn] at hc
    cases hf : b.delivery.form <;> simp_all

/-- Annex 1 point 1.3.1.8: a benefit is put in the social exclusion function only if it is not
    health care and has no purpose among the other seven functions. -/
theorem social_exclusion_residual (b : BenefitFacts) (t : Bool) (f : BenefitForm)
    (hc : b.classify = some (.benefit .socialExclusionNEC t f)) :
    b.healthCare = false ∧ ∀ r, b.purpose = some r → r = .socialExclusionNEC := by
  have hf := (classify_cell b _ t f hc).1
  unfold BenefitFacts.function at hf
  cases hh : b.healthCare
  · refine ⟨rfl, fun r hr => ?_⟩
    simp only [hh, hr] at hf
    by_cases hx : r = .socialExclusionNEC
    · exact hx
    · simp [hx] at hf
  · simp [hh] at hf

/-- Annex 1 point 1.3.2.3: the means test is the income or wealth condition, explicit or
    implicit, whatever the function and the form. -/
theorem means_test_cell (b : BenefitFacts) (r : Risk) (t : Bool) (f : BenefitForm)
    (hc : b.classify = some (.benefit r t f)) : t = b.incomeOrWealthCondition :=
  (classify_cell b r t f hc).2.1

/-! ## Pension categories (Annex 1 points 2.1 and 2.2) -/

/-- Annex 1 point 2.2: the legal retirement age where legislation or a contract lays one down,
    otherwise the standard age offered by the scheme that paid the pension. Ages in months. -/
def referenceAge (legal : Option Nat) (standard : Nat) : Nat := legal.getD standard

/-- Annex 1 point 2.2: the scheme's own age is used only when there is no legal age. -/
theorem legal_age_prevails (legal standard : Nat) :
    referenceAge (some legal) standard = legal := rfl

/-- Annex 1 points 2.1.1 to 2.1.7: facts about a payment. Ages are in months, `ageNow` on the
    reference date, `ageAtRetirement` when the person retired. -/
structure PensionFacts where
  periodic : Bool
  ageNow : Nat
  retired : Bool
  ageAtRetirement : Nat
  olderWorker : Bool
  disabilityAboveMinimum : Bool
  dueToReducedAbility : Bool
  dueToUnemploymentOrRestructuring : Bool
  elderlySupport : Bool
  limitedDuration : Bool
  portionOfFullPension : Bool
  reducedHoursOrIncomeBelowCeiling : Bool
  derivedFromDeceased : Bool
  deriving Repr

/-- Annex 1 points 2.1.1 to 2.1.7: whether a payment fits the definition of a category, with
    `age` the reference age of point 2.2. Every category is a periodic payment. -/
def PensionFacts.fits (p : PensionFacts) (age : Nat) : Pension → Bool
  | .disability => p.periodic && p.disabilityAboveMinimum && decide (p.ageNow < age)
  | .reducedCapacity => p.periodic && p.olderWorker && p.retired &&
      decide (p.ageAtRetirement < age) && p.dueToReducedAbility
  | .oldAge => p.periodic &&
      ((p.retired && decide (age ≤ p.ageAtRetirement)) || (p.elderlySupport && !p.limitedDuration))
  | .anticipatedOldAge => p.periodic && p.retired && decide (p.ageAtRetirement < age)
  | .partialPension => p.periodic && p.olderWorker && p.portionOfFullPension &&
      p.reducedHoursOrIncomeBelowCeiling
  | .survivors => p.periodic && p.derivedFromDeceased
  | .labourMarket => p.periodic && p.olderWorker && p.retired &&
      decide (p.ageAtRetirement < age) && p.dueToUnemploymentOrRestructuring

/-- Annex 1 point 2.1: the categories whose definition the payment fits, in the order of the
    text. -/
def PensionFacts.candidates (p : PensionFacts) (age : Nat) : List Pension :=
  Pension.all.filter (p.fits age)

/-- Annex 1 point 2.1 and Regulation 458/2007, Annex II point 1: a payment record conforms if
    its category, when it has one, fits the definitions and it is a periodic cash benefit. -/
def conforms (pay : Payment) (p : PensionFacts) (age : Nat) : Bool :=
  match pay.pension with
  | none => true
  | some c => pay.form == .periodicCash && p.fits age c

/-- Annex 1 point 2.1: a payment that is not periodic fits no category. -/
theorem not_periodic (p : PensionFacts) (age : Nat) (h : p.periodic = false) :
    p.candidates age = [] := by
  simp [PensionFacts.candidates, Pension.all, PensionFacts.fits, h]

/-- Annex 1 points 2.1.3(i) and 2.1.4: on retirement, the legal or standard age separates an
    old-age pension from an anticipated old-age pension; both fit only through support of the
    income of elderly persons under point 2.1.3(ii). -/
theorem oldAge_anticipated (p : PensionFacts) (age : Nat)
    (h1 : p.fits age .oldAge = true) (h2 : p.fits age .anticipatedOldAge = true) :
    p.elderlySupport = true ∧ p.limitedDuration = false := by
  simp only [PensionFacts.fits, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq,
    Bool.not_eq_true'] at h1 h2
  rcases h1.2 with h | h
  · omega
  · exact h

/-- Annex 1 points 2.1.1 and 2.1.3(i): once a person has retired at or after the reference age,
    no payment to that person fits the definition of a disability pension. -/
theorem disability_excludes_retirement (p : PensionFacts) (age : Nat)
    (ha : age ≤ p.ageAtRetirement) (hn : p.ageAtRetirement ≤ p.ageNow) :
    p.fits age .disability = false := by
  simp only [PensionFacts.fits, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  right; omega

/-- Annex 1 points 2.1.2, 2.1.4 and 2.1.7: every early retirement benefit, for reduced capacity
    to work or for labour market reasons, also fits the definition of an anticipated old-age
    pension. The act does not say which category prevails; the ESSPROS Manual does. -/
theorem early_fits_anticipated (p : PensionFacts) (age : Nat)
    (h : p.fits age .reducedCapacity = true ∨ p.fits age .labourMarket = true) :
    p.fits age .anticipatedOldAge = true := by
  simp only [PensionFacts.fits, Bool.and_eq_true] at h ⊢
  rcases h with h | h <;> exact ⟨⟨h.1.1.1.1, h.1.1.2⟩, h.1.2⟩

/-- Annex 1 point 2.2: raising the reference age can turn an old-age pension (on retirement) into
    an anticipated one, never the reverse. -/
theorem anticipated_mono (p : PensionFacts) (a b : Nat) (hab : a ≤ b)
    (h : p.fits a .anticipatedOldAge = true) : p.fits b .anticipatedOldAge = true := by
  simp only [PensionFacts.fits, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨h.1, by omega⟩

/-- Annex 2 points 1.2.2 and 2.1 with Regulation 458/2007, Annex II point 1: the core cell of a
    pension of a category, a periodic cash benefit of the function of the category. -/
def pensionCell (c : Pension) (meansTested : Bool) : Expenditure :=
  .benefit c.risk meansTested .periodicCash

/-- Annex 1 points 2.1.4 and 2.1.7 with Annex 2 point 2.1: a payment that fits the definition of
    early retirement for labour market reasons also fits anticipated old-age, and the two
    categories belong to different functions (unemployment, old-age). The choice the act leaves
    to the ESSPROS Manual therefore also moves the amount between functions of the core system;
    the same holds for early retirement for reduced capacity (disability function). -/
theorem overlap_moves_function (p : PensionFacts) (age : Nat) (t : Bool)
    (h : p.fits age .labourMarket = true ∨ p.fits age .reducedCapacity = true) :
    p.fits age .anticipatedOldAge = true ∧
      pensionCell .anticipatedOldAge t = .benefit .oldAge t .periodicCash ∧
      pensionCell .labourMarket t = .benefit .unemployment t .periodicCash ∧
      pensionCell .reducedCapacity t = .benefit .disability t .periodicCash :=
  ⟨early_fits_anticipated p age h.symm, rfl, rfl, rfl⟩

/-! ## The pension beneficiaries table (Annex 2 point 2) -/

/-- Annex 2 point 2.1: the 25 rows, in the order of the text. -/
def annexTable : List PensionRow :=
  [.total,
   .disability, .category .disability, .category .reducedCapacity,
   .meansTest .disability false, .meansTest .reducedCapacity false,
   .meansTest .disability true, .meansTest .reducedCapacity true,
   .oldAgeAndSurvivors, .oldAge,
   .category .oldAge, .category .anticipatedOldAge, .category .partialPension,
   .meansTest .oldAge false, .meansTest .anticipatedOldAge false,
   .meansTest .partialPension false,
   .meansTest .oldAge true, .meansTest .anticipatedOldAge true, .meansTest .partialPension true,
   .survivors, .meansTest .survivors false, .meansTest .survivors true,
   .unemployment, .meansTest .labourMarket false, .meansTest .labourMarket true]

/-- Annex 2 point 2.1: 25 distinct rows, with both means-test rows for each of the seven
    categories. -/
theorem annexTable_rows :
    annexTable.length = 25 ∧ annexTable.Nodup ∧
      ∀ c ∈ Pension.all, ∀ t ∈ [false, true], PensionRow.meansTest c t ∈ annexTable := by
  decide

/-- Annex 2 point 2.1: for a function with a single category the function row is the category
    row, which is why the table has no separate row for survivors' or labour market pensions. -/
theorem single_category_rows (p : Payment) :
    PensionRow.survivors.selects p = (PensionRow.category .survivors).selects p ∧
    PensionRow.unemployment.selects p = (PensionRow.category .labourMarket).selects p := by
  obtain ⟨_, _, c, _, _, _, _⟩ := p
  cases c with
  | none => simp [PensionRow.selects]
  | some c => cases c <;> simp [PensionRow.selects, Pension.risk] <;> decide

/-- Two rows that select the same payments give the same count in every column. -/
theorem report_congr (year : Nat) (ps : List Payment) (genderOf : Nat → Nat)
    (a b : PensionRow) (col : PensionColumn) (h : ∀ p, a.selects p = b.selects p) :
    pensionReport year ps genderOf a col = pensionReport year ps genderOf b col := by
  simp only [pensionReport, h]

/-- Annex 2 point 2.1: every row of the pension table of `ESSPROS.lean` has a row of the annex
    selecting the same payments; the annex table is complete. -/
theorem annexTable_complete (row : PensionRow) :
    ∃ r ∈ annexTable, ∀ p, r.selects p = row.selects p := by
  cases row with
  | category c =>
    cases c with
    | survivors => exact ⟨.survivors, by decide, fun p => (single_category_rows p).1⟩
    | labourMarket => exact ⟨.unemployment, by decide, fun p => (single_category_rows p).2⟩
    | _ => exact ⟨_, by decide, fun _ => rfl⟩
  | meansTest c t => exact ⟨_, by cases c <;> cases t <;> decide, fun _ => rfl⟩
  | _ => exact ⟨_, by decide, fun _ => rfl⟩

/-- Annex 1 point 2.1: without double counting, the two means-test rows of a category may add
    up to more than the category, never to less. -/
theorem category_le_meansTest (year : Nat) (ps : List Payment) (genderOf : Nat → Nat)
    (c : Pension) (col : PensionColumn) :
    pensionReport year ps genderOf (.category c) col ≤
      pensionReport year ps genderOf (.meansTest c false) col +
        pensionReport year ps genderOf (.meansTest c true) col := by
  unfold pensionReport
  refine Nat.le_trans (headcount_mono year ps _ _ ?_) (combined_le_sum year ps _ _)
  intro p h
  simp only [PensionRow.selects, Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq] at h ⊢
  cases hm : p.meansTested <;> simp_all

/-- Annex 2 point 2.2: supplementary information, by scheme and, for the age, by gender. -/
structure Supplementary where
  retirementAge : Nat → Nat → Option Nat
  referenceDateOrMethod : Nat → Option String

/-- Annex 2 point 2.2: complete for the listed schemes and gender codes. -/
def Supplementary.complete (s : Supplementary) (schemes genders : List Nat) : Bool :=
  schemes.all fun sc => (s.referenceDateOrMethod sc).isSome &&
    genders.all fun g => (s.retirementAge sc g).isSome

/-! ## Dissemination (Annex 3) -/

/-- Annex 3 points 1.1.2 and 2.2, as read in this model: data by single scheme need the Member
    State's explicit assent to full dissemination; without it, a group of schemes must comply
    with the national dissemination rules (`nationalRules`). -/
def updatedRepublication (assent : Bool) (level : SchemeLevel) (nationalRules : Bool) : Bool :=
  match level with
  | .single => assent
  | .group => assent || nationalRules

/-- Annex 3 points 1.1.2 and 2.2, literal reading: for a Member State without assent, data by
    scheme or by groups complying with national rules; with assent, full dissemination. -/
def literalRepublication (assent : Bool) (level : SchemeLevel) (nationalRules : Bool) : Bool :=
  match level with
  | .single => true
  | .group => assent || nationalRules

/-- Annex 3 points 1.1.2 and 2.2: the two readings differ only on data by single scheme for a
    Member State that has not assented. -/
theorem readings_differ (assent : Bool) (level : SchemeLevel) (n : Bool) :
    updatedRepublication assent level n ≠ literalRepublication assent level n ↔
      level = .single ∧ assent = false := by
  cases assent <;> cases level <;> cases n <;> decide

/-- Annex 3 points 1.1.2 and 2.2, compared with Regulation 458/2007, Annex I point 1.3 and
    Annex II point 3: with assent, the update allows data by single scheme, which the basic act
    did not; without assent it allows nothing more than the basic act. -/
theorem update_vs_basic (level : SchemeLevel) (n : Bool) :
    (updatedRepublication true .single n = true ∧ basicRepublication .single = false) ∧
    (updatedRepublication false level n = true → basicRepublication level = true) := by
  cases level <;> cases n <;> decide

/-- Annex 3 point 1.1: what a specific user publishes from the core system, by grouping under the
    criteria of Annex 1 point 1.1 (point 1.1.1) or by scheme or group of schemes (point 1.1.2). -/
inductive CorePublication where
  | byCriteria (g : CriteriaGroup)
  | byScheme (level : SchemeLevel) (nationalRules : Bool)
  deriving Repr

/-- Annex 3 point 1.1: point 1.1.1 attaches no condition to groupings by criteria. -/
def CorePublication.permitted (assent : Bool) : CorePublication → Bool
  | .byCriteria _ => true
  | .byScheme level n => updatedRepublication assent level n

/-- Annex 3 point 1.1.1: a grouping by criteria is permitted even when, in a given Member State,
    it contains a single scheme, whose data could not be published as such without assent. The
    act leaves such cases to the national dissemination rules only for point 1.1.2. -/
theorem criteria_group_of_one :
    ([⟨.governmentControlled, .compulsory, .nonContributory, .universal, .basic⟩,
      ⟨.governmentControlled, .compulsory, .contributory, .general, .basic⟩].filter
        (CriteriaGroup.contains { scope := some .universal })).length = 1 ∧
      (CorePublication.byCriteria { scope := some .universal }).permitted false = true ∧
      (CorePublication.byScheme .single true).permitted false = false := by
  decide

/-- Annex 3 point 1.2: Eurostat may publish qualitative information by scheme and by detailed
    benefit, with adequate support. -/
inductive QualitativeLevel where
  | scheme | detailedBenefit
  deriving DecidableEq, Repr

/-- Annex 3 point 1.2: whether support is adequate is an input. -/
def qualitativePermitted (_level : QualitativeLevel) (adequateSupport : Bool) : Bool :=
  adequateSupport

/-- Annex 3 point 2.1: the categories an aggregate row of Annex 2 point 2.1 counts (none for a
    means-test row, which is a breakdown, not an aggregate). -/
def rowCategories : PensionRow → List Pension
  | .meansTest _ _ => []
  | row => Pension.all.filter fun c =>
      row.selects ⟨0, 0, some c, .periodicCash, false, ⟨2008, 12, 31⟩, none⟩

/-- Two lists of categories with the same members. -/
def sameCategories (a b : List Pension) : Bool := a.all (· ∈ b) && b.all (· ∈ a)

/-- Annex 3 point 2.1: an aggregate of categories conforms to the classification of Annex 2
    point 2 if it is the set of categories of one of its aggregate rows. This makes concrete the
    input of `PensionPublication.aggregate`. -/
def aggregateConforms (cats : List Pension) : Bool :=
  annexTable.any fun row => !(rowCategories row).isEmpty && sameCategories (rowCategories row) cats

/-- Annex 3 point 2.1: the six aggregates of the table (all categories, the disability function,
    old-age and survivors, the old-age function, survivors, unemployment), in any order. -/
theorem aggregates :
    aggregateConforms Pension.all = true ∧
    aggregateConforms [.reducedCapacity, .disability] = true ∧
    aggregateConforms [.oldAge, .anticipatedOldAge, .partialPension, .survivors] = true ∧
    aggregateConforms [.oldAge, .anticipatedOldAge, .partialPension] = true ∧
    aggregateConforms [.survivors] = true ∧ aggregateConforms [.labourMarket] = true ∧
    aggregateConforms [.disability, .survivors] = false ∧
    aggregateConforms [.anticipatedOldAge, .labourMarket] = false := by
  decide

end EuLaw.Statistics.ESSPROS.Classifications
