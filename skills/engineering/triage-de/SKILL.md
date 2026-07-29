---
name: triage-de
description: Bewegt Issues und externe PRs durch eine Zustandsmaschine von Triage-Rollen — einordnen, verifizieren, bei Bedarf grillen und agententaugliche Briefings schreiben.
disable-model-invocation: true
---

# Triage

Bewege Issues im Issue-Tracker des Projekts durch eine kleine Zustandsmaschine von Triage-Rollen.

Behandelt dieses Repo externe Pull Requests als Eingangskanal (siehe Issue-Tracker-Konfiguration), deckt die Triage sie mit ab: **Ein PR ist ein Issue mit angehängtem Code** — dieselben Rollen, dieselben Zustände, dieselbe Maschine, mit ein paar unten als „bei einem PR" markierten Abweichungen. Löse ein nacktes `#42` gemäß Tracker-Konfiguration zu einem Issue oder PR auf.

Jeder Kommentar und jedes Issue, das während der Triage im Issue-Tracker gepostet wird, **muss** mit diesem Hinweis beginnen:

```
> *Dies wurde während der Triage von einer KI erzeugt.*
```

## Referenzdokumente

- [AGENT-BRIEF.md](AGENT-BRIEF.md) — wie man dauerhafte Agenten-Briefings schreibt
- [OUT-OF-SCOPE.md](OUT-OF-SCOPE.md) — wie die Wissensbasis `.out-of-scope/` funktioniert

## Rollen

Zwei **Kategorie**-Rollen:

- `bug` — etwas ist kaputt
- `enhancement` — neues Feature oder Verbesserung

Fünf **Zustands**-Rollen:

- `needs-triage` — der Maintainer muss bewerten
- `needs-info` — wartet auf weitere Informationen des Melders
- `ready-for-agent` — vollständig spezifiziert, bereit für einen unbeaufsichtigten Agenten
- `ready-for-human` — braucht Umsetzung durch einen Menschen
- `wontfix` — wird nicht bearbeitet

Bei einem PR lesen sich dieselben Zustände gegen den angehängten Code: `ready-for-agent` heißt, ein Briefing liegt an und ein Agent soll den nächsten Schritt am Diff machen; `ready-for-human` heißt, ein Mensch kann mergen.

Jedes triagierte Issue trägt genau eine Kategorie-Rolle und eine Zustands-Rolle. Widersprechen sich Zustands-Rollen, melde das und frag den Maintainer, bevor du irgendetwas anderes tust.

Das sind die kanonischen Rollennamen — die tatsächlich im Issue-Tracker verwendeten Label-Strings können abweichen. Die Zuordnung sollte dir bereitgestellt worden sein — führe sonst `/setup-matt-pocock-skills-de` aus.

Zustandsübergänge: Ein Issue ohne Label geht normalerweise zuerst auf `needs-triage`; von dort wandert es nach `needs-info`, `ready-for-agent`, `ready-for-human` oder `wontfix`. `needs-info` kehrt zu `needs-triage` zurück, sobald der Melder antwortet. Der Maintainer kann jederzeit übersteuern — melde Übergänge, die ungewöhnlich wirken, und frag nach, bevor du weitermachst.

## Aufruf

Der Maintainer ruft `/triage-de` auf und beschreibt in natürlicher Sprache, was er will. Deute die Anfrage und handle. Beispiele:

- „Zeig mir alles, was meine Aufmerksamkeit braucht"
- „Schauen wir uns #42 an" (Issue oder PR)
- „Setz #42 auf ready-for-agent"
- „Was ist bereit für Agenten?"

## Zeigen, was Aufmerksamkeit braucht

Frag den Issue-Tracker ab und stelle drei Körbe dar, älteste zuerst:

1. **Ohne Label** — nie triagiert.
2. **`needs-triage`** — Bewertung läuft.
3. **`needs-info` mit Aktivität des Melders seit den letzten Triage-Notizen** — braucht erneute Bewertung.

Sind PRs im Umfang, nimm externe PRs in diese Körbe auf und kennzeichne jede Zeile mit `[PR]` oder `[issue]`. Die Entdeckung zeigt nur *externe* PRs (wer als extern gilt, definiert die Tracker-Konfiguration) — der laufende PR eines Mitarbeitenden ist keine Triage-Arbeit. Dieser Filter gilt nur für die Entdeckung; ein ausdrücklich benannter PR wird immer triagiert, unabhängig vom Autor.

Zeige Anzahlen und eine einzeilige Zusammenfassung pro Eintrag. Lass den Maintainer wählen.

## Ein bestimmtes Issue oder einen PR triagieren

1. **Kontext sammeln.** Lies das vollständige Issue oder den PR (Text, Kommentare, Labels, Autor, Daten; bei einem PR auch den Diff). Wert alle früheren Triage-Notizen aus, damit du geklärte Fragen nicht erneut stellst. Erkunde die Codebase mit dem Domänen-Glossar des Projekts und respektiere die ADRs im betroffenen Bereich. Führe zwei Prüfungen gegen die Codebase durch: (a) **Redundanz** — such nach einer bestehenden Umsetzung des gewünschten Verhaltens anhand des Domänenkonzepts (nicht nur nach dem Wortlaut der Anfrage) und berichte, wo du gesucht hast. Wirst du fündig, ist es ein bereits umgesetztes `wontfix` (Schritt 5). (b) **Frühere Ablehnung** — lies `.out-of-scope/*.md` und bring alles zur Sprache, was dieser Anfrage ähnelt.

2. **Empfehlen.** Nenne dem Maintainer deine Empfehlung für Kategorie und Zustand samt Begründung, dazu eine kurze, für die Anfrage relevante Zusammenfassung der Codebase — inklusive der Frage, ob es bereits umgesetzt ist. Warte auf Anweisung.

3. **Die Behauptung verifizieren.** Prüfe vor jedem Grillen, ob die Behauptung standhält. Bei einem Bug: reproduziere ihn nach den Schritten des Melders. Bei einem PR: bestätige, dass der Diff tut, was er behauptet — checke ihn aus, lass die relevanten Tests oder Befehle laufen. Berichte, was passiert ist: bestätigt (mit Codepfad), fehlgeschlagen oder unzureichende Angaben (ein starkes Signal für `needs-info`). Eine bestätigte Verifikation ergibt ein deutlich stärkeres Agenten-Briefing.

4. **Grillen (falls nötig).** Muss die Anfrage ausgearbeitet werden, führe die Skills `/grilling-de` und `/domain-modeling-de` gemeinsam aus — grill sie Frage für Frage in Form, schärfe dabei Domänenbegriffe und aktualisiere `CONTEXT.md`/ADRs direkt, sobald Entscheidungen fallen.

5. **Das Ergebnis anwenden:**
   - `ready-for-agent` — einen Kommentar mit Agenten-Briefing posten ([AGENT-BRIEF.md](AGENT-BRIEF.md)).
   - `ready-for-human` — gleiche Struktur wie ein Agenten-Briefing, aber mit dem Vermerk, warum es sich nicht delegieren lässt (Ermessensfragen, externer Zugang, Entwurfsentscheidungen, manuelles Testen).
   - `needs-info` — Triage-Notizen posten (Vorlage unten).
   - `wontfix` — schließen, mit einem Kommentar je nach *Grund*:
     - **Bereits umgesetzt** — die Änderung existiert schon in der Codebase. Zeig, wo sie liegt; schreibe **nicht** nach `.out-of-scope/` (diese Wissensbasis ist für *abgelehnte* Anfragen, nicht für gebaute).
     - **Abgelehnt (Bug)** — höfliche Erklärung, dann schließen.
     - **Abgelehnt (Enhancement)** — nach `.out-of-scope/` schreiben, aus einem Kommentar darauf verlinken, dann schließen ([OUT-OF-SCOPE.md](OUT-OF-SCOPE.md)).
   - `needs-triage` — die Rolle vergeben. Optional ein Kommentar, wenn es Teilfortschritt gibt.

## Schnelles Übersteuern des Zustands

Sagt der Maintainer „setz #42 auf ready-for-agent", vertrau ihm und vergib die Rolle direkt. Bestätige, was du gleich tun wirst (Rollenwechsel, Kommentar, Schließen), und handle dann. Überspring das Grillen. Geht es ohne Grilling-Sitzung auf `ready-for-agent`, frag, ob ein Agenten-Briefing geschrieben werden soll.

## Vorlage für needs-info

```markdown
## Triage-Notizen

**Was wir bisher festgestellt haben:**

- Punkt 1
- Punkt 2

**Was wir noch von dir brauchen (@melder):**

- Frage 1
- Frage 2
```

Halte alles, was während des Grillens geklärt wurde, unter „bisher festgestellt" fest, damit die Arbeit nicht verloren geht. Fragen müssen konkret und bearbeitbar sein, nicht „bitte mehr Infos liefern".

## Eine frühere Sitzung fortsetzen

Existieren am Issue oder PR frühere Triage-Notizen, lies sie, prüfe, ob der Melder offene Fragen beantwortet hat, und zeichne ein aktualisiertes Bild, bevor du weitermachst. Stell geklärte Fragen nicht erneut.
