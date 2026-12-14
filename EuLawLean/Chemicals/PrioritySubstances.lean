import EuLawLean.Time.Calendar

/-!
# First list of priority substances: Commission Regulation (EC) No 1179/94

Source: Commission Regulation (EC) No 1179/94 of 25 May 1994 concerning the first list of
priority substances as foreseen under Council Regulation (EEC) No 793/93, OJ L 131, 26.5.1994,
p. 3, ELI <http://data.europa.eu/eli/reg/1994/1179/oj>, original text 31994R1179 (never
consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): the list of priority substances is the Annex.
* Art. 1(2): for each substance, the Member State responsible for its evaluation is designated
  in the Annex.
* Art. 2: entry into force on the 20th day following publication (OJ, 26 May 1994, so 15 June
  1994).

Assumptions:
- The Annex is a dynamic data set: `sampleEntries` gives a few entries from it, not the whole
  list.
- The responsible Member State is a field of each entry.

Not modelled: the risk evaluation itself and the content of Regulation 793/93.
-/

namespace EuLaw.Chemicals.PrioritySubstances

open EuLaw.Time

/-- Art. 1: an entry of the priority list. -/
structure Entry where
  /-- The substance (name or identifier). -/
  substance : String
  /-- The Member State responsible for the evaluation, as designated in the Annex. -/
  responsible : Option String
  deriving DecidableEq, Repr

/-- Annex: a sample of entries (benzene, trichloroethylene, naphthalene, phenol), with their
    responsible Member States. -/
def sampleEntries : List Entry :=
  [⟨"benzene", some "D"⟩,
   ⟨"trichloroethylene", some "UK"⟩,
   ⟨"naphthalene", some "UK"⟩,
   ⟨"phenol", some "D"⟩]

/-- Art. 1(2): every listed substance has a responsible Member State. -/
def hasResponsible (e : Entry) : Bool :=
  e.responsible.isSome

/-- Art. 1(2): the sample entries all have a responsible Member State. -/
theorem sample_all_responsible (e : Entry) (h : e ∈ sampleEntries) : hasResponsible e = true := by
  simp [sampleEntries] at h
  rcases h with rfl | rfl | rfl | rfl <;> rfl

/-- Art. 1(1): a substance is listed when the list contains it. -/
def listed (substance : String) : Bool :=
  sampleEntries.any (fun e => e.substance == substance)

/-- Art. 1(1): benzene is listed. -/
theorem benzene_listed : listed "benzene" = true := by decide

/-- Art. 1(1): a substance absent from the sample is not listed there. -/
theorem other_not_listed : listed "ethanol" = false := by decide

/-- Art. 1(2): the responsible Member State of a listed substance. -/
def responsibleFor (substance : String) : Option String :=
  (sampleEntries.find? (fun e => e.substance == substance)).bind Entry.responsible

/-- Art. 1(2): benzene is evaluated by Germany. -/
theorem benzene_responsible : responsibleFor "benzene" = some "D" := by decide

/-- Art. 1(2): trichloroethylene is evaluated by the United Kingdom. -/
theorem trichloroethylene_responsible : responsibleFor "trichloroethylene" = some "UK" := by
  decide

/-- Art. 2: publication on 26 May 1994. -/
def published : Date := ⟨1994, 5, 26⟩

/-- Art. 2: the twentieth day following publication. -/
def entryIntoForce : Date := published.addDays 20

/-- Art. 2: 15 June 1994. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨1994, 6, 15⟩ := by decide

end EuLaw.Chemicals.PrioritySubstances
