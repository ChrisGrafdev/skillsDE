---
name: code-review-de
description: Prüft die Änderungen seit einem festen Punkt (Commit, Branch, Tag oder Merge-Base) entlang zweier Achsen — Standards (hält sich der Code an die dokumentierten Coding-Standards dieses Repos?) und Spec (entspricht der Code dem, was das ursprüngliche Issue/PRD verlangt hat?). Beide Reviews laufen in parallelen Sub-Agenten und werden nebeneinander berichtet. Nutze diesen Skill für Code Review, wenn ein Branch, ein PR oder laufende Änderungen geprüft werden sollen, oder wenn „review seit X" verlangt wird.
---

Review des Diffs zwischen `HEAD` und einem festen Punkt, den der Nutzer vorgibt — entlang zweier Achsen:

- **Standards** — erfüllt der Code die dokumentierten Coding-Standards dieses Repos?
- **Spec** — implementiert der Code das ursprüngliche Issue / PRD / die Spec getreu?

Beide Achsen laufen als **parallele Sub-Agenten**, damit sie sich nicht gegenseitig den Kontext verunreinigen; danach führt dieser Skill ihre Befunde zusammen.

Der Issue-Tracker sollte dir bereitgestellt worden sein — führe `/setup-matt-pocock-skills-de` aus, falls `docs/agents/issue-tracker.md` fehlt.

## Ablauf

### 1. Den festen Punkt festnageln

Was immer der Nutzer genannt hat, ist der feste Punkt — ein Commit-SHA, ein Branch-Name, ein Tag, `main`, `HEAD~5` usw. Hat er keinen genannt, frag danach.

Halte den Diff-Befehl einmal fest: `git diff <fester-punkt>...HEAD` (drei Punkte, damit gegen die Merge-Base verglichen wird). Notiere außerdem die Commit-Liste via `git log <fester-punkt>..HEAD --oneline`.

Bevor du weitergehst, prüfe, dass der feste Punkt auflösbar ist (`git rev-parse <fester-punkt>`) und der Diff nicht leer ist. Eine kaputte Ref oder ein leerer Diff soll hier scheitern — nicht erst in zwei parallelen Sub-Agenten.

### 2. Die Spec-Quelle bestimmen

Suche die ursprüngliche Spec, in dieser Reihenfolge:

1. Issue-Referenzen in den Commit-Nachrichten (`#123`, `Closes #45`, GitLab `!67` usw.) — abrufen über den Workflow in `docs/agents/issue-tracker.md`.
2. Ein Pfad, den der Nutzer als Argument übergeben hat.
3. Eine PRD-/Spec-Datei unter `docs/`, `specs/` oder `.scratch/`, die zum Branch-Namen oder Feature passt.
4. Wird nichts gefunden, frag den Nutzer, wo die Spec liegt. Sagt er, es gebe keine, überspringt der **Spec**-Sub-Agent und meldet „keine Spec verfügbar".

### 3. Die Standards-Quellen bestimmen

Alles im Repo, das dokumentiert, wie Code geschrieben werden soll — etwa `CODING_STANDARDS.md` oder `CONTRIBUTING.md`.

Zusätzlich zu allem, was das Repo dokumentiert, trägt die Standards-Achse immer die unten stehende **Smell-Grundlinie** — ein fester Satz von Code Smells nach Fowler (_Refactoring_, Kap. 3), der auch dann gilt, wenn ein Repo nichts dokumentiert. Zwei Regeln binden sie:

- **Das Repo sticht.** Ein dokumentierter Repo-Standard gewinnt immer; wo er etwas gutheißt, das die Grundlinie anmerken würde, unterdrücke den Smell.
- **Immer eine Ermessensfrage.** Jeder Smell ist eine benannte Heuristik („mögliche Feature Envy"), nie ein harter Verstoß — und wie bei jedem Standard hier: Lass alles weg, was Tooling ohnehin erzwingt.

Jeder Smell liest sich als *was er ist* → *wie er behoben wird*; gleiche ihn gegen den Diff ab:

- **Mysterious Name** — eine Funktion, Variable oder ein Typ, deren Name nicht verrät, was sie tut oder hält. → umbenennen; findet sich kein ehrlicher Name, ist der Entwurf trüb.
- **Duplicated Code** — dieselbe Logikform taucht in mehr als einem Hunk oder einer Datei der Änderung auf. → gemeinsame Form extrahieren, von beiden Stellen aufrufen.
- **Feature Envy** — eine Methode greift häufiger auf die Daten eines anderen Objekts zu als auf ihre eigenen. → Methode zu den Daten verschieben, die sie beneidet.
- **Data Clumps** — dieselben paar Felder oder Parameter reisen immer zusammen (ein Typ, der geboren werden will). → in einen Typ bündeln und diesen übergeben.
- **Primitive Obsession** — ein Primitiv oder String steht für ein Domänenkonzept, das einen eigenen Typ verdient. → dem Konzept einen eigenen kleinen Typ geben.
- **Repeated Switches** — dieselbe `switch`-/`if`-Kaskade auf denselben Typ wiederholt sich über die Änderung hinweg. → durch Polymorphie ersetzen oder durch eine Map, die sich beide Stellen teilen.
- **Shotgun Surgery** — eine logische Änderung erzwingt verstreute Edits über viele Dateien des Diffs. → zusammenführen, was sich gemeinsam ändert.
- **Divergent Change** — eine Datei oder ein Modul wird aus mehreren unabhängigen Gründen editiert. → so aufteilen, dass jedes Modul sich aus genau einem Grund ändert.
- **Speculative Generality** — Abstraktion, Parameter oder Hooks für Bedarfe, die die Spec nicht hat. → löschen; zurück-inlinen, bis ein echter Bedarf auftaucht.
- **Message Chains** — lange `a.b().c().d()`-Navigation, von der der Aufrufer nicht abhängen sollte. → den Weg hinter einer Methode am ersten Objekt verbergen.
- **Middle Man** — eine Klasse oder Funktion, die überwiegend nur weiterdelegiert. → streichen, das echte Ziel direkt aufrufen.
- **Refused Bequest** — eine Unterklasse oder Implementierung ignoriert oder überschreibt das meiste, was sie erbt. → Vererbung fallen lassen, Komposition nutzen.

### 4. Beide Sub-Agenten parallel starten

Sende eine einzige Nachricht mit zwei `Agent`-Tool-Aufrufen. Nutze für beide den Sub-Agenten `general-purpose`.

**Prompt für den Standards-Sub-Agenten** — enthält:

- Den vollständigen Diff-Befehl und die Commit-Liste.
- Die Liste der in Schritt 3 gefundenen Standards-Quelldateien, **plus die Smell-Grundlinie aus Schritt 3 vollständig eingefügt** — der Sub-Agent hat sonst keinen Zugriff darauf.
- Das Briefing: „Berichte — je Datei/Hunk, wo sinnvoll — (a) jede Stelle, an der der Diff gegen einen dokumentierten Standard verstößt: nenne den Standard (Datei + Regel); und (b) jeden Grundlinien-Smell, den du siehst: benenne ihn und zitiere den Hunk. Unterscheide harte Verstöße von Ermessensfragen — Brüche dokumentierter Standards können hart sein, Grundlinien-Smells sind immer Ermessensfragen, und ein dokumentierter Repo-Standard sticht die Grundlinie. Lass weg, was Tooling erzwingt. Unter 400 Wörter."

**Prompt für den Spec-Sub-Agenten** — enthält:

- Den Diff-Befehl und die Commit-Liste.
- Den Pfad oder den abgerufenen Inhalt der Spec.
- Das Briefing: „Berichte: (a) Anforderungen der Spec, die fehlen oder nur teilweise umgesetzt sind; (b) Verhalten im Diff, das nicht verlangt war (Scope Creep); (c) Anforderungen, die umgesetzt wirken, deren Implementierung aber falsch aussieht. Zitiere zu jedem Befund die Zeile der Spec. Unter 400 Wörter."

Fehlt die Spec, überspringe den Spec-Sub-Agenten und vermerke das im Abschlussbericht.

### 5. Zusammenführen

Stelle die beiden Berichte unter den Überschriften `## Standards` und `## Spec` dar, wörtlich oder leicht geglättet. Führe die Befunde **nicht** zusammen und ordne sie nicht neu — die beiden Achsen sind bewusst getrennt (siehe _Warum zwei Achsen_).

Schließe mit einer einzeiligen Zusammenfassung: Zahl der Befunde je Achse und der schlimmste Punkt _innerhalb jeder Achse_ (falls vorhanden). Küre keinen Gesamtsieger über die Achsen hinweg — genau diese Neuordnung soll die Trennung verhindern.

## Warum zwei Achsen

Eine Änderung kann eine Achse bestehen und an der anderen scheitern:

- Code, der jeden Standard einhält, aber das Falsche implementiert → **Standards bestanden, Spec durchgefallen.**
- Code, der genau das tut, was das Issue verlangt hat, aber die Konventionen des Projekts bricht → **Spec bestanden, Standards durchgefallen.**

Sie getrennt zu berichten verhindert, dass eine Achse die andere verdeckt.
