Schnellstart:

```bash
npx skills add ChrisGrafdev/skillsDE --skill=codebase-design-de
```

```bash
npx skills update codebase-design-de
```

[Quelle](https://github.com/ChrisGrafdev/skillsDE/tree/main/skills/engineering/codebase-design-de)

## Was es tut

`codebase-design-de` gibt dir ein gemeinsames, präzises Vokabular für den Entwurf **tiefer Module** — viel Verhalten verborgen hinter einer kleinen Schnittstelle, platziert an einer sauberen Naht, testbar durch genau diese Schnittstelle.

Es ist eine **Sprache, kein Verfahren**. Es baut deinen Code nicht um und reicht dir keinen Refactoring-Plan — es legt die Wörter fest (Modul, Schnittstelle, Tiefe, Naht, Adapter, Hebelwirkung, Lokalität), damit jedes Entwurfsgespräch und jeder andere Skill, der Entwurf berührt, gleich spricht. Konsistente Sprache ist der ganze Punkt; „Komponente", „Service", „API" und „Grenze" sind bewusst verboten, weil sie genau die Unterschiede verwischen, auf die es ankommt.

## Wann du danach greifst

Tippe `/codebase-design-de`, oder der Agent greift automatisch danach, wenn eine Aufgabe passt.

Greif danach, wenn du die Schnittstelle eines Moduls entwirfst oder verbesserst, Gelegenheiten zum Vertiefen suchst, entscheidest, wo eine Naht liegt, oder Code testbarer und für KI navigierbarer machst. Andere Skills ziehen es herein, wann immer sie das Deep-Module-Vokabular brauchen. Willst du die *Domänen*-Begriffe des Projekts schärfen statt seines Modulentwurfs, nimm stattdessen [domain-modeling](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/domain-modeling-de.md); für einen ganzen Architektur-Durchgang über eine bestehende Codebase nimm [improve-codebase-architecture](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/improve-codebase-architecture-de.md).

## Tief, nicht flach

Ein Modul ist **tief**, wenn viel Verhalten hinter einer kleinen Schnittstelle sitzt, und **flach**, wenn die Schnittstelle fast so komplex ist wie die Implementierung. Tiefe misst sich als **Hebelwirkung** — wie viel ein Aufrufer (oder ein Test) auslösen kann pro Einheit Schnittstelle, die er lernen muss. Entscheidend: Tiefe ist eine Eigenschaft der *Schnittstelle*, nicht der Implementierung — ein tiefes Modul darf intern aus kleinen, austauschbaren Teilen bestehen, die nur nie zu den Aufrufern durchdringen.

Zwei Prüfungen leisten die meiste Arbeit. Der **Löschtest**: Stell dir vor, du löschst das Modul — verschwindet damit Komplexität, war es ein Durchreicher; taucht sie bei N Aufrufern wieder auf, hat es sich verdient. Und: **Ein Adapter bedeutet eine hypothetische Naht, zwei Adapter eine echte** — schneide keine Naht, bevor tatsächlich etwas über sie hinweg variiert.

## Die Schnittstelle ist die Testoberfläche

Aufrufer und Tests überqueren dieselbe Naht, eine gut platzierte Schnittstelle gibt den Tests also etwas Dauerhaftes zum Anvisieren, während sich der Code darunter frei bewegt. Deshalb besteht das Vokabular auf **Naht** (Feathers' Begriff — eine Stelle, an der du Verhalten ändern kannst, ohne dort zu editieren) statt auf der überladenen „Grenze", und deshalb meint „Schnittstelle" hier *jede Tatsache, die ein Aufrufer kennen muss*: Signaturen, ja, aber auch Invarianten, Reihenfolge, Fehlermodi und Performance — nicht bloß die Oberfläche auf Typ-Ebene.

## Bewusst herausgelöst

`codebase-design-de` ist die **einzige Quelle der Wahrheit** für das Deep-Module-Vokabular, als eigener model-invoked Skill herausgelöst, damit alles darauf zugreifen kann. Andere Skills zeigen darauf, statt die Wörter zu wiederholen: [tdd](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/tdd-de.md) borgt es sich, um vor dem Testschreiben eine Naht zu platzieren, [improve-codebase-architecture](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/improve-codebase-architecture-de.md) stützt sich beim Umbau bestehenden Codes darauf, und [to-spec](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/to-spec-de.md) spricht es, wenn es vor dem Schreiben einer Spec Nähte und Vertiefungsgelegenheiten skizziert.

Der Sinn, es eigenständig zu halten: Du kannst auch für sich danach greifen — als **Referenz** dafür, wie man über Modulentwurf denkt — ohne den größeren Prozess auszulösen, den einer jener Skills vorschreibt. Leg die Wörter einmal fest, an einer Stelle, und jedes Entwurfsgespräch erbt sie.

## Wo es hingehört

`codebase-design-de` ist etwas **für sich Stehendes, nach dem du jederzeit greifst** — die gemeinsame Vokabularschicht unter den Engineering-Skills. Sein nächster Nachbar ist [domain-modeling](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/domain-modeling-de.md), der parallele Vokabular-Skill für die Problemdomäne statt für die Modulstruktur. Wenn du unsicher bist, welcher Skill oder Ablauf passt, leitet dich [ask-matt](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/ask-matt-de.md) weiter.
