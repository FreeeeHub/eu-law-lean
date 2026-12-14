import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Statistics.EuropeanStatistics

/-!
# Council Regulation (EEC) No 696/93: statistical units of the production system

Council Regulation (EEC) No 696/93 of 15 March 1993 on the statistical units for the
observation and analysis of the production system in the Community (OJ L 76, 30.3.1993, p. 1),
ELI <http://data.europa.eu/eli/reg/1993/696/oj>.

Version used: consolidated text 01993R0696-20081211, retrieved from CELLAR, which includes:

* A1, the 1994 Act of Accession (Austria, Finland, Sweden): the smallest administrative areas of
  Austria, Finland and Sweden in Annex Section II B(2);
* M1, Regulation (EC) No 1882/2003 (OJ L 284, 31.10.2003, p. 1): comitology (Art. 7);
* M2, Regulation (EC) No 1137/2008 (OJ L 311, 21.11.2008, p. 1): Art. 6 (regulatory procedure
  with scrutiny) and Art. 7(3).

CELLAR records no amending act after Regulation 1137/2008 and flags all nine Articles in force.

## Relation with the European business statistics Regulation

Regulation (EU) 2019/2152 on European business statistics (original text, OJ L 327, 17.12.2019,
p. 1, read on CELLAR on 11 December 2026; no consolidated version was read) neither repeals nor
amends Regulation 696/93. Its Art. 25 repeals ten other acts (Regulations 48/2004, 808/2004,
716/2007, 177/2008, 295/2008, Decision 1608/2003, Regulation 3924/91, Regulations 638/2004,
471/2009 and 1165/98). It relies on Regulation 696/93: its Art. 2(4) (units of the EuroGroups
Register "defined in" Regulation 696/93), Art. 2(10) (statistical units of the business register
framework defined in accordance with Regulation 696/93, subject to the limitations of its
Art. 2), Art. 3(1)(a) ("statistical unit" within the meaning of Regulation 696/93) and
Art. 3(1)(r) (multinational enterprise group, by reference to Annex Section III C). This is the
interpretation rule of Art. 8 at work. Regulation 2019/2152 is not modelled here.

## Case law

CELLAR links one judgment: Case C-426/93 Germany v Council (9 November 1995), on Regulation
2186/93 on business registers. Its operative part dismisses the action. In its grounds (paras 43
and 44) the Court observes that the legal unit is not among the eight statistical units of Annex
Section I but is a determinative factor of the definition of the enterprise (Annex Section
III A). This is why `LegalUnit` is a separate type below, not a `StatUnit`.

Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 1: the list of units, criteria, definitions and explanatory notes is in the Annex.
* Art. 2: the definitions serve to identify units for collecting, transmitting, publishing and
  analysing data on the production system, "particularly those connected with NACE Rev. 1".
* Art. 3: from 1 January 1994 Member States use the definitions for statistics on situations
  subsequent to that date.
* Art. 4(1): transitional period 1 January 1994 to 31 December 1995, other units allowed for
  statistics on that period; Art. 4(2): extension by the Commission, in exceptional
  circumstances, at the request of a Member State, for duly substantiated technical or practical
  reasons, until no later than 31 December 1997.
* Art. 5: after the transitional period, authorisation of other units by the Commission under
  the management procedure of Art. 7(2).
* Art. 6: implementing measures adapting units, criteria and definitions, under the regulatory
  procedure with scrutiny of Art. 7(3).
* Art. 7(1): Statistical Programme Committee; Art. 7(2): Arts. 4 and 7 of Decision 1999/468,
  period of Art. 4(3) set at three months; Art. 7(3): Art. 5a(1) to (4) and Art. 7 of Decision
  1999/468.
* Art. 8: statistical units in Community statistical acts are interpreted under this Regulation.
* Art. 9: entry into force on the 20th day following publication (OJ L 76, 30.3.1993), hence
  19 April 1993.
* Annex Section I: eight units, points A to H.
* Annex Section II A: legal units are legal persons recognised independently of their owners or
  members and natural persons engaged in an economic activity in their own right; the legal
  unit is the legal basis of the enterprise.
* Annex Section II B(2): smallest administrative area of the 15 Member States listed.
* Annex Section II C(3) to (5): non-ancillary activities ranked by gross value added at factor
  cost (or proxies: employment, payroll, turnover, assets); over 50 % of value added decides;
  otherwise classification in stages: section, division (two digits), group (three digits),
  class (four digits), each compatible with the previous level.
* Annex Section III A: enterprise, and attachment of legal units serving only another legal unit.
* Annex Section III B: institutional unit: autonomy and complete accounts; notes 2(a) to (e) and
  the list 3(a) to (g).
* Annex Section III C: enterprise group, 20 % presumption of the Seventh Directive, the four
  statistical adjustments, the group head, subsidiaries of subsidiaries.
* Annex Section III D: KAU at class level; six variables: production, intermediate consumption,
  manpower costs, operating surplus, employment, gross fixed capital formation; an entity with
  only ancillary activities is not a separate KAU.
* Annex Section III E: UHP, part of at most one institutional unit; one UHP per principal or
  secondary activity, ancillary activities not separated.
* Annex Section III F: local unit; registered office even if nobody works there; strict reading
  of location; postal address decides for a site spread over adjacent areas.
* Annex Section III G, H: local KAU and local UHP; each KAU and each enterprise has at least one
  local KAU.
* Annex Section IV B(1): four cumulative conditions for an ancillary activity; IV B(4): six
  activities never ancillary; IV B(6): allocation of the costs of ancillary activities.
* Annex Section IV C: synoptic table by activity and location.

## Assumptions

* Art. 3: statistics on 1 January 1994 itself fall in the transitional period of Art. 4(1), so
  whether "subsequent to that date" includes that day makes no difference.
* Art. 4(2): only an extension meeting all conditions and ending after 31 December 1995 and no
  later than 31 December 1997 shifts the end of the period; any other is ignored.
* Before 1 January 1994 the Regulation imposes no unit (`Regime.beforeApplication`).
* Art. 7(2): Decision 1999/468 was repealed by Regulation (EU) No 182/2011; as recorded in
  `EuLawLean/Institutions/Comitology.lean` (Art. 13(1)(b) of Regulation 182/2011), the management
  procedure now operates as the examination procedure. The effect of Regulation 182/2011 on the
  Art. 7(3) reference was not checked against its text. Art. 28(3) of Regulation 223/2009
  construes references to the Statistical Programme Committee as references to the ESS
  Committee (reused from `EuropeanStatistics`).
* Art. 2 and Annex Section II C refer to NACE Rev. 1. How these references read after the
  NACE Rev. 2 Regulation 1893/2006 was not checked against its text; the classification below is
  independent of the revision (a section letter and a four-digit class code).
* Annex Section II C(5): the text does not say how a level is chosen in each stage; the model
  takes the heading with the largest value added at each level, the first in list order on a
  tie. "Over 50 %" is strict.
* Annex Section III A: attachment of a serving legal unit is one level deep (to the legal unit it
  serves), and only when its existence is explained by administrative factors alone.
* Annex Section III B note 2(e): a group member keeping complete accounts is an institutional
  unit whatever autonomy it has surrendered (2(e) displaces 2(c) for group members).
* Annex Section III C note 2: "20 %" read as at least 20 %; note 3: a link is temporary when its
  planned end falls less than 12 calendar months after its start; a link with no planned end is
  not temporary. Control itself is a Boolean input.
* Annex Section III E: the local UHP is an analytical unit like the UHP.
* Annex Section III F: the only exception to "one or more persons work" modelled is the
  registered office of note 1.
* Annex Section IV B(4): points (a), (b), (c) are derived from conditions (d), (a), (c) of point 1;
  points (d), (e), (f) are applied as overriding exclusions.
* Annex Section IV B(6): shares are rounded down (amounts in cents); the remainder is not
  allocated.
* Annex Section IV C: the extracted table is flattened; its cells are derived from the Section
  III definitions. The enterprise group is not in the table.
-/

namespace EuLaw.Statistics.StatisticalUnits

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Dates (Arts. 3, 4 and 9) -/

/-- Art. 9: date of publication in the Official Journal (OJ L 76, 30.3.1993). -/
def published : Date := ⟨1993, 3, 30⟩

/-- Art. 9: entry into force, the 20th day following publication. -/
def inForce : Date := ⟨1993, 4, 19⟩

/-- Art. 9: the Regulation entered into force on 19 April 1993. -/
theorem art9_inForce : entryIntoForce published (some .twentiethDay) = inForce := by decide

/-- Art. 3: date from which the definitions are used. -/
def applicationDate : Date := ⟨1994, 1, 1⟩

/-- Art. 4(1): last day of the transitional period. -/
def transitionalEnd : Date := ⟨1995, 12, 31⟩

/-- Art. 4(2): latest end of an extended transitional period. -/
def extensionLimit : Date := ⟨1997, 12, 31⟩

/-- Art. 4(2): an extension of the transitional period granted by the Commission to a Member
    State. -/
structure Extension where
  /-- Art. 4(2): at the request of the Member State. -/
  requested : Bool
  /-- Art. 4(2): exceptional circumstances. -/
  exceptional : Bool
  /-- Art. 4(2): duly substantiated technical or practical reasons. -/
  substantiated : Bool
  /-- Art. 4(2): new end of the period. -/
  untilDate : Date
  deriving Repr

/-- Art. 4(2): the extension meets all conditions, including the 31 December 1997 limit. -/
def Extension.lawful (e : Extension) : Bool :=
  e.requested && e.exceptional && e.substantiated && decide (e.untilDate ≤ extensionLimit)

/-- Art. 4(1), (2): last day of the transitional period for a Member State, given a possible
    extension. -/
def transitionEnd : Option Extension → Date
  | none => transitionalEnd
  | some e => if (e.lawful && decide (transitionalEnd < e.untilDate)) = true then e.untilDate
      else transitionalEnd

/-- Art. 4(2): no transitional period runs beyond 31 December 1997. -/
theorem transitionEnd_le_limit (ext : Option Extension) : transitionEnd ext ≤ extensionLimit := by
  cases ext with
  | none => decide
  | some e =>
    simp only [transitionEnd]
    split
    · next h =>
      simp only [Extension.lawful, Bool.and_eq_true, decide_eq_true_eq] at h
      exact h.1.2
    · decide

/-- Art. 4(1), (2): the transitional period never ends before 31 December 1995. -/
theorem transitionalEnd_le_transitionEnd (ext : Option Extension) :
    transitionalEnd ≤ transitionEnd ext := by
  cases ext with
  | none => exact Nat.le_refl _
  | some e =>
    simp only [transitionEnd]
    split
    · next h =>
      simp only [Bool.and_eq_true, decide_eq_true_eq] at h
      exact Nat.le_of_lt h.2
    · exact Nat.le_refl _

/-- Arts. 3 to 5: which units a Member State uses for statistics on a given reference date. -/
inductive Regime where
  /-- Before 1 January 1994 (Art. 3): the Regulation imposes no unit yet. -/
  | beforeApplication
  /-- Art. 4: transitional period, other units allowed, data adapted to the Annex. -/
  | transitional
  /-- Arts. 1 and 3: the units of the Annex. -/
  | annexUnits
  /-- Art. 5: other units authorised by the Commission. -/
  | authorisedOther
  deriving DecidableEq, Repr

/-- Arts. 3 to 5: the regime for statistics on reference date `ref`, given a possible extension
    (Art. 4(2)) and a possible authorisation under Art. 5. -/
def regime (ref : Date) (ext : Option Extension) (art5Authorised : Bool) : Regime :=
  if ref < applicationDate then .beforeApplication
  else if ref ≤ transitionEnd ext then .transitional
  else if art5Authorised then .authorisedOther
  else .annexUnits

/-- Arts. 3 to 5: other units than those of the Annex may be used. -/
def mayUseOtherUnits (ref : Date) (ext : Option Extension) (art5Authorised : Bool) : Bool :=
  regime ref ext art5Authorised != .annexUnits

/-- Arts. 3 to 5: from 1 January 1998, without an Art. 5 authorisation, the Annex units are
    required whatever extension was granted. -/
theorem annexUnits_from_1998 (ref : Date) (ext : Option Extension)
    (h : (⟨1998, 1, 1⟩ : Date) ≤ ref) : regime ref ext false = .annexUnits := by
  have h1 := transitionEnd_le_limit ext
  have h2 : extensionLimit.toDays < (⟨1998, 1, 1⟩ : Date).toDays := by decide
  have h3 : applicationDate.toDays ≤ (⟨1998, 1, 1⟩ : Date).toDays := by decide
  change (⟨1998, 1, 1⟩ : Date).toDays ≤ ref.toDays at h
  change (transitionEnd ext).toDays ≤ extensionLimit.toDays at h1
  have c1 : ¬ ref < applicationDate := by
    change ¬ ref.toDays < applicationDate.toDays; omega
  have c2 : ¬ ref ≤ transitionEnd ext := by
    change ¬ ref.toDays ≤ (transitionEnd ext).toDays; omega
  unfold regime
  rw [ite_eq_right c1, ite_eq_right c2]
  rfl

/-- Arts. 3 to 5: once the Annex units are required, they stay required for later reference
    dates (same extension, same Art. 5 position). -/
theorem annexUnits_mono {r₁ r₂ : Date} (ext : Option Extension) (a : Bool) (h : r₁ ≤ r₂)
    (h1 : regime r₁ ext a = .annexUnits) : regime r₂ ext a = .annexUnits := by
  change r₁.toDays ≤ r₂.toDays at h
  unfold regime at h1 ⊢
  by_cases c1 : r₁ < applicationDate
  · rw [ite_eq_left c1] at h1; cases h1
  · rw [ite_eq_right c1] at h1
    by_cases c2 : r₁ ≤ transitionEnd ext
    · rw [ite_eq_left c2] at h1; cases h1
    · rw [ite_eq_right c2] at h1
      have c1' : ¬ r₂ < applicationDate := by
        change ¬ r₁.toDays < applicationDate.toDays at c1
        change ¬ r₂.toDays < applicationDate.toDays; omega
      have c2' : ¬ r₂ ≤ transitionEnd ext := by
        change ¬ r₁.toDays ≤ (transitionEnd ext).toDays at c2
        change ¬ r₂.toDays ≤ (transitionEnd ext).toDays; omega
      rw [ite_eq_right c1', ite_eq_right c2']
      exact h1

/-- Art. 5: an authorisation is only relevant after the transitional period: during it the
    regime is transitional whatever the authorisation. -/
theorem art5_irrelevant_during_transition (ref : Date) (ext : Option Extension) (a : Bool)
    (h1 : applicationDate ≤ ref) (h2 : ref ≤ transitionEnd ext) :
    regime ref ext a = .transitional := by
  have c1 : ¬ ref < applicationDate := by
    change applicationDate.toDays ≤ ref.toDays at h1
    change ¬ ref.toDays < applicationDate.toDays; omega
  unfold regime
  rw [ite_eq_right c1, ite_eq_left h2]

/-! ## Committee procedures (Arts. 5 to 7) -/

/-- Art. 7(2), (3): the committee procedures referred to. -/
inductive Procedure where
  /-- Art. 7(2): Arts. 4 and 7 of Decision 1999/468 (management procedure). -/
  | management
  /-- Art. 7(3): Art. 5a(1) to (4) and Art. 7 of Decision 1999/468 (regulatory procedure with
      scrutiny). -/
  | regulatoryWithScrutiny
  deriving DecidableEq, Repr

/-- Art. 5: authorisations of other units follow the procedure of Art. 7(2). -/
def art5Procedure : Procedure := .management

/-- Art. 6: implementing and adapting measures follow the procedure of Art. 7(3). -/
def art6Procedure : Procedure := .regulatoryWithScrutiny

/-- Art. 7(2), second subparagraph: the period of Art. 4(3) of Decision 1999/468, in months. -/
def managementPeriodMonths : Nat := 3

/-- Art. 7(1): the committee assisting the Commission, the Statistical Programme Committee. -/
def committee : EuLaw.Statistics.EuropeanStatistics.OldCommittee := .statisticalProgramme

/-- Art. 7(1), read with Art. 28(3) of Regulation 223/2009: the reference is now to the ESS
    Committee. -/
theorem committee_isESSCommittee : committee.construedAsESSCommittee = true := rfl

/-! ## The list of units (Art. 1, Annex Section I) -/

/-- Art. 1, Annex Section I: the eight statistical units of the production system. -/
inductive StatUnit where
  /-- Annex Section I A, III A. -/
  | enterprise
  /-- Annex Section I B, III B. -/
  | institutionalUnit
  /-- Annex Section I C, III C. -/
  | enterpriseGroup
  /-- Annex Section I D, III D: kind-of-activity unit. -/
  | kau
  /-- Annex Section I E, III E: unit of homogeneous production. -/
  | uhp
  /-- Annex Section I F, III F. -/
  | localUnit
  /-- Annex Section I G, III G: local kind-of-activity unit. -/
  | localKau
  /-- Annex Section I H, III H: local unit of homogeneous production. -/
  | localUhp
  deriving DecidableEq, Repr

/-- Art. 1, Annex Section I: the units in the order of the list. -/
def StatUnit.all : List StatUnit :=
  [.enterprise, .institutionalUnit, .enterpriseGroup, .kau, .uhp, .localUnit, .localKau,
   .localUhp]

/-- Art. 1, Annex Section I: the letter of each unit in the list. -/
def StatUnit.letter : StatUnit → Char
  | .enterprise => 'A' | .institutionalUnit => 'B' | .enterpriseGroup => 'C' | .kau => 'D'
  | .uhp => 'E' | .localUnit => 'F' | .localKau => 'G' | .localUhp => 'H'

/-- Art. 1, Annex Section I: eight units. -/
theorem StatUnit.all_length : StatUnit.all.length = 8 := rfl

/-- Art. 1, Annex Section I: the list is complete. -/
theorem StatUnit.mem_all (u : StatUnit) : u ∈ StatUnit.all := by cases u <;> decide

/-- Art. 1, Annex Section I: the letters A to H follow the list. -/
theorem StatUnit.letters : StatUnit.all.map StatUnit.letter = ['A', 'B', 'C', 'D', 'E', 'F', 'G', 'H'] :=
  rfl

/-- Annex Sections I and II A: the concepts used, the legal unit being a criterion, not one of
    the eight units (C-426/93, paras 43 and 44). -/
inductive Concept where
  /-- Annex Section II A(3): the legal unit. -/
  | legalUnit
  /-- Annex Section I: a statistical unit. -/
  | unit (u : StatUnit)
  deriving DecidableEq, Repr

/-- Annex Section I: whether a concept is a statistical unit of the production system. -/
def Concept.isStatisticalUnit : Concept → Bool
  | .legalUnit => false
  | .unit _ => true

/-- Annex Sections I and II A(4): the legal unit is not a statistical unit, it is the legal
    basis of the enterprise. -/
theorem legalUnit_not_statUnit : Concept.legalUnit.isStatisticalUnit = false := rfl

/-! ## Synoptic table and derivation of units (Annex Sections III and IV C) -/

/-- Annex Section IV C: one, or one or more (activities or locations). -/
inductive Extent where
  /-- A single activity or location. -/
  | single
  /-- One or more activities or locations. -/
  | oneOrMore
  deriving DecidableEq, Repr

/-- Annex Section IV C (and III A, B, D, E, F): the number of activities a unit may carry out;
    the enterprise group is not in the table. -/
def StatUnit.activities : StatUnit → Option Extent
  | .enterprise | .institutionalUnit | .localUnit => some .oneOrMore
  | .kau | .uhp | .localKau | .localUhp => some .single
  | .enterpriseGroup => none

/-- Annex Section IV C (and III A, F, G, H): the number of locations of a unit. -/
def StatUnit.locations : StatUnit → Option Extent
  | .enterprise | .institutionalUnit | .kau | .uhp => some .oneOrMore
  | .localUnit | .localKau | .localUhp => some .single
  | .enterpriseGroup => none

/-- Annex Section III: the units from which each unit is derived (C: set of enterprises; D:
    parts of an enterprise; E: part of an institutional unit; F: enterprise or part thereof;
    G: part of a KAU corresponding to a local unit; H: part of a UHP corresponding to a local
    unit). The enterprise is built from legal units, the institutional unit from entities. -/
def StatUnit.parents : StatUnit → List StatUnit
  | .enterprise | .institutionalUnit => []
  | .enterpriseGroup | .kau | .localUnit => [.enterprise]
  | .uhp => [.institutionalUnit]
  | .localKau => [.kau, .localUnit]
  | .localUhp => [.uhp, .localUnit]

/-- Helper for Annex Section III: depth of a unit in the derivation. -/
def StatUnit.depth : StatUnit → Nat
  | .enterprise | .institutionalUnit => 0
  | .enterpriseGroup | .kau | .uhp | .localUnit => 1
  | .localKau | .localUhp => 2

/-- Annex Section III: the derivation is well founded (every parent is shallower). -/
theorem parents_depth (u : StatUnit) : ∀ p ∈ u.parents, p.depth < u.depth := by
  cases u <;> decide

/-- Annex Sections III G, H and IV C: each local unit type is the meet of its activity parent
    and the local unit: the activity extent of the first, the location extent of the second. -/
theorem local_is_meet :
    (StatUnit.localKau.activities = StatUnit.kau.activities ∧
      StatUnit.localKau.locations = StatUnit.localUnit.locations) ∧
    (StatUnit.localUhp.activities = StatUnit.uhp.activities ∧
      StatUnit.localUhp.locations = StatUnit.localUnit.locations) := by decide

/-- Annex Section III E, note 1: analytical units, reconstituted from data on observation units
    (the local UHP by assumption). -/
def StatUnit.analytical : StatUnit → Bool
  | .uhp | .localUhp => true
  | _ => false

/-! ## Geographical criteria (Annex Section II B) -/

/-- Annex Section II B(2): the Member States listed in the Annex (the 15 of 1995; the text was
    not extended to later Member States). -/
inductive ListedState where
  | BE | DK | DE | GR | ES | FR | IE | IT | LU | NL | AT | PT | FI | SE | UK
  deriving DecidableEq, Repr

/-- Annex Section II B(2): the smallest administrative area (local level) of each listed Member
    State. -/
def ListedState.localLevel : ListedState → String
  | .BE => "commune/gemeente" | .DK => "kommune" | .DE => "Gemeinde"
  | .GR => "demos or koinotis" | .ES => "municipio" | .FR => "commune" | .IE => "DED/ward"
  | .IT => "comune" | .LU => "commune" | .NL => "gemeente" | .AT => "Gemeinde"
  | .PT => "concelho" | .FI => "kunta - kommun" | .SE => "primärkommun" | .UK => "ward"

/-- Annex Section II B(3): the NUTS levels used for regional data. -/
def nutsLevels : List Nat := [1, 2, 3]

/-! ## Legal units and the enterprise (Annex Sections II A and III A) -/

/-- Annex Section II A(3): kinds of legal unit. -/
inductive Person where
  /-- A legal person; flag: its existence is recognised by law independently of its owners or
      members. -/
  | legalPerson (recognisedIndependently : Bool)
  /-- A natural person; flag: engaged in an economic activity in their own right. -/
  | naturalPerson (activityInOwnRight : Bool)
  deriving DecidableEq, Repr

/-- Annex Section II A(3): whether a person is a legal unit. -/
def Person.isLegalUnit : Person → Bool
  | .legalPerson b => b
  | .naturalPerson b => b

/-- Annex Sections II A and III A: a legal unit as input to the enterprise. -/
structure LegalUnit where
  /-- Identifier. -/
  id : Nat
  /-- Annex Section II A(3): the person. -/
  person : Person
  /-- Annex Section II A(2): exercises, wholly or partially, a productive activity. -/
  productive : Bool
  /-- Annex Section III A, note: the legal unit for which it exclusively performs activities. -/
  servesOnly : Option Nat
  /-- Annex Section III A, note: its existence is explained only by administrative factors. -/
  administrativeOnly : Bool
  deriving Repr

/-- Annex Section III A, note: the legal unit to whose enterprise a legal unit belongs. -/
def LegalUnit.anchor (l : LegalUnit) : Nat :=
  match l.servesOnly with
  | some p => if l.administrativeOnly then p else l.id
  | none => l.id

/-- Annex Section III A: two legal units belong to the same enterprise. -/
def sameEnterprise (a b : LegalUnit) : Bool := a.anchor == b.anchor

/-- Annex Section III A: "an enterprise may be a sole legal unit": a legal unit serving no other
    is its own anchor. -/
theorem anchor_self (l : LegalUnit) (h : l.servesOnly = none) : l.anchor = l.id := by
  simp [LegalUnit.anchor, h]

/-- Annex Section III A, note: a legal unit existing only for administrative reasons and serving
    exclusively a parent legal unit is attached to the parent's enterprise. -/
theorem servant_joins_parent (s p : LegalUnit) (h1 : s.servesOnly = some p.id)
    (h2 : s.administrativeOnly = true) (h3 : p.servesOnly = none) :
    sameEnterprise s p = true := by
  simp [sameEnterprise, LegalUnit.anchor, h1, h2, h3]

/-! ## Institutional unit (Annex Section III B) -/

/-- Annex Section III B: the features of an entity relevant to the institutional unit. -/
structure Entity where
  /-- Annex Section III B, note 2(a): a household. -/
  household : Bool
  /-- Annex Section III B: keeps a complete set of accounts (records and balance sheet). -/
  completeAccounts : Bool
  /-- Annex Section III B: responsible and accountable for its decisions (autonomy). -/
  autonomy : Bool
  /-- Annex Section III B, note 2(e): part of a group of enterprises. -/
  groupMember : Bool
  /-- Annex Section III B, note 2(d): publishes its accounts. -/
  publishesAccounts : Bool
  deriving Repr

/-- Annex Section III B, note 2: outcome for an entity. -/
inductive Treatment where
  /-- An institutional unit. -/
  | institutionalUnit
  /-- Note 2(b): combined with the unit in whose accounts its partial accounts are integrated. -/
  | combinedWithIntegratingUnit
  /-- Note 2(c): combined with the unit that controls it. -/
  | combinedWithController
  deriving DecidableEq, Repr

/-- Annex Section III B, notes 2(a) to (e). -/
def treatment (e : Entity) : Treatment :=
  if e.household then .institutionalUnit
  else if !e.completeAccounts then .combinedWithIntegratingUnit
  else if e.autonomy || e.groupMember then .institutionalUnit
  else .combinedWithController

/-- Annex Section III B, note 2(d): publishing the accounts is irrelevant. -/
theorem treatment_publication (e : Entity) (b : Bool) :
    treatment { e with publishesAccounts := b } = treatment e := rfl

/-- Annex Section III B, note 2(a): households are always institutional units. -/
theorem household_iu (e : Entity) (h : e.household = true) :
    treatment e = .institutionalUnit := by simp [treatment, h]

/-- Annex Section III B: autonomy and a complete set of accounts make an institutional unit. -/
theorem autonomous_complete_iu (e : Entity) (h1 : e.autonomy = true)
    (h2 : e.completeAccounts = true) : treatment e = .institutionalUnit := by
  unfold treatment
  by_cases hh : e.household = true
  · rw [ite_eq_left hh]
  · rw [ite_eq_right hh]; simp [h1, h2]

/-- Annex Section III B, note 2(b): a non-household without a complete set of accounts is never
    an institutional unit. -/
theorem incomplete_not_iu (e : Entity) (h1 : e.household = false)
    (h2 : e.completeAccounts = false) : treatment e = .combinedWithIntegratingUnit := by
  simp [treatment, h1, h2]

/-- Annex Section III B, note 3: categories deemed to be institutional units. -/
inductive IUCategory where
  /-- 3(a): private and public companies, public corporations. -/
  | company
  /-- 3(b): cooperatives or partnerships recognised as independent legal entities. -/
  | cooperativeOrPartnership
  /-- 3(c): public enterprises recognised as independent legal entities by special law. -/
  | publicEnterprise
  /-- 3(d): non-profit institutions recognised as independent legal entities. -/
  | nonProfitInstitution
  /-- 3(e): agencies of general government. -/
  | governmentAgency
  /-- 3(f): quasi-corporate enterprises. -/
  | quasiCorporate
  /-- 3(g): households. -/
  | household
  deriving DecidableEq, Repr

/-- Annex Section III B, note 3: the point of each category. -/
def IUCategory.point : IUCategory → Char
  | .company => 'a' | .cooperativeOrPartnership => 'b' | .publicEnterprise => 'c'
  | .nonProfitInstitution => 'd' | .governmentAgency => 'e' | .quasiCorporate => 'f'
  | .household => 'g'

/-- Annex Section III B, note 3: the category keeps a complete set of accounts (households do not
    necessarily). -/
def IUCategory.completeAccounts : IUCategory → Bool
  | .household => false
  | _ => true

/-- Annex Section III B, note 3: autonomy only by convention (3(f) and 3(g)). -/
def IUCategory.autonomyByConvention : IUCategory → Bool
  | .quasiCorporate | .household => true
  | _ => false

/-- Annex Section III B, note 3: the typical entity of a category (autonomy real or deemed). -/
def IUCategory.entity (c : IUCategory) : Entity :=
  { household := c == .household, completeAccounts := c.completeAccounts, autonomy := true,
    groupMember := false, publishesAccounts := false }

/-- Annex Section III B: notes 2 and 3 agree: every category of note 3 is an institutional unit
    under note 2. -/
theorem category_iu (c : IUCategory) : treatment c.entity = .institutionalUnit := by
  cases c <;> decide

/-- Annex Section III B, note 3(f): a quasi-corporate enterprise qualifies in so far as its
    behaviour can be separated from that of its owners and resembles that of corporate
    enterprises. -/
def quasiCorporateQualifies (separable resemblesCorporate : Bool) : Bool :=
  separable && resemblesCorporate

/-! ## Enterprise group (Annex Section III C) -/

/-- Annex Section III C, note 2: the presumption threshold of the Seventh Directive, in basis
    points (20 %). -/
def presumptionBps : Nat := 2000

/-- Annex Section III C, note 2: an accounting group is presumed where 20 % of the capital or
    voting rights are held or controlled by another enterprise. -/
def accountingGroupPresumed (capitalBps votingBps : Nat) : Bool :=
  decide (presumptionBps ≤ capitalBps) || decide (presumptionBps ≤ votingBps)

/-- Annex Section III C, note 3: the four amendments turning the accounting group into the
    statistical enterprise group. -/
inductive GroupAdjustment where
  /-- Consider accounting groups at the highest consolidation level (group head). -/
  | highestLevel
  /-- Include units whose accounts are entirely integrated in the consolidating company's. -/
  | includeFullyIntegrated
  /-- Add majority-controlled units left out of consolidation (activity or small size). -/
  | addExcludedMajorityControlled
  /-- Discount temporary links of less than a year. -/
  | discountTemporary
  deriving DecidableEq, Repr

/-- Annex Section III C, note 3: the list of adjustments. -/
def GroupAdjustment.all : List GroupAdjustment :=
  [.highestLevel, .includeFullyIntegrated, .addExcludedMajorityControlled, .discountTemporary]

/-- Annex Section III C, note 3: a unit's position in the consolidated accounts. -/
structure ConsolidationStatus where
  /-- Second indent: accounts entirely integrated in those of the consolidating company. -/
  fullyIntegrated : Bool
  /-- Third indent: majority-controlled but left out of consolidation for a difference in
      activity or small relative size. -/
  excludedMajorityControlled : Bool
  deriving Repr

/-- Annex Section III C, note 3, second and third indents: the unit belongs to the enterprise
    group. -/
def ConsolidationStatus.inGroup (s : ConsolidationStatus) : Bool :=
  s.fullyIntegrated || s.excludedMajorityControlled

/-- Annex Section III C, notes 2 to 4: a link of a legal unit to its direct parent. -/
structure ControlLink where
  /-- The controlling legal unit. -/
  parent : Nat
  /-- Note 2: where control really is (input). -/
  controls : Bool
  /-- Start of the link. -/
  start : Date
  /-- Planned end, if any. -/
  plannedEnd : Option Date
  deriving Repr

/-- Annex Section III C, note 3, fourth indent: a temporary link, of less than a year. -/
def ControlLink.temporary (l : ControlLink) : Bool :=
  match l.plannedEnd with
  | some e => decide (e < l.start.addMonths 12)
  | none => false

/-- Annex Section III C, notes 3 and 4: the link counts for the enterprise group. -/
def ControlLink.counts (l : ControlLink) : Bool := l.controls && !l.temporary

/-- Annex Section III C, note 4: the direct controller of a legal unit, from its link. -/
def controller (links : Nat → Option ControlLink) (u : Nat) : Option Nat :=
  match links u with
  | some l => if l.counts then some l.parent else none
  | none => none

/-- Annex Section III C, note 4: the group head reached by climbing at most `n` control links. -/
def groupHead (c : Nat → Option Nat) : Nat → Nat → Nat
  | 0, u => u
  | n + 1, u =>
    match c u with
    | some p => groupHead c n p
    | none => u

/-- Annex Section III C, note 4: a legal unit not controlled by any other is its own group
    head. -/
theorem groupHead_top (c : Nat → Option Nat) (n u : Nat) (h : c u = none) :
    groupHead c n u = u := by
  cases n <;> simp [groupHead, h]

/-- Annex Section III C, note 4: a controlled unit has the group head of its controller. -/
theorem groupHead_step (c : Nat → Option Nat) (n u p : Nat) (h : c u = some p) :
    groupHead c (n + 1) u = groupHead c n p := by
  simp [groupHead, h]

/-- Annex Section III C, note 4: subsidiaries of a subsidiary are subsidiaries of the parent:
    they share its group head. -/
theorem subsubsidiary (c : Nat → Option Nat) (n s₂ s₁ h : Nat) (h₂ : c s₂ = some s₁)
    (h₁ : c s₁ = some h) : groupHead c (n + 2) s₂ = groupHead c n h := by
  rw [groupHead_step c (n + 1) s₂ s₁ h₂, groupHead_step c n s₁ h h₁]

/-- Annex Section III C, note 4: two units are in the same enterprise group. -/
def sameGroup (c : Nat → Option Nat) (n a b : Nat) : Bool := groupHead c n a == groupHead c n b

/-- Annex Section III C, note 3, fourth indent: a temporary link does not count. -/
theorem temporary_not_counted (l : ControlLink) (h : l.temporary = true) : l.counts = false := by
  simp [ControlLink.counts, h]

/-! ## Activities and classification (Annex Section II C) -/

/-- Annex Section II C: an activity of a unit. -/
structure Activity where
  /-- Section of the classification (one letter). -/
  sect : Char
  /-- Class of the classification (four digits). -/
  cls : Nat
  /-- Annex Section II C(3), (4): gross value added at factor cost, or the proxy used. -/
  value : Nat
  /-- Annex Section II C(6), IV B: an ancillary activity. -/
  ancillary : Bool
  deriving DecidableEq, Repr

/-- Annex Section II C(3), IV B(3): the activities ranked, ancillary ones left out. -/
def ranked (acts : List Activity) : List Activity := acts.filter (fun a => !a.ancillary)

/-- Helper for Annex Section II C(3): sum of values. -/
def sumValue (acts : List Activity) : Nat := acts.foldr (fun a s => a.value + s) 0

/-- Annex Section II C(5): the activity with over 50 % of the value added, if any (in a list of
    ranked activities). -/
def majorityOf (r : List Activity) : Option Activity :=
  r.find? (fun a => decide (sumValue r < 2 * a.value))

/-- Helper for Annex Section II C(5): the key with the largest score, the first on a tie. -/
def best {α : Type} (keys : List α) (score : α → Nat) : Option α :=
  keys.foldl (fun acc k =>
    match acc with
    | none => some k
    | some b => if score b < score k then some k else some b) none

/-- Helper for Annex Section II C(5): one stage, keeping the activities of the heading with the
    largest value added at the level given by `key`. -/
def narrow {α : Type} [BEq α] (r : List Activity) (key : Activity → α) : List Activity :=
  match best (r.map key) (fun k => sumValue (r.filter (fun a => key a == k))) with
  | none => []
  | some k => r.filter (fun a => key a == k)

/-- Annex Section II C(5): classification in stages, section, division, group, class. -/
def staged (r : List Activity) : Option Nat :=
  let r1 := narrow r (fun a => a.sect)
  let r2 := narrow r1 (fun a => a.cls / 100)
  let r3 := narrow r2 (fun a => a.cls / 10)
  let r4 := narrow r3 (fun a => a.cls)
  r4.head?.map (fun a => a.cls)

/-- Annex Section II C(5): class of a list of ranked activities: the majority activity, else the
    staged rule. -/
def classifyRanked (r : List Activity) : Option Nat :=
  match majorityOf r with
  | some a => some a.cls
  | none => staged r

/-- Annex Section II C(3) to (5): the class of a unit. -/
def classify (acts : List Activity) : Option Nat := classifyRanked (ranked acts)

/-- Helper for Annex Section II C(3): ranking twice changes nothing. -/
theorem ranked_idem (acts : List Activity) : ranked (ranked acts) = ranked acts := by
  simp [ranked, List.filter_filter]

/-- Annex Sections II C(3) and IV B(3): ancillary activities do not affect the classification. -/
theorem classify_ignores_ancillary (acts : List Activity) :
    classify (ranked acts) = classify acts := by
  simp only [classify, ranked_idem]

/-- Annex Section II C(5): an activity over 50 % of value added determines the class. -/
theorem classify_majority (acts : List Activity) (a : Activity)
    (h : majorityOf (ranked acts) = some a) : classify acts = some a.cls := by
  simp [classify, classifyRanked, h]

/-- Annex Section II C(5): at most one activity can exceed 50 % (two shares of one total). -/
theorem majority_exclusive (x y t : Nat) (h : x + y ≤ t) (hx : t < 2 * x) : ¬ t < 2 * y := by
  omega

/-! ## Kind-of-activity unit and unit of homogeneous production (Annex Section III D, E) -/

/-- Annex Section III D: the variables the information system must give for each KAU. -/
inductive KauVariable where
  | production | intermediateConsumption | manpowerCosts | operatingSurplus | employment
  | grossFixedCapitalFormation
  deriving DecidableEq, Repr

/-- Annex Section III D: the six variables. -/
def KauVariable.all : List KauVariable :=
  [.production, .intermediateConsumption, .manpowerCosts, .operatingSurplus, .employment,
   .grossFixedCapitalFormation]

/-- Annex Section III D, note 1: an entity can be observed as a separate KAU if it carries out
    more than ancillary activities and the six variables are available. -/
def separateKau (ancillaryOnly : Bool) (available : List KauVariable) : Bool :=
  !ancillaryOnly && KauVariable.all.all (fun v => available.contains v)

/-- Annex Section III D, note 1: an entity with only ancillary activities is never a separate
    KAU. -/
theorem ancillaryOnly_not_kau (vs : List KauVariable) : separateKau true vs = false := rfl

/-- Annex Section III E: a unit of homogeneous production, inside one institutional unit. -/
structure Uhp where
  /-- The institutional unit (never two). -/
  institutionalUnit : Nat
  /-- The single activity (class). -/
  cls : Nat
  deriving DecidableEq, Repr

/-- Annex Section III E, note 2: the UHPs of an observation unit, one per principal or secondary
    activity, ancillary activities not separated. -/
def uhps (iu : Nat) (acts : List Activity) : List Uhp :=
  (ranked acts).map (fun a => ⟨iu, a.cls⟩)

/-- Annex Section III E: a UHP never belongs to two institutional units. -/
theorem uhps_single_iu (iu : Nat) (acts : List Activity) :
    ∀ u ∈ uhps iu acts, u.institutionalUnit = iu := by
  intro u hu
  simp only [uhps, List.mem_map] at hu
  obtain ⟨_, _, rfl⟩ := hu
  rfl

/-- Annex Section III E, note 2: an ancillary activity creates no UHP. -/
theorem uhps_ancillary (iu : Nat) (acts : List Activity) (a : Activity)
    (h : a.ancillary = true) : uhps iu (acts ++ [a]) = uhps iu acts := by
  simp [uhps, ranked, List.filter_append, h]

/-! ## Local units (Annex Section III F, G) -/

/-- Annex Section III F: a site of an enterprise. -/
structure Site where
  /-- The enterprise. -/
  enterprise : Nat
  /-- The geographically identified place (site boundaries, note 3). -/
  place : Nat
  /-- Note 2: the smallest administrative area of the postal address. -/
  postalArea : Nat
  /-- Persons working for the enterprise at or from the place. -/
  personsWorking : Nat
  /-- Note 1: registered office of a legal unit. -/
  registeredOffice : Bool
  deriving Repr

/-- Annex Section III F and note 1: the site is a local unit (persons work there, or it is the
    registered office). -/
def Site.isLocalUnit (s : Site) : Bool := decide (0 < s.personsWorking) || s.registeredOffice

/-- Annex Section III F, note 2: same local unit only for the same enterprise at the same place. -/
def Site.sameLocalUnit (a b : Site) : Bool := a.enterprise == b.enterprise && a.place == b.place

/-- Annex Section III F, note 1: a registered office is a local unit even if nobody works there. -/
theorem registeredOffice_localUnit (s : Site) (h : s.registeredOffice = true) :
    s.isLocalUnit = true := by simp [Site.isLocalUnit, h]

/-- Annex Section III F, note 2: two places are two local units even in the same smallest
    administrative area. -/
theorem distinct_places (a b : Site) (h : a.place ≠ b.place) : a.sameLocalUnit b = false := by
  simp [Site.sameLocalUnit, h]

/-- Annex Section III G: an enterprise described by the cells (place, class) where it carries out
    an activity. -/
structure Layout where
  /-- Pairs (local unit place, class). -/
  cells : List (Nat × Nat)
  deriving Repr

/-- Annex Section III D: `c` is a KAU of the enterprise. -/
def Layout.isKau (l : Layout) (c : Nat) : Bool := l.cells.any (fun x => x.2 == c)

/-- Annex Section III G: the local KAU at place `s` for class `c`. -/
def Layout.isLocalKau (l : Layout) (s c : Nat) : Bool := l.cells.contains (s, c)

/-- Annex Section III G, note 1: each KAU has at least one local KAU. -/
theorem kau_has_localKau (l : Layout) (c : Nat) (h : l.isKau c = true) :
    ∃ s, l.isLocalKau s c = true := by
  simp only [Layout.isKau, List.any_eq_true, beq_iff_eq] at h
  obtain ⟨⟨s, c'⟩, hm, hc⟩ := h
  refine ⟨s, ?_⟩
  simp only at hc
  subst hc
  simp [Layout.isLocalKau, hm]

/-- Annex Section III G, note 1: each enterprise with an activity has at least one local KAU. -/
theorem enterprise_has_localKau (l : Layout) (h : l.cells ≠ []) :
    ∃ s c, l.isLocalKau s c = true := by
  match hl : l.cells with
  | [] => exact absurd hl h
  | (s, c) :: _ => exact ⟨s, c, by simp [Layout.isLocalKau, hl]⟩

/-! ## Ancillary activities (Annex Section IV B) -/

/-- Annex Section IV B(1): the four conditions, all required. -/
structure Candidate where
  /-- (a) serves only the unit: its output is not sold on the market. -/
  servesOnlyUnit : Bool
  /-- (b) a comparable activity on a similar scale exists in similar production units. -/
  comparableElsewhere : Bool
  /-- (c) produces services or, exceptionally, non-durable goods not part of the end product. -/
  servicesOrNonDurables : Bool
  /-- (d) contributes to current costs: no gross fixed capital formation. -/
  currentCostsOnly : Bool
  deriving Repr

/-- Annex Section IV B(1): the four conditions hold. -/
def Candidate.meetsConditions (c : Candidate) : Bool :=
  c.servesOnlyUnit && c.comparableElsewhere && c.servicesOrNonDurables && c.currentCostsOnly

/-- Annex Section IV B(4): activities never ancillary. -/
inductive Exclusion where
  /-- (a) goods or work forming part of fixed capital formation (own-account construction). -/
  | fixedCapital
  /-- (b) production a significant part of which is sold commercially. -/
  | marketSales
  /-- (c) goods becoming an integral part of the output (boxes, containers). -/
  | integralOutput
  /-- (d) production of energy (integrated power station or coking plant). -/
  | energy
  /-- (e) purchase of goods for resale in unaltered state. -/
  | resale
  /-- (f) research and development. -/
  | researchAndDevelopment
  deriving DecidableEq, Repr

/-- Annex Section IV B(4): the point of each exclusion. -/
def Exclusion.point : Exclusion → Char
  | .fixedCapital => 'a' | .marketSales => 'b' | .integralOutput => 'c' | .energy => 'd'
  | .resale => 'e' | .researchAndDevelopment => 'f'

/-- Annex Section IV B(4), read with point 1: the condition of point 1 the excluded activity
    fails, where the text shows it ((a) fails (d), (b) fails (a), (c) fails (c)). -/
def Exclusion.failedCondition : Exclusion → Option Char
  | .fixedCapital => some 'd' | .marketSales => some 'a' | .integralOutput => some 'c'
  | _ => none

/-- Annex Section IV B(1), (4): the activity is ancillary. -/
def isAncillary (c : Candidate) (ex : Option Exclusion) : Bool := ex.isNone && c.meetsConditions

/-- Annex Section IV B(4)(a): fixed capital formation fails condition (d). -/
theorem fixedCapital_not_ancillary (c : Candidate) (ex : Option Exclusion)
    (h : c.currentCostsOnly = false) : isAncillary c ex = false := by
  simp [isAncillary, Candidate.meetsConditions, h]

/-- Annex Section IV B(4)(b): market sales fail condition (a). -/
theorem marketSales_not_ancillary (c : Candidate) (ex : Option Exclusion)
    (h : c.servesOnlyUnit = false) : isAncillary c ex = false := by
  simp [isAncillary, Candidate.meetsConditions, h]

/-- Annex Section IV B(4)(c): goods becoming part of the output fail condition (c). -/
theorem integralOutput_not_ancillary (c : Candidate) (ex : Option Exclusion)
    (h : c.servicesOrNonDurables = false) : isAncillary c ex = false := by
  simp [isAncillary, Candidate.meetsConditions, h]

/-- Annex Section IV B(4): an excluded activity is never ancillary. -/
theorem excluded_not_ancillary (c : Candidate) (e : Exclusion) :
    isAncillary c (some e) = false := rfl

/-- Annex Section IV B(4), last sentence: an excluded activity with separate data is recognised
    as a KAU. -/
def excludedIsKau (_e : Exclusion) (separateData : Bool) : Bool := separateData

/-- Annex Section IV B(6): the key to spread the cost of ancillary activities over two or more
    KAUs. -/
inductive AllocationKey where
  /-- The proportions of the costs assignable to each activity. -/
  | knownProportions
  /-- Output minus intermediate costs (excluding the ancillary costs themselves). -/
  | netOutput
  /-- Output, if the previous method is too difficult. -/
  | output
  deriving DecidableEq, Repr

/-- Annex Section IV B(6): choice of the key, in the order of the text. -/
def allocationKey (proportionsKnown netOutputPracticable : Bool) : AllocationKey :=
  if proportionsKnown then .knownProportions
  else if netOutputPracticable then .netOutput
  else .output

/-- Annex Section IV B(6): a KAU supported by the ancillary activity (amounts in cents). -/
structure Beneficiary where
  /-- Share of the costs assignable to it, if known. -/
  knownShare : Nat
  /-- Value of output. -/
  output : Nat
  /-- Intermediate costs excluding the costs of the ancillary activity. -/
  intermediate : Nat
  deriving Repr

/-- Annex Section IV B(6): the weight of a beneficiary under a key. -/
def Beneficiary.weight (k : AllocationKey) (b : Beneficiary) : Nat :=
  match k with
  | .knownProportions => b.knownShare
  | .netOutput => b.output - b.intermediate
  | .output => b.output

/-- Annex Section IV B(6): the share of `cost` for weight `w` out of total `t`, rounded down. -/
def share (cost w t : Nat) : Nat := cost * w / t

/-- Annex Section IV B(6): the allocation of `cost` over the beneficiaries. -/
def allocate (k : AllocationKey) (cost : Nat) (bs : List Beneficiary) : List Nat :=
  let ws := bs.map (Beneficiary.weight k)
  let t := ws.foldr (· + ·) 0
  ws.map (fun w => share cost w t)

/-- Annex Section IV B(6): no beneficiary bears more than the whole cost. -/
theorem share_le (cost w t : Nat) (h : w ≤ t) : share cost w t ≤ cost := by
  unfold share
  apply Nat.div_le_of_le_mul
  rw [Nat.mul_comm t cost]
  exact Nat.mul_le_mul_left cost h

/-- Annex Section IV B(6): a larger weight never gives a smaller share. -/
theorem share_mono (cost t : Nat) {w₁ w₂ : Nat} (h : w₁ ≤ w₂) :
    share cost w₁ t ≤ share cost w₂ t :=
  Nat.div_le_div_right (Nat.mul_le_mul_left cost h)

/-- Annex Section IV B(6): the net output weight never exceeds the output weight. -/
theorem netOutput_le_output (b : Beneficiary) :
    b.weight .netOutput ≤ b.weight .output := Nat.sub_le _ _

/-! ## Use of the definitions and interpretation of other acts (Arts. 2, 6 and 8) -/

/-- Art. 2: the purposes for which the Member States and the Commission use the definitions of
    the statistical units of the production system. -/
inductive Purpose where
  | collecting | transmitting | publishing | analysing | other
  deriving DecidableEq, Repr

/-- Art. 2: the definitions must be used to identify the units for collecting, transmitting,
    publishing and analysing statistical data on the production system (particularly data
    connected with NACE). Other purposes are outside the duty. -/
def mustUseDefinitions (onProductionSystem : Bool) : Purpose → Bool
  | .other => false
  | _ => onProductionSystem

/-- Art. 2: the duty binds both the Member States and the Commission. -/
inductive User where
  | memberState | commission
  deriving DecidableEq, Repr

def User.bound : User → Bool
  | _ => true

/-- Art. 6: what the Commission's implementing measures may concern: the units, the criteria
    used, the definitions of the Annex (adaptation to economic and technical progress), or other
    implementing measures. -/
inductive MeasureSubject where
  | units | criteria | annexDefinitions | otherImplementation
  deriving DecidableEq, Repr

/-- Art. 6: a measure is adopted by the Commission under the regulatory procedure with scrutiny
    when it amends non-essential elements; essential elements need the legislature. `none`
    means the Commission cannot adopt it under Art. 6. -/
def art6Route (_s : MeasureSubject) (nonEssential : Bool) : Option Procedure :=
  if nonEssential then some art6Procedure else none

/-- Art. 6: every subject goes through the same procedure. -/
theorem art6_uniform (a b : MeasureSubject) : art6Route a true = art6Route b true := rfl

/-- Art. 6: the Commission cannot change an essential element of the Regulation. -/
theorem art6_essential (s : MeasureSubject) : art6Route s false = none := rfl

/-- Art. 8: the names of the units of Annex Section I, as another act may use them. -/
def unitNames : List (String × StatUnit) :=
  [("enterprise", .enterprise), ("institutional unit", .institutionalUnit),
   ("enterprise group", .enterpriseGroup), ("kind-of-activity unit", .kau),
   ("unit of homogeneous production", .uhp), ("local unit", .localUnit),
   ("local kind-of-activity unit", .localKau),
   ("local unit of homogeneous production", .localUhp)]

/-- Art. 8: a statistical unit of the production system named in a Union act governing
    statistics is interpreted with the concepts and terminology of this Regulation, that is as
    the unit of the Annex with that name. -/
def interpretInOtherAct (statisticsAct : Bool) (term : String) : Option StatUnit :=
  if statisticsAct then (unitNames.find? (·.1 == term)).map (·.2) else none

/-- Art. 8 applies only to acts governing statistics. -/
theorem art8_only_statistics (term : String) : interpretInOtherAct false term = none := by
  simp [interpretInOtherAct]

/-- Art. 8: every unit of the Annex can be named and is read back as itself. -/
theorem art8_roundtrip : unitNames.map (fun p => interpretInOtherAct true p.1) =
    StatUnit.all.map some := by decide

end EuLaw.Statistics.StatisticalUnits
