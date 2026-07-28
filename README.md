<p>
  <a href="https://github.com/mattpocock/skills">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="https://res.cloudinary.com/total-typescript/image/upload/v1777382277/skills-repo-dark_2x.png">
      <source media="(prefers-color-scheme: light)" srcset="https://res.cloudinary.com/total-typescript/image/upload/v1777382277/skill-repo-light_2x.png">
      <img alt="Skills" src="https://res.cloudinary.com/total-typescript/image/upload/v1777382277/skill-repo-light_2x.png" width="369">
    </picture>
  </a>
</p>

# Skills für echte Entwickler — deutsche Fassung

> **Deutsche Übersetzung von [`mattpocock/skills`](https://github.com/mattpocock/skills) von Matt Pocock (MIT-Lizenz).**
> Jeder Skill trägt den Suffix `-de`, damit er sich nach der Installation vom englischen Original unterscheiden lässt — du kannst beide Sets nebeneinander installieren. Die Skill-Namen selbst bleiben englisch: Eigennamen wie `grilling` oder `wayfinder` verlieren durch erzwungene Eindeutschung ihre Wiedererkennbarkeit. Alles andere — Anweisungen, Doku, Begriffe — ist auf Deutsch.

Agent-Skills für echte Entwicklungsarbeit — kein Vibe Coding.

Echte Anwendungen zu entwickeln ist schwer. Ansätze wie GSD, BMAD und Spec-Kit wollen helfen, indem sie den Prozess übernehmen. Dabei nehmen sie dir aber die Kontrolle und machen Fehler im Prozess schwer auflösbar.

Diese Skills sind bewusst klein, leicht anpassbar und kombinierbar. Sie funktionieren mit jedem Modell. Sie beruhen auf jahrzehntelanger Entwicklungserfahrung. Bastle daran herum. Mach sie zu deinen eigenen. Viel Freude damit.

## Installation (30 Sekunden)

Zwei Wege hinein, zwei Philosophien. **Das [Claude-Code-Plugin](https://code.claude.com/docs/en/plugins)** installiert das ganze Set als verwaltetes, schreibgeschütztes Bündel, das sich aktualisiert, wenn hier etwas ausgeliefert wird — du abonnierst, statt zu forken. **Der [skills.sh](https://skills.sh)-Installer** kopiert bearbeitbare Skill-Dateien in dein Projekt, sodass du daran herumbasteln und sie dir zu eigen machen kannst. Nimm einen von beiden — installierst du beide, hast du jeden Skill doppelt.

### 1. Skills holen

<details>
<summary><strong>Claude Code</strong></summary>

Dieser Fork ist sein eigener Marketplace. Füge ihn einmalig hinzu und installiere dann das Plugin:

```
/plugin marketplace add ChrisGrafdev/skillsDE
/plugin install mattpocock-skills-de
```

Danach kommen Aktualisierungen automatisch. (Das englische Original liegt in Claude Codes offiziellem Marketplace und heißt `mattpocock-skills` — die beiden Plugins tragen verschiedene Namen und lassen sich parallel installieren.)

</details>

<details>
<summary><strong>Codex und andere Agenten</strong></summary>

```bash
npx skills@latest add ChrisGrafdev/skillsDE
```

Wähle die Skills, die du willst, und die Coding-Agenten, auf denen sie installiert werden sollen. **Der Installer lässt dich auswählen — achte darauf, dass `setup-matt-pocock-skills-de` dabei ist.**

Ein natives Codex-Plugin steht auf der Roadmap — siehe [`.agents/adr/0002-ship-as-a-claude-code-plugin.md`](./.agents/adr/0002-ship-as-a-claude-code-plugin.md).

</details>

<details>
<summary><strong>Für Bastler</strong></summary>

Nutze denselben Installer auf jedem Agenten — auch auf Claude Code:

```bash
npx skills@latest add ChrisGrafdev/skillsDE
```

Er schreibt die Skills als gewöhnliche Dateien in dein Repo, die dir gehören und die du bearbeiten kannst. Nichts aktualisiert sich hinter deinem Rücken; hol dir die neuesten Änderungen, wann du willst, mit `npx skills update`.

</details>

### 2. `/setup-matt-pocock-skills-de` ausführen

Führ es in deinem Agenten einmal pro Repo aus. Es wird:

- dich fragen, welchen Issue-Tracker du nutzen willst (GitHub, Linear oder lokale Dateien)
- dich fragen, welche Labels du bei der Triage vergibst (`/triage-de` nutzt Labels)
- dich fragen, wo erzeugte Doku gespeichert werden soll

### 3. Fertig — es kann losgehen.

## Warum es diese Skills gibt

Diese Skills beheben verbreitete Fehlermodi, die bei Claude Code, Codex und anderen Coding-Agenten auftreten.

### #1: Der Agent hat nicht das getan, was ich wollte

> „Niemand weiß genau, was er will."
>
> David Thomas & Andrew Hunt, [The Pragmatic Programmer](https://www.amazon.de/Pragmatic-Programmer-Anniversary-Journey-Mastery/dp/B0833F1T3V)

**Das Problem.** Der häufigste Fehlermodus in der Softwareentwicklung ist mangelnde Abstimmung. Du denkst, der Entwickler weiß, was du willst. Dann siehst du, was gebaut wurde — und merkst, dass er dich überhaupt nicht verstanden hat.

Im KI-Zeitalter ist das genauso. Zwischen dir und dem Agenten klafft eine Kommunikationslücke. Die Behebung ist eine **Grilling-Sitzung** — du bringst den Agenten dazu, dir detaillierte Fragen zu dem zu stellen, was du baust.

**Die Behebung** besteht darin, Folgendes zu nutzen:

- [`/grill-me-de`](./skills/productivity/grill-me-de/SKILL.md) — für Zwecke ohne Code
- [`/grill-with-docs-de`](./skills/engineering/grill-with-docs-de/SKILL.md) — dasselbe wie [`/grill-me-de`](./skills/productivity/grill-me-de/SKILL.md), aber mit mehr Extras (siehe unten)

Das sind die beliebtesten Skills des Sets. Sie helfen dir, dich vor dem Start mit dem Agenten abzustimmen und gründlich über die anstehende Änderung nachzudenken. Nutze sie _jedes_ Mal, wenn du etwas ändern willst.

### #2: Der Agent ist viel zu geschwätzig

> Mit einer Ubiquitous Language entstammen sowohl die Gespräche der Entwickler als auch die Ausdrücke im Code demselben Domänenmodell.
>
> Eric Evans, [Domain-Driven Design](https://www.amazon.de/Domain-Driven-Design-Tackling-Complexity-Software/dp/0321125215)

**Das Problem**: Zu Beginn eines Projekts sprechen Entwickler und die Menschen, für die sie die Software bauen (die Domänenexperten), meist verschiedene Sprachen.

Dieselbe Spannung gibt es mit Agenten. Agenten werden üblicherweise in ein Projekt geworfen und sollen den Fachjargon nebenbei erschließen. Also nutzen sie 20 Wörter, wo eines reichen würde.

**Die Behebung** ist eine gemeinsame Sprache: ein Dokument, das Agenten hilft, den Jargon des Projekts zu entschlüsseln.

<details>
<summary>
Beispiel
</summary>

Hier ein Beispiel für eine [`CONTEXT.md`](https://github.com/mattpocock/course-video-manager/blob/076a5a7a182db0fe1e62971dd7a68bcadf010f1c/CONTEXT.md) aus dem Repo `course-video-manager`. Was liest sich leichter?

- **VORHER**: „Es gibt ein Problem, wenn eine Lektion in einem Abschnitt eines Kurses ‚echt' gemacht wird (also einen Platz im Dateisystem bekommt)"
- **NACHHER**: „Es gibt ein Problem mit der Materialisierungskaskade"

Diese Knappheit zahlt sich Sitzung um Sitzung aus.

</details>

Das ist in [`/grill-with-docs-de`](./skills/engineering/grill-with-docs-de/SKILL.md) eingebaut. Es ist eine Grilling-Sitzung, die dir hilft, eine gemeinsame Sprache mit der KI aufzubauen und schwer erklärbare Entscheidungen in ADRs festzuhalten.

Wie kraftvoll das ist, lässt sich schwer vermitteln. Es ist vielleicht die coolste Technik in diesem Repo. Probier es aus.

> [!TIP]
> Eine gemeinsame Sprache hat weit mehr Nutzen, als Geschwätzigkeit zu senken:
>
> - **Variablen, Funktionen und Dateien werden konsistent benannt**, in der gemeinsamen Sprache
> - Dadurch ist die **Codebase für den Agenten leichter zu navigieren**
> - Der Agent **verbraucht außerdem weniger Token beim Denken**, weil ihm eine knappere Sprache zur Verfügung steht

### #3: Der Code funktioniert nicht

> „Mach immer kleine, bewusste Schritte. Die Rate deines Feedbacks ist dein Tempolimit. Nimm dir nie eine Aufgabe vor, die zu groß ist."
>
> David Thomas & Andrew Hunt, [The Pragmatic Programmer](https://www.amazon.de/Pragmatic-Programmer-Anniversary-Journey-Mastery/dp/B0833F1T3V)

**Das Problem**: Angenommen, du und der Agent seid euch einig, was zu bauen ist. Was, wenn der Agent _trotzdem_ Mist produziert?

Dann ist es Zeit, sich die Feedback-Schleifen anzusehen. Ohne Rückmeldung darüber, wie der erzeugte Code tatsächlich läuft, fliegt der Agent blind.

**Die Behebung**: Du brauchst die übliche Reihe von Feedback-Schleifen: statische Typen, Browser-Zugriff und automatisierte Tests.

Bei automatisierten Tests ist eine Rot-Grün-Refactor-Schleife entscheidend. Dabei schreibt der Agent zuerst einen fehlschlagenden Test und bringt ihn dann zum Bestehen. Das gibt dem Agenten ein gleichmäßiges Maß an Rückmeldung — und führt zu deutlich besserem Code.

Dafür gibt es den Skill **[`/tdd-de`](./skills/engineering/tdd-de/SKILL.md)**, den du in jedes Projekt einsetzen kannst. Er drängt auf Rot-Grün-Refactor und gibt dem Agenten reichlich Orientierung, was gute und schlechte Tests ausmacht.

Fürs Debuggen gibt es außerdem den Skill **[`/diagnosing-bugs-de`](./skills/engineering/diagnosing-bugs-de/SKILL.md)**, der bewährte Debugging-Praktiken in eine einfache Schleife packt.

### #4: Wir haben einen Ball aus Schlamm gebaut

> „Investiere _jeden Tag_ in den Entwurf des Systems."
>
> Kent Beck, [Extreme Programming Explained](https://www.amazon.de/Extreme-Programming-Explained-Embrace-Change/dp/0321278658)

> „Die besten Module sind tief. Sie machen viel Funktionalität über eine einfache Schnittstelle zugänglich."
>
> John Ousterhout, [A Philosophy Of Software Design](https://www.amazon.de/Philosophy-Software-Design-2nd/dp/173210221X)

**Das Problem**: Die meisten mit Agenten gebauten Anwendungen sind komplex und schwer zu ändern. Weil Agenten das Programmieren radikal beschleunigen, beschleunigen sie auch die Software-Entropie. Codebases werden in nie dagewesenem Tempo komplexer.

**Die Behebung** ist ein radikal anderer Ansatz für KI-gestützte Entwicklung: sich um den Entwurf des Codes zu kümmern.

Das steckt in jeder Schicht dieser Skills:

- [`/to-spec-de`](./skills/engineering/to-spec-de/SKILL.md) fragt dich vor dem Erstellen einer Spec ab, welche Module du anfasst

Und entscheidend: [`/improve-codebase-architecture-de`](./skills/engineering/improve-codebase-architecture-de/SKILL.md) hilft dir, eine Codebase zu retten, die zum Ball aus Schlamm geworden ist. Empfehlenswert ist, es alle paar Tage über die eigene Codebase laufen zu lassen.

### Zusammenfassung

Die Grundlagen des Software-Engineerings zählen mehr denn je. Diese Skills sind der Versuch, diese Grundlagen in wiederholbare Praktiken zu verdichten, damit du die besten Anwendungen deiner Laufbahn ausliefern kannst. Viel Freude damit.

## Referenz

Die Skills teilen sich entlang einer Achse — wer sie aufrufen kann. **User-invoked** Skills sind nur erreichbar, wenn du sie tippst (z. B. `/grill-me-de`); ihre Aufgabe ist das Orchestrieren. **Model-invoked** Skills kannst du aufrufen _oder_ der Agent greift automatisch danach, wenn die Aufgabe passt; sie halten die wiederverwendbare Disziplin. Ein user-invoked Skill darf model-invoked Skills aufrufen, aber nie einen anderen user-invoked.

### Engineering

Skills für die tägliche Arbeit am Code.

**User-invoked**

- **[ask-matt-de](./skills/engineering/ask-matt-de/SKILL.md)** — Frag nach, welcher Skill oder Ablauf zu deiner Lage passt. Ein Router über die user-invoked Skills in diesem Repo.
- **[grill-with-docs-de](./skills/engineering/grill-with-docs-de/SKILL.md)** — Grilling-Sitzung, die zugleich das Domänenmodell des Projekts baut, Begriffe schärft und `CONTEXT.md` sowie ADRs laufend aktualisiert.
- **[triage-de](./skills/engineering/triage-de/SKILL.md)** — Bewegt Issues durch eine Zustandsmaschine von Triage-Rollen.
- **[improve-codebase-architecture-de](./skills/engineering/improve-codebase-architecture-de/SKILL.md)** — Durchsucht eine Codebase nach Gelegenheiten zum Vertiefen, stellt sie als visuellen HTML-Bericht dar und grillt danach die von dir gewählte Gelegenheit durch.
- **[setup-matt-pocock-skills-de](./skills/engineering/setup-matt-pocock-skills-de/SKILL.md)** — Konfiguriert dieses Repo für die Engineering-Skills (Issue-Tracker, Triage-Labels, Layout der Domänen-Doku). Einmal pro Repo ausführen, bevor die anderen Engineering-Skills genutzt werden.
- **[to-spec-de](./skills/engineering/to-spec-de/SKILL.md)** — Verwandelt das laufende Gespräch in eine Spec und veröffentlicht sie im Issue-Tracker. Kein Interview — nur die Synthese des bereits Besprochenen.
- **[to-tickets-de](./skills/engineering/to-tickets-de/SKILL.md)** — Zerlegt jeden Plan, jede Spec oder jedes Gespräch in Tracer-Bullet-Tickets, von denen jedes seine blockierenden Kanten deklariert — als Text in einer lokalen Datei oder als native Blocking-Verknüpfungen auf einem echten Tracker.
- **[implement-de](./skills/engineering/implement-de/SKILL.md)** — Baut die Arbeit aus einer Spec oder einer Menge Tickets, treibt dabei `/tdd-de` an vorab vereinbarten Nähten und schließt vor dem Commit mit `/code-review-de` ab.
- **[wayfinder-de](./skills/engineering/wayfinder-de/SKILL.md)** — Plant ein riesiges Arbeitspaket, größer als eine Agenten-Sitzung fassen kann, als gemeinsame Map von Untersuchungs-Tickets im Issue-Tracker — und löst sie eines nach dem anderen auf, bis der Weg zum Ziel klar ist.

**Model-invoked**

- **[prototype-de](./skills/engineering/prototype-de/SKILL.md)** — Baut einen Wegwerf-Prototyp, um eine Entwurfsfrage zu beantworten — eine lauffähige Terminal-App für Zustands-/Logikfragen oder mehrere radikal verschiedene UI-Varianten, umschaltbar auf einer Route.
- **[diagnosing-bugs-de](./skills/engineering/diagnosing-bugs-de/SKILL.md)** — Disziplinierte Diagnose-Schleife für harte Bugs und Performance-Regressionen: reproduzieren → minimieren → Hypothesen bilden → instrumentieren → beheben → Regressionstest.
- **[research-de](./skills/engineering/research-de/SKILL.md)** — Untersucht eine Frage anhand vertrauenswürdiger Primärquellen und hält die Ergebnisse als Markdown-Datei mit Quellenangaben im Repo fest, ausgeführt als Hintergrund-Agent.
- **[tdd-de](./skills/engineering/tdd-de/SKILL.md)** — Testgetriebene Entwicklung mit Rot-Grün-Refactor-Schleife. Baut Features oder behebt Bugs, einen vertikalen Slice nach dem anderen.
- **[domain-modeling-de](./skills/engineering/domain-modeling-de/SKILL.md)** — Baut und schärft das Domänenmodell eines Projekts aktiv — hinterfragt Begriffe gegen das Glossar, prüft mit Randfall-Szenarien unter Druck und aktualisiert `CONTEXT.md` und ADRs laufend.
- **[codebase-design-de](./skills/engineering/codebase-design-de/SKILL.md)** — Gemeinsame Disziplin und gemeinsames Vokabular für den Entwurf tiefer Module: viel Verhalten hinter einer kleinen Schnittstelle, platziert an einer sauberen Naht, testbar durch diese Schnittstelle.
- **[code-review-de](./skills/engineering/code-review-de/SKILL.md)** — Review des Diffs seit einem festen Punkt entlang zweier Achsen: **Standards** (hält es die Coding-Standards des Repos plus eine Fowler-Smell-Grundlinie ein?) und **Spec** (setzt es das ursprüngliche Issue/PRD getreu um?), ausgeführt als parallele Sub-Agenten, damit keiner den anderen verunreinigt.
- **[resolving-merge-conflicts-de](./skills/engineering/resolving-merge-conflicts-de/SKILL.md)** — Arbeitet einen laufenden git-Merge- oder Rebase-Konflikt Hunk für Hunk ab, löst nach Absicht auf, zurückverfolgt zur Primärquelle jeder Seite, und bringt die Operation zu Ende — nie `--abort`.

### Produktivität

Allgemeine Arbeitswerkzeuge, nicht codespezifisch.

**User-invoked**

- **[grill-me-de](./skills/productivity/grill-me-de/SKILL.md)** — Lass dich unerbittlich zu einem Plan oder Entwurf interviewen, bis jeder Zweig des Entscheidungsbaums aufgelöst ist.
- **[handoff-de](./skills/productivity/handoff-de/SKILL.md)** — Verdichtet das laufende Gespräch zu einem Übergabedokument, damit ein anderer Agent die Arbeit fortsetzen kann.
- **[teach-de](./skills/productivity/teach-de/SKILL.md)** — Bringt dem Nutzer über mehrere Sitzungen eine neue Fähigkeit oder ein Konzept bei und nutzt dabei das aktuelle Verzeichnis als zustandsbehafteten Lern-Arbeitsbereich.
- **[writing-great-skills-de](./skills/productivity/writing-great-skills-de/SKILL.md)** — Referenz dafür, Skills gut zu schreiben und zu überarbeiten: das Vokabular und die Prinzipien, die einen Skill vorhersagbar machen.

**Model-invoked**

- **[grilling-de](./skills/productivity/grilling-de/SKILL.md)** — Interviewt den Nutzer unerbittlich zu einem Plan, einer Entscheidung oder einer Idee, bis jeder Zweig des Entscheidungsbaums aufgelöst ist. Die wiederverwendbare Schleife hinter `grill-me-de` und `grill-with-docs-de`.
