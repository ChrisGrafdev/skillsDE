---
name: handoff-de
description: Verdichtet das laufende Gespräch zu einem Übergabedokument, an dem ein anderer Agent anknüpfen kann.
argument-hint: "Wofür wird die nächste Sitzung genutzt?"
disable-model-invocation: true
---

Schreib ein Übergabedokument, das das laufende Gespräch zusammenfasst, damit ein frischer Agent die Arbeit fortsetzen kann. Speichere es im temporären Verzeichnis des Betriebssystems — nicht im aktuellen Arbeitsbereich.

Nimm einen Abschnitt „Empfohlene Skills" in das Dokument auf, der die Skills vorschlägt, die der Agent aufrufen sollte.

Wiederhole keine Inhalte, die bereits in anderen Artefakten festgehalten sind (Specs, Pläne, ADRs, Issues, Commits, Diffs). Verweise stattdessen per Pfad oder URL darauf.

Schwärze alle sensiblen Informationen, etwa API-Schlüssel, Passwörter oder personenbezogene Daten.

Hat der Nutzer Argumente übergeben, behandle sie als Beschreibung dessen, worauf sich die nächste Sitzung konzentrieren wird, und richte das Dokument daran aus.
