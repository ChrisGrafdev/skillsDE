Schnellstart:

```bash
npx skills add ChrisGrafdev/skillsDE --skill=grill-with-docs-de
```

```bash
npx skills update grill-with-docs-de
```

[Quelle](https://github.com/ChrisGrafdev/skillsDE/tree/main/skills/engineering/grill-with-docs-de)

## Was es tut

`grill-with-docs-de` interviewt dich unerbittlich zu einem Plan oder Entwurf, eine Frage nach der anderen, bis du und der Agent ein gemeinsames Verständnis erreicht habt — und es schreibt Vokabular und Entscheidungen laufend mit.

Das Grillen **hinterlässt eine Papierspur**. Ein bloßes Interview schärft dein Denken und verdunstet dann mit dem Ende der Sitzung; dieses hier hält jeden Begriff in dem Moment, in dem er geklärt ist, in einem `CONTEXT.md`-Glossar fest und notiert die harten, unumkehrbaren Entscheidungen als ADRs. Die Abstimmung überlebt das Gespräch, statt nur in deinem Kopf zu leben.

## Wann du danach greifst

Du rufst es auf, indem du `/grill-with-docs-de` tippst — der Agent greift nicht von sich aus danach.

Greif ganz am Anfang einer Änderung danach, wenn der Plan noch unscharf und die Domänensprache ungeklärt ist und du beides unter Druck prüfen willst, bevor Code existiert. Willst du nur das Interview und brauchst die Artefakte nicht, nimm [grilling](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/productivity/grilling-de.md); ist der Plan bereits klar und du musst nur Begriffe festnageln oder festhalten, nimm [domain-modeling](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/domain-modeling-de.md). Und ist die Änderung zu groß für eine Sitzung und ihre Route noch neblig — ein Greenfield-Projekt, ein großer Feature-Bau —, beginne vorgelagert mit [wayfinder](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/wayfinder-de.md): Es kartiert das Vorhaben als Karte von Entscheidungen und übergibt zurück an diesen Hauptablauf, sobald der Weg klar ist.

## Voraussetzungen

Dieser Skill ist zustandsbehaftet — er schreibt beim Grillen in dein Repo. Geklärte Begriffe landen in einem `CONTEXT.md`-Glossar im Wurzelverzeichnis (oder in der `CONTEXT.md` des betreffenden Kontexts, falls eine `CONTEXT-MAP.md` ein Mehrkontext-Repo kennzeichnet), und wirklich schwer umkehrbare Entscheidungen landen als ADRs unter `docs/adr/`. Beides entsteht erst bei Bedarf — nichts existiert, bevor sich der erste Begriff oder die erste Entscheidung herauskristallisiert —, du musst also nichts vorab gerüsten, wohl aber an einem Ort sein, an dem diese Dateien gefahrlos geschrieben werden dürfen.

## Der Grill

Der Motor ist ein **Grill**: ein unerbittlicher Gang durch den Entscheidungsbaum, eine Frage nach der anderen, wobei Abhängigkeiten zwischen Entscheidungen geklärt werden, bevor es weitergeht, und zu jeder Frage eine empfohlene Antwort angeboten wird. Fragen, die die Codebase beantworten kann, werden durch Lesen der Codebase beantwortet, nicht durch Nachfragen bei dir.

Was diese Variante zu einem eigenen Skill macht, ist, wohin die Antworten wandern. Während der Grill läuft, wird unscharfe Sprache zu kanonischen Begriffen geschärft und sofort ins Glossar geschrieben — nicht am Ende gesammelt. Das Glossar bleibt ein Glossar: reines Vokabular, keine Implementierungsdetails, keine Spec. ADRs werden sparsam angeboten, nur wenn eine Entscheidung schwer umkehrbar, ohne Kontext überraschend und Ergebnis einer echten Abwägung ist. Die meisten Sitzungen erzeugen ein schärferes Glossar und wenige oder keine ADRs — und genau das ist die beabsichtigte Form.

## Es funktioniert, wenn

- Es eine Frage nach der anderen stellt und wartet, statt einen Fragebogen abzuladen.
- Begriffe in dem Moment in `CONTEXT.md` geschrieben werden, in dem sie sich klären, in den Worten deines Projekts.
- Es in die Codebase greift, um seine eigenen Fragen zu beantworten, wo es das kann.
- ADRs selten bleiben — du wirst nicht gebeten, umkehrbare Entscheidungen abzunicken.

## Wo es hingehört

`grill-with-docs-de` ist der Eröffnungsschritt der Hauptkette:

```txt
grill-with-docs → to-spec → to-tickets → implement → code-review
```

Es kommt zuerst, bevor irgendetwas als Spec aufgeschrieben wird: Es erzeugt das gemeinsame Verständnis und das geklärte Vokabular, das [to-spec](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/to-spec-de.md) anschließend zu einer Spec synthetisiert, ohne dich erneut zu interviewen. Seine nahen Nachbarn sind [grilling](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/productivity/grilling-de.md), dasselbe Interview ohne die Doku, und [domain-modeling](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/domain-modeling-de.md), die Glossar-und-ADR-Disziplin, die es antreibt. Wenn du unsicher bist, welcher Skill oder Ablauf passt, leitet dich [ask-matt](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/ask-matt-de.md) weiter.
