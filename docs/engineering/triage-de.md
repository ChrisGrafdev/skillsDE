Schnellstart:

```bash
npx skills add ChrisGrafdev/skillsDE --skill=triage-de
```

```bash
npx skills update triage-de
```

[Quelle](https://github.com/ChrisGrafdev/skillsDE/tree/main/skills/engineering/triage-de)

## Was es tut

`triage-de` bewegt Issues im Tracker deines Projekts durch eine kleine **Zustandsmaschine** von Triage-Rollen — einordnen, die Behauptung verifizieren, bei Bedarf in Form grillen und ein agentenbereites Briefing hinterlassen.

Es labelt nie blind. Jeder triagierte Eintrag trägt genau eine **Kategorie**-Rolle (`bug` / `enhancement`) und eine **Zustands**-Rolle (`needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`), und es *empfiehlt und wartet* — es nennt dir seine Einschätzung zu Kategorie und Zustand samt Begründung und handelt erst auf deine Anweisung hin. Bevor irgendetwas auf `ready-for-agent` befördert wird, verifiziert es zuerst die Behauptung: Ein Bug wird reproduziert, ein PR wird ausgecheckt und ausgeführt.

## Wann du danach greifst

Du rufst es auf, indem du `/triage-de` tippst und in natürlicher Sprache beschreibst, was du willst — der Agent greift nicht von sich aus danach. „Zeig mir alles, was meine Aufmerksamkeit braucht", „schauen wir uns #42 an", „setz #42 auf ready-for-agent".

Greif danach, wenn dein Issue-Tracker rohe, unbewertete Meldungen enthält und du sie sortiert, verifiziert und in Arbeit verwandelt haben willst, die ein Agent oder Mensch aufgreifen kann. Um stattdessen ein geklärtes Gespräch in eine frische Spec zu verwandeln, nimm [to-spec](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/to-spec-de.md); um eine bestehende Spec in Tickets zu zerlegen, nimm [to-tickets](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/to-tickets-de.md). `triage-de` läuft in die Gegenrichtung — es verarbeitet, was *bereits* im Tracker gelandet ist.

## Voraussetzungen

`triage-de` liest und schreibt deinen Issue-Tracker, [setup-matt-pocock-skills](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/setup-matt-pocock-skills-de.md) muss also zuvor Tracker und Label-Zuordnung konfiguriert haben. Die Rollennamen oben sind **kanonisch** — die tatsächlichen Label-Strings in deinem Tracker können abweichen, und genau diese Zuordnung liefert die Einrichtung. Die Konfiguration entscheidet außerdem, ob externe PRs als Eingangskanal zählen und wer als extern gilt.

## Ein PR ist ein Issue mit angehängtem Code

Wo der Tracker externe Pull Requests als Eingangskanal behandelt, schickt `triage-de` sie durch *dieselbe* Maschine: dieselben Kategorie-Rollen, dieselben Zustände, dieselben Übergänge — die Zustände lesen sich nur gegen den Diff statt gegen eine Meldung. `ready-for-agent` heißt, ein Briefing liegt an und ein Agent soll den nächsten Schritt am Code machen; `ready-for-human` heißt, es ist bereit zum Mergen. Die Entdeckung zeigt nur externe PRs, ein ausdrücklich benannter PR wird aber immer triagiert, unabhängig vom Autor.

## Verifizieren, bevor du briefst

Der Schritt, der `triage-de` von willkürlichem Labeln trennt, ist die Verifikation. Es reproduziert den Bug nach den Schritten des Melders oder checkt den PR aus und lässt die Tests laufen, und meldet zurück: bestätigt mit Codepfad, fehlgeschlagen oder unzureichende Angaben (was selbst ein starkes `needs-info`-Signal ist). Es fährt außerdem zwei Prüfungen gegen die Codebase — **Redundanz** (ist das schon umgesetzt? dann ist es ein `wontfix`) und **frühere Ablehnung** (sagt `.out-of-scope/` bereits Nein?). Eine bestätigte Verifikation ergibt ein weit stärkeres Agenten-Briefing; Raten nicht.

## Es funktioniert, wenn

- Jeder Eintrag, den es anfasst, mit genau einer Kategorie-Rolle und einer Zustands-Rolle endet — nie mit keiner, nie mit zwei widersprüchlichen Zuständen.
- Es dir eine Empfehlung mit Begründung reicht und wartet, statt eigenmächtig umzulabeln.
- Bugs reproduziert und PRs ausgeführt werden, bevor irgendetwas `ready-for-agent` erreicht.
- Jeder Kommentar, den es im Tracker postet, mit dem Hinweis `> *Dies wurde während der Triage von einer KI erzeugt.*` beginnt.

## Wo es hingehört

`triage-de` ist der **regelmäßige Wartungsdurchgang** über deinen Issue-Tracker — führ ihn aus, wann immer sich Meldungen stapeln, um die Warteschlange sortiert und die Spalte `ready-for-agent` vertrauenswürdig zu halten. Es sitzt vorn am Tracker, vorgelagert zur Baukette: Die Briefings, die es schreibt, sind das, was [tdd](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/tdd-de.md) später zur Umsetzung aufgreift. Braucht eine Anfrage Schärfung, stützt es sich auf [grilling](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/productivity/grilling-de.md) und [domain-modeling](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/domain-modeling-de.md), um sie Frage für Frage in Form zu grillen. Sein naher Nachbar ist [to-spec](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/to-spec-de.md), das den Tracker aus einem frischen Gespräch befüllt, während `triage-de` verarbeitet, was schon da ist. Wenn du unsicher bist, welcher Skill oder Ablauf passt, leitet dich [ask-matt](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/ask-matt-de.md) weiter.
