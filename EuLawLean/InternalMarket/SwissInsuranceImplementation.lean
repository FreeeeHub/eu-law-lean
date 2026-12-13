import EuLawLean.Time.Reg1182_71

/-!
# Implementation of the EEC-Switzerland insurance Agreement: Directive 91/371/EEC

Source: Council Directive 91/371/EEC of 20 June 1991 on the implementation of the Agreement
between the European Economic Community and the Swiss Confederation concerning direct
insurance other than life assurance, OJ L 205, 27.7.1991, p. 48, ELI
<http://data.europa.eu/eli/dir/1991/371/oj>, original text 31991L0371 (never consolidated),
retrieved from CELLAR.

The Directive aligns national law with the Agreement, which gives Swiss insurance undertakings
headquartered in Switzerland treatment different from that of agencies and branches of
third-country undertakings under Title III of Directive 73/239/EEC. The coordinated rules must
take effect on the same date in all Member States, and the Agreement enters into force on the
first day of the calendar year following the exchange of instruments of approval.

Checked figures and rules:
* Art. 1: national provisions amended within 24 months of notification.
* Art. 2: the amendments do not come into force before the Agreement does.
* Art. 3: addressed to the Member States.
* Recital: the Agreement enters into force on the first day of the calendar year following the
  exchange of instruments of approval.

Assumptions:
* The date of notification and the date of exchange of instruments are inputs.
* The Agreement text itself is not modelled.
-/

namespace EuLaw.InternalMarket.SwissInsuranceImplementation

open EuLaw.Time EuLaw.Time.Reg1182_71

/-- Art. 1: twenty-four months from notification. -/
def transpositionMonths : Nat := 24

/-- Art. 1: the last day for amending national provisions, under Regulation 1182/71. -/
def transpositionDeadline (hol : List Date) (notified : Date) : Nat :=
  periodEnd hol notified (.months transpositionMonths)

/-- Art. 1: the period ends no earlier than 24 months after notification. -/
theorem transpositionDeadline_ge (hol : List Date) (notified : Date) :
    (notified.addMonths 24).toDays ≤ transpositionDeadline hol notified := by
  unfold transpositionDeadline transpositionMonths
  exact lastDay_le_periodEnd hol notified (.months 24)

/-- Recital: the Agreement enters into force on the first day of the calendar year following
    the exchange of instruments of approval. -/
def agreementEntryIntoForce (exchange : Date) : Date :=
  ⟨exchange.year + 1, 1, 1⟩

/-- Recital: entry into force is on 1 January. -/
theorem agreementEntry_month_day (exchange : Date) :
    (agreementEntryIntoForce exchange).month = 1 ∧ (agreementEntryIntoForce exchange).day = 1 :=
  ⟨rfl, rfl⟩

/-- Art. 2: the national amendments come into force only from the Agreement's entry into
    force. -/
def amendmentsInForce (agreementInForce : Bool) : Bool :=
  agreementInForce

/-- Art. 2: before the Agreement is in force, the amendments are not. -/
theorem amendments_not_before_agreement : amendmentsInForce false = false := rfl

/-- Art. 2: once the Agreement is in force, the amendments may be. -/
theorem amendments_after_agreement : amendmentsInForce true = true := rfl

/-- Art. 3: the addressees are the Member States alone. -/
def addressed (target : String) : Bool := target == "Member States"

/-- Art. 3: a Member State is an addressee. -/
theorem addressed_member_state : addressed "Member States" = true := rfl

end EuLaw.InternalMarket.SwissInsuranceImplementation
