# Übersetzungsglossar

Dieses Repo ist die deutsche Fassung von [`mattpocock/skills`](https://github.com/mattpocock/skills). Die Skills verweisen dicht aufeinander und teilen sich ein Vokabular — deshalb legt dieses Glossar die Begriffe **einmal** fest. Wer eine Datei übersetzt oder ergänzt, schlägt hier nach, statt neu zu entscheiden.

Die Regel dahinter: Ein Skill wirkt über seine **Leitwörter**. Wer `tdd-de` liest, soll denselben Begriff im Kopf haben wie jemand, der `codebase-design-de` liest. Zwei Übersetzungen für denselben Begriff kosten genau die Kopplung, die das Set ausmacht.

## Tragende Begriffe

| Englisch | Deutsch | Anmerkung |
|---|---|---|
| Module | **Modul** | bewusst maßstabsunabhängig: Funktion, Klasse, Paket, Slice |
| Interface | **Schnittstelle** | alles, was ein Aufrufer wissen muss — nicht nur die Typsignatur. _Vermeiden_: API, Signatur |
| Implementation | **Implementierung** | |
| Depth / deep module | **Tiefe** / **tiefes Modul** | viel Verhalten hinter kleiner Schnittstelle |
| shallow module | **flaches Modul** | |
| Seam | **Naht** (engl. _seam_) | Ort, an dem die Schnittstelle liegt. _Vermeiden_: Grenze, Boundary |
| Adapter | **Adapter** | |
| Leverage | **Hebelwirkung** | was Aufrufer aus Tiefe gewinnen |
| Locality | **Lokalität** | was Maintainer aus Tiefe gewinnen |
| Spec | **Spec** | Durchgangsbegriff des Sets, bleibt englisch (vgl. Skill `to-spec-de`) |
| Issue tracker | **Issue-Tracker** | |
| Issue | **Issue** | _Vermeiden_: Ticket (Ausnahme: Entscheidungs-Ticket) |
| Decision ticket | **Entscheidungs-Ticket** | `wayfinder-de`-Einheit: eine Frage, deren Auflösung eine Entscheidung ist |
| Triage role | **Triage-Rolle** | Label-Zustandsmaschine, Label-Strings bleiben englisch |
| Slice / vertical slice | **Slice** / **vertikaler Slice** | |
| Tracer bullet | **Tracer Bullet** | benannte Technik, bleibt englisch |
| red-green-refactor | **Rot-Grün-Refactor** | englische Form als Trigger in `description` mitführen |
| tight feedback loop | **enge Feedback-Schleife** | Leitwort von `diagnosing-bugs-de`: **eng** |
| shared understanding | **gemeinsames Verständnis** | Zielzustand einer Grilling-Sitzung |
| grilling / to grill | **Grilling** / **grillen** | Skill-Eigenname, Verb eingedeutscht |
| handoff | **Handoff** | Skill-Eigenname |
| ADR | **ADR** | _Architecture Decision Record_, bleibt englisch |
| throwaway code | **Wegwerf-Code** | Leitwort von `prototype-de` |

## Was englisch bleibt

- **Skill-Namen und Aufrufe** — `/tdd-de`, `grill-with-docs-de`, `wayfinder-de`. Eigennamen werden nicht übersetzt; erzwungene Eindeutschung macht sie unauffindbar.
- **Code, CLI-Befehle, Pfade, Dateinamen** — `CONTEXT.md`, `npx skills add`, `docs/adr/`, Label-Strings wie `needs-triage`.
- **Frontmatter-Schlüssel und YAML-Felder** — `name`, `description`, `disable-model-invocation`, `interface.display_name`. Das sind Schnittstellen zum Harness, keine Prosa.
- **Etablierte Fachanglizismen** — Commit, Branch, Repository, Merge, Bug, Refactoring, Test, Review, Prompt, Agent, Harness, Linter. Eindeutschung („Verschmelzung", „Zweig") wäre schwerer verständlich, nicht leichter.

## Anrede und Ton

- **`SKILL.md` instruiert den Agenten.** Imperativ oder Infinitiv, knapp: „Lies `CONTEXT.md`", „Stelle die Fragen einzeln." Keine Höflichkeitsform.
- **`docs/` und `README.md` sprechen den Menschen an.** Durchgängig **„du"**, kleingeschrieben.
- **Keine Weichmacher.** Das Original ist direkt („Do not act on it until I confirm"). Die Übersetzung bleibt es: „Handle erst, wenn ich bestätige." Kein „bitte", kein „solltest du vielleicht".

## Sonderfall: `description` im Frontmatter

Der Modus entscheidet über den Stil — siehe [invocation.md](./invocation.md):

- **Model-invoked:** Die `description` steuert die automatische Auswahl. Deutsch formulieren, aber **englische Fachbegriffe als Trigger mitführen** („TDD", „red-green-refactor", „Code Review"), weil sie auch im deutschen Sprachgebrauch getippt werden.
- **User-invoked:** Eine knappe deutsche Zeile für Menschen, die durch die Slash-Befehle blättern. Keine Trigger-Listen.
