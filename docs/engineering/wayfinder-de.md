Schnellstart:

```bash
npx skills add ChrisGrafdev/skillsDE --skill=wayfinder-de
```

```bash
npx skills update wayfinder-de
```

[Quelle](https://github.com/ChrisGrafdev/skillsDE/tree/main/skills/engineering/wayfinder-de)

## Was es tut

`wayfinder-de` nimmt ein Vorhaben, das zu groß für eine Agenten-Sitzung ist — in Nebel gehüllt, wo der Weg von hier zum Ziel noch nicht sichtbar ist —, kartiert es als **gemeinsame Map** von **Entscheidungs-Tickets** in deinem Issue-Tracker und löst sie dann eines nach dem anderen auf, bis der Weg klar ist. Es **plant, es tut nicht**: Jedes Ticket löst eine Entscheidung auf — eine zu klärende Frage, keinen auszuführenden Slice eines Baus — und die Map ist fertig, wenn nichts mehr zu entscheiden ist, bevor jemand hingeht und die Sache baut. Es erzeugt also Entscheidungen, keine Lieferergebnisse.

## Wann du danach greifst

Du rufst es auf, indem du `/wayfinder-de` tippst — der Agent greift nicht von sich aus danach.

Greif danach, wenn ein Vorhaben **mehr ist, als eine Agenten-Sitzung fassen kann**, und die Route zu seinem **Ziel** noch neblig ist — du spürst die Form der Arbeit, kannst sie aber noch nicht als Spec oder Plan aufschreiben. Um einen *bereits klaren* Strang in eine Spec zu verwandeln, nimm [to-spec](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/to-spec-de.md); um einen bereits verstandenen Plan in baubare Tickets zu zerlegen, nimm [to-tickets](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/to-tickets-de.md). Wayfinder sitzt beiden vorgelagert: Es ist das, was du fährst, wenn zu viel Nebel für eine direkte Spec herrscht.

## Voraussetzungen

Die Map und ihre Tickets leben im Issue-Tracker des Repos, Wayfinder braucht also die Tracker-Anbindung, die [setup-matt-pocock-skills](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/setup-matt-pocock-skills-de.md) legt — sie sät einen Abschnitt „Wayfinding-Operationen", der beschreibt, wie Map, Kind-Tickets, Blockierung und Front-Abfragen für GitHub, GitLab oder lokales Markdown ausgedrückt werden. Fehlt dieses Dokument, nimmt Wayfinder standardmäßig eine Map in lokalem Markdown.

## Die Map ist ein Index, der Nebel ist die Front

Die **Map** ist ein einzelnes `wayfinder:map`-Issue, dessen Tickets seine Kind-Issues sind — eine geteilte URL, die das ganze Team beobachten kann. Sie ist ein **Index, kein Speicher**: Jede Entscheidung lebt an genau einer Stelle (ihrem Ticket), und die Map fasst nur an und verlinkt, statt zu wiederholen. Eine Sitzung lädt die Map in niedriger Auflösung und zoomt bei Bedarf in einzelne Tickets.

Jenseits der lebenden Tickets liegt der **Nebel des Krieges** — Entscheidungen, von denen du ahnst, dass sie kommen, die du aber noch nicht festnageln kannst. Der Test dafür, ob etwas ein Ticket oder noch Nebel ist, lautet, ob du die Frage *jetzt präzise formulieren* kannst, nicht, ob du sie beantworten kannst. Ein Ticket aufzulösen lichtet den Nebel dahinter und **wertet** auf, was nun spezifizierbar ist, zu frischen Tickets. Die **Front** sind die offenen, unblockierten, unbeanspruchten Tickets — der Rand des Bekannten — und genau sie stellt die native Blockierung des Trackers visuell dar, sodass du siehst, was greifbar ist, ohne die Map zu öffnen. Nebel sammelt sich nur *in Richtung* **Ziel**; Arbeit dahinter wird als **nicht im Umfang** eingestuft, geschlossen und nie aufgewertet.

Jedes Ticket ist **HITL** (Mensch in der Schleife — Grilling, Prototyp) oder **AFK** (Agent allein — Research); ein HITL-Ticket löst sich nur durch einen lebendigen Austausch auf, der Agent beantwortet also nie seine eigenen Fragen. Research bleibt ein echtes Ticket — ein geteilter Blocker, an dem nachgelagerte Entscheidungen hängen —, aber weil es AFK ist, hält eine Sitzung nicht an und liest: Sie feuert einen `/research-de`-**Subagenten** ab, der das Ticket parallel abbrennt und damit die Front schnell hält, und hält die Ergebnisse auf einem Wegwerf-Branch `research/<name>` fest.

## Es funktioniert, wenn

- Das **Ziel** zu benennen der erste Akt ist — bevor irgendein Ticket existiert —, denn es fixiert den Umfang, an dem jedes Ticket gemessen wird.
- Eine Map ein `wayfinder:map`-Issue ist; Tickets sind ihre Kind-Issues, angesprochen beim **Namen**, nie als nacktes `#42`.
- Eine Sitzung **höchstens ein Ticket** auflöst (Research-Tickets ausgenommen), die Antwort als Auflösungs-Kommentar festhält, das Ticket schließt und eine einzeilige Zeile an *Bisherige Entscheidungen* anhängt.
- Der eröffnende Grill **keinen Nebel** zutage fördert und es dann anhält und dir sagt, dass die Reise klein genug ist, um die Map zu überspringen.

## Wo es hingehört

`wayfinder-de` ist eine **Auffahrt für große Ideen**: Ein Vorhaben, zu groß und neblig, um es in einem Zug zu spezifizieren, erzeugt eine gelichtete Karte von Entscheidungen, die dann auf den Hauptablauf einmündet. Ist der Nebel zurückgedrängt und der Weg klar, übergib an [to-spec](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/to-spec-de.md), um den Bau über mehrere Sitzungen einzuplanen (oder setze direkt um, falls sich das Vorhaben als klein herausstellte). Es stützt sich auf [grilling](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/productivity/grilling-de.md) und [domain-modeling](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/domain-modeling-de.md), um einzelne Tickets aufzulösen, und auf [prototype](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/prototype-de.md) und [research](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/research-de.md) für die Tickettypen, die sie brauchen. Wenn du unsicher bist, welcher Skill oder Ablauf passt, leitet dich [ask-matt](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/ask-matt-de.md) weiter.
