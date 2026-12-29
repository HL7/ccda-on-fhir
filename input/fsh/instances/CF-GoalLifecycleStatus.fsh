Instance: CF-GoalLifecycleStatus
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
* url = "http://hl7.org/fhir/us/ccda/ConceptMap/CF-GoalLifecycleStatus"
* name = "CCDAtoFHIRGoalLifecycleStatus"
* title = "C-CDA Goal Observation statusCode to FHIR Goal lifecycleStatus"
* description = "C-CDA Goal Observation statusCode (v3 ActStatus) to FHIR Goal lifecycleStatus. Relationship annotations carry the semantic reasoning where the v3 state hierarchy cannot (see row comments)."
* sourceUri = "http://cts.nlm.nih.gov/fhir/ValueSet/2.16.840.1.113883.1.11.15933"
* targetUri = "http://hl7.org/fhir/ValueSet/goal-status"
* group
  * source = "http://terminology.hl7.org/CodeSystem/v3-ActStatus|4.0.0"
  * target = "http://hl7.org/fhir/goal-status"
  * element[0]
    * code = #aborted
    * display = "aborted"
    * target
      * code = #cancelled
      * display = "Cancelled"
      * equivalence = #wider
      * comment = "FHIR Cancelled also receives v3 cancelled and obsolete."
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
      * comment = "FHIR Cancelled also receives v3 aborted and obsolete."
  * element[+]
    * code = #completed
    * display = "completed"
    * target
      * code = #completed
      * display = "Completed"
      * equivalence = #equivalent
  * element[+]
    * code = #held
    * display = "held"
    * target
      * code = #proposed
      * display = "Proposed"
      * equivalence = #wider
      * comment = "A held act has not yet activated; Proposed is the pre-active state asserted for it."
  * element[+]
    * code = #new
    * display = "new"
    * target
      * code = #proposed
      * display = "Proposed"
      * equivalence = #inexact
      * comment = "Every goal in the FHIR pre-active family (proposed, planned, accepted) has at minimum been proposed, so the assertion is always true, though possibly understated. The v3 hierarchy cannot express this entailment, so no containment direction is claimed."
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
      * comment = "Obsolete (superseded by a newer instance) has no FHIR lifecycle equivalent; semantically it is a flavor of cancellation."
  * element[+]
    * code = #suspended
    * display = "suspended"
    * target
      * code = #on-hold
      * display = "On Hold"
      * equivalence = #equivalent
