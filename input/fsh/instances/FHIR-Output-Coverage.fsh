Instance: FHIR-Output-Coverage
InstanceOf: Coverage
Usage: #example
Description: "FHIR resource produced by the CDA-to-FHIR mapping example for the Policy Activity (Myra Jones v9 Payers section, Medicare). status is active per the date rule: the template fixes Policy Activity statusCode to completed, so status derives from the COV participant's time range (past period = cancelled, current = active, future = draft; here an open period from 2010-01-01). The member id populates the US Core memberid identifier slice (type MB) and subscriberId; the Coverage Activity's group id populates a plain identifier and a Coverage.class whose type is unknown (data-absent-reason) because C-CDA cannot distinguish group from plan ids (D-cov-2); the Coverage Activity effectiveTime rides the coverage-verified-date extension (D-cov-1)."
* meta.source = "urn:hl7ii:1.3.6.1.4.1.22812.3.2009316.3:3"
* meta.profile = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-coverage"
* extension
  * url = "http://hl7.org/fhir/us/ccda/StructureDefinition/coverage-verified-date"
  * valueDateTime = "2016-10-03"
* identifier[0]
  * type = $v2-0203#MB "Member Number"
  * system = "urn:oid:2.16.840.1.113883.4.6"
  * value = "1EG4-TE5-MK72"
* identifier[+]
  * system = "urn:uuid:13f64113-f22f-42d6-89cc-4e5839ab7181"
  * value = "GRP-98765"
* status = #active
* type = urn:oid:2.16.840.1.113883.3.221.5#1 "MEDICARE"
* policyHolder = Reference(FHIR-Output-Patient)
* subscriber = Reference(FHIR-Output-Patient)
* subscriberId = "1EG4-TE5-MK72"
* beneficiary = Reference(FHIR-Output-Patient)
* relationship = http://terminology.hl7.org/CodeSystem/subscriber-relationship#self "Self"
* period.start = "2010-01-01"
* payor = Reference(Myra-Organization-CMS) "Centers for Medicare and Medicaid Services"
* class
  * type = http://terminology.hl7.org/CodeSystem/data-absent-reason#unknown "Unknown"
  * value = "GRP-98765"
