import EuLawLean.Customs.Nomenclature
import EuLawLean.Customs.GIR
import EuLawLean.Customs.Duty
import EuLawLean.Customs.CN2027
import EuLawLean.Customs.UCC
import EuLawLean.Customs.LowValue

/-!
# Customs: tests with realistic imports

Classification examples follow the HS Explanatory Notes to the General Rules (tufted carpets for
motor cars, GIR 3(a); the hairdressing set and the spaghetti set, GIR 3(b)), simplified to the
heading terms needed. Heading 8703 and 8711 trees follow CN 2027. Unnumbered grouping lines of
the CN ("– Other vehicles, with only spark-ignition ...", "– – – New:") are represented by
synthetic codes (870320, 87032310, 87112090) so that GIR 6 compares only lines of the same
level. Duties are those of CN 2027 (`EuLaw.Customs.CN2027`); amounts in euro cents.
-/

namespace EuLaw.Customs.Tests

open EuLaw.Time EuLaw.Customs EuLaw.Customs.GIR EuLaw.Customs.Duty EuLaw.Customs.Nomenclature

def has (g : Goods) (t : String) : Bool := g.tags.contains t

/-! ## GIR 3(a): most specific description -/

/-- Heading 5703: carpets and other textile floor coverings, tufted. -/
def h5703 : Heading := ⟨5703, fun g => has g "tufted textile floor covering", 2, none, 0⟩
/-- Heading 8708: parts and accessories of the motor vehicles of headings 8701 to 8705. -/
def h8708 : Heading := ⟨8708, fun g => has g "motor vehicle accessory", 1, none, 0⟩

def carMat : Goods :=
  { description := "Tufted textile mat shaped for a passenger car",
    tags := ["tufted textile floor covering", "motor vehicle accessory"] }

#guard classify [h5703, h8708] carMat == 5703
#guard classify [h8708, h5703] carMat == 5703

/-! ## GIR 3(b): essential character of a retail set -/

def byComponent (code : Nat) (m : String) : Heading :=
  ⟨code, fun g => g.components.contains m, 1, some m, 0⟩

def hairHeadings : List Heading :=
  [byComponent 8510 "electric hair clipper", byComponent 9615 "comb",
   byComponent 8213 "scissors", byComponent 9603 "brush", byComponent 6302 "towel"]

def hairSet : Goods :=
  { description := "Hairdressing set in a leather case",
    components := ["electric hair clipper", "comb", "scissors", "brush", "towel"],
    essential := some "electric hair clipper" }

#guard classify hairHeadings hairSet == 8510

def spaghettiSet : Goods :=
  { description := "Set: uncooked spaghetti, grated cheese, tomato sauce, in a carton",
    components := ["uncooked spaghetti", "grated cheese", "tomato sauce"],
    essential := some "uncooked spaghetti" }

#guard classify [byComponent 0406 "grated cheese", byComponent 1902 "uncooked spaghetti",
  byComponent 2103 "tomato sauce"] spaghettiSet == 1902

/-! ## GIR 3(c): last in numerical order -/

def barleyOats : Goods :=
  { description := "Mixture of barley and oats in equal proportions, for sowing",
    components := ["barley", "oats"] }

/- Without an essential component, the last heading in numerical order (oats, 1004). -/
#guard classify [byComponent 1004 "oats", byComponent 1003 "barley"] barleyOats == 1004
#guard classify [byComponent 1003 "barley", byComponent 1004 "oats"] barleyOats == 1004

/-! ## GIR 4 -/

#guard classify [h5703, h8708] { description := "Novel goods", akin := 9503 } == 9503

/-! ## GIR 2(a) and GIR 6: heading 8703 -/

def h8703 : Heading := ⟨8703, fun g => g.presentedAs == some "car", 0, none, 0⟩
def h8711 : Heading := ⟨8711, fun g => g.presentedAs == some "motorcycle", 0, none, 0⟩
def h8712 : Heading := ⟨8712, fun g => g.presentedAs == some "bicycle", 0, none, 0⟩

def ch87 : List Heading := [h8703, h8711, h8712]

def spark (g : Goods) : Bool := has g "spark-ignition"
def diesel (g : Goods) : Bool := has g "diesel"
def electric (g : Goods) : Bool := has g "electric motor"
def plugin (g : Goods) : Bool := has g "plug-in"
def snowGolf (g : Goods) : Bool := has g "snow" || has g "golf"

def line (code parent : Nat) (p : Goods → Bool) : Heading := ⟨code, p, 0, none, parent⟩

def lines87 : List Heading :=
  [ line 870310 8703 snowGolf,
    line 870320 8703 fun g => !snowGolf g && spark g && !electric g,
    line 870321 870320 fun g => g.cc ≤ 1000,
    line 870322 870320 fun g => 1000 < g.cc && g.cc ≤ 1500,
    line 870323 870320 fun g => 1500 < g.cc && g.cc ≤ 3000,
    line 870324 870320 fun g => 3000 < g.cc,
    line 87032310 870323 fun g => has g "new",
    line 87032390 870323 fun g => !has g "new",
    line 87032311 87032310 fun g => has g "motor caravan",
    line 87032319 87032310 fun g => !has g "motor caravan",
    line 870330 8703 fun g => !snowGolf g && diesel g && !electric g,
    line 870340 8703 fun g => !snowGolf g && spark g && electric g && !plugin g,
    line 870350 8703 fun g => !snowGolf g && diesel g && electric g && !plugin g,
    line 870360 8703 fun g => !snowGolf g && spark g && electric g && plugin g,
    line 87036010 870360 fun g => has g "new",
    line 87036090 870360 fun g => !has g "new",
    line 870370 8703 fun g => !snowGolf g && diesel g && electric g && plugin g,
    line 870380 8703 fun g => !snowGolf g && electric g && !spark g && !diesel g,
    line 87038010 870380 fun g => has g "new",
    line 87038090 870380 fun g => !has g "new",
    line 870390 8703 fun g => !snowGolf g && !spark g && !diesel g && !electric g,
    line 871110 8711 fun g => !electric g && g.cc ≤ 50,
    line 871120 8711 fun g => !electric g && 50 < g.cc && g.cc ≤ 250,
    line 87112010 871120 fun g => has g "scooter",
    line 87112090 871120 fun g => !has g "scooter",
    line 87112092 87112090 fun g => g.cc ≤ 125,
    line 87112098 87112090 fun g => 125 < g.cc,
    line 871130 8711 fun g => !electric g && 250 < g.cc && g.cc ≤ 500,
    line 871140 8711 fun g => !electric g && 500 < g.cc && g.cc ≤ 800,
    line 871150 8711 fun g => !electric g && 800 < g.cc,
    line 871160 8711 fun g => electric g,
    line 87116010 871160 fun g => has g "pedal assistance" && has g "max 250 W",
    line 87116090 871160 fun g => !(has g "pedal assistance" && has g "max 250 W") ]

def petrolCar : Goods :=
  { description := "New petrol passenger car, 1 598 cm3", article := some "car",
    tags := ["spark-ignition", "new"], cc := 1598 }

def phev : Goods :=
  { description := "New plug-in hybrid passenger car (petrol and electric)", article := some "car",
    tags := ["spark-ignition", "electric motor", "plug-in", "new"], cc := 1984 }

def bev : Goods :=
  { description := "Used battery electric passenger car", article := some "car",
    tags := ["electric motor"] }

def moto125 : Goods :=
  { description := "Motorcycle, 125 cm3 piston engine", article := some "motorcycle",
    cc := 124 }

def ebike : Goods :=
  { description := "Pedal-assisted bicycle with a 250 W auxiliary motor",
    article := some "motorcycle", tags := ["electric motor", "pedal assistance", "max 250 W"] }

/-- GIR 2(a): a car presented without its wheels keeps the essential character of a car. -/
def carNoWheels : Goods :=
  { petrolCar with description := "New petrol car presented without wheels", complete := false,
                   essentialOfComplete := true }

/-- GIR 2(a): a bare body shell does not have the essential character of a car. -/
def bodyShell : Goods :=
  { description := "Car body shell", article := some "car", complete := false,
    essentialOfComplete := false, akin := 8707 }

#guard classifyFull ch87 lines87 petrolCar == cn 8703 23 19
#guard classifyFull ch87 lines87 phev == cn 8703 60 10
#guard classifyFull ch87 lines87 bev == cn 8703 80 90
#guard classifyFull ch87 lines87 moto125 == cn 8711 20 92
#guard classifyFull ch87 lines87 ebike == cn 8711 60 10
#guard classifyFull ch87 lines87 carNoWheels == cn 8703 23 19
/- The body shell is not covered by 8703; in reality heading 8707 (bodies) covers it. -/
#guard classify ch87 bodyShell == 8707

/-! ## GIR 6: CN 2204 21 11, eight levels underneath heading 2204 -/

/-- The single relevant branch for a 75 cl bottle of still white Alsace PDO wine, 12.5%
    vol. Unnumbered groups have local identifiers. The final choice has a Bordeaux sibling. -/
private def stillWineLines : List Heading :=
  [ line 1 2204 (fun g => has g "other wine"),
    line 220421 1 (fun g => has g "at most two litres"),
    line 3 220421 (fun g => has g "still"),
    line 4 3 (fun g => has g "produced in EU"),
    line 5 4 (fun g => g.alcohol ≤ 150),
    line 6 5 (fun g => has g "PDO"),
    line 7 6 (fun g => has g "white"),
    line 22042111 7 (fun g => has g "Alsace"),
    line 22042112 7 (fun g => has g "Bordeaux") ]

private def stillAlsace : Goods :=
  { description := "Alsace PDO white wine in a 75 cl bottle", alcohol := 125,
    tags := ["other wine", "at most two litres", "still", "produced in EU", "PDO", "white",
      "Alsace"] }

#guard classifyFull [line 2204 0 (fun _ => true)] stillWineLines stillAlsace == 22042111

/-! ## Duties on CN 2027 lines -/

open CN2027 in
section

/-- A new petrol car from China, price EUR 18 000, sea freight and insurance to Antwerp
    EUR 1 290: customs value EUR 19 290, 10 %: EUR 1 929. -/
def carSale : UCC.Sale := { price := 1800000, additions := { transportToEntry := 129000 } }

#guard carSale.transactionValue == 1929000
#guard dutyFor (cn 8703 23 19) .ergaOmnes { value := carSale.transactionValue } == some 192900

/-- Same car with a selling commission of EUR 500 paid by the buyer (Art. 71(1)(a)(i)) and a
    buying commission of EUR 300 included in the price and shown separately (Art. 72(e)). -/
def carSale2 : UCC.Sale :=
  { price := 1830000, additions := { transportToEntry := 129000, sellingCommissions := 50000 },
    excluded := { buyingCommissions := 30000 } }

#guard carSale2.transactionValue == 1979000
#guard dutyFor (cn 8703 23 19) .ergaOmnes { value := carSale2.transactionValue } == some 197900

/-- UCC Art. 72(c). Invoice of EUR 11 000 including EUR 1 000 of interest. -/
private def financedImport (terms : UCC.Financing) : UCC.Sale :=
  { price := 1_100_000, excluded := { interest := 100_000, financing := terms } }

/-- UCC Art. 72(c)(i) and (ii). The sale price is proved. Both rates are 4.5%. -/
private def rateEvidence : UCC.Financing :=
  { written := true, proofRequired := true, declaredSalePriceProved := true,
    rates := some (450, 450) }

#guard (financedImport { written := true }).transactionValue == 1_000_000
#guard (financedImport rateEvidence).transactionValue == 1_000_000
#guard (financedImport { rateEvidence with rates := some (449, 450) }).transactionValue == 1_000_000
#guard (financedImport { rateEvidence with rates := some (451, 450) }).transactionValue == 1_100_000
#guard (financedImport { rateEvidence with rates := none }).transactionValue == 1_100_000
#guard (financedImport { rateEvidence with declaredSalePriceProved := false }).transactionValue ==
  1_100_000
#guard (financedImport { rateEvidence with written := false }).transactionValue == 1_100_000

/- A 125 cm3 motorcycle, customs value EUR 1 500: 8 %, EUR 120. -/
#guard dutyFor (cn 8711 20 92) .ergaOmnes { value := 150000 } == some 12000

/- Twelve 75 cl bottles (900 cl) of third-country white PGI wine at 13,5 % vol: 15,4 €/hl,
    EUR 1,386 rounded down to EUR 1,38. -/
#guard dutyFor (cn 2204 21 93) .ergaOmnes { value := 9000, cl := 900, alcohol := 135 } ==
  some 138
/- The same at 12,5 % vol: 13,1 €/hl, EUR 1,179. -/
#guard dutyFor (cn 2204 21 93) .ergaOmnes { value := 9000, cl := 900, alcohol := 125 } ==
  some 117
/- At 23 % vol: 1,75 €/% vol/hl, EUR 3,6225. -/
#guard dutyFor (cn 2204 21 93) .ergaOmnes { value := 9000, cl := 900, alcohol := 230 } ==
  some 362
/- Alsace at 16 % vol is outside the tiers of 2204 21 11 (it belongs to another subheading). -/
#guard dutyFor (cn 2204 21 11) .ergaOmnes { value := 9000, cl := 900, alcohol := 160 } == none

/- A 1 000 litre consignment of Champagne: 32 €/hl, EUR 320. -/
#guard dutyFor (cn 2204 10 11) .ergaOmnes { value := 2000000, cl := 100000, alcohol := 120 } ==
  some 32000

/- Vermouth at 18,5 % vol, 6 litres: 0,9 × 18,5 + 6,4 €/hl on 0,06 hl = EUR 1,383. -/
#guard dutyFor (cn 2205 10 90) .ergaOmnes { value := 6000, cl := 600, alcohol := 185 } ==
  some 138

/- Piquette, 1 hl: at 7 % vol 1,3 × 7 = 9,1 €/hl (above the minimum); at 5 % vol 6,5 €/hl,
    raised to the minimum of 7,2 €/hl. -/
#guard dutyFor (cn 2206 00 10) .ergaOmnes { value := 5000, cl := 10000, alcohol := 70 } ==
  some 910
#guard dutyFor (cn 2206 00 10) .ergaOmnes { value := 5000, cl := 10000, alcohol := 50 } ==
  some 720

/- Light air-cured tobacco, 1 000 kg: 11,2 % MIN 22 € MAX 56 €/100 kg. Value EUR 3 000: 336;
    value EUR 1 500: 168, raised to the minimum EUR 220; value EUR 10 000: 1 120, capped at
    EUR 560. -/
#guard dutyFor (cn 2401 10 35) .ergaOmnes { value := 300000, grams := 1000000 } == some 33600
#guard dutyFor (cn 2401 10 35) .ergaOmnes { value := 150000, grams := 1000000 } == some 22000
#guard dutyFor (cn 2401 10 35) .ergaOmnes { value := 1000000, grams := 1000000 } == some 56000

/- Sweet potatoes, value EUR 10 000: conventional 3,8 % (EUR 380), autonomous 3 % (EUR 300)
    is lower and applies (Section I.B.1). -/
#guard dutyFor (cn 0714 20 10) .ergaOmnes { value := 1000000 } == some 30000
/- A preferential zero rate claimed under an agreement (Section I.B.2, UCC Art. 56(3)). -/
#guard dutyFor (cn 0714 20 10) (.preferential free) { value := 1000000 } == some 0

/- Beer is free. -/
#guard dutyFor (cn 2203 00 01) .ergaOmnes { value := 100000, cl := 50000, alcohol := 50 } ==
  some 0

/- Code validity against the excerpt. -/
#guard valid (cn 8703 80 10)
#guard !valid (cn 8703 80 00)
#guard !valid (cn 7701 00 00)

end

/-! ## Section II.D: the flat rate for one private consignment or traveller -/

private def traveller : FlatRateImport := ⟨.personalLuggage true, true, true, .none⟩
private def giftParcel : FlatRateImport := ⟨.privateConsignment true true, true, true, .none⟩

/-- 7114 11 00: a silver vase worth EUR 600 with ordinary duty of 2%. -/
private def silverVase : FlatRateLine := ⟨60000, 60000, 1200, .dutiable false false⟩
private def secondGift : FlatRateLine := ⟨10000, 10000, 600, .dutiable false false⟩
private def freeGoods : FlatRateLine := ⟨40000, 40000, 0, .dutyFree⟩

-- The entitled person's prior request changes the duties on both goods, in opposite
-- directions. A request made only after assessment does not displace the flat rate under D.3.
#guard assessFlatRateImport traveller [silverVase, secondGift] == [1500, 250]
#guard assessFlatRateImport { traveller with request := .beforeFlatAssessment }
  [silverVase, secondGift, freeGoods] == [1200, 600, 0]
#guard assessFlatRateImport { traveller with request := .afterFlatAssessment }
  [silverVase, secondGift] == [1500, 250]

-- The dutiable intrinsic value is exactly EUR 700, although EUR 400 of duty-free goods
-- travel with it. An extra cent on the dutiable consignment takes every item off the flat rate.
#guard dutiableIntrinsicValue [silverVase, secondGift, freeGoods] == 70000
#guard assessFlatRateImport giftParcel [silverVase, secondGift, freeGoods] == [1500, 250, 0]
#guard assessFlatRateImport giftParcel [silverVase, {secondGift with intrinsicValue := 10001},
  freeGoods] == [1200, 600, 0]
-- Transport included in customs value changes the assessment, not the intrinsic-value ceiling.
#guard assessFlatRateImport giftParcel [{silverVase with customsValue := 62000}, secondGift] ==
  [1550, 250]

-- Goods charged under their own rules still count towards the dutiable-value ceiling.
#guard assessFlatRateImport giftParcel [silverVase,
  {secondGift with liability := .dutiable false true}] == [1500, 600]
#guard assessFlatRateImport giftParcel [silverVase,
  {secondGift with liability := .dutiable false true, intrinsicValue := 10001}] == [1200, 600]
#guard assessFlatRateImport giftParcel [silverVase,
  {secondGift with liability := .dutiable true false}] == [1500, 600]

-- A paid private-to-private parcel, a regular sender, and a business sender fail D.2.
-- The personal-luggage alternative permits purchased gifts.
#guard assessFlatRateImport {giftParcel with channel := .privateConsignment true false}
  [silverVase] == [1200]
#guard assessFlatRateImport {giftParcel with occasional := false} [silverVase] == [1200]
#guard assessFlatRateImport {giftParcel with channel := .other} [silverVase] == [1200]
#guard assessFlatRateImport {giftParcel with channel := .privateConsignment false true}
  [silverVase] == [1200]
#guard assessFlatRateImport {traveller with channel := .personalLuggage false}
  [silverVase] == [1200]
#guard assessFlatRateImport {traveller with noCommercialInterest := false} [silverVase] == [1200]
#guard assessFlatRateImport traveller [silverVase] == [1500]

/-! ## Customs debt and CN version (UCC Arts. 77, 85) -/

#guard ((UCC.Declaration.cnVersion { accepted := ⟨2026, 12, 31⟩ }).map (·.regulation)) ==
  some "(EU) 2025/1926"
#guard ((UCC.Declaration.cnVersion { accepted := ⟨2027, 1, 4⟩ }).map (·.regulation)) ==
  some "(EU) 2026/2163"
#guard (UCC.Declaration.debtors { accepted := ⟨2027, 1, 4⟩, indirectRepresentation := true }) ==
  [.declarant, .principal]

/-- UCC Art. 77(3). A provider knowingly supplied false information but the full
    duty was collected. Indirect representation remains independent. -/
private def paidInFull : UCC.Declaration :=
  { accepted := ⟨2026, 12, 4⟩, falseInformation := true }

#guard paidInFull.debtors == [.declarant]
#guard UCC.Declaration.debtors { paidInFull with indirectRepresentation := true } ==
  [.declarant, .principal]
#guard UCC.Declaration.debtors { paidInFull with causedNonCollection := true } ==
  [.declarant, .informant]
#guard UCC.Declaration.debtors
  { paidInFull with indirectRepresentation := true, causedNonCollection := true } ==
    [.declarant, .principal, .informant]
#guard UCC.Declaration.debtors
  { paidInFull with falseInformation := false, causedNonCollection := true } == [.declarant]

/-! ## BTI (UCC Arts. 33, 34) -/

def bti : UCC.BTI := ⟨cn 8703 80 10, ⟨2026, 3, 15⟩⟩

-- Art. 33(2). On 15 March the decision is in force. Only the holder is bound.
#guard bti.inForceOn bti.takesEffect [bti.code] none
#guard !bti.validOn ⟨2026, 3, 15⟩ [bti.code]
#guard bti.validOn ⟨2026, 3, 16⟩ [bti.code]
#guard bti.bindsHolder bti.takesEffect bti.takesEffect [bti.code] none true
#guard !bti.bindsHolder bti.takesEffect ⟨2026, 3, 16⟩ [bti.code] none true
-- Art. 33(4)(a). No proof that the goods correspond in every respect.
#guard !bti.bindsAuthority ⟨2026, 3, 16⟩ [bti.code] none false
-- Art. 34(1)(b) and (3). A hypothetical classification measure applicable from
-- 1 June displaces this particular decision, without removing the code itself.
#guard bti.bindsAuthority ⟨2026, 5, 31⟩ [bti.code] (some ⟨2026, 6, 1⟩) true
#guard !bti.bindsAuthority ⟨2026, 6, 1⟩ [bti.code] (some ⟨2026, 6, 1⟩) true
#guard !bti.bindsHolder ⟨2026, 6, 2⟩ bti.takesEffect [bti.code] (some ⟨2026, 6, 1⟩) true
#guard bti.validOn ⟨2029, 3, 14⟩ CN2027.codes
#guard !bti.validOn ⟨2029, 3, 15⟩ CN2027.codes
#guard !bti.validOn ⟨2026, 3, 14⟩ CN2027.codes
/- Art. 34(1)(a): a nomenclature without the code ends the BTI early. -/
#guard !bti.validOn ⟨2027, 6, 1⟩ (CN2027.codes.filter (· != cn 8703 80 10))
/- Taking effect on 29 February 2028: the three years end with 28 February 2031 excluded. -/
#guard (UCC.BTI.expiry ⟨cn 8703 80 10, ⟨2028, 2, 29⟩⟩) == ⟨2031, 2, 28⟩

/-! ## Low-value consignments -/

open LowValue in
section

/-- Two T-shirts and a mug ordered online from a third country, EUR 40: two items. -/
def parcel (ch : Channel) : Consignment :=
  { value := 4000, channel := ch,
    goods := [(cn 6109 10 00, "T-shirt", "CN"), (cn 6109 10 00, "T-shirt", "CN"),
              (cn 6912 00 23, "Mug", "CN")] }

#guard (parcel .ioss).items == 2
/- Before 1 July 2026: relief. -/
#guard flatDuty ⟨2026, 6, 15⟩ (parcel .ioss) == some 0
/- August 2026, IOSS: EUR 3 per item, no handling fee yet. -/
#guard flatDuty ⟨2026, 8, 1⟩ (parcel .ioss) == some 600
#guard handlingFee ⟨2026, 8, 1⟩ (parcel .ioss) == 0
/- 10 December 2026, postal: EUR 3 per item plus the EUR 2 handling fee per item. -/
#guard flatDuty ⟨2026, 12, 10⟩ (parcel .postal) == some 600
#guard handlingFee ⟨2026, 12, 10⟩ (parcel .postal) == 400
/- A courier consignment without IOSS: Common Customs Tariff duties. -/
#guard flatDuty ⟨2026, 12, 10⟩ (parcel .other) == none
/- Perfume worth EUR 60 before the reform: excluded from the relief (Art. 24(b)). -/
#guard treatment ⟨2026, 3, 1⟩ { parcel .ioss with excludedGoods := true } == .tariff
/- Over EUR 150: Common Customs Tariff. -/
#guard treatment ⟨2026, 12, 10⟩ { parcel .ioss with value := 15001 } == .tariff
/- From 1 July 2028, absent extension: Common Customs Tariff. -/
#guard treatment ⟨2028, 7, 1⟩ (parcel .ioss) == .tariff
#guard treatment ⟨2028, 6, 30⟩ (parcel .ioss) == .flat3

end

end EuLaw.Customs.Tests
