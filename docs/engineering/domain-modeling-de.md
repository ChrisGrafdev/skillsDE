Schnellstart:

```bash
npx skills add ChrisGrafdev/skillsDE --skill=domain-modeling-de
```

```bash
npx skills update domain-modeling-de
```

[Quelle](https://github.com/ChrisGrafdev/skillsDE/tree/main/skills/engineering/domain-modeling-de)

## Was es tut

`domain-modeling-de` baut und schärft die **Ubiquitous Language** eines Projekts, während du entwirfst — es hinterfragt unscharfe Begriffe, prüft Beziehungen mit konkreten Szenarien unter Druck und schreibt Glossar und Entscheidungen in dem Moment auf, in dem sie sich herauskristallisieren.

Das ist die **aktive** Disziplin, nicht die passive. Bloß `CONTEXT.md` zu lesen, um sich Vokabular zu borgen, ist eine Einzeiler-Gewohnheit, die jeder Skill haben kann; dieser Skill greift, wenn du das Modell *veränderst* — einen kanonischen Begriff prägst, einen Widerspruch zwischen dem Code und dem gerade Gesagten fängst, eine schwer umkehrbare Entscheidung festhältst. Und er hält das Glossar sauber: `CONTEXT.md` ist ein Glossar und sonst nichts — keine Implementierungsdetails, keine Spec, kein Notizzettel.

## Wann du danach greifst

Tippe `/domain-modeling-de`, oder der Agent greift automatisch danach, wenn eine Aufgabe passt — wenn du Begriffe festnagelst, ein überladenes Wort auflöst oder eine Architekturentscheidung festhältst.

Greif danach, wenn die *Wörter* das Problem sind: Zwei Personen meinen Verschiedenes mit „Stornierung", „Konto" erfüllt drei Aufgaben, oder ein Entwurfsgespräch bleibt immer wieder an einem Konzept hängen, das nie präzise benannt wurde. Ist stattdessen die *Form* des Moduls das Problem — wo die Naht liegt, wie tief die Schnittstelle ist —, nimm [codebase-design](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/codebase-design-de.md). Willst du den Plan selbst befragt haben, bevor du baust, nimm [grilling](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/productivity/grilling-de.md).

## Voraussetzungen

Der Skill schreibt an zwei Orte, beide erst bei Bedarf angelegt — sobald es etwas festzuhalten gibt. Geklärte Begriffe gehen in `CONTEXT.md` im Wurzelverzeichnis (oder, in einem durch `CONTEXT-MAP.md` gekennzeichneten Mehrkontext-Repo, in die `CONTEXT.md` je Kontext). Entscheidungen gehen nach `docs/adr/`. Nichts muss vorab existieren; der erste geklärte Begriff erzeugt das Glossar, die erste echte Abwägung das ADR.

## Glossar vs. ADR

Zwei Artefakte, zwei verschiedene Latten:

- **Das Glossar** (`CONTEXT.md`) hält Sprache fest. Jedes Mal, wenn ein vager Begriff kanonisch gemacht wird, wird er sofort notiert — nicht gesammelt —, damit das gemeinsame Vokabular mit dem Gespräch Schritt hält. Es bleibt rücksichtslos frei von Implementierungsdetails.
- **Ein ADR** hält eine Entscheidung fest, und die Latte liegt hoch: Es wird nur angeboten, wenn die Wahl **schwer umkehrbar**, **ohne Kontext überraschend** und **Ergebnis einer echten Abwägung** ist. Fehlt eines der drei, gibt es kein ADR. Genau das hält `docs/adr/` zu einer Aufzeichnung folgenreicher Weggabelungen statt zu einem Tagebuch.

Der Zug, der es klicken lässt: Wenn du sagst, wie etwas funktioniert, gleicht der Skill das mit dem Code ab und bringt den Widerspruch zur Sprache — „dein Code storniert ganze Bestellungen, du hast aber gerade gesagt, Teilstornierung sei möglich — was stimmt?" Sprache und Code werden gezwungen, sich zu einigen.

## Bewusst herausgelöst

`domain-modeling-de` ist die **einzige Quelle der Wahrheit** für den Aufbau der Ubiquitous Language des Projekts, als eigener model-invoked Skill herausgelöst, damit jeder andere Skill ihn erreichen kann. [grill-with-docs](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/grill-with-docs-de.md) stützt sich darauf, um Begriffe und Entscheidungen während einer Grilling-Sitzung festzuhalten, [triage](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/triage-de.md) nutzt es, um Tickets in den Worten des Projekts zu halten, und [improve-codebase-architecture](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/improve-codebase-architecture-de.md) greift währenddessen darauf zu.

Es eigenständig zu halten bedeutet, dass du auch direkt danach greifen kannst — als **Referenz** dafür, wie man ein Modell schärft — ohne dich auf die Schritte festzulegen, die einer jener Skills vorschreibt. Die Sprache lebt an einer Stelle, und alles, was sie braucht, zeigt dorthin.

## Wo es hingehört

`domain-modeling-de` ist etwas **für sich Stehendes, nach dem du jederzeit greifst**, und läuft ebenso oft *unter* anderen Skills wie an einem festen Schritt. Sein nächster Nachbar ist [codebase-design](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/codebase-design-de.md), denn eine gemeinsame Sprache ist das, was dich ein tiefes Modul und seine Naht präzise benennen lässt; nachgelagert ist ein geklärtes Glossar genau das, was [to-spec](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/to-spec-de.md) zu einer Spec in den Worten des Projekts synthetisiert. Wenn du unsicher bist, welcher Skill oder Ablauf passt, leitet dich [ask-matt](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/ask-matt-de.md) weiter.
