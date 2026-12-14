import EuLawLean.Trade.Conclusion

/-!
# Amendment of the EEC-Switzerland transit Agreement: Regulation (EEC) No 161/82

Source: Council Regulation (EEC) No 161/82 of 19 January 1982 on the conclusion of the Agreement
in the form of an exchange of letters on the amendment of the Agreement between the European
Economic Community and the Swiss Confederation on the application of the rules on Community
transit, OJ L 19, 27.1.1982, p. 1, ELI <http://data.europa.eu/eli/reg/1982/161/oj>, original
text 31982R0161 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the Exchange of Letters amending the transit Agreement is approved on behalf of the
  Community, its text attached.
* Art. 2: the President of the Council designates the person empowered to sign the Agreement so
  as to bind the Community.
* Art. 3: rights and obligations arising before 1 July 1982 and expressed in European units of
  account continue to be administered under the definition applied before that date.
* Art. 4: entry into force on the day following publication in the Official Journal.

Assumption: the Agreement is not modelled; the Regulation's entry into force is the day after
publication (OJ of 27 January 1982), so 28 January 1982.
-/

namespace EuLaw.Trade.SwissTransit1982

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

/-- Arts. 1, 2 and 4: the Regulation, published on 27 January 1982, entering into force on the
    day following publication. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1982, 1, 27⟩
  commencement := some .dayFollowing
  approved := .transitAgreement
  action := .designateSignatory
  mandate := .authorised

/-- Art. 4: the Regulation enters into force on 28 January 1982. -/
theorem effective_eq : regulation.effective = ⟨1982, 1, 28⟩ := by decide

/-- Art. 1: the transit Agreement is approved. -/
theorem approves_agreement : regulation.approves .transitAgreement ⟨1982, 1, 28⟩ = true := by
  decide

/-- Art. 1: it is not approved before the Regulation takes effect. -/
theorem not_approved_before : regulation.approves .transitAgreement ⟨1982, 1, 27⟩ = false := by
  decide

/-- Art. 2: the President may designate the signatory once the Regulation is in force. -/
theorem mandate_designate :
    regulation.presidentialMandate .transitAgreement ⟨1982, 1, 28⟩ .designateSignatory =
      some .authorised := by
  decide

/-- Art. 2: no mandate for the notification action. -/
theorem no_notification_mandate :
    regulation.presidentialMandate .transitAgreement ⟨1982, 1, 28⟩ .notifyCompletion = none := by
  decide

/-! ## The unit of account (Art. 3) -/

/-- Art. 3: the cut-off date, 1 July 1982. -/
def unitOfAccountCutoff : Date := ⟨1982, 7, 1⟩

/-- Art. 3: rights and obligations arising before the cut-off stay under the old definition. -/
def usesOldDefinition (arose : Date) : Bool :=
  decide (arose.toDays < unitOfAccountCutoff.toDays)

/-- Art. 3: an obligation arising on 30 June 1982 uses the old definition. -/
theorem old_definition_before : usesOldDefinition ⟨1982, 6, 30⟩ = true := by decide

/-- Art. 3: one arising on 1 July 1982 no longer does. -/
theorem new_definition_on_cutoff : usesOldDefinition ⟨1982, 7, 1⟩ = false := by decide

/-- Art. 3: the Regulation enters into force well before the cut-off. -/
theorem entry_before_cutoff : regulation.effective.toDays < unitOfAccountCutoff.toDays := by
  decide

end EuLaw.Trade.SwissTransit1982
