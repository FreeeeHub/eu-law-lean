import EuLawLean.Time.Calendar

/-!
# High-risk third countries: Commission Delegated Regulation (EU) 2016/1675

Source: Commission Delegated Regulation (EU) 2016/1675 of 14 July 2016 supplementing Directive
(EU) 2015/849 by identifying high-risk third countries with strategic deficiencies, OJ L 254,
20.9.2016, p. 1, ELI <http://data.europa.eu/eli/reg_del/2016/1675/oj>, consolidated version
02016R1675-20260129 (13 amendments), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the list of high-risk third countries is in the Annex. The Annex groups them by
  FATF status: (I) political commitment and action plan, (II) technical assistance under a
  public statement, (III) ongoing and substantial risks under a public statement, and
  (IV) FATF membership suspended.
* Art. 2: entry into force on the third day following publication (OJ, 20 September 2016, so
  23 September 2016).

Assumptions:
- The Annex list is dynamic: the entries in `sampleEntries` are those of the consolidated text
  used and are illustrative of each group, not a definitive list.
- A country's presence is read from the Annex list.

Not modelled: the consequences of listing in Directive 2015/849 (enhanced customer due
diligence), which belong to the Directive's module.

A keyword note: `public` is a Lean keyword, so the group names avoid it.
-/

namespace EuLaw.Finance.HighRiskThirdCountries

open EuLaw.Time

/-- Art. 1 and Annex: the four groups of the list. -/
inductive ListingGroup where
  /-- I: political commitment and a FATF action plan. -/
  | politicalCommitment
  /-- II: technical assistance under a FATF public statement. -/
  | technicalAssistance
  /-- III: ongoing and substantial risks under a FATF public statement. -/
  | ongoingRisks
  /-- IV: FATF membership suspended. -/
  | suspendedMembership
  deriving DecidableEq, Repr

/-- Art. 1 and Annex: the four groups I to IV. -/
def listingGroups : List ListingGroup :=
  [.politicalCommitment, .technicalAssistance, .ongoingRisks, .suspendedMembership]

/-- Art. 1 and Annex: four groups. -/
theorem listingGroups_length : listingGroups.length = 4 := rfl

/-- A high-risk third country entry. -/
structure Entry where
  country : String
  group : ListingGroup
  deriving DecidableEq, Repr

/-- Annex: one entry per group, from the consolidated text of 29 January 2026 (the list is
    updated by delegated regulation, so these are examples of each group). -/
def sampleEntries : List Entry :=
  [⟨"Afghanistan", .politicalCommitment⟩,
   ⟨"Iran", .technicalAssistance⟩,
   ⟨"Democratic People's Republic of Korea", .ongoingRisks⟩,
   ⟨"Russian Federation", .suspendedMembership⟩]

/-- Art. 1: a country is high-risk when the Annex lists it. -/
def isHighRisk (entries : List Entry) (country : String) : Bool :=
  entries.any (fun e => e.country == country)

/-- Art. 1: Afghanistan is listed in the sample. -/
theorem afghanistan_listed : isHighRisk sampleEntries "Afghanistan" = true := by decide

/-- Art. 1: a country absent from the list is not high-risk. -/
theorem switzerland_not_listed : isHighRisk sampleEntries "Switzerland" = false := by decide

/-- Art. 1: every group in the sample is one of the four. -/
theorem sample_groups (e : Entry) (h : e ∈ sampleEntries) : e.group ∈ listingGroups := by
  simp [sampleEntries] at h
  rcases h with rfl | rfl | rfl | rfl <;> decide

/-- Art. 1: every listed country, whatever its group, is high-risk. -/
def requiresEnhancedDueDiligence (_ : ListingGroup) : Bool :=
  true

/-- Art. 1: every group triggers enhanced due diligence. -/
theorem all_groups_due_diligence (g : ListingGroup) : requiresEnhancedDueDiligence g = true :=
  rfl

/-- Art. 2: publication on 20 September 2016. -/
def published : Date := ⟨2016, 9, 20⟩

/-- Art. 2: the third day following publication. -/
def entryIntoForce : Date := published.addDays 3

/-- Art. 2: 23 September 2016. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2016, 9, 23⟩ := by decide

end EuLaw.Finance.HighRiskThirdCountries
