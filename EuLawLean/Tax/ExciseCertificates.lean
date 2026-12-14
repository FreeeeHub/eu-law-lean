import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Certificates for independent small producers of alcohol: Implementing Regulation (EU)
2021/2266

Source: Commission Implementing Regulation (EU) 2021/2266 of 17 December 2021 laying down rules
for the application of Council Directive 92/83/EEC as regards the certification of independent
small producers of alcohol and alcoholic beverages for the purposes of exemption from excise
duty, OJ L 455, 20.12.2021, p. 34, ELI
<http://data.europa.eu/eli/reg_impl/2021/2266/oj>, consolidated text 02021R2266-20240213,
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the form of the certificate for independent small producers under Art. 23a(1) of
  Directive 92/83/EEC is in the Annex.
* Art. 2: the reference to the certificate in the administrative documents: box 17v with one of
  five terms (certified independent small brewery, wine producer, producer of fermented
  beverages other than wine and beer, intermediate products producer, distillery), and box 18e
  with the document type.
* Art. 4: self-certification where the Member States allow it, the status and annual production
  declared in the administrative document.
* Art. 5: the completion requirements, box 17v with the five terms, the consignor, the VAT
  identification number indicated only where the producer has no SEED number, and the annual
  production in box 17n in hectolitres, or hectolitres of pure alcohol for ethyl alcohol.
* Art. 7: entry into force on the twentieth day following publication, application from
  1 January 2022.

Assumptions: the form of the Annex is not modelled; the producer categories are data.
-/

namespace EuLaw.Tax.ExciseCertificates

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Producer categories (Arts. 1, 2 and 5) -/

/-- Arts. 1, 2 and 5: the five categories of independent small producers. -/
inductive ProducerCategory where
  /-- Independent small brewery. -/
  | brewery
  /-- Independent small wine producer. -/
  | wine
  /-- Producer of fermented beverages other than wine and beer. -/
  | fermentedBeverages
  /-- Intermediate products producer. -/
  | intermediateProducts
  /-- Independent small distillery. -/
  | distillery
  deriving DecidableEq, Repr

/-- The five categories. -/
def categories : List ProducerCategory :=
  [.brewery, .wine, .fermentedBeverages, .intermediateProducts, .distillery]

/-- Five categories are listed. -/
theorem category_count : categories.length = 5 := rfl

/-- The distillery category is present. -/
theorem distillery_listed : ProducerCategory.distillery ∈ categories := by decide

/-- The English name of a category, as used in box 17v. -/
def categoryName : ProducerCategory → String
  | .brewery => "brewery"
  | .wine => "wine producer"
  | .fermentedBeverages => "producer of fermented beverages other than wine and beer"
  | .intermediateProducts => "intermediate products producer"
  | .distillery => "distillery"

/-- Art. 2: the text of box 17v, with "certified" for a certificate and without it for
    self-certification. -/
def box17v (certified : Bool) (category : ProducerCategory) : String :=
  (if certified then "certified " else "") ++ "independent small " ++ categoryName category

/-- Art. 2: a certified distillery is designated as such. -/
theorem certified_distillery :
    box17v true .distillery = "certified independent small distillery" := rfl

/-- Art. 5: a self-certified distillery is designated without "certified". -/
theorem self_certified_distillery :
    box17v false .distillery = "independent small distillery" := rfl

/-! ## Identification numbers (Art. 5(2)) -/

/-- Art. 5(2): the VAT identification number is indicated only where there is no SEED number. -/
def vatIndicated (hasSeed : Bool) : Bool := !hasSeed

/-- Art. 5(2): with a SEED number the VAT number is not indicated. -/
theorem no_vat_with_seed : vatIndicated true = false := rfl

/-- Art. 5(2): without a SEED number it is. -/
theorem vat_without_seed : vatIndicated false = true := rfl

/-! ## Annual production (Art. 5(3)) -/

/-- Art. 5(3): the unit of the annual production, hectolitres, or hectolitres of pure alcohol for
    ethyl alcohol. -/
def productionUnit (ethylAlcohol : Bool) : String :=
  if ethylAlcohol then "hectolitres of pure alcohol" else "hectolitres"

/-- Art. 5(3): for ethyl alcohol the unit is pure alcohol. -/
theorem ethyl_pure : productionUnit true = "hectolitres of pure alcohol" := rfl

/-- Art. 5(3): otherwise hectolitres. -/
theorem other_hectolitres : productionUnit false = "hectolitres" := rfl

/-- Art. 5(3): the two units differ, so the choice matters. -/
theorem units_differ : productionUnit true ≠ productionUnit false := by decide

/-! ## Self-certification (Art. 4) -/

/-- Art. 4: self-certification is possible only where the Member State allows it. -/
def selfCertification (memberStateAllows withinDefinitions : Bool) : Bool :=
  memberStateAllows && withinDefinitions

/-- Art. 4: with the Member State's permission and the definitions met, self-certification is
    possible. -/
theorem self_certification_possible : selfCertification true true = true := rfl

/-- Art. 4: without permission it is not. -/
theorem no_self_certification_without_permission (d : Bool) :
    selfCertification false d = false := by
  cases d <;> rfl

/-! ## Entry into force (Art. 7) -/

/-- Art. 7: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 7: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

/-- Art. 7: application from 1 January 2022. -/
def applicationDate : Date := ⟨2022, 1, 1⟩

end EuLaw.Tax.ExciseCertificates
