Instance: FHIR-Output-Provenance-Transform
InstanceOf: Provenance
Usage: #example
Description: "The transform record (D-doc-3): the ONE document-level Provenance, carried inside the document bundle. activity = transform (ISO 21089 lifecycle); the single agent is the transformer with agent.type = assembler (performer is a flagged REVIEW alternative); whether agent.who identifies a system, an organization, or both is ballot question Q-8 - this example uses a display-only system identity pending that answer. The source entity names the C-CDA document transformed. Document creation itself is described by the Composition header (one act, one record)."
* meta.source = "urn:hl7ii:1.3.6.1.4.1.22812.3.2009316.3:3"
* meta.profile = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-provenance"
* target = Reference(Composition-CCD-Myra)
* recorded = "2026-12-30T12:00:00Z"
* activity = http://terminology.hl7.org/CodeSystem/iso-21089-lifecycle#transform "Transform/Translate Record Lifecycle Event"
* agent
  * type = http://terminology.hl7.org/CodeSystem/provenance-participant-type#assembler
  * who.display = "Example CDA-to-FHIR Transform Service"
* entity
  * role = #source
  * what.display = "Myra_Jones v9.xml (C-CDA R2.1 Continuity of Care Document)"
