import EuLawLean.Health.MedicinePricing
import EuLawLean.Institutions.Population2026

/-!
# Transparency Directive 89/105/EEC: scope, profit controls, lists, communications, committee

Council Directive 89/105/EEC of 21 December 1988 relating to the transparency of measures
regulating the pricing of medicinal products for human use and their inclusion in the scope of
national health insurance systems, ELI http://data.europa.eu/eli/dir/1989/105/oj.

Version used: the original text 31989L0105 (never amended, never consolidated), as in
`MedicinePricing`, whose procedures, decisions, publications and communications this module
reuses. Directive 65/65/EEC (31965L0065) and Directive 2001/83/EC (32001L0083, original text)
were read for the definition referred to in Art. 1(2).

## What is modelled
* Art. 1(1): the national measures governed by the Directive, whatever their form (law,
  regulation or administrative action). Art. 1(2): the definition of "medicinal product" of
  Art. 1(2) of Directive 65/65/EEC, by presentation (presented for treating or preventing disease)
  or by function (administered with a view to a medical diagnosis or to restoring, correcting or
  modifying physiological functions), limited to human beings by the title and Art. 1(1).
  Directive 65/65/EEC was repealed by Art. 128 of Directive 2001/83/EC, whose second paragraph
  reads references to it as references to Directive 2001/83/EC.
* Art. 5: the trigger (a system of direct or indirect controls on profitability), the content of
  the publication (method: return on sales and/or return on capital; range of target profit;
  criteria; maximum retention above target), its communication to the Commission and its update
  once a year or on significant changes; under a profit-control system, Arts. 2 to 4 reach only
  separate price controls on products excluded from the profit scheme, not a price exceptionally
  fixed by the normal operation of that scheme.
* Art. 7: the trigger (power to exclude individual products or categories), the decisions and
  communications that follow from each power, and the six-monthly list of Art. 7(4), compared with
  the yearly list of Art. 6(4).
* Art. 8: the communications are due only if such criteria are used.
* Arts. 2 to 8 and 11(2): the duties of a Member State follow from the measures it operates; a
  Member State operating none of them owes no publication.
* Art. 9: the Commission proposal no later than two years after the Art. 11(1) date, the Council
  decision no later than one year after the submission.
* Art. 10: the Consultative Committee: attached to the Commission, one representative and one
  deputy per Member State, chaired by a Commission representative, own rules of procedure; it
  examines questions on the application of the Directive brought up by the Commission or at the
  request of a Member State.
* Art. 11(1): national measures in force by 31 December 1989 at the latest, Commission informed
  forthwith. Art. 11(2): national texts communicated before that date, amendments forthwith.

## Case law (operative parts read; grounds cited where stated)
* C-424/99 Commission v Austria (27 November 2001). Operative part: failure to comply with the
  second sentence of Art. 6(2) (remedies). Grounds, paras 28 to 32: Art. 6 applies to a list
  whose inclusion normally means that the cost is automatically borne by the scheme, even if
  unlisted products may be covered on individual authorisation, and such an inclusion is a
  measure to control prices. Grounds, paras 42 to 45: an appeal to bodies of experts that only
  issue recommendations is not a remedy within Art. 6(2).
* C-229/00 Commission v Finland (12 June 2003). Operative part: decisions establishing the
  categories of medicinal products subject to a higher rate of cover fall under the "first and
  second subparagraphs of Article 6", which the judgment (para 5, quoting the "first, second and
  third subparagraphs") uses for the numbered paragraphs, so Art. 6(1) and (2). The dismissed
  second complaint concerned reasons for price refusals under Art. 2(2), not proved.

## Assumptions
* Art. 1(2): whether a product meets either limb of the definition is an input. The current
  wording of Art. 1(2) of Directive 2001/83/EC, as amended after 2001, was not read; only the
  two-limb structure common to Directive 65/65/EEC and the original Directive 2001/83/EC is used.
  Reading the reference as one to Art. 1(2) of Directive 2001/83/EC relies on the Annex III
  correlation table, which the plain text flattens.
* C-424/99 (remedies) concerns Art. 6(2); the same words in Arts. 2(2), 3(2), 6(5) and 7(3) are
  read the same way.
* Art. 5: "updated ... when significant changes are made" is read as requiring a publication on
  or after each significant change, with no period of grace (the text gives none), as
  `art5Compliant` does.
* Art. 7: paragraphs (2) to (4) concern individual exclusions and apply where the authorities may
  exclude individual products; paragraph (1) applies where they may exclude categories.
* Arts. 6(4) and 7(4): a list is kept up to date if the first one is published by
  31 December 1990 and each next one within 12 (Art. 6(4)) or 6 (Art. 7(4)) months of the
  previous one (`Date.addMonths`).
* Art. 10(3): a deputy may participate in meetings even when the representative is present (the
  plain text sets no condition).
* Art. 11: "forthwith" has no number of days; it is a Boolean input, together with the order of
  the dates. 31 December 1989 is the date for the twelve Member States of 1988; for later Member
  States the date follows from their Acts of Accession, which were not read.

Not modelled: whether the Commission and the Council acted under Art. 9 (it is spent); the
Committee's rules of procedure (Art. 10(5)) and its working; the dates applicable to Member
States that acceded after 1989; the Annex III correlation table of Directive 2001/83/EC.
-/

namespace EuLaw.Health.MedicinePricingProcedure

open EuLaw.Time EuLaw.Health.MedicinePricing

/-! ## Art. 1: products and measures -/

/-- Art. 1(2) of 89/105 with Art. 1(2) of Directive 65/65/EEC (now Directive 2001/83/EC, by its
    Art. 128): a substance or combination of substances, described by inputs. -/
structure Product where
  /-- First limb: presented for treating or preventing disease. -/
  byPresentation : Bool
  /-- Second limb: may be administered with a view to making a medical diagnosis or to restoring,
      correcting or modifying physiological functions. -/
  byFunction : Bool
  /-- The presentation or administration concerns human beings (title and Art. 1(1)). -/
  human : Bool
  deriving DecidableEq, Repr

/-- Art. 1(2): a medicinal product under either limb of the definition. -/
def isMedicinalProduct (p : Product) : Bool := p.byPresentation || p.byFunction

/-- Art. 1(1): a medicinal product for human use. -/
def forHumanUse (p : Product) : Bool := isMedicinalProduct p && p.human

/-- Art. 1(1): the form of a national measure. -/
inductive Form where
  | law
  | regulation
  | administrativeAction
  deriving DecidableEq, Repr

/-- Art. 1(1): a national measure on a product, in one of the forms of Art. 1(1). -/
structure Measure where
  /-- The form of the measure; Art. 1(1) covers all three. -/
  form : Form
  /-- The product concerned. -/
  product : Product
  /-- It controls prices. -/
  controlsPrices : Bool
  /-- It restricts the range of products covered by the national health insurance system. -/
  restrictsCoverage : Bool
  deriving DecidableEq, Repr

/-- Art. 1(1) and (2): the measure as described in `MedicinePricing`. -/
def Measure.toNational (m : Measure) : NationalMeasure :=
  ⟨forHumanUse m.product, m.controlsPrices, m.restrictsCoverage⟩

/-- Art. 1(1): the Directive governs the measure. -/
def governed (m : Measure) : Bool := inScope m.toNational

/-- Art. 1(1): the form of the measure never matters. -/
theorem governed_form (m : Measure) (f : Form) : governed { m with form := f } = governed m := rfl

/-- Arts. 1(1) and 1(2): a product that is medicinal only for animals is never governed. -/
theorem veterinary_not_governed (m : Measure) (h : m.product.human = false) :
    governed m = false := by
  simp [governed, Measure.toNational, inScope, forHumanUse, h]

/-- Art. 1(2): either limb of the definition is enough; a price control on a product that is a
    medicinal product only by function is governed. -/
theorem function_limb_enough (m : Measure) (hf : m.product.byFunction = true)
    (hh : m.product.human = true) (hc : m.controlsPrices = true) : governed m = true := by
  simp [governed, Measure.toNational, inScope, forHumanUse, isMedicinalProduct, hf, hh, hc]

/-- Art. 6 as read in C-424/99 (grounds, paras 28 to 32) and C-229/00 (operative part): a list
    kept by a national health insurance system. -/
structure ReimbursementList where
  /-- Inclusion normally means that the cost is automatically borne by the scheme. -/
  automaticCover : Bool
  /-- Unlisted products may also be covered, on individual authorisation. -/
  unlistedOnAuthorisation : Bool
  /-- The list sets the categories of products qualifying for a higher rate of cover. -/
  higherRate : Bool
  deriving DecidableEq, Repr

/-- Art. 6 as read in C-424/99 and C-229/00: the list is a positive list within Art. 6. -/
def isPositiveList (l : ReimbursementList) : Bool := l.automaticCover || l.higherRate

/-- Art. 6, C-424/99 para 29: the possibility of covering unlisted products on authorisation does
    not take a list out of Art. 6. -/
theorem positiveList_unlisted (l : ReimbursementList) (b : Bool) :
    isPositiveList { l with unlistedOnAuthorisation := b } = isPositiveList l := rfl

/-- Art. 1(1) with C-424/99 para 31 and C-229/00: inclusion in a positive list controls prices
    and restricts coverage; for a product for human use it is governed by the Directive. -/
def listMeasure (form : Form) (p : Product) (l : ReimbursementList) : Measure :=
  ⟨form, p, l.automaticCover, isPositiveList l⟩

/-- Arts. 1(1) and 6: every positive list is a measure governed by the Directive. -/
theorem positiveList_governed (form : Form) (p : Product) (l : ReimbursementList)
    (hp : forHumanUse p = true) (hl : isPositiveList l = true) :
    governed (listMeasure form p l) = true := by
  simp [governed, listMeasure, Measure.toNational, inScope, hp, hl]

/-! ## Remedies (Arts. 2(2), 3(2), 6(2), 6(5) and 7(3)) -/

/-- Art. 6(2) as read in C-424/99: the body before which a decision can be challenged. -/
inductive RemedyBody where
  /-- A court or tribunal. -/
  | judicial
  /-- A body of experts of the administration that only issues recommendations. -/
  | expertBody
  deriving DecidableEq, Repr

/-- Art. 6(2), C-424/99 paras 42 to 45: only a judicial remedy ensures effective protection. -/
def RemedyBody.effective : RemedyBody → Bool
  | .judicial => true
  | .expertBody => false

/-- Arts. 2(2), 3(2), 6(2), 6(5) and 7(3): where the decision carries the remedies duty, the
    applicant is informed of remedies and time limits and an effective remedy is available. -/
def remediesSatisfied (d : Decision) (informed : Bool) (bodies : List RemedyBody) : Bool :=
  !(duties d).remedies || (informed && bodies.any RemedyBody.effective)

/-- Art. 6(2), C-424/99: informing of an appeal to experts only never satisfies the duty. -/
theorem experts_only_fail (d : Decision) (h : (duties d).remedies = true) (n : Nat) :
    remediesSatisfied d true (List.replicate n .expertBody) = false := by
  simp only [remediesSatisfied, h, Bool.not_true, Bool.false_or, Bool.true_and]
  induction n with
  | zero => rfl
  | succ k ih => simp [List.replicate_succ, RemedyBody.effective, ih]

/-- Arts. 4(2), 6(6) and 7(1): decisions without the remedies duty are unaffected. -/
theorem remedies_not_required (d : Decision) (h : (duties d).remedies = false) (i : Bool)
    (bs : List RemedyBody) : remediesSatisfied d i bs = true := by
  simp [remediesSatisfied, h]

/-! ## Art. 5: profitability controls -/

/-- Art. 5(a): the method used to define profitability. -/
inductive ProfitMethod where
  /-- Return on sales. -/
  | returnOnSales
  /-- Return on capital. -/
  | returnOnCapital
  /-- Both ("and/or"). -/
  | both
  deriving DecidableEq, Repr

/-- Art. 5, first and second paragraphs: one publication of the information. -/
structure ProfitPublication where
  /-- Date of publication in an appropriate publication. -/
  published : Date
  /-- Art. 5(a): the method or methods. -/
  method : Option ProfitMethod
  /-- Art. 5(b): the range of target profit currently permitted, lowest and highest, in basis
      points of the measure chosen under point (a). -/
  targetRange : Option (Nat × Nat)
  /-- Art. 5(c): the criteria for target rates and for retaining profits above target. -/
  criteria : Bool
  /-- Art. 5(d): the maximum percentage retained above target, in basis points. -/
  maxRetention : Option Nat
  /-- The information was communicated to the Commission. -/
  communicated : Bool
  deriving DecidableEq, Repr

/-- Art. 5(a) to (d): the publication gives every point and is communicated to the Commission. -/
def ProfitPublication.complete (p : ProfitPublication) : Bool :=
  p.method.isSome && p.criteria && p.maxRetention.isSome && p.communicated &&
    match p.targetRange with
    | some (lo, hi) => decide (lo ≤ hi)
    | none => false

/-- Art. 5, second paragraph: on `asOf`, the latest complete publication is less than a year old
    and no significant change made on or before `asOf` came after it. -/
def art5UpToDate (pubs : List ProfitPublication) (changes : List Date) (asOf : Date) : Bool :=
  let ds := (pubs.filter fun p => p.complete && decide (p.published ≤ asOf)).map (·.published)
  ds.any fun d =>
    decide (asOf ≤ d.addMonths 12) &&
      changes.all fun c => !decide (c ≤ asOf) || decide (c ≤ d)

/-- Art. 5, first paragraph: the duty arises only where profitability is controlled. -/
def art5Satisfied (profitControl : Bool) (pubs : List ProfitPublication) (changes : List Date)
    (asOf : Date) : Bool :=
  !profitControl || art5UpToDate pubs changes asOf

/-- Art. 5: a Member State without profitability controls owes no publication. -/
theorem art5_no_control (pubs : List ProfitPublication) (cs : List Date) (asOf : Date) :
    art5Satisfied false pubs cs asOf = true := rfl

/-- Art. 5, second paragraph: a significant change after the last publication makes the
    information out of date until a new publication, however recent the last one. -/
theorem art5_change_requires_update (p : ProfitPublication) (c asOf : Date)
    (hc : p.published < c) (ha : c ≤ asOf) : art5UpToDate [p] [c] asOf = false := by
  have h1 : decide (c ≤ p.published) = false := decide_eq_false (Nat.not_le.mpr hc)
  have h2 : decide (c ≤ asOf) = true := decide_eq_true ha
  simp [art5UpToDate, h1, h2]

/-- Art. 5, last paragraph: whether a price measure falls under Arts. 2 to 4, given whether the
    Member State operates a profit control system. -/
def pricingArticlesApply (profitControl : Bool) (s : PriceSetting) : Bool :=
  !profitControl || arts2to4Apply s

/-- Arts. 2(1) and 5: the tacit price entitlement under a profit control system. -/
def tacitPrice (profitControl : Bool) (s : PriceSetting) (hol : List Date) (f : File)
    (communicated : Option Date) (asOf : Date) : SilenceEffect :=
  if pricingArticlesApply profitControl s then silenceEffectOn hol .price f communicated asOf
  else .noTacitEffect

/-- Art. 5, last paragraph, second sentence: a price exceptionally fixed by the normal operation
    of the profit scheme never gives the Art. 2(1) tacit entitlement. -/
theorem profit_scheme_no_tacit (hol : List Date) (f : File) (c : Option Date) (asOf : Date) :
    tacitPrice true .fixedByProfitScheme hol f c asOf = .noTacitEffect := rfl

/-- Art. 5, last paragraph, first sentence: a separate price control of an excluded product
    follows Art. 2(1), tacit marketing included. -/
theorem separate_control_follows_art2 (hol : List Date) (f : File) (asOf : Date)
    (h : deadline hol .price f < asOf.toDays) :
    tacitPrice true .separatePriceControl hol f none asOf = .marketAtProposedPrice :=
  price_tacit hol f asOf h

/-! ## Arts. 2 to 8 and 11(2): duties following from the measures operated -/

/-- Arts. 2 to 8 and 11(2): the measures a Member State operates. -/
structure Regime where
  /-- Art. 2: marketing only after approval of the price. -/
  priceApproval : Bool
  /-- Art. 3: price increases only after prior approval. -/
  increaseApproval : Bool
  /-- Art. 4: a price freeze on all products or on categories. -/
  freeze : Bool
  /-- Art. 5: controls on profitability. -/
  profitControl : Bool
  /-- Art. 6: a positive list (see `isPositiveList`). -/
  positiveList : Bool
  /-- Art. 7: power to exclude individual products. -/
  excludeIndividual : Bool
  /-- Art. 7: power to exclude categories of products. -/
  excludeCategories : Bool
  /-- Art. 8(1): criteria on therapeutic classification used for social security purposes. -/
  therapeuticCriteria : Bool
  /-- Art. 8(2): criteria on prices of transfers within a group of companies. -/
  transferCriteria : Bool
  /-- Art. 11(2): laws, regulations or administrative provisions on pricing, profitability or
      coverage exist. -/
  nationalRules : Bool
  deriving DecidableEq, Repr

/-- Art. 7, opening words: the negative-list rules apply. -/
def Regime.art7Applies (r : Regime) : Bool := r.excludeIndividual || r.excludeCategories

/-- Arts. 6(3), 7(2), 8 and 11(2): the communications due before the Art. 11(1) date. -/
def Regime.communications (r : Regime) : List Communication :=
  (if r.positiveList then [.inclusionCriteria] else []) ++
  (if r.excludeIndividual then [.exclusionCriteria] else []) ++
  (if r.therapeuticCriteria then [.therapeuticClassification] else []) ++
  (if r.transferCriteria then [.transferPricing] else []) ++
  (if r.nationalRules then [.nationalRules] else [])

/-- Arts. 2(3), 3(3), 6(4) and 7(4): the periodic publications due. -/
def Regime.publications (r : Regime) : List Publication :=
  (if r.priceApproval then [.pricesFixed] else []) ++
  (if r.increaseApproval then [.increasesGranted] else []) ++
  (if r.positiveList then [.positiveList] else []) ++
  (if r.excludeIndividual then [.negativeList] else [])

/-- Arts. 6(2), 6(5), 6(6), 7(1) and 7(3): the kinds of decision on coverage the regime can
    produce. -/
def Regime.coverageDecisions (r : Regime) : List Decision :=
  (if r.positiveList then [.nonInclusion, .exclusion, .categoryExclusion] else []) ++
  (if r.excludeCategories then [.negativeCategory] else []) ++
  (if r.excludeIndividual then [.negativeIndividual] else [])

/-- Arts. 6(3), 7(2), 8 and 11(2): every communication due is made in time. -/
def Regime.communicationsInTime (r : Regime) (sent : Communication → Option Date) : Bool :=
  r.communications.all fun c =>
    match sent c with
    | some d => communicatedInTime c d
    | none => false

/-- Art. 8(1): therapeutic classification criteria are due exactly when they are used. -/
theorem art8_therapeutic_iff (r : Regime) :
    Communication.therapeuticClassification ∈ r.communications ↔
      r.therapeuticCriteria = true := by
  cases h1 : r.positiveList <;> cases h2 : r.excludeIndividual <;>
    cases h3 : r.therapeuticCriteria <;> cases h4 : r.transferCriteria <;>
    cases h5 : r.nationalRules <;> simp [Regime.communications, h1, h2, h3, h4, h5]

/-- Art. 8(2): transfer-price criteria are due exactly when they are used. -/
theorem art8_transfer_iff (r : Regime) :
    Communication.transferPricing ∈ r.communications ↔ r.transferCriteria = true := by
  cases h1 : r.positiveList <;> cases h2 : r.excludeIndividual <;>
    cases h3 : r.therapeuticCriteria <;> cases h4 : r.transferCriteria <;>
    cases h5 : r.nationalRules <;> simp [Regime.communications, h1, h2, h3, h4, h5]

/-- Art. 7, opening words: without the power to exclude, no negative-list decision arises. -/
theorem no_power_no_negative (r : Regime) (h : r.art7Applies = false) :
    Decision.negativeCategory ∉ r.coverageDecisions ∧
      Decision.negativeIndividual ∉ r.coverageDecisions := by
  simp only [Regime.art7Applies, Bool.or_eq_false_iff] at h
  obtain ⟨h1, h2⟩ := h
  cases h3 : r.positiveList <;> simp [Regime.coverageDecisions, h1, h2, h3]

/-- Arts. 2(3), 3(3), 6(4) and 7(4): without price approval, increase approval, positive list or
    power to exclude individual products, none of these periodic lists is due (sixth recital: the
    Directive does not affect policies relying on free competition). The Art. 5 publication is
    separate (`art5Satisfied`). -/
theorem free_competition_no_publication (r : Regime) (h2 : r.priceApproval = false)
    (h3 : r.increaseApproval = false) (h6 : r.positiveList = false)
    (h7 : r.excludeIndividual = false) : r.publications = [] := by
  simp [Regime.publications, h2, h3, h6, h7]

/-! ## Arts. 6(4) and 7(4): keeping the lists up to date -/

/-- Arts. 6(4) and 7(4): each next list (in order) within `months` of the previous one, and the
    last one still current on `asOf`. -/
def chainKept (months : Nat) : Date → List Date → Date → Bool
  | prev, [], asOf => decide (asOf ≤ prev.addMonths months)
  | prev, p :: ps, asOf =>
    decide (prev ≤ p) && decide (p ≤ prev.addMonths months) && chainKept months p ps asOf

/-- Arts. 6(4) and 7(4): the first list within one year of the Art. 11(1) date, then updated at
    the interval of the publication. -/
def listKept (pub : Publication) (pubs : List Date) (asOf : Date) : Bool :=
  let due := art11Date.addMonths 12
  match pubs with
  | [] => decide (asOf ≤ due)
  | p :: ps => decide (p ≤ due) && chainKept pub.intervalMonths p ps asOf

/-- Helper for Arts. 6(4) and 7(4): adding more months never gives an earlier date. -/
theorem addMonths_le_addMonths {d : Date} (hd : d.Valid) {m n : Nat} (h : m ≤ n) :
    d.addMonths m ≤ d.addMonths n := by
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hd m) (Date.addMonths_valid hd n)
  have h1 := daysInMonth_le ((d.year * 12 + (d.month - 1) + m) / 12)
    ((d.year * 12 + (d.month - 1) + m) % 12 + 1)
  have h2 := Nat.min_le_right d.day (daysInMonth ((d.year * 12 + (d.month - 1) + m) / 12)
    ((d.year * 12 + (d.month - 1) + m) % 12 + 1))
  simp only [Date.addMonths, Date.key]
  rcases Nat.lt_or_ge m n with hlt | hge
  · omega
  · have e : m = n := by omega
    subst e
    omega

/-- Helper for Arts. 6(4) and 7(4): a schedule kept at a shorter interval is kept at a longer
    one, for existing dates. -/
theorem chainKept_mono {m n : Nat} (h : m ≤ n) (asOf : Date) :
    ∀ (prev : Date) (ps : List Date), prev.Valid → (∀ d ∈ ps, d.Valid) →
      chainKept m prev ps asOf = true → chainKept n prev ps asOf = true := by
  intro prev ps
  induction ps generalizing prev with
  | nil =>
    intro hv _ hk
    simp only [chainKept, decide_eq_true_eq] at hk ⊢
    exact Nat.le_trans hk (addMonths_le_addMonths hv h)
  | cons p ps ih =>
    intro hv hps hk
    simp only [chainKept, Bool.and_eq_true, decide_eq_true_eq] at hk ⊢
    obtain ⟨⟨k1, k2⟩, k3⟩ := hk
    exact ⟨⟨k1, Nat.le_trans k2 (addMonths_le_addMonths hv h)⟩, ih p
      (hps p (List.mem_cons_self ..)) (fun d hd => hps d (List.mem_cons_of_mem _ hd)) k3⟩

/-- Arts. 6(4) and 7(4): a negative list kept every six months would also satisfy the yearly
    rhythm of the positive list; the converse fails (see the tests). -/
theorem negative_kept_positive_kept (pubs : List Date) (asOf : Date)
    (hv : ∀ d ∈ pubs, d.Valid) (h : listKept .negativeList pubs asOf = true) :
    listKept .positiveList pubs asOf = true := by
  cases pubs with
  | nil => exact h
  | cons p ps =>
    simp only [listKept, Bool.and_eq_true] at h ⊢
    exact ⟨h.1, chainKept_mono (by decide) asOf p ps (hv p (List.mem_cons_self ..))
      (fun d hd => hv d (List.mem_cons_of_mem _ hd)) h.2⟩

/-! ## Art. 9: Commission proposal and Council decision -/

/-- Art. 9(1): the Commission proposal is due no later than two years after the Art. 11(1) date
    (31 December 1991). -/
def proposalDue : Date := art11Date.addMonths 24

/-- Art. 9(2): the Council decides no later than one year after the submission. -/
def councilDue (submitted : Date) : Date := submitted.addMonths 12

/-- Art. 9: whether the dates were kept; whether and when the Commission and the Council acted
    is an input (not asserted). -/
def art9Kept (submitted decided : Option Date) : Bool :=
  match submitted with
  | none => false
  | some s =>
    decide (s ≤ proposalDue) &&
      match decided with
      | none => false
      | some d => decide (s ≤ d) && decide (d ≤ councilDue s)

/-- Art. 9: if the proposal was submitted in time, the Council decision is due no later than
    31 December 1992. -/
theorem council_due_by_1992 (s : Date) (hs : s.Valid) (h : s ≤ proposalDue) :
    councilDue s ≤ ⟨1992, 12, 31⟩ := by
  have := Date.addMonths_mono hs (by decide : proposalDue.Valid) h 12
  exact this

/-! ## Art. 10: the Consultative Committee -/

open EuLaw.Institutions (MemberState allStates)

/-- Art. 10(3) and (4): a seat in the Committee. -/
inductive Seat where
  /-- The representative of a Member State. -/
  | representative (s : MemberState)
  /-- The deputy of that representative. -/
  | deputy (s : MemberState)
  /-- The representative of the Commission, who chairs. -/
  | commission
  deriving DecidableEq, Repr

/-- Art. 10(1), (3) to (5): the Committee as set up. -/
structure Committee where
  /-- Art. 10(1): attached to the Commission. -/
  attachedToCommission : Bool
  /-- Art. 10(3): the Member States whose representative sits, one entry per representative. -/
  representatives : List MemberState
  /-- Art. 10(3): the Member States whose deputy is appointed, one entry per deputy. -/
  deputies : List MemberState
  /-- Art. 10(4): the chair. -/
  chair : Seat
  /-- Art. 10(5): the rules of procedure were adopted by the Committee itself. -/
  ownRules : Bool
  deriving DecidableEq, Repr

/-- Art. 10(1), (3) to (5): the Committee is composed as the Directive requires, for the Member
    States `states`. -/
def Committee.valid (states : List MemberState) (c : Committee) : Bool :=
  c.attachedToCommission && c.ownRules && c.chair == .commission &&
    states.all (fun s => c.representatives.count s == 1 && c.deputies.count s == 1) &&
    c.representatives.all (states.contains ·) && c.deputies.all (states.contains ·)

/-- Art. 10(3): a seat entitled to take part in meetings; a deputy may participate
    (assumption: also when the representative is present). -/
def Committee.mayParticipate (c : Committee) : Seat → Bool
  | .representative s => c.representatives.contains s
  | .deputy s => c.deputies.contains s
  | .commission => true

/-- Art. 10(3): in a validly composed Committee every Member State has its representative. -/
theorem valid_every_state (states : List MemberState) (c : Committee)
    (h : c.valid states = true) (s : MemberState) (hs : s ∈ states) :
    c.mayParticipate (.representative s) = true := by
  simp only [Committee.valid, Bool.and_eq_true, List.all_eq_true, beq_iff_eq] at h
  have hc := (h.1.1.2 s hs).1
  have : s ∈ c.representatives := List.count_pos_iff.mp (by omega)
  simp [Committee.mayParticipate, this]

/-- Art. 10(4): a Member State representative never chairs a validly composed Committee. -/
theorem valid_chair (states : List MemberState) (c : Committee) (h : c.valid states = true)
    (s : MemberState) : c.chair ≠ .representative s := by
  simp only [Committee.valid, Bool.and_eq_true, beq_iff_eq] at h
  rw [h.1.1.1.2]
  simp

/-- Art. 10(2): who raises a question. -/
inductive Origin where
  /-- The Commission. -/
  | commission
  /-- A Member State, by request. -/
  | memberState (s : MemberState)
  /-- An undertaking or any other person. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 10(2): the Committee examines a question on the application of the Directive brought up
    by the Commission or at the request of a Member State. -/
def examinable (o : Origin) (onApplication : Bool) : Bool :=
  onApplication && match o with
    | .commission | .memberState _ => true
    | .other => false

/-- Art. 10(2): a holder of a marketing authorisation cannot itself refer a question. -/
theorem undertaking_cannot_refer (b : Bool) : examinable .other b = false := by
  cases b <;> rfl

/-! ## Art. 11: transposition and communication -/

/-- Art. 11: what a Member State did. -/
structure Transposition where
  /-- Art. 11(1): date the national measures were brought into force. -/
  inForce : Option Date
  /-- Art. 11(1): date the Commission was informed. -/
  informed : Option Date
  /-- Art. 11(1): that information was given forthwith (input). -/
  informedForthwith : Bool
  /-- Art. 11(2), first sentence: date the national texts were communicated. -/
  textsSent : Option Date
  /-- Art. 11(2), second sentence: every amendment was communicated forthwith (input). -/
  amendmentsForthwith : Bool
  deriving DecidableEq, Repr

/-- Art. 11(1): in force by 31 December 1989 at the latest (inclusive), Commission informed
    forthwith, not before the measures exist. -/
def art11_1Kept (t : Transposition) : Bool :=
  match t.inForce, t.informed with
  | some f, some i => decide (f ≤ art11Date) && decide (f ≤ i) && t.informedForthwith
  | _, _ => false

/-- Art. 11(2): national texts communicated before 31 December 1989 (strictly), amendments
    forthwith. -/
def art11_2Kept (t : Transposition) : Bool :=
  t.amendmentsForthwith &&
    match t.textsSent with
    | some d => communicatedInTime .nationalRules d
    | none => false

/-- Art. 11: "by 31 December 1989 at the latest" includes that day, "before the date" does not:
    measures in force and texts sent on 31 December 1989 keep Art. 11(1) but not Art. 11(2). -/
theorem last_day_contrast :
    art11_1Kept ⟨some ⟨1989, 12, 31⟩, some ⟨1989, 12, 31⟩, true, some ⟨1989, 12, 31⟩, true⟩ =
        true ∧
      art11_2Kept ⟨some ⟨1989, 12, 31⟩, some ⟨1989, 12, 31⟩, true, some ⟨1989, 12, 31⟩, true⟩ =
        false := by
  decide

end EuLaw.Health.MedicinePricingProcedure
