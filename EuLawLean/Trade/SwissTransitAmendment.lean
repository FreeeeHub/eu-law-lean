import EuLawLean.Trade.Conclusion

/-!
# Amendment of the EEC-Switzerland transit Agreement: Regulation (EEC) No 1291/77

Source: Council Regulation (EEC) No 1291/77 of 14 June 1977 on the conclusion of the Agreement
in the form of an Exchange of Letters on the amendment of the Agreement between the European
Economic Community and the Swiss Confederation on the application of the rules on Community
transit and on the implementation of Decision No 1/77 of the Joint Committee set up under that
Agreement, OJ L 151, 20.6.1977, p. 1, ELI <http://data.europa.eu/eli/reg/1977/1291/oj>,
original text 31977R1291 (never consolidated), retrieved from CELLAR.

The Exchange of Letters amends the transit Agreement signed on 23 November 1972 and follows
recommendation 1/77 of the Joint Committee.

Checked figures and rules:
* Art. 1: the Agreement in the form of an Exchange of Letters is approved on behalf of the
  Community; its text is in Annex 1.
* Art. 2: the President of the Council designates the person empowered to sign the Agreement so
  as to bind the Community.
* Art. 3: Decision No 1/77 of the Joint Committee takes effect in the Community at the same
  time as the Agreement; its text is in Annex 2.
* Art. 4: entry into force on the day following publication in the Official Journal; binding in
  its entirety and directly applicable in all Member States.

Assumptions:
* The amended transit Agreement and the two Annexes are not modelled.
* Entry into force is the day after publication (20 June 1977), so 21 June 1977.
-/

namespace EuLaw.Trade.SwissTransitAmendment

open EuLaw.Time EuLaw.Institutions.OfficialJournal EuLaw.Trade.Conclusion

/-! ## The instrument and the presidential mandate (Arts. 1 and 2) -/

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

/-- Arts. 1, 2 and 4: the Regulation, published on 20 June 1977 (OJ L 151), entering into
    force on the day following publication. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1977, 6, 20⟩
  commencement := some .dayFollowing
  approved := .transitAgreement
  action := .designateSignatory
  mandate := .authorised

/-- Art. 4: the Regulation enters into force on 21 June 1977. -/
theorem effective_eq : regulation.effective = ⟨1977, 6, 21⟩ := by decide

/-- Art. 1: the transit Agreement is approved. -/
theorem approves_agreement : regulation.approves .transitAgreement ⟨1977, 6, 21⟩ = true := by
  decide

/-- Art. 1: it is not approved before the Regulation takes effect. -/
theorem not_approved_before : regulation.approves .transitAgreement ⟨1977, 6, 20⟩ = false := by
  decide

/-- Art. 2: the President may designate the signatory once the Regulation is in force. -/
theorem mandate_designate :
    regulation.presidentialMandate .transitAgreement ⟨1977, 6, 21⟩ .designateSignatory =
      some .authorised := by
  decide

/-- Art. 2: the mandate is authorised, not required. -/
theorem mandate_is_authorised :
    regulation.mandate = .authorised := rfl

/-! ## Decision No 1/77 (Art. 3) -/

/-- Art. 3: the Decision takes effect only from the date of effect of the Agreement. -/
def decisionEffective (agreementDate day : Date) : Bool :=
  decide (agreementDate ≤ day)

/-- Art. 3: the Decision does not take effect before the Agreement. -/
theorem not_effective_before (agreementDate day : Date) (h : day < agreementDate) :
    decisionEffective agreementDate day = false := by
  unfold decisionEffective
  have : ¬ agreementDate ≤ day := fun hle => Nat.not_le_of_lt h hle
  simp [this]

/-- Art. 3: the Decision takes effect on the day of the Agreement. -/
theorem effective_same_day (agreementDate : Date) :
    decisionEffective agreementDate agreementDate = true := by
  unfold decisionEffective
  simp only [decide_eq_true_eq]
  exact Nat.le_refl _

/-- Arts. 1 and 3: the two Annexes, Annex 1 (the Agreement) and Annex 2 (the Decision). -/
def annexes : List Nat := [1, 2]

/-- Arts. 1 and 3: there are two Annexes. -/
theorem annex_count : annexes.length = 2 := rfl

end EuLaw.Trade.SwissTransitAmendment
