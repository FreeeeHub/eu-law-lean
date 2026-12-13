import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Migration.VisaCode
import EuLawLean.Institutions.Comitology

/-!
# Regulation (EC) No 1683/95: uniform format for visas

Council Regulation (EC) No 1683/95 of 29 May 1995 laying down a uniform format for visas
(OJ L 164, 14.7.1995, p. 1), ELI http://data.europa.eu/eli/reg/1995/1683/oj, CELEX 31995R1683.

## Version used

Consolidated text 01995R1683-20231227, which includes Council Regulation (EC) No 334/2002 (M1,
Art. 6 committee, photograph of Art. 8), Council Regulation (EC) No 1791/2006 (M2), Council
Regulation (EC) No 856/2008 (M3), Council Regulation (EU) No 517/2013 (M4), Regulation (EU)
No 610/2013 (M5, Art. 5 defining "visa" by reference to Art. 2(2)(a) of the Visa Code),
Regulation (EU) 2017/1370 (M6, Art. 7 second and third paragraphs, new Annex) and the part of
Regulation (EU) 2023/2685 (M7) that already applies.

Regulation (EU) 2017/1370 (OJ L 198, 28.7.2017, p. 24) was read on CELLAR in this run: its
Art. 2 lets stickers following the previous Annex be used for visas issued during six months
after the date of application of the new Annex; its Art. 3 makes Member States apply it at the
latest 15 months after the adoption of the further technical specifications of (then) Art. 2.
Those two transitional rules are not in the consolidated text and are modelled here.

Regulation (EU) 2023/2685 (OJ L, 2023/2685, 7.12.2023) was read on CELLAR in this run. Its
Art. 3 makes it apply from the date set by a Commission decision under its Art. 2(1), except
Art. 1, point 2 (the new Art. 2 of Regulation 1683/95, implementing acts for digital visas),
which applies from 27 December 2023. The consolidated text therefore still shows the sticker
Art. 1, Art. 3(2), Art. 4(2) and the 2017 Annex. From the Commission's date (parameter
`digitalStart : Option Date`; whether the decision had been adopted by 11 December 2026 was not
checked in this run) Art. 1 is replaced (digital visa: 2D barcode signed by the Country Signing
Certificate Authority, facial image, printable, data fields of the new Annex), Art. 3 is deleted,
Art. 4(2) is deleted and the Annex is replaced by a list of 26 data fields. Both versions are
modelled (`Regime`). The Commission decision must wait for the conditions of Art. 2(1)(a) to
(c) of Regulation 2023/2685, and the Commission reports yearly from 1 December 2026 until it is
adopted (Art. 2(3)). CELLAR records no later amending act. Pending proposals were not checked
against their text; none is modelled. No judgment is linked to the act by CELLAR; no case law
is cited.

## Checked figures and rules

* Art. 1 (consolidated): visas issued in conformity with Art. 5 are produced as a uniform
  format (sticker) conforming to the Annex. Art. 1 as replaced by Regulation 2023/2685:
  (1) uniform digital format with the Annex data fields; (2) issued as a 2D barcode
  cryptographically signed by the Country Signing Certificate Authority of the issuing State,
  containing the facial image, printable; (3) national entries in the "comments" section under
  Art. 10(1), point (n), of the VIS Regulation 767/2008.
* Art. 2 (as replaced by Regulation 2023/2685, applying from 27 December 2023): implementing
  acts on (a)(i) encoding of the data, (a)(ii) the facial image, (b) the printable version;
  the Commission may declare them secret, then available only to persons duly authorised by a
  Member State or the Commission; examination procedure (Art. 6(2) with Art. 13(1)(c) of
  Regulation 182/2011).
* Art. 3: paragraph 1 is deleted in the consolidated text; Art. 3(2): each Member State
  designates one printing body, notifies it to the Commission and the other Member States; one
  body may serve two or more Member States; the designation may be changed, with notice.
  Deleted as a whole from the digital date.
* Art. 4(1): the holder may verify the personal particulars and, where appropriate, ask for
  corrections or deletions. Art. 4(2): no machine-readable information unless it also appears
  in the boxes of points 6 to 12 of the Annex or in the travel document. Art. 4(2) is deleted
  from the digital date.
* Art. 5: "visa" means a visa as defined in Art. 2(2)(a) of the Visa Code 810/2009.
* Art. 6: committee; Arts. 5 and 7 of Decision 1999/468; the period of its Art. 5(6) is two
  months.
* Art. 7: when the uniform format is used for other purposes, measures must prevent confusion
  with the Art. 5 visa; on request of Ireland or the United Kingdom, the Commission enters into
  arrangements to exchange the Art. 2 technical information for national visas; costs to which
  they do not contribute under Art. 5 of Protocol No 21 are borne by the requesting State.
* Art. 8: entry into force on the twentieth day after publication (3 August 1995); Art. 1
  applicable six months after the adoption of the Art. 2 measures; the photograph of "point 2a
  of the Annex" integrated at the latest five years after the adoption of the technical
  measures.
* Annex (as replaced by Regulation 2017/1370): security features 1 to 8 (colour portrait,
  Kinegram showing "EU", "EUE" and guilloche lines, ICAO Doc 9303 code or "BNL" for Belgium,
  Luxembourg and the Netherlands in optically variable colouring, "VISA" and the State's name in
  English, French and another official language with its ICAO code, the nine-digit national
  number in black horizontally (box 5) and in red vertically with a different font (box 6),
  latent images of "EU" and of the box 3 code); sections 9 to 16 (captions in English and
  French, optional translation into another official language: "valid for", "from" and
  "until", "duration of stay" and "days", "type of visa", "Passport No", "number of entries",
  "issued in" and "on", "Surname, Name", "remarks", machine-readable zone with "European Union"
  printed in all official languages, space reserved for a possible common 2D barcode). The
  "number of the visa sticker" is the ICAO code followed by the national number.
* Annex (as replaced by Regulation 2023/2685): data fields (1) to (26); fields (15), (21) and
  (22) "if applicable", (23) national entries, (24) and (25) "in addition" for a visa confirmed
  in a new travel document or extended; (26) the facial image.

## Assumptions

* Art. 5: whether an authorisation is a visa within Art. 2(2)(a) of the Visa Code is an input;
  that provision was not read in this run.
* Art. 4(2) refers to "points 6 to 12 of the Annex". In the Annex as replaced by Regulation
  2017/1370, boxes 6 to 8 are pre-printed security features and the surname and remarks are in
  boxes 13 and 14, so the reference looks stale. The literal reading (boxes 6 to 12) is the
  default; a second reading (the sections to be completed with a caption, boxes 9 to 14) is
  offered as `Art4Reading.sectionsToComplete`, and the two are shown to differ.
* Art. 8, third paragraph, refers to "point 2a of the Annex", which no longer exists; the
  photograph is read as the integrated colour portrait of box 1. The dates of adoption of the
  Art. 2 measures (Art. 8) and of the further technical specifications (Regulation 2017/1370,
  Art. 3) are parameters.
* Annex box 4(b): "in English, French and another official language" means that English and
  French and at least one other official language are present. Captions: "may add a
  translation in another official language" means at most one language besides English and
  French.
* Regulation 2017/1370, Art. 2: the old stickers may be used for visas issued before the end
  of the six months following the date of application (the end date excluded).
* Regulation 2023/2685, Art. 2(3): a yearly report is due on 1 December of each year from 2026
  unless the decision was adopted before that day.
* Annex of Regulation 2023/2685: an "if applicable" or "in addition" field is present exactly
  when its condition holds; field (23) is present exactly when the issuing State adds national
  entries (Art. 1(3), "may add").
* Qualitative duties (Art. 4(1) "where appropriate", Art. 7 anti-confusion measures, Art. 2(1)
  conditions of Regulation 2023/2685) are Boolean inputs.

Not modelled: the content of the technical specifications and implementing acts, the image of
the sticker in the Annex. Art. 6 is read through Art. 13(1)(c) of Regulation 182/2011
(`art6Outcome`). Regulation 333/2002 (separate sheet) is not referred to by this Regulation and is not
modelled.
-/

namespace EuLaw.Citizenship.VisaFormat

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce Language officialLanguages)

/-! ## Dates (Art. 8; Regulation 2017/1370, Arts. 2 and 3; Regulation 2023/2685, Art. 3) -/

/-- Art. 8, first paragraph: date of publication (OJ L 164, 14.7.1995). -/
def published : Date := ⟨1995, 7, 14⟩

/-- Art. 8, first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 8, first paragraph: the Regulation entered into force on 3 August 1995. -/
theorem inForce_eq : inForce = ⟨1995, 8, 3⟩ := by decide

/-- Regulation (EU) 2017/1370, Art. 3: date of publication (OJ L 198, 28.7.2017). -/
def reg2017Published : Date := ⟨2017, 7, 28⟩

/-- Regulation (EU) 2017/1370, Art. 3, first paragraph: entry into force on the twentieth day
    following publication. -/
def reg2017InForce : Date := entryIntoForce reg2017Published (some .twentiethDay)

/-- Regulation (EU) 2017/1370, Art. 3: it entered into force on 17 August 2017. -/
theorem reg2017InForce_eq : reg2017InForce = ⟨2017, 8, 17⟩ := by decide

/-- Regulation (EU) 2023/2685, Art. 3: date of publication (OJ L, 2023/2685, 7.12.2023). -/
def reg2023Published : Date := ⟨2023, 12, 7⟩

/-- Regulation (EU) 2023/2685, Art. 3, first paragraph: entry into force on the twentieth day
    following publication. -/
def reg2023InForce : Date := entryIntoForce reg2023Published (some .twentiethDay)

/-- Regulation (EU) 2023/2685, Art. 3, second paragraph: its Art. 1, point 2 (the new Art. 2)
    applies from 27 December 2023, the day of its entry into force. -/
def newArt2From : Date := ⟨2023, 12, 27⟩

/-- Regulation (EU) 2023/2685, Art. 3: the new Art. 2 applies from the entry into force. -/
theorem newArt2From_eq_inForce : reg2023InForce = newArt2From := by decide

/-- Helper for Art. 8 and Regulation 2017/1370: adding more months gives a strictly larger
    key. -/
theorem addMonths_key_lt {d : Date} (hd : d.Valid) {a b : Nat} (h : a < b) :
    (d.addMonths a).key < (d.addMonths b).key := by
  have h5 := hd.2.2.2.2
  have h6 := daysInMonth_le d.year d.month
  simp only [Date.addMonths, Date.key]
  omega

/-- Helper for Art. 8 and Regulation 2017/1370: adding more months gives a strictly later
    date. -/
theorem addMonths_lt_of_lt {d : Date} (hd : d.Valid) {a b : Nat} (h : a < b) :
    d.addMonths a < d.addMonths b :=
  Date.toDays_lt_of_key_lt (Date.addMonths_valid hd a) (Date.addMonths_valid hd b)
    (addMonths_key_lt hd h)

/-- Art. 8, second paragraph: Art. 1 applies six months after the adoption (`adopted`) of the
    measures referred to in Art. 2. -/
def art1ApplicableFrom (adopted : Date) : Date := adopted.addMonths 6

/-- Art. 8, third paragraph: latest date for integrating the photograph (read as the colour
    portrait of Annex box 1), five years after the adoption of the technical measures. -/
def photographDeadline (adopted : Date) : Date := adopted.addMonths 60

/-- Art. 8: the photograph deadline falls strictly after Art. 1 became applicable. -/
theorem art1_before_photograph {a : Date} (ha : a.Valid) :
    art1ApplicableFrom a < photographDeadline a :=
  addMonths_lt_of_lt ha (by decide)

/-- Regulation (EU) 2017/1370, Art. 3, second paragraph: the latest date of application of the
    2017 Annex, 15 months after the adoption (`specs`) of the further technical
    specifications. -/
def annex2017LatestApplication (specs : Date) : Date := specs.addMonths 15

/-- Regulation (EU) 2017/1370, Art. 3, second paragraph: a Member State's date of application
    `app` respects the 15-month limit. -/
def annex2017OnTime (specs app : Date) : Bool := decide (app ≤ annex2017LatestApplication specs)

/-- Regulation (EU) 2017/1370, Art. 2: a sticker following the previous Annex may be used for a
    visa issued on `issue`, given the date of application `app` of the 2017 Annex. -/
def oldStickerAllowed (app issue : Date) : Bool := decide (issue < app.addMonths 6)

/-- Regulation (EU) 2017/1370, Art. 2: from six months after the date of application, only the
    2017 Annex sticker may be used. -/
def newStickerRequired (app issue : Date) : Bool := !oldStickerAllowed app issue

/-- Regulation (EU) 2017/1370, Art. 2: old stickers remain usable on the date of application
    itself. -/
theorem oldSticker_on_application {app : Date} (ha : app.Valid) :
    oldStickerAllowed app app = true := by
  have h : app.addMonths 0 < app.addMonths 6 := addMonths_lt_of_lt ha (by decide)
  have h0 : app.addMonths 0 = app := by
    have := Date.ofDays_toDays ha
    simp only [Date.addMonths] at h ⊢
    obtain ⟨_, h2, h3, h4, h5⟩ := ha
    have hm : (app.year * 12 + (app.month - 1) + 0) / 12 = app.year := by omega
    have hm2 : (app.year * 12 + (app.month - 1) + 0) % 12 + 1 = app.month := by omega
    rw [hm, hm2, Nat.min_eq_left h5]
  rw [h0] at h
  simp [oldStickerAllowed, h]

/-- Regulation (EU) 2017/1370, Art. 2: once the old sticker is no longer allowed, it never is
    again (later issue dates). -/
theorem oldSticker_closed {app a b : Date} (hab : a ≤ b) (h : oldStickerAllowed app a = false) :
    oldStickerAllowed app b = false := by
  simp only [oldStickerAllowed, decide_eq_false_iff_not] at h ⊢
  intro hb
  apply h
  show a.toDays < (app.addMonths 6).toDays
  have h1 : a.toDays ≤ b.toDays := hab
  have h2 : b.toDays < (app.addMonths 6).toDays := hb
  omega

/-! ## Regime: sticker or digital visa (Regulation 2023/2685, Arts. 2 and 3) -/

/-- Regulation (EU) 2023/2685, Art. 3, second paragraph: the two versions of the Regulation. -/
inductive Regime where
  /-- The consolidated text: sticker (Art. 1, Annex as replaced by Regulation 2017/1370). -/
  | sticker
  /-- The text as amended by Regulation 2023/2685, Art. 1, points 1, 3, 4 and 5: digital
      visa. -/
  | digital
  deriving DecidableEq, Repr

/-- Regulation (EU) 2023/2685, Arts. 2(1) and 3: the regime on date `d`, given the date set by
    the Commission decision (`none`: no decision adopted). -/
def regime (digitalStart : Option Date) (d : Date) : Regime :=
  match digitalStart with
  | none => .sticker
  | some s => if s ≤ d then .digital else .sticker

/-- Regulation (EU) 2023/2685, Art. 3: without a Commission decision, the sticker remains. -/
theorem regime_none (d : Date) : regime none d = .sticker := rfl

/-- Regulation (EU) 2023/2685, Art. 3: once digital visas are issued, the regime stays
    digital. -/
theorem regime_mono (s : Option Date) {a b : Date} (hab : a ≤ b) (h : regime s a = .digital) :
    regime s b = .digital := by
  cases s with
  | none => cases h
  | some x =>
    simp only [regime] at h ⊢
    by_cases hx : x ≤ a
    · have hxb : x ≤ b :=
        show x.toDays ≤ b.toDays from
          Nat.le_trans (show x.toDays ≤ a.toDays from hx) (show a.toDays ≤ b.toDays from hab)
      simp [hxb]
    · simp [hx] at h

/-- Regulation (EU) 2023/2685, Art. 2(1)(a) to (c): conditions for the Commission decision
    setting the date of issue of digital visas. -/
structure StartConditions where
  /-- Art. 2(1)(a): the implementing acts of Art. 2(1) of Regulation 1683/95 are adopted. -/
  specificationsAdopted : Bool
  /-- Art. 2(1)(b): eu-LISA has declared the successful completion of comprehensive tests. -/
  testsCompleted : Bool
  /-- Art. 2(1)(c): eu-LISA has validated and notified the technical and legal arrangements. -/
  arrangementsValidated : Bool
  deriving DecidableEq, Repr

/-- Regulation (EU) 2023/2685, Art. 2(1): the decision may be adopted once all three conditions
    are met. -/
def decisionMayBeAdopted (c : StartConditions) : Bool :=
  c.specificationsAdopted && c.testsCompleted && c.arrangementsValidated

/-- Regulation (EU) 2023/2685, Art. 2(1)(a): no decision without the technical
    specifications. -/
theorem decision_needs_specs (c : StartConditions) (h : c.specificationsAdopted = false) :
    decisionMayBeAdopted c = false := by
  simp [decisionMayBeAdopted, h]

/-- Regulation (EU) 2023/2685, Art. 2(3): whether a progress report is due on 1 December of
    year `y`, given the date of the Commission decision (`none`: not adopted). -/
def reportDue (decision : Option Date) (y : Nat) : Bool :=
  decide (2026 ≤ y) &&
    match decision with
    | none => true
    | some dd => decide ((⟨y, 12, 1⟩ : Date) ≤ dd)

/-- Regulation (EU) 2023/2685, Art. 2(3): no report is due before 2026. -/
theorem no_report_before_2026 (dec : Option Date) (y : Nat) (h : y < 2026) :
    reportDue dec y = false := by
  have : ¬ (2026 ≤ y) := by omega
  simp [reportDue, this]

/-- Regulation (EU) 2023/2685, Art. 2(3): reports stop once the decision is adopted. -/
theorem no_report_after_decision (dd : Date) (y : Nat) (h : dd < (⟨y, 12, 1⟩ : Date)) :
    reportDue (some dd) y = false := by
  have h1 : dd.toDays < (⟨y, 12, 1⟩ : Date).toDays := h
  have : ¬ ((⟨y, 12, 1⟩ : Date) ≤ dd) := fun h' => by
    have h2 : (⟨y, 12, 1⟩ : Date).toDays ≤ dd.toDays := h'
    omega
  simp [reportDue, this]

/-! ## Arts. 1, 5 and 7: scope and format -/

/-- Art. 5: an authorisation issued by a State. -/
structure Authorisation where
  /-- Art. 1: issued by a Member State. -/
  issuedByMemberState : Bool := true
  /-- Art. 5: a visa as defined in Art. 2(2)(a) of the Visa Code 810/2009 (input). -/
  visaCodeArt2_2a : Bool
  deriving DecidableEq, Repr

/-- Art. 5: a visa within the meaning of the Regulation. -/
def isVisa (a : Authorisation) : Bool := a.issuedByMemberState && a.visaCodeArt2_2a

/-- Art. 1 in its two versions: the formats. -/
inductive Format where
  /-- Art. 1 (consolidated): the uniform format sticker of the Annex. -/
  | sticker
  /-- Art. 1(1) as replaced by Regulation 2023/2685: the uniform digital format. -/
  | digitalVisa
  deriving DecidableEq, Repr

/-- Art. 1: the format in which a visa issued on date `d` must be produced (`none`: the
    authorisation is not a visa within Art. 5, so Art. 1 does not apply). -/
def requiredFormat (digitalStart : Option Date) (d : Date) (a : Authorisation) : Option Format :=
  if isVisa a then
    some (match regime digitalStart d with
      | .sticker => .sticker
      | .digital => .digitalVisa)
  else none

/-- Art. 1 (consolidated): without the Commission decision, every Art. 5 visa is a sticker. -/
theorem visa_sticker (d : Date) (a : Authorisation) (h : isVisa a = true) :
    requiredFormat none d a = some .sticker := by
  simp [requiredFormat, h, regime]

/-- Arts. 1 and 5: an authorisation outside Art. 5 is not governed by Art. 1. -/
theorem nonVisa_none (s : Option Date) (d : Date) (a : Authorisation) (h : isVisa a = false) :
    requiredFormat s d a = none := by
  simp [requiredFormat, h]

/-- Art. 7, first paragraph: a use of the uniform format is lawful if it is for an Art. 5
    visa, or for another purpose with measures ensuring that confusion is not possible. -/
def useLawful (a : Authorisation) (antiConfusionMeasures : Bool) : Bool :=
  isVisa a || antiConfusionMeasures

/-- Art. 7, first paragraph: another use without anti-confusion measures is unlawful. -/
theorem otherUse_needs_measures (a : Authorisation) (h : isVisa a = false) :
    useLawful a false = false := by
  simp [useLawful, h]

/-- Art. 7, second and third paragraphs: the States that may request technical information. -/
inductive Requester where
  /-- Ireland. -/
  | ireland
  /-- The United Kingdom (still named in the text). -/
  | unitedKingdom
  deriving DecidableEq, Repr

/-- Art. 7, second paragraph: the Commission enters into arrangements upon request. -/
def arrangementsRequired (_ : Requester) (requested : Bool) : Bool := requested

/-- Art. 7, third paragraph: the requesting State bears the costs to which it does not
    contribute under Art. 5 of Protocol No 21, if it makes the request. -/
def costsBorneByRequester (_ : Requester) (requested contributesUnderProtocol21 : Bool) : Bool :=
  requested && !contributesUnderProtocol21

/-! ## Art. 2: technical specifications for digital visas (from 27 December 2023) -/

/-- Art. 2(1): the matters of the implementing acts. -/
inductive SpecTopic where
  /-- Art. 2(1)(a)(i): encoding the data contained in the digital visa. -/
  | dataEncoding
  /-- Art. 2(1)(a)(ii): the facial image. -/
  | facialImage
  /-- Art. 2(1)(b): generating the printable version of the digital visa. -/
  | printableVersion
  deriving DecidableEq, Repr

/-- Art. 2(1): the list of matters. -/
def specTopics : List SpecTopic := [.dataEncoding, .facialImage, .printableVersion]

/-- Art. 2(1): the list is exhaustive. -/
theorem specTopics_complete (t : SpecTopic) : t ∈ specTopics := by
  cases t <;> decide

/-- Art. 2: the new Art. 2 applies on date `d` (Regulation 2023/2685, Art. 3). -/
def art2Applies (d : Date) : Bool := decide (newArt2From ≤ d)

/-- Art. 2(2): access to the specifications: unrestricted unless declared secret, then only for
    persons duly authorised by a Member State or the Commission. -/
def mayAccessSpecs (secret authorised : Bool) : Bool := !secret || authorised

/-- Art. 2(2): secret specifications are closed to unauthorised persons. -/
theorem secret_closed : mayAccessSpecs true false = false := rfl

/-- Art. 6(2), second subparagraph: the period of Art. 5(6) of Decision 1999/468, in
    months. -/
def committeePeriodMonths : Nat := 2

/-! ## Art. 3(2): printing bodies (sticker regime) -/

/-- Art. 3: Art. 3(2) applies only in the sticker regime (deleted by Regulation 2023/2685,
    Art. 1, point 3). -/
def art3InForce (r : Regime) : Bool := r == .sticker

/-- Art. 3(2): a designation of a printing body by a Member State. -/
structure Designation where
  /-- The designating Member State. -/
  state : String
  /-- The printing body. -/
  body : String
  /-- The name was communicated to the Commission and the other Member States. -/
  notified : Bool := true
  deriving DecidableEq, Repr

/-- Art. 3(2): each Member State of `states` has designated exactly one body and notified it;
    nothing prevents a body from serving several Member States. -/
def designationsOk (states : List String) (ds : List Designation) : Bool :=
  states.all (fun s => (ds.filter (·.state == s)).length == 1) && ds.all (·.notified)

/-! ## Art. 4: rights of the holder and machine-readable data -/

/-- Art. 4(1): requests by the holder of a visa. -/
inductive HolderRequest where
  /-- Verify the personal particulars entered on the visa. -/
  | verify
  /-- Ask for a correction. -/
  | correct
  /-- Ask for a deletion. -/
  | delete
  deriving DecidableEq, Repr

/-- Art. 4(1): verification is always open; correction or deletion "where appropriate"
    (input). -/
def holderEntitled (r : HolderRequest) (appropriate : Bool) : Bool :=
  match r with
  | .verify => true
  | .correct | .delete => appropriate

/-- Art. 4(1): the right to verify does not depend on appropriateness. -/
theorem verify_always (b : Bool) : holderEntitled .verify b = true := rfl

/-- Art. 4(2): readings of "the boxes described in points 6 to 12 of the Annex". -/
inductive Art4Reading where
  /-- The literal text: boxes 6 to 12. -/
  | literal
  /-- The sections to be completed that bear a caption (boxes 9 to 14). -/
  | sectionsToComplete
  deriving DecidableEq, Repr

/-- Art. 4(2): the boxes referred to under each reading. -/
def art4Boxes : Art4Reading → List Nat
  | .literal => [6, 7, 8, 9, 10, 11, 12]
  | .sectionsToComplete => [9, 10, 11, 12, 13, 14]

/-- Art. 4(2): an item of machine-readable information. -/
structure MrzItem where
  /-- The Annex boxes in which the item also appears. -/
  inBoxes : List Nat
  /-- The item is mentioned in the relevant travel document. -/
  inTravelDocument : Bool
  deriving DecidableEq, Repr

/-- Art. 4(2): the item may be given in machine-readable form. -/
def mrzItemAllowed (rd : Art4Reading) (i : MrzItem) : Bool :=
  i.inTravelDocument || i.inBoxes.any (art4Boxes rd).contains

/-- Art. 4(2) applies only in the sticker regime (deleted by Regulation 2023/2685, Art. 1,
    point 4). -/
def art4_2InForce (r : Regime) : Bool := r == .sticker

/-- Art. 4(2): information mentioned in the travel document is always allowed. -/
theorem travelDocument_allowed (rd : Art4Reading) (bs : List Nat) :
    mrzItemAllowed rd ⟨bs, true⟩ = true := by
  simp [mrzItemAllowed]

/-- Art. 4(2), counterexample: the two readings differ for an item shown only in box 13
    (surname and name) and not in the travel document. -/
theorem readings_differ :
    mrzItemAllowed .literal ⟨[13], false⟩ = false ∧
    mrzItemAllowed .sectionsToComplete ⟨[13], false⟩ = true := by decide

/-! ## Annex as replaced by Regulation 2017/1370: the sticker -/

/-- Annex, box 3: the ICAO Doc 9303 codes of Belgium, Luxembourg and the Netherlands. -/
def beneluxCodes : List String := ["BEL", "LUX", "NLD"]

/-- Annex, box 3: the code to be shown, "BNL" for the Benelux States, otherwise the ICAO
    code of the issuing State. -/
def box3Code (icao : String) : String := if beneluxCodes.contains icao then "BNL" else icao

/-- Annex, boxes 5 and 6: a nine-digit national number. -/
def nationalNumberOk (n : String) : Bool := n.length == 9 && n.all Char.isDigit

/-- Annex, box 6, last sentence: the number of the visa sticker is the ICAO code followed by
    the national number. -/
def stickerNumber (icao national : String) : String := icao ++ national

/-- Annex, boxes 5 and 6: printing colours. -/
inductive Colour where
  /-- Black (box 5). -/
  | black
  /-- Red (box 6). -/
  | red
  /-- Any other colour. -/
  | other
  deriving DecidableEq, Repr

/-- Annex, boxes 5 and 6: orientation. -/
inductive Orientation where
  /-- Horizontal (box 5). -/
  | horizontal
  /-- Vertical (box 6). -/
  | vertical
  deriving DecidableEq, Repr

/-- Annex, boxes 5 and 6: how the national number is pre-printed. -/
structure NumberPrint where
  /-- Colour of the print. -/
  colour : Colour
  /-- Orientation. -/
  orientation : Orientation
  /-- An identifier of the special font type. -/
  font : Nat
  deriving DecidableEq, Repr

/-- Annex, boxes 9 to 16: the sections to be completed. -/
inductive Entry where
  /-- Box 9: "valid for", the territory in which the holder may travel. -/
  | validFor
  /-- Box 10: "from" and "until", the period of stay authorised. -/
  | fromUntil
  /-- Box 10: "duration of stay" and "days". -/
  | durationOfStay
  /-- Box 11: "type of visa", the category of visa. -/
  | typeOfVisa
  /-- Box 11: "Passport No". -/
  | passportNo
  /-- Box 11: "number of entries". -/
  | numberOfEntries
  /-- Box 12: "issued in", the location of the issuing authority. -/
  | issuedIn
  /-- Box 12: "on", the date of issue. -/
  | issuedOn
  /-- Box 13: "Surname, Name". -/
  | surnameName
  /-- Box 14: "remarks", any further information. -/
  | remarks
  /-- Box 15: the machine-readable zone. -/
  | machineReadableZone
  /-- Box 16: a possible common 2D barcode. -/
  | barcode2D
  deriving DecidableEq, Repr

/-- Annex: the box of each section. -/
def Entry.box : Entry → Nat
  | .validFor => 9
  | .fromUntil | .durationOfStay => 10
  | .typeOfVisa | .passportNo | .numberOfEntries => 11
  | .issuedIn | .issuedOn => 12
  | .surnameName => 13
  | .remarks => 14
  | .machineReadableZone => 15
  | .barcode2D => 16

/-- Annex, boxes 9 to 15: the sections that every sticker carries; box 16 is only reserved
    for a possible barcode. -/
def mandatoryEntries : List Entry :=
  [.validFor, .fromUntil, .durationOfStay, .typeOfVisa, .passportNo, .numberOfEntries,
   .issuedIn, .issuedOn, .surnameName, .remarks, .machineReadableZone]

/-- Annex: eleven mandatory sections, all in boxes 9 to 15. -/
theorem mandatoryEntries_boxes :
    mandatoryEntries.length = 11 ∧ mandatoryEntries.all (fun e => 9 ≤ e.box && e.box ≤ 15) := by
  decide

/-- Annex, box 16: the barcode is not mandatory. -/
theorem barcode_optional : Entry.barcode2D ∉ mandatoryEntries := by decide

/-- Annex: a visa sticker. -/
structure Sticker where
  /-- ICAO Doc 9303 code of the issuing State. -/
  icao : String
  /-- Box 1: integrated colour portrait produced to high security standards. -/
  colourPortrait : Bool
  /-- Box 2: Kinegram or equivalent showing "EU", "EUE" and kinematic guilloche lines. -/
  kinegram : Bool
  /-- Box 3: the code shown, in optically variable colouring. -/
  box3 : String
  /-- Box 3: optically variable colouring. -/
  box3OpticallyVariable : Bool
  /-- Box 4(a): the word "VISA" in capitals (an equivalent term may be added). -/
  visaWord : Bool
  /-- Box 4(b): the languages of the name of the issuing State. -/
  stateNameLanguages : List Language
  /-- Box 4(c): the code shown. -/
  box4Code : String
  /-- Boxes 5 and 6: the national number. -/
  nationalNumber : String
  /-- Box 5: print of the number. -/
  box5 : NumberPrint
  /-- Box 6: print of the number. -/
  box6 : NumberPrint
  /-- Box 7: "EU" with a latent image effect. -/
  latentEU : Bool
  /-- Box 8: the code shown with a latent image effect. -/
  latentCode : String
  /-- Sections to be completed: languages of the captions. -/
  captionLanguages : List Language
  /-- Boxes 9 to 16: sections present. -/
  entries : List Entry
  /-- Box 15: languages of "European Union" in the background printing. -/
  mrzBackgroundLanguages : List Language
  deriving DecidableEq, Repr

/-- Annex, box 4(b): English, French and another official language. -/
def stateNameLanguagesOk (ls : List Language) : Bool :=
  ls.contains .en && ls.contains .fr && ls.any (fun l => l != .en && l != .fr)

/-- Annex, sections to be completed: captions in English and French, with at most one
    translation into another official language. -/
def captionLanguagesOk (ls : List Language) : Bool :=
  ls.contains .en && ls.contains .fr &&
    ((ls.filter (fun l => l != .en && l != .fr)).eraseDups.length ≤ 1)

/-- Annex, boxes 5 and 6: black horizontal, red vertical, with different fonts. -/
def numberPrintsOk (b5 b6 : NumberPrint) : Bool :=
  b5.colour == .black && b5.orientation == .horizontal &&
  b6.colour == .red && b6.orientation == .vertical && b5.font != b6.font

/-- Annex, box 15: "European Union" in all the official languages. -/
def mrzBackgroundOk (ls : List Language) : Bool := officialLanguages.all ls.contains

/-- Annex: the security features (boxes 1 to 8) of a sticker. -/
def securityFeaturesOk (s : Sticker) : Bool :=
  s.colourPortrait && s.kinegram && s.box3 == box3Code s.icao && s.box3OpticallyVariable &&
  s.visaWord && stateNameLanguagesOk s.stateNameLanguages && s.box4Code == s.icao &&
  nationalNumberOk s.nationalNumber && numberPrintsOk s.box5 s.box6 && s.latentEU &&
  s.latentCode == s.box3

/-- Annex: the sections to be completed (boxes 9 to 16) of a sticker. -/
def sectionsOk (s : Sticker) : Bool :=
  captionLanguagesOk s.captionLanguages && mandatoryEntries.all s.entries.contains &&
  mrzBackgroundOk s.mrzBackgroundLanguages

/-- Art. 1 (consolidated) and Annex: the sticker conforms to the Annex. -/
def stickerCompliant (s : Sticker) : Bool := securityFeaturesOk s && sectionsOk s

/-- Annex, box 1: a compliant sticker carries the colour portrait. -/
theorem compliant_portrait (s : Sticker) (h : stickerCompliant s = true) :
    s.colourPortrait = true := by
  simp only [stickerCompliant, securityFeaturesOk, Bool.and_eq_true] at h
  exact h.1.1.1.1.1.1.1.1.1.1.1

/-- Annex, sections to be completed: captions in Italian alone do not comply. -/
theorem captions_need_en_fr : captionLanguagesOk [.it] = false := by decide

/-- Annex, sections to be completed: two extra caption languages are too many. -/
theorem captions_one_extra : captionLanguagesOk [.en, .fr, .de, .it] = false := by decide

/-- Annex, boxes 5 and 6: the same font in both boxes does not comply. -/
theorem same_font_fails (c1 c2 : Colour) (o1 o2 : Orientation) (f : Nat) :
    numberPrintsOk ⟨c1, o1, f⟩ ⟨c2, o2, f⟩ = false := by
  simp [numberPrintsOk]

/-! ## Annex as replaced by Regulation 2023/2685: the digital visa -/

/-- Annex (Regulation 2023/2685): the data fields of the digital visa. -/
inductive DataField where
  /-- (1) Issuing Member State. -/
  | issuingState
  /-- (2) Surname, name. -/
  | surnameName
  /-- (3) Surname at birth. -/
  | surnameAtBirth
  /-- (4) Date of birth. -/
  | dateOfBirth
  /-- (5) Country and place of birth. -/
  | placeOfBirth
  /-- (6) Sex. -/
  | sex
  /-- (7) Nationality. -/
  | nationality
  /-- (8) Nationality at birth. -/
  | nationalityAtBirth
  /-- (9) Type and number of travel document. -/
  | travelDocument
  /-- (10) Issuing authority of the travel document. -/
  | travelDocumentAuthority
  /-- (11) Date of issue and of expiry of the travel document. -/
  | travelDocumentDates
  /-- (12) Visa authority, its location, and issue on behalf of another Member State. -/
  | visaAuthority
  /-- (13) Place and date of the decision to issue the visa. -/
  | decisionPlaceDate
  /-- (14) Type of visa. -/
  | visaType
  /-- (15) If applicable, limited territorial validity under Art. 25(1) of the Visa Code. -/
  | limitedTerritorial
  /-- (16) Number of the visa. -/
  | visaNumber
  /-- (17) Territory in which the holder may travel. -/
  | territory
  /-- (18) Commencement and expiry of the validity period. -/
  | validityPeriod
  /-- (19) Number of entries authorised. -/
  | numberOfEntries
  /-- (20) Duration of the stay authorised. -/
  | durationOfStay
  /-- (21) If applicable, family member of a Union citizen under Directive 2004/38 or of an
      equivalent free-movement beneficiary. -/
  | freeMovementFamily
  /-- (22) If applicable, family member of a UK national beneficiary of the Withdrawal
      Agreement. -/
  | withdrawalAgreementFamily
  /-- (23) National entries in the "comments" section. -/
  | nationalEntries
  /-- (24) For a valid visa confirmed in a new travel document: the confirmation data. -/
  | confirmation
  /-- (25) For an extended visa: the extension data. -/
  | extension
  /-- (26) Facial image of the holder. -/
  | facialImage
  deriving DecidableEq, Repr

/-- Annex (Regulation 2023/2685): the number of each data field. -/
def DataField.number : DataField → Nat
  | .issuingState => 1 | .surnameName => 2 | .surnameAtBirth => 3 | .dateOfBirth => 4
  | .placeOfBirth => 5 | .sex => 6 | .nationality => 7 | .nationalityAtBirth => 8
  | .travelDocument => 9 | .travelDocumentAuthority => 10 | .travelDocumentDates => 11
  | .visaAuthority => 12 | .decisionPlaceDate => 13 | .visaType => 14
  | .limitedTerritorial => 15 | .visaNumber => 16 | .territory => 17 | .validityPeriod => 18
  | .numberOfEntries => 19 | .durationOfStay => 20 | .freeMovementFamily => 21
  | .withdrawalAgreementFamily => 22 | .nationalEntries => 23 | .confirmation => 24
  | .extension => 25 | .facialImage => 26

/-- Annex (Regulation 2023/2685): all data fields, in order. -/
def allDataFields : List DataField :=
  [.issuingState, .surnameName, .surnameAtBirth, .dateOfBirth, .placeOfBirth, .sex,
   .nationality, .nationalityAtBirth, .travelDocument, .travelDocumentAuthority,
   .travelDocumentDates, .visaAuthority, .decisionPlaceDate, .visaType, .limitedTerritorial,
   .visaNumber, .territory, .validityPeriod, .numberOfEntries, .durationOfStay,
   .freeMovementFamily, .withdrawalAgreementFamily, .nationalEntries, .confirmation,
   .extension, .facialImage]

/-- Annex (Regulation 2023/2685): 26 fields, numbered 1 to 26 in order. -/
theorem allDataFields_numbered :
    allDataFields.map DataField.number = List.range' 1 26 := by decide

/-- Annex (Regulation 2023/2685): the list is exhaustive. -/
theorem allDataFields_complete (f : DataField) : f ∈ allDataFields := by
  cases f <;> decide

/-- Annex (Regulation 2023/2685): the circumstances that decide the conditional fields. -/
structure DigitalCase where
  /-- Field (14): the kind of visa (Visa Code). -/
  kind : EuLaw.Migration.VisaCode.VisaKind
  /-- Field (21): family member of a Union citizen under Directive 2004/38 or equivalent. -/
  freeMovementFamily : Bool := false
  /-- Field (22): family member of a UK national under the Withdrawal Agreement. -/
  withdrawalAgreementFamily : Bool := false
  /-- Art. 1(3) and field (23): the issuing State adds national entries. -/
  nationalEntries : Bool := false
  /-- Field (24): a valid visa confirmed in a new travel document. -/
  confirmed : Bool := false
  /-- Field (25): an extended visa. -/
  extended : Bool := false
  deriving DecidableEq, Repr

/-- Annex (Regulation 2023/2685): whether a field must be present in the given case. -/
def DataField.required (c : DigitalCase) : DataField → Bool
  | .limitedTerritorial => c.kind == .limitedTerritorial
  | .freeMovementFamily => c.freeMovementFamily
  | .withdrawalAgreementFamily => c.withdrawalAgreementFamily
  | .nationalEntries => c.nationalEntries
  | .confirmation => c.confirmed
  | .extension => c.extended
  | _ => true

/-- Annex (Regulation 2023/2685): the fields of the digital visa in the given case. -/
def requiredFields (c : DigitalCase) : List DataField :=
  allDataFields.filter (DataField.required c)

/-- Annex (Regulation 2023/2685), field (15): present exactly for a visa with limited
    territorial validity. -/
theorem ltv_field_iff (c : DigitalCase) :
    DataField.limitedTerritorial ∈ requiredFields c ↔
      c.kind = EuLaw.Migration.VisaCode.VisaKind.limitedTerritorial := by
  rcases c with ⟨k, a, b, d, e, f⟩
  cases k <;> simp [requiredFields, allDataFields, DataField.required]

/-- Art. 1(2)(b) as replaced by Regulation 2023/2685 and Annex field (26): the facial image is
    always present. -/
theorem facialImage_required (c : DigitalCase) : DataField.facialImage ∈ requiredFields c := by
  simp [requiredFields, allDataFields, DataField.required]

/-- Annex (Regulation 2023/2685): between 20 and 26 fields. -/
theorem requiredFields_bounds (c : DigitalCase) :
    20 ≤ (requiredFields c).length ∧ (requiredFields c).length ≤ 26 := by
  rcases c with ⟨k, a, b, d, e, f⟩
  cases k <;> cases a <;> cases b <;> cases d <;> cases e <;> cases f <;> decide

/-- Art. 1(1) and (2) as replaced by Regulation 2023/2685: a digital visa. -/
structure DigitalVisa where
  /-- Art. 1(1): the data fields contained. -/
  fields : List DataField
  /-- Art. 1(2)(a): issued as a 2D barcode. -/
  barcode2D : Bool
  /-- Art. 1(2)(a): cryptographically signed by the Country Signing Certificate Authority of the
      issuing Member State. -/
  signedByCSCA : Bool
  /-- Art. 1(2)(c): printable. -/
  printable : Bool
  deriving DecidableEq, Repr

/-- Art. 1 as replaced by Regulation 2023/2685 and its Annex: the digital visa contains the
    fields required in the case and no conditional field whose condition does not hold. -/
def digitalCompliant (c : DigitalCase) (v : DigitalVisa) : Bool :=
  (requiredFields c).all v.fields.contains && v.fields.all (DataField.required c) &&
  v.barcode2D && v.signedByCSCA && v.printable

/-- Art. 1(2)(a) as replaced by Regulation 2023/2685: an unsigned barcode never complies. -/
theorem unsigned_fails (c : DigitalCase) (v : DigitalVisa) (h : v.signedByCSCA = false) :
    digitalCompliant c v = false := by
  simp [digitalCompliant, h]

/-- Art. 1(2)(b) as replaced by Regulation 2023/2685: a compliant digital visa contains the
    facial image. -/
theorem compliant_has_face (c : DigitalCase) (v : DigitalVisa)
    (h : digitalCompliant c v = true) : DataField.facialImage ∈ v.fields := by
  simp only [digitalCompliant, Bool.and_eq_true, List.all_eq_true] at h
  have := h.1.1.1.1 _ (facialImage_required c)
  simpa using this

/-- Art. 1 as replaced by Regulation 2023/2685 and its Annex, non-vacuity: a uniform visa
    carrying exactly its required fields complies. -/
theorem digital_witness :
    digitalCompliant { kind := .uniform }
      ⟨requiredFields { kind := .uniform }, true, true, true⟩ = true := by decide

/-- Annex (Regulation 2023/2685), field (15): a uniform visa marked as limited territorial
    validity does not comply. -/
theorem spurious_ltv_fails :
    digitalCompliant { kind := .uniform }
      ⟨DataField.limitedTerritorial :: requiredFields { kind := .uniform }, true, true, true⟩
      = false := by decide

/-! ## Art. 6: committee procedure, read through Art. 13(1)(c) of Regulation 182/2011 -/

/-- Art. 6(2) refers to Arts. 5 and 7 of Decision 1999/468 (regulatory procedure). Under
    Art. 13(1)(c) of Regulation 182/2011 that reference now means the examination procedure of
    its Art. 5, and the basic act is deemed to provide that without an opinion the Commission
    may not adopt (point (b) of the second subparagraph of Art. 5(4)). Only a positive opinion
    allows adoption. The two-month Council period (`committeePeriodMonths`) has no remaining
    object. -/
def art6Outcome : EuLaw.Institutions.Comitology.Opinion → EuLaw.Institutions.Comitology.Outcome
  | .positive => .mustAdopt
  | .negative => .cannotAdopt
  | .noOpinion => .cannotAdopt

/-- Art. 6(3): the committee adopts its own rules of procedure. -/
def rulesOfProcedureAdoptedBy : String := "the committee"

/-- Only a positive opinion lets the Commission adopt. -/
theorem art6_only_positive (o : EuLaw.Institutions.Comitology.Opinion)
    (h : art6Outcome o ≠ .cannotAdopt) : o = .positive := by
  cases o <;> simp_all [art6Outcome]

end EuLaw.Citizenship.VisaFormat
