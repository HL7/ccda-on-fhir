Instance: FHIR-Output-Observation-FallRisk
InstanceOf: Observation
Usage: #example
Description: "FHIR resource produced by the CDA-to-FHIR mapping example for a functional assessment (Myra Jones v9 Functional Status Section, Morse Fall Scale total). Categories: survey (required by the Screening Assessment profile) plus the functional-status domain classifier."
* meta.source = "urn:hl7ii:1.3.6.1.4.1.22812.3.2009316.3:3"
* meta.profile = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-observation-screening-assessment"
* identifier
  * system = "urn:ietf:rfc:3986"
  * value = "urn:uuid:9b3c5e7d-2f4a-4b6c-8d0e-1a2b3c4d5e60"
* status = #final
* category[0] = $observation-category#survey
* category[+] = http://hl7.org/fhir/us/core/CodeSystem/us-core-category#functional-status
* code = $loinc#59460-6 "Fall risk total [Morse Fall Scale]"
* subject = Reference(FHIR-Output-Patient)
* effectiveDateTime = "2016-10-03"
* valueInteger = 25
