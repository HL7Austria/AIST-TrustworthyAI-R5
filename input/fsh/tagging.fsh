Profile: TrustAIData
Parent: Resource
Id: trust-ai-data
Title: "Trust AI Data"
Description: """
A resource-independent profile indicating that an AI system was
involved in generating, reporting, assisting with, or asserting
the content of a FHIR resource.

This profile is intended as a common validation and documentation
pattern across different FHIR resource types.
"""

* meta.security 1..* MS
* meta.security ^requirements = "AI Act Art. 50(2) | Machine-Readable Marking of AI-Generated Output (LAW-09) | 1..*: holds the aiInvolvement slice; other security labels remain allowed"

* meta.security ^slicing.discriminator.type = #value
* meta.security ^slicing.discriminator.path = "system"
* meta.security ^slicing.rules = #open

* meta.security contains
    aiInvolvement 1..* MS

* meta.security[aiInvolvement].system =
    "http://example.org/fhir/trust-ai-transparency/CodeSystem/trust-ai-involvement-cs"

* meta.security[aiInvolvement] from TrustAIInvolvementVS (required)
* meta.security[aiInvolvement] ^binding.description = "Required: the codes are defined by this IG. The binding is required so that the marking of AI-generated output (AI Act Art. 50(2)) stays unambiguous and machine-readable."

* meta.security[aiInvolvement] ^short =
    "Indicates how an AI system was involved in the resource content"
// LAW-09 (AI Act Art. 50(2) | AI-Generated Output Marking)
* meta.security[aiInvolvement] ^requirements = "AI Act Art. 50(2) | Machine-Readable Marking of AI-Generated Output (LAW-09) | 1..*: at least one code that states how the AI was involved, so that the content is detectable as AI-generated"