import EuLawLean.Time.Reg1182_71
import EuLawLean.Chemicals.Registration

/-!
# Regulation (EC) No 1907/2006 (REACH): SVHCs and substances in articles, Arts. 7, 33, 57, 59

Source: consolidated version 02006R1907-20260622 (see `EuLaw.Chemicals.REACH.Registration`).
Arts. 7, 33 and 59(1) are unchanged since 2006; Art. 57(a) to (c) were replaced by M3
(Regulation (EC) No 1272/2008, CLP) to refer to CLP hazard classes and categories.

* Art. 57: substances that may be included in Annex XIV: (a) carcinogenic, (b) germ cell
  mutagenic, (c) toxic for reproduction, category 1A or 1B under CLP; (d) PBT and (e) vPvB under
  Annex XIII; (f) substances of equivalent level of concern (such as endocrine disruptors),
  identified case by case under Art. 59.
* Art. 59(1): substances meeting the Art. 57 criteria are identified and placed on the
  candidate list. Only candidate list substances trigger Arts. 7(2) and 33. The list had
  253 entries after the update of 4 February 2026 (ECHA, reported by SGS and TUV SUD); it is an
  input here.
* Art. 7(1): a producer or importer of articles registers a substance in them if it is present
  in quantities totalling over one tonne per producer or importer per year in the articles from
  which its release is intended under normal or reasonably foreseeable conditions of use.
  The whole content of the substance in each such article is counted. See ECHA's guidance,
  section 4.2, <https://echa.europa.eu/documents/10162/2324906/nutshell_guidance_articles2_en.pdf/1e13dcce-b46b-43cb-904e-6c4675613e9d>.
* Art. 7(2): a producer or importer of articles notifies ECHA of a candidate list substance if
  it is present in those articles in quantities totalling over one tonne per producer or importer
  per year, and above a concentration of 0,1 % w/w. Art. 7(3): not if exposure to humans and
  the environment can be excluded during normal or reasonably foreseeable use including
  disposal; then the producer or importer must supply appropriate instructions to the recipient.
  Art. 7(6): not for substances already registered for that use. Art. 7(7): notification
  applies from 1 June 2011, six months after identification under Art. 59(1).
* Art. 33(1): any supplier of an article containing a candidate list substance above 0,1 % w/w
  provides the recipient with sufficient information to allow safe use, as a minimum the name of
  the substance. Art. 33(2): the same on request by a consumer, free of charge, within 45 days of
  receipt of the request.

## "Once an article, always an article": Case C-106/14 (FCD and FMB), 10 September 2015

ECLI:EU:C:2015:576. The Court held that Art. 7(2) and Art. 33 apply to each article
incorporated as a component of a complex product: the 0,1 % threshold is assessed per component
article, not on the mass of the whole product (the earlier ECHA guidance had assessed it on the
whole article as produced or imported). ECHA's Guidance on requirements for substances in
articles (version 4.0, June 2017) follows the judgment. The model takes a complex product as the
list of its component articles. The theorem `perComponent_covers_whole` shows that the
per-component reading catches every case the whole-product reading catches (a weighted average
above 0,1 % needs a component above 0,1 %), and the tests show a product caught only per
component. For Art. 7, each annual line is for an article the actor actually produced
or imported. An EU producer who assembles a complex product does not notify again for
constituent articles purchased from another EU producer; the importer of that complex product
imports its constituent articles. This does not remove a supplier's separate Art. 33 duties
(C-106/14, paras. 55-66 and 74-82, <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62014CJ0106>).

## Units and rounding

Masses are natural numbers of milligrams. "Above 0,1 % w/w" is `1000 * svhc > mass`, exact.
Annual Art. 7 quantities are in milligrams; one tonne is exactly 1 000 000 000 mg. For Art. 7(2), the
tonnage counts the substance in the articles where it is above 0,1 % (ECHA Guidance on
requirements for substances in articles, version 4.0): an assumption.

## Assumptions

* Hazard classifications, Annex XIII PBT and vPvB status, equivalent concern, candidate list
  membership and its date are inputs.
* The 45 days of Art. 33(2) are counted under Regulation 1182/71 (`EuLaw.Time.Reg1182_71`),
  with the holidays of the Member State concerned as a parameter.
* Art. 7(7): ECHA treats the six months as a time limit for notification. Reg. 1182/71
  supplies its working-day adjustment, with the holiday calendar for the filing action
  as input. The first fixed date was 1 June 2011. See
  <https://eur-lex.europa.eu/eli/reg/2006/1907/2026-06-22/eng>.

Not modelled: the SCIP database notification under Art. 9(1)(i) of Directive 2008/98/EC (waste
framework), the content of the notification (Art. 7(4)), Art. 7(5) ECHA decisions.
-/

namespace EuLaw.Chemicals.REACH.Articles

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 57 criteria -/

/-- CLP categories for the CMR hazard classes. -/
inductive CmrCategory where
  | cat1A | cat1B | cat2
  deriving DecidableEq, Repr

/-- Hazard profile of a substance (inputs). -/
structure Hazards where
  carcinogenic : Option CmrCategory := none
  mutagenic : Option CmrCategory := none
  reprotoxic : Option CmrCategory := none
  /-- Annex XIII. -/
  pbt : Bool := false
  /-- Annex XIII. -/
  vpvb : Bool := false
  /-- Art. 57(f): equivalent level of concern, identified case by case (e.g. endocrine
      disruptors). -/
  equivalentConcern : Bool := false
  deriving Repr

/-- Category 1A or 1B. -/
def isCat1 : Option CmrCategory → Bool
  | some .cat1A | some .cat1B => true
  | _ => false

/-- The Art. 57 criteria met, by point. -/
inductive Art57Point where
  | a | b | c | d | e | f
  deriving DecidableEq, Repr

/-- The points of Art. 57 met by a substance. -/
def art57Points (h : Hazards) : List Art57Point :=
  (if isCat1 h.carcinogenic then [.a] else []) ++
  (if isCat1 h.mutagenic then [.b] else []) ++
  (if isCat1 h.reprotoxic then [.c] else []) ++
  (if h.pbt then [.d] else []) ++
  (if h.vpvb then [.e] else []) ++
  (if h.equivalentConcern then [.f] else [])

/-- Art. 57: the substance is a substance of very high concern (SVHC). -/
def meetsArt57 (h : Hazards) : Bool := !(art57Points h).isEmpty

/-! ## Articles and concentrations -/

/-- An article (or a component article of a complex product), masses in milligrams. -/
structure Article where
  name : String := ""
  massMg : Nat
  /-- Mass of the candidate list substance considered. -/
  svhcMg : Nat
  deriving Repr

/-- "Above 0,1 % weight by weight": `svhc / mass > 1/1000`. -/
def above01 (a : Article) : Bool := 1000 * a.svhcMg > a.massMg

/-- A complex product as the list of its component articles. -/
abbrev ComplexProduct := List Article

/-- Total mass. -/
def totalMass (p : ComplexProduct) : Nat := (p.map (·.massMg)).sum
/-- Total SVHC mass. -/
def totalSvhc (p : ComplexProduct) : Nat := (p.map (·.svhcMg)).sum

/-- The pre-2015 reading: the threshold on the whole product. -/
def wholeProductAbove01 (p : ComplexProduct) : Bool := 1000 * totalSvhc p > totalMass p

/-- C-106/14: the threshold on each component article; the components caught. -/
def componentsAbove01 (p : ComplexProduct) : List Article := p.filter above01

/-! ## Art. 33 -/

/-- Art. 33(1): the supplier must inform the recipient (with at least the substance name) about
    this component article. -/
def art33Duty (candidate : Bool) (a : Article) : Bool := candidate && above01 a

/-- Art. 33(1) for a complex product after C-106/14: there is a duty for at least one
    component. -/
def art33DutyProduct (candidate : Bool) (p : ComplexProduct) : Bool :=
  p.any (art33Duty candidate)

/-- Art. 33(2): the day (number) at whose end the answer to a consumer request received on
    `receipt` is due: 45 days, Reg. 1182/71. -/
def consumerAnswerDue (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.days 45)

/-! ## Art. 7 -/

/-- Art. 7(1)-(2). One kind of article of one producer/importer in one year, for the same
    substance throughout the portfolio. Quantities in bought-in EU components are not attributed
    again to the EU assembler. The full substance mass in each unit is in `article.svhcMg`. -/
structure ArticleLine where
  article : Article
  units : Nat
  /-- Art. 7(1)(b): release of this substance from this kind of article is intended under
      normal or reasonably foreseeable use. Not needed for Art. 7(2) or Art. 33. -/
  intendedRelease : Bool := false
  deriving Repr

/-- Art. 7(1): the yearly quantity (mg) of the substance in all the articles. -/
def substanceMgAll (ls : List ArticleLine) : Nat :=
  (ls.map (fun l => l.units * l.article.svhcMg)).sum

/-- Art. 7(2) (ECHA guidance): the yearly quantity (mg) in the articles where it is above
    0,1 %. -/
def substanceMgAbove01 (ls : List ArticleLine) : Nat :=
  ((ls.filter (fun l => above01 l.article)).map (fun l => l.units * l.article.svhcMg)).sum

/-- "Over one tonne": strictly more than 10^9 mg. -/
def overOneTonne (mg : Nat) : Bool := mg > 1000 * 1000 * 1000

/-- Art. 7(1), (6). The threshold sums the full substance content only of article lines
    with intended release. The input covers one actor, substance and year. Where registration
    already exists for a use, omit those exempt uses before aggregation, or set
    `alreadyRegisteredForUse` when this applies to the whole assessment. -/
def art7_1Registration (alreadyRegisteredForUse : Bool) (ls : List ArticleLine) : Bool :=
  !alreadyRegisteredForUse && overOneTonne (substanceMgAll (ls.filter (·.intendedRelease)))

/-- Art. 7(2), (6). The preconditions shared by notification and by the Art. 7(3) route.
    Findings on registration and exposure refer to the specific uses being assessed. -/
def notificationThresholdsMet (candidate alreadyRegisteredForUse : Bool) (ls : List ArticleLine) :
    Bool :=
  candidate && !alreadyRegisteredForUse &&
    ls.any (fun l => above01 l.article) && overOneTonne (substanceMgAbove01 ls)

/-- Art. 7(2)-(3), (6). Where exposure can be excluded during normal or reasonably foreseeable
    conditions, including disposal, the recipient instructions replace notification to ECHA. -/
def art7_2Notification (candidate exposureExcluded alreadyRegisteredForUse : Bool)
    (ls : List ArticleLine) : Bool :=
  notificationThresholdsMet candidate alreadyRegisteredForUse ls && !exposureExcluded

/-- Art. 7(3). A producer/importer relying on the exposure exclusion must supply appropriate
    instructions to the recipient. This procedural duty is distinct from Art. 33. -/
def art7_3Instructions (candidate exposureExcluded alreadyRegisteredForUse : Bool)
    (ls : List ArticleLine) : Bool :=
  notificationThresholdsMet candidate alreadyRegisteredForUse ls && exposureExcluded

/-- Art. 7(7). First application of the notification and linked provisions. -/
def firstNotificationDate : Date := ⟨2011, 6, 1⟩

/-- Art. 7(7). Early Candidate List entries could not fall due before 1 June 2011.
    This is the listing-based date for an actor already meeting the material criteria.
    An actor who first meets the thresholds later has no retroactive duty. Later six-month
    periods use Reg. 1182/71, Art. 3(2)(c), (4)-(5), with the holidays
    applicable at the place of filing. Input inclusion dates are valid calendar dates. -/
def notificationDue (inclusion : Date) (hol : List Date := []) : Date :=
  if inclusion.addMonths 6 ≤ firstNotificationDate then firstNotificationDate
  else periodEndDate hol inclusion (.months 6)

/-- Art. 7(1). Adding a kind of article without intended release cannot turn on
    registration for the portfolio. -/
theorem no_release_does_not_change_registration (r : Bool) (l : ArticleLine) (ls : List ArticleLine)
    (h : l.intendedRelease = false) :
    art7_1Registration r (l :: ls) = art7_1Registration r ls := by
  simp [art7_1Registration, h]

/-- Art. 7(3). When the conditions of Art. 7(2) would otherwise require notification,
    excluding exposure transfers the obligation to supplying instructions to the recipient. -/
theorem exclusion_requires_instructions {c r : Bool} {ls : List ArticleLine}
    (h : art7_2Notification c false r ls = true) :
    art7_2Notification c true r ls = false ∧ art7_3Instructions c true r ls = true := by
  simpa [art7_2Notification, art7_3Instructions] using h

/-! ## Theorems -/

/-- Art. 57: CMR category 2 alone does not make a substance an SVHC. -/
theorem cat2_not_svhc :
    meetsArt57 { carcinogenic := some .cat2, mutagenic := some .cat2,
                 reprotoxic := some .cat2 } = false := by decide

/-- Art. 57(a): a category 1A or 1B carcinogen meets the criteria. -/
theorem carc1B_svhc (h : Hazards) (hc : h.carcinogenic = some .cat1B) : meetsArt57 h = true := by
  simp [meetsArt57, art57Points, hc, isCat1]

/-- Helper: a sum of weighted averages. If no component is above 0,1 %, the whole product is
    not above 0,1 % either. -/
theorem whole_le_of_components (p : ComplexProduct) (h : ∀ a ∈ p, above01 a = false) :
    1000 * totalSvhc p ≤ totalMass p := by
  induction p with
  | nil => simp [totalSvhc, totalMass]
  | cons a t ih =>
    have ha := h a (by simp)
    have ht := ih (fun b hb => h b (by simp [hb]))
    simp only [above01, decide_eq_false_iff_not, Nat.not_lt] at ha
    simp only [totalSvhc, totalMass, List.map_cons, List.sum_cons] at ht ⊢
    rw [Nat.mul_add]
    omega

/-- C-106/14: the per-component reading catches every product that the whole-product reading
    catches: if the SVHC is above 0,1 % of the whole product, some component article is above
    0,1 %, so the duty of Art. 33(1) arises under the Court's reading. -/
theorem perComponent_covers_whole (p : ComplexProduct) (h : wholeProductAbove01 p = true) :
    ∃ a ∈ p, above01 a = true := by
  apply Classical.byContradiction
  intro hn
  have hall : ∀ a ∈ p, above01 a = false := by
    intro a ha
    cases hx : above01 a
    · rfl
    · exact absurd ⟨a, ha, hx⟩ hn
  have := whole_le_of_components p hall
  simp only [wholeProductAbove01, decide_eq_true_eq] at h
  omega

/-- The same in terms of the Art. 33(1) duties. -/
theorem art33_perComponent_stricter (p : ComplexProduct)
    (h : (true && wholeProductAbove01 p) = true) : art33DutyProduct true p = true := by
  obtain ⟨a, ha, hab⟩ := perComponent_covers_whole p (by simpa using h)
  simp only [art33DutyProduct, List.any_eq_true]
  exact ⟨a, ha, by simp [art33Duty, hab]⟩

/-- Art. 33 duties arise only for candidate list substances. -/
theorem art33_needs_candidate (p : ComplexProduct) : art33DutyProduct false p = false := by
  simp [art33DutyProduct, art33Duty]

/-- Art. 7(2) implies Art. 33(1): a notifying producer or importer also has the information
    duty for at least one of its articles. -/
theorem art7_2_implies_art33 {c e r : Bool} {ls : List ArticleLine}
    (h : art7_2Notification c e r ls = true) :
    ∃ l ∈ ls, art33Duty c l.article = true := by
  simp only [art7_2Notification, notificationThresholdsMet, Bool.and_eq_true, List.any_eq_true] at h
  obtain ⟨⟨⟨⟨hc, -⟩, ⟨l, hl, hab⟩⟩, -⟩, -⟩ := h
  exact ⟨l, hl, by simp [art33Duty, hc, hab]⟩

/-- Art. 7(2). Tonnage counted for notification never exceeds the substance mass across
    all the articles before filtering. The Art. 7(1) release condition is independent. -/
theorem substanceMgAbove01_le (ls : List ArticleLine) :
    substanceMgAbove01 ls ≤ substanceMgAll ls := by
  induction ls with
  | nil => simp [substanceMgAbove01, substanceMgAll]
  | cons l t ih =>
    simp only [substanceMgAbove01, substanceMgAll, List.filter_cons, List.map_cons,
      List.sum_cons] at ih ⊢
    split
    · simp only [List.map_cons, List.sum_cons]; omega
    · omega

/-- Art. 33(2): the answer is due at the earliest 45 days after receipt. -/
theorem consumerAnswerDue_ge (hol : List Date) (r : Date) :
    r.toDays + 45 ≤ consumerAnswerDue hol r := by
  exact days_le_periodEnd hol r 45

end EuLaw.Chemicals.REACH.Articles
