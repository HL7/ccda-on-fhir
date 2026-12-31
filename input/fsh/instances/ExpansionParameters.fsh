Instance: exp-params
InstanceOf: Parameters
Title: "Expansion Parameters (US SNOMED CT edition)"
Description: "Terminology expansion parameters for this IG: pins SNOMED CT to the US edition, so US-edition codes (e.g., Gravity SDOH intervention codes) validate without per-coding version pins. Referenced from sushi-config via path-expansion-params."
Usage: #definition
* parameter[0].name = "system-version"
* parameter[0].valueUri = "http://snomed.info/sct|http://snomed.info/sct/731000124108"
