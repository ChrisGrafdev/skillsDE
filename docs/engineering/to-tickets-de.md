Schnellstart:

```bash
npx skills add ChrisGrafdev/skillsDE --skill=to-tickets-de
```

```bash
npx skills update to-tickets-de
```

[Quelle](https://github.com/ChrisGrafdev/skillsDE/tree/main/skills/engineering/to-tickets-de)

## Was es tut

`to-tickets-de` zerlegt einen Plan, eine Spec oder das laufende Gespräch in eine Menge von **Tickets** — jedes ein vertikaler Slice nach Art eines Tracer Bullets — und veröffentlicht sie in deinem konfigurierten Tracker, wobei jedes Ticket die Tickets deklariert, die es blockieren.

Jedes Ticket ist ein **Tracer Bullet** — ein schmaler *vertikaler* Slice, der durchgängig alle Integrationsschichten durchschneidet (Schema, API, UI, Tests), nie ein horizontaler Slice einer einzelnen Schicht. Ein fertiger Slice ist für sich allein vorführbar oder überprüfbar, und genau das macht jedes Ticket sicher übergebbar an einen Agenten.

## Wann du danach greifst

Du rufst es auf, indem du `/to-tickets-de` tippst — der Agent greift nicht von sich aus danach.

Greif danach, sobald du einen abgestimmten Plan oder eine geschriebene Spec hast und sie in Tickets zerlegt haben willst. Richte es auf das Gespräch, oder übergib eine Spec- oder Issue-Referenz, dann holt es zuerst Text und Kommentare. Ist die Änderung noch nicht als Spec aufgeschrieben, erzeug zuerst eine — dafür nimm [to-spec](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/to-spec-de.md).

## Voraussetzungen

`to-tickets-de` veröffentlicht in deinen Issue-Tracker, [setup-matt-pocock-skills](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/setup-matt-pocock-skills-de.md) muss also zuvor den Tracker und sein Triage-Label-Vokabular für dieses Repo konfiguriert haben. Auf einem echten Tracker vergibt es beim Veröffentlichen das Label `ready-for-agent`.

## Ein Artefakt, zwei Lesarten

Die blockierenden Kanten sind der ganze Punkt. Sie machen aus einer Menge Tickets zwei Lesarten, je nach Tracker:

- **Lokale Dateien** → eine Datei pro Ticket unter `.scratch/<feature>/issues/`, blockerzuerst nummeriert, die Kanten als Text geschrieben. Du arbeitest sie von oben nach unten von Hand ab und bleibst in der Schleife.
- **Ein echter Tracker (GitHub, Linear)** → ein Issue pro Ticket, die Kanten als native Blocking-Verknüpfungen (oder Sub-Issues). Jedes Ticket, dessen Blocker alle erledigt sind, liegt auf der **Front** und kann gegriffen werden — sodass mehrere Agenten gleichzeitig laufen können.

Die Kanten leben unabhängig vom Medium im Ticket; das Medium entscheidet nur, ob etwas parallel darauf reagiert. `to-tickets-de` erzeugt das Artefakt — wie du es abarbeitest (sequenziell von Hand oder als parallele Flotte), liegt bei dir.

## Vertikale Slices, keine horizontalen

Der ganze Skill dreht sich um eine Unterscheidung. Ein **horizontaler** Slice liefert eine Schicht der Änderung — das ganze Schema oder die ganze API — und nichts funktioniert, bis jede Schicht gelandet ist. Ein **vertikaler** Slice, das Tracer Bullet, liefert einen schmalen Pfad durch *alle* Schichten auf einmal und kann in dem Moment vorgeführt werden, in dem er fertig ist.

Vor dem Zerlegen sucht `to-tickets-de` nach Vorab-Umbauten — „mach die Änderung leicht, dann mach die leichte Änderung" — und ordnet diese Arbeit nach vorn. Danach fragt es dich zur Zerlegung ab (Granularität, blockierende Kanten, was zusammenzulegen oder zu teilen ist), bevor es irgendetwas veröffentlicht, und veröffentlicht Blocker zuerst, damit das „Blockiert durch" jedes Tickets auf ein echtes Ticket verweisen kann.

## Die Ausnahme für breite Refactorings

Eine Form bricht die Tracer-Bullet-Regel: ein **breites Refactoring** — eine einzelne mechanische Änderung (eine Spalte umbenennen, ein geteiltes Symbol umtypisieren), deren **Wirkungsradius** sich über die ganze Codebase auffächert, sodass ein Edit tausende Aufrufstellen auf einmal bricht und kein vertikaler Slice grün landen kann. `to-tickets-de` zerlegt es stattdessen als **expand–contract**: expand (die neue Form neben der alten ergänzen, sodass nichts bricht), migrieren (Aufrufstellen in Chargen umstellen, deren Größe sich am Wirkungsradius bemisst, ein Ticket je Charge, CI durchgehend grün, weil die alte Form noch existiert), dann contract (die alte Form löschen, sobald kein Aufrufer mehr übrig ist). Können selbst die Chargen nicht für sich grün bleiben, teilen sie sich einen Integrationsbranch, der ein abschließendes Integrieren-und-Prüfen-Ticket blockiert, und grün wird nur dort versprochen.

## Wo es hingehört

`to-tickets-de` ist ein Schritt in der Hauptkette:

```txt
grill-with-docs → to-spec → to-tickets → implement → code-review
```

Es sitzt zwischen [to-spec](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/to-spec-de.md), das ihm eine geklärte Spec mit User Stories zum Zerlegen übergibt, und [implement](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/implement-de.md), das jedes Ticket baut und dabei intern [tdd](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/tdd-de.md) treibt, um die Tests test-first zu schreiben, bevor sein [code-review](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/code-review-de.md)-Durchgang folgt. Arbeite die Front ab: ein Ticket je frischem Kontext, dazwischen leeren. Wenn du unsicher bist, welcher Skill oder Ablauf passt, leitet dich [ask-matt](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/ask-matt-de.md) weiter.
