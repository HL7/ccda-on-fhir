# Plan: USCDI v3 Coverage (pages, maps, Myra v9)

Converged with Jay 2026-12-14. Scope: close the USCDI v3 gaps with map rows,
four new pages, and a Myra Jones v9 change set that demonstrates every row.
Companion to `PLAN-documents-and-examples.md`; same verification discipline.

## Scope table (as converged)

| USCDI item | Example (Myra v9) | FHIR | Real estate |
|---|---|---|---|
| Status Assessments (functional, disability, mental/cognitive) | Functional Status Section: fall-risk scale obs (functional), ADL obs (disability); Mental Status Section: PHQ-2 | US Core **Screening Assessment** Observation (all 3; category `survey`) | **New page** "Health Status Assessments" |
| SDOH Assessment | Hunger Vital Sign in Social History | Screening Assessment Observation, categories `survey` + `sdoh` | CF-social |
| Procedures (reason; SDOH intervention) | Reason on existing colonoscopy; new food-insecurity referral (completed) | `Procedure.reasonCode/reasonReference`; new Procedure with US Core category `sdoh` | CF-procedures |
| Medication fill status | Dispense entryRelationship on the existing Myra med | Medication Dispense template (Supply, EVN) → US Core MedicationDispense (`.status`) | CF-medications |
| Occupation | Occupation + industry entries in Social History | US Core Observation Occupation (+ industry) | CF-social |
| Provenance | One Author Participation on an Encounter entry | US Core Provenance (`recorded`, `agent.who`, `agent.onBehalfOf`) | Encounters page; cross-ref to participations guidance, which also states the little-p (native-slot) design for most cases (D-hdr-8) |
| Care Team | Care Teams section, one member (reuse the existing author practitioner) | Care Team Organizer → US Core CareTeam (members via PractitionerRole, D-hdr-3) | **New page** |
| Diagnostic Imaging | One CXR narrative report in Results | US Core DiagnosticReport (Report/Note Exchange): USCDI "Test" = `DiagnosticReport.code` (LOINC); "Report" = `presentedForm`/narrative | Subsection of CF-results |
| Goals | Goals section, one goal referencing the food-insecurity health concern | Goal Observation → US Core Goal (`Goal.addresses`) | **New page** |
| Insurance | Payers section: Coverage Activity wrapping one Policy Activity | → US Core Coverage + payer Organization | **New page** |

Settled non-items: SDOH Assessment is structured by USCDI definition
("screening questionnaire-based, structured evaluation") — there is no
narrative SDOH element; a note rides CF-notes stating that narrative-only
notes travel in `Composition.section.text` and DocumentReference requires a
Note Activity (explicit non-map). The SDOH chain is end-to-end in one
scenario: HVS assessment → food-insecurity health concern → goal → referral
procedure.

## Stage 1 — Myra v9 source (CCDAtoFHIRSamples)

New version `...Input/` v9; never overwrite v8. Claude writes, **Jay commits**.

Additions: Functional Status Section (fall-risk scale obs + ADL obs), Mental
Status Section (PHQ-2), Social History additions (Hunger Vital Sign;
occupation + industry), Care Teams section (organizer + 1 member), Goals
section (1 Goal Observation tied to the health concern), Payers section
(Coverage Activity + Policy Activity), Procedures (reason on colonoscopy +
SDOH referral procedure), Medications (dispense entryRelationship), Results
(CXR narrative-report organizer), Encounter (Author Participation).

Riders queued for the same version bump (from the v9 candidates list):
NDC swap 49281-0422-50 → 49281-426-50 (unpadded; tx cache 20261117) —
*pending Jay's standalone-vs-v9 call*; results-organizer author (feeds
`issued` + provenance story); 77975-1 Date of Diagnosis act; header elements
(setId/versionNumber, legalAuthenticator, dataEnterer, informant,
relatedDocument). Confirm inclusion list with Jay before writing v9.

Build-time code selections (not re-adjudicated here): fall-risk and ADL
instrument LOINCs, PHQ-2 total (55758-7), HVS codes, CXR report LOINC,
food-insecurity concern code. Vehicle for the health concern (Health Concern
Act vs. direct REFR to the HVS observation) decided when writing v9.

## Stage 2 — FHIR instances + correspondence

For each row: output FHIR instance(s) in `input/fsh/instances/`, enrolled in
the document bundle where applicable; correspondence yaml(s) in
`examples-src/correspondence/` (one yaml = one CDA entry); regenerate
highlighted examples. Verify `sdoh` category code-system URL against current
US Core before writing those rows (noted: US Core guidance is thinnest for
Procedure; we apply the category deliberately as the USCDI-fulfillment
signal — `Procedure.category` is 0..1, single category).

## Stage 3 — Pages + menu

New pages: `CF-assessments.md` ("Health Status Assessments"),
`CF-careteam.md`, `CF-goals.md`, `CF-coverage.md` (titles per scope table) —
menu entries under C-CDA → FHIR; sushi-config `pages:` entries. Touched
pages: CF-procedures, CF-medications, CF-social, CF-results (imaging
subsection with the Test/Report boundary sentence), CF-encounters
(Provenance row + cross-ref), participations guidance (little-p design
statement), CF-notes (narrative-only non-map note).

## Stage 4 — Verification

- `check-coverage.js` shows the ten scope-table items claimed **and**
  demonstrated; no new claimed-but-undemonstrated entries.
- Example checks green (every new yaml's resources enrolled; gen-highlighted
  regenerated, not hand-edited).
- Build via `_ccdabuild.bat`; qa.html error count not above baseline; new
  warnings logged in DECISIONS.md.
- Spot-check: validate the HVS, PHQ-2, and Coverage instances against their
  US Core profiles; confirm the Provenance example pair reads per D-hdr-8
  (Condition native, Encounter overflow).

## Sequencing / gates

Stage 1 blocks 2; 2 blocks 3's generated content (prose can start earlier).
Jay reviews the v9 inclusion list (stage 1 riders) and the sdoh-category
verification result before stage 2 rows are written.
