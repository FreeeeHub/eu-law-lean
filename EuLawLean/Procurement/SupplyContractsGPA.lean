import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Public supply contracts and the GATT Government Procurement Agreement: Directive
80/767/EEC

Source: Council Directive 80/767/EEC of 22 July 1980 adapting and supplementing in respect of
certain contracting authorities Directive 77/62/EEC coordinating procedures for the award of
public supply contracts, OJ L 215, 18.8.1980, p. 1, ELI
<http://data.europa.eu/eli/dir/1980/767/oj>, original text 31980L0767 (never consolidated),
retrieved from CELLAR.

The Directive applies the Agreement on government procurement (approved by Decision 80/271/EEC)
to the contracting authorities of Annex I and adjusts the thresholds and procedures of Directive
77/62/EEC for them.

Checked figures and rules:
* Art. 1: contracting authorities are the entities of Annex I and their successor entities; the
  Commission updates Annex I and publishes it.
* Art. 2: these authorities are subject to Directive 77/62/EEC save as otherwise provided; for
  contracts with an estimated value net of VAT between 140000 and 200000 European units of
  account, the scope is confined to purchasing contracts and to the Annex II products in the
  defence field, and Arts. 9(2) to (7) of Directive 77/62/EEC do not apply where the publication
  organ under Art. V(3) of the Agreement is not the Official Journal.
* Art. 3: the 200000 units of account in Art. 5(1)(a) of Directive 77/62/EEC are replaced by
  140000 for these authorities; the Commission adjusts that value after consulting the Advisory
  Committee for Public Contracts and publishes the adjusted values.
* Art. 4: Art. 6(1)(f) of Directive 77/62/EEC does not apply.
* Art. 5: a written report on each contract awarded under Art. 6(1)(a) to (e), with the name of
  the authority, the value and kind of goods, the country of origin and the circumstance
  relied on; it stays with the authority and is supplied for use by the Commission and the
  Advisory Committee.
* Art. 6: time limits of 42 days for tenders in open procedures and for applications in
  restricted procedures, publication within 12 days of dispatch, and 30 days for tenders in
  restricted procedures from the written invitation.
* Art. 7: relations with third countries on terms as favourable as those granted under the
  Agreement (Arts. V and VI), after consultation in the Advisory Committee.
* Art. 8: the Commission ensures application with the Advisory Committee and makes proposals
  within two years of entry into force; it reviews the Directive in the light of further
  negotiations under Art. IX(6) of the Agreement.
* Art. 9: compliance not later than 1 January 1981.
* Art. 10: the texts of the main national provisions are communicated to the Commission.
* Art. 11: addressed to the Member States.

Assumptions:
* The two thresholds are read as inclusive bounds of the band.
* Annexes I and II are not modelled as data; membership is a Boolean input.
-/

namespace EuLaw.Procurement.SupplyContractsGPA

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Contracting authorities (Art. 1) -/

/-- Art. 1(1): an entity, with its place in Annex I. -/
structure Entity where
  /-- Whether the entity is listed in Annex I. -/
  inAnnexI : Bool
  deriving DecidableEq, Repr

/-- Art. 1(1): contracting authorities are the entities of Annex I and their successors. -/
def isContractingAuthority (e : Entity) : Bool := e.inAnnexI

/-- Art. 1(1): an Annex I entity is a contracting authority. -/
theorem annex_entity_is_authority : isContractingAuthority ⟨true⟩ = true := rfl

/-- Art. 1(1): an entity outside Annex I is not one. -/
theorem non_annex_entity_not_authority : isContractingAuthority ⟨false⟩ = false := rfl

/-- Art. 1(2): the Commission updates and publishes Annex I when it is rectified, modified or
    amended. -/
def updateAnnex (changed : Bool) : Bool := changed

/-- Art. 1(2): without a change there is no update. -/
theorem no_change_no_update : updateAnnex false = false := rfl

/-! ## Scope and thresholds (Arts. 2 and 3) -/

/-- Art. 3: the threshold applied to the authorities covered, in European units of account. -/
def coveredThreshold : Nat := 140000

/-- Art. 2(2): the upper bound of the band, in European units of account. -/
def upperBand : Nat := 200000

/-- Art. 2(2): a contract value lies in the band between the covered threshold and 200000
    (bounds read as inclusive). -/
def inBand (value : Nat) : Bool := decide (coveredThreshold ≤ value ∧ value ≤ upperBand)

/-- Art. 2(2): just below the band. -/
theorem below_band_out : inBand 139999 = false := by decide

/-- Art. 2(2): the lower bound is in the band. -/
theorem lower_bound_in : inBand 140000 = true := by decide

/-- Art. 2(2): the upper bound is in the band. -/
theorem upper_bound_in : inBand 200000 = true := by decide

/-- Art. 2(2): above the band. -/
theorem above_band_out : inBand 200001 = false := by decide

/-- Art. 2(2): the kinds of contract to which the band is confined. -/
inductive ContractKind where
  /-- A purchasing contract. -/
  | purchasing
  /-- A product listed in Annex II, for defence authorities. -/
  | annexIIDefence
  /-- Any other contract. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(2): in the band, the scope is confined to purchasing contracts and to Annex II
    defence products. -/
def bandScope : ContractKind → Bool
  | .purchasing => true
  | .annexIIDefence => true
  | .other => false

/-- Art. 2(2): another contract is outside the confined scope. -/
theorem other_not_in_band_scope : bandScope .other = false := rfl

/-- Art. 2(2): Arts. 9(2) to (7) of Directive 77/62/EEC do not apply where the publication organ
    is not the Official Journal. -/
def publicationRulesApply (organIsOfficialJournal : Bool) : Bool :=
  organIsOfficialJournal

/-- Art. 2(2): with another publication organ, Arts. 9(2) to (7) do not apply. -/
theorem no_publication_rules_with_other_organ : publicationRulesApply false = false := rfl

/-- Art. 3: the threshold applicable to an authority, 140000 for the covered authorities and
    the original 200000 otherwise. -/
def applicableThreshold (covered : Bool) : Nat :=
  if covered then coveredThreshold else 200000

/-- Art. 3: the covered authorities have a lower threshold than the general one. -/
theorem covered_threshold_lower : applicableThreshold true < applicableThreshold false := by
  decide

/-- Art. 3: an adjustment of the value is decided after consulting the Advisory Committee for
    Public Contracts. -/
def adjustmentDecided (committeeConsulted : Bool) : Bool := committeeConsulted

/-- Art. 3: no adjustment without consultation. -/
theorem no_adjustment_without_consultation : adjustmentDecided false = false := rfl

/-! ## Procedure (Arts. 4, 5 and 6) -/

/-- Art. 4: Art. 6(1)(f) of Directive 77/62/EEC does not apply. -/
def art6_1_fApplies : Bool := false

/-- Art. 4: Art. 6(1)(f) of Directive 77/62/EEC is disapplied. -/
theorem art6_1_f_not_applicable : art6_1_fApplies = false := rfl

/-- Art. 5: the report on a contract awarded under Art. 6(1)(a) to (e) of Directive 77/62/EEC. -/
structure AwardReport where
  /-- The name of the contracting authority. -/
  authorityName : Bool
  /-- The value and kind of goods purchased. -/
  goodsValueAndKind : Bool
  /-- The country of origin. -/
  countryOfOrigin : Bool
  /-- The statement of the circumstance relied on. -/
  circumstanceStatement : Bool
  deriving DecidableEq, Repr

/-- Art. 5: a complete report has all four elements. -/
def reportComplete (r : AwardReport) : Bool :=
  r.authorityName && r.goodsValueAndKind && r.countryOfOrigin && r.circumstanceStatement

/-- Art. 5: without the country of origin the report is incomplete. -/
theorem incomplete_without_origin (a v c : Bool) :
    reportComplete ⟨a, v, false, c⟩ = false := by
  cases a <;> cases v <;> cases c <;> rfl

/-- Art. 5: the report stays with the contracting authority. -/
def reportStays (_withAuthority : Bool) : Bool := true

/-- Art. 5: the report is supplied to the Commission and the Advisory Committee on request. -/
def reportSupplied (requested : Bool) : Bool := requested

/-- Art. 6(1): the minimum time, in days, for the receipt of tenders in open procedures. -/
def openTenderDays : Nat := 42

/-- Art. 6(2): the minimum time, in days, for applications in restricted procedures. -/
def restrictedApplicationDays : Nat := 42

/-- Art. 6(3): the maximum time, in days, for publication after dispatch. -/
def publicationDays : Nat := 12

/-- Art. 6(4): the minimum time, in days, for tenders in restricted procedures from the written
    invitation. -/
def restrictedTenderDays : Nat := 30

/-- Art. 6(1): the earliest end of the open-procedure period, under Regulation 1182/71. -/
def openTenderDeadline (hol : List Date) (dispatch : Date) : Nat :=
  periodEnd hol dispatch (.days openTenderDays)

/-- Art. 6(1): the open-procedure period lasts at least 42 days. -/
theorem openTenderDeadline_ge (hol : List Date) (dispatch : Date) :
    dispatch.toDays + 42 ≤ openTenderDeadline hol dispatch := by
  unfold openTenderDeadline openTenderDays
  exact days_le_periodEnd hol dispatch 42

/-- Art. 6(3): publication must occur before the end of the open-procedure period. -/
theorem publication_before_tenders : publicationDays < openTenderDays := by decide

/-- Art. 6(4): the restricted tender period is shorter than the application period. -/
theorem restricted_tenders_after : restrictedTenderDays < restrictedApplicationDays := by decide

/-! ## Relations with third countries (Art. 7) -/

/-- Art. 7: a treatment condition, whether it is granted to third countries and whether it is
    applied to Community tenderers. -/
def atLeastAsFavourable (grantedToThirdCountries applied : Bool) : Bool :=
  !grantedToThirdCountries || applied

/-- Art. 7: a condition granted to third countries must be applied. -/
theorem favourable_when_granted (a : Bool) : atLeastAsFavourable true a = a := by
  cases a <;> rfl

/-- Art. 7: a condition not granted to third countries may be withheld. -/
theorem free_when_not_granted : atLeastAsFavourable false false = true := rfl

/-! ## Supervision and final provisions (Arts. 8 to 11) -/

/-- Art. 8(1): the Commission makes proposals within two years of entry into force. -/
def proposalYears : Nat := 2

/-- Art. 8(1): the end of the proposal period, under Regulation 1182/71. -/
def proposalDeadline (hol : List Date) (entryIntoForce : Date) : Nat :=
  periodEnd hol entryIntoForce (.years proposalYears)

/-- Art. 8(1): the proposal period lasts at least two years. -/
theorem proposalDeadline_ge (hol : List Date) (d : Date) :
    (d.addMonths 24).toDays ≤ proposalDeadline hol d := by
  unfold proposalDeadline proposalYears
  exact lastDay_le_periodEnd hol d (.years 2)

/-- Art. 9: the date for compliance with the Directive. -/
def complianceLimit : Date := ⟨1981, 1, 1⟩

/-- Art. 10: the texts of the main national provisions are communicated to the Commission. -/
def communicateTexts (adopted : Bool) : Bool := adopted

/-- Art. 11: the addressees are the Member States alone. -/
def addressed (target : String) : Bool := target == "Member States"

/-- Art. 11: a Member State is an addressee. -/
theorem addressed_member_state : addressed "Member States" = true := rfl

/-- Art. 11: a third country is not an addressee. -/
theorem third_country_not_addressed : addressed "Third countries" = false := rfl

end EuLaw.Procurement.SupplyContractsGPA
