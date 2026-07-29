---
name: to-spec-de
description: Macht aus dem laufenden Gespräch eine Spec und veröffentlicht sie im Issue-Tracker des Projekts — kein Interview, nur die Synthese dessen, was ihr bereits besprochen habt.
disable-model-invocation: true
---

Dieser Skill nimmt den Kontext des laufenden Gesprächs und das Verständnis der Codebase und erzeugt daraus eine Spec (dieses Dokument ist dir vielleicht als PRD geläufig). Interviewe den Nutzer NICHT — synthetisiere nur, was du ohnehin schon weißt.

Der Issue-Tracker und das Vokabular der Triage-Labels sollten dir bereitgestellt worden sein — führe sonst `/setup-matt-pocock-skills-de` aus.

## Ablauf

1. Erkunde das Repo, um den aktuellen Stand der Codebase zu verstehen, falls noch nicht geschehen. Nutze durchgängig das Vokabular des Domänen-Glossars des Projekts und respektiere alle ADRs in dem Bereich, den du anfasst.

2. Skizziere die Nähte, an denen du das Feature testen wirst. Bestehende Nähte sind neuen vorzuziehen. Nimm die höchstmögliche Naht. Sind neue Nähte nötig, schlage sie an der höchsten Stelle vor, die du erreichst. Je weniger Nähte über die Codebase verteilt, desto besser — die ideale Zahl ist eins.

Vergewissere dich beim Nutzer, dass diese Nähte seinen Erwartungen entsprechen.

3. Schreibe die Spec nach der Vorlage unten und veröffentliche sie anschließend im Issue-Tracker des Projekts. Vergib das Triage-Label `ready-for-agent` — weitere Triage ist nicht nötig.

<spec-template>

## Problemstellung

Das Problem, das der Nutzer hat, aus Sicht des Nutzers.

## Lösung

Die Lösung des Problems, aus Sicht des Nutzers.

## User Stories

Eine LANGE, nummerierte Liste von User Stories. Jede User Story hat das Format:

1. Als <Akteur> möchte ich <Feature>, damit <Nutzen>

<user-story-example>
1. Als Mobile-Banking-Kunde möchte ich den Saldo meiner Konten sehen, damit ich besser informierte Entscheidungen über meine Ausgaben treffen kann
</user-story-example>

Diese Liste von User Stories soll ausgesprochen umfangreich sein und alle Aspekte des Features abdecken.

## Implementierungsentscheidungen

Eine Liste der getroffenen Implementierungsentscheidungen. Dazu können gehören:

- Die Module, die gebaut/geändert werden
- Die Schnittstellen dieser Module, die geändert werden
- Technische Klarstellungen des Entwicklers
- Architekturentscheidungen
- Schema-Änderungen
- API-Verträge
- Konkrete Interaktionen

Nimm KEINE konkreten Dateipfade oder Code-Schnipsel auf. Sie sind womöglich sehr schnell veraltet.

Ausnahme: Wenn ein Prototyp ein Schnipsel hervorgebracht hat, das eine Entscheidung präziser festhält, als Prosa es kann (Zustandsmaschine, Reducer, Schema, Typform), füge es in die betreffende Entscheidung ein und vermerke kurz, dass es aus einem Prototyp stammt. Kürze auf die entscheidungsreichen Teile — keine lauffähige Demo, nur das Wesentliche.

## Testentscheidungen

Eine Liste der getroffenen Testentscheidungen. Nimm auf:

- Eine Beschreibung dessen, was einen guten Test ausmacht (nur externes Verhalten testen, keine Implementierungsdetails)
- Welche Module getestet werden
- Vorbilder für die Tests (also ähnliche Testarten in der Codebase)

## Nicht im Umfang

Eine Beschreibung dessen, was für diese Spec außerhalb des Umfangs liegt.

## Weitere Anmerkungen

Alle weiteren Anmerkungen zum Feature.

</spec-template>
