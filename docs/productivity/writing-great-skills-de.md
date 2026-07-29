Schnellstart:

```bash
npx skills add ChrisGrafdev/skillsDE --skill=writing-great-skills-de
```

```bash
npx skills update writing-great-skills-de
```

[Quelle](https://github.com/ChrisGrafdev/skillsDE/tree/main/skills/productivity/writing-great-skills-de)

## Was es tut

`writing-great-skills-de` ist die Referenz, gegen die du Skills schreibst und überarbeitest — das gemeinsame Vokabular und die Prinzipien, die einen Skill vorhersagbar machen.

Die Aufgabe eines Skills ist es, einem stochastischen System Determinismus abzuringen; das Ziel ist also nicht dieselbe *Ausgabe* bei jedem Lauf, sondern derselbe *Prozess*. **Vorhersagbarkeit** ist die Grundtugend, und jede Entwurfsentscheidung wird daran gemessen — nicht daran, wie clever, vollständig oder erschöpfend sich der Skill liest.

## Wann du danach greifst

Du rufst es auf, indem du `/writing-great-skills-de` tippst — der Agent greift nicht von sich aus danach.

Greif danach, wann immer du einen neuen Skill verfasst oder einen bestehenden überarbeitest und willst, dass er sich jedes Mal gleich verhält: beim Festlegen des Invocation-Modus, beim Schreiben einer Description, bei der Wahl, was in `SKILL.md` gehört und was in eine verlinkte Datei, oder beim Diagnostizieren, warum ein Skill danebengreift.

## Kognitive Last

Das Konzept, um das sich die ganze Referenz dreht, ist die **kognitive Last** — und ihr Gegenstück, die **Kontextlast**. Jeder Skill zahlt eines von beiden:

- Ein **model-invoked** Skill hält in jedem Zug eine Description im Fenster, kostet also **Kontextlast**, löst dafür aber selbst aus.
- Ein **user-invoked** Skill entzieht diese Description; er kostet null Kontextlast, aber nun bist *du* der Index, der sich erinnern muss, dass es ihn gibt — das ist **kognitive Last**.

Die meisten dieser Skills sind user-invoked, und deshalb ist die kognitive Last der Druck, den das ganze System bewältigen soll: Vermehren sich user-invoked Skills über das hinaus, was du im Kopf halten kannst, ist die Kur ein **Router-Skill**, der die anderen benennt und sagt, wann man nach welchem greift. Sobald du in diesen beiden Lasten denkst, werden die meisten Autorenentscheidungen — teilen oder nicht, inline oder offenlegen, model- oder user-invoked — zur selben Abwägung an verschiedenen Stellen.

## Die übrigen Hebel

Der Rest der Referenz ist der Werkzeugkasten, um diese Lasten gut auszugeben:

- **Leitwörter** — ein kompaktes Konzept, das bereits im Vortraining des Modells liegt (_eng_, _rot_, _Tracer Bullet_) und mit dem der Agent denkt, während er den Skill ausführt. Es verankert Ausführung *und* Invocation in möglichst wenigen Token; jage Wiederholungen, die ein einzelnes Wort überflüssig macht.
- **Informationshierarchie** — die Leiter vom Schritt im Skill über die Referenz im Skill bis zur externen Referenz hinter einem **Kontextzeiger**. **Progressive Disclosure** ist die Bewegung diese Leiter hinab, damit die Spitze lesbar bleibt.
- **Zurückschneiden** — einzige Quelle der Wahrheit, Relevanz und der No-op-Test, Satz für Satz angewandt, gegen **Sediment** und **Wildwuchs**.
- **Fehlermodi** — **vorzeitiger Abschluss**, **Duplikation**, **Sediment**, **Wildwuchs**, **No-op** — zur Diagnose eines Skills, der sich nicht benimmt.

## Wo es hingehört

Das ist eine für sich stehende Referenz, nach der du jederzeit greifst — der Meta-Skill, den du beim Bauen des restlichen Sets heranziehst, kein Schritt in einer Kette. Sein natürlicher Nachbar ist jeder Router, den du pflegst, denn ein Router ist die direkte Kur gegen die kognitive Last, die user-invoked Skills anhäufen; und wenn du unsicher bist, welcher Skill oder Ablauf zu einer Aufgabe passt, leitet dich [ask-matt](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/ask-matt-de.md) über das ganze Set.
