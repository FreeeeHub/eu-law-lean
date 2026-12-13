import EuLawLean.Social.SocialSecurity
import EuLawLean.Social.PensionProcedure
import EuLawLean.Time.Reg1182_71

/-!
# Unemployment and family benefits procedure: Title III, Chapters V and VI of Regulation (EC)
  No 987/2009

Time limits, documents, information between institutions and provisional payments for
unemployment benefits (Arts. 54 to 57, and the former Art. 70) and family benefits (Arts. 58 to
61).

Source: Regulation (EC) No 987/2009 laying down the procedure for implementing Regulation (EC)
No 883/2004 (the implementing Regulation), <https://eur-lex.europa.eu/eli/reg/2009/987/oj>, in
the consolidated text `02009R0987-20261101` retrieved from CELLAR on 12 December 2026, compared
with the previous consolidated text `02009R0987-20180101` (the version in force before
1 November 2026: no amendment was made between Regulation (EU) 2017/492 and Regulation (EU)
2026/2359) and with Regulation (EU) 2026/2359 itself (OJ L, 2026/2359, 27.10.2026, Art. 2,
points (22) to (27)). "Basic Regulation" means Regulation (EC) No 883/2004.

## Versions applicable on 12 December 2026

Regulation (EU) 2026/2359 entered into force on 1 November 2026 (its Art. 3). It rewrote
Arts. 54(1), 55(1), (4), (5) and (7) and 56(-1), (1) and (3), inserted Arts. 54a and 56a and
deleted Art. 70 and Annex 5, all with application from 2 November 2028 (Art. 97, second
paragraph, point (2)(j) to (n), (p) and (v)). Only the title of Art. 57 changed with effect from
1 November 2026 (it now also cites Art. 60a of the basic Regulation). Arts. 58 to 61 were not
amended. So on 12 December 2026:

* Arts. 54(1), 55(1), (4), (5) and (7) apply in their earlier version; the version is selected by
  the date of the situation (`versionOn`).
* Art. 56 and the former Art. 70 with Annex 5 apply in their earlier version, and Art. 94a(1)
  keeps them for unemployment benefits applied for before 2 November 2028, even after that date.
  For persons for whom Luxembourg was the competent Member State during their last activity, the
  earlier version applies until 2 November 2031, or 2 November 2033 if Luxembourg notifies a
  prolongation, and Art. 56a does not apply to Luxembourg in that timeframe (Art. 97, third and
  fourth paragraphs). The version is selected by `transitionalVersion`.
* Arts. 54a and 56a do not apply yet.

Both versions are modelled where they differ. The former Art. 70 is not in the article list of
the consolidated text (it is shown as deleted), but it still applies under Art. 94a(1).

This module reuses `MemberState`, `Version`, `versionOn`, `reformDate`, `dedup` and
`unemploymentState` from `EuLawLean/Social/SocialSecurity.lean`, `overpaid` from
`EuLawLean/Social/PensionProcedure.lean`, and computes time limits with
`EuLawLean/Time/Reg1182_71.lean`.

## What is modelled

1. Art. 54: the institutions contacted to establish the periods (Art. 12(1) applied mutatis
   mutandis to Art. 61, or from 2 November 2028 Art. 60a, of the basic Regulation), the reference
   income of the institution of the place of residence (para. 2), the members of the family
   counted as if they resided in the competent Member State, and the exception (para. 3).
2. Art. 54a (from 2 November 2028): the institution that investigates the claim, the immediate
   forwarding, the single date of claim, and the next step after the investigation.
3. Art. 55: the provisions of the basic Regulation for which the document is required, the
   contents of the document in each version, the registration time limit and the period before
   registration that it protects, the end of the retention period, the contact between
   institutions when the document is missing, the monthly follow-up (on request in the earlier
   version, always in the new one), and the situations to which paras. 2 to 6 apply mutatis
   mutandis (para. 7).
4. Art. 56, both versions: the duties of the person, the employment services and the
   institutions, and the priority of the obligations in the Member State providing the benefits.
   Art. 56a: when and to whom it applies, the Member States that cooperate (para. 1), access to
   EURES and to cross-border support services (para. 2).
5. Art. 57: Arts. 54 and 55 apply to special unemployment schemes for civil servants, Art. 56
   does not, and the competent institution pays as if the person resided in its territory.
6. Former Art. 70: the time limit of the reimbursement request, its consequence, the payment time
   limit and the start of interest (Arts. 67(5) and 68 applied mutatis mutandis), the maximum
   amount and Annex 5.
7. Art. 58: the cost sharing where the order of priority cannot be established from the
   children's residence.
8. Art. 59: change of the applicable legislation or of the competence during a calendar month.
9. Art. 60: who may apply, the three conclusions of the institution to which the application is
   made, the provisional decision, the two-month time limit and the effect of silence, the
   payments at each stage with the differential supplement, the difference of views (Art. 6(2)
   to (5)), and the recovery of the excess (para. 5, through Art. 73 in each version).
10. Art. 61: the forwarding of an application for orphans' benefits and the Member State that
    pays them.

Arithmetic: amounts are natural numbers (for example cents), periods of insurance or residence
are whole months. Halves are rounded down (Art. 58 gives no rounding rule).

Assumptions (also stated at each definition):
* Time limits of the Regulations are computed with Regulation (EEC, Euratom) No 1182/71, with the
  public holidays of the Member State where the act is to be done (Art. 2(1) of that
  Regulation): those of the Member State to which the unemployed person goes for the
  registration (Art. 55(1)(b)), those of the institution that must take a position for
  Art. 60(3).
* Art. 55: the retention period of Art. 64(1)(c) of the basic Regulation is a duration of
  entitlement, not a time limit for an act; it ends on the same date `n` months later, without
  the extension of Art. 3(4) of Regulation 1182/71.
* Art. 55(1): informing the competent institution before departure is read as a condition of the
  retention ("in order to be covered by"); providing the document is not (para. 2).
* Art. 59: a change that takes effect on the first day of a month is not a change "during" that
  month: the new institution pays that whole month.
* Art. 60(3): a position taken after the two months is treated as silence; whether a late
  disagreement may still open the procedure of para. 4 is not decided here.
* Art. 60(3): while the forwarded institution has not yet taken a position, the institution to
  which the application was made provides only the differential supplement, as Art. 68(3)(a) of
  the basic Regulation says, so the family receives less than the higher amount for up to two
  months; any provisional award under Art. 7 of the implementing Regulation is not modelled.
* Art. 60(4) with Art. 6(2): during a difference of views, only the institution of the
  children's residence pays, the benefits of its own legislation; the other institution does not
  pay a differential supplement in the meantime, although it would owe at least that supplement
  whichever legislation finally has priority. This is the literal reading of Art. 6(2).
* Art. 6(3): the matter may go to the Administrative Commission from the date one month after the
  difference of views arose (31 January gives 28 February); the other reading, once the month has
  fully elapsed, gives the day after.
* Art. 70: "within six months of the end of the calendar half-year" is computed with Art. 3 of
  Regulation 1182/71 from the last day of the half-year, so a time limit running from 30 June
  ends on 30 December (moved to the next working day if needed). The other reading, the end of the
  following half-year, is `requestDeadlineNextHalfYear`; the two differ by one day for the first
  half-year.
* Art. 70: the maximum amount of the reimbursement is compared with the total paid in the
  reimbursement period, not month by month.
* Art. 61 with Art. 69(1) of the basic Regulation: among legislations with equal periods, the one
  listed first is examined first.

Art. 87b(6) and (7) of the basic Regulation are the counterpart of Art. 94a(1): Title III,
Chapter 6, in its earlier version continues to apply to unemployment benefits applied for before
the dates of application of Art. 91, and Chapter 8 in its earlier version to family benefits for
children born before 2 November 2028. Art. 55 has no such rule: its new version applies from
2 November 2028 to every situation, including those still governed by the earlier Art. 65a of the
basic Regulation, to which the new Art. 55 no longer refers; the model follows the text.

Inputs taken from the basic Regulation (modelled in other pull requests): the conditions and the
retention period of Arts. 61 to 65, the seven-day registration period of Art. 64(1)(b) and its
extension, the order of priority of Art. 68(1), the amounts under each legislation and the
differential supplement of Art. 68(2) (with its exception for entitlements based on residence
only), the list of benefits of Art. 68b and Annex XIII, and the acquisition of a right under
Art. 69(1). National law (amounts, conditions of entitlement, ceilings) is an input.

Not modelled: the format and content of the documents set by the Administrative Commission
(Art. 54a(3)), the content of the agreements on procedures and time limits of Arts. 55(6) and
56a(1) (inputs), the duty to inform of Art. 55(3), the checks of Art. 55(5) beyond the
information of the competent institution, the services offered by EURES under Regulation (EU)
2016/589, the list of orphans' benefits drawn up by the Administrative Commission (Art. 61), the
recovery procedure of Art. 73
beyond its time limit, and Arts. 66(1) and 67(6) and (7) to which the former Art. 70 refers.
-/

namespace EuLaw.Social.UnemploymentFamilyProcedure

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Social.SocialSecurity

/-! ## Versions (Art. 94a(1) and Art. 97) -/

/-- Art. 97, third and fourth paragraphs: the last day of the Luxembourg timeframe, 2 November
    2031, or 2 November 2033 if Luxembourg notified a prolongation. The earlier versions apply
    "until" that date, read as including it (as `art65Version` in `SocialSecurity`). -/
def luxembourgEnd (prolonged : Bool) : Date :=
  if prolonged then ⟨2033, 11, 2⟩ else ⟨2031, 11, 2⟩

/-- Art. 94a(1) and Art. 97, second paragraph, point (2)(m), (p) and (v), third and fourth
    paragraphs: the version of Art. 56, of the former Art. 70 and of Annex 5 applicable on date `d`
    to unemployment benefits applied for on `application`, for a person whose competent Member
    State during the last activity was `lastCompetent`. The earlier version continues to apply to
    applications submitted before 2 November 2028 and, for Luxembourg, until the end of its
    timeframe. Art. 87b(6) of the basic Regulation keeps Title III, Chapter 6, of that Regulation
    in its earlier version for the same applications, so the reimbursement of its former
    Art. 65(6) and (7) still exists for them. -/
def transitionalVersion (application d : Date) (lastCompetent : MemberState) (prolonged : Bool) :
    Version :=
  if lastCompetent = .LU then
    if application ≤ luxembourgEnd prolonged ∨ d ≤ luxembourgEnd prolonged then .current
    else .reformed
  else if application < reformDate then .current else versionOn d

/-- Art. 97, third paragraph, last sentence: Art. 56a applies from 2 November 2028, except to
    Luxembourg during its timeframe. -/
def art56aBinds (d : Date) (s : MemberState) (prolonged : Bool) : Bool :=
  versionOn d == .reformed && !(s == .LU && decide (d ≤ luxembourgEnd prolonged))

theorem reformDate_le_luxembourgEnd (p : Bool) : reformDate ≤ luxembourgEnd p := by
  cases p <;> decide

/-- Before 2 November 2028 the earlier version applies to every application already made. -/
theorem transitional_before_reform (a d : Date) (s : MemberState) (p : Bool)
    (h : d < reformDate) (ha : a ≤ d) : transitionalVersion a d s p = .current := by
  have hl := reformDate_le_luxembourgEnd p
  have h1 : d.toDays < reformDate.toDays := h
  have h2 : reformDate.toDays ≤ (luxembourgEnd p).toDays := hl
  have h3 : a.toDays ≤ d.toDays := ha
  unfold transitionalVersion
  split
  · have : d ≤ luxembourgEnd p := show d.toDays ≤ (luxembourgEnd p).toDays by omega
    simp [this]
  · have : a < reformDate := show a.toDays < reformDate.toDays by omega
    simp [this]

/-- Art. 94a(1): an application submitted before 2 November 2028 keeps the earlier Art. 56 and
    Art. 70 at any later date. -/
theorem early_application_keeps_old (a d : Date) (s : MemberState) (p : Bool)
    (hs : s ≠ .LU) (ha : a < reformDate) : transitionalVersion a d s p = .current := by
  simp [transitionalVersion, hs, ha]

/-- Art. 97, second paragraph, point (2): an application submitted from 2 November 2028 falls
    under the new text, except for Luxembourg. -/
theorem late_application_reformed (a d : Date) (s : MemberState) (p : Bool)
    (hs : s ≠ .LU) (ha : reformDate ≤ a) (hd : a ≤ d) :
    transitionalVersion a d s p = .reformed := by
  have h1 : reformDate.toDays ≤ a.toDays := ha
  have h2 : a.toDays ≤ d.toDays := hd
  have hn : ¬ a < reformDate := fun h => by
    have : a.toDays < reformDate.toDays := h
    omega
  have hv : reformDate ≤ d := show reformDate.toDays ≤ d.toDays by omega
  simp [transitionalVersion, hs, hn, versionOn, hv]

/-- Art. 97, third paragraph: for Luxembourg the earlier text applies until the end of the
    timeframe, whatever the date of the application. -/
theorem luxembourg_keeps_old (a d : Date) (p : Bool) (hd : d ≤ luxembourgEnd p) :
    transitionalVersion a d .LU p = .current := by
  simp [transitionalVersion, hd]

/-- Art. 97, third paragraph: Art. 56a never applies to Luxembourg in its timeframe. -/
theorem art56a_not_luxembourg (d : Date) (p : Bool) (hd : d ≤ luxembourgEnd p) :
    art56aBinds d .LU p = false := by
  simp [art56aBinds, hd]

/-! ## Aggregation and calculation of unemployment benefits (Art. 54) -/

/-- The provision of the basic Regulation to which Art. 54(1) applies Art. 12(1) mutatis
    mutandis. -/
inductive AggregationProvision where
  /-- Art. 61 of the basic Regulation, in the version applicable until 1 November 2028. -/
  | art61
  /-- Art. 60a of the basic Regulation (special rules on the aggregation of periods), from
      2 November 2028 (Art. 97, second paragraph, point (2)(j)). -/
  | art60a
  deriving DecidableEq, Repr

/-- Art. 54(1), first sentence, in each version. -/
def aggregationProvision : Version → AggregationProvision
  | .current => .art61
  | .reformed => .art60a

/-- Art. 54(1), first sentence, with Art. 12(1): the competent institution contacts the
    institutions of the Member States to whose legislation the person has also been subject, to
    determine all the periods completed under their legislation. The document on the periods of
    the last activity that the person may submit (second sentence) is "without prejudice to the
    underlying obligations of the institutions": it does not change this list. -/
def institutionsToContact (competent : MemberState) (career : List MemberState) :
    List MemberState :=
  (dedup career).filter (· != competent)

/-- Art. 54(2) with Art. 62(3) of the basic Regulation: the salary or professional income that the
    institution of the place of residence takes into account is the one received in the Member
    State of the last activity, which the competent institution of that Member State provides,
    without delay, at its request; it is taken into account under the conditions and limitations
    of the legislation of the place of residence, here an optional ceiling (input). -/
def referenceIncome (lastActivityIncome : Nat) (residenceCeiling : Option Nat) : Nat :=
  match residenceCeiling with
  | none => lastActivityIncome
  | some c => min c lastActivityIncome

/-- Art. 54(3): the number of members of the family that the competent institution takes into
    account, where its legislation makes the calculation vary with that number. Members residing
    in another Member State count as if they resided in the competent Member State, except where,
    in the Member State where they reside, another person is entitled to unemployment benefits
    calculated on the basis of the number of members of the family (`otherEntitledIn`).
    `members` gives the Member State of residence of each member. -/
def familyMembersCounted (competent : MemberState) (members : List MemberState)
    (otherEntitledIn : MemberState → Bool) : Nat :=
  (members.filter fun r => r == competent || !otherEntitledIn r).length

/-- Art. 54(1) with Art. 12(1): the competent institution never contacts itself. -/
theorem competent_not_contacted (c : MemberState) (l : List MemberState) :
    c ∉ institutionsToContact c l := by
  simp [institutionsToContact]

/-- Art. 62(3) of the basic Regulation: the residence institution never takes into account more
    than the income actually received in the last activity. -/
theorem referenceIncome_le (i : Nat) (c : Option Nat) : referenceIncome i c ≤ i := by
  cases c with
  | none => exact Nat.le_refl _
  | some c => exact Nat.min_le_right _ _

/-- Art. 54(3): the family is never counted larger than it is. -/
theorem familyMembersCounted_le (c : MemberState) (m : List MemberState)
    (o : MemberState → Bool) : familyMembersCounted c m o ≤ m.length :=
  List.length_filter_le _ _

/-- Art. 54(3), first sentence: without another person entitled in the Member States of
    residence, every member of the family counts, wherever he or she resides. -/
theorem familyMembersCounted_all (c : MemberState) (m : List MemberState) :
    familyMembersCounted c m (fun _ => false) = m.length := by
  simp [familyMembersCounted]

/-- Art. 54(3), second sentence: the members residing where another person receives
    family-dependent unemployment benefits are not counted by the competent institution. -/
theorem familyMembersCounted_excluded (c r : MemberState) (o : MemberState → Bool)
    (hr : r ≠ c) (ho : o r = true) (m : List MemberState) :
    familyMembersCounted c (r :: m) o = familyMembersCounted c m o := by
  have : (r == c) = false := by simpa using hr
  simp [familyMembersCounted, this, ho]

/-! ## Claims under Art. 61(2) of the basic Regulation (Art. 54a, from 2 November 2028) -/

/-- Art. 54a(1): the Member State whose institution receives and investigates the claim, that of
    the most recent period of insurance, employment or self-employment; a claim submitted to the
    institution of the Member State of Art. 61(2) of the basic Regulation is forwarded to it
    immediately. `none` under the version applicable until 1 November 2028, when Art. 54a does not
    apply. -/
def art54aInvestigatingState (v : Version) (mostRecent : MemberState) : Option MemberState :=
  match v with
  | .current => none
  | .reformed => some mostRecent

/-- Art. 54a(1), second sentence: the claim was submitted to the institution of the Member State
    of Art. 61(2) of the basic Regulation and must be forwarded immediately. -/
def art54aForwarded (v : Version) (mostRecent submittedTo : MemberState) : Bool :=
  v == .reformed && submittedTo != mostRecent

/-- Art. 54a(1), last sentence: the date on which the initial claim was submitted applies to all
    institutions concerned, whatever the date on which the claim was forwarded. -/
def art54aClaimDate (initialClaim : Date) (_forwardedOn : Option Date) : Date := initialClaim

/-- What the institution of the Member State of the most recent period does after investigating
    the claim (Art. 54a(2)). -/
inductive Art54aStep where
  /-- The conditions for aggregation of Art. 61(1) of the basic Regulation are satisfied: Art. 54a
      has nothing more to say. -/
  | conditionsMet
  /-- Art. 54a(2), first sentence: it is evident that the person completed the period of
      Art. 61(2): the document is sent immediately to the institution of that Member State. -/
  | sendDocument
  /-- Art. 54a(2), second sentence: it is not evident: that institution is contacted first, to
      determine whether the period was completed there, and the document is sent afterwards. -/
  | contactThenSend
  deriving DecidableEq, Repr

/-- Art. 54a(2). -/
def art54aStep (meetsArt61_1 evident : Bool) : Art54aStep :=
  if meetsArt61_1 then .conditionsMet else if evident then .sendDocument else .contactThenSend

/-- Art. 54a does not apply before 2 November 2028. -/
theorem art54a_not_yet (m : MemberState) : art54aInvestigatingState .current m = none := rfl

/-- Art. 54a(1), last sentence: forwarding never changes the date of the claim. -/
theorem art54a_same_date (d : Date) (f : Option Date) : art54aClaimDate d f = d := rfl

/-- Art. 54a(2): the document is never sent without contact when the completion of the period is
    not evident. -/
theorem art54a_contact_first (m : Bool) (hm : m = false) :
    art54aStep m false = .contactThenSend := by
  simp [art54aStep, hm]

/-! ## Unemployed persons going to another Member State (Art. 55) -/

/-- Provisions of the basic Regulation referred to in Art. 55. -/
inductive BasicProvision where
  /-- Art. 64: export of benefits to seek work in another Member State. -/
  | art64
  /-- Art. 64a(1), from 2 November 2028: Member State that becomes competent under Art. 61(2). -/
  | art64a_1
  /-- Art. 64a(2), from 2 November 2028: seeking work in a third Member State. -/
  | art64a_2
  /-- Art. 65(4), from 2 November 2028: seeking work in the Member State of residence. -/
  | art65_4
  /-- Art. 65a, until 1 November 2028 (self-employed frontier workers). -/
  | art65a
  /-- Art. 65a(3), until 1 November 2028. -/
  | art65a_3
  deriving DecidableEq, Repr

/-- Art. 55(1): the provisions under which an unemployed person going to another Member State
    must inform the competent institution and request the document: Art. 64 or Art. 65a of the
    basic Regulation in the earlier version; Art. 64, Art. 64a(2) or Art. 65(4) in the new one. -/
def documentRequiredFor : Version → List BasicProvision
  | .current => [.art64, .art65a]
  | .reformed => [.art64, .art64a_2, .art65_4]

/-- Art. 55(7): the situation to which paras. 2 to 6 apply mutatis mutandis: Art. 65a(3) of the
    basic Regulation in the earlier version, Art. 64a(1) in the new one. -/
def mutatisMutandis : Version → BasicProvision
  | .current => .art65a_3
  | .reformed => .art64a_1

/-- Items of the document of Art. 55(1). -/
inductive DocumentItem where
  /-- The person retains the entitlement under the conditions of Art. 64(1)(b) of the basic
      Regulation (both versions). -/
  | retentionCertified
  /-- Art. 55(1)(a), earlier version: the date on which the person ceased to be available to the
      employment services of the competent State. -/
  | ceasedAvailable
  /-- Art. 55(1)(b), earlier version: the period granted under Art. 64(1)(b) of the basic
      Regulation to register in the Member State to which the person has gone. -/
  | registrationPeriod
  /-- Art. 55(1)(c), earlier version: the maximum period of retention under Art. 64(1)(c). -/
  | maximumRetention
  /-- Art. 55(1)(d), earlier version: circumstances likely to affect the entitlement. -/
  | circumstances
  deriving DecidableEq, Repr

/-- Art. 55(1): the contents that the implementing Regulation itself requires. The earlier version
    lists points (a) to (d) and has the institution inform the person of his or her obligations;
    the new paragraph 1 keeps only the certification. -/
def documentContents : Version → List DocumentItem
  | .current => [.retentionCertified, .ceasedAvailable, .registrationPeriod, .maximumRetention,
      .circumstances]
  | .reformed => [.retentionCertified]

/-- An unemployed person going to another Member State to seek work. -/
structure Departure where
  /-- The date on which the person ceased to be available to the employment services of the
      Member State left (Art. 55(1)(a), earlier version). -/
  ceasedAvailable : Date
  /-- Art. 55(1): the person informed the competent institution before departure and requested
      the document. -/
  informedBefore : Bool
  /-- Art. 64(1)(b) of the basic Regulation: seven days, which the competent services or
      institutions may extend in exceptional cases (input, Art. 55(1)(b)). -/
  registrationDays : Nat := 7
  /-- Art. 64(1)(c) of the basic Regulation: the retention period granted, in months (input,
      Art. 55(1)(c)). -/
  retentionMonths : Nat
  /-- Public holidays of the Member State to which the person goes (Art. 2(1) of Regulation
      1182/71). -/
  holidays : List Date := []
  /-- Date of registration as a person seeking work with the employment services there
      (Art. 55(2)). -/
  registeredOn : Option Date
  /-- Art. 55(2): the person provided the document to the institution there. -/
  documentProvided : Bool
  deriving Repr

/-- Art. 55(1)(b) with Art. 64(1)(b) of the basic Regulation: the last day for registering in
    the Member State to which the person has gone, counted under Regulation 1182/71 from the date
    on which the person ceased to be available (the day of the event does not count; the last day
    moves to the next working day there). -/
def registrationDeadline (p : Departure) : Date :=
  periodEndDate p.holidays p.ceasedAvailable (.days p.registrationDays)

/-- Art. 55(2) with Art. 64(1)(b) of the basic Regulation: the person registered in time. -/
def registeredInTime (p : Departure) : Bool :=
  match p.registeredOn with
  | none => false
  | some r => decide (r ≤ registrationDeadline p)

/-- Art. 55(1) and (2) with Art. 64(1)(b), second sentence, of the basic Regulation: the first day
    from which the condition of registration is considered satisfied. Registration within the
    period covers the period before registration, from the day the person ceased to be available;
    a late registration covers only the time from registration. `none`: the person did not inform
    the competent institution before departure (assumption: a condition of the retention) or has
    not registered. -/
def coveredFrom (p : Departure) : Option Date :=
  if p.informedBefore then
    match p.registeredOn with
    | none => none
    | some r => if r ≤ registrationDeadline p then some p.ceasedAvailable else some r
  else none

/-- Art. 55(1)(c) with Art. 64(1)(c) of the basic Regulation: the last day of the retention
    period, the same date `retentionMonths` months after the person ceased to be available
    (assumption: a duration of entitlement, not moved to a working day). Under Art. 64(2) of the
    basic Regulation the person must return to the competent Member State on or before it. -/
def retentionEnd (p : Departure) : Date := p.ceasedAvailable.addMonths p.retentionMonths

/-- Art. 55(2), second sentence: the institution of the Member State to which the person has gone
    contacts the competent institution to obtain the necessary information when the person
    informed the competent institution but does not provide the document. -/
def destinationContactsCompetent (p : Departure) : Bool :=
  p.informedBefore && !p.documentProvided

/-- Art. 55(4), third subparagraph: the institution of the Member State to which the person has
    gone provides monthly information on the follow-up of the person's situation: at the request
    of the competent institution in the earlier version, in every case in the new one. (The
    document with the date of registration and the new address, first subparagraph, and the
    document on any circumstance likely to affect the entitlement, second subparagraph, are due
    immediately in both versions.) -/
def monthlyFollowUpDue : Version → Bool → Bool
  | .current, requested => requested
  | .reformed, _ => true

theorem periodEnd_days_mono_length (hol : List Date) (e : Date) {m n : Nat} (h : m ≤ n) :
    periodEnd hol e (.days m) ≤ periodEnd hol e (.days n) := by
  have h1 := nextWorkingDay_mono hol (show e.toDays + m ≤ e.toDays + n by omega)
  unfold periodEnd
  simp only [Period.twoDaysOrMore, Period.lastDay]
  by_cases hm : m ≥ 2 <;> by_cases hn : n ≥ 2 <;> simp [hm, hn] <;> omega

/-- Art. 64(1)(b) of the basic Regulation: the person always has at least the full number of
    days granted: registering on the last calendar day of the period is in time. -/
theorem registration_last_calendar_day (p : Departure) :
    p.ceasedAvailable.addDays p.registrationDays ≤ registrationDeadline p := by
  show (p.ceasedAvailable.addDays p.registrationDays).toDays ≤ (registrationDeadline p).toDays
  have h1 := (Date.ofDays_spec (p.ceasedAvailable.toDays + p.registrationDays)).2
  have h2 := (Date.ofDays_spec
    (periodEnd p.holidays p.ceasedAvailable (.days p.registrationDays))).2
  have h3 := days_le_periodEnd p.holidays p.ceasedAvailable p.registrationDays
  simp only [Date.addDays, registrationDeadline, periodEndDate] at *
  omega

/-- Art. 64(1)(b) of the basic Regulation: an extension of the period granted never makes a
    registration late. -/
theorem extension_keeps_in_time (p : Departure) (k : Nat) (h : registeredInTime p = true) :
    registeredInTime { p with registrationDays := p.registrationDays + k } = true := by
  unfold registeredInTime at *
  split at h
  · simp at h
  · rename_i r hr
    simp only [hr, decide_eq_true_eq] at h ⊢
    have hm := periodEnd_days_mono_length p.holidays p.ceasedAvailable
      (Nat.le_add_right p.registrationDays k)
    have e1 := (Date.ofDays_spec
      (periodEnd p.holidays p.ceasedAvailable (.days p.registrationDays))).2
    have e2 := (Date.ofDays_spec
      (periodEnd p.holidays p.ceasedAvailable (.days (p.registrationDays + k)))).2
    have h' : r.toDays ≤ (registrationDeadline p).toDays := h
    show r.toDays ≤ (periodEndDate p.holidays p.ceasedAvailable
      (.days (p.registrationDays + k))).toDays
    simp only [registrationDeadline, periodEndDate] at h' ⊢
    omega

/-- Art. 64(1)(b) of the basic Regulation: a registration in time covers the period from the day
    the person ceased to be available. -/
theorem in_time_covers_before (p : Departure) (r : Date) (hi : p.informedBefore = true)
    (hr : p.registeredOn = some r) (ht : r ≤ registrationDeadline p) :
    coveredFrom p = some p.ceasedAvailable := by
  simp [coveredFrom, hi, hr, ht]

/-- Art. 64(1)(b) of the basic Regulation: a late registration covers only the time from
    registration. -/
theorem late_covers_from_registration (p : Departure) (r : Date) (hi : p.informedBefore = true)
    (hr : p.registeredOn = some r) (ht : ¬ r ≤ registrationDeadline p) :
    coveredFrom p = some r := by
  simp [coveredFrom, hi, hr, ht]

/-- Art. 55(1): without informing the competent institution before departure, the person is not
    covered by Art. 64 of the basic Regulation. -/
theorem not_informed_not_covered (p : Departure) (hi : p.informedBefore = false) :
    coveredFrom p = none := by
  simp [coveredFrom, hi]

/-- Art. 55(4): under the new text the monthly follow-up no longer depends on a request. -/
theorem monthly_reformed (r : Bool) : monthlyFollowUpDue .reformed r = true := rfl

/-- Art. 55(4), earlier version: without a request, no monthly follow-up is due; this is the
    difference between the two versions. -/
theorem monthly_current_needs_request : monthlyFollowUpDue .current false = false := rfl

/-- Art. 55(1): the new text drops points (a) to (d) from the Regulation itself. -/
theorem reformed_document_shorter :
    (documentContents .reformed).length < (documentContents .current).length := by decide

/-! ## Unemployed persons who resided in another Member State (Arts. 56 and 56a) -/

/-- Duties of Art. 56. -/
inductive Art56Duty where
  /-- Art. 56(1), first subparagraph (both versions): the person who registers also in the
      Member State not providing the benefits informs the institution and the employment
      services of the Member State providing them. -/
  | personInformsPayingState
  /-- Art. 56(1), second subparagraph (both versions): at the request of the employment services
      of the Member State not providing the benefits, those of the Member State providing them send
      the information on registration and job search. -/
  | payingServicesSendOnRequest
  /-- Art. 56(1), third subparagraph (new): the employment services of the Member State not
      providing the benefits inform the competent institution, at its request and immediately, of
      circumstances likely to affect the entitlement, in particular the taking up of an
      activity. -/
  | otherServicesReportOnRequest
  /-- Art. 56(-1), first sentence (new): the competent institution informs the wholly unemployed
      persons of Art. 65(1), (2), third subparagraph, and (3) of the basic Regulation of their
      rights and obligations and provides them with documents. -/
  | competentInformsPerson
  /-- Art. 56(-1), second sentence (new): the institutions exchange the information supporting
      job search and inform each other of the control procedures and of the employment service to
      which the persons make themselves available. -/
  | institutionsExchange
  /-- Art. 56(-1), third sentence (new): the institution of the Member State of residence, at the
      request of the competent institution, informs it immediately of circumstances likely to
      affect the entitlement. -/
  | residenceReportsOnRequest
  /-- Art. 56(3) (earlier version, deleted by the new text): for Art. 65(5)(b) of the basic
      Regulation, the institution of the Member State whose legislation last applied informs the
      institution of the place of residence, at its request, whether the worker is entitled to
      benefits under Art. 64. -/
  | lastStateInformsOnArt64
  deriving DecidableEq, Repr

/-- Art. 56(-1), (1) and (3): the duties in each version. `alsoRegistered`: the person registers
    also with the employment services of the Member State not providing the benefits (under
    Art. 65(2) or Art. 65a(1) of the basic Regulation in the earlier version, Art. 65(6) in the
    new one). -/
def art56Duties (v : Version) (alsoRegistered : Bool) : List Art56Duty :=
  match v with
  | .current =>
    (if alsoRegistered then [.personInformsPayingState, .payingServicesSendOnRequest] else []) ++
      [.lastStateInformsOnArt64]
  | .reformed =>
    [.competentInformsPerson, .institutionsExchange, .residenceReportsOnRequest] ++
      (if alsoRegistered then
        [.personInformsPayingState, .payingServicesSendOnRequest, .otherServicesReportOnRequest]
       else [])

/-- Art. 56(2) (both versions): the obligations and job-seeking activities in the Member State
    providing the benefits have priority, and the failure to fulfil those in the other Member
    State does not affect the benefits. Whether a failure affects the benefits depends only on
    the Member State providing them; the consequence itself is national law. -/
def failureAffectsBenefits (failureInPayingState _failureInOtherState : Bool) : Bool :=
  failureInPayingState

/-- Art. 56(2): a failure in the Member State not providing the benefits never affects them. -/
theorem other_state_failure_irrelevant (b : Bool) :
    failureAffectsBenefits false b = false := rfl

/-- Art. 56(3) is deleted by the new text. -/
theorem art56_3_deleted (a : Bool) :
    Art56Duty.lastStateInformsOnArt64 ∉ art56Duties .reformed a := by
  cases a <;> simp [art56Duties]

/-- Art. 56(-1): under the new text the competent institution informs the person even if he or
    she registers only in one Member State. -/
theorem art56_informs_always :
    Art56Duty.competentInformsPerson ∈ art56Duties .reformed false := by
  simp [art56Duties]

/-- Art. 56a: an unemployed person and the two Member States concerned. -/
structure Art56aCase where
  residence : MemberState
  competent : MemberState
  /-- Art. 56a(2): the person is an unemployed person referred to in Art. 65 of the basic
      Regulation. -/
  underArt65 : Bool
  deriving DecidableEq, Repr

/-- Art. 56a(1): the Member States whose competent authorities or competent institutions must
    cooperate on the follow-up to the situation of an unemployed person who resides in a Member
    State other than the competent Member State, and on other measures to facilitate the job
    search. They "may agree" specific procedures and time limits (an option; the content of such
    agreements is an input, like those of Art. 55(6)). Cooperation needs two Member States to
    which Art. 56a applies on the date (`art56aBinds`); otherwise the list is empty. -/
def art56aCooperatingStates (d : Date) (prolonged : Bool) (c : Art56aCase) : List MemberState :=
  if c.residence == c.competent then []
  else
    match [c.competent, c.residence].filter (fun s => art56aBinds d s prolonged) with
    | [a, b] => [a, b]
    | _ => []

/-- Art. 56a(2): the Member States concerned, in each of whose territories an unemployed person
    referred to in Art. 65 of the basic Regulation must have access to the European network of
    employment services (EURES, Regulation (EU) 2016/589). Assumption: the Member States
    concerned are the competent Member State and the Member State of residence, to which Art. 56a
    applies on the date. -/
def euresAccessStates (d : Date) (prolonged : Bool) (c : Art56aCase) : List MemberState :=
  if c.underArt65 then dedup ([c.competent, c.residence].filter fun s => art56aBinds d s prolonged)
  else []

/-- Art. 56a(2): access to the support services in cross-border regions in a Member State is due
    there, "where available" (`available`, an input). -/
def crossBorderSupportDue (d : Date) (prolonged : Bool) (c : Art56aCase)
    (available : MemberState → Bool) (s : MemberState) : Bool :=
  s ∈ euresAccessStates d prolonged c && available s

/-- Art. 56a(2) concerns only the unemployed persons referred to in Art. 65 of the basic
    Regulation. -/
theorem eures_only_art65 (d : Date) (p : Bool) (c : Art56aCase) (h : c.underArt65 = false) :
    euresAccessStates d p c = [] := by
  simp [euresAccessStates, h]

/-- Art. 97, third paragraph: during its timeframe, Luxembourg is never asked to cooperate under
    Art. 56a(1), so no cooperation under that Article involves Luxembourg. -/
theorem no_cooperation_with_luxembourg (d : Date) (p : Bool) (r : MemberState)
    (hd : d ≤ luxembourgEnd p) :
    art56aCooperatingStates d p ⟨r, .LU, true⟩ = [] := by
  unfold art56aCooperatingStates
  have h := art56a_not_luxembourg d p hd
  split
  · rfl
  · simp only [List.filter_cons, h, List.filter_nil]
    cases art56aBinds d r p <;> rfl

/-! ## Special schemes for civil servants (Art. 57) -/

/-- Art. 57(2), first sentence: Art. 56 does not apply to persons covered by a special
    unemployment scheme for civil servants (Arts. 54 and 55 apply mutatis mutandis, para. 1). -/
def art56Applies (civilServantScheme : Bool) : Bool := !civilServantScheme

/-- Art. 57(2), second sentence: a person covered by a special unemployment scheme for civil
    servants who, during the last employment, resided in another Member State receives the
    benefits of that scheme from the competent institution, at its expense, as if residing in the
    competent Member State. Otherwise Art. 65 of the basic Regulation designates the Member State
    (`unemploymentState`). -/
def unemploymentPayer (civilServantScheme : Bool) (u : UnemployedPerson) : MemberState :=
  if civilServantScheme then u.competent else unemploymentState u

/-- Art. 57(2): a civil servant under a special scheme is always paid by the competent Member
    State, whether wholly or partially unemployed. -/
theorem civil_servant_competent (u : UnemployedPerson) :
    unemploymentPayer true u = u.competent := rfl

/-- Art. 57(2): Art. 56 never applies to a special scheme for civil servants. -/
theorem art56_not_civil_servants : art56Applies true = false := rfl

/-! ## Reimbursement of unemployment benefits (former Art. 70, still applicable) -/

/-- Annex 5 (version before 1 November 2026, still applicable under Art. 94a(1)): the Member
    States that determine on a reciprocal basis the maximum amount of the reimbursement on the
    basis of the average amount of unemployment benefits in the preceding calendar year. -/
def annex5 : List MemberState := [.BE, .CZ, .DK, .DE, .NL, .AT, .SK, .FI]

/-- The last day of the calendar half-year containing `d`. -/
def halfYearEnd (d : Date) : Date :=
  if d.month ≤ 6 then ⟨d.year, 6, 30⟩ else ⟨d.year, 12, 31⟩

/-- The last day of the month containing `d`. -/
def monthEnd (d : Date) : Date := ⟨d.year, d.month, daysInMonth d.year d.month⟩

/-- Former Art. 70, first paragraph: the reimbursement of Art. 65(6) and (7) of the basic
    Regulation (version before 2 November 2028) is requested by the institution of the place of
    residence from the institution of the Member State whose legislation last applied, unless the
    Member States agreed otherwise under Art. 65(8), and only while the earlier text applies
    (`transitionalVersion`). -/
def reimbursementRequestable (v : Version) (agreementArt65_8 : Bool) : Bool :=
  v == .current && !agreementArt65_8

/-- Former Art. 70, first paragraph: the request is made within six months of the end of the
    calendar half-year during which the last payment for which reimbursement is requested was made
    (assumption: counted under Regulation 1182/71 from the last day of the half-year). -/
def requestDeadline (hol : List Date) (lastPayment : Date) : Date :=
  periodEndDate hol (halfYearEnd lastPayment) (.months 6)

/-- The other reading of "within six months of the end of the calendar half-year": the last day of
    the following half-year. -/
def requestDeadlineNextHalfYear (lastPayment : Date) : Date :=
  if lastPayment.month ≤ 6 then ⟨lastPayment.year, 12, 31⟩ else ⟨lastPayment.year + 1, 6, 30⟩

/-- Former Art. 70, second paragraph: there is no requirement to consider a request introduced
    after the time limit. -/
def mustBeConsidered (hol : List Date) (lastPayment request : Date) : Bool :=
  decide (request ≤ requestDeadline hol lastPayment)

/-- Former Art. 70, third paragraph, with Art. 67(5): the claim is paid within 18 months of the
    end of the month during which it was introduced to the liaison body of the debtor Member
    State. -/
def paymentDeadline (hol : List Date) (introduced : Date) : Date :=
  periodEndDate hol (monthEnd introduced) (.months 18)

/-- Former Art. 70, fourth paragraph: from the end of that 18-month period, interest may be
    charged on outstanding claims (at the rate of Art. 68(2)): the first day on which it runs. -/
def interestFrom (hol : List Date) (introduced : Date) : Date :=
  (paymentDeadline hol introduced).addDays 1

/-- Former Art. 70, fifth paragraph: the maximum amount of the reimbursement (third sentence of
    Art. 65(6) of the basic Regulation). In each individual case, the benefit to which the person
    would be entitled under the legislation last applicable if registered with its employment
    services; in relations between two Member States of Annex 5, the amount based on the average
    amount of unemployment benefits of the preceding calendar year in the Member State whose
    legislation last applied. Both amounts are for the reimbursement period (inputs). -/
def maximumReimbursement (residence lastState : MemberState) (individual average : Nat) : Nat :=
  if annex5.contains residence && annex5.contains lastState then average else individual

/-- Former Art. 70 with Art. 65(6) of the basic Regulation: the amount reimbursed, the benefits
    paid during the three or five months, up to the maximum. -/
def reimbursed (paid maximum : Nat) : Nat := min paid maximum

/-- Former Art. 70: a request after the time limit need not be considered. -/
theorem late_request (hol : List Date) (l r : Date) (h : requestDeadline hol l < r) :
    mustBeConsidered hol l r = false := by
  have : ¬ r ≤ requestDeadline hol l := fun h' => by
    have a : (requestDeadline hol l).toDays < r.toDays := h
    have b : r.toDays ≤ (requestDeadline hol l).toDays := h'
    omega
  simp [mustBeConsidered, this]

/-- Former Art. 70, fifth paragraph: the average applies only between two Member States of
    Annex 5. -/
theorem maximum_individual_outside_annex5 (r l : MemberState) (i a : Nat)
    (h : annex5.contains r = false) : maximumReimbursement r l i a = i := by
  simp only [maximumReimbursement, h, Bool.false_and, Bool.false_eq_true, ↓reduceIte]

/-- Art. 65(6) of the basic Regulation: the reimbursement never exceeds the maximum nor what was
    paid. -/
theorem reimbursed_le (p m : Nat) : reimbursed p m ≤ m ∧ reimbursed p m ≤ p :=
  ⟨Nat.min_le_right _ _, Nat.min_le_left _ _⟩

/-- Former Art. 70: the reimbursement is no longer requested under the new text. -/
theorem no_reimbursement_reformed (a : Bool) : reimbursementRequestable .reformed a = false := by
  cases a <;> rfl

/-! ## Overlapping family benefits: cost sharing (Art. 58) -/

/-- The basis of the overlapping rights within the meaning of Art. 68(1)(b) of the basic
    Regulation. -/
inductive PriorityBasis where
  /-- Point (i): rights available on the basis of an activity as an employed or self-employed
      person. -/
  | activity
  /-- Point (ii): rights available on the basis of receipt of pensions. -/
  | pension
  deriving DecidableEq, Repr

/-- Art. 58, second sentence: where the order of priority cannot be established on the basis of
    the children's residence and Art. 68(1)(b)(i) applies, the Member State whose legislation
    provides for the highest level of benefits pays the full amount. Each amount is calculated
    including the children not resident in its territory (first sentence). On equal amounts the
    first Member State is taken. -/
def art58Payer (a b : MemberState × Nat) : MemberState × Nat := if a.2 < b.2 then b else a

/-- Art. 58, second sentence: the reimbursement owed by the competent institution of the other
    Member State: half the full amount (rounded down), up to the limit of the amount of its own
    legislation. Under Art. 68(1)(b)(ii) (pensions) the longest period of insurance or residence
    decides and there is no sharing. -/
def art58Reimbursement (basis : PriorityBasis) (full otherAmount : Nat) : Nat :=
  match basis with
  | .activity => min (full / 2) otherAmount
  | .pension => 0

/-- Art. 58: the cost borne by the Member State that pays. -/
def art58NetCost (basis : PriorityBasis) (full otherAmount : Nat) : Nat :=
  full - art58Reimbursement basis full otherAmount

/-- Art. 58: the full amount is paid once: net cost and reimbursement add up to it. -/
theorem art58_balances (b : PriorityBasis) (f o : Nat) :
    art58NetCost b f o + art58Reimbursement b f o = f := by
  cases b <;> simp only [art58NetCost, art58Reimbursement] <;> omega

/-- Art. 58: the other Member State never pays more than its own legislation provides. -/
theorem art58_other_capped (b : PriorityBasis) (f o : Nat) : art58Reimbursement b f o ≤ o := by
  cases b <;> simp only [art58Reimbursement] <;> omega

/-- Art. 58: the Member State with the highest benefits bears at least half of them, and at least
    as much as the other. -/
theorem art58_payer_bears_half (b : PriorityBasis) (f o : Nat) :
    f / 2 ≤ art58NetCost b f o ∧ art58Reimbursement b f o ≤ art58NetCost b f o := by
  cases b <;> simp only [art58NetCost, art58Reimbursement] <;> omega

/-- Art. 58: the Member State designated pays the higher amount. -/
theorem art58_payer_highest (a b : MemberState × Nat) :
    a.2 ≤ (art58Payer a b).2 ∧ b.2 ≤ (art58Payer a b).2 := by
  unfold art58Payer
  split <;> omega

/-! ## Change of legislation or competence during a month (Art. 59) -/

/-- The index of the calendar month containing `d`. -/
def monthIndex (d : Date) : Nat := d.year * 12 + (d.month - 1)

/-- Art. 59(1) and (2): the first month for which the institution of the other Member State pays
    after a change of the applicable legislation or of the competence on `change`. The institution
    that paid at the beginning of the month continues until its end, irrespective of the payment
    dates; a change on the first day of a month is not a change during that month
    (assumption). -/
def firstMonthOfNewPayer (change : Date) : Nat :=
  monthIndex change + (if change.day ≤ 1 then 0 else 1)

/-- Art. 59(2): the date on which the first institution ceases to pay, which it communicates to
    the institution of the other Member State, and from which that institution pays. -/
def cessationDate (change : Date) : Date :=
  ⟨firstMonthOfNewPayer change / 12, firstMonthOfNewPayer change % 12 + 1, 1⟩

/-- Art. 59: the Member State whose institution pays the family benefits for date `d`. -/
def familyPayerOn (change : Date) (before after : MemberState) (d : Date) : MemberState :=
  if monthIndex d < firstMonthOfNewPayer change then before else after

/-- Art. 59(1): one institution only pays for each calendar month. -/
theorem one_payer_per_month (c : Date) (b a : MemberState) (d e : Date)
    (hy : d.year = e.year) (hm : d.month = e.month) :
    familyPayerOn c b a d = familyPayerOn c b a e := by
  unfold familyPayerOn monthIndex
  rw [hy, hm]

/-- Art. 59(1): in the month of a change during the month, the first institution still pays. -/
theorem first_institution_until_month_end (c d : Date) (b a : MemberState) (hc : 2 ≤ c.day)
    (hy : d.year = c.year) (hm : d.month = c.month) : familyPayerOn c b a d = b := by
  have : ¬ c.day ≤ 1 := by omega
  simp [familyPayerOn, firstMonthOfNewPayer, monthIndex, hy, hm, this]

/-- Art. 59(2): from the following month, the other institution pays; there is no gap. -/
theorem other_institution_next_month (c d : Date) (b a : MemberState)
    (h : monthIndex c + 1 ≤ monthIndex d) : familyPayerOn c b a d = a := by
  have : ¬ monthIndex d < firstMonthOfNewPayer c := by
    unfold firstMonthOfNewPayer
    split <;> omega
  simp [familyPayerOn, this]

/-- Art. 59(2): the cessation date is the first day of a month. -/
theorem cessation_first_day (c : Date) : (cessationDate c).day = 1 := rfl

/-! ## Procedure for applying Arts. 67 and 68 of the basic Regulation (Art. 60) -/

/-- Art. 60(1): who submits the application for family benefits. -/
inductive Applicant where
  | entitledPerson
  | otherParent
  | personTreatedAsParent
  /-- A person or institution acting as guardian of the child or children. -/
  | guardian
  deriving DecidableEq, Repr

/-- Art. 60(1), third sentence: an application submitted by the other parent, a person treated as
    a parent or a guardian is taken into account where the person entitled does not exercise the
    right. Art. 68b(1) of the basic Regulation, which applies from 2 November 2028, excludes this
    for the child-raising benefits listed in Part I of its Annex XIII (`annexXIIIPartI`, input);
    under Art. 87b(7) of the basic Regulation, Chapter 8 in its earlier version continues to apply
    to family benefits for children born before 2 November 2028, so the exclusion depends on the
    child's date of birth. -/
def applicationTakenIntoAccount (childBorn : Date) (who : Applicant)
    (entitledExercises annexXIIIPartI : Bool) : Bool :=
  match who with
  | .entitledPerson => true
  | _ => !entitledExercises && !(versionOn childBorn == .reformed && annexXIIIPartI)

/-- Art. 60(2) and (3): what the institution to which the application is made concludes, on the
    basis of the whole family's situation (Art. 60(1), second sentence, and para. 2, first
    subparagraph). -/
inductive Assessment where
  /-- Its legislation is applicable by priority right under Art. 68(1) and (2) of the basic
      Regulation (Art. 60(2), second subparagraph). -/
  | priority
  /-- Its legislation is applicable, but not by priority right (Art. 60(3)). -/
  | notPriority
  deriving DecidableEq, Repr

/-- The position of the institution to which the application is forwarded on the provisional
    decision (Art. 60(3), first subparagraph). -/
inductive Position where
  | agrees
  | disagrees
  deriving DecidableEq, Repr

/-- An application for family benefits with overlapping entitlements in two Member States. -/
structure FamilyApplication where
  /-- The Member State of the institution to which the application is made. -/
  first : MemberState
  /-- The other Member State. -/
  other : MemberState
  /-- The date of the application. Under Art. 68(3)(b) of the basic Regulation it is also the
      date of the claim to the institution with priority. -/
  submitted : Date
  assessment : Assessment
  /-- Art. 60(3): the date on which the institution of the other Member State receives the
      forwarded application. -/
  received : Date
  /-- Public holidays of the other Member State (Art. 2(1) of Regulation 1182/71). -/
  holidays : List Date := []
  /-- The position taken by the other institution, with its date, if any. -/
  position : Option (Position × Date) := none
  /-- Art. 60(4): the Member State in which the children reside. -/
  childrenResidence : MemberState
  /-- The amounts of family benefits for the whole family under each legislation, calculated as
      if all the persons involved resided in that Member State (Art. 60(1), second sentence;
      inputs). -/
  firstAmount : Nat
  otherAmount : Nat
  /-- Art. 68(2) of the basic Regulation: a differential supplement is due (not, for example, for
      children residing in another Member State when the entitlement is based on residence
      only). -/
  supplementDue : Bool := true
  deriving Repr

/-- Art. 60(3), first subparagraph, last sentence: the last day for the other institution to take
    a position, two months after the receipt of the application. -/
def positionDeadline (a : FamilyApplication) : Date :=
  periodEndDate a.holidays a.received (.months 2)

/-- The stages of the procedure of Art. 60. -/
inductive Stage where
  /-- Art. 60(2), second subparagraph: the first institution provides the benefits by priority
      right. -/
  | firstPriority
  /-- Art. 60(3): the provisional decision has been forwarded and the time limit is running. -/
  | awaitingPosition
  /-- Art. 60(3): the other institution agreed in time, or did not take a position within two
      months: the provisional decision applies. -/
  | provisionalDecisionApplies
  /-- Art. 60(4): the other institution disagreed in time: difference of views, Art. 6(2) to (5)
      apply. -/
  | differenceOfViews
  deriving DecidableEq, Repr

/-- Art. 60(2) to (4): the stage reached on `asOf`. A position taken after the time limit is
    treated as silence (assumption). -/
def stage (a : FamilyApplication) (asOf : Date) : Stage :=
  match a.assessment with
  | .priority => .firstPriority
  | .notPriority =>
    let expired := decide (positionDeadline a < asOf)
    match a.position with
    | some (p, on) =>
      if on ≤ positionDeadline a ∧ on ≤ asOf then
        match p with
        | .agrees => .provisionalDecisionApplies
        | .disagrees => .differenceOfViews
      else if expired then .provisionalDecisionApplies else .awaitingPosition
    | none => if expired then .provisionalDecisionApplies else .awaitingPosition

/-- Art. 68(2) of the basic Regulation: the differential supplement, the part of the amount of the
    second legislation that exceeds the amount of the legislation with priority. -/
def differentialSupplement (priorityAmount ownAmount : Nat) : Nat := ownAmount - priorityAmount

/-- The amounts paid by each institution for the same period. -/
structure Payments where
  first : Nat
  other : Nat
  deriving DecidableEq, Repr

/-- Art. 6(2), as applied by Art. 60(4): during a difference of views, the benefits of the
    legislation of the institution of the children's place of residence are provided on a
    provisional basis; if the children reside in neither Member State, those of the institution to
    which the application was first submitted. -/
def provisionalPayer (a : FamilyApplication) : MemberState :=
  if a.childrenResidence = a.other then a.other else a.first

/-- Art. 60(2) to (4), with Art. 68(2) and (3)(a) of the basic Regulation: who pays what at each
    stage.
    * Priority of the first institution: it pays its benefits; the other, to which the application
      is forwarded where a supplement may be due (Art. 60(2), third subparagraph), pays the
      differential supplement.
    * Time limit running: the first institution provides, if necessary, its differential supplement
      (Art. 68(3)(a)); the other does not pay yet.
    * Provisional decision applies: the other institution pays the benefits of its legislation and
      informs the first, which pays the differential supplement.
    * Difference of views: the institution of the children's residence pays its benefits
      provisionally (Art. 6(2)), and the other institution pays nothing in the meantime, not even
      the differential supplement it would owe whichever legislation finally has priority
      (literal reading of Art. 6(2), stated as an assumption). -/
def payments (a : FamilyApplication) (asOf : Date) : Payments :=
  let sup (prio own : Nat) := if a.supplementDue then differentialSupplement prio own else 0
  match stage a asOf with
  | .firstPriority => ⟨a.firstAmount, sup a.firstAmount a.otherAmount⟩
  | .awaitingPosition => ⟨sup a.otherAmount a.firstAmount, 0⟩
  | .provisionalDecisionApplies => ⟨sup a.otherAmount a.firstAmount, a.otherAmount⟩
  | .differenceOfViews =>
    if provisionalPayer a = a.other && a.other != a.first then ⟨0, a.otherAmount⟩
    else ⟨a.firstAmount, 0⟩

/-- Art. 6(3), as applied by Art. 60(4): the earliest date on which the competent authorities may
    bring the difference of views before the Administrative Commission. Reading: "no earlier
    than one month after" the date on which it arose is the same date one month later (the last
    day of a shorter month); the other reading, once the month has fully elapsed, gives the day
    after. -/
def earliestReferral (arose : Date) : Date := arose.addMonths 1

/-- Art. 6(3): the Administrative Commission seeks to reconcile the points of view within six
    months of the date on which the matter was brought before it. -/
def reconciliationDeadline (hol : List Date) (referred : Date) : Date :=
  periodEndDate hol referred (.months 6)

/-- Art. 60(5): the amount for which the institution that supplied benefits on a provisional
    basis is ultimately responsible: its full amount if its legislation finally has priority,
    otherwise its differential supplement, if due. -/
def ultimatelyResponsible (hasPriority supplementDue : Bool) (ownAmount priorityAmount : Nat) :
    Nat :=
  if hasPriority then ownAmount
  else if supplementDue then differentialSupplement priorityAmount ownAmount else 0

/-- Art. 60(5): the excess that the provisional institution may claim from the institution with
    primary responsibility, under the procedure of Art. 73. -/
def excessToReclaim (paidProvisionally responsible : Nat) : Nat :=
  PensionProcedure.overpaid responsible paidProvisionally

/-- Art. 73(1), to which Art. 60(5) refers: the time limit for the statement of the amount paid,
    counted from the identification of the institution responsible. In the version before
    1 November 2026, "at the latest three months after"; in the new version, "within six months",
    which applies to settlements starting from 2 November 2028 (Art. 94a(2) and Art. 97, second
    paragraph, point (2)(r)). -/
def statementDeadline (hol : List Date) (settlementStart identified : Date) : Date :=
  match versionOn settlementStart with
  | .current => periodEndDate hol identified (.months 3)
  | .reformed => periodEndDate hol identified (.months 6)

/-- Art. 60(3): the other institution always has at least two calendar months from the receipt. -/
theorem two_months_at_least (a : FamilyApplication) :
    a.received.addMonths 2 ≤ positionDeadline a := by
  show (a.received.addMonths 2).toDays ≤ (positionDeadline a).toDays
  have h1 := (Date.ofDays_spec (periodEnd a.holidays a.received (.months 2))).2
  have h2 := lastDay_le_periodEnd a.holidays a.received (.months 2)
  simp only [positionDeadline, periodEndDate, Period.lastDay] at *
  omega

/-- Art. 60(3), second subparagraph: silence beyond the two months makes the provisional decision
    apply. -/
theorem silence_applies (a : FamilyApplication) (d : Date) (ha : a.assessment = .notPriority)
    (hp : a.position = none) (hd : positionDeadline a < d) :
    stage a d = .provisionalDecisionApplies := by
  simp [stage, ha, hp, hd]

/-- Art. 60(3): while the two months run, nothing is decided by silence. -/
theorem silence_waits (a : FamilyApplication) (d : Date) (ha : a.assessment = .notPriority)
    (hp : a.position = none) (hd : d ≤ positionDeadline a) :
    stage a d = .awaitingPosition := by
  have : ¬ positionDeadline a < d := fun h => by
    have x : (positionDeadline a).toDays < d.toDays := h
    have y : d.toDays ≤ (positionDeadline a).toDays := hd
    omega
  simp [stage, ha, hp, this]

/-- Art. 60(3) and (4): a disagreement expressed within the two months, even on the last day,
    opens the procedure for a difference of views. -/
theorem timely_disagreement (a : FamilyApplication) (on d : Date)
    (ha : a.assessment = .notPriority) (hp : a.position = some (.disagrees, on))
    (hon : on ≤ positionDeadline a) (hd : on ≤ d) : stage a d = .differenceOfViews := by
  simp [stage, ha, hp, hon, hd]

/-- Art. 60(3): a disagreement after the two months does not prevent the provisional decision from
    applying (assumption). -/
theorem late_disagreement (a : FamilyApplication) (on d : Date)
    (ha : a.assessment = .notPriority) (hp : a.position = some (.disagrees, on))
    (hon : positionDeadline a < on) (hd : positionDeadline a < d) :
    stage a d = .provisionalDecisionApplies := by
  have : ¬ on ≤ positionDeadline a := fun h => by
    have x : (positionDeadline a).toDays < on.toDays := hon
    have y : on.toDays ≤ (positionDeadline a).toDays := h
    omega
  simp [stage, ha, hp, this, hd]

/-- Art. 68(2) of the basic Regulation with Art. 60(2) and (3): once the priority is settled, the
    family receives the higher of the two amounts, never more. -/
theorem family_gets_higher (a : FamilyApplication) (d : Date) (hs : a.supplementDue = true)
    (h : stage a d = .firstPriority ∨ stage a d = .provisionalDecisionApplies) :
    (payments a d).first + (payments a d).other = max a.firstAmount a.otherAmount := by
  rcases h with h | h <;>
    simp only [payments, h, hs, differentialSupplement, ↓reduceIte] <;> omega

/-- Art. 68(3)(a) of the basic Regulation: while the time limit runs, the family receives at most
    the higher amount. -/
theorem awaiting_le_higher (a : FamilyApplication) (d : Date) (h : stage a d = .awaitingPosition) :
    (payments a d).first + (payments a d).other ≤ max a.firstAmount a.otherAmount := by
  simp only [payments, h, differentialSupplement]
  split <;> omega

/-- Art. 60(5): what the provisional institution paid is covered by what it is responsible for
    plus the excess it reclaims. -/
theorem excess_covers (paid resp : Nat) : paid ≤ resp + excessToReclaim paid resp := by
  simp only [excessToReclaim, PensionProcedure.overpaid]
  omega

/-- Art. 60(5): an institution that paid its own benefits provisionally and turns out to have
    priority reclaims nothing. -/
theorem no_excess_if_priority (own prio : Nat) (s : Bool) :
    excessToReclaim own (ultimatelyResponsible true s own prio) = 0 := by
  simp [excessToReclaim, ultimatelyResponsible, PensionProcedure.overpaid]

/-- Art. 60(1): the person entitled is always heard; another applicant only when the entitled
    person does not exercise the right. -/
theorem derived_needs_inaction (d : Date) (w : Applicant) (x : Bool) (hw : w ≠ .entitledPerson) :
    applicationTakenIntoAccount d w true x = false := by
  cases w <;> simp_all [applicationTakenIntoAccount]

/-- Art. 87b(7) of the basic Regulation: for a child born before 2 November 2028, Art. 68b(1)
    never restricts Art. 60(1), even after that date. -/
theorem art68b_older_children (d : Date) (w : Applicant) (h : d < reformDate) :
    applicationTakenIntoAccount d w false true = true := by
  have : versionOn d = .current := by
    have : ¬ reformDate ≤ d := fun h' => by
      have x : d.toDays < reformDate.toDays := h
      have y : reformDate.toDays ≤ d.toDays := h'
      omega
    simp [versionOn, this]
  cases w <;> simp [applicationTakenIntoAccount, this]

/-! ## Orphans' benefits (Art. 61) -/

/-- A legislation to which the deceased was subject, for Art. 69(1) of the basic Regulation. -/
structure OrphanLegislation where
  state : MemberState
  /-- Periods of insurance or residence completed under it, in months. -/
  periods : Nat
  /-- It provides additional or special family benefits for orphans (list of the Administrative
      Commission, Art. 61, first sentence; input). -/
  providesOrphanBenefits : Bool
  /-- A right to them was acquired under it (input). -/
  rightAcquired : Bool
  deriving DecidableEq, Repr

/-- Art. 61, second and third sentences, with Art. 69(1) of the basic Regulation: the order in
    which the application is forwarded: the legislations providing such benefits, from the longest
    period of insurance or residence to the shortest (the last possibly being a referral back). -/
def forwardingOrder (ls : List OrphanLegislation) : List OrphanLegislation :=
  (ls.filter (·.providesOrphanBenefits)).mergeSort fun a b => decide (b.periods ≤ a.periods)

/-- Art. 61 with Art. 69(1) of the basic Regulation: the Member State that pays the additional or
    special family benefits for orphans. The institution competent by priority right pays them if
    its legislation provides for them and a right is acquired; otherwise it forwards the
    application without delay, with all documents, and the first legislation in the forwarding
    order under which a right was acquired applies. `none`: no right anywhere. -/
def orphanBenefitState (priority : MemberState) (priorityRight : Bool)
    (ls : List OrphanLegislation) : Option MemberState :=
  if priorityRight then some priority
  else ((forwardingOrder ls).find? (·.rightAcquired)).map (·.state)

/-- Art. 61: the Member State designated after forwarding provides orphans' benefits and a right
    was acquired under its legislation. -/
theorem orphan_state_has_right (p : MemberState) (ls : List OrphanLegislation) (s : MemberState)
    (h : orphanBenefitState p false ls = some s) :
    ∃ l ∈ ls, l.state = s ∧ l.rightAcquired = true ∧ l.providesOrphanBenefits = true := by
  simp only [orphanBenefitState, Bool.false_eq_true, ↓reduceIte, Option.map_eq_some_iff] at h
  obtain ⟨l, hf, hs⟩ := h
  have hp := List.find?_some hf
  have hm := List.mem_of_find?_eq_some hf
  simp only [forwardingOrder, List.mem_mergeSort, List.mem_filter] at hm
  exact ⟨l, hm.1, hs, by simpa using hp, hm.2⟩

/-- Art. 61: no forwarding when the priority legislation grants the benefit. -/
theorem orphan_priority_pays (p : MemberState) (ls : List OrphanLegislation) :
    orphanBenefitState p true ls = some p := rfl

end EuLaw.Social.UnemploymentFamilyProcedure
