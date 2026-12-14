import EuLawLean.Social.CoordinationPrinciples
import EuLawLean.Social.CoordinationDefinitions
import EuLawLean.Social.OldPensionCoordination

/-!
# Determination of the legislation applicable under Regulation (EEC) No 1408/71 (Title II)

Source: Regulation (EEC) No 1408/71 of the Council of 14 June 1971 on the application of social
security schemes to employed persons, to self-employed persons and to members of their families
moving within the Community, OJ L 149, 5.7.1971, p. 2, ELI
<http://data.europa.eu/eli/reg/1971/1408/oj>, CELEX 31971R1408, Title II, Arts. 13 to 17a.
Version used: the last consolidated text, `01971R1408-20080707`, retrieved from CELLAR on
12 December 2026. Title II there is the text of Regulation (EC) No 118/97 (base `B`), with
Art. 13(1), Art. 14d(1) and Arts. 14e and 14f as amended or inserted by Regulation (EC)
No 1606/98 (`M3`). Art. 13(2)(f) and Art. 17a were inserted, and Art. 17 replaced, by Regulation
(EEC) No 2195/91 (CELEX 31991R2195), which entered into force on the day of its publication,
29 July 1991 (OJ L 206, 29.7.1991). Arts. 14a to 14d were inserted by Regulation (EEC)
No 1390/81 (`EuLawLean/Social/SelfEmployedExtension.lean`).

Three defects of the plain consolidated text, corrected here:
* Art. 14a(1)(b) is cut off after "such consent must be"; the end of the sentence is read in
  Regulation 1390/81 (CELEX 31981R1390), which inserted it: "requested before the end of the
  initial 12-month period. Such consent cannot, however, be given for a period exceeding 12
  months", the same words as Art. 14(1)(b).
* Annex VII is headed "(Article 14c(1)(b) of the Regulation)": that is the numbering of
  Regulation 1390/81; the consolidated Art. 14c has no paragraphs, so the reference is read as
  Art. 14c(b).
* Words run together or split ("Stateonly", "personn ormally"): read as the obvious words.

## When this Title still matters

Between Member States, Regulation 1408/71 governs until 30 April 2010
(`OldPensionCoordination.governing`, reused). Art. 87(8) of Regulation (EC) No 883/2004
(consolidated text `02004R0883-20261101`) then kept "the legislation determined in accordance with
Title II of Regulation (EEC) No 1408/71" while "the relevant situation remains unchanged and in
any case for no longer than 10 years from the date of application", unless the person requested
the legislation applicable under 883/2004. That period is modelled on main by
`CoordinationPrinciples.transition87_8`, whose `previous` State is an input there. This module
computes it: `determine` gives the legislation designated by Title II of 1408/71, and
`preserved87_8` and `titleIIUnion` say which legislation applied on a date after 1 May 2010.

## What is modelled

1. Art. 13(1): a single legislation, subject to Arts. 14c and 14f (`Designation`).
2. Art. 13(2): (a) State of employment, (b) State of self-employment, (c) flag of the vessel,
   (d) State of the administration of civil servants, (e) armed forces and civilian service, with
   the aggregation of periods for entitlement, (f) the residual rule for persons to whom a
   legislation ceases to apply: the State of residence from 29 July 1991, and before that date
   the reading of Case 302/84 Ten Holder (`residual`).
3. Art. 14(1): posting for an anticipated duration of at most 12 months, without replacing a
   posted person, and the extension until the completion of the work, with the consent of the
   host State requested before the end of the first 12 months, for at most 12 more months.
4. Art. 14(2)(a): travelling and flying personnel of international transport undertakings
   (registered office, branch, principal employment in the State of residence).
5. Art. 14(2)(b): persons normally employed in two or more Member States: the State of residence
   if any part of the activity is pursued there or if the employers have their registered offices
   in different Member States, otherwise the State of the registered office.
6. Art. 14(3) and Art. 14a(3): undertakings straddling a common frontier.
7. Art. 14a(1), (2) and (4): temporary work of a self-employed person (12 months plus 12),
   self-employment in two or more Member States (residence if any part there, otherwise main
   activity), and the fallback where the designated legislation offers no pension scheme.
8. Art. 14b: mariners: posting on board a vessel of another flag (paras 1 and 2, through the
   posting rules), work in a port or territorial waters (para. 3), remuneration by an undertaking
   of the State of residence (para. 4).
9. Art. 14c with Annex VII: employed and self-employed in different Member States: the State of
   employment (point (a)) or, in the eighteen cases of Annex VII, both legislations (point (b)),
   with the limits of scope of the German and Greek entries.
10. Art. 14d(1): the designated legislation applies as if all activities were pursued in its
    State (`assessedIn`); Art. 14d(3): pensioners exempted from compulsory insurance for an
    activity, whatever the State paying the pension, unless they ask to be insured.
11. Arts. 14e and 14f: civil servants insured in a special scheme and active elsewhere, or civil
    servants in several Member States (each legislation applies).
12. Art. 15: voluntary and optional continued insurance.
13. Art. 16: staff of diplomatic missions and consular posts and the yearly option of nationals
    of the sending State; the once-only option of auxiliary staff of the Communities.
14. Art. 17: exceptions by common agreement, which prevail over every other rule.
15. Art. 17a: exemption of pensioners from the legislation of the State of residence.

## Differences from Regulation 883/2004, proved below or shown in the tests

* Posting: 12 months, extendable by at most 12 with consent, against 24 months at once
  (`posting_over_12_differs`, `posting_lt_24`, `old_posting_qualifies_new`); the self-employed
  person need not pursue a "similar activity" (Case C-178/97 Banks; `banks_no_similar_activity`).
* No 25 % test: any activity in the State of residence makes its legislation apply
  (`no_substantial_part_test`); the same State where no activity is pursued there and all
  employers share their registered office (`seat_rule_agrees`).
* Double affiliation of Art. 14c(b) and Annex VII, which Art. 13(3) of 883/2004 abolished
  (`double_affiliation_abolished`); several legislations for civil servants under Art. 14f.
* Voluntary insurance for pensions: no condition of a past activity under the legislation of the
  scheme (`voluntary_pension_wider`), and never narrower than Art. 14 of 883/2004
  (`art15_permits_of_art14`).
* The yearly option of mission staff (Art. 16(2)) has no counterpart in 883/2004, where
  Art. 11(3)(a) applies (`mission_option_abolished`).
* Same result: exceptions by agreement (Art. 17 against Art. 16(1), `agreement_same`) and the
  option of auxiliary or contract staff (Art. 16(3) against Art. 15, `auxiliary_option_same`).

## Case law

Operative parts read on CELLAR on 12 December 2026; each judgment interpreted Title II as
codified by Regulation (EEC) No 2001/83 or by Regulation 118/97, in the wording modelled here:
* Case 302/84 Ten Holder, 12 June 1986: a worker who ceases his activity in a Member State
  without going to work in another remains subject to the legislation of the State of last
  employment, however long ago the activity ended. Regulation 2195/91 inserted Art. 13(2)(f) "in
  order to determine what legislation is applicable" to such persons (recital), designating the
  State of residence (`residual`, `tenHolder_differs`).
* Case C-202/97 Fitzwilliam Executive Search (FTS), 10 February 2000: under Art. 14(1)(a) a
  temporary-employment undertaking must normally carry on its activities in the sending State,
  that is habitually carry on significant activities there (the input `normallyActive`); an E 101
  certificate binds the institutions of the other Member States, which may ask the issuing
  institution to re-examine and withdraw it (`certified`).
* Case C-178/97 Banks, 30 March 2000: "work" in Art. 14a(1)(a) covers any performance of work,
  employed or self-employed; an E 101 certificate binds the institution of the host State and the
  person calling on the worker's services as long as it is not withdrawn or declared invalid, and
  may have retroactive effect (`certified`, `certificate_binds`).
* Case C-115/11 Format, 4 October 2012: a person who, under successive contracts naming several
  Member States as the place of work, works during each contract in one State only is not a
  person "normally employed in the territory of two or more Member States" (Art. 14(2)(b)). The
  input `employments` lists the States where the person actually works in the period, not those
  named in the contract.

## Assumptions (also stated at each definition)

* Art. 14(1)(b) and Art. 14a(1)(b): months are counted from the start of the posting; the
  request "before the end of the initial 12-month period" is made in one of the months 0 to 11;
  a consent given for more than 12 months has effect for 12 months only.
* Art. 14(2)(a): point (ii) (principal employment in the State of residence) prevails over
  point (i) (branch or permanent representation).
* Art. 14a(2): the main activity is an input (the criteria of Art. 12a of Regulation (EEC)
  No 574/72 are modelled in `OldImplementingProvisions`); when it is not given, the State with
  the largest share is used, as `SocialSecurity.art13_2` does for the centre of interest.
* Art. 14a(4): "the other Member State which would apply apart from these particular provisions"
  is a State of self-employment other than the one designated; with several, the common
  agreement is an input.
* Art. 14c(b): Annex VII is applied to the State designated for the employed activities and the
  State designated for the self-employed activities; an Art. 14a(4) agreement still pending
  leaves Art. 14c(a). The list is that of the 2008 consolidation (earlier lists differed: in
  1981 Belgium excluded Luxembourg); the EEA and Swiss adaptations are not in the consolidated
  text and are not encoded.
* Art. 13(2)(d) and Art. 14e: a civil servant not insured in a special scheme who is also active
  elsewhere is treated as employed in the State of the administration, and the rules for
  employed persons apply.
* Art. 13(2)(f): a person with no activity is subject to the legislation of the State of
  residence even if no legislation "ceased" to apply to him (Art. 11(3)(e) of 883/2004 says so
  expressly); before 29 July 1991 such a person stays under the legislation last applicable,
  if any. From that date the legislation last applicable keeps applying until the date on which
  it ceases to apply under its own terms (Art. 10b of Regulation 574/72), an input.
* Art. 16(2): an option covers, from its date (no retroactive effect), the rest of the calendar
  year in which it is exercised and each later year for which it was renewed.
* Art. 17a: "another Member State" is a State that pays none of the pensions.
* Art. 87(8) of 883/2004: where Title II of 1408/71 designated two legislations (Art. 14c(b)) or
  several (Art. 14f), "a Member State other than that determined" is read as any designation
  other than the single State designated by 883/2004, so that both legislations continue
  (`Reading87_8.differentDesignation`); the other reading
  (`Reading87_8.outsideDesignation`) gives no transition if the State designated by 883/2004 is
  one of them (`readings87_8_differ`).
* Art. 14d(1) for designations of several legislations: each State takes the activities pursued
  in its territory, the wording of Art. 14c(1)(b) as inserted by Regulation 1390/81.

## Not modelled

Title I (another module); Regulation (EEC) No 574/72 (E 101 procedure, criteria of the main
activity, Annex 10), except the binding effect of the certificate as the Court read it;
the last sentence of Art. 13(2)(e) (the person called up retains the status of employed or
self-employed person); the exclusion of family allowances from the option of Art. 16(3), which
is stated but not applied to a branch; the self-employed contribution rates themselves under
Art. 14d(2) (national law; the "as if" rule is modelled); the date on
which a legislation ceases to apply (Art. 10b of Regulation 574/72, an input); whether a
national scheme is compulsory or voluntary, admits overlapping, offers a pension scheme to a
self-employed person or exempts working pensioners (inputs); the history of the amendments of
Title II before 2008, except Art. 13(2)(f); the content of the agreements under Art. 17.
-/

namespace EuLaw.Social.OldApplicableLegislation

open EuLaw.Time
open EuLaw.Social.SocialSecurity

/-! ## What Title II designates (Art. 13(1)) -/

/-- Art. 14c(b) and Annex VII: the branches for which the legislation of the State of
    self-employment applies besides that of the State of employment. -/
inductive AnnexVIIScope where
  /-- All branches. -/
  | all
  /-- Annex VII, point 5 (Germany): "the agricultural accident insurance scheme and the old-age
      insurance scheme for farmers". -/
  | farmersSchemes
  /-- Annex VII, point 7 (Greece): "the pension insurance scheme for self-employed persons". -/
  | selfEmployedPensions
  deriving DecidableEq, Repr

/-- The legislation designated by Title II. -/
inductive Designation where
  /-- Art. 13(1): the legislation of a single Member State. -/
  | single (m : MemberState)
  /-- Art. 14c(b): the legislation of the State of employment and that of the State of
      self-employment. -/
  | double (employed selfEmployed : MemberState) (scope : AnnexVIIScope)
  /-- Art. 14f: the legislation of each Member State in which the person is a civil servant. -/
  | each (states : List MemberState)
  /-- Art. 14a(4): the legislation "decided on by common agreement" among these States, not yet
      decided. -/
  | byAgreement (candidates : List MemberState)
  deriving DecidableEq, Repr

/-- The Member States whose legislation applies. -/
def Designation.states : Designation → List MemberState
  | .single m => [m]
  | .double e s _ => [e, s]
  | .each l => l
  | .byAgreement _ => []

/-! ## Art. 13(2)(e): armed forces and civilian service -/

/-- Art. 13(2)(e): periods of insurance completed under the legislation of other Member States
    are taken into account, to the extent necessary, where entitlement under the legislation of
    the State of service requires periods before entry into or after release from service. -/
def militaryConditionMet (required own others : Nat) : Bool :=
  decide (required ≤ own + others)

/-- Art. 13(2)(e): the periods of other Member States can only help. -/
theorem military_periods_help (required own others : Nat)
    (h : militaryConditionMet required own 0) :
    militaryConditionMet required own others = true := by
  simp [militaryConditionMet] at *
  omega

/-! ## Art. 13(2)(f): persons to whom a legislation ceases to apply -/

/-- Publication, and entry into force (its Art. 3), of Regulation (EEC) No 2195/91, which
    inserted Art. 13(2)(f) (OJ L 206, 29.7.1991). -/
def reg2195 : Date := ⟨1991, 7, 29⟩

/-- Art. 13(2)(f): the State of residence, "in accordance with the provisions of that legislation
    alone" (whether that legislation covers the person is national law). Before 29 July 1991,
    Case 302/84 Ten Holder: the worker remains subject to the legislation of the State in which
    he was last employed (`lastSubject`, an input); without one, the State of residence
    (assumption). From 29 July 1991, Art. 10b of Regulation 574/72 (inserted by Art. 2 of
    Regulation 2195/91): "the date and conditions on which the legislation of a Member State
    ceases to be applicable" are determined by that legislation; `ceasedOn` is that date (national
    law, an input; `none` means that it has ceased). -/
def residual (date : Date) (residence : MemberState) (lastSubject : Option MemberState)
    (ceasedOn : Option Date := none) : MemberState :=
  if date < reg2195 then lastSubject.getD residence
  else
    match lastSubject, ceasedOn with
    | some m, some c => if date < c then m else residence
    | _, _ => residence

/-- Art. 13(2)(f): from 29 July 1991, the legislation last applicable no longer matters. -/
theorem residual_residence (d : Date) (r : MemberState) (l : Option MemberState)
    (h : reg2195 ≤ d) : residual d r l = r := by
  have : ¬ d < reg2195 := fun h' => absurd (show reg2195.toDays ≤ d.toDays from h)
    (Nat.not_le.mpr h')
  cases l <;> simp [residual, this]

/-- Art. 13(2)(f) with Art. 10b of Regulation 574/72: until the date on which the former
    legislation ceases to apply under its own terms, it still applies. -/
theorem residual_until_ceased (d c : Date) (r m : MemberState) (h : reg2195 ≤ d) (hc : d < c) :
    residual d r (some m) (some c) = m := by
  have : ¬ d < reg2195 := fun h' => absurd (show reg2195.toDays ≤ d.toDays from h)
    (Nat.not_le.mpr h')
  simp [residual, this, hc]

/-- Case 302/84 Ten Holder and Art. 13(2)(f): for a former worker of one State living in
    another, the two rules designate different States. -/
theorem tenHolder_differs (r m : MemberState) (h : r ≠ m) :
    residual ⟨1990, 1, 1⟩ r (some m) ≠ residual ⟨1992, 1, 1⟩ r (some m) := by
  have h1 : residual ⟨1990, 1, 1⟩ r (some m) = m := by
    have : (⟨1990, 1, 1⟩ : Date) < reg2195 := by decide
    simp [residual, this]
  have h2 : residual ⟨1992, 1, 1⟩ r (some m) = r := residual_residence _ _ _ (by decide)
  rw [h1, h2]; exact fun e => h e.symm

/-! ## Postings (Arts. 14(1), 14a(1), 14b(1) and (2)) -/

/-- Art. 14(1)(b), Art. 14a(1)(b): the extension of a posting beyond 12 months. -/
structure Extension where
  /-- The work extends beyond the duration originally anticipated "owing to unforeseeable
      circumstances". -/
  unforeseeable : Bool := true
  /-- The month of the posting, counted from 0, in which the consent was requested. -/
  requestedInMonth : Nat
  /-- The months for which the competent authority of the host State, or the body it designated,
      consented (0 if it refused). -/
  consentMonths : Nat
  deriving DecidableEq, Repr

/-- A posting of an employed person (Art. 14(1)) or temporary work of a self-employed person
    (Art. 14a(1)); with `host` the flag State of a vessel, also Art. 14b(1) and (2). -/
structure OldPosting where
  sending : MemberState
  host : MemberState
  /-- Art. 14a(1) instead of Art. 14(1). -/
  selfEmployed : Bool := false
  /-- Art. 14(1)(a): the person is normally attached to an undertaking that normally carries on
      its activities in the sending State, that is habitually carries on significant activities
      there (Case C-202/97 FTS); Art. 14a(1)(a): the person is normally self-employed there. -/
  normallyActive : Bool := true
  /-- The self-employed person goes to pursue an activity similar to his usual one. Not a
      condition of Art. 14a(1), where "work" covers any work, employed or self-employed (Case
      C-178/97 Banks); used only to compare with Art. 12(2) of 883/2004. -/
  similarActivity : Bool := true
  /-- The anticipated duration of the work, in months. -/
  anticipatedMonths : Nat
  /-- Art. 14(1)(a): the person is sent to replace another person who has completed his term of
      posting. -/
  replacing : Bool := false
  /-- The whole months of the posting completed on the date of the situation. -/
  elapsedMonths : Nat := 0
  extension : Option Extension := none
  deriving DecidableEq, Repr

/-- Art. 14(1)(a), Art. 14a(1)(a): the initial period, 12 months. -/
def initialMonths : Nat := 12

/-- Art. 14(1)(b), Art. 14a(1)(b): the consent cannot be given "for a period exceeding 12
    months". -/
def maxExtensionMonths : Nat := 12

/-- Art. 14(1)(a), Art. 14a(1)(a): the posting qualifies at its start. -/
def postingQualifiesOld (p : OldPosting) : Bool :=
  p.sending != p.host && p.normallyActive && decide (p.anticipatedMonths ≤ initialMonths) &&
    (p.selfEmployed || !p.replacing)

/-- Art. 14(1)(b), Art. 14a(1)(b): the months added by a valid extension (assumption: a consent
    for more than 12 months has effect for 12 months). -/
def extensionMonths (p : OldPosting) : Nat :=
  match p.extension with
  | none => 0
  | some e =>
    if e.unforeseeable && decide (e.requestedInMonth < initialMonths) then
      min e.consentMonths maxExtensionMonths
    else 0

/-- Arts. 14(1) and 14a(1): the person "shall continue to be subject to the legislation of the
    first Member State" on the date of the situation. Otherwise Art. 13(2)(a) or (b) applies:
    the State where the work is done. -/
def keepsSending (p : OldPosting) : Bool :=
  postingQualifiesOld p && decide (p.elapsedMonths < initialMonths + extensionMonths p)

/-- Arts. 14(1) and 14a(1): without an agreement under Art. 17, a posting never keeps the
    sending legislation for 24 months or more. -/
theorem posting_lt_24 (p : OldPosting) (h : keepsSending p = true) : p.elapsedMonths < 24 := by
  have hx : extensionMonths p ≤ 12 := by
    unfold extensionMonths
    split
    · omega
    · split
      · exact Nat.min_le_right _ _
      · omega
  unfold keepsSending at h
  rw [Bool.and_eq_true] at h
  have h2 := of_decide_eq_true h.2
  simp only [initialMonths] at h2
  omega

/-- Art. 14(1)(b): a request made after the first 12 months gives no extension. -/
theorem late_request_no_extension (p : OldPosting) (e : Extension) (he : p.extension = some e)
    (h : initialMonths ≤ e.requestedInMonth) : extensionMonths p = 0 := by
  have : ¬ e.requestedInMonth < initialMonths := by omega
  simp [extensionMonths, he, this]

/-- Art. 14(1)(a): an anticipated duration over 12 months never qualifies. -/
theorem anticipated_over_12 (p : OldPosting) (h : initialMonths < p.anticipatedMonths) :
    keepsSending p = false := by
  have : ¬ p.anticipatedMonths ≤ initialMonths := by omega
  simp [keepsSending, postingQualifiesOld, this]

/-- The same posting under Art. 12 of 883/2004 (`SocialSecurity.Posting`): for a self-employed
    person, Art. 12(2) and Art. 14(4) of 987/2009 require a similar activity. -/
def toPosting883 (p : OldPosting) : Posting :=
  { sending := p.sending, host := p.host, selfEmployed := p.selfEmployed,
    normallyActive := p.normallyActive && (!p.selfEmployed || p.similarActivity),
    anticipatedMonths := p.anticipatedMonths, replacing := p.replacing }

/-- Every posting that qualifies under Art. 14(1) of 1408/71 qualifies under Art. 12(1) of
    883/2004 in the version applicable until 1 November 2028 (and an employee is not "recruited
    for the posting" in this comparison). -/
theorem old_posting_qualifies_new (p : OldPosting) (hs : p.selfEmployed = false)
    (h : postingQualifiesOld p = true) : postingQualifiesCurrent (toPosting883 p) = true := by
  unfold postingQualifiesOld at h
  rw [Bool.and_eq_true, Bool.and_eq_true, Bool.and_eq_true] at h
  obtain ⟨⟨⟨hd, hn⟩, ha⟩, hr⟩ := h
  have ha' := of_decide_eq_true ha
  simp only [initialMonths] at ha'
  simp only [hs, Bool.false_or, Bool.not_eq_eq_eq_not, Bool.not_true] at hr
  simp [postingQualifiesCurrent, toPosting883, hs, hd, hn, hr,
    show p.anticipatedMonths ≤ 24 by omega]

/-- Art. 14(1)(a) against Art. 12(1) of 883/2004: an employee posted for an anticipated 13 to 24
    months is subject to the host State under 1408/71, to the sending State under 883/2004. -/
theorem posting_over_12_differs (p : OldPosting) (hd : p.sending ≠ p.host)
    (hn : p.normallyActive = true) (hs : p.selfEmployed = false) (hr : p.replacing = false)
    (h1 : 12 < p.anticipatedMonths) (h2 : p.anticipatedMonths ≤ 24) :
    keepsSending p = false ∧ postingQualifiesCurrent (toPosting883 p) = true := by
  refine ⟨anticipated_over_12 p h1, ?_⟩
  simp [postingQualifiesCurrent, toPosting883, hd, hn, hs, hr, h2]

/-- Case C-178/97 Banks: a self-employed person who goes to do work of another kind keeps the
    legislation of the first State under Art. 14a(1), not under Art. 12(2) of 883/2004. -/
theorem banks_no_similar_activity (p : OldPosting) (hs : p.selfEmployed = true)
    (hsim : p.similarActivity = false) (hq : postingQualifiesOld p = true) :
    postingQualifiesOld p = true ∧ postingQualifiesCurrent (toPosting883 p) = false := by
  exact ⟨hq, by simp [postingQualifiesCurrent, toPosting883, hs, hsim]⟩

/-! ## The E 101 certificate (Cases C-202/97 FTS and C-178/97 Banks) -/

/-- An E 101 certificate (Arts. 11 and 11a of Regulation 574/72, `OldImplementingProvisions`)
    certifying that the person is subject to the legislation of `state` for a period. -/
structure Certificate where
  state : MemberState
  validFrom : Date
  validUntil : Date
  /-- The certificate has been withdrawn by the issuing institution or declared invalid. -/
  withdrawn : Bool := false
  deriving DecidableEq, Repr

/-- Cases C-202/97 FTS and C-178/97 Banks: as long as it is not withdrawn or declared invalid,
    the certificate binds the institutions of the other Member States for the period it
    covers, which may begin before it was issued (Banks, point 3). -/
def certified (c : Option Certificate) (d : Date) (rules : Designation) : Designation :=
  match c with
  | some cert =>
    if !cert.withdrawn && decide (cert.validFrom ≤ d) && decide (d ≤ cert.validUntil) then
      .single cert.state
    else rules
  | none => rules

/-- Banks, point 2: the certificate binds even where the rules of Title II designate another
    State; only its withdrawal by the issuing institution changes that (FTS, point 3). -/
theorem certificate_binds (cert : Certificate) (d : Date) (rules : Designation)
    (hw : cert.withdrawn = false) (h1 : cert.validFrom ≤ d) (h2 : d ≤ cert.validUntil) :
    certified (some cert) d rules = .single cert.state := by
  simp [certified, hw, h1, h2]

/-! ## Several employments (Art. 14(2) and (3)) -/

/-- Art. 14(2)(a): a member of the travelling or flying personnel of an undertaking operating
    international transport services. -/
structure Transport where
  /-- The State of the registered office or place of business of the undertaking. -/
  seat : MemberState
  /-- Point (i): the person is employed by a branch or permanent representation in this State. -/
  branch : Option MemberState := none
  /-- Point (ii): the person is employed principally in the State of residence. -/
  principallyInResidence : Bool := false
  deriving DecidableEq, Repr

/-- Art. 14(2)(a), with point (ii) prevailing over point (i) (assumption). -/
def art14_2a (residence : MemberState) (t : Transport) : MemberState :=
  if t.principallyInResidence then residence else t.branch.getD t.seat

/-- Art. 14(2)(b): a person normally employed in two or more Member States, other than transport
    personnel. (i) The State of residence if he pursues his activity partly there, or if he is
    attached to undertakings or employers with registered offices in different Member States;
    (ii) otherwise the State of the registered office. The working-time and remuneration shares
    of `Employment` are ignored: there is no substantial-part test. -/
def art14_2b (residence : MemberState) (l : List Employment) : MemberState :=
  if l.any (·.state == residence) then residence
  else
    match dedup (l.map (·.employerSeat)) with
    | [s] => s
    | _ => residence

/-- Art. 14(2)(b)(i): any activity in the State of residence, however small, designates it. -/
theorem art14_2b_partly (r : MemberState) (l : List Employment) (e : Employment) (he : e ∈ l)
    (hr : e.state = r) : art14_2b r l = r := by
  have : l.any (·.state == r) = true := List.any_eq_true.mpr ⟨e, he, by simp [hr]⟩
  simp [art14_2b, this]

theorem timeIn_zero (r : MemberState) (l : List Employment) (h : ∀ e ∈ l, e.state ≠ r) :
    timeIn r l = 0 := by
  induction l with
  | nil => rfl
  | cons e l ih =>
    simp only [timeIn, h e (by simp), ite_false, Nat.zero_add]
    exact ih (fun x hx => h x (by simp [hx]))

theorem payIn_zero (r : MemberState) (l : List Employment) (h : ∀ e ∈ l, e.state ≠ r) :
    payIn r l = 0 := by
  induction l with
  | nil => rfl
  | cons e l ih =>
    simp only [payIn, h e (by simp), ite_false, Nat.zero_add]
    exact ih (fun x hx => h x (by simp [hx]))

/-- No substantial-part test: a person who works a little in the State of residence (under 25 %
    of working time and of remuneration) for employers all established in another State is
    subject to the State of residence under Art. 14(2)(b)(i) of 1408/71, to the State of the
    employers under Art. 13(1)(b)(i) or (ii) of 883/2004. -/
theorem no_substantial_part_test (r s : MemberState) (l : List Employment) (e : Employment)
    (he : e ∈ l) (her : e.state = r) (ht : timeIn r l < 25) (hp : payIn r l < 25)
    (hs : ∀ x ∈ l, x.employerSeat = s) :
    art14_2b r l = r ∧ art13_1 r l = s :=
  ⟨art14_2b_partly r l e he her, art13_1_seat r s l (List.ne_nil_of_mem he) ht hp hs⟩

/-- Where no activity is pursued in the State of residence and all employers share their
    registered office, both Regulations designate the State of that office. -/
theorem seat_rule_agrees (r s : MemberState) (l : List Employment) (hne : l ≠ [])
    (hr : ∀ x ∈ l, x.state ≠ r) (hs : ∀ x ∈ l, x.employerSeat = s) :
    art14_2b r l = s ∧ art13_1 r l = s := by
  refine ⟨?_, art13_1_seat r s l hne (by rw [timeIn_zero r l hr]; omega)
    (by rw [payIn_zero r l hr]; omega) hs⟩
  have hany : l.any (·.state == r) = false := by
    rw [List.any_eq_false]
    intro x hx
    simp [hr x hx]
  obtain ⟨n, hn⟩ : ∃ n, l.length = n + 1 := by
    cases l with
    | nil => exact absurd rfl hne
    | cons _ l => exact ⟨l.length, rfl⟩
  simp only [art14_2b, hany, Bool.false_eq_true, ↓reduceIte]
  rw [map_seat_eq_replicate l s hs, hn, dedup_replicate]

/-! ## Self-employed persons (Art. 14a(2) to (4)) -/

/-- Art. 14a(2): self-employed in two or more Member States: the State of residence if any part
    of the activity is pursued there; otherwise the State of the main activity (an input: the
    criteria are in Regulation 574/72; by default the largest share, assumption). -/
def art14a_2 (residence : MemberState) (main : Option MemberState) (l : List SelfEmployment) :
    MemberState :=
  if l.any (·.state == residence) then residence else (main <|> largestShare l).getD residence

/-- Art. 14a(4): if the legislation designated under para. 2 or 3 does not enable the person to
    join a pension scheme, even voluntarily, the other Member State whose legislation would apply
    apart from those provisions (assumption: a State of self-employment other than the one
    designated); with several such States, the State agreed by the Member States concerned. -/
def art14a_4 (designated : MemberState) (noPensionScheme : List MemberState)
    (selfStates : List MemberState) (agreement : Option MemberState) : Designation :=
  if noPensionScheme.contains designated then
    match selfStates.filter (· != designated) with
    | [] => .single designated
    | [m] => .single m
    | ms => match agreement with
      | some a => .single a
      | none => .byAgreement ms
  else .single designated

/-- Art. 14a(2) against Art. 13(2) of 883/2004: a self-employed person with 10 % of his activity
    in the State of residence is subject to it under 1408/71, to the centre of interest
    elsewhere under 883/2004. -/
theorem self_no_substantial_part (r c : MemberState) (hrc : r ≠ c) :
    art14a_2 r (some c) [⟨r, 10⟩, ⟨c, 90⟩] = r ∧ art13_2 r (some c) [⟨r, 10⟩, ⟨c, 90⟩] = c := by
  constructor
  · simp [art14a_2]
  · simp [art13_2, selfIn, substantialThreshold, Ne.symm hrc]

/-! ## Mariners (Art. 13(2)(c), Art. 14b(3) and (4)) -/

/-- A person employed or working on board a vessel. -/
structure Vessel where
  /-- The Member State whose flag the vessel flies. -/
  flag : MemberState
  /-- Art. 14b(4): the State of the registered office or place of business of the undertaking or
      person paying the remuneration. -/
  payerSeat : Option MemberState := none
  /-- Art. 14b(3): a person not normally employed at sea and not a member of the crew, working in
      the territorial waters or a port of this State. -/
  portWork : Option MemberState := none
  deriving DecidableEq, Repr

/-- Art. 13(2)(c), Art. 14b(3) and (4). -/
def vesselRule (residence : MemberState) (v : Vessel) : MemberState :=
  match v.portWork with
  | some p => p
  | none =>
    match v.payerSeat with
    | some s => if s == residence && s != v.flag then s else v.flag
    | none => v.flag

/-- Art. 14b(4): remuneration by an undertaking of another State moves the person to that State
    only if he resides there. -/
theorem payer_needs_residence (r : MemberState) (v : Vessel) (s : MemberState)
    (hp : v.portWork = none) (hs : v.payerSeat = some s) (hr : s ≠ r) :
    vesselRule r v = v.flag := by
  simp [vesselRule, hp, hs, hr]

/-! ## Diplomatic missions and auxiliary staff (Art. 16) -/

/-- Art. 16(1) and (2): a person employed by a diplomatic mission or consular post, or in the
    private domestic service of an agent of such a mission or post. -/
structure MissionEmployment where
  /-- The State where the person is employed. -/
  employedIn : MemberState
  /-- The accrediting or sending State. -/
  sendingState : MemberState
  /-- The person is a national of the sending State. -/
  nationalOfSending : Bool
  /-- Art. 16(2): the date on which the option was exercised. -/
  optionOn : Option Date := none
  /-- Art. 16(2): the last calendar year for which the option was renewed. -/
  renewedThroughYear : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 16(2): the option covers the date: exercised by a national of the sending State, with
    no retroactive effect, for the calendar year of its exercise and each later year for which it
    was renewed (assumption on "may be renewed at the end of each calendar year"). -/
def missionOptionCovers (m : MissionEmployment) (d : Date) : Bool :=
  m.nationalOfSending &&
    match m.optionOn with
    | none => false
    | some e => decide (e ≤ d) && decide (d.year ≤ max e.year m.renewedThroughYear)

theorem find?_congr {α : Type} (l : List α) (p q : α → Bool) (h : ∀ x ∈ l, p x = q x) :
    l.find? p = l.find? q := by
  induction l with
  | nil => rfl
  | cons x l ih =>
    simp only [List.find?_cons, h x (by simp)]
    rw [ih (fun y hy => h y (by simp [hy]))]

/-- Art. 16(1) and (2): Art. 13(2)(a) (the State of employment), unless the option applies. -/
def missionRule (m : MissionEmployment) (d : Date) : MemberState :=
  if missionOptionCovers m d then m.sendingState else m.employedIn

/-- Art. 16(2): the option has no retroactive effect. -/
theorem mission_no_retroactivity (m : MissionEmployment) (e d : Date) (he : m.optionOn = some e)
    (h : d < e) : missionRule m d = m.employedIn := by
  have : ¬ e ≤ d := fun h' => absurd (show e.toDays ≤ d.toDays from h')
    (Nat.not_le.mpr h)
  simp [missionRule, missionOptionCovers, he, this]

/-- Art. 16(2) has no counterpart in 883/2004: there, absent an agreement under Art. 16(1), the
    person employed in a State is subject to it (Art. 11(3)(a)), whatever his nationality. -/
theorem mission_option_abolished (m : MissionEmployment) (d : Date) (seat : MemberState)
    (hc : missionOptionCovers m d = true) :
    missionRule m d = m.sendingState ∧
      applicableLegislation
        { date := d, residence := m.employedIn,
          employments := [⟨m.employedIn, seat, 100, 100, false⟩] } = m.employedIn := by
  refine ⟨by simp [missionRule, hc], ?_⟩
  simp [applicableLegislation, teleworkAgreement, commonSeat, activityRule, dedup, versionOn]

/-- Art. 16(3): auxiliary staff of the Communities may opt, once only, for the legislation of
    the State of employment, of the State last applicable or of the State of nationality, with
    effect from entry into employment, except for family allowances. The type of
    `CoordinationDefinitions` is reused; the first choice for an eligible State counts (the time
    of the option under Art. 14 of Regulation 574/72 is in `OldImplementingProvisions`; here
    `atConclusion` is ignored). -/
def auxiliaryOption (c : CoordinationDefinitions.ContractStaff) : Option MemberState :=
  (c.choices.find? fun o => c.eligible o.state).map (·.state)

/-- Art. 16(3) of 1408/71 and Art. 15 of 883/2004 give the same option where every choice is made
    when the contract is concluded (the timing that Art. 17 of 987/2009 adds). -/
theorem auxiliary_option_same (c : CoordinationDefinitions.ContractStaff)
    (h : ∀ o ∈ c.choices, o.atConclusion = true) : auxiliaryOption c = c.option := by
  unfold auxiliaryOption CoordinationDefinitions.ContractStaff.option
  congr 1
  apply find?_congr
  intro o ho
  simp [h o ho]

/-! ## Civil servants (Art. 13(2)(d), Arts. 14e and 14f) -/

/-- Employment as a civil servant or a person treated as such. -/
structure CivilService where
  /-- The Member State to which the employing administration is subject. -/
  state : MemberState
  /-- Insured in a special scheme for civil servants. -/
  specialScheme : Bool := true
  deriving DecidableEq, Repr

/-- A civil service treated as an employment in the State of the administration (assumption for
    a civil servant outside a special scheme who is also active elsewhere). -/
def CivilService.asEmployment (c : CivilService) : Employment :=
  ⟨c.state, c.state, 0, 0, false⟩

/-! ## Annex VII (Art. 14c(b)) -/

/-- Annex VII: the cases in which a person self-employed in `selfState` and employed in
    `employedState` is subject to both legislations, and for which branches. `farming`: the
    self-employment is in farming (points 5 and 10). The list of the 2008 consolidation, applied
    whatever the date of the situation. "Any other Member State" is not applied to Iceland,
    Liechtenstein, Norway and Switzerland, whose adaptations are not in the consolidated text. -/
def annexVII (selfState employedState residence : MemberState) (farming : Bool) :
    Option AnnexVIIScope :=
  if selfState = employedState || [MemberState.IS, .LI, .NO, .CH].contains employedState then none
  else
    match selfState with
    | .BE | .BG | .CZ | .IT | .MT | .PT | .RO | .SK => some .all
    | .DK | .EE | .ES | .CY | .FI | .SE => if residence = selfState then some .all else none
    | .DE => if farming then some .farmersSchemes else none
    | .EL => some .selfEmployedPensions
    | .FR => if employedState = .LU then (if farming then some .all else none) else some .all
    | _ => none

/-- Annex VII lists no case of self-employment in Luxembourg or the Netherlands, among others:
    there Art. 14c(a) always applies. -/
theorem annexVII_none_LU_NL (e r : MemberState) (f : Bool) :
    annexVII .LU e r f = none ∧ annexVII .NL e r f = none := by
  constructor <;> (unfold annexVII; split <;> rfl)

/-- Annex VII, points 9 and 10: a self-employed person in France employed in Luxembourg keeps
    both legislations only if he farms. -/
theorem annexVII_FR_LU (r : MemberState) :
    annexVII .FR .LU r false = none ∧ annexVII .FR .LU r true = some .all := by
  constructor <;> simp [annexVII]

/-! ## The situation and the determination -/

/-- A person's situation on a date, for Title II of 1408/71. -/
structure OldSituation where
  date : Date
  residence : MemberState
  /-- The employments actually pursued in the period, not those named in a contract (Case
      C-115/11 Format). The time and pay shares are ignored. -/
  employments : List Employment := []
  selfEmployments : List SelfEmployment := []
  /-- Art. 14a(2): the State of the main activity, if established. -/
  mainActivity : Option MemberState := none
  /-- Art. 14(2)(a): travelling or flying personnel of an international transport undertaking. -/
  transport : Option Transport := none
  /-- Art. 14(3): the registered office of the undertaking straddling the frontier that employs
      the person. -/
  straddlingEmployer : Option MemberState := none
  /-- Art. 14a(3): the registered office of the straddling undertaking in which the person is
      self-employed. -/
  straddlingUndertaking : Option MemberState := none
  /-- Art. 14a(4): the Member States whose legislation does not enable the person to join a
      pension scheme, even voluntarily (national law, an input). -/
  noPensionScheme : List MemberState := []
  /-- Art. 14a(4): the State agreed by the Member States concerned, if any. -/
  art14a4Agreement : Option MemberState := none
  /-- Annex VII, points 5 and 10: the self-employment is in farming. -/
  farming : Bool := false
  vessel : Option Vessel := none
  civilService : List CivilService := []
  /-- Art. 13(2)(e): the State calling the person up for military or civilian service. -/
  militaryService : Option MemberState := none
  posting : Option OldPosting := none
  mission : Option MissionEmployment := none
  /-- Art. 13(2)(f) and Ten Holder: the State whose legislation last applied. -/
  lastSubject : Option MemberState := none
  /-- Art. 10b of Regulation 574/72: the date on which that legislation ceases to apply, under
      its own terms (national law), if it has not ceased yet. -/
  lastSubjectCeasedOn : Option Date := none
  /-- Art. 17: an exception agreed by the Member States designating this State. -/
  art17Agreement : Option MemberState := none
  deriving Repr

/-- Art. 13(2)(a) and Art. 14(2) and (3): the State designated for the employed activities. -/
def employedRule (s : OldSituation) : MemberState :=
  match s.transport with
  | some t => art14_2a s.residence t
  | none =>
    match s.straddlingEmployer with
    | some seat => seat
    | none =>
      match dedup (s.employments.map (·.state)) with
      | [st] => st
      | _ => art14_2b s.residence s.employments

/-- Art. 13(2)(b) and Art. 14a(2) to (4): the legislation designated for the self-employed
    activities. -/
def selfEmployedRule (s : OldSituation) : Designation :=
  let states := dedup (s.selfEmployments.map (·.state))
  match s.straddlingUndertaking with
  | some seat => art14a_4 seat s.noPensionScheme states s.art14a4Agreement
  | none =>
    match states with
    | [st] => .single st
    | _ =>
      art14a_4 (art14a_2 s.residence s.mainActivity s.selfEmployments) s.noPensionScheme
        states s.art14a4Agreement

/-- Art. 13(2)(a), (b) and (f), Arts. 14(2), 14(3), 14a(2) to (4) and 14c. -/
def activityRule (s : OldSituation) : Designation :=
  let employed := !(s.employments.isEmpty && s.transport.isNone && s.straddlingEmployer.isNone)
  let selfEmployed := !(s.selfEmployments.isEmpty && s.straddlingUndertaking.isNone)
  if !employed then
    if !selfEmployed then .single (residual s.date s.residence s.lastSubject s.lastSubjectCeasedOn)
    else selfEmployedRule s
  else
    let e := employedRule s
    if !selfEmployed then .single e
    else
      match selfEmployedRule s with
      | .single st =>
        match annexVII st e s.residence s.farming with
        | some scope => .double e st scope
        | none => .single e
      | _ => .single e

/-- Art. 13(2)(d), Arts. 14e and 14f, then the activity rules. -/
def civilOrActivity (s : OldSituation) : Designation :=
  let special := s.civilService.filter (·.specialScheme)
  let civilStates := dedup (s.civilService.map (·.state))
  if decide (2 ≤ civilStates.length) && !special.isEmpty then .each civilStates
  else
    match special with
    | c :: _ => .single c.state
    | [] =>
      activityRule
        { s with employments := s.civilService.map (·.asEmployment) ++ s.employments }

/-- Title II of Regulation 1408/71: the legislation designated on the date of the situation.
    Order: Art. 17 agreements; armed forces (Art. 13(2)(e)); civil servants (Art. 13(2)(d),
    Arts. 14e and 14f); mariners (Art. 13(2)(c), Art. 14b(3) and (4)); postings (Arts. 14(1),
    14a(1), 14b(1) and (2)); diplomatic missions (Art. 16(1) and (2)); then the activity
    rules. -/
def determine (s : OldSituation) : Designation :=
  match s.art17Agreement with
  | some m => .single m
  | none =>
  match s.militaryService with
  | some m => .single m
  | none =>
  if !s.civilService.isEmpty then civilOrActivity s
  else
  match s.vessel with
  | some v => .single (vesselRule s.residence v)
  | none =>
  match s.posting with
  | some p => .single (if keepsSending p then p.sending else p.host)
  | none =>
  match s.mission with
  | some m => .single (missionRule m s.date)
  | none => activityRule s

/-- Art. 17 of 1408/71 and Art. 16(1) of 883/2004: an exception agreed by the Member States
    prevails under both Regulations. -/
theorem agreement_same (old : OldSituation) (new : Situation) (m : MemberState)
    (h1 : old.art17Agreement = some m) (h2 : new.art16Agreement = some m) :
    determine old = .single m ∧ applicableLegislation new = m := by
  simp [determine, h1, applicableLegislation, h2]

/-- Art. 14f: a civil servant in two Member States, insured in a special scheme in one of them,
    is subject to the legislation of each. -/
theorem civil_servant_each (s : OldSituation) (a b : MemberState) (hab : a ≠ b)
    (h17 : s.art17Agreement = none) (hm : s.militaryService = none)
    (hc : s.civilService = [⟨a, true⟩, ⟨b, false⟩]) : determine s = .each [a, b] := by
  simp [determine, h17, hm, hc, civilOrActivity, dedup, hab]

/-- A person employed in one State and self-employed in another (no other feature). -/
def mixed (date : Date) (residence employedIn seat selfIn : MemberState) (farming : Bool) :
    OldSituation :=
  { date, residence, farming, employments := [⟨employedIn, seat, 100, 100, false⟩],
    selfEmployments := [⟨selfIn, 100⟩] }

/-- The same person under 883/2004. -/
def mixed883 (date : Date) (residence employedIn seat selfIn : MemberState) : Situation :=
  { date, residence, employments := [⟨employedIn, seat, 100, 100, false⟩],
    selfEmployments := [⟨selfIn, 100⟩] }

/-- Art. 14c(b) and Annex VII against Art. 13(3) of 883/2004: where Annex VII applies, 1408/71
    subjects the person to both legislations, 883/2004 to that of the State of employment
    only. -/
theorem double_affiliation_abolished (d : Date) (r e seat st : MemberState) (f : Bool)
    (sc : AnnexVIIScope) (h : annexVII st e r f = some sc) :
    determine (mixed d r e seat st f) = .double e st sc ∧
      applicableLegislation (mixed883 d r e seat st) = e := by
  constructor
  · simp [determine, mixed, activityRule, employedRule, selfEmployedRule, dedup, h]
  · simp [applicableLegislation, mixed883, teleworkAgreement, commonSeat,
      SocialSecurity.activityRule, dedup, versionOn]

/-- Art. 14c(a): outside Annex VII, the State of employment, as under Art. 13(3) of 883/2004. -/
theorem art14c_a_agrees (d : Date) (r e seat st : MemberState) (f : Bool)
    (h : annexVII st e r f = none) :
    determine (mixed d r e seat st f) = .single e ∧
      applicableLegislation (mixed883 d r e seat st) = e := by
  constructor
  · simp [determine, mixed, activityRule, employedRule, selfEmployedRule, dedup, h]
  · simp [applicableLegislation, mixed883, teleworkAgreement, commonSeat,
      SocialSecurity.activityRule, dedup, versionOn]

/-! ## Art. 14d -/

/-- Art. 14d(1): the income from the activities, by State of activity, taken into account by the
    legislation of `m`: under a single designation, all of it, "as if he pursued all his
    professional activity or activities in the territory of the Member State concerned"; under
    several designations, each State takes the activities in its territory (assumption, from the
    wording of Art. 14c(1)(b) as inserted by Regulation 1390/81). -/
def assessedIn (d : Designation) (m : MemberState) (incomes : List (MemberState × Nat)) : Nat :=
  match d with
  | .single s => if s = m then total (incomes.map (·.2)) else 0
  | .byAgreement _ => 0
  | _ => if d.states.contains m then total ((incomes.filter (·.1 == m)).map (·.2)) else 0

/-- Art. 14d(1): under a single designation, the designated State takes all the income and no
    other State takes any. -/
theorem assessed_single (s m : MemberState) (incomes : List (MemberState × Nat)) :
    assessedIn (.single s) s incomes = total (incomes.map (·.2)) ∧
      (m ≠ s → assessedIn (.single s) m incomes = 0) := by
  refine ⟨by simp [assessedIn], fun h => ?_⟩
  have : s ≠ m := fun e => h e.symm
  simp [assessedIn, this]

/-- Art. 14d(3): a pensioner who pursues an activity in a State whose legislation exempts working
    pensioners from compulsory insurance. -/
structure WorkingPensioner where
  /-- The States under whose legislation a pension is paid. -/
  pensionStates : List MemberState
  /-- The legislation applicable to the activity exempts pensioners from compulsory insurance
      for it (national law, an input). -/
  nationalExemption : Bool
  /-- The person expressly asked to be insured (application to the institution of Annex 10 to
      Regulation 574/72). -/
  requested : Bool := false
  deriving DecidableEq, Repr

/-- Art. 14d(3): the exemption applies to a pensioner whose pension was acquired under the
    legislation of another Member State, unless he asks to be insured. -/
def pensionerExempt (w : WorkingPensioner) : Bool :=
  w.nationalExemption && !w.requested && !w.pensionStates.isEmpty

/-- Art. 14d(3): which Member State pays the pension does not matter. -/
theorem exempt_any_pension_state (w : WorkingPensioner) (a b : MemberState) :
    pensionerExempt { w with pensionStates := [a] } =
      pensionerExempt { w with pensionStates := [b] } := by
  simp [pensionerExempt]

/-! ## Voluntary insurance (Art. 15) -/

/-- A person who wishes to join a voluntary or optional continued insurance scheme. -/
structure OldVoluntaryClaim where
  scheme : MemberState
  /-- The branch is invalidity, old age or death (pensions). -/
  pensionBranch : Bool
  /-- Art. 15(1): in some Member State only a voluntary scheme exists for the branch. -/
  onlyVoluntaryScheme : Bool := false
  /-- The legislation designated by Title II, used under Art. 15(1) in that case. -/
  designated : Designation
  /-- The State in which the person is compulsorily insured, if any (an input). -/
  compulsoryState : Option MemberState := none
  /-- Art. 15(3): the overlapping is "explicitly or implicitly admitted" in the State of the
      scheme. -/
  overlapAdmitted : Bool := false
  /-- Art. 15(2), second indent: a voluntary scheme of another State already opted for. -/
  otherVoluntaryScheme : Option MemberState := none
  deriving DecidableEq, Repr

/-- Art. 15: (1) Arts. 13 to 14d apply to voluntary insurance only where only a voluntary scheme
    exists; (2) compulsory insurance prevails over voluntary insurance, and between voluntary
    schemes the one opted for; (3) for pensions, voluntary insurance in a State even when
    compulsorily insured elsewhere, if that State admits the overlapping. -/
def art15Permits (c : OldVoluntaryClaim) : Bool :=
  if c.onlyVoluntaryScheme then c.designated.states.contains c.scheme
  else
    match c.compulsoryState with
    | some s => s == c.scheme || (c.pensionBranch && c.overlapAdmitted)
    | none =>
      match c.otherVoluntaryScheme with
      | some o => o == c.scheme
      | none => true

/-- The claim of `CoordinationPrinciples.VoluntaryClaim` read under Art. 15 of 1408/71, with the
    same compulsory insurance. -/
def fromClaim883 (c : CoordinationPrinciples.VoluntaryClaim) : OldVoluntaryClaim :=
  { scheme := c.scheme, pensionBranch := c.branch.isPension,
    onlyVoluntaryScheme := c.onlyVoluntaryScheme,
    designated := .single (applicableLegislation c.situation),
    compulsoryState := c.compulsoryState, overlapAdmitted := c.overlapAllowed,
    otherVoluntaryScheme := c.otherVoluntaryScheme }

/-- Art. 15 of 1408/71 permits whatever Art. 14(1) to (3) of 883/2004 permits. -/
theorem art15_permits_of_art14 (c : CoordinationPrinciples.VoluntaryClaim)
    (h : CoordinationPrinciples.art14Permits c = true) : art15Permits (fromClaim883 c) = true := by
  unfold CoordinationPrinciples.art14Permits at h
  unfold art15Permits fromClaim883
  by_cases ho : c.onlyVoluntaryScheme
  · simp only [ho, ↓reduceIte, beq_iff_eq] at h
    simp [ho, Designation.states, h]
  · simp only [ho, Bool.false_eq_true, ↓reduceIte] at h ⊢
    cases hc : c.compulsoryState with
    | some s =>
      rw [hc] at h
      simp only [Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq] at h ⊢
      rcases h with h | ⟨⟨hp, _⟩, ho'⟩
      · exact Or.inl h
      · exact Or.inr ⟨hp, ho'⟩
    | none =>
      rw [hc] at h
      exact h

/-- Art. 15(3) against Art. 14(3) of 883/2004: a person compulsorily insured in one State who was
    never active under the legislation of another may join its voluntary pension scheme under
    1408/71 (if that State admits it), not under 883/2004. -/
theorem voluntary_pension_wider (c : CoordinationPrinciples.VoluntaryClaim) (s : MemberState)
    (h1 : c.onlyVoluntaryScheme = false) (hc : c.compulsoryState = some s) (hs : s ≠ c.scheme)
    (hb : c.branch.isPension = true) (ha : c.formerlyActive = false)
    (ho : c.overlapAllowed = true) :
    art15Permits (fromClaim883 c) = true ∧ CoordinationPrinciples.art14Permits c = false := by
  refine ⟨by simp [art15Permits, fromClaim883, h1, hc, hb, ho],
    CoordinationPrinciples.pension_exception_needs_activity c s h1 hc hs ha⟩

/-! ## Pensioners (Art. 17a) -/

/-- A recipient of one or more pensions. -/
structure PensionRecipient where
  residence : MemberState
  /-- The States under whose legislation a pension is due. -/
  pensionStates : List MemberState
  /-- The person is subject to the legislation of the State of residence because of the pursuit
      of an occupation. -/
  occupationThere : Bool := false
  /-- The person requested the exemption. -/
  requested : Bool
  deriving DecidableEq, Repr

/-- Art. 17a: exemption, at the person's request, from the legislation of the State of
    residence, where that State pays none of the pensions (assumption on "another Member State")
    and the person is not subject to its legislation because of an occupation. Art. 16(2) of
    883/2004 has the same wording. -/
def exempted17a (p : PensionRecipient) : Bool :=
  p.requested && !p.occupationThere && !p.pensionStates.isEmpty &&
    !p.pensionStates.contains p.residence

/-- Art. 17a: an occupation in the State of residence excludes the exemption. -/
theorem occupation_excludes (p : PensionRecipient) (h : p.occupationThere = true) :
    exempted17a p = false := by
  simp [exempted17a, h]

/-! ## Art. 87(8) of Regulation 883/2004 -/

/-- Two readings of "a Member State other than that determined in accordance with Title II of
    Regulation (EEC) No 1408/71" where Title II designated several legislations. -/
inductive Reading87_8 where
  /-- A transition whenever 883/2004 designates anything other than the single State designated
      under 1408/71: a double affiliation continues (the reading adopted). -/
  | differentDesignation
  /-- A transition only if the State designated by 883/2004 is none of the States designated
      under 1408/71. -/
  | outsideDesignation
  deriving DecidableEq, Repr

/-- Art. 87(8): the person is, as a result of 883/2004, subject to a legislation other than that
    determined under Title II of 1408/71. -/
def transitionNeeded (r : Reading87_8) (old : Designation) (new : MemberState) : Bool :=
  !old.states.isEmpty &&
    match r with
    | .differentDesignation => old.states != [new]
    | .outsideDesignation => !old.states.contains new

/-- Art. 87(8): the legislation applicable on `d`, given the designation under 1408/71 for the
    situation on 30 April 2010 (`old`), the State designated by 883/2004 (`new`), the date of a
    change in the relevant situation and the date of a request, if any. The period is
    `CoordinationPrinciples.transition87_8` from 1 May 2010 (`generalApplication`), with the
    public holidays `hol` for the three months of the request. -/
def preserved87_8 (r : Reading87_8) (hol : List Date) (old : Designation) (new : MemberState)
    (changedOn request : Option Date) (d : Date) : List MemberState :=
  let t := CoordinationPrinciples.transition87_8 hol CoordinationPrinciples.generalApplication
    (old.states.headD new) new changedOn request
  if transitionNeeded r old new && t.previousApplies d then old.states else [new]

/-- For a single legislation determined under 1408/71, `preserved87_8` is exactly the
    transitional period of `CoordinationPrinciples`, under either reading. -/
theorem preserved_single (r : Reading87_8) (hol : List Date) (m new : MemberState)
    (c q : Option Date) (d : Date) :
    preserved87_8 r hol (.single m) new c q d =
      [(CoordinationPrinciples.transition87_8 hol CoordinationPrinciples.generalApplication m new
        c q).legislationOn d] := by
  unfold preserved87_8 CoordinationPrinciples.Transition.legislationOn
  cases hp : (CoordinationPrinciples.transition87_8 hol CoordinationPrinciples.generalApplication
    m new c q).previousApplies d <;>
  · by_cases h : m = new
    · subst h
      cases r <;> simp [transitionNeeded, Designation.states, CoordinationPrinciples.transition87_8]
    · have h' : new ≠ m := fun e => h e.symm
      cases r <;> simp_all [transitionNeeded, Designation.states,
        CoordinationPrinciples.transition87_8]

/-- Art. 87(8): whatever Title II of 1408/71 designated, after ten years (from 2 May 2020) only
    the legislation designated by 883/2004 applies. -/
theorem preserved_after_ten_years (r : Reading87_8) (hol : List Date) (old : Designation)
    (new : MemberState) (c q : Option Date) (d : Date)
    (h : (CoordinationPrinciples.lastDay87_8 CoordinationPrinciples.generalApplication).toDays <
      d.toDays) :
    preserved87_8 r hol old new c q d = [new] := by
  have : ¬ d.toDays ≤
      (CoordinationPrinciples.lastDay87_8 CoordinationPrinciples.generalApplication).toDays := by
    omega
  simp [preserved87_8, CoordinationPrinciples.transition87_8,
    CoordinationPrinciples.Transition.previousApplies, this]

/-- The last day of Art. 87(8) is 1 May 2020. -/
theorem lastDay87_8_eq :
    CoordinationPrinciples.lastDay87_8 CoordinationPrinciples.generalApplication =
      ⟨2020, 5, 1⟩ := by
  decide

/-- The two readings of Art. 87(8) differ for a double affiliation (self-employed in Italy,
    employed in Germany) that 883/2004 replaces by German legislation alone. -/
theorem readings87_8_differ :
    preserved87_8 .differentDesignation [] (.double .DE .IT .all) .DE none none ⟨2012, 1, 1⟩ =
        [.DE, .IT] ∧
      preserved87_8 .outsideDesignation [] (.double .DE .IT .all) .DE none none ⟨2012, 1, 1⟩ =
        [.DE] := by
  decide

/-- Between Member States of the Union: Title II of 1408/71 until 30 April 2010
    (`OldPensionCoordination.governing`), then Art. 87(8) of 883/2004 on the designation under
    1408/71 of the situation `old` and the legislation designated by 883/2004 for `new`. -/
def titleIIUnion (r : Reading87_8) (hol : List Date) (old : OldSituation) (new : Situation)
    (changedOn request : Option Date) (d : Date) : List MemberState :=
  if OldPensionCoordination.governing .union d == .reg1408 then (determine old).states
  else preserved87_8 r hol (determine old) (applicableLegislation new) changedOn request d

/-- The date of application used by Art. 87(8) on main and the date of repeal used by
    `OldPensionCoordination` are the same, 1 May 2010. -/
theorem application_dates_agree :
    CoordinationPrinciples.generalApplication = OldPensionCoordination.application883 := rfl

/-- Art. 14d(2): a person in the situation of Art. 14c(b) (employed in one State and
    self-employed in another, subject to both legislations under Annex VII) is treated, when the
    State of self-employment fixes the rate of the self-employed contributions, as if the paid
    employment were pursued in that State. The rate itself is national law (an input), given as
    a function of whether employment is pursued in the State. -/
def art14d2Rate (rateGivenDomesticEmployment : Bool → Nat) (art14cb : Bool)
    (employmentInThatState : Bool) : Nat :=
  rateGivenDomesticEmployment (art14cb || employmentInThatState)

/-- Art. 14d(2): under Art. 14c(b) the rate is the one for a person also employed in the State of
    self-employment, wherever the employment actually is. -/
theorem art14d2_as_if_domestic (r : Bool → Nat) (e : Bool) : art14d2Rate r true e = r true := by
  simp [art14d2Rate]

end EuLaw.Social.OldApplicableLegislation
