import EuLawLean.Social.OldSicknessProcedure
import EuLawLean.Social.OldAccidentsAtWork
import EuLawLean.Social.AccidentsProcedure
import EuLawLean.Social.OldPensionProcedure
import EuLawLean.Social.ImplementingFinalProvisions

/-!
# Accidents at work, occupational diseases and death grants under Regulation (EEC) No 574/72

Source: Council Regulation (EEC) No 574/72 of 21 March 1972 laying down the procedure for
implementing Regulation (EEC) No 1408/71, OJ L 74, 27.3.1972, p. 1, ELI
<http://data.europa.eu/eli/reg/1972/574/oj>, CELEX 31972R0574. Version used: the last
consolidated text, `01972R0574-20090302`, retrieved from CELLAR on 13 December 2026. Title IV,
Chapter 4 "Accidents at work and occupational diseases" (Arts. 60 to 77) and Chapter 5 "Death
grants" (Arts. 78 and 79). "The Regulation" is Regulation (EEC) No 1408/71, whose Arts. 52 to 66
these articles implement; they are modelled in `EuLawLean/Social/OldAccidentsAtWork.lean`, reused
here.

## When Regulation 574/72 applies

Art. 96 of Regulation (EC) No 987/2009 repealed it from 1 May 2010 and keeps it for the same
residual cases as Regulation 1408/71; `OldPensionCoordination.governing` says when that is
(`statementValidOn`).

## Versions

The text is mostly the base text `B` (the version consolidated by Regulation (EC) No 118/97).
Two amendments matter here, each read in the amending act on CELLAR:
* Regulation (EC) No 629/2006 (`M14`, OJ L 114 of 27.4.2006, in force on the day following its
  publication, 28 April 2006, its Art. 3) deleted Art. 60(5) and (6), replaced Art. 62 and
  Art. 63(2) and replaced "Articles 20 and 21" by "Article 21" in Art. 66(1), to extend to
  accidents at work the simplification made for sickness by Regulation (EC) No 631/2004 from
  1 June 2004 (recital 1 of Regulation 629/2006). The earlier text was read in the consolidations
  `01972R0574-20031111` (English and French) and `01972R0574-20050209`. Both texts are modelled
  with the cut-off date (`oldTextInForce`): the hospitalisation notice and the prior notice of
  costly benefits (Art. 60(5) and (6)), and the old Art. 62 (presumption for workers in
  international transport, inquiry within three days, benefits for at most 30 days, reply within
  ten days, the statement presented to the institution of stay).
* Regulation (EEC) No 2332/89 (OJ L 224 of 2.8.1989, in force on the day of its publication, its
  Art. 3(1); item 7 of Annex B, the footnote "(7)" of Arts. 67 to 69) replaced the references to
  "Article 57(2) and (3)(a) and (b)" of the Regulation in Arts. 67(3) and 68(2) by "Article 57(2),
  (3) and (4)", and the reference to Art. 57(3)(c) in the introductory sentence of Art. 69 by
  Art. 57(5). Only the later wording is modelled.

## Text quirks

The English text has slips, read as the French text (`01972R0574-20031111`, French expression,
CELLAR):
* Art. 61(3): the report is forwarded "to the competent institution of the place of residence";
  the French text has "transmis par l'institution du lieu de résidence à l'institution
  compétente", as Art. 18(3) says in English.
* Art. 71(2): "In the case covered by Article 60(1) of the Regulation"; the French text has
  "article 60 paragraphe 1 point c)". Only point (c) makes one institution bear a cost paid by
  another, so the reading of the French text is the only one that gives para. 2 an object.
* The heading above Art. 73 says "Implementation of Article 61(1)" and Art. 74 says "For the
  purpose of Article 61(2)"; the French text has Art. 62(1) and 62(2) of the Regulation (several
  schemes, maximum period), which is also what the English body of Art. 73 says.
* The old Art. 62(4), in both languages, has the benefits provided under the presumption
  reimbursed "as provided for in Article 36(1) of the Regulation", the sickness rule; it is
  cited, not modelled (refunds between institutions belong to Title V).

## What is modelled

1. Certified statements and documents (Arts. 60, 62, 63, 70 and 79): who receives them, who
   issues them, what happens when they are missing; they follow those of the sickness chapter
   (Arts. 17, 21, 22, 25 and 16), reused from `OldSicknessProcedure` (`holder_as_sickness`,
   `issuer_as_sickness`, `fallback_as_sickness`), with the stay document presented to the
   institution of stay until 27 April 2006 (`holderOn`). Art. 60(1): pending the documents the
   institution of residence grants sickness benefits in kind if the person is entitled to them.
2. Validity (Art. 60(2) and (3)): until cancellation, one year for a statement of a French
   institution only, the expected season for seasonal workers.
3. Art. 60(5) and (6) until 27 April 2006: the hospitalisation notice within three days and the
   prior notice of costly benefits with the 15 days for an objection, applied by analogy by the
   old Arts. 62(7) and 63(2); the old Art. 62 (international transport workers).
4. Art. 60(8): frontier workers obtain small items only in the State of prescription.
5. Cash benefits (Arts. 61 and 64): the three-day time limits, the documents, the binding findings
   of the institution of residence, the payment; the text is that of Arts. 18 and 24, reused.
6. Art. 65: declaration, medical certificates, inquiry, report and its fees, decisions; Art. 66:
   the character of the benefits in kind while the occupational nature is disputed and after the
   final decision.
7. Art. 67: the chain of institutions for a disease contracted in several Member States, which
   stops at the State designated by Art. 57(1) of the Regulation (`stopsAt_art57`), and the
   refusals notified to the person; Art. 68: the institution informed of an appeal, the advances
   and their settlement; Art. 69: the apportionment of the cost of sclerogenic pneumoconiosis,
   the annual statement and the refund within three months.
8. Art. 70: members of the family residing in another Member State; Art. 71: aggravation of an
   occupational disease, the refunds of Art. 60(1)(c) and (2)(b) of the Regulation; Art. 72:
   earlier or later accidents; Art. 73: workers in mines; Art. 74: the maximum period.
9. Arts. 75 to 77: pension claims (Art. 57 diseases excluded), checks and medical examinations,
   payment of pensions under Arts. 53 to 58.
10. Arts. 78 and 79: claims for death grants and the certified statement of periods for the
    aggregation of Art. 64 of the Regulation.

## Comparison with Regulation (EC) No 987/2009

The successor rules are Arts. 33 to 42 of Regulation 987/2009, in
`EuLawLean/Social/AccidentsProcedure.lean` (Art. 33(1) applies Arts. 24 to 27, modelled in
`EuLawLean/Social/SicknessProcedure.lean`), and Art. 87 (checks), in
`EuLawLean/Social/ImplementingFinalProvisions.lean`. They agree on:
* the binding findings on incapacity unless the competent institution uses its own doctor
  (`binding61_same_as_987`, through `AccidentsProcedure.procedureFor`);
* the information on aggravation and on an incapacity under a legislation that makes no
  distinction according to origin (`art71_1_same`, `art72_info_same`), the report fees
  (`fees_same`), the notices of a dispute (`art66Notices_same`), the institution that receives a
  claim (`received_same`);
* the chain of Art. 67, which ends at the same State as that of Art. 36 of 987/2009, the State of
  Art. 57(1) of the Regulation (`stopsAt_art57`, `routing67_ends_art57`); the institution informed
  of an appeal (same ambiguity, same reading, `informed68_is_art57`); the reimbursement of an
  advance once the appeal succeeds and its deduction (`settle68_vs_987`);
* the institution that carries out checks (`checking76_same`).
They differ:
* validity: one year for a statement of a French institution (Art. 17(2) of 574/72 also names
  German, Italian and Portuguese institutions; Art. 24(2) of 987/2009 none), the season for a
  seasonal worker (`valid60_implies_987`, `valid17_implies_60` and the tests);
* Art. 60(1) gives sickness benefits in kind while the documents are missing; Art. 60(8) has no
  exception for a more favourable rule (`frontier60_within_19`); the prior notice lasted until
  27 April 2006 for accidents, 31 May 2004 for sickness (`notice_lag`), and Art. 60(6) has no
  lump-sum exception (`priorNotice60_eq_17`, tests);
* Art. 65 requires a copy of the declaration for the institution of residence or stay and the
  detailed report at the end of the treatment without request (`art34_within_65`, tests);
* Art. 66(2) reclassifies the benefits without the date limit of Art. 35(2) of 987/2009
  (`character66_eq_987`, tests);
* Art. 67(1) lets the notification go through the institution of the place of residence, and
  Art. 67(3)(b) has each refusal notified to the person; Art. 68(2) states no clause against
  overpayments (the consultation plays that role, `consultation_avoids_overpayment`), no recovery
  from ongoing payments and no time limit for a statement of the advances;
* Arts. 69 and 71(2) to (4) (refunds of the cost of pneumoconiosis and of an aggravation),
  Art. 70, Art. 73 and Art. 74 have no counterpart in Arts. 33 to 42 of 987/2009;
* Art. 72(3), as read here: the requesting institution takes into account an incapacity under a
  legislation that makes no distinction only if it results from an accident at work within the
  meaning of its own legislation; Art. 39(b) of 987/2009 puts the duty to take the degrees into
  account on the institution of the legislation without distinction, whatever their origin
  (`art72_needs_accident`, which states both rules; they concern different institutions);
* Art. 75 excludes pensions for diseases of Art. 57 of the Regulation, Art. 40 of 987/2009 does
  not (`art57_pension_differs`); Art. 78 covers only a claimant residing outside the competent
  State, Art. 42 of 987/2009 every claim (`art78_narrower`).

## Case law

Operative parts read on CELLAR on 13 December 2026. In the interpretation metadata of CELLAR no
judgment interprets Arts. 60 to 79 of 574/72; among the judgments that CELLAR records as citing
one of them with an article reference, only Rindone cites Art. 61; CELLAR records the opinions
of the Advocates General in Deghillage, Villano and Barion and Farrauto as citing Arts. 67(3), 72
and 75(2) (the opinions were not read, the judgments were).
* Case 22/86 Rindone, 12 March 1987 (CELEX 61986CJ0022): the operative part reads Art. 18(1) to
  (5); ground 14 says that "the content of Articles 18 and 61" is the same. Its reading (binding
  findings even when the time limits were not kept) is applied to Art. 61 (`bindingFinding61`).
* Joined Cases 173/78 and 174/78 Villano and Barion, 29 May 1979 (CELEX 61978CJ0173): Art. 61(5)
  of the Regulation does not require later accidents under another legislation to be taken into
  account; they fall under Art. 61(6) (`considered72`).
* Case 28/85 Deghillage, 11 March 1986 (CELEX 61985CJ0028): the Member State that must pay under
  Art. 57(1) of the Regulation recognises a diagnosis made in another Member State. Cited for
  Art. 57(1), which Art. 67 implements; it does not interpret Art. 67.
* Case 66/74 Farrauto, 18 February 1975 (CELEX 61974CJ0066), on Art. 56(2) of Regulation No 4,
  the corresponding provision before Art. 75(2) (same "directly", same copy to the liaison body
  of the State of residence): a decision notified "directly" is notified without an
  intermediary, and despatch by post meets that condition (`Channel75`).

## Assumptions (also stated at each definition)

* Regulation (EEC, Euratom) No 1182/71 governs the periods of 574/72, a Council act, as in
  `OldSicknessProcedure`: three days and ten days run from the day after the event, extended to
  the next working day; three months likewise. The public holidays are inputs.
* The old Art. 62(2) and (3): the three days for the inquiry run from the submission of the
  special statement; the 30 days of benefits from that submission too.
* Arts. 69(d) and 71(2): the three months for the refund run from the receipt of the annual
  statement.
* Art. 65(1): the declaration is due whenever the accident occurs or the disease is first
  diagnosed in another Member State, and a copy goes to the institution of residence or stay;
  Art. 65(4) does not name the sender of the report, read as the institution of residence or stay,
  which pays the fees (as `AccidentsProcedure` reads Art. 34(4) of 987/2009).
* Art. 66(2), third sentence: "the benefits in kind received ... under sickness insurance" are all
  the benefits provided as sickness benefits under para. 1, without a date limit.
* Art. 68(1): the institution informed of an appeal is the last one seized, as
  `AccidentsProcedure` reads Art. 37(1) of 987/2009, whose wording is the same; Art. 68(2): the
  amount of the advances is determined after consultation (an input) and deducted from the total
  of the benefits due; Art. 68 is silent on an advance above that total.
* Art. 72(3), second subparagraph: "Where such is the case, the provisions of paragraph 2 shall
  apply by analogy" makes the requesting institution take into account the degree of an
  incapacity under a legislation that makes no distinction when it results from an accident at
  work within the meaning of its own legislation.
* Art. 78 does not say that the institution of the place of residence forwards the claim; read
  as Art. 75(1) says.

## Not modelled

The forms (E 123 and the others), the Annexes (the institutions of Annex 3 for Art. 73 are an
input), the agreements of Arts. 60(9), 61(9), 62(2) and 63(2), the information duties of
Arts. 60(7), 61(7) and 76(2) beyond their addressees, the method of payment of Art. 61(8), the
refunds between institutions of Title V (the old Art. 62(4)), national rates, conditions and time
limits (inputs), the decision to withhold cash benefits of Art. 61(6), the effect of the stay
document as national evidence (Art. 62(1), second subparagraph), and the wording of the Chapters
before the amendments named above.
-/

namespace EuLaw.Social.OldAccidentsProcedure

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social
open EuLaw.Social.SicknessProcedure (Institution)

/-! ## Dates of the amendments -/

/-- Regulation (EC) No 629/2006 (OJ L 114, 27.4.2006), Art. 3: in force on the day following its
    publication, 28 April 2006. -/
def reg629Date : Date := ⟨2006, 4, 28⟩

/-- Art. 60(5) and (6), the old Art. 62 and the old Art. 63(2) are in force on the date (before
    28 April 2006). -/
def oldTextInForce (d : Date) : Bool := decide (d < reg629Date)

/-! ## Certified statements and documents (Arts. 60, 62, 63, 70 and 79) -/

/-- The procedures of the two Chapters that turn on a certified statement or document. -/
inductive Formality where
  /-- Art. 60(1): benefits in kind in the State of residence (Art. 52(a) of the Regulation). -/
  | art60
  /-- Art. 62(1): benefits in kind during a stay (Art. 55(1)(a)(i)). -/
  | art62
  /-- Art. 63(1) and (3): return or transfer of residence (Art. 55(1)(b)(i)) and travel for
      treatment (Art. 55(1)(c)(i)). -/
  | art63
  /-- Art. 70(1): members of the family counted for cash benefits (Art. 58(3)). -/
  | art70
  /-- Art. 79: periods for the aggregation of Art. 64 of the Regulation (death grants). -/
  | art79
  deriving DecidableEq, Repr

/-- The procedure of the sickness chapter whose text each one follows: Arts. 17, 21, 22, 25 and
    16. -/
def Formality.toSickness : Formality → OldSicknessProcedure.Formality
  | .art60 => .art17
  | .art62 => .art21
  | .art63 => .art22
  | .art70 => .art25
  | .art79 => .art16

/-- Arts. 60(1), 62(1), 63(1), 70(1) and 79(1): to whom the statement or document is presented.
    Art. 60(1): the institution of the place of residence; Art. 62(1), since 28 April 2006: the
    care provider; Art. 63(1): the institution of the place of residence; Arts. 70(1) and 79(1):
    the competent institution (for Art. 70 the institution responsible for the award of cash
    benefits). -/
def holder : Formality → OldSicknessProcedure.Holder
  | .art60 | .art63 => .institution .placeOfResidence
  | .art62 => .careProvider
  | .art70 | .art79 => .institution .competent

/-- Who issues it. Arts. 60(1), 62(1) and 63(1): the competent institution. Art. 70(1): the
    sickness insurance institution of the place of residence of the members of the family, or
    another institution designated in that Member State. Art. 79(2): the sickness or old-age
    insurance institution with which the person was last insured. -/
def issuer : Formality → OldSicknessProcedure.Issuer
  | .art60 | .art62 | .art63 => .competent
  | .art70 => .residence
  | .art79 => .lastLegislation

/-- What the text provides when the person does not present it. Art. 60(1): the institution of
    residence obtains the documents from the competent institution; Art. 62(1): the person
    contacts the institution of stay, which requests a certified statement; Art. 79(2): the
    competent institution obtains it. Art. 63(1) only allows the statement to be issued after
    departure for force majeure; Art. 70(1) allows civil status documents instead. -/
def fallback : Formality → OldSicknessProcedure.Fallback
  | .art60 | .art79 => .receiverObtains
  | .art62 => .stayInstitutionRequests
  | .art63 | .art70 => .silent

/-- The statements and documents of Chapter 4 follow those of the sickness chapter: same
    holder... -/
theorem holder_as_sickness (f : Formality) :
    holder f = OldSicknessProcedure.holder f.toSickness := by
  cases f <;> rfl

/-- ... same issuer (Art. 79(2) names the sickness or old-age institution of last insurance where
    Art. 16(2) names the institutions of the last legislation) ... -/
theorem issuer_as_sickness (f : Formality) :
    issuer f = OldSicknessProcedure.issuer f.toSickness := by
  cases f <;> rfl

/-- ... and the same fallback. -/
theorem fallback_as_sickness (f : Formality) :
    fallback f = OldSicknessProcedure.fallback f.toSickness := by
  cases f <;> rfl

/-- Art. 63(1), last sentence: the statement may be issued after departure if, for reasons of force
    majeure, it cannot be drawn up beforehand (as Art. 22(1)). -/
def lateIssueAllowed (f : Formality) (forceMajeure : Bool) : Bool := f == .art63 && forceMajeure

/-- The old Art. 62(6), until 27 April 2006: the statement for a stay was presented to the
    institution of the place of stay, which obtained it from the competent institution if it was
    missing. The other procedures did not change on that date as far as holder and fallback go. -/
def holderOn (d : Date) (f : Formality) : OldSicknessProcedure.Holder :=
  if oldTextInForce d && f == .art62 then .institution .placeOfStay else holder f

/-- The fallback on the date: see `holderOn`. -/
def fallbackOn (d : Date) (f : Formality) : OldSicknessProcedure.Fallback :=
  if oldTextInForce d && f == .art62 then .receiverObtains else fallback f

/-- Between 1 June 2004 and 27 April 2006 the stay document for sickness (Art. 21 since Regulation
    631/2004) went to the care provider, the one for accidents at work (old Art. 62(6)) to the
    institution of stay. -/
theorem stay_document_lag (d : Date) (h1 : OldSicknessProcedure.reg631Date ≤ d)
    (h2 : d < reg629Date) :
    OldSicknessProcedure.holderOn d .art21 = .careProvider ∧
      holderOn d .art62 = .institution .placeOfStay := by
  refine ⟨(OldSicknessProcedure.holderOn_from_2004 d .art21 h1).1, ?_⟩
  simp [holderOn, oldTextInForce, h2]

/-- What the person submits under Art. 60(1). -/
inductive Document60 where
  /-- The certified statement of entitlement issued by the competent institution. -/
  | statement
  /-- The receipt from the competent institution of the notification of the accident or disease,
      if the legislation of the competent State so provides. -/
  | notificationReceipt
  deriving DecidableEq, Repr

/-- Art. 60(1): the documents submitted to the institution of the place of residence. -/
def documents60 (receiptRequired : Bool) : List Document60 :=
  if receiptRequired then [.statement, .notificationReceipt] else [.statement]

/-- Art. 60(1), last sentence: the benefits in kind granted by the institution of the place of
    residence. With the documents: benefits for accidents at work. Without them, pending their
    arrival from the competent institution: benefits under sickness insurance, if the person
    satisfies the conditions for entitlement to them; otherwise none. -/
def interim60 (documentsSubmitted sicknessEntitled : Bool) :
    Option AccidentsProcedure.Character :=
  if documentsSubmitted then some .accident
  else if sicknessEntitled then some .sickness else none

/-- Art. 60(1): a person entitled to sickness benefits is never left without benefits in kind
    while the documents are obtained. -/
theorem interim60_sickness (b : Bool) : (interim60 b true).isSome = true := by
  cases b <;> rfl

/-- Art. 60(4): the supporting documents submitted upon each application follow the legislation of
    the Member State of residence. -/
def supportingDocumentsLaw (residence : MemberState) : MemberState := residence

/-! ## Validity of the statement (Art. 60(2) and (3)) -/

/-- Art. 60(2), second sentence: a statement issued by a French institution is valid only for one
    year following its issue and must be renewed every year. Art. 17(2) (sickness) also names
    German, Italian and Portuguese institutions. -/
def annualRenewal60 (s : MemberState) : Bool := s == .FR

/-- Art. 60(2) and (3): the statement is valid from its issue until the institution of residence
    is notified of its cancellation; for a seasonal worker for the expected duration of the
    seasonal work (as `OldSicknessProcedure` reads Art. 17(3), para. 3 also governs a French
    statement); otherwise, if issued by a French institution, for one year (`yearEnd`, without
    Art. 3(4) of Regulation 1182/71). -/
def statementValid60 (s : OldSicknessProcedure.Statement) (d : Date) : Bool :=
  decide (s.issued ≤ d) && OldSicknessProcedure.notCancelled s d &&
    match s.seasonEnd with
    | some e => decide (d ≤ e)
    | none => !annualRenewal60 s.issuer || decide (d.toDays ≤ OldSicknessProcedure.yearEnd s.issued)

/-- Every statement valid under Art. 60(2) and (3) is valid as a document under Art. 24(2) of
    Regulation 987/2009, applied by its Art. 33(1). -/
theorem valid60_implies_987 (s : OldSicknessProcedure.Statement) (d : Date)
    (h : statementValid60 s d = true) :
    SicknessProcedure.documentValid s.to987 d = true ∧
      AccidentsProcedure.procedureFor .art17 = some .art24 := by
  refine ⟨?_, rfl⟩
  unfold statementValid60 OldSicknessProcedure.notCancelled at h
  unfold SicknessProcedure.documentValid OldSicknessProcedure.Statement.to987
  cases hc : s.cancellationNotified <;> simp_all

/-- A statement valid under Art. 17(2) and (3) (sickness) is valid under Art. 60(2) and (3): the
    accident statement lapses after one year in fewer Member States. -/
theorem valid17_implies_60 (s : OldSicknessProcedure.Statement) (d : Date)
    (h : OldSicknessProcedure.statementValid s d = true) : statementValid60 s d = true := by
  unfold OldSicknessProcedure.statementValid at h
  unfold statementValid60
  cases he : s.seasonEnd with
  | some e => simp_all
  | none =>
    simp only [he, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true'] at h ⊢
    obtain ⟨⟨h1, h2⟩, h3⟩ := h
    refine ⟨⟨h1, h2⟩, ?_⟩
    rcases h3 with h3 | h3
    · left
      simp_all [OldSicknessProcedure.annualRenewal, annualRenewal60]
    · exact Or.inr h3

/-- The statement under the Regulation that governs the relation on the date
    (`OldPensionCoordination.governing`): Art. 60(2) and (3) of 574/72, or Art. 24(2) of
    987/2009 applied by its Art. 33(1). -/
def statementValidOn (f : OldPensionCoordination.Framework) (d : Date)
    (s : OldSicknessProcedure.Statement) : Option Bool :=
  match OldPensionCoordination.governing f d with
  | .reg1408 => some (statementValid60 s d)
  | .reg883 => some (SicknessProcedure.documentValid s.to987 d)
  | .none => none

/-! ## Notices until 27 April 2006 (Art. 60(5) and (6), old Arts. 62(7) and 63(2)) -/

/-- Art. 60(5), until 27 April 2006: the last day for the notice of hospitalisation to the
    competent institution, three days from the day the institution of residence became aware of
    it; `none` from 28 April 2006. Unlike Art. 17(6) as modelled in `OldSicknessProcedure`, the
    text makes no exception where costs are repaid in a lump sum. -/
def hospitalisationNoticeBy60 (hol : List Date) (d aware : Date) : Option Nat :=
  if oldTextInForce d then some (OldSicknessProcedure.threeDayLimit hol aware) else none

/-- Art. 60(6), until 27 April 2006 (`d` is the date of the decision): the institution of
    residence notifies the competent institution in advance of any decision on a benefit whose
    likely or actual cost exceeds the lump sum fixed by the Administrative Commission; the
    competent institution has 15 days from the sending to object with reasons; otherwise the
    benefit is granted. In extreme urgency the benefit is granted and the competent institution
    informed forthwith. The text has no exception where costs are repaid in a lump sum
    (`lumpSumRefund` is ignored). -/
def priorNotice60 (hol : List Date) (d : Date) (b : OldSicknessProcedure.CostlyBenefit) :
    OldSicknessProcedure.NoticeOutcome :=
  if !oldTextInForce d || decide (b.cost ≤ b.threshold) then .noNotice
  else if b.extremeUrgency then .grantAndInform
  else match b.objection with
    | some o =>
      if o.toDays ≤ OldSicknessProcedure.objectionEnd hol b then .objected
      else .grantAfter (OldSicknessProcedure.objectionEnd hol b)
    | none => .grantAfter (OldSicknessProcedure.objectionEnd hol b)

/-- The old Arts. 62(7) and 63(2) applied Art. 60(5) and (6) by analogy to stays, returns and
    transfers of residence and travel for treatment; Art. 60 itself to residence. From 28 April
    2006 none. -/
def noticeApplies (d : Date) (f : Formality) : Bool :=
  oldTextInForce d && (f == .art60 || f == .art62 || f == .art63)

/-- Before 1 June 2004, without a lump-sum refund, the prior notice for accidents at work is that
    of Art. 17(7) for sickness. -/
theorem priorNotice60_eq_17 (hol : List Date) (d : Date) (b : OldSicknessProcedure.CostlyBenefit)
    (hd : d < OldSicknessProcedure.reg631Date) (hl : b.lumpSumRefund = false) :
    priorNotice60 hol d b = OldSicknessProcedure.priorNotice hol d b := by
  have h2 : d < reg629Date := Nat.lt_trans hd (by decide)
  unfold priorNotice60 OldSicknessProcedure.priorNotice
  by_cases hc : b.cost ≤ b.threshold
  · simp [oldTextInForce, OldSicknessProcedure.priorNoticeInForce, hd, h2, hc]
  · simp only [oldTextInForce, OldSicknessProcedure.priorNoticeInForce, hd, h2, hc, hl,
      decide_true, decide_false, Bool.not_true, Bool.or_false, Bool.false_eq_true, ↓reduceIte]
    cases b.extremeUrgency
    · cases b.objection with
      | none => rfl
      | some o =>
        by_cases hx : o.toDays ≤ OldSicknessProcedure.objectionEnd hol b <;> simp [hx]
    · rfl

/-- Between 1 June 2004 and 27 April 2006 a costly benefit for an accident at work still needed
    the prior notice, while the same benefit for sickness no longer did. -/
theorem notice_lag (hol : List Date) (d : Date) (b : OldSicknessProcedure.CostlyBenefit)
    (h1 : OldSicknessProcedure.reg631Date ≤ d) (h2 : d < reg629Date)
    (hc : b.threshold < b.cost) (hu : b.extremeUrgency = false) :
    OldSicknessProcedure.priorNotice hol d b = .noNotice ∧ priorNotice60 hol d b ≠ .noNotice := by
  refine ⟨OldSicknessProcedure.no_notice_after_2004 hol d b h1, ?_⟩
  have hc' : ¬ b.cost ≤ b.threshold := Nat.not_le.mpr hc
  simp only [priorNotice60, oldTextInForce, h2, decide_true, Bool.not_true, hc', decide_false,
    Bool.or_false, Bool.false_eq_true, ↓reduceIte, hu]
  split
  · split <;> simp
  · simp

/-- From 28 April 2006 nothing is notified in advance. -/
theorem no_notice_after_2006 (hol : List Date) (d : Date) (b : OldSicknessProcedure.CostlyBenefit)
    (h : reg629Date ≤ d) : priorNotice60 hol d b = .noNotice := by
  have : ¬ d < reg629Date := fun h' => absurd (Nat.lt_of_lt_of_le h' h) (Nat.lt_irrefl _)
  simp [priorNotice60, oldTextInForce, this]

/-! ## The old Art. 62 (workers in international transport, until 27 April 2006) -/

/-- The old Art. 62(1): the special statement must have been issued by the employer or his agent
    during the calendar month of its submission or during the two preceding calendar months. -/
def transportStatementCurrent (issued submitted : Date) : Bool :=
  let mi := issued.year * 12 + issued.month
  let ms := submitted.year * 12 + submitted.month
  decide (mi ≤ ms) && decide (ms ≤ mi + 2)

/-- The facts of a stay of a worker in international transport under the old Art. 62(1) to (3). -/
structure TransportStay where
  /-- The day the special statement was submitted to the institution of stay. -/
  submitted : Date
  /-- The day the institution of stay sent its inquiry to the competent institution. -/
  inquirySent : Date
  /-- The day the competent institution received it. -/
  inquiryReceived : Date
  /-- The day the institution of stay received the reply, and whether it was affirmative. -/
  reply : Option (Date × Bool)
  deriving DecidableEq, Repr

/-- The old Art. 62(2): the inquiry is sent within three days (from the submission of the
    statement, assumption), under Regulation 1182/71. -/
def inquiryInTime (hol : List Date) (t : TransportStay) : Bool :=
  OldSicknessProcedure.inThreeDays hol t.submitted t.inquirySent

/-- The old Art. 62(3): the last day for the reply, ten days from the receipt of the inquiry. -/
def replyDeadline (hol : List Date) (t : TransportStay) : Nat :=
  Reg1182_71.periodEnd hol t.inquiryReceived (.days 10)

/-- The old Art. 62(2) and (3): the last day on which the institution of stay provides the
    benefits in kind on the presumption: until it receives the reply, but for not more than 30
    days (from the submission, assumption); after an affirmative reply it continues (`none`: no
    limit fixed here, the maximum period of the competent legislation applies). -/
def presumptionLastDay (t : TransportStay) : Option Nat :=
  match t.reply with
  | some (_, true) => none
  | some (r, false) => some (min r.toDays (t.submitted.toDays + 30))
  | none => some (t.submitted.toDays + 30)

/-- The old Art. 62(2): without an affirmative reply, never more than 30 days. -/
theorem presumption_at_most_30 (t : TransportStay) (n : Nat) (h : presumptionLastDay t = some n) :
    n ≤ t.submitted.toDays + 30 := by
  unfold presumptionLastDay at h
  split at h
  · simp at h
  · simp only [Option.some.injEq] at h
    omega
  · simp only [Option.some.injEq] at h
    omega

/-! ## Frontier workers (Art. 60(8)) -/

/-- Art. 60(8): for frontier workers, medicinal products, bandages, spectacles and small appliances
    may be issued, and laboratory analyses and tests carried out, only in the Member State where
    they were prescribed. Unlike Art. 19 (sickness) there is no exception for a more favourable
    legislation or agreement, and members of the family are not named. -/
def frontierMayObtain60 (prescribedIn obtainedIn : MemberState) : Bool :=
  obtainedIn == prescribedIn

/-- Art. 60(8) is Art. 19 without its exception; it never allows more. -/
theorem frontier60_within_19 (a b : MemberState) (m : Bool) :
    frontierMayObtain60 a b = OldSicknessProcedure.frontierMayObtain a b false ∧
      (frontierMayObtain60 a b = true → OldSicknessProcedure.frontierMayObtain a b m = true) := by
  refine ⟨by simp [frontierMayObtain60, OldSicknessProcedure.frontierMayObtain], ?_⟩
  intro h
  simp_all [frontierMayObtain60, OldSicknessProcedure.frontierMayObtain]

/-! ## Cash benefits (Arts. 61 and 64) -/

/-- Art. 61(1) and (2): the last day for applying to the institution of residence: three days from
    the commencement of the incapacity; where the doctors there do not issue certificates, the
    time limit of the legislation of that institution. The text of Art. 18(1) and (2) (Rindone,
    ground 14: the content of Arts. 18 and 61 is the same). -/
def applicationDeadline61 (hol : List Date) (commenced : Date) (doctorsIssue : Bool)
    (nationalLimit : Date) : Nat :=
  OldSicknessProcedure.applicationDeadline hol commenced doctorsIssue nationalLimit

/-- Art. 61(3): the examination within three days of the application and the report within three
    days of the examination (`OldSicknessProcedure.institutionInTime`, the text of Art. 18(3)). -/
def institutionInTime61 (hol : List Date) (c : OldSicknessProcedure.Incapacity) : Bool :=
  OldSicknessProcedure.institutionInTime hol c

/-- Art. 61(4) and (5), read with Rindone (points 1 and 2 on Art. 18, ground 14 for Art. 61): the
    findings that bind the competent institution: those of a doctor of its choice if it had the
    person examined, otherwise those of the institution of residence, whether or not the time
    limits were kept. -/
def bindingFinding61 (c : OldSicknessProcedure.Incapacity) :
    Option OldSicknessProcedure.Finding :=
  OldSicknessProcedure.bindingFinding c

/-- Art. 61(4) and (5) and Art. 27(6) and (8) of Regulation 987/2009, which its Art. 33(1)
    applies to cash benefits for accidents at work (Art. 21 of 883/2004, through Art. 36(3)):
    the same findings bind. -/
theorem binding61_same_as_987 (c : OldSicknessProcedure.Incapacity) :
    bindingFinding61 c =
        OldSicknessProcedure.bindingFinding987 c.residenceFinding c.ownDoctorFinding ∧
      AccidentsProcedure.procedureFor .art21 = some .art27 :=
  ⟨rfl, rfl⟩

/-- Rindone, point 2, applied to Art. 61: the binding effect does not depend on the dates of the
    application, examination and report. -/
theorem binding61_ignores_time_limits (c : OldSicknessProcedure.Incapacity) (a : Date)
    (e r : Option Date) :
    bindingFinding61 { c with applied := a, examined := e, reportSent := r } = bindingFinding61 c :=
  rfl

/-- Art. 61(4), last sentence: the notice by the institution of residence that the person is fit
    to resume work is a decision taken on behalf of the competent institution, without prejudice to
    a decision of the competent institution under para. 6 (the text of Art. 18(4)). -/
def fitnessNoticeIsDecision61 (competentDecided : Bool) : Bool :=
  OldSicknessProcedure.fitnessNoticeIsDecision competentDecided

/-- Art. 61(1) and Art. 64: the documents submitted. In the State of residence a notification of
    having ceased work, or a certificate of incapacity where the legislation of the competent
    institution or of the institution of residence provides for it; during a stay, a person who
    pursues no activity in the State of stay need not submit the notification, without prejudice
    to the certificate (the text of Arts. 18(1) and 24). -/
def documentsRequired (stay workingThere certificateLaw : Bool) :
    List OldSicknessProcedure.Document :=
  OldSicknessProcedure.documentsRequired stay workingThere certificateLaw

/-- Art. 64: during a stay without activity there and without a certificate rule, nothing need be
    submitted. -/
theorem stay_without_activity : documentsRequired true false false = [] := rfl

/-- Art. 61(8): the competent institution pays the cash benefits; where the institution of
    residence pays them on its behalf, it does so under the competent legislation (Art. 52(b) of
    the Regulation, `OldAccidentsAtWork.oldCashBenefits`). -/
def cashPayment61 (competent residence : MemberState) (agreement : Bool) :
    AccidentsAtWork.CashProvision :=
  OldAccidentsAtWork.oldCashBenefits competent residence agreement

/-- Art. 61(8): whoever pays, the competent legislation and the competent institution's cost. -/
theorem cash61_competent (c r : MemberState) (a : Bool) :
    (cashPayment61 c r a).payer = c ∧ (cashPayment61 c r a).legislation = c :=
  OldAccidentsAtWork.old_cash_competent c r a

/-! ## Declarations and investigations (Art. 65) -/

/-- Art. 65(1) to (5): the declaration, made under the competent legislation, goes to the competent
    institution and a copy to the institution of residence or stay (assumption: due whenever the
    accident occurs or the disease is first diagnosed in another Member State); the institution of
    the Member State of occurrence forwards the medical certificate; the competent institution
    informs the authorities of an inquiry agent for an accident while travelling; the detailed
    report is forwarded at the end of the treatment, without a request; the decisions are notified
    on request. -/
def art65Notices (c : AccidentsProcedure.Case) : List AccidentsProcedure.Notice :=
  if !AccidentsProcedure.occursElsewhere c then [] else
    [⟨.declarant, .competent, .declaration, .competentLegislation⟩,
     ⟨.declarant, .residenceOrStay, .declaration, .competentLegislation⟩,
     ⟨.occurrence, .competent, .medicalCertificates, .unspecified⟩] ++
    (if AccidentsProcedure.inquiryMayBeAppointed c && c.inquiryAppointed then
      [⟨.competent, .occurrenceAuthorities, .inquiryAppointment, .unspecified⟩] else []) ++
    [⟨.residenceOrStay, .competent, .detailedReport, .unspecified⟩] ++
    (if c.decisionsRequested then
      [⟨.competent, .residenceOrStay, .stabilisationDecision, .onRequest⟩] else [])

/-- Who sends what to whom, without the timing. -/
def route (n : AccidentsProcedure.Notice) :
    AccidentsProcedure.Party × AccidentsProcedure.Party × AccidentsProcedure.Content :=
  (n.sender, n.recipient, n.content)

/-- Every notice that Art. 34 of Regulation 987/2009 requires goes the same way under Art. 65 of
    574/72 (Art. 34(4) of 987/2009 asks for the report only upon request, Art. 65(4) always). -/
theorem art34_within_65 (c : AccidentsProcedure.Case) (n : AccidentsProcedure.Notice)
    (h : n ∈ AccidentsProcedure.art34Notices c) : route n ∈ (art65Notices c).map route := by
  unfold AccidentsProcedure.art34Notices at h
  unfold art65Notices
  by_cases ho : AccidentsProcedure.occursElsewhere c = true
  · simp only [ho, Bool.not_true, Bool.false_eq_true, ↓reduceIte, List.mem_append] at h ⊢
    simp only [List.map_append, List.mem_append, List.map_cons, List.map_nil, List.mem_cons]
    rcases h with (((h | h) | h) | h) | h
    · split at h <;> simp_all [route]
    · simp_all [route]
    · split at h <;> simp_all [route]
    · split at h <;> simp_all [route]
    · split at h <;> simp_all [route]
  · simp [ho] at h

/-- Art. 65(4): the fees of the report are paid by the institution of residence or stay, at its
    rate, to the charge of the competent institution: Art. 34(4) of 987/2009 says the same. -/
def reportFees65 : AccidentsProcedure.ReportFees :=
  { paidBy := .residenceOrStay, rateOf := .residenceOrStay, chargedTo := .competent }

theorem fees_same : reportFees65 = AccidentsProcedure.reportFees := rfl

/-! ## Disputes about the occupational nature (Art. 66) -/

/-- Art. 66: the character of a benefit in kind provided on `providedOn` by the institution of
    residence or stay. Para. 1: sickness while disputed. Para. 2: once established, the benefits
    received under sickness insurance are accident benefits, without a date limit (assumption,
    literal reading); once not established, they continue as sickness benefits if the person is
    entitled (benefits before the decision keep the character of para. 1, as `AccidentsProcedure`
    reads Art. 35). -/
def character66 (n : AccidentsProcedure.Nature) (decidedOn : Date) (sicknessEntitled : Bool)
    (providedOn : Date) : Option AccidentsProcedure.Character :=
  match n with
  | .undisputed => some .accident
  | .disputed => some .sickness
  | .established => some .accident
  | .notEstablished =>
    if decide (providedOn < decidedOn) || sicknessEntitled then some .sickness else none

/-- Art. 66 and Art. 35 of 987/2009 classify alike every benefit provided from the date of the
    accident or of the first diagnosis; they differ only for a benefit provided earlier, which
    Art. 35(2) leaves a sickness benefit. -/
theorem character66_eq_987 (n : AccidentsProcedure.Nature) (o e : Date) (s : Bool) (p : Date)
    (h : o ≤ p) : character66 n e s p = AccidentsProcedure.character n o e s p := by
  cases n <;> simp [character66, AccidentsProcedure.character, h]

/-- Art. 66(1) and (2), first sentence: the competent institution notifies the dispute and then
    the final decision, forthwith, to the institution that provided the benefits: the notices of
    Art. 35 of 987/2009. -/
def art66Notices (c : AccidentsProcedure.Case) : List AccidentsProcedure.Notice :=
  match c.nature with
  | .undisputed => []
  | .disputed => [⟨.competent, .residenceOrStay, .dispute, .withoutDelay⟩]
  | .established | .notEstablished =>
    [⟨.competent, .residenceOrStay, .dispute, .withoutDelay⟩,
     ⟨.competent, .residenceOrStay, .finalDecision, .withoutDelay⟩]

theorem art66Notices_same (c : AccidentsProcedure.Case) :
    art66Notices c = AccidentsProcedure.art35Notices c := by
  unfold art66Notices AccidentsProcedure.art35Notices
  cases c.nature <;> rfl

/-- Art. 66(1): while disputed, the sickness benefits continue upon presentation of the
    certificates or certified statements of Art. 21 (from 28 April 2006) or of Arts. 20 and 21
    (before; Art. 20 was deleted from 1 June 2004). -/
def sicknessStatements66 (d : Date) : List Nat := if oldTextInForce d then [20, 21] else [21]

/-! ## Exposure in several Member States (Art. 67) -/

/-- Art. 57(1) of the Regulation in the form taken by `AccidentsAtWork.art38State` is the
    restatement `AccidentsProcedure.art38State`: the last State of the list whose conditions are
    satisfied. -/
theorem art38State_eq (f : MemberState → Bool) :
    ∀ l : List OldAccidentsAtWork.ExposurePeriod,
      AccidentsAtWork.art38State (l.map fun e => ⟨e.state, f e.state⟩) =
        AccidentsProcedure.art38State (l.map (·.state)) f
  | [] => rfl
  | e :: l => by
    have ih := art38State_eq f l
    simp only [List.map_cons, AccidentsAtWork.art38State, AccidentsProcedure.art38State,
      List.filter_cons] at ih ⊢
    rw [ih]
    cases hx : (List.filter f (List.map (·.state) l)).getLast? with
    | some s => cases hf : f e.state <;> simp [List.getLast?_cons, hx]
    | none => cases hf : f e.state <;> simp [List.getLast?_cons, hx]

/-- The Member States of exposure of a claim, in chronological order. -/
def history (c : OldAccidentsAtWork.DiseaseClaim) : List MemberState := c.career.map (·.state)

/-- Art. 67(3): whether the conditions of each legislation are satisfied, "taking into account
    the provisions of Article 57(2), (3) and (4) of the Regulation". -/
def satisfied (c : OldAccidentsAtWork.DiseaseClaim) : MemberState → Bool :=
  OldAccidentsAtWork.conditionsMet true c

/-- Art. 67(2) to (4) send the notification back from the last Member State of exposure to the
    first, as Art. 36 of 987/2009 does (`AccidentsProcedure.chain`); the chain stops at the State
    designated by Art. 57(1) of the Regulation. -/
theorem stopsAt_art57 (c : OldAccidentsAtWork.DiseaseClaim) :
    AccidentsProcedure.stopsAt (history c) (satisfied c) = OldAccidentsAtWork.art57State c := by
  rw [AccidentsProcedure.stopsAt_eq_art38]
  unfold OldAccidentsAtWork.art57State OldAccidentsAtWork.art57Exposures history satisfied
  exact (art38State_eq _ c.career).symm

/-- The institutions that may first receive the notification. Art. 67(1): the competent
    institution of the last Member State of exposure, or the institution of the place of
    residence, which forwards it. Art. 36(1) of 987/2009 names only the first. -/
def firstRecipients67 (last residence : MemberState) : List MemberState := [last, residence]

def firstRecipients36 (last : MemberState) : List MemberState := [last]

/-- Art. 67(1) and (2): the institutions holding the notification in turn when it is first sent to
    the institution of `sentTo` (an institution of residence forwards it to the last State of
    exposure; a competent institution that finds that the activity was last pursued elsewhere
    sends it there): `AccidentsProcedure.routing`. -/
def routing67 (sentTo : MemberState) (c : OldAccidentsAtWork.DiseaseClaim) : List MemberState :=
  AccidentsProcedure.routing sentTo (history c) (satisfied c)

/-- Art. 67: wherever the notification is first sent, the last institution seized is that of the
    Member State designated by Art. 57(1) of the Regulation. -/
theorem routing67_ends_art57 (sentTo : MemberState) (c : OldAccidentsAtWork.DiseaseClaim)
    (s : MemberState) (h : OldAccidentsAtWork.art57State c = some s) :
    (routing67 sentTo c).getLast? = some s := by
  rw [← stopsAt_art57, AccidentsProcedure.stopsAt_eq_art38] at h
  exact AccidentsProcedure.routing_ends_art38 sentTo _ _ s h

/-- Art. 67(3)(b): each institution that refuses because its conditions are not satisfied notifies
    the person of its decision, with the reasons, the means and time limits of appeal and the date
    on which the file was forwarded. The refusing institutions: every one seized but the last if
    some State's conditions are satisfied, all of them otherwise. Art. 36(2) of 987/2009 provides
    no such notice. -/
def refusals67 (c : OldAccidentsAtWork.DiseaseClaim) : List MemberState :=
  let ch := AccidentsProcedure.chain (history c) (satisfied c)
  if (OldAccidentsAtWork.art57State c).isSome then ch.dropLast else ch

/-- Art. 67(4): where no legislation's conditions are satisfied, the file goes back to the first
    Member State of exposure, and every State of exposure refuses and notifies the person. -/
theorem all_refuse (c : OldAccidentsAtWork.DiseaseClaim)
    (h : OldAccidentsAtWork.art57State c = none)
    (s : MemberState) (hs : s ∈ history c) : s ∈ refusals67 c := by
  have h' : AccidentsProcedure.art38State (history c) (satisfied c) = none := by
    rw [← AccidentsProcedure.stopsAt_eq_art38, stopsAt_art57]
    exact h
  simp only [refusals67, h, Option.isSome_none, Bool.false_eq_true, ↓reduceIte]
  exact AccidentsProcedure.chain_back_to_first _ _ h' s hs

/-! ## Appeal and advances (Art. 68) -/

/-- Art. 68(1): the institution informed of an appeal against the refusal of `refusing`, and later
    of the final decision: the institution to which the notification was forwarded under
    Art. 67(3), read as the last one seized (assumption, as `AccidentsProcedure` reads the same
    words of Art. 37(1) of 987/2009). -/
def informed68 (c : OldAccidentsAtWork.DiseaseClaim) (refusing : MemberState) :
    Option MemberState :=
  AccidentsProcedure.informedOfAppeal (AccidentsProcedure.chain (history c) (satisfied c)) refusing

/-- Art. 68(1) with Art. 67: the institution informed is that of the State designated by
    Art. 57(1) of the Regulation, the one that pays the advances. -/
theorem informed68_is_art57 (c : OldAccidentsAtWork.DiseaseClaim) (r s t : MemberState)
    (hi : informed68 c r = some s) (ht : OldAccidentsAtWork.art57State c = some t) : s = t := by
  rw [← stopsAt_art57, AccidentsProcedure.stopsAt_eq_art38] at ht
  exact AccidentsProcedure.informed_is_art38 _ _ r s t hi ht

/-- Art. 68(2): an advance is lawful if it does not exceed the amount determined, where necessary
    after consulting the institution whose decision is appealed (an input). The text has no
    express clause against overpayments, as Art. 37(2) of 987/2009 has; the consultation is what
    keeps the amount near the benefit finally due (reading, see
    `consultation_avoids_overpayment`). -/
def advanceLawful68 (amount determined : Nat) : Bool := decide (amount ≤ determined)

/-- Art. 68(2), second and third sentences: what happens when, as a result of the appeal, the
    institution whose decision was appealed is required to provide the benefits. -/
structure Settlement68 where
  /-- Reimbursed by that institution to the advancing institution. -/
  reimbursed : Nat
  /-- Deducted from the total amount of the benefits due to the person. -/
  deducted : Nat
  /-- The part of the advances above that total, on whose recovery Art. 68 is silent. -/
  unrecovered : Nat
  deriving DecidableEq, Repr

/-- Art. 68(2): the advances are reimbursed in full and deducted from the total amount of the
    benefits due to the person (`totalDue`). Art. 37(2) of 987/2009 adds the procedure of its
    Arts. 72 and 73 (arrears first, then ongoing payments, and a time limit for the statement of
    the amount advanced), which Art. 68 does not have. -/
def settle68 (advances totalDue : Nat) : Settlement68 :=
  { reimbursed := advances
    deducted := min advances totalDue
    unrecovered := advances - totalDue }

/-- Art. 68(2) and Art. 37(2) of 987/2009: the same reimbursement; where the arrears are the whole
    amount due, the same deduction, and what Art. 73 of 987/2009 recovers from ongoing payments is
    what Art. 68 leaves unrecovered. -/
theorem settle68_vs_987 (a d : Nat) :
    (settle68 a d).reimbursed = (AccidentsProcedure.settleUpheld a d).reimbursed ∧
      (settle68 a d).deducted = (AccidentsProcedure.settleUpheld a d).fromArrears ∧
      (settle68 a d).unrecovered = (AccidentsProcedure.settleUpheld a d).fromOngoing :=
  ⟨rfl, rfl, rfl⟩

/-- Art. 68(2): the whole advance is either deducted or left unrecovered. -/
theorem settle68_total (a d : Nat) : (settle68 a d).deducted + (settle68 a d).unrecovered = a := by
  simp only [settle68]
  omega

/-- Art. 68(2): an advance within an amount determined after consultation, not above the benefit
    the refusing institution says it would probably owe, which is not above what it finally owes,
    leaves nothing unrecovered: the protection that Art. 37(2) of 987/2009 states expressly
    (`AccidentsProcedure.ceiling_avoids_overpayment`). -/
theorem consultation_avoids_overpayment (a determined probable due : Nat)
    (ha : advanceLawful68 a determined = true) (hd : determined ≤ probable) (hp : probable ≤ due) :
    (settle68 a due).unrecovered = 0 := by
  simp only [advanceLawful68, decide_eq_true_eq] at ha
  simp only [settle68]
  omega

/-! ## Sclerogenic pneumoconiosis (Art. 69) -/

/-- Art. 69(a) and (b): the institution responsible for payment of cash benefits sends the form to
    the old-age insurance institutions of every Member State with which the person was insured,
    each once. -/
def formRecipients69 (insuredIn : List MemberState) : List MemberState := dedup insuredIn

/-- Art. 69(c) and (d): the amount due for a calendar year from each other competent institution,
    by the apportionment of Art. 57(5) of the Regulation (`OldAccidentsAtWork.shares`) of the cash
    benefits `paid` during that year by the institution responsible for payment (`payer`). -/
def dues69 (payer : MemberState) (paid : Nat) (ps : List OldAccidentsAtWork.OldAgePeriods) :
    List (MemberState × Nat) :=
  (OldAccidentsAtWork.shares paid ps).filter (·.1 != payer)

/-- Arts. 69(d) and 71(2): the last day for the refund, three months from the receipt of the annual
    statement (assumption), under Regulation 1182/71. -/
def refundDeadline (hol : List Date) (statementReceived : Date) : Nat :=
  Reg1182_71.periodEnd hol statementReceived (.months 3)

/-- Art. 69: the other institutions never owe more than the benefits paid. -/
theorem dues69_le (payer : MemberState) (paid : Nat) (ps : List OldAccidentsAtWork.OldAgePeriods)
    (hT : 0 < total (ps.map (·.months))) : total ((dues69 payer paid ps).map (·.2)) ≤ paid := by
  have h1 := OldAccidentsAtWork.total_filter_le (·.1 != payer) (·.2)
    (OldAccidentsAtWork.shares paid ps)
  have h2 := OldAccidentsAtWork.art57Cost_le .sclerogenicPneumoconiosis payer paid ps
  simp only [OldAccidentsAtWork.art57Cost, OldAccidentsAtWork.Disease.costDivided, hT,
    decide_true, Bool.and_self, ↓reduceIte] at h2
  exact Nat.le_trans h1 h2

/-- Art. 69(d): the refund is never due before three months have passed. -/
theorem refund_after_three_months (hol : List Date) (r : Date) :
    Reg1182_71.Period.lastDay r (.months 3) ≤ refundDeadline hol r :=
  Reg1182_71.lastDay_le_periodEnd hol r _

/-! ## Members of the family (Art. 70) -/

/-- Art. 70: a member of the family residing in another Member State is taken into account for
    Art. 58(3) of the Regulation once the certified statement, or the civil status documents
    required instead, is supplied (para. 1), and where the legislation requires the same roof,
    once the regular transmission of part of the earnings proves dependency (para. 2): the rule
    of Art. 38 for pensions (`OldPensionProcedure.counted38`). -/
def counted70 (m : OldPensionProcedure.FamilyMember38) : Bool := OldPensionProcedure.counted38 m

/-- Art. 70 with Art. 58(3) of the Regulation: the members counted. -/
def familyCount70 (ms : List OldPensionProcedure.FamilyMember38) : Nat :=
  (ms.filter counted70).length

/-- Art. 70: once every member residing elsewhere has supplied the statement and no same-roof rule
    applies, the count is that of Art. 58(3) of the Regulation (every member). -/
theorem familyCount70_art58 (ms : List OldPensionProcedure.FamilyMember38)
    (h : ∀ m ∈ ms, m.evidenced = true ∧ m.sameRoofRequired = false) :
    familyCount70 ms = OldAccidentsAtWork.art58FamilyCount (ms.map (!·.residesElsewhere)) := by
  have hf : ms.filter counted70 = ms := by
    rw [List.filter_eq_self]
    intro m hm
    obtain ⟨h1, h2⟩ := h m hm
    simp [counted70, OldPensionProcedure.counted38, h1, h2]
  simp [familyCount70, hf, OldAccidentsAtWork.art58FamilyCount]

/-- Art. 70(1), second subparagraph, with Art. 25(2), second subparagraph: the statement is valid
    for 12 months from its issue or renewal. -/
def familyStatementValid70 (dates : List Date) (d : Date) : Bool :=
  OldSicknessProcedure.familyStatementValid dates d

/-! ## Aggravation (Art. 71) -/

/-- Art. 71(1): the information on earlier benefits and the institutions that may be contacted:
    Art. 38 of 987/2009 has the same text (`AccidentsProcedure.mayContact`). -/
def mayContact71 (c : AccidentsProcedure.AggravationClaim) : List MemberState :=
  AccidentsProcedure.mayContact c

theorem art71_1_same (c : AccidentsProcedure.AggravationClaim) :
    mayContact71 c = AccidentsProcedure.mayContact c ∧
      AccidentsProcedure.aggravationClaimComplete c = c.detailsProvided :=
  ⟨rfl, rfl⟩

/-- Art. 71(2) to (4): the refunds to the institution that pays the cash benefits (the first
    institution, `g.base.first`), by the other institutions that bear part of the cost under
    Art. 60 of the Regulation (`OldAccidentsAtWork.cost60`), after notification for approval and
    the annual statement, within three months. Para. 2: Art. 60(1)(c) (read with the French text);
    paras. 3 and 4: Art. 60(2)(b). Under Art. 60(1)(a) and (b) each institution pays its own share
    to the person and nothing is refunded. -/
def refunds71 (g : OldAccidentsAtWork.OldAggravation) : List (MemberState × Nat) :=
  match OldAccidentsAtWork.point60 g with
  | .c _ | .para2 _ => (OldAccidentsAtWork.cost60 g).filter (·.1 != g.base.first)
  | _ => []

/-- Art. 71(2) with Art. 60(1)(c): the second State refunds the difference due to the
    aggravation. -/
theorem refunds71_c (g : OldAccidentsAtWork.OldAggravation) (s : MemberState)
    (h : OldAccidentsAtWork.point60 g = .c s) (hs : s ≠ g.base.first) :
    refunds71 g = [(s, g.base.firstWith - g.base.firstWithout)] := by
  simp [refunds71, h, OldAccidentsAtWork.cost60, hs]

/-- Art. 60(1)(b) of the Regulation, the rule of Art. 39(b) of 883/2004: no refund under Art. 71;
    Regulation 987/2009 has no counterpart of Art. 71(2) to (4). -/
theorem no_refund_point_b (g : OldAccidentsAtWork.OldAggravation) (s : MemberState)
    (h : OldAccidentsAtWork.point60 g = .b s) : refunds71 g = [] := by
  simp [refunds71, h]

/-! ## Earlier or later accidents (Art. 72) -/

/-- Art. 72(1) and (2) in the cases of Art. 61(5) and (6) of the Regulation: an earlier accident
    or disease under another legislation is taken into account where the competent legislation
    takes earlier ones into account; a later one only under the two conditions of Art. 61(6)
    (Villano and Barion). -/
def considered72 (later nationalCounts compensationEarlier compensationLater : Bool) : Bool :=
  if later then
    OldAccidentsAtWork.art61LaterCounted nationalCounts compensationEarlier compensationLater
  else OldAccidentsAtWork.art61EarlierCounted nationalCounts true

/-- Art. 72(3), second subparagraph: the information that the institution of a Member State whose
    legislation makes no distinction according to the origin of the incapacity provides on
    request: Art. 39(a) of 987/2009 has the same text. -/
def info72 (o : AccidentsProcedure.OtherIncapacity) (requested : Bool) :
    Option (Nat × Option Bool) :=
  AccidentsProcedure.art39Information o requested

theorem art72_info_same (o : AccidentsProcedure.OtherIncapacity) (r : Bool) :
    info72 o r = AccidentsProcedure.art39Information o r := rfl

/-- Art. 72(2) and (3), second subparagraph: the requesting competent institution takes the degree
    of an earlier or later incapacity into account; for one under a legislation that makes no
    distinction according to origin, only where it results from an accident at work within the
    meaning of the requesting institution's legislation ("Where such is the case, the provisions
    of paragraph 2 shall apply by analogy", assumption). -/
def takenIntoAccount72 (o : AccidentsProcedure.OtherIncapacity) : Bool :=
  !o.noDistinction || o.accidentAtWork == some true

/-- Art. 72(3): an incapacity under a legislation that makes no distinction, which cannot be shown
    to be an accident at work, is not taken into account by the requesting institution (reading);
    under Art. 39(b) of 987/2009 the institution of that legislation combines the degrees, as its
    legislation provides (`combine`), whatever the origin. -/
theorem art72_needs_accident (o : AccidentsProcedure.OtherIncapacity) (h : o.noDistinction = true)
    (ha : o.accidentAtWork ≠ some true) (combine : Nat → List Nat → Nat) (own : Nat)
    (others : List Nat) :
    takenIntoAccount72 o = false ∧
      AccidentsProcedure.art39Degree combine o.noDistinction own others = combine own others := by
  simp [takenIntoAccount72, AccidentsProcedure.art39Degree, h, ha]

/-! ## Workers in mines (Art. 73) and maximum period (Art. 74) -/

/-- Art. 73: the institutions a worker in mines may apply to, as under Art. 32 (sickness). -/
def minersOptions73 (minersMoreAdvantageous : Bool) :
    List OldSicknessProcedure.MinersInstitution :=
  OldSicknessProcedure.minersOptions minersMoreAdvantageous

/-- Art. 73 with Art. 62(1) of the Regulation: the scheme whose provisions apply, depending on the
    institution applied to: the miners' scheme only through its own institution, the steel
    workers' scheme through the nearest institution. -/
def scheme73 (applied : OldSicknessProcedure.MinersInstitution) :
    OldAccidentsAtWork.SchemeApplied :=
  OldAccidentsAtWork.art62Scheme true true true (applied == .minersScheme)

/-- Art. 73(2): the nearest institution must point the person to the more advantageous miners'
    scheme, and applying there gives that scheme. -/
theorem nearest_gives_steel :
    scheme73 .nearest = .steelManualWorkers ∧ scheme73 .minersScheme = .miners ∧
      OldSicknessProcedure.mustPointToMiners true .nearest = true := by
  decide

/-- Art. 74 with Art. 62(2) of the Regulation (read with the French text): the benefits still due
    under a maximum period, the period reported by the other institution being taken into
    account. -/
def remaining74 (maximum here : Nat) (reply : Option Nat) : Nat :=
  OldAccidentsAtWork.art62Remaining maximum here (reply.getD 0) reply.isSome

/-- Art. 74 gives the same result as Art. 33 (sickness). -/
theorem remaining74_eq_33 (m h : Nat) (r : Option Nat) :
    remaining74 m h r = OldSicknessProcedure.remainingAfterInquiry m h r := by
  unfold remaining74 OldAccidentsAtWork.art62Remaining OldSicknessProcedure.remainingAfterInquiry
    OldSicknessBenefits.remaining35
  cases r <;> simp <;> omega

/-! ## Pension claims (Art. 75), checks (Art. 76) and payment (Art. 77) -/

/-- A claim for a pension or supplementary allowance. -/
structure PensionClaim75 where
  claim : AccidentsProcedure.BenefitClaim
  /-- The pension is for an occupational disease covered by Art. 57 of the Regulation. -/
  art57Disease : Bool
  deriving DecidableEq, Repr

/-- Art. 75(1) and its heading: a claimant residing in a Member State other than the competent one,
    excluding pensions for occupational diseases covered by Art. 57 of the Regulation (which follow
    Art. 67). -/
def art75Applies (c : PensionClaim75) : Bool :=
  c.claim.residence != c.claim.competent && !c.art57Disease

/-- Art. 75(1): the claim is made to the competent institution or to the institution of the place
    of residence, which forwards it; the competent institution decides (as Art. 40 of 987/2009). -/
def received75 (c : PensionClaim75) : Option MemberState :=
  AccidentsProcedure.claimReceivedBy c.claim

theorem received_same (c : PensionClaim75) :
    received75 c = AccidentsProcedure.claimReceivedBy c.claim := rfl

/-- Art. 75(1)(b) and Art. 78, third paragraph: the accuracy of the information is established by
    official documents attached to the claim or confirmed by the competent bodies of the Member
    State of residence. -/
def accuracyEstablished (officialDocuments confirmedInResidence : Bool) : Bool :=
  officialDocuments || confirmedInResidence

/-- Art. 75(2): how the decision reaches the claimant. Case 66/74 Farrauto (on Art. 56(2) of
    Regulation No 4): "directly" means without an intermediary, despatch by post included. -/
inductive Channel75 where
  | direct
  | throughLiaisonBodyOfCompetentState
  deriving DecidableEq, Repr

/-- Art. 75(2): whatever the channel, a copy goes to the liaison body of the Member State of
    residence. -/
def copyTo75 (c : PensionClaim75) (_ch : Channel75) : MemberState := c.claim.residence

/-- Art. 75 excludes a pension for a disease of Art. 57; Art. 40 of 987/2009 applies to it. -/
theorem art57_pension_differs (c : PensionClaim75) (hk : c.claim.kind = .pension)
    (hr : c.claim.residence ≠ c.claim.competent) (hd : c.art57Disease = true) :
    art75Applies c = false ∧ AccidentsProcedure.claimArticleApplies c.claim = true := by
  simp [art75Applies, AccidentsProcedure.claimArticleApplies, hk, hr, hd]

/-- Art. 76(1): checks and medical examinations, also on review of a pension, are carried out at
    the request of the competent institution by the institution of the Member State where the
    person is, under its own procedures; the competent institution may use a doctor of its own
    choice. The rule of Art. 51(1) for pensions. -/
def checking76 (competent whereabouts : MemberState) : Option MemberState :=
  OldPensionProcedure.checkingInstitution51 competent whereabouts

/-- Art. 76(1) and Art. 87(1) and (3) of 987/2009 designate the same institution for a requested
    check. -/
theorem checking76_same (c : ImplementingFinalProvisions.Check) (hr : c.requested = true) :
    checking76 c.debtorState c.stayState = ImplementingFinalProvisions.examiningState c := by
  unfold checking76 OldPensionProcedure.checkingInstitution51
    ImplementingFinalProvisions.examiningState
  by_cases h : c.stayState = c.debtorState
  · simp [h]
  · have h' : c.debtorState ≠ c.stayState := fun e => h e.symm
    simp [h, h', hr]

/-- Art. 77: payment of pensions to pensioners residing in another Member State follows Arts. 53 to
    58: the schedule is in time if received at least 20 days before the due date (Art. 54). -/
def scheduleInTime77 (due received : Date) : Bool :=
  OldPensionProcedure.scheduleInTime54 due received

/-- Art. 77 with Arts. 54 and 55: a schedule in time arrives before the funds, due ten days before
    the due date. -/
theorem schedule77_before_funds (due received : Date) (h : scheduleInTime77 due received = true) :
    received.toDays + 10 ≤ (OldPensionProcedure.fundsDate55 due).toDays :=
  OldPensionProcedure.schedule_before_funds due received h

/-! ## Death grants (Arts. 78 and 79) -/

/-- Art. 78, first paragraph: it concerns a claimant who claims a death grant under the
    legislation of a Member State other than that in which he resides. -/
def art78Applies (c : AccidentsProcedure.BenefitClaim) : Bool := c.residence != c.competent

/-- Art. 78: the claim is submitted to the competent institution or to the institution of the place
    of residence; the competent institution decides on it (assumption: the institution of
    residence forwards it, as in Art. 75(1)). The supporting documents are those required by the
    competent legislation. -/
def received78 (c : AccidentsProcedure.BenefitClaim) : Option MemberState :=
  if art78Applies c then AccidentsProcedure.claimReceivedBy c else none

/-- Art. 78 covers only a claimant residing outside the competent State; Art. 42 of 987/2009
    applies to every claim for a death grant. -/
theorem art78_narrower (c : AccidentsProcedure.BenefitClaim) (hk : c.kind = .deathGrant)
    (hr : c.residence = c.competent) :
    art78Applies c = false ∧ AccidentsProcedure.claimArticleApplies c = true := by
  simp [art78Applies, AccidentsProcedure.claimArticleApplies, hk, hr]

/-- Where Art. 78 applies, the claim reaches the same institution as under Art. 42 of 987/2009. -/
theorem received78_same (c : AccidentsProcedure.BenefitClaim) (h : art78Applies c = true) :
    received78 c = AccidentsProcedure.claimReceivedBy c := by
  simp [received78, h]

/-- Art. 79(1) and (3) with Art. 64 of the Regulation: the condition of periods for the death grant
    is checked on the periods completed under the competent legislation (`own`) and on those of the
    certified statements of the other Member States (`certified`: the last legislation, para. 1, or
    any earlier one, para. 3). The statement is issued at the request of the claimant or obtained
    by the competent institution (para. 2), so the foreign periods are always available. -/
def qualifies79 (minimum : Nat) (own certified : List (MemberState × Nat)) : Bool :=
  OldAccidentsAtWork.art64Qualifies minimum (own ++ certified)

/-- Art. 79: the certified periods only help. -/
theorem qualifies79_mono (m : Nat) (own cert : List (MemberState × Nat))
    (h : OldAccidentsAtWork.art64Qualifies m own = true) : qualifies79 m own cert = true := by
  have hadd : ∀ l l' : List Nat, total (l ++ l') = total l + total l' := by
    intro l l'
    induction l with
    | nil => simp [total]
    | cons a l ih => simp [total, ih]; omega
  simp only [qualifies79, OldAccidentsAtWork.art64Qualifies, decide_eq_true_eq, List.map_append,
    hadd] at h ⊢
  omega

end EuLaw.Social.OldAccidentsProcedure
