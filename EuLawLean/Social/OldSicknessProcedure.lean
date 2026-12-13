import EuLawLean.Social.SicknessProcedure
import EuLawLean.Social.OldSicknessBenefits
import EuLawLean.Social.OldPensionersSickness
import EuLawLean.Time.Reg1182_71

/-!
# Sickness and maternity procedure under Regulation (EEC) No 574/72 (Title IV, Chapter 2)

Source: Council Regulation (EEC) No 574/72 of 21 March 1972 laying down the procedure for
implementing Regulation (EEC) No 1408/71, OJ L 74, 27.3.1972, p. 1, ELI
<http://data.europa.eu/eli/reg/1972/574/oj>, CELEX 31972R0574. Version used: the last
consolidated text, `01972R0574-20090302`, retrieved from CELLAR on 13 December 2026. Title IV,
Chapter 2 "Sickness and maternity": Arts. 16 to 34 (Art. 20 is deleted). "The Regulation" is
Regulation (EEC) No 1408/71, modelled in `EuLawLean/Social/OldSicknessBenefits.lean` (Arts. 18
to 25a and 34a to 36) and `EuLawLean/Social/OldPensionersSickness.lean` (Arts. 26 to 34).

## When Regulation 574/72 applies

Art. 96 of Regulation (EC) No 987/2009 repealed it from 1 May 2010 and keeps it for the same
residual cases as Regulation 1408/71; `OldSicknessBenefits.governs` (which reuses
`OldPensionCoordination.governing`) says when that is.

## Versions

The consolidated text is mostly the base text `B` (the version consolidated by Regulation (EC)
No 118/97). Three amendments matter here, each checked in the amending act on CELLAR:
* Regulation (EC) No 631/2004 (`M10`), in force on 1 June 2004 (its Art. 5), deleted Art. 17(6)
  and (7) and Art. 20, replaced Arts. 21 and 31 and Art. 26(1), inserted Art. 26(1a), and
  replaced the references to "Article 17(6), (7) and (9)" in Arts. 19a(2), 22(2), 23 and 26(3)
  by references to Art. 17(9) alone. The text in force just before (`01972R0574-20031111`,
  read in the PDF of CELLAR, English and French) had in Art. 17(6) a notification of
  hospitalisation within three days and in Art. 17(7) a prior notice of costly benefits in kind
  with a 15-day objection period, applied by analogy to stays (Arts. 19a, 20, 21, 22, 26, 31).
  Both are modelled with a cut-off date (`priorNoticeInForce`). The wording of the original 1972
  text of Art. 17(7), which named the list of Art. 24(2) of the Regulation instead of a lump sum
  fixed by the Administrative Commission, is not modelled; the date of that change was not
  traced.
* Regulation (EEC) No 1249/92, in force on 1 June 1992 (published in OJ L 136 of 19.5.1992,
  entry into force on the first day of the following month), added Art. 34(4) and (5).
* Regulation (EC) No 1386/2001 (`M7`), in force on 1 September 2001 (published in OJ L 187 of
  10.7.2001, entry into force on the first day of the second month; CELLAR has a consolidation
  `01972R0574-20010901`), replaced Art. 34(5): before, the competent institution could apply
  its own rates "under the conditions laid down in paragraph 4" (the ceiling of the
  Administrative Commission), and the text said "State of residence"; since, without the
  ceiling, where the State of stay has no rates (recital 5 of Regulation 1386/2001). The three
  versions of Art. 34 are selected by date (`version34`).

## Text quirks

* Art. 34(1) still names "Articles 20(1) and (4)", deleted from 1 June 2004: the reference has no
  object since then.
* The heading of Art. 32 is printed `Article32`; the article is modelled and cited, but it is
  missing from the article list of the coverage tooling and is therefore not recorded.
* Art. 17(1) "place or residence" is read "place of residence"; Art. 26(4) "a certificate of
  incapacity for him" is read "a certificate of incapacity for work"; Art. 22(2) ends with a stray
  ";".
* Art. 27 refers to "the certified statement referred to in Article 26(1)", which since 1 June
  2004 is a document presented to the care provider; it is read as the statement of entitlement
  issued by the competent institution.

## What is modelled

1. Certified statements and documents (Arts. 16, 17, 19a, 21, 22, 23, 25 to 31): to whom they are
   presented, which institution issues them, and what happens when the person does not present
   them (`Formality`, `holder`, `issuer`, `fallback`), in the text in force from 1 June 2004
   and, for the stay documents of Arts. 21, 26(1) and 31, in the earlier text, where the
   statement went to the institution of stay (`holderOn`, `fallbackOn`). The institution that
   issues a stay
   document for members of the family residing in a Member State other than that of the insured
   person (Art. 23, second paragraph) is that of their residence, which is also the institution
   on whose behalf the benefits are provided (`familyIssuer_onBehalf`).
2. Validity: until a cancellation is notified, one year for statements of German, French, Italian
   and Portuguese institutions (Arts. 17(2) and 30(1)), the expected season for seasonal workers
   (Art. 17(3)), 12 months from issue or renewal (Art. 25(2)), the period of Art. 69(1) of the
   Regulation (Arts. 26(2) and 27). Provisional registration of a pensioner (Art. 29(2)).
3. Art. 25: the members of the family resident in another Member State counted for the cash
   benefits (Art. 23(3) of the Regulation) once proved by the statement or civil status documents.
4. Cash benefits (Arts. 18, 24 and 26(4) to (7)): the three-day time limits computed under
   Regulation (EEC, Euratom) No 1182/71 from the event each runs from (`ThreeDayAct`,
   `deadline`), the documents required, the binding effect of the
   findings of the institution of residence, the decision on fitness to resume work taken on
   behalf of the competent institution (Art. 18(4)), the extension decided by the competent
   institution (Art. 26(6)).
5. Art. 19: frontier workers obtain small items only in the State of prescription.
6. Art. 17(6) and (7), until 31 May 2004: the hospitalisation notice and the prior notice with a
   15-day objection period, and the provisions that applied them by analogy.
7. Art. 32: the institution to which miners may apply; Art. 33: information on the period of
   benefits already provided, used for the maximum period of Art. 35(4) of the Regulation.
8. Art. 34: refund to the person of expenses paid during a stay when the formalities could not
   be completed: at the rates of the institution of the place of stay (para. 1), at the rates of
   the competent institution with the person's agreement under the ceiling (para. 4) or where
   the State of stay has no rates (para. 5, two versions), never above the expenses incurred;
   the transfer by the institution of stay under a waiver or lump-sum agreement (para. 2), the
   advance (para. 3); for a pensioner the refunding institution is that of the place of
   residence.

## Comparison with Regulation (EC) No 987/2009

The successor rules are Arts. 22 to 32 of Regulation 987/2009, in
`EuLawLean/Social/SicknessProcedure.lean`, whose types are reused. They agree on:
* the binding effect of the findings on incapacity unless the competent institution has the
  person examined by its own doctor (Art. 18(4) and (5) read in Rindone and Paletta; Art. 27(6)
  and (8) of 987/2009: `binding_same_as_987`);
* the amount of each refund route, and the lawfulness of the routes at the rates of the State of
  stay and, since 1 September 2001, of the route of Art. 34(5) (`refund34_eq_987`,
  `lawful34_imp_987`, `para5_same_from_2001`); the advance (`advance_same`).
They differ:
* validity: a statement of a German, French, Italian or Portuguese institution lapses after one
  year, a seasonal statement at the end of the season; the document of Art. 24(2) of 987/2009
  stays valid until its cancellation (`valid_implies_987` and the tests);
* time limits: Art. 18(1) and (3) fix three days for the application to the institution of
  residence, for the examination and for the report; Art. 27(2) of 987/2009 leaves the time limit
  to the competent State and Art. 27(5) provides for checks only at the request of the competent
  institution (tests); Art. 18(4) has no counterpart;
* the prior notice of Art. 17(7) until 31 May 2004 (987/2009 has none: `no_notice_after_2004`);
* Art. 34 applies only where the formalities could not be completed during the stay
  (`no_refund_if_formalities_done`); Art. 25(4) and (5) of 987/2009 need only that the person bore
  the costs. Art. 34 has no direct refund by the institution of the place of stay (Art. 25(4) of
  987/2009, `no_stay_institution_route`); Art. 34(4) needs the expenses to stay under the ceiling
  fixed by the Administrative Commission, Art. 25(6) does not (`ceiling_differs`);
* the institution refunding a pensioner (and issuing his stay document, Art. 31(1)) is that of
  the place of residence; under Arts. 25(1) and (5) of 987/2009 with Art. 27(4) of Regulation
  (EC) No 883/2004 it is the competent institution bearing the cost
  (`pensioner_refunder_differs`). This compares the institution that pays the person, not the
  final burden, which the refunds between institutions (Arts. 93 to 95, not modelled) may shift;
* for a pension claimant who does not present the statement of Art. 28 the text is silent;
  under Art. 24(1) and (3) of 987/2009 the institution of residence may request the document
  (`claimant_fallback_differs`);
* Arts. 19 and 25 have no counterpart in Arts. 22 to 32 of 987/2009.

## Case law

Operative parts read on CELLAR on 13 December 2026:
* Case 22/86 Rindone, 12 March 1987 (CELEX 61986CJ0022), Art. 18 in its original version: if
  the competent institution does not have the person examined by a doctor of its choice
  (para. 5), it is bound in fact and in law by the findings of the institution of the place of
  residence on the commencement and duration of the incapacity (point 1), even if the person did
  not apply with a certificate under para. 1 or the institution of residence missed the time
  limits of para. 3 (point 2); the doctor of its choice may be in the State of residence
  (point 3).
* Case C-45/90 Paletta I, 3 June 1992 (CELEX 61990CJ0045), Art. 18(1) to (4): the same binding
  effect applies to an employer acting as competent institution.
* Case C-206/94 Paletta II, 2 May 1996 (CELEX 61994CJ0206): that reading does not bar an employer
  from adducing evidence of abuse (point 2); abuse is a question for the national court, not
  modelled.
* Case C-326/00 IKA, 25 February 2003 (CELEX 62000CJ0326), Art. 31 of the Regulation and Arts. 31
  and 93 of 574/72 in the versions before Regulation 631/2004: no condition of sudden illness and
  no authorisation for benefits during a stay (points 1, 2, 5); where the institution of stay
  wrongly refused them, the institution of the place of residence reimburses the person directly
  at a level equivalent to that of Art. 31 (point 4).
* Case C-193/03 Bosch, 14 October 2004 (CELEX 62003CJ0193), Art. 34 in the version before
  Regulation 1386/2001: Art. 34 does not preclude a fund from reimbursing in full, under national
  rules, small expenses incurred during a stay (operative part); the scheme of Art. 34 applies
  only in the alternative, when the formalities could not be completed (paras. 17 and 20).
* Case C-145/03 Keller, 12 April 2005 (CELEX 62003CJ0145), Art. 22(1) and (3) of 574/72: the
  competent institution that issued the form is bound by the findings of the doctors of the State
  of stay during its validity (point 1, cited, not modelled further: see `OldSicknessBenefits`).
* Case C-156/01 Van der Duin, 3 July 2003 (CELEX 62001CJ0156): the authorisation of Art. 22(1)(c)
  of the Regulation for a pensioner registered under Art. 28 is issued by the institution of the
  place of residence (point 2), cited for Art. 22(3) of 574/72.
In the interpretation metadata of CELLAR no judgment interprets Arts. 25 to 32 of 987/2009 other
than Art. 26 (Case C-777/18 WO), nor Arts. 16, 17, 19, 19a, 21, 23 to 30, 32 and 33 of 574/72;
the judgments that only cite 574/72 were not all screened.

## Assumptions (also stated at each definition)

* Regulation 1182/71 governs the periods of 574/72, a Council act: three days run from the day
  after the event and end at the end of the third day, extended to the next working day under
  Art. 3(4) and to a second working day under Art. 3(5); the public holidays are those of the
  Member State where the act is done (an input). For validity periods (one year, 12 months)
  Art. 3(4) is not applied, as `OldSicknessBenefits` does for the four months of Art. 18(2) of
  the Regulation: a validity is not a time limit for an act.
* Art. 26(4) and (5) and Art. 26(2), second subparagraph, do not say from when their three days
  run: from the commencement of the incapacity, the receipt of the certificate and the day the
  conditions cease to be satisfied.
* Art. 17(3) governs a seasonal worker's statement also when it is issued by a German, French,
  Italian or Portuguese institution.
* Art. 25: without the statement or the civil status documents, Art. 23(3) of the Regulation is
  not applied, and only the members resident in the competent State count.
* Art. 17(7), last sentence ("notification of its objection ... shall be unnecessary", in French
  "il n'y a pas lieu de notifier l'opposition motivée") is read as: where the costs are repaid in
  a lump sum, the institution of residence has no objection to wait for and grants at once.
* Art. 34(1) is silent on a cap; the refund at the rates of the place of stay is read as never
  exceeding the expenses (a refund of expenses). Art. 34(4) is a derogation inside Art. 34, so it
  also needs the formalities not to have been completed. The earlier Art. 34(5) said "State of
  residence"; it is read as the State of stay, as the 2001 text says.
* Art. 34(1) lists the formalities of Arts. 21, 23 and 31 (and the deleted Art. 20): stays of
  workers, members of their families and pensioners. Read literally, the unemployed person of
  Art. 26 is not listed (`coveredBy34`).
* Art. 34 for a pensioner: the "competent institution" that refunds is the institution of the
  place of residence, which issues the document (Art. 31(1)) and bears the cost (Art. 31(1)(a)
  of the Regulation), as IKA, point 4, holds for the direct reimbursement after a wrongful refusal.
* Art. 32: paragraph 1 applies where the miners' scheme is not more advantageous.

## Not modelled

The refunds between institutions (Arts. 93 to 95, cited by Art. 34(2) only for the transfer of
the amount refunded), the forms (E 104, E 106, E 111, E 112, E 121 and the others), the Annexes,
the Decisions of the Administrative Commission (the lump sum of Art. 17(7) and the ceiling of
Art. 34(4) are inputs), the information duties of Arts. 17(4) and (8), 28(2), 29(3) and (5) and
30(3) to (5) beyond their addressees, Art. 17(9) and its applications by analogy (agreements
between Member States), the method of payment of Art. 18(8), the abuse of Paletta II, national
rates and time limits (inputs), and the earlier versions of the Chapter other than those named
above.
-/

namespace EuLaw.Social.OldSicknessProcedure

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social
open EuLaw.Social.SicknessProcedure (Institution StayCosts Route)

/-! ## Dates of the amendments -/

/-- Art. 5 of Regulation (EC) No 631/2004: in force on 1 June 2004. -/
def reg631Date : Date := ⟨2004, 6, 1⟩

/-- Regulation (EEC) No 1249/92 (OJ L 136, 19.5.1992), Art. 3(1): in force on the first day of
    the month following its publication, 1 June 1992. -/
def reg1249Date : Date := ⟨1992, 6, 1⟩

/-- Regulation (EC) No 1386/2001 (OJ L 187, 10.7.2001): in force on the first day of the second
    month following its publication, 1 September 2001. -/
def reg1386Date : Date := ⟨2001, 9, 1⟩

/-- Art. 17(6) and (7), and their application by analogy, are in force on the date (before
    1 June 2004). -/
def priorNoticeInForce (d : Date) : Bool := decide (d < reg631Date)

/-! ## Certified statements and documents (Arts. 16, 17, 19a, 21, 22, 25 to 31) -/

/-- The procedures of the Chapter that turn on a certified statement or document. -/
inductive Formality where
  /-- Art. 16: periods of insurance for the aggregation of Art. 18 of the Regulation. -/
  | art16
  /-- Art. 17: registration in the State of residence (Art. 19 of the Regulation). -/
  | art17
  /-- Art. 19a: members of the family staying in the competent State (Art. 21 of the
      Regulation). -/
  | art19a
  /-- Art. 21: stay in another Member State (Art. 22(1)(a)(i) of the Regulation); Art. 23 for the
      members of the family. -/
  | art21
  /-- Art. 22: return or transfer of residence (Art. 22(1)(b)(i)) and, by para. 3, treatment in
      another Member State (Art. 22(1)(c)(i)); Art. 23 for the members of the family. -/
  | art22
  /-- Art. 25: members of the family counted for the cash benefits (Art. 23(3)). -/
  | art25
  /-- Art. 26(1): benefits in kind of an unemployed person seeking work (Art. 25(1)(a), (1a)). -/
  | art26_1
  /-- Art. 26(1a): cash benefits of that unemployed person (Art. 25(1)(b)). -/
  | art26_1a
  /-- Art. 27: members of the family of an unemployed person residing elsewhere (Art. 25(3)). -/
  | art27
  /-- Art. 28: pension claimants (Art. 26 of the Regulation). -/
  | art28
  /-- Art. 29: pensioners (Arts. 28 and 28a of the Regulation). -/
  | art29
  /-- Art. 30: members of the family of a pensioner residing in another Member State (Art. 29). -/
  | art30
  /-- Art. 31: pensioners and members of their families during a stay (Art. 31). -/
  | art31
  deriving DecidableEq, Repr

/-- Who receives the statement or document. -/
inductive Holder where
  | institution (i : Institution)
  /-- Since 1 June 2004 the stay document is presented directly to the care provider. -/
  | careProvider
  deriving DecidableEq, Repr

/-- Arts. 16(1), 17(1), 19a(1), 21(1), 22(1), 25(1), 26(1) and (1a), 27, 28(1), 29(1), 30(1) and
    31(1): the institution or provider to which the person presents the statement or document.
    In Art. 19a the "institution at the place of stay" is in the competent State. -/
def holder : Formality → Holder
  | .art16 | .art25 => .institution .competent
  | .art17 | .art22 | .art27 | .art28 | .art29 | .art30 => .institution .placeOfResidence
  | .art19a | .art26_1a => .institution .placeOfStay
  | .art21 | .art26_1 | .art31 => .careProvider

/-- The institutions that issue statements. -/
inductive Issuer where
  | competent
  /-- The institution of the place of residence of the person concerned (for members of the
      family, of their own residence). -/
  | residence
  /-- Art. 16(2): the institution or institutions of the Member State to whose legislation the
      person was last subject. -/
  | lastLegislation
  /-- Art. 28(1): the institution of the other Member State responsible for benefits in kind. -/
  | otherStateInKind
  /-- Arts. 29(2) and 30(1): an institution responsible for paying the pension or, where
      appropriate, the institution empowered to determine entitlement to benefits in kind. -/
  | pensionInstitution
  deriving DecidableEq, Repr

/-- The issuer of each statement or document. Art. 19a(1): the institution of the place of
    residence of the members of the family; Art. 25(2): that of the members of the family;
    Art. 31(1):
    that of the pensioner (of the members of the family if they reside elsewhere, para. 3); Art. 27
    applies Art. 17 by analogy. For Arts. 21 and 22 applied to separate families by Art. 23,
    second paragraph, see `familyIssuer`. -/
def issuer : Formality → Issuer
  | .art16 => .lastLegislation
  | .art17 | .art21 | .art22 | .art26_1 | .art26_1a | .art27 => .competent
  | .art19a | .art25 | .art31 => .residence
  | .art28 => .otherStateInKind
  | .art29 | .art30 => .pensionInstitution

/-- What the text provides when the person does not present the statement or document. -/
inductive Fallback where
  /-- The institution that should receive it obtains it from the issuer. -/
  | receiverObtains
  /-- The person contacts the institution of the place of stay, which requests a certified
      statement from the issuer. -/
  | stayInstitutionRequests
  /-- The text provides nothing. -/
  | silent
  deriving DecidableEq, Repr

/-- The fallback of each procedure:
    * the receiving institution obtains the statement: Arts. 16(2), 17(1), 19a(1) ("shall contact
      the institution of the place of residence"), 26(1a), 27 (Art. 17 by analogy), 29(2) and
      30(1);
    * the institution of stay requests it: Arts. 21(1), 26(1) and 31(1);
    * silent: Art. 22(1) (which only allows the statement to be issued after departure for force
      majeure, `lateIssueAllowed`), Art. 25 (which allows civil status documents instead, para. 3)
      and Art. 28. -/
def fallback : Formality → Fallback
  | .art16 | .art17 | .art19a | .art26_1a | .art27 | .art29 | .art30 => .receiverObtains
  | .art21 | .art26_1 | .art31 => .stayInstitutionRequests
  | .art22 | .art25 | .art28 => .silent

/-- The institution that obtains the missing statement; `none` where the text is silent. -/
def requester (f : Formality) : Option Institution :=
  match fallback f, holder f with
  | .receiverObtains, .institution i => some i
  | .receiverObtains, .careProvider => none
  | .stayInstitutionRequests, _ => some .placeOfStay
  | .silent, _ => none

/-- Art. 22(1), last sentence: the statement may, at the request of the person, be issued after
    departure if, for reasons of force majeure, it cannot be drawn up beforehand. -/
def lateIssueAllowed (f : Formality) (forceMajeure : Bool) : Bool := f == .art22 && forceMajeure

/-- The absence of the statement is remedied by an institution in every procedure except those
    of Arts. 22, 25 and 28. -/
theorem no_requester_iff (f : Formality) :
    requester f = none ↔ f = .art22 ∨ f = .art25 ∨ f = .art28 := by
  cases f <;> decide

/-- Since 1 June 2004 the stay documents (Arts. 21, 26(1) and 31) go to the care provider, and the
    institution of stay steps in only when the person cannot present them. -/
theorem stay_documents_to_provider (f : Formality) (h : holder f = .careProvider) :
    requester f = some .placeOfStay := by
  cases f <;> simp_all [holder, requester, fallback]

/-- Art. 24(1) and (3) of Regulation 987/2009: the document certifying the right of a pension
    claimant (Art. 22 of Regulation 883/2004) in the State of residence is issued upon request of
    the person or of the institution of the place of residence. -/
def claimantRequester987 : Option Institution := some .placeOfResidence

/-- Art. 28 of 574/72 is silent on a pension claimant without the statement; Art. 24(1) and (3) of
    Regulation 987/2009 let the institution of residence request the document. -/
theorem claimant_fallback_differs : requester .art28 = none ∧ claimantRequester987 ≠ none := by
  decide

/-- Arts. 21(1), 26(1) and 31(1) in the version in force until 31 May 2004
    (`01972R0574-20031111`): the statement was presented to the institution of the place of stay
    (for Art. 26(1), the sickness institution of the place where the unemployed person had gone),
    which obtained it from the issuer if the person did not present it. The other procedures did
    not change on 1 June 2004 as far as holder and fallback go. -/
def holderOn (d : Date) (f : Formality) : Holder :=
  if decide (d < reg631Date) && holder f == .careProvider then .institution .placeOfStay
  else holder f

/-- The fallback on the date: see `holderOn`. -/
def fallbackOn (d : Date) (f : Formality) : Fallback :=
  if decide (d < reg631Date) && holder f == .careProvider then .receiverObtains else fallback f

/-- Before 1 June 2004 a stay statement went to the institution of the place of stay, which
    obtained it itself when missing; since then the document goes to the care provider. -/
theorem stay_statement_before_2004 (d : Date) (f : Formality) (hd : d < reg631Date)
    (h : holder f = .careProvider) :
    holderOn d f = .institution .placeOfStay ∧ fallbackOn d f = .receiverObtains := by
  simp [holderOn, fallbackOn, hd, h]

/-- From 1 June 2004 `holderOn` and `fallbackOn` are the current text. -/
theorem holderOn_from_2004 (d : Date) (f : Formality) (hd : reg631Date ≤ d) :
    holderOn d f = holder f ∧ fallbackOn d f = fallback f := by
  have : ¬ d < reg631Date := fun h' => absurd (Nat.lt_of_lt_of_le h' hd) (Nat.lt_irrefl _)
  simp [holderOn, fallbackOn, this]

/-- Art. 23, second paragraph, with Art. 22(3), second subparagraph, of the Regulation: for the
    members of the family residing in a Member State other than that of the insured person, the
    institution of their residence is the competent institution for Arts. 21 and 22; it issues
    their documents. Otherwise the competent institution issues them. This is the institution of
    Art. 22(3)(b) of the Regulation (`OldSicknessBenefits.authorisingInstitution`). -/
def familyIssuer (c : OldSicknessBenefits.Case) : MemberState :=
  OldSicknessBenefits.authorisingInstitution c

/-- Arts. 21 and 23: the issuer of the stay document is the institution on whose behalf the
    benefits of Art. 22 of the Regulation are provided (the one that bears their cost). -/
theorem familyIssuer_onBehalf (c : OldSicknessBenefits.Case) (p : OldSicknessBenefits.Provision)
    (h : OldSicknessBenefits.art22 c = some p) : p.onBehalf = familyIssuer c := by
  unfold OldSicknessBenefits.art22 at h
  unfold familyIssuer OldSicknessBenefits.authorisingInstitution
  split at h
  · split at h
    · rename_i hs
      simp only [Option.some.injEq] at h
      subst h
      simp [hs]
    · rename_i hs
      simp only [Option.some.injEq] at h
      subst h
      simp [hs]
  · simp at h

/-! ## Validity of the statements (Arts. 17(2) and (3), 25(2), 26(2), 27, 29(2) and 30(1)) -/

/-- Arts. 17(2), second sentence, and 30(1): statements issued by a German, French, Italian or
    Portuguese institution are valid only for one year following their issue and must be
    renewed every year. -/
def annualRenewal (s : MemberState) : Bool := s == .DE || s == .FR || s == .IT || s == .PT

/-- A certified statement of entitlement for registration in the State of residence (Arts. 17
    and 30). -/
structure Statement where
  /-- The Member State of the issuing institution. -/
  issuer : MemberState
  issued : Date
  /-- The date on which the institution of the place of residence receives notification of its
      cancellation. -/
  cancellationNotified : Option Date := none
  /-- Art. 17(3): for a seasonal worker, the last day of the expected duration of the seasonal
      work. -/
  seasonEnd : Option Date := none
  deriving DecidableEq, Repr

/-- The last day of a validity of one year (or 12 months) from `issued`: Art. 3(1) and (2)(c) of
    Regulation 1182/71, without Art. 3(4) (assumption: a validity is not a time limit for an
    act). -/
def yearEnd (issued : Date) : Nat := Reg1182_71.Period.lastDay issued (.months 12)

/-- The statement has not been cancelled by the date. -/
def notCancelled (s : Statement) (d : Date) : Bool :=
  match s.cancellationNotified with
  | none => true
  | some c => decide (d < c)

/-- Arts. 17(2) and (3) and 30(1): the statement is valid from its issue until the institution of
    residence is notified of its cancellation; for a seasonal worker, for the expected duration of
    the seasonal work (assumption: para. 3 governs also for the four States of para. 2); otherwise,
    if issued by a German, French, Italian or Portuguese institution, for one year. -/
def statementValid (s : Statement) (d : Date) : Bool :=
  decide (s.issued ≤ d) && notCancelled s d &&
    match s.seasonEnd with
    | some e => decide (d ≤ e)
    | none => !annualRenewal s.issuer || decide (d.toDays ≤ yearEnd s.issued)

/-- The same document under Art. 24 of Regulation 987/2009. -/
def Statement.to987 (s : Statement) : SicknessProcedure.ResidenceDocument :=
  { issued := s.issued, cancellationNotified := s.cancellationNotified }

/-- Every statement valid under 574/72 is valid as a document under Art. 24(2) of 987/2009, which
    knows neither the annual renewal nor the seasonal limit. -/
theorem valid_implies_987 (s : Statement) (d : Date) (h : statementValid s d = true) :
    SicknessProcedure.documentValid s.to987 d = true := by
  unfold statementValid notCancelled at h
  unfold SicknessProcedure.documentValid Statement.to987
  cases hc : s.cancellationNotified <;> simp_all

/-- Outside the four States of Art. 17(2) and seasonal work, the two Regulations agree. -/
theorem valid_same_987 (s : Statement) (d : Date) (h1 : annualRenewal s.issuer = false)
    (h2 : s.seasonEnd = none) :
    statementValid s d = SicknessProcedure.documentValid s.to987 d := by
  unfold statementValid notCancelled SicknessProcedure.documentValid Statement.to987
  cases hc : s.cancellationNotified <;> simp [h1, h2]

/-- Art. 25(2): the statement on the members of the family is valid for the 12 months following
    its issue; a renewal is valid from the date of renewal. `dates` lists the issue and the
    renewals. -/
def familyStatementValid (dates : List Date) (d : Date) : Bool :=
  dates.any fun r => decide (r ≤ d) && decide (d.toDays ≤ yearEnd r)

/-- Art. 25(2): a renewal never shortens the validity. -/
theorem renewal_keeps (dates : List Date) (r d : Date) (h : familyStatementValid dates d = true) :
    familyStatementValid (r :: dates) d = true := by
  simp only [familyStatementValid, List.any_cons] at h ⊢
  rw [h, Bool.or_true]

/-- Arts. 26(2), second subparagraph, and 27: the statement of an unemployed person is valid for
    the period of Art. 69(1)(c) of the Regulation (`art69End`, an input), for as long as the
    conditions are fulfilled. -/
def unemployedStatementValid (issued art69End : Date) (conditionsFulfilled : Bool) (d : Date) :
    Bool :=
  conditionsFulfilled && decide (issued ≤ d) && decide (d ≤ art69End)

/-- Art. 29(2): how a pensioner is registered with the institution of residence. -/
inductive Registration where
  /-- On the certified statement. -/
  | onStatement
  /-- Provisionally, in the light of the documentary evidence accepted, while waiting for the
      statement; `statementIssued` says whether the institution responsible for the benefits in
      kind has since issued it. -/
  | provisional (statementIssued : Bool)
  deriving DecidableEq, Repr

/-- Art. 29(2), last sentence: a provisional registration binds the institution responsible for
    the payment of benefits in kind only if that institution has issued the statement. -/
def bindsPayer : Registration → Bool
  | .onStatement => true
  | .provisional issued => issued

/-- Art. 29(2): a provisional registration without the statement never binds the payer. -/
theorem provisional_not_binding : bindsPayer (.provisional false) = false := rfl

/-! ## Members of the family counted for cash benefits (Art. 25) -/

/-- Art. 25(1) and (3) with Art. 23(3) of the Regulation: the members of the family resident in
    another Member State count as if resident in the competent State once the person has
    submitted a valid statement, or the civil status documents the competent institution required
    instead (`proved`); otherwise (assumption) only the members resident in the competent State
    count. The list gives the State of residence of each member. -/
def countedMembers (competent : MemberState) (members : List MemberState) (proved : Bool) : Nat :=
  if proved then OldSicknessBenefits.familyCount23 members
  else OldSicknessBenefits.residentCount competent members

/-- Art. 25: once proved, the count is that of Art. 23(3) of the Regulation. -/
theorem counted_proved (c : MemberState) (m : List MemberState) :
    countedMembers c m true = OldSicknessBenefits.familyCount23 m := rfl

/-- Art. 25: the proof never lowers the count. -/
theorem counted_mono (c : MemberState) (m : List MemberState) (p : Bool) :
    countedMembers c m p ≤ countedMembers c m true := by
  cases p
  · exact OldSicknessBenefits.familyCount23_ge c m
  · exact Nat.le_refl _

/-! ## Cash benefits: time limits (Arts. 18, 24 and 26) -/

/-- The acts that the Chapter requires within three days, with the event from which the three days
    run. -/
inductive ThreeDayAct where
  /-- Art. 18(1), and Art. 24 for a stay: the person applies to the institution of the place of
      residence (or stay); from the commencement of the incapacity for work. -/
  | application
  /-- Art. 18(3): the institution of residence has the person medically examined; from the day the
      person applied to it. -/
  | examination
  /-- Art. 18(3): it forwards the report to the competent institution; from the examination. -/
  | report
  /-- Art. 26(4): the unemployed person sends the certificate of incapacity to the sickness
      institution of the place where he has gone; from the commencement (assumption). -/
  | unemployedCertificate
  /-- Art. 26(5): that institution notifies the commencement and end of the incapacity to the
      competent sickness institution and to the employment institution; from the receipt of the
      certificate (assumption). -/
  | unemployedNotice
  /-- Art. 26(2), second subparagraph: the unemployment institution of the place where the person
      has gone informs the sickness institution that the conditions are no longer satisfied; from
      the day they cease (assumption). -/
  | conditionsCeased
  /-- Art. 17(6), until 31 May 2004: notice of hospitalisation to the competent institution; from
      the day the institution of residence became aware of it. -/
  | hospitalisation
  deriving DecidableEq, Repr

/-- The last day of a three-day time limit from `event`, under Arts. 3(1), (2)(b), (4) and (5) of
    Regulation 1182/71, with the public holidays `hol` of the Member State where the act is done
    (an input). -/
def threeDayLimit (hol : List Date) (event : Date) : Nat :=
  Reg1182_71.periodEnd hol event (.days 3)

/-- The act done on `done` respects the three-day limit running from `event`. -/
def inThreeDays (hol : List Date) (event done : Date) : Bool :=
  decide (done.toDays ≤ threeDayLimit hol event)

/-- The events of a case of incapacity from which the three days run. -/
structure Events where
  commenced : Date
  /-- The day the person applied to the institution of residence (Art. 18(3)). -/
  applied : Date
  /-- The day of the medical examination (Art. 18(3)). -/
  examined : Date
  /-- The day the sickness institution of the place where an unemployed person has gone received
      the certificate (Art. 26(5)). -/
  certificateReceived : Date
  /-- The day the conditions of Art. 69(1) of the Regulation ceased (Art. 26(2)). -/
  conditionsCeased : Date
  /-- The day the institution of residence became aware of a hospitalisation (Art. 17(6)). -/
  aware : Date
  deriving DecidableEq, Repr

/-- The event from which each three-day limit runs (see `ThreeDayAct`). -/
def ThreeDayAct.event (e : Events) : ThreeDayAct → Date
  | .application | .unemployedCertificate => e.commenced
  | .examination => e.applied
  | .report => e.examined
  | .unemployedNotice => e.certificateReceived
  | .conditionsCeased => e.conditionsCeased
  | .hospitalisation => e.aware

/-- The last day for an act. -/
def deadline (hol : List Date) (e : Events) (a : ThreeDayAct) : Nat :=
  threeDayLimit hol (a.event e)

/-- Art. 26(4), read as running from the commencement: the unemployed person has the same three
    days as an employed person under Art. 18(1). -/
theorem unemployed_same_days (hol : List Date) (e : Events) :
    deadline hol e .unemployedCertificate = deadline hol e .application := rfl

/-- Art. 18(3): the report is due no earlier than six days after the application when the
    examination takes the full three days. -/
theorem report_after_application (hol : List Date) (e : Events)
    (hx : e.examined.toDays = deadline hol e .examination) :
    e.applied.toDays + 6 ≤ deadline hol e .report := by
  have h1 : e.applied.toDays + 3 ≤ deadline hol e .examination :=
    Reg1182_71.days_le_periodEnd hol e.applied 3
  have h2 : e.examined.toDays + 3 ≤ deadline hol e .report :=
    Reg1182_71.days_le_periodEnd hol e.examined 3
  omega

/-- Regulation 1182/71: the three days never end before the third day after the event. -/
theorem threeDayLimit_ge (hol : List Date) (event : Date) :
    event.toDays + 3 ≤ threeDayLimit hol event :=
  Reg1182_71.days_le_periodEnd hol event 3

/-- Regulation 1182/71, Art. 3(4): the three days never end on a Saturday, a Sunday or a public
    holiday. -/
theorem threeDayLimit_working (hol : List Date) (event : Date) :
    Reg1182_71.isWorkingDay hol (threeDayLimit hol event) = true :=
  Reg1182_71.periodEnd_isWorking hol event _

/-- Art. 18(1) and (2): the last day for applying to the institution of residence: three days from
    the commencement of the incapacity; where the doctors there do not issue certificates, the
    time limit of the legislation of that institution (`nationalLimit`, an input). -/
def applicationDeadline (hol : List Date) (commenced : Date) (doctorsIssue : Bool)
    (nationalLimit : Date) : Nat :=
  if doctorsIssue then threeDayLimit hol commenced else nationalLimit.toDays

/-- Art. 18(1) and Art. 24: the documents the person submits. -/
inductive Document where
  /-- A notification of having ceased work. -/
  | ceasedWork
  /-- A certificate of incapacity for work issued by the doctor providing treatment. -/
  | incapacityCertificate
  deriving DecidableEq, Repr

/-- Art. 18(1): a notification of having ceased work or, if the legislation of the competent
    institution or of the institution of residence so provides (`certificateLaw`), a certificate of
    incapacity. Art. 24: during a stay, a person who does not work in the State of stay need not
    submit the notification, without prejudice to the certificate. -/
def documentsRequired (stay workingThere certificateLaw : Bool) : List Document :=
  if certificateLaw then [.incapacityCertificate]
  else if stay && !workingThere then [] else [.ceasedWork]

/-- Art. 24: the certificate is still required during a stay whenever the law provides for it. -/
theorem certificate_kept_in_stay (w : Bool) :
    documentsRequired true w true = [.incapacityCertificate] := rfl

/-! ## Cash benefits: findings and decisions (Arts. 18(4) to (6) and 26(6) and (7)) -/

/-- A finding on an incapacity for work: its first and last days. -/
structure Finding where
  first : Date
  last : Date
  deriving DecidableEq, Repr

/-- An incapacity for work of a person residing (or staying) outside the competent State. -/
structure Incapacity where
  commenced : Date
  /-- The date on which the person applied to the institution of residence. -/
  applied : Date
  /-- The date of the examination arranged by that institution. -/
  examined : Option Date := none
  /-- The date on which it forwarded the report. -/
  reportSent : Option Date := none
  /-- The findings of the institution of residence (Art. 18(2) to (4)). -/
  residenceFinding : Option Finding
  /-- Art. 18(5): the findings of a doctor chosen by the competent institution, if it has the
      person examined. -/
  ownDoctorFinding : Option Finding := none
  deriving DecidableEq, Repr

/-- Art. 18(3): the examination and the report were within their three days. -/
def institutionInTime (hol : List Date) (c : Incapacity) : Bool :=
  match c.examined, c.reportSent with
  | some e, some r => inThreeDays hol c.applied e && inThreeDays hol e r
  | _, _ => false

/-- Arts. 18(4) and (5), as read in Rindone (points 1 and 2) and Paletta I: the findings that bind
    the competent institution on the commencement and duration of the incapacity: those of a
    doctor of its choice if it had the person examined, otherwise those of the institution of
    residence, whether or not the time limits of Art. 18(1) and (3) were respected. Abuse
    (Paletta II) is for the national court and is not modelled. -/
def bindingFinding (c : Incapacity) : Option Finding :=
  match c.ownDoctorFinding with
  | some f => some f
  | none => c.residenceFinding

/-- Rindone, point 2: the binding effect does not depend on the dates on which the person applied
    or the institution of residence examined and reported. -/
theorem binding_ignores_time_limits (c : Incapacity) (a : Date) (e r : Option Date) :
    bindingFinding { c with applied := a, examined := e, reportSent := r } = bindingFinding c :=
  rfl

/-- Art. 18(5) and Rindone, point 1: a doctor of the competent institution's choice displaces the
    findings of the institution of residence. -/
theorem own_doctor_prevails (c : Incapacity) (f : Finding) (h : c.ownDoctorFinding = some f) :
    bindingFinding c = some f := by
  simp [bindingFinding, h]

/-- Art. 27(6) and (8) of Regulation 987/2009: the certificate drawn up in another Member State on
    the basis of the medical findings has the same legal value as one drawn up in the competent
    State, and the competent institution may have the person examined by a doctor of its
    choice. -/
def bindingFinding987 (certificate ownDoctor : Option Finding) : Option Finding :=
  match ownDoctor with
  | some f => some f
  | none => certificate

/-- The binding effect is the same under the two implementing Regulations. -/
theorem binding_same_as_987 (c : Incapacity) :
    bindingFinding c = bindingFinding987 c.residenceFinding c.ownDoctorFinding := rfl

/-- Art. 18(4): a notification by the institution of residence that the person is fit to resume
    work is a decision taken on behalf of the competent institution, without prejudice to the
    decision of the competent institution under para. 6 (`competentDecided`). Regulation
    987/2009 has no counterpart: under its Art. 27(9) the competent institution decides. -/
def fitnessNoticeIsDecision (competentDecided : Bool) : Bool := !competentDecided

/-- Art. 26(6): the institution that decides on the extension of the period of Art. 25(4) of the
    Regulation for a sick unemployed person: the competent sickness institution, on the opinion
    and the medical report of the institution of the place where the person has gone. -/
def extensionDecidedBy : Institution := .competent

/-- Art. 26(7): the paragraphs of Art. 18 that apply by analogy to unemployed persons: (2) to (6),
    (8) and (9), not (1) (replaced by the three days of Art. 26(4)) nor (7). -/
def art18ParasForUnemployed : List Nat := [2, 3, 4, 5, 6, 8, 9]

/-! ## Frontier workers (Art. 19) -/

/-- Art. 19: for frontier workers and the members of their families, medicinal products,
    bandages, spectacles and small appliances may be issued, and laboratory analyses and tests
    carried out, only in the Member State where they were prescribed, under its legislation,
    unless the legislation of the competent institution or an agreement between the Member States
    or their competent authorities is more favourable. Arts. 22 to 32 of Regulation 987/2009 have
    no such rule. -/
def frontierMayObtain (prescribedIn obtainedIn : MemberState) (moreFavourable : Bool) : Bool :=
  obtainedIn == prescribedIn || moreFavourable

/-- Art. 19: without a more favourable rule, a prescription is not filled across the border. -/
theorem frontier_no_cross_border (a b : MemberState) (h : a ≠ b) :
    frontierMayObtain a b false = false := by
  simp [frontierMayObtain, Ne.symm h]

/-! ## Prior notice of costly benefits in kind (Art. 17(6) and (7), until 31 May 2004) -/

/-- Art. 17(6), until 31 May 2004: the last day for the notice of hospitalisation (three days from
    the day the institution of residence became aware of it); `none` where the costs are repaid
    in a lump sum, or from 1 June 2004. -/
def hospitalisationNoticeBy (hol : List Date) (d aware : Date) (lumpSum : Bool) : Option Nat :=
  if priorNoticeInForce d && !lumpSum then some (threeDayLimit hol aware) else none

/-- A decision of the institution of residence (or stay) on a benefit in kind. -/
structure CostlyBenefit where
  /-- The likely or actual cost. -/
  cost : Nat
  /-- The lump sum fixed and periodically reviewed by the Administrative Commission (an input). -/
  threshold : Nat
  extremeUrgency : Bool := false
  /-- The costs of benefits in kind are repaid in a lump sum to the institution of residence. -/
  lumpSumRefund : Bool := false
  /-- The day on which the prior notice is sent. -/
  noticeSent : Date
  /-- The day on which the competent institution raised a reasoned objection, if it did. -/
  objection : Option Date := none
  deriving DecidableEq, Repr

/-- Art. 17(7): what happens to the decision. -/
inductive NoticeOutcome where
  /-- No prior notice is required: the benefit is granted. -/
  | noNotice
  /-- Extreme urgency: the benefit is granted and the competent institution informed forthwith. -/
  | grantAndInform
  /-- Lump-sum refund: notice, no objection to wait for (assumption). -/
  | grantWithoutObjection
  /-- No timely objection: granted at the end of the 15 days (day number). -/
  | grantAfter (day : Nat)
  /-- A reasoned objection within the 15 days. -/
  | objected
  deriving DecidableEq, Repr

/-- Art. 17(7): the 15 days for the objection, from the day the notice is sent, under Regulation
    1182/71 with the public holidays of the competent institution's State (an input). -/
def objectionEnd (hol : List Date) (b : CostlyBenefit) : Nat :=
  Reg1182_71.periodEnd hol b.noticeSent (.days 15)

/-- Art. 17(7), in the version in force until 31 May 2004 (`d` is the date of the decision): the
    institution of residence notifies the competent institution in advance of any decision on a
    benefit whose likely or actual cost exceeds the lump sum; the competent institution has 15
    days from the sending to object with reasons; without an objection the benefit is granted. In
    extreme urgency the benefit is granted and the competent institution informed forthwith.
    Where the costs are repaid in a lump sum there is no reasoned objection to notify. -/
def priorNotice (hol : List Date) (d : Date) (b : CostlyBenefit) : NoticeOutcome :=
  if !priorNoticeInForce d || decide (b.cost ≤ b.threshold) then .noNotice
  else if b.extremeUrgency then .grantAndInform
  else if b.lumpSumRefund then .grantWithoutObjection
  else match b.objection with
    | some o =>
      if o.toDays ≤ objectionEnd hol b then .objected else .grantAfter (objectionEnd hol b)
    | none => .grantAfter (objectionEnd hol b)

/-- Regulation 631/2004 deleted Art. 17(6) and (7) from 1 June 2004; Regulation 987/2009 has no
    prior notice either: from that date nothing is notified in advance. -/
theorem no_notice_after_2004 (hol : List Date) (d : Date) (b : CostlyBenefit)
    (h : reg631Date ≤ d) : priorNotice hol d b = .noNotice := by
  have : ¬ d < reg631Date := fun h' => absurd (Nat.lt_of_lt_of_le h' h) (Nat.lt_irrefl _)
  simp [priorNotice, priorNoticeInForce, this]

/-- Art. 17(7): an objection raised after the 15 days does not prevent the grant. -/
theorem late_objection_grants (hol : List Date) (d : Date) (b : CostlyBenefit) (o : Date)
    (hd : d < reg631Date) (hc : b.threshold < b.cost) (hu : b.extremeUrgency = false)
    (hl : b.lumpSumRefund = false) (ho : b.objection = some o)
    (hlate : objectionEnd hol b < o.toDays) :
    priorNotice hol d b = .grantAfter (objectionEnd hol b) := by
  have h1 : ¬ b.cost ≤ b.threshold := Nat.not_le.mpr hc
  have h2 : ¬ o.toDays ≤ objectionEnd hol b := Nat.not_le.mpr hlate
  simp [priorNotice, priorNoticeInForce, hd, h1, hu, hl, ho, h2]

/-- Art. 17(7): a granted benefit waits at least 15 days after the notice. -/
theorem grant_waits_15_days (hol : List Date) (b : CostlyBenefit) :
    b.noticeSent.toDays + 15 ≤ objectionEnd hol b :=
  Reg1182_71.days_le_periodEnd hol b.noticeSent 15

/-- Until 31 May 2004, the procedures to which Art. 17(6) and (7) applied, directly or by analogy
    (Arts. 17, 19a(2), 20(5), 21(2), 22(2) and (3), 26(3), 27 and 31(2) in the version of
    `01972R0574-20031111`; Art. 20 is not a `Formality`, being deleted), with the institution
    treated as competent for the notice: that of the residence of the members of the family
    (Art. 19a(2)) or of the pensioner (Art. 31(2)), the competent institution otherwise. From
    1 June 2004 none. -/
def noticeRecipient (d : Date) (f : Formality) : Option Issuer :=
  if priorNoticeInForce d then
    match f with
    | .art17 | .art21 | .art22 | .art26_1 | .art27 => some .competent
    | .art19a | .art31 => some .residence
    | _ => none
  else none

/-! ## Workers in mines (Art. 32) and maximum period (Art. 33) -/

/-- Art. 32: the institutions a worker in mines or similar undertakings, or a member of the
    family, staying or residing outside the competent State may apply to. -/
inductive MinersInstitution where
  /-- The institution responsible for the special scheme for workers in mines. -/
  | minersScheme
  /-- The nearest institution in the State of stay or residence listed in Annex 3, even if it
      administers the scheme for manual workers in the steel industry. -/
  | nearest
  deriving DecidableEq, Repr

/-- Art. 32(1): where the benefits of the steel workers' scheme are equivalent, the person may
    apply to the nearest institution, which provides the benefits. Art. 32(2): where the miners'
    scheme is more advantageous, the person may choose between the institution of that scheme and
    the nearest institution administering the steel workers' scheme (assumption: para. 1 covers
    the other cases). -/
def minersOptions (minersMoreAdvantageous : Bool) : List MinersInstitution :=
  if minersMoreAdvantageous then [.minersScheme, .nearest] else [.nearest]

/-- Art. 32(2), second sentence: the nearest institution applied to must point the person to the
    more advantageous miners' scheme and give the name and address of its institution. -/
def mustPointToMiners (minersMoreAdvantageous : Bool) (applied : MinersInstitution) : Bool :=
  minersMoreAdvantageous && applied == .nearest

/-- Art. 32: the nearest institution is always open to the person. -/
theorem nearest_always_open (b : Bool) : MinersInstitution.nearest ∈ minersOptions b := by
  cases b <;> simp [minersOptions]

/-- Art. 33 with Art. 35(4) of the Regulation: the institution called upon to provide benefits may
    ask the institution of another Member State for the period during which it already provided
    benefits for the same case (`reply`); the period it reports is taken into account against the
    maximum period. -/
def remainingAfterInquiry (maximum here : Nat) (reply : Option Nat) : Nat :=
  OldSicknessBenefits.remaining35 maximum here (reply.getD 0) reply.isSome

/-- Art. 33: without a reply nothing is deducted for the other State. -/
theorem no_reply_no_deduction (m h : Nat) :
    remainingAfterInquiry m h none = OldSicknessBenefits.remaining35 m h 0 false := rfl

/-- Art. 33: the information can only shorten what remains. -/
theorem inquiry_shortens (m h : Nat) (r : Option Nat) :
    remainingAfterInquiry m h r ≤ m - h := by
  unfold remainingAfterInquiry OldSicknessBenefits.remaining35
  cases r <;> simp <;> omega

/-! ## Refund of expenses incurred during a stay (Art. 34) -/

/-- The versions of Art. 34: paras. 1 to 3 only (before 1 June 1992); paras. 4 and 5 added by
    Regulation 1249/92; para. 5 replaced by Regulation 1386/2001 from 1 September 2001. -/
inductive Version34 where
  | original
  | v1992
  | v2001
  deriving DecidableEq, Repr

/-- The version of Art. 34 applicable on the date of the refund decision. -/
def version34 (d : Date) : Version34 :=
  if d < reg1249Date then .original else if d < reg1386Date then .v1992 else .v2001

/-- Art. 34(1): the stays whose formalities it lists: Arts. 21 and 31 (Art. 23 applies Art. 21 to
    the members of the family; Art. 20 is deleted). Read literally, the unemployed person of
    Art. 26 is not listed (assumption). -/
def coveredBy34 : Formality → Bool
  | .art21 | .art31 => true
  | _ => false

/-- The expenses a person paid during a stay. Amounts are inputs fixed by national rates. -/
structure StayExpenses where
  /-- The expenses actually incurred. -/
  incurred : Nat
  /-- Art. 34(1): the amount at the refund rates administered by the institution of the place of
      stay; `none` if the legislation of the State of stay provides for no rates (para. 5). -/
  atStayRates : Option Nat
  /-- Art. 34(4): the amount at the rates administered by the competent institution. -/
  atOwnRates : Nat
  /-- Art. 34(4): it is possible to make a refund in accordance with those rates. -/
  ownRatesAllow : Bool
  /-- Art. 34(4): the level determined by the Administrative Commission (an input). -/
  ceiling : Nat
  /-- Art. 34(1): the formalities could not be completed during the stay. -/
  formalitiesNotCompleted : Bool
  deriving DecidableEq, Repr

/-- Art. 34(1), (4) and (5): the refund routes, all by the competent institution. -/
inductive Route34 where
  /-- Para. 1: at the rates of the institution of the place of stay. -/
  | stayRates
  /-- Para. 4: at the competent institution's rates, with the person's agreement. -/
  | ownRatesAgreed
  /-- Para. 5: at the competent institution's rates where the State of stay has no rates. -/
  | ownRatesNoStayRates
  deriving DecidableEq, Repr

/-- Whether a route is open, in version `v`, `agreed` being the person's agreement.
    * Para. 1: the formalities of Arts. 20(1) and (4), 21, 23 or 31 could not be completed during
      the stay, and the State of stay has rates.
    * Para. 4 (from 1 June 1992), a derogation inside Art. 34 (assumption): own rates that make a
      refund possible, expenses not above the ceiling, and the person's agreement.
    * Para. 5: the State of stay has no rates; from 1 September 2001 own rates without the person's
      agreement; from 1 June 1992 to 31 August 2001 "under the conditions laid down in
      paragraph 4" without the agreement, so within the ceiling. -/
def lawful34 (v : Version34) (e : StayExpenses) (agreed : Bool) : Route34 → Bool
  | .stayRates => e.formalitiesNotCompleted && e.atStayRates.isSome
  | .ownRatesAgreed =>
    e.formalitiesNotCompleted && v != .original && e.ownRatesAllow &&
      decide (e.incurred ≤ e.ceiling) && agreed
  | .ownRatesNoStayRates =>
    e.formalitiesNotCompleted && e.atStayRates.isNone &&
      match v with
      | .original => false
      | .v1992 => e.ownRatesAllow && decide (e.incurred ≤ e.ceiling)
      | .v2001 => true

/-- Art. 34(1), (4) and (5): the amount refunded on a route, never more than the expenses actually
    incurred (paras. 4 and 5; read into para. 1, assumption). -/
def refund34 (e : StayExpenses) (r : Route34) : Nat :=
  min e.incurred (if r == .stayRates then e.atStayRates.getD 0 else e.atOwnRates)

/-- Art. 34(4) and (5): on every route the refund never exceeds the expenses. Bosch: a national
    rule reimbursing the expenses in full therefore always gives at least what Art. 34 gives,
    and Art. 34 does not preclude it. -/
theorem refund34_le_incurred (e : StayExpenses) (r : Route34) : refund34 e r ≤ e.incurred :=
  Nat.min_le_left _ _

/-- Art. 34(1) and Bosch, para. 20: where the formalities were completed, Art. 34 opens no route
    (the benefits in kind were to be provided by the institution of stay). -/
theorem no_refund_if_formalities_done (v : Version34) (e : StayExpenses) (a : Bool)
    (r : Route34) (h : e.formalitiesNotCompleted = false) : lawful34 v e a r = false := by
  cases r <;> simp [lawful34, h]

/-- Art. 34(2), second subparagraph: where the institution of stay and the competent institution
    have agreed to waive refunds, or to refund benefits of Arts. 22(1)(a)(i) and 31 of the
    Regulation by lump sums, the institution of stay transfers to the competent institution the
    amount refunded to the person. Arts. 93 to 95 (refunds between institutions) are not
    modelled. -/
def transferFromStay (waiverOrLumpSum : Bool) (refunded : Nat) : Nat :=
  if waiverOrLumpSum then refunded else 0

/-- Art. 34(3): where major expenses are involved, the competent institution may pay an
    appropriate advance as soon as the person submits the claim for refund. -/
def advanceMayBePaid34 (major claimSubmitted : Bool) : Bool := major && claimSubmitted

/-- Art. 34(3) and Art. 25(9) of Regulation 987/2009 are the same rule. -/
theorem advance_same (m s : Bool) :
    advanceMayBePaid34 m s = SicknessProcedure.advanceMayBePaid m s := rfl

/-! ### Comparison with Art. 25(4) to (8) of Regulation 987/2009 -/

/-- The same expenses under Art. 25 of Regulation 987/2009. Art. 34 knows no refund by the
    institution of stay, so its legislation is taken not to provide one. -/
def StayExpenses.to987 (e : StayExpenses) : StayCosts :=
  { incurred := e.incurred, atStayRates := e.atStayRates, atCompetentRates := e.atOwnRates,
    stayReimbursesPersons := false }

/-- The route of Art. 25 of Regulation 987/2009 that corresponds to each route of Art. 34:
    para. 1 to Art. 25(5), para. 4 to Art. 25(6), para. 5 to Art. 25(7). -/
def Route34.to987 : Route34 → Route
  | .stayRates => .competentAtStayRates
  | .ownRatesAgreed => .competentAgreed
  | .ownRatesNoStayRates => .competentNoStayRates

/-- Art. 34 has no counterpart of Art. 25(4) of Regulation 987/2009 (refund by the institution of
    the place of stay): every route of Art. 34 is paid by the competent institution. -/
theorem no_stay_institution_route (r : Route34) :
    SicknessProcedure.payer r.to987 = .competent := by
  cases r <;> rfl

/-- On corresponding routes the two Regulations refund the same amount. -/
theorem refund34_eq_987 (e : StayExpenses) (r : Route34) :
    refund34 e r = SicknessProcedure.stayReimbursement e.to987 r.to987 := by
  cases r <;> rfl

/-- In the version in force since 1 September 2001, every route open under Art. 34 is open under
    Art. 25 of Regulation 987/2009. -/
theorem lawful34_imp_987 (e : StayExpenses) (a : Bool) (r : Route34)
    (h : lawful34 .v2001 e a r = true) :
    SicknessProcedure.lawfulRoute e.to987 a r.to987 = true := by
  cases r <;> simp_all [lawful34, SicknessProcedure.lawfulRoute, StayExpenses.to987,
    Route34.to987]

/-- Art. 34(5) since 1 September 2001 and Art. 25(7) of Regulation 987/2009 open the route on the
    same condition, once the formalities could not be completed. -/
theorem para5_same_from_2001 (e : StayExpenses) (a : Bool) (h : e.formalitiesNotCompleted = true) :
    lawful34 .v2001 e a .ownRatesNoStayRates =
      SicknessProcedure.lawfulRoute e.to987 a .competentNoStayRates := by
  simp [lawful34, SicknessProcedure.lawfulRoute, StayExpenses.to987, h]

/-- Art. 34(4) needs the expenses to stay within the ceiling of the Administrative Commission;
    Art. 25(6) of Regulation 987/2009 does not. Expenses of 1500 above a ceiling of 1000
    (illustrative), with the person's agreement. -/
theorem ceiling_differs :
    ∃ e : StayExpenses, lawful34 .v2001 e true .ownRatesAgreed = false ∧
      SicknessProcedure.lawfulRoute e.to987 true .competentAgreed = true :=
  ⟨{ incurred := 1500, atStayRates := some 900, atOwnRates := 1200, ownRatesAllow := true,
     ceiling := 1000, formalitiesNotCompleted := true }, by decide, by decide⟩

/-! ### Pensioners: the refunding and issuing institution (Art. 31 and Art. 34) -/

/-- Art. 31(1) of 574/72 and Art. 31(1)(a) of the Regulation: for a pensioner or a member of the
    family residing in `home` and staying in `stay`, the State whose institution issues the stay
    document and refunds under Art. 34 (assumption, IKA point 4): the State of residence, as
    charged by `OldPensionersSickness.oldStayCharge`. -/
def pensionerRefunder (p : PensionersSickness.Pensioner) (home stay : MemberState)
    (medicallyNecessary listed agreed : Bool) : Option MemberState :=
  (OldPensionersSickness.oldStayCharge p home stay medicallyNecessary listed agreed).map (·.2)

/-- Arts. 25(1) and (5) of Regulation 987/2009 with Art. 27(4) of Regulation 883/2004: the State
    of the competent institution that bears the cost of the pensioner's benefits in kind. -/
def pensionerRefunder987 (p : PensionersSickness.Pensioner) (home : MemberState) :
    Option MemberState :=
  PensionersSickness.stayCostBearer p .stay home false

/-- Under 574/72 the refunding institution is always that of the place of residence. -/
theorem pensioner_refund_by_residence (p : PensionersSickness.Pensioner) (home stay : MemberState)
    (m l a : Bool) (s : MemberState) (h : pensionerRefunder p home stay m l a = some s) :
    s = home := by
  unfold pensionerRefunder at h
  cases hc : OldPensionersSickness.oldStayCharge p home stay m l a with
  | none => simp [hc] at h
  | some x =>
    rw [hc] at h
    have := OldPensionersSickness.stay_charged_to_residence p home stay m l a x hc
    subst this
    simp at h
    exact h.symm

/-- A pensioner residing in Italy without a right there, with a French pension, staying in Spain:
    the Italian institution refunds under 574/72, the French one under Regulation 987/2009. This
    compares the institution that pays the person, not the final burden: the refunds between
    institutions (Arts. 93 to 95 of 574/72, not modelled) may pass the Italian cost on. -/
theorem pensioner_refunder_differs :
    ∃ p : PensionersSickness.Pensioner, pensionerRefunder p .IT .ES true false false = some .IT ∧
      pensionerRefunder987 p .IT = some .FR :=
  ⟨{ residence := .IT, pensions := [⟨.FR, true, 300, 2010⟩], entitledInResidence := false,
     residenceBasedScheme := false }, by decide, by decide⟩

end EuLaw.Social.OldSicknessProcedure
