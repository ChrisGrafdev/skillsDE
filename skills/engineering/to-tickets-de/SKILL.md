---
name: to-tickets-de
description: Zerlegt einen Plan, eine Spec oder das laufende Gespräch in eine Menge von Tracer-Bullet-Tickets, von denen jedes seine blockierenden Kanten deklariert, und veröffentlicht sie im konfigurierten Tracker — lokal als Text in einer Datei pro Ticket, auf einem echten Tracker als native Blocking-Verknüpfungen.
disable-model-invocation: true
---

# To Tickets

Zerlege einen Plan, eine Spec oder ein Gespräch in eine Menge von **Tickets** — vertikale Slices nach Art eines Tracer Bullets, von denen jedes die Tickets deklariert, die es **blockieren**.

Der Issue-Tracker und das Vokabular der Triage-Labels sollten dir bereitgestellt worden sein — führe sonst `/setup-matt-pocock-skills-de` aus.

## Ablauf

### 1. Kontext sammeln

Arbeite mit dem, was ohnehin im Gesprächskontext liegt. Übergibt der Nutzer eine Referenz als Argument (einen Spec-Pfad, eine Issue-Nummer oder eine URL), hole sie und lies den vollständigen Text samt Kommentaren.

### 2. Die Codebase erkunden (optional)

Hast du die Codebase noch nicht erkundet, tu es jetzt, um den aktuellen Stand des Codes zu verstehen. Ticket-Titel und -Beschreibungen sollen das Vokabular des Domänen-Glossars des Projekts nutzen und die ADRs in dem Bereich respektieren, den du anfasst.

Halte Ausschau nach Gelegenheiten, den Code vorab umzubauen, damit die Umsetzung leichter wird. „Mach die Änderung leicht, dann mach die leichte Änderung."

### 3. Vertikale Slices entwerfen

Zerlege die Arbeit in **Tracer-Bullet**-Tickets.

<vertical-slice-rules>

- Jeder Slice schneidet einen schmalen, aber VOLLSTÄNDIGEN Pfad durch alle Schichten (Schema, API, UI, Tests) — vertikal, NICHT ein horizontaler Slice einer einzelnen Schicht
- Ein fertiger Slice ist für sich allein vorführbar oder überprüfbar
- Jeder Slice ist so bemessen, dass er in ein einziges frisches Kontextfenster passt
- Vorab-Umbauten kommen zuerst

</vertical-slice-rules>

Gib jedem Ticket seine **blockierenden Kanten** — die anderen Tickets, die fertig sein müssen, bevor es starten kann. Ein Ticket ohne Blocker kann sofort starten.

**Breite Refactorings sind die Ausnahme vom vertikalen Slicing.** Ein **breites Refactoring** ist eine einzelne mechanische Änderung — eine Spalte umbenennen, ein geteiltes Symbol umtypisieren —, deren **Wirkungsradius** sich über die ganze Codebase auffächert, sodass ein einzelner Edit tausende Aufrufstellen auf einmal bricht und kein vertikaler Slice grün landen kann. Zwing es nicht in ein Tracer Bullet; sequenziere es als **expand–contract**. Zuerst expand: die neue Form neben der alten ergänzen, sodass nichts bricht. Dann die Aufrufstellen in Chargen migrieren, deren Größe sich am Wirkungsradius bemisst (pro Paket, pro Verzeichnis), jede Charge ein eigenes Ticket, blockiert vom Expand-Ticket — die CI bleibt von Charge zu Charge grün, weil die alte Form noch existiert. Zuletzt contract: die alte Form löschen, sobald kein Aufrufer mehr übrig ist, in einem Ticket, das von jeder Migrations-Charge blockiert wird. Können selbst die Chargen nicht für sich grün bleiben, behalte die Abfolge bei, lass sie sich aber einen Integrationsbranch teilen, der ein abschließendes Integrieren-und-Prüfen-Ticket blockiert — grün wird nur dort versprochen.

### 4. Den Nutzer abfragen

Stelle die vorgeschlagene Zerlegung als nummerierte Liste dar. Zeige zu jedem Ticket:

- **Titel**: kurzer, beschreibender Name
- **Blockiert durch**: welche anderen Tickets (falls überhaupt) zuerst fertig sein müssen
- **Was es liefert**: das durchgängige Verhalten, das dieses Ticket zum Laufen bringt

Frage den Nutzer:

- Fühlt sich die Granularität richtig an? (zu grob / zu fein)
- Sind die blockierenden Kanten korrekt — hängt jedes Ticket wirklich nur an Tickets, die es tatsächlich aufhalten?
- Sollten Tickets zusammengelegt oder weiter aufgeteilt werden?

Iteriere, bis der Nutzer die Zerlegung freigibt.

### 5. Die Tickets im konfigurierten Tracker veröffentlichen

Veröffentliche die freigegebenen Tickets. **Wie**, hängt vom Tracker ab, den `/setup-matt-pocock-skills-de` konfiguriert hat — die Tickets sind in beiden Fällen dieselben, nur die Form der blockierenden Kanten ändert sich:

- **Lokale Dateien** → schreibe eine Datei pro Ticket unter `.scratch/<feature-slug>/issues/<NN>-<slug>.md`, nummeriert ab `01` in Abhängigkeitsreihenfolge (Blocker zuerst). Das „Blockiert durch" jeder Datei listet die Nummern/Titel auf, von denen sie abhängt. Nutze die Ticket-Dateivorlage unten — ein Ticket pro Datei, niemals eine einzelne Sammeldatei.
- **Ein echter Issue-Tracker (GitHub, Linear, …)** → veröffentliche ein Issue pro Ticket in Abhängigkeitsreihenfolge (Blocker zuerst), damit die blockierenden Kanten jedes Tickets auf echte Bezeichner verweisen können. Nutze die native Blocking-/Sub-Issue-Beziehung der Plattform, sofern sie eine hat; sonst setze das „Blockiert durch" jedes Tickets auf die blockierenden Issues. Vergib das Triage-Label `ready-for-agent`, sofern nichts anderes gesagt wurde — die Tickets sind per Konstruktion für Agenten greifbar.

Arbeite an der **Front**: an jedem Ticket, dessen Blocker alle erledigt sind. Bei einer rein linearen Kette heißt das von oben nach unten.

Schließe oder ändere KEIN übergeordnetes Issue.

<local-ticket-template>

# <NN> — <Ticket-Titel>

**Was zu bauen ist:** das durchgängige Verhalten, das dieses Ticket zum Laufen bringt, aus Sicht des Nutzers — keine schichtweise Implementierungsliste.

**Blockiert durch:** die Nummern/Titel der Tickets, die dieses aufhalten, oder „Keine — kann sofort starten".

**Status:** ready-for-agent

- [ ] Abnahmekriterium 1
- [ ] Abnahmekriterium 2

</local-ticket-template>

<issue-template>

## Übergeordnetes Issue

Eine Referenz auf das übergeordnete Issue im Tracker (falls die Quelle ein bestehendes Issue war, sonst diesen Abschnitt weglassen).

## Was zu bauen ist

Das durchgängige Verhalten, das dieses Ticket zum Laufen bringt, aus Sicht des Nutzers — keine schichtweise Implementierung.

## Abnahmekriterien

- [ ] Kriterium 1
- [ ] Kriterium 2

## Blockiert durch

- Eine Referenz auf jedes blockierende Ticket, oder „Keine — kann sofort starten".

</issue-template>

Vermeide in beiden Formen konkrete Dateipfade und Code-Schnipsel — sie veralten schnell. Ausnahme: Wenn ein Prototyp ein Schnipsel hervorgebracht hat, das eine Entscheidung präziser festhält, als Prosa es kann (Zustandsmaschine, Reducer, Schema, Typform), füge es ein und vermerke kurz, dass es aus einem Prototyp stammt. Kürze auf die entscheidungsreichen Teile — keine lauffähige Demo, nur das Wesentliche.
