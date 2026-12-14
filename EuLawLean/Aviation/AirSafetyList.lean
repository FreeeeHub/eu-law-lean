import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.AirPassenger.Reg261.Rerouting

/-!
# Regulation (EC) No 2111/2005: the Union air safety list and the identity of the operating carrier

Source: Regulation (EC) No 2111/2005 of the European Parliament and of the Council of
14 December 2005 on the establishment of a Community list of air carriers subject to an operating
ban within the Community and on informing air transport passengers of the identity of the
operating air carrier, and repealing Article 9 of Directive 2004/36/EC, OJ L 344, 27.12.2005,
p. 15, ELI <http://data.europa.eu/eli/reg/2005/2111/oj>, CELEX 32005R2111.

Version used: the CELLAR consolidated version 02005R2111-20230411, which incorporates
Regulation (EC) No 596/2009 (M1), Regulation (EU) 2018/1139 (M2), Regulation (EU) 2019/1243
(M3, delegated acts in Arts. 3(2), 8, 14a and 14b) and Commission Delegated Regulation (EU)
2023/661 (M4, the Annex). CELLAR records no amending act after 2023/661, which the consolidated
version already contains. Pending proposals were not checked against their text; none is
modelled.

The module reuses `EuLaw.Time` (dates, Regulation 1182/71), `addWorkingDays` of
`EuLaw.Institutions.AccessToDocuments`, `entryIntoForce` of `EuLaw.Institutions.OfficialJournal`
and, for Art. 12, the flight description `EuLaw.AirPassenger.Flight`, the scope
`Reg261.inScope` and the Art. 8 options `Reg261.article8Options` of Regulation 261/2004.

## Checked figures and rules

* Art. 1(1): the two subject matters (the Community list; information on the operating carrier).
  Art. 1(3): application at Gibraltar airport suspended.
* Art. 2(c), (d): the air carriage contractor is the carrier that concludes the contract, the tour
  operator for a package, and any ticket seller. Art. 2(g): operating ban = refusal, suspension,
  revocation or restriction of an operating authorisation for safety reasons, or an equivalent
  measure against a carrier without traffic rights whose aircraft might be wet-leased in.
  Art. 2(i): reservation = a ticket or other proof of acceptance and registration.
* Art. 3(1): each Member State enforces the listed bans on its territory. Art. 3(2): common
  criteria in the Annex. Art. 3(3): national bans communicated by 16 February 2006. Art. 3(4):
  the first list within one month of receiving that information, examination procedure.
* Art. 4(1): updates (a) impose, (b) remove when the deficiencies are remedied and no other reason
  under the common criteria remains, (c) modify conditions. Art. 4(2): verification at least
  every three months, examination procedure.
* Art. 5(1): provisional measures of Art. 4(1)(a) or (c) only, for an evident serious risk not
  resolved by national urgent measures, advisory procedure. Art. 5(2): referral to the committee
  within at most 10 working days, then confirm, amend, revoke or extend.
* Art. 6(1): national immediate ban in urgency for an unforeseen safety problem, own territory.
  Art. 6(2): national ban after a Commission refusal to list, for a problem specifically
  affecting that Member State. Art. 6(3): immediate information of the Commission in both cases,
  and a request to update the list only after an Art. 6(1) ban.
* Art. 7: right to be heard before decisions under Arts. 3(4), 4(2) and 5.
* Art. 8: delegated detailed rules; the urgency procedure of Art. 14b is available for them only.
* Art. 9: immediate publication in the Official Journal; passengers informed by air carriage
  contractors, national authorities, the Agency and airports.
* Art. 10(1): carriage started in the Community, flights (a) from a Member State, (b) from a third
  country to a Member State, (c) between third countries: together, every flight of such a
  contract. Art. 10(2): scheduled or not, package or not.
* Art. 11(1): identity upon reservation. Art. 11(2): likely carriers at reservation, identity as
  soon as established. Art. 11(3): a change communicated as soon as possible and in all cases at
  check-in, or on boarding where no check-in is required for a connecting flight. Art. 11(4):
  carriers and tour operators inform the contractor. Art. 11(5): an uninformed ticket seller is
  not responsible. Art. 11(6): the duty appears in the general terms of sale.
* Art. 12(1): Regulation 261/2004 unaffected. Art. 12(2): where 261/2004 does not apply, the Art. 8
  options of 261/2004 when the notified carrier, or its replacement, is listed and the ban led
  (or would have led) to cancellation; if the flight was not cancelled, only if the passenger
  chose not to take it. Art. 12(3): Art. 13 of 261/2004 (redress) unaffected.
* Art. 13: effective, proportionate and dissuasive penalties, applicable from 16 January 2007.
* Art. 14: Commission report by 16 January 2009.
* Art. 14a: delegation for five years from 26 July 2019, tacitly extended; report nine months and
  opposition three months before the end of each period; objection within one month of
  notification, extendable by one month.
* Art. 14b: urgent delegated acts enter into force without delay and are repealed on objection.
* Art. 15: EU Air Safety Committee; Art. 15(2) advisory procedure (Art. 4 of Regulation
  182/2011), Art. 15(3) examination procedure (Art. 5 of Regulation 182/2011).
* Art. 16: Art. 9 of Directive 2004/36/EC repealed.
* Art. 17: entry into force on the 20th day after publication (16 January 2006); Arts. 10, 11 and
  12 apply from 16 July 2006, Art. 13 from 16 January 2007.
* Annex, section A: the grounds 1(a) to (e), 2(a) and (b), 3(a) to (c); section B: evidence for
  removal, points 1 to 7.

## Case law (read on CELLAR, 11 December 2026)

* C-532/17 Wirth, 4 July 2018: the operative part interprets only Art. 2(b) of Regulation
  261/2004 (a wet lessor without operational responsibility is not the operating air carrier,
  even if the booking confirmation names it). Para. 98 adds that the booking confirmation
  "appears to be relevant" for Regulation 2111/2005, which pursues a different objective. Hence
  Art. 12(2) here looks at the carrier *notified* to the passenger (`notifiedListed`), not at the
  261/2004 operating carrier.

## Assumptions

1. Annex, section A: the Annex lists matters "taking into account" which the Commission assesses
   case by case. A ban "on the basis of the common criteria" is modelled as requiring at least
   one Annex A ground; the decision itself stays discretionary (Boolean input).
2. Art. 4(1)(b): "no other reason ... to maintain" is read as no Annex A ground in the current
   assessment. Annex B evidence is recorded but not required, since it only "may be considered".
3. Art. 5(2): the 10 working days run from the day after the provisional measure under
   Regulation 1182/71, with the Commission's holidays as input (`addWorkingDays`).
4. Art. 11(3): when no check-in is required and the flight is not a connecting one, the text is
   silent; boarding is used as well. A change occurring after check-in can no longer be
   communicated "at check-in"; boarding is then taken as the backstop.
5. Art. 11(1): information given before or at reservation counts as "upon reservation".
6. Art. 11(2) second sentence and Art. 11(3) "as soon as possible": qualitative, Boolean inputs.
7. Art. 12(2): "Regulation 261/2004 does not apply" is read as the flight being outside
   `Reg261.inScope` (Art. 3(1) of 261/2004 as modelled there).
8. Art. 14a(2): the five-year period from 26 July 2019 ends on the same calendar date five years
   later, as in Art. 3(2)(c) of Regulation 1182/71.
9. Art. 1(3): the suspension at Gibraltar airport is modelled as Chapter III not applying to a
   flight departing from or arriving at that airport.
10. Time points of Art. 11 are minutes counted from the day numbering of `EuLaw.Time.Date`; time
    zones are not modelled.

Not modelled: the information exchange of Arts. 3(3) and 4(3) beyond the date, the content of the
detailed rules of Art. 8, the public access measures of Art. 9(2), Art. 10(3), Art. 15(5).
-/

namespace EuLaw.Aviation.AirSafetyList

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.AirPassenger EuLaw.AirPassenger.Reg261
open EuLaw.Institutions.OfficialJournal (entryIntoForce)
open EuLaw.Institutions.AccessToDocuments (addWorkingDays le_addWorkingDays)

/-! ## Dates (Arts. 3(3), 14, 17) -/

/-- Art. 17, OJ reference: published in OJ L 344 of 27 December 2005. -/
def published : Date := ⟨2005, 12, 27⟩

/-- Art. 17, first paragraph: entry into force on the 20th day following publication. -/
def inForce : Date := entryIntoForce published none

/-- Art. 17, first paragraph: the 20th day following 27 December 2005 is 16 January 2006. -/
theorem inForce_eq : inForce = ⟨2006, 1, 16⟩ := by decide

/-- Art. 17, second paragraph: Arts. 10, 11 and 12 apply from 16 July 2006. -/
def informationApplies : Date := ⟨2006, 7, 16⟩

/-- Art. 17, second paragraph: Art. 13 (penalties) applies from 16 January 2007. -/
def penaltiesApply : Date := ⟨2007, 1, 16⟩

/-- Art. 17: the application dates follow entry into force, in that order. -/
theorem art17_order : inForce < informationApplies ∧ informationApplies < penaltiesApply := by
  decide

/-- Art. 3(3): Member States communicate their national bans by 16 February 2006. -/
def nationalBansDeadline : Date := ⟨2006, 2, 16⟩

/-- Art. 3(4): the first Community list within one month of receiving the information. -/
def firstListDeadline (received : Date) : Date := received.addMonths 1

/-- Art. 14: the Commission reports on the application by 16 January 2009. -/
def reportDeadline : Date := ⟨2009, 1, 16⟩

/-- Art. 16: the provision repealed, effective with entry into force (Art. 17). -/
def repealed : List String := ["Directive 2004/36/EC, Article 9"]

/-! ## Definitions (Art. 2) -/

/-- Art. 2(c) and (d): who is an air carriage contractor. -/
inductive ContractorKind where
  /-- Art. 2(c): the carrier which concludes the contract of carriage. -/
  | carrier
  /-- Art. 2(c): the tour operator, where the contract comprises a package. -/
  | tourOperator
  /-- Art. 2(c), (d): any ticket seller is deemed an air carriage contractor. -/
  | ticketSeller
  deriving DecidableEq, Repr

/-- Art. 2(g): the national measures that may amount to an operating ban. -/
inductive Measure where
  | refusal
  | suspension
  | revocation
  | restriction
  /-- Equivalent safety measure against a carrier without Community traffic rights whose
      aircraft might otherwise be operated in the Community under a lease. -/
  | equivalentLeaseMeasure
  deriving DecidableEq, Repr

/-- Art. 2(g): a measure is an operating ban only when taken for safety reasons. -/
def isOperatingBan (_m : Measure) (safetyReasons : Bool) : Bool := safetyReasons

/-- Art. 2(i): a reservation exists when the passenger has a ticket or other proof showing that
    the reservation was accepted and registered by the air carriage contractor. -/
def hasReservation (ticketOrProof acceptedAndRegistered : Bool) : Bool :=
  ticketOrProof && acceptedAndRegistered

/-! ## The Community list (Arts. 3 and 4, Annex) -/

/-- Annex, introductory words: an action may target a carrier or all the carriers certified in
    the same State. -/
inductive Target where
  | carrier (name : String)
  | stateOfCertification (state : String)
  deriving DecidableEq, Repr

/-- Annex, section A, and Art. 4(1)(c): a ban is total, or partial with conditions (here: the
    aircraft the carrier may still operate in the Union). -/
inductive BanScope where
  | total
  | restricted (permittedAircraft : List String)
  deriving DecidableEq, Repr

/-- Art. 3(1): an entry of the Community list. -/
structure Entry where
  target : Target
  scope : BanScope
  deriving DecidableEq, Repr

/-- Art. 3(1): the Community list. -/
abbrev CommunityList := List Entry

/-- Art. 2(a): an air carrier, with the State that certified it (Annex). -/
structure Carrier where
  name : String
  stateOfCertification : String
  deriving DecidableEq, Repr

/-- Art. 3(1), Annex: an entry covers the carrier named, or every carrier certified in the State. -/
def Entry.covers (e : Entry) (c : Carrier) : Bool :=
  match e.target with
  | .carrier n => n == c.name
  | .stateOfCertification s => s == c.stateOfCertification

/-- Art. 4(1)(c), Annex A: the conditions of a partial ban permit some aircraft. -/
def Entry.permits (e : Entry) (aircraft : String) : Bool :=
  match e.scope with
  | .total => false
  | .restricted ps => ps.contains aircraft

/-- Art. 3(1): the carrier appears on the list. -/
def listed (l : CommunityList) (c : Carrier) : Bool := l.any (·.covers c)

/-- Art. 3(1): what each Member State enforces on its territory: the carrier may operate the
    aircraft only if every entry covering it permits that aircraft. -/
def mayOperate (l : CommunityList) (c : Carrier) (aircraft : String) : Bool :=
  l.all (fun e => !e.covers c || e.permits aircraft)

/-- Art. 3(1): a carrier not on the list is not restricted by it. -/
theorem mayOperate_of_not_listed (l : CommunityList) (c : Carrier) (a : String) :
    listed l c = false → mayOperate l c a = true := by
  induction l with
  | nil => intro _; rfl
  | cons e l ih =>
    intro h
    simp only [listed, List.any_cons, Bool.or_eq_false_iff] at h
    simp only [mayOperate, List.all_cons, h.1]
    exact ih h.2

/-- Art. 3(1), Annex A: a total ban covering the carrier prohibits every aircraft. -/
theorem total_ban_blocks (l : CommunityList) (e : Entry) (c : Carrier) (a : String)
    (he : e ∈ l) (hc : e.covers c = true) (hs : e.scope = .total) :
    mayOperate l c a = false := by
  cases hm : mayOperate l c a with
  | false => rfl
  | true =>
    unfold mayOperate at hm
    rw [List.all_eq_true] at hm
    have h := hm e he
    simp [Entry.permits, hs, hc] at h

/-- Art. 4(1): the three kinds of update. -/
inductive Update where
  /-- Art. 4(1)(a): impose a ban and include the carrier. -/
  | impose (e : Entry)
  /-- Art. 4(1)(b): remove the carrier. -/
  | remove (t : Target)
  /-- Art. 4(1)(c): modify the conditions of a ban. -/
  | modify (t : Target) (s : BanScope)
  deriving DecidableEq, Repr

/-- Art. 4(1): the list after an update. -/
def Update.apply : Update → CommunityList → CommunityList
  | .impose e, l => e :: l
  | .remove t, l => l.filter (fun e => e.target != t)
  | .modify t s, l => l.map (fun e => if e.target == t then { e with scope := s } else e)

/-- Art. 4(1)(a): imposing a ban never widens what a carrier may operate. -/
theorem impose_restricts (l : CommunityList) (e : Entry) (c : Carrier) (a : String) :
    mayOperate ((Update.impose e).apply l) c a = true → mayOperate l c a = true := by
  intro h
  simp only [Update.apply, mayOperate, List.all_cons, Bool.and_eq_true] at h
  exact h.2

/-- Art. 4(1)(b): removing a carrier never narrows what any carrier may operate. -/
theorem remove_relaxes (l : CommunityList) (t : Target) (c : Carrier) (a : String) :
    mayOperate l c a = true → mayOperate ((Update.remove t).apply l) c a = true := by
  intro h
  simp only [Update.apply, mayOperate, List.all_eq_true] at h ⊢
  intro x hx
  exact h x (List.mem_filter.1 hx).1

/-- Annex, section A: the grounds for a total or partial ban. -/
structure AnnexA where
  /-- A.1(a): reports of serious deficiencies or persistent failure after ramp inspections. -/
  rampReports : Bool := false
  /-- A.1(b): shortcomings found under Subpart RAMP of Annex II to Regulation 965/2012. -/
  rampSubpart : Bool := false
  /-- A.1(c): a ban imposed by a third country for substantiated safety deficiencies. -/
  thirdCountryBan : Bool := false
  /-- A.1(d): accident or serious incident information showing latent systemic deficiencies. -/
  accidentInformation : Bool := false
  /-- A.1(e): TCO information, including rejection, suspension or revocation by the Agency. -/
  tcoFindings : Bool := false
  /-- A.2(a): the carrier's lack of transparency or timely communication. -/
  carrierOpacity : Bool := false
  /-- A.2(b): inappropriate or insufficient corrective action plan. -/
  insufficientCorrectiveAction : Bool := false
  /-- A.3(a): lack of cooperation by the authorities of the State of oversight. -/
  authorityNonCooperation : Bool := false
  /-- A.3(b): insufficient ability of the oversight authorities (USOAP audits, refusals or
      revocations elsewhere, AOC not issued by the State of principal place of business). -/
  insufficientOversight : Bool := false
  /-- A.3(c): insufficient oversight by the State of registry of the aircraft. -/
  insufficientRegistryOversight : Bool := false
  deriving DecidableEq, Repr

/-- Annex, section A, Assumption 1: at least one ground is present. -/
def AnnexA.anyGround (g : AnnexA) : Bool :=
  g.rampReports || g.rampSubpart || g.thirdCountryBan || g.accidentInformation ||
  g.tcoFindings || g.carrierOpacity || g.insufficientCorrectiveAction ||
  g.authorityNonCooperation || g.insufficientOversight || g.insufficientRegistryOversight

/-- Annex, section B: evidence that may support removal (points 1 to 7), counted. -/
structure AnnexB where
  sustainableRectification : Bool := false
  recertification : Bool := false
  authorityCompliance : Bool := false
  enforcementCapability : Bool := false
  effectiveSurveillance : Bool := false
  tcoInformation : Bool := false
  rampInformation : Bool := false
  deriving DecidableEq, Repr

/-- Annex, section B: number of elements of evidence present (points 1 to 7). -/
def AnnexB.count (b : AnnexB) : Nat :=
  [b.sustainableRectification, b.recertification, b.authorityCompliance,
   b.enforcementCapability, b.effectiveSurveillance, b.tcoInformation, b.rampInformation].count true

/-- Art. 4(1) and (2): the Commission's assessment, on the basis of the common criteria. -/
structure Assessment where
  /-- Annex A grounds found in the current assessment. -/
  current : AnnexA
  /-- Art. 4(1)(b): the deficiencies that gave rise to the inclusion have been remedied. -/
  remedied : Bool
  /-- Annex B evidence produced. -/
  removalEvidence : AnnexB := {}
  deriving Repr

/-- Art. 4(1): when an update is lawful. (a) needs a ground of the common criteria; (b) needs the
    original deficiencies remedied and no other ground (Assumption 2); (c) needs the carrier
    already listed and a ground still present. -/
def Update.lawful (a : Assessment) (l : CommunityList) : Update → Bool
  | .impose _ => a.current.anyGround
  | .remove t => a.remedied && !a.current.anyGround && l.any (·.target == t)
  | .modify t _ => a.current.anyGround && l.any (·.target == t)

/-- Art. 4(1)(a) and (b): on the same assessment, a ban cannot both be imposed and lifted. -/
theorem impose_remove_exclusive (a : Assessment) (l : CommunityList) (e : Entry) (t : Target) :
    ¬ ((Update.impose e).lawful a l = true ∧ (Update.remove t).lawful a l = true) := by
  intro ⟨h1, h2⟩
  simp only [Update.lawful] at h1 h2
  simp [h1] at h2

/-- Art. 4(1)(b): remedied deficiencies are not enough while another Annex A ground remains. -/
theorem remove_needs_no_other_ground (a : Assessment) (l : CommunityList) (t : Target)
    (h : a.current.anyGround = true) : (Update.remove t).lawful a l = false := by
  simp [Update.lawful, h]

/-- Art. 4(2): the Commission verifies at least every three months whether to update the list. -/
def nextVerificationBy (last : Date) : Date := last.addMonths 3

/-- Art. 4(2): a verification is on time if it takes place by `nextVerificationBy`. -/
def verificationOnTime (last next : Date) : Bool := decide (next ≤ nextVerificationBy last)

/-! ## Provisional and exceptional measures (Arts. 5 to 7) -/

/-- Art. 5(1): the Commission may provisionally take the measures of Art. 4(1)(a) or (c), never a
    removal, for an evident serious risk not resolved by national urgent measures. -/
def provisionalAllowed (seriousRisk notResolvedNationally : Bool) : Update → Bool
  | .impose _ | .modify _ _ => seriousRisk && notResolvedNationally
  | .remove _ => false

/-- Art. 5(1): a carrier is never taken off the list by a provisional measure. -/
theorem provisional_never_removes (r n : Bool) (t : Target) :
    provisionalAllowed r n (.remove t) = false := rfl

/-- Art. 5(2): the last day (day number) for referring a provisional measure to the committee:
    10 working days after its adoption (Assumption 3). -/
def referralDeadline (hol : List Date) (adoption : Date) : Nat :=
  addWorkingDays hol adoption.toDays 10

/-- Art. 5(2): ten working days take at least ten calendar days. -/
theorem referralDeadline_ge (hol : List Date) (adoption : Date) :
    adoption.toDays + 10 ≤ referralDeadline hol adoption :=
  le_addWorkingDays hol adoption.toDays 10

/-- Art. 5(2): the committee-backed decisions on a provisional measure. -/
inductive FollowUp where
  | confirm
  | amend
  | revoke
  | extend
  deriving DecidableEq, Repr

/-- Art. 5(2): the referral is on time if made by the deadline. -/
def referralOnTime (hol : List Date) (adoption referral : Date) : Bool :=
  decide (referral.toDays ≤ referralDeadline hol adoption)

/-- Art. 6(1) and (2): the two situations in which a Member State may ban a carrier itself. -/
inductive NationalGround where
  /-- Art. 6(1): urgency, reacting to an unforeseen safety problem. -/
  | urgency (unforeseen : Bool)
  /-- Art. 6(2): the Commission decided not to list the carrier; a problem specifically affecting
      the Member State. -/
  | afterRefusal (specificallyAffecting : Bool)
  deriving DecidableEq, Repr

/-- Art. 6(1) and (2): whether the national ban (on the Member State's own territory) is allowed. -/
def nationalBanAllowed : NationalGround → Bool
  | .urgency u => u
  | .afterRefusal s => s

/-- Art. 6(3): the Commission must be informed immediately in both situations. -/
def mustInformCommission (_g : NationalGround) : Bool := true

/-- Art. 6(3): only an Art. 6(1) ban requires a request to update the Community list. -/
def mustRequestUpdate : NationalGround → Bool
  | .urgency _ => true
  | .afterRefusal _ => false

/-- Art. 7: decisions under Arts. 3(4), 4(2) and 5 require that the carrier be given the
    opportunity of being heard; in urgency the hearing may follow (urgency procedure). -/
def hearingRespected (urgent heardBefore heardAfter : Bool) : Bool :=
  heardBefore || (urgent && heardAfter)

/-! ## Committee and delegated acts (Arts. 8, 14a, 14b, 15) -/

/-- Art. 15(2) and (3): the comitology procedures of Regulation 182/2011. -/
inductive CommitteeProcedure where
  /-- Art. 15(2): Art. 4 of Regulation 182/2011. -/
  | advisory
  /-- Art. 15(3): Art. 5 of Regulation 182/2011. -/
  | examination
  deriving DecidableEq, Repr

/-- Arts. 3(4), 4(2), 5(1), 5(2): the decisions taken with the EU Air Safety Committee. -/
inductive Decision where
  | firstList
  | update
  | provisional
  | followUp
  deriving DecidableEq, Repr

/-- Art. 15: the procedure for each decision (Art. 3(4), 4(2) and 5(2): examination; Art. 5(1):
    advisory). -/
def Decision.procedure : Decision → CommitteeProcedure
  | .provisional => .advisory
  | .firstList | .update | .followUp => .examination

/-- Art. 3(2) and Art. 8: the two empowerments to adopt delegated acts. -/
inductive Empowerment where
  /-- Art. 3(2): amending the Annex (common criteria). -/
  | annexCriteria
  /-- Art. 8: detailed procedural rules. -/
  | detailedRules
  deriving DecidableEq, Repr

/-- Art. 8, second paragraph, Art. 14b: the urgency procedure is available only for Art. 8 acts. -/
def urgencyAvailable : Empowerment → Bool
  | .detailedRules => true
  | .annexCriteria => false

/-- Art. 14a(2): start of the delegation. -/
def delegationStart : Date := ⟨2019, 7, 26⟩

/-- Art. 14a(2): end of the `n`-th five-year period (`n = 0` is the first; Assumption 8). -/
def delegationPeriodEnd (n : Nat) : Date := delegationStart.addMonths (60 * n + 60)

/-- Art. 14a(2): the Commission's report, nine months before the end of the period. -/
def delegationReportBy (n : Nat) : Date := delegationStart.addMonths (60 * n + 51)

/-- Art. 14a(2): Parliament or Council may oppose tacit extension up to three months before the
    end of the period. -/
def delegationOppositionBy (n : Nat) : Date := delegationStart.addMonths (60 * n + 57)

/-- Art. 14a(2): the delegation is in force on `d` if no opposition ended it: the periods
    up to and including the one of `d` were all extended (`opposedAt` is the first period not
    extended, if any). -/
def delegationInForce (opposedAt : Option Nat) (d : Date) : Bool :=
  decide (delegationStart ≤ d) &&
  match opposedAt with
  | none => true
  | some n => decide (d ≤ delegationPeriodEnd n)

/-- Art. 14a(6): end of the objection period: one month from notification, two if extended. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 2 else 1)

/-- Art. 14a(6): a delegated act enters into force if no objection was expressed in the period;
    early, if both Parliament and Council said they will not object. -/
def delegatedActEntry (notified : Date) (extended objected : Bool) (bothWaivedOn : Option Date) :
    Option Date :=
  if objected then none
  else match bothWaivedOn with
    | some w => some w
    | none => some ((objectionPeriodEnd notified extended).addDays 1)

/-- Art. 14b(1) and (2): an urgent delegated act applies from adoption until an objection is
    notified, after which the Commission repeals it immediately. -/
def urgentActApplies (objectionNotified : Bool) : Bool := !objectionNotified

/-- Art. 14a(6): the objection period never ends before the notification. -/
theorem notified_le_objectionPeriodEnd {d : Date} (hd : d.Valid) (extended : Bool) :
    d ≤ objectionPeriodEnd d extended :=
  Date.toDays_le_addMonths hd _

/-! ## Publication (Art. 9) -/

/-- Art. 9(3): who must bring the list to passengers' attention. -/
inductive Informer where
  | airCarriageContractor
  | nationalAuthority
  | agency
  | airport
  deriving DecidableEq, Repr

/-- Art. 9(3): every informer uses its website, and its premises where relevant. -/
def art9Compliant (_i : Informer) (onWebsite premisesRelevant inPremises : Bool) : Bool :=
  onWebsite && (!premisesRelevant || inPremises)

/-- Art. 9(1): the list and each modification are published immediately in the OJ (here: no later
    than the day after adoption). -/
def publishedImmediately (adopted publishedOn : Date) : Bool :=
  decide (publishedOn.toDays ≤ adopted.toDays + 1)

/-! ## Scope of Chapter III (Arts. 1(3) and 10) -/

/-- Art. 10(1): the facts deciding whether Chapter III applies to a flight. -/
structure Carriage where
  /-- The flight is part of a contract of carriage. -/
  partOfContract : Bool
  /-- That carriage started in the Community. -/
  startedInCommunity : Bool
  departure : Location
  arrival : Location
  /-- Art. 1(3): the flight departs from or arrives at Gibraltar airport. -/
  gibraltar : Bool := false
  deriving Repr

/-- Art. 10(1)(a) to (c) and Art. 1(3) (Assumption 9). Art. 10(2): scheduled or non-scheduled,
    package or not, makes no difference, so these are not inputs. -/
def chapterIIIApplies (c : Carriage) : Bool :=
  c.partOfContract && c.startedInCommunity && !c.gibraltar &&
  (c.departure == .memberState
    || (c.departure == .thirdCountry && c.arrival == .memberState)
    || (c.departure == .thirdCountry && c.arrival == .thirdCountry))

/-- Art. 10(1): points (a) to (c) together cover every flight; what matters is only a contract of
    carriage that started in the Community (and Art. 1(3)). -/
theorem chapterIII_any_route (c : Carriage) :
    chapterIIIApplies c = (c.partOfContract && c.startedInCommunity && !c.gibraltar) := by
  cases hd : c.departure <;> cases ha : c.arrival <;> simp [chapterIIIApplies, hd, ha]

/-! ## Information on the operating carrier (Art. 11) -/

/-- Art. 11: a time point, in minutes (Assumption 10). -/
abbrev Instant := Nat

/-- Art. 11: the time point at `h:m` on day `d`. -/
def Instant.ofDate (d : Date) (h m : Nat) : Instant := d.toDays * 1440 + h * 60 + m

/-- Art. 11: the time points of a booked journey. -/
structure Journey where
  /-- Art. 2(i): the reservation. -/
  reservedAt : Instant
  /-- When the identity of the operating carrier was established. -/
  identityKnownAt : Instant
  /-- Check-in, if one is required. -/
  checkIn : Option Instant
  boarding : Instant
  /-- Art. 11(3): the flight is a connecting flight. -/
  connecting : Bool := false
  deriving Repr

/-- Art. 11(3): check-in, if any, is not after boarding. -/
def Journey.wellFormed (j : Journey) : Prop :=
  match j.checkIn with
  | some t => t ≤ j.boarding
  | none => True

/-- Art. 11(3), second sentence: the moment by which passengers are informed "in all cases":
    check-in, or boarding where no check-in is required (Assumption 4). -/
def Journey.backstop (j : Journey) : Instant :=
  match j.checkIn with
  | some t => t
  | none => j.boarding

/-- Art. 11(3): the latest moment to communicate a change made at `c`: the backstop if the change
    precedes it, otherwise boarding (Assumption 4). -/
def Journey.changeDeadline (j : Journey) (c : Instant) : Instant :=
  if c ≤ j.backstop then j.backstop else j.boarding

/-- Art. 11(3): the backstop is never after boarding. -/
theorem backstop_le_boarding (j : Journey) (hj : j.wellFormed) : j.backstop ≤ j.boarding := by
  unfold Journey.backstop
  unfold Journey.wellFormed at hj
  split
  · rename_i t ht; rw [ht] at hj; exact hj
  · exact Nat.le_refl _

/-- Art. 11(3): the latest moment for informing passengers of a change is boarding. -/
theorem changeDeadline_le_boarding (j : Journey) (hj : j.wellFormed) (c : Instant) :
    j.changeDeadline c ≤ j.boarding := by
  unfold Journey.changeDeadline
  split
  · exact backstop_le_boarding j hj
  · exact Nat.le_refl _

/-- Art. 11(3): with no check-in (a connecting flight), boarding is the deadline itself, so the
    bound of `changeDeadline_le_boarding` is attained. -/
theorem changeDeadline_no_checkIn (j : Journey) (h : j.checkIn = none) (c : Instant) :
    j.changeDeadline c = j.boarding := by
  unfold Journey.changeDeadline Journey.backstop
  rw [h]
  simp

/-- Art. 11(3): with check-in, a change known before check-in must be communicated at check-in,
    which may be earlier than boarding. -/
theorem changeDeadline_checkIn (j : Journey) (t c : Instant) (h : j.checkIn = some t)
    (hc : c ≤ t) : j.changeDeadline c = t := by
  unfold Journey.changeDeadline Journey.backstop
  rw [h]
  simp [hc]

/-- Art. 11(1) and (2): the information given at or after reservation. -/
structure InitialInformation where
  /-- When the passenger was told the identity of the operating carrier. -/
  identityInformedAt : Option Instant
  /-- Art. 11(2): when the passenger was told the likely carriers. -/
  likelyInformedAt : Option Instant := none
  /-- Art. 11(2): identity given "as soon as" established (Assumption 6). -/
  prompt : Bool := true
  deriving Repr

/-- Art. 11(1) and (2): the identity is known at reservation. -/
def Journey.knownAtReservation (j : Journey) : Bool := decide (j.identityKnownAt ≤ j.reservedAt)

/-- Art. 11(1) (identity upon reservation, Assumption 5) and Art. 11(2) (likely carriers at
    reservation, identity as soon as established). -/
def initialCompliant (j : Journey) (i : InitialInformation) : Bool :=
  if j.knownAtReservation then
    match i.identityInformedAt with
    | some t => decide (t ≤ j.reservedAt)
    | none => false
  else
    (match i.likelyInformedAt with
     | some t => decide (t ≤ j.reservedAt)
     | none => false) &&
    (match i.identityInformedAt with
     | some t => decide (j.identityKnownAt ≤ t) && i.prompt
     | none => false)

/-- Art. 11(3): a change of operating carrier after reservation and how it was communicated. -/
structure Change where
  changedAt : Instant
  informedAt : Option Instant
  /-- Art. 11(3): all appropriate steps taken immediately, as soon as possible (Assumption 6). -/
  steps : Bool := true
  deriving Repr

/-- Art. 11(3): the change was communicated in time. -/
def changeCompliant (j : Journey) (ch : Change) : Bool :=
  match ch.informedAt with
  | some t => decide (ch.changedAt ≤ t) && decide (t ≤ j.changeDeadline ch.changedAt) && ch.steps
  | none => false

/-- Art. 11(3): a passenger informed in compliance with Art. 11(3) knows before boarding. -/
theorem changeCompliant_before_boarding (j : Journey) (hj : j.wellFormed) (ch : Change)
    (t : Instant) (ht : ch.informedAt = some t) (h : changeCompliant j ch = true) :
    t ≤ j.boarding := by
  simp only [changeCompliant, ht, Bool.and_eq_true, decide_eq_true_eq] at h
  exact Nat.le_trans h.1.2 (changeDeadline_le_boarding j hj ch.changedAt)

/-- Art. 11(3): informing on boarding is too late where a check-in preceded the change's deadline:
    the natural claim "boarding always suffices" fails. -/
theorem boarding_not_always_enough :
    ∃ j ch, j.wellFormed ∧ ch.informedAt = some j.boarding ∧ changeCompliant j ch = false := by
  refine ⟨{ reservedAt := 0, identityKnownAt := 0, checkIn := some 100, boarding := 150 },
    { changedAt := 50, informedAt := some 150 }, ?_, rfl, by decide⟩
  show 100 ≤ 150
  decide

/-- Art. 11(4) and (5): who answers for a failure to inform. An uninformed ticket seller is not
    responsible (Art. 11(5)); carriers and tour operators must inform the contractor (Art. 11(4)). -/
def contractorResponsible (k : ContractorKind) (informedByCarrier breach : Bool) : Bool :=
  breach && !(k == .ticketSeller && !informedByCarrier)

/-- Art. 11(5): an uninformed ticket seller is never responsible. -/
theorem ticketSeller_uninformed (breach : Bool) :
    contractorResponsible .ticketSeller false breach = false := by
  cases breach <;> rfl

/-- Art. 11(5): the exemption is for ticket sellers only; a carrier stays responsible. -/
theorem carrier_no_exemption (informed : Bool) :
    contractorResponsible .carrier informed true = true := by
  cases informed <;> rfl

/-- Art. 11(4): the carrier or tour operator informs the contractor as soon as the identity is
    known (time point, and promptness as a Boolean). -/
def upstreamCompliant (j : Journey) (contractorInformedAt : Option Instant) (prompt : Bool) :
    Bool :=
  match contractorInformedAt with
  | some t => decide (j.identityKnownAt ≤ t) && prompt
  | none => false

/-- Art. 11 as a whole: initial information, every change, and the duty in the general terms of
    sale (Art. 11(6)). -/
def art11Compliant (j : Journey) (i : InitialInformation) (changes : List Change)
    (inTermsOfSale : Bool) : Bool :=
  initialCompliant j i && changes.all (changeCompliant j) && inTermsOfSale

/-! ## Reimbursement or re-routing (Art. 12) -/

/-- Art. 12: the facts of a flight whose carrier is on the Community list. -/
structure ListedCase where
  /-- The flight, as Regulation 261/2004 describes it. -/
  flight : Flight
  /-- Art. 12(2)(a): the operating carrier notified to the passenger is listed and banned. -/
  notifiedListed : Bool
  /-- Art. 12(2)(b): the notified carrier was replaced by a listed and banned carrier. -/
  replacementListed : Bool
  /-- The ban led to the cancellation, or would have if the flight had been operated in the
      Community. -/
  banCausesCancellation : Bool
  /-- The flight was cancelled. -/
  cancelled : Bool
  /-- The passenger chose not to take the (not cancelled) flight. -/
  passengerDeclined : Bool
  deriving Repr

/-- Art. 12(2): the conditions, Regulation 261/2004 aside. -/
def ListedCase.art12_2 (c : ListedCase) : Bool :=
  (c.notifiedListed || c.replacementListed) && c.banCausesCancellation &&
  (c.cancelled || c.passengerDeclined)

/-- Art. 12: the Art. 8 options of Regulation 261/2004 owed. Art. 12(1): within 261/2004, its own
    rules govern (`ev` is the 261/2004 event); Art. 12(2): otherwise (Assumption 7), the
    contractor offers reimbursement or re-routing under Art. 8 of 261/2004. -/
def art12Options (c : ListedCase) (ev : Event) : List Article8Option :=
  if inScope c.flight then article8Options c.flight ev
  else if c.art12_2 then [.reimbursement, .reroutingEarliest, .reroutingLater]
  else []

/-- Art. 12(1): this Regulation does not affect rights under Regulation 261/2004. -/
theorem art12_keeps_261 (c : ListedCase) (ev : Event) (h : inScope c.flight = true) :
    art12Options c ev = article8Options c.flight ev := by
  simp [art12Options, h]

/-- Art. 12(2), proviso: a flight that was not cancelled gives no right if the passenger flew. -/
theorem art12_proviso (c : ListedCase) (ev : Event) (h261 : inScope c.flight = false)
    (hc : c.cancelled = false) (hd : c.passengerDeclined = false) :
    art12Options c ev = [] := by
  simp [art12Options, h261, ListedCase.art12_2, hc, hd]

/-- Art. 12(2): outside 261/2004, a listed carrier is not enough; the ban must have caused (or
    would have caused) the cancellation. -/
theorem art12_needs_causation (c : ListedCase) (ev : Event) (h261 : inScope c.flight = false)
    (hb : c.banCausesCancellation = false) : art12Options c ev = [] := by
  simp [art12Options, h261, ListedCase.art12_2, hb]

/-- Art. 12(2): non-vacuity: a flight between third countries on a non-Community carrier, outside
    261/2004, cancelled because the notified carrier was banned, opens the three options. -/
theorem art12_witness :
    art12Options
      { flight := ⟨.thirdCountry, .thirdCountry, false, 2000⟩, notifiedListed := true,
        replacementListed := false, banCausesCancellation := true, cancelled := true,
        passengerDeclined := false }
      (.cancellation 0 none false) = [.reimbursement, .reroutingEarliest, .reroutingLater] := by
  decide

/-! ## Penalties (Art. 13) -/

/-- Art. 13: national penalties must be effective, proportionate and dissuasive. -/
def penaltiesAdequate (effective proportionate dissuasive : Bool) : Bool :=
  effective && proportionate && dissuasive

/-- Art. 13 with Art. 17: penalties for Chapter III apply from 16 January 2007. -/
def penaltiesApplicable (d : Date) : Bool := decide (penaltiesApply ≤ d)

/-! ## Subject matter, hearing, publication and penalties completed (Arts. 1, 7, 9 and 13) -/

/-- Art. 1(1): the two sets of rules of the Regulation. -/
inductive Object where
  /-- Point (a): the Community list of carriers subject to an operating ban, on common
      criteria. -/
  | safetyList
  /-- Point (b): informing passengers of the identity of the operating carrier. -/
  | operatingCarrierInformation
  deriving DecidableEq, Repr

/-- Art. 1(2), (3): application to Gibraltar airport is suspended until the arrangements of the
    1987 Joint Declaration enter into operation, without prejudice to the sovereignty positions.
    Since 1 February 2020 the United Kingdom is no longer a Member State, so the question no
    longer arises for Union law (input `ukMemberState`). -/
def appliesAtGibraltar (ukMemberState jointDeclarationOperative : Bool) : Bool :=
  ukMemberState && jointDeclarationOperative

theorem gibraltar_suspended (u : Bool) : appliesAtGibraltar u false = false := by
  cases u <;> rfl

/-- Art. 7: the decisions under Arts. 3(4), 4(2) and 5 for which the carrier must be heard. -/
inductive ListDecision where
  | art3_4 | art4_2 | art5
  deriving DecidableEq, Repr

/-- Art. 7: the carrier is heard, an urgency procedure being possible where needed: under
    urgency the hearing may follow the decision, otherwise it precedes it. -/
def hearingInOrder (_ : ListDecision) (urgency heardBefore heardAfter : Bool) : Bool :=
  heardBefore || (urgency && heardAfter)

theorem no_hearing_unlawful (d : ListDecision) (u : Bool) :
    hearingInOrder d u false false = false := by cases u <;> rfl

/-- Art. 9(1): the list and each modification are published immediately in the Official
    Journal; Art. 9(2): public access, in particular online; Art. 9(3): the actors who bring the
    list to passengers' attention, on their websites and, where relevant, in their premises. -/
inductive ListPublisher where
  | airCarriageContractor | nationalAuthority | easa | airport
  deriving DecidableEq, Repr

def mustDisplayList (_ : ListPublisher) (website premisesWhereRelevant : Bool) : Bool :=
  website && premisesWhereRelevant

/-- Art. 13: Member States lay down penalties for infringements of Chapter III (passenger
    information) that are effective, proportionate and dissuasive. -/
def chapterIIIPenaltiesAdequate (effective proportionate dissuasive : Bool) : Bool :=
  effective && proportionate && dissuasive

end EuLaw.Aviation.AirSafetyList
