import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Inspection and verification of good laboratory practice: Directive 2004/9/EC

Source: Directive 2004/9/EC of the European Parliament and of the Council of 11 February 2004 on
the inspection and verification of good laboratory practice (GLP) (codified version),
OJ L 50, 20.2.2004, p. 28, ELI <http://data.europa.eu/eli/dir/2004/9/oj>, consolidated text
02004L0009-20190726 (amended by Regulation (EU) 2019/1243 on delegated acts), retrieved from
CELLAR.

Checked figures and rules:
* Art. 1: scope, the inspection of the organisational processes and conditions of non-clinical
  testing of chemicals, GLP as defined by Directive 2004/10/EC, and no concern with the
  interpretation and evaluation of test results.
* Art. 2: Member States verify the compliance of testing laboratories claiming GLP, and may
  endorse a claim with the prescribed formula when the results are satisfactory.
* Art. 3: designated authorities inspect laboratories and audit studies under Annex I.
* Art. 4: an annual national report with the list of laboratories, the inspection dates and a
  summary, forwarded to the Commission not later than 31 March and passed to the Committee;
  confidential information is limited to the Commission, national authorities and the persons
  concerned, while the names, GLP status and dates are not confidential.
* Art. 5: the results of inspections and audits are binding on the other Member States, and
  non-compliance reaching integrity is notified to the Commission, which informs the others.
* Art. 6: a Member State may request further information or a study audit from another, with
  the Commission resolving disagreement within the Committee and taking measures under Art. 7(2),
  and delegated acts under Art. 6a.
* Art. 6a: the delegation for five years from 26 July 2019, tacitly extended unless opposed at
  least three months before the end of a period, revocable, with expert consultation, notification
  and a two-month objection period extended by two months at the initiative of the Parliament or
  the Council.
* Art. 7: the Committee, with the three-month period of Decision 1999/468/EC.
* Art. 8: the Committee's general questions, and delegated acts amending the formula and Annex I.
* Art. 9: repeal of Directive 88/320/EEC, references read with the correlation table.
* Art. 10: entry into force on the 20th day following publication.
* Art. 11: addressed to the Member States.

Assumptions:
* Whether an inspection is satisfactory, whether a laboratory complies, and whether reasons are
  sufficient are Boolean inputs.
* The Annex I procedures are cited, not modelled in detail.
-/

namespace EuLaw.Environment.GLP

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Scope (Art. 1) -/

/-- Art. 1(1): the non-clinical testing of chemicals on man, animals and the environment is the
    subject of the inspections. -/
def coversTesting (nonClinical : Bool) : Bool := nonClinical

/-- Art. 1(3): the interpretation and evaluation of test results are not concerned. -/
def coversInterpretation (_interpreted : Bool) : Bool := false

/-- Art. 1(3): interpretation is outside the Directive. -/
theorem no_interpretation (b : Bool) : coversInterpretation b = false := rfl

/-! ## Verification and endorsement (Art. 2) -/

/-- Art. 2(1): a laboratory claiming GLP is verified by its Member State. -/
def verified (claimsGLP : Bool) : Bool := claimsGLP

/-- Art. 2(2): the claim is endorsed only if the results are satisfactory. -/
def endorsed (satisfactory : Bool) : Bool := satisfactory

/-- Art. 2(2): no endorsement without satisfactory results. -/
theorem no_endorsement_unsatisfactory : endorsed false = false := rfl

/-! ## Designated authorities (Art. 3) -/

/-- Art. 3(1): the authorities responsible are designated by the Member State. -/
def authorityDesignated (designated : Bool) : Bool := designated

/-- Art. 3(1): without designation there is no responsible authority. -/
theorem no_authority_without_designation : authorityDesignated false = false := rfl

/-! ## Annual reports and confidentiality (Art. 4) -/

/-- Art. 4(2): the report limit in a year, 31 March. -/
def reportLimit (year : Nat) : Date := ⟨year, 3, 31⟩

/-- Art. 4(2): whether a report is forwarded in time. -/
def reportOnTime (year : Nat) (d : Date) : Bool :=
  decide (d.toDays ≤ (reportLimit year).toDays)

/-- Art. 4(2): a report of 1 April is late. -/
theorem first_of_april_late : reportOnTime 2026 ⟨2026, 4, 1⟩ = false := by decide

/-- Art. 4(2): a report of 31 March is in time. -/
theorem last_of_march_on_time : reportOnTime 2026 ⟨2026, 3, 31⟩ = true := by decide

/-- Art. 4(3): confidential information is available only to the Commission, national
    authorities and the persons directly concerned. -/
def mayReceiveConfidential (isCommission isNationalAuthority isDirectlyConcerned : Bool) : Bool :=
  isCommission || isNationalAuthority || isDirectlyConcerned

/-- Art. 4(3): an outsider does not receive confidential information. -/
theorem outsider_no_confidential :
    mayReceiveConfidential false false false = false := by decide

/-- Art. 4(4): the names, GLP status and dates are not confidential. -/
def confidentialStatus (_laboratory : String) : Bool := false

/-- Art. 4(4): no laboratory's name or status is confidential. -/
theorem names_not_confidential (l : String) : confidentialStatus l = false := rfl

/-! ## Mutual effect and exchanges (Arts. 5 and 6) -/

/-- Art. 5(1): another Member State's inspection results are binding, so no new inspection is
    needed. -/
def needsNewInspection (resultsBinding : Bool) : Bool := !resultsBinding

/-- Art. 5(1): with binding results, no new inspection is needed. -/
theorem binding_results_no_new_inspection : needsNewInspection true = false := rfl

/-- Art. 5(2): a compromise of integrity is notified to the Commission. -/
def mustInformCommission (integrityCompromised : Bool) : Bool := integrityCompromised

/-- Art. 5(2): the Commission passes the information on. -/
def commissionInforms (informed : Bool) : Bool := informed

/-- Art. 6(1): a Member State may request a study audit on sufficient reason. -/
def mayRequestAudit (sufficientReason : Bool) : Bool := sufficientReason

/-- Art. 6(1): without reason no audit is requested. -/
theorem no_audit_without_reason : mayRequestAudit false = false := rfl

/-! ## Delegated acts (Art. 6a) -/

/-- Art. 6a(2): the delegation begins on 26 July 2019. -/
def delegationStart : Date := ⟨2019, 7, 26⟩

/-- Art. 6a(2): the delegation lasts five years. -/
def delegationYears : Nat := 5

/-- Art. 6a(2): unless the Parliament or the Council opposes it at least three months before the
    end of a period, the delegation is tacitly extended. -/
def tacitlyExtended (opposed : Bool) : Bool := !opposed

/-- Art. 6a(2): an opposition prevents the extension. -/
theorem opposition_stops_extension : tacitlyExtended true = false := rfl

/-- Art. 6a(2): the report is due nine months before the end of the period. -/
def reportMonthsBeforeEnd : Nat := 9

/-- Art. 6a(2): the opposition is possible up to three months before the end. -/
def oppositionMonthsBeforeEnd : Nat := 3

/-- Art. 6a(2): the report comes before the last moment for opposing. -/
theorem report_before_opposition : oppositionMonthsBeforeEnd < reportMonthsBeforeEnd := by
  decide

/-- Art. 6a(6): a delegated act is not objected to within two months, extended by two months at
    the initiative of the Parliament or the Council. -/
def objectionMonths (extensionRequested : Bool) : Nat :=
  if extensionRequested then 4 else 2

/-- Art. 6a(6): without extension the objection period is two months. -/
theorem objection_two_months : objectionMonths false = 2 := rfl

/-- Art. 6a(6): with extension it is four. -/
theorem objection_four_months : objectionMonths true = 4 := rfl

/-! ## Committee (Arts. 7 and 8) -/

/-- Art. 7(2): the period of Decision 1999/468/EC, three months. -/
def committeeMonths : Nat := 3

/-- Art. 7(2): the end of that period, under Regulation 1182/71. -/
def committeeDeadline (hol : List Date) (start : Date) : Nat :=
  periodEnd hol start (.months committeeMonths)

/-- Art. 7(2): the period lasts at least three months. -/
theorem committeeDeadline_ge (hol : List Date) (d : Date) :
    (d.addMonths 3).toDays ≤ committeeDeadline hol d := by
  unfold committeeDeadline committeeMonths
  exact lastDay_le_periodEnd hol d (.months 3)

/-- Art. 8(1): the Committee may examine questions on cooperation and inspector training. -/
def mayExamine (_topic : String) : Bool := true

/-- Art. 8(1): every question is examinable. -/
theorem any_topic (t : String) : mayExamine t = true := rfl

/-! ## Repeal and entry into force (Arts. 9 to 11) -/

/-- Art. 9: the repealed Directive. -/
def repealedDirective : String := "88/320/EEC"

/-- Art. 9: whether a directive is repealed. -/
def isRepealed (d : String) : Bool := d == repealedDirective

/-- Art. 9: Directive 88/320/EEC is repealed. -/
theorem old_directive_repealed : isRepealed "88/320/EEC" = true := rfl

/-- Art. 9: no other directive is repealed here. -/
theorem other_directive_kept : isRepealed "2004/10/EC" = false := rfl

/-- Art. 10: entry into force on the 20th day following publication, under the Official Journal
    model. -/
def entryIntoForceDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 10: entry into force is exactly 20 days after publication. -/
theorem entryIntoForceDate_offset (publication : Date) :
    (entryIntoForceDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

/-- Art. 11: the addressees are the Member States alone. -/
def addressed (target : String) : Bool := target == "Member States"

/-- Art. 11: a Member State is an addressee. -/
theorem addressed_member_state : addressed "Member States" = true := rfl

/-- Art. 11: a third country is not an addressee. -/
theorem third_country_not_addressed : addressed "Third countries" = false := rfl

end EuLaw.Environment.GLP
