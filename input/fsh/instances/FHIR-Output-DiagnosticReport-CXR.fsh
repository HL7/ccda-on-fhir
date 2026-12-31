Instance: FHIR-Output-DiagnosticReport-CXR
InstanceOf: DiagnosticReport
Usage: #example
Description: "FHIR resource produced by the CDA-to-FHIR mapping example for the imaging result organizer (Myra Jones v9 chest X-ray). The radiology-domain organizer code routes to the Report and Note Exchange profile: the USCDI Diagnostic Imaging Test element is DiagnosticReport.code and the Report element is the narrative carried in presentedForm. Organizer author time maps to issued and the full author to performer (native-first, D-hdr-8)."
* meta.source = "urn:hl7ii:1.3.6.1.4.1.22812.3.2009316.3:3"
* meta.profile = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-diagnosticreport-note"
* identifier
  * system = "urn:ietf:rfc:3986"
  * value = "urn:uuid:3a7e9c5b-1d2f-4a8e-b6c0-4f5a6b7c8d9e"
* status = #final
* category = $loinc#LP29684-5 "Radiology"
* code = $loinc#36643-5 "XR Chest 2 Views"
* subject = Reference(FHIR-Output-Patient)
* effectiveDateTime = "2012-08-06"
* issued = "2012-08-06T14:30:00-08:00"
* performer = Reference(Myra-PractitionerRole-Reader) "Raymond Reader, MD"
* presentedForm
  * contentType = #text/plain
  * data = "Rm9jYWwgY29uc29saWRhdGlvbiBpbiB0aGUgcmlnaHQgbG93ZXIgbG9iZSBjb25zaXN0ZW50IHdpdGggcG5ldW1vbmlhLiBObyBwbGV1cmFsIGVmZnVzaW9uIG9yIHBuZXVtb3Rob3JheC4gU3RhYmxlIGNhcmRpb21lZGlhc3RpbmFsIHNpbGhvdWV0dGUu"
  * title = "XR Chest 2 Views - narrative report"
