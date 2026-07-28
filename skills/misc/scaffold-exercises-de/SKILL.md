---
name: scaffold-exercises-de
description: Legt Verzeichnisstrukturen für Übungen an — mit Abschnitten, Aufgaben, Lösungen und Erklärstücken, die das Linting bestehen. Nutze diesen Skill, wenn Übungen gerüstet, Übungs-Stubs angelegt oder ein neuer Kursabschnitt aufgesetzt werden soll.
---

# Übungen gerüsten

Lege Verzeichnisstrukturen für Übungen an, die `pnpm ai-hero-cli internal lint` bestehen, und committe dann mit `git commit`.

## Verzeichnisbenennung

- **Abschnitte**: `XX-abschnitts-name/` innerhalb von `exercises/` (z. B. `01-retrieval-skill-building`)
- **Übungen**: `XX.YY-uebungs-name/` innerhalb eines Abschnitts (z. B. `01.03-retrieval-with-bm25`)
- Abschnittsnummer = `XX`, Übungsnummer = `XX.YY`
- Namen in Kebab-Case (kleingeschrieben, Bindestriche)

## Übungsvarianten

Jede Übung braucht mindestens einen dieser Unterordner:

- `problem/` — Arbeitsbereich der Lernenden mit TODOs
- `solution/` — Referenzimplementierung
- `explainer/` — konzeptionelles Material, keine TODOs

Beim Stubben ist `explainer/` der Standard, sofern der Plan nichts anderes vorgibt.

## Erforderliche Dateien

Jeder Unterordner (`problem/`, `solution/`, `explainer/`) braucht eine `readme.md`, die:

- **nicht leer** ist (echter Inhalt muss vorhanden sein, eine einzelne Titelzeile genügt)
- keine kaputten Links enthält

Lege beim Stubben eine minimale Readme mit Titel und Beschreibung an:

```md
# Titel der Übung

Beschreibung hier
```

Enthält der Unterordner Code, braucht er zusätzlich eine `main.ts` (>1 Zeile). Für Stubs ist eine Übung aus reiner Readme aber in Ordnung.

## Arbeitsablauf

1. **Den Plan auswerten** — Abschnittsnamen, Übungsnamen und Variantentypen herausziehen
2. **Verzeichnisse anlegen** — `mkdir -p` für jeden Pfad
3. **Readme-Stubs anlegen** — eine `readme.md` je Variantenordner, mit Titel
4. **Lint ausführen** — `pnpm ai-hero-cli internal lint` zur Prüfung
5. **Fehler beheben** — iterieren, bis der Lint durchläuft

## Zusammenfassung der Lint-Regeln

Der Linter (`pnpm ai-hero-cli internal lint`) prüft:

- Jede Übung hat Unterordner (`problem/`, `solution/`, `explainer/`)
- Mindestens eines von `problem/`, `explainer/` oder `explainer.1/` existiert
- Im primären Unterordner existiert eine nicht leere `readme.md`
- Keine `.gitkeep`-Dateien
- Keine `speaker-notes.md`-Dateien
- Keine kaputten Links in den Readmes
- Keine `pnpm run exercise`-Befehle in den Readmes
- `main.ts` je Unterordner erforderlich, außer der Ordner besteht nur aus der Readme

## Übungen verschieben/umbenennen

Beim Umnummerieren oder Verschieben von Übungen:

1. `git mv` (nicht `mv`) zum Umbenennen von Verzeichnissen nutzen — das erhält die git-Historie
2. Das Zahlenpräfix anpassen, um die Reihenfolge zu wahren
3. Nach dem Verschieben den Lint erneut ausführen

Beispiel:

```bash
git mv exercises/01-retrieval/01.03-embeddings exercises/01-retrieval/01.04-embeddings
```

## Beispiel: aus einem Plan stubben

Gegeben ein Plan wie:

```
Abschnitt 05: Memory Skill Building
- 05.01 Introduction to Memory
- 05.02 Short-term Memory (explainer + problem + solution)
- 05.03 Long-term Memory
```

Lege an:

```bash
mkdir -p exercises/05-memory-skill-building/05.01-introduction-to-memory/explainer
mkdir -p exercises/05-memory-skill-building/05.02-short-term-memory/{explainer,problem,solution}
mkdir -p exercises/05-memory-skill-building/05.03-long-term-memory/explainer
```

Lege dann die Readme-Stubs an:

```
exercises/05-memory-skill-building/05.01-introduction-to-memory/explainer/readme.md -> "# Introduction to Memory"
exercises/05-memory-skill-building/05.02-short-term-memory/explainer/readme.md -> "# Short-term Memory"
exercises/05-memory-skill-building/05.02-short-term-memory/problem/readme.md -> "# Short-term Memory"
exercises/05-memory-skill-building/05.02-short-term-memory/solution/readme.md -> "# Short-term Memory"
exercises/05-memory-skill-building/05.03-long-term-memory/explainer/readme.md -> "# Long-term Memory"
```
