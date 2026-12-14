import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments

/-!
# Regulation (EC) No 1082/2006 on a European grouping of territorial cooperation (EGTC)

Source: OJ L 210, 31.7.2006, p. 19, as amended by Regulation (EU) No 1302/2013 (OJ L 347,
20.12.2013, p. 303, corrigendum OJ L 330, 3.12.2016, p. 5). Latest consolidated version
02006R1082-20140622 (CELLAR, the only consolidated version). No later amendment: the act is in
force on 10 December 2026. The post-2027 cohesion package proposed in July 2025 (ERDF and Interreg
proposal, procedure 2025/0238(COD)) is pending and is not modelled here.

Modelled:

* Art. 1: legal personality, Art. 1(5) registered office in a Member State under whose law at
  least one member is established.
* Art. 2: applicable law (hierarchy Regulation, convention, law of the registered office) and
  Art. 2(1) second subparagraph (an entity of the Member State of the registered office).
* Arts. 3 and 3a: eligible members, the "at least two Member States" rule and its exceptions for
  third countries and overseas countries and territories (OCTs), the neighbourhood test
  (Art. 3a(1) second subparagraph and 3a(3)), the bar of Art. 3a(6).
* Art. 4: approval procedure. The Member State shall approve unless one of the grounds of
  Art. 4(3)(a) to (c) applies; reasons are required for refusal; six months from receipt of the
  notification; interruption by requests for information unless the reply comes within ten
  working days; tacit approval after six months (Art. 4(3) third subparagraph), except that the
  Member State of the proposed registered office must formally approve the convention.
  Art. 4(3a): third-country members; Art. 4a: OCT members; Art. 4(6) and 4(6a): amendments and
  accession of new members.
* Art. 5: legal personality on the earlier of registration and publication; request to the
  Committee of the Regions within ten working days for the notice in the C series of the OJ.
* Art. 6: control of public funds; Art. 7: tasks and their limits; Arts. 8 and 9: mandatory
  content of the convention and the statutes; Art. 10: minimum organs and liability for acts of
  organs; Art. 11: budget.
* Art. 12: liquidation law, liability for debts, members' subsidiary liability in proportion to
  their financial contributions, limited liability and the word "limited".
* Art. 13: public interest prohibitions; Art. 14: dissolution; Art. 15: jurisdiction;
  Art. 16(2): registration fees; Arts. 17 and 17a: report and delegation (both spent);
  Art. 18: dates.
* Art. 2 of Regulation 1302/2013: transitional rules for procedures started before 22 June 2014.

Correction to the brief: tacit approval is in the third subparagraph of Art. 4(3), not in
Art. 4(3a); Art. 4(3a) concerns prospective members from third countries.

Assumptions (stated where used):

* Day numbers are those of `EuLaw.Time.Calendar`. The six-month period of Art. 4(3) is computed
  with Regulation 1182/71 (Art. 3(2)(c) and 3(4)), applied by analogy since the decision is a
  national one; the public holidays of the Member State are a parameter.
* "Within ten working days of the start of the period of interruption" (Art. 4(3) fifth
  subparagraph): the period of interruption starts on the day after the observations are sent,
  and that start day counts as the first of the ten working days if it is a working day. The
  reply is in time if it is sent at the latest on the tenth working day after the day of sending.
* An interruption, when it occurs, lasts from the day after sending to the day of reply,
  inclusive, and moves the end of the six-month period by that number of days.
-/

namespace EuLaw.Regional.EGTC

open EuLaw.Time EuLaw.Time.Reg1182_71

/-- Working days, from `EuLaw.Institutions.AccessToDocuments`. -/
abbrev addWorkingDays := EuLaw.Institutions.AccessToDocuments.addWorkingDays

/-! ## Members (Art. 3(1)) and territories -/

/-- Categories of Art. 3(1). `other` is a body outside all of them (for example a private
    company not entrusted with a service of general economic interest). -/
inductive MemberKind where
  /-- (a) Member States or authorities at national level (and their third-country equivalents,
      point (f)). -/
  | national
  /-- (b) regional authorities. -/
  | regional
  /-- (c) local authorities. -/
  | local
  /-- (d) public undertakings (Dir 2004/17) or bodies governed by public law (Dir 2004/18). -/
  | publicUndertaking
  /-- (e) undertakings entrusted with services of general economic interest. -/
  | sgei
  /-- Last subparagraph: associations of bodies of one or more of these categories. -/
  | association
  /-- Not eligible. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(1): eligible category. Point (f) extends (a) to (e) to equivalent bodies from third
    countries, so the category test does not depend on the territory. -/
def MemberKind.eligible : MemberKind → Bool
  | .other => false
  | _ => true

/-- Where a member is located (codes are free strings, for instance ISO codes). -/
inductive Territory where
  | memberState (code : String)
  | thirdCountry (code : String)
  /-- An overseas country or territory and the Member State to which it is linked. -/
  | oct (code : String) (linkedTo : String)
  deriving DecidableEq, Repr

/-- The Member State code, if the territory is a Member State. -/
def Territory.ms? : Territory → Option String
  | .memberState c => some c
  | _ => none

/-- A member or prospective member. -/
structure Member where
  name : String
  kind : MemberKind
  territory : Territory
  deriving DecidableEq, Repr

/-! ## Neighbourhood (Art. 3a(1) second subparagraph, 3a(3)) -/

/-- Facts on a third country or OCT and a Member State (including its outermost regions). -/
structure BorderFacts where
  /-- Common land border. -/
  land : Bool
  /-- Maritime border (Art. 3a(3)). -/
  maritime : Bool
  /-- Both eligible under a joint maritime cross-border or transnational programme of the
      European territorial cooperation goal, or another cross-border, sea-crossing or sea-basin
      cooperation programme, even if separated by international waters. -/
  jointProgramme : Bool
  deriving DecidableEq, Repr

/-- Art. 3a(1) second subparagraph and 3a(3): neighbouring. -/
def BorderFacts.neighbouring (b : BorderFacts) : Bool := b.land || b.maritime || b.jointProgramme

/-- Geography: facts for (non-Member-State territory code, Member State code). -/
abbrev Geography := String → String → BorderFacts

/-! ## Composition (Arts. 3(2) and 3a) -/

/-- A proposed EGTC, as relevant for its composition. -/
structure Composition where
  members : List Member
  /-- Art. 3a(1): the Member States and third countries (or OCTs) jointly carry out territorial
      cooperation actions or implement programmes supported by the Union. -/
  jointCooperation : Bool
  /-- Art. 3a(2): the single Member State considers the EGTC consistent with the scope of its
      territorial cooperation or bilateral relations with the third countries concerned. -/
  msConsidersConsistent : Bool
  deriving Repr

namespace Composition

/-- Member State codes of the members (with repetitions). -/
def msCodes (c : Composition) : List String := c.members.filterMap (·.territory.ms?)

/-- Members located outside the Member States (third countries and OCTs). -/
def outsiders (c : Composition) : List Member :=
  c.members.filter (fun m => m.territory.ms?.isNone)

/-- At least two different Member States are represented. -/
def twoMS (c : Composition) : Bool := c.msCodes.any (fun a => c.msCodes.any (fun b => a != b))

/-- Some Member State is represented. -/
def someMS (c : Composition) : Bool := !c.msCodes.isEmpty

/-- An outsider neighbours a given Member State. -/
def neighbours (geo : Geography) (ms : String) (m : Member) : Bool :=
  match m.territory with
  | .memberState _ => true
  | .thirdCountry t => (geo t ms).neighbouring
  | .oct t _ => (geo t ms).neighbouring

/-- Art. 3a(6): only members from one Member State and OCTs linked to that same Member State. -/
def onlyOwnOCTs (c : Composition) : Bool :=
  match c.msCodes.head? with
  | none => false
  | some ms =>
    !c.twoMS && c.outsiders.all (fun m =>
      match m.territory with
      | .oct _ l => l == ms
      | _ => false)

/-- Arts. 3(2) and 3a: valid composition. Without outsiders, at least two Member States.
    With outsiders: either at least two Member States, joint cooperation, and each outsider
    neighbouring one of them (Art. 3a(1), (4)); or a single Member State that considers the EGTC
    consistent, each outsider neighbouring it (Art. 3a(2), (5)), and not only OCTs linked to that
    Member State (Art. 3a(6)). All members must be of an eligible category (Art. 3(1)). -/
def valid (geo : Geography) (c : Composition) : Bool :=
  c.members.all (·.kind.eligible) &&
  if c.outsiders.isEmpty then c.twoMS
  else if c.twoMS then
    c.jointCooperation && c.outsiders.all (fun m => c.msCodes.any (fun ms => neighbours geo ms m))
  else
    c.someMS && c.msConsidersConsistent &&
    c.outsiders.all (fun m => c.msCodes.any (fun ms => neighbours geo ms m)) && !c.onlyOwnOCTs

/-- Art. 1(5): the registered office is in a Member State under whose law a member is
    established. -/
def validOffice (c : Composition) (office : String) : Bool := c.msCodes.contains office

theorem twoMS_someMS {c : Composition} (h : c.twoMS = true) : c.someMS = true := by
  unfold twoMS at h; unfold someMS
  cases hc : c.msCodes with
  | nil => rw [hc] at h; simp at h
  | cons _ _ => simp

/-- Every valid EGTC has at least one member from a Member State: an EGTC cannot be made up of
    third-country or OCT members alone. -/
theorem valid_someMS (geo : Geography) {c : Composition} (h : c.valid geo = true) :
    c.someMS = true := by
  unfold valid at h
  simp only [Bool.and_eq_true] at h
  obtain ⟨_, h⟩ := h
  split at h
  · exact twoMS_someMS h
  · split at h
    · rename_i h2; exact twoMS_someMS h2
    · simp only [Bool.and_eq_true] at h; exact h.1.1.1

/-- Art. 3(2): without third-country or OCT members, one Member State is never enough. -/
theorem valid_without_outsiders {geo : Geography} {c : Composition}
    (ho : c.outsiders.isEmpty = true) :
    c.valid geo = (c.members.all (·.kind.eligible) && c.twoMS) := by
  unfold valid; simp [ho]

/-- Art. 3(1): one ineligible member makes the composition invalid. -/
theorem invalid_of_ineligible {geo : Geography} {c : Composition} {m : Member}
    (hm : m ∈ c.members) (hk : m.kind.eligible = false) : c.valid geo = false := by
  unfold valid
  have : c.members.all (·.kind.eligible) = false := by
    rw [List.all_eq_false]; exact ⟨m, hm, by simp [hk]⟩
  rw [this]; rfl

/-- Art. 3a(6): one Member State plus OCTs linked to it only is never valid. -/
theorem invalid_onlyOwnOCTs {geo : Geography} {c : Composition}
    (h : c.onlyOwnOCTs = true) (ho : c.outsiders.isEmpty = false) : c.valid geo = false := by
  have h2 : c.twoMS = false := by
    unfold onlyOwnOCTs at h
    split at h
    · simp at h
    · simp only [Bool.and_eq_true, Bool.not_eq_true'] at h; exact h.1
  unfold valid
  simp [ho, h2, h]

end Composition

/-! ## Approval by the Member States (Art. 4(3)) -/

/-- Grounds on which a Member State may withhold approval (Art. 4(3) first subparagraph). -/
inductive RefusalGround where
  /-- (a)(i) participation or convention not in conformity with this Regulation. -/
  | breachRegulation
  /-- (a)(ii) not in conformity with other Union law on the acts and activities of the EGTC. -/
  | breachUnionLaw
  /-- (a)(iii) not in conformity with national law on the powers and competences of the
      prospective member. -/
  | lackOfCompetence
  /-- (b) participation not justified for reasons of public interest or public policy. -/
  | publicInterest
  /-- (c) statutes inconsistent with the convention. -/
  | statutesInconsistent
  deriving DecidableEq, Repr

/-- Art. 4(3): the Member State "shall approve" unless a ground applies: approval is mandatory
    when no ground is found. -/
def mustApprove (grounds : List RefusalGround) : Bool := grounds.isEmpty

/-- Art. 4(3) second subparagraph: a lawful refusal rests on at least one ground and states its
    reasons (and suggests amendments to the convention where appropriate, not checked). -/
def refusalLawful (grounds : List RefusalGround) (reasonsStated : Bool) : Bool :=
  !grounds.isEmpty && reasonsStated

/-- A refusal without any ground is unlawful, whatever the reasons given. -/
theorem refusal_without_ground_unlawful (r : Bool) : refusalLawful [] r = false := rfl

/-- A refusal without reasons is unlawful. -/
theorem refusal_without_reasons_unlawful (g : List RefusalGround) :
    refusalLawful g false = false := by simp [refusalLawful]

/-- A lawful refusal and a duty to approve exclude each other. -/
theorem refusalLawful_not_mustApprove {g : List RefusalGround} {r : Bool}
    (h : refusalLawful g r = true) : mustApprove g = false := by
  unfold refusalLawful at h; unfold mustApprove
  simp only [Bool.and_eq_true, Bool.not_eq_true'] at h; exact h.1

/-! ### Time limit and interruption (Art. 4(3) third to fifth subparagraphs) -/

/-- A request for additional information: day the Member State sends its observations and day
    the prospective member replies (day numbers). -/
structure InfoRequest where
  sent : Nat
  reply : Nat
  deriving DecidableEq, Repr

/-- Last day of the ten working days of Art. 4(3) fifth subparagraph (see the assumption in the
    module docstring: the first counted day is the day after sending). -/
def InfoRequest.windowEnd (hol : List Date) (r : InfoRequest) : Nat := addWorkingDays hol r.sent 10

/-- Art. 4(3) fifth subparagraph: no interruption if the reply comes within ten working days. -/
def InfoRequest.interrupts (hol : List Date) (r : InfoRequest) : Bool :=
  decide (r.windowEnd hol < r.reply)

/-- Art. 4(3) fourth subparagraph: length of the interruption, from the day after sending to the
    reply. -/
def InfoRequest.interruption (hol : List Date) (r : InfoRequest) : Nat :=
  if r.interrupts hol then r.reply - r.sent else 0

/-- Total interruption. -/
def totalInterruption (hol : List Date) (rs : List InfoRequest) : Nat :=
  (rs.map (·.interruption hol)).sum

/-- Day number at whose end the six-month period expires: six months from receipt of the
    notification (Art. 3(2)(c) of 1182/71), moved by the interruptions, then to the next working
    day (Art. 3(4) of 1182/71). -/
def decisionDeadline (hol : List Date) (receipt : Date) (rs : List InfoRequest) : Nat :=
  nextWorkingDay hol ((receipt.addMonths 6).toDays + totalInterruption hol rs)

/-- A reply within the ten working days does not interrupt the period. -/
theorem quick_reply_no_interruption (hol : List Date) {r : InfoRequest}
    (h : r.reply ≤ r.windowEnd hol) : r.interruption hol = 0 := by
  unfold InfoRequest.interruption InfoRequest.interrupts
  simp [Nat.not_lt.mpr h]

/-- A later reply never shortens the interruption. -/
theorem interruption_mono_reply (hol : List Date) {s a b : Nat} (h : a ≤ b) :
    InfoRequest.interruption hol ⟨s, a⟩ ≤ InfoRequest.interruption hol ⟨s, b⟩ := by
  unfold InfoRequest.interruption InfoRequest.interrupts InfoRequest.windowEnd
  simp only
  by_cases ha : addWorkingDays hol s 10 < a
  · have hb : addWorkingDays hol s 10 < b := Nat.lt_of_lt_of_le ha h
    simp [ha, hb]; omega
  · simp [ha]

/-- The Member State always has at least six months (Art. 4(3) third subparagraph). -/
theorem sixMonths_le_deadline (hol : List Date) (receipt : Date) (rs : List InfoRequest) :
    (receipt.addMonths 6).toDays ≤ decisionDeadline hol receipt rs := by
  unfold decisionDeadline
  have := le_nextWorkingDay hol ((receipt.addMonths 6).toDays + totalInterruption hol rs)
  omega

/-- Interruptions only extend the deadline. -/
theorem deadline_le_with_requests (hol : List Date) (receipt : Date) (rs : List InfoRequest) :
    decisionDeadline hol receipt [] ≤ decisionDeadline hol receipt rs := by
  unfold decisionDeadline
  apply nextWorkingDay_mono
  simp [totalInterruption]

/-- Requests all answered within ten working days leave the deadline unchanged. -/
theorem deadline_quick_replies (hol : List Date) (receipt : Date) (rs : List InfoRequest)
    (h : ∀ r ∈ rs, r.reply ≤ r.windowEnd hol) :
    decisionDeadline hol receipt rs = decisionDeadline hol receipt [] := by
  have : totalInterruption hol rs = 0 := by
    unfold totalInterruption
    induction rs with
    | nil => rfl
    | cons r rs ih =>
      simp only [List.map_cons, List.sum_cons]
      rw [quick_reply_no_interruption hol (h r (List.mem_cons_self ..)),
        ih (fun x hx => h x (List.mem_cons_of_mem _ hx))]
  unfold decisionDeadline; rw [this]; rfl

/-! ### Decision and status -/

/-- The decision of a Member State on a notification. -/
inductive Decision where
  | approve (day : Nat)
  | object (day : Nat)
  deriving DecidableEq, Repr

/-- The procedure before one Member State. -/
structure Procedure where
  receipt : Date
  requests : List InfoRequest
  decision : Option Decision
  deriving Repr

/-- Status of a prospective member's participation (and of the convention) before a Member
    State. -/
inductive Status where
  | pending
  | approved
  /-- Deemed approved by silence (Art. 4(3) third subparagraph, second sentence). -/
  | deemedApproved
  | refused
  deriving DecidableEq, Repr

/-- Status at the end of day `t`. An objection after the deadline comes too late: participation
    and convention were already deemed approved. -/
def Procedure.status (hol : List Date) (p : Procedure) (t : Nat) : Status :=
  let dl := decisionDeadline hol p.receipt p.requests
  match p.decision with
  | some (.approve d) =>
    if d ≤ t then .approved
    else if dl < t then .deemedApproved else .pending
  | some (.object d) =>
    if d ≤ dl then (if d ≤ t then .refused else .pending)
    else if dl < t then .deemedApproved else .pending
  | none => if dl < t then .deemedApproved else .pending

/-- Participation is approved, expressly or tacitly. -/
def Status.participationApproved : Status → Bool
  | .approved | .deemedApproved => true
  | _ => false

/-- Silence beyond the deadline is approval (Art. 4(3) third subparagraph). -/
theorem silence_is_approval (hol : List Date) {p : Procedure} {t : Nat}
    (hn : p.decision = none) (ht : decisionDeadline hol p.receipt p.requests < t) :
    p.status hol t = .deemedApproved := by
  simp [Procedure.status, hn, ht]

/-- An objection made after the deadline has no effect. -/
theorem late_objection_ineffective (hol : List Date) {p : Procedure} {d t : Nat}
    (hd : p.decision = some (.object d)) (hl : decisionDeadline hol p.receipt p.requests < d) :
    p.status hol t ≠ .refused := by
  simp only [Procedure.status, hd, Nat.not_le.mpr hl, ite_false]
  split <;> simp

/-- Before the deadline, silence leaves the procedure pending. -/
theorem silence_pending (hol : List Date) {p : Procedure} {t : Nat}
    (hn : p.decision = none) (ht : t ≤ decisionDeadline hol p.receipt p.requests) :
    p.status hol t = .pending := by
  simp [Procedure.status, hn, Nat.not_lt.mpr ht]

/-! ### Establishment (Art. 4(3), 4(3a), Art. 4a) -/

/-- The approval file of a proposed EGTC: one procedure per prospective member, the procedure in
    the Member State of the proposed registered office, and the third-country and OCT checks. -/
structure ApprovalFile where
  /-- Procedures for each prospective member established in a Member State. -/
  memberProcedures : List Procedure
  /-- The decision of the Member State of the proposed registered office on the convention. -/
  officeProcedure : Procedure
  /-- Art. 4(3a): that Member State, consulting the others, is satisfied that Art. 3a is met and
      that each third country approved its members (equivalent procedure or agreement). Vacuously
      true without third-country members. -/
  thirdCountriesCleared : Bool
  /-- Art. 4a: for each OCT member, the linked Member State approved under Art. 4(3) or confirmed
      in writing an approval by the OCT authorities. Vacuously true without OCT members. -/
  octsCleared : Bool
  deriving Repr

/-- The EGTC may be established at the end of day `t`: every participation approved (expressly
    or tacitly), the convention formally approved by the Member State of the registered office
    (Art. 4(3) third subparagraph, last sentence), and the checks of Arts. 4(3a) and 4a done. -/
def ApprovalFile.mayEstablish (hol : List Date) (f : ApprovalFile) (t : Nat) : Bool :=
  f.memberProcedures.all (fun p => (p.status hol t).participationApproved) &&
  f.officeProcedure.status hol t == .approved &&
  f.thirdCountriesCleared && f.octsCleared

/-- Tacit approval is not enough for the Member State of the registered office: it must
    formally approve the convention. -/
theorem office_silence_blocks (hol : List Date) {f : ApprovalFile} (t : Nat)
    (hn : f.officeProcedure.decision = none) : f.mayEstablish hol t = false := by
  unfold ApprovalFile.mayEstablish
  have : (f.officeProcedure.status hol t == .approved) = false := by
    unfold Procedure.status; rw [hn]; simp only; split <;> rfl
  simp [this]

/-- A lawful refusal in time by any Member State blocks establishment while it stands. -/
theorem refusal_blocks (hol : List Date) {f : ApprovalFile} {p : Procedure} {t : Nat}
    (hp : p ∈ f.memberProcedures) (hr : p.status hol t = .refused) :
    f.mayEstablish hol t = false := by
  unfold ApprovalFile.mayEstablish
  have : f.memberProcedures.all (fun p => (p.status hol t).participationApproved) = false := by
    rw [List.all_eq_false]; exact ⟨p, hp, by simp [hr, Status.participationApproved]⟩
  simp [this]

/-! ### Amendments and accession (Art. 4(6) and 4(6a)) -/

/-- Changes to an existing EGTC. -/
inductive Change where
  | conventionAmendment
  | statutesAmendment
  /-- Accession of a new member from a Member State that already approved the convention. -/
  | accessionApprovedMS
  /-- Accession of a new member from a Member State that has not approved the convention. -/
  | accessionNewMS
  /-- Accession of a new member from a third country. -/
  | accessionThirdCountry
  deriving DecidableEq, Repr

/-- Who must act on a change. -/
inductive Approval where
  /-- Approval by all Member States under whose law members are established (Art. 4(6), with the
      procedure of Art. 4(3)). -/
  | allMemberStates
  /-- Approval only by the Member State of the new member under Art. 4(3), notified to the
      Member State of the registered office (Art. 4(6a)(a)). -/
  | newMemberStateOnly
  /-- Examination by the Member State of the registered office under Art. 4(3a)
      (Art. 4(6a)(c)). -/
  | officeStateUnder3a
  /-- Notification to the Member States only (amendment of the statutes, Art. 4(6)). -/
  | notificationOnly
  deriving DecidableEq, Repr

/-- Art. 4(6) and 4(6a). Every change is in any case notified by the EGTC to the Member States
    under whose law its members are established. -/
def approvalFor : Change → Approval
  | .conventionAmendment => .allMemberStates
  | .statutesAmendment => .notificationOnly
  | .accessionApprovedMS => .newMemberStateOnly
  | .accessionNewMS => .allMemberStates
  | .accessionThirdCountry => .officeStateUnder3a

/-- Before 22 June 2014, Art. 4(6) required approval of "substantial" amendments to the statutes
    (those entailing an amendment to the convention). -/
def approvalForOld (c : Change) (substantial : Bool) : Approval :=
  match c with
  | .statutesAmendment => if substantial then .allMemberStates else .notificationOnly
  | _ => .allMemberStates

/-! ## Acquisition of legal personality and publication (Art. 5) -/

/-- Art. 5(1): legal personality on the date of registration or publication of the convention
    and statutes, whichever occurs first. -/
def personalityDay : Option Nat → Option Nat → Option Nat
  | some r, some p => some (min r p)
  | some r, none => some r
  | none, some p => some p
  | none, none => none

/-- Art. 5(2): last day for the request to the Committee of the Regions (template in the Annex),
    ten working days after the registration or publication. -/
def corRequestDeadline (hol : List Date) (personality : Nat) : Nat :=
  addWorkingDays hol personality 10

/-- Legal personality is never acquired after registration nor after publication. -/
theorem personalityDay_le {r p d : Nat} (h : personalityDay (some r) (some p) = some d) :
    d ≤ r ∧ d ≤ p := by
  simp [personalityDay] at h; subst h; omega

/-- Without registration nor publication there is no legal personality. -/
theorem no_personality_without_publicity : personalityDay none none = none := rfl

/-- The request deadline is at least ten days after the acquisition of personality. -/
theorem corRequestDeadline_ge (hol : List Date) (d : Nat) :
    d + 10 ≤ corRequestDeadline hol d := by
  unfold corRequestDeadline
  exact EuLaw.Institutions.AccessToDocuments.le_addWorkingDays hol d 10

/-! ## Applicable law (Art. 2), control (Art. 6), jurisdiction (Art. 15), insolvency (Art. 12(1)) -/

/-- Sources governing the acts of the organs (Art. 2(1)). -/
inductive LawSource where
  | regulation
  | convention
  | officeStateLaw
  deriving DecidableEq, Repr

/-- Art. 2(1): which source governs a matter: the Regulation where it regulates the matter
    fully; the convention where the Regulation expressly authorises it; otherwise (matters not or
    only partly regulated) the law of the Member State of the registered office (including the
    law of its territorial entities, Art. 2(2)). -/
def governingSource (fullyRegulated conventionAuthorised : Bool) : LawSource :=
  if fullyRegulated then .regulation
  else if conventionAuthorised then .convention
  else .officeStateLaw

/-- Without regulation or authorisation, the law of the registered office fills the gap. -/
theorem gap_filled_by_office_law : governingSource false false = .officeStateLaw := rfl

/-- Kinds of disputes for Art. 15. -/
inductive Dispute where
  /-- Challenge to a decision under Art. 4(3) or (6) or Art. 13, by the deciding Member State. -/
  | challengeToStateDecision (state : String)
  /-- Citizens' national constitutional appeal against a public member (Art. 15(3)). -/
  | constitutionalAppeal (state : String)
  /-- Any other dispute; `unionRuleCourt` is the court designated by Union law on jurisdiction
      (Brussels Ia Regulation 1215/2012), if any. -/
  | other (unionRuleCourt : Option String)
  deriving DecidableEq, Repr

/-- Art. 15(2) and (3): Member State whose courts are competent. -/
def competentCourts (office : String) : Dispute → String
  | .challengeToStateDecision s => s
  | .constitutionalAppeal s => s
  | .other (some s) => s
  | .other none => office

/-- Residual jurisdiction of the courts of the registered office. -/
theorem residual_office_courts (office : String) :
    competentCourts office (.other none) = office := rfl

/-- Art. 12(1): liquidation, insolvency, cessation of payments: law of the registered office.
    Art. 11(2): accounts, annual report, audit and publication: law of the registered office.
    Art. 6(1): control of management of public funds: authorities of the registered office,
    unless the tasks cover Union co-financed actions (Art. 6(4)), then Union control rules. -/
inductive Controller where
  | officeStateAuthorities
  | unionFundRules
  deriving DecidableEq, Repr

/-- Art. 6(1) and 6(4). -/
def controller (unionCofinanced : Bool) : Controller :=
  if unionCofinanced then .unionFundRules else .officeStateAuthorities

/-! ## Tasks (Art. 7) -/

/-- Kinds of public powers (Art. 7(4)). -/
inductive Power where
  | none
  | police
  | regulatory
  | justice
  | foreignPolicy
  /-- Art. 7(4) second subparagraph: terms of use of an item of infrastructure the EGTC manages,
      or of a service of general economic interest, including tariffs and fees, set by the
      assembly. -/
  | infrastructureTerms
  deriving DecidableEq, Repr

/-- A task given to an EGTC. -/
structure Task where
  /-- Art. 7(2): facilitation and promotion of territorial cooperation to strengthen cohesion,
      or overcoming internal market barriers. -/
  withinObjective : Bool
  power : Power
  /-- For `infrastructureTerms`: decided by the assembly (Art. 10(1)(a)). -/
  byAssembly : Bool
  /-- Art. 7(2): the task falls within the competence of every member. -/
  allMembersCompetent : Bool
  /-- Art. 7(2): the Member State or third country approved the participation of a member not
      competent for all tasks. -/
  incompetenceAccepted : Bool
  deriving DecidableEq, Repr

/-- Art. 7(2) and 7(4): lawful task. -/
def Task.lawful (t : Task) : Bool :=
  t.withinObjective &&
  (match t.power with
   | .none => true
   | .infrastructureTerms => t.byAssembly
   | _ => false) &&
  (t.allMembersCompetent || t.incompetenceAccepted)

/-- Police, regulatory, justice and foreign policy powers can never be conferred. -/
theorem sovereign_powers_excluded (t : Task)
    (h : t.power = .police ∨ t.power = .regulatory ∨ t.power = .justice ∨
      t.power = .foreignPolicy) : t.lawful = false := by
  unfold Task.lawful
  rcases h with h | h | h | h <;> simp [h]

/-- Art. 7(3) third subparagraph: a Member State may limit the tasks an EGTC carries out without
    Union financial support, but not exclude tasks concerning the investment priorities of
    Art. 7 of Regulation 1299/2013 (without prejudice to Art. 13). -/
def limitationLawful (excludesInvestmentPriority : Bool) : Bool := !excludesInvestmentPriority

/-- Art. 7(5): the members may by unanimity empower one member to execute the tasks. -/
def mayDelegateToMember (votesFor members : Nat) : Bool := votesFor == members

/-! ## Convention and statutes (Arts. 8 and 9), organs (Art. 10) -/

/-- Art. 8(2) points (a) to (n). -/
inductive ConventionItem where
  | nameAndOffice | territory | objectiveAndTasks | durationAndDissolution | members
  | organs | lawForConvention | lawWhereOrgansAct | thirdCountryArrangements
  | lawForActivities | staffRules | liability | mutualRecognition | amendmentProcedures
  deriving DecidableEq, Repr

/-- All items of Art. 8(2). -/
def ConventionItem.all : List ConventionItem :=
  [.nameAndOffice, .territory, .objectiveAndTasks, .durationAndDissolution, .members, .organs,
   .lawForConvention, .lawWhereOrgansAct, .thirdCountryArrangements, .lawForActivities,
   .staffRules, .liability, .mutualRecognition, .amendmentProcedures]

/-- Whether an item is required. Point (b) is not required where the tasks concern only the
    management of a cooperation programme under 1299/2013 or where the EGTC concerns
    interregional cooperation or networks (Art. 8(3)). Point (i) applies "if appropriate", read
    as: where there are members from third countries or OCTs. -/
def ConventionItem.required (programmeOrNetwork hasOutsiders : Bool) : ConventionItem → Bool
  | .territory => !programmeOrNetwork
  | .thirdCountryArrangements => hasOutsiders
  | _ => true

/-- Art. 8(2), (3): the convention contains every required item. -/
def conventionComplete (programmeOrNetwork hasOutsiders : Bool) (items : List ConventionItem) :
    Bool :=
  ConventionItem.all.all (fun i => !i.required programmeOrNetwork hasOutsiders || items.contains i)

/-- Art. 9(2) points (a) to (i). -/
inductive StatutesItem where
  | organsAndRepresentatives | decisionMaking | languages | functioning | personnel
  | contributions | accountingRules | externalAuditor | amendmentProcedures
  deriving DecidableEq, Repr

def StatutesItem.all : List StatutesItem :=
  [.organsAndRepresentatives, .decisionMaking, .languages, .functioning, .personnel,
   .contributions, .accountingRules, .externalAuditor, .amendmentProcedures]

/-- Art. 9(2): the statutes contain, as a minimum, all items. -/
def statutesComplete (items : List StatutesItem) : Bool :=
  StatutesItem.all.all (fun i => items.contains i)

/-- Arts. 8(1) and 9(1): convention and statutes are adopted unanimously. -/
def unanimous (votesFor members : Nat) : Bool := members > 0 && votesFor == members

/-- Organs of an EGTC. -/
inductive Organ where
  | assembly | director | additional (name : String)
  deriving DecidableEq, Repr

/-- Art. 10(1): at least an assembly and a director. -/
def organsValid (os : List Organ) : Bool := os.contains .assembly && os.contains .director

/-- Art. 10(3): the EGTC is liable for the acts of its organs as regards third parties, even
    outside its tasks. -/
def liableForOrganAct (_withinTasks : Bool) : Bool := true

/-- Art. 11(1): annual budget adopted by the assembly with a running-costs component (and an
    operational component if necessary). -/
def budgetValid (adoptedByAssembly hasRunningCosts : Bool) : Bool :=
  adoptedByAssembly && hasRunningCosts

/-! ## Liability (Art. 12) -/

/-- Art. 12(2): uncovered debts, the part of the liabilities the assets do not cover. -/
def shortfall (assets debts : Nat) : Nat := debts - assets

/-- Art. 12(2): a member's share, in proportion to its financial contribution (in cents, rounded
    down; the rounding remainder is not allocated by the Regulation). -/
def memberShare (short : Nat) (contributions : List Nat) (c : Nat) : Nat :=
  if contributions.sum = 0 then 0 else short * c / contributions.sum

/-- Art. 12(2) and (2a): what a member owes for the EGTC's debts beyond the EGTC's own assets.
    With limited liability (where permitted), nothing beyond its contribution. -/
def memberLiability (limited : Bool) (assets debts : Nat) (contributions : List Nat) (c : Nat) :
    Nat :=
  if limited then 0 else memberShare (shortfall assets debts) contributions c

/-- Art. 12(2a) first subparagraph: members may limit their liability only if a member from a
    Member State has limited liability under its national law and the national implementing law
    enables the others to do so. -/
def mayLimitLiability (someMSMemberLimited nationalLawEnables : Bool) : Bool :=
  someMSMemberLimited && nationalLawEnables

/-- Art. 12(2a) second subparagraph: the name includes the word "limited" (searched as a
    substring, case-sensitive). -/
def nameOk (limited : Bool) (name : String) : Bool :=
  !limited || (name.splitOn "limited").length > 1

/-- Art. 12(3): a Member State that is not a member has no financial liability on account of
    the Regulation (without prejudice to its responsibility for Structural and Cohesion Fund
    money). -/
def nonMemberStateLiability : Nat := 0

/-- If the assets cover the debts, the members owe nothing. -/
theorem no_shortfall_no_liability (l : Bool) {assets debts : Nat} (h : debts ≤ assets)
    (cs : List Nat) (c : Nat) : memberLiability l assets debts cs c = 0 := by
  unfold memberLiability memberShare shortfall
  have : debts - assets = 0 := by omega
  split <;> simp [this]

/-- A larger contribution means a larger (or equal) share. -/
theorem memberShare_mono (s : Nat) (cs : List Nat) {a b : Nat} (h : a ≤ b) :
    memberShare s cs a ≤ memberShare s cs b := by
  unfold memberShare
  split
  · exact Nat.le_refl _
  · exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-- A member's share never exceeds the shortfall, if its contribution is counted in the total. -/
theorem memberShare_le (s : Nat) (cs : List Nat) (c : Nat) (h : c ≤ cs.sum) :
    memberShare s cs c ≤ s := by
  unfold memberShare
  split
  · exact Nat.zero_le _
  · rename_i h0
    have hp : 0 < cs.sum := Nat.pos_of_ne_zero h0
    calc s * c / cs.sum ≤ s * cs.sum / cs.sum := Nat.div_le_div_right (Nat.mul_le_mul_left _ h)
      _ = s := Nat.mul_div_cancel s hp

/-- Rounding down each term loses nothing in total. -/
theorem add_div_le (a b T : Nat) : a / T + b / T ≤ (a + b) / T := by
  by_cases hT : T = 0
  · simp [hT]
  · apply (Nat.le_div_iff_mul_le (Nat.pos_of_ne_zero hT)).2
    rw [Nat.add_mul]
    have := Nat.div_mul_le_self a T
    have := Nat.div_mul_le_self b T
    omega

/-- Sum of rounded-down shares. -/
theorem sum_div_le (s T : Nat) : ∀ cs : List Nat,
    (cs.map (fun c => s * c / T)).sum ≤ s * cs.sum / T
  | [] => by simp
  | c :: cs => by
    simp only [List.map_cons, List.sum_cons]
    have ih := sum_div_le s T cs
    have h2 : s * c / T + s * cs.sum / T ≤ (s * c + s * cs.sum) / T := add_div_le ..
    rw [Nat.mul_add]; omega

/-- The members together never owe more than the shortfall. -/
theorem shares_sum_le (s : Nat) (cs : List Nat) :
    (cs.map (memberShare s cs)).sum ≤ s := by
  unfold memberShare
  by_cases h0 : cs.sum = 0
  · have hz : ∀ l : List Nat, (l.map (fun _ => 0)).sum = 0 := by
      intro l; induction l <;> simp_all
    simp [h0, hz]
  · simp only [h0, ite_false]
    have := sum_div_le s cs.sum cs
    rw [Nat.mul_div_cancel s (Nat.pos_of_ne_zero h0)] at this
    exact this

/-- With limited liability, members owe nothing beyond their contributions. -/
theorem limited_owes_nothing (assets debts : Nat) (cs : List Nat) (c : Nat) :
    memberLiability true assets debts cs c = 0 := rfl

/-! ## Public interest (Art. 13) and dissolution (Art. 14) -/

/-- Measures under Art. 13. -/
inductive PublicInterestMeasure where
  | none
  /-- Prohibition of the activity on the Member State's territory. -/
  | prohibit
  /-- Requirement that members formed under its law withdraw, unless the EGTC ceases. -/
  | requireWithdrawal
  deriving DecidableEq, Repr

/-- Art. 13: a measure is available only against an activity contrary to public policy,
    security, health, morality or public interest; a withdrawal requirement falls if the EGTC
    ceases the activity. Measures may not be arbitrary or disguised restrictions. -/
def measureAvailable (contrary arbitrary ceased : Bool) : PublicInterestMeasure → Bool
  | .none => true
  | .prohibit => contrary && !arbitrary
  | .requireWithdrawal => contrary && !arbitrary && !ceased

/-- Outcome of a dissolution application (Art. 14). -/
inductive DissolutionOutcome where
  | rejected
  | timeToRectify
  | woundUp
  deriving DecidableEq, Repr

/-- An application under Art. 14 before the court or authority of the registered office. -/
structure DissolutionCase where
  /-- Applicant is a competent authority with a legitimate interest. -/
  admissible : Bool
  /-- The EGTC no longer complies with Art. 1(2) or Art. 7 (for example acts outside its tasks). -/
  nonCompliant : Bool
  /-- The court or authority allows time to rectify (discretion, Art. 14(2)). -/
  grantsTime : Bool
  /-- Whether the situation was rectified within the time allowed (`none`: still running). -/
  rectified : Option Bool
  deriving DecidableEq, Repr

/-- Art. 14(1) and (2). -/
def DissolutionCase.outcome (c : DissolutionCase) : DissolutionOutcome :=
  if !(c.admissible && c.nonCompliant) then .rejected
  else if !c.grantsTime then .woundUp
  else match c.rectified with
    | none => .timeToRectify
    | some true => .rejected
    | some false => .woundUp

/-- Winding up under Art. 14 requires non-compliance with Art. 1(2) or Art. 7. -/
theorem woundUp_requires_nonCompliance {c : DissolutionCase} (h : c.outcome = .woundUp) :
    c.nonCompliant = true := by
  unfold DissolutionCase.outcome at h
  cases ha : c.admissible <;> cases hn : c.nonCompliant <;> simp_all

/-- Failure to rectify in the time allowed leads to winding up. -/
theorem failure_to_rectify (c : DissolutionCase) (ha : c.admissible = true)
    (hn : c.nonCompliant = true) (hr : c.rectified = some false) : c.outcome = .woundUp := by
  unfold DissolutionCase.outcome
  cases c.grantsTime <;> simp [ha, hn, hr]

/-! ## Final provisions and dates (Arts. 16 to 18), transitional rules of 1302/2013 -/

/-- Art. 16(2): registration fees may not exceed the administrative cost. -/
def feeLawful (fee adminCost : Nat) : Bool := fee ≤ adminCost

/-- Art. 18: entry into force on 1 August 2006 (day after publication on 31 July 2006);
    application by 1 August 2007; Art. 16 applies from 1 August 2006. -/
def entryIntoForce : Date := ⟨2006, 8, 1⟩
def applicationDate : Date := ⟨2007, 8, 1⟩
def article16Date : Date := ⟨2006, 8, 1⟩

/-- Art. 3 of 1302/2013: amendments apply from 22 June 2014. -/
def amendmentDate : Date := ⟨2014, 6, 22⟩

/-- Art. 17 (spent): the Commission report was due by 1 August 2018. -/
def reportDue : Date := ⟨2018, 8, 1⟩

/-- Art. 17a(2) (spent): delegation for five years from 21 December 2013, without tacit
    extension, so until 21 December 2018. -/
def delegationStart : Date := ⟨2013, 12, 21⟩
def delegationEnd : Date := delegationStart.addMonths 60

/-- The delegation of Art. 17a is no longer available on a given day. -/
def delegationActive (d : Date) : Bool := decide (delegationStart ≤ d) && decide (d ≤ delegationEnd)

/-- Art. 17a(5): objection period for a delegated act, three months from notification, extended
    by three months at the initiative of Parliament or Council. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 6 else 3)

/-- Rules applying to an approval procedure (Art. 2 of 1302/2013). -/
inductive Regime where
  /-- Before amendment: three months "as a general rule", no tacit approval. -/
  | original
  | amended
  deriving DecidableEq, Repr

/-- Art. 2(3) and (4) of 1302/2013: procedures started more than six months before 22 June 2014
    follow the original rules; other procedures (started before or after) follow the amended
    rules. -/
def approvalRegime (started : Date) : Regime :=
  if started.addMonths 6 < amendmentDate then .original else .amended

/-- Art. 2(2) of 1302/2013: procedure started before 22 June 2014 with only registration or
    publication outstanding: registration and publication under the original rules (statutes
    registered, notice requested from the Publications Office). -/
def registrationRegime (started : Date) (onlyRegistrationOutstanding : Bool) : Regime :=
  if started < amendmentDate && onlyRegistrationOutstanding then .original else .amended

/-- Art. 2(1) of 1302/2013: EGTCs established before 21 December 2013 need not align their
    convention and statutes. -/
def mustAlign (established : Date) : Bool := !decide (established < (⟨2013, 12, 21⟩ : Date))

/-- Original Art. 4(3) second subparagraph: decision "as a general rule" within three months of
    an admissible application. This is indicative: silence never amounts to approval. -/
def originalIndicativeDeadline (receipt : Date) : Date := receipt.addMonths 3

/-- Under the original rules, silence leaves participation unapproved. -/
def originalStatus (decision : Option Decision) (t : Nat) : Status :=
  match decision with
  | some (.approve d) => if d ≤ t then .approved else .pending
  | some (.object d) => if d ≤ t then .refused else .pending
  | none => .pending

/-- Original rules: no tacit approval, however long the silence. -/
theorem original_no_tacit (t : Nat) : originalStatus none t = .pending := rfl

/-- Procedures started on or after 22 June 2014 follow the amended rules. -/
theorem late_start_amended {d : Date} (h : amendmentDate ≤ d)
    (hm : d.toDays ≤ (d.addMonths 6).toDays) : approvalRegime d = .amended := by
  unfold approvalRegime
  have : ¬ (d.addMonths 6 < amendmentDate) := by
    show ¬ ((d.addMonths 6).toDays < amendmentDate.toDays)
    have : amendmentDate.toDays ≤ d.toDays := h
    omega
  simp [this]

/-! ## Nature of an EGTC, control of public funds and national provisions (Arts. 1, 6, 16) -/

/-- Art. 1(2): the strands of territorial cooperation an EGTC may pursue, one or more. -/
inductive Strand where
  | crossBorder | transnational | interregional
  deriving DecidableEq, Repr

/-- Art. 1(1) to (4): the attributes of an EGTC: established on Union territory under the
    Regulation, with the objective of territorial cooperation for cohesion, legal personality,
    and in every Member State the most extensive capacity of legal persons there. -/
structure Nature where
  onUnionTerritory : Bool
  strands : List Strand
  legalPersonality : Bool
  /-- Art. 1(4): may own and dispose of property, employ staff, be a party to proceedings. -/
  fullCapacityInEachState : Bool
  deriving DecidableEq, Repr

def Nature.conforms (n : Nature) : Bool :=
  n.onUnionTerritory && !n.strands.isEmpty && n.legalPersonality && n.fullCapacityInEachState

/-- Art. 1(4): the capacity granted is the most extensive the national law of each State gives
    legal persons: the EGTC can do in a State whatever a legal person may do there. -/
def capacityInState (mostExtensiveForLegalPersons : List String) : List String :=
  mostExtensiveForLegalPersons

/-- Art. 6(1) to (5): control of the management of public funds. -/
structure FundControl where
  /-- Art. 6(1): the office State designated the competent authority before approving
      participation under Art. 4. -/
  authorityDesignatedBeforeApproval : Bool
  /-- Art. 6(2): where other States' law requires it, arrangements for their authorities to
      control acts performed there and to exchange information. -/
  otherStatesRequireControl : Bool
  arrangementsMade : Bool
  /-- Art. 6(3): internationally accepted audit standards. -/
  internationalStandards : Bool
  /-- Art. 6(5): other States informed of difficulties encountered. -/
  difficultiesEncountered : Bool
  othersInformed : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1) to (5): the office State's duties; with Union co-financing the Union rules apply
    instead (Art. 6(4), `controller`). -/
def FundControl.compliant (c : FundControl) (unionCofinanced : Bool) : Bool :=
  match controller unionCofinanced with
  | .unionFundRules => true
  | .officeStateAuthorities =>
      c.authorityDesignatedBeforeApproval && (!c.otherStatesRequireControl || c.arrangementsMade) &&
        c.internationalStandards && (!c.difficultiesEncountered || c.othersInformed)

/-- Art. 16(1) and (1a): national provisions for effective application, including the
    competent approval authorities, submitted to the Commission, which transmits them to the
    other Member States and the Committee of the Regions; a State linked to an OCT covers it. -/
structure NationalProvisions where
  adopted : Bool
  approvalAuthoritiesDetermined : Bool
  submittedToCommission : Bool
  linkedOCT : Bool
  coversOCT : Bool
  deriving DecidableEq, Repr

def NationalProvisions.compliant (p : NationalProvisions) : Bool :=
  p.adopted && p.approvalAuthoritiesDetermined && p.submittedToCommission &&
    (!p.linkedOCT || p.coversOCT)

/-- Art. 16(1), second subparagraph: a State may list the tasks its members already have for
    territorial cooperation, where its national law requires it; Art. 16(2) fees. -/
def taskListPermitted (requiredByNationalLaw : Bool) : Bool := requiredByNationalLaw

/-- Art. 6(4): with Union co-financing the office State's own control duties give way. -/
theorem union_rules_prevail (c : FundControl) : c.compliant true = true := rfl

end EuLaw.Regional.EGTC
