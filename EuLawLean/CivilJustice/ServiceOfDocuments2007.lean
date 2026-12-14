import EuLawLean.CivilJustice.ServiceOfDocuments

/-!
# Service of documents: the provisions of Regulation 1393/2007 that continue to apply

Source: Regulation (EC) No 1393/2007 of the European Parliament and of the Council of
13 November 2007 on the service in the Member States of judicial and extrajudicial documents in
civil or commercial matters, OJ L 324, 10.12.2007, p. 79, ELI
<http://data.europa.eu/eli/reg/2007/1393/oj>, consolidated version 02007R1393-20130701,
retrieved from CELLAR.

Regulation (EC) No 1393/2007 was repealed by Art. 36(1) of Regulation (EU) 2020/1784, modelled in
`ServiceOfDocuments.lean`, from 1 July 2022, but its Arts. 4 and 6 remain applicable until
Arts. 5, 8 and 10 of the recast apply (the decentralised IT system). This module models those two
articles and the date of their repeal, reusing the recast module for the date function.

Checked figures and rules:
* Art. 4: direct transmission between the agencies; any appropriate means if the content is
  true and legible; the standard form in a language accepted by the Member State addressed; no
  legalisation; a copy is returned only if the document was sent in duplicate.
* Art. 6(1): receipt within seven days.
* Art. 6(2) and (3): contact for missing information; return of a request manifestly outside the
  scope or impossible to serve.
* Art. 6(4): forwarding to the receiving agency with territorial jurisdiction.
* Art. 36(1) of Regulation 2020/1784: repeal from 1 July 2022, Arts. 4 and 6 later.

Assumptions:
* The holiday list is that of the Member State concerned.
* The reasons for a return are Boolean inputs.

Not modelled: the rest of Regulation 1393/2007, which no longer applies and is covered by the
recast.
-/

namespace EuLaw.CivilJustice.ServiceOfDocuments2007

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.CivilJustice.ServiceOfDocuments (oldArticleRepealed application)

/-! ## Transmission (Art. 4) -/

/-- Art. 4(2): the content must be true and legible, whatever the means. -/
def transmissionSound (faithful legible : Bool) : Bool :=
  faithful && legible

/-- Art. 4(2): no transmission of an illegible document. -/
theorem not_legible (f : Bool) : transmissionSound f false = false := by
  simp [transmissionSound]

/-- Art. 4(4): no legalisation or equivalent formality. -/
def legalisationRequired (_ : Bool) : Bool :=
  false

/-- Art. 4(4): legalisation is never required. -/
theorem no_legalisation : legalisationRequired true = false := rfl

/-- Art. 4(5): a copy of the served document is returned only if the document was sent in
    duplicate. -/
def copyReturned (sentInDuplicate : Bool) : Bool :=
  sentInDuplicate

/-- Art. 4(5): no copy without a duplicate. -/
theorem no_copy_without_duplicate : copyReturned false = false := rfl

/-! ## Receipt by the receiving agency (Art. 6) -/

/-- Art. 6(1): receipt within seven days. -/
def receiptDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.days 7)

/-- Art. 6(1): the seven-day period is at least seven days. -/
theorem receiptDeadline_ge (hol : List Date) (r : Date) :
    r.toDays + 7 ≤ receiptDeadline hol r :=
  days_le_periodEnd hol r 7

/-- Art. 6(3) and (4): a request is returned when it is manifestly outside the scope or cannot
    be served for formal reasons, and forwarded when the agency lacks territorial jurisdiction. -/
inductive ReceiptOutcome where
  /-- Served, or kept for service. -/
  | kept
  /-- Returned to the transmitting agency. -/
  | returned
  /-- Forwarded to the agency with territorial jurisdiction. -/
  | forwarded
  deriving DecidableEq, Repr

/-- Art. 6: the outcome, with the return taking precedence over forwarding. -/
def receiptOutcome (outsideScope impossibleToServe noTerritorialJurisdiction : Bool) :
    ReceiptOutcome :=
  if outsideScope || impossibleToServe then .returned
  else if noTerritorialJurisdiction then .forwarded
  else .kept

/-- Art. 6(3): a request manifestly outside the scope is returned. -/
theorem outside_scope_returned (b c : Bool) :
    receiptOutcome true b c = .returned := rfl

/-- Art. 6(4): a request without territorial jurisdiction is forwarded. -/
theorem no_jurisdiction_forwarded :
    receiptOutcome false false true = .forwarded := rfl

/-- Art. 6: a request within scope and jurisdiction is kept. -/
theorem kept_otherwise : receiptOutcome false false false = .kept := rfl

/-! ## Repeal (Art. 36 of Regulation 2020/1784) -/

/-- Art. 36(1) of the recast: Arts. 4 and 6 are repealed when the IT system applies. -/
def art4Repealed (implEIF : Date) : Date :=
  oldArticleRepealed 4 implEIF

/-- Art. 36(1) of the recast: Art. 6 is repealed on the same date as Art. 4. -/
theorem art4_art6_same_date (implEIF : Date) :
    art4Repealed implEIF = oldArticleRepealed 6 implEIF := rfl

/-- Art. 36(1) of the recast: the other articles were repealed on 1 July 2022, the recast's
    application date. -/
theorem other_articles_repealed_on_application (n : Nat) (hn : n ≠ 4) (hn6 : n ≠ 6)
    (implEIF : Date) : oldArticleRepealed n implEIF = application := by
  unfold oldArticleRepealed
  simp [hn, hn6]

end EuLaw.CivilJustice.ServiceOfDocuments2007
