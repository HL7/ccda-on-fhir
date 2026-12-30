Instance: Bundle-Transaction-CCD-Myra
InstanceOf: Bundle
Title: "CCD Transform Delivery Bundle Example (Myra Jones)"
Usage: #example
Description: "The delivery package produced by the transform operation (see OperationDefinition-ccda-transform): a transaction Bundle carrying the complete FHIR document bundle and the transform OperationOutcome. The transform Provenance travels INSIDE the document bundle (D-doc-3); the OperationOutcome travels outside it, here (D-doc-4) - observation about the document, not attested content. Reference elements inside the nested document bundle are never rewritten; identifier-based or stable-URL resolution applies."
* type = #transaction
* entry[0]
  * fullUrl = "urn:uuid:973c7e16-05dd-484f-a780-e80904fd8ff0"
  * resource = Bundle-CCD-Myra
  * request
    * method = #POST
    * url = "Bundle"
* entry[+]
  * fullUrl = "urn:uuid:a3f1c2d4-5e6b-4a7c-8d9e-0f1a2b3c4d5f"
  * resource = OperationOutcome-CCD-Myra-Transform
  * request
    * method = #POST
    * url = "OperationOutcome"
