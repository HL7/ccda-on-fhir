Instance: FHIR-Output-Observation-PHQ2
InstanceOf: Observation
Usage: #example
Description: "FHIR resource produced by the CDA-to-FHIR mapping example for a mental/cognitive assessment (Myra Jones v9 Mental Status Section, PHQ-2 total). Categories: survey plus the cognitive-status domain classifier."
* meta.source = "urn:hl7ii:1.3.6.1.4.1.22812.3.2009316.3:3"
* meta.profile = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-observation-screening-assessment"
* identifier
  * system = "urn:ietf:rfc:3986"
  * value = "urn:uuid:6e2d4f8a-0b1c-4d3e-9f5a-7b8c9d0e1f2a"
* status = #final
* category[0] = $observation-category#survey
* category[+] = http://hl7.org/fhir/us/core/CodeSystem/us-core-category#cognitive-status
* code = $loinc#55758-7 "Patient Health Questionnaire 2 item (PHQ-2) total score [Reported]"
* subject = Reference(FHIR-Output-Patient)
* effectiveDateTime = "2016-10-03"
* valueInteger = 1
