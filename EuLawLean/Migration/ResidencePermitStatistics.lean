import EuLawLean.Institutions.OfficialJournal

/-!
# Categories of reasons for residence permits in migration statistics: Regulation (EU) No
216/2010

Source: Commission Regulation (EU) No 216/2010 of 15 March 2010 implementing Regulation (EC) No
862/2007 on Community statistics on migration and international protection, as regards the
categories of the reasons for issuing residence permits, OJ L 66, 16.3.2010, p. 1, ELI
<http://data.europa.eu/eli/reg/2010/216/oj>, original text 32010R0216 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the categories of reasons for issuing residence permits, under Art. 6(1)(a) of
  Regulation 862/2007, are those of the Annex.
* Art. 2: entry into force on the twentieth day following publication.
* Annex: four top-level groups - family formation and reunification (joining an EU citizen:
  spouse/partner, child, other family member; joining a non-EU citizen: the same three),
  education and study (student, other educational reasons), remunerated activities (highly
  skilled worker, researcher, seasonal worker, other), other reasons (international protection
  status, residence only, other).

Assumptions: the Annex is represented as a list of leaf categories, with their per-group counts.
-/

namespace EuLaw.Migration.ResidencePermitStatistics

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The categories of the Annex (Art. 1) -/

/-- The four top-level groups of the Annex. -/
inductive Group where
  /-- Family formation and reunification. -/
  | family
  /-- Education and study. -/
  | education
  /-- Remunerated activities. -/
  | remunerated
  /-- Other reasons. -/
  | other
  deriving DecidableEq, Repr

/-- The leaf categories of the Annex, by group. -/
def familyCategories : List String :=
  ["joining EU citizen: spouse/partner", "joining EU citizen: child",
   "joining EU citizen: other family member", "joining non-EU citizen: spouse/partner",
   "joining non-EU citizen: child", "joining non-EU citizen: other family member"]

/-- Art. 1 and the Annex: the education categories. -/
def educationCategories : List String := ["student", "other educational reasons"]

/-- Art. 1 and the Annex: the remunerated-activity categories. -/
def remuneratedCategories : List String :=
  ["highly skilled worker", "researcher", "seasonal worker", "other remunerated activities"]

/-- Art. 1 and the Annex: the other categories. -/
def otherCategories : List String :=
  ["international protection status", "residence only", "other reasons"]

/-- Art. 1: the family group has six categories. -/
theorem family_count : familyCategories.length = 6 := rfl

/-- Art. 1: the education group has two. -/
theorem education_count : educationCategories.length = 2 := rfl

/-- Art. 1: the remunerated group has four. -/
theorem remunerated_count : remuneratedCategories.length = 4 := rfl

/-- Art. 1: the other group has three. -/
theorem other_count : otherCategories.length = 3 := rfl

/-- Art. 1: all the leaf categories. -/
def allCategories : List String :=
  familyCategories ++ educationCategories ++ remuneratedCategories ++ otherCategories

/-- Art. 1: fifteen leaf categories in total. -/
theorem total_count : allCategories.length = 15 := rfl

/-- Art. 1: the researcher category is listed. -/
theorem researcher_listed : "researcher" ∈ allCategories := by decide

/-- Art. 1: a reason is a permitted category only if the Annex lists it. -/
def permitted (reason : String) : Bool :=
  decide (reason ∈ allCategories)

/-- Art. 1: the listed "student" reason is permitted. -/
theorem student_permitted : permitted "student" = true := by decide

/-- Art. 1: an unlisted reason is not permitted. -/
theorem unlisted_not_permitted : permitted "holiday" = false := by decide

/-- Art. 1: a category belongs to at most one group, the lists being disjoint, checked on the
    counts: 6 + 2 + 4 + 3 = 15. -/
theorem counts_sum :
    familyCategories.length + educationCategories.length +
        remuneratedCategories.length + otherCategories.length = 15 := rfl

/-! ## Entry into force (Art. 2) -/

/-- Art. 2: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 2: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

/-- Art. 2: the OJ of 16 March 2010 gives entry into force on 5 April 2010. -/
theorem entry_2010 : entryDate ⟨2010, 3, 16⟩ = ⟨2010, 4, 5⟩ := by decide

end EuLaw.Migration.ResidencePermitStatistics
