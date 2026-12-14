import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Statistical classification of products by activity: Regulation (EC) No 451/2008

Source: Regulation (EC) No 451/2008 of the European Parliament and of the Council of 23 April 2008
establishing a new statistical classification of products by activity (CPA) and repealing
Council Regulation (EEC) No 3696/93, OJ L 145, 4.6.2008, p. 65, ELI
<http://data.europa.eu/eli/reg/2008/451/oj>, consolidated text 02008R0451-20260510,
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the CPA, a common product classification, the word "product" covering goods and
  services, and its application to the statistics classified by products.
* Art. 2: five levels, sections with an alphabetical code, divisions with 2 digits, groups with
  3, classes with 4, subcategories with 5.
* Art. 3: the Commission uses the CPA for its product statistics.
* Art. 4: national classifications, adapted from the subcategories, with more aggregated ones
  being precise aggregations of subcategories.
* Art. 5: Commission activities, explanatory notes, guidelines and correspondence tables.
* Art. 6 and 6a: delegated and implementing acts, the delegation for five years from 26 July
  2019 with a report nine months before its end, and the two-month objection period extended by
  two.
* Art. 7: the Statistical Programme Committee, with the three-month period.
* Art. 8: repeal of Regulation 3696/93 with effect from 1 January 2008.
* Art. 9: entry into force on the 20th day following publication, application from 1 January
  2008.

Assumptions: the content of the Annex classification is data, not modelled; the levels and their
codes are.
-/

namespace EuLaw.Statistics.CPAClassification

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Levels and codes (Art. 2) -/

/-- Art. 2: the five levels of the CPA. -/
inductive Level where
  /-- Sections, alphabetical code. -/
  | section
  /-- Divisions, two digits. -/
  | division
  /-- Groups, three digits. -/
  | group
  /-- Classes, four digits. -/
  | class
  /-- Subcategories, five digits. -/
  | subcategory
  deriving DecidableEq, Repr

/-- Art. 2: the position of a level in the hierarchy. -/
def levelOrder : Level → Nat
  | .section => 0
  | .division => 1
  | .group => 2
  | .class => 3
  | .subcategory => 4

/-- Art. 2: the code width of a level, in characters, the section code being a single letter. -/
def codeWidth : Level → Nat
  | .section => 1
  | .division => 2
  | .group => 3
  | .class => 4
  | .subcategory => 5

/-- Art. 2: a deeper level always has a longer code. -/
theorem deeper_longer {a b : Level} (h : levelOrder a < levelOrder b) : codeWidth a < codeWidth b := by
  cases a <;> cases b <;> simp_all [levelOrder, codeWidth]

/-- Art. 2: the five levels. -/
def levels : List Level := [.section, .division, .group, .class, .subcategory]

/-- Art. 2: five levels are defined. -/
theorem level_count : levels.length = 5 := rfl

/-- Art. 2: the subcategory code has five digits. -/
theorem subcategory_five : codeWidth .subcategory = 5 := rfl

/-- Art. 2: the division code has two digits. -/
theorem division_two : codeWidth .division = 2 := rfl

/-! ## Scope and use (Arts. 1 and 3) -/

/-- Art. 1(2): products are goods or services. -/
inductive ProductKind where
  /-- A good. -/
  | good
  /-- A service. -/
  | service
  deriving DecidableEq, Repr

/-- Art. 1(2): both kinds are products. -/
def isProduct (_k : ProductKind) : Bool := true

/-- Art. 1(2): a service is a product. -/
theorem service_is_product : isProduct .service = true := rfl

/-- Art. 3: the Commission uses the CPA for product statistics. -/
def commissionUses (_code : String) : Bool := true

/-! ## National classifications (Art. 4) -/

/-- Art. 4(2)(a): a more aggregated classification is a precise aggregation of subcategories, with
    at least one subcategory per aggregate. -/
def aggregateValid (subcategories : Nat) : Bool := decide (1 ≤ subcategories)

/-- Art. 4(2)(a): an aggregate of one subcategory is valid. -/
theorem aggregate_one : aggregateValid 1 = true := by decide

/-- Art. 4(2)(a): an empty aggregate is not. -/
theorem aggregate_empty : aggregateValid 0 = false := by decide

/-- Art. 4(1): a national adaptation is based on the subcategories. -/
def adapted (basedOnSubcategories : Bool) : Bool := basedOnSubcategories

/-! ## Commission activities and acts (Arts. 5, 6 and 6a) -/

/-- Art. 5: the Commission publishes explanatory notes, guidelines and correspondence tables. -/
def explanatoryNotes : List String := ["explanatory notes", "guidelines", "correspondence tables"]

/-- Art. 5: three publications are provided. -/
theorem notes_count : explanatoryNotes.length = 3 := rfl

/-- Art. 6: amendments are made by delegated acts. -/
def byDelegatedAct (_act : String) : Bool := true

/-- Art. 6a(2): the delegation starts on 26 July 2019. -/
def delegationFrom : Date := ⟨2019, 7, 26⟩

/-- Art. 6a(2): the delegation lasts five years. -/
def delegationYears : Nat := 5

/-- Art. 6a(2): the report is due nine months before the end. -/
def reportMonthsBeforeEnd : Nat := 9

/-- Art. 6a(2): the report comes before the opposition window. -/
theorem report_before_opposition : 2 < reportMonthsBeforeEnd := by decide

/-- Art. 6a(6): the objection period, two months extended by two. -/
def objectionMonths (extended : Bool) : Nat := if extended then 4 else 2

/-- Art. 6a(6): two months without extension. -/
theorem objection_two : objectionMonths false = 2 := rfl

/-- Art. 6a(6): four months with extension. -/
theorem objection_four : objectionMonths true = 4 := rfl

/-! ## Committee (Art. 7) -/

/-- Art. 7(2): the committee period, three months. -/
def committeeMonths : Nat := 3

/-- Art. 7(2): the end of the period, under Regulation 1182/71. -/
def committeeDeadline (hol : List Date) (start : Date) : Nat :=
  periodEnd hol start (.months committeeMonths)

/-- Art. 7(2): the period lasts at least three months. -/
theorem committee_ge (hol : List Date) (d : Date) :
    (d.addMonths 3).toDays ≤ committeeDeadline hol d := by
  unfold committeeDeadline committeeMonths
  exact lastDay_le_periodEnd hol d (.months 3)

/-- Art. 7: the chairman of the committee does not vote. -/
def voteCount (memberStatesVotes _chairmanVotes : Nat) : Nat := memberStatesVotes

/-! ## Repeal and entry into force (Arts. 8 and 9) -/

/-- Art. 8: Regulation 3696/93 is repealed with effect from 1 January 2008. -/
def repealDate : Date := ⟨2008, 1, 1⟩

/-- Art. 9: the Regulation applies from 1 January 2008. -/
def applicationDate : Date := ⟨2008, 1, 1⟩

/-- Arts. 8 and 9: the repeal and the application take effect on the same day. -/
theorem repeal_eq_application : repealDate = applicationDate := rfl

/-- Art. 9: entry into force on the 20th day following publication, under the Official Journal
    model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 9: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

end EuLaw.Statistics.CPAClassification
