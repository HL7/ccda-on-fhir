Instance: FHIR-Output-MedicationDispense
InstanceOf: MedicationDispense
Usage: #example
Description: "FHIR resource produced by the CDA-to-FHIR mapping example for the Medication Dispense (Myra Jones v9, supply EVN under the albuterol Medication Activity). status per ConceptMap CF-MedicationDispenseStatus (completed -> completed); the containing Medication Activity's MedicationRequest is the authorizing prescription; repeatNumber is not mapped (each fill is its own MedicationDispense)."
* meta.source = "urn:hl7ii:1.3.6.1.4.1.22812.3.2009316.3:3"
* meta.profile = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-medicationdispense"
* identifier
  * system = "urn:ietf:rfc:3986"
  * value = "urn:uuid:4b12f7e0-2a9c-4d5e-8f3b-6c7d8e9f0a1b"
* status = #completed
* medicationReference = Reference(FHIR-Output-Medication)
* subject = Reference(FHIR-Output-Patient)
* performer.actor = Reference(Myra-Organization-CommunityPharmacy) "Community Pharmacy"
* authorizingPrescription = Reference(FHIR-Output-MedicationRequest)
* quantity.value = 1
* whenHandedOver = "2013-09-11"
