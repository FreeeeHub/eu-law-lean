import EuLawLean.Social.SocialSecurity
import EuLawLean.Social.ELA
import EuLawLean.Social.CoordinationPrinciples
import EuLawLean.Institutions.Population2026
import EuLawLean.Institutions.Comitology
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Time.Reg1182_71

/-!
# Administrative Commission, Advisory Committee and final provisions of Regulation (EC) No 883/2004

Title IV (Arts. 71 to 75a) and the final provisions Arts. 88 to 91 of Regulation (EC)
No 883/2004 on the coordination of social security systems,
<https://eur-lex.europa.eu/eli/reg/2004/883/oj>.

Sources, retrieved from CELLAR on 12 December 2026:
* the consolidated text `02004R0883-20261101`, and the previous consolidated text
  `02004R0883-20190731` for the versions of Arts. 88 and 91 that applied before
  1 November 2026;
* Regulation (EU) 2026/2359 of 7 October 2026 (OJ L, 2026/2359, 27.10.2026), Art. 1, points (32)
  to (39): it inserts Art. 72(ea), Art. 75a and Arts. 88a to 88c and replaces Arts. 88 and 91.
  It entered into force on 1 November 2026 (its Art. 3: first day of the month following
  publication);
* Regulation (EU) 2019/1149 establishing a European Labour Authority (OJ L 186, 11.7.2019), whose
  Art. 45 inserted Art. 74a, in force from 31 July 2019 (its Art. 49: twentieth day following
  publication);
* judgment of the Court of 14 May 1981, Romano, Case 98/80 (CELEX 61980CJ0098), operative part,
  point 1.

Arts. 71(1) and (3), 72(a) to (g), 73, 74, 75, 89 and 90 are unchanged since 2004, apart from
"the European Commission" in place of "the Commission of the European Communities" (Regulation
(EU) No 465/2012, marker M3, in force from 28 June 2012). Regulation (EU) No 465/2012 also
replaced Art. 71(2): in 2004 only the rules (mutual agreement) and the decisions on questions of
interpretation ("the voting rules established by the Treaty") had a voting rule; since then the
Administrative Commission acts by a qualified majority as defined by the Treaties, except for
its rules. The earlier wording is not modelled. There is no
Art. 76a in the consolidated text. Regulation (EU) 2026/2359 says that Art. 75a is inserted in
Title V; the consolidated text shows it at the end of Title IV. Nothing turns on the place.

## What is modelled

1. Art. 71: the members of the Administrative Commission (a government representative of each
   Member State) are the only ones who vote; expert advisers and the representative of the
   European Commission (advisory capacity, secretariat under Art. 71(3)) do not. Its decisions
   are taken by a qualified majority as defined by the Treaties, its rules by mutual agreement
   (Art. 71(2)); decisions on questions of interpretation under Art. 72(a) are given publicity.
   The qualified majority reuses `EuLaw.Institutions.Qmv` (Art. 16(4) TEU) and
   `EuLaw.Institutions.ReinforcedQmv` (Art. 238(2) TFEU).
2. Art. 72: the tasks, with point (ea) only from 1 November 2026; Art. 73(1): a decision under
   Art. 72(d) needs the prior reports and reasoned opinion of the Technical Commission;
   Arts. 72(g) and 74(1)(d): decisions on accounts rest on the report of the Audit Board;
   Art. 74(1)(e): suggestions of the Audit Board are tied to points (a) to (c); which body sets
   the composition of the Technical Commission and the Audit Board (Arts. 73(1), 74(1)).
3. Art. 74a: the European Labour Authority supports the application of the Regulation; the
   Administrative Commission concludes a cooperation agreement with it and may ask it to refer a
   social security issue under mediation, which needs the agreement of the Member States party to
   the dispute (Art. 13(11) of Regulation (EU) 2019/1149, reusing
   `EuLaw.Social.ELA.referredToAdministrativeCommission`).
4. Art. 75: the Advisory Committee (three full members and three alternates per Member State,
   one per category, appointed by the Council, chaired by the European Commission) and who may
   seize it.
5. Art. 75a and the legal value of decisions of the Administrative Commission: from
   1 November 2026 the competent authorities must ensure that their institutions are informed of
   and apply those decisions (para. 1) and promote cooperation with bodies such as labour
   inspectorates (para. 2); national courts are not bound by them (Romano).
6. Arts. 88 to 88c: before 1 November 2026 the Annexes are "revised periodically"; from that date
   the Commission amends them by delegated acts following a request from the Administrative
   Commission. The delegation runs for an indeterminate period from 1 November 2026 (Art. 88a(2)),
   may be revoked (Art. 88a(3)), requires consultation of experts and simultaneous notification
   (Art. 88a(4) and (5)), and a delegated act enters into force only without objection within two
   months of notification, extended by two months at the initiative of the Parliament or the
   Council (Art. 88a(6)). Implementing acts on attestations of the applicable legislation
   (Art. 88b) follow the examination procedure (Art. 88c(2), Art. 5 of Regulation (EU)
   No 182/2011, reusing `EuLaw.Institutions.Comitology`).
7. Art. 89 (the Implementing Regulation, Regulation (EC) No 987/2009) and Art. 90 (repeal of
   Regulation (EEC) No 1408/71 from 1 May 2010 and the purposes for which it remains in force;
   references in Directive 98/49/EC).
8. Art. 91 as replaced by Regulation (EU) 2026/2359: entry into force on 20 May 2004, application
   from 1 May 2010 (the same date as under the previous wording, the entry into force of
   Regulation (EC) No 987/2009), the full table of the third paragraph, point by point, and the
   Luxembourg derogation of the fourth and fifth paragraphs.

## Assumptions a reviewer should look at

* Art. 71(2), "qualified majority as defined by the Treaties": read as Art. 16(4) TEU (55 % of
  the members, at least fifteen, 65 % of the population, blocking minority of four). The other
  reading, Art. 238(2) TFEU (72 % of the members, since the Administrative Commission does not act
  on a proposal from the Commission), is also modelled and `readings_differ` shows a vote that
  passes under the first and fails under the second. The population figures are those the Council
  uses (Annex III to its Rules of Procedure), passed as a parameter.
* Art. 71(2), "mutual agreement among its members": read as every member voting in favour; an
  abstention or an absence prevents it. This is stricter than unanimity under Art. 238(4) TFEU
  (`mutualAgreement_stricter`).
* Art. 72(g): the report of the Audit Board is required for every decision under point (g), read
  with Art. 74(1)(d) ("the data and reports necessary for decisions ... pursuant to
  Article 72(g)").
* Art. 72(ea): an opinion needs a request of the Commission; a proposal for the revision of the
  implementing acts does not.
* Art. 75(2): the list of those at whose request the Advisory Committee acts (the Commission, the
  Administrative Commission, the Committee itself) is read as exhaustive.
* Legal value of decisions: Romano holds that a decision of the Administrative Commission does
  not bind national courts and is "not of such a nature as to require" institutions to adopt
  particular interpretations. Art. 75a(1) now obliges competent authorities to ensure that their
  institutions apply those decisions "in accordance with their national law and practice". The
  model records both and does not decide whether Art. 75a(1) changes the position for
  institutions; courts are not bound in either case.
* Art. 88a(3): validity of a delegated act is assessed on the day of its adoption. The text only
  guarantees acts "already in force"; an act adopted before the revocation takes effect but
  still in its objection period is treated as unaffected too.
* Art. 88a(6): the objection period is computed with Regulation (EEC, Euratom) No 1182/71 from the
  day of notification; with the extension it is read as four months from notification. Public
  holidays are a parameter.
* Art. 88b: the subject matter is not one of those of Art. 5(4)(a) of Regulation (EU)
  No 182/2011 and Regulation 883/2004 contains no clause under Art. 5(4)(b), so a draft on which
  the committee delivers no opinion may be adopted unless a simple majority opposes it.
* Art. 91, third paragraph: provisions amended by Regulation (EU) 2026/2359 but listed in neither
  point apply in their new version from its entry into force, 1 November 2026. Comparing Art. 1
  of Regulation (EU) 2026/2359 and its Annex I with both points, the only such provision, apart
  from Art. 91 itself and the recitals, is the title of Chapter 1 of Title III (long-term care);
  every amended Annex is listed. Art. 1, point (15), of Regulation (EU) 2026/2359 says that
  Art. 13(5) is replaced, but the text it inserts also contains a new paragraph 4a, which
  point (2)(f) lists with paragraph 5.
* Art. 91, fourth paragraph, "until 2 November 2031": read as inclusive, as in
  `EuLaw.Social.SocialSecurity.art65Version`.

## Not modelled

The rules of the Administrative Commission, of the Technical Commission, of the Audit Board and
of the Advisory Committee (their internal procedures are not in the Regulation); the content of
the decisions and recommendations of the Administrative Commission; the participation of
Iceland, Liechtenstein, Norway and Switzerland, which are not "Member States" in the text and
whose adaptations under the EEA Agreement and the Agreement with Switzerland are not in the
consolidated text (`seat` returns `none` for them for that reason only); the content of the
implementing acts under Art. 88b; Art. 87b (transitional provisions, in
`EuLaw.Social.CoordinationPrinciples`), which decides which date counts for a person (the date of
the claim, of the start of a posting, of the birth of a child): `newVersionApplies` takes that
date as given; whether Regulation (EC) No 859/2003, Regulation (EEC) No 1661/85 or the agreements of
Art. 90(1)(c) have been repealed or modified (inputs).
-/

namespace EuLaw.Social.AdministrativeCommission

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions (Vote Ballot Qmv ReinforcedQmv Unanimity yesCount yesPop members
  totalPop ballotOf allStates)
open EuLaw.Social.SocialSecurity (reformDate versionOn)

/-! ## Dates -/

/-- Publication of Regulation (EC) No 883/2004: OJ L 166, 30.4.2004. -/
def publication : Date := ⟨2004, 4, 30⟩

/-- Art. 91, first paragraph: entry into force on the twentieth day after publication. -/
def entryIntoForce : Date :=
  Institutions.OfficialJournal.entryIntoForce publication (some .twentiethDay)

/-- Art. 91, first paragraph: 20 May 2004. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2004, 5, 20⟩ := by decide

/-- Art. 97 of Regulation (EC) No 987/2009: entry into force on 1 May 2010. -/
def implementingRegulationInForce : Date := ⟨2010, 5, 1⟩

/-- Art. 91, second paragraph, as replaced by Regulation (EU) 2026/2359: application from
    1 May 2010. -/
def applicationDate : Date := ⟨2010, 5, 1⟩

/-- Art. 91, second paragraph, before 1 November 2026: application "from the date of entry into
    force of the Implementing Regulation". -/
def applicationDateOld : Date := implementingRegulationInForce

/-- Art. 91, second paragraph: the new wording keeps the date of application of the old one. -/
theorem applicationDate_unchanged : applicationDateOld = applicationDate := rfl

/-- Publication of Regulation (EU) 2026/2359. -/
def amendingPublication : Date := ⟨2026, 10, 27⟩

/-- Art. 3 of Regulation (EU) 2026/2359: entry into force on the first day of the month following
    publication. -/
def amendingInForce : Date :=
  Institutions.OfficialJournal.firstDayOfNthMonthFollowing amendingPublication 1

/-- Art. 91, third paragraph, point (1): "1 November 2026". -/
def nov2026 : Date := ⟨2026, 11, 1⟩

/-- Point (1) of Art. 91, third paragraph, applies from the entry into force of Regulation (EU)
    2026/2359. -/
theorem amendingInForce_eq : amendingInForce = nov2026 := by decide

/-- Art. 49 of Regulation (EU) 2019/1149 (OJ L 186, 11.7.2019): Art. 74a applies from the
    twentieth day following publication. -/
def art74aFrom : Date :=
  Institutions.OfficialJournal.entryIntoForce ⟨2019, 7, 11⟩ (some .twentiethDay)

/-- Art. 74a: 31 July 2019, the date of the consolidated version `02004R0883-20190731`. -/
theorem art74aFrom_eq : art74aFrom = ⟨2019, 7, 31⟩ := by decide

/-! ## Art. 91, third to fifth paragraphs: dates of application -/

/-- The provisions listed in Art. 91, third paragraph, and the other provisions amended by
    Regulation (EU) 2026/2359. -/
inductive Provision where
  | art11_5 | art50_2 | art72ea | art75a | art86 | art87a_2 | art87b | art88 | art88a | art88b
  | art88c
  | annexI | annexII | annexIII | annexIV | annexVI | annexVIII | annexIX | annexX | annexXI
  | art1_i_1_ii | art1_va_i | art1_va_ia | art1_vb | art3_1_a | art9_1 | art11_2 | art12
  | art13_4a | art13_5 | art19_1 | art20_1 | art30 | art32_3 | art33a | art34 | art60a | art61
  | art62 | art63 | art64_1_c | art64_3 | art64a | art65 | art65a | art68_2 | art68_2a | art68b
  | annexXII | annexXIII
  /-- Title of Chapter 1 of Title III (Art. 1, point (16), of Regulation (EU) 2026/2359), listed
      in neither point. -/
  | titleIIIChapter1
  deriving DecidableEq, Repr

open Provision in
/-- Art. 91, third paragraph: the point and letter listing the provision (`none`: not listed). -/
def point : Provision → Option (Nat × Char)
  | art11_5 => some (1, 'a') | art50_2 => some (1, 'b') | art72ea => some (1, 'c')
  | art75a | art86 => some (1, 'd') | art87a_2 => some (1, 'e')
  | art87b | art88 | art88a | art88b | art88c => some (1, 'f')
  | annexI | annexII | annexIII | annexIV | annexVI | annexVIII | annexIX | annexX | annexXI =>
    some (1, 'g')
  | art1_i_1_ii | art1_va_i | art1_va_ia | art1_vb => some (2, 'a')
  | art3_1_a => some (2, 'b') | art9_1 => some (2, 'c') | art11_2 => some (2, 'd')
  | art12 => some (2, 'e') | art13_4a | art13_5 => some (2, 'f') | art19_1 => some (2, 'g')
  | art20_1 => some (2, 'h') | art30 => some (2, 'i') | art32_3 => some (2, 'j')
  | art33a | art34 | art60a | art61 | art62 | art63 => some (2, 'k')
  | art64_1_c | art64_3 => some (2, 'l') | art64a | art65 | art65a => some (2, 'm')
  | art68_2 | art68_2a => some (2, 'n') | art68b => some (2, 'o')
  | annexXII | annexXIII => some (2, 'p')
  | titleIIIChapter1 => none

open Provision in
/-- Every provision, in the order of Art. 91. -/
def allProvisions : List Provision :=
  [art11_5, art50_2, art72ea, art75a, art86, art87a_2, art87b, art88, art88a, art88b, art88c,
   annexI, annexII, annexIII, annexIV, annexVI, annexVIII, annexIX, annexX, annexXI,
   art1_i_1_ii, art1_va_i, art1_va_ia, art1_vb, art3_1_a, art9_1, art11_2, art12, art13_4a,
   art13_5, art19_1, art20_1, art30, art32_3, art33a, art34, art60a, art61, art62, art63,
   art64_1_c, art64_3, art64a, art65, art65a, art68_2, art68_2a, art68b, annexXII, annexXIII,
   titleIIIChapter1]

/-- Art. 91, third paragraph: the date from which the version in force from 1 November 2026
    applies. Point (1): 1 November 2026; point (2): 2 November 2028
    (`EuLaw.Social.SocialSecurity.reformDate`). Provisions in neither point (assumption): the entry
    into force of Regulation (EU) 2026/2359, 1 November 2026. For the deleted Arts. 65a, 86 and
    87a(2) the new version is the deletion. -/
def newVersionFrom (p : Provision) : Date :=
  match point p with
  | some (2, _) => reformDate
  | _ => nov2026

/-- Art. 91, fourth paragraph: the provisions kept in their old version for persons for whom
    Luxembourg was the competent Member State during their last activity. -/
def luxembourgProvision : Provision → Bool
  | .art65 | .art65a | .art86 => true
  | _ => false

/-- Art. 91, fourth and fifth paragraphs: the last day of the old version for those persons,
    2 November 2031, or 2 November 2033 if Luxembourg notified a prolongation (inclusive reading of
    "until"). -/
def luxembourgEnd (prolonged : Bool) : Date :=
  if prolonged then ⟨2033, 11, 2⟩ else ⟨2031, 11, 2⟩

/-- A person to whom the dates apply: whether Luxembourg was the competent Member State during the
    last activity as an employed or self-employed person, and whether Luxembourg notified the
    prolongation of Art. 91, fifth paragraph. -/
structure Person where
  lastCompetentLuxembourg : Bool := false
  luxembourgProlonged : Bool := false
  deriving DecidableEq, Repr

/-- Art. 91, third to fifth paragraphs: whether the version in force from 1 November 2026 of the
    provision applies on the day. -/
def newVersionApplies (p : Provision) (day : Date) (x : Person := {}) : Bool :=
  if x.lastCompetentLuxembourg && luxembourgProvision p &&
      decide (day ≤ luxembourgEnd x.luxembourgProlonged)
  then false
  else decide (newVersionFrom p ≤ day)

/-- Art. 91, third paragraph: the new versions apply from one of two dates only. In particular no
    provision of Regulation 883/2004 applies from 1 January 2027: that date is Art. 97, second
    paragraph, point (3), of Regulation (EC) No 987/2009 and concerns Art. 64 of that
    Regulation. -/
theorem newVersionFrom_two_dates (p : Provision) :
    newVersionFrom p = nov2026 ∨ newVersionFrom p = ⟨2028, 11, 2⟩ := by
  cases p <;> decide

/-- Art. 91, third paragraph, point (2)(l): the six-month period of Art. 64(1)(c) applies from
    2 November 2028. -/
theorem art64_1_c_from : newVersionFrom .art64_1_c = ⟨2028, 11, 2⟩ := rfl

/-- Art. 91, third paragraph, point (2): for the provisions listed there, and a person outside the
    Luxembourg derogation, the dates agree with `EuLaw.Social.SocialSecurity.versionOn`. -/
theorem pointTwo_agrees_versionOn (p : Provision) (c : Char) (h : point p = some (2, c))
    (day : Date) :
    newVersionApplies p day = true ↔ versionOn day = .reformed := by
  have hp : newVersionFrom p = reformDate := by simp [newVersionFrom, h]
  simp only [newVersionApplies, hp, versionOn]
  by_cases hd : reformDate ≤ day <;> simp [hd]

/-- Art. 91, fourth paragraph: on 2 November 2031 a person whose last competent Member State was
    Luxembourg is still under the old Art. 65, three years after everyone else moved to the new
    one; from 3 November 2031 (without prolongation) the new version applies. -/
theorem luxembourg_art65 :
    newVersionApplies .art65 ⟨2028, 11, 2⟩ = true ∧
    newVersionApplies .art65 ⟨2031, 11, 2⟩ { lastCompetentLuxembourg := true } = false ∧
    newVersionApplies .art65 ⟨2031, 11, 3⟩ { lastCompetentLuxembourg := true } = true ∧
    newVersionApplies .art65 ⟨2033, 11, 2⟩
      { lastCompetentLuxembourg := true, luxembourgProlonged := true } = false := by
  decide

/-- Art. 91, fourth paragraph: the Luxembourg derogation concerns Arts. 65, 65a and 86 only. -/
theorem luxembourg_only_three (p : Provision) (h : luxembourgProvision p = false) (day : Date)
    (x : Person) : newVersionApplies p day x = newVersionApplies p day := by
  simp [newVersionApplies, h]

/-- Art. 91, second and fourth paragraphs, agree with `EuLaw.Social.CoordinationPrinciples`, which
    models the transitional provisions of Art. 87b. -/
theorem agrees_coordinationPrinciples (prolonged : Bool) :
    applicationDate = CoordinationPrinciples.generalApplication ∧
      luxembourgEnd prolonged = CoordinationPrinciples.luxembourgLastDay prolonged :=
  ⟨rfl, rfl⟩

/-- Art. 91, third and fourth paragraphs, with Art. 87b(6): for an unemployment benefit claimed
    on `claim` by a person whose last competent Member State was Luxembourg, the new Art. 65
    applies exactly when `CoordinationPrinciples.unemploymentVersion` selects the new version. -/
theorem art65_agrees_unemploymentVersion (prolonged : Bool) (claim : Date) :
    newVersionApplies .art65 claim
        { lastCompetentLuxembourg := true, luxembourgProlonged := prolonged } = true ↔
      CoordinationPrinciples.unemploymentVersion claim .LU prolonged true = .reformed := by
  have hl : luxembourgEnd prolonged = CoordinationPrinciples.luxembourgLastDay prolonged := rfl
  simp only [newVersionApplies, CoordinationPrinciples.unemploymentVersion, luxembourgProvision,
    hl, newVersionFrom, point, versionOn]
  by_cases h1 : claim ≤ CoordinationPrinciples.luxembourgLastDay prolonged <;>
    by_cases h2 : reformDate ≤ claim <;> simp [h1, h2]

/-- Art. 91, third paragraph, point (1)(d), and Art. 1, point (34), of Regulation (EU) 2026/2359:
    the deletion of Art. 86 applies from 1 November 2026, but not, until 2 November 2031, to a
    person whose last competent Member State was Luxembourg. -/
theorem art86_deletion :
    newVersionApplies .art86 nov2026 = true ∧
    newVersionApplies .art86 ⟨2026, 10, 31⟩ = false ∧
    newVersionApplies .art86 nov2026 { lastCompetentLuxembourg := true } = false := by
  decide

/-! ## Art. 71: composition and voting -/

/-- Art. 71(1): the persons who attend meetings of the Administrative Commission. -/
inductive Attendee where
  /-- A government representative of a Member State: a member. -/
  | government (s : Institutions.MemberState)
  /-- An expert adviser assisting a government representative. -/
  | expertAdviser (s : Institutions.MemberState)
  /-- The representative of the European Commission, in an advisory capacity. -/
  | commission
  deriving DecidableEq, Repr

/-- Art. 71(1) and (2): only the members, the government representatives, take part in votes. -/
def Attendee.votes : Attendee → Bool
  | .government _ => true
  | _ => false

/-- Art. 71(1): the members, one per Member State. -/
def membersList : List Attendee := allStates.map .government

/-- Art. 71(1): 27 members, each with a vote. -/
theorem membersList_votes : membersList.length = 27 ∧ membersList.all Attendee.votes = true := by
  decide

/-- Art. 71(1): the seat of a State of the social security coordination model. Iceland,
    Liechtenstein, Norway and Switzerland are not "Member States" in the text; their participation
    under the EEA Agreement and the Agreement with Switzerland is not modelled. -/
def seat : SocialSecurity.MemberState → Option Institutions.MemberState
  | .AT => some .austria | .BE => some .belgium | .BG => some .bulgaria | .HR => some .croatia
  | .CY => some .cyprus | .CZ => some .czechia | .DK => some .denmark | .EE => some .estonia
  | .FI => some .finland | .FR => some .france | .DE => some .germany | .EL => some .greece
  | .HU => some .hungary | .IE => some .ireland | .IT => some .italy | .LV => some .latvia
  | .LT => some .lithuania | .LU => some .luxembourg | .MT => some .malta
  | .NL => some .netherlands | .PL => some .poland | .PT => some .portugal
  | .RO => some .romania | .SK => some .slovakia | .SI => some .slovenia | .ES => some .spain
  | .SE => some .sweden
  | .IS | .LI | .NO | .CH => none

/-- Every Member State of the Union has its seat. -/
theorem seat_complete (m : Institutions.MemberState) :
    ∃ s : SocialSecurity.MemberState, seat s = some m := by
  cases m
  all_goals first
    | exact ⟨.AT, rfl⟩ | exact ⟨.BE, rfl⟩ | exact ⟨.BG, rfl⟩ | exact ⟨.HR, rfl⟩
    | exact ⟨.CY, rfl⟩ | exact ⟨.CZ, rfl⟩ | exact ⟨.DK, rfl⟩ | exact ⟨.EE, rfl⟩
    | exact ⟨.FI, rfl⟩ | exact ⟨.FR, rfl⟩ | exact ⟨.DE, rfl⟩ | exact ⟨.EL, rfl⟩
    | exact ⟨.HU, rfl⟩ | exact ⟨.IE, rfl⟩ | exact ⟨.IT, rfl⟩ | exact ⟨.LV, rfl⟩
    | exact ⟨.LT, rfl⟩ | exact ⟨.LU, rfl⟩ | exact ⟨.MT, rfl⟩ | exact ⟨.NL, rfl⟩
    | exact ⟨.PL, rfl⟩ | exact ⟨.PT, rfl⟩ | exact ⟨.RO, rfl⟩ | exact ⟨.SK, rfl⟩
    | exact ⟨.SI, rfl⟩ | exact ⟨.ES, rfl⟩ | exact ⟨.SE, rfl⟩

/-- Art. 71(2): what the Administrative Commission adopts. -/
inductive Act where
  /-- A decision (or any other act than its rules): qualified majority. -/
  | decision
  /-- Its rules: mutual agreement among its members. -/
  | rules
  deriving DecidableEq, Repr

/-- Art. 71(2), "qualified majority as defined by the Treaties": the two readings. -/
inductive QmvReading where
  /-- Art. 16(4) TEU: 55 % of the members, at least fifteen, 65 % of the population (the reading
      of this module). -/
  | art16_4TEU
  /-- Art. 238(2) TFEU: 72 % of the members, 65 % of the population (no proposal of the
      Commission). -/
  | art238_2TFEU
  deriving DecidableEq, Repr

/-- The ballot of the 27 members, with the population figures `pop` and the votes `v`. -/
def ballot (pop : Institutions.MemberState → Nat) (v : Institutions.MemberState → Vote) : Ballot :=
  ballotOf pop allStates v

/-- Art. 71(2), "mutual agreement among its members": every member votes in favour (reading). -/
def mutualAgreement (v : Institutions.MemberState → Vote) : Bool :=
  allStates.all (v · == .inFavour)

/-- Art. 71(2): whether the act is adopted. -/
def adopted (r : QmvReading) (a : Act) (pop : Institutions.MemberState → Nat)
    (v : Institutions.MemberState → Vote) : Bool :=
  match a, r with
  | .rules, _ => mutualAgreement v
  | .decision, .art16_4TEU => decide (Qmv (ballot pop v))
  | .decision, .art238_2TFEU => decide (ReinforcedQmv (ballot pop v))

/-- When every listed member votes in favour, all of them and all their population are in
    favour. -/
theorem yesCount_all (pop : Institutions.MemberState → Nat) (v : Institutions.MemberState → Vote)
    (l : List Institutions.MemberState) (h : l.all (v · == .inFavour) = true) :
    yesCount (ballotOf pop l v) = l.length ∧
      yesPop (ballotOf pop l v) = totalPop (ballotOf pop l v) := by
  induction l with
  | nil => simp [ballotOf, yesCount, yesPop, totalPop]
  | cons s l ih =>
    simp only [List.all_cons, Bool.and_eq_true, beq_iff_eq] at h
    have := ih h.2
    simp [ballotOf, yesCount, yesPop, totalPop, h.1] at this ⊢
    omega

/-- Art. 71(2): rules agreed by mutual agreement would also pass as a decision, under either
    reading of the qualified majority. -/
theorem rules_imply_decision (r : QmvReading) (pop : Institutions.MemberState → Nat)
    (v : Institutions.MemberState → Vote) (h : adopted r .rules pop v = true) :
    adopted r .decision pop v = true := by
  have ⟨hy, hp⟩ := yesCount_all pop v allStates h
  have hm : members (ballotOf pop allStates v) = allStates.length := by simp [members, ballotOf]
  cases r
  · show decide (Qmv (ballotOf pop allStates v)) = true
    apply decide_eq_true
    unfold Qmv EuLaw.Institutions.QmvConditions
    right
    rw [hm, hy]
    omega
  · show decide (ReinforcedQmv (ballotOf pop allStates v)) = true
    apply decide_eq_true
    unfold ReinforcedQmv
    rw [hm, hy, hp]
    omega

/-- Malta abstains, every other member votes in favour. -/
def maltaAbstains (s : Institutions.MemberState) : Vote :=
  if s = .malta then .abstain else .inFavour

/-- Art. 71(2): mutual agreement is stricter than unanimity under Art. 238(4) TFEU: with one
    abstention and every other member in favour, unanimity is reached but not mutual agreement,
    so the rules are not adopted although a decision is. -/
theorem mutualAgreement_stricter (pop : Institutions.MemberState → Nat) :
    Unanimity (ballot pop maltaAbstains) ∧ adopted .art16_4TEU .rules pop maltaAbstains = false ∧
      adopted .art16_4TEU .decision pop maltaAbstains = true := by
  refine ⟨?_, ?_, ?_⟩
  · simp [Unanimity, ballot, ballotOf, allStates, EuLaw.Institutions.againstCount, yesCount,
      maltaAbstains]
  · show mutualAgreement maltaAbstains = false
    decide
  · simp [adopted, Qmv, EuLaw.Institutions.QmvConditions, ballot, ballotOf, allStates, members,
      yesCount, maltaAbstains]

/-- Art. 71(2): the two readings differ. With the 2026 population figures, 19 members in favour
    (all but the eight least populous) are a qualified majority under Art. 16(4) TEU but not under
    Art. 238(2) TFEU (19 of 27 is below 72 %). -/
theorem readings_differ :
    let v := Institutions.againstOnly [.croatia, .lithuania, .slovenia, .latvia, .estonia,
      .cyprus, .luxembourg, .malta]
    adopted .art16_4TEU .decision Institutions.population2026 v = true ∧
      adopted .art238_2TFEU .decision Institutions.population2026 v = false := by
  decide

/-- Art. 72: the tasks of the Administrative Commission. -/
inductive Task where
  /-- (a) administrative questions and questions of interpretation. -/
  | a
  /-- (b) uniform application, exchange of experience and best practices. -/
  | b
  /-- (c) cooperation between Member States and institutions. -/
  | c
  /-- (d) new technologies and the common structural rules for data processing services. -/
  | d
  /-- (e) any other function under the Regulations or agreements. -/
  | e
  /-- (ea) opinions on the implementing acts of Art. 88b of this Regulation and Art. 86a of the
      Implementing Regulation, and proposals for their revision (from 1 November 2026). -/
  | ea
  /-- (f) proposals to the European Commission on the coordination of social security. -/
  | f
  /-- (g) the factors for drawing up accounts and the annual accounts between institutions. -/
  | g
  deriving DecidableEq, Repr

/-- Art. 72, with Art. 91, third paragraph, point (1)(c): the tasks on a given day. -/
def tasksOn (day : Date) : List Task :=
  [.a, .b, .c, .d, .e] ++ (if nov2026 ≤ day then [.ea] else []) ++ [.f, .g]

/-- Art. 72(ea) and Art. 91, third paragraph, point (1)(c): the task exists from
    1 November 2026 only. -/
theorem ea_from (day : Date) : Task.ea ∈ tasksOn day ↔ nov2026 ≤ day := by
  by_cases h : nov2026 ≤ day <;> simp [tasksOn, h]

/-- Art. 72(ea): what the Administrative Commission does there. -/
inductive EaAction where
  /-- An opinion in the early preparation of the implementing acts. -/
  | opinion
  /-- A proposal for the revision of those implementing acts. -/
  | revisionProposal
  deriving DecidableEq, Repr

/-- Art. 72(ea): an opinion only if the Commission requests it (reading: proposals for revision
    need no request); nothing before 1 November 2026. -/
def eaAllowed (day : Date) (x : EaAction) (requestedByCommission : Bool) : Bool :=
  decide (nov2026 ≤ day) && (x == .revisionProposal || requestedByCommission)

/-- A decision of the Administrative Commission. -/
structure Decision where
  /-- The point of Art. 72 under which it is taken. -/
  task : Task
  date : Date
  /-- Art. 72(a): a decision on a question of interpretation. -/
  interpretation : Bool := false
  /-- Art. 73(1): the Technical Commission delivered its reports and reasoned opinion before. -/
  technicalOpinion : Bool := false
  /-- Arts. 72(g) and 74(1)(d): the report of the Audit Board is available. -/
  auditReport : Bool := false
  deriving DecidableEq, Repr

/-- Art. 72, 73(1) and 74(1)(d): the decision is within the tasks on its date and its
    prerequisites are met. -/
def Decision.regular (x : Decision) : Bool :=
  decide (x.task ∈ tasksOn x.date) && (x.task != .d || x.technicalOpinion) &&
    (x.task != .g || x.auditReport)

/-- Art. 71(2), second subparagraph: decisions on questions of interpretation under Art. 72(a)
    are given the necessary publicity. -/
def Decision.publicityRequired (x : Decision) : Bool := x.task == .a && x.interpretation

/-- Art. 73(1): no decision under Art. 72(d) without the prior reports and reasoned opinion of the
    Technical Commission. -/
theorem d_needs_technical_opinion (x : Decision) (h : x.task = .d) (hr : x.regular = true) :
    x.technicalOpinion = true := by
  simp [Decision.regular, h] at hr
  exact hr.2

/-- Arts. 72(g) and 74(1)(d): no decision on accounts without the report of the Audit Board. -/
theorem g_needs_audit_report (x : Decision) (h : x.task = .g) (hr : x.regular = true) :
    x.auditReport = true := by
  simp [Decision.regular, h] at hr
  exact hr.2

/-! ## Arts. 71(3), 73, 74 and 75: the bodies -/

/-- The bodies named in Title IV. -/
inductive Body where
  | administrativeCommission
  | technicalCommission
  | auditBoard
  | advisoryCommittee
  | europeanLabourAuthority
  | europeanCommission
  | council
  deriving DecidableEq, Repr

/-- Arts. 71(1), 73(1) and 74(1): the body to which each body is attached. -/
def attachedTo : Body → Option Body
  | .administrativeCommission => some .europeanCommission
  | .technicalCommission | .auditBoard => some .administrativeCommission
  | _ => none

/-- Arts. 73(1), 74(1) and 75(1): the body that determines the composition (and, for the
    Technical Commission and the Audit Board, the working methods) or appoints the members. The
    Administrative Commission is composed by the Regulation itself (Art. 71(1)). -/
def composedBy : Body → Option Body
  | .technicalCommission | .auditBoard => some .administrativeCommission
  | .advisoryCommittee => some .council
  | _ => none

/-- Arts. 71(3) and 75(1): the European Commission provides the secretariat of the
    Administrative Commission and chairs the Advisory Committee. -/
def chairOrSecretariat : Body → Option Body
  | .administrativeCommission | .advisoryCommittee => some .europeanCommission
  | _ => none

/-- Arts. 73(1) and 74(1): the bodies attached to the Administrative Commission are composed by
    it. -/
theorem attached_composed (b : Body) (h : attachedTo b = some .administrativeCommission) :
    composedBy b = some .administrativeCommission := by
  cases b <;> simp_all [attachedTo, composedBy]

/-- Art. 73(2): the tasks of the Technical Commission. -/
inductive TechnicalTask where
  /-- (a) gather technical documents and undertake studies. -/
  | gatherDocuments
  /-- (b) submit the reports and reasoned opinions of paragraph 1. -/
  | reportsAndOpinions
  /-- (c) tasks and studies referred by the Administrative Commission. -/
  | referredTasks
  /-- (d) management of pilot projects and of the Community part of operational systems. -/
  | pilotProjects
  deriving DecidableEq, Repr

/-- Art. 74(1): the tasks of the Audit Board. -/
inductive AuditTask where
  /-- (a) verify the method of determining and calculating annual average costs. -/
  | verifyAverageCosts
  /-- (b) data and calculations for the annual statement of claims of each Member State. -/
  | statementOfClaims
  /-- (c) periodic accounts of the results of implementation, in particular financial. -/
  | periodicAccounts
  /-- (d) data and reports for decisions under Art. 72(g). -/
  | dataForAccounts
  /-- (e) suggestions to the Administrative Commission. -/
  | suggestions
  /-- (f) work, studies or assignments referred by the Administrative Commission. -/
  | referredWork
  deriving DecidableEq, Repr

/-- Art. 74(1)(e): the Audit Board makes suggestions, including on the Regulation, in connection
    with points (a), (b) and (c) only. -/
def suggestionAllowed (topic : AuditTask) : Bool :=
  topic == .verifyAverageCosts || topic == .statementOfClaims || topic == .periodicAccounts

/-! ## Art. 75: the Advisory Committee -/

/-- Art. 75(1): the three categories of members, one per category and Member State. -/
inductive Category where
  | government
  | tradeUnions
  | employers
  deriving DecidableEq, Repr

/-- Art. 75(1): full members for `n` Member States, one per category. -/
def advisoryMembers (n : Nat) : List (Nat × Category) :=
  (List.range n).flatMap fun s => [(s, .government), (s, .tradeUnions), (s, .employers)]

/-- Art. 75(1): each category has one full member per Member State, and as many alternates (one
    alternate for each category and Member State): with 27 Member States, 81 members and 81
    alternates. -/
theorem advisory_equal_categories (n : Nat) (c : Category) :
    ((advisoryMembers n).filter (·.2 == c)).length = n := by
  induction n with
  | zero => simp [advisoryMembers]
  | succ n ih =>
    simp only [advisoryMembers, List.range_succ, List.flatMap_append, List.filter_append,
      List.length_append] at ih ⊢
    rw [ih]
    cases c <;> simp

/-- Art. 75(2): who may set the Advisory Committee to work. -/
inductive Requester where
  | europeanCommission
  | administrativeCommission
  | ownInitiative
  /-- A Member State acting alone. -/
  | memberState
  | europeanLabourAuthority
  deriving DecidableEq, Repr

/-- Art. 75(2): at the request of the European Commission, the Administrative Commission or on
    its own initiative (the list is read as exhaustive). -/
def advisoryMayAct : Requester → Bool
  | .europeanCommission | .administrativeCommission | .ownInitiative => true
  | .memberState | .europeanLabourAuthority => false

/-! ## Arts. 74a and 75a: duties, and the legal value of decisions -/

/-- The duties laid down in Arts. 74a and 75a. -/
inductive Duty where
  /-- Art. 74a(1): the Administrative Commission cooperates with the European Labour Authority
      and concludes a cooperation agreement with it. -/
  | elaCooperationAgreement
  /-- Art. 75a(1): the competent authorities ensure that their institutions are informed of and
      apply all provisions, including the decisions of the Administrative Commission. -/
  | ensureApplication
  /-- Art. 75a(2): the competent authorities promote cooperation with other bodies such as labour
      inspectorates. -/
  | promoteCooperation
  deriving DecidableEq, Repr

/-- Who bears the duty. -/
def Duty.bearer : Duty → Option Body
  | .elaCooperationAgreement => some .administrativeCommission
  | .ensureApplication | .promoteCooperation => none

/-- From when the duty applies: Art. 74a from 31 July 2019, Art. 75a from 1 November 2026
    (Art. 91, third paragraph, point (1)(d)). -/
def Duty.since : Duty → Date
  | .elaCooperationAgreement => art74aFrom
  | .ensureApplication | .promoteCooperation => nov2026

/-- The duties applicable on the day. -/
def dutiesOn (day : Date) : List Duty :=
  [Duty.elaCooperationAgreement, .ensureApplication, .promoteCooperation].filter
    (fun x => decide (x.since ≤ day))

/-- On 31 October 2026 only the Art. 74a duty exists; from 1 November 2026 all three. -/
theorem dutiesOn_change :
    dutiesOn ⟨2026, 10, 31⟩ = [.elaCooperationAgreement] ∧
    dutiesOn nov2026 = [.elaCooperationAgreement, .ensureApplication, .promoteCooperation] := by
  decide

/-- Art. 74a(2), with Art. 13(11), third subparagraph, of Regulation (EU) 2019/1149: on request of
    the Administrative Commission, a social security issue under mediation is referred to it only
    with the agreement of the Member States party to the dispute. -/
theorem referral_needs_agreement (d : ELA.Dispute) :
    ELA.referredToAdministrativeCommission d false true false = false := by
  simp [ELA.referredToAdministrativeCommission]

/-- Those to whom a decision of the Administrative Commission may matter. -/
inductive Addressee where
  | nationalCourt
  | institution
  deriving DecidableEq, Repr

/-- Romano (Case 98/80), operative part, point 1, and Art. 72(a) ("without prejudice to the right
    ... to have recourse to the procedures and tribunals"): a decision of the Administrative
    Commission does not bind national courts. Institutions: the judgment holds that a decision
    is not of such a nature as to require them to adopt particular interpretations; whether
    Art. 75a(1) changes this is left open (see `applicationEnsured`). -/
def bindsAsLaw : Addressee → Bool
  | .nationalCourt => false
  | .institution => false

/-- Art. 75a(1): from 1 November 2026 the competent authorities must ensure that the institutions
    apply the decisions of the Administrative Commission. Nothing of the kind applies to courts. -/
def applicationEnsured (day : Date) : Addressee → Bool
  | .institution => decide (nov2026 ≤ day)
  | .nationalCourt => false

/-- National courts are never bound, before or after 1 November 2026. -/
theorem courts_not_bound (day : Date) :
    bindsAsLaw .nationalCourt = false ∧ applicationEnsured day .nationalCourt = false :=
  ⟨rfl, rfl⟩

/-! ## Arts. 88 to 88c: Annexes, delegated and implementing acts -/

/-- Art. 88: how the Annexes are updated. -/
inductive AnnexUpdate where
  /-- Art. 88 before 1 November 2026: "The Annexes of this Regulation shall be revised
      periodically" (no procedure named). -/
  | periodicRevision
  /-- Art. 88 from 1 November 2026: delegated acts of the Commission following a request from the
      Administrative Commission, for the Annexes of both Regulations. -/
  | delegatedAct
  deriving DecidableEq, Repr

/-- Art. 88 and Art. 91, third paragraph, point (1)(f). -/
def annexUpdateOn (day : Date) : AnnexUpdate :=
  if nov2026 ≤ day then .delegatedAct else .periodicRevision

/-- Art. 88a(2): the delegation starts on 1 November 2026, for an indeterminate period. -/
def delegationStart : Date := nov2026

/-- Art. 88a(3): a revocation takes effect the day following its publication in the Official
    Journal, or on a later date specified in it. -/
def revocationEffective (published : Date) (specified : Option Date) : Date :=
  match specified with
  | some d => if published.addDays 1 ≤ d then d else published.addDays 1
  | none => published.addDays 1

/-- A revocation decision: date of publication and date specified, if any. -/
structure Revocation where
  published : Date
  specified : Option Date := none
  deriving DecidableEq, Repr

/-- Art. 88a(2) and (3): the delegation is in force on the day. -/
def delegationInForce (rev : Option Revocation) (day : Date) : Bool :=
  decide (delegationStart ≤ day) &&
    match rev with
    | none => true
    | some r => decide (day < revocationEffective r.published r.specified)

/-- Art. 88a(2): without revocation the delegation has no end. -/
theorem indeterminate_period (day : Date) (h : delegationStart ≤ day) :
    delegationInForce none day = true := by
  simp [delegationInForce, h]

/-- Art. 88a(3): a revocation never takes effect on or before its publication. -/
theorem revocation_after_publication (p : Date) (s : Option Date) :
    p.toDays < (revocationEffective p s).toDays := by
  have h1 : (p.addDays 1).toDays = p.toDays + 1 := (Date.ofDays_spec _).2
  cases s with
  | none => simp only [revocationEffective]; omega
  | some d =>
    simp only [revocationEffective]
    by_cases hd : p.addDays 1 ≤ d
    · simp only [hd, ite_true]
      have : (p.addDays 1).toDays ≤ d.toDays := hd
      omega
    · simp only [hd, ite_false]
      omega

/-- A delegated act under Art. 88. -/
structure DelegatedAct where
  /-- Art. 88: adopted following a request from the Administrative Commission. -/
  requested : Bool
  /-- Art. 88a(4): experts designated by each Member State were consulted. -/
  expertsConsulted : Bool
  adopted : Date
  /-- Art. 88a(5): notification to the European Parliament. -/
  notifiedParliament : Date
  /-- Art. 88a(5): notification to the Council. -/
  notifiedCouncil : Date
  /-- Art. 88a(6): an objection was expressed by the Parliament or the Council within the period.
  -/
  objection : Bool := false
  /-- Art. 88a(6): the period was extended by two months. -/
  extended : Bool := false
  /-- Art. 88a(6): both informed the Commission, before expiry, that they will not object. -/
  noObjectionDeclared : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 88 and 88a(2) to (5): the act was adopted while the delegation was in force, on
    request, after consulting experts, and notified simultaneously to both institutions, not
    before its adoption. -/
def DelegatedAct.regular (a : DelegatedAct) (rev : Option Revocation) : Bool :=
  a.requested && a.expertsConsulted && delegationInForce rev a.adopted &&
    a.notifiedParliament == a.notifiedCouncil && decide (a.adopted ≤ a.notifiedParliament)

/-- Art. 88a(6): the last day (day number) of the objection period: two months from notification,
    four if extended, under Regulation 1182/71. -/
def objectionEnd (hol : List Date) (a : DelegatedAct) : Nat :=
  periodEnd hol a.notifiedParliament (.months (if a.extended then 4 else 2))

/-- Art. 88a(6): whether the act may enter into force on the day: regular, no objection, and
    either the period has expired or both institutions declared they would not object. A
    necessary condition: the act fixes its own date of entry into force. -/
def DelegatedAct.mayEnterIntoForce (hol : List Date) (a : DelegatedAct) (rev : Option Revocation)
    (day : Date) : Bool :=
  a.regular rev && !a.objection &&
    (a.noObjectionDeclared || decide (objectionEnd hol a < day.toDays))

/-- Art. 88: no delegated act before 1 November 2026. -/
theorem no_delegated_act_before (a : DelegatedAct) (rev : Option Revocation)
    (h : a.adopted < nov2026) : a.regular rev = false := by
  have : ¬ delegationStart ≤ a.adopted := fun h' => by
    simp only [delegationStart] at h'
    exact absurd h' (Nat.not_le.mpr h)
  simp [DelegatedAct.regular, delegationInForce, this]

/-- Art. 88: no delegated act without a request from the Administrative Commission. -/
theorem needs_request (hol : List Date) (a : DelegatedAct) (rev : Option Revocation) (day : Date)
    (h : a.requested = false) : a.mayEnterIntoForce hol rev day = false := by
  simp [DelegatedAct.mayEnterIntoForce, DelegatedAct.regular, h]

/-- Art. 88a(6): an objection always prevents entry into force. -/
theorem objection_blocks (hol : List Date) (a : DelegatedAct) (rev : Option Revocation)
    (day : Date) (h : a.objection = true) : a.mayEnterIntoForce hol rev day = false := by
  simp [DelegatedAct.mayEnterIntoForce, h]

/-- Art. 88a(3), last sentence: a revocation taking effect after the adoption does not affect the
    act. -/
theorem revocation_spares_adopted (a : DelegatedAct) (r : Revocation)
    (h : a.adopted < revocationEffective r.published r.specified) :
    a.regular (some r) = a.regular none := by
  simp [DelegatedAct.regular, delegationInForce, h]

/-- Art. 88b(1): the standard procedures the implementing acts establish for attestations of the
    applicable legislation. -/
inductive AttestationProcedure where
  /-- (a) issuance, format and contents, and automatic acknowledgment of receipt. -/
  | issuance
  /-- (b) elements verified before issue, withdrawal or rectification. -/
  | verification
  /-- (c) withdrawal or rectification by the issuing institution. -/
  | withdrawalOrRectification
  deriving DecidableEq, Repr

/-- Arts. 88b(2) and 88c(2): the examination procedure of Art. 5 of Regulation (EU) No 182/2011;
    subject matter not listed in its Art. 5(4)(a), no clause under its Art. 5(4)(b). -/
def art88bContext : Institutions.Comitology.Context := {}

/-- Arts. 88b(2) and 88c: the outcome of the committee vote, and of the appeal committee if the
    draft is referred to it. -/
def art88bOutcome (committee : Ballot) (appeal : Option Ballot) : Institutions.Comitology.Outcome :=
  Institutions.Comitology.finalOutcome art88bContext committee appeal

/-- Art. 88c(2), with Art. 5(4) of Regulation (EU) No 182/2011: where the committee delivers no
    opinion and no simple majority opposes the draft, the Commission may adopt it. -/
theorem art88b_no_opinion (b : Ballot)
    (h : Institutions.Comitology.examinationOpinion true b = .noOpinion)
    (hm : ¬ Institutions.Comitology.MajorityOpposes b) :
    art88bOutcome b none = .mayAdopt := by
  simp [art88bOutcome, Institutions.Comitology.finalOutcome,
    Institutions.Comitology.examinationOutcome, art88bContext, h,
    Institutions.Comitology.NoOpinionBarred, Institutions.Comitology.Subject.sensitive, hm]

/-! ## Arts. 89 and 90: Implementing Regulation and repeal of Regulation 1408/71 -/

/-- The coordination Regulations referred to. -/
inductive Regulation where
  /-- Council Regulation (EEC) No 1408/71. -/
  | reg1408_71
  /-- Regulation (EC) No 883/2004. -/
  | reg883_2004
  /-- Art. 89: Regulation (EC) No 987/2009, the Implementing Regulation. -/
  | reg987_2009
  deriving DecidableEq, Repr

/-- Art. 90(2): references to Regulation 1408/71 in Directive 98/49/EC are read as references to
    this Regulation. -/
def readIn98_49 : Regulation → Regulation
  | .reg1408_71 => .reg883_2004
  | r => r

/-- Art. 90(1), second subparagraph: the purposes for which Regulation 1408/71 remains in force.
-/
inductive Purpose where
  /-- (a) Regulation (EC) No 859/2003 (third-country nationals). -/
  | reg859_2003
  /-- (b) Regulation (EEC) No 1661/85 (Greenland). -/
  | reg1661_85
  /-- (c) the EEA Agreement. -/
  | eeaAgreement
  /-- (c) the Agreement with Switzerland on the free movement of persons. -/
  | swissAgreement
  /-- (c) other agreements which refer to Regulation 1408/71. -/
  | otherAgreement
  deriving DecidableEq, Repr

/-- Art. 90(1)(c): the purposes that are agreements. -/
def Purpose.isAgreement : Purpose → Bool
  | .reg859_2003 | .reg1661_85 => false
  | _ => true

/-- What happened to the act or agreement (inputs: the text states no fact about them). -/
structure Status where
  repealed : Bool := false
  modified : Bool := false
  /-- For an agreement: the modification was made in the light of this Regulation. -/
  inLightOf883 : Bool := false
  deriving DecidableEq, Repr

/-- Art. 90(1)(a) and (b): "for as long as that Regulation has not been repealed or modified";
    (c): "for as long as those agreements have not been modified in the light of this
    Regulation". -/
def stillEffective (p : Purpose) (s : Status) : Bool :=
  if p.isAgreement then !(s.modified && s.inLightOf883) else !(s.repealed || s.modified)

/-- Art. 90(1): whether Regulation 1408/71 has legal effect on the day, for the purpose (`none`:
    any other purpose). It is repealed from the date of application of this Regulation. -/
def reg1408Effective (day : Date) (p : Option Purpose) (s : Status := {}) : Bool :=
  decide (day < applicationDate) ||
    match p with
    | none => false
    | some p => stillEffective p s

/-- Art. 90(1): from 1 May 2010 Regulation 1408/71 has no effect outside the listed purposes. -/
theorem reg1408_repealed (day : Date) (h : applicationDate ≤ day) (s : Status) :
    reg1408Effective day none s = false := by
  have : ¬ day < applicationDate := fun h' => absurd h (Nat.not_le.mpr h')
  simp [reg1408Effective, this]

/-- Art. 90(1)(a) to (c): any modification ends the effect for Regulations 859/2003 and 1661/85,
    while an agreement modified otherwise than in the light of this Regulation keeps it. -/
theorem modification_differs :
    stillEffective .reg859_2003 { modified := true } = false ∧
    stillEffective .eeaAgreement { modified := true } = true ∧
    stillEffective .eeaAgreement { modified := true, inLightOf883 := true } = false := by
  decide

end EuLaw.Social.AdministrativeCommission
