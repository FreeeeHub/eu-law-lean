/-!
# General Rules for the Interpretation of the Combined Nomenclature (GIR 1 to 6)

Source: Annex I to Council Regulation (EEC) No 2658/87, Part One, Section I.A, as set out in
Commission Implementing Regulation (EU) 2026/2163 (CN 2027, applying from 1 January 2027), text
retrieved from CELLAR on 10 December 2026; unchanged from CN 2026 (Regulation 2025/1926). The
rules reproduce the General Rules of the Harmonized System.

* GIR 1: titles are for ease of reference only; classification is determined by the terms of the
  headings and any relative section or chapter notes, and, provided they do not otherwise
  require, by the following rules.
* GIR 2(a): a reference to an article includes it incomplete or unfinished, provided that, as
  presented, it has the essential character of the complete article; and complete, presented
  unassembled or disassembled.
* GIR 2(b): a reference to a material includes mixtures or combinations of it with other
  materials; goods of more than one material are classified under rule 3.
* GIR 3: goods prima facie classifiable under two or more headings:
  (a) the heading with the most specific description is preferred; but headings each referring
  to part only of the materials of mixed or composite goods, or of the items of a retail set, are
  equally specific; (b) mixtures, composite goods and retail sets not classifiable by 3(a) are
  classified by the material or component giving them their essential character, in so far as
  this criterion is applicable; (c) otherwise, the heading which occurs last in numerical order
  among those which equally merit consideration.
* GIR 4: goods not classifiable by the above rules go under the heading of the goods to which
  they are most akin.
* GIR 5: cases and containers (a) and packing (b) presented with goods (not modelled).
* GIR 6: classification in the subheadings of a heading follows the terms of the subheadings and
  subheading notes and, mutatis mutandis, the above rules, only subheadings at the same level
  being comparable.

## Simplified model

GIR 1 and 2 are folded into the predicate `Heading.covers` (the terms of a heading and its
notes, read with GIR 2): the candidates are the headings that cover the goods. GIR 2(a) is
provided as `Goods.presentedAs`. GIR 3(a) compares a natural number `specificity` given for each
heading; a heading that names one material or component of composite goods (`material`) refers
to part only of the goods and gets specificity 0, so that such headings are equally specific.
GIR 3(b) keeps the headings whose material is the essential component, when the goods are
composite and that component is known (`essential`, an input: whether a component gives the
essential character is a question of fact, decided by its nature, bulk, quantity, weight, value
or role). GIR 3(c) takes the largest heading number. GIR 4 returns the input `akin`. GIR 6 is
`descend`: the same procedure among the subheadings that share a parent, level by level.

Main results: `classify_perm` (the result does not depend on the order in which headings are
listed: classification is a function of the goods and the set of headings, thanks to GIR 3(c)),
`classify_mem` (the result is a heading that covers the goods), `classify_single` (GIR 1 takes
precedence: a single candidate is the answer), `classify_most_specific` (GIR 3(a)) and
`classify_last` (GIR 3(c)).
-/

namespace EuLaw.Customs.GIR

/-- Goods presented for classification, with the facts the rules need. -/
structure Goods where
  /-- Description. -/
  description : String
  /-- Properties named in heading terms (for example "car", "motor", "wine"). -/
  tags : List String := []
  /-- GIR 2(a): the article the goods are (complete or not, assembled or not). -/
  article : Option String := none
  /-- GIR 2(a): the article is complete or finished (unassembled or disassembled included). -/
  complete : Bool := true
  /-- GIR 2(a): if incomplete, it has the essential character of the complete article. -/
  essentialOfComplete : Bool := false
  /-- GIR 2(b), 3: materials, components or items of a set (two or more: mixed, composite or
      set). -/
  components : List String := []
  /-- GIR 3(b): the component giving the essential character, if the criterion applies. -/
  essential : Option String := none
  /-- GIR 4: the heading of the goods to which these goods are most akin. -/
  akin : Nat := 0
  /-- Cylinder capacity in cm3 (used by subheading terms of headings 8703 and 8711). -/
  cc : Nat := 0
  /-- Actual alcoholic strength by volume, in tenths of % vol. -/
  alcohol : Nat := 0

/-- GIR 2(a): the article the goods are to be classified as, if any. -/
def Goods.presentedAs (g : Goods) : Option String :=
  if g.complete || g.essentialOfComplete then g.article else none

/-- Mixtures, composite goods and retail sets: two or more materials or components. -/
def Goods.composite (g : Goods) : Bool := g.components.length ≥ 2

/-- A heading or subheading of the nomenclature. -/
structure Heading where
  /-- Heading or subheading code (also used as GIR 3(c) numerical order). -/
  code : Nat
  /-- GIR 1, 2: the terms of the heading and the relative notes cover the goods. -/
  covers : Goods → Bool
  /-- GIR 3(a): the higher, the more specific the description. -/
  specificity : Nat := 0
  /-- GIR 3(a), (b): the single material or component that the heading refers to, if any. -/
  material : Option String := none
  /-- GIR 6: code of the heading or subheading under which this line is (0 for headings). -/
  parent : Nat := 0

/-- GIR 3(a), second sentence: the heading refers to part only of composite goods. -/
def Heading.partOnly (g : Goods) (h : Heading) : Bool :=
  g.composite && match h.material with
    | some m => g.components.contains m
    | none => false

/-- GIR 3(a): effective specificity; headings referring to part only are equally specific. -/
def effSpec (g : Goods) (h : Heading) : Nat := if h.partOnly g then 0 else h.specificity

/-- The largest value of `f` over a list (0 for the empty list). -/
def maxBy (f : Heading → Nat) : List Heading → Nat
  | [] => 0
  | h :: t => max (f h) (maxBy f t)

/-- GIR 1, 2: the headings under which the goods are prima facie classifiable. -/
def candidates (hs : List Heading) (g : Goods) : List Heading := hs.filter (·.covers g)

/-- GIR 3(a): the most specific candidates. -/
def gir3a (g : Goods) (l : List Heading) : List Heading :=
  l.filter fun h => effSpec g h == maxBy (effSpec g) l

/-- GIR 3(b): for composite goods with a known essential component, the headings referring to
    that component, if any. -/
def gir3b (g : Goods) (l : List Heading) : List Heading :=
  match g.essential with
  | some e =>
      if g.composite && l.any (·.material == some e) then l.filter (·.material == some e) else l
  | none => l

/-- GIR 3(c): the heading occurring last in numerical order. -/
def gir3c (l : List Heading) : Nat := maxBy (·.code) l

/-- GIR 1 to 4: the heading code of the goods. -/
def classify (hs : List Heading) (g : Goods) : Nat :=
  let c := candidates hs g
  if c.length = 0 then g.akin else gir3c (gir3b g (gir3a g c))

/-- GIR 6: from a heading or subheading `cur`, descend among the subheadings of the same level
    (same parent), applying rules 1 to 3 at each level; stops at a line without subdivisions or
    if no subheading covers the goods. `fuel` bounds the depth. -/
def descend (lines : List Heading) (g : Goods) : Nat → Nat → Nat
  | 0, cur => cur
  | fuel + 1, cur =>
      let c := candidates (lines.filter (·.parent == cur)) g
      if c.length = 0 then cur else descend lines g fuel (gir3c (gir3b g (gir3a g c)))

/-- GIR 1 to 6: heading, then subdivisions level by level. In an acyclic nomenclature with
    unique node identifiers a path uses at most the number of supplied lines. Unnumbered
    groups count as levels (e.g. the eight dashes of CN 2204 21 11 in the 2026 and 2027
    schedules). -/
def classifyFull (headings lines : List Heading) (g : Goods) : Nat :=
  descend lines g lines.length (classify headings g)

/-! ## Lemmas on `maxBy` -/

theorem le_maxBy (f : Heading → Nat) {l : List Heading} {h : Heading} (hm : h ∈ l) :
    f h ≤ maxBy f l := by
  induction l with
  | nil => cases hm
  | cons x t ih =>
    simp only [maxBy]
    cases hm with
    | head => exact Nat.le_max_left _ _
    | tail _ hm => exact Nat.le_trans (ih hm) (Nat.le_max_right _ _)

theorem maxBy_mem (f : Heading → Nat) {l : List Heading} (hl : l ≠ []) :
    ∃ h ∈ l, f h = maxBy f l := by
  induction l with
  | nil => exact absurd rfl hl
  | cons x t ih =>
    simp only [maxBy]
    by_cases ht : t = []
    · subst ht; exact ⟨x, List.mem_cons_self, by simp [maxBy]⟩
    · obtain ⟨y, hy, hfy⟩ := ih ht
      by_cases hle : f x ≥ maxBy f t
      · exact ⟨x, List.mem_cons_self, by omega⟩
      · exact ⟨y, List.mem_cons_of_mem _ hy, by omega⟩

theorem maxBy_perm (f : Heading → Nat) {l₁ l₂ : List Heading} (p : l₁.Perm l₂) :
    maxBy f l₁ = maxBy f l₂ := by
  induction p with
  | nil => rfl
  | cons x _ ih => simp only [maxBy, ih]
  | swap x y l => simp only [maxBy]; omega
  | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂

theorem maxBy_const (f : Heading → Nat) {l : List Heading} {k : Nat} (hl : l ≠ [])
    (h : ∀ x ∈ l, f x = k) : maxBy f l = k := by
  obtain ⟨y, hy, hfy⟩ := maxBy_mem f hl
  rw [← hfy, h y hy]

theorem any_perm (p : Heading → Bool) {l₁ l₂ : List Heading} (q : l₁.Perm l₂) :
    l₁.any p = l₂.any p := by
  apply Bool.eq_iff_iff.mpr
  simp only [List.any_eq_true]
  constructor
  · rintro ⟨x, hx, hp⟩; exact ⟨x, q.mem_iff.mp hx, hp⟩
  · rintro ⟨x, hx, hp⟩; exact ⟨x, q.mem_iff.mpr hx, hp⟩

theorem gir3a_perm (g : Goods) {l₁ l₂ : List Heading} (p : l₁.Perm l₂) :
    (gir3a g l₁).Perm (gir3a g l₂) := by
  unfold gir3a; rw [maxBy_perm _ p]; exact p.filter _

theorem gir3b_perm (g : Goods) {l₁ l₂ : List Heading} (p : l₁.Perm l₂) :
    (gir3b g l₁).Perm (gir3b g l₂) := by
  unfold gir3b
  cases g.essential with
  | none => exact p
  | some e =>
    simp only
    rw [any_perm _ p]
    split
    · exact p.filter _
    · exact p

theorem gir3a_sub (g : Goods) (l : List Heading) : ∀ x ∈ gir3a g l, x ∈ l := by
  intro x hx; unfold gir3a at hx; exact (List.mem_filter.mp hx).1

theorem gir3b_sub (g : Goods) (l : List Heading) : ∀ x ∈ gir3b g l, x ∈ l := by
  intro x hx; unfold gir3b at hx
  cases he : g.essential with
  | none => rw [he] at hx; exact hx
  | some e =>
    rw [he] at hx; simp only at hx
    split at hx
    · exact (List.mem_filter.mp hx).1
    · exact hx

theorem gir3a_ne_nil (g : Goods) {l : List Heading} (hl : l ≠ []) : gir3a g l ≠ [] := by
  obtain ⟨y, hy, hfy⟩ := maxBy_mem (effSpec g) hl
  intro h
  have : y ∈ gir3a g l := by
    unfold gir3a; exact List.mem_filter.mpr ⟨hy, by simp [hfy]⟩
  rw [h] at this; cases this

theorem gir3b_ne_nil (g : Goods) {l : List Heading} (hl : l ≠ []) : gir3b g l ≠ [] := by
  unfold gir3b
  cases g.essential with
  | none => exact hl
  | some e =>
    simp only
    split
    · rename_i h
      simp only [Bool.and_eq_true, List.any_eq_true] at h
      obtain ⟨_, x, hx, hp⟩ := h
      intro hnil
      have : x ∈ l.filter (·.material == some e) := List.mem_filter.mpr ⟨hx, hp⟩
      rw [hnil] at this; cases this
    · exact hl

/-! ## Theorems -/

/-- GIR 3(c) makes classification a function of the goods and of the set of headings: listing
    the headings in another order gives the same result. -/
theorem classify_perm (g : Goods) {hs₁ hs₂ : List Heading} (p : hs₁.Perm hs₂) :
    classify hs₁ g = classify hs₂ g := by
  unfold classify candidates
  dsimp only
  have pc := p.filter (·.covers g)
  rw [pc.length_eq]
  split
  · rfl
  · exact maxBy_perm _ (gir3b_perm g (gir3a_perm g pc))

/-- GIR 1: when some heading covers the goods, the result is the number of a heading that
    covers them (rules 3(a) to 3(c) only choose among the candidates). -/
theorem classify_mem (hs : List Heading) (g : Goods) (hc : candidates hs g ≠ []) :
    ∃ h ∈ hs, h.covers g = true ∧ h.code = classify hs g := by
  have hlen : (candidates hs g).length ≠ 0 := by
    intro h0; exact hc (List.eq_nil_of_length_eq_zero h0)
  unfold classify
  dsimp only; simp only [hlen, ↓reduceIte]
  obtain ⟨y, hy, hfy⟩ :=
    maxBy_mem (·.code) (gir3b_ne_nil g (gir3a_ne_nil g hc))
  have hy' := gir3a_sub g _ y (gir3b_sub g _ y hy)
  unfold candidates at hy'
  exact ⟨y, (List.mem_filter.mp hy').1, by simpa using (List.mem_filter.mp hy').2, hfy⟩

/-- GIR 4: goods covered by no heading go to the heading of the most akin goods. -/
theorem classify_akin (hs : List Heading) (g : Goods) (hc : candidates hs g = []) :
    classify hs g = g.akin := by
  unfold classify; simp [hc]

/-- GIR 1 takes precedence: if exactly one heading covers the goods, it is the result. -/
theorem classify_single (hs : List Heading) (g : Goods) (h : Heading)
    (hc : candidates hs g = [h]) : classify hs g = h.code := by
  unfold classify
  dsimp only
  rw [hc]
  simp only [List.length_cons, List.length_nil, Nat.add_one_ne_zero, ↓reduceIte]
  have h3a : gir3a g [h] = [h] := by simp [gir3a, maxBy]
  have hb : ∀ x ∈ gir3b g [h], x.code = h.code := by
    intro x hx
    have := gir3b_sub g [h] x hx
    simp at this; rw [this]
  unfold gir3c
  rw [h3a]
  exact maxBy_const _ (gir3b_ne_nil g (by simp)) hb

/-- GIR 3(a): a candidate that is strictly more specific than every candidate with another
    number gives the result. -/
theorem classify_most_specific (hs : List Heading) (g : Goods) (h : Heading)
    (hm : h ∈ candidates hs g)
    (hmax : ∀ x ∈ candidates hs g, effSpec g x ≤ effSpec g h ∧
      (effSpec g x = effSpec g h → x.code = h.code)) :
    classify hs g = h.code := by
  have hc : candidates hs g ≠ [] := by intro e; rw [e] at hm; cases hm
  have hlen : (candidates hs g).length ≠ 0 := by
    intro h0; exact hc (List.eq_nil_of_length_eq_zero h0)
  unfold classify
  dsimp only; simp only [hlen, ↓reduceIte]
  have hM : maxBy (effSpec g) (candidates hs g) = effSpec g h := by
    obtain ⟨y, hy, hfy⟩ := maxBy_mem (effSpec g) hc
    have := le_maxBy (effSpec g) hm
    have := (hmax y hy).1
    omega
  apply maxBy_const _ (gir3b_ne_nil g (gir3a_ne_nil g hc))
  intro x hx
  have hxa := gir3b_sub g _ x hx
  have hxc := gir3a_sub g _ x hxa
  unfold gir3a at hxa
  have := (List.mem_filter.mp hxa).2
  simp only [beq_iff_eq, hM] at this
  exact (hmax x hxc).2 this

/-- GIR 3(c): the result is the last in numerical order among the headings retained after
    rules 3(a) and 3(b). -/
theorem classify_last (hs : List Heading) (g : Goods) (hc : (candidates hs g).length ≠ 0) :
    ∀ x ∈ gir3b g (gir3a g (candidates hs g)), x.code ≤ classify hs g := by
  intro x hx
  unfold classify; dsimp only; simp only [hc, ↓reduceIte]
  exact le_maxBy (·.code) hx

end EuLaw.Customs.GIR
