Schnellstart:

```bash
npx skills add ChrisGrafdev/skillsDE --skill=grilling-de
```

```bash
npx skills update grilling-de
```

[Quelle](https://github.com/ChrisGrafdev/skillsDE/tree/main/skills/productivity/grilling-de)

## Was es tut

`grilling-de` ist das unerbittliche Interview, das einen Plan oder Entwurf unter Druck prüft, bevor du ihn baust. Es geht den Entscheidungsbaum Zweig für Zweig hinunter und löst die Abhängigkeiten zwischen den Entscheidungen einzeln auf, bis du und der Agent dasselbe Verständnis teilen.

Es stellt **eine Frage nach der anderen** und wartet auf deine Antwort, bevor die nächste kommt — nie eine Sammelliste, die verwirrt. Zu jeder Frage liefert der Agent seine eigene empfohlene Antwort mit, und jede Frage, die die Codebase klären kann, erkundet er selbst, statt dich zu fragen. Er beginnt nicht, den Plan umzusetzen, bevor du bestätigst, dass das gemeinsame Verständnis erreicht ist.

## Wann du danach greifst

Tippe `/grilling-de`, oder der Agent greift automatisch danach, wenn eine Aufgabe passt — das hier ist das zugrunde liegende Grundelement, kein reiner Nutzer-Einstieg.

Greif danach, wenn ein Plan oder Entwurf noch weiche Stellen hat und du sie sichtbar haben willst, bevor Code geschrieben wird. In der Praxis rufst du es meist über eine seiner beiden Hüllen auf statt beim Namen: für eine einfache Grilling-Sitzung nimm [grill-me](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/productivity/grill-me-de.md); soll die Sitzung außerdem laufend ADRs und ein Glossar schreiben, nimm [grill-with-docs](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/grill-with-docs-de.md).

## Der Entscheidungsbaum

Das mentale Modell ist ein **Entscheidungsbaum**: Jeder Plan verzweigt sich in Entscheidungen, und Entscheidungen hängen voneinander ab. `grilling-de` steigt diesen Baum Knoten für Knoten hinab, sodass eine frühe Antwort umformen kann, welche Fragen als Nächstes kommen. Deshalb treffen die Fragen einzeln und in Abhängigkeitsreihenfolge ein — ein Schwall paralleler Fragen zerstört genau die Struktur, die das Interview auf ein gemeinsames Verständnis zulaufen lässt.

## Bewusst herausgelöst

`grilling-de` ist die **einzige Quelle der Wahrheit** für die Interviewtechnik, als model-invoked **Grundelement** herausgelöst, damit jeder Skill, der ein Interview braucht, darauf zugreifen kann, statt eines neu zu erfinden. [grill-me](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/productivity/grill-me-de.md) und [grill-with-docs](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/grill-with-docs-de.md) sind seine beiden user-invoked Eingangstüren, aber auch [improve-codebase-architecture](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/improve-codebase-architecture-de.md) und [triage](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/triage-de.md) stützen sich darauf, um ihre eigenen Entscheidungen unter Druck zu prüfen.

Die Technik an einer Stelle zu halten bedeutet, dass du auch direkt danach greifen kannst, wenn du nur das Interview willst — ohne das ADR-Schreiben oder die Ticket-Formung, die seine Hüllen obendrauf legen.

## Wo es hingehört

`grilling-de` ist das Interview-**Grundelement** unter der Hauptkette: [grill-with-docs](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/grill-with-docs-de.md) führt es aus, um den Kontext zu schärfen, bevor [to-spec](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/to-spec-de.md) die Spec schreibt. Wenn du unsicher bist, welcher Einstieg passt, leitet dich [ask-matt](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/ask-matt-de.md) weiter.
