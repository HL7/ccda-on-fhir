Instance: Basic-ReferralReason
InstanceOf: Basic
Usage: #example
Description: "Generic conversion (D-doc-7 residual rule: act -> Basic) of the Reason for Referral act (Myra v9), an unrecognized section carried per the unmapped-sections rule. The unmapped-source extension carries the verbatim CDA fragment."
* meta.source = "urn:hl7ii:1.3.6.1.4.1.22812.3.2009316.3:3"
* extension
  * url = "http://hl7.org/fhir/us/ccda/StructureDefinition/unmapped-source"
  * valueAttachment
    * contentType = #text/xml
    * data = "PGFjdCBjbGFzc0NvZGU9IkFDVCIgbW9vZENvZGU9IkVWTiI+CiAgICAgICAgICAgICAgICAgICAgICAgIDx0ZW1wbGF0ZUlkIHJvb3Q9IjIuMTYuODQwLjEuMTEzODgzLjEwLjIwLjIyLjQuMTQwIiAvPgogICAgICAgICAgICAgICAgICAgICAgICAgICAgPGlkIHJvb3Q9IjY0MmUwNTFkLTgwYzYtNDM2MC1iYzdiLTcyYjcwNjgxNjY2MiIvPgogICAgICAgICAgICAgICAgICAgICAgICAgICAgPGNvZGUgY29kZT0iNDIzNDktMSIgY29kZVN5c3RlbT0iMi4xNi44NDAuMS4xMTM4ODMuNi4xIiBkaXNwbGF5TmFtZT0iUmVhc29uIGZvciByZWZlcnJhbCIvPgogICAgICAgICAgICAgICAgICAgICAgICAgICAgPHN0YXR1c0NvZGUgY29kZT0iYWN0aXZlIi8+CiAgICAgICAgICAgICAgICAgICAgICAgICAgICA8ZWZmZWN0aXZlVGltZSB2YWx1ZT0iMjAxNjA5MDgiLz4KICAgICAgICAgICAgICAgICAgICAgICAgPC9hY3Q+"
* identifier
  * system = "urn:ietf:rfc:3986"
  * value = "urn:uuid:642e051d-80c6-4360-bc7b-72b706816662"
* code = $loinc#42349-1 "Reason for referral (narrative)"
* subject = Reference(FHIR-Output-Patient)
