import EuLawLean.Copyright.Marrakesh

/-!
# Marrakesh Directive 2017/1564 and Regulation 2017/1563: tests

Scenarios: a Braille library in France producing and lending copies across the Union, a parent
making an audio version for a dyslexic child, exports to Canada and the United States, an import
from Australia, a national compensation scheme. Entities, people and tariffs are invented; the
Treaty dates are those of `sampleParties` (WIPO notifications).
-/

namespace EuLaw.Copyright.MarrakeshTests

open EuLaw.Time EuLaw.Copyright.Marrakesh

/-! ## Dates -/

#guard entryIntoForce = ⟨2017, 10, 10⟩
#guard directiveApplies ⟨2018, 10, 11⟩
#guard !directiveApplies ⟨2018, 10, 10⟩
#guard regulationApplies ⟨2018, 10, 12⟩
#guard !regulationApplies ⟨2018, 10, 11⟩
/- The evaluation came 792 days after its deadline. -/
#guard reviewPresented.toDays - reviewDue.toDays = 792
#guard scopeReportDue < reviewDue

/-! ## Persons and works -/

def blindReader : Person := { blind := true }
def dyslexicChild : Person :=
  { perceptualOrReadingDisability := true, unableToReadSubstantiallySame := true }
def dyslexicButReads : Person := { perceptualOrReadingDisability := true }
def armless : Person := { physicalReadingInability := true }
def deafReader : Person := { otherDisability := true }
def parent : Person := {}

#guard isBeneficiary blindReader
#guard isBeneficiary dyslexicChild
#guard !isBeneficiary dyslexicButReads
#guard isBeneficiary armless
#guard !isBeneficiary deafReader
#guard isBeneficiary { blindReader with otherDisability := true }

def novel : Work := { form := .book }
def audiobook : Work := { form := .book, medium := .audio }
def score : Work := { form := .notation }
def textbookFigure : Work := { form := .illustration, relatedIllustration := true }
def poster : Work := { form := .illustration }
def documentary : Work := { form := .film }
def draft : Work := { form := .otherWriting, publiclyAvailable := false }

#guard covered novel && covered audiobook && covered score && covered textbookFigure
#guard !covered poster && !covered documentary && !covered draft

/-! ## Entities -/

/-- A recognised French association producing Braille and DAISY books. -/
def braille : Entity := { establishedIn := "FR", authorisedOrRecognised := true }
/-- A German public library for the blind: second limb, no recognition. -/
def blindLibraryDE : Entity :=
  { establishedIn := "DE", publicOrNonProfitOrg := true, primaryActivityOrMission := true }
/-- A commercial publisher: not an authorised entity. -/
def publisher : Entity := { establishedIn := "FR", nonProfitBasis := false }
def cnib : Entity := { establishedIn := "CA", authorisedOrRecognised := true }
def visionAU : Entity := { establishedIn := "AU", authorisedOrRecognised := true }
def hypothetical : Entity := { establishedIn := "XX", authorisedOrRecognised := true }

#guard isUnionEntity braille && isUnionEntity blindLibraryDE
#guard !isAuthorisedEntity publisher
#guard isAuthorisedEntity cnib && !isUnionEntity cnib

/-! ## Making and disseminating copies in the Union (Directive Arts. 3 and 4) -/

def d2025 : Date := ⟨2025, 3, 3⟩

def parentCopy : Use :=
  { actor := .onBehalf parent dyslexicChild, act := .makeCopy, work := novel, date := d2025 }
def brailleCopy : Use := { actor := .entity braille, act := .makeCopy, work := novel, date := d2025 }
def lendToBerlin : Use :=
  { actor := .entity braille, act := .lend, work := novel, date := d2025,
    recipient := .person blindReader "DE" }
def sendToLibraryDE : Use :=
  { actor := .entity braille, act := .distribute, work := score, date := d2025,
    recipient := .entity blindLibraryDE }

#guard permittedInUnion parentCopy
#guard permittedInUnion brailleCopy
#guard permittedInUnion lendToBerlin
#guard permittedInUnion sendToLibraryDE
/- A contract term in the e-book licence cannot exclude the copy (Art. 3(5)). -/
#guard lawful sampleParties { brailleCopy with contractExcludes := true }
/- No check of commercial availability (recital 14). -/
#guard lawful sampleParties { brailleCopy with work := { novel with commerciallyAccessible := true } }
/- Failures: no lawful access, before transposition, to a sighted person, for profit, a
   beneficiary lending on, a commercial edition passed on, a publisher. -/
#guard !permittedInUnion { brailleCopy with lawfulAccess := false }
#guard !permittedInUnion { brailleCopy with date := ⟨2018, 1, 15⟩ }
#guard !permittedInUnion { lendToBerlin with recipient := .person parent "DE" }
#guard !permittedInUnion { lendToBerlin with nonProfit := false }
#guard !permittedInUnion { lendToBerlin with actor := .beneficiary blindReader }
#guard !permittedInUnion { lendToBerlin with source := .other }
#guard !permittedInUnion { brailleCopy with actor := .entity publisher }
#guard !permittedInUnion { brailleCopy with work := documentary }
/- A recipient outside the Union is a matter for the Regulation, not the Directive. -/
#guard !permittedInUnion { lendToBerlin with recipient := .person blindReader "CA" }

/-! ## Export and import (Regulation Arts. 3 and 4) -/

def exportCanada : Use :=
  { actor := .entity braille, act := .makeAvailable, work := audiobook, date := d2025,
    recipient := .entity cnib }
def exportUS2018 : Use :=
  { actor := .entity braille, act := .distribute, work := novel, date := ⟨2018, 11, 5⟩,
    recipient := .person blindReader "US" }

#guard exportPermitted sampleParties exportCanada
#guard lawful sampleParties exportCanada
/- The United States became party only on 8 May 2019. -/
#guard !exportPermitted sampleParties exportUS2018
#guard exportPermitted sampleParties { exportUS2018 with date := ⟨2019, 5, 8⟩ }
/- No export to a non-party, no re-export of an imported copy, none by CNIB itself. -/
#guard !exportPermitted sampleParties { exportCanada with recipient := .entity hypothetical }
#guard !exportPermitted sampleParties { exportCanada with source := .importedUnderRegulation }
#guard !exportPermitted sampleParties { exportCanada with actor := .entity cnib }
/- The United Kingdom: a third-country party from 1 January 2021. -/
def exportUK : Use :=
  { exportCanada with recipient := .person blindReader "GB", date := ⟨2021, 1, 4⟩ }

#guard exportPermitted sampleParties exportUK

def importFromAU : Import :=
  { importer := .entity blindLibraryDE, supplier := visionAU, work := audiobook, date := d2025 }

#guard importPermitted sampleParties importFromAU
#guard importPermitted sampleParties { importFromAU with importer := .person dyslexicChild "IT" }
#guard !importPermitted sampleParties { importFromAU with supplier := hypothetical }
#guard !importPermitted sampleParties { importFromAU with importer := .person parent "IT" }
#guard !importPermitted sampleParties { importFromAU with date := ⟨2018, 6, 1⟩ }
/- The imported copy then circulates in the Union (recital 7). -/
def lendImported : Use :=
  { lendToBerlin with
    actor := .entity blindLibraryDE
    recipient := .person blindReader "AT"
    source := .importedUnderRegulation }

#guard permittedInUnion lendImported

/-! ## Compensation (Art. 3(6)) -/

/-- A hypothetical French scheme: EUR 2 per copy, minimal harm for sheet music. -/
def frScheme : CompensationScheme :=
  { state := "FR", tariff := fun _ => 2, minimalHarm := fun w => w.form == .notation }

#guard compensationDue frScheme brailleCopy = 2
#guard compensationDue frScheme lendToBerlin = 2
#guard compensationDue frScheme exportCanada = 2
#guard compensationDue frScheme sendToLibraryDE = 0
#guard compensationDue frScheme parentCopy = 0
#guard compensationDue frScheme { brailleCopy with actor := .entity blindLibraryDE } = 0
#guard compensationDue frScheme { brailleCopy with actor := .entity cnib } = 0

/-! ## Obligations, TPMs and regimes -/

def goodPractices : Practices :=
  { onlyToEligible := true, discouragesUnauthorised := true, dueCareAndRecords := true,
    publishesCompliance := true, respectsDataProtection := true }

#guard goodPractices.compliant
#guard !{ goodPractices with dueCareAndRecords := false }.compliant
#guard obligationsApply braille true false
#guard !obligationsApply braille false false
#guard !obligationsApply publisher true true
#guard logOnlyToEligible sampleParties d2025
  [.person blindReader "DE", .entity blindLibraryDE, .entity cnib]
#guard !logOnlyToEligible sampleParties d2025 [.person blindReader "DE", .person parent "FR"]

#guard tpmMeansRequired { novel with underTPM := true }
#guard !tpmMeansRequired { novel with underTPM := true, onDemandContract := true }

#guard regime false blindReader novel = .mandatoryException
#guard regime true deafReader novel = .optionalNational
#guard regime false deafReader novel = .authorisation
#guard regime true blindReader documentary = .optionalNational
#guard regime false blindReader documentary = .authorisation

-- Art. 1: an accessible copy made without authorisation for a blind reader is within scope.
#guard withinSubjectMatter true true && !withinSubjectMatter false true
-- Art. 6(2): a name received but not forwarded breaches the duty.
#guard ({ receivedByState := ["A"], forwardedToCommission := ["A"], publishedOnline := ["A"] } : InformationFlow).dutiesMet
#guard !({ receivedByState := ["A", "B"], forwardedToCommission := ["A"], publishedOnline := ["A"] } : InformationFlow).dutiesMet
-- Art. 7.
#guard dataProtectionRules.length == 2 && !processingCompliant true false

end EuLaw.Copyright.MarrakeshTests
