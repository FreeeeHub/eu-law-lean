import EuLawLean.Statistics.ESSPROS

/-!
# Commission Regulation (EC) No 1322/2007: ESSPROS transmission formats and quality reports

ELI: https://eur-lex.europa.eu/eli/reg/2007/1322/oj/eng
OJ L 294, 13 November 2007, p. 5. In force. The text used on 12 December 2026 is CELEX
32007R1322, retrieved from CELLAR: the act has never been amended and CELLAR has no
consolidated version of it.

The act implements Art. 7(2) of Regulation (EC) No 458/2007 (ESSPROS), modelled in
`EuLawLean/Statistics/ESSPROS.lean`, whose types are reused here (`Series`, `Expenditure`,
`Receipt`, `Pension`, `PensionRow`, `PensionColumn`, `pensionReport`, `Source`). The basic act
fixes what is collected, the data deadlines (30 June and 31 May of year N+2) and dissemination;
this act fixes the shape of the tables, what a Member State must fill in and what its quality
reports must contain, and when.

## What is modelled

1. Art. 1: the implementing measures are those of Annexes I and II; each point is below.
2. Annex I point 1.1: the list of schemes (serial number, name, optional abbreviation and the
   classification under the five criteria of the ESSPROS Manual).
3. Annex I point 1.2: the quantitative table, with one column per listed scheme plus the total,
   elementary items supplied scheme by scheme in national currency, and the total column and
   the aggregates computed by formula rather than supplied.
4. Annex I point 1.3: the qualitative information, provided or updated for the country, for
   each scheme and for each detailed benefit.
5. Annex I point 2: the pension beneficiaries table, with category rows filled only where there
   is expenditure, scheme columns only for schemes with a category, the year-end stock and the
   gender breakdown compulsory only for all schemes together.
6. Annex II points 1 and 2: the content of the quality reports for the core system and for the
   pension module, and the differences between the two lists.
7. Annex II point 3: the timetable of the quality reports and of Eurostat's consolidated
   version of them.
8. Art. 2: entry into force.

## Assumptions

* A Member State's first quality report concerns reference year 2008, the first year of data
  collection under Regulation 458/2007, Arts. 3(1) and 4(2). Annex II point 3 says only that the
  reports are annual.
* "End of September" and "end of August" of year N+2 are the last days of those months.
  Deadlines are calendar dates with no working-day adjustment, as in `ESSPROS.lean`.
* A provided zero is an amount; a blank cell (`none`) is data not provided. Every elementary
  item is required for every listed scheme (Annex I point 1.2.2).
* Annex I point 2.2: the pension table "is to be filled in only for those benefits on which
  there is expenditure". This is read strictly: a category row is filled if and only if there
  is expenditure on that category in the country. Whether there is expenditure is an input.
  Such a row is filled in every column, so a scheme column carries a zero for a category the
  scheme does not pay; leaving that cell blank makes the table invalid.
* Annex I point 1.3.2: a subject (the country, a scheme or a detailed benefit) for which no
  qualitative information was ever provided cannot be satisfied by an update.
* The open list of source types in Annex II ("etc.") is the list of Regulation 458/2007, Art. 6,
  plus `other`.

## Not modelled

* The ESSPROS Manual, to which Annexes I and II refer: the detailed classification of receipts,
  expenditure and benefits (Appendix 1), the qualitative fields (Appendix 2), the pension
  beneficiary categories beyond the seven of Regulation 458/2007 (Appendix 3) and the five
  classification criteria. Elementary items, their aggregation formulae, the detailed benefits
  of each scheme and the classification codes are inputs.
* The act names no electronic format or transmission standard beyond "standard table", and
  quantifies no accuracy or coverage threshold: Annex II asks for descriptions, so a quality
  report is checked for the items it must address, not for the quality of the data. The
  free-text content of those items, and the comprehensiveness of the list of cases of
  non-application of the methodology, are not checked.
* That the pension data collection sheet "is specific by country and/or by year".
* A voluntary gender breakdown within a scheme: gender is compulsory "only for the total of all
  schemes" (Annex I point 2.2), and `PensionColumn` in `ESSPROS.lean` has no scheme-by-gender
  column. The list of gender codes is an input; its completeness is not checked.
* The quality reports on net social protection benefits (Regulation (EU) No 110/2011) and the
  adaptations made by EEA Joint Committee Decisions No 38/2008 and No 224/2022.
-/

namespace EuLaw.Statistics.ESSPROS.Transmission

open EuLaw.Time EuLaw.Statistics.ESSPROS

/-! ## Entry into force -/

/-- Art. 2: the twentieth day following publication in OJ L 294 of 13 November 2007. -/
def entryDate : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2007, 11, 13⟩ (some .twentiethDay)

/-- Art. 2: in force on Monday 3 December 2007, after the basic Regulation (Regulation
    458/2007, Art. 9) and before the first data, for reference year 2008, were due. -/
theorem entry_date :
    entryDate = ⟨2007, 12, 3⟩ ∧ entryDate.weekday = .monday ∧
      ESSPROS.entryDate < entryDate ∧ entryDate < Series.pensions.transmission 2008 := by
  decide

/-- Art. 2: binding in its entirety and directly applicable from entry into force. -/
def inForceOn (d : Date) : Bool := decide (d.Valid ∧ entryDate ≤ d)

/-! ## The list of schemes (Annex I point 1.1) -/

/-- Annex I point 1.1(1) to (4): one row of the standard table listing the schemes. The
    classification has one code per criterion of the ESSPROS Manual; codes are inputs. -/
structure SchemeEntry where
  serial : Nat
  name : String
  abbreviation : Option String
  classification : List Nat
  deriving Repr

/-- Annex I point 1.1(4): the number of classification criteria set in the Manual. -/
def criteriaCount : Nat := 5

/-- Annex I point 1.1(2) to (4): a name and a code for each of the five criteria. The
    abbreviation is optional, so it is not checked. -/
def SchemeEntry.wellFormed (s : SchemeEntry) : Bool :=
  !s.name.isEmpty && s.classification.length == criteriaCount

/-- Annex I point 1.1(1): the serial numbers of the listed schemes. -/
def serials (ss : List SchemeEntry) : List Nat := ss.map (·.serial)

/-- Annex I point 1.1: every row is well formed and the serial number identifies each scheme,
    so no two rows share one. -/
def validSchemeList (ss : List SchemeEntry) : Bool :=
  ss.all (fun s => s.wellFormed) && decide (serials ss).Nodup

/-- Annex I point 1.1(1): a listed scheme has its serial number among the serials. -/
theorem mem_serials {ss : List SchemeEntry} {s : SchemeEntry} (hs : s ∈ ss) :
    s.serial ∈ serials ss :=
  List.mem_map_of_mem hs

/-- Annex I point 1.1(3): dropping every abbreviation never changes whether the list is valid. -/
theorem abbreviation_optional (ss : List SchemeEntry) :
    validSchemeList (ss.map fun s => { s with abbreviation := none }) = validSchemeList ss := by
  simp only [validSchemeList, serials, List.all_map, List.map_map]
  rfl

/-- Annex I point 1.1(1): two schemes with the same serial number make the list invalid. -/
theorem duplicate_serial (ss : List SchemeEntry) (a b : SchemeEntry) (h : a.serial = b.serial) :
    validSchemeList (a :: b :: ss) = false := by
  simp [validSchemeList, serials, h]

/-! ## The quantitative table (Annex I point 1.2) -/

/-- Annex I point 1.2.1: a column of the yearly table. -/
inductive Column where
  | scheme (serial : Nat)
  | total
  deriving DecidableEq, Repr

/-- Annex I point 1.2.1: one column per scheme of the list of schemes, plus one column for the
    total of all the schemes. -/
def layout (ss : List SchemeEntry) : List Column := (serials ss).map .scheme ++ [.total]

/-- Annex I point 1.2.1, third indent: a new scheme is added as a new column, and the columns
    already there stay. -/
theorem new_scheme_column (ss : List SchemeEntry) (s : SchemeEntry) :
    (layout (ss ++ [s])).length = (layout ss).length + 1 ∧
      (∀ c ∈ layout ss, c ∈ layout (ss ++ [s])) ∧ .scheme s.serial ∈ layout (ss ++ [s]) := by
  refine ⟨by simp [layout, serials], fun c hc => ?_, by simp [layout, serials]⟩
  simp only [layout, serials, List.map_append, List.mem_append] at hc ⊢
  rcases hc with h | h
  · exact Or.inl (Or.inl h)
  · exact Or.inr h

/-- Annex I points 1.2.1 and 1.2.2: one year's table. `amount item serial` is the amount of an
    elementary item of the Manual's classification for a scheme, in minor units of national
    currency; `none` is a blank cell. The total column is not supplied: it is computed. -/
structure QuantitativeTable where
  year : Nat
  nationalCurrency : Bool
  columns : List Column
  amount : Nat → Nat → Option Nat

/-- Annex I point 1.2.1: the columns are those of `layout`, each once. -/
def QuantitativeTable.columnsMatch (q : QuantitativeTable) (ss : List SchemeEntry) : Bool :=
  decide q.columns.Nodup && (layout ss).all (fun c => decide (c ∈ q.columns)) &&
    q.columns.all (fun c => decide (c ∈ layout ss))

/-- Annex I point 1.2.2: an elementary item of a scheme, a blank counting as zero. -/
def QuantitativeTable.cell (q : QuantitativeTable) (item serial : Nat) : Nat :=
  (q.amount item serial).getD 0

/-- Annex I points 1.2.1 and 1.2.2: the total column, computed from the schemes. -/
def QuantitativeTable.total (q : QuantitativeTable) (ss : List SchemeEntry) (item : Nat) : Nat :=
  ((serials ss).map (q.cell item)).sum

/-- Annex I point 1.2.2: an aggregate row is computed by formula from the elementary items it
    contains; `formula` says which items those are (Manual, Appendix 1). -/
def QuantitativeTable.aggregate (q : QuantitativeTable) (ss : List SchemeEntry) (items : List Nat)
    (formula : Nat → Bool) : Column → Nat
  | .scheme s => ((items.filter formula).map (q.cell · s)).sum
  | .total => ((items.filter formula).map (q.total ss)).sum

/-- Annex I point 1.2.2 read with Regulation 458/2007, Annex I point 1.1: the aggregated
    expenditure of a scheme, given the aggregate cell of each elementary item. The result can
    serve as `SchemeReturn.expenditure` in `ESSPROS.lean`. -/
def QuantitativeTable.expenditure (q : QuantitativeTable) (items : List Nat)
    (classOf : Nat → Option Expenditure) (serial : Nat) (e : Expenditure) : Nat :=
  ((items.filter (fun i => classOf i == some e)).map (q.cell · serial)).sum

/-- Annex I point 1.2.2 read with Regulation 458/2007, Annex I point 1.1: the aggregated
    receipts of a scheme. -/
def QuantitativeTable.receipts (q : QuantitativeTable) (items : List Nat)
    (classOf : Nat → Option Receipt) (serial : Nat) (r : Receipt) : Nat :=
  ((items.filter (fun i => classOf i == some r)).map (q.cell · serial)).sum

/-- Annex I points 1.2.1 and 1.2.2, with Regulation 458/2007, Art. 3(1): a reference year for
    which core data are due, national currency, the required columns and an amount for every
    elementary item of every listed scheme. -/
def QuantitativeTable.valid (q : QuantitativeTable) (ss : List SchemeEntry) (items : List Nat) :
    Bool :=
  (Series.core.due q.year).isSome && q.nationalCurrency && q.columnsMatch ss &&
    items.all (fun i => (serials ss).all (fun s => (q.amount i s).isSome))

/-- Annex I point 1.2.1, third indent: a listed scheme without its column defeats the table. -/
theorem missing_column (q : QuantitativeTable) (ss : List SchemeEntry) (items : List Nat)
    (s : SchemeEntry) (hs : s ∈ ss) (hc : Column.scheme s.serial ∉ q.columns) :
    q.valid ss items = false := by
  apply Bool.eq_false_iff.mpr
  intro h
  simp only [QuantitativeTable.valid, QuantitativeTable.columnsMatch, Bool.and_eq_true,
    List.all_eq_true, decide_eq_true_eq] at h
  have hm : Column.scheme s.serial ∈ layout ss :=
    List.mem_append.mpr (Or.inl (List.mem_map_of_mem (mem_serials hs)))
  exact hc (h.1.2.1.2 _ hm)

/-- Annex I point 1.2.2: an elementary item left blank for a listed scheme defeats the table,
    even though the total column is computed. -/
theorem blank_item (q : QuantitativeTable) (ss : List SchemeEntry) (items : List Nat)
    (i : Nat) (hi : i ∈ items) (s : SchemeEntry) (hs : s ∈ ss) (hb : q.amount i s.serial = none) :
    q.valid ss items = false := by
  apply Bool.eq_false_iff.mpr
  intro h
  simp only [QuantitativeTable.valid, Bool.and_eq_true, List.all_eq_true] at h
  have := h.2 i hi s.serial (mem_serials hs)
  simp [hb] at this

/-- Annex I point 1.2.1: with a valid list of schemes, a valid table has exactly one more
    column than there are schemes. -/
theorem column_count (q : QuantitativeTable) (ss : List SchemeEntry) (items : List Nat)
    (hl : validSchemeList ss = true) (hq : q.valid ss items = true) :
    q.columns.length = ss.length + 1 := by
  simp only [validSchemeList, Bool.and_eq_true, decide_eq_true_eq] at hl
  simp only [QuantitativeTable.valid, QuantitativeTable.columnsMatch, Bool.and_eq_true,
    List.all_eq_true, decide_eq_true_eq] at hq
  have hnd : (layout ss).Nodup := by
    simp only [layout, List.nodup_append, List.nodup_cons, List.not_mem_nil, not_false_eq_true,
      List.nodup_nil, and_self, List.mem_singleton, true_and]
    refine ⟨List.Pairwise.map Column.scheme (fun _ _ h e => h (Column.scheme.inj e)) hl.2, ?_⟩
    intro a ha
    obtain ⟨_, _, rfl⟩ := List.mem_map.mp ha
    simp
  have h1 := hq.1.2.1.1.length_le_of_subset (fun c hc => hq.1.2.2 c hc)
  have h2 := hnd.length_le_of_subset (fun c hc => hq.1.2.1.2 c hc)
  have hlen : (layout ss).length = ss.length + 1 := by simp [layout, serials]
  omega

/-- Annex I point 1.2.2: an elementary item of a listed scheme never exceeds the total. -/
theorem scheme_le_total (q : QuantitativeTable) (ss : List SchemeEntry) (item : Nat)
    (s : SchemeEntry) (hs : s ∈ ss) : q.cell item s.serial ≤ q.total ss item := by
  unfold QuantitativeTable.total serials
  induction ss with
  | nil => contradiction
  | cons a ss ih =>
    simp only [List.map_cons, List.sum_cons]
    rcases List.mem_cons.mp hs with h | h
    · subst h; omega
    · have := ih h; omega

/-! ## Qualitative information (Annex I point 1.3) -/

/-- Annex I point 1.3.1: information relevant to all the schemes of the country, specific
    information on a scheme, and (point 1.3.2) information on a detailed benefit of a scheme. -/
inductive Subject where
  | country
  | scheme (serial : Nat)
  | benefit (serial detailed : Nat)
  deriving DecidableEq, Repr

/-- Annex I point 1.3.2: information is provided, or earlier information is updated. -/
inductive Entry where
  | provided | updated
  deriving DecidableEq, Repr

/-- Annex I point 1.3.1: one year's qualitative questionnaire. -/
structure Qualitative where
  year : Nat
  entries : Subject → Option Entry

/-- Annex I points 1.3.1 and 1.3.2: the subjects required, given the detailed benefits of each
    scheme (Manual, Appendix 2). -/
def requiredSubjects (ss : List SchemeEntry) (benefitsOf : Nat → List Nat) : List Subject :=
  .country :: (serials ss).flatMap (fun s => .scheme s :: (benefitsOf s).map (.benefit s))

/-- Annex I points 1.3.1 and 1.3.2, with Regulation 458/2007, Art. 3(1): every required
    subject is provided or updated; an update needs information provided earlier. The topics
    of an update are checked by `SchemeReturn.covers` in `ESSPROS.lean`. -/
def Qualitative.valid (ql : Qualitative) (ss : List SchemeEntry) (benefitsOf : Nat → List Nat)
    (earlier : Subject → Bool) : Bool :=
  (Series.core.due ql.year).isSome &&
    (requiredSubjects ss benefitsOf).all (fun x =>
      match ql.entries x with
      | some .provided => true
      | some .updated => earlier x
      | none => false)

/-- Annex I point 1.3.2: for a scheme never described before, a valid questionnaire provides
    the information rather than updating it. -/
theorem new_scheme_provided (ql : Qualitative) (ss : List SchemeEntry) (benefitsOf : Nat → List Nat)
    (earlier : Subject → Bool) (h : ql.valid ss benefitsOf earlier = true) (s : SchemeEntry)
    (hs : s ∈ ss) (hn : earlier (.scheme s.serial) = false) :
    ql.entries (.scheme s.serial) = some .provided := by
  simp only [Qualitative.valid, Bool.and_eq_true, List.all_eq_true] at h
  have hm : Subject.scheme s.serial ∈ requiredSubjects ss benefitsOf := by
    simp only [requiredSubjects, serials, List.mem_cons, List.mem_flatMap, List.mem_map]
    exact Or.inr ⟨s.serial, ⟨s, hs, rfl⟩, Or.inl rfl⟩
  have := h.2 _ hm
  revert this
  cases ql.entries (.scheme s.serial) with
  | none => simp
  | some e => cases e <;> simp [hn]

/-- Annex I point 1.3.2: a detailed benefit of a listed scheme left out defeats the
    questionnaire, even if the scheme itself is described. -/
theorem missing_benefit (ql : Qualitative) (ss : List SchemeEntry) (benefitsOf : Nat → List Nat)
    (earlier : Subject → Bool) (s : SchemeEntry) (hs : s ∈ ss) (b : Nat)
    (hb : b ∈ benefitsOf s.serial) (hn : ql.entries (.benefit s.serial b) = none) :
    ql.valid ss benefitsOf earlier = false := by
  apply Bool.eq_false_iff.mpr
  intro h
  simp only [Qualitative.valid, Bool.and_eq_true, List.all_eq_true] at h
  have hm : Subject.benefit s.serial b ∈ requiredSubjects ss benefitsOf := by
    simp only [requiredSubjects, serials, List.mem_cons, List.mem_flatMap, List.mem_map]
    exact Or.inr ⟨s.serial, ⟨s, hs, rfl⟩, Or.inr ⟨b, hb, rfl⟩⟩
  have := h.2 _ hm
  simp [hn] at this

/-- Annex I point 1, with Regulation 458/2007, Annex I points 1.2 and 2.2: the core
    transmission for one year, consisting of the list of schemes, the quantitative table and
    the qualitative questionnaire, sent together by the deadline of the basic act. -/
def coreTransmissionValid (ss : List SchemeEntry) (items : List Nat) (benefitsOf : Nat → List Nat)
    (earlier : Subject → Bool) (q : QuantitativeTable) (ql : Qualitative) (filed : Date) : Bool :=
  validSchemeList ss && q.valid ss items && ql.valid ss benefitsOf earlier && q.year == ql.year &&
    Series.core.onTime q.year filed

/-! ## The pension beneficiaries table (Annex I point 2) -/

/-- Annex I points 2.1 and 2.2: one year's table. `schemes` are the scheme columns; the cells
    are year-end headcounts, `none` being a cell not filled in. Rows and columns are those of
    `ESSPROS.lean`, where gender exists only at the level of all schemes. -/
structure PensionTable where
  year : Nat
  schemes : List Nat
  cell : PensionRow → PensionColumn → Option Nat

/-- Annex I point 2.2 ("Data on gender"): the columns to be filled in, given the gender codes
    used: all schemes, each scheme column, and each gender for the total of all schemes. -/
def PensionTable.columns (pt : PensionTable) (genders : List Nat) : List PensionColumn :=
  .allSchemes :: pt.schemes.map .scheme ++ genders.map .gender

/-- Annex I point 2.1, second indent: the scheme columns are the listed schemes for which
    there is at least one beneficiaries category, each once. -/
def PensionTable.schemesMatch (pt : PensionTable) (ss : List SchemeEntry)
    (hasCategory : Nat → Bool) : Bool :=
  decide pt.schemes.Nodup && pt.schemes.all (fun s => decide (s ∈ serials ss)) &&
    (serials ss).all (fun s => hasCategory s == decide (s ∈ pt.schemes))

/-- Annex I points 2.1 and 2.2, with Regulation 458/2007, Art. 4 and Annex II point 2: a year
    for which pension data are due, a gender breakdown, the scheme columns, and each category
    row filled in, in every column, exactly when there is expenditure on that category.
    Assumption: "filled in only for those benefits on which there is expenditure" is read as
    "if and only if", and a scheme that does not pay the category shows a zero. -/
def PensionTable.valid (pt : PensionTable) (ss : List SchemeEntry) (hasCategory : Nat → Bool)
    (expenditure : Pension → Bool) (genders : List Nat) : Bool :=
  (Series.pensions.due pt.year).isSome && !genders.isEmpty && pt.schemesMatch ss hasCategory &&
    Pension.all.all (fun c =>
      (pt.columns genders).all (fun col => (pt.cell (.category c) col).isSome == expenditure c))

/-- Annex I point 2.2 ("Reference date"): every filled category cell equals the year-end
    headcount computed from the payment records, without double counting (`pensionReport`). -/
def PensionTable.agrees (pt : PensionTable) (ps : List Payment) (genderOf : Nat → Nat)
    (genders : List Nat) : Bool :=
  Pension.all.all (fun c => (pt.columns genders).all (fun col =>
    (pt.cell (.category c) col).all (· == pensionReport pt.year ps genderOf (.category c) col)))

/-- Annex I point 2.2 ("Data on gender"): in a valid table, a category with expenditure has a
    figure for each gender at the level of all schemes. -/
theorem gender_compulsory (pt : PensionTable) (ss : List SchemeEntry) (hasCategory : Nat → Bool)
    (expenditure : Pension → Bool) (genders : List Nat)
    (h : pt.valid ss hasCategory expenditure genders = true) (c : Pension)
    (hc : expenditure c = true) (g : Nat) (hg : g ∈ genders) :
    (pt.cell (.category c) (.gender g)).isSome = true := by
  simp only [PensionTable.valid, Bool.and_eq_true, List.all_eq_true, beq_iff_eq] at h
  rw [h.2 c c.mem_all (.gender g) (by simp [PensionTable.columns, hg]), hc]

/-- Annex I point 2.2 ("Questionnaire"): a category without expenditure is left blank, even
    in the all-schemes column. -/
theorem no_expenditure_blank (pt : PensionTable) (ss : List SchemeEntry)
    (hasCategory : Nat → Bool) (expenditure : Pension → Bool) (genders : List Nat)
    (h : pt.valid ss hasCategory expenditure genders = true) (c : Pension)
    (hc : expenditure c = false) : pt.cell (.category c) .allSchemes = none := by
  simp only [PensionTable.valid, Bool.and_eq_true, List.all_eq_true, beq_iff_eq] at h
  have := h.2 c c.mem_all .allSchemes (by simp [PensionTable.columns])
  rw [hc] at this
  simpa using this

/-- Annex I point 2.1, second indent: a listed scheme with no beneficiaries category has no
    column in a valid table, and one with a category has one. -/
theorem scheme_column_iff (pt : PensionTable) (ss : List SchemeEntry) (hasCategory : Nat → Bool)
    (expenditure : Pension → Bool) (genders : List Nat)
    (h : pt.valid ss hasCategory expenditure genders = true) (s : SchemeEntry) (hs : s ∈ ss) :
    s.serial ∈ pt.schemes ↔ hasCategory s.serial = true := by
  simp only [PensionTable.valid, PensionTable.schemesMatch, Bool.and_eq_true, List.all_eq_true,
    beq_iff_eq] at h
  have := h.1.2.2 s.serial (mem_serials hs)
  rw [this]
  simp

/-- Annex I point 2.2, with Regulation 458/2007, Annex II point 2: in a table that agrees with
    the records, no scheme figure exceeds the all-schemes figure of the same category. -/
theorem agreed_scheme_le_all (pt : PensionTable) (ps : List Payment) (genderOf : Nat → Nat)
    (genders : List Nat) (h : pt.agrees ps genderOf genders = true) (c : Pension) (s m n : Nat)
    (hs : s ∈ pt.schemes) (hm : pt.cell (.category c) (.scheme s) = some m)
    (hn : pt.cell (.category c) .allSchemes = some n) : m ≤ n := by
  simp only [PensionTable.agrees, List.all_eq_true] at h
  have hm' := h c c.mem_all (.scheme s) (by simp [PensionTable.columns, hs])
  have hn' := h c c.mem_all .allSchemes (by simp [PensionTable.columns])
  rw [hm] at hm'
  rw [hn] at hn'
  simp only [Option.all_some, beq_iff_eq] at hm' hn'
  rw [hm', hn']
  exact cell_le_row _ _ _ _ _

/-- Annex I point 2, with Regulation 458/2007, Annex II point 2: the pension transmission for
    one year, valid, consistent with the records and sent by the deadline of the basic act. -/
def pensionTransmissionValid (ss : List SchemeEntry) (hasCategory : Nat → Bool)
    (expenditure : Pension → Bool) (genders : List Nat) (ps : List Payment) (genderOf : Nat → Nat)
    (pt : PensionTable) (filed : Date) : Bool :=
  pt.valid ss hasCategory expenditure genders && pt.agrees ps genderOf genders &&
    Series.pensions.onTime pt.year filed

/-! ## Content of the quality reports (Annex II points 1 and 2) -/

/-- Annex II point 2.1.2, second indent, (a) to (d): where double counting is treated. -/
inductive DoubleCounting where
  | withinScheme | betweenSchemes | meansTestedCategories | inAggregation
  deriving DecidableEq, Repr

/-- Annex II points 1 and 2: the matters on which a quality report must give information.
    There is none for the qualitative information of the core system: Annex II points 1.1.2
    and 1.2.2 say "Not applicable". -/
inductive Item where
  /-- Points 1.1.1.1 and 2.1.1: the types of source used. -/
  | sourceTypes
  /-- Points 1.1.1.1 and 2.1.1: problems, including delays, which lead to estimation. -/
  | problemReports
  /-- Points 1.1.1.1 and 2.1.1: the schemes covered by each type of source. -/
  | schemesBySource
  /-- Point 1.1.1.1, last indent: the benefits concerned by each type of source. -/
  | benefitsBySource
  /-- Points 1.1.1.2 and 2.1.2: estimates for schemes on which no data are available. -/
  | estimatesNoData
  /-- Point 1.1.1.2(a): estimates where data are completely lacking. -/
  | estimatesMissingData
  /-- Point 1.1.1.2(b): estimates where the breakdown of a benefit is missing. -/
  | estimatesMissingBreakdown
  /-- Point 2.1.2(a) to (d): the treatment of double counting. -/
  | doubleCounting (d : DoubleCounting)
  /-- Points 1.1.1.3 and 2.1.3: changes in the data sources. -/
  | sourceChanges
  /-- Points 1.1.1.3 and 2.1.3: changes in the estimation methods. -/
  | methodChanges
  /-- Point 1.1.1.3: revisions due to conceptual adjustments. -/
  | conceptualRevisions
  /-- Points 1.1.1.3 and 2.1.3: revisions due to the availability of final statistics. -/
  | finalStatisticsRevisions
  /-- Points 1.1.1.3 and 2.1.3: revisions due to quality review actions. -/
  | qualityReviewRevisions
  /-- Points 1.2.1 and 2.2: degree of coverage in terms of schemes. -/
  | schemeCoverage
  /-- Point 1.2.1: degree of coverage in terms of receipts, expenditure and detailed benefits. -/
  | flowCoverage
  /-- Point 2.2: degree of coverage in terms of beneficiaries. -/
  | beneficiaryCoverage
  /-- Points 1.2.1 and 2.2: the comprehensive list of cases of non-application of the ESSPROS
      methodology. -/
  | nonApplicationList
  deriving DecidableEq, Repr

/-- Annex II point 1.1.1.1, last indent: the benefits by source are due "where appropriate",
    read as where cross-sources are used, which is an input. -/
def requiredItems : Series → (crossSources : Bool) → List Item
  | .core, cross =>
    [.sourceTypes, .problemReports, .schemesBySource] ++
      (if cross then [.benefitsBySource] else []) ++
      [.estimatesNoData, .estimatesMissingData, .estimatesMissingBreakdown,
       .sourceChanges, .methodChanges, .conceptualRevisions, .finalStatisticsRevisions,
       .qualityReviewRevisions, .schemeCoverage, .flowCoverage, .nonApplicationList]
  | .pensions, _ =>
    [.sourceTypes, .problemReports, .schemesBySource, .estimatesNoData,
     .doubleCounting .withinScheme, .doubleCounting .betweenSchemes,
     .doubleCounting .meansTestedCategories, .doubleCounting .inAggregation,
     .sourceChanges, .methodChanges, .finalStatisticsRevisions, .qualityReviewRevisions,
     .schemeCoverage, .beneficiaryCoverage, .nonApplicationList]
  | .net, _ => []

/-- Annex II points 1.1.1.3 and 2.1.3: revisions due to conceptual adjustments (for example of
    national accounts) are reported for the core system only. -/
theorem conceptual_core_only (a b : Bool) :
    Item.conceptualRevisions ∈ requiredItems .core a ∧
      Item.conceptualRevisions ∉ requiredItems .pensions b := by
  cases a <;> cases b <;> decide

/-- Annex II points 1.1.1.1 and 2.1.1: the benefits by type of source are due only for the
    core system, and there only where cross-sources are used. -/
theorem benefitsBySource_iff (s : Series) (cross : Bool) :
    Item.benefitsBySource ∈ requiredItems s cross ↔ s = .core ∧ cross = true := by
  cases s <;> cases cross <;> decide

/-- Annex II points 1.1.1.2 and 2.1.2: all four kinds of double counting are addressed for
    the pension module, none for the core system, whose estimates for missing data and
    missing breakdowns the pension report does not need. -/
theorem double_counting_pensions_only (d : DoubleCounting) (cross : Bool) :
    Item.doubleCounting d ∈ requiredItems .pensions cross ∧
      Item.doubleCounting d ∉ requiredItems .core cross ∧
      Item.estimatesMissingData ∉ requiredItems .pensions cross ∧
      Item.estimatesMissingBreakdown ∉ requiredItems .pensions cross := by
  cases d <;> cases cross <;> decide

/-- Annex II points 1.2.1 and 2.2: coverage is measured in flows for the core system and in
    beneficiaries for the pension module. -/
theorem coverage_differs (a b : Bool) :
    Item.flowCoverage ∈ requiredItems .core a ∧ Item.flowCoverage ∉ requiredItems .pensions b ∧
      Item.beneficiaryCoverage ∈ requiredItems .pensions b ∧
      Item.beneficiaryCoverage ∉ requiredItems .core a := by
  cases a <;> cases b <;> decide

/-- Annex II points 1 and 2: fourteen items for the core system (fifteen with cross-sources)
    and fifteen for the pension module. -/
theorem item_counts :
    (requiredItems .core false).length = 14 ∧ (requiredItems .core true).length = 15 ∧
      (requiredItems .pensions false).length = 15 := by decide

/-- Annex II points 1.1.1.1 and 2.1.1, and Regulation 458/2007, Art. 6: a type of source. The
    Annex list ends with "etc.", so another type is possible. -/
inductive SourceType where
  | listed (s : Source)
  | other
  deriving DecidableEq, Repr

/-! ## Timetable of the quality reports (Annex II point 3) -/

/-- Annex II point 3: the last day of a month. -/
def endOfMonth (year month : Nat) : Date := ⟨year, month, daysInMonth year month⟩

/-- Annex II points 3.1 and 3.2: the report on year N is due by the end of September (core)
    or of August (pension module) of year N+2. Reports are annual from the first year of data
    collection (assumption); this act sets none for net benefits. -/
def reportDeadline (s : Series) (n : Nat) : Option Date :=
  match s with
  | .core => if Series.core.firstYear ≤ n then some (endOfMonth (n + 2) 9) else none
  | .pensions => if Series.pensions.firstYear ≤ n then some (endOfMonth (n + 2) 8) else none
  | .net => none

/-- Annex II points 3.1 and 3.2: Eurostat produces and disseminates a consolidated version of
    the reports by the end of December (core) or of November (pension module) of year N+2. -/
def consolidationDeadline (s : Series) (n : Nat) : Option Date :=
  match s with
  | .core => if Series.core.firstYear ≤ n then some (endOfMonth (n + 2) 12) else none
  | .pensions => if Series.pensions.firstYear ≤ n then some (endOfMonth (n + 2) 11) else none
  | .net => none

/-- Annex II points 3.1 and 3.2: the deadlines are 30 September, 31 August, 31 December and
    30 November, whatever the year. -/
theorem deadlines_eq (n : Nat) (h : 2008 ≤ n) :
    reportDeadline .core n = some ⟨n + 2, 9, 30⟩ ∧
      reportDeadline .pensions n = some ⟨n + 2, 8, 31⟩ ∧
      consolidationDeadline .core n = some ⟨n + 2, 12, 31⟩ ∧
      consolidationDeadline .pensions n = some ⟨n + 2, 11, 30⟩ := by
  simp [reportDeadline, consolidationDeadline, Series.firstYear, endOfMonth, daysInMonth, h]

/-- Annex II point 3 read with Regulation 458/2007, Annex I point 1.2, Annex II point 2 and
    `publicationLimit`: each report is due three months after its data, the pension report
    first, both before Eurostat publishes the data on 31 October of year N+2, and the
    consolidated versions only after that publication. -/
theorem timetable_order (n : Nat) :
    Series.pensions.transmission n < endOfMonth (n + 2) 8 ∧
      Series.core.transmission n < endOfMonth (n + 2) 9 ∧
      endOfMonth (n + 2) 8 < endOfMonth (n + 2) 9 ∧
      endOfMonth (n + 2) 9 < publicationLimit n ∧
      publicationLimit n < endOfMonth (n + 2) 11 ∧
      endOfMonth (n + 2) 11 < endOfMonth (n + 2) 12 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> apply Date.toDays_lt_of_key_lt <;>
    simp [Series.transmission, publicationLimit, endOfMonth, Date.Valid, daysInMonth,
      Date.key] <;> omega

/-- Annex II point 3: each Member State report is due exactly three calendar months after the
    data it describes (Regulation 458/2007, Annex I point 1.2 and Annex II point 2). -/
theorem report_three_months (n : Nat) :
    (Series.core.transmission n).addMonths 3 = endOfMonth (n + 2) 9 ∧
      (Series.pensions.transmission n).addMonths 3 = endOfMonth (n + 2) 8 := by
  have hc : ((n + 2) * 12 + (6 - 1) + 3) / 12 = n + 2 ∧ ((n + 2) * 12 + (6 - 1) + 3) % 12 = 8 :=
    by omega
  have hp : ((n + 2) * 12 + (5 - 1) + 3) / 12 = n + 2 ∧ ((n + 2) * 12 + (5 - 1) + 3) % 12 = 7 :=
    by omega
  simp [Series.transmission, Date.addMonths, endOfMonth, daysInMonth, hc, hp]

/-- Annex II points 1 to 3: one quality report as transmitted. `sourcesOf` gives the types of
    source by which each scheme is covered. -/
structure QualityReport where
  series : Series
  year : Nat
  submitted : Date
  items : List Item
  sources : List SourceType
  sourcesOf : Nat → List SourceType

/-- Annex II point 3: a valid date no later than the deadline for that series and year. -/
def QualityReport.onTime (r : QualityReport) : Bool :=
  (reportDeadline r.series r.year).any (fun d => decide (r.submitted.Valid ∧ r.submitted ≤ d))

/-- Annex II points 1 to 3: on time, every required item addressed, at least one type of
    source, and each listed scheme covered by a type of source declared as used. -/
def QualityReport.valid (r : QualityReport) (ss : List SchemeEntry) (cross : Bool) : Bool :=
  r.onTime && (requiredItems r.series cross).all (fun i => decide (i ∈ r.items)) &&
    !r.sources.isEmpty &&
    (serials ss).all (fun s =>
      !(r.sourcesOf s).isEmpty && (r.sourcesOf s).all (fun t => decide (t ∈ r.sources)))

/-- Annex II points 1 and 2: one required item left out defeats the report. -/
theorem missing_item (r : QualityReport) (ss : List SchemeEntry) (cross : Bool) (i : Item)
    (hi : i ∈ requiredItems r.series cross) (hm : i ∉ r.items) : r.valid ss cross = false := by
  apply Bool.eq_false_iff.mpr
  intro h
  simp only [QualityReport.valid, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at h
  exact hm (h.1.1.2 i hi)

/-- Annex II points 1.1.1.1 and 2.1.1: a listed scheme not covered by any type of source
    defeats the report. -/
theorem unattributed_scheme (r : QualityReport) (ss : List SchemeEntry) (cross : Bool)
    (s : SchemeEntry) (hs : s ∈ ss) (hn : r.sourcesOf s.serial = []) :
    r.valid ss cross = false := by
  apply Bool.eq_false_iff.mpr
  intro h
  simp only [QualityReport.valid, Bool.and_eq_true, List.all_eq_true] at h
  have := h.2 s.serial (mem_serials hs)
  simp [hn] at this

/-- Annex II point 3: this act requires no quality report on net benefits (see Regulation
    110/2011) and none for a year before 2008. -/
theorem no_report_outside (r : QualityReport) (ss : List SchemeEntry) (cross : Bool)
    (h : r.series = .net ∨ r.year < 2008) : r.valid ss cross = false := by
  have hd : reportDeadline r.series r.year = none := by
    rcases h with h | h
    · simp [reportDeadline, h]
    · cases hs : r.series <;>
        simp [reportDeadline, Series.firstYear, Nat.not_le.mpr h]
  simp [QualityReport.valid, QualityReport.onTime, hd]

/-- Annex II point 3: Eurostat's consolidated version is released in time if released by
    its deadline. This is a duty of the Commission, not of the Member States. -/
def consolidationOnTime (s : Series) (n : Nat) (released : Date) : Bool :=
  (consolidationDeadline s n).any (fun d => decide (released.Valid ∧ released ≤ d))

end EuLaw.Statistics.ESSPROS.Transmission
