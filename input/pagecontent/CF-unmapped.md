<link rel="stylesheet" href="colors.css">

This page gives the rules for source content that has **no decided map** — sections, entries, and participations the per-domain pages do not cover. The goal is that a document transform drops nothing silently: everything is carried, and everything carried generically is recorded. The [transform operation](OperationDefinition-ccda-transform.html) applies these rules; the complete-document example demonstrates them.

### Unmapped sections

An unrecognized section becomes its own `Composition.section`: `code` and `title` from the CDA section, `text` per the [narrative rule](mappingGuidance.html#narrative-text), and `entry` references to the resources produced by the entry rules below. Nothing is dropped at section level.

### Unmapped entries

Conversion is template-first, then by CDA class. A known template routes to its decided map even inside an unrecognized section (a Result Organizer is a [DiagnosticReport](CF-results.html) wherever it appears); only genuinely unrecognized content falls through to the class table:

|CDA class|FHIR resource|Notes|
|:----|:----|:----|
|observation|[Observation](http://hl7.org/fhir/R4/observation.html)|`code`, `value[x]`, `effectiveTime` → `effective[x]`, status `final`|
|organizer (residual)|Observation grouper|components convert individually and hang off `hasMember`. Known organizer templates route first: Result → DiagnosticReport, Vital Signs → panel Observation, Care Team → CareTeam, Family History → FamilyMemberHistory|
|procedure|[Procedure](http://hl7.org/fhir/R4/procedure.html)||
|encounter|[Encounter](http://hl7.org/fhir/R4/encounter.html)||
|substanceAdministration|[MedicationRequest](http://hl7.org/fhir/R4/medicationrequest.html) `intent = plan`|any mood, consistent with the [medication doctrine](CF-medications.html)|
|supply|MedicationDispense (EVN) / SupplyRequest (INT)||
|act, and any residual case|[Basic](http://hl7.org/fhir/R4/basic.html)|`Basic.code` from the act's code, plus the [Unmapped Source Fragment](StructureDefinition-unmapped-source.html) extension carrying the verbatim CDA fragment|

**Fidelity by carriage, not modeling.** Unmapped means un-modeled: this guide deliberately defines no per-RIM-element extension family. The [unmapped-source](StructureDefinition-unmapped-source.html) extension (an `Attachment`, `text/xml`, base64 of the source fragment) preserves everything — sub-entries included — without promising queryability. Non-EVN content with no mood-equivalent target is dropped, with an OperationOutcome **error**.

### Unmapped participations

Build the person/organization per [Header (Participations & Relationships)](CF-participations.html) — that page covers the "who" for every CDA participation kind. Attach it to the produced resource's slot where one exists (performer, author's native slots, location, device). A participation with no slot on its target becomes a [Provenance](CF-encounters.html#entry-author--provenance) agent whose `agent.type` is the v3 ParticipationType code (the binding is extensible).

### Sub-entries (entryRelationships)

Sub-entries of an unmapped entry convert individually by the same class table. Linkage follows the typeCode where FHIR has a native edge: `RSON` → `reason[x]`, `COMP` → `hasMember`/`partOf`, `REFR` → resolved by identifier match (as on the [Goals](CF-goals.html) page). Where no native edge exists, the parent is usually Basic and its source fragment already carries the sub-entry verbatim; an OperationOutcome **information** issue notes the flattened containment.

### OperationOutcome records

Every unmapped or lossy event gets one `OperationOutcome.issue`:

|Element|Value|
|:----|:----|
|severity|`information` (clean generic conversion) · `warning` (lossy — carried but degraded) · `error` (dropped)|
|code|`not-supported` (unmapped) · `informational` (lossy detail)|
|expression|FHIRPath to the produced element, bundle-relative|
|diagnostics|XPath to the source CDA element|
|details.text|plain-language description|

Per the document architecture, the transform Provenance travels **inside** the document bundle; the OperationOutcome travels **outside** it, alongside the document bundle in the delivery (transaction) bundle — it is observation about the document, not attested content.

### Example

Generated from the canonical Myra Jones CCD and the published FHIR instances, verified on every build. The Health Concern Act converts by the residual rule (act → Basic); the `unmapped-source` attachment (base64, elided from row checking) carries the verbatim fragment. The complete delivery package — document bundle with the transform Provenance inside, OperationOutcome alongside — is [Bundle-Transaction-CCD-Myra](Bundle-Bundle-Transaction-CCD-Myra.html); its OperationOutcome ([OperationOutcome-CCD-Myra-Transform](OperationOutcome-OperationOutcome-CCD-Myra-Transform.html)) shows the record conventions, one issue per unmapped or lossy event.

{% include examples/CF-unmapped-healthconcern-example.xhtml %}
