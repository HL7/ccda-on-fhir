<link rel="stylesheet" href="colors.css">

This page provides a mapping from CDA to FHIR. For guidance on how to read the table below, see [Reading the C-CDA ↔ FHIR Mapping Pages](./mappingGuidance.html).

USCDI groups two different things under Assessment and Plan of Treatment: structured **assessment observations** (functional, disability, mental/cognitive, SDOH screenings) and the clinician's narrative **assessment and plan**. This guide addresses them separately. Assessment observations are mapped on [Health Status Assessments](CF-assessments.html). This page covers the narrative: C-CDA carries it in the Assessment Section — text only, no assessment observations — or the combined Assessment and Plan Section, and US Core carries it in [CarePlan](https://hl7.org/fhir/us/core/STU6.1/StructureDefinition-us-core-careplan.html), whose payload is likewise the narrative (US Core specifies no structured plan content beyond metadata).

### C-CDA Assessment Section to FHIR CarePlan

One CarePlan per Assessment Section (`51848-0`) or combined Assessment and Plan Section (`51847-2`). A separate Plan of Treatment Section is **not** folded into CarePlan: its entries keep their own maps (e.g. [Goals](CF-goals.html)).

|C-CDA|FHIR CarePlan|Transform Steps|
|:----|:----|:----|
|/text|.text.div|The narrative is the payload. `text.status` = `additional` — the narrative comes from the source document, not from the resource's structured data. The generic [section-narrative rule](mappingGuidance.html#narrative-text) applies, and here the same text also serves as the resource narrative. A one-line summary may also populate `.description`.|
||.status|`unknown` — deliberate: the source asserts no status, and this guide does not infer one from document currency.|
||.intent|`plan` — the section is the clinician's plan of treatment; the assessment half sharing the narrative does not change the resource's intent.|
||.category|Fixed by US Core: `assess-plan`.|
|recordTarget|.subject|The document's patient.|

### Example

Generated from the canonical Myra Jones CCD and the published FHIR instance, verified on every build.

{% include examples/CF-assessmentplan-example.xhtml %}
