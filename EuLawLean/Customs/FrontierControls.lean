import EuLawLean.Time.Calendar

/-!
# Conclusion of the International Convention on the Harmonization of Frontier Controls of
Goods: Regulation (EEC) No 1262/84

Source: Council Regulation (EEC) No 1262/84 of 10 April 1984 concerning the conclusion of the
International Convention on the Harmonization of Frontier Controls of Goods,
OJ L 126, 12.5.1984, p. 1, ELI <http://data.europa.eu/eli/reg/1984/1262/oj>, original text
31984R1262 (never consolidated), retrieved from CELLAR.

The Convention was concluded at Geneva on 21 October 1982. The Regulation approves it on
behalf of the Community, applies it to controls at the external frontiers and authorises the
deposit of the instrument of ratification.

Checked figures and rules:
* Art. 1: the Convention is approved on behalf of the European Economic Community; the
  Community applies it to the controls carried out at its external frontiers in accordance with
  Art. 15 of the Convention; the text of the Convention is attached.
* Art. 2: the President of the Council is authorised to deposit, on behalf of the Community,
  the instrument of ratification in accordance with Art. 16(3)(a) of the Convention; the
  Regulation is binding in its entirety and directly applicable in all Member States.

Assumptions:
* The recital that at internal frontiers the Community applies its own legislation is stated
  as context; the modelled rule is Art. 1(2), which confines the Convention to external
  frontiers.
* The Convention itself (attached to the Regulation) is not modelled; only the rules of the
  Regulation are.
-/

namespace EuLaw.Customs.FrontierControls

/-- A frontier at which controls are carried out. -/
inductive Frontier where
  /-- An external frontier of the Community. -/
  | external
  /-- An internal frontier between Member States. -/
  | internal
  deriving DecidableEq, Repr

/-- Art. 1(2): the Community applies the Convention to controls at its external frontiers. -/
def appliesTo : Frontier → Bool
  | .external => true
  | .internal => false

/-- Art. 1(2): controls at the external frontiers are covered. -/
theorem external_covered : appliesTo .external = true := rfl

/-- Art. 1(2): controls at the internal frontiers are not covered by the Convention, the
    Community applying its own legislation there. -/
theorem internal_not_covered : appliesTo .internal = false := rfl

/-- Art. 1(2): application follows Art. 15 of the Convention. -/
def applicationArticle : Nat := 15

/-- Art. 1(2): the application is governed by Art. 15 of the Convention. -/
theorem application_by_art15 : applicationArticle = 15 := rfl

/-- Art. 1(3): the text of the Convention is attached to the Regulation. -/
def textAttached : Bool := true

/-- Art. 1(3): the text is attached. -/
theorem text_attached : textAttached = true := rfl

/-- Art. 2: only the President of the Council may deposit the instrument of ratification. -/
def mayDeposit (isCouncilPresident : Bool) : Bool := isCouncilPresident

/-- Art. 2: a person other than the President of the Council may not deposit it. -/
theorem only_council_president_deposits : mayDeposit false = false := rfl

/-- Art. 2: the President of the Council may deposit it. -/
theorem council_president_deposits : mayDeposit true = true := rfl

/-- Art. 2: the deposit follows Art. 16(3)(a) of the Convention. -/
def ratificationArticle : Nat := 16

/-- Art. 2: the deposit is made under Art. 16(3)(a) of the Convention. -/
theorem deposit_under_art16 : ratificationArticle = 16 := rfl

/-- Art. 2: the Regulation is binding in its entirety and directly applicable, so no national
    transposition is needed. -/
def needsTransposition (_memberState : String) : Bool := false

/-- Art. 2: no Member State needs to transpose the Regulation. -/
theorem no_transposition (s : String) : needsTransposition s = false := rfl

/-- Art. 2: the Regulation is directly applicable in every Member State. -/
def directlyApplicable (_memberState : String) : Bool := true

/-- Art. 2: direct applicability does not depend on the Member State. -/
theorem directly_applicable (s : String) : directlyApplicable s = true := rfl

end EuLaw.Customs.FrontierControls
