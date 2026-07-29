Schnellstart:

```bash
npx skills add ChrisGrafdev/skillsDE --skill=implement-de
```

```bash
npx skills update implement-de
```

[Quelle](https://github.com/ChrisGrafdev/skillsDE/tree/main/skills/engineering/implement-de)

## Was es tut

`implement-de` baut die Arbeit, die in einer Spec oder einer Menge von Tickets beschrieben ist — treibt sie durch testgetriebene Entwicklung, Typprüfung und die vollständige Test-Suite, übergibt dann ans Review und committet auf den aktuellen Branch.

Es entscheidet **nicht**, was gebaut wird. Die Spec steht bereits, und die Nähte sind bereits vereinbart; `implement-de` führt diesen Plan aus, statt ihn wieder aufzurollen. Es ist die Hand, nicht der Kopf — das Denken ist vorgelagert passiert.

## Wann du danach greifst

Du rufst es auf, indem du `/implement-de` tippst — der Agent greift nicht von sich aus danach.

Greif danach, sobald die Arbeit als Spec aufgeschrieben oder in Tickets zerlegt ist und du bereit bist, daraus Code zu machen. Existiert die Spec noch nicht, schreib sie zuerst — dafür nimm [to-spec](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/to-spec-de.md), oder [to-tickets](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/to-tickets-de.md), um eine Spec in Tickets zu zerlegen. Willst du nur etwas test-first bauen, ohne volle Spec, geh direkt auf [tdd](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/tdd-de.md).

## Vorab vereinbarte Nähte

Die Idee, auf der `implement-de` läuft, ist die **Naht** — die stabile Schnittstelle, an der ein Feature getestet wird, gewählt bevor irgendein Code geschrieben ist. Es erfindet keine Nähte mitten im Bauen; es nutzt die, die bereits gewählt wurden (während [to-spec](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/to-spec-de.md)), und schreibt über [tdd](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/tdd-de.md) Tests dagegen. An vorab vereinbarten Nähten zu arbeiten hält die Umsetzung ehrlich: Die Tests zielen auf etwas Dauerhaftes, sodass sich der Code darunter bewegen kann, ohne dass die Tests sich bewegen.

Um diesen Kern herum hält es die Schleife eng — häufig Typprüfung, unterwegs einzelne Testdateien, die ganze Suite einmal am Ende — und schließt dann mit einem Review-Durchgang und einem Commit auf den aktuellen Branch ab.

## Wo es hingehört

`implement-de` ist der Bauschritt nahe dem Ende der Hauptkette, direkt vor dem Review:

```txt
grill-with-docs → to-spec → to-tickets → implement → code-review
```

Greif danach, nachdem die Arbeit spezifiziert und sequenziert wurde, nicht davor. Seine wichtigsten Nachbarn sind [to-tickets](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/to-tickets-de.md), das die Tickets erzeugt — jedes mit seinen blockierenden Kanten —, die es abarbeitet, und [tdd](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/tdd-de.md), das es intern treibt, um an jeder Naht die Tests zu schreiben, bevor es seinen eigenen [code-review](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/code-review-de.md)-Durchgang fährt und committet. Wenn du unsicher bist, welcher Skill oder Ablauf passt, leitet dich [ask-matt](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/ask-matt-de.md) weiter.
