Extension: CareTeamMemberStatus
Id: careteam-member-status
Title: "Care Team Member Status"
Description: "The status of an individual member's participation in a care team, as asserted by the source (CDA Care Team Member Act statusCode). FHIR's CareTeam.participant has no status element: an open participant.period implies current membership, but that is weaker than the source's explicit assertion. Neither the core extensions nor US Core define a participant-level status, so this guide defines one. The value carries the CDA statusCode as a v3 ActStatus coding (e.g., active, completed, suspended, aborted)."
Context: CareTeam.participant
* ^status = #active
* ^jurisdiction = urn:iso:std:iso:3166#US
* value[x] only CodeableConcept
* value[x] 1..1
* value[x] from http://terminology.hl7.org/ValueSet/v3-ActStatus (required)
