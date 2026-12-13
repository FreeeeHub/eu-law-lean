import EuLawLean.Time.Calendar

/-!
# Information and publicity measures: Commission Implementing Regulation (EU) No 1049/2014

Source: Commission Implementing Regulation (EU) No 1049/2014 of 30 July 2014 on technical
characteristics of information and publicity measures pursuant to Regulation (EU) No 514/2014,
OJ L 291, 7.10.2014, p. 9, ELI <http://data.europa.eu/eli/reg_impl/2014/1049/oj>, original text
32014R1049 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: every information and publicity measure for beneficiaries, potential beneficiaries
  and the general public includes (a) the European Union emblem, with a reference to the Union,
  (b) a reference to the Fund supporting the project, and (c) a statement highlighting the added
  value of the Union contribution. For small promotional items, points (a) and (c) do not apply.
* Art. 2: entry into force on the day following publication (OJ, 7 October 2014, so
  8 October 2014).

Assumptions:
- Whether an item is a small promotional item is a Boolean input.

Not modelled: the graphic standards of the Annex (colours, geometry, heraldic description),
beyond the requirement that they are followed.
-/

namespace EuLaw.Migration.InformationPublicity

open EuLaw.Time

/-- Art. 1: the required elements of a measure. -/
inductive Element where
  /-- (a): the Union emblem and a reference to the Union. -/
  | emblemAndUnionReference
  /-- (b): a reference to the Fund supporting the project. -/
  | fundReference
  /-- (c): a statement on the added value of the Union contribution. -/
  | addedValueStatement
  deriving DecidableEq, Repr

/-- Art. 1: the three elements (a) to (c). -/
def elements : List Element :=
  [.emblemAndUnionReference, .fundReference, .addedValueStatement]

/-- Art. 1: three elements. -/
theorem elements_length : elements.length = 3 := rfl

/-- Art. 1: the elements required, the small promotional items being exempt from (a) and
    (c). -/
def required (smallPromotional : Bool) : Element → Bool
  | .emblemAndUnionReference => !smallPromotional
  | .fundReference => true
  | .addedValueStatement => !smallPromotional

/-- Art. 1: the Fund reference is required even on small promotional items. -/
theorem fund_reference_always (s : Bool) : required s .fundReference = true := rfl

/-- Art. 1: on small promotional items, the emblem and the statement are not required. -/
theorem small_items_exempt (e : Element) (h : e ≠ .fundReference) : required true e = false := by
  cases e with
  | emblemAndUnionReference => rfl
  | fundReference => exact absurd rfl h
  | addedValueStatement => rfl

/-- Art. 1: on other measures, all three elements are required. -/
theorem all_required (e : Element) : required false e = true := by
  cases e <;> rfl

/-- Art. 2: publication on 7 October 2014. -/
def published : Date := ⟨2014, 10, 7⟩

/-- Art. 2: entry into force on the day following publication. -/
def entryIntoForce : Date := published.addDays 1

/-- Art. 2: 8 October 2014. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2014, 10, 8⟩ := by decide

end EuLaw.Migration.InformationPublicity
