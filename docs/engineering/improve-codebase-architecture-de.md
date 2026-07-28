Schnellstart:

```bash
npx skills add ChrisGrafdev/skillsDE --skill=improve-codebase-architecture-de
```

```bash
npx skills update improve-codebase-architecture-de
```

[Quelle](https://github.com/ChrisGrafdev/skillsDE/tree/main/skills/engineering/improve-codebase-architecture-de)

## Was es tut

`improve-codebase-architecture-de` durchsucht eine Codebase nach **Gelegenheiten zum Vertiefen** — Stellen, an denen ein flaches Modul (eine Schnittstelle fast so komplex wie das, was sie verbirgt) ein tiefes werden könnte —, stellt sie als in sich geschlossenen visuellen HTML-Bericht dar und grillt danach die von dir gewählte Gelegenheit durch.

Es reicht dir **keine** flache Liste von Refactorings. Jeder Kandidat muss den **Löschtest** bestehen — würde das Entfernen dieses Moduls Komplexität hinter einer kleineren Schnittstelle *konzentrieren*, oder sie bloß verschieben? Nur die Fälle mit „konzentriert" verdienen eine Karte. Genau dieser Filter hält den Bericht davon ab, zu allgemeinen Aufräumtipps zu werden.

Sofern du es nicht auf einen bestimmten Bereich richtest, grenzt es sich außerdem darauf ein, wo die Entwicklung tatsächlich landet — es liest die jüngsten Commits und gewichtet den Code stärker, den du noch änderst. Ein Modul zu vertiefen zahlt sich dadurch aus, dass künftige Änderungen daran leichter werden; deshalb wiegen die Teile des Repos schwerer, die sich zuletzt geändert haben.

## Wann du danach greifst

Du rufst es auf, indem du `/improve-codebase-architecture-de` tippst — der Agent greift nicht von sich aus danach.

Greif als regelmäßigen Gesundheitscheck danach: alle paar Tage, oder wann immer sich eine Codebase so anfühlt, als koste das Verstehen eines Konzepts zu viel Springen zwischen kleinen Modulen. Es liest die bestehende Architektur und schlägt vor, wo zu vertiefen ist. Weißt du bereits, welches Modul du neu entwerfen willst, und brauchst nur das Vokabular zum Durchdenken, nimm stattdessen [codebase-design](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/codebase-design-de.md) — dieser Skill ist die Erhebung, die die Kandidaten findet; jener ist die Werkbank.

## Gelegenheiten zum Vertiefen

Der ganze Skill dreht sich um eine Idee: **Tiefe**. Ein tiefes Modul verbirgt viel Funktionalität hinter einer kleinen, stabilen Schnittstelle; ein flaches lässt seine Implementierung durch eine Schnittstelle lecken, die fast so breit ist wie der Code darunter. Der Bericht jagt Flachheit — reine Funktionen, nur der Testbarkeit wegen extrahiert, während die echten Bugs sich darin verstecken, wie sie aufgerufen werden (keine **Lokalität**); Module, die über ihre **Nähte** lecken; Konzepte, die du ohne fünf geöffnete Dateien nicht verstehst — und schlägt die Vertiefung vor, die das behebt.

Es spricht im gemeinsamen Entwurfsvokabular (**Modul**, **Schnittstelle**, **Tiefe**, **Naht**, **Adapter**, **Hebelwirkung**, **Lokalität**) und in der Domänensprache deines Projekts aus `CONTEXT.md`, sodass sich ein Kandidat liest als „das Bestellannahme-Modul vertiefen" und nie als „den FooBarHandler refactorn".

## Erst der Bericht, dann der Grill

Die Ausgabe ist eine browserfertige HTML-Datei im temporären Verzeichnis deines Betriebssystems — nichts landet im Repo. Jeder Kandidat ist eine Karte mit den beteiligten Dateien, der Reibung, einer Lösung in klarem Deutsch, dem Nutzen in Begriffen von Lokalität und Hebelwirkung, einem Vorher-/Nachher-Diagramm und einem Badge `Stark` / `Erkundenswert` / `Spekulativ`. Es schließt mit dem, was es zuerst angehen würde.

Dann hält es an und fragt, welchen du erkunden willst. Wähl einen aus, und es fährt die [grilling](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/productivity/grilling-de.md)-Schleife über diesen Entwurf — Bedingungen, was hinter der Naht sitzt, welche Tests überleben — und aktualisiert das Domänenmodell direkt im Fluss, sobald Entscheidungen fest werden.

## Wo es hingehört

`improve-codebase-architecture-de` ist **regelmäßige Instandhaltung** — führ es alle paar Tage aus, nicht als Schritt in einer Kette. Seine Nachbarn sind [codebase-design](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/codebase-design-de.md), dem das Tiefe-und-Naht-Vokabular gehört, in dem jeder Kandidat geschrieben ist, [grilling](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/productivity/grilling-de.md), das den Entscheidungsbaum abläuft, sobald du einen Kandidaten gewählt hast, und [domain-modeling](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/domain-modeling-de.md), das `CONTEXT.md` und die ADRs aktuell hält, während sich der Neuentwurf setzt. Wenn du unsicher bist, welcher Skill oder Ablauf passt, leitet dich [ask-matt](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/ask-matt-de.md) weiter.
