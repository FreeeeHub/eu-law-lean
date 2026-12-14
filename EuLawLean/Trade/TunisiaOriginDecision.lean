import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Application of an EEC-Tunisia Cooperation Council Decision: Regulation (EEC) No 561/79

Source: Council Regulation (EEC) No 561/79 of 5 March 1979 on the application of EEC-Tunisia
Cooperation Council Decision No 3/78 amending the Protocol on the definition of the concept of
originating products and methods of administrative cooperation to the Cooperation Agreement
between the European Economic Community and the Republic of Tunisia, OJ L 80, 31.3.1979, p. 44,
ELI <http://data.europa.eu/eli/reg/1979/561/oj>, original text 31979R0561 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: Decision No 3/78 of the EEC-Tunisia Cooperation Council applies in the Community, its
  text being annexed.
* Art. 2: entry into force on the third day following publication, application from 1 January
  1979.

Assumptions: the content of the origin rules is that of the annexed Decision and is not
modelled; only its application and the dates are.
-/

namespace EuLaw.Trade.TunisiaOriginDecision

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Application of the Decision (Art. 1) -/

/-- Art. 1: the Decision is numbered 3/78. -/
def decisionNumber : String := "3/78"

/-- Art. 1: the Decision applies only if its text is annexed to the Regulation. -/
def applies (annexed : Bool) : Bool := annexed

/-- Art. 1: with the annexed text the Decision applies. -/
theorem applies_when_annexed : applies true = true := rfl

/-- Art. 1: without it, it does not. -/
theorem not_applies_without_text : applies false = false := rfl

/-! ## Entry into force and application (Art. 2) -/

/-- Art. 2: entry into force on the third day following publication, under Regulation 1182/71. -/
def entryDate (hol : List Date) (publication : Date) : Nat :=
  periodEnd hol publication (.days 3)

/-- Art. 2: entry into force is at least three days after publication. -/
theorem entryDate_ge (hol : List Date) (d : Date) : d.toDays + 3 ≤ entryDate hol d := by
  unfold entryDate
  exact days_le_periodEnd hol d 3

/-- Art. 2: application from 1 January 1979. -/
def applicationDate : Date := ⟨1979, 1, 1⟩

/-- Art. 2: the OJ of 31 March 1979. -/
def publication : Date := ⟨1979, 3, 31⟩

/-- Art. 2: the Decision applies from a date earlier than its publication, so retroactively. -/
theorem retroactive : applicationDate.toDays < publication.toDays := by decide

/-- Art. 2: a date in 1979 after application but before publication is covered. -/
theorem march_covered : applicationDate.toDays ≤ (⟨1979, 3, 30⟩ : Date).toDays := by decide

/-- Art. 2: a date in 1978 is not covered. -/
theorem december_1978_not_covered : ¬ (applicationDate.toDays ≤ (⟨1978, 12, 31⟩ : Date).toDays) := by
  decide

end EuLaw.Trade.TunisiaOriginDecision
