import EuLawLean.Institutions.OfficialJournal

/-!
# Competition rules in agriculture: Regulation (EC) No 1184/2006

Source: Council Regulation (EC) No 1184/2006 of 17 July 2006 applying certain rules of
competition to the production of, and trade in, agricultural products (codified version),
OJ L 214, 4.8.2006, p. 7, ELI <http://data.europa.eu/eli/reg/2006/1184/oj>, consolidated text
02006R1184-20140101, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the Regulation concerns the applicability of Treaty competition articles (101 to 106,
  108(1) and (3) TFEU) to Annex I products, except those covered by the single CMO Regulation
  and the fisheries CMO Regulation.
* Art. 1a: the competition articles apply to agreements, decisions and practices, subject to
  Art. 2.
* Art. 2(1): the cartel prohibition does not apply to agreements integral to a national market
  organisation or necessary for the objectives of the common agricultural policy, in particular
  agreements of farmers or their associations of one Member State on production, sale or joint
  facilities, without obligation to charge identical prices, unless the Commission finds that
  competition is excluded or the objectives jeopardised.
* Art. 2(2): the Commission has sole power, subject to Court review, to determine by published
  decision which agreements fulfil those conditions, on its own initiative or at the request of
  a Member State authority or an interested undertaking.
* Art. 2(3): the publication states the names and main content, with regard for business
  secrets.
* Art. 3: the State aid articles apply to aid for those products.
* Art. 4: Regulation No 26 is repealed, references read with the correlation table.
* Art. 5: entry into force on the 20th day following publication.

Assumptions:
* The product lists are not modelled; Annex I to the TFEU is a data set.
* Findings of the Commission are Boolean inputs.
-/

namespace EuLaw.Competition.AgricultureCompetition

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Scope (Arts. 1 and 1a) -/

/-- Art. 1: a product is covered unless a specific CMO Regulation applies. -/
def covered (specificRegime : Bool) : Bool := !specificRegime

/-- Art. 1: a product under a specific regime is outside this Regulation. -/
theorem outside_specific_regime : covered true = false := rfl

/-- Art. 1: an Annex I product without a specific regime is covered. -/
theorem covered_without_regime : covered false = true := rfl

/-- Art. 1a: the competition rules apply to the agreements, subject to the exemptions. -/
def competitionApplies (exempted : Bool) : Bool := !exempted

/-- Art. 1a: an exempted agreement is outside the cartel prohibition. -/
theorem exempted_not_applies : competitionApplies true = false := rfl

/-! ## Exemptions (Art. 2(1)) -/

/-- Art. 2(1): an agreement is exempted if integral to a national market organisation or
    necessary for the CAP objectives. -/
def conditionsMet (integralToMarketOrganisation necessaryForObjectives : Bool) : Bool :=
  integralToMarketOrganisation || necessaryForObjectives

/-- Art. 2(1): necessity for the CAP objectives suffices. -/
theorem necessary_suffices : conditionsMet false true = true := rfl

/-- Art. 2(1): neither condition gives no exemption. -/
theorem nothing_met : conditionsMet false false = false := rfl

/-- Art. 2(1): an exemption does not apply to agreements with an obligation to charge identical
    prices. -/
def noPriceObligation (identicalPricesObliged : Bool) : Bool := !identicalPricesObliged

/-- Art. 2(1): the farmers' exemption requires no identical-price obligation. -/
theorem identical_prices_excluded : noPriceObligation true = false := rfl

/-- Art. 2(1): the exemption holds unless the Commission finds competition excluded or the
    objectives jeopardised. -/
def exemptionHolds (conditions noIdenticalPrices commissionFinding : Bool) : Bool :=
  conditions && noIdenticalPrices && !commissionFinding

/-- Art. 2(1): after a Commission finding the exemption no longer holds. -/
theorem no_exemption_after_finding : exemptionHolds true true true = false := rfl

/-- Art. 2(1): without a finding and with the conditions the exemption holds. -/
theorem exemption_without_finding : exemptionHolds true true false = true := rfl

/-! ## Commission power and publication (Art. 2(2) and (3)) -/

/-- Art. 2(2): only the Commission determines which agreements fulfil the conditions, subject
    to Court review. -/
def mayDetermine (authority : String) : Bool := authority == "Commission"

/-- Art. 2(2): the Commission may. -/
theorem commission_may : mayDetermine "Commission" = true := rfl

/-- Art. 2(2): a Member State authority may not. -/
theorem member_state_may_not : mayDetermine "Member State" = false := rfl

/-- Art. 2(3): the decision is published with the names and main content, protecting business
    secrets. -/
def publish (protectsSecrets : Bool) : Bool := protectsSecrets

/-- Art. 2(3): without protection of secrets the publication is not compliant. -/
theorem no_publication_without_secret_protection : publish false = false := rfl

/-! ## State aid and repeal (Arts. 3 and 4) -/

/-- Art. 3: the State aid rules apply to aid for the products. -/
def stateAidApplies (_aid : String) : Bool := true

/-- Art. 3: the aid rules apply whatever the aid. -/
theorem aid_always (a : String) : stateAidApplies a = true := rfl

/-- Art. 4: Regulation No 26 is repealed. -/
def repealedRegulation : String := "26"

/-- Art. 4: Regulation No 26 is the repealed one. -/
theorem repealed : repealedRegulation = "26" := rfl

/-- Art. 4: references to the repealed Regulation are read with the correlation table. -/
def correlationTable : Bool := true

/-! ## Entry into force (Art. 5) -/

/-- Art. 5: entry into force on the 20th day following publication, under the Official Journal
    model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 5: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

end EuLaw.Competition.AgricultureCompetition
