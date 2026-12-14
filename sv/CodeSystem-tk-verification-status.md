# Verifieringsstatus (kodsystem) - Tjänstekatalogen v0.2.0

## CodeSystem: Verifieringsstatus (kodsystem) 

Detta kodsystem refereras i definitionen av följande värdemängder:

* [Verifieringsstatus (värdemängd)](ValueSet-tk-verification-status.md)

-------

 [Beskrivning av ovanstående tabell(er)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "tk-verification-status",
  "url" : "https://fhir.inera.se/ig/tjanstekatalog/CodeSystem/tk-verification-status",
  "version" : "0.2.0",
  "name" : "TKVerificationStatusCS",
  "title" : "Verifieringsstatus (kodsystem)",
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
  "description" : "Anger om uppgifterna i en post i tjänstekatalogen är verifierade. Samma koder som NDH:s NdhVerificationStatusCS. Preliminärt förslag: vad en verifiering omfattar och vem som gör den är inte fastställt.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "SE",
      "display" : "Sweden"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 3,
  "concept" : [{
    "code" : "complete",
    "display" : "Verifierad",
    "definition" : "Uppgifterna är verifierade."
  },
  {
    "code" : "incomplete",
    "display" : "Inte verifierad",
    "definition" : "Uppgifterna är inte verifierade, eller verifieringen är inte klar."
  },
  {
    "code" : "not-required",
    "display" : "Verifiering krävs inte",
    "definition" : "Uppgifterna behöver inte verifieras."
  }]
}

```
