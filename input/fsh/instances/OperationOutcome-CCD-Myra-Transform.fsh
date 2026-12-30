Instance: OperationOutcome-CCD-Myra-Transform
InstanceOf: OperationOutcome
Usage: #example
Description: "The transform OperationOutcome for the Myra Jones CCD example: one issue per unmapped or lossy event, per the Unmapped Content rules (D-doc-7). It travels OUTSIDE the document bundle, alongside it in the delivery (transaction) bundle - observation about the document, not attested content. severity: information = clean generic conversion; warning = lossy; error = dropped. expression = output-side FHIRPath; diagnostics = source CDA XPath. Issues coded 'informational' with details beginning 'Not materialized' account for mapped entries this illustrative output does not instantiate - nothing is silently absent."
* issue[0]
  * severity = #information
  * code = #not-supported
  * details.text = "Health Concern Act (asthma) converted generically: act -> Basic with the verbatim source fragment (Health Concerns domain awaits conversion)"
  * expression = "Bundle.entry.resource.ofType(Basic).where(code.coding.code='75310-3')"
  * diagnostics = "/ClinicalDocument/component/structuredBody/component/section[code/@code='75310-3']/entry/act"
* issue[+]
  * severity = #information
  * code = #not-supported
  * details.text = "Reason for Referral act converted generically: act -> Basic; the unrecognized section is carried as its own Composition.section"
  * expression = "Bundle.entry.resource.ofType(Basic).where(code.coding.code='42349-1')"
  * diagnostics = "/ClinicalDocument/component/structuredBody/component/section[code/@code='42349-1']/entry/act"
* issue[+]
  * severity = #information
  * code = #not-supported
  * details.text = "Drug Monitoring Act converted generically (act -> Basic); its containment in the Medication Activity is flattened - the fragment carries it verbatim"
  * expression = "Bundle.entry.resource.ofType(Basic).where(code.coding.code='395170001')"
  * diagnostics = "/ClinicalDocument//substanceAdministration[id/@root='cdbd33f0-6cde-11db-9fe1-0800200c9a66']/entryRelationship/act[templateId/@root='2.16.840.1.113883.10.20.22.4.123']"
* issue[+]
  * severity = #information
  * code = #not-supported
  * details.text = "Prognosis observation (nested under the pneumonia problem) converted generically: observation -> Observation (ballot question Q-7)"
  * expression = "Bundle.entry.resource.ofType(Observation).where(code.coding.code='75328-5')"
  * diagnostics = "/ClinicalDocument//observation[id/@root='2097c709-291b-4a0f-bef9-ad9b23b3bb43']"
* issue[+]
  * severity = #information
  * code = #not-supported
  * details.text = "Patient Priority Preference observation converted generically: observation -> Observation (ballot question Q-7)"
  * expression = "Bundle.entry.resource.ofType(Observation).where(code.coding.code='225773000')"
  * diagnostics = "/ClinicalDocument//observation[id/@root='7d66f448-ba82-4291-a9da-9e5db5e58803']"
* issue[+]
  * severity = #information
  * code = #not-supported
  * details.text = "Age-at-onset observation converted generically; Condition has no slot for it, so the sub-entry stands alone (flattened containment; ballot question Q-7)"
  * expression = "Bundle.entry.resource.ofType(Observation).where(code.coding.code='445518008')"
  * diagnostics = "/ClinicalDocument//observation[id/@root='545069300001']//observation[code/@code='445518008']"
* issue[+]
  * severity = #error
  * code = #not-supported
  * details.text = "Authorization Activity (prior authorization, promised colonoscopy) dropped: outside the USCDI Coverage scope by design (D-cov-2); available in the section narrative"
  * diagnostics = "/ClinicalDocument//act[templateId/@root='2.16.840.1.113883.10.20.1.19']"
* issue[+]
  * severity = #warning
  * code = #not-supported
  * details.text = "dataEnterer participation has no decided Composition carrier yet (see decision log); the person is identifiable from the source"
  * diagnostics = "/ClinicalDocument/dataEnterer"
* issue[+]
  * severity = #warning
  * code = #not-supported
  * details.text = "informant participation has no decided Composition carrier yet (see decision log)"
  * diagnostics = "/ClinicalDocument/informant"
* issue[+]
  * severity = #warning
  * code = #informational
  * details.text = "Vital Signs organizer partially materialized: heart rate only; blood pressure and remaining panel members not instantiated in this illustrative output"
  * expression = "Bundle.entry.resource.ofType(Observation).where(code.coding.code='8867-4')"
  * diagnostics = "/ClinicalDocument//section[code/@code='8716-3']/entry/organizer"
* issue[+]
  * severity = #information
  * code = #informational
  * details.text = "Not materialized in this illustrative output (maps exist): negated peanut allergy and active eggplant allergy (Allergies); obesity and acute pharyngitis problems; bevacizumab Medication Activity and its supply order; refused hepatitis B immunization; exercise stress test procedure; consultation Note Activity (DocumentReference); social-history extension entries (gender identity, sexual orientation, sex parameter for clinical use, tribal affiliation, alcohol use)"
  * diagnostics = "/ClinicalDocument/component/structuredBody"
