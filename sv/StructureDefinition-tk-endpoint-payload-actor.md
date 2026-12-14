# Aktör (payload actor) - Tjänstekatalogen v0.2.0

## Extension: Aktör (payload actor) 

**Context of Use**

**Usage info**

**Användningar:**

* Använd denna Extension: [Tjänstekatalogen Endpoint](StructureDefinition-tk-endpoint.md)
* Exempel för denna Extension: [Exempelregionens patientinformation enligt EU Health Data API](Endpoint-TKEndpointEuApiExample.md)
* Sökparametrar som använder denna Extension: [Endpoint: actor](SearchParameter-tk-endpoint-actor.md)

Du kan också kontrollera [användningar i FHIR IG-statistiken](https://packages2.fhir.org/xig/resource/inera.infra.tjanstekatalog|current/StructureDefinition/StructureDefinition-tk-endpoint-payload-actor.json)

### Formella vyer av extensioninnehåll

 [Beskrivningsdifferentialer, ögonblicksbilder och andra representationer](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Differentialtabell](#tabs-diff) 
*  [Ögonblicksbildstabell](#tabs-snap) 
*  [Statistik/referenser](#tabs-summ) 
*  [Alla](#tabs-all) 

Denna struktur är härledd från [Extension](http://hl7.org/fhir/R5/extensibility.html#Extension) 

#### Begränsningar

#### Begränsningar

Denna struktur är härledd från [Extension](http://hl7.org/fhir/R5/extensibility.html#Extension) 

 **Differentialvy** 

Denna struktur är härledd från [Extension](http://hl7.org/fhir/R5/extensibility.html#Extension) 

#### Begränsningar

 **Ögonblicksbildsvy** 

#### Begränsningar

Denna struktur är härledd från [Extension](http://hl7.org/fhir/R5/extensibility.html#Extension) 

 

Andra representationer av profilen: [CSV](../StructureDefinition-tk-endpoint-payload-actor.csv), [Excel](../StructureDefinition-tk-endpoint-payload-actor.xlsx), [Schematron](../StructureDefinition-tk-endpoint-payload-actor.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "tk-endpoint-payload-actor",
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/structuredefinition-type-characteristics",
    "valueCode" : "can-bind"
  }],
  "url" : "https://fhir.inera.se/ig/tjanstekatalog/StructureDefinition/tk-endpoint-payload-actor",
  "version" : "0.2.0",
  "name" : "TKEndpointPayloadActor",
  "title" : "Aktör (payload actor)",
  "status" : "draft",
  "date" : "2026-12-14T08:45:35+00:00",
  "publisher" : "Inera AB",
  "contact" : [{
    "name" : "Inera AB",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.inera.se"
    }]
  }],
  "description" : "Kanonisk URL med version (url|version) till den aktör i en interoperabilitetsspecifikation som API:et på denna nyttolast uppfyller, t.ex. en ActorDefinition eller en CapabilityStatement som beskriver aktören. Kan upprepas om API:et uppfyller flera aktörer. Se REQ-END-11.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "SE",
      "display" : "Sweden"
    }]
  }],
  "fhirVersion" : "5.0.0",
  "mapping" : [{
    "identity" : "rim",
    "uri" : "http://hl7.org/v3",
    "name" : "RIM Mapping"
  }],
  "kind" : "complex-type",
  "abstract" : false,
  "context" : [{
    "type" : "element",
    "expression" : "Endpoint.payload"
  }],
  "type" : "Extension",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Extension",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Extension",
      "path" : "Extension",
      "short" : "Aktör (payload actor)",
      "definition" : "Kanonisk URL med version (url|version) till den aktör i en interoperabilitetsspecifikation som API:et på denna nyttolast uppfyller, t.ex. en ActorDefinition eller en CapabilityStatement som beskriver aktören. Kan upprepas om API:et uppfyller flera aktörer. Se REQ-END-11."
    },
    {
      "id" : "Extension.extension",
      "path" : "Extension.extension",
      "max" : "0"
    },
    {
      "id" : "Extension.url",
      "path" : "Extension.url",
      "fixedUri" : "https://fhir.inera.se/ig/tjanstekatalog/StructureDefinition/tk-endpoint-payload-actor"
    },
    {
      "id" : "Extension.value[x]",
      "path" : "Extension.value[x]",
      "short" : "Kanonisk URL med version (url|version) till aktörens definition",
      "min" : 1,
      "type" : [{
        "code" : "canonical",
        "targetProfile" : ["http://hl7.org/fhir/StructureDefinition/ActorDefinition",
        "http://hl7.org/fhir/StructureDefinition/CapabilityStatement"]
      }],
      "constraint" : [{
        "key" : "tk-canonical-versioned",
        "severity" : "error",
        "human" : "Den kanoniska referensen anger version: url|version, t.ex. https://example.org/spec|1.0.0.",
        "expression" : "matches('^[^|]+[|][^|]+$')",
        "source" : "https://fhir.inera.se/ig/tjanstekatalog/StructureDefinition/tk-endpoint-payload-actor"
      }]
    }]
  }
}

```
