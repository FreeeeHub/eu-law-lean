import EuLawLean.Institutions.OfficialJournal
import EuLawLean.InternalMarket.Standardisation
import EuLawLean.Procurement.Concessions
import EuLawLean.Procurement.DefenceProcurement
import EuLawLean.Procurement.Utilities
import EuLawLean.Time.Reg1182_71

/-!
# Directive 2014/55/EU on electronic invoicing in public procurement

ELI https://eur-lex.europa.eu/eli/dir/2014/55/oj (OJ L 133, 6 May 2014, p. 1).
Checked on 12 December 2026 against the English OJ text (32014L0055, the article cache)
and the French consolidation 02014L0055-20140526, incorporating the corrections to Art. 7
(2014, any listed syntax) and Art. 6(e) (2022, payee). Neither changes the English text.
No further amendment identified.
https://eur-lex.europa.eu/legal-content/FR/TXT/?uri=CELEX:02014L0055-20140526

The reference and list are those published under Art. 3(2) by Implementing Decision
(EU) 2017/1870, Arts. 1 and 2 and Annex, OJ L 266, 17 October 2017, p. 19.
https://eur-lex.europa.eu/eli/dec_impl/2017/1870/oj
A CEN revision (EN 16931-1:2026) does not by itself replace an OJ reference or restart
Art. 11(2). Supply the semantic assessment under the applicable published reference,
including any applicable transition. No XML parser, national usage profile or prediction
of future syntax lists is built in.

The result concerns the minimum that Member States must secure for recipients (Arts. 7
and 14). A negative result leaves domestic obligations and voluntary acceptance open.
There is no inference about the duty to send electronically, the accuracy of the claim,
payment, or VAT treatment (Art. 9, recitals 34, 35, 37 and 40). Dates are valid civil dates.
-/

namespace EuLaw.Procurement.ElectronicInvoicing

open EuLaw.Time

/-! ## Contract and invoice origin -/

/-- Art. 1, second paragraph. Each of the first two findings concerns procurement AND
    performance under the Member State's law. The last is the State's determination
    about protecting the essential interests concerned. -/
structure Security where
  declaredSecret : Bool := false
  specialMeasuresRequired : Bool := false
  noLessIntrusiveMeans : Bool := false
  deriving Repr

/-- Art. 1, second paragraph. Secrecy and special measures are alternatives.
    The necessity finding is required on either branch. -/
def Security.exception (s : Security) : Bool :=
  (s.declaredSecret || s.specialMeasuresRequired) && s.noLessIntrusiveMeans

/-- Art. 1 and recitals 14 to 16. The four named routes denote contracts already within
    the corresponding directive after its own exclusions. Resolve mixed awards upstream.
    A concession needs a payment for which the awardee must invoice the awarder. -/
inductive Award where
  | outside
  | defence (security : Security)                    -- 2009/81/EC
  | concession (invoicedPayment : Bool)              -- 2014/23/EU
  | publicContract                                  -- 2014/24/EU
  | utility                                         -- 2014/25/EU
  deriving Repr

/-- Art. 1, both paragraphs. Only an otherwise covered 2009/81 contract attracts
    the additional security test. Recital 16 leaves the other directives' exclusions intact. -/
def Award.covered : Award → Bool
  | .outside => false
  | .defence s => !s.exception
  | .concession payment => payment
  | .publicContract | .utility => true

/-- Art. 1, first paragraph, and Directive 2014/24/EU, Arts. 4, 5 and 12.
    For an ordinary single contract, pass its estimated value net of VAT in euros and
    the applicable threshold table. Other scope conditions are assumed satisfied.
    Exclusions include in-house awards and Art. 15(3) of that directive. -/
def publicAward (t : Thresholds) (p : Procurement) (value : Nat) (excluded : Bool) : Award :=
  if t.covered p value && !excluded then .publicContract else .outside

/-- Art. 1, first paragraph, and Directive 2014/25/EU, Arts. 1, 4, 15 and 18 to 34.
    Use the utilities table for the relevant period. A different regime, if applicable,
    must be assessed separately. -/
def utilityAward (t : Thresholds) (e : Utilities.Entity) (c : Utilities.Contract) : Award :=
  if Utilities.appliesTo t e c then .utility else .outside

/-- Art. 1 and recital 15. For a timely award to which no further exception applies,
    use the risk classification, awarder, valuation at award and exclusions of Directive
    2014/23/EU (Arts. 1, 5, 8, 10 to 14, 16 and 17). Values and threshold in euros. -/
def concessionAward (a : Concessions.Arrangement) (f : Concessions.Facts)
    (forAnnexII : Bool) (threshold estimate atAward : Nat) (invoicedPayment : Bool) : Award :=
  if Concessions.classify a == .concession f.kind &&
      Concessions.awardGoverned f.awarder forAnnexII &&
      Concessions.covered threshold estimate atAward && !Concessions.excluded f
  then .concession invoicedPayment else .outside

/-- Art. 1, first paragraph. Apply Directive 2009/81/EC (Arts. 2, 8 and 11 to 13)
    in the selected version before testing the separate second paragraph of Art. 1. -/
def defenceAward (v : DefenceProcurement.Version) (c : DefenceProcurement.Contract)
    (s : Security) : Award :=
  if DefenceProcurement.applies v c then .defence s else .outside

/-- Art. 1, second paragraph. Even a secret contract in the 2009/81 regime stays
    within the invoicing rule in the absence of the State's necessity finding. -/
theorem defence_without_finding (s : Security) (h : s.noLessIntrusiveMeans = false) :
    (Award.defence s).covered = true := by
  simp [Award.covered, Security.exception, h]

/-- Art. 1. Exact grounds for losing coverage on the 2009/81 route, separating
    the underlying directive from the narrower invoicing exception. -/
theorem defence_outside_iff (v : DefenceProcurement.Version)
    (c : DefenceProcurement.Contract) (s : Security) :
    (defenceAward v c s).covered = false ↔
      DefenceProcurement.applies v c = false ∨
      ((s.declaredSecret = true ∨ s.specialMeasuresRequired = true) ∧
        s.noLessIntrusiveMeans = true) := by
  cases h : DefenceProcurement.applies v c <;>
    simp [defenceAward, h, Award.covered, Security.exception]
  cases s.declaredSecret <;> simp

/-- Art. 1 and recital 14. A member of the winning group can invoice separately.
    National arrangements for direct subcontractor payment under Art. 71 of 2014/24
    or Art. 88 of 2014/25 do not extend the Directive's own minimum here. -/
inductive Issuer where
  | awardee | winningGroup | groupMember | subcontractor | other
  deriving DecidableEq, Repr

/-- Art. 1, first paragraph, read with recital 14. A transmission intermediary
    under recital 35 does not change who issued the invoice. -/
def Issuer.eligible : Issuer → Bool
  | .awardee | .winningGroup | .groupMember => true
  | .subcontractor | .other => false

/-! ## Presentation, semantics and syntax -/

/-- Art. 2(1) and recital 7. Assess the form presented at the receiving interface,
    including its suitability for structured receipt. The recipient cannot defeat
    the rule by refusing to ingest the file. Actual handling is tested separately. -/
structure Format where
  issuedStructured : Bool
  transmittedStructured : Bool
  receivedStructured : Bool
  automaticallyProcessable : Bool
  deriving Repr

/-- Art. 2(1). A scan alone fails even if it is sent electronically. -/
def Format.electronic (f : Format) : Bool :=
  f.issuedStructured && f.transmittedStructured && f.receivedStructured &&
    f.automaticallyProcessable

/-- Art. 2(2) and Art. 6(a) to (m), in order. Point (e) refers to the payee.
    This list of information groups is non-exhaustive. -/
inductive Element where
  | identifiers | period | seller | buyer | payee | sellerTaxRepresentative
  | contractReference | delivery | paymentInstructions | allowancesOrCharges
  | lines | totals | vatBreakdown
  deriving DecidableEq, Repr

/-- Art. 6(a) to (m). Enumerate the groups for validation. -/
def core : List Element :=
  [.identifiers, .period, .seller, .buyer, .payee, .sellerTaxRepresentative,
   .contractReference, .delivery, .paymentInstructions, .allowancesOrCharges,
   .lines, .totals, .vatBreakdown]

/-- Art. 6(a) to (m). Every enumerated group is actually checked. -/
theorem core_complete (e : Element) : e ∈ core := by cases e <;> decide

/-- Art. 2(4) and (5), Art. 3(2), Art. 7 and Decision 2017/1870, Art. 1 and Annex.
    Two syntaxes, with two message types under UBL. Classify the delivered message,
    including any prior conversion by an intermediary (recital 35). -/
inductive Message where
  | cii16B          -- UN/CEFACT SCRDM Cross Industry Invoice XML, schemas 16B
  | ublInvoice      -- ISO/IEC 19845:2015 (UBL 2.1)
  | ublCreditNote   -- same UBL syntax
  | unlisted
  deriving DecidableEq, Repr

/-- Art. 7 and Decision 2017/1870, Annex, points 1 and 2. Membership alone does
    not establish that the instance actually conforms to the indicated syntax. -/
def Message.listed : Message → Bool
  | .cii16B | .ublInvoice | .ublCreditNote => true
  | .unlisted => false

/-- Art. 7 and recital 35. A receiver must support every listed alternative,
    even though a single invoice uses just one. -/
def supportsList (accepts : Message → Bool) : Bool :=
  accepts .cii16B && accepts .ublInvoice && accepts .ublCreditNote

/-- Art. 7. Supporting only a preferred subset cannot satisfy the universal duty. -/
theorem supportsList_iff (accepts : Message → Bool) :
    supportsList accepts = true ↔ ∀ m : Message, m.listed = true → accepts m = true := by
  constructor
  · intro h m hm
    simp only [supportsList, Bool.and_eq_true] at h
    cases m with
    | cii16B => exact h.1.1
    | ublInvoice => exact h.1.2
    | ublCreditNote => exact h.2
    | unlisted => contradiction
  · intro h
    simp [supportsList, h .cii16B rfl, h .ublInvoice rfl, h .ublCreditNote rfl]

/-- Arts. 1, 2(1) to (5), 6 and 7. Validation results are evidence supplied by the
    caller. A group passes when the standard's applicable rules for it are satisfied,
    including permitted absence (e.g. no tax representative). Other semantic rules
    include cross-field consistency. Syntax validation includes its binding. -/
structure Invoice where
  issuer : Issuer
  fromPerformance : Bool
  format : Format
  groupValid : Element → Bool
  otherSemanticRules : Bool
  message : Message
  syntaxValid : Bool

/-- Art. 1 and Art. 2(1). Distinguish scope from the additional Art. 7 tests. -/
def inScope (a : Award) (i : Invoice) : Bool :=
  a.covered && i.fromPerformance && i.issuer.eligible && i.format.electronic

/-- Art. 2(2) and (3), Art. 3(2), Art. 6 and Art. 7. Assessment against the
    published EN 16931-1 semantic model, distinct from the CEN/TS 16931-2 list. -/
def Invoice.semantic (i : Invoice) : Bool :=
  core.all i.groupValid && i.otherSemanticRules

/-- Art. 7. Require both semantic compliance and a valid representation in one
    of the listed syntaxes. No additional national profile is a condition here. -/
def Invoice.conforms (i : Invoice) : Bool :=
  i.semantic && i.message.listed && i.syntaxValid

/-- Arts. 6 and 7. An error in any applicable group defeats conformity regardless
    of syntax. The converse needs the remaining checks as well. -/
theorem group_required (i : Invoice) (h : i.conforms = true) (e : Element) :
    i.groupValid e = true := by
  simp only [Invoice.conforms, Invoice.semantic, Bool.and_eq_true, List.all_eq_true] at h
  exact h.1.1.1 e (core_complete e)

/-! ## Objections, maintenance and the committee -/

open EuLaw.InternalMarket.Standardisation (Objector ReferenceState Art11Decision)
open EuLaw.Institutions (Ballot)
open EuLaw.Institutions.Comitology (Outcome examinationOutcome)

/-- Art. 4(1). A Member State or Parliament alleging a shortfall against Art. 3(1)
    must give the Commission a detailed explanation. Reuse the objector categories
    of Regulation 1025/2012. Its general procedure does not govern this objection. -/
def formalObjection (who : Objector) (allegesShortfall detailedNotice : Bool) : Bool :=
  who.mayObject && allegesShortfall && detailedNotice

/-- Art. 4(1)(a) and (b). Reuse the six dispositions of Art. 11 of Regulation
    1025/2012 as vocabulary. The Commission's choice among the three applicable
    options is an input. An already restricted reference is still published. -/
def availableDecision (state : ReferenceState) (choice : Art11Decision) : Bool :=
  if state == .notPublished then choice.point == .a else choice.point == .b

/-- Art. 10(1) and (2), Art. 4(4) and Art. 5(4). The committee assists under
    Art. 5 of Regulation 182/2011. Assume an ordinary interoperability measure,
    all States participating and no special bar on adoption without an opinion.
    This is the initial committee stage, before any appeal or amended draft. -/
def examination (votes : Ballot) : Outcome := examinationOutcome {} votes

/-- Art. 4(1) and (4). For an admissible objection, the result of adopting the
    proposed decision, or none if the choice falls outside the available dispositions
    or adoption is barred at this stage. A discretionary adoption is assumed made. -/
def objectionResult (state : ReferenceState) (choice : Art11Decision)
    (votes : Ballot) : Option ReferenceState :=
  match examination votes with
  | .mustAdopt | .mayAdopt =>
    if availableDecision state choice then some choice.resultingState else none
  | _ => none

/-- Art. 4(4) and Art. 10(2). A negative opinion blocks even an initial publication
    decision, as well as a proposed withdrawal, at the committee stage. -/
theorem negative_blocks_both (state : ReferenceState) (choice : Art11Decision)
    (votes : Ballot) (h : EuLaw.Institutions.Comitology.examinationOpinion true votes =
      .negative) : objectionResult state choice votes = none := by
  simp [objectionResult, examination, examinationOutcome, h]

/-- Art. 4(2) and (3). Every decision triggers website information and notice
    to the standardisation organisation. Revision is requested where necessary. -/
def objectionFollowUp (website notice revisionNeeded revisionRequested : Bool) : Bool :=
  website && notice && (!revisionNeeded || revisionRequested)

/-- Art. 5(1)(a) and (b). The Commission may act for technological development
    and continuing interoperability. -/
inductive Revision where
  | standard | syntaxList
  deriving DecidableEq, Repr

/-- Art. 5(2) to (4). The request route follows Art. 3(1) without its original
    deadlines. The alternative direct route uses the Art. 10(2) examination. -/
inductive Route where
  | request (procedureFollowed : Bool)
  | directExamination (votes : Ballot)

/-- Art. 5(2) to (4). A request must follow the special procedure above. Standard
    revisions also remain subject to Art. 4. For direct list changes test whether
    the draft can be adopted at the committee stage. -/
def revisionAllowed (target : Revision) (route : Route) (objectionProcedureApplies : Bool) :
    Bool :=
  match target, route with
  | .standard, .request ok => ok && objectionProcedureApplies
  | .standard, .directExamination _ => false
  | .syntaxList, .request ok => ok
  | .syntaxList, .directExamination votes =>
    examination votes == .mustAdopt || examination votes == .mayAdopt

/-- Art. 5(2) and (4). Only the list can be revised directly by examination
    without making a standardisation request, even with a favourable opinion. -/
theorem direct_only_for_list (target : Revision) (votes : Ballot) (objections : Bool)
    (h : examination votes = .mustAdopt) :
    revisionAllowed target (.directExamination votes) objections = true ↔
      target = .syntaxList := by
  cases target <;> simp [revisionAllowed, h]

/-! ## The publication event and different statutory clocks -/

/-- Art. 13. The twentieth day after the Directive's publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2014, 5, 6⟩ (some .twentiethDay)

/-- Art. 3(2), second subparagraph. Target for the Commission to publish the
    reference and the limited list, distinct from the actual publication event. -/
def publicationTarget : Date := ⟨2017, 5, 27⟩

/-- Art. 3(2), first subparagraph. Publication requires both satisfaction of the
    request and completion of the testing phase in Art. 3(1), fifth subparagraph. -/
def readyToPublish (meetsRequest testingComplete : Bool) : Bool :=
  meetsRequest && testingComplete

/-- Art. 3(2) and Decision 2017/1870, Art. 1. This is the OJ publication date,
    distinct from CEN publication, Commission adoption and the Decision's entry into force. -/
def referencePublication : Date := ⟨2017, 10, 17⟩

/-- Art. 11(1). General deadline for adopting, publishing and applying measures. -/
def generalDeadline : Date := ⟨2018, 11, 27⟩

/-- Art. 11(2), first and third subparagraphs. The Commission fixed this date
    in Art. 2 of Decision 2017/1870. -/
def ordinaryDate : Date := ⟨2019, 4, 18⟩

/-- Art. 11(2), second subparagraph. Take the first day following expiry of the
    30-month period, in line with recital 34 and the Commission's compliance roadmap.
    The period ends on Friday 17 April. No weekend roll of the resulting start date.
    https://ec.europa.eu/digital-building-blocks/sites/spaces/DIGITAL/pages/467108912/eInvoicing+Compliance+Roadmap -/
def latestDate : Date :=
  (Reg1182_71.periodEndDate [] referencePublication (.months 30)).addDays 1

/-- Art. 11(2). Counting from actual publication with no additional holidays
    reproduces the binding 18-month date and the 30-month outside limit. -/
theorem publication_clocks :
    (Reg1182_71.periodEndDate [] referencePublication (.months 18)).addDays 1 = ordinaryDate ∧
    latestDate = ⟨2020, 4, 18⟩ := by decide

/-- Arts. 3(2), 11(1), 11(2) and 13. The missed publication target and the
    general transposition date are both earlier than the ordinary receipt deadline. -/
theorem dates_ordered :
    entryIntoForce = ⟨2014, 5, 26⟩ ∧ entryIntoForce < publicationTarget ∧
    publicationTarget < referencePublication ∧ referencePublication < generalDeadline ∧
    generalDeadline < ordinaryDate ∧ ordinaryDate < latestDate := by decide

/-- Art. 2(6) to (9), Art. 7 and Art. 11(2). Classify the actual recipient under
    the cross-referenced definitions. Give the purchasing-body case priority even
    for a regional purchasing body. For entities the level is a factual input. -/
inductive Recipient where
  | authority (level : AuthorityKind)
  | entity (level : AuthorityKind)
  | centralPurchasingBody
  | other
  deriving DecidableEq, Repr

/-- Art. 7, read with recital 35. A central purchasing body receives in its
    contracting capacity. A private addressee outside these categories is out. -/
def Recipient.covered : Recipient → Bool
  | .other => false
  | _ => true

/-- Art. 11(2), second subparagraph, and recital 38. Read "sub-central" as
    qualifying both authorities and entities, as explicit in the consolidated French
    text. The recital excludes central purchasing bodies from postponement. -/
def Recipient.canDefer : Recipient → Bool
  | .authority .subCentral | .entity .subCentral => true
  | _ => false

/-- Art. 11(2). The optional date is the State's exercise of the postponement
    for this recipient. No election means the ordinary date. An excessive delay
    cannot move the EU limit. Earlier domestic commencement lies outside this test.
    For an uncovered recipient the date is immaterial, see 'required'. -/
def applicationDate (r : Recipient) (postponedTo : Option Date) : Date :=
  match postponedTo with
  | none => ordinaryDate
  | some d =>
    if r.canDefer && decide (ordinaryDate < d) then
      if d ≤ latestDate then d else latestDate
    else ordinaryDate

/-- Art. 11(2) and recital 38. In particular a central purchasing body cannot
    benefit from a blanket national deferral. -/
theorem no_postponement (r : Recipient) (p : Option Date) (h : r.canDefer = false) :
    applicationDate r p = ordinaryDate := by
  cases p <;> simp [applicationDate, h]

/-- Art. 11(2). No election extends the EU backstop beyond 30 months. -/
theorem application_bounds (r : Recipient) (p : Option Date) :
    ordinaryDate ≤ applicationDate r p ∧ applicationDate r p ≤ latestDate := by
  have h : ordinaryDate ≤ latestDate := by decide
  cases p with
  | none => exact ⟨Nat.le_refl _, h⟩
  | some d =>
    simp only [applicationDate, Bool.and_eq_true, decide_eq_true_eq]
    split
    · rename_i hdelay
      split
      · rename_i hend
        exact ⟨Nat.le_of_lt hdelay.2, hend⟩
      · exact ⟨h, Nat.le_refl _⟩
    · exact ⟨Nat.le_refl _, h⟩

/-- Art. 11(1) to (3). Dates on which the implementing measures were adopted,
    published and first applied. Communications of texts are separate obligations. -/
structure Measures where
  adopted : Date
  published : Date
  applied : Date
  deriving Repr

/-- Art. 11(1) and (3). The general measures must also be communicated forthwith,
    and the main national provisions in this field communicated to the Commission. -/
def Measures.generalCompliance (m : Measures) (textSentForthwith mainProvisionsSent : Bool) :
    Bool :=
  decide (m.adopted ≤ generalDeadline ∧ m.published ≤ generalDeadline ∧
    m.applied ≤ generalDeadline) && textSentForthwith && mainProvisionsSent

/-- Art. 11(2). Only application can be postponed. Adoption and publication
    remain due by the date fixed in Decision 2017/1870, Art. 2. -/
def Measures.receiptTimely (m : Measures) (r : Recipient) (p : Option Date) : Bool :=
  decide (m.adopted ≤ ordinaryDate ∧ m.published ≤ ordinaryDate ∧
    m.applied ≤ applicationDate r p)

/-- Art. 11(2). A later application date never cures late publication. -/
theorem late_publication (m : Measures) (h : ordinaryDate < m.published)
    (r : Recipient) (p : Option Date) : m.receiptTimely r p = false := by
  have hn : ¬ m.published ≤ ordinaryDate := Nat.not_le_of_lt h
  simp [Measures.receiptTimely, hn]

/-- Art. 12. The Commission's three-year review clock runs from the maximum
    postponement irrespective of any particular State's choice. Assume no holidays
    other than weekends in the Union calendar for this calculation. -/
def reviewDeadline : Date := Reg1182_71.periodEndDate [] latestDate (.years 3)

/-- Art. 12. A review of internal-market effects and uptake must reach both
    institutions. An impact assessment on further action is conditional. -/
def reviewComplete (reportDate : Date) (market uptake sentToParliament sentToCouncil
    assessmentAppropriate assessmentAttached : Bool) : Bool :=
  decide (reportDate ≤ reviewDeadline) && market && uptake && sentToParliament &&
    sentToCouncil && (!assessmentAppropriate || assessmentAttached)

/-! ## The recipient's duty -/

/-- Art. 7 in conjunction with Arts. 1, 2 and 11(2). The rule applies inclusively
    on the relevant date. Test a presentation to this recipient, with no independent
    contractual ground for refusal (recital 34). -/
def required (a : Award) (i : Invoice) (r : Recipient) (p : Option Date) (onDate : Date) :
    Bool :=
  inScope a i && r.covered && i.conforms && decide (applicationDate r p ≤ onDate)

/-- Art. 7. A failure to process a qualifying invoice is a failure even after
    successful receipt. A failure of this test concerns the receipt duty alone. -/
def breach (a : Award) (i : Invoice) (r : Recipient) (p : Option Date) (onDate : Date)
    (received processed : Bool) : Bool :=
  required a i r p onDate && !(received && processed)

/-- Art. 7. The exact test separates the underlying award, origin, electronic form,
    recipient, semantics, syntax membership, syntax validity and activation date. -/
theorem required_iff (a : Award) (i : Invoice) (r : Recipient) (p : Option Date) (d : Date) :
    required a i r p d = true ↔
      a.covered = true ∧ i.fromPerformance = true ∧ i.issuer.eligible = true ∧
      i.format.electronic = true ∧ r.covered = true ∧ i.semantic = true ∧
      i.message.listed = true ∧ i.syntaxValid = true ∧ applicationDate r p ≤ d := by
  simp only [required, inScope, Invoice.conforms, Bool.and_eq_true, decide_eq_true_eq,
    and_assoc]

/-- Art. 7 and recital 35. Substitution of any other listed message preserves
    the duty if the representation is valid and the semantic assessment unchanged. -/
theorem switch_message (a : Award) (i : Invoice) (r : Recipient) (p : Option Date)
    (d : Date) (h : required a i r p d = true) (m : Message) (hm : m.listed = true) :
    required a { i with message := m } r p d = true := by
  simp only [required, inScope, Invoice.conforms, Invoice.semantic, Bool.and_eq_true] at h ⊢
  exact ⟨⟨h.1.1, ⟨⟨h.1.2.1.1, hm⟩, h.1.2.2⟩⟩, h.2⟩

/-- Art. 7 and Art. 11(2). With the same underlying facts the obligation persists
    on later dates under the same published reference and list. -/
theorem required_mono (a : Award) (i : Invoice) (r : Recipient) (p : Option Date)
    {d d' : Date} (h : required a i r p d = true) (hd : d ≤ d') :
    required a i r p d' = true := by
  simp only [required, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨h.1, Nat.le_trans h.2 hd⟩

/-- Art. 7 and Art. 11(2). From the outside date onwards the State's choice
    disappears from the test, including when it purported to defer for longer. -/
theorem after_maximum (a : Award) (i : Invoice) (r : Recipient) (p : Option Date)
    (d : Date) (hd : latestDate ≤ d) :
    required a i r p d = (inScope a i && r.covered && i.conforms) := by
  have ha : applicationDate r p ≤ d := Nat.le_trans (application_bounds r p).2 hd
  simp [required, ha]

/-- Art. 7. Where the obligation is engaged there is no breach of this duty
    exactly when both steps have been taken. -/
theorem both_steps (a : Award) (i : Invoice) (r : Recipient) (p : Option Date)
    (d : Date) (h : required a i r p d = true) (received processed : Bool) :
    breach a i r p d received processed = false ↔ received = true ∧ processed = true := by
  simp [breach, h]

/-! ## Personal data -/

/-- Art. 8(1) and (2). For data obtained for electronic invoicing, assess the
    purpose restriction alongside independently applicable data law. A contrary
    provision or relevant exemption displaces just this restriction. Read the
    reference to Directive 95/46/EC in light of Art. 94(2) GDPR. -/
def usePermitted (otherDataLawSatisfied contraryProvision exemption invoicingPurpose
    compatiblePurpose : Bool) : Bool :=
  otherDataLawSatisfied &&
    (contraryProvision || exemption || invoicingPurpose || compatiblePurpose)

/-- Art. 8(1) and (3). For publication for transparency and accounting purposes,
    both consistency with that purpose and protection of privacy are required,
    subject to an applicable exemption or restriction. -/
def publicationPermitted (otherDataLawSatisfied exemption consistentWithPurpose
    protectsPrivacy : Bool) : Bool :=
  otherDataLawSatisfied && (exemption || (consistentWithPurpose && protectsPrivacy))

/-- Art. 8(2) and (3). A contrary provision specific to reuse does not by itself
    excuse a failure to protect privacy in transparency publication. -/
theorem publication_requires_privacy (law purpose : Bool) :
    publicationPermitted law false purpose false = false := by
  simp [publicationPermitted]

/-- Art. 14 of 32014L0055: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art14Addressees : List String := ["Member States"]

/-! ## The standardisation request and the remaining definitions (Arts. 2, 3(1) and 9) -/

/-- Art. 3(1), second subparagraph: the seven criteria the European standard on electronic
    invoicing must at least meet. -/
inductive StandardCriterion where
  | technologicallyNeutral
  | compatibleWithInternationalStandards
  /-- Personal data protection, data protection by design, proportionality, data minimisation
      and purpose limitation. -/
  | dataProtection
  | consistentWithVATDirective
  | practicalUserFriendlyFlexibleCostEfficient
  | smeAndSubCentralNeeds
  | suitableBetweenEnterprises
  deriving DecidableEq, Repr

def standardCriteria : List StandardCriterion :=
  [.technologicallyNeutral, .compatibleWithInternationalStandards, .dataProtection,
    .consistentWithVATDirective, .practicalUserFriendlyFlexibleCostEfficient,
    .smeAndSubCentralNeeds, .suitableBetweenEnterprises]

theorem seven_criteria : standardCriteria.length = 7 := rfl

/-- Art. 3(1): the request is complete when it requires every criterion, asks for a limited list
    of compliant syntaxes with syntax bindings and transmission guidelines, follows Art. 10(1) to
    (5) of Regulation 1025/2012, and provides for an end-user test under Commission
    responsibility with a report to Parliament and Council. -/
structure Request where
  criteria : List StandardCriterion
  limitedSyntaxList : Bool
  syntaxBindingsAndGuidelines : Bool
  procedure1025 : Bool
  endUserTest : Bool
  testReport : Bool
  deriving DecidableEq, Repr

def Request.compliant (r : Request) : Bool :=
  standardCriteria.all (· ∈ r.criteria) && r.limitedSyntaxList && r.syntaxBindingsAndGuidelines &&
    r.procedure1025 && r.endUserTest && r.testReport

/-- Art. 3(1): dropping the SME criterion makes the request non-compliant. -/
theorem request_needs_sme :
    (Request.mk (standardCriteria.erase .smeAndSubCentralNeeds) true true true true true).compliant
      = false := by decide

/-- Art. 2(3) to (5): the semantic data model specifies the core elements; a syntax is the
    machine-readable language; syntax bindings say how the model is represented in each syntax.
    A binding links one model to one syntax. -/
structure SyntaxBinding where
  semanticModel : String
  syntaxName : String
  deriving DecidableEq, Repr

/-- Art. 2(10), (11): the kinds of standard, as defined in Art. 2(1)(a) and (b) of Regulation
    1025/2012; the European standard on electronic invoicing is a European standard. -/
inductive StandardKind where
  | international | european
  deriving DecidableEq, Repr

def eInvoicingStandardKind : StandardKind := .european

/-- Art. 9: the Directive is without prejudice to the VAT Directive 2006/112/EC: whether an
    invoice is valid for VAT is decided by that Directive alone, whatever the outcome here. -/
def vatValidity (underVATDirective _receivableHere : Bool) : Bool := underVATDirective

theorem vat_unaffected (v a b : Bool) : vatValidity v a = vatValidity v b := rfl

end EuLaw.Procurement.ElectronicInvoicing
