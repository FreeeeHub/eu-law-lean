import EuLawLean.Time.Calendar

/-!
# Tax exemptions for individuals: travellers, small consignments, final importation,
# personal property moved between Member States, temporary importation of means of transport

Texts retrieved from CELLAR on 10 December 2026 (all five acts flagged in force, no end of
validity):

* Council Directive 2007/74/EC of 20 December 2007 on the exemption from VAT and excise duty of
  goods imported by persons travelling from third countries, OJ L 346, 29.12.2007, p. 6. Never
  amended (only corrigenda); applies from 1 December 2008 (Art. 20), repealing Directive
  69/169/EEC (Art. 18). The Commission's 2025 tobacco excise package (procedures 2025/0580 and
  2025/0581, amending Directives 2011/64/EU and 2020/262) was not found to amend it.
* Council Directive 2006/79/EC of 5 October 2006 on the exemption from taxes of imports of small
  consignments of goods of a non-commercial character from third countries (codified version),
  OJ L 286, 17.10.2006, p. 15. Never amended.
* Council Directive 2009/132/EC of 19 October 2009 determining the scope of Article 143(b) and
  (c) of Directive 2006/112/EC (codified version), OJ L 292, 10.11.2009, p. 5, consolidated
  version 02009L0132-20210701. Its only amendment: Art. 3 of Directive (EU) 2017/2455, as
  replaced by Art. 1(2) of Council Decision (EU) 2020/1109 (COVID postponement): "With effect from
  1 July 2021, Title IV of Directive 2009/132/EC is deleted". Title IV (Arts. 23 and 24) was the
  exemption of goods of a total value not exceeding EUR 10 (Member State option up to EUR 22),
  except alcoholic products, perfumes and toilet waters, and tobacco. The rest of the Directive
  remains in force.
* Council Directive 2009/55/EC of 25 May 2009 on tax exemptions applicable to the permanent
  introduction from a Member State of the personal property of individuals (codified version),
  OJ L 145, 10.6.2009, p. 36. Never amended. Since it excludes VAT, excise duty and registration
  and road taxes (Art. 1(2)), it now bites on other consumption taxes, such as the Austrian NoVA
  on cars (CJEU, C-387/01 Weigel, under the predecessor Directive 83/183/EEC).
* Council Directive 83/182/EEC of 28 March 1983 on tax exemptions within the Community for
  certain means of transport temporarily imported into one Member State from another, OJ L 105,
  23.4.1983, p. 59, consolidated version 01983L0182-20130701 (last amended by Directive
  2013/13/EU, Croatian annex entries). Leading cases: C-451/99 Cura Anlagen (hired cars, free
  movement of services), C-242/05 van de Coevering, C-578/10 to C-580/10 van Putten (vehicles
  lent by residents of another Member State), C-302/12 X (normal residence, Art. 7).

Corrections to the brief:
* Directive 2009/55/EC requires no "6 months residence": it lets Member States require six
  months of prior *use* of vehicles, boats and aircraft (Art. 2(2)(b)), twelve months for goods
  bought tax free under Art. 151 of the VAT Directive (e.g. diplomatic supplies); the property
  must be introduced within 12 months of the transfer of normal residence (Art. 7(2)); normal
  residence means at least 185 days a calendar year (Art. 6).
* Directive 2009/132/EC: the EUR 10/22 small consignment exemption was indeed deleted, with
  effect from 1 July 2021 (originally 1 January 2021). Imports of goods in consignments up to
  EUR 150 are now exempt only under the IOSS (Art. 143(1)(ca) of Directive 2006/112/EC).
* Directive 2007/74/EC: the under-15 threshold is a Member State option (Art. 7(2)) with a floor
  of EUR 150, not a rule; tobacco and alcohol allowances do not apply below 17 (Art. 10).

Assumptions (all modules):
* Money is in euro cents; volumes in centilitres; tobacco in pieces or grams; days as day
  numbers from `EuLaw.Time.Date.toDays`.
* "Non-commercial character", "personal use", "occasional" and similar qualitative tests are
  boolean inputs: the model decides the computable part.
* Directive 2007/74 Art. 7(3) "the value of an individual item may not be split up" is modelled
  as: an item is either exempt in full or taxed in full, the exempt items' total value not
  exceeding the threshold.
* Directive 2006/79 Art. 2(1): the alternatives of each line are joined by "or"; the model reads
  them literally (one alternative per line, no pro rata combination, unlike the 100 % aggregation
  that Directive 2007/74 Art. 8(4) and 9(2) expressly allow).
-/

namespace EuLaw.Tax.Exemptions

open EuLaw.Time

/-! ## Directive 2007/74/EC: travellers from third countries -/

namespace Travellers

/-- Date from which the Directive applies (Art. 20, second paragraph). -/
def applicationDate : Date := ⟨2008, 12, 1⟩

/-- Art. 3(3) and (4): how the traveller arrives. Private pleasure-flying and
    pleasure-sea-navigation fall under `other`, like land and inland waterway travel. -/
inductive Transport where
  | air
  | sea
  | other
  deriving DecidableEq, Repr

/-- The options a Member State has taken. -/
structure Options where
  /-- Art. 7(2): lowered threshold for travellers under 15 years old, in cents (`none`: not
      used). The Directive forbids going below EUR 150 (see `Options.Valid`). -/
  under15 : Option Nat := none
  /-- Art. 8(1): `true` if the Member State applies the lower tobacco limits. -/
  lowerTobacco : Bool := false
  /-- Art. 8(2): apply the lower limits only to travellers other than air travellers. -/
  lowerOnlyNonAir : Bool := false
  /-- Art. 14: waive tax of at most EUR 10. -/
  deMinimis : Bool := false
  deriving Repr

/-- Art. 7(2): the under-15 threshold may not be lower than EUR 150 (nor, being a lowering,
    higher than the normal threshold of EUR 300). -/
def Options.Valid (o : Options) : Prop :=
  ∀ t, o.under15 = some t → 15000 ≤ t ∧ t ≤ 30000

/-- A traveller. -/
structure Traveller where
  /-- Age in years at entry. -/
  age : Nat
  transport : Transport
  deriving Repr

/-- Art. 7(1) first subparagraph: EUR 300 per person. -/
def baseThreshold : Nat := 30000

/-- Art. 7(1) second subparagraph: EUR 430 for air and sea travellers. -/
def airSeaThreshold : Nat := 43000

/-- Art. 7(1) and (2): the monetary threshold applying to the traveller, in cents. -/
def threshold (o : Options) (t : Traveller) : Nat :=
  match o.under15 with
  | some u => if t.age < 15 then u else
      if t.transport = .other then baseThreshold else airSeaThreshold
  | none => if t.transport = .other then baseThreshold else airSeaThreshold

/-- An item of goods in the personal luggage, other than tobacco, alcohol and fuel (Art. 12). -/
structure Item where
  /-- Value in cents. -/
  value : Nat
  /-- Art. 7(4): temporarily imported or re-imported personal luggage. -/
  temporaryLuggage : Bool := false
  /-- Art. 7(4): medicinal products for the traveller's personal needs. -/
  medicinal : Bool := false
  deriving Repr

/-- Art. 7(4): whether the item counts towards the threshold. -/
def Item.counts (i : Item) : Bool := !i.temporaryLuggage && !i.medicinal

/-- Total countable value of a list of items. -/
def countedValue : List Item → Nat
  | [] => 0
  | i :: rest => (if i.counts then i.value else 0) + countedValue rest

/-- Arts. 4, 6 and 7: the items declared exempt (the `true` entries of `chosen`, matched with
    `items`) are within the monetary threshold. Items are exempt in full or taxed in full
    (Art. 7(3)). -/
def selectionOk (o : Options) (t : Traveller) (items : List Item) (chosen : List Bool) : Bool :=
  countedValue ((items.zip chosen).filterMap (fun p => if p.2 then some p.1 else none))
    ≤ threshold o t

/-- Whether the whole luggage is exempt under Art. 7. -/
def allExempt (o : Options) (t : Traveller) (items : List Item) : Bool :=
  countedValue items ≤ threshold o t

/-! ### Tobacco (Art. 8) -/

/-- Tobacco products carried. Cigarillos are cigars of at most 3 g each (Art. 8(1)). -/
structure Tobacco where
  cigarettes : Nat := 0
  cigarillos : Nat := 0
  cigars : Nat := 0
  /-- Smoking tobacco, in grams. -/
  tobaccoGrams : Nat := 0
  deriving Repr

/-- Art. 8(1) and (4): share used of the allowance, in thousandths of the higher allowance
    (200 cigarettes, 100 cigarillos, 50 cigars, 250 g each count as 1000). The lower limits
    (40, 20, 10, 50 g) are exactly one fifth of the higher ones, so the same weights apply with
    a total of 200. -/
def Tobacco.units (b : Tobacco) : Nat :=
  5 * b.cigarettes + 10 * b.cigarillos + 20 * b.cigars + 4 * b.tobaccoGrams

/-- Art. 8(1) and (2): whether the lower limits apply to this traveller. -/
def lowerLimitsApply (o : Options) (t : Traveller) : Bool :=
  o.lowerTobacco && !(o.lowerOnlyNonAir && t.transport == .air)

/-- Art. 8 with Art. 10: the tobacco is exempt (aggregate at most 100 %), never below 17. -/
def tobaccoExempt (o : Options) (t : Traveller) (b : Tobacco) : Bool :=
  17 ≤ t.age && b.units ≤ (if lowerLimitsApply o t then 200 else 1000)

/-! ### Alcohol (Art. 9) -/

/-- Alcohol carried, in centilitres. -/
structure Alcohol where
  /-- Art. 9(1)(a): over 22 % vol, or undenatured ethyl alcohol of 80 % vol and over. -/
  spirits : Nat := 0
  /-- Art. 9(1)(b): not exceeding 22 % vol, other than still wine and beer. -/
  intermediateCl : Nat := 0
  /-- Art. 9(3). -/
  stillWine : Nat := 0
  beer : Nat := 0
  deriving Repr

/-- Art. 9(1) and (2): share of the combined allowance, out of 200 (1 litre of spirits counts
    double the 2 litres of intermediate products). -/
def Alcohol.units (a : Alcohol) : Nat := 2 * a.spirits + a.intermediateCl

/-- Art. 9(1) and (2): spirits and intermediate products within the combined allowance. -/
def spiritsExempt (t : Traveller) (a : Alcohol) : Bool := 17 ≤ t.age && a.units ≤ 200

/-- Art. 9(3): 4 litres of still wine. -/
def wineExempt (t : Traveller) (a : Alcohol) : Bool := 17 ≤ t.age && a.stillWine ≤ 400

/-- Art. 9(3): 16 litres of beer. -/
def beerExempt (t : Traveller) (a : Alcohol) : Bool := 17 ≤ t.age && a.beer ≤ 1600

/-! ### Fuel (Art. 11), de minimis (Art. 14), conversion (Art. 15) -/

/-- Art. 11: fuel in the standard tank is exempt, plus at most 10 litres (1000 cl) in a
    portable container, per means of motor transport. Returns the taxable portable quantity. -/
def taxablePortableFuel (portableCl : Nat) : Nat := portableCl - 1000

/-- Art. 14: tax may be waived when it is at most EUR 10. -/
def waived (o : Options) (tax : Nat) : Bool := o.deMinimis && tax ≤ 1000

/-- Art. 15(2): rounding of the national-currency amount of Art. 7 may not exceed EUR 5;
    `roundingCents` is the absolute rounding difference expressed in euro cents. -/
def roundingOk (roundingCents : Nat) : Bool := roundingCents ≤ 500

/-- Art. 15(3): the previous national amount may be kept if the new conversion changes it by
    less than 5 % or would lower it (amounts in national currency units). -/
def mayKeep (previous converted : Nat) : Bool :=
  converted ≤ previous || 20 * (converted - previous) < previous

/-! ### Theorems -/

/-- Art. 7(1): air and sea travellers have the higher threshold of EUR 430. -/
theorem airSea_higher : baseThreshold < airSeaThreshold := by decide

/-- Art. 7(2): a valid under-15 option never lowers the threshold below EUR 150. -/
theorem threshold_ge_150 (o : Options) (h : o.Valid) (t : Traveller) :
    15000 ≤ threshold o t := by
  unfold threshold
  cases hu : o.under15 with
  | none => simp only; split <;> decide
  | some u =>
    simp only
    have := (h u hu).1
    split
    · exact this
    · split <;> decide

/-- Art. 7(1): the threshold never exceeds EUR 430. -/
theorem threshold_le_430 (o : Options) (h : o.Valid) (t : Traveller) :
    threshold o t ≤ 43000 := by
  unfold threshold
  cases hu : o.under15 with
  | none => simp only; split <;> decide
  | some u =>
    simp only
    have := (h u hu).2
    split
    · omega
    · split <;> decide

/-- Art. 7(3): an item worth more than the threshold can never be exempt, not even in part. -/
theorem big_item_not_exempt (o : Options) (t : Traveller) (i : Item) (hc : i.counts = true)
    (hv : threshold o t < i.value) : allExempt o t [i] = false := by
  simp [allExempt, countedValue, hc]; omega

/-- Art. 10: no tobacco or alcohol allowance under 17, whatever the quantity. -/
theorem minors_no_tobacco (o : Options) (t : Traveller) (b : Tobacco) (h : t.age < 17) :
    tobaccoExempt o t b = false := by
  simp [tobaccoExempt]; omega

/-- Art. 10 also covers wine and beer (Art. 9(3)). -/
theorem minors_no_wine (t : Traveller) (a : Alcohol) (h : t.age < 17) :
    wineExempt t a = false := by
  simp [wineExempt]; omega

/-- Art. 8(4): the lower allowance is always within the higher one. -/
theorem lower_within_higher (o : Options) (t : Traveller) (b : Tobacco)
    (h : tobaccoExempt { o with lowerTobacco := true } t b = true) :
    tobaccoExempt { o with lowerTobacco := false } t b = true := by
  simp [tobaccoExempt, lowerLimitsApply] at *
  split at h <;> omega

/-- Art. 8(2): where the Member State distinguishes, air travellers keep the higher limits. -/
theorem air_keeps_higher (o : Options) (t : Traveller) (hd : o.lowerOnlyNonAir = true)
    (ha : t.transport = .air) : lowerLimitsApply o t = false := by
  simp [lowerLimitsApply, hd, ha]

/-- Art. 8(4): 100 cigarettes and 50 cigarillos together use exactly 100 % of the higher
    allowance. -/
theorem half_and_half : tobaccoExempt {} ⟨30, .air⟩ ⟨100, 50, 0, 0⟩ = true := by decide

/-- Art. 9(2): 1 litre of spirits uses the whole spirits-and-intermediate allowance. -/
theorem spirits_use_all : spiritsExempt ⟨30, .air⟩ { spirits := 100, intermediateCl := 1 } = false := by
  rfl

/-- Art. 11: up to 10 litres in a portable container are exempt, the rest is taxable. -/
theorem portable_fuel (cl : Nat) (h : cl ≤ 1000) : taxablePortableFuel cl = 0 := by
  unfold taxablePortableFuel; omega

end Travellers

/-! ## Directive 2006/79/EC: small consignments of a non-commercial character -/

namespace SmallConsignments

/-- A consignment sent from a third country. -/
structure Consignment where
  /-- Art. 1(1): sent by a private person to a private person. -/
  privateToPrivate : Bool := true
  /-- Art. 1(2)(a). -/
  occasional : Bool := true
  /-- Art. 1(2)(b). -/
  personalUse : Bool := true
  /-- Art. 1(2)(d): no payment of any kind. -/
  free : Bool := true
  /-- Art. 1(2)(c): total value in cents. -/
  value : Nat
  deriving Repr

/-- Art. 1(2)(c): EUR 45. -/
def valueLimit : Nat := 4500

/-- Art. 1: the consignment is a small consignment of a non-commercial character. -/
def qualifies (c : Consignment) : Bool :=
  c.privateToPrivate && c.occasional && c.personalUse && c.free && c.value ≤ valueLimit

/-- Art. 2(1): the restricted products, each with its quantitative limit (pieces, grams,
    centilitres). -/
inductive Product where
  | cigarettes | cigarillos | cigars | smokingTobacco
  | spirits | intermediate | stillWine
  | perfume | toiletWater
  | coffee | coffeeExtract
  | tea | teaExtract
  deriving DecidableEq, Repr

/-- Art. 2(1) limits: 50 cigarettes, 25 cigarillos, 10 cigars, 50 g of tobacco; one standard
    bottle up to 1 litre of spirits or of intermediate products, 2 litres of still wine; 50 g of
    perfume or 0.25 litre of toilet water; 500 g of coffee or 200 g of extracts; 100 g of tea or
    40 g of extracts. -/
def limit : Product → Nat
  | .cigarettes => 50 | .cigarillos => 25 | .cigars => 10 | .smokingTobacco => 50
  | .spirits => 100 | .intermediate => 100 | .stillWine => 200
  | .perfume => 50 | .toiletWater => 25
  | .coffee => 500 | .coffeeExtract => 200
  | .tea => 100 | .teaExtract => 40

/-- Art. 2(1): the line of each product; within a line the alternatives are exclusive. -/
def line : Product → Nat
  | .cigarettes | .cigarillos | .cigars | .smokingTobacco => 0
  | .spirits | .intermediate | .stillWine => 1
  | .perfume | .toiletWater => 2
  | .coffee | .coffeeExtract => 3
  | .tea | .teaExtract => 4

/-- Art. 2(2): a Member State may reduce the limits or abolish the exemption for a product;
    `reduced p` is the national limit (must not exceed `limit p`). -/
structure Options where
  reduced : Product → Nat := limit

/-- Art. 2(2): validity of the national limits. -/
def Options.Valid (o : Options) : Prop := ∀ p, o.reduced p ≤ limit p

/-- Arts. 2 and 3: whether the quantity `q` of product `p` in the consignment, `others` being
    the other restricted products present, is exempt. Goods over the limit are excluded "in
    their entirety". -/
def productExempt (o : Options) (c : Consignment) (p : Product) (q : Nat)
    (others : List Product) : Bool :=
  qualifies c && q ≤ o.reduced p && others.all (fun p' => p' == p || line p' != line p)

/-- Art. 4(2): rounding of the EUR 45 amount in national currency may not exceed EUR 2. -/
def roundingOk (roundingCents : Nat) : Bool := roundingCents ≤ 200

/-- Art. 4(3): the previous amount may be kept if conversion changes it by less than 5 %. -/
def mayKeep (previous converted : Nat) : Bool :=
  20 * (max converted previous - min converted previous) < previous

/-- Art. 1(2)(c): a consignment over EUR 45 is not a small consignment at all. -/
theorem over_45_not_small (c : Consignment) (h : valueLimit < c.value) :
    qualifies c = false := by
  simp [qualifies]; intros; omega

/-- Art. 3: one cigarette over the limit loses the exemption of all 51, not only of one. -/
theorem excess_loses_all (c : Consignment) :
    productExempt {} c .cigarettes 51 [] = false := by
  simp [productExempt, limit]

/-- Art. 2(2): national limits can only narrow the exemption. -/
theorem reduced_narrows (o : Options) (h : o.Valid) (c : Consignment) (p : Product) (q : Nat)
    (others : List Product) (he : productExempt o c p q others = true) :
    productExempt {} c p q others = true := by
  simp only [productExempt, Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨⟨he.1.1, Nat.le_trans he.1.2 (h p)⟩, he.2⟩

/-- Art. 2(1) compared with Directive 2007/74 Art. 8(1): a gift parcel may contain more
    cigarettes (50) than the lower traveller allowance (40), but never more than the higher one
    (200). -/
theorem cigarettes_between_traveller_limits :
    40 < limit .cigarettes ∧ limit .cigarettes < 200 := by decide

/-! ### Annual conversion, communication, repeal, entry into force (Arts. 4(1), 5 to 8) -/

/-- Art. 4(1): the national-currency equivalent is fixed once a year, at the rate of the first
    working day of October, applying from 1 January of the following year. -/
def conversionApplies (rateYear : Nat) : Date := ⟨rateYear + 1, 1, 1⟩

theorem october2025_rate_applies_2026 : conversionApplies 2025 = ⟨2026, 1, 1⟩ := rfl

/-- Art. 5: main national provisions are communicated to the Commission, which informs the other
    Member States. -/
def communicationDone (toCommission forwardedToOthers : Bool) : Bool :=
  toCommission && forwardedToOthers

/-- Art. 6: Directive 78/1035/EEC is repealed; references are read through the correlation table
    of Annex II (input mapping). -/
def repealedDirective : String := "78/1035/EEC"

/-- Art. 7: in force on the 20th day following publication in OJ L 286 of 17 October 2006. -/
def published : Date := ⟨2006, 10, 17⟩

def inForce : Date := published.addDays 20

theorem inForce_date : inForce = ⟨2006, 11, 6⟩ := by decide

/-- Art. 8: addressed to the Member States. -/
def addressees : List String := ["Member States"]

end SmallConsignments

/-! ## Directive 2009/132/EC: VAT exemption on final importation of certain goods -/

namespace FinalImportation

/-- Date from which Title IV (Arts. 23 and 24) is deleted: Art. 3 of Directive 2017/2455 as
    replaced by Decision 2020/1109. -/
def titleIVDeleted : Date := ⟨2021, 7, 1⟩

/-- Former Title IV: goods of negligible value. `msLimit` is the national limit in cents
    (at least EUR 10, at most EUR 22); `excluded` covers alcoholic products, perfumes and toilet
    waters, tobacco (former Art. 24); `mailOrder` goods may be excluded by the Member State. -/
def negligibleValueExempt (d : Date) (msLimit value : Nat) (excluded mailOrder
    excludeMailOrder : Bool) : Bool :=
  d < titleIVDeleted && value ≤ max 1000 (min msLimit 2200) && !excluded &&
    !(mailOrder && excludeMailOrder)

/-- From 1 July 2021 there is no negligible-value VAT exemption, however small the value. -/
theorem no_negligible_after_2021 (d : Date) (h : ¬ d < titleIVDeleted) (l v : Nat)
    (e m x : Bool) : negligibleValueExempt d l v e m x = false := by
  simp [negligibleValueExempt, h]

/-! ### Title II Chapter 1: personal property on transfer of residence (Arts. 3 to 11) -/

/-- Excluded goods (Art. 6, Art. 14, Art. 18). -/
inductive Excluded where
  | alcohol | tobacco | commercialTransport | tradeArticles
  deriving DecidableEq, Repr

/-- A transfer of normal residence from outside the Community. Dates as day numbers. -/
structure Transfer where
  /-- Art. 5: months of continuous residence outside the Community. -/
  monthsOutside : Nat
  /-- Art. 4(a): months of possession and use before leaving. -/
  monthsOwned : Nat
  /-- Date the normal residence is established in the Community. -/
  established : Date
  /-- Date of the declaration for final importation. -/
  imported : Date
  /-- Art. 9: undertaking (with security) given for import before establishment. -/
  undertaking : Bool := false
  /-- Art. 11: exceptional political circumstances. -/
  political : Bool := false
  deriving Repr

/-- Arts. 4 to 9: the timing conditions for personal property on transfer of residence. -/
def transferExempt (t : Transfer) (goods : Option Excluded) : Bool :=
  let goodsOk := match goods with
    | none => true
    | some .alcohol | some .tobacco => false
    | some .commercialTransport | some .tradeArticles => t.political
  let possessionOk := 6 ≤ t.monthsOwned || t.political
  let outsideOk := 12 ≤ t.monthsOutside
  let timingOk :=
    if t.established ≤ t.imported then t.imported < t.established.addMonths 12
    else t.undertaking && t.established < t.imported.addMonths 6
  goodsOk && possessionOk && outsideOk && timingOk

/-- Art. 8: transfer, loan or hire without prior notification is restricted until 12 months
    after the declaration; a disposal on `d` makes VAT payable iff it is within that period. -/
def vatOnEarlyDisposal (imported d : Date) (notified : Bool) : Bool :=
  d < imported.addMonths 12 && !notified

/-- Art. 6(a) and (b): alcohol and tobacco are never exempt on transfer of residence, not even in
    exceptional political circumstances (Art. 11 derogates only from Art. 6(c) and (d)). -/
theorem alcohol_never (t : Transfer) : transferExempt t (some .alcohol) = false := by
  simp [transferExempt]

/-- Art. 5: less than 12 months outside the Community: no exemption. -/
theorem needs_12_months_outside (t : Transfer) (g : Option Excluded) (h : t.monthsOutside < 12) :
    transferExempt t g = false := by
  simp only [transferExempt]
  have : (12 ≤ t.monthsOutside) = False := by simp; omega
  simp [this]

/-! ### Title II Chapter 2: marriage (Arts. 12 to 16) -/

/-- Art. 12(1) second subparagraph: presents up to EUR 200 each, or, at the Member State's
    option, more (`msLimit`) but at most EUR 1 000 per present. -/
def presentExempt (msLimit value : Nat) : Bool := value ≤ max 20000 (min msLimit 100000)

/-- Art. 15(1): import window from two months before the wedding to four months after. -/
def marriageWindow (wedding imported : Date) : Bool :=
  imported.addMonths 2 ≥ wedding && imported ≤ wedding.addMonths 4

/-- Art. 12(1): a present of EUR 1 000.01 is never exempt. -/
theorem present_cap (l : Nat) : presentExempt l 100001 = false := by
  simp [presentExempt]; omega

/-! ### Title II Chapter 3: inheritance (Arts. 17 to 20) -/

/-- Art. 19(1): import at the latest two years after entitlement (final settlement), unless
    extended on special grounds. -/
def inheritanceInTime (entitled imported : Date) (extended : Bool) : Bool :=
  imported ≤ entitled.addMonths 24 || extended

/-! ### Title V: transfer of activities (Arts. 25 to 29) -/

/-- Arts. 26(1)(a) and 29: capital goods used at least 12 months before the undertaking ceased,
    imported within 12 months of cessation; Art. 27: not a mere merger or absorption. -/
def transferOfActivity (monthsUsed : Nat) (ceased imported : Date) (mergerOnly : Bool) : Bool :=
  12 ≤ monthsUsed && imported < ceased.addMonths 12 && !mergerOnly

/-! ### Title XII Chapter 6: fuel and lubricants (Arts. 84 to 88) -/

/-- Vehicle categories of Art. 84(2). A commercial vehicle carries more than nine persons
    including the driver, or goods. -/
def isCommercial (seatsInclDriver : Nat) (goods : Bool) : Bool := 9 < seatsInclDriver || goods

/-- Arts. 84 and 85: exempt fuel in litres. `standard` is the fuel in standard tanks, `portable`
    in portable tanks; `cap200` is the Art. 85 option (commercial vehicles from a third country,
    200 litres per vehicle and journey). Portable tanks are exempt only for private vehicles, up
    to 10 litres. -/
def exemptFuel (commercial cap200 : Bool) (standard portable : Nat) : Nat :=
  (if commercial && cap200 then min standard 200 else standard) +
    (if commercial then 0 else min portable 10)

/-- Art. 84(1)(b): portable tanks of a private vehicle never yield more than 10 litres. -/
theorem portable_cap (c : Bool) (s p : Nat) : exemptFuel false c s p ≤ s + 10 := by
  simp [exemptFuel]; omega

/-- Art. 86: frontier zones in which Member States may limit fuel: 25 km for commercial
    vehicles, 15 km for private vehicles of residents. -/
def frontierZoneKm (commercial : Bool) : Nat := if commercial then 25 else 15

/-! ### Title X and XII: advertising and tourism (Arts. 65, 80) -/

/-- Art. 65(2): several copies of the same document are exempt if the gross weight is at most
    one kilogram (grams). -/
def printedCopiesExempt (grams : Nat) : Bool := grams ≤ 1000

/-- Art. 80(b): hotel lists and timetables with at most 25 % private commercial advertising. -/
def tourismListExempt (adPages totalPages : Nat) : Bool := 4 * adPages ≤ totalPages

/-- Art. 94(b): workers returning after at least six months abroad for work. -/
def returningWorker (monthsAbroad : Nat) : Bool := 6 ≤ monthsAbroad

end FinalImportation

/-! ## Directive 2009/55/EC: personal property introduced from another Member State -/

namespace PersonalProperty

/-- Art. 1(2): taxes the Directive does not cover. -/
inductive Tax where
  | vat | excise | registrationOrRoad
  /-- Other consumption taxes normally applying (e.g. Austrian NoVA, C-387/01 Weigel). -/
  | otherConsumption
  deriving DecidableEq, Repr

/-- Art. 1: the Directive applies only to other consumption taxes. -/
def covered : Tax → Bool
  | .otherConsumption => true
  | _ => false

/-- Kinds of property. -/
inductive Kind where
  /-- Motor-driven road vehicles (and trailers), caravans, mobile homes, pleasure boats,
      private aircraft. -/
  | vehicle
  | ridingHorse
  | other
  deriving DecidableEq, Repr

/-- Occasion of the introduction. -/
inductive Occasion where
  /-- Chapter II: transfer of normal residence (Art. 7). -/
  | transfer
  /-- Chapter III: furnishing a secondary residence (Art. 8(1)). -/
  | secondaryResidence
  /-- Art. 8(2): relinquishment of a secondary residence. -/
  | relinquishment
  deriving DecidableEq, Repr

/-- Art. 6(1): normal residence requires living somewhere at least 185 days per calendar
    year. -/
def residenceDays : Nat := 185

/-- Options a Member State has taken under Art. 2(2). -/
structure Options where
  /-- Art. 2(2)(b): require six months of prior use of vehicles. -/
  requireVehicleUse : Bool := true
  /-- Art. 2(2), second subparagraph: periods for goods bought tax free under Art. 151 of the
      VAT Directive. -/
  requireArt151Use : Bool := true
  deriving Repr

/-- A piece of personal property. -/
structure Property where
  kind : Kind
  /-- Art. 2(2)(a): acquired under the general conditions of taxation, no exit refund. -/
  taxPaid : Bool := true
  /-- Art. 2(2)(a), second sentence: acquired tax free under Art. 151 of Directive 2006/112. -/
  art151 : Bool := false
  /-- Months of use before the change of residence. -/
  monthsUsed : Nat
  deriving Repr

/-- Art. 2(2): minimum months of prior use the Member State may require. -/
def requiredUse (o : Options) (p : Property) : Nat :=
  if p.art151 && o.requireArt151Use then (if p.kind = .vehicle then 12 else 6)
  else if p.kind = .vehicle && o.requireVehicleUse then 6 else 0

/-- Arts. 2, 5, 7 and 8: whether a piece of property introduced on `introduced` is exempt.
    `event` is the date of the transfer of residence or of the relinquishment. -/
def exempt (o : Options) (occ : Occasion) (p : Property) (event introduced : Date)
    (secondaryOwnedOrLeased12 : Bool := true) : Bool :=
  let propertyOk := (p.taxPaid || p.art151) && decide (requiredUse o p ≤ p.monthsUsed)
  let kindOk := occ == .transfer || p.kind == .other
  let occOk := match occ with
    | .transfer | .relinquishment => introduced < event.addMonths 12 || introduced = event.addMonths 12
    | .secondaryResidence => secondaryOwnedOrLeased12
  propertyOk && kindOk && occOk

/-- Art. 4: exempt vehicles may not be disposed of, hired out or lent for 12 months. -/
def disposalBreach (introduced d : Date) (justified : Bool) : Bool :=
  d < introduced.addMonths 12 && !justified

/-- Art. 9(1)(a): marriage window from two months before to four months after the wedding. -/
def marriageWindow (wedding introduced : Date) : Bool :=
  wedding ≤ introduced.addMonths 2 && introduced ≤ wedding.addMonths 4

/-- Art. 9(2): wedding presents up to EUR 350 each, or more at the Member State's option, but at
    most EUR 1 400 each. -/
def presentExempt (msLimit value : Nat) : Bool := value ≤ max 35000 (min msLimit 140000)

/-- Art. 10(b): inherited property introduced at most two years after taking possession. -/
def inheritanceInTime (possession introduced : Date) : Bool :=
  introduced ≤ possession.addMonths 24

/-- Art. 1(2): VAT, excise duty and registration or road taxes are outside the Directive. -/
theorem vat_not_covered : covered .vat = false ∧ covered .excise = false ∧
    covered .registrationOrRoad = false := ⟨rfl, rfl, rfl⟩

/-- Art. 5: a car introduced to furnish a secondary residence is never exempt. -/
theorem vehicle_needs_transfer (o : Options) (p : Property) (hk : p.kind = .vehicle)
    (e i : Date) (s : Bool) : exempt o .secondaryResidence p e i s = false := by
  simp [exempt, hk]

/-- Art. 2(2): the required prior use is at most 12 months. -/
theorem requiredUse_le_12 (o : Options) (p : Property) : requiredUse o p ≤ 12 := by
  unfold requiredUse; split <;> (try split) <;> (try split) <;> omega

/-- Art. 9(2): EUR 1 400.01 is never an exempt present. -/
theorem present_cap (l : Nat) : presentExempt l 140001 = false := by
  simp [presentExempt]; omega

/-- The intra-Union wedding present cap (EUR 350, up to EUR 1 400) is higher than the third
    country one of Directive 2009/132 Art. 12 (EUR 200, up to EUR 1 000), consistent with
    Art. 11(3) (no less favourable treatment than for imports). -/
theorem intra_more_generous (l : Nat) (v : Nat)
    (h : FinalImportation.presentExempt l v = true) : presentExempt l v = true := by
  simp [FinalImportation.presentExempt, presentExempt] at *
  omega

end PersonalProperty

/-! ## Directive 83/182/EEC: temporary importation of means of transport -/

namespace TemporaryImportation

/-- Art. 1(1): means of transport covered. -/
inductive Means where
  | privateVehicle | commercialVehicle | caravan | pleasureBoat | privateAircraft
  | bicycle | tricycle | saddleHorse
  deriving DecidableEq, Repr

/-- Art. 2(a): a commercial vehicle carries more than nine persons including the driver, or
    goods, or is for special use. -/
def isCommercial (seatsInclDriver : Nat) (goods specialUse : Bool) : Bool :=
  9 < seatsInclDriver || goods || specialUse

/-- The case under which the exemption is claimed. -/
inductive Case where
  /-- Art. 3: private use. -/
  | privateUse
  /-- Art. 4: business use of a private vehicle. -/
  | businessUse
  /-- Art. 4(2) first indent: business use by a commercial intermediary (Directive 64/224). -/
  | intermediary
  /-- Art. 5(1)(a): cross-border commuter. -/
  | commuter
  /-- Art. 5(1)(b): student. -/
  | student
  /-- Art. 6: saddle-horse on a riding excursion. -/
  | horseExcursion
  deriving DecidableEq, Repr

/-- Maximum months of exempt use: 6 in any 12 (Arts. 3, 4(2) second indent), 7 in any 12
    (Art. 4(2) first indent), 3 for horses (Art. 6), none for commuters and students (Art. 5,
    "not subject to any time limit" for commuters; students for the duration of studies). -/
def maxMonths : Case → Option Nat
  | .privateUse | .businessUse => some 6
  | .intermediary => some 7
  | .horseExcursion => some 3
  | .commuter | .student => none

/-- The case is compatible with the means of transport (Art. 1(3): commercial vehicles never;
    Arts. 4 and 5 only for private vehicles; Art. 6 only for horses). -/
def compatible : Means → Case → Bool
  | .commercialVehicle, _ => false
  | .saddleHorse, .horseExcursion => true
  | .saddleHorse, _ => false
  | _, .horseExcursion => false
  | .privateVehicle, _ => true
  | _, .privateUse => true
  | _, _ => false

/-- An importer. -/
structure Importer where
  /-- Arts. 3(a)(aa), 4(1)(a)(aa): normal residence (Art. 7) in another Member State. -/
  residesElsewhere : Bool
  /-- Arts. 3(b), 4(1)(b): not disposed of, hired out or lent to a resident. -/
  notDisposed : Bool := true
  /-- Art. 4(1)(a)(bb): no carriage of passengers for hire or commercial goods transport. -/
  noHaulage : Bool := true
  /-- Art. 4(1)(c): tax paid in the Member State of residence (presumed with a standard
      registration plate). -/
  taxPaid : Bool := true
  deriving Repr

/-- Stays in the Member State of temporary importation as `[entry, exit)` intervals of day
    numbers. Days of `[a, b)` falling in `[w, w + len)`. -/
def overlap (a b w len : Nat) : Nat := min b (w + len) - max a w

/-- Days used within the window `[w, w + len)`. -/
def usedIn (stays : List (Nat × Nat)) (w len : Nat) : Nat :=
  (stays.map (fun s => overlap s.1 s.2 w len)).foldl (· + ·) 0

/-- "Not more than `m` months in any 12": for every window of 12 months starting at an entry
    date, the days used do not exceed the days of the first `m` months of that window.
    (A sliding window over a union of intervals reaches its maximum when it starts at an entry
    or ends at an exit; this model checks windows starting at each entry, the usual
    administrative reading.) -/
def withinLimit (stays : List (Nat × Nat)) (m : Nat) : Bool :=
  stays.all fun s =>
    let w := Date.ofDays s.1
    usedIn stays s.1 ((w.addMonths 12).toDays - s.1) ≤ (w.addMonths m).toDays - s.1

/-- Arts. 3 to 6: whether the temporary importation is exempt. -/
def exempt (m : Means) (c : Case) (i : Importer) (stays : List (Nat × Nat)) : Bool :=
  compatible m c && i.residesElsewhere && i.notDisposed &&
    (match c with
      | .businessUse | .intermediary | .commuter | .student => i.noHaulage && i.taxPaid
      | _ => true) &&
    (match maxMonths c with
      | some k => withinLimit stays k
      | none => true)

/-- Art. 7(1): normal residence needs at least 185 days a year. -/
def normalResidenceDays : Nat := 185

/-- Art. 9(3): Denmark may treat as resident anyone living there one year or 365 days within
    24 months. -/
def denmarkResident (daysIn24Months : Nat) : Bool := 365 ≤ daysIn24Months

/-- Art. 8: a security taken for doubts on residence is refunded within two months of the
    evidence being produced. -/
def securityRefundBy (evidence : Date) : Date := evidence.addMonths 2

/-- Art. 1(3): commercial vehicles are never exempt. -/
theorem commercial_never (c : Case) (i : Importer) (s : List (Nat × Nat)) :
    exempt .commercialVehicle c i s = false := by
  simp [exempt, compatible]

/-- Art. 5(1)(a): a commuter's exemption is not subject to any time limit. -/
theorem commuter_unlimited (i : Importer) (s s' : List (Nat × Nat)) :
    exempt .privateVehicle .commuter i s = exempt .privateVehicle .commuter i s' := by
  simp [exempt, maxMonths]

/-- Art. 4(2): commercial intermediaries get one more month than other business users. -/
theorem intermediary_longer : maxMonths .intermediary = some 7 ∧
    maxMonths .businessUse = some 6 := ⟨rfl, rfl⟩

/-- Arts. 3 and 4: a resident of the Member State of importation is never exempt (C-451/99
    Cura Anlagen, C-578/10 van Putten turn on this condition). -/
theorem resident_not_exempt (m : Means) (c : Case) (i : Importer) (s : List (Nat × Nat))
    (h : i.residesElsewhere = false) : exempt m c i s = false := by
  simp [exempt, h]

/-- A horse may only use Art. 6; a bicycle may not use the business-use exemption. -/
theorem bicycle_no_business : compatible .bicycle .businessUse = false := rfl

end TemporaryImportation

/-- Art. 11 of 31983L0182: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art11Addressees : List String := ["Member States"]

end EuLaw.Tax.Exemptions
