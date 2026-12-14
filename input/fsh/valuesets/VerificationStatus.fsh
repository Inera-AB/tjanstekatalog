// Verifieringsstatus för poster i tjänstekatalogen. Samma koder som NDH:s
// NdhVerificationStatusCS (http://hl7.org/fhir/us/ndh/CodeSystem/NdhVerificationStatusCS).
// NDH är en R4-IG för USA och är inte ett beroende till denna IG; därför
// ett eget kodsystem med samma koder. Se REQ-END-10.

CodeSystem: TKVerificationStatusCS
Id: tk-verification-status
Title: "Verifieringsstatus (kodsystem)"
Description: "Anger om uppgifterna i en post i tjänstekatalogen är verifierade. Samma koder som NDH:s NdhVerificationStatusCS. Preliminärt förslag: vad en verifiering omfattar och vem som gör den är inte fastställt."
* ^status = #draft
* ^experimental = false
* ^caseSensitive = true
* #complete "Verifierad" "Uppgifterna är verifierade."
* #incomplete "Inte verifierad" "Uppgifterna är inte verifierade, eller verifieringen är inte klar."
* #not-required "Verifiering krävs inte" "Uppgifterna behöver inte verifieras."

ValueSet: TKVerificationStatusVS
Id: tk-verification-status
Title: "Verifieringsstatus (värdemängd)"
Description: "Värden för verifieringsstatus. Extensible-bindning: använd en kod härifrån när någon passar."
* ^status = #draft
* ^experimental = false
* include codes from system TKVerificationStatusCS
