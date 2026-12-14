import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Social.ProfessionalQualifications

/-!
# Directive 98/5/EC: establishment of lawyers

Directive 98/5/EC of the European Parliament and of the Council of 16 February 1998 to facilitate
practice of the profession of lawyer on a permanent basis in a Member State other than that in
which the qualification was obtained, OJ L 77, 14.3.1998, p. 36,
ELI <http://data.europa.eu/eli/dir/1998/5/oj>, CELEX 31998L0005. Text used: the latest CELLAR
consolidated version 01998L0005-20130701, retrieved on 11 December 2026. It includes the
amendments to the list of titles of Art. 1(2)(a) made by the 2003 Act of Accession, by Council
Directive 2006/100/EC (Bulgaria and Romania) and by Council Directive 2013/25/EU (Croatia); CELLAR
records no later amending act. No proposal amending the Directive is modelled.

Directive 89/48/EEC, to which Art. 10 refers, was repealed by Directive 2005/36/EC, whose Art. 62
reads references to it as references to Directive 2005/36/EC; the conditions of Art. 4(1)(b) of
Directive 89/48/EEC (adaptation period or aptitude test) are now the compensation measures of
Art. 14 of Directive 2005/36/EC, modelled in `EuLaw.Social.ProfessionalQualifications` and reused
here.

## Checked figures and rules

* Art. 1: purpose (1(1)); lawyer, home and host Member State, home-country professional title,
  grouping, relevant professional title (1(2)); 42 titles for 28 States in the consolidated list
  (1(2)(a)); self-employed and salaried lawyers (1(3)); provision of services excluded, it falls
  under Directive 77/249/EEC (1(4)).
* Art. 2: right to pursue on a permanent basis, under the home-country title, the activities of
  Art. 5; integration is governed by Art. 10.
* Art. 3: registration with the host competent authority on presentation of a certificate of
  registration with the home authority (3(1), (2)); the host may require that the certificate,
  when presented by the home authority, be not more than three months old (3(2)); United Kingdom
  and Ireland authorities (3(3)); publication of names (3(4)).
* Art. 4: use of the home title in an official language of the home State, intelligibly and
  without confusion (4(1)); optional indication of the home professional body and of the host
  registration (4(2)).
* Art. 5: same activities as a host lawyer, including advice on home, Community, international
  and host law (5(1)); possible exclusion from deeds on estates and interests in land (5(2));
  representation in conjunction with a local lawyer, specific rules for supreme courts (5(3)).
* Art. 6: host rules of professional conduct (6(1)); right to vote in the professional
  associations (6(2)); professional indemnity insurance or guarantee fund, exemption for
  equivalent home cover, top-up for partial equivalence (6(3)).
* Art. 7: host procedure, penalties and remedies (7(1)); information of the home authority
  before disciplinary proceedings (7(2)); withdrawal of the home authorisation leads to the same
  prohibition in the host State (7(5)).
* Art. 8: salaried practice to the extent permitted to host lawyers.
* Art. 9: reasons and judicial remedy for refusals and cancellations of registration and for
  disciplinary measures.
* Art. 10: exemption from compensation measures after at least three years of effective and
  regular activity in host law including Community law (10(1)); recognition of the diploma at
  any time (10(2)); at least three years in the host State but less in host law, assessed by an
  interview (10(3)); refusal on public policy (10(4)); use of both titles after admission (10(6)).
* Art. 11: branch of a home grouping (11(1)); access to joint practice (11(2), (3)); information
  on the grouping (11(4)); groupings with non-lawyers (11(5)).
* Art. 12: name of the grouping, legal form and names of members.
* Arts. 14 and 16: designation of authorities and transposition by 14 March 2000.
* Art. 15: Commission report at the latest ten years after entry into force.
* Art. 17: entry into force on the date of publication, 14 March 1998.

## Case law (operative parts read on CELLAR in this run)

* Case C-168/98 Luxembourg v Parliament and Council (judgment of 7 November 2000): the action for
  annulment of the Directive is dismissed (point 1 of the operative part).
* Case C-506/04 Wilson (judgment of 19 September 2006): Art. 9 precludes an appeal procedure in
  which a refusal of registration is challenged at first instance before a body composed
  exclusively of host lawyers and on appeal before a body composed for the most part of such
  lawyers, where the supreme court reviews only the law (point 1); Art. 3 precludes a prior
  examination of proficiency in the host languages (point 2). Paras. 66 and 67: the certificate
  of home registration is the only condition of registration.
* Case C-431/17 Monachos Eirinaios (judgment of 7 May 2019): Art. 3(2) precludes national
  legislation that refuses registration to a monk registered as a lawyer in the home State on the
  ground of an incompatibility under host law; paras. 26, 27 and 34: the conditions of
  registration are fully harmonised.

## Not modelled

Art. 7(3) and (4), Art. 10(5) and Art. 13 are compliance checks only. The detailed proof of Art. 10(1)(a) and (b) and the assessment of Art. 10(3)(a)
are inputs.

## Assumptions

* Art. 1(2)(a): the consolidated text still lists the United Kingdom. The United Kingdom left the
  Union on 1 February 2020 and Union law applied to it until the end of the transition period on
  31 December 2020 (Withdrawal Agreement, not read in this run); UK titles count until that date.
  The titles of the 2004, 2007 and 2013 accession States count from the date of accession; the
  others from the entry into force of the Directive.
* Art. 1(2)(a): the Bulgarian title is written in the consolidated text with a Latin capital A;
  it is read as the Cyrillic "Адвокат".
* Art. 3(2): the three months are counted from the date of issue of the certificate with
  Regulation 1182/71 (Art. 3(2)(c), with the extension of Art. 3(4)). The option covers only a
  certificate presented by the home authority, as the text says; a certificate presented by the
  lawyer himself is not subject to it.
* Art. 3, after Wilson and Monachos Eirinaios: any further national condition (a language test,
  an incompatibility of status, a test of knowledge) is ignored by the registration rule.
* Art. 5(2): the host option applies only where the host authorises a prescribed category of
  lawyers to prepare the deeds and the home State reserves them to other professions; both are
  inputs.
* Art. 5(3): the supreme court rules of the second subparagraph take precedence over the
  conjunction requirement before a supreme court.
* Art. 9: `courtOrTribunal` stands for a remedy before a court or tribunal under domestic law; the
  Wilson pattern is non-compliant whatever that flag says.
* Art. 10: durations are whole months of effective and regular activity; three years are 36
  months; activity in host law is part of the activity in the host State (`wellFormed`).
* Art. 10(3) is read as applying only when the period in host law is less than three years (the
  text says "for a lesser period"); Art. 10(1) and (3) are therefore exclusive.
* Art. 10(4) is applied to the exemptions of Art. 10(1) and (3); the recognition of the diploma
  under Art. 10(2) is governed by Directive 2005/36/EC, under which a lawyer's profession requires
  precise knowledge of national law, so the host stipulates the compensation measure
  (Art. 14(3), first subparagraph, of Directive 2005/36/EC).
* Art. 15: "ten years at the latest from the entry into force" is read as 120 calendar months
  from 14 March 1998.
-/

namespace EuLaw.InternalMarket.LawyersEstablishment

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Arts. 14 to 17) -/

/-- Art. 17: publication in OJ L 77 of 14 March 1998. -/
def published : Date := ⟨1998, 3, 14⟩

/-- Art. 17: the Directive enters into force on the date of its publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayOfPublication)

/-- Art. 16(1): transposition by 14 March 2000. -/
def transpositionDeadline : Date := ⟨2000, 3, 14⟩

/-- Art. 14: designation of the competent authorities by 14 March 2000. -/
def designationDeadline : Date := ⟨2000, 3, 14⟩

/-- Art. 15: Commission report at the latest ten years after entry into force. -/
def reportDeadline : Date := entryIntoForce.addMonths 120

/-- Art. 17: the Directive entered into force on 14 March 1998. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨1998, 3, 14⟩ := rfl

/-- Art. 15: the report was due by 14 March 2008. -/
theorem reportDeadline_eq : reportDeadline = ⟨2008, 3, 14⟩ := by decide

/-- Arts. 14, 16 and 17: transposition came two years after entry into force, and the report
    after transposition. -/
theorem dates_in_order :
    entryIntoForce < transpositionDeadline ∧ transpositionDeadline < reportDeadline := by decide

/-! ## Definitions (Art. 1) -/

/-- Art. 1(2)(a): the States whose titles are listed in the consolidated text. -/
inductive Country where
  | BE | BG | CZ | DK | DE | EE | EL | ES | FR | HR | IE | IT | CY | LV | LT | LU | HU | MT
  | NL | AT | PL | PT | RO | SI | SK | FI | SE | UK
  deriving Repr, DecidableEq

/-- Art. 1(2)(a): all listed States. -/
def allCountries : List Country :=
  [.BE, .BG, .CZ, .DK, .DE, .EE, .EL, .ES, .FR, .HR, .IE, .IT, .CY, .LV, .LT, .LU, .HU, .MT,
   .NL, .AT, .PL, .PT, .RO, .SI, .SK, .FI, .SE, .UK]

/-- Art. 1(2)(a): the professional titles of each State. -/
def titles : Country → List String
  | .BE => ["Avocat", "Advocaat", "Rechtsanwalt"]
  | .BG => ["Адвокат"]
  | .CZ => ["Advokát"]
  | .DK => ["Advokat"]
  | .DE => ["Rechtsanwalt"]
  | .EE => ["Vandeadvokaat"]
  | .EL => ["Δικηγόρος"]
  | .ES => ["Abogado", "Advocat", "Avogado", "Abokatu"]
  | .FR => ["Avocat"]
  | .HR => ["Odvjetnik", "Odvjetnica"]
  | .IE => ["Barrister", "Solicitor"]
  | .IT => ["Avvocato"]
  | .CY => ["Δικηγόρος"]
  | .LV => ["Zvērināts advokāts"]
  | .LT => ["Advokatas"]
  | .LU => ["Avocat"]
  | .HU => ["Ügyvéd"]
  | .MT => ["Avukat", "Prokuratur Legali"]
  | .NL => ["Advocaat"]
  | .AT => ["Rechtsanwalt"]
  | .PL => ["Adwokat", "Radca prawny"]
  | .PT => ["Advogado"]
  | .RO => ["Avocat"]
  | .SI => ["Odvetnik", "Odvetnica"]
  | .SK => ["Advokát", "Komerčný právnik"]
  | .FI => ["Asianajaja", "Advokat"]
  | .SE => ["Advokat"]
  | .UK => ["Advocate", "Barrister", "Solicitor"]

/-- Art. 1(2)(a): the consolidated list has 28 States and 42 titles. -/
theorem titles_count :
    allCountries.length = 28 ∧ (allCountries.map (fun c => (titles c).length)).sum = 42 := by
  decide

/-- Art. 1(2)(a), as amended by the Acts of Accession, Directive 2006/100/EC and Directive
    2013/25/EU: the date from which the titles of a State count (see the Assumptions). -/
def listedFrom : Country → Date
  | .CZ | .EE | .CY | .LV | .LT | .HU | .MT | .PL | .SI | .SK => ⟨2004, 5, 1⟩
  | .BG | .RO => ⟨2007, 1, 1⟩
  | .HR => ⟨2013, 7, 1⟩
  | _ => entryIntoForce

/-- Art. 1(2)(a): the last day on which United Kingdom titles count (end of the transition
    period, see the Assumptions). -/
def ukLastDay : Date := ⟨2020, 12, 31⟩

/-- Art. 1(2)(a): the titles of a State count on a date. -/
def listedOn (c : Country) (d : Date) : Bool :=
  decide (listedFrom c ≤ d) && (c != .UK || decide (d ≤ ukLastDay))

/-- Art. 1(2)(a): the person relied on to be a lawyer. -/
structure Person where
  /-- Art. 1(2)(a): national of a Member State. -/
  nationalOfMemberState : Bool := true
  /-- Art. 1(2)(b): the home Member State, where the right to use the title was acquired. -/
  home : Country
  /-- Art. 1(2)(d): the home-country professional title. -/
  title : String
  /-- Art. 1(2)(a): currently authorised to pursue activities under that title. -/
  authorised : Bool := true
  deriving Repr, DecidableEq

/-- Art. 1(2)(a): a lawyer within the meaning of the Directive on a date. -/
def Person.isLawyer (p : Person) (d : Date) : Bool :=
  p.nationalOfMemberState && p.authorised && listedOn p.home d && (titles p.home).contains p.title

/-- Art. 1(1), (3) and (4): permanent practice (this Directive) or provision of services
    (Directive 77/249/EEC). -/
inductive Mode where
  | permanent
  | services
  deriving Repr, DecidableEq

/-- Art. 1(4): the Directive does not cover the provision of services. -/
def Mode.covered : Mode → Bool
  | .permanent => true
  | .services => false

/-! ## Right to practise and registration (Arts. 2 and 3) -/

/-- Arts. 1(2)(c) and 2: a lawyer may practise permanently in another listed State under the
    home-country title. -/
def rightToPractise (p : Person) (host : Country) (mode : Mode) (d : Date) : Bool :=
  p.isLawyer d && host != p.home && listedOn host d && mode.covered

/-- Art. 3(2): the certificate attesting registration with the home authority. -/
structure Certificate where
  /-- Art. 3(2): it attests registration with the competent authority of the home State. -/
  attestsHomeRegistration : Bool := true
  /-- Art. 3(2): date of issue. -/
  issued : Date
  /-- Art. 3(2), second sentence: presented by the competent authority of the home State. -/
  presentedByHomeAuthority : Bool := true
  deriving Repr, DecidableEq

/-- Art. 3, as read in Wilson (C-506/04) and Monachos Eirinaios (C-431/17): further national
    conditions, which the registration rule ignores. -/
inductive ExtraCondition where
  /-- Wilson, operative part point 2. -/
  | languageTest
  /-- Monachos Eirinaios, operative part. -/
  | statusIncompatibility
  /-- Any other test of knowledge or aptitude. -/
  | otherTest
  deriving Repr, DecidableEq

/-- Art. 3(2): the host's choices on registration. -/
structure HostRegistrationRules where
  /-- Art. 3(2), second sentence: the certificate must be not more than three months old. -/
  requiresRecentCertificate : Bool := false
  /-- National conditions beyond Art. 3(2) (without effect under the Directive). -/
  extraConditions : List ExtraCondition := []
  deriving Repr, DecidableEq

/-- Art. 3(2): the certificate is not more than three months old on the day of presentation
    (Reg. 1182/71, Art. 3). -/
def recentEnough (hol : List Date) (c : Certificate) (presented : Date) : Bool :=
  decide (presented.toDays ≤ periodEnd hol c.issued (.months 3))

/-- Art. 3(1) and (2): the host competent authority must register the lawyer. -/
def mustRegister (hol : List Date) (r : HostRegistrationRules) (p : Person) (host : Country)
    (c : Certificate) (presented : Date) : Bool :=
  rightToPractise p host .permanent presented && c.attestsHomeRegistration &&
    (!(r.requiresRecentCertificate && c.presentedByHomeAuthority) ||
      recentEnough hol c presented)

/-- Art. 3, Wilson paras. 66 and 67 and Monachos Eirinaios paras. 26, 27 and 34: the
    conditions of registration are fully harmonised, so further national conditions change
    nothing. -/
theorem mustRegister_ignores_extra (hol : List Date) (r : HostRegistrationRules) (p : Person)
    (host : Country) (c : Certificate) (presented : Date) (xs : List ExtraCondition) :
    mustRegister hol { r with extraConditions := xs } p host c presented =
      mustRegister hol r p host c presented := rfl

/-- Art. 3(2): a certificate presented within three calendar months of its issue is recent
    enough. -/
theorem recentEnough_of_within (hol : List Date) (c : Certificate) (presented : Date)
    (h : presented.toDays ≤ (c.issued.addMonths 3).toDays) :
    recentEnough hol c presented = true := by
  have := lastDay_le_periodEnd hol c.issued (.months 3)
  simp only [Period.lastDay] at this
  simp only [recentEnough, decide_eq_true_eq]
  omega

/-- Art. 3(2): a certificate presented on the day of issue is recent enough. -/
theorem recentEnough_same_day (hol : List Date) (c : Certificate) (hc : c.issued.Valid) :
    recentEnough hol c c.issued = true :=
  recentEnough_of_within hol c c.issued (Date.toDays_le_addMonths hc 3)

/-- Art. 3(2): presenting earlier never makes a certificate too old. -/
theorem recentEnough_antitone (hol : List Date) (c : Certificate) {a b : Date}
    (hab : a.toDays ≤ b.toDays) (h : recentEnough hol c b = true) :
    recentEnough hol c a = true := by
  simp only [recentEnough, decide_eq_true_eq] at h ⊢
  omega

/-- Art. 3(2): where the host uses the option, a certificate presented by the home authority
    after the three months is not enough. -/
theorem stale_certificate_refused (hol : List Date) (r : HostRegistrationRules) (p : Person)
    (host : Country) (c : Certificate) (presented : Date)
    (hr : r.requiresRecentCertificate = true) (hc : c.presentedByHomeAuthority = true)
    (hlate : periodEnd hol c.issued (.months 3) < presented.toDays) :
    mustRegister hol r p host c presented = false := by
  have : recentEnough hol c presented = false := by
    simp only [recentEnough, decide_eq_false_iff_not]
    omega
  simp [mustRegister, hr, hc, this]

/-- Art. 3(2): without the option, the age of the certificate does not matter. -/
theorem age_irrelevant_without_option (hol : List Date) (r : HostRegistrationRules) (p : Person)
    (host : Country) (c : Certificate) (presented : Date)
    (hr : r.requiresRecentCertificate = false) :
    mustRegister hol r p host c presented =
      (rightToPractise p host .permanent presented && c.attestsHomeRegistration) := by
  simp [mustRegister, hr]

/-- Art. 3(3): the authority with which a lawyer registers in the United Kingdom or Ireland. -/
inductive CommonLawAuthority where
  /-- The authority for barristers (or advocates). -/
  | barristers
  /-- The authority for solicitors. -/
  | solicitors
  deriving Repr, DecidableEq

/-- Art. 3(3): the authority for a barrister, advocate or solicitor coming from Ireland or the
    United Kingdom into the other State; `none` where the lawyer may choose (all other titles). -/
def commonLawAuthority (host : Country) (p : Person) : Option CommonLawAuthority :=
  if (host == .UK && p.home == .IE) || (host == .IE && p.home == .UK) then
    if p.title == "Solicitor" then some .solicitors else some .barristers
  else none

/-- Art. 3(4): names of lawyers registered under the Directive are published whenever the host
    authority publishes the names of its own lawyers. -/
def mustPublishName (hostPublishesNames : Bool) : Bool := hostPublishesNames

/-! ## Title (Art. 4) -/

/-- Art. 4: how the lawyer presents the home-country title. -/
structure TitleUse where
  /-- Art. 4(1): the home-country title is used. -/
  homeTitle : Bool := true
  /-- Art. 4(1): expressed in an official language of the home State. -/
  officialLanguageOfHome : Bool := true
  /-- Art. 4(1): intelligible. -/
  intelligible : Bool := true
  /-- Art. 4(1): no confusion with the host title. -/
  avoidsConfusion : Bool := true
  /-- Art. 4(2): indicates the home professional body or judicial authority. -/
  indicatesHomeBody : Bool := false
  /-- Art. 4(2): refers to the registration with the host authority. -/
  indicatesHostRegistration : Bool := false
  deriving Repr, DecidableEq

/-- Art. 4(2): what the host requires in addition. -/
structure HostTitleRules where
  /-- Art. 4(2), first sentence. -/
  requireHomeBody : Bool := false
  /-- Art. 4(2), second sentence. -/
  requireRegistrationRef : Bool := false
  deriving Repr, DecidableEq

/-- Art. 4(1) and (2): the use of the title complies. -/
def titleUseCompliant (r : HostTitleRules) (u : TitleUse) : Bool :=
  u.homeTitle && u.officialLanguageOfHome && u.intelligible && u.avoidsConfusion &&
    (!r.requireHomeBody || u.indicatesHomeBody) &&
    (!r.requireRegistrationRef || u.indicatesHostRegistration)

/-- Art. 4(1): a title that may be confused with the host title never complies. -/
theorem confusing_title (r : HostTitleRules) (u : TitleUse) (h : u.avoidsConfusion = false) :
    titleUseCompliant r u = false := by
  simp [titleUseCompliant, h]

/-! ## Activities (Art. 5) -/

/-- Art. 5(1): the bodies of law on which advice may be given. -/
inductive LawArea where
  | home
  | community
  | international
  | host
  deriving Repr, DecidableEq

/-- Art. 5: activities of a lawyer. -/
inductive Activity where
  /-- Art. 5(1): legal advice. -/
  | advice (area : LawArea)
  /-- Art. 5(2): deeds for administering estates or creating or transferring interests in
      land. -/
  | estateOrLandDeeds
  /-- Art. 5(3), first subparagraph: representation or defence in legal proceedings. -/
  | representation
  /-- Art. 5(3), second subparagraph: proceedings before a supreme court. -/
  | supremeCourt
  /-- Any other activity of a host lawyer (Art. 5(1)). -/
  | other
  deriving Repr, DecidableEq

/-- Art. 5(2) and (3): the options used by the host State. -/
structure HostActivityRules where
  /-- Art. 5(2): the host authorises a prescribed category of lawyers to prepare the deeds. -/
  deedsCategory : Bool := false
  /-- Art. 5(2): the host excludes lawyers from States reserving the deeds to others. -/
  excludesDeeds : Bool := false
  /-- Art. 5(3): host law reserves representation to lawyers under the host title. -/
  representationReserved : Bool := false
  /-- Art. 5(3): the host requires work in conjunction with a local lawyer or avoué. -/
  requiresConjunction : Bool := false
  /-- Art. 5(3), second subparagraph: specific rules of access to supreme courts. -/
  supremeCourtRules : Bool := false
  deriving Repr, DecidableEq

/-- Art. 5: what the lawyer may do. -/
inductive Permission where
  | free
  | inConjunction
  | specificRules
  | excluded
  deriving Repr, DecidableEq

/-- Art. 5: the permission for an activity; `homeReservesDeeds` says whether the home State
    reserves the deeds of Art. 5(2) to professions other than lawyer. -/
def permission (r : HostActivityRules) (homeReservesDeeds : Bool) : Activity → Permission
  | .advice _ => .free
  | .other => .free
  | .estateOrLandDeeds =>
      if r.deedsCategory && r.excludesDeeds && homeReservesDeeds then .excluded else .free
  | .representation =>
      if r.representationReserved && r.requiresConjunction then .inConjunction else .free
  | .supremeCourt =>
      if r.supremeCourtRules then .specificRules
      else if r.representationReserved && r.requiresConjunction then .inConjunction else .free

/-- Art. 5(1): advice on any law, including host law, is always open. -/
theorem advice_free (r : HostActivityRules) (b : Bool) (a : LawArea) :
    permission r b (.advice a) = .free := rfl

/-- Art. 5(2): exclusion is possible only for the deeds, and only for lawyers from States that
    reserve them to other professions. -/
theorem excluded_only_deeds (r : HostActivityRules) (b : Bool) (a : Activity)
    (h : permission r b a = .excluded) : a = .estateOrLandDeeds ∧ b = true := by
  cases a with
  | advice _ => simp [permission] at h
  | other => simp [permission] at h
  | estateOrLandDeeds =>
      simp only [permission] at h
      by_cases hc : (r.deedsCategory && r.excludesDeeds && b) = true
      · simp only [Bool.and_eq_true] at hc
        exact ⟨rfl, hc.2⟩
      · simp [hc] at h
  | representation =>
      simp only [permission] at h
      split at h <;> simp at h
  | supremeCourt =>
      simp only [permission] at h
      split at h
      · simp at h
      · split at h <;> simp at h

/-- Art. 5(3): representation is never excluded, at most subject to a local lawyer. -/
theorem representation_not_excluded (r : HostActivityRules) (b : Bool) :
    permission r b .representation ≠ .excluded := by
  intro h
  have := (excluded_only_deeds r b _ h).1
  cases this

/-! ## Professional conduct and insurance (Art. 6) -/

/-- Art. 6(1): whose rules of professional conduct apply to activities in the host State. -/
inductive ConductRules where
  | hostRules
  deriving Repr, DecidableEq

/-- Art. 6(1): host rules apply to all activities in the host territory, irrespective of the
    home rules. -/
def applicableConductRules (_homeRulesAlsoApply : Bool) : ConductRules := .hostRules

/-- Art. 6(2): the representation in host associations includes the right to vote for their
    governing bodies. -/
def representationCompliant (mayVoteInElections : Bool) : Bool := mayVoteInElections

/-- Art. 6(3): the cover the lawyer has under home rules. -/
inductive HomeCover where
  | noCover
  | equivalentCover
  | partialCover
  deriving Repr, DecidableEq

/-- Art. 6(3): what the host may demand. -/
inductive InsuranceDemand where
  | nothing
  | fullCover
  | topUp
  deriving Repr, DecidableEq

/-- Art. 6(3): the most the host may demand. -/
def insuranceDemand (hostRequires : Bool) : HomeCover → InsuranceDemand
  | .noCover => if hostRequires then .fullCover else .nothing
  | .equivalentCover => .nothing
  | .partialCover => if hostRequires then .topUp else .nothing

/-- Art. 6(3), second sentence: equivalent home cover exempts. -/
theorem equivalent_exempt (b : Bool) : insuranceDemand b .equivalentCover = .nothing := rfl

/-- Art. 6(3), third sentence: partial equivalence allows only a top-up. -/
theorem partial_only_topUp (b : Bool) : insuranceDemand b .partialCover ≠ .fullCover := by
  cases b <;> simp [insuranceDemand]

/-! ## Discipline (Art. 7) -/

/-- Art. 7(5): the state of the authorisation in the home State. -/
inductive HomeAuthorisation where
  | intact
  | withdrawnTemporarily
  | withdrawnPermanently
  deriving Repr, DecidableEq

/-- Art. 7(5): the standing of the lawyer in the host State. -/
inductive HostStanding where
  | mayPractise
  | prohibitedTemporarily
  | prohibitedPermanently
  deriving Repr, DecidableEq

/-- Art. 7(5): withdrawal at home leads automatically to the same prohibition in the host. -/
def hostStanding : HomeAuthorisation → HostStanding
  | .intact => .mayPractise
  | .withdrawnTemporarily => .prohibitedTemporarily
  | .withdrawnPermanently => .prohibitedPermanently

/-- Art. 7(2): the host authority may initiate disciplinary proceedings only after informing the
    home authority. -/
def mayInitiateProceedings (homeInformed : Bool) : Bool := homeInformed

/-- Art. 7(5): any withdrawal at home bars practice in the host. -/
theorem withdrawal_bars (a : HomeAuthorisation) (h : a ≠ .intact) :
    hostStanding a ≠ .mayPractise := by
  cases a <;> simp_all [hostStanding]

/-! ## Salaried practice (Art. 8) -/

/-- Art. 8: possible employers. -/
inductive Employer where
  | lawyer
  | lawFirm
  | publicEnterprise
  | privateEnterprise
  deriving Repr, DecidableEq

/-- Art. 8: salaried practice is allowed to the extent the host allows it for its own lawyers
    (`hostAllows`). -/
def salariedAllowed (hostAllows : Employer → Bool) (e : Employer) : Bool := hostAllows e

/-! ## Reasons and remedies (Art. 9) -/

/-- Art. 9: decisions concerned. -/
inductive DecisionKind where
  | refusalToRegister
  | cancellation
  | disciplinary
  | other
  deriving Repr, DecidableEq

/-- Art. 9: decisions that need reasons and a judicial remedy. -/
def DecisionKind.needsReasons : DecisionKind → Bool
  | .other => false
  | _ => true

/-- Art. 9, second paragraph: the remedy available. -/
structure Remedy where
  /-- A remedy before a court or tribunal under domestic law. -/
  courtOrTribunal : Bool := true
  /-- Wilson: the first-instance body consists exclusively of host lawyers. -/
  firstInstanceOnlyHostLawyers : Bool := false
  /-- Wilson: the appeal body consists for the most part of host lawyers. -/
  appealMostlyHostLawyers : Bool := false
  /-- Wilson: the supreme court reviews only the law. -/
  supremeCourtLawOnly : Bool := false
  deriving Repr, DecidableEq

/-- Art. 9 as read in Wilson (C-506/04), operative part point 1. -/
def Remedy.compliant (r : Remedy) : Bool :=
  r.courtOrTribunal &&
    !(r.firstInstanceOnlyHostLawyers && r.appealMostlyHostLawyers && r.supremeCourtLawOnly)

/-- Art. 9: a decision. -/
structure Decision where
  kind : DecisionKind
  reasoned : Bool
  remedy : Remedy
  deriving Repr, DecidableEq

/-- Art. 9: the decision complies. -/
def Decision.compliant (d : Decision) : Bool :=
  !d.kind.needsReasons || (d.reasoned && d.remedy.compliant)

/-- Art. 9, Wilson point 1: the Luxembourg pattern never complies. -/
theorem wilson_pattern (r : Remedy) (h1 : r.firstInstanceOnlyHostLawyers = true)
    (h2 : r.appealMostlyHostLawyers = true) (h3 : r.supremeCourtLawOnly = true) :
    r.compliant = false := by
  simp [Remedy.compliant, h1, h2, h3]

/-- Art. 9, first paragraph: an unreasoned refusal of registration never complies. -/
theorem unreasoned_refusal (r : Remedy) :
    Decision.compliant ⟨.refusalToRegister, false, r⟩ = false := rfl

/-! ## Integration (Art. 10) -/

/-- Art. 10(1) and (3): three years, in months. -/
def threeYears : Nat := 36

/-- Art. 10: the lawyer's record in the host State. -/
structure Experience where
  /-- Art. 10(3): months of effective and regular professional activity in the host State. -/
  monthsInHost : Nat
  /-- Art. 10(1): of which months of activity in host law, including Community law. -/
  monthsInHostLaw : Nat
  /-- Art. 10(1), first subparagraph: no interruption other than events of everyday life. -/
  effectiveAndRegular : Bool := true
  /-- Art. 10(1), second subparagraph, and 10(3)(b): proof furnished. -/
  proofProvided : Bool := true
  /-- Art. 10(3)(a) and (b): favourable assessment after the interview. -/
  interviewFavourable : Bool := false
  /-- Art. 10(4): refusal on public policy (disciplinary proceedings, complaints, incidents). -/
  publicPolicyBar : Bool := false
  deriving Repr, DecidableEq

/-- Art. 10: activity in host law is part of the activity in the host State. -/
def Experience.wellFormed (e : Experience) : Bool := decide (e.monthsInHostLaw ≤ e.monthsInHost)

/-- Art. 10(1): admission without compensation measures after three years in host law. -/
def route1 (e : Experience) : Bool :=
  e.effectiveAndRegular && e.proofProvided && !e.publicPolicyBar &&
    decide (threeYears ≤ e.monthsInHostLaw)

/-- Art. 10(3): admission after three years in the host State, less in host law, with an
    interview. -/
def route3 (e : Experience) : Bool :=
  e.effectiveAndRegular && e.proofProvided && !e.publicPolicyBar &&
    decide (threeYears ≤ e.monthsInHost) && decide (e.monthsInHostLaw < threeYears) &&
    e.interviewFavourable

/-- Art. 10(1) and (3): the lawyer is exempted from the compensation measures. -/
def exempt (e : Experience) : Bool := route1 e || route3 e

/-- Art. 10(1): the three-year route. -/
theorem route1_iff (e : Experience) :
    route1 e = true ↔ e.effectiveAndRegular = true ∧ e.proofProvided = true ∧
      e.publicPolicyBar = false ∧ 36 ≤ e.monthsInHostLaw := by
  unfold route1 threeYears
  simp only [Bool.and_eq_true, Bool.not_eq_true', decide_eq_true_eq, and_assoc]

/-- Art. 10(1): more months in host law never hurt. -/
theorem route1_mono (e : Experience) (n : Nat) (h : e.monthsInHostLaw ≤ n)
    (h1 : route1 e = true) : route1 { e with monthsInHostLaw := n } = true := by
  rw [route1_iff] at h1 ⊢
  exact ⟨h1.1, h1.2.1, h1.2.2.1, Nat.le_trans h1.2.2.2 h⟩

/-- Art. 10(1), counterexample: two years in host law are never enough. -/
theorem two_years_not_enough (e : Experience) (h : e.monthsInHostLaw = 24) :
    route1 e = false := by
  cases hr : route1 e
  · rfl
  · rw [route1_iff] at hr
    omega

/-- Art. 10(1) and (3): the two routes are exclusive. -/
theorem routes_exclusive (e : Experience) : ¬ (route1 e = true ∧ route3 e = true) := by
  intro ⟨h1, h3⟩
  unfold route1 at h1
  unfold route3 at h3
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h1 h3
  simp only [threeYears] at h1 h3
  omega

/-- Art. 10(3): without the interview, less than three years in host law gives no exemption. -/
theorem no_interview_no_exemption (e : Experience) (h : e.monthsInHostLaw < 36)
    (hi : e.interviewFavourable = false) : exempt e = false := by
  have h1 : route1 e = false := by
    cases hr : route1 e
    · rfl
    · rw [route1_iff] at hr
      omega
  simp [exempt, h1, route3, hi]

/-- Art. 10(4): a public policy refusal removes both exemptions. -/
theorem public_policy_blocks (e : Experience) (h : e.publicPolicyBar = true) :
    exempt e = false := by
  simp [exempt, route1, route3, h]

/-- Art. 10(1) and (3): an exemption needs at least three years of activity in the host State
    (for a well-formed record). -/
theorem exempt_needs_three_years (e : Experience) (hw : e.wellFormed = true)
    (h : exempt e = true) : 36 ≤ e.monthsInHost := by
  simp only [Experience.wellFormed, decide_eq_true_eq] at hw
  unfold exempt route1 route3 at h
  simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h
  simp only [threeYears] at h
  omega

/-- Art. 10(2) with Art. 14 of Directive 2005/36/EC: on recognition of the diploma, the
    profession of lawyer requires precise knowledge of national law. -/
def diplomaCase (c : EuLaw.Social.ProfessionalQualifications.Compensation) :
    EuLaw.Social.ProfessionalQualifications.Compensation :=
  { c with nationalLawProfession := true }

/-- Art. 10(1) to (3): the compensation measure the host may lawfully impose on a lawyer seeking
    admission; none after an exemption, otherwise Art. 14 of Directive 2005/36/EC. -/
def measureLawful (e : Experience) (c : EuLaw.Social.ProfessionalQualifications.Compensation)
    (held required : EuLaw.Social.ProfessionalQualifications.Level)
    (m : EuLaw.Social.ProfessionalQualifications.Measure) : Bool :=
  if exempt e then m == .none
  else EuLaw.Social.ProfessionalQualifications.measureLawful (diplomaCase c) held required m

/-- Art. 10(1) and (3): after an exemption no adaptation period or aptitude test may be
    imposed. -/
theorem exempt_no_measure (e : Experience) (c) (held required) (m)
    (he : exempt e = true) (h : measureLawful e c held required m = true) : m = .none := by
  simp only [measureLawful, he, ite_true, beq_iff_eq] at h
  exact h

/-- Art. 10(2) with Art. 14(3) of Directive 2005/36/EC: a lawyer recognised through the diploma
    does not choose the compensation measure; the host stipulates it. -/
theorem diploma_host_stipulates (c) (held required) :
    EuLaw.Social.ProfessionalQualifications.hostStipulates (diplomaCase c) held required = true ∧
    EuLaw.Social.ProfessionalQualifications.applicantChooses (diplomaCase c) held required =
      false := by
  simp [diplomaCase, EuLaw.Social.ProfessionalQualifications.hostStipulates,
    EuLaw.Social.ProfessionalQualifications.applicantChooses]

/-- Art. 10(6): titles a lawyer may use after admission. -/
inductive TitlesUsed where
  /-- Arts. 2 and 4: the home title only. -/
  | homeOnly
  /-- Art. 10(6): the host title alongside the home title. -/
  | hostAndHome
  deriving Repr, DecidableEq

/-- Art. 10(6): an admitted lawyer may use both titles. -/
def titlesUsed (admitted : Bool) : TitlesUsed := if admitted then .hostAndHome else .homeOnly

/-! ## Joint practice and groupings (Arts. 11 and 12) -/

/-- Art. 11(5): the grouping's links with persons who are not lawyers within Art. 1(2). -/
structure Grouping where
  /-- Capital held entirely or partly by non-lawyers. -/
  nonLawyerCapital : Bool := false
  /-- Name used by non-lawyers. -/
  nonLawyerName : Bool := false
  /-- Decision-making power exercised de facto or de jure by non-lawyers. -/
  nonLawyerDecision : Bool := false
  deriving Repr, DecidableEq

/-- Art. 11(5), first subparagraph: the grouping is deemed to include non-members. -/
def Grouping.hasNonMembers (g : Grouping) : Bool :=
  g.nonLawyerCapital || g.nonLawyerName || g.nonLawyerDecision

/-- Art. 11(5): the host may refuse practice as a member of the grouping if it prohibits mixed
    groupings for its own lawyers. -/
def mayRefuseGroupingPractice (hostProhibitsMixed : Bool) (g : Grouping) : Bool :=
  hostProhibitsMixed && g.hasNonMembers

/-- Art. 11(2) and (3): kinds of joint practice. -/
inductive JointKind where
  /-- Art. 11(1): a branch or agency of the home grouping. -/
  | branch
  /-- Art. 11(2): lawyers of the same grouping or home State. -/
  | sameGroupingOrHome
  /-- Art. 11(3)(a): lawyers from different Member States. -/
  | differentStates
  /-- Art. 11(3)(b): with host lawyers. -/
  | withHostLawyers
  deriving Repr, DecidableEq

/-- Art. 11: joint practice is available where the host authorises it for its own lawyers;
    `fundamentalRulesIncompatible` is the incompatibility of Art. 11(1) and 11(5), second
    subparagraph, which lets the host oppose a branch. -/
def jointPracticeAvailable (hostAuthorises fundamentalRulesIncompatible : Bool) :
    JointKind → Bool
  | .branch => hostAuthorises && !fundamentalRulesIncompatible
  | _ => hostAuthorises

/-- Art. 11(4): a lawyer who is a member of a home grouping must inform the host authority. -/
def mustInformOfGrouping (memberOfHomeGrouping : Bool) : Bool := memberOfHomeGrouping

/-- Art. 11(5): a grouping of lawyers only may not be refused. -/
theorem pure_grouping_not_refused (b : Bool) :
    mayRefuseGroupingPractice b {} = false := by
  cases b <;> rfl

/-- Art. 12: the name under which the lawyer practises. -/
structure NameUse where
  /-- Art. 12, first paragraph: the name of the home grouping. -/
  groupingName : Bool := true
  /-- Art. 12, second paragraph: mention of the legal form. -/
  legalForm : Bool := false
  /-- Art. 12, second paragraph: names of members practising in the host State. -/
  memberNames : Bool := false
  deriving Repr, DecidableEq

/-- Art. 12: the name complies with the host's requirements. -/
def nameCompliant (requireForm requireMembers : Bool) (n : NameUse) : Bool :=
  (!requireForm || n.legalForm) && (!requireMembers || n.memberNames)

/-! ## Non-vacuity -/

/-- Arts. 1 to 3 and 10: a German Rechtsanwalt registers in Luxembourg and qualifies under
    Art. 10(1) after three years in Luxembourg law. -/
theorem witness :
    mustRegister [] { requiresRecentCertificate := true }
        { home := .DE, title := "Rechtsanwalt" } .LU
        { issued := ⟨2026, 9, 1⟩ } ⟨2026, 11, 2⟩ = true ∧
      exempt { monthsInHost := 40, monthsInHostLaw := 37 } = true := by
  decide

/-- Art. 18 of 31998L0005: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art18Addressees : List String := ["Member States"]

/-! ## Cooperation, confidentiality and addressees (Arts. 7(2) to (4), 10(5), 13 and 18) -/

/-- Art. 7(2), second subparagraph: which authority initiates disciplinary proceedings. -/
inductive Initiator where
  | host | home
  deriving Repr, DecidableEq

/-- Art. 7(2): the initiating authority informs the other one (for the home authority, the host
    authorities) as soon as possible with all relevant details. -/
def mustInform : Initiator → Initiator
  | .host => .home
  | .home => .host

/-- Art. 7(3): the host authority keeps its decision-making power but cooperates throughout, and
    the home authority may make submissions to the appeal bodies. -/
structure HostProceedings where
  cooperatesThroughout : Bool
  homeMaySubmitOnAppeal : Bool
  deriving Repr, DecidableEq

def HostProceedings.compliant (p : HostProceedings) : Bool :=
  p.cooperatesThroughout && p.homeMaySubmitOnAppeal

/-- Art. 7(4): after a host decision the home authority decides what action to take under its
    own procedural and substantive rules; the host decision does not bind it. -/
def homeActionGovernedBy (_hostDecided : Bool) : String := "home State procedural and substantive rules"

/-- Art. 7(4) and (5): the host decision does not change the home authorisation, while a home
    withdrawal changes the host standing (no symmetric effect). -/
def homeAuthorisationAfterHostDecision (a : HomeAuthorisation) (_hostDecision : HostStanding) :
    HomeAuthorisation := a

theorem host_decision_not_binding (a : HomeAuthorisation) (s : HostStanding) :
    homeAuthorisationAfterHostDecision a s = a := rfl

/-- Art. 10(5) and Art. 13, second paragraph: information received or exchanged stays
    confidential; Art. 13, first paragraph: close collaboration and mutual assistance, to prevent
    circumvention of host rules. -/
structure AuthorityConduct where
  collaborateClosely : Bool
  mutualAssistance : Bool
  confidentialityPreserved : Bool
  deriving Repr, DecidableEq

def AuthorityConduct.compliant (c : AuthorityConduct) : Bool :=
  c.collaborateClosely && c.mutualAssistance && c.confidentialityPreserved

/-- Art. 18: the Directive is addressed to the Member States. -/
def addressedToMemberStates : Bool := true

end EuLaw.InternalMarket.LawyersEstablishment
