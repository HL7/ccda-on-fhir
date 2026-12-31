Instance: Document-Encounter
InstanceOf: Encounter
Usage: #example
Description: "Supporting example instance (Encounter) referenced by the document profile examples."
* meta
  * versionId = "5"
  * lastUpdated = "2020-08-12T21:30:19.918+00:00"
  * source = "urn:hl7ii:2.16.840.1.113883.4.6:1144221847"
* status = #finished
* class = $v3-ActCode#AMB "ambulatory"
* type = $cpt#99211
  * text = "Office Visit"
* subject = Reference(Document-Patient)
* period
  * start = "2015-11-01T17:00:14-05:00"
  * end = "2015-11-01T18:00:14-05:00"
