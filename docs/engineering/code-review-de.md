Schnellstart:

```bash
npx skills add ChrisGrafdev/skillsDE --skill=code-review-de
```

```bash
npx skills update code-review-de
```

[Quelle](https://github.com/ChrisGrafdev/skillsDE/tree/main/skills/engineering/code-review-de)

## Was es tut

`code-review-de` prüft den Diff zwischen `HEAD` und einem festen Punkt, den du vorgibst — einem Commit, Branch, Tag oder einer Merge-Base — entlang zweier getrennter Achsen: **Standards** (hält sich der Code an die dokumentierten Konventionen dieses Repos?) und **Spec** (setzt er um, was das ursprüngliche Issue oder die Spec verlangt hat?). Jede Achse läuft als eigener paralleler Sub-Agent, und beide werden nebeneinander berichtet. Die beiden Befundmengen werden nie zusammengeführt oder neu geordnet — sie getrennt zu halten ist der ganze Punkt, denn eine Änderung kann eine Achse bestehen und an der anderen scheitern, und ein einzelnes vermischtes Urteil ließe die eine die andere verdecken.

## Wann du danach greifst

Tippe `/code-review-de`, oder der Agent greift automatisch danach, wenn du um die Prüfung eines Branches, eines PRs, laufender Änderungen oder von irgendetwas „seit X" bittest.

Greif danach, wenn es einen Diff gegen einen bekannt guten Punkt zu beurteilen gibt und du die beiden Fragen — *ist es richtig gebaut?* und *ist es das Richtige?* — unabhängig beantwortet haben willst. Es läuft am Ende der Bauschleife; um den Code tatsächlich test-first zu schreiben, nimm [tdd](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/tdd-de.md), und um eine ganze Spec in Code zu bauen, nimm [implement](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/implement-de.md), das vor dem Committen seinen eigenen `/code-review-de`-Durchgang fährt.

## Voraussetzungen

Die **Spec**-Achse braucht einen Ort, an dem sie die ursprüngliche Spec findet — eine Issue-Referenz in den Commit-Nachrichten, einen Pfad, den du übergibst, oder eine Spec unter `docs/`/`specs/`. Diese Anbindung an den Issue-Tracker kommt von [setup-matt-pocock-skills](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/setup-matt-pocock-skills-de.md); ohne Spec überspringt die Spec-Achse schlicht und sagt das auch. Die **Standards**-Achse braucht keine Einrichtung — sie trägt immer eine eingebaute Fowler-Smell-Grundlinie, selbst in einem Repo, das keine Konventionen dokumentiert.

## Zwei Achsen, nie zusammengeführt

Die prägende Idee sind die **zwei Achsen**. **Standards** fragt, ob der Diff dem entspricht, wie dieses Repo Code schreibt — seiner `CODING_STANDARDS.md` oder `CONTRIBUTING.md`, plus einer festen Grundlinie von rund 12 Fowler-Code-Smells (Mysterious Name, Duplicated Code, Feature Envy, Data Clumps, …). Zwei Regeln halten die Grundlinie sicher: Ein dokumentierter Repo-Standard sticht sie immer, und jeder Smell ist eine Ermessensfrage, nie ein harter Verstoß. **Spec** stellt die dazu senkrechte Frage: Tut der Code, was Issue oder Spec tatsächlich verlangt haben, ohne Anforderungen auszulassen oder Scope Creep einzuschmuggeln?

Sie laufen als parallele Sub-Agenten, damit keiner den Kontext des anderen verunreinigt, und der Abschlussbericht stellt sie unter getrennten Überschriften `## Standards` und `## Spec` dar, mit einer Zusammenfassung je Achse. Es gibt bewusst keinen Gesamtsieger über die Achsen hinweg.

## Es funktioniert, wenn

- Der feste Punkt zuerst festgenagelt und bestätigt wird (`git rev-parse`) und bei einer kaputten Ref oder einem leeren Diff früh scheitert, statt erst in den Sub-Agenten.
- Standards- und Spec-Befunde in zwei getrennten Blöcken ankommen, jeder mit Quellenangabe — einem Repo-Standard oder Grundlinien-Smell beim einen, einer zitierten Spec-Zeile beim anderen.
- Bei nicht auffindbarer Spec die Spec-Achse „keine Spec verfügbar" meldet, statt Anforderungen zu erfinden.

## Wo es hingehört

`code-review-de` ist der Review-Schritt am Ende der Hauptkette:

```txt
grill-with-docs → to-spec → to-tickets → implement → code-review
```

Sein nächster Nachbar ist [implement](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/implement-de.md), das den Bau treibt und dies als eigenen Review-Durchgang vor dem Committen aufruft; vorgelagert wird die Spec, gegen die geprüft wird, von [to-spec](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/to-spec-de.md) und [to-tickets](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/to-tickets-de.md) erzeugt. Wenn du unsicher bist, welcher Skill oder Ablauf passt, leitet dich [ask-matt](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/ask-matt-de.md) weiter.
