import EuLawLean.Time.Calendar

/-!
# Term of protection, rental and lending, resale right, computer programs

Four copyright Directives, texts retrieved from CELLAR on 10 December 2026:

* Directive 2006/116/EC of 12 December 2006 on the term of protection of copyright and certain
  related rights (codified version, OJ L 372, 27.12.2006, p. 12), as amended by Directive
  2011/77/EU (OJ L 265, 11.10.2011, p. 1); latest consolidated version 02006L0116-20111031.
* Directive 2006/115/EC of 12 December 2006 on rental right and lending right and on certain
  rights related to copyright (codified version, OJ L 376, 27.12.2006, p. 28); never amended,
  only consolidated version 02006L0115-20061227.
* Directive 2001/84/EC of 27 September 2001 on the resale right for the benefit of the author
  of an original work of art (OJ L 272, 13.10.2001, p. 32); never amended, only consolidated
  version 02001L0084-20011013.
* Directive 2009/24/EC of 23 April 2009 on the legal protection of computer programs (codified
  version, OJ L 111, 5.5.2009, p. 16); never amended, no consolidated version.

Status checked on CELLAR the same day: all four in force (`resource_legal_in-force` 1, end of
validity 9999-12-31). No amending act or pending proposal exists as of 10 December 2026.
Directive (EU) 2019/790 (DSM Directive) does not amend Directives 2006/115, 2006/116, 2001/84
or 2009/24 (its Art. 24 amends 96/9/EC and 2001/29/EC only); its Arts. 3 to 6 add exceptions
that also cover computer programs and its Art. 7(1) makes contractual override of Arts. 3, 5
and 6 unenforceable. Those exceptions are context, not modelled here.

Corrections to the task brief: Directive 2006/115/EC sets no term of protection (the 50-year
terms of related rights in the original Directive 92/100/EEC were moved to the Term Directive
by Directive 93/98/EEC); the related-rights terms are those of Art. 3 of Directive 2006/116/EC,
50 years, except performers in phonograms and phonogram producers, 70 years since 2011/77.

## Modelled

Term Directive 2006/116/EC: Art. 1(1) life plus 70 years, Art. 1(2) joint works, Art. 1(3)
anonymous and pseudonymous works, Art. 1(4) collective works and legal persons, Art. 1(5)
serial publication, Art. 1(6) works not made available within 70 years, Art. 1(7) musical
compositions with words, Art. 2 films, Art. 3 performers, phonogram producers (including the
no-revival rule of the second subparagraph of Art. 3(2)), the "use it or lose it" clause
(Art. 3(2a)), annual supplementary remuneration of 20 % (Art. 3(2b), (2c)), the clean slate
(Art. 3(2e)), film producers, broadcasters, Art. 4 posthumous works (25 years), Art. 5 critical
and scientific publications (at most 30 years), Art. 6 photographs, Art. 7 comparison of terms,
Art. 8 calculation, Art. 10 application in time (including 10(5), 10(6) on the 2011/77
extension) and Art. 10a(1) transitional contracts.

Rental and Lending Directive 2006/115/EC: rental and lending (Art. 2(1)), rightholders and
excluded subject matter (Art. 3(1), (2)), the film-contract presumption (Art. 3(4)), the
unwaivable equitable remuneration (Art. 5), the public lending derogation (Art. 6), the related
rights of Chapter II (Arts. 7 to 9: fixation, broadcasting and communication, single equitable
remuneration, distribution and exhaustion), limitations (Art. 10) and application in time
(Art. 11(1), (7)).

Resale Right Directive 2001/84/EC: the right and its scope (Art. 1(1), (2)), the gallery
exemption (Art. 1(3)), who pays (Art. 1(4)), original works (Art. 2), threshold (Art. 3), the
degressive rates and the EUR 12 500 cap (Art. 4), net prices (Art. 5), beneficiaries and
reciprocity (Arts. 6, 7), term and the transitional derogation for heirs (Art. 8), the right to
information (Art. 9), application in time (Art. 10).

Computer Programs Directive 2009/24/EC: object of protection (Art. 1), authorship and employee
programs (Art. 2), restricted acts and exhaustion (Art. 4), exceptions (Art. 5), decompilation
(Art. 6), nullity of contrary contract terms (Art. 8, second paragraph), application in time
(Art. 1(4)).

## Leading cases reflected

Sony Music v Falcon (C-240/07, Art. 10(2): protection in at least one Member State on
1 July 1995 suffices), Tod's (C-28/04, no comparison of terms for works originating in a Member
State), Luksan (C-277/10, principal director is an author and first owner), Commission v Spain
(C-36/05, public lending exemptions cannot cover almost all establishments), VEWA (C-271/10,
lending remuneration must take account of the number of works and borrowers), VOB (C-174/15,
e-lending on a one-copy-one-user model), SCF (C-135/10) and Atresmedia (C-147/19, audiovisual
recordings are not phonograms for Art. 8(2)), RAAP (C-265/19, no unilateral exclusion of
third-country performers), Dali (C-518/08, heirs determined by national succession law),
Christie's France (C-41/14, contractual shifting of the royalty cost), SAS Institute (C-406/10,
functionality, programming languages and data file formats are not protected), BSA (C-393/09,
a graphical user interface is not a computer program), UsedSoft (C-128/11, exhaustion for
downloaded copies under a perpetual licence), Ranks (C-166/15, back-up copies cannot be resold)
and Top System (C-13/20, decompilation for error correction under Art. 5(1)).

## Assumptions

* Years are calendar years (Nat); an event's year is enough under Art. 8 of 2006/116, since
  every term runs from 1 January of the following year and ends on 31 December. A term of `n`
  years arising from an event in year `e` ends on 31 December of `e + n`.
* A death year `none` means the person is alive (the term has not started to run).
* Evaluative findings (originality, necessity, good faith, lawful acquisition, three-step test)
  are Boolean inputs.
* Money is in euro cents; royalties are rounded down to the cent.
* National periods (cure year of Art. 3(2a), three years of Art. 9 of 2001/84) are counted with
  `Date.addMonths` (Regulation 1182/71 governs only Union acts; national law governs the
  computation, and the Directives give no further rule).
-/

namespace EuLaw.Copyright.TermAndRights

open EuLaw.Time

/-! # Part I: Term Directive 2006/116/EC -/

/-! ## Terms and Art. 8 -/

/-- The term of protection of a right: still running with no fixed end (a person whose death
    counts is alive), or ending on 31 December of `lastYear`. -/
inductive Term where
  | running
  | endsIn (lastYear : Nat)
  deriving DecidableEq, Repr

namespace Term

/-- Protection in a calendar year. -/
def protectedIn : Term → Nat → Bool
  | running, _ => true
  | endsIn l, y => y ≤ l

/-- Art. 8: protection on a given day; a term ending in year `l` covers every day of `l`. -/
def protectedOn (t : Term) (d : Date) : Bool := t.protectedIn d.year

/-- The last day of protection, if fixed. -/
def lastDay : Term → Option Date
  | running => none
  | endsIn l => some ⟨l, 12, 31⟩

/-- The first day in the public domain, if fixed: 1 January following the last year. -/
def publicDomainFrom : Term → Option Date
  | running => none
  | endsIn l => some ⟨l + 1, 1, 1⟩

/-- The shorter of two terms (Art. 7 comparison of terms). -/
def shorter : Term → Term → Term
  | running, t => t
  | t, running => t
  | endsIn a, endsIn b => endsIn (min a b)

/-- The longer of two terms (Art. 10(1): an earlier, longer term is not shortened). -/
def longer : Term → Term → Term
  | running, _ => running
  | _, running => running
  | endsIn a, endsIn b => endsIn (max a b)

end Term

/-- Art. 8: a term of `n` years arising from an event in year `e` runs from 1 January of
    `e + 1`, so it ends on 31 December of `e + n`. -/
def termFrom (e n : Nat) : Term := .endsIn (e + n)

/-- Art. 8: the term covers 31 December of its last year and not 1 January after it. -/
theorem termFrom_boundary (e n : Nat) :
    (termFrom e n).protectedOn ⟨e + n, 12, 31⟩ = true ∧
      (termFrom e n).protectedOn ⟨e + n + 1, 1, 1⟩ = false := by
  simp [termFrom, Term.protectedOn, Term.protectedIn]

/-- Art. 8: the date of the event within its year is irrelevant: a death on 1 January and one
    on 31 December of the same year give the same term. -/
theorem termFrom_ignores_day (y n : Nat) (d₁ d₂ : Date) (h₁ : d₁.year = y) (h₂ : d₂.year = y) :
    termFrom d₁.year n = termFrom d₂.year n := by
  rw [h₁, h₂]

/-! ## Authors' rights (Arts. 1, 2) -/

/-- The year of death of the last surviving person, or `none` if one of them is alive. The
    empty list gives `some 0`; callers pass at least one person. -/
def lastDeath : List (Option Nat) → Option Nat
  | [] => some 0
  | d :: ds =>
    match d, lastDeath ds with
    | some a, some b => some (max a b)
    | _, _ => none

/-- Art. 1(1) and (2): life of the author (of the last surviving author of a joint work) and
    70 years after death. -/
def lifeTerm (deaths : List (Option Nat)) : Term :=
  match lastDeath deaths with
  | some y => termFrom y 70
  | none => .running

/-- Each author's death year is at most the last death. -/
theorem le_lastDeath {ds : List (Option Nat)} {m y : Nat} (hm : lastDeath ds = some m)
    (hy : some y ∈ ds) : y ≤ m := by
  induction ds generalizing m with
  | nil => simp at hy
  | cons d ds ih =>
    simp only [lastDeath] at hm
    cases d with
    | none => simp at hm
    | some a =>
      cases hr : lastDeath ds with
      | none => simp [hr] at hm
      | some b =>
        simp [hr] at hm
        subst hm
        rcases List.mem_cons.mp hy with h | h
        · simp at h; omega
        · have := ih hr h; omega

/-- If somebody in the list is alive, the term has not started. -/
theorem lastDeath_none_of_alive {ds : List (Option Nat)} (h : none ∈ ds) :
    lastDeath ds = none := by
  induction ds with
  | nil => simp at h
  | cons d ds ih =>
    rcases List.mem_cons.mp h with h | h'
    · subst h; simp [lastDeath]
    · cases d <;> simp [lastDeath, ih h']

/-- Art. 1(2): the term of a joint work ends no earlier than 70 years after the death of any
    co-author. -/
theorem lifeTerm_covers_each_author {ds : List (Option Nat)} {m y : Nat}
    (h : lifeTerm ds = .endsIn m) (hy : some y ∈ ds) : y + 70 ≤ m := by
  unfold lifeTerm at h
  cases hl : lastDeath ds with
  | none => simp [hl] at h
  | some l =>
    simp [hl, termFrom] at h
    have := le_lastDeath hl hy
    omega

/-- Art. 1(1): while an author of the work is alive, the work is protected. -/
theorem lifeTerm_running_of_alive {ds : List (Option Nat)} (h : none ∈ ds) :
    lifeTerm ds = .running := by
  simp [lifeTerm, lastDeath_none_of_alive h]

/-- Facts about publication of a work whose term does not run from death. -/
structure Availability where
  creationYear : Nat
  /-- First year in which the work was lawfully made available to the public. -/
  madeAvailableYear : Option Nat := none
  deriving DecidableEq, Repr

/-- Art. 1(3) first sentence and Art. 1(6): 70 years after the work is lawfully made available;
    if it is not made available within 70 years from creation, protection terminates then. A work
    not (yet) made available is protected until the end of the 70th year after creation. -/
def availabilityTerm (a : Availability) : Term :=
  match a.madeAvailableYear with
  | some y => if y ≤ a.creationYear + 70 then termFrom y 70 else termFrom a.creationYear 70
  | none => termFrom a.creationYear 70

/-- Identity of the author of an anonymous or pseudonymous work (Art. 1(3) second sentence). -/
inductive Identity where
  | unknown
  /-- The pseudonym leaves no doubt as to identity; death year (`none` if alive). -/
  | beyondDoubt (death : Option Nat)
  /-- The author disclosed his identity in `year`; death year (`none` if alive). -/
  | disclosed (year : Nat) (death : Option Nat)
  deriving DecidableEq, Repr

/-- Art. 1(3): anonymous or pseudonymous works. The life term applies if the pseudonym leaves
    no doubt, or if the author discloses identity during the 70-year period. -/
def anonymousTerm (a : Availability) : Identity → Term
  | .unknown => availabilityTerm a
  | .beyondDoubt d => lifeTerm [d]
  | .disclosed year d =>
    if (availabilityTerm a).protectedIn year then lifeTerm [d] else availabilityTerm a

/-- Authorship of a work, for Arts. 1 and 2. -/
inductive Authorship where
  /-- Art. 1(1), (2): natural persons identified as authors (death years). -/
  | authors (deaths : List (Option Nat))
  /-- Art. 1(3): anonymous or pseudonymous work. -/
  | anonymous (identity : Identity)
  /-- Art. 1(4): collective work or legal person designated as rightholder; `identified` holds
      the creators' death years when the natural persons are identified as such in the versions
      made available to the public. -/
  | collective (identified : Option (List (Option Nat)))
  /-- Art. 1(7): musical composition with words, both contributions specifically created for
      it: the lyricist(s) and the composer(s). -/
  | musicWithWords (lyricists composers : List (Option Nat))
  /-- Art. 2(2): cinematographic or audiovisual work: principal director, screenplay,
      dialogue, and music specifically created for the work (empty lists where none). -/
  | film (director : Option Nat) (screenplay dialogue music : List (Option Nat))
  deriving DecidableEq, Repr

/-- Arts. 1 and 2: the term of protection of the work. -/
def authorTerm (a : Availability) : Authorship → Term
  | .authors ds => lifeTerm ds
  | .anonymous i => anonymousTerm a i
  | .collective none => availabilityTerm a
  | .collective (some ds) => lifeTerm ds
  | .musicWithWords ls cs => lifeTerm (ls ++ cs)
  | .film d s dl m => lifeTerm (d :: (s ++ dl ++ m))

/-- Art. 1(5): a work published in instalments, with a term running from availability: each
    item has its own term. -/
def instalmentTerms (creationYear : Nat) (items : List Nat) : List Term :=
  items.map fun y => availabilityTerm { creationYear, madeAvailableYear := some y }

/-- Art. 2(2): the term of a film is at least 70 years after the principal director's death. -/
theorem film_covers_director {d m : Nat} {s dl mu : List (Option Nat)} (a : Availability)
    (h : authorTerm a (.film (some d) s dl mu) = .endsIn m) : d + 70 ≤ m :=
  lifeTerm_covers_each_author h (List.mem_cons_self ..)

/-- Art. 2(2): a living composer of music specifically created for the film keeps the whole
    film protected. -/
theorem film_running_while_composer_alive (a : Availability) (d : Option Nat)
    (s dl mu : List (Option Nat)) :
    authorTerm a (.film d s dl (none :: mu)) = .running := by
  apply lifeTerm_running_of_alive
  simp

/-- Art. 1(7): the lyrics and the music of a song with words specifically created for it share
    one term, at least 70 years after each contributor's death. -/
theorem song_covers_lyricist {ls cs : List (Option Nat)} {y m : Nat} (a : Availability)
    (h : authorTerm a (.musicWithWords ls cs) = .endsIn m) (hy : some y ∈ ls) : y + 70 ≤ m :=
  lifeTerm_covers_each_author h (List.mem_append_left _ hy)

/-- Art. 10(6): Art. 1(7) applies to songs of which the music or the lyrics were protected in at
    least one Member State on 1 November 2013 (inputs: those terms under the earlier rules), and
    to songs created after that date. -/
def art1_7Applies (musicTerm lyricsTerm : Term) (createdAfter2013 : Bool) : Bool :=
  createdAfter2013 || musicTerm.protectedIn 2013 || lyricsTerm.protectedIn 2013

/-- Art. 10(4): Member States need not apply Art. 2(1) (principal director as author) to films
    created before 1 July 1994. -/
def directorRuleMandatory (created : Date) : Bool := !(created < ⟨1994, 7, 1⟩)

/-! ## Related rights (Art. 3) -/

/-- The first of two optional years. -/
def firstOf : Option Nat → Option Nat → Option Nat
  | some a, some b => some (min a b)
  | some a, none => some a
  | none, b => b

/-- Art. 3(1) as amended by 2011/77: performers. 50 years after the performance; if a fixation
    is published or communicated within that period, 50 years (70 years for a fixation in a
    phonogram) from the first publication or communication, whichever is earlier. -/
def performerTerm (performance : Nat) (published communicated : Option Nat)
    (inPhonogram : Bool) : Term :=
  match firstOf published communicated with
  | some f =>
    if f ≤ performance + 50 then termFrom f (if inPhonogram then 70 else 50)
    else termFrom performance 50
  | none => termFrom performance 50

/-- Art. 3(1) in the version in force on 30 October 2011: 50 years in every case. -/
def performerTermBefore2011 (performance : Nat) (published communicated : Option Nat) : Term :=
  performerTerm performance published communicated false

/-- Art. 3(2): phonogram producers. 50 years after fixation; if published within that period,
    70 years from first publication; failing publication within that period, if communicated,
    70 years from first communication. Publication prevails over an earlier communication. -/
def phonogramTerm (fixation : Nat) (published communicated : Option Nat) : Term :=
  match published with
  | some p => if p ≤ fixation + 50 then termFrom p 70 else viaCommunication
  | none => viaCommunication
where
  viaCommunication : Term :=
    match communicated with
    | some c => if c ≤ fixation + 50 then termFrom c 70 else termFrom fixation 50
    | none => termFrom fixation 50

/-- Art. 3(2) in the version in force on 30 October 2011 (Directive 2001/29/EC): 50 years. -/
def phonogramTermBefore2011 (fixation : Nat) (published communicated : Option Nat) : Term :=
  match published with
  | some p => if p ≤ fixation + 50 then termFrom p 50 else via
  | none => via
where
  via : Term :=
    match communicated with
    | some c => if c ≤ fixation + 50 then termFrom c 50 else termFrom fixation 50
    | none => termFrom fixation 50

/-- Art. 3(2) in the original version of Directive 93/98/EEC (before 2001/29/EC): 50 years from
    fixation or from the first publication or communication, whichever is earlier. -/
def phonogramTerm93 (fixation : Nat) (published communicated : Option Nat) : Term :=
  performerTerm fixation published communicated false

/-- Art. 3(2) second subparagraph: no new protection for phonogram producers' rights that had
    expired under the original 93/98 rule by 22 December 2002. -/
def phonogramRevivalBarred (fixation : Nat) (published communicated : Option Nat) : Bool :=
  !(phonogramTerm93 fixation published communicated).protectedOn ⟨2002, 12, 22⟩

/-- Art. 10(5): the 2011/77 extension applies to performances and phonograms still protected on
    1 November 2013 under the earlier rules (and to those that came into being after). -/
def extensionApplies (earlier : Term) : Bool := earlier.protectedOn ⟨2013, 11, 1⟩

/-- The phonogram producer's term, with the Art. 10(5) transitional rule. -/
def phonogramTermInForce (fixation : Nat) (published communicated : Option Nat) : Term :=
  let old := phonogramTermBefore2011 fixation published communicated
  if extensionApplies old then phonogramTerm fixation published communicated else old

/-- The performer's term, with the Art. 10(5) transitional rule. -/
def performerTermInForce (performance : Nat) (published communicated : Option Nat)
    (inPhonogram : Bool) : Term :=
  let old := performerTermBefore2011 performance published communicated
  if extensionApplies old then performerTerm performance published communicated inPhonogram
  else old

/-- Art. 3(3): producers of the first fixation of a film: 50 years after fixation, or from the
    first publication or communication within that period, whichever is earlier. -/
def filmProducerTerm (fixation : Nat) (published communicated : Option Nat) : Term :=
  performerTerm fixation published communicated false

/-- Art. 3(4): broadcasting organisations: 50 years after the first transmission. -/
def broadcastTerm (firstTransmission : Nat) : Term := termFrom firstTransmission 50

/-- Art. 3(1) and (2): a performer whose performance is fixed and first released on a phonogram
    in the year of fixation never outlasts the phonogram producer: the producer's 70 years run
    from publication, which prevails over the earlier of publication and communication. -/
theorem performer_le_producer (y : Nat) (pub com : Option Nat) (l₁ l₂ : Nat)
    (h₁ : performerTerm y pub com true = .endsIn l₁) (h₂ : phonogramTerm y pub com = .endsIn l₂) :
    l₁ ≤ l₂ := by
  cases pub <;> cases com <;>
    simp only [performerTerm, phonogramTerm, phonogramTerm.viaCommunication, firstOf, termFrom]
      at h₁ h₂ <;>
    (repeat' split at h₁) <;> (repeat' split at h₂) <;>
    (try simp only [Term.endsIn.injEq] at h₁ h₂) <;> omega

/-- Art. 3(1) and (2): the two terms can differ: a recording broadcast in 1965 and released on
    disc in 1975 (fixed in 1960) protects the performer until 2035 but the producer until 2045. -/
theorem performer_producer_differ :
    performerTerm 1960 (some 1975) (some 1965) true = .endsIn 2035 ∧
      phonogramTerm 1960 (some 1975) (some 1965) = .endsIn 2045 := by decide

/-- Art. 3: an unreleased performance is protected for 50 years in any case. -/
theorem performer_unreleased (p : Nat) (b : Bool) :
    performerTerm p none none b = termFrom p 50 := rfl

/-- Art. 10(5): recordings first published in 1962 fell into the public domain at the end of
    2012 and are not revived; those published in 1963 are extended to the end of 2033. -/
theorem extension_cutoff :
    phonogramTermInForce 1962 (some 1962) none = .endsIn 2012 ∧
      phonogramTermInForce 1963 (some 1963) none = .endsIn 2033 := by decide

/-! ## Use it or lose it, supplementary remuneration, clean slate (Art. 3(2a) to (2e)) -/

/-- The year of first lawful publication, failing that of first lawful communication, which
    starts the 50 years of Art. 3(2a) to (2e). -/
def releaseYear (published communicated : Option Nat) : Option Nat :=
  match published with
  | some p => some p
  | none => communicated

/-- Art. 3(2a), (2b), (2e): the measures apply in years after the 50th year after release. -/
def after50thYear (release year : Nat) : Bool := release + 51 ≤ year

/-- The phonogram producer's exploitation (Art. 3(2a)). -/
structure Exploitation where
  /-- Copies offered for sale in sufficient quantity. -/
  copiesOnSale : Bool
  /-- Made available on demand (from a place and time individually chosen). -/
  onDemand : Bool
  deriving DecidableEq, Repr

/-- Art. 3(2a): both acts of exploitation. -/
def Exploitation.both (e : Exploitation) : Bool := e.copiesOnSale && e.onDemand

/-- Art. 3(2a): the performer may notify an intention to terminate the contract on transfer or
    assignment when, after the 50 years, the producer does not carry out both acts. -/
def mayNotify (release : Nat) (notification : Date) (e : Exploitation) : Bool :=
  after50thYear release notification.year && !e.both

/-- Art. 3(2a): the producer has one year from the notification to carry out both acts. -/
def cureDeadline (notification : Date) : Date := notification.addMonths 12

/-- Art. 3(2a): the performer may terminate on `today` if the notification was valid, the year
    has elapsed and the producer did not carry out both acts within it (`cured` is the date on
    which it first carried out both acts, if ever). -/
def mayTerminate (release : Nat) (notification : Date) (e : Exploitation) (cured : Option Date)
    (today : Date) : Bool :=
  mayNotify release notification e && decide (cureDeadline notification < today) &&
    match cured with
    | some c => decide (cureDeadline notification < c)
    | none => true

/-- Art. 3(2a): if the contract is terminated, the producer's rights in the phonogram expire. -/
def producerTermAfterTermination (t : Term) (terminated : Bool) (terminationYear : Nat) : Term :=
  if terminated then Term.shorter t (.endsIn terminationYear) else t

/-- Art. 3(2a): a producer that carries out both acts within the year defeats the termination. -/
theorem cure_defeats_termination (r : Nat) (n : Date) (e : Exploitation) (c today : Date)
    (h : c ≤ cureDeadline n) : mayTerminate r n e (some c) today = false := by
  simp only [mayTerminate]
  have : ¬ (cureDeadline n < c) := by
    show ¬ ((cureDeadline n).toDays < c.toDays)
    have : c.toDays ≤ (cureDeadline n).toDays := h
    omega
  simp [this]

/-- Art. 3(2a): no termination within the 50 years following release. -/
theorem no_termination_within_50_years (r : Nat) (n : Date) (e : Exploitation) (cured : Option Date)
    (today : Date) (h : n.year ≤ r + 50) : mayTerminate r n e cured today = false := by
  have : after50thYear r n.year = false := by simp [after50thYear]; omega
  simp [mayTerminate, mayNotify, this]

/-- Art. 3(2b), (2c): the annual supplementary remuneration for a year, in cents: 20 % of the
    producer's revenue of the preceding year from reproduction, distribution and making
    available of the phonogram, if the contract gives a non-recurring remuneration and the year
    follows the 50th year after release (rounded down to the cent). -/
def supplementaryRemuneration (release year : Nat) (nonRecurring : Bool)
    (revenuePrecedingYear : Nat) : Nat :=
  if nonRecurring && after50thYear release year then revenuePrecedingYear * 20 / 100 else 0

/-- Art. 3(2c): the fund never exceeds a fifth of the revenue. -/
theorem supplementary_le_fifth (r y : Nat) (b : Bool) (rev : Nat) :
    supplementaryRemuneration r y b rev * 5 ≤ rev := by
  unfold supplementaryRemuneration; split <;> omega

/-- Art. 3(2e): after the 50th year, recurring payments are made without deducting advances or
    contractual deductions. -/
def recurringPayment (release year gross deductions : Nat) : Nat :=
  if after50thYear release year then gross else gross - deductions

/-- Art. 3(2e): the clean slate never reduces a payment. -/
theorem clean_slate_le (r y g d : Nat) : recurringPayment r y g d ≤ g := by
  unfold recurringPayment; split <;> omega

/-- Art. 10a(1): a transfer contract concluded before 1 November 2013 continues to produce
    effects in the extended term, absent clear contractual indications to the contrary. -/
def contractContinues (concluded : Date) (clearContraryIndication : Bool) : Bool :=
  concluded < ⟨2013, 11, 1⟩ && !clearContraryIndication

/-! ## Other subject matter (Arts. 4 to 7, 10) -/

/-- Art. 4: whoever first lawfully publishes or communicates a previously unpublished work after
    copyright expiry gets 25 years from that event. -/
def posthumousTerm (copyright : Term) (firstPublication : Nat) : Option Term :=
  if copyright.protectedIn firstPublication then none else some (termFrom firstPublication 25)

/-- Art. 5: Member States may protect critical and scientific publications of public domain
    works for at most 30 years from first lawful publication. -/
def criticalEditionTermAllowed (years : Nat) : Bool := years ≤ 30

/-- Art. 6: original photographs (the author's own intellectual creation) are protected under
    Art. 1, with no other criteria; other photographs only if a Member State so provides. -/
def photographProtectedUnderArt1 (original : Bool) : Bool := original

/-- Art. 7(1): a work whose country of origin is a third country and whose author is not an EU
    national gets the shorter of the term in the country of origin and the Art. 1 term. Tod's
    (C-28/04): no comparison for works whose country of origin is a Member State. -/
def comparedTerm (euTerm originTerm : Term) (thirdCountryOrigin authorEUNational : Bool) : Term :=
  if thirdCountryOrigin && !authorEUNational then Term.shorter euTerm originTerm else euTerm

/-- Art. 10(1): a longer term already running in a Member State on 1 July 1995 is not
    shortened. -/
def withAcquiredTerm (directiveTerm : Term) (earlierNational : Option Term) : Term :=
  match earlierNational with
  | some t => if t.protectedOn ⟨1995, 7, 1⟩ then Term.longer directiveTerm t else directiveTerm
  | none => directiveTerm

/-- Art. 10(2): the terms apply to works and subject matter protected in at least one Member
    State on 1 July 1995 (Sony Music v Falcon, C-240/07: even if never protected in the Member
    State where protection is claimed), or meeting the criteria of Directive 92/100/EEC. -/
def termsApply (protectedInSomeMemberState1995 meets92_100Criteria : Bool) : Bool :=
  protectedInSomeMemberState1995 || meets92_100Criteria

/-- Art. 7(1): comparison of terms never lengthens protection. -/
theorem comparedTerm_le (eu o : Term) (b c : Bool) (y : Nat)
    (h : (comparedTerm eu o b c).protectedIn y = true) : eu.protectedIn y = true := by
  unfold comparedTerm at h
  split at h
  · cases eu <;> cases o <;> simp_all [Term.shorter, Term.protectedIn] <;> omega
  · exact h

/-- Art. 10(1): an acquired longer term is never shortened. -/
theorem acquired_not_shortened (dt t : Term) (y : Nat) (hrun : t.protectedOn ⟨1995, 7, 1⟩ = true)
    (h : t.protectedIn y = true) : (withAcquiredTerm dt (some t)).protectedIn y = true := by
  simp only [withAcquiredTerm, hrun, ite_true]
  cases dt <;> cases t <;> simp_all [Term.longer, Term.protectedIn] <;> omega

/-! ## Term Directive: moral rights, notification, repeal, entry into force, addressees
(Arts. 9, 11 to 14) -/

/-- Art. 9: the Directive is without prejudice to national rules on moral rights: their duration
    is set by national law, whatever the economic term. -/
def moralRightsTerm (nationalRule : Option Nat) (_economicTerm : Nat) : Option Nat := nationalRule

theorem moralRights_independent (n : Option Nat) (a b : Nat) :
    moralRightsTerm n a = moralRightsTerm n b := rfl

/-- Art. 11(1): a governmental plan to grant new related rights is notified immediately, with its
    basic reasons and the envisaged term; Art. 11(2): national provisions are communicated. -/
def newRelatedRightNotified (reasonsGiven termStated : Bool) : Bool := reasonsGiven && termStated

/-- Art. 12: Directive 93/98/EEC is repealed; references to it are read as references to this
    Directive under the correlation table of Annex II (an input mapping). -/
def readReference (correlation : Nat → Option Nat) (oldArticle : Nat) : Option Nat :=
  correlation oldArticle

/-- Art. 13: published in OJ L 372 of 27 December 2006; in force on the twentieth day following
    publication. -/
def termDirectivePublished : Date := ⟨2006, 12, 27⟩

def termDirectiveInForce : Date := termDirectivePublished.addDays 20

theorem termDirectiveInForce_date : termDirectiveInForce = ⟨2007, 1, 16⟩ := by decide

/-- Art. 14: addressed to the Member States. -/
def termDirectiveAddressees : List String := ["Member States"]

/-! # Part II: Rental and Lending Directive 2006/115/EC -/

/-- Art. 2(1)(a), (b): making available for use. -/
inductive MakingAvailable where
  | rental
  | lending
  | outside
  deriving DecidableEq, Repr

/-- Art. 2(1)(a), (b): rental is for a limited period and for direct or indirect economic or
    commercial advantage; lending is for a limited period, without such advantage, through
    establishments accessible to the public. -/
def classify (limitedPeriod economicAdvantage publicEstablishment : Bool) : MakingAvailable :=
  if !limitedPeriod then .outside
  else if economicAdvantage then .rental
  else if publicEstablishment then .lending
  else .outside

/-- Holders of rights under the Directive. -/
inductive Holder where
  | author
  | performer
  | phonogramProducer
  | filmProducer
  | broadcaster
  | cableDistributor
  deriving DecidableEq, Repr

/-- Subject matter whose rental or lending is at issue. -/
inductive Subject where
  | work
  | building
  | appliedArt
  | fixationOfPerformance
  | phonogram
  | film
  | computerProgram
  deriving DecidableEq, Repr

/-- Art. 3(1), (2) and Art. 4: the exclusive rental and lending right. Buildings and works of
    applied art are excluded; computer programs are governed by Art. 4(1)(c) of 2009/24 for
    rental (Art. 4), while lending of programs stays under Art. 1 and Art. 6(2). Broadcasters
    have no rental right. -/
def hasRentalLendingRight (h : Holder) (s : Subject) (m : MakingAvailable) : Bool :=
  match h, s with
  | _, .building | _, .appliedArt => false
  | .author, .computerProgram => m == .lending
  | .author, .work | .author, .film | .author, .phonogram => true
  | .performer, .fixationOfPerformance | .performer, .phonogram | .performer, .film => true
  | .phonogramProducer, .phonogram => true
  | .filmProducer, .film => true
  | _, _ => false

/-- Art. 3(4): a performer who concludes a film production contract is presumed to have
    transferred his rental right, subject to contrary clauses and to Art. 5. -/
def presumedTransferred (filmContract contraryClause : Bool) : Bool :=
  filmContract && !contraryClause

/-- Art. 5(1), (2): an author or performer who transferred the rental right in a phonogram or a
    film to its producer keeps an equitable remuneration for the rental; any waiver is void.
    Art. 11(7): for contracts concluded before 1 July 1994, only if requested before
    1 January 1997. -/
def equitableRemunerationForRental (h : Holder) (s : Subject) (transferredToProducer : Bool)
    (contract : Date) (request : Option Date) (_waived : Bool) : Bool :=
  (h == .author || h == .performer) && (s == .phonogram || s == .film) && transferredToProducer &&
    (!(contract < ⟨1994, 7, 1⟩) ||
      match request with
      | some r => r < ⟨1997, 1, 1⟩
      | none => false)

/-- Art. 5(2): the remuneration cannot be waived. -/
theorem remuneration_unwaivable (h : Holder) (s : Subject) (t : Bool) (c : Date)
    (r : Option Date) :
    equitableRemunerationForRental h s t c r true = equitableRemunerationForRental h s t c r false :=
  rfl

/-- A national public lending regime (Art. 6). -/
structure LendingRegime where
  exclusiveRight : Bool
  /-- At least authors obtain a remuneration (Art. 6(1), (2)). -/
  authorsRemunerated : Bool
  /-- Exemptions under Art. 6(3) cover only certain categories (Commission v Spain, C-36/05). -/
  exemptionsLimited : Bool
  /-- The remuneration takes account of the extent of lending (VEWA, C-271/10). -/
  reflectsBorrowers : Bool
  deriving DecidableEq, Repr

/-- Art. 6: an exclusive public lending right, or a derogation with remuneration at least for
    authors, limited exemptions and an amount reflecting the lending. -/
def LendingRegime.compliant (r : LendingRegime) : Bool :=
  r.exclusiveRight || (r.authorsRemunerated && r.exemptionsLimited && r.reflectsBorrowers)

/-- VOB (C-174/15): e-lending on the one-copy-one-user model, for a limited period, by a public
    library, from a lawful source, may be treated as lending under Art. 6(1). -/
def eLendingIsLending (oneCopyOneUser limitedPeriod publicLibrary lawfulSource : Bool) : Bool :=
  oneCopyOneUser && limitedPeriod && publicLibrary && lawfulSource

/-- Acts under Chapter II. -/
inductive RelatedAct where
  | fixation
  /-- Broadcasting by wireless means or communication to the public of a live performance. -/
  | liveBroadcastOrCommunication
  | rebroadcast
  /-- Communication of a broadcast in places accessible against an entrance fee. -/
  | communicationAgainstEntranceFee
  | distribution
  deriving DecidableEq, Repr

/-- Arts. 7 to 9: exclusive rights of performers, phonogram and film producers, broadcasters.
    Art. 7(3): a cable distributor that merely retransmits has no fixation right (it is not a
    broadcaster here). Art. 8(1): no right for performances already broadcast or made from a
    fixation. -/
def hasExclusiveRight (h : Holder) (a : RelatedAct) (alreadyBroadcastOrFixed : Bool) : Bool :=
  match h, a with
  | .performer, .fixation => true
  | .performer, .liveBroadcastOrCommunication => !alreadyBroadcastOrFixed
  | .broadcaster, .fixation | .broadcaster, .rebroadcast => true
  | .broadcaster, .communicationAgainstEntranceFee => true
  | .performer, .distribution | .phonogramProducer, .distribution => true
  | .filmProducer, .distribution | .broadcaster, .distribution => true
  | _, _ => false

/-- Art. 9(2): the distribution right is exhausted only by a first sale in the Union by the
    rightholder or with his consent. -/
def distributionExhausted (firstSaleInUnion withConsent : Bool) : Bool :=
  firstSaleInUnion && withConsent

/-- A secondary use of a recording (Art. 8(2)). -/
structure SecondaryUse where
  /-- A phonogram published for commercial purposes, or a reproduction of it. -/
  commercialPhonogram : Bool
  /-- The recording is an audiovisual fixation (Atresmedia, C-147/19: not a phonogram). -/
  audiovisualFixation : Bool := false
  /-- Broadcasting by wireless means, or a communication to the public (SCF, C-135/10: a
      dentist's background music is not). -/
  broadcastOrCommunication : Bool
  deriving DecidableEq, Repr

/-- Art. 8(2): a single equitable remuneration is due from the user. -/
def singleRemunerationDue (u : SecondaryUse) : Bool :=
  u.commercialPhonogram && !u.audiovisualFixation && u.broadcastOrCommunication

/-- Art. 8(2): sharing of the single remuneration between performers and producers, in the
    proportion agreed or set by the Member State (performers' share in percent, at most 100). -/
def shareRemuneration (amount performersPercent : Nat) : Nat × Nat :=
  let p := amount * min performersPercent 100 / 100
  (p, amount - p)

/-- Art. 8(2): the shares add up to the single remuneration. -/
theorem share_sums (a q : Nat) :
    (shareRemuneration a q).1 + (shareRemuneration a q).2 = a := by
  simp only [shareRemuneration]
  have : a * min q 100 / 100 ≤ a := by
    have h1 : a * min q 100 ≤ a * 100 := Nat.mul_le_mul_left _ (Nat.min_le_right _ _)
    have h2 := Nat.div_le_div_right (c := 100) h1
    simpa using h2
  omega

/-- Art. 8(2): no remuneration for audiovisual recordings (Atresmedia, C-147/19). -/
theorem no_remuneration_audiovisual (u : SecondaryUse) (h : u.audiovisualFixation = true) :
    singleRemunerationDue u = false := by
  simp [singleRemunerationDue, h]

/-- Limitations of Art. 10(1). -/
inductive Limitation where
  | privateUse
  | shortExcerptsCurrentEvents
  | ephemeralFixation
  | teachingOrResearch
  /-- Art. 10(2): the same kinds as for copyright in literary and artistic works. -/
  | sameAsCopyright
  deriving DecidableEq, Repr

/-- Art. 10(3): a limitation is permitted only in special cases passing the three-step test;
    compulsory licences only as far as compatible with the Rome Convention. -/
def limitationPermitted (_l : Limitation) (threeStepTest compulsoryLicence romeCompatible : Bool) :
    Bool :=
  threeStepTest && (!compulsoryLicence || romeCompatible)

/-- Art. 11(1): the Directive applies to subject matter still protected on 1 July 1994 or
    meeting its criteria then. -/
def rentalDirectiveApplies (protected1994 meetsCriteria : Bool) : Bool :=
  protected1994 || meetsCriteria

/-! # Part III: Resale Right Directive 2001/84/EC -/

/-- `n` euros in cents. -/
def euro (n : Nat) : Nat := n * 100

/-- The portion of a price `p` lying above `lo` and up to `hi`. -/
def band (p lo hi : Nat) : Nat := min p hi - lo

/-- The national choices left by the Directive. -/
structure ResaleLaw where
  /-- Art. 3: minimum sale price, at most EUR 3 000. -/
  threshold : Nat := euro 3000
  /-- Art. 4(2): option of 5 % for the first band. -/
  fivePercentFirstBand : Bool := false
  /-- Art. 4(3): rate, in basis points, for the portion up to EUR 3 000 when the threshold is
      lower than EUR 3 000; at least 4 %. -/
  lowBandBp : Nat := 400
  /-- Art. 1(3): option to exempt resales within three years of direct acquisition from the
      author at no more than EUR 10 000. -/
  galleryExemption : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 3(2) and 4(3): the national choices are within the limits. -/
def ResaleLaw.valid (l : ResaleLaw) : Bool :=
  l.threshold ≤ euro 3000 && (l.threshold == euro 3000 || 400 ≤ l.lowBandBp)

/-- Art. 4(1)(a), (2): rate of the first band in basis points. -/
def ResaleLaw.firstBandBp (l : ResaleLaw) : Nat := if l.fivePercentFirstBand then 500 else 400

/-- Art. 4(1): the royalty before rounding and capping, in cents times 10 000 (basis points):
    4 % (or 5 %) up to EUR 50 000, 3 % to EUR 200 000, 1 % to EUR 350 000, 0.5 % to
    EUR 500 000, 0.25 % above. Art. 4(3): if the threshold is below EUR 3 000, the portion up to
    EUR 3 000 bears the national low-band rate. -/
def royaltyBasis (l : ResaleLaw) (p : Nat) : Nat :=
  (if l.threshold < euro 3000 then
      band p 0 (euro 3000) * l.lowBandBp + band p (euro 3000) (euro 50000) * l.firstBandBp
    else band p 0 (euro 50000) * l.firstBandBp) +
    band p (euro 50000) (euro 200000) * 300 + band p (euro 200000) (euro 350000) * 100 +
    band p (euro 350000) (euro 500000) * 50 + (p - euro 500000) * 25

/-- Art. 4(1) last subparagraph: the total royalty may not exceed EUR 12 500. -/
def royaltyCap : Nat := euro 12500

/-- Art. 4: the royalty on a net sale price, rounded down to the cent and capped. -/
def royalty (l : ResaleLaw) (p : Nat) : Nat := min (royaltyBasis l p / 10000) royaltyCap

theorem band_mono {a b : Nat} (lo hi : Nat) (h : a ≤ b) : band a lo hi ≤ band b lo hi := by
  unfold band; omega

/-- Art. 4: the royalty never exceeds EUR 12 500. -/
theorem royalty_le_cap (l : ResaleLaw) (p : Nat) : royalty l p ≤ royaltyCap :=
  Nat.min_le_right _ _

/-- Art. 4: a higher price never gives a lower royalty. -/
theorem royalty_mono (l : ResaleLaw) {p q : Nat} (h : p ≤ q) : royalty l p ≤ royalty l q := by
  have hb : royaltyBasis l p ≤ royaltyBasis l q := by
    unfold royaltyBasis
    have m := fun lo hi => band_mono lo hi h
    have e : p - euro 500000 ≤ q - euro 500000 := by omega
    split
    · exact Nat.add_le_add (Nat.add_le_add (Nat.add_le_add (Nat.add_le_add
        (Nat.add_le_add (Nat.mul_le_mul_right _ (m _ _)) (Nat.mul_le_mul_right _ (m _ _)))
        (Nat.mul_le_mul_right _ (m _ _))) (Nat.mul_le_mul_right _ (m _ _)))
        (Nat.mul_le_mul_right _ (m _ _))) (Nat.mul_le_mul_right _ e)
    · exact Nat.add_le_add (Nat.add_le_add (Nat.add_le_add (Nat.add_le_add
        (Nat.mul_le_mul_right _ (m _ _)) (Nat.mul_le_mul_right _ (m _ _)))
        (Nat.mul_le_mul_right _ (m _ _))) (Nat.mul_le_mul_right _ (m _ _)))
        (Nat.mul_le_mul_right _ e)
  unfold royalty royaltyCap euro
  have := Nat.div_le_div_right (c := 10000) hb
  omega

/-- The standard scheme: threshold EUR 3 000, 4 % first band. -/
def standardLaw : ResaleLaw := {}

/-- Art. 4: under the standard scheme the cap is reached exactly at a price of EUR 2 000 000
    (EUR 8 750 on the first EUR 500 000, then 0.25 % of EUR 1 500 000 = EUR 3 750). -/
theorem cap_reached_at_two_million (p : Nat) (h : euro 2000000 ≤ p) :
    royalty standardLaw p = royaltyCap := by
  simp only [euro] at h
  simp [royalty, royaltyBasis, standardLaw, ResaleLaw.firstBandBp, band, euro, royaltyCap]
  omega

/-- Art. 4: just below EUR 2 000 000 the cap does not bind. -/
theorem cap_not_reached_below : royalty standardLaw (euro 2000000 - 1) < royaltyCap := by decide

/-- Art. 4: the scheme is degressive: under the standard scheme the royalty is at most 4 % of
    the price. -/
theorem royalty_le_four_percent (p : Nat) : royalty standardLaw p * 25 ≤ p := by
  simp [royalty, royaltyBasis, standardLaw, ResaleLaw.firstBandBp, band, euro, royaltyCap]
  omega

/-- A resale (Art. 1). -/
structure Resale where
  /-- Art. 5: net of tax. -/
  priceNet : Nat
  date : Date
  /-- The first transfer of the work by the author is not a resale (Art. 1(1)). -/
  firstTransferByAuthor : Bool := false
  /-- Art. 1(2): an art market professional is involved as seller, buyer or intermediary. -/
  professionalInvolved : Bool
  /-- Art. 2: an original work of graphic or plastic art, or a limited authorised copy. -/
  originalWorkOfArt : Bool := true
  /-- Art. 1(3): date on which the seller acquired the work directly from the author. -/
  acquiredFromAuthor : Option Date := none
  /-- Author's death year (`none` if alive), for Art. 8(1). -/
  authorDeath : Option Nat := none
  /-- Art. 7: the author is an EU national, or the author's country grants reciprocity, or the
      Member State assimilates habitual residents (Art. 7(3)). -/
  authorEligible : Bool := true
  deriving DecidableEq, Repr

/-- Art. 1(3): the optional gallery exemption: resale less than three years after direct
    acquisition from the author, at no more than EUR 10 000. -/
def galleryExempt (l : ResaleLaw) (r : Resale) : Bool :=
  l.galleryExemption &&
    match r.acquiredFromAuthor with
    | some a => decide (r.date < a.addMonths 36) && r.priceNet ≤ euro 10000
    | none => false

/-- Art. 8(1): the resale right lasts as long as copyright under Art. 1 of the Term Directive. -/
def resaleRightProtected (r : Resale) : Bool := (lifeTerm [r.authorDeath]).protectedOn r.date

/-- Arts. 1 to 3, 7, 8: the royalty is due. -/
def royaltyApplies (l : ResaleLaw) (r : Resale) : Bool :=
  !r.firstTransferByAuthor && r.professionalInvolved && r.originalWorkOfArt && r.authorEligible &&
    resaleRightProtected r && l.threshold ≤ r.priceNet && !galleryExempt l r

/-- Art. 4: the royalty due on a resale. -/
def royaltyDue (l : ResaleLaw) (r : Resale) : Nat :=
  if royaltyApplies l r then royalty l r.priceNet else 0

/-- Art. 3: no royalty below the national threshold. -/
theorem no_royalty_below_threshold (l : ResaleLaw) (r : Resale) (h : r.priceNet < l.threshold) :
    royaltyDue l r = 0 := by
  have : ¬ (l.threshold ≤ r.priceNet) := by omega
  simp [royaltyDue, royaltyApplies, this]

/-- Art. 1(1), (2): private sales without any art market professional bear no royalty. -/
theorem no_royalty_private_sale (l : ResaleLaw) (r : Resale) (h : r.professionalInvolved = false) :
    royaltyDue l r = 0 := by
  simp [royaltyDue, royaltyApplies, h]

/-- Art. 1(4): who pays. The seller, unless the Member State makes another professional liable
    alone or jointly (Christie's France, C-41/14: the seller and the buyer may still agree who
    bears the cost). -/
inductive Payer where
  | seller
  | otherProfessionalAlone
  | sellerJointly
  deriving DecidableEq, Repr

/-- Art. 6(1): entitled persons: the author, after death those entitled under him; Dali
    (C-518/08): national succession law determines them. Art. 8(2), (3): Member States that did
    not apply the right on 13 October 2001 could exclude heirs until 1 January 2010, extended to
    1 January 2012 at most. -/
def heirsEntitled (derogationState extended : Bool) (d : Date) : Bool :=
  !derogationState || !(d < (if extended then ⟨2012, 1, 1⟩ else ⟨2010, 1, 1⟩))

/-- Art. 8(2), (3) are spent: from 1 January 2012 heirs are entitled everywhere. -/
theorem heirs_entitled_since_2012 (b e : Bool) (d : Date) (h : (⟨2012, 1, 1⟩ : Date) ≤ d) :
    heirsEntitled b e d = true := by
  have h' : (Date.mk 2012 1 1).toDays ≤ d.toDays := h
  have h2 : (Date.mk 2010 1 1).toDays ≤ (Date.mk 2012 1 1).toDays := by decide
  have n1 : ¬ (d < ⟨2012, 1, 1⟩) := fun hl => by
    have : d.toDays < (Date.mk 2012 1 1).toDays := hl
    omega
  have n2 : ¬ (d < ⟨2010, 1, 1⟩) := fun hl => by
    have : d.toDays < (Date.mk 2010 1 1).toDays := hl
    omega
  cases b <;> cases e <;> simp [heirsEntitled, n1, n2]

/-- Art. 9: the right to obtain information lasts three years after the resale. -/
def informationUntil (resale : Date) : Date := resale.addMonths 36

/-- Art. 10: the Directive applies to works still protected on 1 January 2006. -/
def resaleDirectiveApplies (r : Resale) : Bool := (lifeTerm [r.authorDeath]).protectedIn 2006

/-! ## Resale right: original works, reciprocity, review and implementation (Arts. 2, 7, 11, 12) -/

/-- Art. 2(1): the categories of graphic or plastic art listed. -/
inductive ArtForm where
  | picture | collage | painting | drawing | engraving | print | lithograph | sculpture
  | tapestry | ceramic | glassware | photograph | other
  deriving DecidableEq, Repr

/-- Art. 2(1), (2): an original work is a work of graphic or plastic art made by the artist, or a
    copy made in limited numbers by the artist or under his authority (normally numbered, signed
    or otherwise authorised). The list in Art. 2(1) is illustrative ("such as"): `other` counts
    when it is graphic or plastic art. -/
def isOriginalWork (form : ArtForm) (graphicOrPlastic byArtist limitedAuthorisedCopy : Bool) :
    Bool :=
  (form != .other || graphicOrPlastic) && (byArtist || limitedAuthorisedCopy)

/-- Art. 2(2): an unlimited reproduction is not an original work. -/
theorem unlimited_copy_not_original (f : ArtForm) (g : Bool) :
    isOriginalWork f g false false = false := by
  simp [isOriginalWork]

/-- Art. 7(1): a third-country author (or successor) enjoys the right only if the author's
    country grants reciprocity; Art. 7(3): a Member State may assimilate habitual residents to its
    nationals. -/
def resaleEntitled (euNational reciprocity habitualResident assimilates : Bool) : Bool :=
  euNational || reciprocity || (habitualResident && assimilates)

theorem no_reciprocity_no_right : resaleEntitled false false true false = false := rfl

/-- Art. 7(2): the Commission's indicative list of reciprocating countries, kept up to date. -/
def reciprocityIndicative : Bool := true

/-- Art. 11(1): reports by 1 January 2009 and every four years thereafter. -/
def resaleReportYear (n : Nat) : Nat := 2009 + 4 * n

theorem resale_reports : resaleReportYear 1 = 2013 ∧ resaleReportYear 4 = 2025 := by decide

/-- Art. 11(2), (3): the Contact Committee, chaired by the Commission, meets on the Chairman's
    initiative or at a Member State's request. -/
def contactCommitteeMeets (chairInitiative memberStateRequest : Bool) : Bool :=
  chairInitiative || memberStateRequest

/-- Art. 12(1): transposition before 1 January 2006, with a reference to the Directive;
    Art. 12(2): national provisions communicated. -/
def resaleTranspositionInOrder (inForce : Date) (reference communicated : Bool) : Bool :=
  decide (inForce < ⟨2006, 1, 1⟩) && reference && communicated

/-! # Part IV: Computer Programs Directive 2009/24/EC -/

/-- Elements of software (Art. 1(1), (2); SAS Institute C-406/10; BSA C-393/09). -/
inductive Element where
  | sourceOrObjectCode
  | preparatoryDesign
  | functionality
  | programmingLanguage
  | dataFileFormat
  | graphicalUserInterface
  | ideasAndPrinciples
  deriving DecidableEq, Repr

/-- Art. 1(1) to (3): the expression in any form of an original program (own intellectual
    creation), including preparatory design material, is protected as a literary work; ideas
    and principles, functionality, programming languages and data file formats are not (SAS);
    a graphical user interface is not a computer program (BSA, though it may be a work under
    Directive 2001/29). -/
def protectedAsProgram (e : Element) (original : Bool) : Bool :=
  match e with
  | .sourceOrObjectCode | .preparatoryDesign => original
  | _ => false

/-- Art. 2(3): a program created by an employee in the execution of his duties or on the
    employer's instructions: the employer exclusively exercises the economic rights, unless the
    contract provides otherwise. -/
def employerHoldsEconomicRights (byEmployeeInDuties contractOtherwise : Bool) : Bool :=
  byEmployeeInDuties && !contractOtherwise

/-- Art. 4(1): restricted acts. -/
inductive SoftAct where
  | reproduction
  | alteration
  | distribution
  | rental
  deriving DecidableEq, Repr

/-- Purposes relevant to Arts. 5 and 6. -/
inductive Purpose where
  | intendedUse
  | errorCorrection
  | backup
  | observeStudyTest
  | interoperability
  | other
  deriving DecidableEq, Repr

/-- A use of a program without the rightholder's specific authorisation. -/
structure SoftwareUse where
  act : SoftAct
  purpose : Purpose
  authorised : Bool := false
  /-- Lawful acquirer (Art. 5(1)). -/
  lawfulAcquirer : Bool := false
  /-- Person having a right to use the program or a copy (Arts. 5(2), (3), 6(1)(a)). -/
  rightToUse : Bool := false
  /-- Necessary (Art. 5(1), (2)) or indispensable (Art. 6(1)) for the purpose. -/
  necessary : Bool := false
  /-- Specific contractual provisions excluding the act (Art. 5(1)). -/
  contractExcludes : Bool := false
  /-- Art. 5(3): while loading, displaying, running, transmitting or storing as entitled. -/
  duringEntitledActs : Bool := false
  /-- Art. 6(1)(b): the interface information was readily available. -/
  infoReadilyAvailable : Bool := false
  /-- Art. 6(1)(c): confined to the parts necessary for interoperability. -/
  confinedToNecessaryParts : Bool := false
  /-- Art. 6(1): for an independently created program. -/
  independentProgram : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 5 and 6, with Art. 8 second paragraph (contract terms contrary to Art. 5(2), (3) and
    Art. 6 are void, so `contractExcludes` only matters under Art. 5(1)). Only reproduction and
    alteration (Art. 4(1)(a), (b)) can be exempted. Top System (C-13/20): decompilation to
    correct errors is covered by Art. 5(1). -/
def exceptionApplies (u : SoftwareUse) : Bool :=
  (u.act == .reproduction || u.act == .alteration) &&
    match u.purpose with
    | .intendedUse | .errorCorrection => u.lawfulAcquirer && u.necessary && !u.contractExcludes
    | .backup => u.act == .reproduction && u.rightToUse && u.necessary
    | .observeStudyTest => u.rightToUse && u.duringEntitledActs
    | .interoperability =>
      u.rightToUse && u.necessary && !u.infoReadilyAvailable && u.confinedToNecessaryParts &&
        u.independentProgram
    | .other => false

/-- Art. 4(1): an act is lawful if authorised or exempted. -/
def softwareUseLawful (u : SoftwareUse) : Bool := u.authorised || exceptionApplies u

/-- Arts. 5(2), 8: a back-up copy cannot be prevented by contract. -/
theorem backup_survives_contract (u : SoftwareUse) (h : u.purpose = .backup) :
    exceptionApplies { u with contractExcludes := true } = exceptionApplies u := by
  simp [exceptionApplies, h]

/-- Art. 5(1): specific contractual provisions can exclude use for the intended purpose. -/
theorem contract_excludes_intended_use (u : SoftwareUse) (h : u.purpose = .intendedUse)
    (hc : u.contractExcludes = true) : exceptionApplies u = false := by
  simp [exceptionApplies, h, hc]

/-- Arts. 5, 6: the exceptions never cover distribution or rental. -/
theorem no_exception_for_distribution (u : SoftwareUse)
    (h : u.act = .distribution ∨ u.act = .rental) : exceptionApplies u = false := by
  rcases h with h | h <;> simp [exceptionApplies, h]

/-- Art. 6(1)(b): no decompilation when the interface information is readily available. -/
theorem no_decompilation_if_available (u : SoftwareUse) (h : u.purpose = .interoperability)
    (hi : u.infoReadilyAvailable = true) : exceptionApplies u = false := by
  simp [exceptionApplies, h, hi]

/-- Art. 6(2): information obtained by decompilation may be used only for the interoperability
    of the independently created program, given to others only when necessary for it, and never
    used for a substantially similar program or another infringing act. -/
def decompiledInfoUseAllowed (forInteroperability givenToOthers necessaryForInteroperability
    substantiallySimilar : Bool) : Bool :=
  forInteroperability && (!givenToOthers || necessaryForInteroperability) && !substantiallySimilar

/-- A copy of a program offered for resale (Art. 4(2)). -/
structure SoftwareCopy where
  /-- First sold in the Union by or with consent of the rightholder; UsedSoft (C-128/11): a
      download with a licence for an unlimited period against a fee is a sale. -/
  firstSoldInUnionWithConsent : Bool
  /-- Ranks (C-166/15): a back-up copy cannot be resold without consent. -/
  isBackupCopy : Bool := false
  /-- UsedSoft: the reseller made his own copy unusable. -/
  sellerCopyUnusable : Bool := true
  deriving DecidableEq, Repr

/-- Art. 4(2): the distribution right in the copy is exhausted (rental stays controlled). -/
def resaleWithoutConsent (c : SoftwareCopy) : Bool :=
  c.firstSoldInUnionWithConsent && !c.isBackupCopy && c.sellerCopyUnusable

/-- Art. 4(2), Ranks: a back-up copy is never freely resold. -/
theorem backup_not_resold (c : SoftwareCopy) (h : c.isBackupCopy = true) :
    resaleWithoutConsent c = false := by
  simp [resaleWithoutConsent, h]

/-- Art. 4(2): exhaustion never covers rental: rental always needs authorisation. -/
def rentalNeedsAuthorisation (_c : SoftwareCopy) : Bool := true

/-- Art. 1(4): the Directive applies to programs created before 1 January 1993, without
    prejudice to acts concluded and rights acquired before that date. -/
def actUnaffected (actDate : Date) : Bool := actDate < ⟨1993, 1, 1⟩

/-- Term of a computer program: as a literary work, Art. 1 of the Term Directive; a program of
    a legal person designated rightholder (Art. 2(1)) runs under Art. 1(4) of 2006/116. -/
def programTerm (a : Availability) (author : Authorship) : Term := authorTerm a author

/-! ### Art. 13 of 32001L0084: entry into force -/

/-- Art. 13 of 32001L0084: publication in the Official Journal on 13 October 2001. -/
def art13Publication : EuLaw.Time.Date := ⟨2001, 10, 13⟩

/-- Art. 13 of 32001L0084: entry into force on the day of its publication, that is 13 October 2001. -/
def art13EntryIntoForce : EuLaw.Time.Date := ⟨2001, 10, 13⟩

/-- Art. 14 of 32001L0084: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art14Addressees : List String := ["Member States"]

end EuLaw.Copyright.TermAndRights
