import EuLawLean.IP.BiotechInventions

/-!
# Tests: biotechnological inventions, Directive 98/44/EC

Realistic scenarios checked with `#guard`. Novelty, inventive step, industrial application and
the ordre public assessment of Art. 6(1) are inputs of each case.
-/

namespace EuLaw.IP.BiotechInventionsTests

open EuLaw.Time
open EuLaw.IP.BiotechInventions

/-! ## Dates (Arts. 15 to 17) -/

-- Entry into force on publication, 30 July 1998; transposition and research report 30 July 2000.
#guard entryIntoForce == ⟨1998, 7, 30⟩
#guard researchReportDue == ⟨2000, 7, 30⟩
-- First human rights report 30 July 2005, the fifth 30 July 2025; third annual report 2003.
#guard humanRightsReportDue 1 == ⟨2005, 7, 30⟩
#guard humanRightsReportDue 5 == ⟨2025, 7, 30⟩
#guard annualReportDue 3 == ⟨2003, 7, 30⟩

/-! ## Definitions (Art. 2) -/

-- A plasmid carrying a gene: genetic information, reproduced in a bacterium.
#guard Material.isBiological ⟨true, true⟩
-- A synthetic protein: no genetic information.
#guard !Material.isBiological ⟨false, false⟩
-- Classical breeding (crossing then selection) is essentially biological; inserting a
-- resistance gene is not.
#guard essentiallyBiological [.crossing, .selection, .crossing]
#guard !essentiallyBiological [.crossing, .otherTechnical, .selection]
#guard !essentiallyBiological [.microbiological]

/-! ## Patentability (Arts. 3 to 6) -/

/-- Art. 3(2): an enzyme isolated from a soil bacterium. -/
def isolatedEnzyme : Invention := { subject := .biologicalMaterial .isolated }
/-- Art. 3(2) a contrario: the bacterium as found in soil. -/
def bacteriumInSoil : Invention := { subject := .biologicalMaterial .discoveredInNature }
/-- Art. 4(2): a drought-tolerance trait usable in any wheat variety. -/
def droughtWheat : Invention := { subject := .plantOrAnimal false }
/-- Art. 4(1)(a): a wheat variety. -/
def wheatVariety : Invention := { subject := .plantVariety }
/-- Art. 4(2): a trait confined to one variety. -/
def onlyOneVariety : Invention := { subject := .plantOrAnimal true }
/-- Art. 4(1)(b): crossing and selection only. -/
def broccoliBreeding : Invention := { subject := .productionProcess [.crossing, .selection] }
/-- Art. 4(3): breeding with a transgenic step. -/
def transgenicProcess : Invention :=
  { subject := .productionProcess [.otherTechnical, .crossing, .selection] }

-- Art. 3(2): an enzyme isolated from a soil bacterium is patentable; the bacterium found in soil
-- is a discovery.
#guard isolatedEnzyme.patentable
#guard !bacteriumInSoil.patentable
-- Art. 3(1): an obvious isolation fails.
#guard !({ isolatedEnzyme with inventiveStep := false }).patentable
-- Art. 4: drought-tolerant trait usable in any wheat variety is patentable; the variety is not;
-- nor is a trait confined to one variety.
#guard droughtWheat.patentable && !wheatVariety.patentable && !onlyOneVariety.patentable
-- Art. 4(1)(b), (3): crossing and selection alone are excluded; with a transgenic step they are
-- not.
#guard !broccoliBreeding.patentable && transgenicProcess.patentable

/-- Art. 5(2), (3): an isolated human gene sequence for diagnosis. -/
def brca : Invention := { subject := .humanElement .isolated true }
-- Art. 5(2), (3): an isolated human gene sequence with its diagnostic use disclosed is
-- patentable; without disclosure it is not; the sequence as discovered in the body never is.
#guard brca.patentable
#guard !({ brca with industrialApplicationDisclosed := false }).patentable
#guard !({ brca with subject := .humanElement .discoveredInNature true }).patentable
#guard !Invention.patentable { subject := .humanBody }
-- A recombinant human insulin produced by a technical process.
#guard Invention.patentable { subject := .humanElement .technicallyProduced false }

-- Art. 6(2)(a), (b): cloning and germ-line modification, even new and inventive.
#guard !Invention.patentable { subject := .humanCloning }
#guard !Invention.patentable { subject := .germLineModification }

-- Art. 6(2)(c), C-34/10: neural precursor cells from blastocyst-stage embryos, for research.
/-- Art. 6(2)(c), C-34/10: cells from embryos used for research. -/
def bruestle : EmbryoUse := { organism := .fertilisedOvum, purpose := .scientificResearch }
#guard bruestle.excluded
#guard !Invention.patentable { subject := .embryoUse bruestle }
-- Even though the claims and description do not mention the embryos (C-34/10, point 3).
#guard ({ bruestle with mentionedInDescription := false }).excluded
-- An embryo created by nuclear transfer, for commercial cell lines.
#guard EmbryoUse.excluded { organism := .nuclearTransferOvum }
-- C-364/13: parthenotes without inherent capacity to develop into a human being are not
-- embryos; with that capacity they are.
/-- Art. 6(2)(c), C-364/13: parthenotes without the inherent capacity. -/
def iscParthenote : EmbryoUse := { organism := .parthenote, embryoFinding := false }
#guard !iscParthenote.excluded
#guard Invention.patentable { subject := .embryoUse iscParthenote }
#guard EmbryoUse.excluded { organism := .parthenote, embryoFinding := true }
/-- Recital 42: a therapy applied to the embryo and useful to it. -/
def embryoTherapy : EmbryoUse :=
  { organism := .fertilisedOvum, purpose := .therapeuticOrDiagnosticForEmbryo }
#guard !embryoTherapy.excluded
-- Adult stem cells (no embryo).
#guard !EmbryoUse.excluded { organism := .other }

-- Art. 6(2)(d): an oncomouse-type process: suffering with substantial medical benefit is not
-- caught by Art. 6(2)(d); a cosmetic test animal suffering without benefit is, and so is the
-- resulting animal.
/-- Art. 6(2)(d): a cancer-prone mouse with substantial medical benefit. -/
def oncomouse : Invention := { subject := .animalFromModification ⟨true, true⟩ false }
/-- Art. 6(2)(d): suffering without medical benefit. -/
def cosmeticMouse : Invention := { subject := .animalModification ⟨true, false⟩ }
#guard oncomouse.patentable
#guard !cosmeticMouse.patentable
#guard !Invention.patentable { subject := .animalFromModification ⟨true, false⟩ false }
-- Art. 6(1): the general clause can still exclude it.
#guard !({ oncomouse with contraryToOrdrePublic := true }).patentable
-- Art. 6(1): prohibition by law alone changes nothing.
#guard ({ droughtWheat with prohibitedByLaw := true }).patentable

/-! ## Scope of protection (Arts. 8 to 11) -/

-- Art. 8(1): seeds harvested from a patented transgenic plant, keeping the trait.
#guard extendsTo .biologicalMaterial { derivation := .propagatedFromPatented }
/-- Art. 8(1): progeny that lost the patented trait. -/
def lostTrait : Target := { derivation := .propagatedFromPatented, sameCharacteristics := false }
#guard !extendsTo .biologicalMaterial lostTrait
-- Art. 8(2): material directly obtained by a patented process, and its progeny.
#guard extendsTo .process { derivation := .directlyObtained }
#guard extendsTo .process { derivation := .propagatedFromDirectlyObtained }
-- Art. 9, C-428/08: the soybean gene in living soy plants, not in imported soy meal.
/-- Art. 9: the gene performing its function in the plant. -/
def soyPlant : Target := { incorporatesProduct := true, performsFunction := true }
/-- Art. 9, C-428/08: the gene in soy meal, no longer performing its function. -/
def soyMeal : Target :=
  { incorporatesProduct := true, performsFunction := false, performedPreviously := true }
#guard extendsTo .geneticInformation soyPlant
#guard !extendsTo .geneticInformation soyMeal

-- Art. 10: a grower buys patented seed to grow a crop; the crop grown is not covered, unless he
-- uses it for further propagation.
/-- Art. 10: a crop grown from marketed patented seed. -/
def grown : Target := { derivation := .propagatedFromPatented }
/-- Art. 10: seed sold by the patent holder for growing a crop. -/
def marketedSeed : Marketing := { byHolderOrWithConsent := true, necessaryForApplication := true }
#guard !withinProtection { kind := .biologicalMaterial, target := grown, marketing := some marketedSeed }
/-- Art. 10: the harvest used for further propagation. -/
def resown : Marketing := { marketedSeed with usedForOtherPropagation := true }
#guard withinProtection { kind := .biologicalMaterial, target := grown, marketing := some resown }

-- Art. 11(1) with Art. 14 of Regulation 2100/94: farm-saved wheat seed, own holding.
/-- Art. 11(1): wheat seed sold to a farmer for agricultural use. -/
def wheatSale : PlantSale :=
  { byHolderOrWithConsent := true, forAgriculturalUse := true, saving := { species := .wheat } }
#guard plantPrivilege wheatSale == .equitableRemuneration
#guard plantPrivilege { wheatSale with smallFarmer := true } == .freeOfRemuneration
-- Not for maize (not listed in Art. 14(2) of 2100/94) nor for hybrids.
/-- Art. 11(1): maize, not listed in Art. 14(2) of Regulation 2100/94. -/
def maizeSale : PlantSale := { wheatSale with saving := { species := .other } }
/-- Art. 11(1): a hybrid wheat. -/
def hybridSale : PlantSale := { wheatSale with saving := { species := .wheat, hybridOrSynthetic := true } }
#guard plantPrivilege maizeSale == .notAvailable
#guard plantPrivilege hybridSale == .notAvailable
-- The privilege takes farm-saved seed outside the protection.
#guard !withinProtection { kind := .biologicalMaterial, target := grown, plantSale := some wheatSale }

-- Art. 11(2): a dairy farmer breeding his own herd from patented bulls; selling heifers to a
-- breeding company is not covered.
#guard livestockPrivilege { byHolderOrWithConsent := true, use := .agricultural }
#guard livestockPrivilege { byHolderOrWithConsent := true, use := .madeAvailableForFarming }
#guard !livestockPrivilege { byHolderOrWithConsent := true, use := .saleForCommercialReproduction }
#guard !livestockPrivilege { byHolderOrWithConsent := true, use := .agricultural, withinNationalConditions := false }

/-! ## Compulsory cross-licences (Art. 12) -/

/-- Art. 12(1): a breeder blocked by a prior patent. -/
def breederApp : LicenceApplication :=
  { case := .breederNeedsPatent, blocked := true, contractualLicenceRefused := true,
    significantProgress := true }
#guard breederApp.grantable && breederApp.crossLicence true
-- Art. 12(3)(a): no prior request for a contractual licence.
#guard !({ breederApp with contractualLicenceRefused := false }).grantable
-- Art. 12(3)(b): no significant technical progress.
#guard !({ breederApp with significantProgress := false }).grantable
-- Art. 12(1): beyond what is necessary for the variety.
#guard !({ breederApp with necessary := false }).grantable
-- Art. 12(2): a patent holder blocked by a Community plant variety right goes to the CPVO.
#guard authority .patenteeNeedsVarietyRight true == .cpvoArt29
#guard authority .patenteeNeedsVarietyRight false == .national
#guard authority .breederNeedsPatent true == .national

/-! ## Deposit and access (Arts. 13 and 14) -/

/-- Art. 13: filing date of the application. -/
def filing : Date := ⟨2026, 3, 10⟩
-- Art. 13(1): deposit with an international depositary authority the day before filing.
#guard descriptionAdequate true filing (some { date := ⟨2026, 3, 9⟩ })
#guard descriptionAdequate true filing (some { date := filing })
-- One day late, or without accession number.
#guard !descriptionAdequate true filing (some { date := ⟨2026, 3, 11⟩ })
#guard !descriptionAdequate true filing (some { date := ⟨2026, 3, 9⟩, accessionStated := false })
#guard !descriptionAdequate true filing none
-- The material is publicly available: no deposit needed.
#guard descriptionAdequate false filing none

-- Publication 18 months after filing, grant in 2029.
/-- Art. 13(2): a granted application. -/
def proc : Procedure :=
  { filing := filing, technicalPreparations := ⟨2027, 8, 20⟩, publication := some ⟨2027, 9, 10⟩,
    grant := some ⟨2029, 5, 2⟩ }
#guard proc.access ⟨2027, 1, 1⟩ == .authorisedPersonsOnly
#guard proc.access ⟨2028, 1, 1⟩ == .anyone
#guard proc.access ⟨2030, 1, 1⟩ == .anyone
-- Art. 13(2)(b): expert solution requested in time; a request after the preparations fails.
#guard ({ proc with expertRequest := some ⟨2027, 8, 1⟩ }).access ⟨2028, 1, 1⟩ == .independentExpertOnly
#guard ({ proc with expertRequest := some ⟨2027, 8, 25⟩ }).access ⟨2028, 1, 1⟩ == .anyone
-- Art. 13(2)(c): revoked in 2031, access stays open.
#guard ({ proc with revocation := some ⟨2031, 1, 1⟩ }).access ⟨2032, 1, 1⟩ == .anyone
-- Art. 13(4): withdrawn in 2028 with a timely request: expert only until 10 March 2046.
/-- Art. 13(4): a withdrawn application with a timely request. -/
def withdrawn : Procedure :=
  { proc with
    grant := none
    refusedOrWithdrawn := some ⟨2028, 2, 1⟩
    expertRequestOnRefusal := some ⟨2026, 3, 10⟩ }
#guard withdrawn.access ⟨2046, 3, 10⟩ == .independentExpertOnly
#guard withdrawn.access ⟨2046, 3, 11⟩ == .anyone

-- Art. 13(3): a university lab undertakes both; a company refusing the experimental-use
-- undertaking gets no sample unless the proprietor waives it.
#guard sampleSupplied .anyone .otherPerson ⟨true, true, false, false⟩
#guard !sampleSupplied .anyone .otherPerson ⟨true, false, false, false⟩
#guard sampleSupplied .anyone .otherPerson ⟨true, false, false, true⟩
#guard !sampleSupplied .independentExpertOnly .otherPerson ⟨true, true, false, false⟩
#guard sampleSupplied .independentExpertOnly .independentExpert ⟨true, true, false, false⟩

-- Art. 14: the strain died at the depositary; new deposit with the signed statement.
#guard Redeposit.permitted ⟨true, true, true⟩
#guard !Redeposit.permitted ⟨true, true, false⟩

-- Art. 1(1): a Member State whose law already complies needs no adjustment.
#guard art1Compliant false false && !art1Compliant true false
#guard !displacedByDirective true
-- Art. 7: an opinion of the European Group on Ethics.
#guard ({ byEuropeanGroupOnEthics := true, aspect := "patenting of human stem cells" } : EthicsOpinion).isArt7Evaluation
-- Art. 14 with the Budapest Treaty: notified 15 March 2026, re-deposit by 15 June 2026.
#guard redepositDeadline ⟨2026, 3, 15⟩ == ⟨2026, 6, 15⟩
#guard redepositKeepsDate ⟨2026, 3, 15⟩ ⟨2026, 6, 15⟩ { ceasedAvailable := true, budapestTerms := true, signedStatement := true }
#guard !redepositKeepsDate ⟨2026, 3, 15⟩ ⟨2026, 6, 16⟩ { ceasedAvailable := true, budapestTerms := true, signedStatement := true }

end EuLaw.IP.BiotechInventionsTests
