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
   them (`Formality`, `holder`, `issuer`, `fallback`). The institution that issues a stay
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
   Regulation (EEC, Euratom) No 1182/71, the documents required, the binding effect of the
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
* the institution refunding a pensioner and issuing his stay document is that of the place of
  residence; under Arts. 25(1) and (5) of 987/2009 with Art. 27(4) of Regulation (EC) No 883/2004
  it is the competent institution bearing the cost (`pensioner_refunder_differs`);
* a pension claimant who does not present the statement of Art. 28 has no fallback in the text;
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
No judgment interpreting Arts. 25 to 32 of 987/2009 other than Art. 26 (Case C-777/18 WO) was
found. The searches found no judgment on Arts. 16, 17, 19, 19a, 21, 23 to 30, 32 and 33 of
574/72.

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

end EuLaw.Social.OldSicknessProcedure
