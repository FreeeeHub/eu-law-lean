import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Finance.IORP

/-!
# Reporting of national prudential provisions on IORPs: Implementing Regulation (EU) No 643/2014

Commission Implementing Regulation (EU) No 643/2014 of 16 June 2014 laying down implementing
technical standards with regard to the reporting of national provisions of prudential nature
relevant to the field of occupational pension schemes according to Directive 2003/41/EC,
OJ L 177, 17.6.2014, p. 34, ELI http://data.europa.eu/eli/reg_impl/2014/643/oj.

## Version used

Original text 32014R0643 (CELLAR, retrieved 12 December 2026), Arts. 1 to 3 and the Annex.
CELLAR records no amending act and no consolidated version; it flags the act in force, with
entry into force on 7 July 2014 and no end of validity.

## Legal basis after the repeal of Directive 2003/41/EC

The Regulation was adopted under the fourth subparagraph of Art. 20(11) of Directive 2003/41/EC
(IORP I). Art. 20(11) had four subparagraphs: the duty of Member States to report their
national provisions of prudential nature to EIOPA (first), to update them at least every two
years (second), the mandate to EIOPA to draft implementing technical standards (third) and the
power conferred on the Commission to adopt them (fourth).

Directive (EU) 2016/2341 (IORP II, modelled in `Finance/IORP`) repealed Directive 2003/41/EC
with effect from 13 January 2019 (Art. 65, first paragraph) and provides that "References to
the repealed Directive 2003/41/EC shall be construed as references to this Directive and shall
be read in accordance with the correlation table in Annex II" (Art. 65, second paragraph).
Annex II maps Art. 20(11), first subparagraph, to Art. 59(1) and the second subparagraph to
Art. 59(2); the row "Article 20(11) third and fourth subparagraphs" has an empty right-hand
cell (checked on the HTML table, not only on the flattened text). IORP II confers no power to
adopt implementing technical standards on this reporting (its only such power, in Art. 63a(5),
concerns ESAP). So the reporting duty that the Regulation implements continues in Art. 59, but
the empowerment under which it was adopted has no counterpart. IORP II does not repeal the
Regulation, and CELLAR records no act repealing or amending it (in force, end of validity
31 December 9999). This module therefore takes the Regulation as still applicable,
with its references to Directive 2003/41/EC read through Annex II (`iorp2Counterpart`), and
records the open question for review instead of treating the act as spent. Art. 59(1) also
words the scope differently: provisions "not covered by national social and labour law on the
organisation of pension systems as referred to in Article 11(1)" instead of "not covered by
the reference to national social and labour law in Article 20(1)".

## What is modelled

* Art. 3: publication on 17 June 2014, entry into force on the twentieth day following, so on
  7 July 2014.
* Art. 1(1): competent authorities transmit to EIOPA for the first time within six months of
  entry into force (last day 7 January 2015, Regulation 1182/71), then annually by 30 June of
  each calendar year after the year in which the six-month period ends, so from 30 June 2016:
  there is no annual transmission for 2015.
* Art. 1(2): the first transmission describes the provisions in force on 7 July 2014, an
  annual transmission those in force on 1 March of its year.
* Art. 1(3): voluntary transmissions at any time.
* Art. 2(1)(a) to (g) and the Annex: the content of a transmission (authority, Member State,
  date, kind, insurance undertakings under Art. 4 of Directive 2003/41/EC with their type,
  structural types of IORP with their names, territorial scope, references, hyperlinks), the
  36 lines of the template list with the provision of Directive 2003/41/EC each corresponds to;
  Art. 2(2): provisions outside that list go under "Other"; Art. 2(3): electronic format.
* `conforms` checks a transmission against Arts. 1 and 2; `compliant` checks that every
  transmission due by a date has been made in conformity.

## Assumptions

* Art. 1(1): the six months are a period under Art. 3 of Regulation 1182/71 running from the
  day of entry into force, which does not count; the public holidays (`hol`) are those of the
  place where the competent authority acts (Art. 2(1) of Regulation 1182/71). Counting the day
  of entry into force would end the period on 6 January 2015, in the same year
  (`firstAnnualYear_other_reading`).
* Art. 1(1): "by 30 June" is a fixed date, not a period, so Art. 3(4) of Regulation 1182/71
  does not move it to the next working day.
* Art. 1(2): an annual transmission is made on or after 1 March of its year, since it describes
  the provisions in force on that day. A first or voluntary transmission is made on or after
  entry into force.
* Art. 2(1)(f): the text does not require a national provision for every line of the template
  list (several lines correspond to options of the Member States, such as Art. 9(2) to (4) of
  Directive 2003/41/EC). A line left blank is not a breach; `blankLines` lists such lines. A
  transmission must report at least one provision.
* Art. 2(1)(c) to (e): a "no" answer comes with no detail, a "yes" answer with the detail the
  point requires; with territorial differences, every reported provision states its scope (the
  template asks for "the territorial scope of each of the reported provisions"). Several
  structural types means at least two named types; a provision applying only to some of them
  names them, one naming none applies to all.
* Member States and authorities are given by name, as the template asks; the module does not
  check that the authority is the competent authority of that Member State.

## Not modelled

Recitals 3 and 4 (non-exhaustive list; for insurance undertakings, information on the assets
and liabilities of Art. 7 of Directive 2003/41/EC), the publication by EIOPA (recital 2,
Art. 59(2) of IORP II), whether a provision is of a prudential nature rather than social and
labour law (an input), and the article-by-article reading of each template line under IORP II:
Annex II splits several provisions (Art. 9(1) of Directive 2003/41/EC goes to Arts. 9, 10, 22
and 37) and leaves others without a counterpart (Art. 13(2), Art. 15(6)), so the line keeps its
IORP I reference.
-/

namespace EuLaw.Finance.IORPPrudentialReporting

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.OfficialJournal (entryIntoForce EntryIntoForceRule)
open EuLaw.Finance.IORP (Regime regimeOn repeal2003_41)

/-! ## Legal basis (Art. 20(11) of Directive 2003/41/EC, Art. 65 of Directive 2016/2341) -/

/-- The four subparagraphs of Art. 20(11) of Directive 2003/41/EC. -/
inductive Subparagraph where
  /-- Duty to report national prudential provisions to EIOPA. -/
  | first
  /-- Duty to update at least every two years; EIOPA publishes the information. -/
  | second
  /-- Mandate to EIOPA to draft implementing technical standards. -/
  | third
  /-- Power of the Commission to adopt them, the basis of this Regulation. -/
  | fourth
  deriving DecidableEq, Repr

/-- Art. 65 and Annex II of Directive 2016/2341: the article and paragraph of IORP II that a
    subparagraph of Art. 20(11) of Directive 2003/41/EC corresponds to, `none` for an empty
    cell of the correlation table. -/
def iorp2Counterpart : Subparagraph → Option (Nat × Nat)
  | .first => some (59, 1)
  | .second => some (59, 2)
  | .third | .fourth => none

/-- Art. 59(2) of Directive 2016/2341 (second subparagraph of Art. 20(11) of Directive
    2003/41/EC): the longest interval between two updates, in years. -/
def maxUpdateIntervalYears : Nat := 2

/-! ## Dates (Arts. 1 and 3) -/

/-- Art. 3: publication in the Official Journal (OJ L 177, 17.6.2014). -/
def publication : Date := ⟨2014, 6, 17⟩

/-- Art. 3: entry into force on the twentieth day following that of publication. -/
def entryIntoForceDate : Date := entryIntoForce publication (some .twentiethDay)

/-- Art. 3: the Regulation entered into force on 7 July 2014. -/
theorem entryIntoForceDate_eq : entryIntoForceDate = ⟨2014, 7, 7⟩ := by decide

/-- Art. 1(1): last day of the six months from entry into force for the first transmission,
    under Art. 3 of Regulation 1182/71 with the public holidays `hol`. -/
def firstDeadline (hol : List Date) : Date := periodEndDate hol entryIntoForceDate (.months 6)

/-- Art. 1(1): with no public holiday on that day, the first transmission was due by
    7 January 2015 (a Wednesday). -/
theorem firstDeadline_eq : firstDeadline [] = ⟨2015, 1, 7⟩ := by decide

/-- Art. 1(1): the first calendar year with an annual transmission, the year after the one in
    which the six-month period ends. -/
def firstAnnualYear (hol : List Date) : Nat := (firstDeadline hol).year + 1

/-- Art. 1(1): the first annual transmission was due by 30 June 2016, not 2015. -/
theorem firstAnnualYear_eq : firstAnnualYear [] = 2016 := by decide

/-- Art. 1(1): counting the day of entry into force would end the six months on
    6 January 2015, which gives the same first annual year. -/
theorem firstAnnualYear_other_reading :
    (periodEndDate [] ⟨2014, 7, 6⟩ (.months 6)) = ⟨2015, 1, 6⟩ ∧
    (periodEndDate [] ⟨2014, 7, 6⟩ (.months 6)).year + 1 = firstAnnualYear [] := by decide

/-- Art. 1(1): the annual transmission of year `y` is due by 30 June of that year. -/
def annualDeadline (y : Nat) : Date := ⟨y, 6, 30⟩

/-- Art. 1(2): an annual transmission describes the provisions in force on 1 March. -/
def annualReferenceDate (y : Nat) : Date := ⟨y, 3, 1⟩

/-! ## Transmissions (Arts. 1 and 2(1)(b)) -/

/-- Art. 2(1)(b): first, voluntary or annual transmission (with its year). -/
inductive Kind where
  /-- Art. 1(1) and (2). -/
  | first
  /-- Art. 1(3). -/
  | voluntary
  /-- Art. 1(1) and (2). -/
  | annual (year : Nat)
  deriving DecidableEq, Repr

/-- Art. 1(2): the date on which the reported provisions must be in force; a voluntary
    transmission (Art. 1(3)) has none. -/
def referenceDate : Kind → Option Date
  | .first => some entryIntoForceDate
  | .voluntary => none
  | .annual y => some (annualReferenceDate y)

/-- Art. 1: a transmission of kind `k` made on `d` is in time. Assumption: an annual
    transmission is made on or after its reference date (Art. 1(2)); a first or voluntary one
    on or after entry into force. -/
def timely (hol : List Date) (k : Kind) (d : Date) : Bool :=
  match k with
  | .first => decide (entryIntoForceDate ≤ d) && decide (d ≤ firstDeadline hol)
  | .voluntary => decide (entryIntoForceDate ≤ d)
  | .annual y =>
    decide (firstAnnualYear hol ≤ y) && decide (annualReferenceDate y ≤ d) &&
      decide (d ≤ annualDeadline y)

/-- Art. 1(1): there is no annual transmission for 2015, whatever its date. -/
theorem no_annual_2015 (d : Date) : timely [] (.annual 2015) d = false := by
  simp [timely, firstAnnualYear_eq]

/-- Art. 1(1) and Art. 59(2) of Directive 2016/2341: meeting the annual deadlines of this
    Regulation means updating at least every two years, as the Directive requires: each annual
    deadline falls before the second anniversary of the previous one. -/
theorem annual_within_two_years (y : Nat) :
    annualDeadline (y + 1) < ⟨y + maxUpdateIntervalYears, 6, 30⟩ := by
  apply Date.toDays_lt_of_key_lt
  · simp [annualDeadline, Date.Valid, daysInMonth]
  · simp [Date.Valid, daysInMonth, maxUpdateIntervalYears]
  · simp [annualDeadline, Date.key, maxUpdateIntervalYears]

/-- Art. 1(1) and Art. 59(2) of Directive 2016/2341: the first annual deadline also falls
    within two years of the first one. -/
theorem first_annual_within_two_years :
    annualDeadline (firstAnnualYear []) < (firstDeadline []).addMonths 24 := by decide

/-! ## The template (Annex) -/

/-- Annex: a line of the template list, with the provision of Directive 2003/41/EC that it
    corresponds to. -/
structure Line where
  code : Nat
  article : Nat
  paragraph : Option Nat
  deriving DecidableEq, Repr

/-- Annex: the lines of the template list on which provisions are reported. Codes 30, 60, 70,
    80, 90, 100 and 110 are headings whose lines follow. -/
def templateLines : List Line := [
  ⟨10, 7, none⟩,      -- activities of an institution
  ⟨20, 8, none⟩,      -- legal separation from sponsoring undertakings
  ⟨31, 9, some 1⟩, ⟨32, 9, some 2⟩, ⟨33, 9, some 3⟩, ⟨34, 9, some 4⟩, ⟨35, 9, some 5⟩,
  ⟨40, 10, none⟩,     -- annual accounts and annual reports
  ⟨50, 12, none⟩,     -- statement of investment policy principles
  ⟨61, 13, some 1⟩, ⟨62, 13, some 2⟩,
  ⟨71, 14, some 1⟩, ⟨72, 14, some 2⟩, ⟨73, 14, some 3⟩, ⟨74, 14, some 4⟩, ⟨75, 14, some 5⟩,
  ⟨81, 15, some 1⟩, ⟨82, 15, some 2⟩, ⟨83, 15, some 3⟩, ⟨84, 15, some 4⟩, ⟨85, 15, some 5⟩,
  ⟨86, 15, some 6⟩,
  ⟨91, 16, some 1⟩, ⟨92, 16, some 2⟩, ⟨93, 16, some 3⟩,
  ⟨101, 17, some 1⟩, ⟨102, 17, some 2⟩, ⟨103, 17, some 3⟩,
  ⟨111, 18, some 1⟩, ⟨112, 18, some 2⟩, ⟨113, 18, some 3⟩, ⟨114, 18, some 4⟩,
  ⟨115, 18, some 5⟩, ⟨116, 18, some 6⟩, ⟨117, 18, some 7⟩,
  ⟨120, 19, none⟩]    -- management and custody

/-- Annex: a code of the template list. -/
def isTemplateCode (c : Nat) : Bool := templateLines.any (·.code == c)

/-- Annex and recital 5: the list follows Arts. 7 to 19 of Directive 2003/41/EC, except Art. 11
    (information to members and beneficiaries); Arts. 17a to 17d (solvency margin, guarantee
    fund) are reached through Art. 17(2) (recital 7). Each code appears once. -/
theorem templateLines_articles :
    templateLines.length = 36 ∧ (templateLines.map (·.code)).Nodup ∧
    (templateLines.map (·.article)).eraseDups = [7, 8, 9, 10, 12, 13, 14, 15, 16, 17, 18, 19] :=
  by decide

/-! ## Content of a transmission (Art. 2) -/

/-- Art. 2(1)(d) to (g) and Art. 2(2): one reported provision. -/
structure Entry where
  /-- Annex code of the line; `none` for the category "Other" (Art. 2(2)). -/
  code : Option Nat
  /-- Art. 2(1)(f): official names and numbers of the acts, with sections or articles. -/
  references : List String
  /-- Art. 2(1)(g): hyperlink to the full text, "where available". -/
  hyperlink : Option String
  /-- Art. 2(1)(d): the structural types the provision applies to; empty for all. -/
  structuralTypes : List String
  /-- Art. 2(1)(e): territorial scope of the provision. -/
  territorialScope : Option String
  deriving DecidableEq, Repr

/-- Art. 2(1) and (3): a completed template transmitted by a competent authority to EIOPA. -/
structure Report where
  /-- Art. 2(1)(a): name of the competent authority. -/
  authority : String
  /-- Art. 2(1)(a): name of the Member State. -/
  memberState : String
  /-- Art. 2(1)(a): date of transmission to EIOPA. -/
  transmitted : Date
  /-- Art. 2(1)(b). -/
  kind : Kind
  /-- Art. 2(1)(c): the transmission relates to insurance undertakings under Art. 4 of
      Directive 2003/41/EC. -/
  insurance : Bool
  /-- Art. 2(1)(c): the type of insurance undertaking under national legislation. -/
  insuranceType : Option String
  /-- Art. 2(1)(d): more than one structural type of IORP in the Member State. -/
  severalStructuralTypes : Bool
  /-- Art. 2(1)(d): names of the structural types. -/
  structuralTypeNames : List String
  /-- Art. 2(1)(e): the reported provisions apply to different territories. -/
  differentTerritories : Bool
  /-- Art. 2(1)(f), (g) and Art. 2(2). -/
  entries : List Entry
  /-- Art. 2(3): submitted in electronic format. -/
  electronic : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1)(a): authority and Member State named. -/
def Report.headerComplete (r : Report) : Bool := r.authority != "" && r.memberState != ""

/-- Art. 2(1)(c): "yes" with the type of undertaking, or "no" with none. -/
def Report.insuranceOk (r : Report) : Bool :=
  match r.insurance, r.insuranceType with
  | true, some t => t != ""
  | false, none => true
  | _, _ => false

/-- Art. 2(1)(d): "yes" with at least two distinct named types, or "no" with none; a provision
    restricted to some types names declared types only. -/
def Report.structuralOk (r : Report) : Bool :=
  (if r.severalStructuralTypes then
    decide (2 ≤ r.structuralTypeNames.length) && r.structuralTypeNames.all (· != "") &&
      decide r.structuralTypeNames.Nodup
  else r.structuralTypeNames.isEmpty) &&
  r.entries.all (fun e => e.structuralTypes.all (r.structuralTypeNames.contains ·))

/-- Art. 2(1)(e): with territorial differences every provision states its scope; without,
    none does. -/
def Report.territorialOk (r : Report) : Bool :=
  r.entries.all fun e =>
    match e.territorialScope with
    | some s => r.differentTerritories && s != ""
    | none => !r.differentTerritories

/-- Art. 2(1)(f), (g) and Art. 2(2): a provision is reported on a line of the template list or
    under "Other", with at least one reference; a hyperlink, if given, is not empty. -/
def Entry.ok (e : Entry) : Bool :=
  (match e.code with
    | some c => isTemplateCode c
    | none => true) &&
  !e.references.isEmpty && e.references.all (· != "") && e.hyperlink != some ""

/-- Art. 2: the completed template meets every requirement of form. -/
def Report.wellFormed (r : Report) : Bool :=
  r.headerComplete && r.insuranceOk && r.structuralOk && r.territorialOk &&
    !r.entries.isEmpty && r.entries.all Entry.ok && r.electronic

/-- Arts. 1 and 2: the transmission conforms to the Regulation. -/
def conforms (hol : List Date) (r : Report) : Bool :=
  r.wellFormed && timely hol r.kind r.transmitted

/-- Art. 2(1)(f), assumption: lines of the template list on which nothing is reported. -/
def Report.blankLines (r : Report) : List Nat :=
  (templateLines.map (·.code)).filter fun c => !r.entries.any (·.code == some c)

/-- Art. 2(2): a provision outside the template list is reported only under "Other": an entry
    under a code that is not in the list never conforms. -/
theorem unlisted_code_rejected (hol : List Date) (r : Report) (e : Entry) (c : Nat)
    (he : e ∈ r.entries) (hc : e.code = some c) (hn : isTemplateCode c = false) :
    conforms hol r = false := by
  have : Entry.ok e = false := by simp [Entry.ok, hc, hn]
  have hall : r.entries.all Entry.ok = false := by
    rw [List.all_eq_false]
    exact ⟨e, he, by simp [this]⟩
  simp [conforms, Report.wellFormed, hall]

/-! ## Schedule (Art. 1(1)) -/

/-- Art. 1(1): the transmissions due on or before `asOf`, first and annual. -/
def dueBy (hol : List Date) (asOf : Date) : List Kind :=
  (if firstDeadline hol ≤ asOf then [.first] else []) ++
    (((List.range (asOf.year + 1 - firstAnnualYear hol)).map (firstAnnualYear hol + ·)).filter
      (fun y => decide (annualDeadline y ≤ asOf))).map .annual

/-- Art. 1(1): every transmission due by `asOf` has been made, in time and in conformity. -/
def compliant (hol : List Date) (reports : List Report) (asOf : Date) : Bool :=
  (dueBy hol asOf).all fun k => reports.any fun r => r.kind == k && conforms hol r

/-- Art. 1(1): at the end of 2015 only the first transmission was due. -/
theorem dueBy_end_2015 : dueBy [] ⟨2015, 12, 31⟩ = [.first] := by decide

/-- Art. 1(1): the transmissions due by 12 December 2026, the first and ten annual ones. -/
theorem dueBy_2026 :
    dueBy [] ⟨2026, 12, 12⟩ = .first :: (List.range 11).map (fun i => .annual (2016 + i)) :=
  by decide

end EuLaw.Finance.IORPPrudentialReporting
