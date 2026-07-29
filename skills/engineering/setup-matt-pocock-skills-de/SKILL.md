---
name: setup-matt-pocock-skills-de
description: Konfiguriert dieses Repo für die Engineering-Skills — richtet Issue-Tracker, Vokabular der Triage-Labels und Layout der Domänen-Doku ein. Einmal ausführen, bevor die anderen Engineering-Skills zum ersten Mal genutzt werden.
disable-model-invocation: true
---

# Matt Pococks Skills einrichten

Erzeuge die Repo-Konfiguration, die die Engineering-Skills voraussetzen:

- **Issue-Tracker** — wo die Issues liegen (standardmäßig GitHub; lokales Markdown wird ebenfalls direkt unterstützt)
- **Triage-Labels** — die Strings für die fünf kanonischen Triage-Rollen
- **Domänen-Doku** — wo `CONTEXT.md` und ADRs liegen, und die Regeln für ihre Nutzung

Das ist ein prompt-getriebener Skill, kein deterministisches Skript. Erkunde, stell das Gefundene dar, bestätige mit dem Nutzer, schreib dann.

## Ablauf

### 1. Erkunden

Sieh dir das aktuelle Repo an, um seinen Ausgangszustand zu verstehen. Lies, was existiert; nimm nichts an:

- `git remote -v` und `.git/config` — ist das ein GitHub-Repo? Welches?
- `AGENTS.md` und `CLAUDE.md` im Wurzelverzeichnis — existiert eines davon? Gibt es dort bereits einen Abschnitt `## Agent skills`?
- `CONTEXT.md` und `CONTEXT-MAP.md` im Wurzelverzeichnis
- `docs/adr/` und etwaige Verzeichnisse `src/*/docs/adr/`
- `docs/agents/` — existiert die frühere Ausgabe dieses Skills bereits?
- `.scratch/` — Hinweis darauf, dass bereits eine lokale Markdown-Konvention als Issue-Tracker genutzt wird
- Ist der Skill `triage-de` installiert? (ein Ordner `triage-de` neben diesem, oder `triage-de` unter deinen verfügbaren Skills.) Das entscheidet, ob Abschnitt B überhaupt läuft.
- Monorepo-Anzeichen — eine `pnpm-workspace.yaml`, ein Feld `workspaces` in `package.json` oder ein gefülltes `packages/*` mit eigenem `src/`. Nur in einem wirklich großen Multi-Paket-Repo vorhanden; ihr Fehlen bedeutet Einzelkontext, und das ist fast jedes Repo.

### 2. Befunde darstellen und fragen

Fasse zusammen, was da ist und was fehlt. Nimm dann die Abschnitte der Reihe nach — ein Abschnitt, eine Antwort, dann der nächste.

Führe jeden Abschnitt mit der empfohlenen Antwort an, damit der Nutzer sie mit einem Wort annehmen kann. Gib nur dann eine einzeilige Erläuterung, wenn die Wahl sich wirklich verzweigt; überspring den Abschnitt ganz, wenn die Erkundung ihn bereits geklärt hat (Abschnitt B, wenn `triage-de` nicht installiert ist; Abschnitt C, wenn es kein Monorepo gibt).

**Abschnitt A — Issue-Tracker.**

> Erläuterung: Der „Issue-Tracker" ist der Ort, an dem die Issues dieses Repos liegen. Skills wie `to-tickets-de`, `triage-de`, `to-spec-de` und `qa` lesen daraus und schreiben hinein — sie müssen wissen, ob sie `gh issue create` aufrufen, eine Markdown-Datei unter `.scratch/` schreiben oder einem anderen Workflow folgen sollen, den du beschreibst. Wähle den Ort, an dem du die Arbeit für dieses Repo tatsächlich verfolgst.

Grundhaltung: Diese Skills wurden für GitHub entworfen. Zeigt ein `git remote` auf GitHub, schlag das vor. Zeigt ein `git remote` auf GitLab (`gitlab.com` oder eine selbst gehostete Instanz), schlag GitLab vor. Sonst (oder wenn der Nutzer es anders will), biete an:

- **GitHub** — Issues liegen in den GitHub Issues des Repos (nutzt die `gh`-CLI)
- **GitLab** — Issues liegen in den GitLab Issues des Repos (nutzt die [`glab`](https://gitlab.com/gitlab-org/cli)-CLI)
- **Lokales Markdown** — Issues liegen als Dateien unter `.scratch/<feature>/` in diesem Repo (gut für Solo-Projekte oder Repos ohne Remote)
- **Anderes** (Jira, Linear usw.) — bitte den Nutzer, den Workflow in einem Absatz zu beschreiben; der Skill hält ihn als freie Prosa fest

Halte die Wahl in `docs/agents/issue-tracker.md` fest. Die Vorlagen für GitHub und GitLab tragen ein Flag „PRs als Eingangskanal", standardmäßig **aus** — lass es aus und sprich es nicht an; wer externe PRs in der Triage-Warteschlange will, kann das Flag später in der Datei umlegen.

**Abschnitt B — Vokabular der Triage-Labels.** Überspring diesen Abschnitt vollständig, wenn der Skill `triage-de` nicht installiert ist (die Erkundung hat es dir gesagt) — ein nicht installierter Skill braucht keine Labels.

Ist er installiert, stell genau eine Frage:

> Willst du die Standard-Triage-Labels behalten? (empfohlen: **ja**)

Die Standardwerte sind die fünf kanonischen Rollen, jeder Label-String gleich seinem Namen: `needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`. Bei **ja** schreib sie unverändert. Nur wenn der Nutzer nein sagt — meist, weil sein Tracker bereits andere Namen nutzt (z. B. `bug:triage` für `needs-triage`) —, sammle die Abweichungen ein, damit `triage-de` bestehende Labels vergibt, statt Duplikate anzulegen.

**Abschnitt C — Domänen-Doku.** Standard ist **Einzelkontext** — eine `CONTEXT.md` + `docs/adr/` im Wurzelverzeichnis. Das passt auf fast jedes Repo; schreib es ohne zu fragen.

Biete **Mehrkontext** — eine `CONTEXT-MAP.md` im Wurzelverzeichnis, die auf `CONTEXT.md`-Dateien je Kontext zeigt — nur an, wenn die Erkundung Monorepo-Anzeichen gefunden hat. Bestätige dann, welches Layout gewünscht ist.

### 3. Bestätigen und bearbeiten lassen

Zeig dem Nutzer einen Entwurf von:

- dem Block `## Agent skills`, der in `CLAUDE.md` bzw. `AGENTS.md` eingefügt wird (Auswahlregeln siehe Schritt 4)
- den Inhalten von `docs/agents/issue-tracker.md`, `docs/agents/domain.md` und `docs/agents/triage-labels.md` (Letzteres nur, wenn `triage-de` installiert ist)

Lass ihn vor dem Schreiben Änderungen vornehmen.

### 4. Schreiben

**Die zu bearbeitende Datei wählen:**

- Existiert `CLAUDE.md`, bearbeite sie.
- Sonst, falls `AGENTS.md` existiert, bearbeite diese.
- Existiert keine von beiden, frag den Nutzer, welche angelegt werden soll — entscheide das nicht für ihn.

Lege niemals `AGENTS.md` an, wenn `CLAUDE.md` bereits existiert (oder umgekehrt) — bearbeite immer die, die schon da ist.

Existiert in der gewählten Datei bereits ein Block `## Agent skills`, aktualisiere seinen Inhalt an Ort und Stelle, statt ein Duplikat anzuhängen. Überschreib keine Änderungen des Nutzers an den umliegenden Abschnitten.

Der Block:

```markdown
## Agent skills

### Issue tracker

[einzeilige Zusammenfassung, wo Issues verfolgt werden]. Siehe `docs/agents/issue-tracker.md`.

### Triage labels

[einzeilige Zusammenfassung des Label-Vokabulars]. Siehe `docs/agents/triage-labels.md`.

### Domain docs

[einzeilige Zusammenfassung des Layouts — „single-context" oder „multi-context"]. Siehe `docs/agents/domain.md`.
```

Nimm den Unterblock `### Triage labels` auf und schreibe `docs/agents/triage-labels.md` nur dann, wenn `triage-de` installiert ist und Abschnitt B gelaufen ist. Sonst entfallen beide.

Schreib danach die Doku-Dateien und nutze die Ausgangsvorlagen in diesem Skill-Ordner als Startpunkt:

- [issue-tracker-github.md](./issue-tracker-github.md) — Issue-Tracker GitHub
- [issue-tracker-gitlab.md](./issue-tracker-gitlab.md) — Issue-Tracker GitLab
- [issue-tracker-local.md](./issue-tracker-local.md) — Issue-Tracker als lokales Markdown
- [triage-labels.md](./triage-labels.md) — Label-Zuordnung (nur wenn `triage-de` installiert ist)
- [domain.md](./domain.md) — Nutzungsregeln und Layout der Domänen-Doku

Für „andere" Issue-Tracker schreibe `docs/agents/issue-tracker.md` von Grund auf anhand der Beschreibung des Nutzers.

### 5. Fertig

Sag dem Nutzer, dass die Einrichtung abgeschlossen ist und welche Engineering-Skills nun aus diesen Dateien lesen. Erwähne, dass er `docs/agents/*.md` später direkt bearbeiten kann — diesen Skill erneut auszuführen ist nur nötig, wenn er den Issue-Tracker wechseln oder von vorn anfangen will.
