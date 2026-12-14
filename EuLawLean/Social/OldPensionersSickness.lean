import EuLawLean.Social.PensionersSickness
import EuLawLean.Social.OldPensionCoordination

/-!
# Sickness benefits of pension claimants and pensioners under Regulation (EEC) No 1408/71

Title III, Chapter 1 ("Sickness and maternity"), Section 4 (pension claimants and members of
their families, Art. 26) and Section 5 (pensioners and members of their families, Arts. 27 to
34; Art. 32 is deleted). The central questions are the same as under Arts. 22 to 30 of
Regulation (EC) No 883/2004 (`EuLawLean/Social/PensionersSickness.lean`): which Member State
bears the cost of a pensioner's benefits in kind, which one pays the cash benefits, and which
one may deduct sickness contributions from the pensions.

Source: Regulation (EEC) No 1408/71 of the Council of 14 June 1971 on the application of social
security schemes to employed persons, to self-employed persons and to members of their families
moving within the Community, OJ L 149, 5.7.1971, p. 2, ELI
<http://data.europa.eu/eli/reg/1971/1408/oj>, CELEX 31971R1408. Version used: the last
consolidated text, `01971R1408-20080707`, retrieved from CELLAR. Art. 29(1)(a) is in the version
marked `M2` in the consolidation, Art. 31 in the version marked `M7`; the rest of Sections 4 and
5 is the base text `B` (Regulation (EC) No 118/97). The history of earlier amendments is not
modelled.

The English consolidated text was compared with the French text (`01971R1408-20080707`, French
expression, from CELLAR). One divergence matters: Art. 31(1)(a) says in English that benefits in
kind during a stay are provided "on behalf of the institution of the place of residence", the
French text "à la charge de l'institution du lieu de résidence" (at its expense). The two agree
on who is charged; the model reads Art. 31(1)(a) as charging the institution of the place of
residence of the person staying (`oldStayCharge`).

## When Regulation 1408/71 governs

`OldPensionCoordination.governing` says whether Regulation 1408/71 or Regulation 883/2004 governs
a relation on a date (between Member States until 30 April 2010, Switzerland until 31 March
2012, third-country nationals, the EEA and other agreements). `bearerOn` uses it. Arts. 27 to
28a and Arts. 23 to 25 of 883/2004 designate the same State (`toNew_oldOutcome`), so the cost of
a pensioner's benefits in kind did not move when 883/2004 took over (`bearerOn_continuity`).

## What is modelled

1. Arts. 27, 28 and 28a: the legal basis and the Member State bearing the cost of the benefits in
   kind of a pensioner and the members of the family (`oldOutcome`, `oldCostBearer`), reusing
   `Pensioner`, `candidates` and `pick` of `PensionersSickness`, since Art. 28(2) is worded as
   Art. 24(2) of 883/2004.
2. Art. 34(1): several pensions from one Member State count as one (`mergeByState`); Art. 34(2):
   a person entitled on the basis of an activity falls outside Arts. 27 to 33 (`activity`).
3. Art. 26: the right of pension claimants, the end of that right after two months of unpaid
   contributions (para. 2, in two readings) and the institution charged (para. 3, in two
   readings).
4. Art. 29: members of the family residing in another Member State, and the transfer of their
   residence to the State of the pensioner (para. 2).
5. Art. 30: substantial benefits in kind, Art. 24 applied by analogy.
6. Art. 31: stays outside the State of residence, the list of benefits requiring a prior
   agreement (Art. 22(1a) applied by para. 2), and cash benefits (para. 1(b), also Arts.
   28(1)(b) and 29(1)(b)).
7. Art. 33: deductions only by the institution paying a pension where its State bears the cost,
   from its own pension and within it (para. 1), and no residence contributions in the cases of
   Art. 28a (para. 2).

## Differences from Arts. 22 to 30 of Regulation 883/2004

Proved below or shown by counterexamples in the tests:
* Art. 26(1) accepts a right under the legislation of the State of residence or a hypothetical
  right under the legislation of any other Member State; Art. 22(1) of 883/2004 asks for the
  insurance conditions of the State that would become competent (`claimant_conditions_differ`).
* Art. 26(2), ending the right of a claimant who does not pay his own contributions, has no
  counterpart in 883/2004.
* Art. 26(3) charges the claimant's benefits to the institution that collected his
  contributions, Art. 22(2) of 883/2004 to the State that would become competent
  (`claimant_charge_differs`); both agree when no contributions are collected and Art. 28
  applies after the award (`claimant_same_under_art28`).
* Art. 31(1)(a) charges benefits during a stay to the institution of the place of residence,
  Art. 27(4) of 883/2004 to the State bearing the cost (`stay_charge_differs`); both agree when
  the State of residence bears the cost (`stay_charge_same_when_residence_bears`). This compares
  the institution charged, not the final burden: the reimbursements between institutions under
  Art. 36 and Regulation 574/72 are in `OldReimbursements`. Section 5 has
  no counterpart of Art. 27(2) of 883/2004 (full right in the competent State listed in Annex IV)
  nor of its Art. 27(3) (planned treatment; for 1408/71 see Art. 22(1)(c) and Art. 22a, which
  belong to Section 2 and are not modelled here).
* Art. 33(1) lets only an institution that pays a pension deduct, from that pension and within
  its amount; Art. 30(1) of 883/2004 lets the institution of the State bearing the cost request
  and recover deductions calculated under its legislation. The 1408/71 deduction never exceeds
  the 883/2004 one (`old_deduction_le_new`) and is sometimes smaller (tests).
* Art. 33 covers sickness and maternity contributions; Art. 30 of 883/2004 also names
  equivalent paternity benefits, and from 2 November 2028 long-term care.

## Case law

Operative parts read on CELLAR:
* Case C-389/99 Rundgren, judgment of 10 May 2001 (1408/71 as amended and updated by Regulation
  (EEC) No 2001/83, as last amended by Regulation (EC) No 3096/95): "nor is any pension payable"
  in Art. 28a means that no pension, based on residence or on activity, is actually paid by the
  State of residence, without asking whether the person might be entitled to one (point 2); the
  principle applied by Art. 33 precludes the State of residence from requiring contributions for
  old-age, invalidity and unemployment benefits where the person is entitled to benefits with a
  similar purpose borne by the State competent for pensions (point 3).
* Case C-50/05 Nikula, judgment of 18 July 2006 (1408/71 in the version of Regulation (EC)
  No 118/97): Art. 33(1) does not preclude the State of residence that bears the cost under
  Art. 27 from including pensions paid by another Member State in the basis of the sickness
  contributions, provided that the contributions do not exceed the amount of the pensions paid
  in the State of residence (point 1). Point 2 (Art. 39 EC, contributions already paid in the
  other State) is not modelled.
* Case C-345/09 van Delft, judgment of 14 October 2010 (1408/71 as amended by Regulation (EC)
  No 1992/2006): Arts. 28, 28a and 33 do not preclude the pension State from deducting a
  contribution from the pension of a person entitled to benefits in kind in the State of
  residence under Arts. 28 and 28a, even if the person is not registered with the institution of
  the State of residence (point 1). Registration is therefore not an input of `oldAllowedDeduction`.

## Assumptions (also stated at each definition)

* Pensions are listed one entry per pension (`PensionSource` of `PensionersSickness`). Art.
  34(1): several entries for the same State are one State, and the first entry gives that State's
  data (`entitledInKind`, `months`, `lastSubject` describe the legislation of the State, not the
  pension, so the entries for one State are expected to agree). Art. 34(1) names Arts. 28, 28a,
  29 and 31; the merging changes nothing for Art. 27, which counts Member States.
* A pension listed is a pension actually paid (Rundgren, point 2).
* A person whose pensions all come from the State of residence, and who is entitled there, is in
  none of Arts. 27 to 28a (`Outcome1408.ownState`); that State bears the cost under its own
  legislation, and Arts. 29 and 31, which apply to a pension from one Member State, apply with
  that State as the competent State.
* Art. 28a, "to the extent that": when no pension State would grant benefits in kind, the State of
  residence keeps the cost under its own legislation (`Outcome1408.residual`), as in
  `PensionersSickness`. That is not a case "referred to in Article 28a" for Art. 33(2), and the
  State of residence, paying no pension, deducts nothing under Art. 33(1).
* Arts. 29(1) and 31(1)(b) name the institution "determined in accordance with Article 27 or
  28(2)": in the cases of Art. 28a the institution is the one determined under Art. 28(2), as
  Art. 28a provides; Art. 28a says nothing on cash benefits, which are read as paid by the same
  institution. Art. 29(1), "as though the pensioner were resident in the same territory as
  themselves", is read as governing the benefits (those of the legislation of the family's State
  of residence), not the cost bearer, which stays the pensioner's.
* Art. 26(1): the right of a claimant whose entitlement ceases "during the investigation" of the
  claim; a cessation on the day the claim is lodged is read as during the investigation.
* Art. 26(2): "the second month for which he has not paid the contributions due" counts unpaid
  months, consecutive or not (`UnpaidReading.cumulative`); `UnpaidReading.consecutive` gives the
  other reading, and the two differ (`unpaid_readings_differ`).
* Art. 26(3) names only Art. 28 for the refund after the award. Read literally
  (`RefundReading.art28Only`, the default), after an award under Art. 27 or Art. 28a, or with no
  right, the institution of residence keeps the cost; `RefundReading.withArt28a` lets the
  institution designated under Art. 28a by the rules of Art. 28(2) refund as well.
* Art. 30 with Art. 24: for a pensioner, "before he becomes insured with the institution of
  another Member State" is read as before the cost of his benefits in kind passes to the
  institution of another Member State; the Administrative Commission list (Art. 24(2)) is an
  input.
* Art. 33(1) names Arts. 27, 28, 28a, 29, 31 and 32. The cost charged to the institution of
  residence under Art. 31(1)(a) is not read as making its State a deducting State: only the State
  bearing the cost under Arts. 27 to 28a (which also bears it under Art. 29) may deduct. The
  pension of a State is the total paid by its institutions (`pension`, an input).
* Art. 34(2): the activity of the pensioner is the field `activity` of `Pensioner`; a member of
  the family entitled on the basis of an activity is excluded member by member.

## Not modelled

National law: whether a person is entitled under a legislation, the benefits, the contributions
and their basis (inputs). The Annex VI entries named by Arts. 27 and 28(1) (inputs, through the
entitlement fields). Arts. 18 to 25a and 34a to 36 (other sections of the Chapter, in particular
Art. 24 itself, which Art. 30 applies, and the reimbursements between institutions of Art. 36).
Regulation (EEC) No 574/72 (registration, certificates, fixed amounts, Art. 29 of 574/72 on
contributions). The part of Rundgren, point 3, beyond the cases of Art. 28a.
-/

namespace EuLaw.Social.OldPensionersSickness

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social.PensionersSickness
open EuLaw.Social.OldPensionCoordination (Framework Coordination governing)

/-! ## Art. 34(1): several pensions from one Member State -/

/-- Art. 34(1): a pensioner receiving two or more pensions under the legislation of a single
    Member State is a pensioner entitled to a pension under the legislation of one Member State.
    The first entry for each State is kept (assumption: the entries for one State agree). -/
def mergeByState : List PensionSource → List PensionSource
  | [] => []
  | a :: l => a :: (mergeByState l).filter (·.state != a.state)

/-- The pensioner with one entry per pension State (Art. 34(1)). -/
def merged (p : Pensioner) : Pensioner := { p with pensions := mergeByState p.pensions }

theorem mem_mergeByState : ∀ {l : List PensionSource} {c : PensionSource},
    c ∈ mergeByState l → c ∈ l
  | [], _, h => by simp [mergeByState] at h
  | a :: l, c, h => by
    simp only [mergeByState, List.mem_cons, List.mem_filter] at h
    rcases h with rfl | ⟨h, _⟩
    · exact List.mem_cons_self ..
    · exact List.mem_cons_of_mem a (mem_mergeByState h)

/-- Art. 34(1) changes nothing when each State pays one pension. -/
theorem mergeByState_of_nodup : ∀ (l : List PensionSource), (l.map (·.state)).Nodup →
    mergeByState l = l
  | [], _ => rfl
  | a :: l, h => by
    rw [List.map_cons, List.nodup_cons] at h
    rw [mergeByState, mergeByState_of_nodup l h.2]
    congr 1
    apply List.filter_eq_self.2
    intro c hc
    have : c.state ≠ a.state := fun he => h.1 (List.mem_map.2 ⟨c, hc, he⟩)
    simp [this]

/-- Art. 34(1): a further pension from a State that already pays one adds nothing. -/
theorem mergeByState_append : ∀ (l : List PensionSource) (c : PensionSource),
    mergeByState (l ++ [c]) =
      if c.state ∈ l.map (·.state) then mergeByState l else mergeByState l ++ [c]
  | [], c => by simp [mergeByState]
  | a :: l, c => by
    rw [List.cons_append, mergeByState, mergeByState_append l c]
    by_cases hl : c.state ∈ l.map (·.state)
    · have h1 : c.state ∈ (a :: l).map (·.state) := List.mem_cons_of_mem _ hl
      simp only [hl, h1, ↓reduceIte, mergeByState]
    · simp only [hl, ↓reduceIte, List.filter_append]
      by_cases ha : c.state = a.state
      · have h1 : c.state ∈ (a :: l).map (·.state) := by simp [ha]
        simp only [h1, ↓reduceIte, mergeByState]
        simp [ha]
      · have h1 : c.state ∉ (a :: l).map (·.state) := by
          simp only [List.map_cons, List.mem_cons, not_or]
          exact ⟨ha, hl⟩
        simp only [h1, ↓reduceIte, mergeByState]
        simp [ha]

theorem merged_of_nodup (p : Pensioner) (h : (p.pensions.map (·.state)).Nodup) :
    merged p = p := by
  cases p
  simp only [merged] at h ⊢
  rw [mergeByState_of_nodup _ h]

/-! ## Arts. 27, 28 and 28a: who bears the cost of benefits in kind -/

/-- The legal basis of the pensioner's benefits in kind under 1408/71, with the Member State
    bearing their cost. -/
inductive Outcome1408 where
  /-- Pensions only from the State of residence, entitled there: none of Arts. 27 to 28a; that
      State provides at its own expense under its own legislation (assumption). -/
  | ownState (s : MemberState)
  /-- Art. 27: pensions from two or more States, one being the State of residence, and a right
      there: the institution of residence provides at its own expense. -/
  | art27 (s : MemberState)
  /-- Art. 28: no right in the State of residence; the institution of residence provides on
      behalf of the institution of the State `s` chosen under Art. 28(2). -/
  | art28 (s : MemberState)
  /-- Art. 28a: residence-based scheme and no pension paid by the State of residence; the cost is
      borne by the pension State `s` chosen under Art. 28(2). -/
  | art28a (s : MemberState)
  /-- Art. 28a, when no pension State would grant benefits in kind: the State of residence keeps
      the cost under its own legislation (assumption). -/
  | residual (s : MemberState)
  /-- Art. 28(1): no right in the State of residence and none in any pension State. -/
  | noRight
  /-- A right under the insurance-based legislation of the State of residence, which pays no
      pension: none of Arts. 27 to 28a applies (assumption). -/
  | otherBasis
  /-- Art. 34(2): entitled on the basis of an activity; the person is treated as an employed or
      self-employed person. -/
  | activity
  /-- No pension. -/
  | notPensioner
  deriving DecidableEq, Repr

/-- The Member State bearing the cost of benefits in kind. -/
def Outcome1408.bearer : Outcome1408 → Option MemberState
  | .ownState s | .art27 s | .art28 s | .art28a s | .residual s => some s
  | _ => none

/-- The corresponding legal basis under Arts. 23 to 25 and 31 of Regulation 883/2004. -/
def Outcome1408.toNew : Outcome1408 → Outcome
  | .ownState s | .art27 s => .art23 s
  | .art28 s => .art24 s
  | .art28a s => .art25 s
  | .residual s => .residual s
  | .noRight => .noRight
  | .otherBasis => .otherBasis
  | .activity => .activity
  | .notPensioner => .notPensioner

/-- Arts. 27 to 28a and 34(2) for a pensioner whose pensions are listed one per State. Art. 28a
    needs that no pension is actually paid by the State of residence (Rundgren, point 2). -/
def outcomeOf (q : Pensioner) : Outcome1408 :=
  if q.activity then .activity
  else if q.pensions.isEmpty then .notPensioner
  else if paysPension q q.residence && q.entitledInResidence then
    if q.pensions.all (·.state == q.residence) then .ownState q.residence
    else .art27 q.residence
  else if !q.entitledInResidence then
    match pick (candidates q) with
    | some c => .art28 c.state
    | none => .noRight
  else if q.residenceBasedScheme then
    match pick (candidates q) with
    | some c => .art28a c.state
    | none => .residual q.residence
  else .otherBasis

/-- Arts. 27 to 28a, after Art. 34(1). -/
def oldOutcome (p : Pensioner) : Outcome1408 := outcomeOf (merged p)

/-- The Member State bearing the cost of the benefits in kind of the pensioner and the members of
    the family (Arts. 27, 28(2) and 28a). -/
def oldCostBearer (p : Pensioner) : Option MemberState := (oldOutcome p).bearer

theorem bearer_toNew (o : Outcome1408) : o.toNew.bearer = o.bearer := by
  cases o <;> rfl

/-- Arts. 27, 28 and 28a of 1408/71 and Arts. 23, 24 and 25 of 883/2004 designate the same
    legal basis and the same State, the 1408/71 conditions being checked separately. -/
theorem toNew_outcomeOf (q : Pensioner) : (outcomeOf q).toNew = outcome q := by
  unfold outcomeOf outcome
  by_cases ha : q.activity <;> simp only [ha, ↓reduceIte, Bool.false_eq_true]
  · rfl
  by_cases he : q.pensions.isEmpty <;> simp only [he, ↓reduceIte, Bool.false_eq_true]
  · rfl
  by_cases h23 : (paysPension q q.residence && q.entitledInResidence) = true
  · simp only [h23, ↓reduceIte]
    split <;> rfl
  · simp only [h23, Bool.false_eq_true, ↓reduceIte]
    rcases hp : pick (candidates q) with _ | c <;>
      cases q.entitledInResidence <;> cases q.residenceBasedScheme <;> rfl

/-- Art. 34(1) then Arts. 27 to 28a: the 1408/71 legal basis corresponds to the 883/2004 one for
    the merged list of pensions. -/
theorem toNew_oldOutcome (p : Pensioner) : (oldOutcome p).toNew = outcome (merged p) :=
  toNew_outcomeOf _

/-- The State bearing the cost under 1408/71 is the State bearing it under 883/2004. -/
theorem oldCostBearer_eq (p : Pensioner) : oldCostBearer p = costBearer (merged p) := by
  unfold oldCostBearer costBearer
  rw [← toNew_oldOutcome, bearer_toNew]

/-- For a pensioner with one pension per State, 1408/71 and 883/2004 put the cost on the same
    State. -/
theorem oldCostBearer_eq_of_nodup (p : Pensioner) (h : (p.pensions.map (·.state)).Nodup) :
    oldCostBearer p = costBearer p := by
  rw [oldCostBearer_eq, merged_of_nodup p h]

/-- Art. 34(1): a second pension from a State that already pays one changes nothing. -/
theorem second_pension_same_state (p : Pensioner) (c : PensionSource)
    (h : c.state ∈ p.pensions.map (·.state)) :
    oldOutcome { p with pensions := p.pensions ++ [c] } = oldOutcome p := by
  simp only [oldOutcome, merged, mergeByState_append, h, ↓reduceIte]

/-- Art. 28(2)(b): the State chosen has the longest period, and in a tie the latest one. -/
theorem art28_longest (p : Pensioner) (s : MemberState) (h : oldOutcome p = .art28 s ∨
    oldOutcome p = .art28a s) :
    ∃ c ∈ candidates (merged p), c.state = s ∧ ∀ d ∈ candidates (merged p),
      d.months ≤ c.months ∧ (d.months = c.months → d.lastSubject ≤ c.lastSubject) := by
  have h' : outcome (merged p) = .art24 s ∨ outcome (merged p) = .art25 s := by
    rw [← toNew_oldOutcome]
    rcases h with h | h <;> simp [h, Outcome1408.toNew]
  exact bearer_longest _ s h'

/-- Art. 28a: the State of residence never bears the cost designated by Art. 28a. -/
theorem art28a_not_residence (p : Pensioner) (s : MemberState) (h : oldOutcome p = .art28a s) :
    s ≠ p.residence := by
  have h' : outcome (merged p) = .art25 s := by
    rw [← toNew_oldOutcome, h]; rfl
  exact art25_not_residence (merged p) s h'

/-! ### Which Regulation applies -/

/-- The State bearing the cost of a pensioner's benefits in kind on a date: under 1408/71 while
    it governs the relation (`governing`), under 883/2004 afterwards. -/
def bearerOn (f : Framework) (d : Date) (p : Pensioner) : Option MemberState :=
  match governing f d with
  | .reg1408 => oldCostBearer p
  | .reg883 => costBearer p
  | .none => none

/-- The change of Regulation (on 1 May 2010 between Member States, on 1 April 2012 with
    Switzerland) did not move the cost of the benefits in kind of a pensioner with one pension per
    State. -/
theorem bearerOn_continuity (f : Framework) (d : Date) (p : Pensioner)
    (h : (p.pensions.map (·.state)).Nodup) (hg : governing f d ≠ .none) :
    bearerOn f d p = costBearer p := by
  unfold bearerOn
  cases hc : governing f d with
  | reg1408 => exact oldCostBearer_eq_of_nodup p h
  | reg883 => rfl
  | none => exact absurd hc hg

/-! ## Pension claimants (Art. 26) -/

/-- Art. 26(2): which unpaid months count. -/
inductive UnpaidReading where
  /-- The second month without payment, consecutive or not (the default). -/
  | cumulative
  /-- The second of two consecutive months without payment. -/
  | consecutive
  deriving DecidableEq, Repr

/-- Art. 26(2): indices of the months of the investigation for which the contributions due were
    not paid, `paid` listing the months from the first (`true`: paid). -/
def unpaidFrom : List Bool → Nat → List Nat
  | [], _ => []
  | b :: l, i => if b then unpaidFrom l (i + 1) else i :: unpaidFrom l (i + 1)

/-- Art. 26(2), consecutive reading: the second of the first two consecutive unpaid months. -/
def consecutiveFrom : List Bool → Nat → Option Nat
  | false :: false :: _, i => some (i + 1)
  | _ :: l, i => consecutiveFrom l (i + 1)
  | [], _ => none

/-- Art. 26(2): the month at the end of which the right ends, if any. -/
def lastMonth (r : UnpaidReading) (paid : List Bool) : Option Nat :=
  match r with
  | .cumulative => (unpaidFrom paid 0)[1]?
  | .consecutive => consecutiveFrom paid 0

/-- A person who has claimed a pension (Art. 26), or a member of the family or survivor. -/
structure OldClaimant where
  /-- The situation if the pension claimed is awarded. -/
  awarded : Pensioner
  /-- Art. 26(1): during the investigation of the claim the person ceases to be entitled to
      benefits in kind under the legislation of the Member State last competent. -/
  ceasesDuringInvestigation : Bool
  /-- Art. 26(1): entitled under the legislation of the State of residence (national law). -/
  entitledInResidence : Bool
  /-- Art. 26(1): would be entitled under the legislation of another Member State if residing
      there, taking account of Art. 18 (national law). -/
  entitledElsewhereIfResiding : Bool
  /-- Art. 26(2) and (3): the legislation under which the claimant is entitled obliges him to pay
      sickness contributions himself during the investigation; the State whose institution
      collects them. -/
  contributionsCollectedBy : Option MemberState := none
  /-- Art. 26(2): the months of the investigation, from the first (`true`: contributions paid). -/
  paid : List Bool := []
  deriving Repr

/-- Art. 26(1): the conditions of the right. -/
def claimantConditions (c : OldClaimant) : Bool :=
  c.ceasesDuringInvestigation && (c.entitledInResidence || c.entitledElsewhereIfResiding)

/-- Art. 26(1) and (2): entitled to benefits in kind in month `m` of the investigation. A claimant
    who must pay his own contributions loses the right at the end of the second month for which
    he has not paid them. -/
def claimantEntitledIn (r : UnpaidReading) (c : OldClaimant) (m : Nat) : Bool :=
  claimantConditions c &&
    match c.contributionsCollectedBy, lastMonth r c.paid with
    | some _, some e => decide (m ≤ e)
    | _, _ => true

/-- Art. 26(3): which refund after the award. -/
inductive RefundReading where
  /-- Only the institution bearing the cost under Art. 28 refunds (the default, the text). -/
  | art28Only
  /-- Also the institution designated under Art. 28a by the rules of Art. 28(2). -/
  | withArt28a
  deriving DecidableEq, Repr

/-- Art. 26(3): the Member State whose institution finally bears the cost of the claimant's
    benefits in kind. The institution that collected the contributions under para. 2; otherwise
    the institution bearing the cost under Art. 28 after the award refunds the institution of the
    place of residence; in the other cases that institution keeps the cost (assumption).
    `none`: Art. 26 gives no right. -/
def oldClaimantCharge (rr : RefundReading) (c : OldClaimant) : Option MemberState :=
  if claimantConditions c then
    match c.contributionsCollectedBy with
    | some s => some s
    | none =>
      match oldOutcome c.awarded, rr with
      | .art28 s, _ => some s
      | .art28a s, .withArt28a => some s
      | _, _ => some c.awarded.residence
  else none

/-- Art. 26(2): two months without payment, consecutive or not, end the right in the cumulative
    reading; only two consecutive ones in the other. -/
theorem unpaid_readings_differ :
    lastMonth .cumulative [false, true, false, true] = some 2 ∧
    lastMonth .consecutive [false, true, false, true] = none := by decide

/-- Art. 26(2): a claimant who pays his own contributions every month keeps the right. -/
theorem claimant_paying_keeps_right (r : UnpaidReading) (c : OldClaimant) (m : Nat)
    (hc : claimantConditions c = true) (hp : ∀ b ∈ c.paid, b = true) :
    claimantEntitledIn r c m = true := by
  have hu : ∀ (l : List Bool) (i : Nat), (∀ b ∈ l, b = true) → unpaidFrom l i = [] := by
    intro l
    induction l with
    | nil => intro _ _; rfl
    | cons b l ih =>
      intro i h
      have hb : b = true := h b (List.mem_cons_self ..)
      simp only [unpaidFrom, hb, ↓reduceIte]
      exact ih _ (fun x hx => h x (List.mem_cons_of_mem _ hx))
  have hk : ∀ (l : List Bool) (i : Nat), (∀ b ∈ l, b = true) → consecutiveFrom l i = none := by
    intro l
    induction l with
    | nil => intro _ _; rfl
    | cons b l ih =>
      intro i h
      have hb : b = true := h b (List.mem_cons_self ..)
      subst hb
      simp only [consecutiveFrom]
      exact ih _ (fun x hx => h x (List.mem_cons_of_mem _ hx))
  have hl : lastMonth r c.paid = none := by
    cases r
    · simp [lastMonth, hu c.paid 0 hp]
    · simp [lastMonth, hk c.paid 0 hp]
  simp only [claimantEntitledIn, hc, hl, Bool.true_and]
  split <;> simp_all

/-- Art. 26(3): when no contributions are collected and the award gives a case of Art. 28, the
    claimant's benefits are charged to the State bearing the cost under Art. 28, as under Art.
    22(2) of 883/2004 for the same pensioner. -/
theorem claimant_same_under_art28 (rr : RefundReading) (c : OldClaimant) (s : MemberState)
    (hc : claimantConditions c = true) (hn : c.contributionsCollectedBy = none)
    (ho : oldOutcome c.awarded = .art28 s) :
    oldClaimantCharge rr c = some s ∧
      claimantCharge ⟨merged c.awarded, true, true⟩ = some s := by
  constructor
  · simp [oldClaimantCharge, hc, hn, ho]
  · have hb : costBearer (merged c.awarded) = some s := by
      rw [← oldCostBearer_eq]; simp [oldCostBearer, ho, Outcome1408.bearer]
    simp [claimantCharge, hb]

/-- Art. 26(3): a claimant who pays his own contributions in the State of residence is charged
    to it, while Art. 22(2) of 883/2004 charges the State that becomes competent. Residence in
    Italy, pension claimed from France only, no right in Italy after the award. -/
theorem claimant_charge_differs :
    ∃ c : OldClaimant, oldClaimantCharge .art28Only c = some .IT ∧
      claimantCharge ⟨c.awarded, true, true⟩ = some .FR :=
  ⟨{ awarded := { residence := .IT, pensions := [⟨.FR, true, 300, 2025⟩],
                  entitledInResidence := false, residenceBasedScheme := false },
     ceasesDuringInvestigation := true, entitledInResidence := true,
     entitledElsewhereIfResiding := false, contributionsCollectedBy := some .IT },
   by decide, by decide⟩

/-- Art. 26(1): 1408/71 accepts a hypothetical right under the legislation of any other Member
    State; Art. 22(1) of 883/2004 asks for the insurance conditions of the State that would
    become competent. This claimant, living in Italy and claiming a French pension, would be
    entitled under the legislation of a third Member State if residing there, but does not
    satisfy the insurance conditions of French legislation during the investigation. -/
theorem claimant_conditions_differ :
    ∃ c : OldClaimant, oldClaimantCharge .art28Only c ≠ none ∧
      claimantCharge ⟨c.awarded, true, false⟩ = none :=
  ⟨{ awarded := { residence := .IT, pensions := [⟨.FR, true, 300, 2025⟩],
                  entitledInResidence := false, residenceBasedScheme := false },
     ceasesDuringInvestigation := true, entitledInResidence := false,
     entitledElsewhereIfResiding := true },
   by decide, by decide⟩

/-! ## Members of the family (Art. 29) and cash benefits -/

/-- Art. 29(1)(a), and Arts. 27, 28(1)(a) and 28a for members of the family residing with the
    pensioner: benefits in kind for a member of the family residing in `home` are provided by the
    institution of `home` under its legislation, at the expense of the pensioner's cost bearer
    (provider, payer). When `home` is the competent State, the competent institution provides
    them at its expense. Art. 29(2): after a transfer of residence to the State of the pensioner,
    `home` is that State, even if benefits were already received for the same case. Art. 34(2):
    nothing here for a member of the family entitled on the basis of an activity. -/
def oldFamilyInKind (p : Pensioner) (home : MemberState) (memberActivity : Bool) :
    Option (MemberState × MemberState) :=
  if memberActivity then none else (oldCostBearer p).map fun s => (home, s)

/-- Arts. 28(1)(b), 29(1)(b) and (2)(b) and 31(1)(b): the Member State whose competent institution
    pays the sickness cash benefits, as determined by Art. 27 or 28(2). -/
def oldCashBenefitsState (p : Pensioner) : Option MemberState := oldCostBearer p

/-- Arts. 28(1)(b), 29(1)(b) and 31(1)(b): the institution that pays the cash benefits out, on
    behalf of the competent institution where the two institutions agree (`agreement`). -/
def cashProvider (p : Pensioner) (place : MemberState) (agreement : Bool) :
    Option MemberState :=
  if agreement then (oldCashBenefitsState p).map fun _ => place else oldCashBenefitsState p

/-- Art. 29(1)(a), last clause: a member of the family residing in the competent State receives
    the benefits from its institution at its expense. -/
theorem family_in_competent_state (p : Pensioner) (s : MemberState)
    (h : oldCostBearer p = some s) : oldFamilyInKind p s false = some (s, s) := by
  simp [oldFamilyInKind, h]

/-- Art. 29 of 1408/71 and Art. 26 of 883/2004 give the family the same provider and payer. -/
theorem family_same_as_new (p : Pensioner) (home : MemberState) :
    oldFamilyInKind p home false = inKind (merged p) home := by
  simp [oldFamilyInKind, inKind, oldCostBearer_eq]

/-! ## Substantial benefits in kind (Art. 30) -/

/-- A right to a prosthesis, a major appliance or another substantial benefit in kind. -/
structure SubstantialBenefit where
  /-- Art. 24(2): on the Administrative Commission's list (an input). -/
  listed : Bool
  /-- The State whose institution recognised the right. -/
  recognisedBy : MemberState
  /-- The right was recognised before the cost of the person's benefits in kind passed to the
      institution of another Member State (assumption on "becomes insured"). -/
  recognisedBeforeChange : Bool
  deriving DecidableEq, Repr

/-- Art. 30 with Art. 24(1): the benefit is provided at the expense of the institution that
    recognised the right, even if granted after the change; otherwise at the expense of the
    current cost bearer. -/
def substantialBearer (b : SubstantialBenefit) (current : Option MemberState) :
    Option MemberState :=
  if b.listed && b.recognisedBeforeChange then some b.recognisedBy else current

/-- Art. 30 with Art. 24(1): a listed benefit recognised before the change stays with the first
    institution, whichever State now bears the pensioner's cost. -/
theorem substantial_stays_with_first (b : SubstantialBenefit) (current : Option MemberState)
    (hl : b.listed = true) (hr : b.recognisedBeforeChange = true) :
    substantialBearer b current = some b.recognisedBy := by
  simp [substantialBearer, hl, hr]

/-! ## Stays outside the State of residence (Art. 31) -/

/-- Art. 31(1): the pensioner is entitled under the legislation of one of the States paying the
    pension (Arts. 27 to 28a, or a pension only from the State of residence). -/
def entitledUnderPensionState : Outcome1408 → Bool
  | .ownState _ | .art27 _ | .art28 _ | .art28a _ => true
  | _ => false

/-- Art. 31(1)(a) and (2): benefits in kind for the pensioner or a member of the family residing
    in `home` and staying in `stay`: those necessary on medical grounds during the stay, taking
    account of their nature and of the expected length of the stay (`medicallyNecessary`); for a
    benefit on the list of Art. 22(1a) (`listed`), only with the prior agreement of the
    providing institution (`agreed`). The result is (provider, institution charged): the
    institution of the place of stay provides, at the expense of the institution of the place of
    residence of the person staying (French text; see the module docstring). -/
def oldStayCharge (p : Pensioner) (home stay : MemberState)
    (medicallyNecessary listed agreed : Bool) : Option (MemberState × MemberState) :=
  if entitledUnderPensionState (oldOutcome p) && stay != home && medicallyNecessary &&
      (!listed || agreed) then some (stay, home)
  else none

/-- Art. 31(1)(a): the benefits during a stay are charged to the institution of residence of the
    person staying, never to another institution. -/
theorem stay_charged_to_residence (p : Pensioner) (home stay : MemberState) (m l a : Bool)
    (x : MemberState × MemberState) (h : oldStayCharge p home stay m l a = some x) :
    x = (stay, home) := by
  unfold oldStayCharge at h
  split at h
  · exact (Option.some.inj h).symm
  · simp at h

/-- Art. 31(2) with Art. 22(1a): a listed benefit without prior agreement is not provided. -/
theorem listed_needs_agreement (p : Pensioner) (home stay : MemberState) (m : Bool) :
    oldStayCharge p home stay m true false = none := by
  simp [oldStayCharge]

/-- Art. 31 of 1408/71 and Art. 27(4) of 883/2004 charge the same State when the State of
    residence bears the cost. -/
theorem stay_charge_same_when_residence_bears (p : Pensioner) (stay : MemberState) (f : Bool)
    (x : MemberState × MemberState)
    (h : oldStayCharge p p.residence stay true false false = some x)
    (hb : oldCostBearer p = some p.residence) :
    some x.2 = stayCostBearer (merged p) .stay p.residence f := by
  rw [stay_charged_to_residence p _ _ _ _ _ x h]
  simp [stayCostBearer, ← oldCostBearer_eq, hb]

/-- Art. 31(1)(a) of 1408/71 charges a stay to the institution of residence, Art. 27(4) of
    883/2004 to the State bearing the cost. Residence in Italy without a right there, pension from
    France, stay in Spain. The institution charged, not the final burden: the reimbursements
    between institutions (Art. 36, Regulation 574/72) are in `OldReimbursements`. -/
theorem stay_charge_differs :
    ∃ p : Pensioner, oldStayCharge p .IT .ES true false false = some (.ES, .IT) ∧
      stayCostBearer p .stay .IT false = some .FR :=
  ⟨{ residence := .IT, pensions := [⟨.FR, true, 300, 2010⟩], entitledInResidence := false,
     residenceBasedScheme := false }, by decide, by decide⟩

/-! ## Contributions (Art. 33) -/

/-- Art. 33(1): the deduction that the institution of State `s` may make from the pension it
    pays: the deduction calculated under its legislation (`computed s`, which may include pensions
    paid by other States in its basis, Nikula, point 1), within the pension paid by the
    institutions of that State (`pension s`), only if `s` pays a pension and bears the cost under
    Arts. 27 to 28a; nothing otherwise. Registration with the institution of residence plays no
    part (van Delft). Art. 34(2): no limit from Art. 33 for a person entitled on the basis of an
    activity. -/
def oldAllowedDeduction (p : Pensioner) (computed pension : MemberState → Nat)
    (s : MemberState) : Nat :=
  if p.activity then computed s
  else if oldCostBearer p = some s ∧ paysPension p s = true then min (computed s) (pension s)
  else 0

/-- The branches for Art. 33(2) and Rundgren, point 3. -/
inductive ContributionBranch where
  /-- Sickness and maternity (Art. 33(2)). -/
  | sicknessMaternity
  /-- Old-age, invalidity or unemployment; `similarBorneByPensionState`: the person is entitled
      to benefits with a similar purpose borne by the State competent for pensions. -/
  | other (similarBorneByPensionState : Bool)
  deriving DecidableEq, Repr

/-- Art. 33(2): in the cases of Art. 28a, contributions due by virtue of residence under the
    legislation of the State of residence (`due`) are not payable; Rundgren, point 3, extends this
    to contributions for other branches whose similar benefits are borne by the pension State. -/
def oldResidenceContribution (b : ContributionBranch) (p : Pensioner) (due : Nat) : Nat :=
  match oldOutcome p, b with
  | .art28a _, .sicknessMaternity => 0
  | .art28a _, .other true => 0
  | _, _ => due

/-- Art. 33(1) and Nikula: the deduction never exceeds the pension paid by the deducting State. -/
theorem deduction_le_pension (p : Pensioner) (computed pension : MemberState → Nat)
    (s : MemberState) (ha : p.activity = false) :
    oldAllowedDeduction p computed pension s ≤ pension s := by
  unfold oldAllowedDeduction
  simp only [ha, Bool.false_eq_true, ↓reduceIte]
  split
  · exact Nat.min_le_right _ _
  · exact Nat.zero_le _

/-- Art. 33(1): only the State bearing the cost, and paying a pension, deducts. -/
theorem deduction_only_bearer_paying (p : Pensioner) (computed pension : MemberState → Nat)
    (s : MemberState) (ha : p.activity = false) (h : 0 < oldAllowedDeduction p computed pension s) :
    oldCostBearer p = some s ∧ paysPension p s = true := by
  unfold oldAllowedDeduction at h
  simp only [ha, Bool.false_eq_true, ↓reduceIte] at h
  split at h
  · assumption
  · exact absurd h (Nat.lt_irrefl 0)

/-- Art. 33(1) of 1408/71 never allows more than Art. 30(1) of 883/2004 for sickness
    contributions, for a pensioner with one pension per State. -/
theorem old_deduction_le_new (v : Version) (r : LtcReading) (p : Pensioner)
    (computed pension : MemberState → Nat) (s : MemberState) (ha : p.activity = false)
    (h : (p.pensions.map (·.state)).Nodup) :
    oldAllowedDeduction p computed pension s ≤ allowedDeduction v r .sickness p computed s := by
  have hb := oldCostBearer_eq_of_nodup p h
  unfold oldAllowedDeduction allowedDeduction
  simp only [ha, Bool.false_eq_true, ↓reduceIte, art30Covers, Bool.not_true, Bool.or_self]
  split
  · rename_i hc
    rw [← hb, hc.1]
    simp only [↓reduceIte]
    exact Nat.min_le_left _ _
  · exact Nat.zero_le _

/-- Art. 33(2): in the cases of Art. 28a the State of residence collects nothing for sickness and
    maternity, neither from the pensions nor by virtue of residence. -/
theorem art28a_residence_free (p : Pensioner) (computed pension : MemberState → Nat) (due : Nat)
    (s : MemberState) (h : oldOutcome p = .art28a s) (ha : p.activity = false) :
    oldAllowedDeduction p computed pension p.residence = 0 ∧
      oldResidenceContribution .sicknessMaternity p due = 0 := by
  have hne := art28a_not_residence p s h
  have hb : oldCostBearer p ≠ some p.residence := by
    simp only [oldCostBearer, h, Outcome1408.bearer, ne_eq, Option.some.injEq]
    exact hne
  constructor
  · simp [oldAllowedDeduction, ha, hb]
  · simp [oldResidenceContribution, h]

end EuLaw.Social.OldPensionersSickness
