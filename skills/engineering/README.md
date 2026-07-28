# Engineering

Skills für die tägliche Arbeit am Code.

## User-invoked

Nur erreichbar, wenn du sie tippst (Claude Code: `disable-model-invocation: true`; Codex: `policy.allow_implicit_invocation: false` in `agents/openai.yaml`).

- **[ask-matt-de](./ask-matt-de/SKILL.md)** — Frag nach, welcher Skill oder Ablauf zu deiner Lage passt. Ein Router über die user-invoked Skills in diesem Repo.
- **[grill-with-docs-de](./grill-with-docs-de/SKILL.md)** — Grilling-Sitzung, die zugleich das Domänenmodell des Projekts baut, Begriffe schärft und `CONTEXT.md` sowie ADRs laufend aktualisiert.
- **[triage-de](./triage-de/SKILL.md)** — Bewegt Issues durch eine Zustandsmaschine von Triage-Rollen.
- **[improve-codebase-architecture-de](./improve-codebase-architecture-de/SKILL.md)** — Durchsucht eine Codebase nach Gelegenheiten zum Vertiefen, stellt sie als visuellen HTML-Bericht dar und grillt danach die von dir gewählte Gelegenheit durch.
- **[setup-matt-pocock-skills-de](./setup-matt-pocock-skills-de/SKILL.md)** — Konfiguriert dieses Repo für die Engineering-Skills (Issue-Tracker, Triage-Labels, Layout der Domänen-Doku). Einmal pro Repo ausführen.
- **[to-spec-de](./to-spec-de/SKILL.md)** — Verwandelt das laufende Gespräch in eine Spec und veröffentlicht sie im Issue-Tracker.
- **[to-tickets-de](./to-tickets-de/SKILL.md)** — Zerlegt jeden Plan, jede Spec oder jedes Gespräch in Tracer-Bullet-Tickets, von denen jedes seine blockierenden Kanten deklariert — als Text in einer lokalen Datei oder als native Blocking-Verknüpfungen auf einem echten Tracker.
- **[implement-de](./implement-de/SKILL.md)** — Baut die Arbeit aus einer Spec oder einer Menge Tickets, treibt dabei `/tdd-de` an vorab vereinbarten Nähten und schließt vor dem Commit mit `/code-review-de` ab.
- **[wayfinder-de](./wayfinder-de/SKILL.md)** — Plant ein riesiges Arbeitspaket — größer, als eine Agenten-Sitzung fassen kann — als gemeinsame Map von Entscheidungs-Tickets im Issue-Tracker, eines nach dem anderen aufgelöst, bis der Weg zum Ziel klar ist.

## Model-invoked

Vom Modell oder vom Nutzer erreichbar (reiche Auslöser-Formulierung, damit das Modell danach greifen kann).

- **[prototype-de](./prototype-de/SKILL.md)** — Baut einen Wegwerf-Prototyp, um eine Entwurfsfrage zu beantworten: eine lauffähige Terminal-App für Zustand/Logik oder mehrere umschaltbare UI-Varianten.
- **[diagnosing-bugs-de](./diagnosing-bugs-de/SKILL.md)** — Disziplinierte Diagnose-Schleife für harte Bugs und Performance-Regressionen: reproduzieren → minimieren → Hypothesen bilden → instrumentieren → beheben → Regressionstest.
- **[research-de](./research-de/SKILL.md)** — Untersucht eine Frage anhand vertrauenswürdiger Primärquellen und hält die Ergebnisse als Markdown-Datei mit Quellenangaben im Repo fest, ausgeführt als Hintergrund-Agent.
- **[tdd-de](./tdd-de/SKILL.md)** — Testgetriebene Entwicklung mit Rot-Grün-Refactor-Schleife. Baut Features oder behebt Bugs, einen vertikalen Slice nach dem anderen.
- **[domain-modeling-de](./domain-modeling-de/SKILL.md)** — Baut und schärft das Domänenmodell eines Projekts aktiv — hinterfragt Begriffe, prüft mit Szenarien unter Druck, aktualisiert `CONTEXT.md` und ADRs laufend.
- **[codebase-design-de](./codebase-design-de/SKILL.md)** — Gemeinsame Disziplin und gemeinsames Vokabular für den Entwurf tiefer Module: kleine Schnittstellen, saubere Nähte, testbar durch die Schnittstelle.
- **[code-review-de](./code-review-de/SKILL.md)** — Review des Diffs seit einem festen Punkt entlang zweier Achsen: **Standards** (hält es die Coding-Standards des Repos plus eine Fowler-Smell-Grundlinie ein?) und **Spec** (setzt es das ursprüngliche Issue/PRD getreu um?), ausgeführt als parallele Sub-Agenten.
- **[resolving-merge-conflicts-de](./resolving-merge-conflicts-de/SKILL.md)** — Arbeitet einen laufenden git-Merge- oder Rebase-Konflikt Hunk für Hunk ab, löst nach Absicht auf, zurückverfolgt zur Primärquelle jeder Seite, und bringt die Operation zu Ende — nie `--abort`.
