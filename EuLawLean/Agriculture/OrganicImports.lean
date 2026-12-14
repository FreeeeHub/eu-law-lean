import EuLawLean.Time.Calendar

/-!
# Imports of organic products: Commission Regulation (EC) No 1235/2008

Source: Commission Regulation (EC) No 1235/2008 of 8 December 2008 laying down detailed rules
for implementation of Council Regulation (EC) No 834/2007 as regards the arrangements for
imports of organic products from third countries, OJ L 334, 12.12.2008, p. 25, ELI
<http://data.europa.eu/eli/reg/2008/1235/oj>, consolidated version 02008R1235-20210318,
retrieved from CELLAR.

Checked figures and rules:
* Art. 6(1): the documentary evidence follows the model of Annex II.
* Art. 6(2): the original is established by a control authority or control body recognised
  for that purpose.
* Art. 13(1): release for free circulation is conditional on (a) the original certificate of
  inspection, (b) verification of the consignment and endorsement of the certificate, and
  (c) the certificate number in the customs declaration.
* Art. 15(1): release of non-compliant products is conditional on the removal of references to
  organic production from the labelling, advertising and documents.
* Art. 21: entry into force on the seventh day following publication (OJ, 12 December 2008, so
  19 December 2008); application from 1 January 2009.

Assumptions:
- The route of import is an enumeration; the lists of third countries and control bodies are
  data of the Annexes, not transcribed.
- The presence of documents is a Boolean input.

Not modelled: the lists and procedures of Arts. 3 to 12, the certificate content of Art. 13
beyond the release conditions, the customs procedures of Art. 14, the details of Art. 15, the
assessment of Art. 16, communication (Art. 17), transitional rules (Art. 18), the committee
(Art. 19) and the repeal (Art. 20).
-/

namespace EuLaw.Agriculture.OrganicImports

open EuLaw.Time

/-! ## Import routes and documentary evidence (Art. 6) -/

/-- The routes of import under Regulation 834/2007. -/
inductive ImportRoute where
  /-- Compliant products with documentary evidence (Regulation 834/2007 Art. 32(1)(c)). -/
  | compliantProducts
  /-- Products from a recognised third country on the equivalence list (Art. 33(2)). -/
  | equivalentThirdCountry
  /-- Products controlled by a recognised control body (Art. 33(3)). -/
  | recognisedControlBody
  /-- Products controlled by a control body recognised for compliance (Art. 32). -/
  | complianceControlBody
  deriving DecidableEq, Repr

/-- Art. 6: the documentary evidence is needed on every route. -/
def documentaryEvidenceRequired (_ : ImportRoute) : Bool :=
  true

/-- Art. 6: documentary evidence on the compliant-products route. -/
theorem evidence_compliant : documentaryEvidenceRequired .compliantProducts = true := rfl

/-- Art. 6: documentary evidence on the equivalence routes. -/
theorem evidence_equivalent : documentaryEvidenceRequired .equivalentThirdCountry = true := rfl

/-- Art. 6(2): the issuer is a recognised control authority or body. -/
def issuerRecognised (recognised : Bool) : Bool :=
  recognised

/-- Art. 6(2): an unrecognised issuer does not satisfy the requirement. -/
theorem issuer_must_be_recognised : issuerRecognised false = false := rfl

/-! ## Release for free circulation (Art. 13) -/

/-- Art. 13(1): the three conditions of release for free circulation. -/
structure ReleaseCase where
  /-- (a): the original certificate of inspection is submitted. -/
  certificateSubmitted : Bool
  /-- (b): the consignment is verified and the certificate endorsed. -/
  verifiedAndEndorsed : Bool
  /-- (c): the certificate number is in the customs declaration. -/
  inCustomsDeclaration : Bool
  deriving DecidableEq, Repr

/-- Art. 13(1): all three conditions are needed. -/
def mayRelease (r : ReleaseCase) : Bool :=
  r.certificateSubmitted && r.verifiedAndEndorsed && r.inCustomsDeclaration

/-- Art. 13(1)(a): without the original certificate, no release. -/
theorem no_release_without_certificate (b c : Bool) :
    mayRelease ⟨false, b, c⟩ = false := rfl

/-- Art. 13(1)(b): without verification and endorsement, no release. -/
theorem no_release_without_verification (a c : Bool) :
    mayRelease ⟨a, false, c⟩ = false := by
  cases a <;> cases c <;> rfl

/-- Art. 13(1)(c): without the customs declaration number, no release. -/
theorem no_release_without_declaration (a b : Bool) :
    mayRelease ⟨a, b, false⟩ = false := by
  cases a <;> cases b <;> rfl

/-- Art. 13(1): with the three conditions, release is possible. -/
theorem release_with_all : mayRelease ⟨true, true, true⟩ = true := rfl

/-! ## Non-compliant products (Art. 15) -/

/-- Art. 15(1): release of non-compliant products only after removal of the organic references. -/
def mayReleaseNonCompliant (referencesRemoved : Bool) : Bool :=
  referencesRemoved

/-- Art. 15(1): without removal, no release. -/
theorem no_release_if_references : mayReleaseNonCompliant false = false := rfl

/-! ## Entry into force (Art. 21) -/

/-- OJ publication on 12 December 2008. -/
def published : Date := ⟨2008, 12, 12⟩

/-- Art. 21: entry into force on the seventh day following publication. -/
def entryIntoForce : Date := published.addDays 7

/-- Art. 21: 19 December 2008. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2008, 12, 19⟩ := by decide

/-- Art. 21: application from 1 January 2009. -/
def applicationDate : Date := ⟨2009, 1, 1⟩

/-- Art. 21: application comes after entry into force. -/
theorem entry_before_application : entryIntoForce < applicationDate := by decide

end EuLaw.Agriculture.OrganicImports
