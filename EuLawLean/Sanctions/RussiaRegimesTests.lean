import EuLawLean.Sanctions.RussiaRegimes

/-!
# Russia and Ukraine regimes: tests

Stylised cases; every operator is fictional and listed persons are placeholders. Holidays are
left empty unless stated (weekends only).
-/

namespace EuLaw.Sanctions.RussiaRegimesTests

open EuLaw.Time EuLaw.Sanctions EuLaw.Sanctions.RussiaRegimes

def noHol : List Date := []

/-! ## Asset-freeze regimes -/

/-- A person listed under 2024/1485 on 20 May 2025 (fictional). Six months later: 20 November
    2025, a Thursday, later than the 28 August 2024 floor. -/
def listed1485 : Date := ⟨2025, 5, 20⟩

#guard divestmentDeadline reg1485 noHol listed1485 = (⟨2025, 11, 20⟩ : Date).toDays

/- A person listed on 27 May 2024 (the day the Regulation was adopted): six months later,
    27 November 2024, is later than the floor of 28 August 2024. -/
#guard divestmentDeadline reg1485 noHol ⟨2024, 5, 27⟩ = (⟨2024, 11, 27⟩ : Date).toDays

/-- A sale of shares of a Union subsidiary by a listed owner, completed on 1 October 2025,
    proceeds frozen, authorised: lawful. -/
def divestmentInTime : FreezeRequest :=
  { ground := .divestment, listedOn := listed1485, authorised := true,
    transferOn := some ⟨2025, 10, 1⟩ }

#guard freezePermitted reg1485 noHol divestmentInTime
/- The same sale completed on 1 December 2025 is late. -/
#guard !freezePermitted reg1485 noHol { divestmentInTime with transferOn := some ⟨2025, 12, 1⟩ }
/- No divestment derogation under 2024/2642. -/
#guard !freezePermitted reg2642 noHol divestmentInTime

/-- Extraordinary expenses notified on 1 September 2025 and authorised on 10 September: less
    than two weeks, unlawful; on 15 September: lawful. -/
def extraordinary : FreezeRequest :=
  { ground := .extraordinaryExpenses, listedOn := ⟨2024, 10, 8⟩, authorised := true,
    notifiedOn := some ⟨2025, 9, 1⟩, authorisedOn := some ⟨2025, 9, 10⟩ }

#guard !freezePermitted reg2642 noHol extraordinary
#guard freezePermitted reg2642 noHol { extraordinary with authorisedOn := some ⟨2025, 9, 15⟩ }
#guard freezePermitted reg208 noHol { extraordinary with authorisedOn := some ⟨2025, 9, 15⟩ }

/-- A UN agency delivering aid to a population where a 2024/2642 listed person controls a
    port: exempt without authorisation, unless the person bears an asterisk. -/
def unAid : FreezeRequest :=
  { ground := .humanitarianActor, listedOn := ⟨2024, 12, 16⟩, actor := some .unitedNations }

#guard freezePermitted reg2642 noHol unAid
#guard !freezePermitted reg2642 noHol { unAid with asterisk := true }
#guard !freezePermitted reg1485 noHol unAid
/- Under 2024/1485 the NGO uses the Art. 8 derogation, authorised (or deemed authorised). -/
#guard freezePermitted reg1485 noHol { unAid with ground := .humanitarian, authorised := true }
#guard !freezePermitted reg208 noHol { unAid with ground := .humanitarian, authorised := true }

/- Silence rule: request received Monday 6 October 2025; the fifth working day is Monday
    13 October; a refusal on 14 October comes too late. -/
#guard humanitarianDeemedGranted noHol ⟨2025, 10, 6⟩ (some ⟨2025, 10, 14⟩)
#guard !humanitarianDeemedGranted noHol ⟨2025, 10, 6⟩ (some ⟨2025, 10, 13⟩)

/-- An arbitral award of 2023 against a person listed under 208/2014 on 6 March 2014: rendered
    after listing, so Art. 5 cannot be used; a Union judgment of 2023 can. -/
def award : FreezeRequest :=
  { ground := .priorDecision, listedOn := ⟨2014, 3, 6⟩, authorised := true,
    decision := some ⟨.arbitral, ⟨2023, 6, 1⟩⟩ }

#guard !freezePermitted reg208 noHol award
#guard freezePermitted reg208 noHol { award with decision := some ⟨.judicialUnion, ⟨2023, 6, 1⟩⟩ }

/- Reporting: listed under 2024/2642 on 16 December 2024; six weeks: 27 January 2025. -/
#guard listedReportDeadline reg2642 noHol ⟨2024, 12, 16⟩ = some (⟨2025, 1, 27⟩ : Date).toDays
#guard failureToReport reg2642 noHol ⟨2024, 12, 16⟩ none ⟨2025, 2, 1⟩
#guard !failureToReport reg2642 noHol ⟨2024, 12, 16⟩ (some ⟨2025, 1, 20⟩) ⟨2025, 2, 1⟩

/- Information of other Member States: humanitarian authorisation under 2024/2642 on
    3 November 2025, within 4 weeks: 1 December 2025; 208/2014 sets no time limit. -/
#guard informDeadline reg2642 noHol .humanitarian ⟨2025, 11, 3⟩ = some (⟨2025, 12, 1⟩ : Date).toDays
#guard informDeadline reg208 noHol .basicNeeds ⟨2025, 11, 3⟩ = none

/- Durations. -/
#guard reg208.applicationEnd = ⟨2027, 3, 6⟩
#guard Reg269.Listing.activeOn { listedOn := ⟨2014, 3, 6⟩ } ⟨2027, 3, 6⟩ reg208.applicationEnd
#guard !Reg269.Listing.activeOn { listedOn := ⟨2014, 3, 6⟩ } ⟨2027, 3, 7⟩ reg208.applicationEnd

/- No claims (2024/2642 Art. 11(1)(c)): a third-country bank 51 % owned by an Annex IV bank is
    barred; at 50 % it is not. -/
#guard claimBarred2642 { outsideUnion := true, ownedShareBp := 5100 }
#guard !claimBarred2642 { outsideUnion := true, ownedShareBp := 5000 }

/-! ## 2024/2642 sectoral measures and 2024/1485 exports -/

/- A port authority servicing an Annex III vessel in distress: safety exception. -/
#guard transaction2642Allowed .tangibleAsset (some .safety) false
/- A grain sale through an Annex IV bank: food exception. -/
#guard transaction2642Allowed .annexIVPerson (some .foodMedical) false
#guard !transaction2642Allowed .annexIVPerson none true
/- A cable operator carrying an Annex V channel. -/
#guard !transaction2642Allowed .broadcast (some .judicial) true

/-- A Union firm sells interception software (Annex II) to a Russian telecom operator with an
    authorisation, without repression grounds: lawful; with grounds: unlawful. -/
def interception : ExportCase :=
  { item := .annexII, authorised := true, authorisedBefore := true }

#guard exportAllowed interception
#guard !exportAllowed { interception with repressionGrounds := true }
/- With grounds, but for an embassy network (Art. 3(4)(a)): lawful. -/
#guard exportAllowed { interception with repressionGrounds := true, purpose := some .diplomatic }
/- A journalist's helmet (Annex I) for personal use: exempt. -/
#guard exportAllowed { item := .annexI, protectivePersonalUse := true }

/-! ## Territorial regimes -/

/-- An Italian hotel group buys a hotel in Yalta (real estate, Crimea): unlawful even with an
    authorisation for humanitarian purposes (Art. 2c(8) does not cover Art. 2a). -/
def hotel : Activity :=
  { measure := .realEstate, startOn := ⟨2026, 6, 1⟩, authorised := true,
    authGround := some .humanitarian }

#guard !allowed reg692 noHol hotel
/- Maintenance of the safety of an existing building (Art. 2e(2)): authorisable. -/
#guard allowed reg692 noHol { hotel with authGround := some .maintenance }

/-- Execution of a 2013 contract: the authority informed on Monday 18 May 2026 for execution on
    Monday 25 May (five working days in advance): lawful; on Wednesday 20 May: too late. -/
def grandfathered : Activity :=
  { measure := .entityStake, startOn := ⟨2026, 5, 25⟩, contractOn := some ⟨2013, 4, 1⟩,
    informedOn := some ⟨2026, 5, 18⟩ }

#guard allowed reg692 noHol grandfathered
#guard !allowed reg692 noHol { grandfathered with informedOn := some ⟨2026, 5, 20⟩ }
/- Under 2022/263 the cutoff is 23 February 2022: a contract of 1 March 2022 is not covered. -/
#guard !allowed reg263 noHol { grandfathered with contractOn := some ⟨2022, 3, 1⟩ }
#guard allowed reg263 noHol { grandfathered with contractOn := some ⟨2021, 3, 1⟩ }

/- Wine from Crimea with a Ukrainian certificate of origin: may be imported. -/
#guard allowed reg692 noHol
  { measure := .importGoods, startOn := ⟨2026, 1, 5⟩,
    ukrainianCertificate := true }
#guard !allowed reg692 noHol { measure := .importGoods, startOn := ⟨2026, 1, 5⟩ }

/- A traveller carrying euro banknotes to Crimea for personal use. -/
#guard allowed reg692 noHol
  { measure := .banknotes, startOn := ⟨2026, 1, 5⟩,
    banknotePurpose := some .travel }

/- A cruise ship calling at Sevastopol in a storm emergency; without emergency it is barred. -/
#guard allowed reg692 noHol
  { measure := .cruisePort, startOn := ⟨2026, 7, 1⟩,
    maritimeEmergency := true }
#guard !allowed reg692 noHol { measure := .cruisePort, startOn := ⟨2026, 7, 1⟩ }

/- A tour operator selling trips to Mariupol (2022/263 Art. 6): barred. -/
#guard !allowed reg263 noHol { measure := .tourism, startOn := ⟨2026, 7, 1⟩ }

/-- A humanitarian NGO certified by a Member State delivers generators (Annex II, energy) to
    Donetsk: exempt under 2022/263 Art. 4a(1); in Crimea it needs an Art. 2e authorisation. -/
def generators : Activity :=
  { measure := .annexIIGoods, startOn := ⟨2026, 2, 2⟩, humanitarianActor := true }

#guard allowed reg263 noHol generators
#guard !allowed reg692 noHol generators
#guard allowed reg692 noHol { generators with authorised := true, authGround := some .healthEducation }

/-- Emergency export of a pump after a dam breach, exported Monday 2 February 2026 and notified
    Monday 9 February (fifth working day): lawful without prior authorisation; notified on
    10 February: not. -/
def pump : Activity :=
  { measure := .annexIIGoods, startOn := ⟨2026, 2, 2⟩, authGround := some .urgentPrevention,
    emergencyNotifiedOn := some ⟨2026, 2, 9⟩ }

#guard allowed reg692 noHol pump
#guard !allowed reg692 noHol { pump with emergencyNotifiedOn := some ⟨2026, 2, 10⟩ }

/- A law firm assisting a Crimean company in a Member State court (Art. 2c(5)). -/
#guard allowed reg692 noHol
  { measure := .construction, startOn := ⟨2026, 3, 2⟩,
    serviceException := some .judicialAccess }

/- No claims: a Russian company is barred; damages recoverable by a Union company without a
    remedy abroad. -/
#guard territorialClaimBarred { russian := true }
#guard mayRecoverDamages true { russian := true } false
#guard forumNecessitatis false true

/-! ## Regulation 2025/2600 -/

#guard cbrTransferProhibited { cbrAssets := true, authorised := true }
#guard cbrReportDue 0 = ⟨2026, 3, 14⟩
#guard cbrReportDue 3 = ⟨2026, 12, 14⟩
#guard cbrReviewDue 0 = ⟨2026, 12, 31⟩
#guard cbrReviewDue 1 = ⟨2027, 12, 31⟩
#guard !cbrMeasuresCease true true false
#guard cbrMeasuresCease true true true
#guard cbrExpiry = none

/-! ## Implementing regulations -/

#guard reg2025_1894.inForceFrom = ⟨2025, 9, 16⟩
#guard reg2025_1894.replacedPersons + reg2025_1894.replacedEntities = 276
#guard reg2025_968.inForceFrom = ⟨2025, 5, 22⟩
/- A deleted 269/2014 entry (fictional listing date) is no longer active from the entry into
    force of 2025/1894. -/
#guard Reg269.Listing.activeOn { listedOn := ⟨2022, 3, 15⟩, delistedOn := some reg2025_1894.inForceFrom }
  ⟨2025, 9, 15⟩
#guard !Reg269.Listing.activeOn { listedOn := ⟨2022, 3, 15⟩, delistedOn := some reg2025_1894.inForceFrom }
  ⟨2025, 9, 16⟩

/- Scope: a French national working in Moscow is bound by every regime (shared Art. 17-type
    clause). -/
#guard Reg269.applies { memberStateNational := true }

-- Regulation 2025/2600, Arts. 1, 3 and 7.
#guard cbrAims.length == 2
#guard !({ holdsControlsOrCounterparty := true, alreadyRequiredElsewhere := true, identifiesOwners := true, amountOrMarketValue := true, assetTypes := true } : CbrReport).required
#guard !({ holdsControlsOrCounterparty := true, alreadyRequiredElsewhere := false, identifiesOwners := true, amountOrMarketValue := false, assetTypes := true } : CbrReport).complete
#guard cbrRequestCopiedTo true == ["person", "competent authority of the Member State"]
#guard cbrInForce == ⟨2025, 12, 14⟩

end EuLaw.Sanctions.RussiaRegimesTests
