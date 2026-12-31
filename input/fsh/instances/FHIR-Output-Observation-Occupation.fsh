Instance: FHIR-Output-Observation-Occupation
InstanceOf: Observation
Usage: #example
Description: "FHIR resource produced by the CDA-to-FHIR mapping example for occupation and industry (Myra Jones v9 Social History, ODH Basic Occupation Observation with nested Basic Industry Observation). The industry becomes a component, not a second resource."
* meta.source = "urn:hl7ii:1.3.6.1.4.1.22812.3.2009316.3:3"
* meta.profile = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-observation-occupation"
* identifier
  * system = "urn:ietf:rfc:3986"
  * value = "urn:uuid:8a1b3c5d-6e7f-4a9b-8c0d-4e5f6a7b8092"
* status = #final
* category = $observation-category#social-history
* code = $loinc#11341-5 "History of Occupation"
* subject = Reference(FHIR-Output-Patient)
* effectivePeriod.start = "1969"
* effectivePeriod.end = "2009"
* valueCodeableConcept = http://terminology.hl7.org/CodeSystem/PHOccupationalDataForHealthODH#31-1014.00.007136 "Certified Nursing Assistant (CNA) [Nursing Assistants]"
* component
  * code = $loinc#86188-0 "History of Occupation Industry"
  * valueCodeableConcept = http://terminology.hl7.org/CodeSystem/PHOccupationalDataForHealthODH#621610.008495 "Home nursing services"
