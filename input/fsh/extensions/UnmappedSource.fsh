Extension: UnmappedSource
Id: unmapped-source
Title: "Unmapped Source Fragment"
Description: "The verbatim C-CDA fragment (as text/xml, base64) from which a generically converted resource was produced, carried when the content has no decided map (D-doc-7). Unmapped means un-modeled: fidelity is preserved by carriage rather than by remodeling the RIM in extensions, and queryability of the fragment's contents is explicitly not promised. The companion OperationOutcome issue points at the resource carrying this extension."
Context: Basic
Context: Observation
Context: Procedure
Context: Encounter
Context: MedicationRequest
Context: MedicationDispense
Context: SupplyRequest
* ^status = #active
* ^jurisdiction = urn:iso:std:iso:3166#US
* value[x] only Attachment
* value[x] 1..1
