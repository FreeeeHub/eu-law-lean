import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# The European patent with unitary effect: Regulations (EU) No 1257/2012 and No 1260/2012

* Regulation (EU) No 1257/2012 of the European Parliament and of the Council of 17 December 2012
  implementing enhanced cooperation in the area of the creation of unitary patent protection
  (OJ L 361, 31.12.2012, p. 1, CELEX 32012R1257).
* Council Regulation (EU) No 1260/2012 of 17 December 2012 implementing enhanced cooperation in
  the area of the creation of unitary patent protection with regard to the applicable
  translation arrangements (OJ L 361, 31.12.2012, p. 89, CELEX 32012R1260).

Both texts were retrieved from CELLAR on 10 December 2026. Status checked on CELLAR the same day:
both in force (`resource_legal_in-force` 1), never amended (no amending act recorded, no
consolidated version other than the original text). No amending proposal is pending.

Both Regulations apply "from 1 January 2014 or the date of entry into force of the Agreement on a
Unified Patent Court, whichever is the later" (Art. 18(2) of 1257/2012, Art. 7(2) of 1260/2012).
The Agreement (UPCA, OJ C 175, 20.6.2013, p. 1) entered into force on 1 June 2023 (Art. 89 UPCA:
first day of the fourth month after the deposit of the thirteenth instrument, Germany's of
17 February 2023), so both apply from 1 June 2023.

The operative detail lies in the implementing rules adopted by the Select Committee of the
Administrative Council of the European Patent Organisation under Art. 9(2) of 1257/2012:

* Rules relating to Unitary Patent Protection (UPR), SC/D 1/15 of 15 December 2015, last amended
  on 9 October 2025 (Rule 5(2)(b), the bar on proprietors subject to Art. 5s(2) of Regulation (EU)
  No 833/2014 as amended by 2024/1745, was inserted by SC/D 1/24 with effect from
  15 November 2024);
* Rules relating to Fees for Unitary Patent Protection (RFeesUPP), SC/D 2/15 of
  15 December 2015, last amended on 9 October 2025 (amounts unchanged since 2023).

The figures below were checked on the EPO texts (November 2025 editions) on 10 December 2026.

## Participating Member States (Art. 2(a), Art. 18(2) second subparagraph)

Enhanced cooperation (Decision 2011/167/EU) covers 25 Member States: all but Spain and Croatia
(Italy joined by Commission Decision (EU) 2015/1753, before the date of application; Croatia,
which acceded in 2013, has not joined). Unitary effect extends only to the participating States
in which the Unified Patent Court has exclusive jurisdiction at the date of registration of the
unitary effect, that is the States that have ratified the UPCA: 17 from 1 June 2023 (Austria,
Belgium, Bulgaria, Denmark, Estonia, Finland, France, Germany, Italy, Latvia, Lithuania,
Luxembourg, Malta, the Netherlands, Portugal, Slovenia, Sweden) and Romania from
1 September 2024 (instrument deposited 31 May 2024): 18 States as of 10 December 2026.
Ireland, Cyprus, Czechia, Greece, Hungary and Slovakia have signed but not ratified the UPCA
(Ireland's referendum has been postponed indefinitely); Poland participates in enhanced
cooperation but has not signed the UPCA. The scope of a given unitary patent is frozen at its
registration date: later ratifications do not extend it.

## Modelled

* 1257/2012 Art. 3(1) and Rule 5(2)(a) UPR: the same set of claims for all participating States;
  Art. 3(2): limitation, transfer, revocation and lapse only for all of them, licences also for
  part; Art. 4: date of effect is the publication of the mention of grant, no national patent in
  the States covered (Art. 4(2)).
* Art. 6: exhaustion after marketing in the Union with the proprietor's consent.
* Art. 7: the national law governing the patent as an object of property (first applicant with
  residence or principal place of business in a State of unitary effect, then a place of
  business, else Germany, seat of the European Patent Organisation under Art. 6(1) EPC).
* Art. 8 and Rule 12 UPR: licences of right, 15 % renewal fee reduction (Art. 3 RFeesUPP),
  withdrawal against repayment.
* Art. 9(1)(g), Rules 6 and 7 UPR: request for unitary effect within one month of the publication
  of the mention of grant, in the language of the proceedings, examination and outcome
  (registration, invitation to correct within a non-extendable month, rejection); Rule 22(2) UPR:
  re-establishment within two months of the expiry of the one-month period.
* Arts. 11 and 12, Rules 13 and 14 UPR, Art. 2 RFeesUPP: the renewal fee table (EUR 35 for the
  second year to EUR 4 855 for the twentieth, EUR 35 555 in total), the years for which a unitary
  renewal fee is due, due dates, the special due dates of Rules 13(4) and (5), the six-month grace
  period with an additional fee of 50 %, lapse and its deemed date, the twenty-year term.
* Art. 13: the EPO keeps 50 % of renewal fees, the rest goes to the participating States.
* Art. 16(1): Commission reports three years after the first unitary effect and every five years.
* Art. 18: dates of application, territorial derogation, patents granted from 1 June 2023.
* 1260/2012 Art. 3: no further translations; Art. 4: translations in disputes (the alleged
  infringer's choice of language; translation for the court); Art. 4(4): good faith before
  translation; Art. 5 and Rules 8 to 11 UPR, Art. 4 RFeesUPP: the compensation scheme (EUR 500
  lump sum; false declaration: repayment plus 50 % administrative fee); Art. 6: the transitional
  period (English translation for French or German proceedings; any other official EU language
  for English proceedings), expert evaluations six years after the date of application and every
  two years, lapse twelve years after the date of application.

## Assumptions

* Dates of effect of UPCA ratifications are those published by the Council and the UPC; a future
  ratification would be added to `upcFrom`.
* Participation in enhanced cooperation is taken as fixed (Italy's 2015 accession predates any
  possible request).
* Rule 6(1) UPR and Rule 131(4) EPC: the one-month period ends on the same day number of the next
  month, or the last day of that month if shorter (`Date.addMonths`); Rule 134(1) EPC
  (applicable through Rule 20(2) UPR) extends it to the next day on which the EPO is open, here
  the next day that is not a weekend day or a closure day in the list `closed` (reusing
  `Reg1182_71.nextWorkingDay`).
* Rule 13(1) UPR: the unitary renewal fee for patent year `k` (years counted from the filing
  date) is due if year `k` begins strictly after the publication of the mention of grant; the fee
  for the year in which the mention is published is paid under Art. 86(2) EPC.
* The six-month grace period of Rule 13(3) UPR, counted from a due date on the last day of a
  month, ends on the last day of the sixth following month (EPO practice); counted from another
  date (Rule 13(5)), it ends on the same day number.
* Amounts are in euro cents. The licence-of-right reduction (15 %) is exact in cents; the 50 %
  additional fee is rounded down to the cent when the base is odd.
* Art. 6(5) of 1260/2012: the period of twelve years from 1 June 2023 is read as ending at the end
  of 31 May 2035; a request submitted on or after 1 June 2035 needs no translation. A Commission
  proposal terminating the period earlier is a parameter (`termination`, the first day on which
  no translation is required).
* Evaluative findings (legitimate grounds against further commercialisation, knowledge of the
  infringement, SME status) are Boolean inputs.
-/

namespace EuLaw.IP.UnitaryPatent

open EuLaw.Time

/-! ## Member States and languages -/

/-- The 27 Member States (ISO 3166-1 alpha-2 codes, Greece as `GR`). -/
inductive MemberState where
  | AT | BE | BG | HR | CY | CZ | DK | EE | FI | FR | DE | GR | HU | IE | IT | LV | LT | LU
  | MT | NL | PL | PT | RO | SK | SI | ES | SE
  deriving DecidableEq, Repr

open MemberState

/-- All Member States. -/
def allStates : List MemberState :=
  [AT, BE, BG, HR, CY, CZ, DK, EE, FI, FR, DE, GR, HU, IE, IT, LV, .LT, LU,
   MT, NL, PL, PT, RO, SK, SI, ES, SE]

/-- The 24 official languages of the Union (Regulation No 1, as amended). -/
inductive Language where
  | bg | cs | da | de | el | en | es | et | fi | fr | ga | hr | hu | it | lt | lv | mt | nl
  | pl | pt | ro | sk | sl | sv
  deriving DecidableEq, Repr

/-- The official languages of the EPO (Art. 14(1) EPC), the possible languages of the
    proceedings (Art. 14(3) EPC, Art. 2(b) of 1260/2012). -/
inductive ProcLanguage where
  | en | fr | de
  deriving DecidableEq, Repr

/-- The EU language corresponding to an EPO language. -/
def ProcLanguage.toLanguage : ProcLanguage → Language
  | .en => .en
  | .fr => .fr
  | .de => .de

/-- Official EU languages of each Member State (for Art. 4(1) of 1260/2012). Luxembourgish and
    Turkish are not official EU languages. -/
def officialLanguages : MemberState → List Language
  | AT => [.de] | BE => [.nl, .fr, .de] | BG => [.bg] | HR => [.hr] | CY => [.el]
  | CZ => [.cs] | DK => [.da] | EE => [.et] | FI => [.fi, .sv] | FR => [.fr] | DE => [.de]
  | GR => [.el] | HU => [.hu] | IE => [.ga, .en] | IT => [.it] | LV => [.lv] | .LT => [.lt]
  | LU => [.fr, .de] | MT => [.mt, .en] | NL => [.nl] | PL => [.pl] | PT => [.pt]
  | RO => [.ro] | SK => [.sk] | SI => [.sl] | ES => [.es] | SE => [.sv]

/-! ## Dates of application (Art. 18 of 1257/2012, Art. 7 of 1260/2012) -/

/-- Entry into force of the Agreement on a Unified Patent Court (Art. 89 UPCA). -/
def upcaEntryIntoForce : Date := ⟨2023, 6, 1⟩

/-- Art. 18(2): 1 January 2014 or the entry into force of the UPCA, whichever is the later. -/
def applicationFrom : Date :=
  if (⟨2014, 1, 1⟩ : Date).toDays ≤ upcaEntryIntoForce.toDays then upcaEntryIntoForce
  else ⟨2014, 1, 1⟩

/-- Both Regulations apply from 1 June 2023. -/
theorem applicationFrom_eq : applicationFrom = ⟨2023, 6, 1⟩ := by decide

/-- Art. 18(6): unitary protection may be requested only for European patents granted (mention
    of grant published) on or after the date of application. -/
def grantEligible (grantPublished : Date) : Bool :=
  decide (applicationFrom.toDays ≤ grantPublished.toDays)

/-! ## Territorial scope (Arts. 2(a), 3, 18(2)) -/

/-- Art. 2(a) and Decision 2011/167/EU: participation in enhanced cooperation (all but Spain and
    Croatia). -/
def participating : MemberState → Bool
  | ES | HR => false
  | _ => true

/-- The date from which the Unified Patent Court has exclusive jurisdiction in a State
    (ratification of the UPCA in force), as of 10 December 2026. -/
def upcFrom : MemberState → Option Date
  | AT | BE | BG | DK | EE | FI | FR | DE | IT | LV | .LT | LU | MT | NL | PT | SI | SE =>
      some ⟨2023, 6, 1⟩
  | RO => some ⟨2024, 9, 1⟩
  | _ => none

/-- Whether the UPC has exclusive jurisdiction in `s` on date `d`. -/
def upcExclusiveAt (s : MemberState) (d : Date) : Bool :=
  match upcFrom s with
  | some f => decide (f.toDays ≤ d.toDays)
  | none => false

/-- Art. 18(2) second subparagraph: a patent whose unitary effect is registered on `reg` has
    unitary effect in `s` iff `s` participates and the UPC has exclusive jurisdiction there on
    the date of registration. -/
def inScope (reg : Date) (s : MemberState) : Bool := participating s && upcExclusiveAt s reg

/-- The territory of a unitary patent registered on `reg`. -/
def scope (reg : Date) : List MemberState := allStates.filter (inScope reg)

/-- Art. 4(2): a European patent cannot take effect as a national patent in a State covered by
    its unitary effect; elsewhere it is validated nationally (Art. 65 EPC). -/
def nationalValidationPossible (reg : Date) (s : MemberState) : Bool := !inScope reg s

/-- A unitary patent registered later never covers fewer States: ratifications only add. -/
theorem inScope_mono {s : MemberState} {d₁ d₂ : Date} (h : d₁.toDays ≤ d₂.toDays)
    (h1 : inScope d₁ s = true) : inScope d₂ s = true := by
  unfold inScope upcExclusiveAt at *
  cases hf : upcFrom s with
  | none => simp [hf] at h1
  | some f => simp [hf] at h1 ⊢; exact ⟨h1.1, by omega⟩

/-- Unitary effect requires participation in enhanced cooperation. -/
theorem participating_of_inScope {s : MemberState} {d : Date} (h : inScope d s = true) :
    participating s = true := by
  unfold inScope at h; simp only [Bool.and_eq_true] at h; exact h.1

/-- States where the UPCA is not in force are never covered, whatever the registration date. -/
theorem not_inScope_of_no_upc (s : MemberState) (h : upcFrom s = none) (d : Date) :
    inScope d s = false := by
  simp [inScope, upcExclusiveAt, h]

/-- Spain and Croatia never: they are outside enhanced cooperation. -/
theorem spain_croatia_outside (d : Date) : inScope d ES = false ∧ inScope d HR = false :=
  ⟨not_inScope_of_no_upc ES rfl d, not_inScope_of_no_upc HR rfl d⟩

/-- Poland participates in enhanced cooperation but, without the UPCA, no unitary patent
    covers it. -/
theorem poland_participating_not_covered (d : Date) :
    participating PL = true ∧ inScope d PL = false :=
  ⟨rfl, not_inScope_of_no_upc PL rfl d⟩

/-- Art. 4(2): no double protection: a covered State admits no national validation. -/
theorem no_double_protection (reg : Date) (s : MemberState) :
    inScope reg s = true → nationalValidationPossible reg s = false := by
  intro h; simp [nationalValidationPossible, h]

/-! ## Effects (Arts. 3, 6) -/

/-- Acts on a unitary patent (Art. 3(2)). -/
inductive Act where
  | limitation | transfer | revocation | lapse | licence
  deriving DecidableEq, Repr

/-- Art. 3(2): only licences may cover part of the territory; the other acts take effect in
    respect of all the participating States in which the patent has unitary effect. -/
def mayBePartial : Act → Bool
  | .licence => true
  | _ => false

/-- Art. 3(1) second subparagraph: different sets of claims for different participating States
    exclude unitary effect. -/
def claimsAllowUnitaryEffect (sameSetOfClaims : Bool) : Bool := sameSetOfClaims

/-- Art. 6: the rights do not extend to acts concerning a product placed on the market in the
    Union by or with the consent of the proprietor, unless there are legitimate grounds to
    oppose further commercialisation. Returns whether the act may infringe. -/
def rightsExtendTo (placedInUnionWithConsent legitimateGrounds : Bool) : Bool :=
  !placedInUnionWithConsent || legitimateGrounds

/-- Exhaustion is Union-wide: consent to marketing anywhere in the Union exhausts the right in
    every State of unitary effect, absent legitimate grounds. -/
theorem exhaustion (lg : Bool) (h : lg = false) : rightsExtendTo true lg = false := by
  simp [rightsExtendTo, h]

/-! ## Object of property (Art. 7) -/

/-- An applicant as entered in the European Patent Register on the filing date. -/
structure Applicant where
  /-- Residence or principal place of business, if in a Member State. -/
  residence : Option MemberState
  /-- Other places of business in Member States. -/
  placesOfBusiness : List MemberState
  deriving DecidableEq, Repr

/-- The applicant's residence, if it is in a State of unitary effect. -/
def residenceIn (eff : MemberState → Bool) (a : Applicant) : Option MemberState :=
  match a.residence with
  | some s => if eff s then some s else none
  | none => none

/-- First applicant (in the order of entry) whose residence is in a State of effect. -/
def firstResidence (eff : MemberState → Bool) : List Applicant → Option MemberState
  | [] => none
  | a :: as => match residenceIn eff a with
    | some s => some s
    | none => firstResidence eff as

/-- First applicant (in the order of entry) with a place of business in a State of effect. -/
def firstPlaceOfBusiness (eff : MemberState → Bool) : List Applicant → Option MemberState
  | [] => none
  | a :: as => match a.placesOfBusiness.find? eff with
    | some s => some s
    | none => firstPlaceOfBusiness eff as

/-- Art. 7(1) to (3): the State whose national law governs the unitary patent as an object of
    property. `eff` gives the States in which the patent has unitary effect. Art. 7(3): Germany,
    where the European Patent Organisation has its headquarters (Art. 6(1) EPC). -/
def propertyLaw (eff : MemberState → Bool) (applicants : List Applicant) : MemberState :=
  match firstResidence eff applicants with
  | some s => s
  | none => match firstPlaceOfBusiness eff applicants with
    | some s => s
    | none => DE

theorem firstResidence_eff (eff : MemberState → Bool) :
    ∀ (l : List Applicant) (s : MemberState), firstResidence eff l = some s → eff s = true
  | [], _, h => by simp [firstResidence] at h
  | a :: as, s, h => by
    unfold firstResidence at h
    cases hr : residenceIn eff a with
    | none => rw [hr] at h; exact firstResidence_eff eff as s h
    | some t =>
      rw [hr] at h; cases h
      unfold residenceIn at hr
      split at hr
      · split at hr
        · cases hr; assumption
        · cases hr
      · cases hr

theorem firstPlaceOfBusiness_eff (eff : MemberState → Bool) :
    ∀ (l : List Applicant) (s : MemberState), firstPlaceOfBusiness eff l = some s → eff s = true
  | [], _, h => by simp [firstPlaceOfBusiness] at h
  | a :: as, s, h => by
    unfold firstPlaceOfBusiness at h
    cases hf : a.placesOfBusiness.find? eff with
    | none => rw [hf] at h; exact firstPlaceOfBusiness_eff eff as s h
    | some t => rw [hf] at h; cases h; exact List.find?_some hf

/-- Art. 7: the governing law is that of a State of unitary effect, or German law. -/
theorem propertyLaw_spec (eff : MemberState → Bool) (l : List Applicant) :
    eff (propertyLaw eff l) = true ∨ propertyLaw eff l = DE := by
  unfold propertyLaw
  cases h1 : firstResidence eff l with
  | some s => exact Or.inl (firstResidence_eff eff l s h1)
  | none =>
    cases h2 : firstPlaceOfBusiness eff l with
    | some s => exact Or.inl (firstPlaceOfBusiness_eff eff l s h2)
    | none => exact Or.inr rfl

/-- Art. 7(1)(a) and 7(2): a residence of the first joint applicant prevails over everything. -/
theorem propertyLaw_first_residence (eff : MemberState → Bool) (a : Applicant)
    (as : List Applicant) (s : MemberState) (hr : a.residence = some s) (he : eff s = true) :
    propertyLaw eff (a :: as) = s := by
  simp [propertyLaw, firstResidence, residenceIn, hr, he]

/-! ## Translation arrangements (Regulation 1260/2012) -/

/-- Last day of the transitional period if it is not terminated earlier (Art. 6(5): twelve years
    from the date of application). -/
def transitionalLastDay : Date := ⟨2035, 5, 31⟩

/-- The last day is the day before the twelfth anniversary of the date of application. -/
theorem transitionalLastDay_spec :
    transitionalLastDay.toDays + 1 = (applicationFrom.addMonths 144).toDays := by decide

/-- Art. 6(1), (4), (5): whether a request submitted on `d` falls within the transitional period.
    `termination` is the first day without translation requirement if the period is terminated
    on a Commission proposal. -/
def transitionalApplies (termination : Option Date) (d : Date) : Bool :=
  decide (applicationFrom.toDays ≤ d.toDays) && decide (d.toDays ≤ transitionalLastDay.toDays) &&
  (match termination with
   | some t => decide (d.toDays < t.toDays)
   | none => true)

/-- Art. 6(5): the period lapses after twelve years at the latest. -/
theorem transitional_lapses (t : Option Date) (d : Date)
    (h : transitionalLastDay.toDays < d.toDays) : transitionalApplies t d = false := by
  unfold transitionalApplies
  have : decide (d.toDays ≤ transitionalLastDay.toDays) = false := by simp; omega
  simp [this]

/-- A termination can only shorten the transitional period. -/
theorem termination_shortens (t : Date) (d : Date) (h : transitionalApplies (some t) d = true) :
    transitionalApplies none d = true := by
  unfold transitionalApplies at *
  simp only [Bool.and_eq_true] at h ⊢
  exact ⟨h.1, trivial⟩

/-- Art. 6(1): the translation required with the request: into English where the language of the
    proceedings is French or German; into any other official EU language where it is English. -/
def translationOk (pl : ProcLanguage) : Option Language → Bool
  | none => false
  | some l => match pl with
    | .fr | .de => l == .en
    | .en => l != .en

/-- A translation into the language of the proceedings itself never satisfies Art. 6(1). -/
theorem translation_differs (pl : ProcLanguage) (l : Language)
    (h : translationOk pl (some l) = true) : l ≠ pl.toLanguage := by
  cases pl <;> cases l <;> simp_all [translationOk, ProcLanguage.toLanguage]

/-- Art. 6(3): expert evaluations six years after the date of application and every two years
    thereafter (`k = 0, 1, ...`). -/
def evaluationDate (k : Nat) : Date := applicationFrom.addMonths (12 * (6 + 2 * k))

/-- Art. 16(1) of 1257/2012: Commission reports three years after the first European patent with
    unitary effect took effect (1 June 2023) and every five years thereafter. -/
def reportDate (k : Nat) : Date := applicationFrom.addMonths (12 * (3 + 5 * k))

/-- Art. 4(1): the alleged infringer may require a full translation into an official language
    of the participating State where the alleged infringement took place or of the Member State
    of his domicile. -/
def infringerMayChoose (infringementState domicile : MemberState) (l : Language) : Bool :=
  (participating infringementState && (officialLanguages infringementState).contains l) ||
  (officialLanguages domicile).contains l

/-- Art. 4(4): in a damages claim, the court weighs (in particular for SMEs, natural persons,
    non-profit organisations, universities and public research organisations) whether the
    infringer acted without knowing or reasonable grounds for knowing, before receiving the
    translation. Returns whether that good faith is to be taken into consideration. -/
def goodFaithBeforeTranslation (beforeTranslation knewOrShouldHaveKnown : Bool) : Bool :=
  beforeTranslation && !knewOrShouldHaveKnown

/-! ### Compensation scheme (Art. 5 of 1260/2012, Rules 8 to 11 UPR, Art. 4 RFeesUPP) -/

/-- Categories of proprietor. -/
inductive Category where
  | sme | naturalPerson | nonProfit | university | publicResearch | other
  deriving DecidableEq, Repr

/-- A proprietor or applicant for the compensation scheme. -/
structure Party where
  category : Category
  /-- Residence or principal place of business in a Member State of the Union (any State, not
      only participating ones). -/
  residenceInUnion : Bool
  deriving DecidableEq, Repr

/-- Rule 8(1), (2) UPR. -/
def Party.qualifies (p : Party) : Bool := p.category != .other && p.residenceInUnion

/-- Rule 8(1) and (5): filing in an official EU language other than English, French or German. -/
def compensableLanguage (l : Language) : Bool := l != .en && l != .fr && l != .de

/-- A request for compensation. -/
structure CompensationRequest where
  filingLanguage : Language
  proprietors : List Party
  /-- The initial applicants, if the application or patent was transferred before the request
      for unitary effect (Rule 8(4)). -/
  initialApplicants : Option (List Party)
  /-- Filed together with the request for unitary effect (Rule 9(1)). -/
  withRequest : Bool
  deriving Repr

/-- Rules 8 and 9 UPR: entitlement to compensation (multiple proprietors: each must qualify,
    Rule 8(3); after a transfer, the initial applicant too, Rule 8(4)). -/
def compensationGranted (r : CompensationRequest) : Bool :=
  compensableLanguage r.filingLanguage && r.withRequest && !r.proprietors.isEmpty &&
  r.proprietors.all Party.qualifies &&
  (match r.initialApplicants with
   | none => true
   | some l => l.all Party.qualifies)

/-- Art. 4(1) RFeesUPP: the lump sum, in euro cents (EUR 500). -/
def compensationCents : Nat := 50000

/-- Rule 10(4) UPR and Art. 4(2) RFeesUPP: after a false declaration, the proprietor repays the
    compensation plus an administrative fee of 50 % of it, with the next renewal fee. -/
def falseDeclarationRepaymentCents : Nat := compensationCents + compensationCents / 2

/-- Applications filed in an EPO language never give compensation. -/
theorem no_compensation_epo_language (r : CompensationRequest) (pl : ProcLanguage)
    (h : r.filingLanguage = pl.toLanguage) : compensationGranted r = false := by
  cases pl <;> simp [compensationGranted, compensableLanguage, h, ProcLanguage.toLanguage]

/-- A large enterprise among the proprietors excludes compensation. -/
theorem no_compensation_other (r : CompensationRequest) (p : Party) (hp : p ∈ r.proprietors)
    (hc : p.category = .other) : compensationGranted r = false := by
  have : r.proprietors.all Party.qualifies = false := by
    rw [List.all_eq_false]; exact ⟨p, hp, by simp [Party.qualifies, hc]⟩
  simp [compensationGranted, this]

/-! ## Request for unitary effect (Art. 9(1)(g), (h), Rules 5 to 7 and 22 UPR) -/

/-- Rule 6(1) UPR: the request is due no later than one month after the publication of the
    mention of grant; Rule 134(1) EPC extends a period ending on a day the EPO is closed.
    Day number of the last day. -/
def requestDeadline (closed : List Date) (grantPublished : Date) : Nat :=
  Reg1182_71.nextWorkingDay closed (grantPublished.addMonths 1).toDays

/-- Rule 22(2) UPR: re-establishment in respect of the Rule 6(1) period must be requested within
    two months of the expiry of that period (no Rule 134 extension modelled). -/
def reestablishmentDeadline (grantPublished : Date) : Date :=
  (grantPublished.addMonths 1).addMonths 2

/-- A request for unitary effect. -/
structure Request where
  grantPublished : Date
  filedOn : Date
  /-- Art. 3(1), Rule 5(2)(a): the same set of claims for all participating States. -/
  sameClaims : Bool
  /-- Rule 5(2)(b): proprietor subject to Art. 5s(2) of Regulation 833/2014 (Russia sanctions). -/
  proprietorSanctioned : Bool := false
  proceedingsLanguage : ProcLanguage
  /-- Art. 3(2) of 1260/2012 and Rule 6(2) UPR: filed in the language of the proceedings. -/
  inLanguageOfProceedings : Bool := true
  /-- The language of the full translation filed with the request, if any. -/
  translation : Option Language := none
  deriving Repr

/-- Outcomes of the examination (Rule 7 UPR). -/
inductive Outcome where
  | registered | invitationToCorrect | rejected
  deriving DecidableEq, Repr

/-- Rule 6(1) and Art. 18(6): timeliness and eligibility of the patent. -/
def Request.timely (closed : List Date) (r : Request) : Bool :=
  grantEligible r.grantPublished && decide (r.filedOn.toDays ≤ requestDeadline closed r.grantPublished)

/-- Rule 6(2) UPR and Art. 6(1) of 1260/2012: formal requirements (language and, during the
    transitional period, the translation). -/
def Request.formalOk (termination : Option Date) (r : Request) : Bool :=
  r.inLanguageOfProceedings &&
  (!transitionalApplies termination r.filedOn || translationOk r.proceedingsLanguage r.translation)

/-- Rule 7 UPR: register; invite to correct within one non-extendable month (Rule 7(3)); or
    reject (Rule 7(2): Rule 5(2) not met, or the request late). -/
def decide' (closed : List Date) (termination : Option Date) (r : Request) : Outcome :=
  if r.sameClaims && !r.proprietorSanctioned && r.timely closed then
    if r.formalOk termination then .registered else .invitationToCorrect
  else .rejected

/-- A registered request had the same claims, a non-sanctioned proprietor, was in time, and
    carried the required translation if filed during the transitional period. -/
theorem registered_spec (closed : List Date) (t : Option Date) (r : Request)
    (h : decide' closed t r = .registered) :
    r.sameClaims = true ∧ r.proprietorSanctioned = false ∧ r.timely closed = true ∧
    (transitionalApplies t r.filedOn = true → translationOk r.proceedingsLanguage r.translation = true) := by
  unfold decide' at h
  by_cases h1 : (r.sameClaims && !r.proprietorSanctioned && r.timely closed) = true
  · simp only [h1, ↓reduceIte] at h
    by_cases h2 : r.formalOk t = true
    · simp only [Bool.and_eq_true, Bool.not_eq_true'] at h1
      refine ⟨h1.1.1, h1.1.2, h1.2, fun ht => ?_⟩
      unfold Request.formalOk at h2
      simp only [Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true'] at h2
      rcases h2.2 with h3 | h3
      · rw [ht] at h3; cases h3
      · exact h3
    · simp only [h2] at h; cases h
  · simp only [h1] at h; cases h

/-- Different sets of claims always lead to rejection (Art. 3(1)). -/
theorem different_claims_rejected (closed : List Date) (t : Option Date) (r : Request)
    (h : r.sameClaims = false) : decide' closed t r = .rejected := by
  simp [decide', h]

/-- Outside the transitional period no translation is needed: the outcome does not depend on it. -/
theorem translation_irrelevant_after (closed : List Date) (t : Option Date) (r : Request)
    (x : Option Language) (h : transitionalApplies t r.filedOn = false) :
    decide' closed t { r with translation := x } = decide' closed t r := by
  simp [decide', Request.formalOk, Request.timely, h]

/-! ## Renewal fees (Arts. 11 to 13, Rules 13 and 14 UPR, Arts. 2 and 3 RFeesUPP) -/

/-- Art. 2(1) item 1 RFeesUPP: renewal fee in euros for patent year `k`, counted from the filing
    date (no fee for the first year; none after the twentieth, Rule 14(1)(a)). -/
def renewalFee : Nat → Nat
  | 2 => 35 | 3 => 105 | 4 => 145 | 5 => 315 | 6 => 475 | 7 => 630 | 8 => 815 | 9 => 990
  | 10 => 1175 | 11 => 1460 | 12 => 1775 | 13 => 2105 | 14 => 2455 | 15 => 2830 | 16 => 3240
  | 17 => 3640 | 18 => 4055 | 19 => 4455 | 20 => 4855
  | _ => 0

/-- Art. 12(1)(a): the fees are progressive throughout the term. -/
theorem renewalFee_progressive : ∀ k, k < 20 → 2 ≤ k → renewalFee k < renewalFee (k + 1) := by
  decide

/-- The total of all nineteen annual fees is EUR 35 555. -/
theorem renewalFee_total : ((List.range 21).map renewalFee).foldl (· + ·) 0 = 35555 := by decide

/-- Fee in cents, with the Art. 8 / Rule 12(1) UPR reduction of 15 % (Art. 3 RFeesUPP) if a
    statement on licences of right was received before the fee fell due. -/
def feeCents (k : Nat) (licenceOfRight : Bool) : Nat :=
  if licenceOfRight then renewalFee k * 85 else renewalFee k * 100

/-- Art. 2(1) item 2 RFeesUPP: additional fee for belated payment, 50 % of the belated renewal
    fee (rounded down to the cent). -/
def surchargeCents (k : Nat) (licenceOfRight : Bool) : Nat := feeCents k licenceOfRight / 2

/-- The licence-of-right reduction never increases a fee. -/
theorem lor_reduces (k : Nat) : feeCents k true ≤ feeCents k false := by
  simp [feeCents]; omega

/-- Rule 12(2) UPR: withdrawing the statement takes effect only once the reductions received
    are paid back; the amount owed for the fees paid with the reduction. -/
def withdrawalRepaymentCents (yearsReduced : List Nat) : Nat :=
  (yearsReduced.map fun k => feeCents k false - feeCents k true).foldl (· + ·) 0

/-- First day of patent year `k` (year 1 starts on the filing date). -/
def yearStart (filing : Date) (k : Nat) : Date := filing.addMonths (12 * (k - 1))

/-- Last day of the month of `d`. -/
def endOfMonth (d : Date) : Date := ⟨d.year, d.month, daysInMonth d.year d.month⟩

/-- Rule 13(2) UPR: the fee for year `k` is due on the last day of the month containing the
    anniversary of the filing date that starts that year. -/
def dueDate (filing : Date) (k : Nat) : Date := endOfMonth (yearStart filing k)

/-- Art. 11(1) and Rule 13(1) UPR: a unitary renewal fee is due for year `k` if `k` is between
    2 and 20 and the year begins after the year in which the mention of grant was published. -/
def unitaryFeeYear (filing grantPublished : Date) (k : Nat) : Bool :=
  decide (2 ≤ k) && decide (k ≤ 20) &&
  decide (grantPublished.toDays < (yearStart filing k).toDays)

/-- The years for which unitary renewal fees are due. -/
def unitaryFeeYears (filing grantPublished : Date) : List Nat :=
  (List.range 21).filter (unitaryFeeYear filing grantPublished)

/-- Total unitary renewal fees in cents over the life of the patent, if all are paid. -/
def lifetimeFeesCents (filing grantPublished : Date) (licenceOfRight : Bool) : Nat :=
  ((unitaryFeeYears filing grantPublished).map fun k => feeCents k licenceOfRight).foldl (· + ·) 0

/-- At most nineteen unitary renewal fees can ever be due. -/
theorem unitaryFeeYears_length_le (f g : Date) : (unitaryFeeYears f g).length ≤ 19 := by
  unfold unitaryFeeYears
  have : ∀ k ∈ List.range 21, unitaryFeeYear f g k = true → 2 ≤ k := by
    intro k _ hk; simp [unitaryFeeYear] at hk; omega
  have hsub : (List.range 21).filter (unitaryFeeYear f g) =
      ((List.range 21).filter (fun k => decide (2 ≤ k))).filter (unitaryFeeYear f g) := by
    rw [List.filter_filter]
    apply List.filter_congr
    intro k hk
    by_cases h : unitaryFeeYear f g k = true
    · simp [h, this k hk h]
    · simp at h; simp [h]
  rw [hsub]
  exact Nat.le_trans (List.length_filter_le _ _) (by decide)

/-- Payment window for one renewal fee. -/
structure FeeWindow where
  /-- The due date (Rule 13(2), or the notification date under Rule 13(5)); lapse is deemed to
      occur on it (Rule 14(2)). -/
  due : Date
  /-- Last day of payment without additional fee. -/
  noSurchargeUntil : Date
  /-- Last day of payment with the additional fee (Rule 13(3)). -/
  surchargeUntil : Date
  deriving DecidableEq, Repr

/-- The six-month grace period of Rule 13(3) UPR (see the assumptions). -/
def graceEnd (due : Date) : Date :=
  if due.day == daysInMonth due.year due.month then endOfMonth (due.addMonths 6)
  else due.addMonths 6

/-- Rules 13(2) to (5) UPR: payment window for year `k`, given the publication of the mention of
    grant and the notification of the registration of unitary effect (Rule 7(1)). -/
def window (filing grantPublished notified : Date) (k : Nat) : FeeWindow :=
  let normal := dueDate filing k
  if grantPublished.toDays ≤ normal.toDays ∧ normal.toDays ≤ notified.toDays then
    -- Rule 13(5): due on the notification date, payable within three months without surcharge.
    { due := notified, noSurchargeUntil := notified.addMonths 3, surchargeUntil := graceEnd notified }
  else if notified.toDays < normal.toDays ∧ normal.toDays ≤ (notified.addMonths 3).toDays then
    -- Rule 13(4): falling due within three months of the notification.
    { due := normal, noSurchargeUntil := notified.addMonths 3, surchargeUntil := graceEnd normal }
  else { due := normal, noSurchargeUntil := normal, surchargeUntil := graceEnd normal }

/-- Rule 13(2) second sentence: a fee may not be validly paid more than three months before it
    falls due. -/
def notTooEarly (paidOn due : Date) : Bool := decide (due.toDays ≤ (paidOn.addMonths 3).toDays)

/-- Result of a payment (or of no payment). -/
inductive Payment where
  | inTime | withSurcharge | lapsed
  deriving DecidableEq, Repr

/-- Classification of a payment date (`none`: never paid) against a window. -/
def classify (w : FeeWindow) : Option Date → Payment
  | none => .lapsed
  | some p =>
    if p.toDays ≤ w.noSurchargeUntil.toDays then .inTime
    else if p.toDays ≤ w.surchargeUntil.toDays then .withSurcharge
    else .lapsed

/-- Art. 11(2), Rule 14(1)(b) and (2): an unpaid fee makes the patent lapse, deemed on the due
    date; otherwise `none`. -/
def lapseOn (w : FeeWindow) (p : Option Date) : Option Date :=
  if classify w p == .lapsed then some w.due else none

/-- Rule 14(1)(a): the patent lapses at the latest 20 years after the filing date. -/
def termEnd (filing : Date) : Date := filing.addMonths 240

/-- Paying earlier is never worse: a payment in time stays in time if made earlier. -/
theorem classify_earlier (w : FeeWindow) (p q : Date) (hpq : p.toDays ≤ q.toDays)
    (h : classify w (some q) = .inTime) : classify w (some p) = .inTime := by
  simp only [classify] at h ⊢
  by_cases hq : q.toDays ≤ w.noSurchargeUntil.toDays
  · simp [Nat.le_trans hpq hq]
  · simp only [hq, ↓reduceIte] at h; split at h <;> cases h

/-- Not paying at all always ends in lapse. -/
theorem unpaid_lapses (w : FeeWindow) : lapseOn w none = some w.due := rfl

/-! ### Distribution (Art. 13) -/

/-- Art. 13(1): the EPO retains 50 % of the renewal fees (rounded down here). -/
def epoShare (totalCents : Nat) : Nat := totalCents / 2

/-- Art. 13(1): the remainder is distributed to the participating States (key set by the Select
    Committee under Art. 9(2) and the criteria of Art. 13(2), not modelled). -/
def statesShare (totalCents : Nat) : Nat := totalCents - epoShare totalCents

/-- The two shares exhaust the fees and are equal up to one cent. -/
theorem shares_sum (t : Nat) :
    epoShare t + statesShare t = t ∧ epoShare t ≤ statesShare t ∧ statesShare t ≤ epoShare t + 1 := by
  unfold statesShare epoShare; omega

/-! ## Regulation 1260/2012: subject matter, definitions, court translations, entry into force
    (Arts. 1, 2, 4(2), 4(3) and 7) -/

/-- Art. 1: the Regulation implements the enhanced cooperation authorised by Decision
    2011/167/EU, for translation arrangements only (the substance is in 1257/2012). -/
inductive Reg1260Matter where
  | translationArrangements
  deriving DecidableEq, Repr

/-- Art. 1 and Art. 7, last sentence: binding in the participating Member States only. -/
def reg1260Binding (s : MemberState) : Bool := participating s

/-- Art. 2(a): a European patent with unitary effect benefits from unitary effect in the
    participating States by virtue of 1257/2012 (registration within the scope of `inScope`). -/
def isUnitaryPatent (europeanPatent unitaryEffectRegistered : Bool) : Bool :=
  europeanPatent && unitaryEffectRegistered

/-- Art. 2(b): the language of the proceedings is one of the EPO's official languages
    (Art. 14(3) EPC): `ProcLanguage`. -/
def proceedingsLanguages : List ProcLanguage := [.en, .fr, .de]

/-- Art. 4(1) and (2): who requests a full translation in a dispute and into which language. -/
inductive TranslationRequest where
  /-- Art. 4(1): an alleged infringer, at its choice of language (`infringerMayChoose`). -/
  | byAllegedInfringer (infringementState domicile : MemberState) (l : Language)
  /-- Art. 4(2): a competent court, into the language of its proceedings. -/
  | byCourt (courtLanguage l : Language)

/-- Art. 4(1) and (2): the proprietor must provide the full translation requested. -/
def mustTranslate : TranslationRequest → Bool
  | .byAllegedInfringer s d l => infringerMayChoose s d l
  | .byCourt c l => c == l

/-- Art. 4(3): who bears the cost of the translations of Art. 4(1) and (2). -/
def translationCostBorneBy (_r : TranslationRequest) : String := "patent proprietor"

/-- Art. 7(1): publication in OJ L 361 of 31 December 2012; entry into force on the twentieth
    day following, 20 January 2013. -/
def reg1260Published : Date := ⟨2012, 12, 31⟩
def reg1260InForce : Date := reg1260Published.addDays 20

/-- Art. 7(2): it applies from the same date as 1257/2012, 1 June 2023 (`applicationFrom`),
    long after its entry into force. -/
theorem reg1260_inForce_before_application : reg1260InForce < applicationFrom := by decide

end EuLaw.IP.UnitaryPatent
