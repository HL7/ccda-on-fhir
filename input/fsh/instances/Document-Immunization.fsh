Instance: Document-Immunization
InstanceOf: Immunization
Usage: #example
Description: "Supporting example instance (Immunization) referenced by the document profile examples."
* meta
  * versionId = "4"
  * lastUpdated = "2020-08-12T19:18:13.351+00:00"
  * source = "urn:hl7ii:2.16.840.1.113883.4.6:1144221847"
  * profile = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-immunization"
* status = #completed
* vaccineCode = $cvx#158 "influenza, injectable, quadrivalent, contains preservative"
* patient = Reference(Document-Patient) "Amy Shaw"
* occurrenceDateTime = "2016-01-08"
* primarySource = false
