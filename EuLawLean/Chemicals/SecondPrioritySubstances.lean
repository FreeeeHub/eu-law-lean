import EuLawLean.Time.Calendar

/-!
# Second list of priority substances: Commission Regulation (EC) No 2268/95

Source: Commission Regulation (EC) No 2268/95 of 27 September 1995 concerning the second list of
priority substances as foreseen under Council Regulation (EEC) No 793/93, OJ L 231, 28.9.1995,
p. 18, ELI <http://data.europa.eu/eli/reg/1995/2268/oj>, original text 31995R2268 (never
consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): the second list of priority substances is the Annex, after the first list of
  Regulation 1179/94.
* Art. 1(2): for each substance, the Member State responsible for its evaluation is designated
  in the Annex.
* Art. 2: entry into force on the 20th day following publication (OJ, 28 September 1995, so
  18 October 1995).

Assumptions:
- The Annex is a dynamic data set: `sampleEntries` gives a few entries from it, not the whole
  list.

Not modelled: the risk evaluation itself and the content of Regulation 793/93.
-/

namespace EuLaw.Chemicals.SecondPrioritySubstances

open EuLaw.Time

/-- Art. 1: an entry of the priority list. -/
structure Entry where
  /-- The substance. -/
  substance : String
  /-- The Member State responsible for the evaluation, as designated in the Annex. -/
  responsible : Option String
  deriving DecidableEq, Repr

/-- Annex: a sample of entries (o-anisidine, propan-1-ol, toluene, chloroform). -/
def sampleEntries : List Entry :=
  [⟨"o-anisidine", some "A"⟩,
   ⟨"propan-1-ol", some "D"⟩,
   ⟨"toluene", some "DK"⟩,
   ⟨"chloroform", some "F"⟩]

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

/-- Art. 1(1): toluene is listed. -/
theorem toluene_listed : listed "toluene" = true := by decide

/-- Art. 1(1): a substance absent from the sample is not listed there. -/
theorem other_not_listed : listed "ethanol" = false := by decide

/-- Art. 1(2): the responsible Member State of a listed substance. -/
def responsibleFor (substance : String) : Option String :=
  (sampleEntries.find? (fun e => e.substance == substance)).bind Entry.responsible

/-- Art. 1(2): toluene is evaluated by Denmark. -/
theorem toluene_responsible : responsibleFor "toluene" = some "DK" := by decide

/-- Art. 1(2): chloroform is evaluated by France. -/
theorem chloroform_responsible : responsibleFor "chloroform" = some "F" := by decide

/-- Art. 2: publication on 28 September 1995. -/
def published : Date := ⟨1995, 9, 28⟩

/-- Art. 2: the twentieth day following publication. -/
def entryIntoForce : Date := published.addDays 20

/-- Art. 2: 18 October 1995. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨1995, 10, 18⟩ := by decide

end EuLaw.Chemicals.SecondPrioritySubstances
