import EuLawLean.Time.Reg1182_71

/-!
# Liberalisation of transfers for invisible transactions: Directive 63/474/EEC

Source: Council Directive 63/474/EEC of 30 July 1963 liberalising transfers in respect of
invisible transactions not connected with the movement of goods, services, capital or persons,
OJ 125, 17.8.1963, p. 2240, ELI <http://data.europa.eu/eli/dir/1963/474/oj>, original text
31963L0474 (never consolidated), retrieved from CELLAR.

The Directive obliges Member States to grant the foreign exchange authorisations needed for
transfers between residents of Member States for the invisible transactions listed in its
Annex, at the exchange rates ruling for current payments, while keeping their powers to
verify the nature and genuineness of a transaction.

Checked figures and rules:
* Art. 1(1): every required authorisation for a transfer between residents relating to an
  Annex transaction is granted. Art. 1(2): the exchange rates are those of current payments.
* Art. 2(1): the Directive does not restrict verification and measures against infringement.
  Art. 2(2): formalities are simplified as far as possible, with consultation where needed.
* Art. 3: five months from notification for the national measures.
* Art. 4: addressed to the Member States.
* Annex: fifteen invisible transactions, listed in `allInvisible`.

Assumptions:
* A transaction is identified by its Annex item; whether a transfer is between residents and
  whether an authorisation is required are Boolean inputs.
* The ruling exchange rate is an input; only equality with the rate used is checked.
-/

namespace EuLaw.Economy.InvisibleTransfers

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## The Annex transactions -/

/-- The invisible transactions listed in the Annex, in the order of the text. -/
inductive InvisibleTransaction where
  /-- Banking charges. -/
  | bankingCharges
  /-- Representation expenses. -/
  | representationExpenses
  /-- Participation of subsidiaries and branches in the overhead expenses of parent companies
      abroad, and the reverse. -/
  | overheadExpenses
  /-- Differences, margins and deposits on commodity terminal markets. -/
  | commodityTerminalDeposits
  /-- Subscriptions and membership fees, except remuneration for services and social security
      contributions. -/
  | subscriptionsAndFees
  /-- Government expenditure: official representation abroad, contributions to international
      organisations. -/
  | governmentExpenditure
  /-- Taxes (except death duties), court expenses, registration of patents and trade marks. -/
  | taxesAndCourtExpenses
  /-- Damages that cannot be considered as capital. -/
  | damages
  /-- Refunds on cancellation of contracts and refunds of uncalled-for payments, where these
      cannot be considered as capital. -/
  | refunds
  /-- Fines. -/
  | fines
  /-- Periodic settlements for public transport and postal, telegraphic and telephone
      services. -/
  | periodicSettlements
  /-- Consular receipts. -/
  | consularReceipts
  /-- Maintenance payments from a legal obligation and assistance in cases of hardship. -/
  | maintenanceAndHardship
  /-- Documentation charges of authorised dealers in foreign exchange. -/
  | documentationCharges
  /-- Sports prizes and racing earnings, excluding those of professionals. -/
  | sportsPrizes
  deriving DecidableEq, Repr

/-- The fifteen Annex items. -/
def allInvisible : List InvisibleTransaction :=
  [.bankingCharges, .representationExpenses, .overheadExpenses, .commodityTerminalDeposits,
   .subscriptionsAndFees, .governmentExpenditure, .taxesAndCourtExpenses, .damages, .refunds,
   .fines, .periodicSettlements, .consularReceipts, .maintenanceAndHardship,
   .documentationCharges, .sportsPrizes]

/-- Art. 1(1) and Annex: the Annex has fifteen items. -/
theorem allInvisible_length : allInvisible.length = 15 := by decide

/-- Art. 1(1) and Annex: every transaction of the type is an Annex item. -/
theorem mem_allInvisible (t : InvisibleTransaction) : t ∈ allInvisible := by
  cases t <;> decide

/-! ## Transfers (Art. 1) -/

/-- Art. 1: the facts of a transfer between residents. -/
structure Transfer where
  /-- Between residents of Member States. -/
  betweenResidents : Bool
  /-- Relates to an Annex transaction. -/
  inAnnex : Bool
  /-- A foreign exchange authorisation is required. -/
  authorisationRequired : Bool
  /-- The authorisation is granted. -/
  authorisationGranted : Bool
  deriving DecidableEq, Repr

/-- Art. 1(1): the authorisation that has to be granted. -/
def authorisationDue (t : Transfer) : Bool :=
  t.betweenResidents && t.inAnnex && t.authorisationRequired

/-- Art. 1(1): a due authorisation is granted. -/
def authorised (t : Transfer) : Bool :=
  !authorisationDue t || t.authorisationGranted

/-- Art. 1(1): no authorisation is due for a transaction outside the Annex. -/
theorem no_authorisation_outside_annex (t : Transfer) (h : t.inAnnex = false) :
    authorisationDue t = false := by
  simp [authorisationDue, h]

/-- Art. 1(1): a transfer between residents of an Annex item needs its authorisation. -/
theorem authorised_of_due (t : Transfer) (h : t.authorisationGranted = false)
    (hd : authorisationDue t = true) : authorised t = false := by
  simp [authorised, hd, h]

/-- Art. 1(2): the transfer is made at the ruling rate for current payments. -/
def atCurrentRate (used ruling : Nat) : Bool :=
  used == ruling

/-- Art. 1(2): only the ruling rate is allowed. -/
theorem atCurrentRate_iff (used ruling : Nat) : atCurrentRate used ruling = true ↔ used = ruling := by
  simp [atCurrentRate]

/-! ## Verification and simplification (Art. 2) -/

/-- Art. 2(1): the liberalisation does not restrict verification or measures against
    infringement; `verification` and `prevention` are the measures taken. -/
def measuresAllowed (verification prevention : Bool) : Bool :=
  verification || prevention

/-- Art. 2(1): a measure of verification alone is allowed. -/
theorem verification_allowed : measuresAllowed true false = true := rfl

/-- Art. 2(1): a measure to prevent infringement alone is allowed. -/
theorem prevention_allowed : measuresAllowed false true = true := rfl

/-- Art. 2(2): the formalities are simplified as far as possible, with consultation where
    simplification needs it. -/
def formalitiesSimplified (simplified consulted : Bool) : Bool :=
  simplified || consulted

/-- Art. 2(2): simplification or consultation, one of the two. -/
theorem simplified_or_consulted (s c : Bool) (h : formalitiesSimplified s c = false) :
    s = false ∧ c = false := by
  simp [formalitiesSimplified] at h
  exact h

/-! ## Transposition (Arts. 3 and 4) -/

/-- Art. 3: five months from notification. -/
def transpositionMonths : Nat := 5

/-- Art. 3: the last day of transposition, under Regulation 1182/71. -/
def transpositionDeadline (hol : List Date) (notified : Date) : Nat :=
  periodEnd hol notified (.months transpositionMonths)

/-- Art. 3: the five-month period ends no earlier than five months after notification. -/
theorem transpositionDeadline_ge (hol : List Date) (notified : Date) :
    (notified.addMonths 5).toDays ≤ transpositionDeadline hol notified := by
  unfold transpositionDeadline transpositionMonths
  exact lastDay_le_periodEnd hol notified (.months 5)

/-- Art. 4: the addressees are the Member States alone. -/
def addressed (target : String) : Bool := target == "Member States"

/-- Art. 4: a Member State is an addressee. -/
theorem addressed_member_state : addressed "Member States" = true := rfl

end EuLaw.Economy.InvisibleTransfers
