Instance: FC-GoalLifecycleStatus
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
* url = "http://hl7.org/fhir/us/ccda/ConceptMap/FC-GoalLifecycleStatus"
* name = "FHIRtoCCDAGoalLifecycleStatus"
* title = "FHIR Goal lifecycleStatus to C-CDA Goal Observation statusCode"
* description = "FHIR Goal lifecycleStatus to C-CDA Goal Observation statusCode (v3 ActStatus). Relationship annotations carry the semantic reasoning where the v3 state hierarchy cannot (see row comments)."
* sourceUri = "http://hl7.org/fhir/ValueSet/goal-status"
* targetUri = "http://cts.nlm.nih.gov/fhir/ValueSet/2.16.840.1.113883.1.11.15933"
* group
  * source = "http://hl7.org/fhir/goal-status"
  * target = "http://terminology.hl7.org/CodeSystem/v3-ActStatus|4.0.0"
  * element[0]
    * code = #accepted
    * display = "Accepted"
    * target
      * code = #new
      * display = "new"
      * equivalence = #wider
      * comment = "v3 new covers the whole FHIR pre-active family."
  * element[+]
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
      * comment = "FHIR Cancelled also absorbs v3 aborted and obsolete; semantically obsolete is a flavor of cancellation, but v3 treats them as sibling states, so no containment direction is claimed."
  * element[+]
    * code = #completed
    * display = "Completed"
    * target
      * code = #completed
      * display = "completed"
      * equivalence = #equivalent
  * element[+]
    * code = #entered-in-error
    * display = "Entered in Error"
    * target
      * code = #nullified
      * display = "nullified"
      * equivalence = #equivalent
  * element[+]
    * code = #on-hold
    * display = "On Hold"
    * target
      * code = #suspended
      * display = "suspended"
      * equivalence = #equivalent
  * element[+]
    * code = #planned
    * display = "Planned"
    * target
      * code = #new
      * display = "new"
      * equivalence = #wider
      * comment = "v3 new covers the whole FHIR pre-active family."
  * element[+]
    * code = #proposed
    * display = "Proposed"
    * target
      * code = #new
      * display = "new"
      * equivalence = #wider
      * comment = "v3 new covers the whole FHIR pre-active family."
  * element[+]
    * code = #rejected
    * display = "Rejected"
    * target
      * code = #cancelled
      * display = "cancelled"
      * equivalence = #wider
      * comment = "v3 has no rejection state; cancelled is the terminal pre-active exit."
