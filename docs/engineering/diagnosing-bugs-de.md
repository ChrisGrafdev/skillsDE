Schnellstart:

```bash
npx skills add ChrisGrafdev/skillsDE --skill=diagnosing-bugs-de
```

```bash
npx skills update diagnosing-bugs-de
```

[Quelle](https://github.com/ChrisGrafdev/skillsDE/tree/main/skills/engineering/diagnosing-bugs-de)

## Was es tut

`diagnosing-bugs-de` fährt eine disziplinierte Diagnose-Schleife für harte Bugs und Performance-Regressionen — eine Reproduktion bauen, sie minimieren, Hypothesen ordnen, instrumentieren und dann mit einem Regressionstest beheben.

Es weigert sich zu hypothetisieren, bevor du eine **enge Feedback-Schleife** hast — einen lauffähigen Befehl, der bei *diesem* Bug bereits rot wird. Code zu lesen, um eine Theorie zu bilden, bevor dieser Befehl existiert, ist genau das Versagen, das dieser Skill verhindert. Keine rot-fähige Schleife, keine Diagnose.

## Wann du danach greifst

Tippe `/diagnosing-bugs-de`, oder der Agent greift automatisch danach, wenn eine Aufgabe passt — es löst bei „diagnose" / „debug das" aus oder wenn du etwas als kaputt, fehlerwerfend, fehlschlagend oder langsam meldest.

Greif bei den harten Fällen danach: dem Bug, der dem ersten Blick standhält, dem sporadischen Flackern, der Regression, die sich zwischen zwei bekannt guten Zuständen eingeschlichen hat. Für einen schnellen Wegwerf-Versuch, um eine Entwurfsfrage zu prüfen statt einen Defekt zu jagen, nimm stattdessen [prototype](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/prototype-de.md).

## Die enge Schleife ist der Skill

Alles andere — Bisection, Hypothesentests, Instrumentierung — ist Mechanik, sobald du das Signal hast. Deshalb steckt der Skill unverhältnismäßig viel Aufwand in Phase 1: einen Bestanden/Durchgefallen-Befehl bauen, der den tatsächlichen Bug-Codepfad durchläuft und das exakte Symptom des Nutzers prüft, und ihn dann **enger ziehen**, bis er schnell, deterministisch und agenten-ausführbar ist. Eine 30 Sekunden lange, flackernde Schleife ist kaum besser als keine; eine 2 Sekunden lange, deterministische ist eine Debugging-Superkraft.

Es gibt dir eine Leiter von Wegen, diese Schleife zu bauen — fehlschlagender Test, Curl-Skript, CLI-Diff, Headless-Browser, abgespielter Trace, Wegwerf-Harness, Fuzz-Schleife, `git bisect run`, Differenzlauf — und, nur als letztes Mittel, ein Bash-Skript mit Mensch in der Schleife. Bei nichtdeterministischen Bugs ist das Ziel keine saubere Reproduktion, sondern eine **höhere Reproduktionsrate**: den Auslöser wiederholen, parallelisieren, Last hinzufügen, bis das Flackern debugbar ist.

## Es funktioniert, wenn

- Ein Reproduktionsbefehl gebaut und ausgeführt wird, *bevor* theoretisiert wird — samt eingefügtem Aufruf und seiner roten Ausgabe.
- Die Schleife das Symptom prüft, das du tatsächlich gemeldet hast, und nicht einen benachbarten Fehler.
- Hypothesen als geordnete, falsifizierbare Liste ankommen, die dir gezeigt wird, bevor eine davon getestet wird.
- Debug-Instrumentierung gekennzeichnet ist (`[DEBUG-...]`) und weggegrept wird, bevor „fertig" gemeldet wird.

## Wo es hingehört

`diagnosing-bugs-de` ist etwas für sich Stehendes, nach dem du jederzeit greifst — du steigst ein, sobald etwas kaputt ist, und wieder aus, sobald Fix und Regressionstest drin sind. Seine Nachbetrachtung übergibt an [improve-codebase-architecture](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/improve-codebase-architecture-de.md), wenn der eigentliche Befund lautet, dass es keine gute Naht gibt, um den Bug festzunageln — dann ist der Code das Problem, nicht der Bug. Wenn du unsicher bist, welcher Skill passt, leitet dich [ask-matt](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/ask-matt-de.md) weiter.
