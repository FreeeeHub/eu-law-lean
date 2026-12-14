import EuLawLean.Citizenship.VisaFormat

/-!
# Tests for Regulation (EC) No 1683/95 (uniform format for visas)

Realistic cases for Arts. 1 to 5, 7 and 8, the 2017 Annex (sticker), the transitional rules
of Regulation 2017/1370 and the digital visa of Regulation 2023/2685.
-/

namespace EuLaw.Citizenship.VisaFormatTests

open EuLaw.Time EuLaw.Citizenship.VisaFormat
open EuLaw.Institutions.OfficialJournal (Language officialLanguages)

-- Art. 8 and the amending acts: entry into force
#guard inForce == ⟨1995, 8, 3⟩
#guard reg2017InForce == ⟨2017, 8, 17⟩
#guard reg2023InForce == ⟨2023, 12, 27⟩

-- Art. 8: application of Art. 1 and the photograph deadline, for measures adopted on 7 Feb 1996
#guard art1ApplicableFrom ⟨1996, 2, 7⟩ == ⟨1996, 8, 7⟩
#guard photographDeadline ⟨1996, 2, 7⟩ == ⟨2001, 2, 7⟩

-- Regulation 2017/1370: specifications adopted on 30 Nov 2018 (assumed), applied 28 Feb 2020
#guard annex2017LatestApplication ⟨2018, 11, 30⟩ == ⟨2020, 2, 29⟩
#guard annex2017OnTime ⟨2018, 11, 30⟩ ⟨2020, 2, 28⟩
#guard !annex2017OnTime ⟨2018, 11, 30⟩ ⟨2020, 3, 1⟩
#guard oldStickerAllowed ⟨2020, 2, 28⟩ ⟨2020, 8, 27⟩
#guard !oldStickerAllowed ⟨2020, 2, 28⟩ ⟨2020, 8, 28⟩
#guard newStickerRequired ⟨2020, 2, 28⟩ ⟨2020, 9, 1⟩

-- Regulation 2023/2685: regime with and without a Commission decision
#guard regime none ⟨2026, 12, 11⟩ == .sticker
#guard regime (some ⟨2028, 6, 1⟩) ⟨2028, 5, 31⟩ == .sticker
#guard regime (some ⟨2028, 6, 1⟩) ⟨2028, 6, 1⟩ == .digital
#guard decisionMayBeAdopted ⟨true, true, true⟩
#guard !decisionMayBeAdopted ⟨true, true, false⟩

-- Regulation 2023/2685, Art. 2(3): yearly reports from 1 December 2026
#guard reportDue none 2026
#guard reportDue none 2030
#guard !reportDue none 2025
#guard reportDue (some ⟨2027, 12, 1⟩) 2027
#guard !reportDue (some ⟨2027, 11, 30⟩) 2027

-- Arts. 1 and 5: a short-stay visa issued by France on 11 Dec 2026
def schengenVisa : Authorisation := { visaCodeArt2_2a := true }
def nationalLongStay : Authorisation := { visaCodeArt2_2a := false }
#guard requiredFormat none ⟨2026, 12, 11⟩ schengenVisa == some .sticker
#guard requiredFormat (some ⟨2028, 6, 1⟩) ⟨2028, 7, 1⟩ schengenVisa == some .digitalVisa
#guard requiredFormat none ⟨2026, 12, 11⟩ nationalLongStay == none

-- Art. 7: national long-stay visa on the uniform format
#guard useLawful nationalLongStay true
#guard !useLawful nationalLongStay false
#guard costsBorneByRequester .ireland true false
#guard !costsBorneByRequester .ireland false false

-- Art. 2: specifications and secrecy
#guard art2Applies ⟨2023, 12, 27⟩
#guard !art2Applies ⟨2023, 12, 26⟩
#guard mayAccessSpecs true true
#guard !mayAccessSpecs true false
#guard committeePeriodMonths == 2

-- Art. 3(2): Belgium, Luxembourg and the Netherlands may share one printing body
def beneluxBodies : List Designation :=
  [⟨"BE", "Benelux printer", true⟩, ⟨"LU", "Benelux printer", true⟩, ⟨"NL", "Benelux printer", true⟩]
#guard designationsOk ["BE", "LU", "NL"] beneluxBodies
#guard !designationsOk ["BE", "LU", "NL"] (⟨"BE", "Second printer", true⟩ :: beneluxBodies)
#guard !designationsOk ["BE", "LU", "NL", "FR"] beneluxBodies
#guard art3InForce .sticker && !art3InForce .digital

-- Art. 4
#guard holderEntitled .verify false
#guard !holderEntitled .delete false
#guard mrzItemAllowed .literal ⟨[11], false⟩
#guard !mrzItemAllowed .literal ⟨[14], false⟩
#guard mrzItemAllowed .sectionsToComplete ⟨[14], false⟩
#guard art4_2InForce .sticker && !art4_2InForce .digital

-- Annex, boxes 3 and 6: a Belgian sticker shows BNL but its number starts with BEL
#guard box3Code "BEL" == "BNL"
#guard box3Code "FRA" == "FRA"
#guard stickerNumber "BEL" "012345678" == "BEL012345678"
#guard nationalNumberOk "012345678"
#guard !nationalNumberOk "01234567"
#guard !nationalNumberOk "01234567X"

-- Annex: a French sticker
def frSticker : Sticker :=
  { icao := "FRA", colourPortrait := true, kinegram := true, box3 := "FRA",
    box3OpticallyVariable := true, visaWord := true, stateNameLanguages := [.en, .fr, .de],
    box4Code := "FRA", nationalNumber := "123456789",
    box5 := ⟨.black, .horizontal, 1⟩, box6 := ⟨.red, .vertical, 2⟩, latentEU := true,
    latentCode := "FRA", captionLanguages := [.en, .fr],
    entries := mandatoryEntries, mrzBackgroundLanguages := officialLanguages }
#guard stickerCompliant frSticker
#guard !stickerCompliant { frSticker with stateNameLanguages := [.en, .fr] }
#guard !stickerCompliant { frSticker with box6 := ⟨.black, .vertical, 2⟩ }
#guard !stickerCompliant { frSticker with entries := mandatoryEntries.erase .remarks }
#guard !stickerCompliant { frSticker with mrzBackgroundLanguages := [.en, .fr] }
#guard stickerCompliant { frSticker with captionLanguages := [.en, .fr, .de] }
#guard stickerCompliant { frSticker with entries := mandatoryEntries ++ [.barcode2D] }

-- Annex: a Dutch sticker must show BNL in boxes 3 and 8 and NLD in box 4(c)
def nlSticker : Sticker :=
  { frSticker with
    icao := "NLD"
    box3 := "BNL"
    box4Code := "NLD"
    latentCode := "BNL"
    stateNameLanguages := [.en, .fr, .nl] }
#guard stickerCompliant nlSticker
#guard !stickerCompliant { nlSticker with box3 := "NLD", latentCode := "NLD" }

-- Annex of Regulation 2023/2685: the digital visa
def plainCase : DigitalCase := { kind := .uniform }
def ltvCase : DigitalCase := { kind := .limitedTerritorial }
def familyExtended : DigitalCase := { kind := .uniform, freeMovementFamily := true, extended := true }
#guard (requiredFields plainCase).length == 20
#guard (requiredFields ltvCase).length == 21
#guard (requiredFields familyExtended).length == 22
#guard (requiredFields familyExtended).contains .extension
#guard !(requiredFields familyExtended).contains .confirmation
def plainVisa : DigitalVisa := ⟨requiredFields plainCase, true, true, true⟩
#guard digitalCompliant plainCase plainVisa
#guard !digitalCompliant ltvCase plainVisa
#guard !digitalCompliant plainCase { plainVisa with printable := false }
#guard !digitalCompliant plainCase { plainVisa with fields := plainVisa.fields.erase .facialImage }

-- Art. 6: examination procedure, no adoption without an opinion (Art. 13(1)(c) of 182/2011).
#guard art6Outcome .noOpinion == .cannotAdopt && art6Outcome .positive == .mustAdopt
#guard art6Outcome .negative == .cannotAdopt

end EuLaw.Citizenship.VisaFormatTests
