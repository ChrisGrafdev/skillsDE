Schnellstart:

```bash
npx skills add ChrisGrafdev/skillsDE --skill=resolving-merge-conflicts-de
```

```bash
npx skills update resolving-merge-conflicts-de
```

[Quelle](https://github.com/ChrisGrafdev/skillsDE/tree/main/skills/engineering/resolving-merge-conflicts-de)

## Was es tut

`resolving-merge-conflicts-de` arbeitet einen laufenden git-Merge- oder Rebase-Konflikt Hunk für Hunk ab und bringt die Operation zu Ende — aufgelöst, geprüft und committet.

Es löst nach **Absicht** auf, nicht nach Text. Bevor es einen Hunk anfasst, verfolgt es jede Seite zurück zu ihrer **Primärquelle** — der Commit-Nachricht, dem PR, dem ursprünglichen Issue —, um zu verstehen, warum die Änderung gemacht wurde, und erhält dann beide Absichten, wo sie vereinbar sind. Es erfindet nie neues Verhalten, um einen Zusammenstoß zu übertünchen, und greift nie zu `--abort`: Der Merge wird immer zu Ende gebracht.

## Wann du danach greifst

Tippe `/resolving-merge-conflicts-de`, oder der Agent greift automatisch danach, wenn eine Aufgabe passt.

Greif danach, wenn du mitten im Merge oder Rebase steckst und git an Konflikten angehalten hat, die es nicht selbst auflösen kann. Es ist für den Konflikt vor dir gedacht — nicht für die Planung des Merges und nicht für das Debuggen von Verhalten, das danach kaputtging. Ist der Merge durch, aber etwas schlägt nun aus für dich unsichtbaren Gründen fehl, nimm stattdessen [diagnosing-bugs](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/diagnosing-bugs-de.md).

## Nach Absicht auflösen

Die Falle bei einem Konflikt ist, ihn als Textproblem zu behandeln — „ours" oder „theirs" zu wählen, damit die Marker verschwinden. Dieser Skill behandelt ihn als **Absichts**-Problem. Jede Seite eines Hunks existiert, weil jemand etwas wollte; die Auflösung muss beiden Wünschen gerecht werden, wo sie kann, und dort, wo sie wirklich unvereinbar sind, den wählen, der zum erklärten Ziel des Merges passt, und die Abwägung laut benennen.

Deshalb zählen die Primärquellen. Du kannst keine Absicht erhalten, die du nicht gelesen hast — die Arbeit beginnt also in der Historie (Commits, PRs, Tickets), nicht im Diff.

## Es funktioniert, wenn

- Jeder aufgelöste Hunk das Verhalten beider Seiten erhält oder die Abwägung benennt, wo das nicht ging.
- Kein neues Verhalten auftaucht, das auf keinem der Branches war.
- Die projekteigenen Prüfungen — Typprüfung, Tests, Formatierung — gefunden werden und vor dem Commit grün durchlaufen.
- Der Merge oder Rebase bis zu einem fertigen Commit durchgetragen und nie abgebrochen wird.

## Wo es hingehört

Etwas für sich Stehendes, nach dem du jederzeit greifst: Du rufst es in dem Moment auf, in dem ein Merge oder Rebase stockt, und bekommst einen sauberen, committeten Baum zurück. Sein natürlicher Nachbar ist [diagnosing-bugs](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/diagnosing-bugs-de.md), denn ein Merge, der sauber auflöst und sich danach falsch verhält, ist ein Diagnoseproblem und kein Konfliktproblem. Wenn du unsicher bist, welcher Skill passt, leitet dich [ask-matt](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/ask-matt-de.md) weiter.
