Instance: Document-Organization-1
InstanceOf: Organization
Usage: #example
Description: "Supporting example instance (Organization 1) referenced by the document profile examples."
* meta.source = "urn:hl7ii:1.3.6.1.4.1.22812.3.2009316.3:3"
* meta
  * versionId = "6"
  * lastUpdated = "2020-08-12T21:30:18.994+00:00"
  * profile = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-organization"
* identifier
  * system = "http://hl7.org/fhir/sid/us-npi"
  * value = "1144221847"
* active = true
* type = $organization-type#prov "Healthcare Provider"
* name = "Acme Labs"
* telecom[0]
  * system = #phone
  * value = "(+1) 734-677-7777"
* telecom[+]
  * system = #email
  * value = "hq@acme.org"
* address
  * line = "3300 Washtenaw Avenue, Suite 227"
  * city = "Amherst"
  * state = "MA"
  * postalCode = "01002"
  * country = "USA"
