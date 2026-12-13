import EuLawLean.Economy.InvisibleTransfers

/-! Tests for Directive 63/474/EEC on invisible transactions. -/

namespace EuLaw.Economy.InvisibleTransfers

open EuLaw.Time

-- Annex: fifteen items, every constructor listed.
#guard allInvisible.length == 15
#guard allInvisible.contains .bankingCharges == true
#guard allInvisible.contains .sportsPrizes == true

-- Art. 1: authorisations due only for a transfer between residents of an Annex item.
def transfer : Transfer := ⟨true, true, true, true⟩

#guard authorisationDue transfer == true
#guard authorisationDue { transfer with inAnnex := false } == false
#guard authorisationDue { transfer with betweenResidents := false } == false
#guard authorisationDue { transfer with authorisationRequired := false } == false
#guard authorised transfer == true
#guard authorised { transfer with authorisationGranted := false } == false
#guard authorised { transfer with authorisationRequired := false, authorisationGranted := false } == true

-- Art. 1(2): the ruling rate for current payments.
#guard atCurrentRate 7 7 == true
#guard atCurrentRate 7 8 == false

-- Art. 2: verification and prevention stay allowed; simplification or consultation.
#guard measuresAllowed true false == true
#guard measuresAllowed false true == true
#guard measuresAllowed false false == false
#guard formalitiesSimplified true false == true
#guard formalitiesSimplified false true == true
#guard formalitiesSimplified false false == false

-- Art. 3: five months from notification.
#guard transpositionMonths == 5
#guard transpositionDeadline [] ⟨2026, 1, 15⟩ == (⟨2026, 6, 15⟩ : Date).toDays

-- Art. 4: addressees.
#guard addressed "Member States" == true
#guard addressed "Third countries" == false

end EuLaw.Economy.InvisibleTransfers
