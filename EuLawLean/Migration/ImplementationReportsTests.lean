import EuLawLean.Migration.ImplementationReports

/-! Tests for Commission Implementing Regulation (EU) No 799/2014. -/

namespace EuLaw.Migration.ImplementationReports

open EuLaw.Time

-- Art. 1: both reports use the model and go through the electronic system.
#guard usesModel .annual == true
#guard usesModel .final == true
#guard submittedElectronically true == true
#guard submittedElectronically false == false

-- Art. 2: entry into force.
#guard published == (⟨2014, 7, 25⟩ : Date)
#guard entryIntoForce == (⟨2014, 7, 26⟩ : Date)

end EuLaw.Migration.ImplementationReports
