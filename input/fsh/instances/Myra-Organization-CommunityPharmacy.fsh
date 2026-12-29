Instance: Myra-Organization-CommunityPharmacy
InstanceOf: Organization
Usage: #example
Description: "Shared Myra Jones persona instance: Community Pharmacy (dispensing organization for the medication dispense example)."
* meta.profile = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-organization"
* identifier
  * system = "http://hl7.org/fhir/sid/us-npi"
  * value = "6665554444"
* active = true
* name = "Community Pharmacy"
* telecom
  * system = #phone
  * value = "+1(555)555-2200"
  * use = #work
* address
  * line = "2200 Pharmacy Way"
  * city = "Portland"
  * state = "OR"
  * postalCode = "97005"
