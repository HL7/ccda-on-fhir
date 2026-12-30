<link rel="stylesheet" href="colors.css">

This page provides a mapping from CDA to FHIR. For guidance on how to read the table below, see [Reading the C-CDA ↔ FHIR Mapping Pages](./mappingGuidance.html).

Each [Goal Observation](https://hl7.org/cda/us/ccda/3.0.0/StructureDefinition-GoalObservation.html) in the Goals Section maps to one [US Core Goal](https://hl7.org/fhir/us/core/STU6.1/StructureDefinition-us-core-goal.html).

### C-CDA Goal Observation to FHIR Goal

|C-CDA<br/>[Goal Observation](https://hl7.org/cda/us/ccda/3.0.0/StructureDefinition-GoalObservation.html)|FHIR<br/>[Goal](https://hl7.org/fhir/us/core/STU6.1/StructureDefinition-us-core-goal.html)|Transform Steps|
|:----|:----|:----|
|/id|.identifier|[CDA id ↔ FHIR identifier](mappingGuidance.html#cda-id--fhir-identifier)|
|/statusCode|.lifecycleStatus|[CDA Goal statusCode → FHIR Goal lifecycleStatus](ConceptMap-CF-GoalLifecycleStatus.html). C-CDA carries no achievement information, so `.achievementStatus` is not populated.|
|/code and /value|.description|FHIR requires a description. Compose `.description.text` from the display text of `/code` plus the display of `/value` when coded (else the value's text) — e.g. "Food insecurity risk [HVS]: No risk". The same two fields also populate `.target` (below). The entry `/text` maps to the resource narrative per [C-CDA Entry/Text → FHIR Resource.text](mappingGuidance.html#c-cda-entrytext--fhir-resourcetext).|
|/code|.target.measure|For measurable goals: the parameter being tracked (e.g., a LOINC code). [CDA coding ↔ FHIR CodeableConcept](mappingGuidance.html#cda-coding--fhir-codeableconcept)|
|/value|.target.detail[x]|The target value for the measure: PQ → `detailQuantity`, IVL_PQ → `detailRange`, CD → `detailCodeableConcept`, INT → `detailInteger`, ST → `detailString`|
|recordTarget|.subject|The document's patient|
|/effectiveTime|.startDate|`low/@value` or `@value`; [CDA ↔ FHIR Time/Dates](mappingGuidance.html#cda--fhir-timedates)|
|/author|.expressedBy|A patient author becomes a Patient reference (goals are often patient-stated); a provider author becomes a Practitioner reference. Author time has no Goal slot and no native carrier; see [author guidance](CF-participations.html#author-time-native-elements-first).|
|/entryRelationship[@typeCode="REFR"]/act<br/>([Entry Reference](https://hl7.org/cda/us/ccda/3.0.0/StructureDefinition-EntryReference.html))|.addresses|Resolve the referenced `id` within the document (identifier match). A referenced problem or health concern becomes the Condition referenced here.|

### Example

Generated from the canonical Myra Jones CCD and the published FHIR instances, verified on every build. `description.text` is composed from the display text of the goal's code and value; the Entry Reference row shows the identifier match that resolves `Goal.addresses` to the food-insecurity Condition.

{% include examples/CF-goal-example.xhtml %}
