import EuLawLean.Institutions.Population2026
import EuLawLean.Institutions.Comitology
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Customs.Nomenclature
import EuLawLean.Time.Calendar

/-!
# Beef labelling, Regulation (EC) No 1760/2000

Regulation (EC) No 1760/2000 of the European Parliament and of the Council of 17 July 2000
establishing a system for the identification and registration of bovine animals and regarding
the labelling of beef and beef products and repealing Council Regulation (EC) No 820/97
(OJ L 204, 11.8.2000, p. 1), ELI <http://data.europa.eu/eli/reg/2000/1760/oj>.

Source: consolidated version 02000R1760-20210421 (21 April 2021), retrieved from CELLAR. It
includes Regulations (EC) No 1791/2006, (EU) No 517/2013, (EU) No 653/2014 (M3) and
(EU) 2016/429 (M4, the Animal Health Law). No amending act later than that version is recorded
by CELLAR (Regulation (EC) No 2258/2000, listed by CELLAR, amends Regulation (EC) No 1760/98, a
different act).

What is no longer in force, as marked in the consolidated text:
* Title I (Arts. 1 to 10, identification and registration of bovine animals: ear tags,
  passports, holding registers, computerised databases) was deleted by Regulation (EU) 2016/429
  with effect from 21 April 2021; those rules now sit in the Animal Health Law and its delegated
  and implementing acts. Annex I (means of identification) only served Title I.
* Art. 13(3) and (4) and Arts. 16 to 21 (the rest of Section II and Section III) were deleted
  by Regulation (EU) No 653/2014 (M3).
* Arts. 22, 22b and 23 are in the wording marked M4 (Regulation (EU) 2016/429); Arts. 22a and
  23a in the wording marked M3.

What remains is Title II (labelling of beef, Arts. 11 to 15a) and Title III (common provisions,
Arts. 22 to 25). This module models it.

Checked figures and rules:
* Art. 11: operators and organisations that must label beef (Section I) or wish to add other
  information at the point of sale (Section II) do so under Title II.
* Art. 12(1): beef is CN 0201, 0202, 0206 10 95 and 0206 29 91. Art. 12(2): labelling is a
  label on the meat or its packaging or, for non-pre-wrapped products, written and visible
  information at the point of sale. Art. 12(3): an organisation is a group of operators.
  Art. 12(4): minced meat is boned meat minced into fragments with less than 1 % salt, within
  those CN codes. Art. 12(5), (6): trimmings and cut meat (cut meat excludes minced meat and
  trimmings).
* Art. 13(1): the label links the meat to the individual animal or, where sufficient to check
  the accuracy of the label, to the group of animals.
* Art. 13(2)(a): a reference number or code linking meat and animal(s); (b) 'Slaughtered in
  (State) (approval number)'; (c) 'Cutting in: (State) (approval number)'.
* Art. 13(5)(a): State of birth, all States where fattening took place, State of slaughter.
  Art. 13(5)(b): where born, raised and slaughtered in the same Member State (i) or the same
  third country (ii), the indication may read 'Origin: (State)'.
* Art. 13(6): delegated acts on a simplified presentation for very short stays; implementing
  acts on the size and composition of groups (examination procedure, Art. 23(2)).
* Art. 14: minced beef: derogation from Art. 13(2)(b), (c) and 13(5)(a)(i), (ii); the label
  reads 'prepared (State)' and 'origin' where the States involved are not the State of
  preparation; Art. 13(5)(a)(iii) (State of slaughter) applies; the operator may add Art. 13
  indications and the date of preparation; delegated acts may extend equivalent rules to
  trimmings and cut beef (Art. 14 fourth paragraph).
* Art. 15: imported beef for which not all Art. 13 information is available: 'Origin: non-EU'
  and 'Slaughtered in (third country)'.
* Art. 15a: voluntary information beyond Arts. 13 to 15 must be objective, verifiable by the
  competent authorities and comprehensible for consumers, and comply with Regulation (EU)
  No 1169/2011; breaches are penalised under Art. 22.
* Art. 22(1): penalties effective, dissuasive and proportionate. Art. 22(2): removal from the
  market as appropriate; Member States may also (a) allow relabelling or processing into
  non-beef products where the meat conforms with veterinary and hygiene rules, (b) suspend or
  withdraw the approval. Art. 22(3), (4): Commission on-the-spot checks.
* Art. 22a: designation and notification of competent authorities.
* Art. 22b: delegation for five years from 20 April 2016, report nine months before the end,
  tacit extension unless opposed three months before the end; revocation effective the day after
  publication or a later date stated; two-month objection period, extendable by two months.
* Art. 23: Standing Committee on Plants, Animals, Food and Feed; Art. 23(2) applies Art. 5 of
  Regulation (EU) No 182/2011; the written procedure ends without result if the chair so decides
  or a simple majority of members so requests.
* Art. 23a: reports by 18 July 2019 (voluntary labelling) and 18 July 2023 (electronic
  identification).
* Art. 25: entry into force on the third day after publication (11 August 2000, so 14 August
  2000); applies to beef from animals slaughtered on or after 1 September 2000.

Assumptions:
* Rearing (Art. 13(5)(a)(ii)) is given as the list of all States where fattening took place.
  'Origin: X' requires birth in X, slaughter in X and every listed rearing State to be X; an
  empty list adds no condition.
* 'Origin: X' is permissive ("may"): the detailed form of Art. 13(5)(a) always remains
  compliant.
* The 'Slaughtered in' indication of Art. 13(2)(b) also gives the State of slaughter of
  Art. 13(5)(a)(iii); the detailed origin form therefore lists birth and rearing only.
* The cutting indication of Art. 13(2)(c) is required only if the meat was cut; a label must not
  name a cutting hall for uncut meat. One cutting hall per piece.
* Art. 14: the "States involved" are the States of birth, rearing and slaughter. Where one of
  them is not the State of preparation, the 'origin' indication must name all of them. Optional
  Art. 13 indications, if added, must be accurate. The Art. 13(2)(a) reference number, which
  Art. 14 does not derogate from, remains required.
* Art. 15 derogates from the whole of Art. 13: only 'Origin: non-EU' and 'Slaughtered in (third
  country)' are required. Art. 15 takes precedence over Art. 14 for imported minced beef.
* Minced beef with 1 % salt or more is not "minced meat" within Art. 12(4): it follows Art. 13
  if its CN code is a beef code.
* The end of the five-year delegation period (Art. 22b(2)) is 20 April 2021, computed by adding
  months; later periods are chained in steps of five years.
* Art. 23(2): a simple majority of members is more than half of the members.
* Qualitative duties (Arts. 15a, 22, 22a) are Boolean inputs.
* One label describes one animal or one group treated as having a single history (birth,
  rearing, slaughter); mixed origins within a group are not modelled.
* The detailed origin form must list the rearing States in the order of `Beef.reared`.
* Label fields outside the applicable regime (for example 'prepared' on an Art. 13 label) are
  ignored by the compliance checks; Art. 14 'origin', when given, must name exactly the States
  involved.

Not modelled: the rules on the size and composition of groups and on the simplified
presentation, which are in Commission acts under Art. 13(6); delegated acts under Arts. 14 and
15a; Art. 24 (repeal of Regulation (EC) No 820/97 and correlation table); the deleted Title I.
-/

namespace EuLaw.Agriculture.BovineIdentification

open EuLaw.Time
open EuLaw.Institutions (MemberState)

/-! ## Art. 12: definitions -/

/-- Arts. 13(2)(b), (c), 13(5), 14 and 15: a State named on a label, a Member State or a third
    country. -/
inductive Country where
  /-- A Member State. -/
  | memberState (m : MemberState)
  /-- A third country, by name. -/
  | third (name : String)
  deriving DecidableEq, Repr

/-- Arts. 13(5)(b)(i) and 15: whether the State is a Member State. -/
def Country.isMemberState : Country → Bool
  | .memberState _ => true
  | .third _ => false

/-- Art. 12(1): beef is CN 0201, 0202, 0206 10 95 and 0206 29 91 (eight-digit codes, built with
    `Customs.Nomenclature.cn`). -/
def isBeefCode (c : Nat) : Bool :=
  Customs.Nomenclature.heading c == 201 || Customs.Nomenclature.heading c == 202 ||
    c == Customs.Nomenclature.cn 206 10 95 || c == Customs.Nomenclature.cn 206 29 91

/-- Art. 12(4) to (6), Art. 13(1): the form in which beef is marketed. -/
inductive Form where
  /-- Art. 13(1): a carcass. -/
  | carcass
  /-- Art. 13(1): a quarter. -/
  | quarter
  /-- Art. 13(1): pieces of meat. -/
  | pieces
  /-- Art. 12(6): cut meat. -/
  | cutMeat
  /-- Art. 12(5): trimmings. -/
  | trimmings
  /-- Art. 12(4): minced (the salt and boning conditions are fields of `Beef`). -/
  | minced
  deriving DecidableEq, Repr

/-- Art. 12(2): how the information reaches the consumer. -/
inductive Medium where
  /-- A label attached to the meat or to its packaging. -/
  | attached
  /-- Written and visible information at the point of sale. -/
  | pointOfSale
  deriving DecidableEq, Repr

/-- Art. 12(2): point-of-sale information counts as labelling only for non-pre-wrapped
    products. -/
def mediumOk (preWrapped : Bool) : Medium → Bool
  | .attached => true
  | .pointOfSale => !preWrapped

/-- Arts. 13 to 15 and 25: the facts about a piece of beef that the label must reflect. -/
structure Beef where
  /-- Art. 12(1): the CN code (eight digits). -/
  cnCode : Nat
  /-- Arts. 12(4) to (6), 13(1): the form. -/
  form : Form := .pieces
  /-- Art. 12(4): salt content, in basis points. -/
  saltBp : Nat := 0
  /-- Art. 12(4): the meat is boned. -/
  boned : Bool := true
  /-- Art. 13(2)(a): the reference number or code. -/
  reference : String
  /-- Art. 13(1), (2)(a): the reference relates to a group of animals rather than one animal. -/
  groupReference : Bool := false
  /-- Art. 13(1): the group link is sufficient to check the accuracy of the label. -/
  groupCheckable : Bool := true
  /-- Art. 13(5)(a)(i): State of birth. -/
  born : Country
  /-- Art. 13(5)(a)(ii): all States where fattening took place. -/
  reared : List Country
  /-- Arts. 13(2)(b), 13(5)(a)(iii): State of slaughter. -/
  slaughtered : Country
  /-- Art. 13(2)(b): approval number of the slaughterhouse. -/
  slaughterhouseApproval : String
  /-- Art. 13(2)(c): State and approval number of the cutting hall (`none`: not cut). -/
  cutting : Option (Country × String) := none
  /-- Art. 14: State of preparation of minced beef. -/
  preparedIn : Option Country := none
  /-- Art. 15: imported into the Union. -/
  imported : Bool := false
  /-- Art. 15: all Art. 13 information is available. -/
  allInfoAvailable : Bool := true
  /-- Art. 25: date of slaughter. -/
  slaughterDate : Date := ⟨2026, 1, 1⟩
  deriving DecidableEq, Repr

/-- Art. 12(4): minced meat: boned, minced, less than 1 % salt, beef CN code. -/
def Beef.isMinced (b : Beef) : Bool :=
  b.form == .minced && b.boned && decide (b.saltBp < 100) && isBeefCode b.cnCode

/-! ## Art. 25: entry into force and application -/

/-- Art. 25: date of publication in the Official Journal (OJ L 204, 11.8.2000). -/
def published : Date := ⟨2000, 8, 11⟩

/-- Art. 25 first paragraph: entry into force on the third day following publication
    (reusing `OfficialJournal.entryIntoForce`). -/
def inForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 25 second paragraph: the Regulation applies to beef from animals slaughtered on or after
    1 September 2000. -/
def applicationDate : Date := ⟨2000, 9, 1⟩

/-- Art. 25: entry into force on 14 August 2000. -/
theorem inForce_eq : inForce = ⟨2000, 8, 14⟩ := by decide

/-- Arts. 11, 12(1) and 25: Title II applies to the beef. -/
def Beef.inScope (b : Beef) : Bool :=
  isBeefCode b.cnCode && decide (applicationDate ≤ b.slaughterDate)

/-! ## Arts. 11, 13, 14, 15: which labelling regime -/

/-- Arts. 13, 14 and 15: the compulsory labelling regime. -/
inductive Regime where
  /-- Art. 13: full labelling. -/
  | art13
  /-- Art. 14: minced beef. -/
  | art14Minced
  /-- Art. 15: imported beef without all the Art. 13 information. -/
  | art15ThirdCountry
  /-- Arts. 11, 12(1), 25: outside Title II. -/
  | outOfScope
  deriving DecidableEq, Repr

/-- Arts. 13 to 15 and 25: the regime applying to the beef. -/
def regime (b : Beef) : Regime :=
  if !b.inScope then .outOfScope
  else if b.imported && !b.allInfoAvailable then .art15ThirdCountry
  else if b.isMinced then .art14Minced
  else .art13

/-! ## The label -/

/-- Art. 13(5): the origin statement. -/
inductive OriginStatement where
  /-- Art. 13(5)(a)(i), (ii): State of birth and all States of fattening (the State of slaughter
      is given by the 'Slaughtered in' indication). -/
  | detailed (born : Country) (reared : List Country)
  /-- Art. 13(5)(b): 'Origin: (State)'. -/
  | origin (c : Country)
  deriving DecidableEq, Repr

/-- Art. 15a: an item of voluntary information. -/
structure VoluntaryInfo where
  /-- Art. 15a first paragraph: objective. -/
  objective : Bool := true
  /-- Art. 15a first paragraph: verifiable by the competent authorities. -/
  verifiable : Bool := true
  /-- Art. 15a first paragraph: comprehensible for consumers. -/
  comprehensible : Bool := true
  /-- Art. 15a second paragraph: complies with Regulation (EU) No 1169/2011. -/
  horizontalCompliant : Bool := true
  deriving DecidableEq, Repr

/-- Art. 15a: the voluntary item meets the four requirements. -/
def VoluntaryInfo.ok (v : VoluntaryInfo) : Bool :=
  v.objective && v.verifiable && v.comprehensible && v.horizontalCompliant

/-- Arts. 13 to 15a: what a label shows. -/
structure Label where
  /-- Art. 13(2)(a): reference number or code. -/
  reference : Option String := none
  /-- Arts. 13(2)(b), 13(5)(a)(iii), 15: 'Slaughtered in (State)'. -/
  slaughteredIn : Option Country := none
  /-- Art. 13(2)(b): the slaughterhouse approval number. -/
  slaughterhouseApproval : Option String := none
  /-- Art. 13(2)(c): 'Cutting in: (State) (approval number)'. -/
  cuttingIn : Option (Country × String) := none
  /-- Art. 13(5): origin statement. -/
  originStatement : Option OriginStatement := none
  /-- Art. 14: 'prepared (State)'. -/
  preparedIn : Option Country := none
  /-- Art. 14: 'origin' for minced beef, with the States named. -/
  mincedOrigin : Option (List Country) := none
  /-- Art. 15: 'Origin: non-EU'. -/
  originNonEU : Bool := false
  /-- Art. 14 third paragraph: date of preparation. -/
  preparationDate : Option Date := none
  /-- Art. 15a: voluntary information. -/
  voluntary : List VoluntaryInfo := []
  deriving DecidableEq, Repr

/-! ## Art. 13: full labelling -/

/-- Art. 13(5)(b): the beef was born, raised and slaughtered in `c`. -/
def sameOrigin (b : Beef) (c : Country) : Bool :=
  b.born == c && b.reared.all (· == c) && b.slaughtered == c

/-- Art. 13(5): the origin statement is accurate. -/
def originOk (b : Beef) : Option OriginStatement → Bool
  | some (.detailed born reared) => born == b.born && reared == b.reared
  | some (.origin c) => sameOrigin b c
  | none => false

/-- Art. 13(1), (2)(a): the reference is accurate, and a group reference is allowed only where
    it allows the accuracy of the label to be checked. -/
def referenceOk (b : Beef) (l : Label) : Bool :=
  l.reference == some b.reference && (!b.groupReference || b.groupCheckable)

/-- Art. 13(2) and (5): the label meets the full compulsory labelling. -/
def art13Compliant (b : Beef) (l : Label) : Bool :=
  referenceOk b l &&
  l.slaughteredIn == some b.slaughtered &&
  l.slaughterhouseApproval == some b.slaughterhouseApproval &&
  l.cuttingIn == b.cutting &&
  originOk b l.originStatement

/-! ## Art. 14: minced beef -/

/-- Art. 14 first paragraph (assumption): the States involved are those of birth, rearing and
    slaughter. -/
def involved (b : Beef) : List Country := b.born :: (b.reared ++ [b.slaughtered])

/-- Art. 14 first paragraph: the 'origin' indication is required where a State involved is not
    the State of preparation. -/
def mincedOriginRequired (b : Beef) (p : Country) : Bool := (involved b).any (· != p)

/-- Art. 14 third paragraph: optional Art. 13 indications, if added, are accurate. -/
def optionalAccurate (b : Beef) (l : Label) : Bool :=
  l.slaughterhouseApproval.all (· == b.slaughterhouseApproval) &&
  l.cuttingIn.all (fun x => b.cutting == some x) &&
  l.originStatement.all (fun s => originOk b (some s))

/-- Art. 14: the label of minced beef. -/
def art14Compliant (b : Beef) (l : Label) : Bool :=
  match b.preparedIn with
  | none => false
  | some p =>
    referenceOk b l &&
    l.preparedIn == some p &&
    l.slaughteredIn == some b.slaughtered &&
    (!mincedOriginRequired b p || l.mincedOrigin.isSome) &&
    l.mincedOrigin.all (fun cs => (involved b).all cs.contains && cs.all (involved b).contains) &&
    optionalAccurate b l

/-! ## Art. 15: beef from third countries -/

/-- Art. 15: 'Origin: non-EU' and 'Slaughtered in (name of the third country)'. -/
def art15Compliant (b : Beef) (l : Label) : Bool :=
  l.originNonEU && !b.slaughtered.isMemberState && l.slaughteredIn == some b.slaughtered

/-! ## Arts. 13 to 15a together -/

/-- Art. 15a: all voluntary information meets the requirements. -/
def voluntaryOk (l : Label) : Bool := l.voluntary.all VoluntaryInfo.ok

/-- Arts. 13, 14, 15 and 15a: the label complies with Title II. -/
def compliant (b : Beef) (l : Label) : Bool :=
  voluntaryOk l &&
  match regime b with
  | .art13 => art13Compliant b l
  | .art14Minced => art14Compliant b l
  | .art15ThirdCountry => art15Compliant b l
  | .outOfScope => true

/-! ## Theorems on origin -/

/-- Art. 13(5)(b): 'Origin: X' is accurate exactly when birth, every rearing State and slaughter
    are X (for a Member State as for a third country). -/
theorem sameOrigin_iff (b : Beef) (c : Country) :
    sameOrigin b c = true ↔ b.born = c ∧ (∀ r ∈ b.reared, r = c) ∧ b.slaughtered = c := by
  simp [sameOrigin, List.all_eq_true, and_assoc]

/-- Art. 13(5)(b): a compliant Art. 13 label reads 'Origin: X' only if the animal was born,
    raised and slaughtered in X. -/
theorem origin_only_if_all_in (b : Beef) (l : Label) (c : Country)
    (h : art13Compliant b l = true) (ho : l.originStatement = some (.origin c)) :
    b.born = c ∧ (∀ r ∈ b.reared, r = c) ∧ b.slaughtered = c := by
  have : originOk b l.originStatement = true := by
    simp only [art13Compliant, Bool.and_eq_true] at h; exact h.2
  rw [ho] at this
  exact (sameOrigin_iff b c).1 this

/-- Art. 13(5)(b): 'Origin: X' is never accurate when the animal was slaughtered elsewhere. -/
theorem origin_false_if_slaughtered_elsewhere (b : Beef) (c : Country) (h : b.slaughtered ≠ c) :
    originOk b (some (.origin c)) = false := by
  simp only [originOk]
  cases hs : sameOrigin b c
  · rfl
  · exact absurd ((sameOrigin_iff b c).1 hs).2.2 h

/-- Art. 13(5) (assumption: "may"): the detailed statement is always accurate when it repeats
    the facts. -/
theorem detailed_always_ok (b : Beef) :
    originOk b (some (.detailed b.born b.reared)) = true := by
  simp [originOk]

/-- Arts. 13(5)(b) and 14: the 'origin' indication on minced beef is required exactly when the
    beef could not be labelled 'Origin: (State of preparation)'. -/
theorem mincedOriginRequired_iff (b : Beef) (p : Country) :
    mincedOriginRequired b p = !sameOrigin b p := by
  cases h : sameOrigin b p
  · simp only [Bool.not_false]
    have hn : ¬ (b.born = p ∧ (∀ r ∈ b.reared, r = p) ∧ b.slaughtered = p) := by
      intro hc; rw [(sameOrigin_iff b p).2 hc] at h; exact Bool.noConfusion h
    simp only [mincedOriginRequired, involved, List.any_eq_true, List.mem_cons, List.mem_append,
      List.mem_nil_iff, or_false, bne_iff_ne, ne_eq]
    by_cases hb : b.born = p
    · by_cases hs : b.slaughtered = p
      · have : ¬ ∀ r ∈ b.reared, r = p := fun hr => hn ⟨hb, hr, hs⟩
        simp only [Classical.not_forall] at this
        obtain ⟨r, hr, hrp⟩ := this
        exact ⟨r, Or.inr (Or.inl hr), hrp⟩
      · exact ⟨b.slaughtered, Or.inr (Or.inr rfl), hs⟩
    · exact ⟨b.born, Or.inl rfl, hb⟩
  · obtain ⟨hb, hr, hs⟩ := (sameOrigin_iff b p).1 h
    simp only [Bool.not_true, mincedOriginRequired, involved, List.any_eq_false, List.mem_cons,
      List.mem_append, List.mem_nil_iff, or_false, bne_iff_ne, ne_eq, Classical.not_not]
    intro x hx
    rcases hx with hx | hx | hx
    · rw [hx, hb]
    · exact hr x hx
    · rw [hx, hs]

/-! ## Theorems on the minced meat derogation -/

/-- Arts. 13 and 14: the Art. 13 indications, as kinds. -/
inductive Indication where
  /-- Art. 13(2)(a). -/
  | reference
  /-- Art. 13(2)(b): the slaughterhouse approval number. -/
  | slaughterhouseApproval
  /-- Art. 13(2)(c). -/
  | cutting
  /-- Art. 13(5)(a)(i). -/
  | birth
  /-- Art. 13(5)(a)(ii). -/
  | rearing
  /-- Art. 13(5)(a)(iii). -/
  | slaughterState
  deriving DecidableEq, Repr

/-- Art. 13(2) and (5)(a): the Art. 13 indications required under full labelling. -/
def art13Indications : List Indication :=
  [.reference, .slaughterhouseApproval, .cutting, .birth, .rearing, .slaughterState]

/-- Art. 14: the Art. 13 indications still required for minced beef (Art. 14 derogates from
    Art. 13(2)(b), (c) and 13(5)(a)(i), (ii)). -/
def art14Indications : List Indication := [.reference, .slaughterState]

/-- Art. 14: of the Art. 13 indications, minced beef needs a strict subset. -/
theorem minced_narrower :
    (∀ i ∈ art14Indications, i ∈ art13Indications) ∧
      ∃ i ∈ art13Indications, i ∉ art14Indications := by
  decide

/-- Art. 14: a compliant minced beef label states the reference and the State of slaughter. -/
theorem art14_keeps_reference_and_slaughter (b : Beef) (l : Label)
    (h : art14Compliant b l = true) :
    l.reference = some b.reference ∧ l.slaughteredIn = some b.slaughtered := by
  unfold art14Compliant at h
  split at h
  · exact absurd h Bool.false_ne_true
  · simp only [referenceOk, Bool.and_eq_true, beq_iff_eq] at h
    exact ⟨h.1.1.1.1.1.1, h.1.1.1.2⟩

/-- Art. 14: a compliant minced beef label names the State of preparation. -/
theorem art14_states_preparation (b : Beef) (l : Label) (p : Country)
    (hp : b.preparedIn = some p) (h : art14Compliant b l = true) : l.preparedIn = some p := by
  simp only [art14Compliant, hp, referenceOk, Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.1.1.1.2

/-- Arts. 13 and 14: the derogation is narrower than full labelling: any compliant Art. 13
    label, completed with 'prepared (State)' and 'origin' naming the States involved, is a
    compliant Art. 14 label (the converse fails, see `counterexample_art14_not_art13`). -/
theorem art13_to_art14 (b : Beef) (l : Label) (p : Country) (hp : b.preparedIn = some p)
    (h : art13Compliant b l = true) :
    art14Compliant b { l with preparedIn := some p, mincedOrigin := some (involved b) } = true := by
  simp only [art13Compliant, Bool.and_eq_true, beq_iff_eq] at h
  obtain ⟨⟨⟨⟨href, hsl⟩, hsa⟩, hcut⟩, horig⟩ := h
  have hopt : optionalAccurate b l = true := by
    simp only [optionalAccurate, hsa, hcut, Bool.and_eq_true]
    refine ⟨⟨by simp, ?_⟩, ?_⟩
    · cases b.cutting <;> simp
    · cases hs : l.originStatement with
      | none => simp [hs, originOk] at horig
      | some s => simpa [hs] using horig
  simp only [referenceOk] at href
  simp only [art14Compliant, hp, referenceOk, Bool.and_eq_true, beq_iff_eq]
  refine ⟨⟨⟨⟨⟨?_, trivial⟩, hsl⟩, by simp⟩, by simp [List.all_eq_true]⟩, hopt⟩
  simpa [Bool.and_eq_true, beq_iff_eq] using href

/-! ## Arts. 15 and 15a -/

/-- Art. 15: imported beef lacking Art. 13 information follows Art. 15. -/
theorem regime_art15 (b : Beef) (hs : b.inScope = true) (hi : b.imported = true)
    (ha : b.allInfoAvailable = false) : regime b = .art15ThirdCountry := by
  simp [regime, hs, hi, ha]

/-- Art. 15: such beef must not be labelled as if from a Member State: an Art. 15 label requires
    a third country of slaughter and 'Origin: non-EU'. -/
theorem art15_nonEU (b : Beef) (l : Label) (h : art15Compliant b l = true) :
    l.originNonEU = true ∧ b.slaughtered.isMemberState = false := by
  simp only [art15Compliant, Bool.and_eq_true, Bool.not_eq_true'] at h
  exact ⟨h.1.1, h.1.2⟩

/-- Art. 15a: one item of voluntary information that is not verifiable makes the label
    non-compliant, whatever the compulsory indications. -/
theorem unverifiable_voluntary (b : Beef) (l : Label) (v : VoluntaryInfo) (hv : v ∈ l.voluntary)
    (h : v.verifiable = false) : compliant b l = false := by
  have : voluntaryOk l = false := by
    simp only [voluntaryOk, List.all_eq_false]
    exact ⟨v, hv, by simp [VoluntaryInfo.ok, h]⟩
  simp [compliant, this]

/-! ## Witnesses and counterexamples -/

/-- Art. 13(5)(b)(i): a witness: a steer born, reared and slaughtered in Ireland, labelled
    'Origin: Ireland'. -/
def irishSteer : Beef :=
  { cnCode := Customs.Nomenclature.cn 201 30 00, reference := "IE-123", born := .memberState .ireland,
    reared := [.memberState .ireland], slaughtered := .memberState .ireland,
    slaughterhouseApproval := "IE 300", cutting := some (.memberState .ireland, "IE 301") }

/-- Art. 13(5)(b)(i): the label of `irishSteer`. -/
def irishLabel : Label :=
  { reference := some "IE-123", slaughteredIn := some (.memberState .ireland),
    slaughterhouseApproval := some "IE 300", cuttingIn := some (.memberState .ireland, "IE 301"),
    originStatement := some (.origin (.memberState .ireland)) }

/-- Arts. 13 and 13(5)(b): non-vacuity: a compliant label using 'Origin: X' exists. -/
theorem nonVacuous : regime irishSteer = .art13 ∧ compliant irishSteer irishLabel = true := by
  decide

/-- Art. 13(5)(b): counterexample: born in France and slaughtered in Ireland, the same label
    with 'Origin: Ireland' fails. -/
theorem counterexample_born_elsewhere :
    compliant { irishSteer with born := .memberState .france } irishLabel = false := by
  decide

/-- Arts. 13 and 14: counterexample: a fully compliant Art. 13 label does not satisfy Art. 14
    for minced beef, because it lacks 'prepared (State)'. -/
theorem counterexample_art13_not_art14 :
    art13Compliant { irishSteer with preparedIn := some (.memberState .ireland) } irishLabel = true ∧
      art14Compliant { irishSteer with preparedIn := some (.memberState .ireland) } irishLabel =
        false := by
  decide

/-- Arts. 13 and 14: counterexample: a compliant minced beef label does not satisfy Art. 13. -/
theorem counterexample_art14_not_art13 :
    art14Compliant { irishSteer with preparedIn := some (.memberState .ireland) }
        { reference := some "IE-123", slaughteredIn := some (.memberState .ireland),
          preparedIn := some (.memberState .ireland) } = true ∧
      art13Compliant { irishSteer with preparedIn := some (.memberState .ireland) }
        { reference := some "IE-123", slaughteredIn := some (.memberState .ireland),
          preparedIn := some (.memberState .ireland) } = false := by
  decide

/-! ## Art. 22: controls and penalties -/

/-- Art. 22(1) third subparagraph: a national penalty. -/
structure Penalty where
  /-- Effective. -/
  effective : Bool
  /-- Dissuasive. -/
  dissuasive : Bool
  /-- Proportionate. -/
  proportionate : Bool
  deriving DecidableEq, Repr

/-- Art. 22(1): the penalty meets the three requirements. -/
def Penalty.ok (p : Penalty) : Bool := p.effective && p.dissuasive && p.proportionate

/-- Art. 22(2): measures against beef labelled in breach of Title II. -/
inductive Measure where
  /-- Art. 22(2) first subparagraph: removal from the market. -/
  | removal
  /-- Art. 22(2)(a)(i): placing on the market after proper labelling. -/
  | relabel
  /-- Art. 22(2)(a)(ii): direct processing into products other than beef (Art. 12(1)). -/
  | processing
  /-- Art. 22(2)(b): suspension of the approval. -/
  | suspendApproval
  /-- Art. 22(2)(b): withdrawal of the approval. -/
  | withdrawApproval
  deriving DecidableEq, Repr

/-- Art. 22(2): the measure is available; relabelling and processing require the meat to
    conform with the veterinary and hygiene rules. -/
def measureAvailable (conformsVetHygiene : Bool) : Measure → Bool
  | .relabel | .processing => conformsVetHygiene
  | .removal | .suspendApproval | .withdrawApproval => true

/-- Art. 22(2)(a): meat that does not conform with veterinary and hygiene rules cannot be
    relabelled. -/
theorem no_relabel_without_hygiene : measureAvailable false .relabel = false := rfl

/-- Art. 22a: competent authorities designated and notified to the Commission and the other
    Member States. -/
def art22aOk (designated notified : Bool) : Bool := designated && notified

/-! ## Art. 22b: delegated acts -/

/-- Art. 22b(2): start of the delegation, 20 April 2016. -/
def delegationStart : Date := ⟨2016, 4, 20⟩

/-- Art. 22b(2): start of the `k`th five-year period (0: the first), tacitly extended. -/
def periodStart : Nat → Date
  | 0 => delegationStart
  | k + 1 => (periodStart k).addMonths 60

/-- Art. 22b(2): end of the `k`th period. -/
def periodEnd (k : Nat) : Date := periodStart (k + 1)

/-- Art. 22b(2): report on the delegation, nine months before the end of the period. -/
def reportDeadline (k : Nat) : Date := (periodStart k).addMonths 51

/-- Art. 22b(2): last day for the European Parliament or the Council to oppose the extension,
    three months before the end (six months after the report deadline). -/
def oppositionDeadline (k : Nat) : Date := (reportDeadline k).addMonths 6

/-- Art. 22b(2): the first period ends on 20 April 2021, the report is due by 20 July 2020 and
    opposition is possible until 20 January 2021. -/
theorem firstPeriod :
    periodEnd 0 = ⟨2021, 4, 20⟩ ∧ reportDeadline 0 = ⟨2020, 7, 20⟩ ∧
      oppositionDeadline 0 = ⟨2021, 1, 20⟩ ∧ (oppositionDeadline 0).addMonths 3 = periodEnd 0 := by
  decide

/-- Art. 22b(2): the second period ends on 20 April 2026, the third on 20 April 2031. -/
theorem laterPeriods : periodEnd 1 = ⟨2026, 4, 20⟩ ∧ periodEnd 2 = ⟨2031, 4, 20⟩ := by decide

/-- Helper for Art. 22b(2): every period start is a valid date. -/
theorem periodStart_valid (k : Nat) : (periodStart k).Valid := by
  induction k with
  | zero => decide
  | succ k ih => exact Date.addMonths_valid ih 60

/-- Art. 22b(2): periods follow each other. -/
theorem periodStart_le_end (k : Nat) : periodStart k ≤ periodEnd k :=
  Date.toDays_le_addMonths (periodStart_valid k) 60

/-- Art. 22b(2): the report deadline comes before the opposition deadline. -/
theorem report_le_opposition (k : Nat) : reportDeadline k ≤ oppositionDeadline k :=
  Date.toDays_le_addMonths (Date.addMonths_valid (periodStart_valid k) 51) 6

/-- Art. 22b(3): a revocation takes effect the day after publication or at a later date stated
    in the decision. -/
def revocationEffective (pub : Date) (stated : Option Date) : Date :=
  match stated with
  | some d => if pub.addDays 1 ≤ d then d else pub.addDays 1
  | none => pub.addDays 1

/-- Art. 22b(3): a revocation never takes effect before the day after publication. -/
theorem revocation_after_publication (pub : Date) (stated : Option Date) :
    pub.addDays 1 ≤ revocationEffective pub stated := by
  unfold revocationEffective
  split
  · split
    · assumption
    · exact Nat.le_refl _
  · exact Nat.le_refl _

/-- Art. 22b(5): end of the objection period: two months from notification, extended by two
    months at the initiative of the European Parliament or the Council. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  if extended then (notified.addMonths 2).addMonths 2 else notified.addMonths 2

/-- Art. 22b(5): the delegated act may enter into force on day `d`: no objection, and either the
    period has expired or both institutions have said they will not object. -/
def mayEnterIntoForce (notified : Date) (extended objected bothWaived : Bool) (d : Date) : Bool :=
  !objected && (bothWaived || decide (objectionPeriodEnd notified extended < d))

/-- Art. 22b(5): an objection blocks entry into force. -/
theorem objection_blocks (n : Date) (e w : Bool) (d : Date) :
    mayEnterIntoForce n e true w d = false := by
  simp [mayEnterIntoForce]

/-- Art. 22b(5): the extension never shortens the objection period. -/
theorem extension_later (n : Date) (hn : n.Valid) :
    objectionPeriodEnd n false ≤ objectionPeriodEnd n true :=
  Date.toDays_le_addMonths (Date.addMonths_valid hn 2) 2

/-! ## Art. 23: committee procedure -/

/-- Art. 23(2) first subparagraph: Art. 5 of Regulation (EU) No 182/2011 (examination
    procedure) applies to the implementing acts under Art. 13(6). -/
def art23Outcome (b : EuLaw.Institutions.Ballot) : EuLaw.Institutions.Comitology.Outcome :=
  EuLaw.Institutions.Comitology.examinationOutcome {} b

/-- Art. 23(2) second subparagraph: the written procedure ends without result where the chair
    so decides or a simple majority of members so requests. -/
def writtenProcedureTerminated (chairDecides : Bool) (requesting members : Nat) : Bool :=
  chairDecides || decide (2 * requesting > members)

/-- Art. 23(2): fourteen of 27 members suffice to end the written procedure; thirteen do not. -/
theorem written_majority :
    writtenProcedureTerminated false 14 27 = true ∧
      writtenProcedureTerminated false 13 27 = false := by decide

/-! ## Art. 23a: reports -/

/-- Art. 23a: deadline for the report on the voluntary labelling provisions. -/
def voluntaryLabellingReport : Date := ⟨2019, 7, 18⟩

/-- Art. 23a: deadline for the report on electronic identification. -/
def electronicIdReport : Date := ⟨2023, 7, 18⟩

/-- Art. 23a: the voluntary labelling report comes first. -/
theorem reports_ordered : voluntaryLabellingReport < electronicIdReport := by decide

/-! ### Art. 24 of 32000R1760: repeal -/

/-- Art. 24 of 32000R1760: Regulation (EC) No 820/97 is repealed. -/
def art24Repealed : String := "Regulation (EC) No 820/97"

/-- Art. 24 of 32000R1760: references to the repealed act are read as references to this act, in
    accordance with the correlation table in Annex (single Annex). -/
def art24CorrelationAnnex : String := "Annex (single Annex)"

/-! ## Arts. 15a, 22 and 22a: remaining duties -/

/-- Art. 15a, third paragraph: a breach of the voluntary information rules is penalised under
    Art. 22 by the competent authority. -/
def voluntaryBreachPenalised (l : Label) (p : Penalty) : Bool :=
  voluntaryOk l || p.ok

/-- Art. 15a, fourth paragraph, with Art. 22b: delegated acts may define terms or categories of
    terms for labels of pre-packed fresh and frozen beef and veal only. -/
def termsDelegationCovers (prePacked freshOrFrozen beefOrVeal : Bool) : Bool :=
  prePacked && freshOrFrozen && beefOrVeal

/-- Art. 22(1): the Member State's measures: all necessary measures for compliance, controls
    without prejudice to Commission controls under Art. 9 of Regulation 2988/95, and penalties
    that are effective, dissuasive and proportionate. -/
def art22_1Ok (necessaryMeasures commissionControlsPreserved : Bool) (p : Penalty) : Bool :=
  necessaryMeasures && commissionControlsPreserved && p.ok

/-- Art. 22(2): removal from the market is required "as appropriate" and proportionately; the
    other measures are options in addition to penalties. -/
def removalRequired (labelledInBreach proportionate : Bool) : Bool :=
  labelledInBreach && proportionate

/-- Art. 22(3) and (4): a Commission on-the-spot check: verification with the competent
    authorities, assistance from the Member State, outcome discussed before the final report,
    recommendations where appropriate. -/
structure SpotCheck where
  withCompetentAuthorities : Bool
  memberStateAssisted : Bool
  outcomeDiscussedBeforeReport : Bool
  deriving DecidableEq, Repr

def SpotCheck.ok (c : SpotCheck) : Bool :=
  c.withCompetentAuthorities && c.memberStateAssisted && c.outcomeDiscussedBeforeReport

/-- Art. 22(4): the final report may be circulated only after the outcome was discussed. -/
def reportMayCirculate (c : SpotCheck) : Bool := c.outcomeDiscussedBeforeReport

/-- Art. 22a: the authorities are responsible for this Regulation and for Commission acts
    adopted on its basis; notified to the Commission and the other Member States. -/
def art22aScopeOk (designated coversCommissionActs notifiedCommission notifiedStates : Bool) :
    Bool :=
  art22aOk designated (notifiedCommission && notifiedStates) && coversCommissionActs

end EuLaw.Agriculture.BovineIdentification
