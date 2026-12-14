import EuLawLean.Food.Honey

/-!
# Tests for the Honey Directive 2001/110/EC

Realistic cases for Arts. 2 to 10 and Annexes I and II, with the origin rules of Directive
2024/1438 and the earlier versions.
-/

namespace EuLaw.Food.HoneyTests

open EuLaw.Time EuLaw.Food EuLaw.Food.Honey

-- Annex I, point 1, and Art. 2, point 1.
#guard isHoney ⟨true, true, true⟩
#guard !isHoney ⟨true, true, false⟩
#guard pressedHeatOk (some 45) && !pressedHeatOk (some 46) && pressedHeatOk none

-- Art. 2, point 2: names.
#guard nameAllowed .blossom .simpleHoney && nameAllowed .extracted .simpleHoney
#guard !nameAllowed .comb .simpleHoney && !nameAllowed .chunk .simpleHoney
#guard nameAllowed .comb (.of .comb) && !nameAllowed .blossom (.of .honeydew)
#guard !cookingOnlyOk .bakers false && cookingOnlyOk .bakers true && cookingOnlyOk .drained false
#guard supplementAllowed .blossom (.floral true true) && !supplementAllowed .blossom (.floral true false)
#guard !supplementAllowed .honeydew (.regional false) && supplementAllowed .honeydew (.regional true)
#guard !supplementAllowed .bakers .quality

-- Art. 2, point 3, and Art. 3.
#guard compoundTermsOk .honey .bakersHoney && !compoundTermsOk .honey .honey
#guard !art3Ok .bakers false && art3Ok .extracted false

-- Annex I, point 3, and Annex II: a fermented honey only as baker's honey.
def fermented : Condition := { fermented := true }
#guard !qualitativeOk .extracted fermented && qualitativeOk .bakers fermented
#guard !qualitativeOk .bakers { additions := true }
#guard !qualitativeOk .blossom { pollenSignificantlyRemoved := true }
#guard qualitativeOk .bakers { pollenSignificantlyRemoved := true }
#guard !qualitativeOk .bakers { avoidableRemoval := true }

-- Art. 2, point 4(a): a blend of Ukraine 55 %, Argentina 30 %, Mexico 15 %.
def uaArMx : Blend := [⟨"UA", false, 5500⟩, ⟨"AR", false, 3000⟩, ⟨"MX", false, 1500⟩]
#guard uaArMx.wf
def goodLabel : Label :=
  ⟨.countries [⟨"UA", .fullName, some 5500⟩, ⟨"AR", .fullName, some 3000⟩,
    ⟨"MX", .fullName, some 1500⟩], true, 500⟩
#guard compliant2024 false uaArMx goodLabel
-- Declared 52 % for an actual 55 %: within the tolerance.
def roundedLabel : Label :=
  ⟨.countries [⟨"UA", .fullName, some 5200⟩, ⟨"AR", .fullName, some 3300⟩,
    ⟨"MX", .fullName, some 1500⟩], true, 500⟩
#guard compliant2024 false uaArMx roundedLabel
-- Declared 49 % for 55 %: outside the tolerance.
def offLabel : Label :=
  ⟨.countries [⟨"UA", .fullName, some 4900⟩, ⟨"AR", .fullName, some 3600⟩,
    ⟨"MX", .fullName, some 1500⟩], true, 500⟩
#guard !compliant2024 false uaArMx offLabel
-- Wrong order (Argentina first).
def wrongOrder : Label :=
  ⟨.countries [⟨"AR", .fullName, some 3000⟩, ⟨"UA", .fullName, some 5500⟩,
    ⟨"MX", .fullName, some 1500⟩], true, 500⟩
#guard !compliant2024 false uaArMx wrongOrder
-- No percentages: compliant before 14 June 2026, not after.
def noPct : Label :=
  ⟨.countries [⟨"UA", .fullName, none⟩, ⟨"AR", .fullName, none⟩, ⟨"MX", .fullName, none⟩], true, 500⟩
#guard !compliant2024 false uaArMx noPct
#guard mayMarket ⟨2026, 6, 13⟩ false uaArMx noPct && !mayMarket ⟨2026, 6, 14⟩ false uaArMx noPct
-- Not in the principal field of vision.
#guard !compliant2024 false uaArMx { goodLabel with principalField := false }
-- Blend wordings: right wording before 2026, never after.
def nonEUWording : Label := ⟨.wording .nonEU, false, 500⟩
#guard mayMarket ⟨2020, 1, 1⟩ false uaArMx nonEUWording
#guard !mayMarket ⟨2020, 1, 1⟩ false uaArMx ⟨.wording .mixed, false, 500⟩
#guard !mayMarket ⟨2026, 7, 1⟩ false uaArMx nonEUWording
#guard regimeAt ⟨2010, 3, 1⟩ = .original2001 && regimeAt ⟨2015, 6, 24⟩ = .dir2014_63
#guard wordingText .original2001 .nonEU = "blend of non-EC honeys"
#guard wordingText .dir2014_63 .mixed = "blend of EU and non-EU honeys"

-- Art. 2, point 4(a), third subparagraph: ISO codes only under 30 g.
def codeLabel (g : Nat) : Label :=
  ⟨.countries [⟨"UA", .isoCode, some 5500⟩, ⟨"AR", .isoCode, some 3000⟩,
    ⟨"MX", .isoCode, some 1500⟩], true, g⟩
#guard compliant2024 false uaArMx (codeLabel 20) && compliant2024 false uaArMx (codeLabel 29)
#guard !compliant2024 false uaArMx (codeLabel 30)

-- Single origin: no percentage needed.
def spain : Blend := [⟨"ES", true, 10000⟩]
#guard compliant2024 false spain ⟨.countries [⟨"ES", .fullName, none⟩], false, 250⟩
#guard !compliant2024 false spain ⟨.countries [⟨"PT", .fullName, none⟩], false, 250⟩
#guard !compliantOld spain ⟨.wording .eu, false, 250⟩

-- Art. 2, point 4(a), second subparagraph: six countries, top four 80 %.
def six : Blend :=
  [⟨"CN", false, 3000⟩, ⟨"UA", false, 2500⟩, ⟨"AR", false, 1500⟩, ⟨"MX", false, 1000⟩,
   ⟨"VN", false, 1000⟩, ⟨"BR", false, 1000⟩]
def topFourOnly : Label :=
  ⟨.countries [⟨"CN", .fullName, some 3000⟩, ⟨"UA", .fullName, some 2500⟩,
    ⟨"AR", .fullName, some 1500⟩, ⟨"MX", .fullName, some 1000⟩, ⟨"VN", .fullName, none⟩,
    ⟨"BR", .fullName, none⟩], true, 500⟩
-- The fifth share (10 %) equals the fourth (10 %): the option is closed (recital 5).
#guard !compliant2024 true six topFourOnly
def six' : Blend :=
  [⟨"CN", false, 3000⟩, ⟨"UA", false, 2500⟩, ⟨"AR", false, 1500⟩, ⟨"MX", false, 1200⟩,
   ⟨"VN", false, 1000⟩, ⟨"BR", false, 800⟩]
def topFourOnly' : Label :=
  ⟨.countries [⟨"CN", .fullName, some 3000⟩, ⟨"UA", .fullName, some 2500⟩,
    ⟨"AR", .fullName, some 1500⟩, ⟨"MX", .fullName, some 1200⟩, ⟨"VN", .fullName, none⟩,
    ⟨"BR", .fullName, none⟩], true, 500⟩
#guard six'.wf
#guard compliant2024 true six' topFourOnly' && !compliant2024 false six' topFourOnly'
-- Top four at exactly 50 %: no option.
def flat : Blend :=
  [⟨"CN", false, 1500⟩, ⟨"UA", false, 1300⟩, ⟨"AR", false, 1200⟩, ⟨"MX", false, 1000⟩,
   ⟨"VN", false, 900⟩, ⟨"BR", false, 900⟩, ⟨"IN", false, 900⟩, ⟨"TR", false, 900⟩,
   ⟨"TH", false, 700⟩, ⟨"CL", false, 700⟩]
def flatLabel : Label :=
  ⟨.countries [⟨"CN", .fullName, some 1500⟩, ⟨"UA", .fullName, some 1300⟩,
    ⟨"AR", .fullName, some 1200⟩, ⟨"MX", .fullName, some 1000⟩, ⟨"VN", .fullName, none⟩,
    ⟨"BR", .fullName, none⟩, ⟨"IN", .fullName, none⟩, ⟨"TR", .fullName, none⟩,
    ⟨"TH", .fullName, none⟩, ⟨"CL", .fullName, none⟩], true, 500⟩
#guard flat.wf && !compliant2024 true flat flatLabel
#guard nationalProvisionAllowed .blendOption && !nationalProvisionAllowed .other

-- Art. 2, point 4(b), Regulation 1169/2011 and C-113/15: a 20 g portion cup.
def portion : FoodInformation.Food :=
  { name := "honey", ingredients := [], largestSurface := 1600, netQuantity := 20 }
#guard (asFood portion).requires .origin
#guard !(asFood { portion with largestSurface := 900 }).requires .origin
#guard portionIsPrepacked true false && portionIsPrepacked false true && !portionIsPrepacked false false

-- Art. 2, point 5.
#guard ingredientsForFIC [.honeyMatter, .pollen] = [.honeyMatter]

-- Annex II: an acacia honey, a heather honey, a forest (honeydew) honey, a baker's honey.
#guard compositionOk acacia
#guard !compositionOk { acacia with moisture := 201 }
#guard compositionOk { acacia with heather := true, moisture := 230, sucroseClass := .general, sucrose := 20 }
def forest : Sample :=
  { sugarClass := .honeydewOrBlend, conductivityClass := .honeydewChestnut,
    fructoseGlucose := 580, sucrose := 10, moisture := 165, insoluble := 50,
    conductivity := 1150, freeAcid := 290, diastase := 210, hmf := 50 }
#guard compositionOk forest
#guard !compositionOk { forest with conductivity := 700 }
#guard !compositionOk { forest with sugarClass := .blossom }
-- Citrus honey with low diastase: 3,5 Schade passes only with HMF at most 15 mg/kg.
def citrus : Sample :=
  { acacia with lowEnzyme := true, diastase := 35, hmf := 120 }
#guard compositionOk citrus && !compositionOk { citrus with hmf := 160 }
-- Tropical honey: 60 mg/kg HMF passes only with declared tropical origin.
#guard compositionOk { acacia with tropical := true, hmf := 600 } && !compositionOk { acacia with hmf := 600 }
-- Baker's honey: 24 % moisture, free acid 70 meq/kg, no diastase or HMF criterion.
def bakersSample : Sample :=
  { acacia with bakers := true, moisture := 240, freeAcid := 700, diastase := 0, hmf := 1200 }
#guard !compositionOk bakersSample
#guard compositionOk { bakersSample with heather := true }
#guard compositionOk { bakersSample with moisture := 225 }
-- Pressed honey: 0,3 g/100 g insoluble.
#guard compositionOk { acacia with pressed := true, insoluble := 300 } && !compositionOk { acacia with insoluble := 300 }
#guard meetsAnnexII .blossom {} acacia && !meetsAnnexII .blossom fermented acacia
-- Art. 1: a blossom honey cannot borrow the baker's honey limits.
#guard !meetsAnnexII .blossom {} { acacia with bakers := true, diastase := 0, hmf := 5000 }
#guard meetsAnnexII .bakers fermented { acacia with diastase := 0, hmf := 5000 }

-- Arts. 4, 4a, 4b, 6, 7.
#guard methodSource false = .internationalValidated
#guard delegatedDeadline .mainly = none && delegatedDeadline .traceability = some ⟨2029, 6, 14⟩
#guard platformMembers.length = 5 && platformTasks.length = 4
#guard periodEnd 1 = ⟨2024, 6, 23⟩
#guard reportTimely 0 ⟨2018, 9, 23⟩ && !reportTimely 0 ⟨2018, 10, 1⟩
#guard oppositionTimely 1 ⟨2024, 3, 23⟩ && !oppositionTimely 1 ⟨2024, 4, 1⟩
#guard delegatedActEntersIntoForce false false true && !delegatedActEntersIntoForce true false true
#guard delegatedActEntersIntoForce false true false && !delegatedActEntersIntoForce false false false
#guard art7Outcome .positive = .mustAdopt && art7Outcome .noOpinion = .cannotAdopt

-- Arts. 9 and 10.
#guard inForce = ⟨2002, 2, 1⟩
#guard art9Status ⟨2003, 8, 1⟩ true false = .authorised
#guard art9Status ⟨2003, 7, 31⟩ true false = .earlierLaw
#guard art9Status ⟨2004, 3, 1⟩ false false = .earlierLaw
#guard art9Status ⟨2004, 8, 1⟩ false true = .stocks
#guard art9Status ⟨2004, 8, 1⟩ false false = .prohibited

-- Arts. 3, 4a and 6(3).
#guard !art3AllSupports .bakers { bulkContainers := true, packaging := true, salesDocumentation := false }
#guard art3AllSupports .honey { bulkContainers := false, packaging := false, salesDocumentation := false }
#guard !({ subject := .traceability, adoptedOn := ⟨2029, 1, 10⟩, feasibilityStudy := true, transitionalArrangements := true } : DelegatedDraft).conditionsMet
#guard ({ subject := .pollen, adoptedOn := ⟨2029, 7, 1⟩, feasibilityStudy := true, transitionalArrangements := true } : DelegatedDraft).late
#guard revocationTakesEffect ⟨2027, 3, 10⟩ none == ⟨2027, 3, 11⟩
#guard actStillValid ⟨2026, 1, 1⟩ ⟨2027, 3, 10⟩ (some ⟨2027, 6, 1⟩)

end EuLaw.Food.HoneyTests
