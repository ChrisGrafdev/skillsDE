# Agenten-Briefings schreiben

Ein Agenten-Briefing ist ein strukturierter Kommentar, der an einem GitHub-Issue oder PR gepostet wird, wenn es auf `ready-for-agent` wechselt. Es ist die maßgebliche Spezifikation, mit der ein unbeaufsichtigter Agent arbeiten wird. Der ursprüngliche Text und die Diskussion sind Kontext — das Agenten-Briefing ist der Vertrag.

Das Briefing sagt, **was der Agent tun soll**, und das gilt für beide Oberflächen: Bei einem Issue heißt das, die Änderung von null an zu bauen; bei einem PR ist es das, was *am bestehenden Diff* noch zu tun ist — fertigstellen, Lücken schließen, Review-Punkte abarbeiten. Dieselben Prinzipien in beiden Fällen; das PR-Beispiel unten zeigt den Unterschied.

## Prinzipien

### Haltbarkeit vor Präzision

Das Issue kann Tage oder Wochen in `ready-for-agent` liegen. Die Codebase ändert sich in der Zwischenzeit. Schreib das Briefing so, dass es nützlich bleibt, auch wenn Dateien umbenannt, verschoben oder umgebaut werden.

- **Beschreibe** Schnittstellen, Typen und Verhaltensverträge
- **Benenne** konkrete Typen, Funktionssignaturen oder Konfigurationsformen, nach denen der Agent suchen oder die er ändern soll
- **Verweise nicht** auf Dateipfade — sie veralten
- **Verweise nicht** auf Zeilennummern
- **Setze nicht voraus**, dass die aktuelle Implementierungsstruktur bestehen bleibt

### Verhaltensbezogen, nicht prozedural

Beschreibe, **was** das System tun soll, nicht **wie** es zu implementieren ist. Der Agent erkundet die Codebase frisch und trifft seine eigenen Implementierungsentscheidungen.

- **Gut:** „Der Typ `SkillConfig` soll ein optionales Feld `schedule` vom Typ `CronExpression` akzeptieren"
- **Schlecht:** „Öffne src/types/skill.ts und füge in Zeile 42 ein schedule-Feld hinzu"
- **Gut:** „Ruft ein Nutzer `/triage-de` ohne Argumente auf, soll er eine Übersicht der Issues sehen, die Aufmerksamkeit brauchen"
- **Schlecht:** „Füge ein switch-Statement in der Haupt-Handler-Funktion hinzu"

### Vollständige Abnahmekriterien

Der Agent muss wissen, wann er fertig ist. Jedes Agenten-Briefing braucht konkrete, überprüfbare Abnahmekriterien. Jedes Kriterium soll für sich prüfbar sein.

- **Gut:** „`gh issue list --label needs-triage` liefert Issues, die die erste Einordnung durchlaufen haben"
- **Schlecht:** „Triage soll korrekt funktionieren"

### Ausdrückliche Umfangsgrenzen

Sag, was außerhalb des Umfangs liegt. Das hält den Agenten davon ab, zu vergolden oder Annahmen über benachbarte Features zu treffen.

## Vorlage

```markdown
## Agenten-Briefing

**Kategorie:** bug / enhancement
**Zusammenfassung:** einzeilige Beschreibung dessen, was passieren muss

**Aktuelles Verhalten:**
Beschreibe, was jetzt passiert. Bei Bugs ist das das kaputte Verhalten.
Bei Enhancements ist das der Status quo, auf dem das Feature aufbaut.

**Gewünschtes Verhalten:**
Beschreibe, was nach der Arbeit des Agenten passieren soll.
Sei konkret bei Randfällen und Fehlerbedingungen.

**Wesentliche Schnittstellen:**
- `TypName` — was sich ändern muss und warum
- Rückgabetyp von `funktionsName()` — was er aktuell liefert und was er liefern soll
- Konfigurationsform — welche neuen Optionen nötig sind

**Abnahmekriterien:**
- [ ] Konkretes, überprüfbares Kriterium 1
- [ ] Konkretes, überprüfbares Kriterium 2
- [ ] Konkretes, überprüfbares Kriterium 3

**Nicht im Umfang:**
- Was in diesem Issue NICHT geändert oder angegangen werden soll
- Benachbartes Feature, das verwandt wirkt, aber getrennt ist
```

## Beispiele

### Gutes Agenten-Briefing (Bug)

```markdown
## Agenten-Briefing

**Kategorie:** bug
**Zusammenfassung:** Das Kürzen von Skill-Beschreibungen trennt mitten im Wort und erzeugt kaputte Ausgabe

**Aktuelles Verhalten:**
Überschreitet eine Skill-Beschreibung 1024 Zeichen, wird sie exakt bei
1024 Zeichen abgeschnitten, ohne Rücksicht auf Wortgrenzen. Das erzeugt
Beschreibungen, die mitten im Wort enden (z. B. "Nutze diesen Skill, wenn der Nutzer konfi").

**Gewünschtes Verhalten:**
Das Kürzen soll an der letzten Wortgrenze vor 1024 Zeichen trennen
und "..." anhängen, um die Kürzung anzuzeigen.

**Wesentliche Schnittstellen:**
- Das Feld `description` des Typs `SkillMetadata` — keine Typänderung nötig,
  aber die Validierungs-/Verarbeitungslogik, die es befüllt, muss Wortgrenzen
  respektieren
- Jede Funktion, die das Frontmatter von SKILL.md liest und die Beschreibung extrahiert

**Abnahmekriterien:**
- [ ] Beschreibungen unter 1024 Zeichen bleiben unverändert
- [ ] Beschreibungen über 1024 Zeichen werden an der letzten Wortgrenze
      vor 1024 Zeichen gekürzt
- [ ] Gekürzte Beschreibungen enden mit "..."
- [ ] Die Gesamtlänge inklusive "..." überschreitet 1024 Zeichen nicht

**Nicht im Umfang:**
- Die Grenze von 1024 Zeichen selbst zu ändern
- Unterstützung mehrzeiliger Beschreibungen
```

### Gutes Agenten-Briefing (Enhancement)

```markdown
## Agenten-Briefing

**Kategorie:** enhancement
**Zusammenfassung:** Unterstützung für ein Verzeichnis `.out-of-scope/` ergänzen, um abgelehnte Feature-Wünsche festzuhalten

**Aktuelles Verhalten:**
Wird ein Feature-Wunsch abgelehnt, wird das Issue mit dem Label `wontfix`
und einem Kommentar geschlossen. Es gibt keine dauerhafte Aufzeichnung der
Entscheidung oder ihrer Begründung. Bei künftigen ähnlichen Anfragen muss
der Maintainer sich an die frühere Diskussion erinnern oder sie suchen.

**Gewünschtes Verhalten:**
Abgelehnte Feature-Wünsche sollen in Dateien `.out-of-scope/<konzept>.md`
dokumentiert werden, die Entscheidung, Begründung und Links zu allen Issues
festhalten, die das Feature gewünscht haben. Bei der Triage neuer Issues
sollen diese Dateien auf Treffer geprüft werden.

**Wesentliche Schnittstellen:**
- Markdown-Dateiformat in `.out-of-scope/` — jede Datei hat eine Überschrift
  `# Konzeptname`, eine Zeile `**Entscheidung:**`, eine Zeile `**Grund:**`
  und eine Liste `**Frühere Anfragen:**` mit Issue-Links
- Der Triage-Workflow soll alle Dateien `.out-of-scope/*.md` früh lesen
  und eingehende Issues per Konzeptähnlichkeit dagegen abgleichen

**Abnahmekriterien:**
- [ ] Das Schließen eines Features als wontfix legt eine Datei in `.out-of-scope/` an oder aktualisiert sie
- [ ] Die Datei enthält Entscheidung, Begründung und Link zum geschlossenen Issue
- [ ] Existiert bereits eine passende `.out-of-scope/`-Datei, wird das neue Issue
      an deren Liste "Frühere Anfragen" angehängt, statt ein Duplikat anzulegen
- [ ] Während der Triage werden bestehende `.out-of-scope/`-Dateien geprüft und
      zur Sprache gebracht, wenn ein neues Issue zu einer früheren Ablehnung passt

**Nicht im Umfang:**
- Automatischer Abgleich (ein Mensch bestätigt den Treffer)
- Wiedereröffnen zuvor abgelehnter Features
- Fehlermeldungen (nur abgelehnte Enhancements gehen nach `.out-of-scope/`)
```

### Gutes Agenten-Briefing (PR)

Bei einem PR beschreibt „Aktuelles Verhalten" den Stand des Diffs, und das Briefing fordert den Agenten auf, ihn fertigzustellen oder zu korrigieren, statt von null zu bauen.

```markdown
## Agenten-Briefing

**Kategorie:** enhancement
**Zusammenfassung:** Das vom Beitragenden begonnene Flag `--json` für `triage list` fertigstellen

**Aktuelles Verhalten:**
Der PR fügt ein Flag `--json` hinzu, das die Issue-Liste als JSON serialisiert.
Der Gutfall funktioniert, und der Diff passt zur Befehlsstruktur des Projekts.
Zwei Lücken bleiben: Fehler werden weiterhin als menschenlesbarer Text ausgegeben
(nicht als JSON), und das neue Flag hat keine Testabdeckung.

**Gewünschtes Verhalten:**
Mit `--json` ist jede Ausgabe — auch Fehler — wohlgeformtes JSON auf stdout,
und die Exit-Codes des Befehls bleiben unverändert. Die bestehende
menschenlesbare Ausgabe bleibt unangetastet, wenn das Flag fehlt.

**Wesentliche Schnittstellen:**
- Der Fehlerpfad des Befehls soll unter `--json` ein `{ "error": string }` ausgeben
  statt des Klartextfehlers
- Nutze den Serialisierer wieder, den der PR bereits ergänzt hat; führ keinen zweiten ein

**Abnahmekriterien:**
- [ ] `triage list --json` gibt für Erfolgs- und Fehlerfall gültiges JSON aus
- [ ] Die Exit-Codes entsprechen denen des Befehls ohne JSON
- [ ] Ein Test deckt die `--json`-Erfolgsausgabe und einen Fehlerfall ab
- [ ] Die Standardausgabe (ohne JSON) ist Byte für Byte unverändert

**Nicht im Umfang:**
- `--json` für weitere Befehle zu ergänzen
- Die JSON-Form der Erfolgs-Nutzlast zu ändern, die der PR bereits definiert hat
```

### Schlechtes Agenten-Briefing

```markdown
## Agenten-Briefing

**Zusammenfassung:** Den Triage-Bug beheben

**Was zu tun ist:**
Das Triage-Ding ist kaputt. Sieh in der Hauptdatei nach und repariere es.
Die Funktion um Zeile 150 herum hat das Problem.

**Zu ändernde Dateien:**
- src/triage/handler.ts (Zeile 150)
- src/types.ts (Zeile 42)
```

Das ist schlecht, weil:
- keine Kategorie
- vage Beschreibung („das Triage-Ding ist kaputt")
- Verweise auf Dateipfade und Zeilennummern, die veralten werden
- keine Abnahmekriterien
- keine Umfangsgrenzen
- keine Beschreibung von aktuellem vs. gewünschtem Verhalten
