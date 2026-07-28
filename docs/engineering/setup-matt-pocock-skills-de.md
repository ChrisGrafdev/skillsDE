Schnellstart:

```bash
npx skills add ChrisGrafdev/skillsDE --skill=setup-matt-pocock-skills-de
```

```bash
npx skills update setup-matt-pocock-skills-de
```

[Quelle](https://github.com/ChrisGrafdev/skillsDE/tree/main/skills/engineering/setup-matt-pocock-skills-de)

## Was es tut

`setup-matt-pocock-skills-de` bringt einem Repo bei, wie sich die Engineering-Skills darin verhalten sollen — wo die Issues liegen, wie die Triage-Labels heißen und wo die Domänen-Doku sitzt — und hält diese Antworten als **Konfiguration** fest, die die anderen Skills lesen.

Es schreibt Konfiguration, es kodiert kein Verhalten fest. Die Engineering-Kette setzt voraus, dass drei Dateien unter `docs/agents/` existieren; dieser Skill ist der einmalige Bootstrap, der sie erzeugt — aus deinem tatsächlichen Repo erkundet (`git remote`, bestehende Labels, bestehende `CONTEXT.md`) und mit dir bestätigt statt geraten. Er ist prompt-getrieben — erkunden, Gefundenes darstellen, bestätigen, dann schreiben — und kein deterministisches Gerüst.

## Wann du danach greifst

Du rufst es auf, indem du `/setup-matt-pocock-skills-de` tippst — der Agent greift nicht von sich aus danach.

Greif **einmal pro Repo danach, vor der ersten Nutzung jedes anderen Engineering-Skills**. Wenn [triage](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/triage-de.md), [to-spec](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/to-spec-de.md) oder [to-tickets](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/to-tickets-de.md) anfangen zu raten, wo deine Issues liegen, oder Labels vergeben, die es nicht gibt, sind sie hier noch nicht eingerichtet worden. Führ es nur erneut aus, um den Issue-Tracker zu wechseln oder neu anzufangen — alltägliche Anpassungen sind einfach Edits an `docs/agents/*.md`.

## Die drei Entscheidungen

Es führt jede mit einer empfohlenen Antwort an, die du mit einem Wort annehmen kannst, und überspringt, was es ohnehin ableiten kann — die meisten Durchläufe sind also ein paar kurze Bestätigungen:

- **Issue-Tracker** — wo Arbeit verfolgt wird, damit `triage-de`/`to-spec-de`/`to-tickets-de` wissen, ob sie `gh` oder `glab` aufrufen, Markdown unter `.scratch/` schreiben oder einem Workflow folgen sollen, den du beschreibst. GitHub, GitLab, lokales Markdown oder etwas anderes. (Es schlägt das vor, was zu deinem `git remote` passt.)
- **Triage-Labels** — wird nur gefragt, wenn der Skill `triage-de` installiert ist, und dann nur: die Standard-Labels behalten (`needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`)? Sag nur nein, wenn dein Tracker bereits andere Namen nutzt, damit `triage-de` echte vergibt, statt Duplikate anzulegen.
- **Domänen-Doku** — angenommen wird Einzelkontext (eine `CONTEXT.md` + `docs/adr/` im Wurzelverzeichnis), was auf fast jedes Repo passt; eine Mehrkontext-Map bringt es nur zur Sprache, wenn es Monorepo-Anzeichen entdeckt.

Die Ausgabe ist ein Satz Dateien unter `docs/agents/` — `issue-tracker.md`, `domain.md` und, wenn `triage-de` installiert ist, `triage-labels.md` — plus ein Block `## Agent skills`, der in `CLAUDE.md` bzw. `AGENTS.md` (je nachdem, was das Repo bereits nutzt) darauf zeigt. Diese Dateien sind der gemeinsame Untergrund, auf dem der Rest des Werkzeugkastens steht.

## Es funktioniert, wenn

- `issue-tracker.md` und `domain.md` unter `docs/agents/` landen (plus `triage-labels.md`, wenn `triage-de` installiert ist) und ein Abschnitt `## Agent skills` in deiner `CLAUDE.md` oder `AGENTS.md` auftaucht.
- Der vorgeschlagene Tracker zu deinem echten `git remote` passt und die Labels zu Strings passen, die es in deinem Repo bereits gibt.
- Danach `triage-de` und `to-tickets-de` am richtigen Ort mit den richtigen Labels handeln, statt zu fragen oder zu raten.

## Wo es hingehört

`setup-matt-pocock-skills-de` ist eine **einmalige Einrichtung** — das Fundament, auf dem das ganze Engineering-Set steht, kein Schritt, den du wiederholst. Seine Nachbarn sind die Skills, die lesen, was es schreibt: [triage](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/triage-de.md), weil es das hier konfigurierte Label-Vokabular vergibt, und [to-spec](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/to-spec-de.md) / [to-tickets](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/to-tickets-de.md), weil sie in den hier konfigurierten Issue-Tracker veröffentlichen. Führ es zuerst aus; alles Nachgelagerte setzt das voraus. Wenn du unsicher bist, welcher Skill oder Ablauf passt, leitet dich [ask-matt](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/ask-matt-de.md) weiter.
