import EuLawLean.Social.OldUnemploymentBenefits
import EuLawLean.Social.OldFamilyBenefits
import EuLawLean.Social.OldSicknessProcedure
import EuLawLean.Social.OldPensionProcedure
import EuLawLean.Social.UnemploymentFamilyProcedure
import EuLawLean.Social.CoordinationCooperation

/-!
# Unemployment and family benefits procedure under Regulation (EEC) No 574/72 (Title IV,
  Chapters 6 to 8)

Source: Council Regulation (EEC) No 574/72 of 21 March 1972 laying down the procedure for
implementing Regulation (EEC) No 1408/71, OJ L 74, 27.3.1972, p. 1, ELI
<http://data.europa.eu/eli/reg/1972/574/oj>, CELEX 31972R0574. Version used: the last
consolidated text, `01972R0574-20090302`, retrieved from CELLAR on 13 December 2026, compared
with the French text of the same consolidation. Title IV, Chapter 6 "Unemployment benefits"
(Arts. 80 to 84), Chapter 7 "Family benefits" (Arts. 85 to 89) and Chapter 8 "Benefits for
dependent children of pensioners and for orphans" (Arts. 90 to 92). "The Regulation" is
Regulation (EEC) No 1408/71, whose Chapters 6 to 8 of Title III are modelled in
`EuLawLean/Social/OldUnemploymentBenefits.lean` (Arts. 67 to 71a) and
`EuLawLean/Social/OldFamilyBenefits.lean` (Arts. 72 to 79a).

## Versions and text

The consolidation carries no amendment mark (`M1` to `M17`) inside Arts. 80 to 92: they are the
text of the base `B`, the version consolidated by Regulation (EC) No 118/97. The heading of
Chapter 7 and Arts. 86 to 89 carry the note "(8)", Art. 85 the note "(A)": read as the entries of
Annex B to the consolidation ("8. Council Regulation (EEC) No 3427/89", "A. Act of Accession of
Spain and Portugal"). Regulation (EEC) No 3427/89 gave Chapter 7 its present wording, in which
Arts. 87 and 89 are empty ("..."); they are in the article list of the coverage tooling but are
deleted in substance and are not recorded.

Readings of the text:
* Art. 90(3), second subparagraph: the English text says the matter "may have to be referred
  back ... to the institution of the Member State under whose legislation the person concerned
  completed the shortest of his periods"; the French text says "il y a lieu de remonter, le cas
  échéant, dans les mêmes conditions, jusqu'à l'institution ... la plus courte": the claim goes
  on, in decreasing order of the periods, down to the shortest. The model follows the French
  text, which is also the order of Arts. 77(2)(b)(ii) and 78(2)(b)(ii) of the Regulation.
* Art. 81 has "Member Sate", Art. 86(5) "suspectible" and "areresident", Art. 88 "who where":
  typing errors without effect.
* Art. 86 names only the "employed person"; Art. 88 extends it to unemployed persons formerly
  employed or self-employed (Art. 74 of the Regulation). No provision of Chapter 7 names the
  self-employed person who claims under Art. 73 (see `claimRule`).

## When the Chapters apply

Art. 96 of Regulation (EC) No 987/2009 repealed Regulation 574/72 from 1 May 2010 and keeps it
for the same residual cases as Regulation 1408/71: `OldUnemploymentBenefits.governs`, which
reuses `OldPensionCoordination.governing`, says when that is.

## What is modelled

1. Certified statements (Arts. 80 to 86): to which institution each goes, which institution
   issues it, and what happens when the person does not submit it (`receiver`, `issuer`,
   `fallback`); the copy of the statement of Art. 16(1) that the sickness institution may forward
   for Art. 85 (`source85`); the 12-month validity of the statement of Art. 82 and the yearly
   renewal of the certificate of Art. 86(2) (`OldSicknessProcedure.familyStatementValid`, the
   same wording as Art. 25(2)).
2. Art. 80 with Art. 84(1): the institution that receives the statement of periods (the
   institution of residence in the cases of Art. 71(1)(a)(ii) and (b)(ii), first sentence), and
   the Member States whose statements the claim needs ("if necessary", para. 3).
3. Art. 81: when the statement on the last employment of at least four weeks is needed, tied to
   the basis of calculation of Art. 68(1) and Case 67/79 Fellinger.
4. Art. 82: the members of the family counted for Art. 68(2) once proved by a valid statement or
   the declaration of para. 3, and the effect of an amendment from the date of the occurrence.
5. Art. 83: when the competent institution certifies the retention of the entitlement (the
   conditions of Art. 69(1), Case C-215/00 Rydergård), the contents of the statement, the first
   day covered when the statement is obtained by the institution of the place gone to, and what
   that institution pays when an occurrence affects the entitlement (para. 3).
6. Art. 84: the statement of no entitlement under Art. 69 required in the case of
   Art. 71(1)(b)(ii), the suspension and the deduction of Case C-102/91 Knoch, and the request for
   information for Art. 71(2).
7. Art. 85: the statement of periods for Art. 72, also for students (Art. 76a).
8. Arts. 86 and 88: the claim rule for each kind of claimant, the certificate on the members of
   the family residing in another Member State, and what the changes reported under Art. 86(5)
   lead to under Art. 76.
9. Art. 90: where the claim for benefits under Art. 77 or 78 is submitted, its date when it is
   forwarded, and the order of forwarding of para. 3.
10. Art. 91(1): payment under Arts. 53 to 58, reusing `OldPensionProcedure`.
11. Art. 92: the changes to report, and what the report of an activity leads to under Art. 79(3)
    as interpreted by the Court.

## Comparison with Regulation (EC) No 987/2009

The successor rules are Arts. 54 to 61 of Regulation 987/2009, in
`EuLawLean/Social/UnemploymentFamilyProcedure.lean`, in the version applicable on
12 December 2026 (`Version.current`). Same result:
* Art. 82 with Art. 68(2) and Art. 54(3) of 987/2009 count the same members while the statement
  is valid (`counted82_eq_987`);
* Art. 90(3) and Art. 61 of 987/2009, in the same words, forward in the same order of decreasing
  periods (`forwardingOrder90`), except on equal periods (below);
* Art. 90(2) and Art. 81 of Regulation (EC) No 883/2004 keep the date of the first submission
  (`claimDate90_forwarded`).
Differences, proved or shown in the tests:
* the person submits the statements and the institution obtains them only when they are missing
  (Arts. 80, 81, 83 and 85); under Art. 54(1) with Art. 12(1) of 987/2009 the competent
  institution contacts every institution concerned, where Art. 80(3) asks for the earlier
  statements only "if necessary" (`needed80_sub_contact` and the tests);
* Art. 81 transmits the nature and branch of the last employment, for the normal wage; Art. 54(2)
  of 987/2009 transmits the salary received, and 574/72 has no such rule;
* the statement of Art. 82 lapses after 12 months, and without it the members residing abroad are
  not counted (assumption); Art. 54(3) of 987/2009 has no statement;
* the statement of Art. 83 states the amount to be paid (point (a)), because the institution of
  the place gone to pays (`contents83_extends_987`), and it is obtained by that institution even
  if the person did not apply before departure, where the successor module reads Art. 55(1) of
  987/2009 as a condition (`covered_without_prior_application`);
* the statement of no entitlement under Art. 69 is produced by the person (Art. 84(2)); under the
  earlier Art. 56(3) of 987/2009 the institutions exchange it on request, and the new text has
  neither (`art69Information`);
* Art. 90(3) covers all benefits of Arts. 77 and 78 and breaks ties of periods by the last
  legislation (Art. 79(2)); Art. 61 of 987/2009 covers only additional or special benefits for
  orphans and keeps the order of the list (tests).

## Case law

Operative parts read on CELLAR on 13 December 2026 (judgments found through the CELLAR metadata
of judgments interpreting or citing 31972R0574):
* Case C-102/91 Knoch, 8 July 1992 (CELEX 61991CJ0102), the only judgment that the metadata
  record as interpreting an article of these Chapters (Art. 84(2), in the version of Regulation
  (EEC) No 2001/83, the same in substance): the statement of Art. 84(2) is not irrefutable proof
  for the institution of another Member State or its courts (point 5); the benefits of the State
  of residence are suspended under Art. 71(1)(b)(ii), third sentence, only in so far as the
  conditions of Art. 69 are actually fulfilled and benefits are received in the last State
  (point 6), and the institution of residence deducts the benefits and the period actually
  received there (points 4 and 7). `suspended84` follows points 6 and 7.
* Case C-372/02 Adanez-Vega, 11 November 2004 (CELEX 62002CJ0372), grounds paras. 36 and 48 (the
  operative part does not concern 574/72): a statement under Art. 80 must be taken into account
  as long as it has not been withdrawn or declared invalid, and the institutions must reconsider
  it in case of doubt (para. 36); it is not irrefutable evidence (para. 48, citing Knoch). The
  evidential value of the statements is not modelled.
* Case C-215/00 Rydergård, 21 February 2002 (CELEX 62000CJ0215), on Art. 69(1)(a) of the
  Regulation (version of Regulation 118/97), the statement of Art. 83(1) being refused in the
  main proceedings: the conditions of Art. 69(1) are exhaustive (grounds paras. 19 and 28);
  availability is assessed under the law of the competent State (point 1); four weeks in total
  suffice, continuous or not (point 2). `certifies83` follows it.
* Case 139/78 Coccioli, 20 March 1979 (CELEX 61978CJ0139), on Art. 69(2): the time limit for
  return may be extended on a request made after its expiry (point 1) (an input of
  `OldUnemploymentBenefits`).
* Joined Cases C-245/94 and C-312/94 Hoever and Zachow, 10 October 1996 (CELEX 61994CJ0245),
  point 2, and Case C-363/08 Slanina, 26 November 2009 (CELEX 62008CJ0363), point 1 and
  para. 31: the spouse, or the divorced parent, of the worker is entitled to the family benefits
  under Art. 73. So the "employed person" who claims under Art. 86(1) is not read as excluding a
  claim by the other parent; who submits the claim is not modelled, and no difference from
  Art. 60(1) of 987/2009 is stated.
* The judgments on Arts. 77 to 79 of the Regulation read for `OldFamilyBenefits` (Cases 733/79
  Laterza, 1/88 Baldi, 115/77 Laumann, 100/78 Rossi, C-471/99 Martínez Domínguez, C-113/96
  Gómez Rodríguez) were read again; none interprets Arts. 80 to 92 (Gómez Rodríguez mentions
  only Art. 118(1) of 574/72, paras. 43 and 44). Rossi (points 1 and 2) and Laumann govern what
  a report under Art. 92 leads to (`paidAfterReport92`); Martínez Domínguez (operative part) and
  Gómez Rodríguez (point 1) govern where the forwarding of Art. 90(3) ends: the legislation
  reached is that of `OldFamilyBenefits.designate` (`reached90`).
Read and not cited: Cases 227/81 Aubin and 375/85 Campana (Arts. 71 and 67 of the Regulation;
574/72 only mentioned), C-178/97 Banks and C-321/12 van der Helder and Farrington (other
articles). No judgment in the metadata interprets Arts. 80 to 83 or 85 to 92; Art. 10 of 574/72,
on which there is abundant case law, belongs to another package and is only cited.

## Assumptions (also stated at each definition)

* Art. 80: the "legislation to which he was last subject" is that of the most recent period in
  another Member State, the last periods being under the legislation claimed (Art. 67(3)); the
  earlier statements are needed in the order of the career until the qualifying period is
  reached, and all of them where the duration of benefits depends on the periods (Art. 67(4)).
* Art. 82 and Art. 86(2): without a valid statement or certificate the members of the family
  residing in another Member State are not taken into account, as `OldSicknessProcedure` assumes
  for Art. 25; the certificate of Art. 86(2), "renewed every year", is read as valid one year
  from its issue or renewal.
* Art. 83(2): applying for the statement before departure is an obligation without a sanction in
  the text; the institution of the place gone to obtains the statement when it is missing, so the
  entitlement depends only on the conditions of Art. 69(1) (Rydergård, paras. 19 and 28).
* Art. 83(3): the reduced amount paid pending the reply of the competent institution is an input
  (never more than the amount certified); after the reply the institution pays the amount the
  competent institution indicated.
* Art. 84(2): the months of benefits actually received under Art. 69 are an input (zero where the
  conditions were not actually fulfilled, Knoch point 6).
* Art. 86: active self-employed persons have no claim rule in Chapter 7; students claim under
  their national rules, Art. 76a extending only Art. 72 (`claimRule`).
* Art. 90(3): ties between legislations with equal periods follow Art. 79(2) of the Regulation
  (`OldFamilyBenefits.better79`), in the order of forwarding as in the legislation reached.

## Not modelled

The forms (E 301 to E 303, E 401 to E 411) and the Decisions of the Administrative Commission; the
Annexes (institutions designated, Annex 10); the agreements of Arts. 83(4) and 86(4) and the
supplementary procedures of Art. 90(4) (inputs); the information duties of Art. 83(2), last
sentence, and Art. 83(3), first subparagraph, beyond their addressees; the identification of the
payee of Art. 86(3) beyond its condition; the designation of the paying institution of
Art. 91(2) (an input); the evidential value of the statements (Knoch, Adanez-Vega); Art. 10 of
574/72 (overlapping family benefits, another package); national conditions, amounts and
procedures (inputs).
-/

namespace EuLaw.Social.OldUnemploymentFamilyProcedure

open EuLaw.Time EuLaw.Social.SocialSecurity

/-! ## Certified statements (Arts. 80 to 86) -/

/-- The certified statements of Chapters 6 and 7. -/
inductive Statement where
  /-- Art. 80: periods of insurance or employment, for Art. 67(1), (2) or (4). -/
  | art80
  /-- Art. 81: nature and branch of the last employment of at least four weeks, for Art. 68(1). -/
  | art81
  /-- Art. 82: members of the family residing in another Member State, for Art. 68(2). -/
  | art82
  /-- Art. 83(1): retention of the entitlement of an unemployed person going to another Member
      State, for Art. 69(1). -/
  | art83
  /-- Art. 84(2): no entitlement under Art. 69, for Art. 71(1)(b)(ii). -/
  | art84
  /-- Art. 85: periods of insurance, employment or self-employment, for Art. 72. -/
  | art85
  /-- Art. 86(2): members of the family residing in another Member State, for Art. 73. -/
  | art86
  deriving DecidableEq, Repr

/-- The institution to which a statement is submitted. -/
inductive Receiver where
  /-- The competent institution (Arts. 80(1), 82(1), 85(1) and 86(1) and (2)); for Art. 80, the
      institution of the place of residence in the cases of Art. 84(1) (`receiver80`). -/
  | competent
  /-- Art. 81: the institution of Art. 68(1) responsible for the calculation of the benefits. -/
  | calculating
  /-- Art. 83(1): the institution of the place to which the unemployed person has gone. -/
  | placeGoneTo
  /-- Art. 84(2): the institution of the place of residence. -/
  | residence
  deriving DecidableEq, Repr

/-- Arts. 80(1), 81, 82(1), 83(1), 84(2), 85(1) and 86(2): to whom the statement goes. -/
def receiver : Statement → Receiver
  | .art80 | .art82 | .art85 | .art86 => .competent
  | .art81 => .calculating
  | .art83 => .placeGoneTo
  | .art84 => .residence

/-- The institutions or authorities that issue statements. -/
inductive Issuer where
  /-- An institution of the Member State to whose legislation the person was last subject: the
      institution competent in the branch or another designated by the competent authority
      (Arts. 80(2), 84(2), 85(2)); for Art. 81, of the Member State of the last employment of at
      least four weeks. -/
  | lastLegislation
  /-- Art. 83(1): the competent institution. -/
  | competent
  /-- An institution or authority of the Member State where the members of the family reside:
      the institution designated (Art. 82(2)); the civil status authorities, the sickness
      institution of the place of residence or the institution designated (Art. 86(2)). -/
  | familyResidence
  deriving DecidableEq, Repr

/-- The issuer of each statement. -/
def issuer : Statement → Issuer
  | .art80 | .art81 | .art84 | .art85 => .lastLegislation
  | .art83 => .competent
  | .art82 | .art86 => .familyResidence

/-- What the text provides when the person does not submit the statement. -/
inductive Fallback where
  /-- The receiving institution obtains it from the issuer (Arts. 80(2), 81, 83(2) and
      85(2)). -/
  | receiverObtains
  /-- The text provides nothing (Arts. 82, 84(2) and 86(2)). -/
  | silent
  deriving DecidableEq, Repr

/-- Arts. 80(2), 81, 83(2) and 85(2): the receiving institution obtains a missing statement;
    Arts. 82, 84(2) and 86(2) say nothing of a missing statement (Art. 82(3) only lets the person
    supplement a statement that the issuer cannot complete). -/
def fallback : Statement → Fallback
  | .art80 | .art81 | .art83 | .art85 => .receiverObtains
  | .art82 | .art84 | .art86 => .silent

/-- A missing statement is remedied by the receiving institution except for the statements on
    the family (Arts. 82 and 86) and the statement of no entitlement under Art. 69 (Art. 84(2)). -/
theorem silent_iff (s : Statement) :
    fallback s = .silent ↔ s = .art82 ∨ s = .art84 ∨ s = .art86 := by
  cases s <;> decide

/-- The statements on periods and on the last employment come from the Member State left; those
    on the family from the Member State where the family resides; only the statement of
    Art. 83 comes from the competent institution. -/
theorem competent_issues_only_83 (s : Statement) : issuer s = .competent ↔ s = .art83 := by
  cases s <;> decide

/-- Where the statement of Art. 85 comes from when the person does not submit it. -/
inductive Source85 where
  /-- A copy of the statement of Art. 16(1) forwarded by the sickness insurance institution. -/
  | sicknessCopy
  /-- The statement obtained from the issuer (the family benefits institution of the Member State
      with which the person was last insured, or another designated institution). -/
  | issuer
  deriving DecidableEq, Repr

/-- Art. 85(2), last sentence: the competent institution obtains the statement from the issuer
    "unless the sickness insurance institution is able to forward" a copy of the statement of
    Art. 16(1) (periods for the aggregation of Art. 18 of the Regulation). -/
def source85 (copyAvailable : Bool) : Source85 := if copyAvailable then .sicknessCopy else .issuer

/-- Art. 85(2): the copy of Art. 16(1) comes from the same Member State as the statement it
    replaces, the State of the last legislation (`OldSicknessProcedure.issuer`). -/
theorem art85_copy_same_state :
    issuer .art85 = .lastLegislation ∧
      OldSicknessProcedure.issuer .art16 = .lastLegislation := ⟨rfl, rfl⟩

/-- Art. 82(2), second subparagraph: the statement is valid for the 12 months following its
    issue; a renewal is valid from the date of renewal. The wording is that of Art. 25(2), so
    `OldSicknessProcedure.familyStatementValid` is reused; `dates` lists the issue and the
    renewals. -/
def valid82 (dates : List Date) (d : Date) : Bool :=
  OldSicknessProcedure.familyStatementValid dates d

/-- Art. 86(2), last sentence: the certificate "must be renewed every year". Assumption: valid
    one year from its issue or renewal, computed as `valid82`. -/
def valid86 (dates : List Date) (d : Date) : Bool :=
  OldSicknessProcedure.familyStatementValid dates d

/-! ## Statement of periods (Art. 80 with Art. 84(1)) -/

open OldUnemploymentBenefits (Unemployed71 Claim67 Period67 provision71 state71) in
/-- Art. 80(1) and Art. 84(1): the Member State whose institution receives the statement of
    periods: the competent institution, or, in the cases of Art. 71(1)(a)(ii) and (b)(ii), first
    sentence, the institution of the place of residence, "considered to be the competent
    institution" for Art. 80. -/
def receiver80 (u : Unemployed71) : MemberState :=
  match provision71 u with
  | .aII | .bII => u.residence
  | _ => u.competent

/-- Art. 84(1): the statement of periods always goes to the institution that provides the
    benefits under Art. 71 (`OldUnemploymentBenefits.state71`). -/
theorem receiver80_eq_state71 (u : OldUnemploymentBenefits.Unemployed71) :
    receiver80 u = OldUnemploymentBenefits.state71 u := by
  unfold receiver80 OldUnemploymentBenefits.state71
  cases OldUnemploymentBenefits.provision71 u <;> rfl

/-- Art. 84(1) with Art. 67(3): the institution of residence receives the statement exactly in
    the cases where the condition of the last period is waived. -/
theorem receiver80_residence_iff (u : OldUnemploymentBenefits.Unemployed71)
    (h : u.residence ≠ u.competent) :
    receiver80 u = u.residence ↔ OldUnemploymentBenefits.art67Exception u = true := by
  rw [receiver80_eq_state71]
  exact (OldUnemploymentBenefits.exception_iff_residence u h).symm

/-- The periods of other Member States that count for the claim under Art. 67(1) or (2), most
    recent first. -/
def foreignCounted (c : OldUnemploymentBenefits.Claim67) : List OldUnemploymentBenefits.Period67 :=
  c.career.filter fun p =>
    p.spell.state != c.claimedIn && OldUnemploymentBenefits.counts67 c.claimedIn c.required p

/-- The Member States of the periods taken in order until `missing` months are covered. -/
def statesFor : Nat → List OldUnemploymentBenefits.Period67 → List MemberState
  | _, [] => []
  | 0, _ :: _ => []
  | n + 1, p :: ps => p.spell.state :: statesFor (n + 1 - p.spell.months) ps

/-- Art. 80(1) and (3): the Member States whose statements the claim needs. Para. 1: the
    statement of the legislation to which the person was last subject, "in order to invoke"
    Art. 67(1), (2) or (4); para. 3: the earlier ones "if ... it is necessary". Assumption: the
    statements are needed in the order of the career until the qualifying period is reached, none
    if the periods under the legislation claimed suffice; all of them where the duration of
    benefits depends on the periods (`durationDepends`, Art. 67(4)). -/
def needed80 (c : OldUnemploymentBenefits.Claim67) (durationDepends : Bool) : List MemberState :=
  dedup (if durationDepends then (foreignCounted c).map (·.spell.state)
    else statesFor (c.qualifyingMonths - UnemploymentBenefits.ownMonths c.claimedIn
      (c.career.map (·.spell))) (foreignCounted c))

theorem mem_dedup {s : MemberState} : ∀ {l : List MemberState}, s ∈ dedup l ↔ s ∈ l
  | [] => by simp [dedup]
  | t :: l => by
    have ih : s ∈ dedup l ↔ s ∈ l := mem_dedup
    by_cases ht : t ∈ dedup l
    · simp only [dedup, ht, ↓reduceIte, ih, List.mem_cons]
      constructor
      · exact Or.inr
      · intro hs
        rcases hs with hs | hs
        · subst hs
          exact ih.mp ht
        · exact hs
    · simp only [dedup, ht, ↓reduceIte, List.mem_cons, ih]

theorem statesFor_sub (n : Nat) :
    ∀ ps : List OldUnemploymentBenefits.Period67, ∀ s ∈ statesFor n ps,
      s ∈ ps.map (·.spell.state)
  | [] => by simp [statesFor]
  | p :: ps => by
    intro s hs
    cases n with
    | zero => simp [statesFor] at hs
    | succ n =>
      simp only [statesFor, List.mem_cons] at hs
      rcases hs with hs | hs
      · simp [hs]
      · have := statesFor_sub (n + 1 - p.spell.months) ps s hs
        simp only [List.map_cons, List.mem_cons]
        exact Or.inr this

/-- Art. 80 against Art. 54(1) of 987/2009 with Art. 12(1): every Member State whose statement
    574/72 needs is among the institutions that the competent institution contacts under 987/2009;
    the tests show that 987/2009 contacts States whose periods 574/72 does not need. -/
theorem needed80_sub_contact (c : OldUnemploymentBenefits.Claim67) (dd : Bool) (s : MemberState)
    (h : s ∈ needed80 c dd) :
    s ∈ UnemploymentFamilyProcedure.institutionsToContact c.claimedIn
      (c.career.map (·.spell.state)) := by
  have hf : ∀ t ∈ (foreignCounted c).map (·.spell.state),
      t ∈ c.career.map (·.spell.state) ∧ t ≠ c.claimedIn := by
    intro t ht
    simp only [foreignCounted, List.mem_map, List.mem_filter, Bool.and_eq_true,
      bne_iff_ne, ne_eq] at ht
    obtain ⟨p, ⟨hp, hne, _⟩, rfl⟩ := ht
    exact ⟨List.mem_map.mpr ⟨p, hp, rfl⟩, hne⟩
  have hm : s ∈ (foreignCounted c).map (·.spell.state) := by
    unfold needed80 at h
    rw [mem_dedup] at h
    split at h
    · exact h
    · exact statesFor_sub _ _ s h
  obtain ⟨h1, h2⟩ := hf s hm
  simp only [UnemploymentFamilyProcedure.institutionsToContact, List.mem_filter, mem_dedup,
    bne_iff_ne, ne_eq]
  exact ⟨h1, h2⟩

/-- Art. 80(1): no statement is needed when the periods under the legislation claimed satisfy
    the qualifying period and the duration does not depend on the periods. -/
theorem needed80_none (c : OldUnemploymentBenefits.Claim67)
    (h : c.qualifyingMonths ≤ UnemploymentBenefits.ownMonths c.claimedIn (c.career.map (·.spell))) :
    needed80 c false = [] := by
  have h0 : c.qualifyingMonths - UnemploymentBenefits.ownMonths c.claimedIn
      (c.career.map (·.spell)) = 0 := by omega
  simp only [needed80, Bool.false_eq_true, ↓reduceIte, h0]
  cases foreignCounted c <;> simp [statesFor, dedup]

/-! ## Statement on the last employment (Art. 81) -/

/-- Art. 81: the statement on the nature and the branch of the last employment of at least four
    weeks in another Member State is needed where the institution calculating the benefits under
    Art. 68(1) is not that of a Member State where the person was last employed for at least four
    weeks (`weeks`, the weeks of the last employment in its territory). Case 67/79 Fellinger: the
    institution of residence calculates the benefits of a wholly unemployed frontier worker
    (Art. 71(1)(a)(ii)) on the wage of his last employment in the State of employment
    (`OldUnemploymentBenefits.basis71`), so no normal wage is sought and no statement is needed.
    Chapter 6 has no rule for the transmission of that wage; Art. 54(2) of 987/2009 has one
    (`UnemploymentFamilyProcedure.referenceIncome`). -/
def needed81 (u : OldUnemploymentBenefits.Unemployed71) (weeks : Nat) : Bool :=
  OldUnemploymentBenefits.provision71 u != .aII && decide (weeks < 4)

/-- Art. 81 with Art. 68(1): the statement is needed exactly when the benefits are calculated on
    the normal wage of an equivalent or similar employment, the statement giving the nature and
    branch of that employment. -/
theorem needed81_iff_normalWage (u : OldUnemploymentBenefits.Unemployed71) (n : Nat)
    (ms : List UnemploymentBenefits.PayMonth) (w wage : Nat) :
    needed81 u w = true ↔
      OldUnemploymentBenefits.basis71 u n ms w wage = .normalWage wage := by
  unfold needed81 OldUnemploymentBenefits.basis71 OldUnemploymentBenefits.basis68
  cases OldUnemploymentBenefits.provision71 u <;> by_cases hw : w < 4 <;> simp [hw]

/-! ## Members of the family for the calculation of benefits (Art. 82) -/

/-- The statement of Art. 82. -/
structure Statement82 where
  /-- The date of issue and the dates of renewal (para. 2, second subparagraph). -/
  dates : List Date
  /-- Para. 2: the issuing institution certifies that the members of the family are not taken
      into consideration for the unemployment benefits due to another person in the Member State
      where they reside. -/
  certifiesNotCounted : Bool
  /-- Para. 3: where the institution cannot certify it, the person supplements the statement by a
      declaration to that effect. -/
  declaration : Bool := false
  deriving DecidableEq, Repr

/-- Art. 82(1) to (3): the members of the family residing in another Member State are proved on
    `d` by a statement valid on that date that certifies, or is supplemented by a declaration,
    that they are not counted for another person. -/
def proved82 (s : Option Statement82) (d : Date) : Bool :=
  match s with
  | none => false
  | some s => valid82 s.dates d && (s.certifiesNotCounted || s.declaration)

/-- Art. 82 with Art. 68(2): the members of the family counted by the competent institution.
    Proved: `OldUnemploymentBenefits.family68` (those residing in another Member State count as if
    resident in the competent State, unless another person is entitled for them where they
    reside). Not proved (assumption, as for Art. 25 in `OldSicknessProcedure`): only the members
    residing in the competent State. -/
def counted82 (competent : MemberState) (ms : List OldUnemploymentBenefits.Relative)
    (proved : Bool) : Nat :=
  if proved then OldUnemploymentBenefits.family68 competent ms
  else (ms.filter (·.residence == competent)).length

theorem length_filter_mono {α : Type} (p q : α → Bool) (h : ∀ x, p x = true → q x = true) :
    ∀ l : List α, (l.filter p).length ≤ (l.filter q).length
  | [] => Nat.le_refl _
  | x :: l => by
    have ih := length_filter_mono p q h l
    by_cases hp : p x = true
    · simp only [List.filter_cons, hp, h x hp, ↓reduceIte, List.length_cons]
      omega
    · simp only [Bool.not_eq_true] at hp
      simp only [List.filter_cons, hp, Bool.false_eq_true, ↓reduceIte]
      split
      · simp only [List.length_cons]; omega
      · exact ih

/-- Art. 82: proving the members abroad never lowers the count. -/
theorem counted82_mono (c : MemberState) (ms : List OldUnemploymentBenefits.Relative) (p : Bool) :
    counted82 c ms p ≤ counted82 c ms true := by
  cases p
  · simp only [counted82, Bool.false_eq_true, ↓reduceIte, OldUnemploymentBenefits.family68]
    exact length_filter_mono _ _ (fun m hm => by simp [hm]) ms
  · exact Nat.le_refl _

/-- Art. 82 with Art. 68(2) against Art. 54(3) of 987/2009: while the members are proved, both
    count the same members, the other person entitled in the State of residence of each member
    being the same. -/
theorem counted82_eq_987 (c : MemberState) (o : MemberState → Bool) :
    ∀ ms : List OldUnemploymentBenefits.Relative,
      (∀ m ∈ ms, m.countedForAnother = o m.residence) →
      counted82 c ms true =
        UnemploymentFamilyProcedure.familyMembersCounted c (ms.map (·.residence)) o
  | [], _ => by
    simp [counted82, OldUnemploymentBenefits.family68,
      UnemploymentFamilyProcedure.familyMembersCounted]
  | m :: ms, h => by
    have ih := counted82_eq_987 c o ms (fun x hx => h x (by simp [hx]))
    have hm := h m (by simp)
    simp only [counted82, ↓reduceIte, OldUnemploymentBenefits.family68,
      UnemploymentFamilyProcedure.familyMembersCounted] at ih ⊢
    simp only [List.filter_cons, List.map_cons, hm]
    by_cases hc : (m.residence == c || !o m.residence) = true <;> simp [hc, ih]

/-- Art. 82(2), second subparagraph, last two sentences: an occurrence that requires an amendment
    of the statement takes effect from the date of the occurrence, whenever it is notified: the
    count applicable on `d`. -/
def countOn82 (before after : Nat) (occurrence _notified d : Date) : Nat :=
  if occurrence ≤ d then after else before

/-- Art. 82(2): a late notification does not delay the amendment. -/
theorem amendment_from_occurrence (b a : Nat) (o n n' d : Date) :
    countOn82 b a o n d = countOn82 b a o n' d := rfl

/-! ## Retention of the entitlement when going to another Member State (Art. 83) -/

/-- The items of the statement of Art. 83(1). -/
inductive Item83 where
  /-- Point (a): the amount of benefit to be paid under the legislation of the competent State. -/
  | amount
  /-- The items shared with Art. 55(1) of 987/2009 in its earlier version: the certification of
      the entitlement under Art. 69(1)(b) (first sentence), the date of cessation of availability
      (point (b)), the time limit for registration (point (c)), the maximum period of retention
      (point (d)) and the facts that might alter the entitlement (point (e)). -/
  | item (i : UnemploymentFamilyProcedure.DocumentItem)
  deriving DecidableEq, Repr

/-- Art. 83(1): the contents of the statement. -/
def contents83 : List Item83 :=
  [.item .retentionCertified, .amount, .item .ceasedAvailable, .item .registrationPeriod,
    .item .maximumRetention, .item .circumstances]

/-- Art. 83(1) against Art. 55(1) of 987/2009 (earlier version): the statement contains every item
    of the successor document and, in addition, the amount to be paid, because the institution of
    the place gone to pays the benefits (para. 3), where under Art. 64(1)(d) of Regulation (EC)
    No 883/2004 the competent institution pays them. -/
theorem contents83_extends_987 :
    (∀ i ∈ UnemploymentFamilyProcedure.documentContents .current, Item83.item i ∈ contents83) ∧
      Item83.amount ∈ contents83 := by
  decide

/-- Art. 83(1) and (2) with Art. 69(1) and (3): the competent institution certifies that the
    entitlement continues where the person was registered and available for four weeks or left
    earlier with authorisation (`UnemploymentBenefits.departureAllowed`; the weeks are counted in
    total, continuous or not, Case C-215/00 Rydergård, point 2) and has not invoked Art. 69(1)
    since the last period of employment. Rydergård, paras. 19 and 28: these conditions are
    exhaustive, so no other ground of refusal is modelled. -/
def certifies83 (j : OldUnemploymentBenefits.JobSearch69) : Bool :=
  UnemploymentBenefits.departureAllowed j.search && !j.alreadyInvoked

/-- Art. 83(1): whenever benefits are exported under Art. 69, the competent institution certifies
    the entitlement. -/
theorem exported_certified (j : OldUnemploymentBenefits.JobSearch69)
    (h : OldUnemploymentBenefits.exported69 j ≠ 0) : certifies83 j = true := by
  unfold OldUnemploymentBenefits.exported69 OldUnemploymentBenefits.retained69 at h
  unfold certifies83
  cases ha : UnemploymentBenefits.departureAllowed j.search <;>
    cases hi : j.alreadyInvoked <;> simp_all

/-- Art. 83(2) with Art. 69(1)(b): the first day for which the institution of the place gone to
    pays: the day the person ceased to be available if he registered within the time limit, the
    day of registration otherwise (`UnemploymentBenefits.benefitsFrom`, reused by
    `OldUnemploymentBenefits`). The person "shall before his departure apply for the certified
    statement", but if he does not submit it the institution of the place gone to obtains it
    from the competent institution: assumption, the prior application is not a condition of the
    entitlement. `none` if the competent institution cannot certify the entitlement. -/
def coveredFrom83 (j : OldUnemploymentBenefits.JobSearch69) (_appliedBefore : Bool) :
    Option Date :=
  if certifies83 j then some (UnemploymentBenefits.benefitsFrom j.search) else none

/-- The same departure seen by Art. 55 of 987/2009 (successor module), with the retention period
    of `OldUnemploymentBenefits.retained69`. -/
def toDeparture (j : OldUnemploymentBenefits.JobSearch69) (appliedBefore : Bool) :
    UnemploymentFamilyProcedure.Departure :=
  { ceasedAvailable := j.search.ceased, informedBefore := appliedBefore,
    retentionMonths := OldUnemploymentBenefits.retained69 j,
    registeredOn := some j.search.registered, documentProvided := false }

/-- Art. 83(2) against Art. 55(1) and (2) of 987/2009 as read in `UnemploymentFamilyProcedure`:
    a person who did not apply before departure, but meets the conditions of Art. 69(1), is paid
    under 574/72, the institution of the place gone to obtaining the statement; under that reading
    of 987/2009 he is not covered. -/
theorem covered_without_prior_application (j : OldUnemploymentBenefits.JobSearch69)
    (h : certifies83 j = true) :
    coveredFrom83 j false = some (UnemploymentBenefits.benefitsFrom j.search) ∧
      UnemploymentFamilyProcedure.coveredFrom (toDeparture j false) = none := by
  refine ⟨by simp [coveredFrom83, h], ?_⟩
  exact UnemploymentFamilyProcedure.not_informed_not_covered _ rfl

/-- An occurrence that might alter the entitlement (Art. 83(1)(e) and (3)). -/
inductive Occurrence83 where
  | none
  /-- The benefit has to be suspended or withdrawn. -/
  | suspendOrWithdraw
  /-- The benefit has to be reduced; the reduced amount paid pending the reply (an input). -/
  | reduce (reduced : Nat)
  deriving DecidableEq, Repr

/-- Art. 83(3), second subparagraph: what the institution of the place gone to pays, the amount
    certified being `certified` (para. 1(a)) and `reply` the amount the competent institution
    indicated after the occurrence, if received. On a suspension or withdrawal it discontinues
    payment immediately and resumes only after the reply; on a reduction it continues to pay a
    reduced amount (never more than certified, assumption), subject to adjustment after the
    reply. -/
def paid83 (certified : Nat) (o : Occurrence83) (reply : Option Nat) : Nat :=
  match o, reply with
  | .none, _ => certified
  | .suspendOrWithdraw, none => 0
  | .reduce r, none => min r certified
  | _, some a => a

/-- Art. 83(3): pending the reply of the competent institution, the institution of the place gone
    to never pays more than the amount certified, and nothing after a ground for suspension. -/
theorem paid83_pending (c : Nat) (o : Occurrence83) :
    paid83 c o none ≤ c ∧ (o = .suspendOrWithdraw → paid83 c o none = 0) := by
  cases o <;> simp [paid83] <;> omega

/-- Art. 83(3), first subparagraph, with Art. 70(1) of the Regulation: the institution of the
    place gone to pays the benefits (`OldUnemploymentBenefits.provider70`), the competent
    institution bearing their cost unless the reimbursement is waived. -/
def payer83 (s : OldUnemploymentBenefits.Stay70) : MemberState :=
  OldUnemploymentBenefits.provider70 s

theorem payer83_goneTo (s : OldUnemploymentBenefits.Stay70) (h : s.goneTo ≠ s.competent)
    (hw : s.method ≠ .waived) :
    payer83 s = s.goneTo ∧ OldUnemploymentBenefits.bearer70 s = s.competent ∧
      payer83 s ≠ OldUnemploymentBenefits.bearer70 s := by
  have hb := OldUnemploymentBenefits.bearer70_competent s hw
  exact ⟨rfl, hb, by rw [hb]; exact h⟩

/-! ## Unemployed persons who resided in another Member State (Art. 84) -/

/-- Art. 84(2): the statement of no entitlement under Art. 69 is required only of a worker other
    than a frontier worker claiming under Art. 71(1)(b)(ii); a frontier worker
    (Art. 71(1)(a)(ii)) submits only the statement of Art. 80. -/
def needed84 (u : OldUnemploymentBenefits.Unemployed71) : Bool :=
  OldUnemploymentBenefits.provision71 u == .bII

/-- Art. 71(1)(b)(ii), third sentence, as interpreted in Case C-102/91 Knoch, point 6: the months
    for which the benefits of the State of residence are suspended are those for which the
    person actually receives benefits under Art. 69 from the last State (`art69Received`, an
    input, zero where the conditions of Art. 69 were not actually fulfilled). -/
def suspended84 (u : OldUnemploymentBenefits.Unemployed71) (art69Received : Nat) : Nat :=
  if OldUnemploymentBenefits.provision71 u == .bII then art69Received else 0

/-- Knoch, points 4 and 7: the institution of residence deducts the period actually received
    under the legislation of the last State from the period of entitlement under its own
    legislation (`entitlement`, in months, national law). -/
def residenceMonths84 (u : OldUnemploymentBenefits.Unemployed71) (entitlement art69Received : Nat) :
    Nat :=
  entitlement - suspended84 u art69Received

/-- Knoch, point 6: without benefits actually received under Art. 69, nothing is suspended. -/
theorem knoch_no_receipt (u : OldUnemploymentBenefits.Unemployed71) : suspended84 u 0 = 0 := by
  unfold suspended84; split <;> rfl

/-- Knoch, point 1: the person keeps an entitlement in the State of residence for every month of
    its legislation not already received from the last State. -/
theorem residence_keeps (u : OldUnemploymentBenefits.Unemployed71) (e r : Nat) :
    residenceMonths84 u e r + min e (suspended84 u r) = e := by
  unfold residenceMonths84
  omega

/-- `OldUnemploymentBenefits.suspended71` suspends the months during which the person may claim
    under Art. 69; under Knoch, point 6, only the months actually received are suspended. When
    the months received do not exceed those that could be claimed, Knoch never suspends more. -/
theorem suspended84_le_suspended71 (u : OldUnemploymentBenefits.Unemployed71)
    (j : OldUnemploymentBenefits.JobSearch69) (r : Nat) (hp : u.paidByCompetent = true)
    (hr : r ≤ OldUnemploymentBenefits.exported69 j) :
    suspended84 u r ≤ OldUnemploymentBenefits.suspended71 u j := by
  unfold suspended84 OldUnemploymentBenefits.suspended71
  by_cases hb : (OldUnemploymentBenefits.provision71 u == .bII) = true
  · simp [hb, hp, hr]
  · simp only [Bool.not_eq_true] at hb
    simp [hb]

/-- Art. 84(3): for Art. 71(2) the institution of the place of residence asks the competent
    institution for any information on the person's entitlements there, when a claim is made in
    the State of residence by a person who resided there during the last employment in another
    State. Art. 71(2) then bars the claim if the person is entitled under Art. 71(1)(a)(i) or
    (b)(i) (`OldUnemploymentBenefits.barredInResidence`). -/
def asks84 (u : OldUnemploymentBenefits.Unemployed71) (claimInResidence : Bool) : Bool :=
  claimInResidence && u.residence != u.competent

/-- Who supplies the information that the person has no entitlement under Art. 69 (or Art. 64 of
    883/2004) to the institution of residence. -/
inductive Supplier where
  /-- The person, with a statement of the last State (Art. 84(2)). -/
  | person
  /-- The institutions, at the request of the institution of residence. -/
  | institutions
  deriving DecidableEq, Repr

/-- Art. 84(2) for 574/72 (`none` for the version of 987/2009 in `v`): who supplies the
    information. Under 987/2009, Art. 56(3) in its earlier version (for Art. 65(5)(b) of 883/2004)
    has the institution of the last State inform the institution of residence at its request; the
    new text deletes it (`UnemploymentFamilyProcedure.art56Duties`). -/
def art69Information (v : Option Version) : Option Supplier :=
  match v with
  | none => some .person
  | some v =>
    if UnemploymentFamilyProcedure.Art56Duty.lastStateInformsOnArt64 ∈
        UnemploymentFamilyProcedure.art56Duties v false then some .institutions else none

/-- Art. 84(2) against Art. 56(3) of 987/2009: the person under 574/72, the institutions under the
    earlier text of 987/2009, nobody under the new text. -/
theorem art69Information_versions :
    art69Information none = some .person ∧ art69Information (some .current) = some .institutions ∧
      art69Information (some .reformed) = none := by
  decide

/-! ## Statement of periods for family benefits (Art. 85) -/

/-- Art. 85(1) and (3): the statement of the periods completed in other Member States is needed
    to invoke Art. 72, that is where the periods under the legislation of the competent State do
    not reach the minimum required. -/
def needed85 (minimum : Nat) (p : OldFamilyBenefits.FamilyPeriods) : Bool :=
  decide (p.own < minimum)

/-- Art. 85 with Art. 72 ("to the extent necessary"): without a need for the statement, no
    foreign period is taken into account. -/
theorem not_needed85 (m : Nat) (p : OldFamilyBenefits.FamilyPeriods) (h : needed85 m p = false) :
    OldFamilyBenefits.foreignTaken72 m p = 0 := by
  simp only [needed85, decide_eq_false_iff_not, Nat.not_lt] at h
  exact OldFamilyBenefits.foreignTaken72_zero m p h

/-- Art. 85 implements Art. 72, which Art. 76a extends to students; it speaks of "a person", so
    every claimant of Chapter 7 may invoke it. -/
def applies85 (c : OldFamilyBenefits.Claimant) : Bool := OldFamilyBenefits.art72Applies c

/-! ## Claims for family benefits (Arts. 86 and 88) -/

/-- The provision of the implementing Regulation under which a claim under Chapter 7 is made. -/
inductive ClaimRule where
  /-- Art. 86: an employed person, under Art. 73. -/
  | art86
  /-- Art. 88: Art. 86 by analogy, for an unemployed person formerly employed or self-employed,
      under Art. 74. -/
  | art88
  deriving DecidableEq, Repr

/-- Arts. 86(1) and 88: the claim rule of each claimant. `none`: Chapter 7 names no rule for an
    active self-employed person under Art. 73 (the text of Art. 86 speaks of the employed person
    only), nor for a student, to whom Art. 76a extends Art. 72 only. -/
def claimRule : OldFamilyBenefits.Claimant → Option ClaimRule
  | .employed => some .art86
  | .unemployed => some .art88
  | .selfEmployed | .student => none

/-- Arts. 85 and 86: a student invokes the statement of periods but has no claim rule under
    Art. 86, matching `OldFamilyBenefits.student_aggregation_only`. -/
theorem student_85_not_86 : applies85 .student = true ∧ claimRule .student = none := by decide

/-- Art. 86(2) with Art. 73: whether the competent institution pays for members of the family
    residing in `familyResidence`. Entitlement under Art. 73 or 74 (`OldFamilyBenefits.entitled73`)
    and, for members residing in another Member State, a certificate valid on the date
    (assumption: without it they are not paid for). -/
def paid86 (conditions : FamilyBenefits.Conditions) (g : OldFamilyBenefits.Ground)
    (familyResidence : MemberState) (certificateValid : Bool) (annexVI : Bool := true) : Bool :=
  OldFamilyBenefits.entitled73 conditions g familyResidence annexVI &&
    (familyResidence == g.state || certificateValid)

/-- Art. 86(2): with a valid certificate the result is that of Art. 73, and so of the first
    sentence of Art. 67 of 883/2004 (`OldFamilyBenefits.art73_eq_art67`). -/
theorem paid86_valid (c : FamilyBenefits.Conditions) (s r : MemberState) :
    paid86 c (.subjectTo s) r true = FamilyBenefits.entitledArt67 c s r := by
  simp [paid86, ← OldFamilyBenefits.art73_eq_art67]

/-- Art. 86(2): members residing in the competent State need no certificate. -/
theorem paid86_same_state (c : FamilyBenefits.Conditions) (g : OldFamilyBenefits.Ground)
    (v a : Bool) :
    paid86 c g g.state v a = OldFamilyBenefits.entitled73 c g g.state a := by
  simp [paid86]

/-- Art. 86(3): information identifying the person to whom the family benefits are paid in the
    country of residence is required when the legislation of the competent State provides that
    they may or must be paid to a person other than the employed person, as Art. 75(2) and (3)
    allow (`OldFamilyBenefits.payee75`). -/
def payeeInfoRequired (otherPayeeAllowed : Bool) : Bool := otherPayeeAllowed

/-- A change to be reported (Arts. 86(5) and 92). -/
inductive Change where
  /-- A change in the situation of the members of the family (children, orphans) likely to alter
      the entitlement. -/
  | situation
  /-- A change in the number of members of the family (children, orphans) for whom benefits are
      due. -/
  | number
  /-- A transfer of residence. -/
  | residence
  /-- A transfer of stay. -/
  | stay
  /-- The pursuit of an activity giving entitlement to family benefits in the Member State where
      the members of the family reside. -/
  | activityInResidenceState
  /-- The pursuit of an activity giving entitlement to family benefits in another Member
      State. -/
  | activityElsewhere
  deriving DecidableEq, Repr

/-- Art. 86(5): the changes the employed person reports to the competent institution (where
    necessary through the employer): the four indents; the activity is that pursued in the
    Member State where the members of the family reside. -/
def reportable86 : Change → Bool
  | .activityElsewhere => false
  | _ => true

/-- Art. 92: the changes the person to whom benefits under Art. 77 or 78 are paid reports to the
    institution responsible for payment: the four indents; the transfer of residence only, and an
    activity giving entitlement to family benefits for the children or orphans wherever it is
    pursued. -/
def reportable92 : Change → Bool
  | .stay => false
  | _ => true

/-- Arts. 86(5) and 92 differ only on a transfer of stay (reported under Art. 86(5) only) and on
    an activity outside the State of residence of the family (reported under Art. 92 only). -/
theorem reportable_differ (c : Change) :
    reportable86 c ≠ reportable92 c ↔ c = .stay ∨ c = .activityElsewhere := by
  cases c <;> decide

/-- Art. 86(5), fourth indent, with Art. 76 of the Regulation: what the competent institution pays
    once an activity in the State of residence of the family has been reported, the overlap
    being `o` (`OldFamilyBenefits.art76`). `none`: the right in the State of residence is not
    based on an occupation, and Art. 10 of 574/72 governs (another package). -/
def paidAfterReport86 (o : OldFamilyBenefits.Overlap76) (useParagraph2 : Bool := true) :
    Option Nat :=
  (OldFamilyBenefits.art76 o useParagraph2).map (·.competentPays)

/-- Art. 86(5) with Art. 76: after the report, the competent State never pays more than its own
    legislation provides. -/
theorem paidAfterReport86_le (o : OldFamilyBenefits.Overlap76) (u : Bool) (a : Nat)
    (h : paidAfterReport86 o u = some a) : a ≤ o.competentAmount := by
  unfold paidAfterReport86 at h
  obtain ⟨p, hp, rfl⟩ := Option.map_eq_some_iff.mp h
  exact OldFamilyBenefits.art76_competent_le o u p hp

/-! ## Benefits for the children of pensioners and for orphans (Arts. 90 to 92) -/

/-- A claim for benefits under Art. 77 or 78 of the Regulation. -/
structure Claim90 where
  /-- The Member State where the claimant resides. -/
  residence : MemberState
  /-- The Member State of the competent institution under Art. 77(2) or 78(2)
      (`OldFamilyBenefits.art77`, `OldFamilyBenefits.art78`). -/
  competent : MemberState
  /-- The Member State of the institution to which the claim is submitted. -/
  submittedTo : MemberState
  /-- The date of submission. -/
  date : Date
  deriving DecidableEq, Repr

/-- Art. 90(1) and (2): the claim is submitted to the institution of the place of residence,
    under the procedures of its legislation; a claimant who does not reside in the Member State
    of the competent institution may submit it to the competent institution or to the institution
    of residence, which forwards it. The result is the Member State of the institution that
    examines the claim, the competent one; `none` for a claim submitted elsewhere, which Art. 90
    does not route. -/
def examining90 (c : Claim90) : Option MemberState :=
  if c.submittedTo = c.residence ∨ c.submittedTo = c.competent then some c.competent else none

/-- Art. 90(2): the institution of residence forwards the claim. -/
def forwarded90 (c : Claim90) : Bool :=
  decide (c.submittedTo = c.residence ∧ c.residence ≠ c.competent)

/-- Art. 90(2), last sentence: the date of submission to the institution of residence is the date
    of submission to the competent institution. -/
def claimDate90 (c : Claim90) (_forwardedOn : Option Date) : Date := c.date

/-- Art. 90(2) against Art. 81 of Regulation (EC) No 883/2004 (`CoordinationCooperation`): a
    forwarded claim keeps the date of its submission to the institution of residence, as a claim
    submitted to a corresponding institution keeps its date under Art. 81. -/
theorem claimDate90_forwarded (c : Claim90) (f : Option Date)
    (s : CoordinationCooperation.Submission) (hs : s.submitted = c.date) :
    claimDate90 c f = s.deemedDate := by
  simp [claimDate90, CoordinationCooperation.Submission.deemedDate, hs]

/-- Art. 90(1) and (2): a claimant residing in the Member State of the competent institution
    submits the claim there; a claimant residing elsewhere has the choice of two institutions,
    both leading to the competent one. -/
theorem examining90_choice (c : Claim90) (h : c.residence ≠ c.competent) :
    examining90 { c with submittedTo := c.residence } = some c.competent ∧
      examining90 { c with submittedTo := c.competent } = some c.competent ∧
      forwarded90 { c with submittedTo := c.residence } = true := by
  simp [examining90, forwarded90, h]

/-- A legislation to which the pensioner or deceased was subject, in the form of Art. 61 of
    987/2009 (every legislation is taken to provide the benefits: Art. 90(3) covers all benefits
    of Arts. 77 and 78). -/
def toOrphanLegislation (l : OldFamilyBenefits.PastLegislation) :
    UnemploymentFamilyProcedure.OrphanLegislation :=
  { state := l.state, periods := l.months, providesOrphanBenefits := true,
    rightAcquired := l.rightAcquired }

/-- Art. 90(3): when the competent institution finds no entitlement under its legislation, it
    forwards the claim forthwith, with all documents, to the institution of the Member State to
    whose legislation the person was subject for the longest period, and the claim goes on, under
    the same conditions, down to the shortest period (French text). Ties of periods follow
    Art. 79(2) of the Regulation: the legislation to which the person was last subject first
    (`OldFamilyBenefits.better79`). Art. 61 of 987/2009 has the same wording but keeps the order
    of the list on equal periods (`UnemploymentFamilyProcedure.forwardingOrder`); the tests show
    both. -/
def forwardingOrder90 (ls : List OldFamilyBenefits.PastLegislation) : List MemberState :=
  (ls.mergeSort fun a b => OldFamilyBenefits.better79 a b).map (·.state)

/-- Art. 90(3): the claim reaches only Member States to whose legislation the person was subject,
    each of them. -/
theorem forwardingOrder90_mem (ls : List OldFamilyBenefits.PastLegislation) (s : MemberState) :
    s ∈ forwardingOrder90 ls ↔ ∃ l ∈ ls, l.state = s := by
  simp [forwardingOrder90, List.mem_mergeSort]

/-- Art. 90(3) with Arts. 77(2), 78(2) and 79 as interpreted by the Court: the Member State whose
    institution, reached by the claim, grants the benefits, the person residing in `residence`
    (`OldFamilyBenefits.designate`). Where the person resides in none of the States concerned,
    it is the first legislation in the order of forwarding under which a right is acquired
    (`reached90_spec`); where the person resides in one of them without a right there, another
    State grants only a right acquired under its legislation alone (Case C-471/99 Martínez
    Domínguez; Case C-113/96 Gómez Rodríguez, point 1, for an orphan's right lost at an
    age-limit), so a claim may reach a State that need not grant (tests). -/
def reached90 (residence : MemberState) (ls : List OldFamilyBenefits.PastLegislation) :
    Option MemberState :=
  OldFamilyBenefits.designate residence ls

/-- Art. 90(3): with several legislations, none of them that of the State of residence, the State
    reached has a right and no State with a right has longer periods. -/
theorem reached90_spec (r : MemberState) (ls : List OldFamilyBenefits.PastLegislation)
    (hlen : 2 ≤ ls.length) (hno : ∀ l ∈ ls, l.state ≠ r) (s : MemberState)
    (h : reached90 r ls = some s) :
    ∃ m ∈ ls, m.state = s ∧ m.rightAcquired = true ∧
      ∀ l ∈ ls, l.rightAcquired = true → l.months ≤ m.months :=
  OldFamilyBenefits.designate_longest r ls hlen hno s h

/-- Art. 91(1): benefits due under Art. 77 or 78 are paid in accordance with Arts. 53 to 58 of the
    implementing Regulation (`OldPensionProcedure.Method53`: directly, or through a paying body
    with the schedule 20 days and the funds ten days before the due date, Arts. 54 and 55). Art. 59
    (transfer of residence) is not referred to; the transfer is reported under Art. 92, third
    indent. Art. 91(2): the institution that pays is designated by the competent authorities
    where necessary (an input). -/
def payment91 (m : OldPensionProcedure.Method53) : Bool := OldPensionProcedure.notifyResidence53 m

/-- Art. 91(1) with Arts. 54 and 55: through a paying body, a schedule received in time arrives at
    least ten days before the funds. -/
theorem payment91_schedule (due received : Date)
    (h : OldPensionProcedure.scheduleInTime54 due received = true) :
    received.toDays + 10 ≤ (OldPensionProcedure.fundsDate55 due).toDays :=
  OldPensionProcedure.schedule_before_funds due received h

/-- Art. 92, fourth indent, with Art. 79(3) of the Regulation as interpreted by the Court: what
    the institution responsible pays after the report of an activity giving entitlement to family
    benefits: unchanged unless the right by virtue of the activity is actually acquired (Case
    100/78 Rossi, point 1), and then reduced only by the amount actually paid under it (Case
    115/77 Laumann; Rossi, point 2). -/
def paidAfterReport92 (amount : Nat) (activityRight : Bool) (activityAmount : Nat) : Nat :=
  OldFamilyBenefits.chapter8Pays .upToOverlap amount activityAmount activityRight

/-- Art. 92 and Rossi, point 1: the report alone changes nothing. -/
theorem report_alone (a b : Nat) : paidAfterReport92 a false b = a := rfl

/-- Art. 92 with Art. 79(3): once the right by virtue of the activity is acquired, the family
    receives the higher of the two amounts. -/
theorem report_keeps_higher (a b : Nat) : paidAfterReport92 a true b + b = max a b := by
  simp only [paidAfterReport92, OldFamilyBenefits.chapter8Pays, Bool.not_true,
    Bool.false_eq_true, ↓reduceIte]
  omega

end EuLaw.Social.OldUnemploymentFamilyProcedure
