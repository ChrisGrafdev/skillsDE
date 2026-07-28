# Model-invoked vs. user-invoked

Jede `SKILL.md` in diesem Repo ist ein Skill. Die eine Achse, die sie trennt, ist die **Invocation** — wer sie erreichen kann:

- **User-invoked** — erreichbar **nur, wenn der Mensch den Namen tippt**. Setze `disable-model-invocation: true` im Frontmatter (Claude Code) und `policy.allow_implicit_invocation: false` in `agents/openai.yaml` (Codex). Die `description` ist **menschengerichtet**: eine einzeilige Zusammenfassung, die jemand liest, der durch die Slash-Befehle blättert. Streiche Auslöser-Listen („Nutze diesen Skill, wenn der Nutzer …").
- **Model-invoked** — erreichbar **vom Modell oder vom Nutzer**. Der Standard: Lass `disable-model-invocation` und den `policy`-Block in `agents/openai.yaml` weg. Die `description` ist **modellgerichtet** und behält reiche Auslöser-Formulierungen („Nutze diesen Skill, wenn der Nutzer … will, … erwähnt, nach … fragt"), damit die automatische Auswahl greift. Der Test, ob ein Skill model-invoked bleiben soll: _Könnte das Modell sinnvollerweise eigenständig danach greifen?_ (Wiederverwendung ist der Grund, einen Skill herauszulösen, nicht der Test.)

Jeder Harness nimmt einem user-invoked Skill die Reichweite des Modells auf seine eigene Art, sodass nichts außer dem Menschen ihn auslösen kann — auch kein anderer Skill. Ein user-invoked Skill darf model-invoked Skills aufrufen, aber nie einen anderen user-invoked Skill.

Jeder Skill trägt außerdem eine `agents/openai.yaml` neben seiner `SKILL.md`. Sie hält die Codex-UI-Metadaten — `interface.display_name` und `interface.short_description` für die Skill-Auswahl — und, bei user-invoked Skills, das `policy.allow_implicit_invocation: false`, das zu `disable-model-invocation` gehört. Halte die beiden im Gleichstand: Ein Skill ist in beiden Harnesses user-invoked oder in keinem.

In dieser deutschen Fassung trägt `display_name` zusätzlich das Kürzel `(DE)`, damit sich der Skill in der Codex-Auswahl vom englischen Original unterscheiden lässt.

Die Bucket-`README.md`s und das oberste `README.md` gruppieren die Einträge nach **User-invoked** und **Model-invoked**.

## Abhängigkeiten zwischen ihnen

Abhängigkeiten werden als **Prosa-Aufruf im `/skill`-Stil** ausgedrückt („Führe den Skill `/grilling-de` aus"), nicht als tiefe Querverweise vom Typ `../anderer-skill/DATEI.md`. Geteilte Referenzdokumente leben in dem Skill, dem sie gehören; andere Skills erreichen dieses Material, indem sie den Skill aufrufen, nicht indem sie über Ordner hinweg verlinken.

## Passive vs. aktive Domänenarbeit

Bloß `CONTEXT.md` für Vokabular zu _lesen_, ist ein einzeiliger Prosa-Hinweis und nicht der Skill `domain-modeling-de`. Nur die aktive Bau- und Schärfdisziplin (Begriffe hinterfragen, Randfall-Szenarien, ADRs schreiben, `CONTEXT.md` laufend aktualisieren) ist `domain-modeling-de`.
