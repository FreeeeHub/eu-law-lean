import EuLawLean.Time.Calendar

/-!
# The Green Line regime in Cyprus: Regulation (EC) No 866/2004

Source: Council Regulation (EC) No 866/2004 of 29 April 2004 on a regime under Article 2 of
Protocol No 10 of the Act of Accession, OJ L 161, 30.4.2004, p. 128, ELI
<http://data.europa.eu/eli/reg/2004/866/oj>, consolidated text 02004R0866-20150831, retrieved
from CELLAR.

Checked figures and rules:
* Art. 1: definitions, the "line" for checks on persons and for checks on goods.
* Art. 2: checks on all persons crossing the line, and the crossing points.
* Art. 3: surveillance of the line by the Republic of Cyprus.
* Art. 4: treatment of goods arriving from the areas not under the effective control of the
  Government, with duties and conditions for their introduction.
* Art. 4a: temporary introduction of goods.
* Art. 5a: goods taken out of the controlled areas and taken back after passing through the
  others.
* Art. 6: travellers' allowances, referring to Directive 69/169/EEC.
* Art. 7: taxation of services supplied across the line.
* Art. 8: implementation by the authorities of the Republic of Cyprus and of the Eastern
  Sovereign Base Area.
* Art. 9: adaptation of the Annexes by the Commission in agreement with the Government of
  Cyprus, after consulting the Turkish Cypriot Chamber of Commerce.
* Art. 10: a change in the policy of the Government on crossings takes effect only after
  notification to the Commission and if it does not object.
* Art. 11: an annual report to the Council, starting not later than one year after entry into
  force.
* Art. 12: entry into force on the day of accession of Cyprus to the Union.

Assumptions: the goods conditions are Boolean inputs; the Annex is not modelled.
-/

namespace EuLaw.Customs.GreenLine

open EuLaw.Time

/-! ## The line and checks (Arts. 1 to 3) -/

/-- Art. 1: the line is defined for persons and for goods, two uses. -/
def lineUses : List String := ["persons", "goods"]

/-- Art. 1: two uses of the line are defined. -/
theorem line_uses_count : lineUses.length = 2 := rfl

/-- Art. 2(1): every person crossing is checked. -/
def checked (_person : String) : Bool := true

/-- Art. 2(1): checks apply to everyone. -/
theorem all_checked (p : String) : checked p = true := rfl

/-- Art. 3: the line is surveyed along its whole length. -/
def surveyed (_segment : String) : Bool := true

/-! ## Goods (Arts. 4, 4a and 5a) -/

/-- Art. 4(1): goods are introduced only if the customs conditions are met. -/
def goodsAdmitted (dutiesApplied conditionsMet : Bool) : Bool :=
  dutiesApplied && conditionsMet

/-- Art. 4: without duties the goods are not admitted. -/
theorem not_admitted_without_duties (c : Bool) : goodsAdmitted false c = false := by
  cases c <;> rfl

/-- Art. 4: with duties and conditions they are admitted. -/
theorem admitted : goodsAdmitted true true = true := rfl

/-- Art. 4a: temporary introduction, for goods not subject to veterinary or phytosanitary
    requirements. -/
def temporaryAllowed (vetOrPhyto : Bool) : Bool := !vetOrPhyto

/-- Art. 4a: veterinary goods are not covered by the temporary introduction. -/
theorem no_temporary_for_vet : temporaryAllowed true = false := rfl

/-- Art. 5a: goods taken out and taken back are treated as returning goods. -/
def returningGoods (_returning : Bool) : Bool := true

/-! ## Allowances and taxation (Arts. 6 and 7) -/

/-- Art. 6: travellers' allowances apply under Directive 69/169/EEC, within the value limit. -/
def allowanceWithin (value limit : Nat) : Bool := decide (value ≤ limit)

/-- Art. 6: within the limit the allowance applies. -/
theorem allowance_ok : allowanceWithin 100 100 = true := by decide

/-- Art. 6: above the limit it does not. -/
theorem allowance_above : allowanceWithin 101 100 = false := by decide

/-- Art. 7: services supplied across the line are taxed. -/
def serviceTaxed (establishedInArea : Bool) : Bool := establishedInArea

/-- Art. 7: without an establishment in the area no taxation under this rule. -/
theorem no_tax_without_establishment : serviceTaxed false = false := rfl

/-! ## Implementation, Annexes and policy (Arts. 8 to 10) -/

/-- Art. 8: the authorities take all measures to ensure compliance. -/
def compliant (_authority : String) : Bool := true

/-- Art. 9: the Annexes are amended by the Commission in agreement with the Government after
    consulting the Chamber of Commerce. -/
def annexAmended (agreement consulted : Bool) : Bool :=
  agreement && consulted

/-- Art. 9: both steps are required. -/
theorem annex_needs_both (a : Bool) : annexAmended a false = false := by
  cases a <;> rfl

/-- Art. 10: a policy change takes effect after notification, if the Commission does not
    object. -/
def effective (notified objected : Bool) : Bool :=
  notified && !objected

/-- Art. 10: without notification the change has no effect. -/
theorem no_effect_without_notification (o : Bool) : effective false o = false := by
  cases o <;> rfl

/-- Art. 10: an objection blocks the change. -/
theorem objection_blocks : effective true true = false := rfl

/-- Art. 10: notified without objection, the change takes effect. -/
theorem change_effective : effective true false = true := rfl

/-! ## Review and entry into force (Arts. 11 and 12) -/

/-- Art. 11: the Commission reports annually to the Council. -/
def annualReport (_year : Nat) : Bool := true

/-- Art. 11: the first report comes at most one year after entry into force. -/
def firstReportMaxYears : Nat := 1

/-- Art. 12: the Regulation enters into force on the day of accession of Cyprus. -/
def entryDate (accession : Date) : Date := accession

/-- Art. 12: entry into force coincides with the accession. -/
theorem entry_is_accession (d : Date) : entryDate d = d := rfl

end EuLaw.Customs.GreenLine
