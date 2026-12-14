import EuLawLean.Time.Calendar

/-!
# Prüm II: Regulation (EU) 2024/982

Source: Regulation (EU) 2024/982 of the European Parliament and of the Council of 13 March 2024
on the automated search and exchange of data for police cooperation (the Prüm II Regulation),
OJ L, 2024/982, 5.4.2024, ELI <http://data.europa.eu/eli/reg/2024/982/oj>, original text
32024R0982 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the framework for searching and exchanging information, covering automated searches
  of DNA profiles, dactyloscopic data, certain vehicle registration data, facial images and
  police records, and the exchange of core data after a confirmed match.
* Art. 2: purpose, cross-border police cooperation respecting fundamental rights, and searches
  for missing persons or on humanitarian grounds and identification of human remains where
  national law empowers the authorities (Art. 29).
* Art. 3: scope over national databases, subject to Directive 2016/680, Regulations 2018/1725,
  2016/794 or 2016/679.
* Art. 4(15): biometric data are DNA profiles, dactyloscopic data and facial images.
* Art. 4(17) and (18): a match is a correspondence found by automated comparison; the data with
  which it occurred is the candidate.
* Art. 81: entry into force on the twentieth day following publication (OJ, 5 April 2024, so
  25 April 2024).

Assumptions:
- The categories are enumerations; the data themselves are not modelled.
- Whether a correspondence exists is a Boolean input.

Not modelled: the detailed search rules for each data category (Arts. 5 to 30), implementing
measures (Art. 31), availability (Art. 32), justification (Art. 33), the router and EPRIS
(Arts. 34 to 46), core data exchange (Art. 47), Europol access (Arts. 48, 49), the data
protection articles beyond the purpose (Arts. 50 to 63), responsibilities (Arts. 64 to 67),
amendments (Arts. 68 to 71), reporting (Art. 72), costs (Art. 73), notifications (Art. 74),
start of operations (Art. 75), transitional provisions (Art. 76), committee and advisory group
(Arts. 77, 78), handbook (Art. 79) and monitoring (Art. 80).
-/

namespace EuLaw.CriminalProcedure.PrumII

open EuLaw.Time

/-! ## Searched data (Arts. 1 and 4) -/

/-- Art. 1(a): the data categories open to automated search. -/
inductive SearchableData where
  | dna
  | dactyloscopic
  | vehicleRegistration
  | facialImage
  | policeRecords
  deriving DecidableEq, Repr

/-- Art. 1(a): the five categories. -/
def searchableData : List SearchableData :=
  [.dna, .dactyloscopic, .vehicleRegistration, .facialImage, .policeRecords]

/-- Art. 1(a): five categories. -/
theorem searchableData_length : searchableData.length = 5 := rfl

/-- Art. 4(15): biometric data are DNA profiles, dactyloscopic data and facial images. -/
inductive BiometricData where
  | dna
  | dactyloscopic
  | facialImage
  deriving DecidableEq, Repr

/-- Art. 4(15): the three kinds of biometric data. -/
def biometricData : List BiometricData := [.dna, .dactyloscopic, .facialImage]

/-- Art. 4(15): three kinds. -/
theorem biometricData_length : biometricData.length = 3 := rfl

/-- Art. 1(a): the searchable category of each kind of biometric data. -/
def BiometricData.toSearchable : BiometricData → SearchableData
  | .dna => .dna
  | .dactyloscopic => .dactyloscopic
  | .facialImage => .facialImage

/-- Art. 1(a): every kind of biometric data is searchable. -/
theorem biometric_searchable (b : BiometricData) : b.toSearchable ∈ searchableData := by
  cases b <;> decide

/-! ## Match and core data (Arts. 1 and 4) -/

/-- Art. 4(17): a match is a correspondence found by automated comparison. -/
def isMatch (correspondence : Bool) : Bool :=
  correspondence

/-- Art. 1(b): core data are exchanged after a confirmed match. -/
def exchangeCoreData (confirmedMatch : Bool) : Bool :=
  confirmedMatch

/-- Art. 1(b): no core data without a confirmed match. -/
theorem no_core_without_match : exchangeCoreData false = false := rfl

/-- Art. 1(b): a confirmed match allows the exchange. -/
theorem core_after_match : exchangeCoreData true = true := rfl

/-- Art. 4(18): a candidate exists only if there is a match. -/
def candidate (match_ : Bool) : Bool :=
  match_

/-- Art. 4(18): no candidate without a match. -/
theorem no_candidate_without_match : candidate false = false := rfl

/-! ## Roles (Art. 4) -/

/-- Art. 4(19) and (20): the two Member States of a search. -/
inductive Role where
  | requesting
  | requested
  deriving DecidableEq, Repr

/-- Art. 4(19): the requesting Member State conducts the search. -/
def conductsSearch : Role → Bool
  | .requesting => true
  | .requested => false

/-- Art. 4(19) and (20): only the requesting Member State searches. -/
theorem requesting_searches : conductsSearch .requesting = true := rfl

/-! ## Missing persons and human remains (Art. 2) -/

/-- Art. 2, second paragraph: a search for a missing person or an identification of human
    remains needs a ground and a power under national law. -/
def missingPersonSearch (criminalInvestigation humanitarian authorisedUnderNationalLaw : Bool) :
    Bool :=
  (criminalInvestigation || humanitarian) && authorisedUnderNationalLaw

/-- Art. 2: no search without power under national law. -/
theorem no_search_without_power (a b : Bool) : missingPersonSearch a b false = false := by
  cases a <;> cases b <;> rfl

/-- Art. 2: with the power, a humanitarian ground suffices. -/
theorem humanitarian_search : missingPersonSearch false true true = true := rfl

/-! ## Data protection instruments (Art. 3) -/

/-- The instruments referred to by Art. 3. -/
inductive ProtectionInstrument where
  | dir2016_680
  | reg2018_1725
  | reg2016_794
  | reg2016_679
  deriving DecidableEq, Repr

/-- Art. 3: the four instruments. -/
def protectionInstruments : List ProtectionInstrument :=
  [.dir2016_680, .reg2018_1725, .reg2016_794, .reg2016_679]

/-- Art. 3: four instruments. -/
theorem protectionInstruments_length : protectionInstruments.length = 4 := rfl

/-! ## Entry into force (Art. 81) -/

/-- OJ publication on 5 April 2024. -/
def published : Date := ⟨2024, 4, 5⟩

/-- Art. 81: the twentieth day following publication. -/
def entryIntoForce : Date := published.addDays 20

/-- Art. 81: 25 April 2024. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2024, 4, 25⟩ := by decide

end EuLaw.CriminalProcedure.PrumII
