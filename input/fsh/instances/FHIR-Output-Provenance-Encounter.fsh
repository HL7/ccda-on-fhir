Instance: FHIR-Output-Provenance-Encounter
InstanceOf: Provenance
Usage: #example
Description: "FHIR resource produced by the CDA-to-FHIR mapping example for the author participation on the Encounter Activity (Myra Jones v9). Encounter has no native slot for recorder or recorded time, so this is the IG's entry-level overflow case (D-hdr-8): the only situation on the element-map pages that creates a Provenance resource. agent.type is the US Core author slice."
* meta.source = "urn:hl7ii:1.3.6.1.4.1.22812.3.2009316.3:3"
* meta.profile = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-provenance"
* target = Reference(FHIR-Output-Encounter)
* recorded = "2012-08-15T10:30:00-08:00"
* agent
  * type = http://terminology.hl7.org/CodeSystem/provenance-participant-type#author
  * who = Reference(Myra-Practitioner-Khan) "Dr. Samir Khan"
  * onBehalfOf = Reference(Myra-Organization-UrgentCare) "Community Urgent Care"
