Instance: CF-CoverageStatus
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
* url = "http://hl7.org/fhir/us/ccda/ConceptMap/CF-CoverageStatus"
* name = "CCDAtoFHIRCoverageStatus"
* title = "C-CDA Policy Activity statusCode to FHIR Coverage status"
* description = "C-CDA Policy Activity statusCode (v3 ActStatus) to FHIR Coverage status. The Coverage Activity statusCode (fixed completed) is record boilerplate and is not the source. Row comments carry the semantic reasoning where the vocabularies diverge."
* sourceUri = "http://terminology.hl7.org/ValueSet/v3-ActStatus"
* targetUri = "http://hl7.org/fhir/ValueSet/fm-status"
* group
  * source = "http://terminology.hl7.org/CodeSystem/v3-ActStatus|4.0.0"
  * target = "http://hl7.org/fhir/fm-status"
  * element[0]
    * code = #aborted
    * display = "aborted"
    * target
      * code = #cancelled
      * display = "Cancelled"
      * equivalence = #wider
      * comment = "FHIR cancelled also receives v3 cancelled, completed, and obsolete."
  * element[+]
    * code = #active
    * display = "active"
    * target
      * code = #active
      * display = "Active"
      * equivalence = #equivalent
  * element[+]
    * code = #cancelled
    * display = "cancelled"
    * target
      * code = #cancelled
      * display = "Cancelled"
      * equivalence = #wider
      * comment = "FHIR cancelled also receives v3 aborted, completed, and obsolete."
  * element[+]
    * code = #completed
    * display = "completed"
    * target
      * code = #cancelled
      * display = "Cancelled"
      * equivalence = #wider
      * comment = "The financial-resource-status vocabulary has no expired/completed value, so coverage that ended normally also lands on cancelled."
  * element[+]
    * code = #held
    * display = "held"
    * target
      * code = #draft
      * display = "Draft"
      * equivalence = #wider
      * comment = "Pre-active state; draft also receives v3 new."
  * element[+]
    * code = #new
    * display = "new"
    * target
      * code = #draft
      * display = "Draft"
      * equivalence = #wider
      * comment = "Pre-active state; draft also receives v3 held."
  * element[+]
    * code = #nullified
    * display = "nullified"
    * target
      * code = #entered-in-error
      * display = "Entered in Error"
      * equivalence = #equivalent
  * element[+]
    * code = #obsolete
    * display = "obsolete"
    * target
      * code = #cancelled
      * display = "Cancelled"
      * equivalence = #wider
      * comment = "Obsolete (superseded by a newer instance) has no financial-status equivalent; semantically a flavor of cancellation."
  * element[+]
    * code = #suspended
    * display = "suspended"
    * target
      * code = #draft
      * display = "Draft"
      * equivalence = #inexact
      * comment = "FHIR has no suspended status. Suspended coverage was in force and is paused; draft never was. Draft is chosen as the least-wrong reading: not presently in force, may become so. No containment direction is claimed."
