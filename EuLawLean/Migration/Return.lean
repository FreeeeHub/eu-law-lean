import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Return of illegally staying third-country nationals: Directive 2008/115/EC

## Legal status at 11 December 2026

Directive 2008/115/EC of the European Parliament and of the Council of 16 December 2008 on
common standards and procedures in Member States for returning illegally staying third-country
nationals (Return Directive), OJ L 348, 24.12.2008, p. 98, ELI
<http://data.europa.eu/eli/dir/2008/115/oj>, CELEX 32008L0115. CELLAR lists the consolidated
version 02008L0115-20081224, dated the day of publication, but serves no text for it (HTTP 404);
the model uses the Official Journal text 32008L0115, retrieved from CELLAR on 11 December 2026.
A CELLAR query for acts amending or repealing the Directive returns one act only:

* Regulation (EU) 2026/2280 of 7 October 2026 establishing a common system for the return of
  third-country nationals staying illegally in the Union (OJ L, 2026/2280, 15.10.2026). It
  entered into force on 16 October 2026 (its Art. 50(1)). Its Art. 49(1) repeals this Directive
  "for the Member States bound by this Regulation, with effect from 17 October 2027". Its
  Art. 50(2) makes only Arts. 1, 2(1) to (3), 3 point (3), 4, 5(13) and (15), 14, 15, 16, 34,
  35, 41, 43, 47, 48 and 49 apply from 16 October 2026: subject matter and scope, the
  definition of country of return, fundamental rights, the preparation of the European Return
  Order (an implementing act due by 17 April 2027), agreements with third countries for return
  hubs (its Art. 14), best interests of the child, age assessment, readmission, the external
  dimension, competent authorities, Frontex support, committee, reporting and the repeal
  itself. Its operative return procedure (return decisions, entry bans of up to 10 or 20 years,
  detention of up to 12 or 24 months) applies only from 17 October 2027 (its Art. 50(3)).
  Ireland is not bound by it (its recital on Ireland), and Denmark is not taking part.

The Directive itself does not bind Denmark (recital 25, subject to Denmark's decision to
implement it in national law under Art. 5 of its Protocol) or Ireland (recital 27); the United
Kingdom (recital 26) has left the Union. It builds on the Schengen acquis for Iceland, Norway,
Switzerland and Liechtenstein (recitals 28 to 30). So on 11 December 2026 the return decision,
voluntary departure, removal, entry ban, safeguard and detention rules in every Member State
bound by the Directive are those of this Directive, unamended. The
Regulation is not modelled here: `governing` only says which act governs at a date.

## Content modelled

* Art. 2: scope (illegally staying third-country nationals, Art. 2(1)); the optional exclusion
  of border cases (Art. 2(2)(a)) and of return as a criminal-law sanction or extradition
  (Art. 2(2)(b)); free movement beneficiaries excluded (Art. 2(3)); the minimum guarantees kept
  for persons excluded under Art. 2(2)(a) (Art. 4(4)).
* Art. 1: subject matter. Art. 3: all nine definitions (third-country national, illegal stay,
  return and its destinations, return decision, removal, entry ban, risk of absconding,
  voluntary departure, vulnerable persons). Art. 4(1) to (3): more favourable provisions.
* Art. 5: best interests of the child, family life, state of health, non-refoulement.
* Art. 6: the obligation to issue a return decision and its exceptions: permit of another
  Member State (Art. 6(2)), take-back under bilateral agreements existing on 13 January 2009
  (Art. 6(3)), autonomous permit (Art. 6(4)), pending renewal (Art. 6(5)).
* Art. 7: voluntary departure of 7 to 30 days (Art. 7(1)), the national option to grant it only
  on application, its extension (Art. 7(2)), obligations during the period (Art. 7(3)), refusal
  or a period shorter than 7 days on an Art. 7(4) ground.
* Art. 8: when removal must and may be enforced; coercive measures (Art. 8(4)); forced-return
  monitoring (Art. 8(6)).
* Art. 9: mandatory and optional postponement of removal.
* Art. 10: unaccompanied minors.
* Art. 11: entry bans: mandatory cases (Art. 11(1)), length of at most five years unless a
  serious threat (Art. 11(2)), the trafficking-victim and humanitarian exceptions and the duty
  to consider withdrawal (Art. 11(3)), consultation (Art. 11(4)).
* Arts. 12 and 13: form, translation, standard form for illegal entrants; remedies, suspension,
  legal advice and free legal aid (Art. 13(4), applicable from 24 December 2011).
* Art. 14: safeguards pending return and written confirmation.
* Art. 15: detention as a last resort (Art. 15(1)), its ordering and speedy judicial review
  (Art. 15(2)), review at reasonable intervals (Art. 15(3)), release (Art. 15(4)), the limits
  of six months (Art. 15(5)) and twelve further months (Art. 15(6)), so 18 months at most.
* Art. 16: conditions of detention. Art. 17: minors and families. Art. 18: emergency
  situations.
* Art. 19: reports; Art. 20: transposition by 24 December 2010 (24 December 2011 for
  Art. 13(4)); Art. 21: replacement of Arts. 23 and 24 of the Schengen Convention; Art. 22:
  entry into force on 13 January 2009.

Art. 23 (addressees) is modelled at the end of the module.

## Case law (texts read from CELLAR on 11 December 2026)

* Kadzoev, C-357/09 PPU (Grand Chamber, 30 November 2009), operative part: the maximum duration
  of Art. 15(5) and (6) includes detention completed in a removal procedure begun before the
  Directive applied (point 1) and detention while the execution of the removal decision was
  suspended by a judicial review (point 3); detention under asylum rules is not detention for
  the purpose of removal (point 2); when the extension possibilities are exhausted Art. 15(4)
  no longer arises (point 4) and the person must be released immediately, whatever his
  documents, conduct or means (point 6, paras. 60 and following). Para. 37: the objective of
  Art. 15(5) and (6) is "to guarantee in any event that detention for the purpose of removal
  does not exceed 18 months".
* El Dridi, C-61/11 PPU (First Chamber, 28 April 2011): the Directive fixes the order of the
  successive stages of the return procedure (para. 34); removal uses the least coercive
  measures possible and detention is allowed only where removal risks being compromised by the
  conduct of the person (para. 39); the stages form a gradation from voluntary departure to
  detention (para. 41). Operative part: Arts. 15 and 16 preclude legislation imposing a prison
  sentence on an illegally staying third-country national on the sole ground that he remains
  on the territory contrary to an order to leave it.

## Assumptions

* Booleans stand for evaluations the Directive leaves to the authorities (risk of absconding
  on objective criteria defined by law, proportionality, due diligence, reasonable prospect of
  removal, reasonable intervals, serious threat).
* Art. 4(4) applies to a person who falls within an Art. 2(2)(a) exclusion used by the Member
  State, even if an Art. 2(2)(b) exclusion also applies.
* Art. 6(5) ("shall consider refraining") is treated as a discretion, like Art. 6(3).
* Art. 7: a period is counted in days from the notification of the return decision, the day of
  notification not counting (as in Art. 3(1) of Regulation 1182/71, `Period.lastDay`); national
  law may fix another starting point. A period of 0 days counts as a period shorter than seven
  days. Art. 7(1) gives no upper limit to an extension under Art. 7(2), so an extended period
  may exceed 30 days.
* Art. 8(2): removal may be enforced the day after the last day of the voluntary departure
  period.
* Art. 11(1), second subparagraph of Art. 11(3): the trafficking-victim exception preserves
  only point (b) of Art. 11(1); a victim who did not comply still receives a ban. The
  humanitarian refusal of Art. 11(3), third subparagraph, applies to mandatory bans too. Ban
  lengths are in months; five years are 60 months. The Directive does not fix when a ban
  starts to run; the start is an input.
* Art. 15: detention is counted in days over all spells for the purpose of removal (Kadzoev
  points 1 and 3), excluding asylum detention (point 2). A national limit in months is turned
  into days from the start of the first counted spell with `Date.addMonths`, so 18 months from
  15 March 2026 are the days up to 15 September 2027. Art. 15(6) needs both a ground (a) or (b)
  and the reasonable efforts of the authorities; it is read as an extension of the national
  maximum, so an initial limit below six months is followed by at most twelve further months.
* Art. 15 presupposes that removal may be enforced (Art. 8(2), El Dridi para. 41): while a
  voluntary departure period runs and no Art. 7(4) risk arises, only the Art. 7(3)
  obligations may be imposed, not detention.
* Art. 18(2): the derogations of Art. 18(1) are available only once the Commission has been
  informed (`Emergency.active`); the text makes informing a duty that accompanies the
  derogation, and it is read here as a condition of it.
* Art. 18(1) allows derogation from the whole of Art. 16(1), including the separation from
  ordinary prisoners, and from Art. 17(2), and longer periods for the judicial review of
  Art. 15(2), third subparagraph; nothing else.
* El Dridi para. 49: Art. 2(2)(b) does not cover a penalty for non-compliance with the period
  for voluntary departure, so `Person.criminalCase` describes a return ordered as or as a
  consequence of a criminal sanction, never the penalty for disobeying an administrative return
  order. The judgment does not decide the position of persons validly excluded under
  Art. 2(2)(b); the model only says that the Directive, and so El Dridi, does not reach them.
-/

namespace EuLaw.Migration.Return

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Arts. 19 to 22) and the governing act -/

/-- Publication in the Official Journal (OJ L 348, 24.12.2008, p. 98); Art. 22 counts from it. -/
def published : Date := ⟨2008, 12, 24⟩

/-- Art. 22: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 22: the Directive entered into force on 13 January 2009. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2009, 1, 13⟩ := by decide

/-- Art. 20(1), first subparagraph: transposition deadline. -/
def transpositionDeadline : Date := ⟨2010, 12, 24⟩

/-- Art. 20(1), first subparagraph: deadline for Art. 13(4) (free legal assistance). -/
def legalAidDeadline : Date := ⟨2011, 12, 24⟩

/-- Art. 19: first Commission report by 24 December 2013, then every three years. -/
def reportDue (k : Nat) : Date := ⟨2013 + 3 * k, 12, 24⟩

/-- Art. 49(1) of Regulation (EU) 2026/2280: the Directive is repealed, for the Member States
    bound by that Regulation, with effect from 17 October 2027. -/
def repealDate : Date := ⟨2027, 10, 17⟩

/-- Art. 50(1) of Regulation (EU) 2026/2280: entry into force on 16 October 2026. -/
def regulation2026_2280InForce : Date := ⟨2026, 10, 16⟩

/-- Arts. 20 and 22, and Art. 49(1) of Regulation (EU) 2026/2280: dates in order. -/
theorem dates_ordered :
    entryIntoForce < transpositionDeadline ∧ transpositionDeadline < legalAidDeadline ∧
      legalAidDeadline < reportDue 0 ∧ regulation2026_2280InForce < repealDate := by decide

/-- The act governing return at a date in a Member State (Art. 22 of this Directive, Arts. 49
    and 50 of Regulation (EU) 2026/2280). -/
inductive Governing where
  /-- Before 13 January 2009: national law and Arts. 23 and 24 of the Schengen Convention. -/
  | before
  /-- Directive 2008/115/EC. -/
  | directive
  /-- Regulation (EU) 2026/2280 (operative provisions, Art. 50(3) of that Regulation). -/
  | regulation
  deriving DecidableEq, Repr

/-- Art. 22, and Art. 49(1) of Regulation (EU) 2026/2280, for a State bound by the Directive
    (not Ireland, recital 27); `bound` says whether that State is also bound by the Regulation,
    whose Art. 49(1) repeals the Directive only for the States it binds. -/
def governing (bound : Bool) (d : Date) : Governing :=
  if d < entryIntoForce then .before
  else if bound && decide (repealDate ≤ d) then .regulation
  else .directive

/-- Art. 49(1) of Regulation (EU) 2026/2280: on 11 December 2026 the Directive governs in every
    Member State bound by it. -/
theorem governing_today (bound : Bool) : governing bound ⟨2026, 12, 11⟩ = .directive := by
  cases bound <;> decide

/-- Art. 49(1) of Regulation (EU) 2026/2280: the repeal operates only for the States bound by
    the Regulation; for a State bound by the Directive but not by the Regulation the Directive
    would continue to govern after 17 October 2027. -/
theorem governing_not_bound : governing false ⟨2028, 1, 1⟩ = .directive := by decide

/-- Art. 21: the Directive replaces Arts. 23 and 24 of the Convention implementing the Schengen
    Agreement. -/
def replacedSchengenArticles : List Nat := [23, 24]

/-! ## Scope (Arts. 2 and 4(4)) -/

/-- Art. 2(2): the options a Member State has used. -/
structure ScopeOptions where
  /-- Art. 2(2)(a): border cases excluded. -/
  excludeBorderCases : Bool
  /-- Art. 2(2)(b): criminal-law cases and extradition excluded. -/
  excludeCriminalCases : Bool
  deriving DecidableEq, Repr

/-- Art. 2 and Art. 3(1), (2): the facts that decide scope. -/
structure Person where
  /-- Art. 3(2): illegal stay of a third-country national. -/
  illegallyStaying : Bool
  /-- Art. 2(3): enjoys the Union right of free movement. -/
  freeMovement : Bool
  /-- Art. 2(2)(a): refused entry, or apprehended or intercepted at an irregular crossing of the
      external border, without a later authorisation or right to stay. -/
  borderCase : Bool
  /-- Art. 2(2)(b): return as or as a consequence of a criminal-law sanction, or extradition;
      not a penalty for non-compliance with an administrative return order (El Dridi,
      C-61/11 PPU, para. 49). -/
  criminalCase : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1) and (3): the person is a potential subject of the Directive. -/
def Person.covered (p : Person) : Bool := p.illegallyStaying && !p.freeMovement

/-- Art. 2(2)(a): excluded as a border case. -/
def excludedBorder (o : ScopeOptions) (p : Person) : Bool :=
  p.covered && o.excludeBorderCases && p.borderCase

/-- Art. 2(2)(b): excluded as a criminal-law case. -/
def excludedCriminal (o : ScopeOptions) (p : Person) : Bool :=
  p.covered && o.excludeCriminalCases && p.criminalCase

/-- Art. 2: the Directive applies. -/
def inScope (o : ScopeOptions) (p : Person) : Bool :=
  p.covered && !excludedBorder o p && !excludedCriminal o p

/-- Guarantees of the Directive, used to compare full scope and Art. 4(4). -/
inductive Guarantee where
  /-- Art. 5 and Art. 4(4)(b): non-refoulement. -/
  | nonRefoulement
  /-- Art. 6: a return decision with the safeguards of Chapter III. -/
  | returnDecision
  /-- Art. 7: voluntary departure. -/
  | voluntaryDeparture
  /-- Art. 8(4) and (5): limits on coercive measures. -/
  | coerciveLimits
  /-- Art. 9(2)(a): postponement for physical state or mental capacity. -/
  | postponementHealth
  /-- Art. 14(1)(b): emergency health care. -/
  | emergencyHealthCare
  /-- Art. 14(1)(d): special needs of vulnerable persons. -/
  | vulnerableNeeds
  /-- Arts. 12 and 13: form and remedies. -/
  | formAndRemedies
  /-- Art. 15(5) and (6): the maximum length of detention. -/
  | detentionLimit
  /-- Art. 16: conditions of detention. -/
  | detentionConditions
  /-- Art. 17: minors and families in detention. -/
  | minorsAndFamilies
  deriving DecidableEq, Repr

/-- Art. 4(4)(a) and (b): the guarantees kept for persons excluded under Art. 2(2)(a). -/
def art4_4Guarantees : List Guarantee :=
  [.coerciveLimits, .postponementHealth, .emergencyHealthCare, .vulnerableNeeds,
   .detentionConditions, .minorsAndFamilies, .nonRefoulement]

/-- Arts. 5 to 17: the guarantees of a person within scope. -/
def allGuarantees : List Guarantee :=
  [.nonRefoulement, .returnDecision, .voluntaryDeparture, .coerciveLimits, .postponementHealth,
   .emergencyHealthCare, .vulnerableNeeds, .formAndRemedies, .detentionLimit,
   .detentionConditions, .minorsAndFamilies]

/-- Arts. 2 and 4(4): the guarantees the Directive gives to a person. -/
def guarantees (o : ScopeOptions) (p : Person) : List Guarantee :=
  if inScope o p then allGuarantees
  else if excludedBorder o p then art4_4Guarantees
  else []

/-- Art. 4(4)(b): a border case excluded under Art. 2(2)(a) keeps non-refoulement and the
    conditions of detention of Arts. 16 and 17. -/
theorem border_keeps_minimum (o : ScopeOptions) (p : Person) (h : excludedBorder o p = true) :
    Guarantee.nonRefoulement ∈ guarantees o p ∧ Guarantee.detentionConditions ∈ guarantees o p ∧
      Guarantee.minorsAndFamilies ∈ guarantees o p := by
  have hs : inScope o p = false := by simp [inScope, h]
  simp [guarantees, hs, h, art4_4Guarantees]

/-- Art. 4(4) does not list Art. 15: a person excluded under Art. 2(2)(a) has no detention cap
    under the Directive (counterexample to "every illegally staying person has the 18-month
    limit"). -/
theorem border_no_detention_limit (o : ScopeOptions) (p : Person)
    (h : excludedBorder o p = true) : Guarantee.detentionLimit ∉ guarantees o p := by
  have hs : inScope o p = false := by simp [inScope, h]
  simp [guarantees, hs, h, art4_4Guarantees]

/-- Art. 2(2)(b): a person excluded as a criminal-law case keeps no guarantee of the Directive
    (Art. 4(4) covers only Art. 2(2)(a); the Charter still applies). -/
theorem criminal_no_guarantees :
    guarantees ⟨false, true⟩ ⟨true, false, false, true⟩ = [] := by decide

/-- Art. 2(3): free movement beneficiaries are never within scope. -/
theorem freeMovement_not_inScope (o : ScopeOptions) (p : Person) (h : p.freeMovement = true) :
    inScope o p = false := by
  simp [inScope, Person.covered, h]

/-- Art. 2(1) and (2): without the options, every illegally staying third-country national is
    within scope. -/
theorem inScope_without_options (p : Person) (h1 : p.illegallyStaying = true)
    (h2 : p.freeMovement = false) : inScope ⟨false, false⟩ p = true := by
  simp [inScope, excludedBorder, excludedCriminal, Person.covered, h1, h2]

/-! ## Art. 5: principles -/

/-- Art. 5(a) to (c) and the closing words: what the authorities take into account. -/
structure Art5Account where
  /-- Art. 5(a). -/
  bestInterestsOfChild : Bool
  /-- Art. 5(b). -/
  familyLife : Bool
  /-- Art. 5(c). -/
  stateOfHealth : Bool
  /-- Art. 5, closing words. -/
  nonRefoulement : Bool
  deriving DecidableEq, Repr

/-- Art. 5: all four are respected. -/
def Art5Account.compliant (a : Art5Account) : Bool :=
  a.bestInterestsOfChild && a.familyLife && a.stateOfHealth && a.nonRefoulement

/-! ## Art. 6: return decision -/

/-- Art. 6(2) to (5): facts relevant to the duty to issue a return decision. -/
structure Art6Facts where
  /-- Art. 6(2): valid permit or authorisation of another Member State. -/
  permitOtherMS : Bool
  /-- Art. 6(2): failed to go to that Member State immediately. -/
  failedToGo : Bool
  /-- Art. 6(2): immediate departure required for public policy or national security. -/
  publicPolicy : Bool
  /-- Art. 6(3): taken back by another Member State under a bilateral agreement or arrangement. -/
  takenBack : Bool
  /-- Art. 6(3): date of that agreement or arrangement. -/
  agreementDate : Date
  /-- Art. 6(4): autonomous permit granted for compassionate, humanitarian or other reasons. -/
  autonomousPermit : Bool
  /-- Art. 6(5): pending procedure for renewal of a permit. -/
  pendingRenewal : Bool
  deriving DecidableEq, Repr

/-- Art. 6: the position of the Member State. -/
inductive Art6Outcome where
  /-- Art. 6(1): a return decision must be issued. -/
  | mustIssue
  /-- Art. 6(2): the person is required to go to the other Member State. -/
  | goToOtherMS
  /-- Art. 6(3) or (5): the Member State may refrain. -/
  | mayRefrain
  /-- Art. 6(4): no return decision may be issued (or it is withdrawn or suspended). -/
  | noDecision
  deriving DecidableEq, Repr

/-- Art. 6(3): the bilateral agreement must exist on the date of entry into force (Art. 22). -/
def Art6Facts.oldAgreement (f : Art6Facts) : Bool := decide (f.agreementDate ≤ entryIntoForce)

/-- Art. 6(1) to (5). -/
def art6 (f : Art6Facts) : Art6Outcome :=
  if f.autonomousPermit then .noDecision
  else if f.permitOtherMS && !f.failedToGo && !f.publicPolicy then .goToOtherMS
  else if f.takenBack && f.oldAgreement then .mayRefrain
  else if f.pendingRenewal then .mayRefrain
  else .mustIssue

/-- Art. 6(1): without an exception, a return decision must be issued. -/
theorem art6_mustIssue (f : Art6Facts) (h1 : f.autonomousPermit = false)
    (h2 : f.permitOtherMS = false) (h3 : f.takenBack = false) (h4 : f.pendingRenewal = false) :
    art6 f = .mustIssue := by
  simp [art6, h1, h2, h3, h4]

/-- Art. 6(4): an autonomous permit excludes a return decision. -/
theorem art6_autonomous (f : Art6Facts) (h : f.autonomousPermit = true) :
    art6 f = .noDecision := by simp [art6, h]

/-- Art. 6(2), second sentence: non-compliance with the requirement to go to the other Member
    State brings back Art. 6(1) when no other exception applies. -/
theorem art6_failedToGo (f : Art6Facts) (h0 : f.autonomousPermit = false)
    (h1 : f.failedToGo = true) (h3 : f.takenBack = false) (h4 : f.pendingRenewal = false) :
    art6 f = .mustIssue := by
  simp [art6, h0, h1, h3, h4]

/-- Art. 6(3): a take-back agreement concluded after 13 January 2009 does not allow refraining. -/
theorem art6_newAgreement :
    art6 ⟨false, false, false, true, ⟨2015, 1, 1⟩, false, false⟩ = .mustIssue := by decide

/-! ## Art. 7: voluntary departure -/

/-- Art. 7(4) grounds. -/
structure Art7_4 where
  /-- Art. 7(4) and Art. 3(7): risk of absconding. -/
  riskOfAbsconding : Bool
  /-- Art. 7(4): application for a legal stay dismissed as manifestly unfounded or fraudulent. -/
  manifestlyUnfounded : Bool
  /-- Art. 7(4): risk to public policy, public security or national security. -/
  publicPolicyRisk : Bool
  deriving DecidableEq, Repr

/-- Art. 7(4): at least one ground applies. -/
def Art7_4.any (g : Art7_4) : Bool :=
  g.riskOfAbsconding || g.manifestlyUnfounded || g.publicPolicyRisk

/-- Art. 7: the facts of a case. -/
structure DepartureCase where
  /-- Art. 7(4) grounds. -/
  grounds : Art7_4
  /-- Art. 7(1), first subparagraph: national law grants the period only on application. -/
  applicationRequired : Bool
  /-- Art. 7(1): the person applied. -/
  applied : Bool
  /-- Art. 7(2): an extension is necessary (length of stay, children at school, links). -/
  extensionNecessary : Bool
  deriving DecidableEq, Repr

/-- Art. 7(1) and (2): what the return decision grants. -/
structure DepartureGrant where
  /-- Art. 7(1): period in days, or none. -/
  period : Option Nat
  /-- Art. 7(2): extension in days. -/
  extension : Nat
  deriving DecidableEq, Repr

/-- Art. 7(1): the minimum period. -/
abbrev minDays : Nat := 7

/-- Art. 7(1): the maximum initial period. -/
abbrev maxDays : Nat := 30

/-- Art. 7(1), (2) and (4): the grant is lawful. -/
def DepartureGrant.lawful (c : DepartureCase) (g : DepartureGrant) : Bool :=
  match g.period with
  | none => g.extension == 0 && (c.grounds.any || (c.applicationRequired && !c.applied))
  | some d =>
      ((minDays ≤ d && d ≤ maxDays) || (c.grounds.any && d < minDays)) &&
        (!c.extensionNecessary || 0 < g.extension)

/-- Art. 7(1) and (2): total days granted. -/
def DepartureGrant.totalDays (g : DepartureGrant) : Nat :=
  match g.period with
  | none => 0
  | some d => d + g.extension

/-- Art. 7(1) and Art. 7(4): a lawfully granted period is at least seven days unless an
    Art. 7(4) ground applies. -/
theorem period_ge_seven (c : DepartureCase) (g : DepartureGrant) (d : Nat)
    (hl : g.lawful c = true) (hp : g.period = some d) (hg : c.grounds.any = false) :
    7 ≤ d := by
  simp [DepartureGrant.lawful, hp, hg, minDays, maxDays] at hl
  omega

/-- Art. 7(1): without an Art. 7(4) ground and with no unmet application requirement, a period
    must be granted. -/
theorem period_required (c : DepartureCase) (g : DepartureGrant) (hl : g.lawful c = true)
    (hg : c.grounds.any = false) (ha : (c.applicationRequired && !c.applied) = false) :
    g.period.isSome = true := by
  cases hp : g.period with
  | none => simp [DepartureGrant.lawful, hp, hg, ha] at hl
  | some d => rfl

/-- Art. 7(1): an initial period is at most 30 days. -/
theorem period_le_thirty (c : DepartureCase) (g : DepartureGrant) (d : Nat)
    (hl : g.lawful c = true) (hp : g.period = some d) : d ≤ 30 := by
  simp [DepartureGrant.lawful, hp, minDays, maxDays] at hl
  omega

/-- Art. 7(4): a three-day period is lawful when there is a risk of absconding
    (counterexample to "a period is always at least seven days"). -/
theorem short_period_lawful :
    DepartureGrant.lawful ⟨⟨true, false, false⟩, false, false, false⟩ ⟨some 3, 0⟩ = true := by
  decide

/-- Art. 7(1): under the application option, no period is lawful without any Art. 7(4) ground
    when no application was made. -/
theorem no_period_without_application :
    DepartureGrant.lawful ⟨⟨false, false, false⟩, true, false, false⟩ ⟨none, 0⟩ = true := by
  decide

/-- Art. 7(2): an extended period may exceed 30 days (counterexample to "voluntary departure
    never exceeds 30 days"). -/
theorem extended_beyond_thirty :
    DepartureGrant.lawful ⟨⟨false, false, false⟩, false, false, true⟩ ⟨some 30, 30⟩ = true ∧
      DepartureGrant.totalDays ⟨some 30, 30⟩ = 60 := by decide

/-- Art. 7(1) and Art. 3(1) of Regulation 1182/71: the last day of the voluntary departure
    period, counted from notification. -/
def lastDepartureDay (notified : Date) (days : Nat) : Nat := (Period.days days).lastDay notified

/-! ## Arts. 8 and 9: removal and postponement -/

/-- Art. 8(1) and (2): the state of a return decision at a day. -/
structure RemovalState where
  /-- Art. 7: the grant. -/
  grant : DepartureGrant
  /-- Date of notification of the return decision. -/
  notified : Date
  /-- The person complied with the obligation to return. -/
  complied : Bool
  /-- Art. 8(2): an Art. 7(4) risk arose during the period. -/
  riskArose : Bool
  deriving DecidableEq, Repr

/-- Art. 8(1) and (2): removal may be enforced on day `today` (a day number). -/
def mayEnforce (s : RemovalState) (today : Nat) : Bool :=
  !s.complied &&
    match s.grant.period with
    | none => true
    | some _ => decide (lastDepartureDay s.notified s.grant.totalDays < today) || s.riskArose

/-- Art. 9(1) and (2): grounds for postponing removal. -/
structure PostponementFacts where
  /-- Art. 9(1)(a): removal would violate non-refoulement. -/
  refoulement : Bool
  /-- Art. 9(1)(b) and Art. 13(2): suspensive effect granted. -/
  suspensiveEffect : Bool
  /-- Art. 9(2)(a): physical state or mental capacity. -/
  physicalState : Bool
  /-- Art. 9(2)(b): technical reasons. -/
  technical : Bool
  deriving DecidableEq, Repr

/-- Art. 9: the kind of postponement. -/
inductive Postponement where
  /-- Art. 9(1): must postpone. -/
  | mandatory
  /-- Art. 9(2): may postpone. -/
  | optional
  /-- No ground. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 9(1) and (2). -/
def postponement (f : PostponementFacts) : Postponement :=
  if f.refoulement || f.suspensiveEffect then .mandatory
  else if f.physicalState || f.technical then .optional
  else .none

/-- Arts. 8, 9 and 10(2): removal may lawfully take place on day `today`. `minorSafe` is the
    Art. 10(2) check for an unaccompanied minor (true for adults). -/
def removalLawful (s : RemovalState) (f : PostponementFacts) (minorSafe : Bool) (today : Nat) :
    Bool :=
  mayEnforce s today && postponement f != .mandatory && minorSafe

/-- Art. 9(1)(a) and Art. 5: removal is never lawful when it would violate non-refoulement. -/
theorem no_refoulement (s : RemovalState) (f : PostponementFacts) (m : Bool) (t : Nat)
    (h : f.refoulement = true) : removalLawful s f m t = false := by
  simp [removalLawful, postponement, h]

/-- Art. 8(2): during the period, without an Art. 7(4) risk, removal is not enforceable. -/
theorem no_removal_during_period (s : RemovalState) (d t : Nat) (hp : s.grant.period = some d)
    (hr : s.riskArose = false) (ht : t ≤ lastDepartureDay s.notified s.grant.totalDays) :
    mayEnforce s t = false := by
  have : ¬ lastDepartureDay s.notified s.grant.totalDays < t := Nat.not_lt.mpr ht
  simp [mayEnforce, hp, hr, this]

/-- Art. 8(1): without a period, removal is enforceable at once (if not complied). -/
theorem enforce_without_period (s : RemovalState) (t : Nat) (hp : s.grant.period = none)
    (hc : s.complied = false) : mayEnforce s t = true := by
  simp [mayEnforce, hp, hc]

/-- Art. 8(4) to (6): the conduct of a forced removal. -/
structure RemovalConduct where
  /-- Art. 8(4): coercive measures as a last resort, proportionate, no more than reasonable
      force, with respect for dignity and physical integrity. -/
  coercionProportionate : Bool
  /-- Art. 8(5): Common Guidelines of Decision 2004/573/EC taken into account for air removals. -/
  airGuidelines : Bool
  /-- Art. 8(6): effective forced-return monitoring system. -/
  monitoring : Bool
  deriving DecidableEq, Repr

/-- Art. 8(4) to (6). -/
def RemovalConduct.compliant (c : RemovalConduct) : Bool :=
  c.coercionProportionate && c.airGuidelines && c.monitoring

/-! ## Art. 10: unaccompanied minors -/

/-- Art. 10(1) and (2). -/
structure MinorCase where
  /-- Art. 10(1): assistance by bodies other than the enforcing authorities. -/
  independentAssistance : Bool
  /-- Art. 10(2): return to a family member. -/
  toFamily : Bool
  /-- Art. 10(2): return to a nominated guardian. -/
  toGuardian : Bool
  /-- Art. 10(2): adequate reception facilities in the State of return. -/
  toReception : Bool
  deriving DecidableEq, Repr

/-- Art. 10(1): a return decision may be issued. -/
def MinorCase.decisionAllowed (m : MinorCase) : Bool := m.independentAssistance

/-- Art. 10(2): removal may take place. -/
def MinorCase.removalAllowed (m : MinorCase) : Bool := m.toFamily || m.toGuardian || m.toReception

/-- Art. 10(2): without family, guardian or reception facilities no unaccompanied minor is
    removed. -/
theorem minor_not_removed (s : RemovalState) (f : PostponementFacts) (t : Nat) :
    removalLawful s f (MinorCase.removalAllowed ⟨true, false, false, false⟩) t = false := by
  simp [removalLawful, MinorCase.removalAllowed]

/-! ## Art. 11: entry ban -/

/-- Art. 11(1) and (3): facts. -/
structure BanFacts where
  /-- Art. 11(1)(a): no period for voluntary departure was granted. -/
  noPeriod : Bool
  /-- Art. 11(1)(b): the obligation to return was not complied with. -/
  notComplied : Bool
  /-- Art. 11(3), second subparagraph: victim of trafficking with a permit under Directive
      2004/81/EC who cooperates. -/
  traffickingVictim : Bool
  /-- Art. 11(2) and (3): threat to public policy, public security or national security. -/
  threat : Bool
  /-- Art. 11(3), third subparagraph: the Member State refrains for humanitarian reasons. -/
  humanitarian : Bool
  deriving DecidableEq, Repr

/-- Art. 11: the status of an entry ban. -/
inductive BanRule where
  /-- Art. 11(1), first subparagraph. -/
  | mandatory
  /-- Art. 11(1), second subparagraph, or Art. 11(3), third subparagraph. -/
  | optional
  /-- Art. 11(3), second subparagraph. -/
  | prohibited
  deriving DecidableEq, Repr

/-- Art. 11(1) and (3). -/
def banRule (b : BanFacts) : BanRule :=
  if b.traffickingVictim && !b.threat && !b.notComplied then .prohibited
  else if b.humanitarian then .optional
  else if b.noPeriod || b.notComplied then .mandatory
  else .optional

/-- Art. 11(1)(a): an entry ban is mandatory when no period for voluntary departure was
    granted, unless the trafficking-victim or humanitarian exception of Art. 11(3) applies. -/
theorem ban_mandatory_no_period (b : BanFacts) (h : b.noPeriod = true)
    (ht : b.traffickingVictim = false) (hh : b.humanitarian = false) :
    banRule b = .mandatory := by
  simp [banRule, h, ht, hh]

/-- Art. 11(1)(b) and Art. 11(3), second subparagraph: non-compliance makes the ban mandatory
    even for a cooperating trafficking victim, absent a humanitarian refusal. -/
theorem ban_mandatory_notComplied (b : BanFacts) (h : b.notComplied = true)
    (hh : b.humanitarian = false) : banRule b = .mandatory := by
  simp [banRule, h, hh]

/-- Art. 11(3), second subparagraph: a cooperating trafficking victim given no period for
    voluntary departure who left receives no ban (counterexample to "no period always means an
    entry ban"). -/
theorem trafficking_no_ban : banRule ⟨true, false, true, false, false⟩ = .prohibited := by decide

/-- Art. 11(3), third subparagraph: humanitarian reasons lift the mandatory ban. -/
theorem humanitarian_no_ban : banRule ⟨true, true, false, false, true⟩ = .optional := by decide

/-- Art. 11(2): five years, in months. -/
abbrev maxBanMonths : Nat := 60

/-- Art. 11(2): the length is lawful. -/
def banLengthLawful (months : Nat) (seriousThreat : Bool) : Bool :=
  seriousThreat || decide (months ≤ maxBanMonths)

/-- Art. 11(2): without a serious threat, a ban is at most five years. -/
theorem ban_le_five_years (m : Nat) (h : banLengthLawful m false = true) : m ≤ 60 := by
  simp [banLengthLawful] at h
  exact h

/-- Art. 11(2), second sentence: a serious threat allows a ban over five years (counterexample to
    "an entry ban never exceeds five years"). -/
theorem long_ban_serious_threat : banLengthLawful 120 true = true := by decide

/-- Art. 11(2): the last day of a ban of `months` from its start. -/
def banEnd (start : Date) (months : Nat) : Date := start.addMonths months

/-- Art. 11(3), first subparagraph: the Member State must consider withdrawing or suspending an
    optional ban when the person shows he left in full compliance. -/
def mustConsiderWithdrawal (b : BanFacts) (leftInCompliance : Bool) : Bool :=
  banRule b == .optional && !b.noPeriod && !b.notComplied && leftInCompliance

/-- Art. 11(4): before a permit to a person banned by another Member State, consultation of
    that Member State is required. -/
def consultationRequired (bannedByOther permitConsidered : Bool) : Bool :=
  bannedByOther && permitConsidered

/-! ## Arts. 12 to 14: procedural safeguards -/

/-- Art. 12: form of decisions related to return. -/
structure FormFacts where
  /-- Art. 12(1): in writing. -/
  written : Bool
  /-- Art. 12(1): reasons in fact (possibly limited under national law) and in law. -/
  reasons : Bool
  /-- Art. 12(1): information on remedies. -/
  remediesInfo : Bool
  /-- Art. 12(2): translation provided upon request. -/
  translated : Bool
  /-- Art. 12(3): the person entered illegally without later authorisation. -/
  illegalEntrant : Bool
  /-- Art. 12(3): the Member State uses the option. -/
  standardFormOption : Bool
  /-- Art. 12(3): standard form used. -/
  standardForm : Bool
  /-- Art. 12(3): number of languages of the information sheets. -/
  sheetLanguages : Nat
  deriving DecidableEq, Repr

/-- Art. 12(1) to (3). -/
def FormFacts.compliant (f : FormFacts) : Bool :=
  f.written && f.reasons && f.remediesInfo &&
    (if f.illegalEntrant && f.standardFormOption then f.standardForm && 5 ≤ f.sheetLanguages
     else f.translated)

/-- Art. 13: remedies. -/
structure RemedyFacts where
  /-- Art. 13(1): effective remedy before a judicial or administrative authority or an
      impartial and independent body. -/
  effectiveRemedy : Bool
  /-- Art. 13(2): power to suspend enforcement temporarily (or suspension under national law). -/
  canSuspend : Bool
  /-- Art. 13(3): legal advice, representation and linguistic assistance. -/
  legalAdvice : Bool
  /-- Art. 13(4): free legal assistance on request under national legal aid rules. -/
  freeLegalAid : Bool
  deriving DecidableEq, Repr

/-- Art. 13 and Art. 20(1): compliance at date `d` (Art. 13(4) only from 24 December 2011). -/
def RemedyFacts.compliant (r : RemedyFacts) (d : Date) : Bool :=
  r.effectiveRemedy && r.canSuspend && r.legalAdvice &&
    (decide (d < legalAidDeadline) || r.freeLegalAid)

/-- Art. 20(1): before 24 December 2011 Art. 13(4) did not yet have to be transposed. -/
theorem legalAid_not_due_2011 :
    RemedyFacts.compliant ⟨true, true, true, false⟩ ⟨2011, 6, 1⟩ = true ∧
    RemedyFacts.compliant ⟨true, true, true, false⟩ ⟨2026, 12, 11⟩ = false := by decide

/-- Art. 14(1): situations in which the safeguards apply. -/
inductive Situation where
  /-- Art. 7: during the period for voluntary departure. -/
  | voluntaryDeparture
  /-- Art. 9: removal postponed. -/
  | postponed
  /-- Arts. 16 and 17: in detention (Art. 14(1) excluded). -/
  | detained
  /-- Other. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 14(1)(a) to (d): the safeguards. -/
inductive Safeguard where
  /-- Art. 14(1)(a). -/
  | familyUnity
  /-- Art. 14(1)(b). -/
  | emergencyHealthCare
  /-- Art. 14(1)(c). -/
  | basicEducation
  /-- Art. 14(1)(d). -/
  | vulnerableNeeds
  /-- Art. 14(2): written confirmation. -/
  | writtenConfirmation
  deriving DecidableEq, Repr

/-- Art. 14(1) and (2): safeguards in a situation. -/
def safeguards : Situation → List Safeguard
  | .voluntaryDeparture | .postponed =>
      [.familyUnity, .emergencyHealthCare, .basicEducation, .vulnerableNeeds, .writtenConfirmation]
  | _ => []

/-! ## Art. 15: detention -/

/-- Art. 15(1) and (4): conditions for detention. -/
structure DetentionFacts where
  /-- Art. 15(1): subject of return procedures, detained to prepare return or carry out removal. -/
  forReturn : Bool
  /-- Art. 15(1): less coercive measures would be sufficient. -/
  lessCoerciveSufficient : Bool
  /-- Art. 15(1)(a): risk of absconding. -/
  riskOfAbsconding : Bool
  /-- Art. 15(1)(b): avoids or hampers the preparation of return or removal. -/
  hampers : Bool
  /-- Art. 15(1), second subparagraph: removal arrangements in progress with due diligence. -/
  dueDiligence : Bool
  /-- Art. 15(4): reasonable prospect of removal (Kadzoev point 5: a real prospect). -/
  reasonableProspect : Bool
  /-- Art. 8(2): removal is enforceable (El Dridi para. 41). -/
  removalEnforceable : Bool
  deriving DecidableEq, Repr

/-- Art. 15(1) and (4): detention is justified. The grounds (a) and (b) are examples ("in
    particular"), so they are not required. -/
def DetentionFacts.justified (f : DetentionFacts) : Bool :=
  f.forReturn && !f.lessCoerciveSufficient && f.dueDiligence && f.reasonableProspect &&
    f.removalEnforceable

/-- Art. 15(1): detention is a last resort: never justified when less coercive measures
    suffice. -/
theorem last_resort (f : DetentionFacts) (h : f.lessCoerciveSufficient = true) :
    f.justified = false := by simp [DetentionFacts.justified, h]

/-- Arts. 7, 8(2) and 15(1), El Dridi para. 41: no detention while a voluntary departure period
    runs and no Art. 7(4) risk arose. -/
theorem no_detention_during_period (f : DetentionFacts) (s : RemovalState) (d t : Nat)
    (he : f.removalEnforceable = mayEnforce s t) (hp : s.grant.period = some d)
    (hr : s.riskArose = false) (ht : t ≤ lastDepartureDay s.notified s.grant.totalDays) :
    f.justified = false := by
  rw [no_removal_during_period s d t hp hr ht] at he
  simp [DetentionFacts.justified, he]

/-- Art. 18(1) and (2): an emergency allows derogation from Arts. 16(1) and 17(2) when the
    Commission is informed. -/
structure Emergency where
  /-- Art. 18(1): exceptionally large number placing an unforeseen heavy burden. -/
  declared : Bool
  /-- Art. 18(2): the Commission is informed. -/
  commissionInformed : Bool
  deriving DecidableEq, Repr

/-- Art. 18(1) and (2): derogation is available. -/
def Emergency.active (e : Emergency) : Bool := e.declared && e.commissionInformed

/-- Art. 15(2), third subparagraph: judicial review of administrative detention. -/
inductive JudicialReview where
  /-- Art. 15(2)(a): speedy review ex officio. -/
  | exOfficio
  /-- Art. 15(2)(b): proceedings on application, with immediate information. -/
  | onApplication (informed : Bool)
  /-- No review. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 15(2) and (3), Art. 18(1): the national procedure. -/
structure DetentionProcedure where
  /-- Art. 15(2): ordered by an administrative (true) or judicial (false) authority. -/
  administrative : Bool
  /-- Art. 15(2): in writing with reasons in fact and law. -/
  writtenReasons : Bool
  /-- Art. 15(2), third subparagraph. -/
  review : JudicialReview
  /-- Art. 15(2): the review is speedy (Art. 18(1) may allow longer periods). -/
  speedy : Bool
  /-- Art. 15(3): review at reasonable intervals, on application or ex officio. -/
  periodicReview : Bool
  /-- Art. 15(3): judicial supervision of reviews of prolonged detention. -/
  judicialSupervision : Bool
  deriving DecidableEq, Repr

/-- Art. 15(2), (3) and Art. 18(1) (an active emergency allows longer review periods). -/
def DetentionProcedure.compliant (p : DetentionProcedure) (em : Emergency) : Bool :=
  p.writtenReasons && p.periodicReview && p.judicialSupervision &&
    (!p.administrative ||
      ((match p.review with
        | .exOfficio => true
        | .onApplication i => i
        | .none => false) && (p.speedy || em.active)))

/-- Art. 15(5) and (6): a national detention regime, in months. -/
structure Regime where
  /-- Art. 15(5): the limited period set by the Member State. -/
  initialMonths : Nat
  /-- Art. 15(6): the further period allowed by national law. -/
  extensionMonths : Nat
  deriving DecidableEq, Repr

/-- Art. 15(5): at most six months. -/
abbrev initialCap : Nat := 6

/-- Art. 15(6): at most twelve further months. -/
abbrev extensionCap : Nat := 12

/-- Art. 15(5) and (6): the regime complies. -/
def Regime.compliant (r : Regime) : Bool :=
  decide (r.initialMonths ≤ initialCap) && decide (r.extensionMonths ≤ extensionCap)

/-- Art. 15(6): facts for the extension. -/
structure ExtensionFacts where
  /-- Art. 15(6)(a): lack of cooperation. -/
  lackOfCooperation : Bool
  /-- Art. 15(6)(b): delays in obtaining documents from third countries. -/
  documentDelays : Bool
  /-- Art. 15(6): all reasonable efforts made, removal likely to last longer. -/
  reasonableEfforts : Bool
  deriving DecidableEq, Repr

/-- Art. 15(6): an extension may be granted. -/
def ExtensionFacts.allowed (e : ExtensionFacts) : Bool :=
  (e.lackOfCooperation || e.documentDelays) && e.reasonableEfforts

/-- Art. 15(5) and (6): the maximum length in months in a case. -/
def maxMonths (r : Regime) (e : ExtensionFacts) : Nat :=
  r.initialMonths + (if e.allowed then r.extensionMonths else 0)

/-- Art. 15(5) and (6), Kadzoev para. 37: under a compliant regime detention never exceeds
    18 months. -/
theorem maxMonths_le_18 (r : Regime) (e : ExtensionFacts) (h : r.compliant = true) :
    maxMonths r e ≤ 18 := by
  simp [Regime.compliant, initialCap, extensionCap] at h
  unfold maxMonths
  split <;> omega

/-- Art. 15(5): without an Art. 15(6) ground, at most six months. -/
theorem maxMonths_le_6 (r : Regime) (e : ExtensionFacts) (h : r.compliant = true)
    (he : e.allowed = false) : maxMonths r e ≤ 6 := by
  simp [Regime.compliant, initialCap, extensionCap] at h
  simp [maxMonths, he]; omega

/-- Art. 15(6): the maximal compliant regime reaches exactly 18 months (non-vacuity witness). -/
theorem eighteen_reached :
    (Regime.compliant ⟨6, 12⟩ = true) ∧ maxMonths ⟨6, 12⟩ ⟨true, false, true⟩ = 18 := by decide

/-- Art. 15(6): without reasonable efforts, lack of cooperation does not extend detention. -/
theorem no_extension_without_efforts : maxMonths ⟨6, 12⟩ ⟨true, true, false⟩ = 6 := by decide

/-- Helper (Art. 15(5) and (6)): `addMonths` is monotone in the number of months. -/
theorem addMonths_key_le (d : Date) {a b : Nat} (h : a ≤ b) :
    (d.addMonths a).key ≤ (d.addMonths b).key := by
  rcases Nat.eq_or_lt_of_le h with rfl | hlt
  · exact Nat.le_refl _
  · have h1 := daysInMonth_le ((d.year * 12 + (d.month - 1) + a) / 12)
      ((d.year * 12 + (d.month - 1) + a) % 12 + 1)
    have h2 := Nat.min_le_right d.day
      (daysInMonth ((d.year * 12 + (d.month - 1) + a) / 12)
        ((d.year * 12 + (d.month - 1) + a) % 12 + 1))
    simp only [Date.addMonths, Date.key]
    omega

/-- Helper (Art. 15(5) and (6)): monotonicity in days. -/
theorem addMonths_toDays_le {d : Date} (hd : d.Valid) {a b : Nat} (h : a ≤ b) :
    (d.addMonths a).toDays ≤ (d.addMonths b).toDays :=
  Date.toDays_le_of_key_le (Date.addMonths_valid hd a) (Date.addMonths_valid hd b)
    (addMonths_key_le d h)

/-- Art. 15(5) and (6): the last day of lawful detention from the start of the first counted
    spell. -/
def releaseBy (r : Regime) (e : ExtensionFacts) (start : Date) : Date :=
  start.addMonths (maxMonths r e)

/-- Art. 15(5) and (6), Kadzoev para. 37: under a compliant regime the release date is never
    later than 18 months after the start. -/
theorem releaseBy_le_18 (r : Regime) (e : ExtensionFacts) {start : Date} (hs : start.Valid)
    (h : r.compliant = true) : releaseBy r e start ≤ start.addMonths 18 :=
  addMonths_toDays_le hs (maxMonths_le_18 r e h)

/-- Art. 15, Kadzoev C-357/09 PPU points 1 to 3: the basis of a spell of detention. -/
inductive Basis where
  /-- Art. 15: detention for the purpose of removal. -/
  | removal
  /-- Kadzoev point 1: removal detention before the Directive applied. -/
  | removalBeforeDirective
  /-- Kadzoev point 3: removal detention while execution was suspended by judicial review. -/
  | removalSuspended
  /-- Kadzoev point 2: detention under asylum rules. -/
  | asylum
  deriving DecidableEq, Repr

/-- Kadzoev points 1 to 3: whether a spell counts toward the Art. 15(5) and (6) limit. -/
def Basis.counts : Basis → Bool
  | .asylum => false
  | _ => true

/-- Art. 15: a spell of detention. -/
structure Spell where
  /-- Art. 15: basis of the detention. -/
  basis : Basis
  /-- Art. 15: length in days. -/
  days : Nat
  deriving DecidableEq, Repr

/-- Art. 15(5) and (6), Kadzoev: the days counted toward the maximum. -/
def countedDays (spells : List Spell) : Nat :=
  (spells.filter (fun s => s.basis.counts)).foldr (fun s acc => s.days + acc) 0

/-- Art. 15: all days in detention, whatever the basis. -/
def physicalDays (spells : List Spell) : Nat := spells.foldr (fun s acc => s.days + acc) 0

/-- Art. 15(5) and (6): the maximum in days from the start of the first counted spell. -/
def limitDays (r : Regime) (e : ExtensionFacts) (start : Date) : Nat :=
  (releaseBy r e start).toDays - start.toDays

/-- Art. 15(4) to (6), Kadzoev points 4 and 6: release is required. -/
def mustRelease (r : Regime) (e : ExtensionFacts) (start : Date) (spells : List Spell)
    (f : DetentionFacts) : Bool :=
  decide (limitDays r e start ≤ countedDays spells) || !f.justified

/-- Art. 15(4) to (6), Kadzoev C-357/09 PPU point 6: at the limit release is required whatever
    the other facts. -/
theorem release_at_limit (r : Regime) (e : ExtensionFacts) (start : Date) (spells : List Spell)
    (f : DetentionFacts) (h : limitDays r e start ≤ countedDays spells) :
    mustRelease r e start spells f = true := by
  simp [mustRelease, h]

/-- Art. 15(5) and (6), Kadzoev: the limit in days never exceeds 18 months under a compliant
    regime. -/
theorem limitDays_le_18 (r : Regime) (e : ExtensionFacts) {start : Date} (hs : start.Valid)
    (h : r.compliant = true) :
    limitDays r e start ≤ (start.addMonths 18).toDays - start.toDays := by
  have := releaseBy_le_18 r e hs h
  have h' : (releaseBy r e start).toDays ≤ (start.addMonths 18).toDays := this
  unfold limitDays; omega

/-- Art. 15(5) and (6), Kadzoev C-357/09 PPU para. 37: as long as release is not required, the
    days of detention counted for removal stay below 18 months from the start, under any
    compliant regime. -/
theorem counted_lt_18_months (r : Regime) (e : ExtensionFacts) {start : Date} (hs : start.Valid)
    (h : r.compliant = true) (spells : List Spell) (f : DetentionFacts)
    (hr : mustRelease r e start spells f = false) :
    countedDays spells < (start.addMonths 18).toDays - start.toDays := by
  have h18 := limitDays_le_18 r e hs h
  simp only [mustRelease, Bool.or_eq_false_iff, decide_eq_false_iff_not, Nat.not_le] at hr
  omega

/-- Art. 15(5), Kadzoev C-357/09 PPU point 3: a spell of removal detention during suspension
    adds all its days to the counted days. -/
theorem suspended_counts (spells : List Spell) (n : Nat) :
    countedDays (⟨.removalSuspended, n⟩ :: spells) = n + countedDays spells := by
  simp [countedDays, List.filter, Basis.counts]

/-- Art. 15, Kadzoev C-357/09 PPU point 2: asylum detention does not count, so a person can be
    held longer than the counted days (counterexample to "time physically detained never
    exceeds the limit"). -/
theorem asylum_not_counted :
    countedDays [⟨.asylum, 300⟩, ⟨.removal, 540⟩] = 540 ∧
      physicalDays [⟨.asylum, 300⟩, ⟨.removal, 540⟩] = 840 := by decide

/-! ## Arts. 16 to 18: conditions of detention, minors and families, emergencies -/

/-- Art. 16(1): the place of detention. -/
inductive Facility where
  /-- Art. 16(1): specialised detention facility. -/
  | specialised
  /-- Art. 16(1): prison, separated from ordinary prisoners. -/
  | prisonSeparated
  /-- Prison, not separated. -/
  | prisonMixed
  deriving DecidableEq, Repr

/-- Arts. 16 and 17: conditions of a detention. -/
structure Conditions where
  /-- Art. 16(1). -/
  facility : Facility
  /-- Art. 16(1): no specialised facility available. -/
  noSpecialisedAvailable : Bool
  /-- Art. 16(2): contact with legal representatives, family and consular authorities. -/
  contact : Bool
  /-- Art. 16(3): attention to vulnerable persons and emergency health care. -/
  healthCare : Bool
  /-- Art. 16(4): visits by organisations and bodies. -/
  visits : Bool
  /-- Art. 16(5): information on rules, rights and obligations. -/
  information : Bool
  /-- Art. 17: the detainee is an unaccompanied minor or a family with minors. -/
  minorOrFamily : Bool
  /-- Art. 17(1): last resort and shortest appropriate period. -/
  lastResortMinor : Bool
  /-- Art. 17(2): separate accommodation for families. -/
  familyPrivacy : Bool
  /-- Art. 17(3) to (5): leisure, education, suitable institutions, best interests. -/
  minorCare : Bool
  deriving DecidableEq, Repr

/-- Art. 16(1). -/
def Conditions.facilityOk (c : Conditions) : Bool :=
  match c.facility with
  | .specialised => true
  | .prisonSeparated => c.noSpecialisedAvailable
  | .prisonMixed => false

/-- Arts. 16, 17 and 18. -/
def Conditions.compliant (c : Conditions) (em : Emergency) : Bool :=
  (c.facilityOk || em.active) && c.contact && c.healthCare && c.visits && c.information &&
    (!c.minorOrFamily || (c.lastResortMinor && (c.familyPrivacy || em.active) && c.minorCare))

/-- Art. 18(1): in an emergency of which the Commission is informed, mixed prison accommodation
    can comply (counterexample to "detainees are always separated from ordinary prisoners"). -/
theorem emergency_mixed :
    Conditions.compliant ⟨.prisonMixed, true, true, true, true, true, false, false, false, false⟩
      ⟨true, true⟩ = true ∧
    Conditions.compliant ⟨.prisonMixed, true, true, true, true, true, false, false, false, false⟩
      ⟨false, false⟩ = false := by decide

/-- Art. 18(3) and (1): an emergency does not touch the maximum length of detention, which does
    not depend on it (`maxMonths` has no emergency input), nor the last-resort rule for minors. -/
theorem emergency_keeps_last_resort (c : Conditions) (em : Emergency)
    (hm : c.minorOrFamily = true) (hl : c.lastResortMinor = false) :
    c.compliant em = false := by
  simp [Conditions.compliant, hm, hl]

/-! ## El Dridi: prison sentence for non-compliance -/

/-- El Dridi, C-61/11 PPU, operative part (Arts. 15 and 16): a national prison sentence imposed
    on the sole ground of staying contrary to an order to leave is precluded for a person within
    scope. -/
def prisonSentenceCompatible (o : ScopeOptions) (p : Person) (soleGroundStay : Bool) : Bool :=
  !(inScope o p && soleGroundStay)

/-- El Dridi, C-61/11 PPU: within scope, such a sentence is never compatible. -/
theorem elDridi (o : ScopeOptions) (p : Person) (h : inScope o p = true) :
    prisonSentenceCompatible o p true = false := by
  simp [prisonSentenceCompatible, h]

/-- Art. 23 of 32008L0115: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art23Addressees : List String := ["Member States"]

/-! ## Subject matter, definitions and more favourable provisions (Arts. 1, 3 and 4) -/

/-- Art. 1: the Directive sets common standards and procedures for returning illegally staying
    third-country nationals, in accordance with fundamental rights and international law,
    including refugee protection. Its object is the person of Art. 2(1) and (3)
    (`Person.covered`), and the guarantee of non-refoulement is never removed (Art. 5 and
    Art. 4(4)(b)). -/
def subjectMatter (p : Person) : Bool := p.covered

/-- Art. 3(1): a third-country national is neither a Union citizen (Art. 20(1) TFEU, then
    Art. 17(1) EC) nor a person enjoying the Union right of free movement (Art. 2(5) of the
    Schengen Borders Code). -/
def isThirdCountryNational (unionCitizen freeMovement : Bool) : Bool :=
  !unionCitizen && !freeMovement

/-- Art. 3(1): a family member of a Union citizen who enjoys free movement is not a
    third-country national within the Directive, whatever their nationality. -/
theorem freeMovement_not_tcn (u : Bool) : isThirdCountryNational u true = false := by
  cases u <;> rfl

/-- Art. 3(2): illegal stay is the presence on the territory of a third-country national who
    does not fulfil, or no longer fulfils, the entry conditions of Art. 6 of the Schengen Borders
    Code (formerly Art. 5) or other conditions for entry, stay or residence. -/
def isIllegalStay (tcn present fulfilsEntryConditions fulfilsStayConditions : Bool) : Bool :=
  tcn && present && !(fulfilsEntryConditions && fulfilsStayConditions)

/-- Art. 3(3): where a person returns to. -/
inductive Destination where
  | countryOfOrigin
  /-- Under Union or bilateral readmission agreements or other arrangements. -/
  | transitUnderAgreement
  /-- Another third country chosen voluntarily, which will accept the person. -/
  | otherThirdCountry
  deriving DecidableEq, Repr

/-- Art. 3(3): return, whether voluntary or enforced, to one of the three destinations; the
    third indent needs both the person's voluntary decision and acceptance. -/
def isReturn (d : Destination) (voluntarilyChosen accepted : Bool) : Bool :=
  match d with
  | .countryOfOrigin => true
  | .transitUnderAgreement => true
  | .otherThirdCountry => voluntarilyChosen && accepted

/-- Art. 3(3): an enforced transfer to a third country of the authorities' choice, which is
    neither the country of origin nor a transit country under an agreement, is not a return. -/
theorem not_return_imposed_third_country (a : Bool) :
    isReturn .otherThirdCountry false a = false := rfl

/-- Art. 3(4): a return decision is an administrative or judicial decision or act declaring the
    stay illegal and imposing or stating an obligation to return. Art. 3(5): removal is the
    enforcement of that obligation, the physical transportation out of the Member State.
    Art. 3(6): an entry ban accompanies a return decision and runs for a specified period. -/
structure Decision where
  administrativeOrJudicial : Bool
  declaresStayIllegal : Bool
  imposesObligationToReturn : Bool
  deriving DecidableEq, Repr

/-- Art. 3(4). -/
def Decision.isReturnDecision (d : Decision) : Bool :=
  d.administrativeOrJudicial && d.declaresStayIllegal && d.imposesObligationToReturn

/-- Art. 3(6): an entry ban needs an accompanying return decision and a specified period. -/
def isEntryBan (accompanying : Decision) (periodSpecified : Bool) : Bool :=
  accompanying.isReturnDecision && periodSpecified

/-- Art. 3(6): an indefinite ban is not an entry ban within the Directive (see also
    Art. 11(2)). -/
theorem entryBan_needs_period (d : Decision) : isEntryBan d false = false := by
  simp [isEntryBan]

/-- Art. 3(5): removal presupposes an obligation to return and is the physical transportation
    out of the Member State. -/
def isRemoval (obligationToReturn physicallyTransportedOut : Bool) : Bool :=
  obligationToReturn && physicallyTransportedOut

/-- Art. 3(7): a risk of absconding needs reasons in the individual case based on objective
    criteria defined by law (Al Chodor, C-528/15, on the same wording in Regulation 604/2013). -/
def riskOfAbsconding (criteriaDefinedByLaw individualReasons : Bool) : Bool :=
  criteriaDefinedByLaw && individualReasons

/-- Art. 3(7): without criteria laid down in law there is no risk of absconding. -/
theorem no_risk_without_law (r : Bool) : riskOfAbsconding false r = false := rfl

/-- Art. 3(8): voluntary departure is compliance within the time limit fixed in the return
    decision. -/
def isVoluntaryDeparture (deadline departed : Date) : Bool := decide (departed ≤ deadline)

/-- Art. 3(9): the categories of vulnerable persons, a closed list. -/
inductive Vulnerable where
  | minor | unaccompaniedMinor | disabled | elderly | pregnantWoman
  | singleParentWithMinorChildren | victimOfSeriousViolence
  deriving DecidableEq, Repr

/-- Art. 3(9): seven categories. -/
def vulnerableCategories : List Vulnerable :=
  [.minor, .unaccompaniedMinor, .disabled, .elderly, .pregnantWoman,
    .singleParentWithMinorChildren, .victimOfSeriousViolence]

theorem vulnerableCategories_length : vulnerableCategories.length = 7 := rfl

/-- Art. 4(1) to (3): sources of more favourable provisions, each as a level of protection
    (higher is more favourable). -/
structure FavourableSources where
  /-- Art. 4(1)(a), (b): agreements of the Union or of Member States with third countries. -/
  agreement : Option Nat
  /-- Art. 4(2): the Union immigration and asylum acquis. -/
  acquis : Option Nat
  /-- Art. 4(3): national provisions, which count only if compatible with the Directive. -/
  national : Option Nat
  nationalCompatible : Bool
  deriving DecidableEq, Repr

/-- Art. 4(1) to (3): the Directive is without prejudice to more favourable provisions; the
    level applied is the highest of the Directive's own and the more favourable sources, an
    incompatible national provision being disregarded. -/
def appliedLevel (directive : Nat) (s : FavourableSources) : Nat :=
  let n := if s.nationalCompatible then s.national.getD 0 else 0
  max directive (max (s.agreement.getD 0) (max (s.acquis.getD 0) n))

/-- Art. 4: the protection applied never falls below the Directive. -/
theorem appliedLevel_ge (d : Nat) (s : FavourableSources) : d ≤ appliedLevel d s :=
  Nat.le_max_left _ _

/-- Art. 4(3): a more favourable national rule incompatible with the Directive does not count. -/
theorem incompatible_national_ignored :
    appliedLevel 5 ⟨none, none, some 9, false⟩ = 5 ∧
      appliedLevel 5 ⟨none, none, some 9, true⟩ = 9 := by decide

end EuLaw.Migration.Return
