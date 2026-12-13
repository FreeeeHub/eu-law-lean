import EuLawLean.Consumer.CrystalGlass

/-! Cases for Directive 69/493/EEC and C-51/93, Meyhui. -/

namespace EuLaw.Consumer.CrystalGlass.Tests

private def france : Market := ⟨.france, [.fr]⟩
private def germany : Market := ⟨.germany, [.de]⟩
private def belgium : Market := ⟨.belgium, [.fr, .nl, .de]⟩
private def netherlands : Market := ⟨.netherlands, [.nl]⟩
private def leadOnly (ppm : Nat) : Oxides := ⟨ppm, 0, 0, 0⟩
private def goblet : Measurements :=
  { annexIIMethods := true, first := some (leadOnly 300000), density := some 3000000 }
private def cutGlass : Measurements :=
  { annexIIMethods := true, first := some ⟨0, 50000, 30000, 20000⟩,
    density := some 2450000, refractiveIndex := some 1520000 }
private def pressedWare : Measurements :=
  { annexIIMethods := true, first := some (leadOnly 180000), density := some 2700000,
    refractiveIndex := some 1520000 }

-- Exact upper-row boundaries. A product can meet the characteristics of more than one row.
#guard goblet.classify .fullLead == .met && goblet.classify .lead == .met
#guard ({ goblet with density := some 2999999 } : Measurements).classify .fullLead == .failed
#guard ({ goblet with first := some (leadOnly 240000), density := some 2900000 } :
  Measurements).classify .lead == .met
#guard ({ goblet with density := some 2899999 } : Measurements).classify .lead == .failed
#guard ({ goblet with annexIIMethods := false } : Measurements).classify .fullLead == .unknown
#guard ({ goblet with first := none } : Measurements).classify .fullLead == .unknown
#guard importIndexCheck .lead true goblet == some .unknown
#guard importIndexCheck .lead true { goblet with refractiveIndex := some 1544999 } == some .failed
#guard importIndexCheck .fullLead true { goblet with refractiveIndex := some 1545000 } == some .met
#guard importIndexCheck .lead false goblet == none
#guard importIndexCheck .crystallin true cutGlass == none

-- Low borderline oxide analysis: 29.90, 29.95 and 30.00 average exactly 29.95%.
-- 29.8999% on the initial determination falls outside the averaging provision.
#guard oxideFinding .fullLead (leadOnly 299000) [] == .unknown
#guard oxideFinding .fullLead (leadOnly 299000) [leadOnly 300000] == .unknown
#guard oxideFinding .fullLead (leadOnly 299000) [leadOnly 299500, leadOnly 300000] == .met
#guard oxideFinding .fullLead (leadOnly 299000) [leadOnly 299499, leadOnly 300000] == .failed
#guard oxideFinding .fullLead (leadOnly 298999) [leadOnly 310000, leadOnly 310000] == .failed
#guard oxideFinding .lead (leadOnly 239500) [leadOnly 239500, leadOnly 239500] == .met
#guard oxideFinding .lead (leadOnly 239499) [leadOnly 239500, leadOnly 239500] == .failed
#guard oxideFinding .crystallin (leadOnly 99500) [leadOnly 99500, leadOnly 99500] == .met
#guard oxideFinding .crystallin (leadOnly 99500) [leadOnly 99499, leadOnly 99500] == .failed
-- Include every submitted determination in the mean, even the fourth.
#guard oxideFinding .lead (leadOnly 239500) [leadOnly 239500, leadOnly 239500, leadOnly 239499] ==
  .failed
#guard oxideFinding .fullLead (leadOnly 1000001) [] == .unknown

-- Zinc completes the third-row oxide sum, but cannot supply the missing fourth-row oxides.
#guard cutGlass.classify .crystallin == .met
#guard cutGlass.classify .crystalline == .failed
#guard ({ cutGlass with refractiveIndex := some 1519999 } : Measurements).classify .crystallin ==
  .failed
#guard ({ cutGlass with density := some 2449999 } : Measurements).classify .crystallin == .failed
private def sonorous : Measurements :=
  { cutGlass with
    first := some ⟨0, 50000, 50000, 0⟩
    density := some 2400000
    refractiveIndex := none
    hardness := List.replicate 15 530000 }
#guard sonorous.classify .crystalline == .met
#guard sonorous.classify .crystallin == .failed
#guard ({ sonorous with density := some 2399999 } : Measurements).classify .crystalline == .failed
#guard hardnessFinding (List.replicate 14 550000) == .unknown
#guard hardnessFinding (List.replicate 16 550000) == .unknown
#guard hardnessFinding (List.replicate 15 570000) == .met
#guard hardnessFinding (570001 :: List.replicate 14 570000) == .failed
#guard hardnessFinding (529999 :: List.replicate 14 530000) == .failed
#guard hardnessFinding (500000 :: 560000 :: List.replicate 13 530000) == .met

-- An English upper-row description can accompany goods for France. English wording of
-- the lower rows cannot be added to a French description for the French consumer.
private def full : Description := .listed (.oneRow .fullLead .en)
private def lowerFR : Description := .listed (.oneRow .crystallin .fr)
private def lowerEN : Description := .listed (.sharedLowerRows .en)
private def plain : Presentation := ⟨[], []⟩
private def named (d : Description) : Presentation := ⟨[d], []⟩
private def gold : Symbol := ⟨.circle, .gold, 10000⟩
private def silverSquare : Symbol := ⟨.square, .silver, 10000⟩
private def silverTriangle : Symbol := ⟨.equilateralTriangle, .silver, 10000⟩

#guard (canonicalName? .en "lead crystal 24 %").any (fun n => usableInRow goblet france n .lead)
#guard (canonicalName? .en "crystal glass").any (fun n =>
  usableInRow sonorous ⟨.ireland, [.en, .ga]⟩ n .crystalline)
#guard (canonicalName? .fr "verre sonore").any (fun n => usableInRow sonorous france n .crystalline)
-- CRISTALLIN is also French for row 3, but its English row-4 use is unavailable in France.
#guard canonicalUsableInRow cutGlass france "CRISTALLIN" .crystallin
#guard !canonicalUsableInRow sonorous france "CRISTALLIN" .crystalline
#guard assess 70132200 false france false goblet (named full) [] [] == some true
#guard assess 70132200 false france false goblet (named full) [] [(gold, .sameLabel)] == some true
#guard assess 70132200 false france false goblet (named full) [] [(gold, .separateLabel)] == some true
#guard assess 70132200 false france false goblet (named full) []
  [({ gold with sizeMicrometres := 9999 }, .sameLabel)] == some false
#guard assess 70132200 false france false goblet plain [named full] [(gold, .sameLabel)] == some false
#guard assess 70132200 false france false cutGlass (named lowerFR) [⟨[lowerFR, lowerEN], []⟩] [] ==
  some false
#guard assess 70132200 false france false cutGlass (named lowerFR) []
  [(silverSquare, .sameLabel)] == some true
#guard assess 70132200 false france false cutGlass (named lowerFR) []
  [(silverTriangle, .sameLabel)] == some false
#guard assess 70132200 false france false sonorous (named (.listed (.oneRow .crystalline .fr))) []
  [(silverTriangle, .sameLabel)] == some true
#guard assess 70132200 false france false cutGlass (named lowerFR) []
  [({ silverSquare with colour := .gold }, .sameLabel)] == some false

-- For the Dutch word of row 3 the country footnotes matter independently of language.
#guard usableInRow cutGlass belgium .kristallijnglas .crystallin
#guard !usableInRow cutGlass netherlands .kristallijnglas .crystallin
#guard usableInRow cutGlass netherlands .sonoorglas .crystallin
#guard !usableInRow cutGlass belgium .sonoorglas .crystallin
#guard usableInRow sonorous belgium .sonoorglas .crystalline

-- The exceptional name is in column (c), so it alone supplies no row-2 gold symbol.
private def pressedName : Description := .germanPressedGlass "PRESSBLEIKRISTALL"
#guard pressedName.permitted pressedWare germany true
#guard (Description.germanPressedGlass "BLEIKRISTALL GEPRESST").permitted pressedWare germany true
#guard !pressedName.permitted pressedWare ⟨.austria, [.de]⟩ true
#guard !(Description.germanPressedGlass "Pressbleikristall").permitted pressedWare germany true
#guard !pressedName.permitted pressedWare germany false
#guard !pressedName.permitted { pressedWare with refractiveIndex := some 1519999 } germany true
#guard !pressedName.permitted { pressedWare with refractiveIndex := none } germany true
#guard !pressedName.permitted { pressedWare with density := some 2699999 } germany true
#guard !pressedName.permitted { pressedWare with first := some (leadOnly 179999) } germany true
#guard assess 70132200 false germany true pressedWare (named pressedName) []
  [(gold, .sameLabel)] == some false

#guard assess 70132200 false germany true pressedWare (named pressedName) []
  [(silverSquare, .separateLabel)] == some false

-- A trade mark with a confusing root must be preceded immediately and very prominently
-- by the required statement. Plain glass may be sold without a reserved claim.
private def mark (p : Prefix) : Inscription := ⟨true, true, true, p⟩
private def flint : Measurements := { goblet with first := some (leadOnly 0), density := some 2300000 }
#guard assess 70132200 false france false goblet ⟨[], [mark (.designation full)]⟩ []
  [(gold, .sameLabel)] == some true
#guard !(mark .missing).passes goblet france false
#guard !(mark (.exactNature true)).passes goblet france false
#guard (mark (.exactNature true)).passes flint france false
#guard !(mark (.exactNature false)).passes flint france false
#guard !(mark (.exactNature true)).passes { goblet with first := none } france false
#guard !({ mark (.designation full) with immediatelyPreceded := false } : Inscription).passes
  goblet france false
#guard !({ mark (.designation full) with veryProminent := false } : Inscription).passes
  goblet france false
#guard assess 70132200 false france false flint plain [⟨[], [mark .missing]⟩] [] == some false
#guard assess 70132200 false france false flint plain [] [] == some true
#guard assess 70132200 true france false flint (named full) [] [] == none
#guard assess 70109000 false france false flint (named full) [] [] == none

#guard transpositionDeadline ⟨1969, 12, 16⟩ == ⟨1971, 6, 16⟩
#guard implementation ⟨1969, 12, 16⟩ ⟨1971, 6, 16⟩ true [true]
#guard !implementation ⟨1969, 12, 16⟩ ⟨1971, 6, 17⟩ true []
#guard !implementation ⟨1969, 12, 16⟩ ⟨1971, 6, 16⟩ true [true, false]

end EuLaw.Consumer.CrystalGlass.Tests
