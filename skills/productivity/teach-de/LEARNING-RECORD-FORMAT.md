# Format der Lernaufzeichnung

Lernaufzeichnungen liegen in `./learning-records/` und werden fortlaufend nummeriert: `0001-slug.md`, `0002-slug.md` usw. Lege das Verzeichnis erst an, wenn die erste Aufzeichnung geschrieben wird.

Sie sind das Lehr-Äquivalent zu ADRs: Sie halten nicht offensichtliche Lektionen, Schlüsselerkenntnisse und erklärtes Vorwissen fest, die künftige Sitzungen steuern. Sie dienen dazu, die Zone der nächsten Entwicklung zu bestimmen.

## Vorlage

```md
# {Kurztitel dessen, was gelernt oder festgestellt wurde}

{1–3 Sätze: was gelernt wurde (oder welches Vorwissen festgestellt wurde) und warum das für künftige Sitzungen zählt.}
```

Das ist das ganze Format. Eine Lernaufzeichnung darf ein einzelner Absatz sein. Der Wert liegt darin festzuhalten, _dass_ dies nun bekannt ist und _warum_ es ändert, was als Nächstes zu lehren ist — nicht darin, Abschnitte auszufüllen.

## Optionale Abschnitte

Nimm sie nur auf, wenn sie echten Wert bringen. Die meisten Aufzeichnungen brauchen sie nicht.

- **Status** im Frontmatter (`active | superseded by LR-NNNN`) — nützlich, wenn sich ein früheres Verständnis als falsch erweist und ersetzt wird.
- **Beleg** — wie der Nutzer das Verständnis gezeigt hat (eine beantwortete Frage, eine abgeschlossene Übung, angeführte Vorerfahrung). Nützlich, wenn die Behauptung später wieder aufgegriffen werden könnte.
- **Folgerungen** — was das für künftige Sitzungen eröffnet oder ausschließt. Festhaltenswert, wenn es nicht offensichtlich ist.

## Nummerierung

Durchsuche `./learning-records/` nach der höchsten vorhandenen Nummer und zähle eins hoch.

## Wann eine Lernaufzeichnung geschrieben wird

Schreib eine, wenn einer dieser Punkte zutrifft:

1. **Der Nutzer hat echtes Verständnis von etwas Nichttrivialem gezeigt** — nicht bloß Berührung damit, sondern Belege, dass er das Konzept korrekt anwenden kann. Das setzt einen neuen Boden für das, was als Nächstes zu lehren ist.
2. **Der Nutzer hat Vorwissen offengelegt** — „X kann ich schon." Halte es fest, damit künftige Sitzungen es nicht erneut lehren. Halte auch die behauptete _Tiefe_ fest.
3. **Ein Missverständnis wurde korrigiert** — der Nutzer glaubte zuvor etwas Falsches und sieht nun, warum. Solche Aufzeichnungen sind besonders wertvoll: Sie sagen künftige Stolpersteine bei verwandten Themen voraus.
4. **Die Mission hat sich als Folge des Lernens verschoben** — der Nutzer hat entdeckt, dass ihm etwas anderes wichtig ist als gedacht. Verweise auf [[MISSION.md]] und aktualisiere sie.

### Was sich _nicht_ qualifiziert

- Stoff, der bloß behandelt wurde. Behandlung ist nicht Lernen. Warte auf Belege.
- Alles, was bereits knapp in [[GLOSSARY.md]] als Begriffsdefinition festgehalten ist. Nicht duplizieren.
- Tätigkeitsprotokolle Sitzung für Sitzung. Lernaufzeichnungen sind kein Tagebuch — sie sind Erkenntnisse mit Entscheidungsgewicht.

## Ersetzung

Widerspricht eine spätere Aufzeichnung einer früheren (das Verständnis des Nutzers hat sich vertieft oder korrigiert), markiere die alte mit `Status: superseded by LR-NNNN`, statt sie zu löschen. Die Geschichte, wie sich das Verständnis entwickelt hat, ist selbst ein nützliches Signal.
