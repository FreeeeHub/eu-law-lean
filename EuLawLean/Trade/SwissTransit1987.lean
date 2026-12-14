import EuLawLean.Trade.Conclusion

/-!
# Amendment of the EEC-Switzerland transit Agreement and Decision No 1/87: Regulation (EEC) No
3443/87

Source: Council Regulation (EEC) No 3443/87 of 19 October 1987 concerning the conclusion of an
Agreement in the form of an exchange of letters on the amendment of the Agreement between the
European Economic Community and the Swiss Confederation on the application of the rules on
Community transit and concerning the application in the Community of Decision No 1/87 of the
EEC-Switzerland Joint Committee, OJ L 332, 23.11.1987, p. 108, ELI
<http://data.europa.eu/eli/reg/1987/3443/oj>, original text 31987R3443 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the Exchange of Letters amending the transit Agreement is approved on behalf of the
  Community; its text is in Annex A.
* Art. 2: the President of the Council designates the person empowered to sign the Agreement so
  as to bind the Community.
* Art. 3: Decision No 1/87 of the Joint Committee, amending the Agreement and its Appendices, is
  applicable in the Community; its text is in Annex B.
* Art. 4: entry into force on the day following publication in the Official Journal; binding in
  its entirety and directly applicable in all Member States.

Assumption: the Agreement, the Decision and the Appendices are not modelled; entry into force
is the day after publication (OJ of 23 November 1987), so 24 November 1987.
-/

namespace EuLaw.Trade.SwissTransit1987

open EuLaw.Time EuLaw.Institutions.OfficialJournal EuLaw.Trade.Conclusion

/-! ## The Regulation (Arts. 1, 2 and 4) -/

/-- Art. 1: the instrument approved is the Exchange of Letters amending the transit
    Agreement. -/
inductive Instrument where
  /-- The EEC-Switzerland Agreement on the application of the rules on Community transit. -/
  | transitAgreement
  deriving DecidableEq, Repr

/-- Art. 2: the action of the Council President. -/
inductive Action where
  /-- Designate the person empowered to sign so as to bind the Community. -/
  | designateSignatory
  /-- Give the notification of completion of procedures (not used here). -/
  | notifyCompletion
  deriving DecidableEq, Repr

/-- Arts. 1, 2 and 4: the Regulation, published on 23 November 1987, entering into force on the
    day following publication. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1987, 11, 23⟩
  commencement := some .dayFollowing
  approved := .transitAgreement
  action := .designateSignatory
  mandate := .authorised

/-- Art. 4: the Regulation enters into force on 24 November 1987. -/
theorem effective_eq : regulation.effective = ⟨1987, 11, 24⟩ := by decide

/-- Art. 1: the transit Agreement is approved. -/
theorem approves_agreement : regulation.approves .transitAgreement ⟨1987, 11, 24⟩ = true := by
  decide

/-- Art. 1: it is not approved before the Regulation takes effect. -/
theorem not_approved_before : regulation.approves .transitAgreement ⟨1987, 11, 23⟩ = false := by
  decide

/-- Art. 2: the President may designate the signatory once the Regulation is in force. -/
theorem mandate_designate :
    regulation.presidentialMandate .transitAgreement ⟨1987, 11, 24⟩ .designateSignatory =
      some .authorised := by
  decide

/-- Art. 2: no mandate for the notification action. -/
theorem no_notification_mandate :
    regulation.presidentialMandate .transitAgreement ⟨1987, 11, 24⟩ .notifyCompletion = none := by
  decide

/-- Art. 2: the mandate is authorised, not required. -/
theorem mandate_is_authorised : regulation.mandate = .authorised := rfl

/-! ## Decision No 1/87 (Art. 3) -/

/-- Art. 3: the number of the Joint Committee Decision made applicable in the Community. -/
def decisionNumber : Nat := 1

/-- Art. 3: a Decision is applicable in the Community only if it is No 1/87. -/
def decisionApplicable (n : Nat) : Bool := n == decisionNumber

/-- Art. 3: Decision No 1/87 is applicable. -/
theorem decision_one_applicable : decisionApplicable 1 = true := rfl

/-- Art. 3: another Decision is not made applicable by this Regulation. -/
theorem other_decision_not_applicable : decisionApplicable 2 = false := rfl

/-- Arts. 1 and 3: the two Annexes, A (the Agreement) and B (the Decision). -/
def annexes : List String := ["A", "B"]

/-- Arts. 1 and 3: there are two Annexes. -/
theorem annex_count : annexes.length = 2 := rfl

/-- Arts. 1 and 3: Annex A holds the Agreement. -/
theorem annex_a : "A" ∈ annexes := by decide

end EuLaw.Trade.SwissTransit1987
