import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Comitology
import EuLawLean.Migration.EuLISA

/-!
# e-CODEX system: Regulation (EU) 2022/850

Regulation (EU) 2022/850 of the European Parliament and of the Council of 30 May 2022 on a
computerised system for the cross-border electronic exchange of data in the area of judicial
cooperation in civil and criminal matters (e-CODEX system), and amending Regulation (EU)
2018/1726, OJ L 150, 31.5.2022, p. 1, ELI <http://data.europa.eu/eli/reg/2022/850/oj>,
CELEX 32022R0850.

## Version used

Original text 32022R0850 (CELLAR); CELLAR records no consolidated version and no amending act.
The amendments of Art. 18 to Regulation 2018/1726 are checked against the eu-LISA module
(`EuLaw.Migration.EuLISA`, which models their consolidated result). Pending proposals were not
checked; none is modelled. No judgment of the Court of Justice was searched for; none is cited.
Whether and when the Commission declared the successful completion of the handover (Art. 10(4))
was not checked: the takeover date is an input.

## Checked figures and rules

* Art. 21: entry into force on the twentieth day after publication on 31 May 2022, i.e.
  20 June 2022.
* Art. 2: scope, cross-border exchange in judicial cooperation in civil and criminal matters
  under Union acts in that area.
* Art. 3(3): an authorised access point is authorised by the Commission or a Member State,
  notified to eu-LISA and applies at least one digital procedural standard.
* Art. 5: the system is made of access points (gateway and connector), digital procedural
  standards and the Annex assets.
* Art. 6(1): the Commission's implementing acts by 31 December 2022, examination procedure
  (Art. 6(3), Art. 19(2)).
* Art. 7(1): eu-LISA is responsible for every component except the gateway.
* Art. 8(1): Member States may not operate their access points in third countries.
* Art. 9(1) and (3): the operating entity sets up and operates its access point securely and bears
  liability for damage.
* Art. 10: handover document by 31 December 2022; handover and takeover process within six months
  of its delivery; Commission update by 31 July 2023; takeover on the date the Commission declares
  successful completion, between 1 July and 31 December 2023; until then the managing entity keeps
  full responsibility.
* Art. 11(4): security incidents notified to eu-LISA and to the listing Member State or the
  Commission; Art. 11(6): yearly compliance statements.
* Art. 12(1) and (3): Advisory Group from 1 January 2023; meetings at least every second month
  during the handover, then at least every six months.
* Art. 13: Programme Management Board by 1 January 2023, ten members (Advisory Group chair, eight
  appointed by eu-LISA's Management Board, one by the Commission), four-year renewable terms,
  meetings at least every six months.
* Art. 15: statistics by 31 January of every year after the takeover.
* Art. 16(1) and (3): eu-LISA reports two years after the takeover and every two years; Commission
  evaluations three years after and every four years.
* Art. 17(2): at most one correspondent per international organisation.
* Art. 18: e-CODEX entries in Regulation 2018/1726 (Arts. 1(4a), 8b, 17(3), 27(1)(dc)).
* Art. 19(2): examination procedure, Art. 5 of Regulation 182/2011 without a "no opinion" bar.
* Art. 20: Art. 7 tasks paid by the Union budget; Arts. 8 and 9 tasks by Member States or
  operating entities.
* Recitals 48 and 49: Denmark and Ireland are not bound.

## Assumptions

1. Art. 10(2): the six-month period runs from the delivery of the handover document to the same
   day six months later (calendar months, clamped to the end of the month), without the
   working-day extension of Regulation 1182/71.
2. Art. 15: "every year after eu-LISA successfully takes over" means each calendar year after the
   year of the takeover.
3. Art. 16(1) and (3): the n-th report and the k-th evaluation are due at calendar months counted
   from the takeover date.
4. Art. 13(5) and Art. 12(3): "at least every six months" (or second month) is checked as a
   maximum gap in months between two meetings.

Not modelled: Arts. 1, 4, 6(2), (4) and (5) beyond the lists, 7(2) and (3), 11(1) to (3) and (5),
12(2), (4) and (5), 13(4) and (6) to (9), 14, the indicators of Art. 16(2), and the Annex (listed
only).
-/

namespace EuLaw.CivilJustice.ECodex

open EuLaw.Time
open EuLaw.Institutions (MemberState)

/-! ## Dates (Arts. 6, 10, 12, 13 and 21) -/

/-- Art. 21: published in OJ L 150 of 31 May 2022. -/
def publicationDate : Date := ⟨2022, 5, 31⟩

/-- Art. 21: entry into force on the twentieth day following publication. -/
def entryIntoForceDate : Date :=
  Institutions.OfficialJournal.entryIntoForce publicationDate none

/-- Art. 21: 20 June 2022. -/
theorem entryIntoForceDate_eq : entryIntoForceDate = ⟨2022, 6, 20⟩ := by decide

/-- Art. 6(1): the implementing acts on specifications, service levels and the handover by
    31 December 2022; Art. 10(1): the handover document by the same day. -/
def implementingActsDue : Date := ⟨2022, 12, 31⟩

/-- Art. 10(1): the handover document is due by 31 December 2022. -/
def handoverDocumentDue : Date := ⟨2022, 12, 31⟩

/-- Art. 10(3): the Commission updates Parliament and Council by 31 July 2023. -/
def parliamentUpdateDue : Date := ⟨2023, 7, 31⟩

/-- Art. 10(4): the takeover window opens on 1 July 2023. -/
def takeoverFrom : Date := ⟨2023, 7, 1⟩

/-- Art. 10(4): the takeover window closes on 31 December 2023. -/
def takeoverUntil : Date := ⟨2023, 12, 31⟩

/-- Art. 12(1): the Advisory Group works for e-CODEX from 1 January 2023; Art. 13(1): the
    Programme Management Board is established by the same day. -/
def governanceFrom : Date := ⟨2023, 1, 1⟩

/-- Art. 10(4): a declared takeover date is lawful if it falls in the window. -/
def takeoverDateOk (t : Date) : Bool := decide (takeoverFrom ≤ t) && decide (t ≤ takeoverUntil)

/-- Art. 10(2), Assumption 1: the end of the handover and takeover process, six months after the
    delivery of the handover document. -/
def handoverProcessEnd (delivered : Date) : Date := delivered.addMonths 6

/-- Art. 10(1), (2) and (4): a handover document delivered in time leads to a process that ends
    before the takeover window opens. -/
theorem timely_document_before_window {d : Date} (hd : d.Valid) (h : d ≤ handoverDocumentDue) :
    handoverProcessEnd d < takeoverFrom := by
  have hv : handoverDocumentDue.Valid := by decide
  have := Date.addMonths_mono hd hv h 6
  have h2 : handoverDocumentDue.addMonths 6 < takeoverFrom := by decide
  exact Nat.lt_of_le_of_lt this h2

/-- Art. 10(2) and (4): who is responsible for the e-CODEX system on a given day. -/
inductive Manager where
  /-- Art. 10(2): the entity managing the e-CODEX system before the handover. -/
  | managingEntity
  /-- Art. 10(4) and Art. 7: eu-LISA after the takeover. -/
  | euLISA
  deriving DecidableEq, Repr

/-- Art. 10(2) and (4): the managing entity keeps full responsibility until the takeover date. -/
def managerOn (takeover d : Date) : Manager := if d < takeover then .managingEntity else .euLISA

/-- Art. 10(2): before the takeover, changes to the system are limited to corrective
    maintenance. -/
def changeAllowed (takeover d : Date) (corrective : Bool) : Bool :=
  corrective || managerOn takeover d == .euLISA

/-! ## Territorial scope (recitals 48 and 49) -/

/-- Recitals 48 and 49: Denmark and Ireland are not bound by the Regulation. -/
def bound (m : MemberState) : Bool := m != .denmark && m != .ireland

/-- Recitals 48 and 49: 25 Member States are bound. -/
theorem bound_count : (Institutions.allStates.filter bound).length = 25 := by decide

/-! ## Composition and responsibilities (Arts. 3, 5, 7 to 9) -/

/-- Art. 5(1) and (2): the components of the e-CODEX system. -/
inductive Component where
  /-- Art. 5(2)(a): the gateway of an access point. -/
  | gateway
  /-- Art. 5(2)(b): the connector of an access point. -/
  | connector
  /-- Art. 5(1)(b) and Art. 3(9): digital procedural standards. -/
  | proceduralStandards
  /-- Art. 5(1)(c) and the Annex: supporting software products, documentation and assets. -/
  | annexAssets
  deriving DecidableEq, Repr

/-- Art. 7(1): eu-LISA is responsible for every component except the gateway (after the takeover,
    Art. 10(4)). -/
def euLISAResponsible (c : Component) : Bool := c != .gateway

/-- Art. 3(3) and Art. 6(4), 8(1): who authorised an access point. -/
inductive Authoriser where
  /-- Art. 6(4): the Commission, for access points of Union institutions, bodies, offices and
      agencies. -/
  | commission
  /-- Art. 8(1): a Member State, for connected systems in its territory. -/
  | memberState
  deriving DecidableEq, Repr

/-- Art. 3(3) and (4): an e-CODEX access point. -/
structure AccessPoint where
  /-- Art. 3(3): the authority that authorised it. -/
  authoriser : Authoriser
  /-- Art. 3(3), 6(4) and 8(1): notified to eu-LISA. -/
  notified : Bool
  /-- Art. 3(3): number of digital procedural standards applied. -/
  standards : Nat
  /-- Art. 8(1), last sentence: operated in a third country. -/
  inThirdCountry : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(3) and Art. 8(1): an authorised access point is notified, applies at least one digital
    procedural standard, and, if authorised by a Member State, is not operated in a third
    country. -/
def AccessPoint.authorised (a : AccessPoint) : Bool :=
  a.notified && decide (1 ≤ a.standards) &&
    (a.authoriser == .commission || !a.inThirdCountry)

/-- Art. 3(3): an access point applying no standard is never an authorised one. -/
theorem no_standard_not_authorised (a : AccessPoint) (h : a.standards = 0) :
    a.authorised = false := by
  simp [AccessPoint.authorised, h]

/-- Art. 9(3): who bears liability for damage from the operation of an access point and its
    connected systems. -/
inductive Liable where
  /-- Art. 9(3): the entity operating the authorised access point. -/
  | operatingEntity
  deriving DecidableEq, Repr

/-- Art. 9(3): liability always lies with the operating entity, on the basis of applicable law. -/
def liableFor (_a : AccessPoint) : Liable := .operatingEntity

/-- Art. 11(4): recipients of a security incident notification. -/
inductive Recipient where
  /-- Art. 11(4): eu-LISA, always. -/
  | euLISA
  /-- Art. 11(4): the Member State listing the access point. -/
  | listingMemberState
  /-- Art. 11(4): the Commission, for access points of Union bodies. -/
  | commission
  deriving DecidableEq, Repr

/-- Art. 11(4): the incident is notified, without delay, to eu-LISA and to the Member State or the
    Commission, depending on who authorised the access point. -/
def incidentRecipients (a : AccessPoint) : List Recipient :=
  match a.authoriser with
  | .memberState => [.euLISA, .listingMemberState]
  | .commission => [.euLISA, .commission]

/-- Art. 11(6): a compliance statement made on `made` is current on `d` if it is less than a
    year old and no change has required an update. -/
def statementCurrent (made d : Date) (changeRequired : Bool) : Bool :=
  !changeRequired && decide (d < made.addMonths 12)

/-- Art. 17(2): an international organisation may designate at most one correspondent. -/
def ioCorrespondentsOk (n : Nat) : Bool := decide (n ≤ 1)

/-! ## Costs (Art. 20) -/

/-- Art. 20: the tasks whose costs are allocated. -/
inductive Task where
  /-- Art. 7: eu-LISA's tasks. -/
  | euLISATask
  /-- Art. 8: the Member States' tasks. -/
  | memberStateTask
  /-- Art. 9: the operating entities' tasks. -/
  | operatingEntityTask
  deriving DecidableEq, Repr

/-- Art. 20(1) and (2): who pays. -/
inductive Payer where
  /-- Art. 20(1): the general budget of the Union. -/
  | unionBudget
  /-- Art. 20(2): the Member States or the operating entities. -/
  | memberStatesOrEntities
  deriving DecidableEq, Repr

/-- Art. 20(1) and (2): the payer of each task. -/
def payer : Task → Payer
  | .euLISATask => .unionBudget
  | _ => .memberStatesOrEntities

/-- Art. 17(2): the technical support of an international organisation's correspondent must not
    affect the Art. 20(1) costs. -/
def ioSupportAllowed (affectsUnionCosts : Bool) : Bool := !affectsUnionCosts

/-! ## Governance (Arts. 12 and 13) -/

/-- Art. 12(3): the maximum gap in months between Advisory Group meetings: two during the
    handover, six after its completion. -/
def advisoryMaxGapMonths (handoverCompleted : Bool) : Nat := if handoverCompleted then 6 else 2

/-- Art. 13(5): the maximum gap in months between Programme Management Board meetings. -/
def boardMaxGapMonths : Nat := 6

/-- Art. 12(3) and 13(5), Assumption 4: a meeting held on `next` after one on `last` is in time if
    it is no later than `gap` months after. -/
def meetingInTime (gap : Nat) (last next : Date) : Bool := decide (next ≤ last.addMonths gap)

/-- Art. 13(2): the composition of the Programme Management Board. -/
structure Board where
  /-- Art. 13(2)(a): the chairperson of the Advisory Group. -/
  advisoryChair : Nat
  /-- Art. 13(2)(b): members appointed by eu-LISA's Management Board. -/
  appointedByMB : Nat
  /-- Art. 13(2)(c): members appointed by the Commission. -/
  appointedByCommission : Nat
  deriving DecidableEq, Repr

/-- Art. 13(2): one chair, eight Management Board appointees, one Commission appointee. -/
def Board.ok (b : Board) : Bool :=
  b.advisoryChair == 1 && b.appointedByMB == 8 && b.appointedByCommission == 1

/-- Art. 13(2): a lawful Board has exactly ten members. -/
theorem board_ten (b : Board) (h : b.ok = true) :
    b.advisoryChair + b.appointedByMB + b.appointedByCommission = 10 := by
  simp only [Board.ok, Bool.and_eq_true, beq_iff_eq] at h
  omega

/-- Art. 13(3): term of office of Board members and alternates, in years, renewable. -/
def boardTermYears : Nat := 4

/-- Art. 13(3): end of a term starting on `start`. -/
def termEnd (start : Date) : Date := start.addMonths (12 * boardTermYears)

/-! ## Statistics, reports and evaluations (Arts. 15 and 16) -/

/-- Art. 15(1) and (2), Assumption 2: statistics are due by 31 January of year `y` if `y` is after
    the year of the takeover. -/
def statisticsDue (takeover : Date) (y : Nat) : Option Date :=
  if takeover.year < y then some ⟨y, 1, 31⟩ else none

/-- Art. 16(1): the `n`-th eu-LISA report (`n ≥ 1`), every two years from the takeover. -/
def reportDue (takeover : Date) (n : Nat) : Date := takeover.addMonths (24 * n)

/-- Art. 16(3): the `k`-th Commission evaluation (`k ≥ 0`), three years after the takeover and
    every four years thereafter. -/
def evaluationDue (takeover : Date) (k : Nat) : Date := takeover.addMonths (36 + 48 * k)

/-- Art. 16(1) and (3): an evaluation never falls in the same month-offset as a report (even
    against odd years from the takeover). -/
theorem evaluation_not_report_month (n k : Nat) : 24 * n ≠ 36 + 48 * k := by omega

/-! ## Committee (Art. 19) -/

/-- Art. 19(2): the context of the examination procedure: Art. 5 of Regulation 182/2011 with no
    "no opinion" bar in the basic act; not all Member States take part (recitals 48 and 49). -/
def committeeContext : Institutions.Comitology.Context :=
  { subject := .other, noOpinionBars := false, allParticipate := false }

/-! ## Amendments to Regulation 2018/1726 (Art. 18) -/

/-- Art. 18(1)(a) and (2): the eu-LISA Regulation gives the Agency the development and
    operational management of e-CODEX under Art. 8b, by reference to this Regulation; Art. 18(6):
    an e-CODEX Advisory Group (checked against `EuLaw.Migration.EuLISA`). -/
theorem eulisa_entries :
    Migration.EuLISA.mandate .eCodex = .developmentOperationEvolution ∧
      Migration.EuLISA.taskArticle .eCodex = "Art. 8b" ∧
      Migration.EuLISA.governingAct .eCodex = "Regulation (EU) 2022/850" ∧
      Migration.EuLISA.AdvisoryGroup.eCodex ∈ Migration.EuLISA.namedGroups := by
  decide

/-- Art. 18(4): e-CODEX tasks are carried out in Tallinn, Estonia. -/
def site : String := "Tallinn"

end EuLaw.CivilJustice.ECodex
