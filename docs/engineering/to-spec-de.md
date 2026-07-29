Schnellstart:

```bash
npx skills add ChrisGrafdev/skillsDE --skill=to-spec-de
```

```bash
npx skills update to-spec-de
```

[Quelle](https://github.com/ChrisGrafdev/skillsDE/tree/main/skills/engineering/to-spec-de)

## Was es tut

`to-spec-de` verwandelt das laufende Gespräch und dein Verständnis der Codebase in eine Spec (dieses Dokument ist dir vielleicht als PRD geläufig) und veröffentlicht sie in deinem Issue-Tracker.

Es interviewt dich **nicht** erneut. Wenn du danach greifst, ist die Abstimmungsarbeit erledigt — `to-spec-de` synthetisiert, was ohnehin bekannt ist, statt eine frische Fragerunde zu starten.

## Wann du danach greifst

Du rufst es auf, indem du `/to-spec-de` tippst — der Agent greift nicht von sich aus danach.

Greif danach, sobald eine Änderung durchgesprochen und die Domänensprache geklärt ist und du dieses gemeinsame Verständnis festgehalten haben willst, bevor Code geschrieben wird. Habt ihr euch *noch nicht* abgestimmt, grill zuerst — dafür nimm [grill-with-docs](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/grill-with-docs-de.md). Um die fertige Spec in Tickets zu zerlegen, nimm [to-tickets](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/to-tickets-de.md).

## Voraussetzungen

`to-spec-de` veröffentlicht in deinen Issue-Tracker, [setup-matt-pocock-skills](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/setup-matt-pocock-skills-de.md) muss also zuvor Tracker und Triage-Labels für dieses Repo konfiguriert haben. Das Label `ready-for-agent` vergibt es selbst — ein eigener Triage-Durchgang ist nicht nötig.

## Was die Spec enthält

- **Problemstellung** — was kaputt ist oder fehlt und warum es sich zu lösen lohnt, im Vokabular des Projekts.
- **Lösung** — die Form der Behebung auf hoher Ebene, vor jedem Implementierungsdetail.
- **User Stories** — eine umfangreiche, nummerierte Liste der konkreten Verhaltensweisen, die die Änderung unterstützen muss, jede für sich prüfbar.
- **Implementierungsentscheidungen** — die im Gespräch bereits geklärten Entscheidungen, damit sie später nicht neu aufgerollt werden.
- **Testentscheidungen** — die Nähte, an denen das Feature getestet wird, und wie „fertig" aussieht.
- **Nicht im Umfang** — was diese Änderung bewusst *nicht* abdeckt, um das Ticket zu begrenzen.
- **Weitere Anmerkungen** — alles Übrige, was mitzunehmen ist und in keinen der Abschnitte oben passt.

## Tiefe Module

Bevor `to-spec-de` die Spec schreibt, skizziert es die **Nähte**, an denen das Feature getestet wird, und sucht nach Gelegenheiten für **tiefe Module** — viel Funktionalität, verborgen hinter einer kleinen, stabilen Schnittstelle. Es zieht bestehende Nähte neuen vor und nimmt die höchstmögliche Naht, im Idealfall nur eine einzige über die ganze Änderung hinweg.

Für agentische Entwicklung zählt das: Eine gute Schnittstelle gibt den Tests etwas Dauerhaftes zum Anvisieren, sodass sich der Code darunter ändern kann, ohne dass die Tests sich bewegen.

## Es funktioniert, wenn

- Es anfängt, die Spec zu schreiben, statt dir eine frische Fragerunde zu stellen.
- Es die Nähte vor dem Schreiben mit dir abgleicht und so wenige wie möglich vorschlägt.
- Die Spec im Domänenvokabular deines Projekts zurückkommt und nicht als generische Textbausteine.

## Wo es hingehört

`to-spec-de` ist ein Schritt in der Hauptkette:

```txt
grill-with-docs → to-spec → to-tickets → implement → code-review
```

Greif danach, nachdem Plan und Domänensprache geklärt sind, und bevor du die Arbeit in Umsetzungstickets zerlegst. Seine wichtigsten Nachbarn sind [grill-with-docs](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/grill-with-docs-de.md), das den Kontext schärft, damit die Spec präzise wird, und [to-tickets](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/to-tickets-de.md), das die Spec in eine Menge Tickets verwandelt, die [implement](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/implement-de.md) baut. Wenn du unsicher bist, welcher Skill oder Ablauf passt, leitet dich [ask-matt](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/ask-matt-de.md) weiter.
