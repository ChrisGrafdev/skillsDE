Schnellstart:

```bash
npx skills add ChrisGrafdev/skillsDE --skill=grill-me-de
```

```bash
npx skills update grill-me-de
```

[Quelle](https://github.com/ChrisGrafdev/skillsDE/tree/main/skills/productivity/grill-me-de)

## Was es tut

`grill-me-de` führt ein unerbittliches Interview zu einem Plan oder Entwurf und geht jeden Zweig des Entscheidungsbaums ab, bis du und der Agent ein **gemeinsames Verständnis** erreicht habt.

Es stellt **eine Frage nach der anderen** und wartet. Es lädt nie einen Stapel Fragen bei dir ab — das verwirrt — und wo sich eine Frage durch Lesen der Codebase beantworten lässt, liest es nach, statt zu fragen. Zu jeder Frage kommt die eigene empfohlene Antwort des Agenten mit, du reagierst also auf einen Vorschlag und starrst nicht auf ein leeres Feld.

## Wann du danach greifst

Du rufst es auf, indem du `/grill-me-de` tippst — der Agent greift nicht von sich aus danach.

Greif davor danach, bevor du baust, wenn ein Plan im Groben richtig wirkt, du aber ungelöste Entscheidungen darin ahnst — in dem Moment, in dem du die weichen Stellen gefunden und ans Licht gezwungen haben willst. Soll dieselbe Befragung zusätzlich eine Papierspur aus ADRs und einem Glossar hinterlassen, nimm stattdessen [grill-with-docs](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/grill-with-docs-de.md). Und ist das Vorhaben zu groß für eine Sitzung und die Route zum Ziel noch neblig — ein Greenfield-Projekt, ein großer Feature-Bau —, beginne weiter vorgelagert mit [wayfinder](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/wayfinder-de.md), das es zuerst als Karte von Entscheidungen kartiert und dann in diesen Ablauf zurückmündet.

## Der Entscheidungsbaum

Die Sitzung läuft den Plan als Baum von Entscheidungen ab und löst die Abhängigkeiten zwischen ihnen einzeln auf — eine übergeordnete Entscheidung wird geklärt, bevor die daran hängenden Wahlmöglichkeiten drankommen. Der Punkt ist nicht, schnell zu einer Einigung zu kommen; er ist, jede implizite Entscheidung explizit zu machen, damit nichts Wichtiges stillschweigend angenommen bleibt. Du kommst mit einem Plan heraus, dessen Zweige alle besucht wurden.

`grill-me-de` ist **zustandslos**: Es schreibt nichts und lässt keinen Arbeitsbereich zurück. Es läuft überall, und das einzige Artefakt ist das geschärfte Verständnis im Gespräch selbst. Das ist der bewusste Kontrast zu [grill-with-docs](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/grill-with-docs-de.md), das dasselbe Interview als dauerhafte ADRs und ein Glossar festhält.

## Wo es hingehört

`grill-me-de` ist etwas für sich Stehendes, nach dem du jederzeit greifst — der Stresstest vor dem Bauen, den du fährst, wann immer ein Plan gehärtet werden muss. Es ist die zustandslose, user-invoked Eingangstür zum Grundelement [grilling](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/productivity/grilling-de.md); sein nächster Nachbar ist [grill-with-docs](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/grill-with-docs-de.md), das zustandsbehaftete Geschwister, das dasselbe Interview fährt, die Entscheidungen aber zusätzlich als ADRs und Glossar festhält. Ist das Ergebnis eine Spec, die du festgehalten haben willst, übergib an [to-spec](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/to-spec-de.md), das das geklärte Verständnis zu einer Spec synthetisiert, ohne dich erneut zu interviewen. Wenn du unsicher bist, welcher Ablauf passt, leitet dich [ask-matt](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/ask-matt-de.md) weiter.
