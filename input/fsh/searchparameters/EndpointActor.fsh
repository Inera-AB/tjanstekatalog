// "Which endpoints play actor X" — the actor counterpart of
// tk-endpoint-implements (REQ-SRCH-4), on the TKEndpointPayloadActor
// extension. Type `reference` for the same reason as `implements`: the value
// is a canonical, so a bare URL matches every version and `url|version`
// only that version (REQ-SRCH-6).
Instance: TKEndpointActor
InstanceOf: SearchParameter
Usage: #definition
Title: "Endpoint: actor (aktör i en interoperabilitetsspecifikation)"
Description: "Söker fram de Endpoint-resurser vars nyttolast (Endpoint.payload) uppfyller en angiven aktör, dvs. vars TKEndpointPayloadActor-extension namnger den angivna kanoniska URL:en. Se REQ-SRCH-10."

* id = "tk-endpoint-actor"
* url = "https://fhir.inera.se/ig/tjanstekatalog/SearchParameter/tk-endpoint-actor"
* version = "0.1.0"
* name = "TKEndpointActor"
* title = "Endpoint: actor"
* status = #draft
* experimental = true
* date = "2026-12-09"
* publisher = "Inera AB"
* contact.name = "Inera AB"
* contact.telecom.system = #url
* contact.telecom.value = "https://www.inera.se"
* description = "Söker fram de Endpoint-resurser vars nyttolast (Endpoint.payload) uppfyller en angiven aktör i en interoperabilitetsspecifikation, dvs. vars TKEndpointPayloadActor-extension (payload.extension) namnger den angivna kanoniska URL:en (en ActorDefinition eller en CapabilityStatement som beskriver aktören). Värdet anges som kanonisk URL, som matchar alla versioner, eller som `url|version`, som bara matchar den angivna versionen. Se REQ-SRCH-6 och REQ-SRCH-10."
* jurisdiction = urn:iso:std:iso:3166#SE "Sweden"
* code = #actor
* base[0] = #Endpoint
* type = #reference
* expression = "Endpoint.payload.extension('https://fhir.inera.se/ig/tjanstekatalog/StructureDefinition/tk-endpoint-payload-actor').value"
* processingMode = #normal
* target[0] = #ActorDefinition
* target[+] = #CapabilityStatement
* multipleOr = true
* multipleAnd = false
