import EuLawLean.Time.Calendar

/-!
# Common system for return: Regulation (EU) 2026/2280

Source: Regulation (EU) 2026/2280 of the European Parliament and of the Council of 7 October 2026
establishing a common system for the return of third-country nationals staying illegally in the
Union, and repealing Directive 2008/115/EC, Council Directive 2001/40/EC and Council Decision
2004/191/EC, OJ L, 2026/2280, 15.10.2026, ELI
<http://data.europa.eu/eli/reg/2026/2280/oj>, original text 32026R2280 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 29(1) and (2): detention only after an individual assessment, where proportionate, and
  for the purpose of return.
* Art. 29(3): six grounds, risk of absconding, avoidance of readmission or removal, security
  risk, identity or nationality, non-compliance with the return obligations, and other
  necessary and proportionate national grounds.
* Art. 29(4): a reasoned written decision, with remedies, in an understandable language.
* Art. 30(1) and (2): the shortest possible period, while the grounds are met; release when
  they are not.
* Art. 30(3): at most 12 months, extended to at most 24 in exceptional circumstances.
* Art. 30(4): after 24 months, additional periods totalling at most 6 months where there is a
  risk of absconding and a changed circumstance indicates a reasonable prospect of removal.
* Art. 50: entry into force on the day following publication (OJ, 15 October 2026, so
  16 October 2026); first provisions apply from 16 October 2026, the rest from 17 October 2027.

Assumptions:
* The grounds are an enumeration; whether each is met is a Boolean input.
* The detention period is counted in months.

Not modelled: the return decision (Art. 5), the exceptions (Art. 6), enforcement (Art. 7),
entry bans (Arts. 8, 9), removal (Art. 10), postponement (Art. 11), monitoring (Art. 12),
return of specific groups (Art. 13), third-country agreements (Art. 14), children and
unaccompanied minors (Arts. 15 to 17), cooperation (Art. 18), risk of absconding (Art. 19),
availability measures (Arts. 20 to 22), alternatives to detention (Art. 23), information and
remedies (Arts. 24 to 28), detention review and conditions (Arts. 31, 32), unaccompanied minors
in detention (Art. 33), readmission (Art. 34), external cooperation (Art. 35), information
sharing and data transfers (Arts. 36 to 39), the common system (Arts. 40 to 42), Frontex
(Art. 43), reintegration (Art. 44), emergencies (Art. 45), statistics (Art. 46), committee
(Art. 47), reporting (Art. 48) and repeal (Art. 49).
-/

namespace EuLaw.Migration.ReturnRegulation

open EuLaw.Time

/-! ## Grounds for detention (Art. 29) -/

/-- Art. 29(3): the grounds for detention. -/
inductive DetentionGround where
  /-- (a): risk of absconding, determined under Art. 19. -/
  | riskAbsconding
  /-- (b): avoids or hampers readmission, preparation of return or removal. -/
  | avoidsReadmission
  /-- (c): security risk within Art. 13. -/
  | securityRisk
  /-- (d): to determine or verify identity or nationality. -/
  | determineIdentity
  /-- (e): non-compliance with the return obligations, including no cooperation on travel documents. -/
  | nonCompliance
  /-- (f): other necessary and proportionate grounds of national law. -/
  | otherNationalGround
  deriving DecidableEq, Repr

/-- Art. 29(3): the six grounds (a) to (f). -/
def detentionGrounds : List DetentionGround :=
  [.riskAbsconding, .avoidsReadmission, .securityRisk, .determineIdentity, .nonCompliance,
   .otherNationalGround]

/-- Art. 29(3): six grounds. -/
theorem detentionGrounds_length : detentionGrounds.length = 6 := rfl

/-- Art. 29(3): detention only on at least one ground. -/
def detentionAllowed (met : List DetentionGround) : Bool :=
  !met.isEmpty

/-- Art. 29(3): no detention without a ground. -/
theorem no_detention_without_ground : detentionAllowed [] = false := rfl

/-- Art. 29(3): one ground suffices. -/
theorem one_ground (g : DetentionGround) : detentionAllowed [g] = true := rfl

/-- Art. 29(4): the decision is reasoned and communicated in an understandable language. -/
def decisionLawful (written reasoned remedies understandable : Bool) : Bool :=
  written && reasoned && remedies && understandable

/-- Art. 29(4): a decision in an unintelligible language is not lawful. -/
theorem decision_needs_language (w r rem : Bool) :
    decisionLawful w r rem false = false := by
  simp [decisionLawful]

/-- Art. 29(5): the detention of a vulnerable person takes that vulnerability into account. -/
def vulnerabilityConsidered (vulnerable considered : Bool) : Bool :=
  !vulnerable || considered

/-- Art. 29(5): a vulnerable person's situation is considered. -/
theorem vulnerable_needs_consideration : vulnerabilityConsidered true false = false := by
  simp [vulnerabilityConsidered]

/-! ## Detention period (Art. 30) -/

/-- Art. 30(3): the ordinary maximum, 12 months. -/
def maxDetentionMonths : Nat := 12

/-- Art. 30(3): the extended maximum, 24 months. -/
def maxExtendedMonths : Nat := 24

/-- Art. 30(4): the additional periods, 6 months in total. -/
def maxAdditionalMonths : Nat := 6

/-- Art. 30(3): the extended maximum is longer than the ordinary one. -/
theorem extended_longer : maxDetentionMonths < maxExtendedMonths := by decide

/-- Art. 30(4): the absolute maximum after the additional periods is 30 months. -/
theorem absolute_max : maxExtendedMonths + maxAdditionalMonths = 30 := rfl

/-- Art. 30(2): release when the grounds are no longer met. -/
def mustRelease (groundsStillMet : Bool) : Bool :=
  !groundsStillMet

/-- Art. 30(2): without grounds, release. -/
theorem release_without_grounds : mustRelease false = true := rfl

/-- Art. 30(2): with the grounds, detention may continue. -/
theorem keep_with_grounds : mustRelease true = false := rfl

/-- Art. 30(4): additional detention needs a risk of absconding and a changed circumstance. -/
def additionalDetention (riskOfAbsconding changedCircumstance : Bool) : Bool :=
  riskOfAbsconding && changedCircumstance

/-- Art. 30(4): without a risk of absconding, no additional detention. -/
theorem no_additional_without_risk (c : Bool) : additionalDetention false c = false := by
  cases c <;> rfl

/-- Art. 30(4): the changed circumstances are new identity information, a travel document, or
    improved third-country cooperation. -/
inductive ChangedCircumstance where
  | newIdentityInformation
  | travelDocument
  | improvedCooperation
  deriving DecidableEq, Repr

/-- Art. 30(4)(a) to (c): the three circumstances. -/
def changedCircumstances : List ChangedCircumstance :=
  [.newIdentityInformation, .travelDocument, .improvedCooperation]

/-- Art. 30(4): three circumstances. -/
theorem changedCircumstances_length : changedCircumstances.length = 3 := rfl

/-! ## Entry into force and application (Art. 50) -/

/-- OJ publication on 15 October 2026. -/
def published : Date := ⟨2026, 10, 15⟩

/-- Art. 50(1): entry into force on the day following publication. -/
def entryIntoForce : Date := published.addDays 1

/-- Art. 50(1): 16 October 2026. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2026, 10, 16⟩ := by decide

/-- Art. 50(2): the first provisions apply from 16 October 2026. -/
def firstApplicationDate : Date := ⟨2026, 10, 16⟩

/-- Art. 50(3): the remaining provisions apply from 17 October 2027. -/
def fullApplicationDate : Date := ⟨2027, 10, 17⟩

/-- Art. 50(1) and (2): the first provisions apply from entry into force. -/
theorem first_from_entry : entryIntoForce = firstApplicationDate := by decide

/-- Art. 50: the remaining provisions apply one year and a day later. -/
theorem full_after_first : firstApplicationDate < fullApplicationDate := by decide

end EuLaw.Migration.ReturnRegulation
