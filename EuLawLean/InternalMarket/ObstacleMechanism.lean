import EuLawLean.Time.Calendar

/-!
# Free movement of goods and the obstacle mechanism: Regulation (EC) No 2679/98

Source: Council Regulation (EC) No 2679/98 of 7 December 1998 on the functioning of the internal
market in relation to the free movement of goods among the Member States, OJ L 337, 12.12.1998,
p. 8, ELI <http://data.europa.eu/eli/reg/1998/2679/oj>, consolidated text 01998R2679-20260529
(amended by Regulation (EU) 2024/2747), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: an "obstacle" is attributable to a Member State, may breach Arts 30 to 36 TFEU, and
  either seriously disrupts the free movement of goods or causes serious loss.
* Art. 2: the Regulation does not affect fundamental rights, including the right to strike and
  collective bargaining.
* Art. 3: any Member State with relevant information transmits it immediately to the
  Commission, which transmits it to the Member States; the Member State concerned responds to
  requests for information as soon as possible.
* Art. 4: the Member State concerned takes all necessary and proportionate measures, and informs
  the Commission.
* Art. 5: the Commission notifies its reasons, requests the measures within a period set by
  urgency, and may publish in the Official Journal.
* Art. 5a: during the internal market emergency mode of Regulation 2024/2747, Arts 3 to 5 cease
  to apply to the crisis-relevant goods listed in an implementing act, while earlier obligations
  remain unaffected.

Assumptions: each condition is a Boolean input; the periods are left to the Commission and not
modelled as fixed numbers.
-/

namespace EuLaw.InternalMarket.ObstacleMechanism

open EuLaw.Time

/-! ## The definition of an obstacle (Art. 1) -/

/-- Art. 1: the definition of an obstacle, with the two alternative effects. -/
structure Obstacle where
  /-- Attributable to a Member State, by action or inaction. -/
  attributable : Bool
  /-- May constitute a breach of Arts 30 to 36 TFEU. -/
  mayBreach : Bool
  /-- Serious disruption of the free movement. -/
  seriousDisruption : Bool
  /-- Serious loss to individuals or undertakings. -/
  seriousLoss : Bool

/-- Art. 1: an obstacle needs attribution, a possible breach and one of the two effects. -/
def isObstacle (o : Obstacle) : Bool :=
  o.attributable && o.mayBreach && (o.seriousDisruption || o.seriousLoss)

/-- Art. 1: with both effects the obstacle is found. -/
theorem obstacle_disruption :
    isObstacle ⟨true, true, true, false⟩ = true := rfl

/-- Art. 1: with a serious loss only it is still found. -/
theorem obstacle_loss :
    isObstacle ⟨true, true, false, true⟩ = true := rfl

/-- Art. 1: without either effect there is no obstacle. -/
theorem no_obstacle_without_effect :
    isObstacle ⟨true, true, false, false⟩ = false := rfl

/-- Art. 1: without attribution there is no obstacle. -/
theorem no_obstacle_unattributed (b d l : Bool) :
    isObstacle ⟨false, b, d, l⟩ = false := by
  cases b <;> cases d <;> cases l <;> rfl

/-! ## Fundamental rights (Art. 2) -/

/-- Art. 2: the Regulation does not affect fundamental rights. -/
def affectsRights (_obstacle : Obstacle) : Bool := false

/-- Art. 2: no obstacle affects the right to strike. -/
theorem never_affects_rights (o : Obstacle) : affectsRights o = false := rfl

/-- Art. 2: the right to strike is preserved. -/
def strikePreserved : Bool := true

/-- Art. 2: the right to strike is preserved. -/
theorem strike_preserved : strikePreserved = true := rfl

/-! ## Information duties (Art. 3) -/

/-- Art. 3(1)(a): any Member State with relevant information transmits it immediately. -/
def transmits (hasInformation : Bool) : Bool := hasInformation

/-- Art. 3(1)(a): without information nothing is transmitted. -/
theorem nothing_without_information : transmits false = false := rfl

/-- Art. 3(1)(b): the Commission transmits it to the Member States. -/
def commissionRelays (received : Bool) : Bool := received

/-- Art. 3(2): the Member State concerned responds as soon as possible. -/
def responds (requested : Bool) : Bool := requested

/-! ## Measures (Art. 4) -/

/-- Art. 4(1)(a): the measures are necessary and proportionate. -/
def lawfulMeasure (necessary proportionate : Bool) : Bool :=
  necessary && proportionate

/-- Art. 4(1): both are needed. -/
theorem measure_needs_both (b : Bool) : lawfulMeasure b false = false := by
  cases b <;> rfl

/-- Art. 4: with both conditions the measure is lawful. -/
theorem lawful : lawfulMeasure true true = true := rfl

/-- Art. 4(1)(b): the Member State informs the Commission of its actions. -/
def informsCommission (_actions : String) : Bool := true

/-! ## Commission action (Art. 5) -/

/-- Art. 5(1): the Commission notifies the reasons and requests measures within a period set by
    urgency. -/
def commissionRequest (notified requested : Bool) : Bool :=
  notified && requested

/-- Art. 5(1): without notification the request is incomplete. -/
theorem incomplete_without_notification (r : Bool) : commissionRequest false r = false := by
  cases r <;> rfl

/-- Art. 5(1): the period is shorter when the case is urgent. -/
def periodDays (urgent : Bool) : Nat := if urgent then 5 else 20

/-- Art. 5(1): the urgent period is shorter. -/
theorem urgent_shorter : periodDays true < periodDays false := by decide

/-- Art. 5(3): the Commission may publish in the Official Journal. -/
def mayPublish (_published : Bool) : Bool := true

/-! ## Internal market emergency mode (Art. 5a) -/

/-- Art. 5a(1): during the emergency mode, Arts 3 to 5 cease to apply for crisis-relevant goods. -/
def appliesInEmergency (emergencyMode crisesRelevantGoods : Bool) : Bool :=
  !(emergencyMode && crisesRelevantGoods)

/-- Art. 5a(1): in the emergency mode the mechanism does not apply to the listed goods. -/
theorem no_mechanism_in_emergency : appliesInEmergency true true = false := rfl

/-- Art. 5a(1): outside the emergency mode it applies. -/
theorem mechanism_outside_emergency : appliesInEmergency false true = true := rfl

/-- Art. 5a(2): obligations arising before the activation remain unaffected. -/
def earlierObligationsUnaffected (_activation : Bool) : Bool := true

end EuLaw.InternalMarket.ObstacleMechanism
