Instance: Myra-PractitionerRole-Khan
InstanceOf: PractitionerRole
Usage: #example
Description: "Shared Myra Jones persona instance: Dr. Khan's role at Community Urgent Care. Per the IG's participation pattern (D-hdr-3), contact information is role-scoped and the work address rides a contained Location."
* meta.source = "urn:hl7ii:1.3.6.1.4.1.22812.3.2009316.3:3"
* meta.profile = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-practitionerrole"
* contained = KhanWorkLocation
* practitioner = Reference(Myra-Practitioner-Khan)
* organization = Reference(Myra-Organization-UrgentCare)
* code = http://nucc.org/provider-taxonomy#207R00000X "Internal Medicine Physician"
* telecom
  * system = #phone
  * value = "+1(555)555-1002"
  * use = #work
* location = Reference(KhanWorkLocation)

Instance: KhanWorkLocation
InstanceOf: Location
Usage: #inline
* name = "Community Urgent Care"
* address
  * line = "1004 Healthcare Dr."
  * city = "Portland"
  * state = "OR"
  * postalCode = "97005"
