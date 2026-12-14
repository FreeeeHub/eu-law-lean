import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Keeping of wild animals in zoos: Directive 1999/22/EC

Source: Council Directive 1999/22/EC of 29 March 1999 relating to the keeping of wild animals in
zoos, OJ L 94, 9.4.1999, p. 24, ELI <http://data.europa.eu/eli/dir/1999/22/oj>, original text
31999L0022 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the aim is to protect wild fauna and conserve biodiversity through licensing and
  inspection of zoos.
* Art. 2: zoos are permanent establishments where wild species are kept for exhibition to the
  public for 7 or more days a year, excluding circuses, pet shops and exempted establishments
  (insignificant number of animals or species, no jeopardy to the objectives).
* Art. 3: conservation measures, public education, accommodation and husbandry, escape and pest
  prevention, and up-to-date records.
* Art. 4(1): licensing and inspection; (2) a licence within four years after entry into force,
  or before opening for new zoos; (3) licence conditions and regular inspection; (4) inspection
  before granting, refusing, extending or amending; (5) closure and/or requirements where the
  zoo is unlicensed or non-compliant, and withdrawal with closure if the requirements are not
  met within a period of at most two years.
* Art. 5: licensing does not apply where the Member State demonstrates to the Commission that
  a system or regulation and registration meets the objectives and keeps the Art. 3
  requirements, with inspection and closure equivalent to Art. 4(4) and (5).
* Art. 6: on closure, the animals are treated or disposed of appropriately.
* Art. 7: competent authorities are designated.
* Art. 8: penalties are effective, proportionate and dissuasive.
* Art. 9: compliance by 9 April 2002, with references and communication of the national
  provisions.
* Art. 10: entry into force on the day of publication in the Official Journal.
* Art. 11: addressed to the Member States.

Assumptions:
* Whether an establishment exhibits a significant number of animals, and whether the measures
  meet the objectives, are Boolean inputs.
* The four-year and two-year periods are computed under Regulation 1182/71.
-/

namespace EuLaw.Environment.Zoos

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Definition of a zoo (Art. 2) -/

/-- Art. 2: the kinds of establishment. -/
inductive EstablishmentKind where
  /-- A circus. -/
  | circus
  /-- A pet shop. -/
  | petShop
  /-- Any other establishment. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2: a candidate establishment. -/
structure Establishment where
  /-- Whether it is permanent. -/
  permanent : Bool
  /-- Whether it keeps animals of wild species. -/
  wildSpecies : Bool
  /-- Days of exhibition to the public per year. -/
  exhibitionDays : Nat
  /-- Its kind. -/
  kind : EstablishmentKind
  deriving DecidableEq, Repr

/-- Art. 2: a zoo is a permanent establishment keeping wild species for exhibition to the
    public 7 or more days a year, except circuses and pet shops. The kind is tested first so
    that the exclusions hold by computation. -/
def isZoo (e : Establishment) : Bool :=
  (e.kind == .other) && e.permanent && e.wildSpecies && decide (7 ≤ e.exhibitionDays)

/-- Art. 2: seven days of exhibition are enough. -/
theorem seven_days_is_zoo : isZoo ⟨true, true, 7, .other⟩ = true := rfl

/-- Art. 2: six days are not. -/
theorem six_days_not_zoo : isZoo ⟨true, true, 6, .other⟩ = false := rfl

/-- Art. 2: circuses are excluded. -/
theorem circus_not_zoo (d : Nat) : isZoo ⟨true, true, d, .circus⟩ = false := by
  cases d <;> rfl

/-- Art. 2: pet shops are excluded. -/
theorem pet_shop_not_zoo (d : Nat) : isZoo ⟨true, true, d, .petShop⟩ = false := by
  cases d <;> rfl

/-- Art. 2: an establishment may be exempted only with an insignificant number of animals or
    species and without jeopardy to the objectives. -/
def mayExempt (insignificantNumber noJeopardy : Bool) : Bool :=
  insignificantNumber && noJeopardy

/-- Art. 2: with no jeopardy, the exemption still needs an insignificant number. -/
theorem exemption_needs_insignificance (i : Bool) : mayExempt i true = i := by
  cases i <;> rfl

/-! ## Conservation measures (Art. 3) -/

/-- Art. 3: the measures a zoo must implement. -/
structure ConservationMeasures where
  /-- Research, training, information exchange, captive breeding or reintroduction. -/
  conservation : Bool
  /-- Public education and awareness. -/
  education : Bool
  /-- Accommodation and husbandry meeting biological requirements. -/
  husbandry : Bool
  /-- Escape prevention and pest and vermin control. -/
  containment : Bool
  /-- Up-to-date records. -/
  records : Bool
  deriving DecidableEq, Repr

/-- Art. 3: a zoo implements all five kinds of measure. -/
def implements : ConservationMeasures → Bool
  | m => m.conservation && m.education && m.husbandry && m.containment && m.records

/-- Art. 3: a zoo missing the records does not comply. -/
theorem no_compliance_without_records (c e h k : Bool) :
    implements ⟨c, e, h, k, false⟩ = false := by
  cases c <;> cases e <;> cases h <;> cases k <;> rfl

/-- Art. 3: a zoo with all measures complies. -/
theorem complies_with_all :
    implements ⟨true, true, true, true, true⟩ = true := rfl

/-! ## Licensing and inspection (Art. 4) -/

/-- Art. 4(2): the licence is obtained within four years of entry into force. -/
def licenceYears : Nat := 4

/-- Art. 4(2): the end of the licence period, under Regulation 1182/71. -/
def licenceDeadline (hol : List Date) (entry : Date) : Nat :=
  periodEnd hol entry (.years licenceYears)

/-- Art. 4(2): the licence period lasts at least four years. -/
theorem licenceDeadline_ge (hol : List Date) (d : Date) :
    (d.addMonths 48).toDays ≤ licenceDeadline hol d := by
  unfold licenceDeadline licenceYears
  exact lastDay_le_periodEnd hol d (.years 4)

/-- Art. 4(2): a new zoo is licensed before opening. -/
def mayOpenNewZoo (licensed : Bool) : Bool := licensed

/-- Art. 4(2): a new zoo may not open unlicensed. -/
theorem new_zoo_needs_licence : mayOpenNewZoo false = false := rfl

/-- Art. 4(4): an inspection is required before a licence decision. -/
def inspectionRequired (_decision : Bool) : Bool := true

/-- Art. 4(4): no licence decision without inspection. -/
theorem licence_decision_needs_inspection (d : Bool) : inspectionRequired d = true := rfl

/-- Art. 4(5): whether the zoo is compliant, and whether it is closed or required to comply. -/
def enforcement (licensed compliant : Bool) : Bool :=
  licensed && compliant

/-- Art. 4(5): a non-compliant zoo is not left in operation unchanged. -/
theorem non_compliant_not_enforced (l : Bool) : enforcement l false = false := by
  cases l <;> rfl

/-- Art. 4(5): the maximum period to comply, two years. -/
def complianceYears : Nat := 2

/-- Art. 4(5): the end of that period, under Regulation 1182/71. -/
def complianceDeadline (hol : List Date) (firstRequirement : Date) : Nat :=
  periodEnd hol firstRequirement (.years complianceYears)

/-- Art. 4(5): the compliance period lasts at least two years. -/
theorem complianceDeadline_ge (hol : List Date) (d : Date) :
    (d.addMonths 24).toDays ≤ complianceDeadline hol d := by
  unfold complianceDeadline complianceYears
  exact lastDay_le_periodEnd hol d (.years 2)

/-- Art. 4(5): after the period, the licence is withdrawn or modified and the zoo closed. -/
def withdrawAfterPeriod (complied : Bool) : Bool := !complied

/-- Art. 4(5): compliance within the period avoids withdrawal. -/
theorem no_withdrawal_on_compliance : withdrawAfterPeriod true = false := rfl

/-! ## Registration alternative and closure (Arts. 5 and 6) -/

/-- Art. 5: licensing may be replaced by a system or regulation and registration with
    equivalent guarantees. -/
def mayReplaceLicensing (equivalentGuarantees : Bool) : Bool := equivalentGuarantees

/-- Art. 5: without demonstrated equivalence, licensing is not replaced. -/
theorem licensing_remains : mayReplaceLicensing false = false := rfl

/-- Art. 6: on closure, the animals are treated or disposed of appropriately. -/
def animalWelfareOnClosure (appropriate : Bool) : Bool := appropriate

/-- Art. 6: an inappropriate disposal is not accepted. -/
theorem closure_needs_appropriate_welfare : animalWelfareOnClosure false = false := rfl

/-! ## Authorities, penalties and final provisions (Arts. 7 to 11) -/

/-- Art. 7: a competent authority is designated. -/
def authorityDesignated (designated : Bool) : Bool := designated

/-- Art. 7: without designation there is no competent authority. -/
theorem no_authority_without_designation : authorityDesignated false = false := rfl

/-- Art. 8: a penalty. -/
structure Penalty where
  /-- Whether it is effective. -/
  effective : Bool
  /-- Whether it is proportionate. -/
  proportionate : Bool
  /-- Whether it is dissuasive. -/
  dissuasive : Bool

/-- Art. 8: a penalty is valid only if effective, proportionate and dissuasive. -/
def validPenalty (p : Penalty) : Bool :=
  p.effective && p.proportionate && p.dissuasive

/-- Art. 8: a disproportionate penalty is not valid. -/
theorem disproportionate_invalid (e d : Bool) :
    validPenalty ⟨e, false, d⟩ = false := by
  cases e <;> cases d <;> rfl

/-- Art. 9: the transposition deadline, 9 April 2002. -/
def transpositionLimit : Date := ⟨2002, 4, 9⟩

/-- Art. 9: national provisions are communicated to the Commission. -/
def communicateProvisions (adopted : Bool) : Bool := adopted

/-- Art. 10: entry into force on the day of publication, under the Official Journal model. -/
def entryOnPublication (publication : Date) : Date :=
  entryIntoForce publication (some .dayOfPublication)

/-- Art. 10: entry into force is the publication day itself. -/
theorem entry_eq_publication (d : Date) : entryOnPublication d = d := rfl

/-- Art. 10: the OJ of 9 April 1999 gives entry into force on 9 April 1999, the transposition
    deadline (Art. 9) being three years later. -/
theorem entry_1999 : entryOnPublication ⟨1999, 4, 9⟩ = ⟨1999, 4, 9⟩ := rfl

/-- Art. 9: the transposition deadline is 9 April 2002. -/
theorem transposition_eq : transpositionLimit = ⟨2002, 4, 9⟩ := rfl

/-- Art. 11: the addressees are the Member States alone. -/
def addressed (target : String) : Bool := target == "Member States"

/-- Art. 11: a Member State is an addressee. -/
theorem addressed_member_state : addressed "Member States" = true := rfl

/-- Art. 11: a third country is not an addressee. -/
theorem third_country_not_addressed : addressed "Third countries" = false := rfl

end EuLaw.Environment.Zoos
