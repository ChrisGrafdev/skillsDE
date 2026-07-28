# Doku-Seiten schreiben

Jeder Skill in `engineering/` und `productivity/` hat eine menschenlesbare **Doku-Seite** unter `docs/<bucket>/<skill-name>.md` — der Doku-Baum spiegelt diese beiden Bucket-Ordner unter `skills/`. Die Seite ist nicht der Skill und keine Kopie der `SKILL.md`. Nur diese beiden Buckets werden ausgeliefert; die übrigen (`misc/`, `personal/`, `in-progress/`, `deprecated/`) bekommen keine Doku-Seite.

Die meisten dieser Skills sind **user-invoked**: Der Agent löst sie nie für dich aus, also bist *du* der Index, der sich erinnern muss, dass es sie gibt und wann man nach ihnen greift. Dieses Erinnern ist **kognitive Last**. Die Aufgabe einer Doku-Seite ist es, sie zu erleichtern — einen Leser um einen Skill herum zu orientieren, damit er ihn im Kopf halten kann, weiß, wann er danach greift, und sieht, wo er im System sitzt. Zusammen sind die Seiten ein verteilter Router; jede ist ein Knoten.

Handle immer dann, wenn ein ausgelieferter Skill hinzukommt, umbenannt wird oder sein Verhalten sich ändert: Erzeuge oder synchronisiere seine Doku-Seite. Eine Umbenennung verschiebt auch die Datei (`docs/<bucket>/<alt>.md` → `docs/<bucket>/<neu>.md`); ein Skill, der zwischen `engineering/` und `productivity/` wechselt, verschiebt seine Doku-Datei in den passenden Ordner. Skills in `misc/`, `personal/`, `in-progress/` und `deprecated/` bekommen keine Seite — keiner dieser Buckets wird ausgeliefert. Ein Skill, der *aus* einem von ihnen nach `engineering/` oder `productivity/` wandert, gewinnt eine Seite; einer, der in die andere Richtung geht, verliert sie.

**Jeder Link ist absolut** — nie ein repo-relativer Pfad. Ein Link auf einen anderen Skill zeigt auf dessen Doku-Seite im Fork: `https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/<bucket>/<name>.md`; ein Link ins Repo zeigt auf seine vollständige `https://github.com/ChrisGrafdev/skillsDE/...`-URL.

Es gibt keine H1 — die Seite trägt ihren Titel aus dem Dateinamen.

## Aufbau der Seite

Fülle die Vorlage unten aus. Der **feste Rahmen** (Schnellstart-Block, Quellen-Link, `## Was es tut`, `## Wann du danach greifst`, `## Wo es hingehört`) erscheint auf jeder Seite. Die **anpassbare Mitte** — `## Voraussetzungen` und die freien Substanzabschnitte — trägt nur, was dieser Skill sich verdient; lösche den Rest.

<page-template>

Schnellstart:

```bash
npx skills add ChrisGrafdev/skillsDE --skill=<name>
```

```bash
npx skills update <name>
```

[Quelle](https://github.com/ChrisGrafdev/skillsDE/tree/main/skills/<bucket>/<name>)

## Was es tut

Ein bis zwei Absätze in klarer Sprache. Führe mit der Ein-Satz-Aufgabe des Skills an und nenne dann die **prägende Bedingung** — die eine Tatsache, die diesen Skill anders handeln lässt als der naheliegende Standard (bei `to-spec-de`: Es interviewt den Nutzer nicht erneut, es synthetisiert das bereits Bekannte). Schreib das als schlichten Aussagesatz — nie als etikettierte Nebenbemerkung wie „Die prägende Bedingung:" oder „Das Wichtigste:"; diese Formel liest sich als Füllwerk. Diese Zeile ist die wertvollste der Seite; lass sie nie weg.

## Wann du danach greifst

Wie und wann du nach dem Skill greifst — zwei Takte, beide praktisch immer vorhanden:

- **Invocation-Modus.** Sag, ob du ihn tippst oder der Agent ihn auslöst. Ein user-invoked Skill: „Du rufst ihn auf, indem du `/<name>` tippst — der Agent greift nicht von sich aus danach." Ein model-invoked Skill: „Tippe `/<name>`, oder der Agent greift automatisch danach, wenn eine Aufgabe passt."
- **Auslösergrenze.** Der Index-Eintrag: „greif danach, wenn …". Wo der Skill mit einem Geschwister verwechselbar ist, ergänze die andere Hälfte — „für <X> nimm stattdessen [<geschwister>](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/<bucket>/<geschwister>.md)."

## Voraussetzungen

Optional — nimm den Abschnitt nur auf, wenn der Skill etwas braucht, um funktionsfähig zu sein; sonst lass die Überschrift ganz weg. Abgedeckt sind: ein **Arbeitsbereich, in den er schreibt** (ein zustandsbehafteter Skill wie `grill-with-docs-de` schreibt `CONTEXT.md` und ADRs; `teach-de` baut ein ganzes Verzeichnis — sag, was er wohin schreibt), **vorherige Einrichtung** (`triage-de`/`to-spec-de`/`to-tickets-de` brauchen `setup-matt-pocock-skills-de`, das einen Issue-Tracker konfiguriert hat) oder **repo-spezifisches Werkzeug**. Ein zustandsloser Skill, der überall läuft, hat keine Voraussetzungen — lass den Abschnitt weg.

## <freie Mitte>

Ein bis drei kurze Abschnitte im *eigenen Vokabular* des Skills, die ihn klicken lassen — wähle die Überschriften, die zum Skill passen: die Schleife, die er fährt; das Artefakt, das er erzeugt; die Weggabelung, die er macht; das eine Anti-Muster, das er tötet. Es gibt keine vorgeschriebene Überschrift; die Skills sind zu verschieden für eine.

Das eine Nicht-Verhandelbare: **Bring das Leitwort / die prägende Idee des Skills an die Oberfläche** — die `enge` Feedback-Schleife, das `tiefe Modul`, Wegwerf-Code-beantwortet-eine-Frage, Rot-Grün. Das zahlt sich doppelt aus: Der Leser lernt, was der Skill *ist*, und lernt das Wort, mit dem er später denkt, wenn er *danach greifen* will.

## Es funktioniert, wenn

Optional. Eine kurze, prüfbare Liste der beobachtbaren Zeichen, die dem Leser sagen, dass der Skill tatsächlich seine Arbeit tut — was er sehen sollte, wenn der Skill greift, und woran er merkt, dass er es nicht tut. Nimm den Abschnitt auf, wenn ein Skill scharfe Anzeichen hat (z. B. `to-spec-de` schreibt, ohne dich erneut zu interviewen; ein Leitwort taucht in der Spur wieder auf); lass die Überschrift weg, wenn die Zeichen vage sind. Ein paar Stichpunkte, nicht mehr.

## Wo es hingehört

Immer vorhanden. Ordne den Skill in ein bis zwei Sätzen im System ein:

- **Rolle.** Benenne sie: ein **Kettenschritt** (`grill-with-docs-de → to-spec-de → to-tickets-de → implement-de → code-review-de`), eine **einmalige Einrichtung** (`setup-matt-pocock-skills-de`), **regelmäßige Instandhaltung** (`improve-codebase-architecture-de`, „alle paar Tage") oder etwas **für sich Stehendes, nach dem man jederzeit greift** (`diagnosing-bugs-de`, `prototype-de`, `handoff-de`). Bei etwas für sich Stehendem ist ein ehrlicher Satz weit besser, als den Abschnitt wegzulassen.
- **Nachbarn.** Die ein bis zwei Geschwister, auf die es ankommt, jedes mit einer Weil-Klausel, absolut verlinkt.
- **Die Karte.** Zeig auf [ask-matt](https://github.com/ChrisGrafdev/skillsDE/blob/main/docs/engineering/ask-matt-de.md), den Router über das ganze Set, damit diese Seite ein Knoten bleibt und den Graphen nie neu zeichnen muss.

</page-template>

## Konventionen

- Erkläre das **Warum**, nicht den Prozess. Die Seite orientiert und verortet den Skill; sie gibt nie die Schritte der `SKILL.md` oder Vorlagen-Dumps wieder — ein Mensch, der ein Werkzeug wählt, braucht kein Handbuch.
- Nutze die **Leitwörter** des Skills (_Naht_, _tiefes Modul_, _Tracer Bullet_), damit Seite und Skill eine Sprache sprechen.
- Halte die Seite selbst lastarm. Sie ist Dokumentation *über* Skills mit geringer kognitiver Last; Mobiliar (überflüssige Überschriften, wiederholte Links) ist genau das, wogegen sie argumentiert.

## Fertig, wenn

- Die Seite unter `docs/<bucket>/<name>.md` existiert und keine veraltete Seite eine Umbenennung oder einen Bucket-Wechsel überlebt.
- Der Schnellstart-Block und der Quellen-Link den richtigen Bucket und Skill nennen; die Update-Zeile den Skill nennt.
- `## Was es tut` die prägende Bedingung als schlichte Prosa nennt, nicht als etikettierte Nebenbemerkung.
- `## Wann du danach greifst` Invocation-Modus und Auslösergrenze nennt.
- `## Wo es hingehört` die Rolle benennt und auf `ask-matt-de` verlinkt.
- Eine Voraussetzung (Arbeitsbereich, vorherige Einrichtung, Werkzeug) genannt ist, wo es eine gibt, und der Abschnitt fehlt, wo es keine gibt.
- Die Mitte das Leitwort an die Oberfläche bringt.
- Jeder Link absolut ist und jeder auflöst.
