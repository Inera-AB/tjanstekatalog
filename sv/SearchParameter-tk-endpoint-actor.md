# Endpoint: actor (aktör i en interoperabilitetsspecifikation) - Tjänstekatalogen v0.2.0

## SearchParameter: Endpoint: actor (aktör i en interoperabilitetsspecifikation) (Experimentell) 



## Resource Content

```json
{
  "resourceType" : "SearchParameter",
  "id" : "tk-endpoint-actor",
  "url" : "https://fhir.inera.se/ig/tjanstekatalog/SearchParameter/tk-endpoint-actor",
  "version" : "0.2.0",
  "name" : "TKEndpointActor",
  "title" : "Endpoint: actor",
  "status" : "draft",
  "experimental" : true,
  "date" : "2026-12-09",
  "publisher" : "Inera AB",
  "contact" : [{
    "name" : "Inera AB",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.inera.se"
    }]
  }],
  "description" : "Söker fram de Endpoint-resurser vars nyttolast (Endpoint.payload) uppfyller en angiven aktör i en interoperabilitetsspecifikation, dvs. vars TKEndpointPayloadActor-extension (payload.extension) namnger den angivna kanoniska URL:en (en ActorDefinition eller en CapabilityStatement som beskriver aktören). Värdet anges som kanonisk URL, som matchar alla versioner, eller som `url|version`, som bara matchar den angivna versionen. Se REQ-SRCH-6 och REQ-SRCH-10.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "SE",
      "display" : "Sweden"
    }]
  }],
  "code" : "actor",
  "base" : ["Endpoint"],
  "type" : "reference",
  "expression" : "Endpoint.payload.extension('https://fhir.inera.se/ig/tjanstekatalog/StructureDefinition/tk-endpoint-payload-actor').value",
  "processingMode" : "normal",
  "target" : ["ActorDefinition", "CapabilityStatement"],
  "multipleOr" : true,
  "multipleAnd" : false
}

```
