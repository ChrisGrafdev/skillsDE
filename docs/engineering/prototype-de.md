Schnellstart:

```bash
npx skills add ChrisGrafdev/skillsDE --skill=prototype-de
```

```bash
npx skills update prototype-de
```

[Quelle](https://github.com/ChrisGrafdev/skillsDE/tree/main/skills/engineering/prototype-de)

## Was es tut

`prototype-de` baut ein kleines, entbehrliches Programm, dessen einzige Aufgabe es ist, eine Entwurfsfrage zu beantworten — fühlt sich dieses Zustandsmodell richtig an, oder wie sollte diese UI aussehen?

Der Code ist **von Tag eins an zum Wegwerfen** und als solcher gekennzeichnet. Er trägt keine Tests, keine Fehlerbehandlung über das Lauffähige hinaus, keine Abstraktionen und keine Persistenz. Der Punkt ist, schnell etwas zu lernen und es dann zu löschen — sobald du anfängst, ihn zu härten, prototypst du nicht mehr.

## Wann du danach greifst

Tippe `/prototype-de`, oder der Agent greift automatisch danach, wenn eine Aufgabe passt.

Greif danach, wenn du eine Entwurfsfrage hast, die sich auf dem Papier schwer klären lässt — eine Zustandsmaschine mit Fällen, die du nicht im Kopf halten kannst, oder ein Bildschirm, den du dir erst vorstellen kannst, wenn du ein paar Versionen nebeneinander siehst. Benimmt sich stattdessen etwas bereits Gebautes falsch und du musst herausfinden, warum, nimm [diagnosing-bugs](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/diagnosing-bugs-de.md); Prototypen erkunden, *was* zu bauen ist, nicht warum das Gebaute kaputt ist.

## Zwei Zweige

Die Frage bestimmt die Form, und es gibt zwei Formen:

- **„Fühlt sich diese Logik / dieses Zustandsmodell richtig an?"** — eine winzige interaktive Terminal-App, die die Zustandsmaschine durch die unbequemen Fälle treibt und nach jeder Aktion den vollständigen Zustand ausgibt, damit du siehst, was sich ändert.
- **„Wie sollte das aussehen?"** — mehrere radikal verschiedene UI-Varianten auf einer Route, umschaltbar über eine schwebende Leiste, damit du echte Renderings vergleichst, statt sie dir vorzustellen.

Den falschen Zweig zu wählen verschwendet den ganzen Prototyp — deshalb kommt die Frage zuerst. Beide Zweige halten den Zustand im Speicher, starten mit einem Befehl und zeigen bei jedem Schritt den vollständigen Zustand.

## Den Prototyp als Primärquelle bewahren

Ein fertiger Prototyp hinterlässt zwei Dinge. Die **Antwort** — das Urteil plus die Frage, die es geklärt hat — ist das, was du dauerhaft festhältst (eine Commit-Nachricht, ein ADR, ein Issue). Der **Prototyp selbst ist eine Primärquelle** — der lauffähige Beleg, aus dem die Antwort stammt.

Der Prototyp gehört nicht in den main-Branch: keine Tests, keine Fehlerbehandlung, nichts zu pflegen. Aber das ist kein Grund, ihn zu vernichten. Ist die Antwort festgehalten, überführe jede bestätigte Entscheidung in den echten Code und sichere dann den Prototyp auf einem Wegwerf-Branch — außerhalb von main, nie gemergt — und hinterlasse am Umsetzungs-Issue einen Kontextverweis darauf. Der main-Branch bleibt sauber; die rohe Erkundung bleibt einen Klick entfernt für alle, die sie erneut laufen lassen wollen. Ein Prototyp, der im main-Branch vor sich hin fault, hat seinen Zweck überlebt — einer, der als Primärquelle auf einem Nebenbranch gesichert ist, nicht.

## Wo es hingehört

`prototype-de` ist etwas für sich Stehendes, nach dem du jederzeit greifst: Du steigst ein, um eine Entwurfsfrage zu klären, und wieder aus. Seine Antwort speist oft den nächsten Schritt — ein bestätigtes Zustandsmodell oder eine UI-Richtung wird zu geklärtem Eingangsmaterial, das [to-spec](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/to-spec-de.md) aufschreibt, oder zu einer Architekturentscheidung, die über [domain-modeling](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/domain-modeling-de.md) festgehalten wird. Wenn du unsicher bist, welcher Skill oder Ablauf passt, leitet dich [ask-matt](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/ask-matt-de.md) weiter.
