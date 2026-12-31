Instance: FHIR-Output-CarePlan
InstanceOf: us-core-careplan
Usage: #example
// InstanceOf names the US Core profile directly: this IG's own "CarePlan"
// artifact is the Composition-based document profile, and the bare name
// resolves to it (SUSHI prefers local names).
Description: "FHIR resource produced by the CDA-to-FHIR mapping example for the Assessment Section narrative (Myra Jones v9). The narrative is the payload (text.status = additional: sourced from the document, not generated from structured data); status is unknown by design (the source asserts none); intent is plan; category is US Core's fixed assess-plan. See the Assessment & Plan map page."
* text
  * status = #additional
  * div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>69-year-old woman seen for follow-up of chronic conditions.</p><ul><li>Asthma: symptom control improved on albuterol/ipratropium combination inhaler; continue current regimen and overdose precautions.</li><li>Obesity: BMI 32.4; weight-loss goal in place. Encourage diet and activity; reassess at next visit.</li><li>Food insecurity: screened at risk (Hunger Vital Sign); referred to food pantry program and goal of food security established.</li><li>Tobacco use: current every day smoker; cessation counseling offered, patient contemplating.</li><li>Pneumonia (2012): resolved; no residual findings on imaging.</li><li>Preventive: influenza vaccination current; hepatitis B declined; fall risk low (Morse 25).</li></ul></div>"
* status = #unknown
* intent = #plan
* category = http://hl7.org/fhir/us/core/CodeSystem/careplan-category#assess-plan
* subject = Reference(FHIR-Output-Patient)
* description = "69-year-old woman seen for follow-up of chronic conditions."
