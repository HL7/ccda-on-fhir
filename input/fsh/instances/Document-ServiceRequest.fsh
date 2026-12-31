Instance: Document-ServiceRequest
InstanceOf: ServiceRequest
Usage: #example
Description: "Supporting example instance (ServiceRequest) referenced by the document profile examples."
* meta
  * versionId = "2"
  * lastUpdated = "2020-08-12T19:18:12.918+00:00"
  * source = "urn:hl7ii:2.16.840.1.113883.4.6:1144221847"
* status = #completed
* intent = #order
* code = $sct#73761001 "Colonoscopy (procedure)"
  * text = "Colonoscopy"
* subject = Reference(Document-Patient)
* requester = Reference(Document-PractitionerRole) "Dr. Brenda Jennings Richard"
* performer = Reference(Document-PractitionerRole) "Dr. Brenda Jennings Richard"
