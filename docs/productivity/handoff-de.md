Schnellstart:

```bash
npx skills add ChrisGrafdev/skillsDE --skill=handoff-de
```

```bash
npx skills update handoff-de
```

[Quelle](https://github.com/ChrisGrafdev/skillsDE/tree/main/skills/productivity/handoff-de)

## Was es tut

`handoff-de` verdichtet das laufende Gespräch zu einem **Übergabedokument** — einer einzelnen Aufschreibung, die ein frischer Agent lesen kann, um die Arbeit dort aufzunehmen, wo du aufgehört hast.

Es wiederholt **nicht**, was anderswo schon lebt. Alles, was in einer Spec, einem Plan, einem ADR, einem Issue, einem Commit oder einem Diff festgehalten ist, wird per Pfad oder URL referenziert, nie kopiert. Das Dokument trägt nur den lebenden Strang — was du getan hast, warum, und was als Nächstes kommt — und es wird im temporären Verzeichnis deines Betriebssystems gespeichert, nicht im Arbeitsbereich, damit es nie zu einem weiteren zu pflegenden Artefakt wird.

## Wann du danach greifst

Du rufst es auf, indem du `/handoff-de` tippst — der Agent greift nicht von sich aus danach. Übergib eine Notiz dazu, wofür die nächste Sitzung gedacht ist, und das Dokument wird darauf zugeschnitten.

Greif danach, wenn ein Gespräch lang genug geworden ist, dass sein Kontext gefährdet ist — du näherst dich einer Kontextgrenze, machst für heute Schluss oder übergibst die Arbeit bewusst an einen anderen Agenten — und du den Strang bewahren willst, ohne das ganze Protokoll mitzuschleppen.

## Was das Dokument trägt

- **Den lebenden Strang** — was in Arbeit ist und warum, in den Worten des Gesprächs, abzüglich allem, was schon anderswo steht.
- **Empfohlene Skills** — ein Hinweis auf die Skills, nach denen der nächste Agent zum Weitermachen greifen sollte.
- **Verweise, keine Kopien** — Links und Pfade zu den Specs, Plänen, ADRs, Issues und Diffs, die das geklärte Detail halten.
- **Geschwärzte Geheimnisse** — API-Schlüssel, Passwörter und personenbezogene Daten werden entfernt, bevor das Dokument geschrieben wird.

Die Idee zum Festhalten ist **Verdichtung**: Eine Übergabe ist das Gespräch, zusammengedrückt auf seinen fortsetzbaren Kern, damit ein frischer Agent den Schwung erbt und nicht das Rauschen.

## Wo es hingehört

`handoff-de` ist etwas für sich Stehendes, nach dem du jederzeit greifst — es sitzt an der Naht zwischen zwei Sitzungen statt in einer Baukette. Es passt natürlich zu den artefakterzeugenden Skills, auf deren Ausgabe es zeigt: [to-spec](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/to-spec-de.md), denn eine fertige Spec ist genau die Art geklärtes Detail, das eine Übergabe referenziert statt wiederholt. Wenn du unsicher bist, welcher Skill zum Moment passt, leitet dich [ask-matt](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/ask-matt-de.md) weiter.
