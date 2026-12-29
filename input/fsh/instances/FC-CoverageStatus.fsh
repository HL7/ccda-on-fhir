Instance: FC-CoverageStatus
InstanceOf: ConceptMap
Usage: #definition
* extension
  * url = "http://hl7.org/fhir/StructureDefinition/structuredefinition-wg"
  * valueCode = #cgp
* version = "4.0.1"
* status = #active
* experimental = false
* publisher = "HL7 International"
* contact
  * name = "HL7 International"
  * telecom[0]
    * system = #phone
    * value = "+1 734 677 7777"
  * telecom[+]
    * system = #fax
    * value = "+1 734 677 6622"
  * telecom[+]
    * system = #email
    * value = "info@hl7.org"
* url = "http://hl7.org/fhir/us/ccda/ConceptMap/FC-CoverageStatus"
* name = "FHIRtoCCDACoverageStatus"
* title = "FHIR Coverage status to C-CDA Policy Activity statusCode"
* description = "FHIR Coverage status to C-CDA Policy Activity statusCode (v3 ActStatus). Row comments carry the semantic reasoning where the vocabularies diverge."
* sourceUri = "http://hl7.org/fhir/ValueSet/fm-status"
* targetUri = "http://terminology.hl7.org/ValueSet/v3-ActStatus"
* group
  * source = "http://hl7.org/fhir/fm-status"
  * target = "http://terminology.hl7.org/CodeSystem/v3-ActStatus|4.0.0"
  * element[0]
    * code = #active
    * display = "Active"
    * target
      * code = #active
      * display = "active"
      * equivalence = #equivalent
  * element[+]
    * code = #cancelled
    * display = "Cancelled"
    * target
      * code = #cancelled
      * display = "cancelled"
      * equivalence = #inexact
      * comment = "FHIR cancelled absorbs v3 aborted, completed, and obsolete on the way in; v3 cancelled is one of several states it may have come from. No containment direction is claimed."
  * element[+]
    * code = #draft
    * display = "Draft"
    * target
      * code = #new
      * display = "new"
      * equivalence = #inexact
      * comment = "Draft absorbs v3 held, new, and suspended; new is chosen as the entry state. No containment direction is claimed."
  * element[+]
    * code = #entered-in-error
    * display = "Entered in Error"
    * target
      * code = #nullified
      * display = "nullified"
      * equivalence = #equivalent
