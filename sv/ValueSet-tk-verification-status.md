# Verifieringsstatus (värdemängd) - Tjänstekatalogen v0.2.0

## ValueSet: Verifieringsstatus (värdemängd) 

 **References** 

* [Verifieringsstatus för ändpunkt](StructureDefinition-tk-endpoint-verification-status.md)

### Logisk definition (CLD)

 

### Expansion

-------

 [Beskrivning av ovanstående tabell(er)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "tk-verification-status",
  "url" : "https://fhir.inera.se/ig/tjanstekatalog/ValueSet/tk-verification-status",
  "version" : "0.2.0",
  "name" : "TKVerificationStatusVS",
  "title" : "Verifieringsstatus (värdemängd)",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-12-14T08:45:35+00:00",
  "publisher" : "Inera AB",
  "contact" : [{
    "name" : "Inera AB",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.inera.se"
    }]
  }],
  "description" : "Värden för verifieringsstatus. Extensible-bindning: använd en kod härifrån när någon passar.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "SE",
      "display" : "Sweden"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "https://fhir.inera.se/ig/tjanstekatalog/CodeSystem/tk-verification-status"
    }]
  }
}

```
