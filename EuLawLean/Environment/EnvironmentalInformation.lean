import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Directive 2003/4/EC: public access to environmental information

Source: Directive 2003/4/EC of the European Parliament and of the Council of 28 January 2003 on
public access to environmental information and repealing Council Directive 90/313/EEC,
OJ L 41, 14.2.2003, p. 26, ELI <http://data.europa.eu/eli/dir/2003/4/oj>. Version used: the
original text, CELEX 32003L0004. CELLAR lists a base-date record (02003L0004-20030214) and
no amending act as of 12 December 2026. The reference to Directive 95/46/EC in Art. 4(2) is read as a
reference to Regulation (EU) 2016/679 under its Art. 94(2); the data protection rules are not
modelled here (see `EuLawLean/GDPR/`).
The Art. 5 charging rule follows East Sussex County Council, C-71/14, EU:C:2015:656,
paras. 29 and 35 to 45: <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62014CJ0071>.
Recital 18 supplies the ordinary actual-cost benchmark and the particular case of market pricing.
The council in East Sussex supplied information on a non-commercial basis. A standard fee based
on average costs was uncontested (Opinion of Advocate General Sharpston, points 38 and 43:
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62014CC0071>).

## Checked figures and rules
* Art. 1: objectives (access on request, progressive dissemination); context only.
* Art. 2(1): environmental information is information in any material form on (a) the state of
  the elements of the environment, (b) factors, including emissions, (c) measures, (d) reports on
  implementation, (e) economic analyses used for (c) measures, (f) human health and safety,
  cultural sites and built structures inasmuch as affected by (a) or, through (a), by (b) and (c).
* Art. 2(2): public authority, limbs (a) to (c); Member States may exclude bodies acting in a
  judicial or legislative capacity. Art. 2(3) and (4): information held by (possession, produced
  or received) and held for (physically held on behalf of) a public authority. Art. 2(5):
  applicant, any natural or legal person.
* Art. 3(1): access without stating an interest. Art. 3(2): as soon as possible, at the latest
  one month after receipt (a), or two months where volume and complexity require (b), the
  applicant being informed of the extension and its reasons before the end of the one-month
  period. Art. 3(3): a request too general must be clarified within the Art. 3(2)(a) period.
  Art. 3(4): requested form or format unless already publicly available and easily accessible
  (a) or another format is reasonable, with reasons (b); reasons for a format refusal within
  the Art. 3(2)(a) period. Art. 3(5): practical arrangements.
* Art. 4(1)(a) to (e) and 4(2)(a) to (h): optional grounds for refusal; restrictive
  interpretation and weighing of the public interest served by disclosure in every case;
  emissions information cannot be refused under Art. 4(2)(a), (d), (f), (g) and (h). Art. 4(1)
  second subparagraph: a refusal for unfinished material names the preparing authority and the
  estimated time. Art. 4(1)(a): transfer or redirection. Art. 4(3): optional list of criteria.
  Art. 4(4): partial access where the information under Art. 4(1)(d), (e) or 4(2) can be
  separated. Art. 4(5): refusal in writing or electronically (if the request was in writing or
  the applicant asks), within the Art. 3(2)(a) or (b) limit, with reasons and review information.
* Art. 5(1): register access and in situ examination free. Art. 5(2): eligible supply costs,
  usual actual-cost limit, particular commercial supplies under recital 18, and a reasonable
  total. Art. 5(3): publication and availability of the schedule and fee or waiver conditions.
* Art. 6: administrative reconsideration or review (expeditious, free or inexpensive) and court
  review, binding final decisions, written reasons where access is refused.
* Art. 7: active dissemination, minimum list (a) to (g), electronic availability not required
  for information collected before entry into force unless already electronic, state of the
  environment reports at intervals of at most four years, immediate dissemination on an imminent
  threat, Art. 4 exceptions apply, links suffice.
* Art. 8: quality; replies on measurement procedures for Art. 2(1)(b) information.
* Art. 9: Member State reports by 14 February 2009, communicated by 14 August 2009; Commission
  guidance by 14 February 2004. Art. 10: transposition by 14 February 2005. Art. 11: Directive
  90/313/EEC repealed with effect from 14 February 2005. Art. 12: entry into force on the day of
  publication, 14 February 2003. Art. 13: addressed to the Member States.

## Assumptions
* Time limits are computed under Regulation 1182/71 (`Reg1182_71.periodEnd`): a period of months
  ends on the same date of the later month, extended to the next working day; the holiday list
  is an input.
* "Before the end of that one-month period" (Art. 3(2)(b)) is read as "on or before the last day
  of the period".
* The public-interest weighing is a comparison of two weights given as inputs; refusal requires
  the interest served by refusal to be strictly greater (a tie goes to disclosure, given the
  restrictive interpretation). It does not apply to Art. 4(1)(a), which is a matter of fact.
* Art. 4(1)(a) to (c) concern the request as a whole; Art. 4(1)(d), (e) and 4(2) concern parts
  of the information, which is why only they allow partial access under Art. 4(4).
* Whether a ground is made out (adverse effect, manifest unreasonableness, consent, and so on),
  the reasonable charge cap and qualitative duties are Boolean or numeric inputs.
* The applicant's own timescale (Art. 3(2), "having regard to") is not treated as binding.
* Art. 7(4) "immediately and without delay" is read at day granularity: dissemination on the day
  the threat arises.
-/

namespace EuLaw.Environment.EnvironmentalInformation

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-! ## Art. 2: definitions -/

/-- Art. 2(1)(a) to (f): the categories of environmental information. -/
inductive Category where
  /-- Art. 2(1)(a): state of the elements of the environment. -/
  | a_stateOfElements
  /-- Art. 2(1)(b): factors such as substances, energy, noise, emissions. -/
  | b_factors
  /-- Art. 2(1)(c): measures and activities. -/
  | c_measures
  /-- Art. 2(1)(d): reports on the implementation of environmental legislation. -/
  | d_implementationReports
  /-- Art. 2(1)(e): cost-benefit and other economic analyses. -/
  | e_economicAnalyses
  /-- Art. 2(1)(f): human health and safety, cultural sites, built structures. -/
  | f_humanHealth
  deriving DecidableEq, Repr

/-- Art. 2(1): a piece of information as described by its content. -/
structure Information where
  /-- Art. 2(1)(a) to (f): the categories its content falls in. -/
  categories : List Category
  /-- Art. 2(1): written, visual, aural, electronic or other material form. -/
  materialForm : Bool := true
  /-- Art. 2(1)(f): the health or safety matter is or may be affected by the environment. -/
  healthAffectedByEnvironment : Bool := false
  /-- Art. 4(2) last subparagraph: the information is on emissions into the environment. -/
  onEmissions : Bool := false
  deriving Repr

/-- Art. 2(1)(f): the human health limb only counts when the link with the environment exists. -/
def Information.categoryCounts (i : Information) (c : Category) : Bool :=
  match c with
  | .f_humanHealth => i.healthAffectedByEnvironment
  | _ => true

/-- Art. 2(1): environmental information. -/
def Information.isEnvironmental (i : Information) : Bool :=
  i.materialForm && i.categories.any (fun c => i.categoryCounts c)

/-- Art. 2(2)(a) to (c): kinds of body. -/
inductive BodyKind where
  /-- Art. 2(2)(a): government or other public administration, including advisory bodies. -/
  | a_publicAdministration
  /-- Art. 2(2)(b): person performing public administrative functions under national law. -/
  | b_publicAdministrativeFunctions
  /-- Art. 2(2)(c): person with environmental public responsibilities under the control of (a) or (b). -/
  | c_underControl
  /-- Any other body. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(2): a body to which a request is addressed. -/
structure Body where
  kind : BodyKind
  actingJudicialOrLegislative : Bool := false
  deriving Repr

/-- Art. 4(1) and (2): grounds for refusal. -/
inductive Ground where
  /-- Art. 4(1)(a): not held by or for the authority. -/
  | g1a_notHeld
  /-- Art. 4(1)(b): manifestly unreasonable request. -/
  | g1b_manifestlyUnreasonable
  /-- Art. 4(1)(c): too general, taking Art. 3(3) into account. -/
  | g1c_tooGeneral
  /-- Art. 4(1)(d): material in the course of completion, unfinished documents or data. -/
  | g1d_unfinished
  /-- Art. 4(1)(e): internal communications. -/
  | g1e_internalCommunications
  /-- Art. 4(2)(a): confidentiality of proceedings provided for by law. -/
  | g2a_proceedings
  /-- Art. 4(2)(b): international relations, public security or national defence. -/
  | g2b_securityDefence
  /-- Art. 4(2)(c): course of justice, fair trial, criminal or disciplinary enquiry. -/
  | g2c_justice
  /-- Art. 4(2)(d): commercial or industrial confidentiality. -/
  | g2d_commercial
  /-- Art. 4(2)(e): intellectual property rights. -/
  | g2e_intellectualProperty
  /-- Art. 4(2)(f): personal data. -/
  | g2f_personalData
  /-- Art. 4(2)(g): voluntary supplier of the information. -/
  | g2g_voluntarySupplier
  /-- Art. 4(2)(h): protection of the environment, such as the location of rare species. -/
  | g2h_environment
  deriving DecidableEq, Repr

/-- Art. 4(1) and (2): all grounds. -/
def allGrounds : List Ground :=
  [.g1a_notHeld, .g1b_manifestlyUnreasonable, .g1c_tooGeneral, .g1d_unfinished,
   .g1e_internalCommunications, .g2a_proceedings, .g2b_securityDefence, .g2c_justice,
   .g2d_commercial, .g2e_intellectualProperty, .g2f_personalData, .g2g_voluntarySupplier,
   .g2h_environment]

/-- Arts. 2(2) and 4: the options taken by a Member State in transposing the Directive. -/
structure Transposition where
  /-- Art. 4(1) and (2): the grounds the Member State provides for ("may provide"). -/
  grounds : List Ground := allGrounds
  /-- Art. 2(2) second subparagraph: exclusion of bodies in a judicial or legislative capacity. -/
  excludeJudicialLegislative : Bool := false
  /-- Art. 4(3): publicly accessible list of criteria (optional). -/
  criteriaList : Bool := false
  deriving Repr

/-- Art. 2(2): the body is a public authority. -/
def isPublicAuthority (ms : Transposition) (b : Body) : Bool :=
  match b.kind with
  | .other => false
  | _ => !(ms.excludeJudicialLegislative && b.actingJudicialOrLegislative)

/-- Art. 2(3) and (4): how the information relates to the authority. -/
structure HoldingFacts where
  /-- Art. 2(3): in the authority's possession. -/
  inPossession : Bool := false
  /-- Art. 2(3): produced or received by the authority. -/
  producedOrReceived : Bool := false
  /-- Art. 2(4): physically held by another person on behalf of the authority. -/
  heldOnBehalf : Bool := false
  deriving Repr

/-- Art. 2(3): information held by a public authority. -/
def HoldingFacts.heldBy (h : HoldingFacts) : Bool := h.inPossession && h.producedOrReceived

/-- Art. 2(4): information held for a public authority. -/
def HoldingFacts.heldFor (h : HoldingFacts) : Bool := h.heldOnBehalf

/-- Arts. 2(3), 2(4) and 3(1): held by or for the authority. -/
def HoldingFacts.heldByOrFor (h : HoldingFacts) : Bool := h.heldBy || h.heldFor

/-- Art. 2(5): an applicant is any natural or legal person. -/
inductive PersonKind where
  /-- Natural person. -/
  | natural
  /-- Legal person. -/
  | legal
  deriving DecidableEq, Repr

/-- Art. 2(5) and 3(1): an applicant; a stated interest may be recorded but is never required. -/
structure Applicant where
  kind : PersonKind
  statedInterest : Option String := none
  deriving Repr

/-! ## Art. 3: access on request -/

/-- Art. 3(1): the authority must make the information available to the applicant (subject to
    Art. 4). The applicant is any natural or legal person and need not state an interest. -/
def accessRight (ms : Transposition) (b : Body) (i : Information) (h : HoldingFacts)
    (_a : Applicant) : Bool :=
  isPublicAuthority ms b && i.isEnvironmental && h.heldByOrFor

/-- Art. 3(1): the right does not depend on any stated interest. -/
theorem accessRight_no_interest (ms : Transposition) (b : Body) (i : Information)
    (h : HoldingFacts) (a : Applicant) (s : Option String) :
    accessRight ms b i h { a with statedInterest := s } = accessRight ms b i h a := rfl

/-- Art. 3(2)(a): day number of the last day of the one-month period after receipt. -/
def oneMonthEnd (hol : List Date) (receipt : Date) : Nat := periodEnd hol receipt (.months 1)

/-- Art. 3(2)(b): day number of the last day of the two-month period after receipt. -/
def twoMonthEnd (hol : List Date) (receipt : Date) : Nat := periodEnd hol receipt (.months 2)

/-- Art. 3(2)(b): an extension to two months. -/
structure Extension where
  /-- The volume and complexity make the one-month period impossible to comply with. -/
  volumeAndComplexity : Bool
  /-- Day the applicant was informed of the extension, if at all. -/
  notifiedOn : Option Date
  /-- The reasons for the extension were given. -/
  reasonsGiven : Bool
  deriving Repr

/-- Art. 3(2)(b): the extension is valid. -/
def Extension.valid (hol : List Date) (receipt : Date) (e : Extension) : Bool :=
  e.volumeAndComplexity && e.reasonsGiven &&
    match e.notifiedOn with
    | some d => decide (d.toDays ≤ oneMonthEnd hol receipt)
    | none => false

/-- Art. 3(2): the deadline for making the information available (day number). -/
def deadline (hol : List Date) (receipt : Date) (e : Option Extension) : Nat :=
  match e with
  | some e => if e.valid hol receipt then twoMonthEnd hol receipt else oneMonthEnd hol receipt
  | none => oneMonthEnd hol receipt

/-- Helper for Art. 3(2): adding one month never goes past adding two months. -/
theorem addMonths_one_le_two {d : Date} (hd : d.Valid) :
    (d.addMonths 1).toDays ≤ (d.addMonths 2).toDays := by
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hd 1) (Date.addMonths_valid hd 2)
  have h1 := daysInMonth_le ((d.year * 12 + (d.month - 1) + 1) / 12)
    ((d.year * 12 + (d.month - 1) + 1) % 12 + 1)
  have h2 := daysInMonth_le ((d.year * 12 + (d.month - 1) + 2) / 12)
    ((d.year * 12 + (d.month - 1) + 2) % 12 + 1)
  simp only [Date.addMonths, Date.key]
  omega

/-- Art. 3(2): the one-month limit never ends after the two-month limit. -/
theorem oneMonthEnd_le_twoMonthEnd (hol : List Date) {r : Date} (hr : r.Valid) :
    oneMonthEnd hol r ≤ twoMonthEnd hol r := by
  have h := nextWorkingDay_mono hol (addMonths_one_le_two hr)
  show max (nextWorkingDay hol (r.addMonths 1).toDays) (secondWorkingDay hol r) ≤
    max (nextWorkingDay hol (r.addMonths 2).toDays) (secondWorkingDay hol r)
  omega

/-- Art. 3(2)(b): the deadline, extended or not, never exceeds two months. -/
theorem deadline_le_twoMonths (hol : List Date) {r : Date} (hr : r.Valid)
    (e : Option Extension) : deadline hol r e ≤ twoMonthEnd hol r := by
  have := oneMonthEnd_le_twoMonthEnd hol hr
  unfold deadline
  split
  · split <;> omega
  · omega

/-- Art. 3(2)(a): the deadline is never earlier than the one-month limit. -/
theorem oneMonth_le_deadline (hol : List Date) {r : Date} (hr : r.Valid)
    (e : Option Extension) : oneMonthEnd hol r ≤ deadline hol r e := by
  have := oneMonthEnd_le_twoMonthEnd hol hr
  unfold deadline
  split
  · split <;> omega
  · omega

/-- Art. 3(2)(b): without notice to the applicant there is no extension. -/
theorem no_notice_no_extension (hol : List Date) (r : Date) (e : Extension)
    (h : e.notifiedOn = none) : deadline hol r (some e) = oneMonthEnd hol r := by
  simp [deadline, Extension.valid, h]

/-- Art. 3(3): a request too general is clarified in time if the authority asks the applicant
    to specify it within the Art. 3(2)(a) period. -/
def clarificationTimely (hol : List Date) (receipt askedOn : Date) : Bool :=
  decide (askedOn.toDays ≤ oneMonthEnd hol receipt)

/-- Art. 3(4): facts on the form or format requested. -/
structure FormatFacts where
  /-- The applicant asked for a specific form or format (including copies). -/
  specificFormatRequested : Bool
  /-- Art. 3(4)(a): already publicly available in another, easily accessible form. -/
  publiclyAvailableElsewhere : Bool := false
  /-- Art. 3(4)(b): another form or format is reasonable. -/
  otherFormatReasonable : Bool := false
  /-- Day the reasons for not using the requested format were given, if any. -/
  reasonsGivenOn : Option Date := none
  deriving Repr

/-- Art. 3(4) first subparagraph: the authority must use the requested format. -/
def FormatFacts.mustUseRequested (f : FormatFacts) : Bool :=
  f.specificFormatRequested && !f.publiclyAvailableElsewhere && !f.otherFormatReasonable

/-- Art. 3(4): a decision to supply in the requested format or not is lawful; a refusal of the
    requested format needs a ground (a) or (b) and reasons within the Art. 3(2)(a) period. -/
def FormatFacts.decisionLawful (hol : List Date) (receipt : Date) (f : FormatFacts)
    (usedRequested : Bool) : Bool :=
  usedRequested || !f.specificFormatRequested ||
    ((f.publiclyAvailableElsewhere || f.otherFormatReasonable) &&
      match f.reasonsGivenOn with
      | some d => decide (d.toDays ≤ oneMonthEnd hol receipt)
      | none => false)

/-- Art. 3(4): when the format must be used, not using it is unlawful. -/
theorem format_refusal_unlawful (hol : List Date) (r : Date) (f : FormatFacts)
    (h : f.mustUseRequested = true) : f.decisionLawful hol r false = false := by
  simp only [FormatFacts.mustUseRequested, Bool.and_eq_true, Bool.not_eq_true'] at h
  simp [FormatFacts.decisionLawful, h.1.1, h.1.2, h.2]

/-- Art. 3(5): practical arrangements ensured by the Member State. -/
structure PracticalArrangements where
  /-- Art. 3(5)(a): officials support the public. -/
  officialsSupport : Bool
  /-- Art. 3(5)(b): lists of public authorities publicly accessible. -/
  listsOfAuthorities : Bool
  /-- Art. 3(5)(c): practical arrangements defined (information officers, facilities, registers). -/
  arrangementsDefined : Bool
  /-- Art. 3(5) second subparagraph: the public is informed of its rights. -/
  publicInformed : Bool
  deriving Repr

/-- Art. 3(5): all arrangements are in place. -/
def PracticalArrangements.compliant (p : PracticalArrangements) : Bool :=
  p.officialsSupport && p.listsOfAuthorities && p.arrangementsDefined && p.publicInformed

/-! ## Art. 4: exceptions -/

/-- Art. 4(1)(a) to (c): grounds concerning the request as a whole. -/
def Ground.requestLevel : Ground → Bool
  | .g1a_notHeld | .g1b_manifestlyUnreasonable | .g1c_tooGeneral => true
  | _ => false

/-- Art. 4(4): grounds whose information can be separated out (4(1)(d), (e) and 4(2)). -/
def Ground.separable (g : Ground) : Bool := !g.requestLevel

/-- Art. 4(2) last subparagraph: grounds that cannot be invoked for emissions information. -/
def Ground.emissionsOverridden : Ground → Bool
  | .g2a_proceedings | .g2d_commercial | .g2f_personalData | .g2g_voluntarySupplier
  | .g2h_environment => true
  | _ => false

/-- Art. 4(2) second subparagraph: grounds subject to the public-interest weighing (all except
    Art. 4(1)(a), see the assumptions). -/
def Ground.weighed : Ground → Bool
  | .g1a_notHeld => false
  | _ => true

/-- Arts. 4(1) and 4(2): a ground invoked by the authority. -/
structure Claim where
  ground : Ground
  /-- The facts of the ground are made out (e.g. disclosure would adversely affect the interest). -/
  established : Bool
  /-- Weight of the interest served by the refusal. -/
  interestInRefusal : Nat := 0
  /-- Weight of the public interest served by disclosure. -/
  publicInterestInDisclosure : Nat := 0
  deriving Repr

/-- Art. 4(1) and (2): a claim justifies refusal: the Member State provides for the ground, its
    facts are made out, the emissions rule does not exclude it and the weighing favours refusal. -/
def claimSucceeds (ms : Transposition) (onEmissions : Bool) (c : Claim) : Bool :=
  ms.grounds.contains c.ground && c.established &&
    !(onEmissions && c.ground.emissionsOverridden) &&
    (!c.ground.weighed || decide (c.publicInterestInDisclosure < c.interestInRefusal))

/-- Art. 4(2) last subparagraph: emissions information cannot be refused under Art. 4(2)(a),
    (d), (f), (g) and (h). -/
theorem emissions_override (ms : Transposition) (c : Claim)
    (h : c.ground.emissionsOverridden = true) : claimSucceeds ms true c = false := by
  simp [claimSucceeds, h]

/-- Art. 4(2) last subparagraph, counterexample: Art. 4(2)(b) (public security) still applies to
    emissions information. -/
theorem emissions_security_still_applies :
    claimSucceeds {} true ⟨.g2b_securityDefence, true, 10, 1⟩ = true := by decide

/-- Art. 4(2) second subparagraph: when the public interest in disclosure is at least as weighty,
    the refusal fails. -/
theorem weighing_disclosure_prevails (ms : Transposition) (e : Bool) (c : Claim)
    (hw : c.ground.weighed = true) (h : c.interestInRefusal ≤ c.publicInterestInDisclosure) :
    claimSucceeds ms e c = false := by
  unfold claimSucceeds
  rw [hw, decide_eq_false (by omega : ¬ c.publicInterestInDisclosure < c.interestInRefusal)]
  simp

/-- Art. 4(1) and (2): a ground not provided for by the Member State cannot be invoked. -/
theorem not_transposed (ms : Transposition) (e : Bool) (c : Claim)
    (h : ms.grounds.contains c.ground = false) : claimSucceeds ms e c = false := by
  unfold claimSucceeds
  rw [h]
  simp

/-- Art. 4(4): a separable part of the requested information with the claims against it. -/
structure Item where
  info : Information
  claims : List Claim := []
  deriving Repr

/-- Art. 4(4): the part is withheld under Art. 4(1)(d), (e) or 4(2). -/
def Item.withheld (ms : Transposition) (it : Item) : Bool :=
  it.claims.any (fun c => c.ground.separable && claimSucceeds ms it.info.onEmissions c)

/-- Art. 4(1), (2) and (4): a request with its parts. -/
structure Request where
  items : List Item
  /-- Art. 4(1)(a) to (c): claims against the request as a whole. -/
  requestClaims : List Claim := []
  /-- Art. 4(4): the withheld information can be separated out from the rest. -/
  separable : Bool := true
  deriving Repr

/-- Art. 4(1)(a) to (c): the whole request is refused on a request-level ground. -/
def requestRefused (ms : Transposition) (r : Request) : Bool :=
  r.requestClaims.any (fun c => c.ground.requestLevel && claimSucceeds ms false c)

/-- Art. 4(4): some part is withheld. -/
def anyWithheld (ms : Transposition) (r : Request) : Bool :=
  r.items.any (fun it => it.withheld ms)

/-- Art. 4(4): the parts not withheld. -/
def kept (ms : Transposition) (r : Request) : List Item :=
  r.items.filter (fun it => !it.withheld ms)

/-- Art. 4(1), (2) and (4): the information disclosed, given whether separation is possible:
    nothing if a request-level ground applies or a part is withheld and cannot be separated,
    otherwise every part not withheld. -/
def disclosedWith (ms : Transposition) (r : Request) (separable : Bool) : List Item :=
  if requestRefused ms r || (!separable && anyWithheld ms r) then [] else kept ms r

/-- Art. 4(4): the information disclosed for the request. -/
def disclosed (ms : Transposition) (r : Request) : List Item := disclosedWith ms r r.separable

/-- Art. 4(4): partial access never gives less than a full refusal: whatever is disclosed when
    separation is impossible is also disclosed when it is possible. -/
theorem partial_access_ge_full_refusal (ms : Transposition) (r : Request) (it : Item)
    (h : it ∈ disclosedWith ms r false) : it ∈ disclosedWith ms r true := by
  revert h
  simp only [disclosedWith]
  cases requestRefused ms r <;> cases anyWithheld ms r <;> simp

/-- Art. 4(4): the same, counting the parts disclosed. -/
theorem partial_access_length (ms : Transposition) (r : Request) :
    (disclosedWith ms r false).length ≤ (disclosedWith ms r true).length := by
  simp only [disclosedWith]
  cases requestRefused ms r <;> cases anyWithheld ms r <;> simp

/-- Art. 4(4): no disclosed part is covered by a successful separable ground. -/
theorem disclosed_not_withheld (ms : Transposition) (r : Request) (s : Bool) (it : Item)
    (h : it ∈ disclosedWith ms r s) : it.withheld ms = false := by
  unfold disclosedWith at h
  split at h
  · simp at h
  · simp only [kept, List.mem_filter, Bool.not_eq_true'] at h
    exact h.2

/-- Art. 4(2) last subparagraph and 4(4): a part on emissions against which only the overridden
    grounds are invoked is never withheld. -/
theorem emissions_item_not_withheld (ms : Transposition) (it : Item)
    (he : it.info.onEmissions = true)
    (hall : ∀ c ∈ it.claims, c.ground.emissionsOverridden = true) : it.withheld ms = false := by
  unfold Item.withheld
  rw [List.any_eq_false]
  intro c hc
  rw [he, emissions_override ms c (hall c hc)]
  simp

/-- Art. 3(1) and 4: without any claim, all requested parts are disclosed (non-vacuity). -/
theorem no_claims_full_disclosure (ms : Transposition) (r : Request) (s : Bool)
    (h1 : r.requestClaims = []) (h2 : ∀ it ∈ r.items, it.claims = []) :
    disclosedWith ms r s = r.items := by
  have hk : kept ms r = r.items := by
    unfold kept
    rw [List.filter_eq_self]
    intro it hit
    simp [Item.withheld, h2 it hit]
  have ha : anyWithheld ms r = false := by
    unfold anyWithheld
    rw [List.any_eq_false]
    intro it hit
    simp [Item.withheld, h2 it hit]
  simp [disclosedWith, requestRefused, h1, ha, hk]

/-- Art. 4(1)(a) second sentence: duty of an authority that does not hold the information but
    knows who does: transfer the request and inform the applicant, or redirect the applicant. -/
def notHeldDutyMet (awareOfHolder transferredAndInformed redirected : Bool) : Bool :=
  !awareOfHolder || transferredAndInformed || redirected

/-- Art. 4(5): the notification of a refusal. -/
structure RefusalNotice where
  /-- The request was made in writing. -/
  requestInWriting : Bool
  /-- The applicant asked for a written answer. -/
  applicantAskedWriting : Bool := false
  /-- The refusal was notified in writing or electronically. -/
  writtenOrElectronic : Bool
  /-- Day of notification. -/
  notifiedOn : Date
  /-- The reasons for the refusal are stated. -/
  reasonsStated : Bool
  /-- Information on the Art. 6 review procedure is included. -/
  reviewInfo : Bool
  /-- Art. 4(1) second subparagraph: name of the preparing authority and estimated time. -/
  unfinishedDetails : Bool := false
  deriving Repr

/-- Art. 4(5) and 4(1) second subparagraph: the refusal notice complies, for the grounds used. -/
def RefusalNotice.compliant (hol : List Date) (receipt : Date) (e : Option Extension)
    (grounds : List Ground) (n : RefusalNotice) : Bool :=
  (!(n.requestInWriting || n.applicantAskedWriting) || n.writtenOrElectronic) &&
    decide (n.notifiedOn.toDays ≤ deadline hol receipt e) && n.reasonsStated && n.reviewInfo &&
    (!grounds.contains .g1d_unfinished || n.unfinishedDetails)

/-- Art. 4(5): a refusal notified after the deadline is never compliant. -/
theorem late_refusal_noncompliant (hol : List Date) (r : Date) (e : Option Extension)
    (gs : List Ground) (n : RefusalNotice) (h : deadline hol r e < n.notifiedOn.toDays) :
    n.compliant hol r e gs = false := by
  have : decide (n.notifiedOn.toDays ≤ deadline hol r e) = false := decide_eq_false (by omega)
  simp only [RefusalNotice.compliant, this]
  simp

/-! ## Art. 5: charges -/

/-- Art. 5: the service for which a charge may be made. -/
inductive Service where
  /-- Art. 5(1): access to public registers or lists under Art. 3(5). -/
  | registerAccess
  /-- Art. 5(1): examination in situ. -/
  | inSituExamination
  /-- Art. 5(2): supplying information. -/
  | supply
  deriving DecidableEq, Repr

/-- Art. 5(2), C-71/14, paras. 35 to 41: factors used to calculate the fee for an
    individual request. Overheads are classified by the work to which they are attributable. -/
inductive CostFactor where
  | postageOrCopying | answeringRequest | overheadForAnsweringRequest | otherSupplyCost
  | maintainingDatabase | overheadForMaintainingDatabase | otherNonSupplyCost
  deriving DecidableEq, Repr

/-- Art. 5(2), C-71/14, paras. 36 to 41: only costs of supplying the requested information
    are eligible. Searching for it and preparing the requested format count as answering. -/
def CostFactor.recoverable : CostFactor → Bool
  | .postageOrCopying | .answeringRequest | .overheadForAnsweringRequest | .otherSupplyCost => true
  | .maintainingDatabase | .overheadForMaintainingDatabase | .otherNonSupplyCost => false

/-- Recital 18: facts about an authority supplying information on a commercial basis.
    Whether this particular amount is a market-based charge is a factual input. -/
structure CommercialSupply where
  /-- Commercial provision is necessary for the continued collection and publication of the information. -/
  necessaryForContinuedCollectionAndPublication : Bool
  chargeIsMarketBased : Bool
  deriving Repr

/-- Art. 5: a charge, in cents. -/
structure Charge where
  service : Service
  amountCents : Nat
  /-- Art. 5(2), C-71/14, paras. 42 to 44: adjudicated reasonable ceiling taking both
      the applicant's means and objective reasonableness in the public interest into account. -/
  reasonableCapCents : Nat
  /-- Art. 5(3): the authority published its schedule of fees. -/
  schedulePublished : Bool
  /-- Art. 5(2): cost factors included in the calculation. An aggregate figure given
      without itemisation assumes its underlying costs all relate to supplying information. -/
  costFactors : List CostFactor := []
  /-- Art. 5(3): the published schedule is also made available to applicants. -/
  scheduleAvailable : Bool := true
  /-- Art. 5(3): the authority also publishes and makes available the circumstances
      under which charges may be levied or waived. -/
  levyAndWaiverConditionsDisclosed : Bool := true
  /-- Recital 18: eligible actual costs for the material supplied, or the substantiated cost
      basis of the standard tariff for this type of supply. `none` means unknown. -/
  eligibleSupplyCostsCents : Option Nat := none
  /-- Recital 18: `some` only when the authority supplies this information commercially. -/
  commercialSupply : Option CommercialSupply := none
  deriving Repr

/-- Art. 5 and recital 18: assess this transaction. A positive charge ordinarily cannot
    exceed the eligible supply costs. A substantiated market-based price for necessary
    commercial provision can exceed that benchmark. The amount must satisfy Art. 5(2) and
    the authority must comply with Art. 5(3) on either basis. The reasonableness input must
    reflect recital 18 in the commercial case. If the ordinary cost basis is unknown and
    no other condition settles the result, return `none`. -/
def Charge.assessment? (c : Charge) : Option Bool :=
  match c.service with
  | .registerAccess | .inSituExamination => some (c.amountCents == 0)
  | .supply =>
    if c.amountCents == 0 then some true
    else if decide (c.amountCents ≤ c.reasonableCapCents) && c.costFactors.all CostFactor.recoverable &&
        c.schedulePublished && c.scheduleAvailable && c.levyAndWaiverConditionsDisclosed then
      if c.commercialSupply.any (fun s => s.necessaryForContinuedCollectionAndPublication &&
          s.chargeIsMarketBased) then some true
      else c.eligibleSupplyCostsCents.map (fun costs => decide (c.amountCents ≤ costs))
    else some false

/-- True if the supplied facts establish compliance. Use `assessment?` to distinguish a
    breach (`some false`) from insufficient cost information (`none`). -/
def Charge.lawful (c : Charge) : Bool := c.assessment? == some true

/-- Art. 5(2) and recital 18: an ordinary supply fee above its eligible cost basis fails
    even if the authority's other fee conditions are satisfied. -/
theorem ordinary_fee_above_cost (c : Charge) (hs : c.service = .supply)
    (hc : c.commercialSupply = none) (costs : Nat) (basis : c.eligibleSupplyCostsCents = some costs)
    (over : costs < c.amountCents) : c.assessment? = some false := by
  have positive : 0 < c.amountCents := by omega
  simp [Charge.assessment?, hs, Nat.ne_of_gt positive, hc, basis, Nat.not_le.mpr over]

/-- Art. 5(2), C-71/14, paras. 29, 37 and 41: an ineligible factor invalidates a
    positive supply fee regardless of the total or the circumstances of publication. -/
theorem non_supply_cost_invalidates (c : Charge) (hs : c.service = .supply)
    (hp : 0 < c.amountCents) (f : CostFactor) (included : f ∈ c.costFactors)
    (bad : f.recoverable = false) : c.lawful = false := by
  have hall : c.costFactors.all CostFactor.recoverable = false := by
    cases h : c.costFactors.all CostFactor.recoverable with
    | false => rfl
    | true =>
      have good := List.all_eq_true.mp h f included
      simp [bad] at good
  simp [Charge.lawful, Charge.assessment?, hs, Nat.ne_of_gt hp, hall]

/-- Art. 5(1): any charge for in situ examination or register access is unlawful. -/
theorem free_services (c : Charge) (hs : c.service ≠ .supply) (h : 0 < c.amountCents) :
    c.lawful = false := by
  cases hc : c.service with
  | supply => exact absurd hc hs
  | registerAccess | inSituExamination => simp [Charge.lawful, Charge.assessment?, hc, Nat.ne_of_gt h]

/-- Art. 5(2): a charge above the reasonable amount is unlawful. -/
theorem charge_above_cap (c : Charge) (h : c.reasonableCapCents < c.amountCents) :
    c.lawful = false := by
  have positive : 0 < c.amountCents := by omega
  cases hs : c.service <;>
    simp [Charge.lawful, Charge.assessment?, hs, Nat.ne_of_gt positive, Nat.not_le.mpr h]

/-! ## Art. 6: access to justice -/

/-- Art. 6(1): the grievances giving access to review. -/
inductive Grievance where
  /-- Request ignored. -/
  | ignored
  /-- Request wrongfully refused in full. -/
  | wrongfullyRefused
  /-- Request wrongfully refused in part. -/
  | partlyWrongfullyRefused
  /-- Request inadequately answered. -/
  | inadequatelyAnswered
  /-- Request otherwise not dealt with under Arts. 3 to 5. -/
  | otherwiseNotDealtWith
  deriving DecidableEq, Repr

/-- Art. 6(1): a request is ignored if no answer came by the Art. 3(2) deadline. -/
def ignored (hol : List Date) (receipt : Date) (e : Option Extension)
    (answeredOn : Option Date) : Bool :=
  match answeredOn with
  | none => true
  | some d => decide (deadline hol receipt e < d.toDays)

/-- Art. 6: the review procedures a Member State provides. -/
structure ReviewSystem where
  /-- Art. 6(1): reconsideration or administrative review by an independent body. -/
  administrativeReview : Bool
  /-- Art. 6(1): expeditious. -/
  expeditious : Bool
  /-- Art. 6(1): free of charge or inexpensive. -/
  freeOrInexpensive : Bool
  /-- Art. 6(2): review by a court or independent and impartial body. -/
  courtReview : Bool
  /-- Art. 6(3): final decisions binding on the authority. -/
  finalDecisionsBinding : Bool
  /-- Art. 6(3): written reasons where access is refused. -/
  writtenReasonsOnRefusal : Bool
  /-- Art. 6(2): third parties incriminated by disclosure have recourse (optional). -/
  thirdPartyRecourse : Bool := false
  deriving Repr

/-- Art. 6(1) to (3): the review system complies (third-party recourse is optional). -/
def ReviewSystem.compliant (s : ReviewSystem) : Bool :=
  s.administrativeReview && s.expeditious && s.freeOrInexpensive && s.courtReview &&
    s.finalDecisionsBinding && s.writtenReasonsOnRefusal

/-- Art. 6(2): third-party recourse is optional: compliance does not depend on it. -/
theorem thirdParty_optional (s : ReviewSystem) (b : Bool) :
    ({ s with thirdPartyRecourse := b }).compliant = s.compliant := rfl

/-! ## Art. 7: dissemination -/

/-- Art. 7(2)(a) to (g): the minimum information to disseminate. -/
inductive MinimumItem where
  /-- Art. 7(2)(a): texts of treaties and legislation on the environment. -/
  | a_texts
  /-- Art. 7(2)(b): policies, plans and programmes. -/
  | b_policies
  /-- Art. 7(2)(c): progress reports. -/
  | c_progressReports
  /-- Art. 7(2)(d): state of the environment reports. -/
  | d_stateReports
  /-- Art. 7(2)(e): monitoring data. -/
  | e_monitoringData
  /-- Art. 7(2)(f): authorisations with significant impact and environmental agreements. -/
  | f_authorisations
  /-- Art. 7(2)(g): environmental impact studies and risk assessments. -/
  | g_impactStudies
  deriving DecidableEq, Repr

/-- Art. 7(2): the full minimum list. -/
def minimumItems : List MinimumItem :=
  [.a_texts, .b_policies, .c_progressReports, .d_stateReports, .e_monitoringData,
   .f_authorisations, .g_impactStudies]

/-- Art. 7(2) and 7(6): the minimum is covered when each item is disseminated, directly or by a
    link to an Internet site. -/
def coversMinimum (disseminated : List MinimumItem) : Bool :=
  minimumItems.all (fun m => disseminated.contains m)

/-- Art. 12: entry into force on the day of publication in the Official Journal. -/
def entryIntoForce : Date := ⟨2003, 2, 14⟩

/-- Art. 7(1) second subparagraph: electronic dissemination is required for information
    collected on or after entry into force, or already available electronically. -/
def electronicRequired (collectedOn : Date) (alreadyElectronic : Bool) : Bool :=
  decide (entryIntoForce ≤ collectedOn) || alreadyElectronic

/-- Art. 7(3): the latest date for the next state of the environment report (four years). -/
def nextReportDue (last : Date) : Date := last.addMonths 48

/-- Art. 7(3): successive reports are published at intervals not exceeding four years. -/
def reportIntervalsOk : List Date → Bool
  | a :: b :: rest => decide (b ≤ nextReportDue a) && reportIntervalsOk (b :: rest)
  | _ => true

/-- Art. 7(4): on an imminent threat the information is disseminated immediately: the
    dissemination day must be the day the threat arises (day granularity). -/
def threatDisseminationOk (threatOn disseminatedOn : Date) : Bool :=
  decide (disseminatedOn.toDays ≤ threatOn.toDays)

/-- Art. 7(5): the Art. 4(1) and (2) exceptions apply to dissemination duties. -/
def mustDisseminate (ms : Transposition) (it : Item) : Bool := !it.withheld ms

/-! ## Art. 8: quality -/

/-- Art. 8(2): a reply on measurement procedures is due on request for information under
    Art. 2(1)(b). -/
def measurementReplyDue (i : Information) (requested : Bool) : Bool :=
  requested && i.categories.contains .b_factors

/-! ## Arts. 9 to 13: final provisions -/

/-- Art. 9(1) third subparagraph: Commission guidance document. -/
def commissionGuidanceBy : Date := ⟨2004, 2, 14⟩

/-- Art. 9(1) first subparagraph: Member States report on experience. -/
def memberStateReportBy : Date := ⟨2009, 2, 14⟩

/-- Art. 9(1) second subparagraph: report communicated to the Commission. -/
def communicationBy : Date := ⟨2009, 8, 14⟩

/-- Art. 9(1): the communication deadline is six months after the reporting deadline. -/
theorem communication_six_months : memberStateReportBy.addMonths 6 = communicationBy := by decide

/-- Art. 10: transposition deadline. -/
def transpositionDeadline : Date := ⟨2005, 2, 14⟩

/-- Art. 11: Directive 90/313/EEC repealed with effect from this date. -/
def repealOf90_313 : Date := ⟨2005, 2, 14⟩

/-- Art. 11: the directive governing access on a given date. -/
inductive Regime where
  /-- Directive 90/313/EEC. -/
  | dir90_313
  /-- Directive 2003/4/EC. -/
  | dir2003_4
  deriving DecidableEq, Repr

/-- Art. 11: Directive 90/313/EEC governs until its repeal, this Directive afterwards. -/
def regimeOn (d : Date) : Regime :=
  if d < repealOf90_313 then .dir90_313 else .dir2003_4

/-- Arts. 10 and 11: the repeal coincides with the transposition deadline, so there is no gap. -/
theorem repeal_at_transposition : regimeOn transpositionDeadline = .dir2003_4 := by decide

/-- Arts. 10 and 12: the transposition period runs two years from entry into force. -/
theorem transposition_two_years : entryIntoForce.addMonths 24 = transpositionDeadline := by decide

/-- Art. 13: the addressees of the Directive. -/
def addressees : String := "the Member States"

/-! ## Objectives, access to justice and quality of information (Arts. 1, 6 and 8) -/

/-- Art. 1: the two objectives of the Directive. -/
inductive Objective where
  /-- Art. 1(a): guarantee the right of access to environmental information held by or for
      public authorities and set its basic terms, conditions and practical arrangements. -/
  | accessRight
  /-- Art. 1(b): progressive, systematic dissemination to the public, promoting electronic
      means where available. -/
  | dissemination
  deriving DecidableEq, Repr

/-- Art. 1: the objective each part of the Directive serves (Arts. 3 to 6 access, Art. 7
    dissemination). -/
def articleObjective (art : Nat) : Option Objective :=
  if 3 ≤ art && art ≤ 6 then some .accessRight else if art == 7 then some .dissemination else none

/-- Art. 6(1): the first-tier procedure: reconsideration by the authority or another, or
    administrative review by an independent and impartial body established by law; expeditious
    and free of charge or inexpensive. -/
structure FirstTier where
  reconsiderationOrIndependentReview : Bool
  expeditious : Bool
  freeOrInexpensive : Bool
  deriving DecidableEq, Repr

def FirstTier.compliant (p : FirstTier) : Bool :=
  p.reconsiderationOrIndependentReview && p.expeditious && p.freeOrInexpensive

/-- Art. 6(2) and (3): the second tier, a court or independent and impartial body established by
    law, whose final decisions bind the authority, with written reasons at least for refusals. -/
structure SecondTier where
  courtOrIndependentBody : Bool
  decisionsMayBecomeFinal : Bool
  finalDecisionsBinding : Bool
  writtenReasonsForRefusals : Bool
  deriving DecidableEq, Repr

def SecondTier.compliant (p : SecondTier) : Bool :=
  p.courtOrIndependentBody && p.decisionsMayBecomeFinal && p.finalDecisionsBinding &&
    p.writtenReasonsForRefusals

/-- Art. 6(1) and (2): an applicant with any grievance has both tiers; Art. 6(2) second
    sentence: recourse for incriminated third parties is optional. -/
def accessToJusticeCompliant (first : FirstTier) (second : SecondTier) : Bool :=
  first.compliant && second.compliant

/-- Art. 8(1): information compiled by or for the Member State is up to date, accurate and
    comparable, as far as within its power. -/
def qualityMet (upToDate accurate comparable withinPower : Bool) : Bool :=
  !withinPower || (upToDate && accurate && comparable)

/-- Art. 8(2): on request, for information on factors under Art. 2(1)(b), the authority reports
    where information on the measurement procedures (methods of analysis, sampling, pre-treatment)
    can be found, or refers to the standardised procedure used. -/
def measurementReplyCompliant (aboutArt2_1bFactor placeReported standardReferred : Bool) : Bool :=
  !aboutArt2_1bFactor || placeReported || standardReferred

/-- Art. 6: a free but slow first-tier procedure fails. -/
theorem slow_review_fails (p : FirstTier) (h : p.expeditious = false) : p.compliant = false := by
  simp [FirstTier.compliant, h]

end EuLaw.Environment.EnvironmentalInformation
