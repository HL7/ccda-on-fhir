# Decision Log — Document Guidance & Example Consolidation

Working document, not published. Every content adjudication, gap, and concern lands here for Jay's review.
Convention: each entry gets an ID (`D-<domain>-<n>`), states the sources compared, the choice, the rationale, and a status (`proposed` / `approved` / `amended` / `rejected`). Reviewed entries keep their history.

Plan: see `PLAN-documents-and-examples.md`. Ballot target: January 2027 (maps reviewed and tested).

## 1. Content adjudications (per domain)

_Three-way source diffs: baked HTML example vs. published Binary/JSON examples vs. Myra CCD (v7), with `Rec_Output` vendor consensus as tiebreaker. Entries added as each domain is reconciled; medications first._

### D-base-1 — v8 baseline file — **approved (Jay 2026-07-18)**

Sources compared: `Myra_Jones v7.xml` (well-formed) vs. `Myra_Jones v7_ChunEditsv2.xml` (not well-formed: missing space before `codeSystem` at line 1856; also invalid 33-char UUID in the tribal-affiliation observation id).

Chun's four edits: (1) Ph.D. suffix on patient name; (2) Tribal Affiliation observation (template 4.506 2023-05-01, LOINC 95370-3) — USCDI-relevant, keep with defects fixed; (3) Pregnancy Status swapped from "Not pregnant" (newer template 4.297, obs. 2016) to "Pregnancy" assertion (older template 10.20.15.3.8, onset 2011) — exercises the CF-social Pregnancy Observation map but is clinically odd for a 2016 document; (4) missing templateId 4.140 added to Reason for Referral act — clear fix, keep.

**Resolved (v8 written 2026-07-18):** v8 = v7 + edits 1, 2 (fixed: space + valid UUID), 4. Edit 3 **rejected**: Myra is 69 at document date (b. 1947); "pregnant since 2011" is implausible. Kept v7's "Not pregnant" observation (current template 4.297), which still exercises the pregnancy map with plausible data. If the team wants a positive-pregnancy example, it belongs to a fragment or another persona — not the canonical CCD.
### D-med-1 — Canonical medication content — **approved (Jay 2026-07-18)**

Four variants of the shared albuterol entry (id `cdbd33f0-…`, common ancestor across all sources): baked HTML (spray, RxNorm 1190220, moodCode INT); published Binary fragment (powder, 252298, EVN); Myra v7/v8 (albuterol/ipratropium spray, 1190220, EVN — richest sub-entry detail); Rec_Output vendor consensus vs. v6 (powder, 582498, intent=order). **Canonical: Myra v8's two entries** — albuterol/ipratropium spray 1190220 EVN (primary map example) and bevacizumab 1657066 INT (adds rateQuantity/IV coverage). Powder codes retired. Fixed v8's internal narrative/entry mismatch (narrative table said powder; entry codes the spray; narrative was marked "not updated").

### D-med-2 — mood/intent: PLACEHOLDER pending MedMaps — **interim, confirmed (Jay 2026-07-18)**

The medication maps will be updated and mood will be addressed by the MedMaps work; no outcome is assumed here. For the pilot, FHIR-side values follow the currently published ConceptMap (EVN→plan, INT→order) solely so the correspondence/generator tooling has concrete values to demonstrate — these values are explicitly provisional and will be regenerated when MedMaps lands. Observed inconsistencies recorded for that effort's input: baked HTML shows INT→plan (violates current ConceptMap); Rec vendor consensus mapped EVN→order (also differs); CF-medications STU note claims INT-only scope while the ConceptMap covers EVN.

### D-med-3 — v8 enriched for map coverage — **approved (Jay 2026-07-18)**

Two mapped features present in the baked HTML but absent from Myra: Comment Activity (48767-8 → `.note`/Annotation) and manufacturerOrganization (→ `Medication.manufacturer`). Added to v8's albuterol entry (manufacturer renamed "Good Vaccines Inc" → "Good Pharma Inc" — it's an inhaler). Keeps every row of the medication map table demonstrable from the master CCD.

### D-med-4 — Medication as referenced (not contained) resource — **approved with amendment (Jay 2026-07-18)**

The baked HTML used a contained Medication "for ease of creating a single, visual, highlighted example." Canonical form: a separate `Medication` instance referenced via `medicationReference`, matching the shared-instance architecture (SUSHI inlines it into document bundles; map pages link it standalone) and demonstrating the Medication map table (form, code, manufacturer, ingredient) on a real artifact page.

*Amendment (Jay):* also illustrate the codeableConcept alternative. Implemented as a generator `alternatives:` feature — a comment block rendered inside the MedicationRequest pane showing `medicationCodeableConcept`, with its JSON **derived live from `FHIR-Output-Medication.code`** so the illustration cannot drift; only the prose is hand-authored (in the correspondence YAML).


### D-med-5 — v8 supply order INT; author NPI made valid — **approved (Jay 2026-07-18)**

(a) v8's supply entryRelationship was `moodCode="EVN"` (a dispense — which the map table explicitly does not document); switched to `INT` with Supply Order template 4.17 and `effectiveTime/high=20121106` so the dispenseRequest map rows (validityPeriod.end, numberOfRepeatsAllowed = repeatNumber−1, quantity) are demonstrable. (b) Medication author id `66666` → Luhn-valid NPI `1679576722` so the mapped US Core Practitioner can carry the same identifier without failing us-core-17. Unmapped v8 sub-entries left as-is and noted for the map team: reaction observation (MFST), medication monitoring act (4.123), drug administration act (4.118) — no rows in the current map table.


### D-med-6 — Display-name policy — **approved (Jay 2026-07-20)**

Validator rejected four display strings (RxNorm 1190220, NCI C48501/C38288, NUCC 207RC0000X). Policy: **FHIR side uses terminology-server-preferred displays** (fixes the qa errors); **CDA side keeps realistic source displayNames** (unchanged v8). Consequence: display values may legitimately differ across the pair, so display correspondence rows use a new `display` transform — pair still highlighted, both sides must be non-empty, equality not asserted. Codes and systems remain strictly checked.


### D-allergy-1 — Canonical allergy example: v8 aspirin concern act — **approved (Jay 2026-07-20; sourcing confirmed: recordedDate=act author/time 20140104, criticality=CRITH observation; both are checked rows)**

v8's Allergies section has two entries: aspirin (drug allergy 419511003, substance RxNorm 1191 + SNOMED translation, Wheal reaction w/ severity, CRITH criticality, treatment substanceAdministration) and peanut (food allergy 414285001). Canonical page example: the aspirin entry, which matches the existing FHIR instance's lineage (v6 Rec consensus). Peanut entry noted as available for future variety/FC. FHIR instance updated: +us-core profile, +criticality=high (CRITH via CF-Criticality), +recordedDate=2014-01-04 (author/time, date-only policy). No v8 changes needed — Myra's allergy entry was already the richest source.

### D-allergy-2 — type intentionally absent; statusCode fallback — **approved (Jay 2026-07-20: confirmed no type for that category; statusCode used when status observation absent)**

(a) The IG's CF-AllergyIntoleranceType ConceptMap deliberately leaves 419511003 unmapped (no target), so the FHIR example carries **no `type`** — my initial type=allergy contradicted the spec and the correspondence checker caught it. If the team wants a type for drug-propensity codes, that's a ConceptMap change, not an example change. (b) clinicalStatus uses the act statusCode fallback (map row: only when Allergy Status Observation absent — it is, in this entry); row documented with equal transform + note rather than the CF-AllergyStatus ConceptMap, which maps status-observation values.


### D-problem-1 — Canonical problem example: v8 pneumonia concern — **approved (Jay 2026-07-20); recordedDate + assertedDate escalated to BALLOT-QUESTIONS.md (Q-1, Q-2)**

Six problem entries in v8 (pneumonia, empty-value concern, wheezing, pharyngitis, SDOH food insecurity, obesity). Canonical page example: pneumonia (233604007 + ICD-9/ICD-10/local translations — richest coding). FHIR instance updated: assertedDate extension removed (its Date-of-Diagnosis act 77975-1 lives in the SDOH entry, not pneumonia — the old example's 2012-08-06 assertedDate had no source); recordedDate corrected to the EARLIEST author time (2010-08-15, obs author) per the map's own "Earliest, if more than one" rule — the old baked example showed 2014-01-04 (act author), violating it. 4th coding system (local OID 2.16.840.1.113883.3.247.1.1) uses urn:oid form; oid-to-uri transform now falls back to urn:oid:<oid> for unregistered OIDs.

### D-problem-2 — Coverage notes — **amended (Jay 2026-07-20): include sub-entries; see D-scope-1**

Unmapped-but-present sub-entries in the pneumonia entry, no rows in the current map table: prognosis observation (75328-5), patient preference (4.143), age at onset (445518008 — the map may want this as onsetAge alternative; team question). Date of Diagnosis / assertedDate demonstrable later from the SDOH entry or by adding a 77975-1 act to pneumonia in a future v8 amendment.


### D-imm-1 — Immunization example rebuilt from v8 influenza entry — **approved (Jay 2026-07-20)**

FHIR instance enriched to cover the map rows the old example skipped: route (NCI C28161), site (SNOMED 700022004), doseQuantity 60 ug, NDC translation as vaccineCode.coding[1], manufacturer display, lotNumber. `recorded` corrected 2010-08-16 -> 2010-08-15 (author/time; the old value matched nothing in the source). performer.actor now a display reference ("Amanda Assigned", the CDA performer) instead of the unrelated Document-PractitionerRole; a shared Myra practitioner instance can replace it in stage-3 persona work. negationInd="false" not asserted as a row (presence semantics; refusal mapping demonstrable later from a refused-vaccine example if the team wants CF-ImmunizationRefusal coverage).


### D-proc-ex-1 — Procedure example rebuilt from v8 — **approved (Jay 2026-07-20)**

Old FSH instance (appendectomy 80146002 + ICD-10-PCS) has no counterpart in v8; rewritten from v8's first procedure entry (416940007 history-of-procedure with V15.89/Z92.89/local translations, bodySite 416550000, performer). Semantic oddity flagged for the team: the entry's code is a "History of Procedure (situation)" code rather than a procedure code, with the actual procedure implied by methodCode (363680008 radiographic imaging); v8 inherits this from the vendor exercise. priorityCode and methodCode have no rows in the current map table (noted for coverage). Other v8 entries (colonoscopy, stress test, SDOH education act) available for variety; the act-based SDOH entry would exercise the act/observation procedure variants the map mentions.


### D-patient-1 — Patient example aligned to v8 recordTarget; header selector added — **approved (Jay 2026-07-20)**

Generator extended with `selector.headerPath` for header-based examples (recordTarget/patientRole); this also unblocks the future CF-header work. FHIR-Output-Patient updated to v8: official name + Ph.D. suffix, maiden name (use=old, Gonzalez), email corrected to myra.jones@email.com (was a stray developer address), maritalStatus M added. Not yet asserted as rows (present in CDA, candidates for instance/row additions on review): religiousAffiliation, detailed race (2108-9 sdtc) and detailed ethnicity (2146-9 — VSAC expansion of the detailed-ethnicity value set failed for other codes earlier; risk of qa errors, so deliberately left out), guardian (-> RelatedPerson or contact), birthplace extension, language mode/proficiency. New transforms: tel-value, mailto-value, boolean.


### D-vital-1 — First from-scratch instance: heart rate — **approved (Jay 2026-07-20; zoned-datetime reading confirmed)**

No FHIR vitals instance existed on the branch. Created FHIR-Output-Observation-HeartRate (us-core-heart-rate) from v8's organizer component 8867-4: value 80/min, effective 2014-05-20T19:36:05-06:00 (time WITH zone kept — CDA supplies the zone, so the no-times-without-zone concern doesn't apply; confirm this reading of the date policy). status completed->final via CF-ResultStatus map (vitals map reuses result status). Organizer-level rows (panel 46680005/74728-7, US Core vital-signs panel profile) not yet asserted; BP requires the two-component pattern - both queued as follow-ons.


### D-scope-1 — USCDI-3/header scope tagging for example content — **approved (Jay 2026-07-20), sub-entry policy amended**

Need: distinguish data elements in scope for USCDI-3 + header from elements that merely happen to be in the example; incidental elements that raise intractable mapping questions become v8-removal candidates for team review. Design: (a) correspondence rows and the unmapped-element inventory gain an optional `scope:` tag (`uscdi3` | `header` | `incidental`); (b) the coverage check (plan test 3, to be built) reports three buckets per domain: in-scope mapped+demonstrated, in-scope missing, incidental (with mapped/unmapped status); (c) sub-entries stay visible in the CDA pane regardless. **Amended sub-entry policy (Jay 2026-07-20): do NOT include unmapped sub-entries.** Unmapped CDA sub-entries are excluded from the FHIR side entirely; where a likely map is evident, the inventory SUGGESTS it (e.g., age-at-onset -> Condition.onsetAge as an alternative to onsetDateTime; prognosis 75328-5 -> no clean Condition target, possibly ClinicalImpression.prognosisCodeableConcept) but suggestions are never a dependency for progress. Intractable incidentals remain v8-removal candidates.


### D-imm-2 — NDC translation removed from FHIR side — **decided per amended sub-entry policy (2026-07-20)**

tx.fhir.org (NDC snapshot 2021-11-01) rejects the CDA translation code 49281-0422-50 (likely a discontinued seasonal Fluzone NDC), producing a qa error on vaccineCode.coding[1]. Per the amended D-scope-1 policy (incidental + intractable = don't block), the NDC coding is removed from the FHIR instance and its two correspondence rows dropped; the CDA translation stays as source realism, and CVX (the USCDI-relevant coding) remains fully mapped and checked. If the team wants NDC demonstrated, substitute a currently-listed NDC in a future v8 amendment (suggestion only, not a dependency).


### D-social-1 — Smoking status example (fan-out 7) — **proposed**

New instance FHIR-Output-Observation-SmokingStatus (us-core-smokingstatus) from v8's 4.78 observation: 449868002, effective 2014-06-06T10:32-05:00 (zoned, per confirmed policy). Display uses the current SNOMED preferred term "Smokes tobacco daily" vs CDA's older "Current every day smoker" (display transform, non-asserting). status completed->final via CF-ResultStatus. Section's remaining USCDI-relevant entries (tribal affiliation, sexual orientation, gender identity, pregnancy, disability) queue behind the committee coverage review.


### D-result-1 — Results trio: DiagnosticReport + lab Observation + Specimen (fan-out 8) — **proposed**

Three new instances from v8's urinalysis organizer: FHIR-Output-DiagnosticReport (us-core-diagnosticreport-lab; organizer id/status/code/effective range/performer org), FHIR-Output-Observation-Lab (us-core-observation-lab; 5811-5 specific gravity 1.015, interpretation N, reference range 1.005-1.030), FHIR-Output-Specimen (us-core-specimen; urine 122575003). All six USCDI-3 Laboratory elements now demonstrated and tagged. Status maps: organizer completed->final via CF-ResultReportStatus; observation completed->final via CF-ResultStatus.


### D-enc-1 — Encounter pair (fan-out 9) — **proposed**

FHIR-Output-Encounter (us-core-encounter) + FHIR-Output-Condition-EncounterDx (us-core-condition-encounter-diagnosis — completing the US Core condition split alongside the problems example) from v8's urgent-care encounter. All five USCDI-3 Encounter Information elements demonstrated and tagged. Judgment calls on record: class=AMB inferred from the outpatient CPT type (no direct CDA source; noted in instance description); status=finished from EVN mood + past time (entry has no statusCode; CF-EncounterStatus map applies when statusCode present); encounter diagnosis is 64109004, deliberately NOT linked to the pneumonia problem Condition (different code, different concern). sdtc namespace support added to the generator for dischargeDispositionCode.


### D-result-2 — DiagnosticReport.issued synthesized — **proposed**

us-core-9 requires DiagnosticReport.issued (instant: full datetime+zone), but v8's results organizer has no author participation to source it from, and the effectiveTime is date-only. Value synthesized as effectiveTime/high at local midnight (2015-06-22T00:00:00-05:00), noted in the instance description; no correspondence row (nothing to check against). Committee options: add an author to the organizer in a v8 amendment (preferred — also feeds USCDI Provenance), or document the synthesis rule in the map's transform notes.

### D-enc-2 — 64109004 display corrected — **decided (tx-verified)**

The encounter-diagnosis display I authored ("Croupous pneumonia") was wrong — SNOMED 64109004 is Costochondritis (tx.fhir.org). CDA source carries no displayName, so only server validation caught it. Corrected. Lesson reinforcing D-med-6: never author SNOMED displays from memory; when the CDA lacks a displayName, take the tx-preferred term.


### D-note-1 — Notes example: DocumentReference from Note Activity (fan-out 10 of 10) — **proposed**

FHIR-Output-DocumentReference (us-core-documentreference) from v8's consultation Note Activity (34109-9 w/ translation 11488-4): type from translation per the map, category clinical-note, date=author/time (zoned instant), context.period from effectiveTime, attachment = narrative excerpt resolved from the text reference, base64 text/plain. Notes on record: (a) v8's Note Activities carry no <id> (template requires one) — v8-amendment candidate + the map's /id row undemonstrated; (b) attachment.data is hand-resolved from the narrative (no mechanical check; narrative-resolution transform is a possible future generator feature); (c) 7 more note activities exist in v8 for the other USCDI note types.


### D-header-1 — Header maps + Myra Composition (item d) — **proposed; build-fix addendum**

New CF-header.md (menu + index linked) mapping the ClinicalDocument header to Composition, with a generated example: Composition-CCD-Myra (Continuity-of-Care-Document profile) built from the v8 header, its six required sections populated with narratives and entry references to the shared standalone instances — this is also the stage-4 document-example seed. Generator gains selector.exclude (structuredBody elided from the header pane, 394KB -> 37KB). On record: (a) event.period.start is date-only (source low has no timezone; per policy) while end is zoned — mixed precision noted in a row note; (b) header elements absent from v8 and therefore undemonstrated: setId/versionNumber, legalAuthenticator, dataEnterer, informant, relatedDocument — v8-amendment candidates for the committee list; (c) componentOf/encompassingEncounter mapped to Composition.encounter referencing the encounters-domain example (ids differ in source; flagged for review). *Build-fix addendum:* event.period made date-only at BOTH bounds — mixed date/datetime precision fails per-1 (uncomparable); zone-less source low forces date precision, so end matches. IG artifact title disambiguated ('CCD Composition Example (Myra Jones)') to avoid a TOC duplicate with the profile page; Composition.title element unchanged (row-checked). DocumentReference type display corrected to tx-preferred 'Consult note' (also expected to clear the required-binding error, which the wrong display triggered).


### D-proc-5 — Binary fragments are now generated copies of the master CCD — **decided (per Jay's drift catch, 2026-07-20)**

Jay spotted that the registered Binary CDA-Input-* fragments were still stale pre-v8 copies (e.g., the medication Binary showed the retired powder entry while the page above it showed v8's spray). Fix: correspondence files declare `binary: <id>`, and the generator serializes the selected master-CCD entry verbatim (namespaces added) into input/resources/binary/<id>.xml on every run — the Binary artifact, the highlighted pane, and the master can no longer disagree. Applied to the six CDA-Input binaries with converted domains. CDA-Output-* (FC direction) remain stale until the FC conversion; **Resolved (Jay 2026-07-20): KEEP, at least for now** — redundant but handy as clean raw-XML downloads; harmless now that they are generated copies. Revisit only if the artifact index gets unwieldy.


### D-doc-1 — Myra document Bundle (stage-4 close) — **proposed**

Bundle-CCD-Myra: Composition-CCD-Myra first entry + the transitive closure of its references (15 entries incl. Medication, Practitioner, Specimen, encounter-dx Condition, Patient's managing Organization), assembled natively by SUSHI from the shared instances — verified: every internal reference resolves to a bundle fullUrl; timestamp = Composition.date (satisfies clindoc-timestamp-ge-compoDate); claims the clinical-document-bundle profile. Bundle.identifier = ClinicalDocument/id per the header map. myra-jones.html completed with CCD static download (copy synced by _genexamples). Note: bundle-contained copies of profiled resources will be validated in-bundle by the publisher — any new errors surface on Jay's next build.


## 2. Document-profile requirements unsupported by Myra data

_Populated during stage 3 when the 11 document examples are built. Each entry: profile, required element, why Myra lacks it, proposed remedy (targeted v8 addition vs. minimal synthetic supplement)._

(none yet)

## 3. CapabilityStatement issues

_Reviewed by Jay 2026-07-18: items 1–3 approved and implemented (commit 948afd9): H&P profile added, metadata updated (2.0.0), interactions constrained — Bundle carries the document lifecycle (create/read/vread/search/update/delete), Composition is discovery/read-only; patch and history-* removed. Items 4–5 remain open; see also proposed additions awaiting Jay's OK: `$document` operation, DocumentReference discovery, CapabilityStatement.document element._

_Original issue list:_

1. **History-and-Physical missing** from Composition.supportedProfile in both statements (10 of 11 document profiles listed).
2. **Stale metadata:** version "1.0", date 2020-08-12 — predates everything; should track IG version/date.
3. **Interaction list is implausibly broad** for a document-exchange use case: full CRUD including `patch` and `delete` on Bundle and Composition, but **no `$document` operation** and no `DocumentReference` resource, even though `the_specification.md` recommends US Core DocumentReference for indexing. Recommend: trim to read/search/create (receive), add the `$document` operation on Composition, and consider a DocumentReference entry.
4. **No `instantiates` or documentation of the document paradigm** (Bundle type=document expectations, clinical-document-bundle conformance) — worth adding once the CD-IG alignment lands.
5. Client and Server statements are near-identical mirror copies; consider whether both carry information or one should reference the other's expectations narratively.

## 4. Process / tooling decisions

### D-proc-1 — Bundle entries single-sourced; fullUrl scheme — **approved (Jay 2026-07-18)**

The fsh branch's `Complete-Document-Bundle-Example` carried 5 GoFSH `Inline-Instance-*` copies that had drifted from the standalone instances (stale 2020 meta, `urn:uuid` refs, Patient identifier 1032702 vs. 900). Rewrote the bundle to inline the shared named instances via SUSHI (`entry.resource = <name>`), standalone content winning. fullUrls changed from `urn:uuid:*` to `http://example.org/fhir/<Type>/<id>` so the instances' relative references resolve within the document bundle (verified: all Composition refs resolve). Consequence: bundle content differs from the previously published example (meta dropped, identifiers, fullUrls) — acceptable for a non-normative example; flag in changelog.

### D-proc-2 — Artifact id renames on fsh branch — **approved (Jay 2026-07-18): browseable names win over publication-file churn; renames stand; FHIR-us-ccda.xml reconciled on top of publisher output**

The fsh branch's "align example names" commit renamed example artifact ids (e.g., Patient `example` → `Document-Patient`, `CF-*` → `FHIR-Input-*`/`FHIR-Output-*`). Published artifact URLs (e.g., `Patient-example.html`, `MedicationRequest-CF-medication.html`) will break; needs deprecation/redirect handling in `FHIR-us-ccda.xml` at registration time (task 6) — same treatment as the retired `Binary-CF-*` pages.

### D-proc-3 — GoFSH debris pruned — **approved (Jay 2026-07-18)**

Deleted `example-1.fsh` (Encounter) and `rehab.fsh` (Procedure): unreferenced Amy Shaw-era instances, already deprecated in the last publication. Renamed meaningless instance `1` → `FHIR-Input-Immunization-Performer` (output JSON unchanged; contained id "1" kept). Remaining SUSHI warning (×2): `Document-Observation-*` instances set `category` by numeric index against sliced US Core Observation.category — cosmetic; will disappear when these Amy-Shaw-era instances are replaced by Myra equivalents (stage 3); left as-is.
### D-proc-4 — FHIR-us-ccda.xml is publisher-managed; hands off — **decided (2026-07-18)**

The IG Publisher regenerates artifact entries and `deprecated` flags in `FHIR-us-ccda.xml` by comparison with the *published* site, so manual un-deprecation of restored artifacts gets re-overwritten every build (observed: US-Realm-Header re-flagged after each reconciliation attempt). Policy: take publisher output verbatim; the flags resolve themselves when the next version publishes containing the restored artifacts. Earlier manual reconciliation commits (f2ceea0, 6f9acc2) superseded by 7ac9345. Browseable-rename churn in this file (D-proc-2) is likewise absorbed automatically.

## 4a. Profile decisions (Jay-directed and re-confirmed on review 2026-07-18, implemented commit 741d91f)

### D-profile-1 — Confidentiality un-prohibited — **approved (Jay)**

Removed the restored US Realm Header's `confidentiality 0..0` prohibition; aligns with FHIR Clinical Documents IG, which keeps the element. Prior "use Meta.security" guidance may be re-added as prose (SHOULD), not a prohibition. Substantive vs. prior publication → changelog.

### D-profile-2 — Adopt UV extensions — **approved (Jay)**

US Realm Header now references the FHIR Clinical Documents IG (1.1.0) extensions instead of local ones: data-enterer, informant, information-recipient, Participant, consent-extension (for authorization), cross-version `event-basedOn` (for order), R5 `Composition.version` (for versionNumber). PerformerExtension stays local — no UV equivalent. 7 local extension StructureDefinitions deleted. Notes: (a) UV participation extensions are complex (required `type` CodeableConcept + `party`), so instances were restructured; `type` codes chosen: ENT / INF / PRCP / PART from v3-ParticipationType — **PART for the generic participant needs validation against the CD-IG's `fhir-clinical-doc-participant` value set** (couldn't expand offline; IG Publisher run will confirm). (b) New dependencies: `hl7.fhir.uv.fhir-clinical-document 1.1.0`, `hl7.fhir.uv.xver-r5.r4 0.0.1-snapshot-2` (snapshot pin — check for a release version before ballot). Substantive → changelog; old extension pages need deprecation handling.

### D-profile-3 — Bundle example conforms to clinical-document-bundle — **approved (Jay)**

Complete-Document-Bundle-Example claims `meta.profile = clinical-document-bundle`; timestamp corrected (was 2013, before Composition.date 2016 — violated `clindoc-timestamp-ge-compoDate`). Open risk: the profile's first-entry slice expects the Composition to conform to `clinical-document-composition`; ours conforms structurally but doesn't declare it — watch the IG Publisher validation outcome.

## 4b. Build-baseline record (stage 1)

First full IG Publisher build of `fsh-claude`: **29 errors / 177 warnings / 17 broken links** → after fix batches (commits 72345c4, 14ec76a, ba9430f, c526086, 08db492): **0 errors**. Fixes: ValueSet OIDs ×9; Luhn-valid NPIs ×2; LOINC display corrections ×3; `us-core-condition` → `us-core-condition-problems-health-concerns`; detailed-ethnicity codings removed from Amy-Shaw-era Patient (VSAC expansion failures; superseded by Myra later); 12 Binary CDA fragments namespace-fixed, registered with `implementationguide-resource-format=application/xml` (the mechanism master used); downloads/CF-results link fixes; xver dependsOn uri = canonical + `/ImplementationGuide/` path. Warnings pass 1 (b94724b): cross-version extension URLs version-pinned; 42 instance descriptions added. Remaining warnings (~130): LOINC display corrections in re
## 5. Documentation decisions

### D-doc-1 — Bundle reference-graph illustration — **proposed**

Added a generated resource-reference graph of the Myra Jones document Bundle to the
myra-jones page (`input/images/myra-bundle-graph.svg`). Design: the Bundle drawn as the
enclosing frame; Composition section boundaries as dashed labeled clusters around their
section entries; `section.entry` references as unlabeled gray arrows terminating on the
entry resource; all other inter-resource references as labeled arrows; nodes show resource
type plus a short display hint. Rationale: chosen over a clinFHIR screenshot for legibility
(vector), IG-consistent styling, and regenerability — `scripts/gen-bundle-graph.py`
rebuilds the SVG from `fsh-generated/resources/Bundle-Bundle-CCD-Myra.json` (run after
SUSHI; requires Graphviz `dot`), so the illustration cannot drift from the bundle.

### D-doc-2 — US-PCS / CD-IG alignment posture — **proposed**

Analysis in `analysis-us-pcs-alignment.md` (2026-08-03). Position: US-PCS and this IG are
complementary (their scope excludes CDA mapping; ours is the CDA side); alignment target is
that our mapped US Core resources are usable as US-PCS section entries. US-PCS independently
corroborates the MedMaps US Core medication model (MR-first, order/plan intent,
doNotPerform). Recorded boundaries: our two US Core negation exceptions (Administration
not-done / Statement not-taken) are not US-PCS section entries; IPS-proper output is out of
scope (IPS MedicationRequest requires doNotPerform=false, verified); document type is not
carried CCD->US-PCS. Actions proposed: "Relationship to US-PCS" narrative page; ballot
comment on US-PCS STU1 affirming the division of labor; align MS-definition language with
their ballot resolution. No MedMaps changes.

*D-doc-2 addendum (2026-08-03):* relationship narrative added to `background.md` with Jay's
wording (CD-IG derivation; USCDI-3 content scope shared with PCS; maps do not change
specifications; entry maps valid irrespective of containing template; medication-negation
difference: IPS prohibits, PCS permits but recommends exclusion, US Core supports
do-not-give only). Remaining proposed actions: US-PCS ballot comment; MS-inheritance watch.

### D-doc-3 — Transform quality/completeness signaling — **approved (Jay, 2026-08-18)**

How a CDA-to-FHIR transform indicates quality issues (broken rules, missing data,
structured data demoted to narrative):

- **Element level, in-document:** `data-absent-reason` where required data is missing for a
  known reason (`unsupported`, `error`, ...); `Narrative.status = additional` on resources
  whose narrative carries content not represented in the structured data.
- **Lineage, in-document:** a Provenance whose `target` lists the Composition and entries —
  admitted to the document bundle by the FHIR documents rule ("Provenance Resources that
  have a target of Composition or another resource included in the document"); `recorded` =
  transform time; agents = document author + assembler + transmitter; `entity.role=source`
  with `what.reference` -> DocumentReference(CDA) and `what.identifier` = ClinicalDocument
  id. Document level: DocumentReference(FHIR) `relatesTo(transforms)` DocumentReference(CDA).
- **Issue log:** an OperationOutcome with `issue.severity` information/warning (issues on a
  successful transform), `issue.expression` = FHIRPath into the document bundle,
  `issue.details` from an IG-defined transform-issue code system (e.g., unmapped-code,
  structured-data-in-narrative, rule-violation, missing-required), `issue.diagnostics`
  carrying the source-side CDA XPath. Delivered with the exchange (transaction-response
  `entry.response.outcome`, operation `Parameters`, or message bundle).
- **Persistence (the decision):** the OperationOutcome is NOT attested content and SHALL NOT
  be a document entry. It is persisted outside the document; the document carries a pointer
  via an IG-defined extension on the in-document (transform) Provenance referencing the
  OperationOutcome (version-specific reference recommended, since the document is immutable).
  The alternative — including the OperationOutcome as an entry via a dedicated Composition
  section (legal under the documents rule's "resources referenced from the Composition") —
  was considered and rejected: the issue log is not attested, and OperationOutcome's scope
  discourages use as persisted content.
- Build items (P5): the extension StructureDefinition, the transform-issue CodeSystem, and
  narrative guidance with Jay's reference diagram.

*D-doc-3 addendum (2026-10-12):* delivery and pointer revisions agreed with the architecture
diagram. (1) The OperationOutcome travels as an **entry of the delivery bundle** (`type` =
`transaction` for persisting receivers, `collection` for pure push) — not as
transaction-response `entry.response.outcome`, which is server plumbing (the same
role-confusion R5 `Bundle.issues` was invented to fix); server reference-rewriting turns
intra-package `urn:uuid` pointers durable on persistence. (2) **Both pointer channels are
permitted**: the Provenance extension (document layer, always present) and
`DocumentReference.context.related` (exchange layer, when the FHIR DocumentReference
exists); when both exist they SHOULD reference the same OperationOutcome (enforceable by
invariant only when co-packaged). (3) The agent list gains the **transformer** (software)
agent. (4) `Provenance.target` = the Composition **and the generated resources**:
document-level provenance is the floor for every resource until context conduction is
modeled; all targets remain in-document. (5) **Unmapped source content:** unrecognized
entries become free-standing bundle entries placed in the same section as their siblings;
an "Unmapped Section" is created only when the *source section* is unrecognized, and
carries the source section's own code/title/narrative where present (minted code or
text-only section reserved for a codeless source section). Receivers must store the OO as
an addressable resource. Open: representation of an unmapped entry (Basic + source XML vs
narrative-only presence + OO issue).

### D-doc-4 — Document-level profile architecture — **approved (Jay, 2026-10-06; delivery details 2026-10-12)**

Document templates return to the IG as **transform-output profiles**, not a US realm
document standard. Rationale: assert transform origin (Provenance) and enough meta to find
it; discrimination is by LOINC (`Composition.type`, section codes); scope note defers to
any future US realm clinical-document specification; coordinate the CCD profile with US-PCS.

- **Composition profile** derived from FHIR Clinical Documents (published v1.1.0 STU update, 2026-07-03,
  `hl7.fhir.uv.fhir-clinical-document`): US actor retargets, `meta.profile` signal,
  `type` bound to the C-CDA document-type value set. Sections inherit FCD's generic rules —
  section/entry conformance expectations live in the mapping pages, not the profiles.
- **Provenance profile** (the transform record): `recorded` = transform time; agents =
  document author, assembler, transmitter, transformer; `entity.role=source`,
  `what.identifier` always, `what.reference` -> CDA DocumentReference when present.
- **OperationOutcome profile** per D-doc-3 (+ counts mechanism open: issue repetitions vs
  a counts extension).
- **Document Bundle profile**: Composition slice + required Provenance slice (+ stylesheet
  Binary). The Bundle profile, not the Composition, enforces Provenance presence.
- **12 per-type Composition profiles** derived from the main one, asserting **only** the
  LOINC type; nothing else in the IG references them; scope note + formal ballot question
  inviting their removal (honors the stakeholder request; the ballot decides).
- **DocumentReference profile** derived from US Core: `relatesTo(transforms)` -> source-CDA
  DocumentReference; `context.related` -> OperationOutcome; `content.attachment.url` ->
  document Bundle.
- **Outer delivery bundle**: guidance page + worked example only (transport varies by
  ecosystem; MHD ITI-65 precedent for bundle-in-bundle); at most a loose collection profile.

### D-hdr-1 — Composition.status derivation — **proposed**

CDA has no document-level statusCode: the normative edition's V3 Medical Records mapping
(Table 4) lists `statusCode` among attributes "not present in CDA", and the document
characteristics are "defined and complete information object" with *potential* for
authentication (unauthenticated / authenticated / legally authenticated states all legal) —
the spec does **not** say documents are "completed" or attested. Since `Composition.status`
is 1..1, the map is a derivation rule: default **`final`** (the instance cannot express
otherwise); **`amended`** when `relatedDocument/@typeCode = RPLC` (paired with
`relatesTo(replaces)` from the parent setId/version); APND leaves the new document `final`
with `relatesTo(appends)`; **`preliminary`** only from a populated `sdtc:statusCode` other
than completed (rare; Structured Form Definition use case); **`entered-in-error`** never
emitted by the transform (out-of-band document management only). The authentication axis
maps to `Composition.attester` (professional/legal + `attester.time`), not to status.
Mapping note owns the caveat: FHIR `final` ("verified by an appropriate person") slightly
overclaims for an unauthenticated source; `preliminary` misstates worse.

### D-hdr-2 — guardian -> RelatedPerson.relationship — **proposed**

Primary coding **v3 RoleCode `GUARD`** — inside the extensible PatientRelationshipType
binding and an exact round-trip of CDA's RoleClass GUARD. Secondary coding SNOMED
`394619001 |Guardian (person)|` in the same CodeableConcept; `58626006 |Legal guardian|`
only when the source explicitly asserts legal guardianship. When `guardian/code` carries a
specific personal relationship (MTH etc.), translate it as an additional `relationship`
repetition. "Other" backstop unnecessary.

### D-hdr-3 — Author representation: PractitionerRole pattern — **approved (Jay, 2026-10-12)**

Human authors map uniformly to `Composition.author` -> **PractitionerRole referencing
Practitioner**, the role possibly empty except for the practitioner reference. AssignedAuthor
is a role, and the split is preserved: person name -> `Practitioner.name`; role-scoped work
telecom -> `PractitionerRole.telecom`; role-scoped work address -> **contained Location**
via `PractitionerRole.location` (a role's work address has no independent identity — the
containment criterion); representedOrganization -> `PractitionerRole.organization`; NPI ->
`Practitioner.identifier` (dedup key). Target is **base PractitionerRole**, not US Core:
US Core's pd-1 (`telecom.exists() or endpoint.exists()`) fails an empty role; instances may
additionally claim US Core when conformant. Scope: human authors only — authoring devices ->
Device; patient authors -> Patient (per the medication model's author axis).

### D-hdr-4 — author.time and author.functionCode — **approved (Jay, 2026-10-12)**

`ClinicalDocument.effectiveTime` = document creation time (for transformed documents, the
*original's* creation; CDA: "the time when the transform occurred is not currently
represented in CDA" — the gap `Provenance.recorded` fills FHIR-side). Header `author.time`
(point in time per R2) has no Composition slot -> IG mints an **`author-time` extension on
`Composition.author`** (`valueDateTime`; repeats with each author). Header scope only:
entry-level author times use resource-native elements (`authoredOn` etc.). FCD's
data-enterer-extension was evaluated and rejected for reuse: its `type` is pinned to
ParticipationType `ENT` by pattern, and it is a self-contained participation — the wrong
grain for authors, who already have a slot (duplicated references invite disagreement).
Doctrine: slotless participations (informant, recipient, tracker, dataEnterer) use the
self-contained participation-extension pattern; slotted participations missing an attribute
get a small element-level extension. `author.functionCode`: base-CDA-legal, untemplated in
C-CDA, unobserved in US practice (sample corpus: zero author occurrences) — **deliberate
gap**, no extension; OO-notable when present. Upstream actions: FCD trackers to (a)
generalize data-enterer-extension for slotless participations ("other types are allowed" is
already in its own description), (b) offer author-time for adoption so the realm-local
extension can retire (CH Core EPR-Time lesson).

### D-hdr-5 — Entity collapse across participations — **proposed**

When one entity fills multiple participations in a document, the transform collapses by the
following decision procedure (CDA structurally forces restatement — participations cannot
reference one another; only entries can, via the C-CDA Entry Reference template — so
duplication in the source is the norm, not a signal):

- **Match by identifier only.** Identifier equality = exact `II` root+extension match
  (root-only matches root-only); `nullFlavor` ids are no identifier. No identifier, no
  match. Name/demographic matching is explicitly excluded.
- **Match per resource, at the right tier.** Person identifiers (e.g., NPI ->
  `Practitioner.identifier`) merge Practitioners; role identifiers (assignedAuthor/id etc.
  -> `PractitionerRole.identifier`) merge PractitionerRoles. Same person in two roles =
  one Practitioner, two PractitionerRoles (per D-hdr-3). Identifiers match only within the
  same resource type: an entity mapping to different types in different participations
  (Practitioner / RelatedPerson) is not merged; the identifier rides both.
- **On match, merge as superset**: equal elements kept once; elements present in one
  instance only are taken; disagreeing *repeating* elements are unioned (deduplicated by
  equality).
- **Disagreeing single-cardinality elements block the collapse**: instantiate both
  instances, same identifier (FHIR-legal); each participation references its own instance,
  so no downstream consumer must pick a winner. Realistic case: same role id with two
  representedOrganizations -> two PractitionerRoles.
- **Scope: one document's transform.** Cross-document reconciliation (same identifier in
  two documents) is the receiver's concern, not the transform's.

Reverse transform: a multiply-referenced FHIR resource is re-expanded inline at each CDA
participation with its ids preserved.

*D-hdr addenda — header profile re-parent rulings (Jay, 2026-10-12):* USRealmHeader now
derives from FCD `clinical-document-composition`, asserting only the US delta.
(1) `category = clinical-note` is inherited from FCD guidance, not restated.
(2) **Identifiers:** `ClinicalDocument.id` -> `Bundle.identifier`; `setId` ->
`Composition.identifier` (now 0..1 — R4 caps Composition.identifier at one, so both ids
cannot be carried on the Composition; R5 relaxes this to 0..*, noted for the future).
(3) Author types stay **permissive** (Practitioner, PractitionerRole, Patient, Device,
RelatedPerson): the IG sets expectations for transform output, not realm-wide law; the
uniform PractitionerRole pattern (D-hdr-3) is transform guidance, not a profile constraint.
(4) Inherited `section 1..*` noted: fine for all defined document types; a future
unstructured or patient-authored document would also need `custodian` relaxed (we assert
1..1; FCD kept 0..1 anticipating patient-authored notes in R6).
(5) `clindoc-limit-participantType` accepted; instance check on rebuild.
(6) relatesTo guidance: transform emits `targetIdentifier` (setId-based), never
targetReference, matching FCD's closed slices. New extension: `author-time` on
`Composition.author` (valueDateTime) per D-hdr-4.

### D-doc-5 — Delivery-package membership and URL regimes — **proposed**

- **FDocRef SHOULD be a transaction-bundle entry** (index + carrier of the rewritable
  pointers). **CDocRef MAY**, paired with a Binary carrying the source CDA when the
  deployment transports the source; else it points at the source's external home, or is
  omitted (identifier-only lineage).
- **Three URL regimes under bundle inclusion:** (1) Reference elements in transaction
  entries (context.related -> OO; relatesTo.target -> CDocRef) use urn:uuid fullUrls and
  are rewritten by the server — durable for free. DocumentReference.relatesTo.target has
  no identifier choice in R4; use Reference.identifier when CDocRef is absent.
  (2) `attachment.url` is datatype url, NOT rewritten by transaction processing: guidance
  must either impose an MHD-style recipient obligation to repair attachment URLs, use
  client-assigned ids (PUT) so URLs are predictable, or point at already-persisted
  locations. OPEN: pick one.
  (3) References from inside the document Bundle outward (Provenance entity.what,
  OO-pointer extension) are never rewritten (nested bundle, immutable document): absolute
  URL or logical identifier at creation time only. Hence: what.identifier always; the
  Provenance OO-pointer is populated only when the OO's stable location is known
  (persisted-first flows); context.related is the pointer for push-then-persist flows.
- Storage models: sealed `Bundle/{id}` (document of record; contents have no addresses) vs
  additionally shredded flat resources (queryable shadows, new server ids). Citations of
  attested content point into the sealed Bundle.

### D-doc-6 — Shredding, derived-resource provenance, and context conduction — **approved (Jay, 2026-10-19; gap handling proposed)**

- Shredding uses FCD's `convert-to-transaction-bundle` operation (Informative/experimental;
  it is structural only and does not address provenance for derived resources).
- **The transform Provenance survives the shred and becomes per-resource lineage for
  free:** it is a document-bundle entry with targets on the generated resources
  (D-doc-3 addendum), so conversion rewrites its targets to the shredded copies'
  addresses. A shredding receiver MAY add its own Provenance citing the sealed Bundle
  (entity.role=source) to record the shred step distinctly.
- **Context conduction (CDA §4.4.1) — division of labor:** the *transform* preserves the
  conduction matrix into the document's native slots; the *shredder* resolves it.
  Propagating header components: author, confidentiality, data enterer, language,
  informant, legal authenticator, participant, record target. Data enterer, legal
  authenticator, record target have no override levels -> document-constant, no tree
  logic. Tree-resolved components land: author -> Composition.author / section.author /
  resource-native; subject -> Composition.subject / section.focus / resource.subject;
  language -> Composition.language / resource.language. Gaps (proposed handling):
  section-level informant (no R4 slot - documented loss until evidence demands an
  extension); body/section confidentiality overrides (candidate meta.security on affected
  resources - OPEN); entry-level participant (resource-native where possible).
- **Resolution rule for shredders:** per component, nearest attribution at a level where
  §4.4.1 permits override wins; **a null override breaks conduction** — a CDA participation
  with nullFlavor maps to the attribution element with data-absent-reason (via the
  CF-NullFlavorDataAbsentReason map), and DAR is read as present-and-unknown, stopping the
  walk (never falling through to the document author). Absent participation = inherit;
  DAR = unknown. Rare but required for honest attribution.
- Upstream (FCD) comment items: (a) generalize data-enterer-extension / participation
  extensions (D-hdr-4); (b) author-time adoption (D-hdr-4); (c) the convert operation's
  reconciliation guidance should address provenance propagation and the §4.4.1 resolution
  matrix, with this IG's pattern as a worked example.

*D-doc-3/D-doc-6 addendum (Jay, 2026-10-26) — single source of creation provenance:*
The Composition (header + section tree) is the sole source of document-creation
provenance and of per-resource attribution (via the §4.4.1 conduction resolution of
D-doc-6). The transform Provenance therefore carries **a single agent: the transformer**
(the transform software). Author is removed (creation is the Composition's story);
transmitter and assembler are removed as well — transmission belongs to the exchange
layer (DocumentReference/transport), and assembly of the document is part of the
creation record, not the transform act. The
earlier "attribution floor" role is unnecessary because the shred (FCD convert
operation) carries the Composition into the derived-resource set, so the conduction
tree survives at every grain. Rule of thumb: one Provenance per act the Composition
cannot describe (transform; optionally the receiver's shred) — creation is the
Composition's own story. (Reference figure: the Agents line drops doc.author.)

*Provenance vocabulary (2026-10-26):* `Provenance.activity` = `transform` from
`http://terminology.hl7.org/CodeSystem/iso-21089-lifecycle` ("change the form, language
or code system used to represent record entry content") — admitted by the extensible
binding, whose bound value set has no covering concept; no local code needed. The single
agent: `who` = the transform software; `type` = participant-type `assembler` (nearest
concept: device operating on algorithms to generate a new artifact) — REVIEW: `performer`
is the generic alternative if assembler is judged misleading.

### D-doc-7 — USCDI scope-and-coverage page — **proposed**

Source: Jay's USCDI tracking spreadsheet (tab 1541913679), reconciled against the published STU2
maps and the fsh branch (which carries no new element maps beyond STU2; it changes examples,
header, and document profiles only). New page `input/pagecontent/uscdi.md`, registered under
Background and linked from the Element Maps menu and the two scope statements on background.md.

- **Columns kept:** class, element, USCDI version introduced, status, guide version, map page,
  note. Spreadsheet columns dropped: per-version Keep/Drop grid, delta counters, FHIR/C-CDA
  target paths (the map pages carry those).
- **Status vocabulary:** Mapped / Planned / Deferred / Not planned. Deferred = introduced after
  v3 and unscheduled; Not planned = removed from USCDI before the guide addressed it.
- **Moved elements:** listed once under the *current* USCDI class, with the version of first
  appearance under any class and a note naming the earlier home (Smoking Status, Health
  Concerns, UDI, Assessment and Plan of Treatment, SDOH Assessment). Care Team Member (v1,
  single element) is represented by its five v2 successors. This removes the spreadsheet's
  duplicate rows and the double-counting in its delta totals.
- **Status reconciled to the IG where the spreadsheet lagged:** Date of Death, Sex, Tribal
  Affiliation, Related Person Name/Relationship, Result Reference Range, Specimen Identifier,
  Specimen Source Site → Mapped 2.0.0; Previous Name/Address (via name/addr @use) and
  Performance Time → Mapped 1.2.0; Treatment Intervention / Care Experience Preference →
  Deferred (spreadsheet had Later + R2.1.0). Author Time Stamp / Organization kept as Planned
  with a note that high-level provenance guidance exists since 1.2.0.
- **Removed-but-mapped elements** (Birth Sex, Sexual Orientation, Gender Identity) are shown
  as Mapped with the removal noted, since the social-history page still carries them.
- **Omitted:** spreadsheet rows "Name to use" and "Pronoun" (Drop with no introducing version;
  presumed v6 draft candidates never adopted). Add back if they were in a published list.
- **Open for Jay:** (1) the "v3.1" label for the ONC-amended v3 list (Sex added; Sexual
  Orientation and Gender Identity removed) is taken from the spreadsheet and should be
  verified against the regulation; (2) menu placement (Element Maps dropdown vs. a Background
  dropdown); (3) whether SDOH Interventions should be Mapped 1.2.0 via the generic procedure map.

### D-part-1 — Participation maps: PractitionerRole and RelatedPerson tables, Practitioner fixes — **proposed**

Page `CF-participations.md` previously ended at a thin Practitioner table. Added PractitionerRole
and RelatedPerson tables and an entity-collapse section; fixed the Practitioner table.

- **Practitioner fixes:** the addr row sent role addresses to `PractitionerRole.address`, which
  does not exist in R4. Now: person-scoped addr/telecom (`@use=H`, `MC`) → Practitioner;
  work (`@use=WP`) → PractitionerRole.telecom and a contained Location via
  PractitionerRole.location (D-hdr-3). Added rows for assignedAuthoringDevice → Device and
  sdtc:patient/id → Patient (D-hdr-3 scope). Suffix → qualification only for credentials.
- **PractitionerRole:** created whenever role-scoped content exists; always for document
  authors (D-hdr-3). Target is base R4 PractitionerRole; US Core asserted additionally when
  telecom/endpoint present (pd-1). `code` → `.specialty` when NUCC taxonomy, else `.code`.
  functionCode/time have no slot: deferred to the referencing resource; header author time →
  `author-time` extension + Provenance.recorded (D-hdr-4).
- **Mapping id nuance:** published rule (id → Practitioner/RelatedPerson.identifier, never
  PractitionerRole) kept as default; exception added for ids known to identify the role
  (D-hdr-5 tiering). NPI always Practitioner.
- **RelatedPerson sources:** relatedEntity, guardian, associatedEntity/participantRole with a
  relationship classCode (PRS, NOK, ECON, CAREGIVER, AGNT, GUARD) or a non-clinical playing
  person. `@classCode` → one relationship coding (GUARD + optional SNOMED 394619001 per
  D-hdr-2); `code` → additional relationship repetition; asPatientRelationship preferred when
  present. `.patient` and `.active=true` always (US Core mandatory); name-or-relationship
  invariant noted.
- **Guardian two-homes rule:** Patient.contact (CF-patient, published) stays primary; a
  RelatedPerson is created in addition only when something must reference the guardian, with
  the same identifier. D-hdr-2's coding applies to that RelatedPerson.
- **Entity collapse** (D-hdr-5, still proposed) is now summarized on the page; if D-hdr-5 is
  amended the page section follows.
- **Not done — follow-up:** no generated example yet. Needs (a) Myra instances
  Myra-Practitioner-Author / Myra-PractitionerRole-Author (header author: local id 92698 +
  NPI 1234123400, NUCC 260000000X, home addr, work mailto); (b) Composition-CCD-Myra.author
  changed from display-only to a reference, and the document Bundle example to include both;
  (c) a correspondence file CF-participation.yaml with `headerPath: ClinicalDocument/author`
  (gen-highlighted.js supports headerPath; confirm multi-step paths); (d) a guardian →
  RelatedPerson example would need a referencing informant, which Myra lacks (no informant in
  the header). Also fixed heading typo "Practitioner vs ParticipantRole".

### D-part-2 — Device section on the Participations page — **proposed**

Jay: authoring device belongs with header participations; product instance (USCDI UDI) must be
added; Participations page stays independent (a Header grouping was floated, not adopted), so
both cases live there.

- **Bullet fix:** the resource-type rule sent every device to US Core Implantable Device; an
  authoring EHR has no patient or UDI. Now: authoring device → base R4 Device; product instance
  → US Core Implantable Device.
- **Comparison table:** device entity band added (assignedAuthoringDevice, Author only;
  playingDevice for entry participants) so the R-MIM digest is complete.
- **Authoring device map:** manufacturerModelName → deviceName(model-name); softwareName →
  deviceName(other) or version.value; representedOrganization → owner; role addr/telecom
  dropped or carried on the owner (R4 Device has none). `.type` omitted (no CDA source).
- **Product Instance map:** participantRole/id → udiCarrier.carrierHRF with issuer from @root
  (FDA UDI 2.16.840.1.113883.3.3719 → http://hl7.org/fhir/NamingSystem/fda-udi); other ids →
  identifier; playingDevice/code → type (US Core 1..1; derive from GUDID or procedure context
  when absent); scopingEntity/desc → manufacturer; patient always. Procedure linkage:
  focalDevice.manipulated vs usedReference — row added to CF-procedures.
- **UDI Organizer map:** all 13 component observations keyed by NCIt code (C101722 DI,
  C101672 lot, C101671 serial, C101669 mfg date, C101670 expiry, C113843 distinct id, C71898
  brand → deviceName(manufacturer-name), C99285 model → modelNumber, C54131 company →
  manufacturer). No R4 slot for catalog number, MRI safety, latex safety → Device.property
  keyed by the NCIt code. Implantable Device Status → Not Supported (Device.status is record
  status); narrative or the implanting/removing Procedure instead.
- **USCDI index:** Medical Devices / UDI row moved from Planned to Mapped 2.1.0 (counts updated:
  Mapped 80, Planned 28, 2.1.0 = 1).
- **Open:** (1) UDI parsing (GS1/HIBCC/ICCBBA) into deviceIdentifier and production
  identifiers is described as "when the UDI can be parsed" — decide whether the transform
  must parse or may leave carrierHRF only; (2) issuer URI for non-FDA agencies; (3) examples:
  Myra has an authoring device (header author 2) and two Product Instances on the colonoscopy
  procedure (lines 1470, 1584) but no UDI Organizer — a Device instance with patient +
  type + carrierHRF is enough for a product-instance example.

### D-hdr-6 — ServiceEvent performer: PerformerExtension deprecated — **approved (Jay, 2026-11-23)**

FCD's extension set covers header participations only; `Composition.event` exists in base
FHIR but has no performer structure, so CDA documentationOf/serviceEvent/performer was
unaddressed. Decision: represent serviceEvent performers natively as
**`Composition.event.detail` -> PractitionerRole** (code = functionCode, period = performer
time, practitioner = the person; D-hdr-3 pattern, contained Location as applicable). The
STU1-era **PerformerExtension is deprecated**: status = retired, description rewritten with
the replacement guidance; retained only so the canonical resolves for STU1-era instances.
USRealmHeader drops the extension slice and marks `event` MS with the guidance short.
CF-header gains the performer row. Follow-ups: Procedure-Note-Example still instantiates
the extension (convert to event.detail when examples are reworked); FCD tracker item (d):
serviceEvent performer unaddressed upstream — propose event-level performer guidance with
the PractitionerRole pattern as the worked example.

*D-hdr addendum (Jay, 2026-11-23) — identifiers, absent-setId instruction:* the two
identifier regimes align exactly: ClinicalDocument.id (unique per instance) ->
**Bundle.identifier** (FCD: new per version); setId (stable across replacements) ->
**Composition.identifier** (FCD: stable across versions); lineage ->
relatesTo(replaces).targetIdentifier. When **setId is absent** (the common case):
Composition.identifier is left ABSENT — the document id is never substituted (it is
version-specific and would break the series identity when a revision or a late-appearing
setId arrives). Identity rides Bundle.identifier; lineage is still expressible: with
relatedDocument present, relatesTo(replaces).targetIdentifier carries the parent's
ClinicalDocument.id (FCD's slice admits "some other identifier of a non-FHIR document").
versionNumber -> the inherited R5-Composition-version extension when present.

*Provenance agent — ballot question (Jay, 2026-11-24):* `Provenance.agent.who` for the
transform Provenance is posed to the ballot rather than fixed: identify the **transforming
system** (Device/software), its **responsible Organization**, or **both** (e.g., who =
Device with onBehalfOf = Organization). The profile and the ccda-transform operation
description carry the question; agent.type (assembler vs performer REVIEW) remains a
separate open item.

*D-hdr addendum amendment (Jay, 2026-11-30):* the `custodian 1..1` assertion is removed
from USRealmHeader (Jay's edit), restoring FCD's deliberate 0..1 (custodian SHOULD be
populated where a custodial organization is known). CDA-sourced documents are unaffected —
CDA requires custodian, so transform output always carries one. This clears the
profile-level blocker noted in the earlier addendum (item 4) for future patient-authored
documents, whose header path (patient author, personal attester, optional custodian) is
now unobstructed in this profile. Same session: the `language 1..` assertion is also
removed (back to base 0..1) — C-CDA's US Realm Header requires languageCode, so
CDA-sourced output still always carries Composition.language; the profile simply no
longer demands what the source guarantees.

*D-doc-4 / D-hdr amendment — minimal header profile (Jay, 2026-11-30):* USRealmHeader is
reduced to the three assertions FCD cannot express: (1) `event` MS with the
serviceEvent-performer guidance (D-hdr-6); (2) the `author-time` extension on
Composition.author (D-hdr-4); (3) the `personal_attester` slice (patient/related-person
attestation). Removed: the US Core reference retargets (subject, encounter, author,
attester parties, custodian), the language/custodian/identifier cardinalities and MS
flags, and the attester party constraints — uniformly on the principle that the profile
does not demand what the C-CDA source guarantees, and sets expectations rather than realm
law (bucket-C ruling 3, generalized). D-doc-4's "US actor retargets" clause is superseded
accordingly; US Core actor expectations live in the mapping pages.

### D-hdr-7 — assignedAuthor discrimination: Provider / Patient / RelatedPerson — **proposed**

Authors are structurally uniform (assignedAuthor + person), so the target resource is
decided by content predicates, first match wins: (1) assignedAuthoringDevice -> Device;
(2) id matches recordTarget id (exact, D-hdr-5 equality) -> Patient; (3) code = ONESELF ->
Patient; (4) code in Personal And Legal Relationship Role Type -> RelatedPerson
(relationship = the code, verbatim); (5) code in NUCC taxonomy, or id from a recognized
provider-identifier system (NPI minimum; DEA/state-license configurable) ->
PractitionerRole/Practitioner (code -> specialty); (6) default -> PractitionerRole/
Practitioner. Identifier evidence outranks role claims. Corroborators only (never
deciding): representedOrganization, cross-header id joins to serviceEvent performers /
encounterParticipants, telecom/addr @use, and the PGD header templateId (container
doctrine) — a PGD document resolving to row 6 gets an information-level OO issue. Name
matching excluded per D-hdr-5. Published as a subsection of the participations page's
"Mapping to different FHIR resource types"; the PractitionerRole bullet defers to it
for authors. The two source bindings pass through verbatim (no new ConceptMaps).

### D-med-3 — Section rule on the medication map pages — **approved (Jay, 2026-12-07)**

Supersedes D-med-2 (provisional-pending-MedMaps): the MedMaps workbook/deck apparatus is
retired; the section decides representation. CF-medications: Medication Activity in the
Medications section (incl. Admission/Discharge wrappers) and Planned Medication Activity
in Plan of Treatment map uniformly to US Core MedicationRequest **intent = plan** ("a
plan is a plan"); new fixed-intent row; moodCode row marked not-mapped; `reported[x]`
left unpopulated (would assert knowledge the source lacks); negationInd -> doNotPerform
kept with the open "not taken" question noted; STU note rewritten to the decided
rationale with feedback narrowed to negation and MedicationAdministration circumstances.
Medications Administered / Anesthesia carve-out unchanged (MedicationAdministration,
not mapped at this time). FC-medications: moodCode asserted **INT** (no FHIR source; a
Request is a record of intent); FHIR `.intent` and `.reported[x]` have no CDA
representation and are carried in a **Comment Activity** (2.16.840.1.113883.10.20.22.4.64)
to avoid loss.

### D-hdr-8 — Entry-level provenance: native-first, Provenance as overflow — **approved (Jay, 2026-12-14)**

Provenance inventory confirmed: ONE Provenance per document — the transform record
(iso-21089 `transform`, agent = transformer). Document creation is described by the
Composition header itself; no creation/authorship Provenance is minted at document level
(reaffirms the 2026-11 "one act, one record" ruling; the USCDI document-level-Provenance
idea considered 2026-12-14 was withdrawn). Within the document, context remains implicit
per FHIR Clinical Documents; conduction resolution (D-doc-6) applies only if/when a
receiver shreds — not shredding is a legitimate mode.

**Entry-level rule:** a C-CDA Author Participation on an entry does NOT by itself require
a US Core Provenance resource. Native-first: who -> recorder/asserter/requester/
performer/expressedBy referencing a PractitionerRole (D-hdr-3); author organization ->
that PractitionerRole.organization; when -> recordedDate/authoredOn where the resource
has one. Complete for Condition, AllergyIntolerance, MedicationRequest, Procedure, Goal.
**Overflow triggers** (instantiate US Core Provenance only then): no recorder-equivalent
or no recorded-time slot (Observation is the canonical case — performer exists, no
author-time slot, issued means something else); multiple authors where the native
element is 0..1; an author organization the who-element cannot carry. Derived/overflow
Provenance asserts no more than the source asserted (conducted context is never
upgraded to entry-specific authorship); entry Provenance is emitted only where the
SOURCE asserted entry-level authorship — sparse regime: absence means inherit, never
unknown. Aligns with US Core Basic Provenance (resource-native preferred).

**USCDI example pair (planned):** Condition showing the native pattern (explicitly no
Provenance, with the why), Observation with a source-asserted entry author showing the
overflow Provenance. Satisfies USCDI Author Time Stamp + Author Organization.

*D-hdr-8 amendment (Jay, 2026-12-14):* the overflow trigger is **slot absence, not
override presence**. Restated rule set: (1) creation header data is in the Composition;
(2) one Provenance, for the transform only; (3) further down, prefer the resources'
"little-p" provenance elements (recorder, recordedDate, authoredOn, requester, ...);
(4) even conduction-identified deltas (entry-level author overrides) usually need no
Provenance — the native slots carry them; (5) a Provenance resource may be used when the
resource lacks the slot (e.g., Observation author date), **whether the value is a
conduction delta or not** — a conducted author is the entry's author per CDA §4.4.1, so
materializing it asserts nothing beyond the source. The earlier "sparse regime /
source-asserted-only" condition is superseded.

*D-hdr-8 second amendment (Jay, 2026-12-14) — US Core 10 alignment:* US Core 10 leans
away from the Provenance resource toward resource-native ("little-p") provenance
elements, matching the native-first rule. Adopted with it: **Observation.issued accepted
as the author-time carrier** per US Core's reading (guidance will acknowledge the
pragmatic equivalence: issued strictly means availability, but for document-sourced
observations the distinction is rarely expressible or clinically significant). This
closes the Observation overflow case; surviving triggers are (a) resources with no
authorship machinery at all and (b) more authors than a 0..1 native element admits.
On (a), the guidance will reflect US Core's own perspective — profiles such as
Encounter, Coverage, and CareTeam were omitted from US Core's author-data expectations
"because they are typically not associated with individual authorship" — and state our
corollary: when a C-CDA source nonetheless asserts entry-level authorship for such a
resource, that atypical assertion is exactly what the Provenance resource is for.
**Example switched from Observation to Encounter** (source-asserted entry author ->
US Core Provenance: recorded, agent -> PractitionerRole, onBehalfOf), introduced with
rarity language: author provenance is normally carried by recorder / recordedDate /
authoredOn / issued; a Provenance resource is expected to be rare.

## D-uscdi-1 — USCDI v3 coverage plan (scope + representation choices) [approved 2026-12-14]

Converged scope recorded in `PLAN-uscdi3.md`. Choices adjudicated in review:

- The three new v3 assessment elements (functional, disability,
  mental/cognitive) map to the US Core **Screening Assessment** Observation
  profile (instrument-derived; category `survey`), demonstrated from the
  Functional Status and Mental Status sections. Pregnancy Status already
  covered (v8 pregnancy work).
- **SDOH Assessment** is structured by USCDI definition ("screening
  questionnaire-based, structured evaluation"); no narrative variant exists
  to map. Demonstrated by a Hunger Vital Sign observation in Social History
  (categories `survey` + `sdoh`). Its v3 filing under Health
  Status/Assessments (errata) vs. Assessment & Plan is organizational, not
  semantic.
- Narrative-only notes: no synthesized DocumentReference. Narrative travels
  in `Composition.section.text`; DocRef requires a Note Activity. Explicit
  non-map note on CF-notes.
- SDOH procedures carry US Core category `sdoh` as the USCDI-fulfillment
  signal (Procedure.category 0..1; US Core guidance thinnest for Procedure —
  code-system URL to be verified before the row is written).
- Diagnostic Imaging: both USCDI elements land on one US Core
  DiagnosticReport (Report/Note Exchange) — "Test" = `DiagnosticReport.code`,
  "Report" = `presentedForm`/narrative.
- Provenance resource example rides an Encounter entry (slot-absent overflow
  per D-hdr-8); participations guidance states the little-p native-slot
  design for most cases.
- Real estate: four new pages (Health Status Assessments, Care Team, Goals,
  Insurance/Coverage); CF-social, CF-procedures, CF-medications, CF-results,
  CF-encounters, CF-notes touched. All examples land in Myra v9.

## D-ct-1 — Care team member status extension [approved 2026-12-29]

CDA Care Team Member Act carries a statusCode; FHIR CareTeam.participant has
no status element, and an open participant.period is a weaker claim than the
source's explicit assertion. Searched core extensions and US Core: no
participant-level status exists to reuse. Defined IG extension
`careteam-member-status` (context CareTeam.participant, valueCodeableConcept,
required binding to v3 ActStatus) to carry the statusCode losslessly. Map rows:
CF-careteam /statusCode → participant.extension[careteam-member-status];
inverse row due when the FHIR→CDA care team page exists. Myra's member act
(active) will demonstrate it in the FSH stage. Related: participant.role is
sourced from performer/sdtc:functionCode (446050000 added to Myra v9);
assignedEntity/code maps to PractitionerRole.code.

## D-cov-1 — Coverage verification date extension [approved 2026-12-29]

C-CDA Coverage Activity SHOULD carry effectiveTime = "the point in time when
the coverage was checked for a patient, and applies for all policies within
the coverage activity" (CONF:4537-33064). FHIR Coverage has no home for it:
period is validity, meta.lastUpdated is record maintenance, and the concept's
native resource (CoverageEligibilityResponse) is workflow we don't fabricate
from a document. Searched Da Vinci HRex/PDex, CARIN, core and cross-version
extensions (2026-12): nothing standard exists. Defined IG extension
`coverage-verified-date` (context Coverage, valueDateTime). Map row on
CF-coverage; one Coverage Activity timestamp fans out to each Coverage
produced from its Policy Activities. Myra v9 gains the effectiveTime
(previously missing the SHOULD) to demonstrate. Also corrected on review:
the Coverage wrapper's roles are payer precedence (sequenceNumber) AND the
check-event timestamp — not ordering alone.

## D-cov-2 — Coverage identifier/status/order mappings [approved 2026-12-29]

- Member id: COV participantRole/id → Coverage.identifier with type MB (the US
  Core memberid slice) AND .subscriberId — one CDA id serves both USCDI
  elements (Member Identifier, Subscriber Identifier).
- Group number: an /id on the Coverage Activity (Myra v9: GRP-98765 added
  there; the Authorization Activity keeps its copy) → Coverage.identifier and
  a Coverage.class entry whose type is `unknown` from the FHIR
  data-absent-reason code system — C-CDA cannot distinguish group ids from
  plan ids, so no group/plan code is guessed (per Jay: FHIR DAR, not v3 UNK).
- Payer precedence: Coverage Activity entryRelationship/@sequenceNumber →
  Coverage.order (native element; no extension).
- Status: sourced from Policy Activity statusCode (Coverage Activity's fixed
  `completed` is record boilerplate), via ConceptMaps CF/FC-CoverageStatus.
  Notables: completed → cancelled (fm-status has no expired value; comment on
  row); suspended → draft marked inexact (FHIR has no suspended; draft = not
  presently in force); reverse fan-ins (cancelled, draft) marked inexact with
  comments, consistent with the Goal status maps.

## D-cov-2 addendum — fixed statusCode and the hybrid status rule [approved 2026-12-30]

Verified (Jay): the Policy Activity template fixes statusCode to `completed`
(CONF:4537-19109), in 2.1 and the 3.x releases. Conformant documents therefore
always send completed, and the approved completed → cancelled row would turn
every conformant policy into cancelled Coverage. Adopted hybrid rule (option 1):
the CF-CoverageStatus completed row becomes `unmatched` with the derivation
instruction — Coverage.status from the COV participant's time range (open or
current → active; ended → cancelled) — while the other rows stand for
real-world documents that vary from the template. FHIR-Output-Coverage created
with status active (open period from 2010-01-01). OPEN: the FC direction has
the mirror problem — writing any status other than completed produces a
non-conformant Policy Activity — FC-CoverageStatus to be reconciled.

## D-cov-2 second addendum — Coverage status ConceptMaps removed [approved 2026-12-30]

With Policy Activity statusCode fixed to completed, a status ConceptMap maps a
constant and is pointless. Both CF-CoverageStatus and FC-CoverageStatus removed.
Coverage.status derives from the COV participant's time range alone: past
period → cancelled; currently in force (or open) → active; not yet begun →
draft. FHIR→CDA writes statusCode completed always (template-fixed), with
coverage currency expressed through the COV participant time — this also
resolves the OPEN mirror item from the first addendum.

## D-doc-7 — Unmapped-content rules (sections, entries, participations, OO) [approved 2026-12-30]

Scope: content with no decided map, encountered during document transform.
Documented on the Unmapped Content page (CF-unmapped); the transform example
demonstrates them.

1. Unmapped sections become their own Composition.section: code and title from
   the CDA section, text per the narrative rule, entries per rule 2. Nothing is
   dropped at section level.
2. Unmapped entries convert template-first, then by CDA class:
   known organizer templates route to their maps (Result -> DiagnosticReport,
   Vitals -> panel Observation, Care Team -> CareTeam, Family History ->
   FamilyMemberHistory); residual organizer -> Observation grouper (hasMember).
   observation -> Observation (status final); procedure -> Procedure;
   encounter -> Encounter; substanceAdministration -> MedicationRequest
   intent=plan (any mood; D-med-3); supply -> MedicationDispense (EVN) /
   SupplyRequest (INT); residual act and anything else -> Basic with the act's
   code plus the unmapped-source extension (valueAttachment, text/xml, the
   verbatim CDA fragment base64) — fidelity by carriage, not modeling; no
   per-RIM-element extension family; queryability not promised.
3. Unmapped participations: build the persona per Header (Participations &
   Relationships); attach to the target's slot when one exists; residual ->
   Provenance agent with agent.type = the v3 ParticipationType code
   (extensible binding).
4. Sub-entries convert individually by the same table; linkage by typeCode
   where FHIR has a native edge (RSON -> reason[x], COMP -> hasMember/partOf,
   REFR by identifier match); no native edge -> the parent's unmapped-source
   fragment already carries the sub-entry verbatim; OO information record
   notes the flattened containment.
5. Every unmapped or lossy event gets an OperationOutcome issue: severity
   information (clean generic conversion) / warning (lossy) / error (dropped);
   code not-supported or informational; expression = output-side FHIRPath;
   diagnostics = source CDA XPath; details.text = plain language. Transform
   Provenance lives inside the document bundle (D-doc-3); OO outside it in the
   transaction wrapper (D-doc-4).

## D-ap-1 — Assessment & Plan of Treatment: narrative CarePlan map [approved 2026-12-31]

USCDI's Assessment and Plan of Treatment groups structured assessment
observations with the clinician's narrative A&P; this guide addresses them
separately (observations on Health Status Assessments; narrative on the new
Assessment & Plan page). Map: Assessment Section (51848-0) or combined
Assessment and Plan Section (51847-2) -> one US Core CarePlan. The narrative
is the payload: section text -> CarePlan.text.div with text.status =
`additional` (sourced from the document, not generated from structured data);
a one-line summary may populate .description. status = `unknown` by design
(the source asserts none; no inference from document currency). intent =
`plan` (the section is the plan; the assessment half sharing the narrative
does not change the intent). category fixed by US Core (assess-plan). A
separate Plan of Treatment Section is not folded into CarePlan - its entries
keep their own maps. Myra v9 gained a narrative-only Assessment section
(every statement traces to existing content); demonstrated via
FHIR-Output-CarePlan and the CF-assessmentplan pair.

D-ap-1 amendment (2026-12-31): .description dropped - no CDA source; the
narrative is the only payload. Example row pairs narrative to narrative,
presence-checked.

D-hdr-9 addendum (2026-12-31): urn:hl7ii provenance recorded - HL7 Datatypes
R2 Issue 94 (2007, approved wiki proposal, explicitly an unregistered
scheme); Grahame Grieve's June 2014 blog; live use by HL7 publication
tooling (template-page "Other Identifiers"). NOT adopted by the published
IHE Appendix Z (Rev 2.5 specifies the two-part Identifier mapping instead,
which cannot yield the single URI meta.source needs) and not IANA-registered.
The CF-header row is the operative definition for this guide.
