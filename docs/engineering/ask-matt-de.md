Schnellstart:

```bash
npx skills add ChrisGrafdev/skillsDE --skill=ask-matt-de
```

```bash
npx skills update ask-matt-de
```

[Quelle](https://github.com/ChrisGrafdev/skillsDE/tree/main/skills/engineering/ask-matt-de)

## Was es tut

`ask-matt-de` ist der Router über die Skills in diesem Repo. Du beschreibst deine Lage; er sagt dir, welcher Skill oder Ablauf passt und in welcher Reihenfolge du sie ausführst.

Er **erledigt selbst keine Arbeit**. Er grillt nicht, schreibt keine Spec und repariert nichts — er orientiert nur. Er existiert vor allem für die **user-invoked** Skills: Diese löst nichts für dich aus, *du* musst dich also erinnern, dass es sie gibt, und `ask-matt-de` ist das Gedächtnis, an das du das auslagerst. Er zeigt außerdem auf die model-invoked Skills, die du beim Namen rufen würdest — `/tdd-de`, `/diagnosing-bugs-de`, `/prototype-de`, `/code-review-de` und die beiden Vokabular-Referenzen `/domain-modeling-de` und `/codebase-design-de`. Er beantwortet „welcher, und wann" und übergibt dich dann an den Skill, der die Arbeit tatsächlich macht.

## Wann du danach greifst

Du rufst ihn auf, indem du `/ask-matt-de` tippst — der Agent greift nicht von sich aus danach.

Greif danach, wann immer du unsicher bist, welchen Skill oder Ablauf eine Lage verlangt: Du hast eine Idee und weißt nicht, wo du anfangen sollst; du hast einen Stapel Fehlermeldungen und weißt nicht, ob sie für `/triage-de` sind; oder zwei Skills wirken austauschbar und du kannst sie nicht auseinanderhalten. Weißt du bereits, welchen Skill du willst, überspring den Router und ruf ihn direkt auf.

## Abläufe, nicht bloß Skills

Die Idee, die `ask-matt-de` dir zum Denken gibt, ist der **Ablauf** — ein Pfad *durch* die Skills statt eines einzelnen Skills. Die meiste Arbeit läuft entlang eines **Hauptablaufs** (Idee → Ausliefern: grillen → Spec → Tickets → umsetzen → prüfen), zwei **Auffahrten** münden darauf ein (eine Triage-Spur für eingehende Bugs und Anfragen; eine Spur für die Gesundheit der Codebase, die Ideen erzeugt), und alles Übrige ist etwas **für sich Stehendes**, nach dem du eigenständig greifst. Stell eine Frage, und du wirst auf den richtigen Ablauf gesetzt, am richtigen Schritt — statt dass dir nur ein Werkzeug gereicht wird.

## Wo es hingehört

`ask-matt-de` ist der **Router** — die für sich stehende Karte über dem ganzen Set. Er ist der Knoten, auf den jede andere Doku-Seite als [ask-matt](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/ask-matt-de.md) zurückverlinkt, er sitzt also nie *in* einer Kette; er zeigt *in* jede Kette hinein. Von hier aus landest du am häufigsten bei [grill-with-docs](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/grill-with-docs-de.md), dem Kopf des Hauptablaufs, oder bei [triage](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/triage-de.md), der Auffahrt für Arbeit, die du nicht selbst erzeugt hast. Wenn selbst das Bild des Routers veraltet ist, ist seine [Quelle](https://github.com/ChrisGrafdev/skillsDE/tree/main/skills/engineering/ask-matt-de) die maßgebliche Karte.
