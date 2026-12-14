import EuLawLean.Time.Calendar

/-!
# Models for implementation reports: Commission Implementing Regulation (EU) No 799/2014

Source: Commission Implementing Regulation (EU) No 799/2014 of 24 July 2014 establishing models
for annual and final implementation reports pursuant to Regulation (EU) No 514/2014, OJ L 219,
25.7.2014, p. 4, ELI <http://data.europa.eu/eli/reg_impl/2014/799/oj>, original text 32014R0799
(never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the model for the annual and final implementation reports is in the Annex, and they
  are submitted through the electronic data exchange system of Implementing Regulation (EU)
  No 802/2014.
* Art. 2: entry into force on the day following publication (OJ, 25 July 2014, so 26 July 2014).

Assumptions:
- The two report types are an enumeration; the content of the Annex is not modelled.

Not modelled: the sections of the Annex (programme objectives, common indicators, financial
implementation) beyond the single model.
-/

namespace EuLaw.Migration.ImplementationReports

open EuLaw.Time

/-- Art. 1: the two reports. -/
inductive ReportType where
  | annual
  | final
  deriving DecidableEq, Repr

/-- Art. 1: the model of the Annex applies to both reports. -/
def usesModel (_ : ReportType) : Bool :=
  true

/-- Art. 1: the annual report uses the model. -/
theorem annual_uses_model : usesModel .annual = true := rfl

/-- Art. 1: the final report uses the model. -/
theorem final_uses_model : usesModel .final = true := rfl

/-- Art. 1: submission through the electronic data exchange system. -/
def submittedElectronically (electronic : Bool) : Bool :=
  electronic

/-- Art. 1: no submission outside the electronic system. -/
theorem no_paper_submission : submittedElectronically false = false := rfl

/-- Art. 1: the electronic submission is valid. -/
theorem electronic_submission : submittedElectronically true = true := rfl

/-- Art. 2: publication on 25 July 2014. -/
def published : Date := ⟨2014, 7, 25⟩

/-- Art. 2: entry into force on the day following publication. -/
def entryIntoForce : Date := published.addDays 1

/-- Art. 2: 26 July 2014. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2014, 7, 26⟩ := by decide

end EuLaw.Migration.ImplementationReports
