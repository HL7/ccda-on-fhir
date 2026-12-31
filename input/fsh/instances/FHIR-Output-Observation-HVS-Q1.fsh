Instance: FHIR-Output-Observation-HVS-Q1
InstanceOf: Observation
Usage: #example
Description: "FHIR resource produced by the CDA-to-FHIR mapping example for the first Hunger Vital Sign question (Myra Jones v9)."
* meta.source = "urn:hl7ii:1.3.6.1.4.1.22812.3.2009316.3:3"
* meta.profile = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-observation-screening-assessment"
* identifier
  * system = "urn:ietf:rfc:3986"
  * value = "urn:uuid:f4dce790-8328-11db-9fe1-0800200c9a44"
* status = #final
* category[0] = $observation-category#survey
* category[+] = http://hl7.org/fhir/us/core/CodeSystem/us-core-category#sdoh
* code = $loinc#88122-7 "Within the past 12 months we worried whether our food would run out before we got money to buy more"
* subject = Reference(FHIR-Output-Patient)
* effectiveDateTime = "2010-09-09"
* valueCodeableConcept = $loinc#LA28397-0 "Often true"
