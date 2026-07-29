Schnellstart:

```bash
npx skills add ChrisGrafdev/skillsDE --skill=teach-de
```

```bash
npx skills update teach-de
```

[Quelle](https://github.com/ChrisGrafdev/skillsDE/tree/main/skills/productivity/teach-de)

## Was es tut

`teach-de` macht aus dem aktuellen Verzeichnis einen dauerhaften Lern-Arbeitsbereich und bringt dir ein Thema über viele Sitzungen bei — mit kurzen, schönen, interaktiven Lektionen, die daran gebunden sind, *warum* du lernen willst.

Es lehrt **nicht** aus dem eigenen Gedächtnis des Modells. Parametrisches Wissen gilt als nicht vertrauenswürdig; bevor es lehren kann, trägt es vertrauenswürdige Ressourcen zusammen und erdet jede Behauptung in einer Quellenangabe. Und es ist zustandsbehaftet — der Arbeitsbereich erinnert sich an das Gelernte, sodass jede Sitzung dort anknüpft, wo die letzte aufgehört hat, statt bei null zu beginnen.

## Wann du danach greifst

Du rufst es auf, indem du `/teach-de` tippst — der Agent greift nicht von sich aus danach.

Greif danach, wenn du ein Thema über die Zeit *lernen* willst — eine Sprache, ein Framework, Yoga, theoretische Physik — und die Sitzungen sich anhäufen statt zu verdunsten. Es ist nichts für eine einmalige Erklärung; brauchst du nur im Moment etwas geklärt, frag direkt. Greif nach `teach-de`, wenn das Lernen ein Projekt ist.

## Voraussetzungen

`teach-de` baut ein ganzes Verzeichnis an Ort und Stelle, führ es also dort aus, wo du gern einen eigenen Arbeitsbereich behältst. Mit der Zeit schreibt es:

- `MISSION.md` — der Grund, warum du das lernst, der alles andere erdet. Ist sie leer, ist die erste Aufgabe von `teach-de`, dich zu befragen, bis sie es nicht mehr ist.
- `RESOURCES.md` — die geprüften, vertrauenswürdigen Quellen, aus denen es lehrt.
- `./lessons/*.html` — die nummerierten, in sich geschlossenen Lektionen (die primäre Lehreinheit).
- `./reference/*.html` — verdichtete Spickzettel, Algorithmen und Glossare, zu denen du zurückkehrst.
- `./learning-records/*.md` — was du gelernt hast, im ADR-Stil, als Grundlage dafür, was als Nächstes zu lehren ist.
- `./assets/*` — wiederverwendbare Komponenten (zuerst ein geteiltes Stylesheet), damit die Lektionen wie ein Kurs wirken.
- `NOTES.md` — deine Lehr-Präferenzen.

## Mission und die Zone der nächsten Entwicklung

Jede Lektion hängt an der **Mission**. Ohne sie hat Wissen nichts, woran es andocken könnte, und Lektionen wirken abstrakt — deshalb ist die Mission das Erste, was `teach-de` festnagelt und laufend aktualisiert, während du wächst. Aus Mission und Lernaufzeichnungen berechnet es deine **Zone der nächsten Entwicklung**: Die nächste Lektion soll dich *gerade richtig* fordern, nicht mehr.

## Speicherstärke, nicht Abrufstärke

Das Wort zum Mitdenken ist **Speicherstärke** — langfristiges Behalten — im Gegensatz zur **Abrufstärke**, dem Abruf im Moment, der sich wie Meisterschaft anfühlt, aber keine ist. `teach-de` baut bewusst Erstere auf, über wünschenswerte Schwierigkeit: Abrufübungen, Verteilen und Verschränken. Wissen wird zuerst gelehrt (dort ist Schwierigkeit der Feind), danach werden Fähigkeiten über eine enge Feedback-Schleife eingeübt (dort ist Schwierigkeit das Werkzeug).

## Wo es hingehört

`teach-de` ist etwas für sich Stehendes, nach dem du jederzeit greifst — ein langlaufendes Lernprojekt, das du Sitzung für Sitzung steuerst, kein Schritt in einer Baukette. Es teilt keinen Arbeitsablauf mit den anderen Produktivitäts-Skills; es besitzt schlicht sein Arbeitsbereichs-Verzeichnis und lebt dort. Wenn du unsicher bist, welcher Skill oder Ablauf passt, leitet dich [ask-matt](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/ask-matt-de.md) weiter.
