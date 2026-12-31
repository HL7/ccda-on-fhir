Instance: Myra-PractitionerRole-Reader
InstanceOf: PractitionerRole
Usage: #example
Description: "Shared Myra Jones persona instance: Dr. Reader's role at Portland Imaging Associates."
* meta.source = "urn:hl7ii:1.3.6.1.4.1.22812.3.2009316.3:3"
* meta.profile = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-practitionerrole"
* practitioner = Reference(Myra-Practitioner-Reader)
* organization = Reference(Myra-Organization-PortlandImaging)
* code = http://nucc.org/provider-taxonomy#2085R0202X "Diagnostic Radiology Physician"
* telecom
  * system = #phone
  * value = "+1(555)555-3030"
  * use = #work
