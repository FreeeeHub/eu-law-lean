import EuLawLean.Citizenship.FamilyMembers
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 1030/2002: uniform format for residence permits for third-country nationals

Council Regulation (EC) No 1030/2002 of 13 June 2002 laying down a uniform format for residence
permits for third-country nationals (OJ L 157, 15.6.2002, p. 1),
ELI http://data.europa.eu/eli/reg/2002/1030/oj.

Version used: consolidated text 02002R1030-20171121, which includes Council Regulation (EC)
No 380/2008 (OJ L 115, 29.4.2008, p. 1, biometrics, Arts. 4a and 4b, ID 1 or ID 2 cards) and
Regulation (EU) 2017/1954 (OJ L 286, 1.11.2017, p. 9, new Annex). Both amending acts were read
on CELLAR in this run; Arts. 2 and 3 of Regulation 2017/1954 (transitional issue of the old
design and the application date) are not in the consolidated text and are modelled here. No
later amendment is recorded by CELLAR. Pending proposals were not checked against their text;
none is modelled.

## Checked figures and rules

* Art. 1(1): residence permits to third-country nationals are drawn up in a uniform format with
  space for the Annex information and are issued as stand-alone documents in ID 1 or ID 2
  format; Member States may add information on the nature of the permit and the legal status,
  in particular whether the person may work.
* Art. 1(2)(a): a residence permit is any authorisation issued by a Member State allowing a
  third-country national to stay legally on its territory, except (i) visas; (ii) permits
  issued pending examination of a request for asylum, an application for a residence permit or
  an application for its extension; (iia) permits issued in exceptional circumstances with a
  view to an extension of the authorised stay with a maximum duration of one month; (iii)
  authorisations for a stay not exceeding six months issued by Member States not applying
  Art. 21 of the Schengen Convention. Art. 1(2)(b): a third-country national is anyone who is
  not a Union citizen.
* Art. 2(1): additional technical specifications, points (a) to (f), adopted under the
  Art. 7(2) procedure; Art. 2(2): the colours may be changed by the same procedure.
* Art. 3: the specifications may be declared secret; they are then made available only to the
  printing bodies designated by the Member States and to persons duly authorised by a Member
  State or the Commission. Each Member State designates one printing body; one body may serve
  several Member States.
* Art. 4: the holder may verify the personal particulars and have them corrected or deleted;
  machine-readable information only as provided for by the Regulation or its Annex or as
  mentioned in the travel document; data for e-services may be stored on a chip if logically
  separated from the biometric data; the biometric features are used only to verify (a) the
  authenticity of the document and (b) the identity of the holder by directly available
  comparable features where national law requires the permit to be produced.
* Art. 4a: a storage medium containing the facial image and two fingerprint images, in
  interoperable formats, secured.
* Art. 4b: a photograph and two fingerprints taken flat and digitally captured; the capture of
  fingerprints is compulsory as of six years of age; persons for whom fingerprinting is
  physically impossible are exempt.
* Art. 5: the Regulation does not apply to third-country nationals who are (i) family members
  of Union citizens exercising their right to free movement, (ii) nationals of EEA EFTA States
  and their family members exercising free movement under the EEA Agreement, (iii) visa-exempt
  and authorised to stay for less than three months.
* Art. 5a: when the uniform format is used for other purposes, confusion with the residence
  permit must be avoided and the purpose clearly indicated on the card.
* Arts. 6 and 7(2): implementing measures by the regulatory procedure of Decision 1999/468; the
  period of its Art. 5(6) is set at two months.
* Art. 9: the uniform format is issued no later than one year after the adoption of the
  security features of Art. 2(1)(a); the facial image is stored at the latest two years, and
  the two fingerprints at the latest three years, after the adoption of the measures of
  Art. 2(1)(d) and (e); sticker form allowed for two years after the adoption of the facial
  image specifications; permits already issued stay valid unless the Member State decides
  otherwise.
* Art. 10: entry into force on the day of publication (15 June 2002).
* Annex (as replaced by Regulation 2017/1954): stand-alone ID-1 card following ICAO Doc 9303;
  fields 1 to 22 (fields 16.3, 21 and 22 optional); title repeated in at least one and at most
  two other official languages (field 3.2); headings 6 to 12 in the issuing State's language(s)
  plus at most one other official language, at most two languages in total; field 10
  'family member' for family members of a Union citizen who has not exercised free movement,
  optional 'beneficiary under Article 3(2) of Directive 2004/38/EC'; expiry date only as
  dd/mm/yyyy (footnote 6); polycarbonate card; three printing techniques; number in more than
  one position; upgraded DOVID; laser engraving or equivalent; contact chips only on the
  reverse; national security features only from the Art. 2(1)(f) list.
* Regulation 380/2008: published 29 April 2008, in force on the twentieth day (19 May 2008).
* Regulation 2017/1954: published 1 November 2017, in force on the twentieth day
  (21 November 2017); Art. 3: applied at the latest 15 months after the adoption of the
  additional technical specifications of Art. 2 of Regulation 1030/2002; Art. 2: permits in the
  previous design may be issued until six months after that date.

## Differences from the figures given with the task

* Art. 1(1) allows ID 1 or ID 2 cards (since Regulation 380/2008); only the Annex as replaced
  in 2017 restricts the card to ID-1.
* Directive 2004/38 family members are not excluded by Art. 1(2) but by Art. 5, first indent;
  "short stays" are Art. 1(2)(a)(iii) (six months, non-Schengen States), the one-month
  extension of point (iia) and the visa-exempt stays under three months of Art. 5.
* The age exemption (under six) and the physical impossibility exemption are in Art. 4b, not
  Art. 4a.

## Case law

* ANAFE, C-606/10 (14 June 2012), paragraphs 67 and 68: Art. 1(2)(a)(ii) excludes from the
  concept of residence permit the permits issued pending examination of an application for a
  residence permit or for asylum, because the conditions have not yet been determined (point 3
  of the operative part concerns the Schengen Borders Code).
* C-540/22 (20 June 2024), paragraphs 309 and 359: under Art. 1(2)(a) a residence permit is
  valid only on the territory of the issuing Member State (`authorisesStayIn`).

## Assumptions

* "Not exceeding n months" (Art. 1(2)(a)(iia) and (iii)): the last day of the stay is before
  the same date n months after its first day; "less than three months" (Art. 5): the day after
  the last day is also before that date. An unlimited authorisation exceeds every bound.
* Art. 1(2)(a)(iia): a permit issued in exceptional circumstances for more than one month is a
  residence permit.
* Art. 5, first and second indents: "members of the families" are the family members of
  Art. 2(2) of Directive 2004/38 (`FamilyMembers.isFamilyMember`); persons whose entry is only
  facilitated under Art. 3(2) of that Directive are not excluded, since field 10 of the Annex
  lets Member States enter 'beneficiary under Article 3(2) of Directive 2004/38/EC' on a
  uniform-format permit. The same Art. 2(2) test is used for field 10's 'family member' entry.
* Art. 5, second indent: an EEA EFTA national is excluded as such (the text does not add a
  condition of exercising free movement for the national; the phrase is read as qualifying the
  family members). Swiss nationals are not mentioned and are in scope unless another indent
  applies.
* Art. 4b: "compulsory as of six years of age" is read on the age in completed years on the
  day of capture; a person born on 29 February reaches a new age on 1 March in common years.
  Below six, the Member State may still take fingerprints under national practice, so a chip
  with zero or two fingerprints is accepted; a person for whom fingerprinting is physically
  impossible has none. The exemption is read as covering both fingerprints.
* Headings 6 to 12: the cap of two languages applies only when another official language is
  added; a Member State with three official languages may print its own three.
* Art. 9 and Regulation 2017/1954: the periods are computed under Art. 3(2)(c) of Regulation
  1182/71 (last day: the same date n months later), without the extension of Art. 3(4) for
  holidays, as they set dates of application rather than time limits for an act of a party.
  "Six months after that date" is counted from the 15-month date, not 21 months from the
  adoption (the two differ at month ends, see `sixAfterFifteen_ne_twentyOne`). The new design
  may be issued from the entry into force of Regulation 2017/1954 once the specifications are
  adopted. The adoption dates of the specifications are parameters.
* Art. 4, second paragraph, refers to "a chip referred to in point 16 of the Annex"; since
  2017, point 16 is the remarks field and the chip is point 20. The e-services rule is modelled
  without regard to the chip's number.

Arts. 5a to 8 are modelled in the last section. Not modelled: the content of the secret technical specifications; the ICAO Doc 9303 layout.
-/

namespace EuLaw.Citizenship.ResidencePermitFormat

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal
open EuLaw.Citizenship.FamilyMembers (Person isFamilyMember status Status)

/-! ## Dates of the Regulation and its amendments -/

/-- Art. 10: publication in OJ L 157 of 15 June 2002. -/
def published : Date := ⟨2002, 6, 15⟩

/-- Art. 10: entry into force on the day of publication. -/
def inForce : Date := entryIntoForce published (some .dayOfPublication)

/-- Art. 10: the Regulation is in force from 15 June 2002. -/
theorem inForce_eq : inForce = ⟨2002, 6, 15⟩ := by decide

/-- Art. 4a and 4b (inserted by Regulation 380/2008): publication of Regulation 380/2008. -/
def reg380Published : Date := ⟨2008, 4, 29⟩

/-- Art. 4b (Regulation 380/2008, Art. 2): in force on the twentieth day after publication. -/
def reg380InForce : Date := entryIntoForce reg380Published (some .twentiethDay)

/-- Art. 4b: Regulation 380/2008 entered into force on 19 May 2008. -/
theorem reg380InForce_eq : reg380InForce = ⟨2008, 5, 19⟩ := by decide

/-- Annex (replaced by Regulation 2017/1954): publication of Regulation 2017/1954. -/
def reg2017Published : Date := ⟨2017, 11, 1⟩

/-- Annex (Regulation 2017/1954, Art. 3, first paragraph): in force on the twentieth day. -/
def reg2017InForce : Date := entryIntoForce reg2017Published (some .twentiethDay)

/-- Annex: Regulation 2017/1954 entered into force on 21 November 2017 (the date of the
    consolidated version). -/
theorem reg2017InForce_eq : reg2017InForce = ⟨2017, 11, 21⟩ := by decide

/-! ## Art. 1(2): residence permit and third-country national -/

/-- Helper for Art. 1(2)(a)(iia) and (iii): a stay from `start` to `last` (both included) does
    not exceed `n` months. -/
def notExceedingMonths (start last : Date) (n : Nat) : Bool :=
  decide (last.toDays < (start.addMonths n).toDays)

/-- Helper for Art. 5, third indent: a stay from `start` to `last` lasts less than `n` months. -/
def lessThanMonths (start last : Date) (n : Nat) : Bool :=
  decide (last.toDays + 1 < (start.addMonths n).toDays)

/-- Helper for Arts. 1(2) and 5: a stay of less than `n` months does not exceed `n` months. -/
theorem lessThan_notExceeding (s l : Date) (n : Nat) (h : lessThanMonths s l n = true) :
    notExceedingMonths s l n = true := by
  simp only [lessThanMonths, notExceedingMonths, decide_eq_true_eq] at h ⊢
  omega

/-- Art. 1(2)(a): the kind of authorisation, for the exclusions of points (i), (ii), (iia). -/
inductive AuthKind where
  /-- Art. 1(2)(a)(i): a visa. -/
  | visa
  /-- Art. 1(2)(a)(ii): issued pending examination of a request for asylum. -/
  | pendingAsylum
  /-- Art. 1(2)(a)(ii): issued pending examination of an application for a residence permit. -/
  | pendingPermitApplication
  /-- Art. 1(2)(a)(ii): issued pending examination of an application for its extension. -/
  | pendingExtensionApplication
  /-- Art. 1(2)(a)(iia): issued in exceptional circumstances with a view to an extension of the
      authorised stay. -/
  | exceptionalExtension
  /-- Art. 1(2)(a): any other authorisation to stay. -/
  | ordinary
  deriving DecidableEq, Repr

/-- Art. 1(2)(a)(ii): the three kinds of permits issued pending examination. -/
def AuthKind.isPending : AuthKind → Bool
  | .pendingAsylum | .pendingPermitApplication | .pendingExtensionApplication => true
  | _ => false

/-- Art. 1(2)(a): an authorisation issued by a State to a person. -/
structure Authorisation where
  /-- Art. 1(2)(a): its kind. -/
  kind : AuthKind
  /-- Art. 1(2)(a): issued by the authorities of a Member State. -/
  issuedByMemberState : Bool := true
  /-- Art. 1(2)(a): it allows the person to stay legally on the territory. -/
  allowsLegalStay : Bool := true
  /-- Art. 1(2)(a)(iia) and (iii): first day of the authorised stay. -/
  validFrom : Date
  /-- Art. 1(2)(a)(iia) and (iii): last day of the authorised stay; `none` if unlimited. -/
  validUntil : Option Date := none
  /-- Art. 1(2)(a)(iii): the issuing State applies Art. 21 of the Schengen Convention. -/
  issuerAppliesArt21CISA : Bool := true
  deriving DecidableEq, Repr

/-- Helper for Art. 1(2)(a)(iia) and (iii): the authorised stay does not exceed `n` months. -/
def Authorisation.notExceeding (a : Authorisation) (n : Nat) : Bool :=
  match a.validUntil with
  | some l => notExceedingMonths a.validFrom l n
  | none => false

/-- Helper for Art. 5, third indent: the authorised stay is less than `n` months. -/
def Authorisation.lessThan (a : Authorisation) (n : Nat) : Bool :=
  match a.validUntil with
  | some l => lessThanMonths a.validFrom l n
  | none => false

/-- Art. 1(2)(a)(iia): exceptional extension with a maximum duration of one month. -/
def pointIIa (a : Authorisation) : Bool :=
  a.kind == .exceptionalExtension && a.notExceeding 1

/-- Art. 1(2)(a)(iii): a stay not exceeding six months authorised by a Member State that does
    not apply Art. 21 of the Schengen Convention. -/
def pointIII (a : Authorisation) : Bool :=
  !a.issuerAppliesArt21CISA && a.notExceeding 6

/-- Art. 1(2)(a)(i) to (iii): the authorisation falls under one of the exceptions. -/
def excluded (a : Authorisation) : Bool :=
  a.kind == .visa || a.kind.isPending || pointIIa a || pointIII a

/-- Art. 1(2)(a): the authorisation is a residence permit within the Regulation. -/
def isResidencePermit (a : Authorisation) : Bool :=
  a.issuedByMemberState && a.allowsLegalStay && !excluded a

/-- Art. 1(2)(a), read with C-540/22, paragraph 309: a residence permit allows a stay on the
    territory of the issuing Member State only. -/
def authorisesStayIn (issuer territory : String) : Bool := issuer == territory

/-- Art. 1(2)(a)(i): a visa is never a residence permit. -/
theorem visa_not_permit (a : Authorisation) (h : a.kind = .visa) :
    isResidencePermit a = false := by
  simp [isResidencePermit, excluded, h]

/-- Art. 1(2)(a)(ii) (ANAFE, C-606/10, paragraph 67): a permit issued pending examination is
    never a residence permit. -/
theorem pending_not_permit (a : Authorisation) (h : a.kind.isPending = true) :
    isResidencePermit a = false := by
  simp [isResidencePermit, excluded, h]

/-- Art. 1(2)(a)(iii): the exclusion of short stays only concerns States that do not apply
    Art. 21 of the Schengen Convention. -/
theorem pointIII_needs_nonSchengen (a : Authorisation) (h : a.issuerAppliesArt21CISA = true) :
    pointIII a = false := by
  simp [pointIII, h]

/-- Art. 1(2)(b): the person, for the definition of third-country national and Art. 5. -/
structure Holder where
  /-- Art. 1(2)(b): a citizen of the Union. -/
  unionCitizen : Bool := false
  /-- Art. 5, second indent: a national of Iceland, Liechtenstein or Norway. -/
  eeaEftaNational : Bool := false
  /-- Art. 5, first indent: relation to a Union citizen exercising free movement, if any. -/
  relativeOfMobileUnionCitizen : Option Person := none
  /-- Art. 5, second indent: relation to an EEA EFTA national exercising free movement. -/
  relativeOfMobileEeaNational : Option Person := none
  /-- Annex, field 10: relation to a Union citizen who has not exercised free movement. -/
  relativeOfStaticUnionCitizen : Option Person := none
  /-- Art. 5, third indent: exempt from the visa requirement. -/
  visaExempt : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(2)(b): a third-country national is any person who is not a Union citizen. -/
def thirdCountryNational (h : Holder) : Bool := !h.unionCitizen

/-- Helper for Art. 5 and Annex field 10: a family member within Art. 2(2) of Directive
    2004/38 (see `FamilyMembers.lean`). -/
def familyMemberOf : Option Person → Bool
  | some p => isFamilyMember p
  | none => false

/-- Art. 5: the Regulation does not apply to the person for this authorisation. -/
def art5Excluded (h : Holder) (a : Authorisation) : Bool :=
  familyMemberOf h.relativeOfMobileUnionCitizen
    || h.eeaEftaNational || familyMemberOf h.relativeOfMobileEeaNational
    || (h.visaExempt && a.lessThan 3)

/-- Arts. 1 and 5: the authorisation must be issued in the uniform format. -/
def uniformFormatRequired (h : Holder) (a : Authorisation) : Bool :=
  thirdCountryNational h && isResidencePermit a && !art5Excluded h a

/-- Art. 1(2)(b): a Union citizen never receives a permit under the Regulation. -/
theorem unionCitizen_excluded (h : Holder) (a : Authorisation) (hc : h.unionCitizen = true) :
    uniformFormatRequired h a = false := by
  simp [uniformFormatRequired, thirdCountryNational, hc]

/-- Art. 5, second indent: an EEA EFTA national is outside the Regulation. -/
theorem eea_excluded (h : Holder) (a : Authorisation) (he : h.eeaEftaNational = true) :
    uniformFormatRequired h a = false := by
  simp [uniformFormatRequired, art5Excluded, he]

/-- Art. 5, first indent: a family member (Art. 2(2) of Directive 2004/38) of a Union citizen
    exercising free movement is outside the Regulation. -/
theorem freeMovementFamily_excluded (h : Holder) (a : Authorisation) (p : Person)
    (hp : h.relativeOfMobileUnionCitizen = some p) (hf : isFamilyMember p = true) :
    uniformFormatRequired h a = false := by
  simp [uniformFormatRequired, art5Excluded, familyMemberOf, hp, hf]

/-- Art. 1(2)(a)(i): a visa never triggers the uniform format. -/
theorem visa_no_format (h : Holder) (a : Authorisation) (hv : a.kind = .visa) :
    uniformFormatRequired h a = false := by
  simp [uniformFormatRequired, visa_not_permit a hv]

/-- Art. 5, third indent, and Art. 1(2): adding a requirement can only remove persons from
    the scope (the format is required only if the authorisation is a residence permit). -/
theorem required_imp_permit (h : Holder) (a : Authorisation)
    (hr : uniformFormatRequired h a = true) : isResidencePermit a = true := by
  simp only [uniformFormatRequired, Bool.and_eq_true] at hr
  exact hr.1.2

/-! ## Art. 1(1) and the Annex: the card -/

/-- Art. 1(1) and Annex (a): the physical format of the document. -/
inductive CardFormat where
  /-- Art. 1(1): stand-alone card in ID 1 format (ISO/IEC 7810). -/
  | id1
  /-- Art. 1(1): stand-alone card in ID 2 format. -/
  | id2
  /-- Art. 9, fifth paragraph: the former sticker form. -/
  | sticker
  deriving DecidableEq, Repr

/-- Annex: the version of the Annex that governs the design. -/
inductive AnnexVersion where
  /-- Annex as replaced by Regulation 380/2008 (ID 1 or ID 2 cards). -/
  | v2008
  /-- Annex as replaced by Regulation 2017/1954 (ID-1 card). -/
  | v2017
  deriving DecidableEq, Repr

/-- Art. 1(1): a stand-alone document in ID 1 or ID 2 format. -/
def art1Format : CardFormat → Bool
  | .id1 | .id2 => true
  | .sticker => false

/-- Annex (a): the format required by each version of the Annex. -/
def annexFormat : AnnexVersion → CardFormat → Bool
  | .v2008, f => art1Format f
  | .v2017, f => f == .id1

/-- Art. 1(1) and Annex (a): the 2017 Annex is stricter than Art. 1(1). -/
theorem annex2017_imp_art1 (f : CardFormat) (h : annexFormat .v2017 f = true) :
    art1Format f = true := by
  cases f <;> simp_all [annexFormat, art1Format]

/-- Art. 1(1) and Annex (a): counterexample, an ID 2 card meets Art. 1(1) but not the 2017
    Annex. -/
theorem id2_not_2017 : art1Format .id2 = true ∧ annexFormat .v2017 .id2 = false := by decide

/-- Annex (a): the numbered fields of the card (front 1 to 15, reverse 16 to 22). -/
inductive Field where
  /-- Annex field 1: three-letter country code. -/
  | countryCode
  /-- Annex field 2: e-MRTD symbol in optically variable colouring. -/
  | eMRTDSymbol
  /-- Annex field 3.1: title 'Residence Permit' in the issuing State's language(s). -/
  | title
  /-- Annex field 3.2: the title repeated in other official languages. -/
  | titleOtherLanguage
  /-- Annex field 4.1: document number. -/
  | documentNumber
  /-- Annex field 4.2: repetition of the document number. -/
  | documentNumberRepeat
  /-- Annex field 5: card access number. -/
  | cardAccessNumber
  /-- Annex field 6: name. -/
  | name
  /-- Annex field 7: sex. -/
  | sex
  /-- Annex field 8: nationality. -/
  | nationality
  /-- Annex field 9: date of birth. -/
  | dateOfBirth
  /-- Annex field 10: type of permit. -/
  | permitType
  /-- Annex field 11: expiry date of the document. -/
  | expiryDate
  /-- Annex field 12: remarks on the front. -/
  | remarksFront
  /-- Annex field 13: identity photograph secured by a DOVID. -/
  | photo
  /-- Annex field 14: signature of the holder. -/
  | signature
  /-- Annex field 15: DOVID for portrait protection. -/
  | portraitDOVID
  /-- Annex field 16: remarks on the reverse. -/
  | remarksReverse
  /-- Annex field 16.1: date and place of issue or issuing authority. -/
  | issueDatePlace
  /-- Annex field 16.2: place of birth. -/
  | placeOfBirth
  /-- Annex field 16.3: optional production information. -/
  | productionInfo
  /-- Annex field 17: machine-readable zone. -/
  | machineReadableZone
  /-- Annex field 18: national emblem. -/
  | nationalEmblem
  /-- Annex field 19: background text in the machine-readable zone. -/
  | mrzBackgroundText
  /-- Annex field 20 and Art. 4a: RF chip as storage medium. -/
  | rfChip
  /-- Annex field 21: optional transparent window. -/
  | transparentWindow
  /-- Annex field 22: optional transparent border. -/
  | transparentBorder
  deriving DecidableEq, Repr

/-- Annex (a): fields 16.3, 21 and 22 are optional; all others must be on the card. -/
def Field.mandatory : Field → Bool
  | .productionInfo | .transparentWindow | .transparentBorder => false
  | _ => true

/-- Annex (a): all fields, in the order of the Annex. -/
def allFields : List Field :=
  [.countryCode, .eMRTDSymbol, .title, .titleOtherLanguage, .documentNumber,
   .documentNumberRepeat, .cardAccessNumber, .name, .sex, .nationality, .dateOfBirth,
   .permitType, .expiryDate, .remarksFront, .photo, .signature, .portraitDOVID,
   .remarksReverse, .issueDatePlace, .placeOfBirth, .productionInfo, .machineReadableZone,
   .nationalEmblem, .mrzBackgroundText, .rfChip, .transparentWindow, .transparentBorder]

/-- Annex (a): the mandatory fields. -/
def mandatoryFields : List Field := allFields.filter Field.mandatory

/-- Annex (a): 24 mandatory fields and 3 optional ones. -/
theorem mandatoryFields_length : mandatoryFields.length = 24 ∧ allFields.length = 27 := by
  decide

/-- Annex field 20: where a contact chip for national use sits. -/
inductive Side where
  /-- Annex field 20: front of the card. -/
  | front
  /-- Annex field 20: reverse of the card. -/
  | reverse
  deriving DecidableEq, Repr

/-- Annex: the features of a card relevant to the 2017 Annex. -/
structure Card where
  /-- Art. 1(1) and Annex (a): format. -/
  format : CardFormat
  /-- Annex (a): the fields on the card. -/
  fields : List Field
  /-- Annex field 3.2: number of other official languages repeating the title. -/
  titleOtherLanguages : Nat
  /-- Annex, headings 6 to 12: languages of the issuing Member State used. -/
  headingOwnLanguages : Nat := 1
  /-- Annex, headings 6 to 12: other official languages added. -/
  headingExtraLanguages : Nat := 0
  /-- Annex field 11 and footnote 6: expiry written as dd/mm/yyyy, not in words. -/
  expiryAsDate : Bool := true
  /-- Annex (c): polycarbonate or equivalent synthetic polymer lasting at least 10 years. -/
  polycarbonate : Bool := true
  /-- Annex (d): background offset, UV-fluorescent and rainbow printing. -/
  printingTechniques : Bool := true
  /-- Annex (d): security design of the front distinguishable from the back. -/
  frontBackDistinct : Bool := true
  /-- Annex (f): upgraded DOVID on the front. -/
  upgradedDOVID : Bool := true
  /-- Annex (g): personalisation by laser engraving or equivalent secure technology. -/
  laserPersonalisation : Bool := true
  /-- Annex field 20: contact chip for national use, if any, and its side. -/
  contactChip : Option Side := none
  /-- Annex field 20: the contact chip complies with ISO standards and does not interfere. -/
  contactChipIsoNoInterference : Bool := true
  /-- Annex (h): additional national security features. -/
  nationalFeatures : List String := []
  deriving DecidableEq, Repr

/-- Annex (a): all mandatory fields are on the card. -/
def Card.hasMandatoryFields (c : Card) : Bool := mandatoryFields.all (c.fields.contains ·)

/-- Annex (e): the document number in more than one position (fields 4.1 and 4.2). -/
def Card.numberingOk (c : Card) : Bool :=
  c.fields.contains .documentNumber && c.fields.contains .documentNumberRepeat

/-- Annex field 3.2: at least one, at most two other official languages. -/
def Card.titleLanguagesOk (c : Card) : Bool :=
  decide (1 ≤ c.titleOtherLanguages) && decide (c.titleOtherLanguages ≤ 2)

/-- Annex, headings 6 to 12: at most one other official language, and then at most two
    languages in total. -/
def Card.headingLanguagesOk (c : Card) : Bool :=
  c.headingExtraLanguages == 0
    || (c.headingExtraLanguages == 1 && decide (c.headingOwnLanguages + 1 ≤ 2))

/-- Annex field 20: a contact chip must be on the reverse and comply with ISO standards. -/
def Card.contactChipOk (c : Card) : Bool :=
  match c.contactChip with
  | none => true
  | some .reverse => c.contactChipIsoNoInterference
  | some .front => false

/-- Annex (h): every national security feature is on the list adopted under Art. 2(1)(f). -/
def Card.nationalFeaturesOk (art2fList : List String) (c : Card) : Bool :=
  c.nationalFeatures.all (art2fList.contains ·)

/-- Art. 1(1) and the Annex as replaced by Regulation 2017/1954: the card complies. -/
def annex2017Compliant (art2fList : List String) (c : Card) : Bool :=
  annexFormat .v2017 c.format && c.hasMandatoryFields && c.numberingOk
    && c.titleLanguagesOk && c.headingLanguagesOk && c.expiryAsDate && c.polycarbonate
    && c.printingTechniques && c.frontBackDistinct && c.upgradedDOVID
    && c.laserPersonalisation && c.contactChipOk && c.nationalFeaturesOk art2fList

/-- Annex (a): a compliant card is an ID-1 card. -/
theorem compliant_is_id1 (l : List String) (c : Card) (h : annex2017Compliant l c = true) :
    c.format = .id1 := by
  simp only [annex2017Compliant, Bool.and_eq_true] at h
  have hf := h.1.1.1.1.1.1.1.1.1.1.1.1
  cases hc : c.format <;> simp_all [annexFormat]

/-- Annex field 11, footnote 6: an expiry date in words ('unlimited') makes the card
    non-compliant. -/
theorem expiry_in_words_fails (l : List String) (c : Card) (h : c.expiryAsDate = false) :
    annex2017Compliant l c = false := by
  simp [annex2017Compliant, h]

/-- Annex field 10: the entries about Directive 2004/38. -/
inductive Field10Entry where
  /-- Annex field 10: 'family member'. -/
  | familyMember
  /-- Annex field 10: 'beneficiary under Article 3(2) of Directive 2004/38/EC'. -/
  | art3_2Beneficiary
  deriving DecidableEq, Repr

/-- Annex field 10: the 'family member' entry is required for a family member of a Union
    citizen who has not exercised free movement. -/
def familyMemberEntryRequired (h : Holder) : Bool := familyMemberOf h.relativeOfStaticUnionCitizen

/-- Annex field 10: the Art. 3(2) entry may be made for a person within Art. 3(2) of Directive
    2004/38 (status `facilitated`). -/
def art3_2EntryAllowed (h : Holder) : Bool :=
  match h.relativeOfMobileUnionCitizen with
  | some p => status p == .facilitated
  | none => false

/-- Annex field 10: the entries made comply. -/
def field10Ok (h : Holder) (entries : List Field10Entry) : Bool :=
  (!familyMemberEntryRequired h || entries.contains .familyMember)
    && (!entries.contains .art3_2Beneficiary || art3_2EntryAllowed h)

/-- Annex field 10: the Art. 3(2) entry is optional, never required. -/
theorem art3_2_optional (h : Holder) (hf : familyMemberEntryRequired h = false) :
    field10Ok h [] = true := by
  simp [field10Ok, hf]

/-- Art. 5a: use of the uniform format for other purposes. -/
def otherUseAllowed (noConfusionPossible purposeIndicated : Bool) : Bool :=
  noConfusionPossible && purposeIndicated

/-! ## Arts. 4, 4a and 4b: biometrics -/

/-- Art. 4b: the facts of the capture of biometric identifiers. -/
structure Capture where
  /-- Art. 4b: age in completed years on the day of capture. -/
  ageYears : Nat
  /-- Art. 4b, last sentence: fingerprinting is physically impossible. -/
  fingerprintingImpossible : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4b: age in completed years on day `d` of a person born on `birth`. -/
def ageOn (birth d : Date) : Nat :=
  if birth.month * 100 + birth.day ≤ d.month * 100 + d.day then d.year - birth.year
  else d.year - birth.year - 1

/-- Art. 4b: the capture on day `d` of a person born on `birth`. -/
def Capture.ofDates (birth d : Date) (impossible : Bool := false) : Capture :=
  ⟨ageOn birth d, impossible⟩

/-- Art. 4b: the facial image (photograph) is always taken. -/
def facialImageRequired (_ : Capture) : Bool := true

/-- Art. 4b: the capture of the two fingerprints is compulsory as of six years of age, unless
    fingerprinting is physically impossible. -/
def fingerprintsCompulsory (c : Capture) : Bool :=
  decide (6 ≤ c.ageYears) && !c.fingerprintingImpossible

/-- Art. 4b: number of fingerprints that must be taken. -/
def requiredFingerprints (c : Capture) : Nat := if fingerprintsCompulsory c then 2 else 0

/-- Art. 4b: a child under six never needs to give fingerprints. -/
theorem child_under_six_no_fingerprints (c : Capture) (h : c.ageYears < 6) :
    fingerprintsCompulsory c = false := by
  have : ¬ 6 ≤ c.ageYears := by omega
  simp [fingerprintsCompulsory, this]

/-- Art. 4b: a child under six is required to give zero fingerprints. -/
theorem child_under_six_zero (c : Capture) (h : c.ageYears < 6) : requiredFingerprints c = 0 := by
  simp [requiredFingerprints, child_under_six_no_fingerprints c h]

/-- Helper for Art. 4b: a person born less than six calendar years before the capture year is
    under six. -/
theorem ageOn_lt_six (b d : Date) (h : d.year < b.year + 6) : ageOn b d < 6 := by
  unfold ageOn
  split <;> omega

/-- Art. 4b: a child captured in a year before the sixth calendar year after birth never needs
    fingerprints. -/
theorem young_child_no_fingerprints (b d : Date) (imp : Bool) (h : d.year < b.year + 6) :
    fingerprintsCompulsory (Capture.ofDates b d imp) = false :=
  child_under_six_no_fingerprints _ (ageOn_lt_six b d h)

/-- Art. 4b, last sentence: physical impossibility exempts at any age. -/
theorem impossible_exempt (c : Capture) (h : c.fingerprintingImpossible = true) :
    fingerprintsCompulsory c = false := by
  simp [fingerprintsCompulsory, h]

/-- Art. 4b: the obligation is monotone in age: once compulsory it stays compulsory. -/
theorem fingerprints_mono (c : Capture) (k : Nat) (h : fingerprintsCompulsory c = true) :
    fingerprintsCompulsory { c with ageYears := c.ageYears + k } = true := by
  simp only [fingerprintsCompulsory, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨by omega, h.2⟩

/-- Art. 4b: non-vacuity, a six-year-old who can be fingerprinted must give fingerprints. -/
theorem six_compulsory : fingerprintsCompulsory ⟨6, false⟩ = true := by decide

/-- Art. 4a: the content of the storage medium. -/
structure Chip where
  /-- Art. 4a: facial image stored. -/
  facialImage : Bool
  /-- Art. 4a: number of fingerprint images stored. -/
  fingerprints : Nat
  /-- Art. 4a: interoperable formats. -/
  interoperable : Bool := true
  /-- Art. 4a: data secured (integrity, authenticity, confidentiality). -/
  secured : Bool := true
  /-- Art. 4, second paragraph: national data logically separated from the biometric data. -/
  nationalDataSeparated : Bool := true
  deriving DecidableEq, Repr

/-- Arts. 4a and 4b: fingerprints on the chip: two if compulsory, none if impossible, zero or
    two for a child under six (national practice). -/
def chipFingerprintsOk (c : Capture) (n : Nat) : Bool :=
  if c.fingerprintingImpossible then n == 0
  else if fingerprintsCompulsory c then n == 2
  else n == 0 || n == 2

/-- Arts. 4 and 4a: the storage medium complies for this holder. -/
def chipCompliant (c : Capture) (chip : Chip) : Bool :=
  chip.facialImage && chip.interoperable && chip.secured && chip.nationalDataSeparated
    && chipFingerprintsOk c chip.fingerprints

/-- Arts. 4a and 4b: a chip without fingerprints is always acceptable for a child under six. -/
theorem child_chip_without_fingerprints (c : Capture) (h : c.ageYears < 6) :
    chipFingerprintsOk c 0 = true := by
  unfold chipFingerprintsOk
  rw [child_under_six_no_fingerprints c h]
  by_cases hi : c.fingerprintingImpossible <;> simp [hi]

/-- Arts. 4a and 4b: where fingerprints are compulsory, a chip without them fails. -/
theorem compulsory_needs_two (c : Capture) (h : fingerprintsCompulsory c = true) :
    chipFingerprintsOk c 0 = false := by
  have hi : c.fingerprintingImpossible = false := by
    simp only [fingerprintsCompulsory, Bool.and_eq_true, Bool.not_eq_true'] at h
    exact h.2
  simp [chipFingerprintsOk, hi, h]

/-- Art. 4, third paragraph: the purposes for which the biometric features are used. -/
inductive BiometricUse where
  /-- Art. 4(a): verifying the authenticity of the document. -/
  | authenticity
  /-- Art. 4(b): verifying the identity of the holder. -/
  | identity
  /-- Any other purpose (for example searches in databases). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 4, third paragraph: the use is allowed; identity checks only by directly available
    comparable features where national law requires the permit to be produced. -/
def biometricUseAllowed (u : BiometricUse) (productionRequired directComparison : Bool) :
    Bool :=
  match u with
  | .authenticity => true
  | .identity => productionRequired && directComparison
  | .other => false

/-- Art. 4, second paragraph: the kinds of machine-readable data on the card or chip. -/
inductive MRData where
  /-- Art. 4: data provided for in the Regulation or its Annex. -/
  | provided
  /-- Art. 4: data mentioned in the related travel document under national law. -/
  | inTravelDocument
  /-- Art. 4: data for e-services (e-government, e-business) and national provisions. -/
  | eServices
  /-- Any other data. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 4, second paragraph: machine-readable data allowed, e-services data only if logically
    separated from the biometric data. -/
def mrDataAllowed (separated : Bool) : MRData → Bool
  | .provided | .inTravelDocument => true
  | .eServices => separated
  | .other => false

/-- Art. 4, first paragraph: the holder's request about an incorrect or unlawful particular is
    to be granted (correction or deletion). -/
def correctionGranted (particularIncorrect : Bool) : Bool := particularIncorrect

/-! ## Arts. 2, 3, 6 and 7: specifications and committee -/

/-- Art. 2(1)(a) to (f) and Art. 2(2): the matters of the additional specifications. -/
inductive SpecArea where
  /-- Art. 2(1)(a): security features and anti-forgery standards. -/
  | securityFeatures
  /-- Art. 2(1)(b): technical processes for filling in. -/
  | fillingProcesses
  /-- Art. 2(1)(c): other rules for filling in. -/
  | fillingRules
  /-- Art. 2(1)(d): storage medium of the biometric features. -/
  | storageMedium
  /-- Art. 2(1)(e): quality of the facial image and fingerprints. -/
  | biometricQuality
  /-- Art. 2(1)(f): exhaustive list of national security features. -/
  | nationalFeatureList
  /-- Art. 2(2): the colours. -/
  | colours
  deriving DecidableEq, Repr

/-- Arts. 2, 6 and 7(2): the procedure for every specification (regulatory procedure of
    Decision 1999/468 as referred to in Art. 7(2)). -/
inductive Procedure where
  /-- Art. 7(2): Arts. 5 and 7 of Decision 1999/468. -/
  | regulatory1999_468
  deriving DecidableEq, Repr

/-- Arts. 2 and 6: every specification area is adopted by the Art. 7(2) procedure. -/
def procedureFor (_ : SpecArea) : Procedure := .regulatory1999_468

/-- Art. 7(2), second subparagraph: the period of Art. 5(6) of Decision 1999/468, two months,
    from a start date given as input; returns the day number of its last day. -/
def councilPeriodLastDay (start : Date) : Nat := Period.lastDay start (.months 2)

/-- Art. 3, first paragraph: who may have access to the specifications. -/
inductive Accessor where
  /-- Art. 3: a printing body designated by a Member State. -/
  | designatedPrintingBody
  /-- Art. 3: a person duly authorised by a Member State or the Commission. -/
  | authorisedPerson
  /-- Anyone else. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3, first paragraph: access to the specifications, which may be declared secret. -/
def specsAccessible (secret : Bool) (a : Accessor) : Bool :=
  !secret || a != .other

/-- Art. 3, second paragraph: designations as (Member State, printing body) pairs; each Member
    State has exactly one body. -/
def designationOk (ds : List (String × String)) (ms : String) : Bool :=
  (ds.filter (·.1 == ms)).length == 1

/-- Art. 3: secret specifications are closed to the public. -/
theorem secret_closed : specsAccessible true .other = false := by decide

/-! ## Art. 9 and Regulation 2017/1954: application dates -/

/-- Art. 9: the adoption dates of the specifications (parameters). -/
structure SpecDates where
  /-- Art. 9, first paragraph: adoption of the security features of Art. 2(1)(a). -/
  securityFeatures : Date
  /-- Art. 9, third paragraph: adoption of the facial image measures of Art. 2(1)(d), (e). -/
  facialImage : Date
  /-- Art. 9, third paragraph: adoption of the fingerprint measures of Art. 2(1)(d), (e). -/
  fingerprints : Date
  deriving DecidableEq, Repr

/-- Art. 9, first paragraph: the uniform format is issued no later than one year after the
    adoption of the security features (last day, as a day number). -/
def uniformFormatDeadline (s : SpecDates) : Nat := Period.lastDay s.securityFeatures (.years 1)

/-- Art. 9, third paragraph: storage of the facial image at the latest two years after. -/
def facialStorageDeadline (s : SpecDates) : Nat := Period.lastDay s.facialImage (.years 2)

/-- Art. 9, third paragraph: storage of the fingerprints at the latest three years after. -/
def fingerprintStorageDeadline (s : SpecDates) : Nat := Period.lastDay s.fingerprints (.years 3)

/-- Art. 9, fifth paragraph: the sticker form may still be issued for two years after the
    adoption of the facial image specifications. -/
def stickerAllowed (s : SpecDates) (issue : Date) : Bool :=
  decide (issue.toDays ≤ Period.lastDay s.facialImage (.years 2))

/-- Art. 9, fourth and sixth paragraphs: a permit already issued stays valid unless the Member
    State decides otherwise. -/
def earlierPermitValid (memberStateRevokes : Bool) : Bool := !memberStateRevokes

/-- Art. 9: the sticker form ends with the facial image storage deadline. -/
theorem sticker_until_facial (s : SpecDates) (issue : Date) :
    stickerAllowed s issue = decide (issue.toDays ≤ facialStorageDeadline s) := rfl

/-- Regulation 2017/1954, Art. 3, second paragraph: the latest date for applying the new
    Annex, 15 months after the adoption of the specifications of Art. 2. -/
def newDesignDeadline (specs : Date) : Date := specs.addMonths 15

/-- Regulation 2017/1954, Art. 2: last day on which the previous design may be issued, six
    months after the date of Art. 3, second paragraph. -/
def oldDesignLastIssue (specs : Date) : Date := (newDesignDeadline specs).addMonths 6

/-- Regulation 2017/1954, Arts. 2 and 3, and Annex: the design allowed on the issue date. -/
def designAllowed (specs issue : Date) : AnnexVersion → Bool
  | .v2008 => decide (issue ≤ oldDesignLastIssue specs)
  | .v2017 => decide (reg2017InForce ≤ issue) && decide (specs ≤ issue)

/-- Regulation 2017/1954, Art. 2: the old design can be issued up to the 15-month deadline
    and beyond. -/
theorem old_design_until_deadline (specs issue : Date) (hs : specs.Valid)
    (h : issue ≤ newDesignDeadline specs) : designAllowed specs issue .v2008 = true := by
  have hv : (newDesignDeadline specs).Valid := Date.addMonths_valid hs 15
  have h2 := Date.toDays_le_addMonths hv 6
  have h' : issue.toDays ≤ (newDesignDeadline specs).toDays := h
  simp only [designAllowed, oldDesignLastIssue]
  exact decide_eq_true (show issue.toDays ≤ ((newDesignDeadline specs).addMonths 6).toDays by
    omega)

/-- Regulation 2017/1954, Art. 3, and the Annex: no gap, after the specifications and the
    entry into force one design is always available. -/
theorem new_design_available (specs issue : Date) (h1 : reg2017InForce ≤ issue)
    (h2 : specs ≤ issue) : designAllowed specs issue .v2017 = true := by
  simp [designAllowed, h1, h2]

/-- Regulation 2017/1954, Art. 2: after the six-month tail, only the new design. -/
theorem only_new_after_tail (specs issue : Date) (h : oldDesignLastIssue specs < issue) :
    designAllowed specs issue .v2008 = false := by
  have h' : ¬ issue.toDays ≤ (oldDesignLastIssue specs).toDays := by
    have : (oldDesignLastIssue specs).toDays < issue.toDays := h
    omega
  simp only [designAllowed, decide_eq_false_iff_not]
  exact h'

/-- Regulation 2017/1954, Arts. 2 and 3: counterexample, six months after the 15-month date
    is not always 21 months after the adoption (31 August 2018: 30 May 2020, not 31 May). -/
theorem sixAfterFifteen_ne_twentyOne :
    oldDesignLastIssue ⟨2018, 8, 31⟩ = ⟨2020, 5, 30⟩ ∧
      (Date.addMonths ⟨2018, 8, 31⟩ 21) = ⟨2020, 5, 31⟩ := by decide

/-! ## Other uses, implementing measures, committee and recognition (Arts. 5a to 8) -/

/-- Art. 5a: a card in the uniform format used for another purpose must be distinguishable from
    the residence permit and state its purpose. -/
def otherUseLawful (confusionExcluded purposeIndicated : Bool) : Bool :=
  confusionExcluded && purposeIndicated

theorem otherUse_needs_purpose (c : Bool) : otherUseLawful c false = false := by
  cases c <;> rfl

/-- Art. 6: implementing measures under the regulatory procedure of Art. 7(2). Art. 7(1): the
    committee of Art. 6(2) of Regulation 1683/95 (uniform visa format). Art. 7(2): Arts. 5 and 7
    of Decision 1999/468/EC, the Council period of Art. 5(6) being two months. Art. 7(3): the
    committee adopts its rules of procedure. -/
def councilPeriodMonths : Nat := 2

/-- Art. 7(2): where the committee is not in favour and the matter goes to the Council, the
    Commission adopts unless the Council opposes within two months of referral. -/
def measureAdopted (committeeInFavour : Bool) (councilOpposedWithin : Bool) : Bool :=
  committeeInFavour || !councilOpposedWithin

/-- Art. 8: the Regulation does not affect Member States' powers on recognition of States and
    territorial entities, or on their own passports, identity and travel documents: whether a
    Member State recognises an entity is decided by that State alone. -/
def recognises (nationalDecision : Bool) (_uniformFormatIssued : Bool) : Bool := nationalDecision

theorem recognition_unaffected (n a b : Bool) : recognises n a = recognises n b := rfl

end EuLaw.Citizenship.ResidencePermitFormat
