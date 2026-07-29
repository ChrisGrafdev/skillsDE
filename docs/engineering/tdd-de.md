Schnellstart:

```bash
npx skills add ChrisGrafdev/skillsDE --skill=tdd-de
```

```bash
npx skills update tdd-de
```

[Quelle](https://github.com/ChrisGrafdev/skillsDE/tree/main/skills/engineering/tdd-de)

## Was es tut

`tdd-de` baut ein Feature oder behebt einen Bug test-first, ein Verhalten nach dem anderen, und treibt den Code über eine Rot-Grün-Schleife heraus.

Es schreibt **nicht** alle Tests vorab. Tests am Stück zuerst zu schreiben („horizontales Slicing") erzeugt Tests für _vorgestelltes_ Verhalten — sie prüfen die Form der Dinge und werden taub gegenüber echten Änderungen. `tdd-de` nimmt stattdessen vertikale Slices: ein Test, dann gerade genug Code, damit er besteht, dann der nächste Test, wobei jeder Zyklus von dem lernt, was der letzte gezeigt hat. Tests zielen ausschließlich auf öffentliche Schnittstellen, sodass sich die Implementierung darunter ändern kann, ohne dass die Tests sich bewegen.

## Wann du danach greifst

Tippe `/tdd-de`, oder der Agent greift automatisch danach, wenn eine Aufgabe passt — ein Feature bauen oder einen Bug test-first beheben, oder wenn du „red-green-refactor" sagst.

Greif danach, wenn es ein konkretes Verhalten zu bauen gibt und du Tests willst, die ein Refactoring überleben. Ist das Verhalten noch nicht festgezurrt, klär zuerst die Spec — dafür nimm [to-spec](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/to-spec-de.md). Geht es in der Arbeit eigentlich um die Form der Schnittstelle statt um die Tests, nimm [codebase-design](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/codebase-design-de.md); `tdd-de` ruft es während der Planung für das Deep-Module-Vokabular auf.

## Rot-Grün, ein Slice nach dem anderen

Die Leitidee ist die **Rot-Grün-Schleife**: einen fehlschlagenden Test schreiben (rot), gerade genug Code ergänzen, damit er besteht (grün), und das dann für das nächste Verhalten wiederholen — jeder Zyklus lernt von dem, was der letzte gezeigt hat. Der allererste Zyklus ist ein **Tracer Bullet**: ein Test, der beweist, dass ein einzelner Pfad durchgängig funktioniert, bevor du von dort aus nach außen baust. Weil du den Code gerade selbst geschrieben hast, weißt du genau, welches Verhalten zählt und wie es zu prüfen ist — du überholst nie dein eigenes Scheinwerferlicht, indem du dich auf eine Teststruktur festlegst, die du noch nicht verstehst.

Zwei Regeln halten die Tests ehrlich. Ein guter Test liest sich wie eine Spezifikation („Nutzer kann mit gültigem Warenkorb auschecken") und durchläuft echte Codepfade über die öffentliche API, sodass das Umbenennen einer internen Funktion ihn nie bricht. Und erwartete Werte stammen aus einer unabhängigen Quelle der Wahrheit — einem bekannt guten Literal, einem durchgerechneten Beispiel, der Spec —, nie so nachgerechnet, wie der Code sie rechnet; genau so besteht ein **tautologischer** Test per Konstruktion und sagt dir nichts.

Refactoring passiert erst, wenn die Suite grün ist; nie im roten Zustand.

## Es funktioniert, wenn

- Ein Test geschrieben, zum Bestehen gebracht und erst dann der nächste geschrieben wird — nicht ein Stapel Tests, gefolgt von einem Stapel Code.
- Die Tests Verhalten benennen, nicht Interna, und eine interne Umbenennung überleben würden.
- Erwartete Werte Literale aus der Spec sind und keine Zahlen, die genauso hergeleitet wurden wie im Code.

## Wo es hingehört

`tdd-de` ist die Rot-Grün-Schleife, die die Hauptkette zum Schreiben von Code ausführt:

```txt
grill-with-docs → to-spec → to-tickets → implement → code-review
```

[implement](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/implement-de.md) ist der Bauschritt der Kette und treibt `tdd-de` intern, um jedes Ticket test-first zu bauen, bevor an [code-review](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/code-review-de.md) übergeben wird — `tdd-de` ist also der Motor in diesem Schritt und kein eigener Schritt. Du kannst auch direkt danach greifen, wann immer es ein konkretes Verhalten ohne volle Spec zu bauen gibt. Sein anderer Nachbar ist [codebase-design](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/codebase-design-de.md), auf das es sich stützt, um Nähte tiefer Module zu finden, an denen sich Testen lohnt. Wenn du unsicher bist, welcher Skill oder Ablauf passt, leitet dich [ask-matt](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/ask-matt-de.md) weiter.
