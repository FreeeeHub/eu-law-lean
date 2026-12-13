import EuLawLean.Time.Calendar

/-!
# Models for the payment of the annual balance: Commission Implementing Regulation (EU) 2015/377

Source: Commission Implementing Regulation (EU) 2015/377 of 2 March 2015 establishing the models
for the documents required for the payment of the annual balance pursuant to Regulation (EU)
No 514/2014, OJ L 64, 7.3.2015, p. 17, ELI
<http://data.europa.eu/eli/reg_impl/2015/377/oj>, consolidated version 02015R0377-20170426,
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the request for payment of the annual balance uses the models of Annexes I to IV.
* Art. 2: entry into force on the day following publication (OJ, 7 March 2015, so 8 March 2015).

Assumptions:
- The Annexes are an enumeration; their form fields are not modelled.

Not modelled: the content of the Annexes (accounts, project information, special cases,
certification), beyond the requirement that all four be used.
-/

namespace EuLaw.Migration.PaymentBalanceModels

open EuLaw.Time

/-- Art. 1: the four Annexes. -/
inductive Annex where
  | i
  | ii
  | iii
  | iv
  deriving DecidableEq, Repr

/-- Art. 1: Annexes I to IV. -/
def annexes : List Annex := [.i, .ii, .iii, .iv]

/-- Art. 1: four Annexes. -/
theorem annexes_length : annexes.length = 4 := rfl

/-- Art. 1: every Annex is one of the models. -/
theorem mem_annexes (a : Annex) : a ∈ annexes := by
  cases a <;> decide

/-- Art. 1: the documents presented with a request for payment. -/
structure PaymentRequest where
  annexI : Bool
  annexII : Bool
  annexIII : Bool
  annexIV : Bool
  deriving DecidableEq, Repr

/-- Art. 1: the request uses all four models. -/
def complete (r : PaymentRequest) : Bool :=
  r.annexI && r.annexII && r.annexIII && r.annexIV

/-- Art. 1: a request missing an Annex is incomplete. -/
theorem incomplete_if_missing (r : PaymentRequest) (h : r.annexI = false) :
    complete r = false := by
  simp [complete, h]

/-- Art. 1: a request with all four Annexes is complete. -/
theorem complete_all : complete ⟨true, true, true, true⟩ = true := rfl

/-- Art. 2: publication on 7 March 2015. -/
def published : Date := ⟨2015, 3, 7⟩

/-- Art. 2: entry into force on the day following publication. -/
def entryIntoForce : Date := published.addDays 1

/-- Art. 2: 8 March 2015. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2015, 3, 8⟩ := by decide

end EuLaw.Migration.PaymentBalanceModels
