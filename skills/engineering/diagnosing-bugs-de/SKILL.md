---
name: diagnosing-bugs-de
description: Diagnose-Schleife für harte Bugs und Performance-Regressionen. Nutze diesen Skill, wenn „diagnose"/„debug das" fällt, oder wenn etwas als kaputt, fehlerwerfend, fehlschlagend oder langsam gemeldet wird.
---

# Bugs diagnostizieren

Eine Disziplin für harte Bugs. Überspringe Phasen nur mit ausdrücklicher Begründung.

Lies beim Erkunden der Codebase `CONTEXT.md` (falls vorhanden), um ein klares mentales Modell der beteiligten Module zu bekommen, und sieh dir die ADRs in dem Bereich an, den du anfasst.

## Phase 1 — Eine Feedback-Schleife bauen

**Das ist der Skill.** Alles andere ist Mechanik. Hast du ein **enges** Bestanden/Durchgefallen-Signal für den Bug — eines, das bei _diesem_ Bug rot wird —, wirst du die Ursache finden; Bisection, Hypothesentests und Instrumentierung verbrauchen es nur. Hast du keines, rettet dich kein noch so langes Starren auf Code.

Steck hier unverhältnismäßig viel Aufwand hinein. **Sei aggressiv. Sei kreativ. Gib nicht auf.**

### Wege, eine zu bauen — probiere sie ungefähr in dieser Reihenfolge

1. **Fehlschlagender Test** an der Naht, die den Bug erreicht — Unit, Integration, E2E.
2. **Curl-/HTTP-Skript** gegen einen laufenden Dev-Server.
3. **CLI-Aufruf** mit einer Fixture-Eingabe, stdout gegen einen bekannt guten Snapshot gediffed.
4. **Headless-Browser-Skript** (Playwright / Puppeteer) — steuert die UI, prüft DOM/Konsole/Netzwerk.
5. **Einen aufgezeichneten Trace abspielen.** Speichere eine echte Netzwerkanfrage / ein Payload / ein Event-Log auf Platte; spiel es isoliert durch den Codepfad.
6. **Wegwerf-Harness.** Zieh eine minimale Teilmenge des Systems hoch (ein Service, gemockte Abhängigkeiten), die den Bug-Codepfad mit einem einzigen Funktionsaufruf auslöst.
7. **Property-/Fuzz-Schleife.** Ist der Bug ein „manchmal falsche Ausgabe", lass 1000 zufällige Eingaben laufen und such nach dem Fehlerbild.
8. **Bisection-Harness.** Trat der Bug zwischen zwei bekannten Zuständen auf (Commit, Datensatz, Version), automatisiere „bei Zustand X starten, prüfen, wiederholen", damit du `git bisect run` darauf ansetzen kannst.
9. **Differenz-Schleife.** Lass dieselbe Eingabe durch alte und neue Version (oder zwei Konfigurationen) laufen und diffe die Ausgaben.
10. **HITL-Bash-Skript.** Letztes Mittel. Muss ein Mensch klicken, steuere _ihn_ mit `scripts/hitl-loop.template.sh`, damit die Schleife strukturiert bleibt. Die aufgezeichnete Ausgabe fließt zu dir zurück.

Bau die richtige Feedback-Schleife, und der Bug ist zu 90 % behoben.

### Die Schleife enger ziehen

Behandle die Schleife als Produkt. Sobald du _eine_ Schleife hast, zieh sie **enger**:

- Kann ich sie schneller machen? (Setup cachen, unbeteiligte Initialisierung überspringen, Testumfang verengen.)
- Kann ich das Signal schärfer machen? (Auf das konkrete Symptom prüfen, nicht auf „ist nicht abgestürzt".)
- Kann ich sie deterministischer machen? (Zeit fixieren, RNG seeden, Dateisystem isolieren, Netzwerk einfrieren.)

Eine 30 Sekunden lange, flackernde Schleife ist kaum besser als keine; eine 2 Sekunden lange, deterministische ist eng — eine Debugging-Superkraft.

### Nichtdeterministische Bugs

Das Ziel ist keine saubere Reproduktion, sondern eine **höhere Reproduktionsrate**. Lass den Auslöser 100× laufen, parallelisiere, füge Last hinzu, verenge Zeitfenster, injiziere Sleeps. Ein Bug, der zu 50 % flackert, ist debugbar; einer mit 1 % nicht — treib die Rate hoch, bis er debugbar ist.

### Wenn du wirklich keine Schleife bauen kannst

Halt an und sag es ausdrücklich. Liste auf, was du versucht hast. Bitte den Nutzer um: (a) Zugang zu der Umgebung, in der es reproduzierbar ist, (b) ein aufgezeichnetes Artefakt (HAR-Datei, Log-Dump, Core-Dump, Bildschirmaufnahme mit Zeitstempeln) oder (c) die Erlaubnis, vorübergehend Instrumentierung in der Produktion zu ergänzen. Gehe **nicht** ohne Schleife zum Hypothetisieren über.

### Abschlusskriterium — eine enge Schleife, die rot werden kann

Phase 1 ist fertig, wenn die Schleife **eng** und **rot-fähig** ist: Du kannst **einen Befehl** benennen — einen Skriptpfad, einen Testaufruf, ein Curl —, den du **bereits mindestens einmal ausgeführt hast** (füge den Aufruf und seine Ausgabe ein), und der:

- [ ] **Rot-fähig** ist — er läuft durch den tatsächlichen Bug-Codepfad und prüft das **exakte Symptom des Nutzers**, kann also bei diesem Bug rot werden und nach der Behebung grün. Nicht „läuft ohne Fehler" — er muss _genau diesen Bug fangen_ können.
- [ ] **Deterministisch** ist — dasselbe Urteil bei jedem Lauf (bei flackernden Bugs: eine festgenagelte, hohe Reproduktionsrate, siehe oben).
- [ ] **Schnell** ist — Sekunden, nicht Minuten.
- [ ] **Agenten-ausführbar** ist — du kannst ihn unbeaufsichtigt laufen lassen; ein Mensch in der Schleife nur über `scripts/hitl-loop.template.sh`.

Ertappst du dich dabei, Code zu lesen, um eine Theorie zu bilden, bevor dieser Befehl existiert, **halt an — direkt zur Hypothese zu springen ist genau das Versagen, das dieser Skill verhindert.** Kein rot-fähiger Befehl, keine Phase 2.

## Phase 2 — Reproduzieren + minimieren

Lass die Schleife laufen. Sieh zu, wie sie rot wird — der Bug erscheint.

Bestätige:

- [ ] Die Schleife erzeugt das Fehlerbild, das der **Nutzer** beschrieben hat — nicht ein anderes, das zufällig in der Nähe liegt. Falscher Bug = falscher Fix.
- [ ] Der Fehler ist über mehrere Läufe reproduzierbar (bei nichtdeterministischen Bugs: mit einer Rate, die zum Debuggen ausreicht).
- [ ] Du hast das exakte Symptom festgehalten (Fehlermeldung, falsche Ausgabe, langsame Zeiten), damit spätere Phasen prüfen können, ob der Fix es wirklich adressiert.

### Minimieren

Sobald es rot ist, schrumpfe die Reproduktion auf das **kleinste Szenario, das noch rot wird**. Streiche Eingaben, Aufrufer, Konfiguration, Daten und Schritte **einzeln nacheinander** und lass die Schleife nach jedem Streichen erneut laufen — behalte nur, was für den Fehler tragend ist.

Warum die Mühe: Eine minimale Reproduktion verkleinert den Hypothesenraum in Phase 3 (weniger bewegliche Teile bleiben verdächtig) und wird in Phase 5 zum sauberen Regressionstest.

Fertig, wenn **jedes verbliebene Element tragend ist** — das Entfernen eines beliebigen davon macht die Schleife grün.

Gehe nicht weiter, bevor du reproduziert **und** minimiert hast.

## Phase 3 — Hypothesen bilden

Erzeuge **3–5 nach Rang geordnete Hypothesen**, bevor du eine davon testest. Nur eine Hypothese zu bilden, verankert dich an der ersten plausiblen Idee.

Jede Hypothese muss **falsifizierbar** sein: Nenne die Vorhersage, die sie macht.

> Format: „Wenn <X> die Ursache ist, dann lässt <Änderung von Y> den Bug verschwinden / macht <Änderung von Z> ihn schlimmer."

Kannst du die Vorhersage nicht formulieren, ist die Hypothese ein Bauchgefühl — verwirf oder schärfe sie.

**Zeig dem Nutzer die geordnete Liste, bevor du testest.** Er hat oft Domänenwissen, das sofort umsortiert („wir haben gerade eine Änderung an Nr. 3 deployt"), oder kennt Hypothesen, die er schon ausgeschlossen hat. Billiger Kontrollpunkt, große Zeitersparnis. Blockiere nicht darauf — ist der Nutzer nicht da, mach mit deiner Reihenfolge weiter.

## Phase 4 — Instrumentieren

Jede Sonde muss auf eine konkrete Vorhersage aus Phase 3 zeigen. **Ändere eine Variable nach der anderen.**

Werkzeug-Präferenz:

1. **Debugger / REPL-Inspektion**, wenn die Umgebung es hergibt. Ein Breakpoint schlägt zehn Logs.
2. **Gezielte Logs** an den Grenzen, die Hypothesen unterscheiden.
3. Niemals „alles loggen und greppen".

**Versieh jedes Debug-Log mit einem Kennzeichen**, z. B. `[DEBUG-a4f2]`. Das Aufräumen am Ende wird damit zu einem einzigen grep. Ungekennzeichnete Logs überleben; gekennzeichnete sterben.

**Performance-Zweig.** Bei Performance-Regressionen sind Logs meist das falsche Mittel. Stattdessen: eine Basismessung etablieren (Timing-Harness, `performance.now()`, Profiler, Query-Plan), dann halbieren. Erst messen, dann beheben.

## Phase 5 — Fix + Regressionstest

Schreib den Regressionstest **vor dem Fix** — aber nur, wenn es dafür eine **korrekte Naht** gibt.

Eine korrekte Naht ist eine, an der der Test das **echte Bug-Muster** so auslöst, wie es an der Aufrufstelle auftritt. Ist die einzige verfügbare Naht zu flach (Test mit einem Aufrufer, obwohl der Bug mehrere braucht; ein Unit-Test, der die auslösende Kette nicht nachbilden kann), gibt ein Regressionstest dort falsche Sicherheit.

**Existiert keine korrekte Naht, ist genau das der Befund.** Halte ihn fest. Die Architektur der Codebase verhindert, dass der Bug festgenagelt werden kann. Markiere das für die nächste Phase.

Existiert eine korrekte Naht:

1. Mach aus der minimierten Reproduktion einen fehlschlagenden Test an dieser Naht.
2. Sieh zu, wie er fehlschlägt.
3. Wende den Fix an.
4. Sieh zu, wie er besteht.
5. Lass die Feedback-Schleife aus Phase 1 erneut gegen das ursprüngliche (nicht minimierte) Szenario laufen.

## Phase 6 — Aufräumen + Nachbetrachtung

Erforderlich, bevor du „fertig" sagst:

- [ ] Die ursprüngliche Reproduktion reproduziert nicht mehr (Schleife aus Phase 1 erneut laufen lassen)
- [ ] Der Regressionstest besteht (oder das Fehlen einer Naht ist dokumentiert)
- [ ] Sämtliche `[DEBUG-...]`-Instrumentierung ist entfernt (`grep` auf das Kennzeichen)
- [ ] Wegwerf-Prototypen sind gelöscht (oder an einen klar gekennzeichneten Debug-Ort verschoben)
- [ ] Die Hypothese, die sich als richtig erwiesen hat, steht in der Commit-/PR-Nachricht — damit der nächste Debugger daraus lernt

**Frag dann: Was hätte diesen Bug verhindert?** Läuft die Antwort auf eine architektonische Änderung hinaus (keine gute Testnaht, verhedderte Aufrufer, verborgene Kopplung), übergib mit den Details an den Skill `/improve-codebase-architecture-de`. Gib die Empfehlung **nachdem** der Fix drin ist, nicht vorher — du weißt jetzt mehr als am Anfang.
