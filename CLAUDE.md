Dieses Repo ist die deutsche Fassung von [`mattpocock/skills`](https://github.com/mattpocock/skills). Jeder übersetzte Skill trägt den Suffix `-de` — sowohl im Ordnernamen als auch im Frontmatter-`name`, die laut Agent-Skills-Standard übereinstimmen müssen. Skill-Namen bleiben ansonsten englisch (Eigennamen werden nicht übersetzt); alle Anweisungen, Beschreibungen und Doku sind auf Deutsch. Die verbindlichen Begriffsentscheidungen stehen in [.agents/uebersetzung-glossar.md](./.agents/uebersetzung-glossar.md) — schlag dort nach, bevor du einen tragenden Begriff neu übersetzt.

Skills sind in Bucket-Ordner unter `skills/` einsortiert:

- `engineering/` — tägliche Arbeit am Code
- `productivity/` — tägliche Arbeitswerkzeuge ohne Code
- `misc/` — aufbewahrt, aber selten genutzt, nicht ausgeliefert
- `personal/` — an ein persönliches Setup gebunden, nicht ausgeliefert

Die Buckets `in-progress/` und `deprecated/` des Originals gibt es hier nicht. Sie enthielten unübersetzte Entwürfe und ausgemusterte Skills, deren englische Namen im flachen Skill-Verzeichnis der Harnesses mit denen des Originals kollidiert wären. Reift ein Entwurf im Original zu produktiver Qualität, wird er zu diesem Zeitpunkt übersetzt und direkt in `engineering/` oder `productivity/` aufgenommen — nicht als unübersetzter Zwischenstand geführt.

**Jeder Skill in diesem Repo trägt den `-de`-Suffix.** Das ist keine Kosmetik, sondern die Bedingung dafür, dass sich dieses Set parallel zum englischen Original installieren lässt; `scripts/link-skills.sh` verlinkt ausschließlich Skills mit diesem Suffix.

Jeder Skill in `engineering/` oder `productivity/` (den **ausgelieferten** Buckets) muss einen Verweis im obersten `README.md` und einen Eintrag im `skills`-Array von `.claude-plugin/plugin.json` haben (das Claude-Code-Plugin liefert genau den ausgelieferten Satz aus). Skills in `misc/` und `personal/` dürfen in keinem von beiden auftauchen.

Das Repo ist zugleich sein eigener Claude-Code-Marketplace mit einem Plugin: `.claude-plugin/marketplace.json` listet das eine Plugin `mattpocock-skills-de`. Hältst du eine Release-Version fest, halte die `version` in `.claude-plugin/plugin.json` mit der aus `package.json` im Gleichstand — Claude entscheidet anhand der Plugin-`version`, wann installierte Nutzer ein Update sehen. Führe `claude plugin validate . --strict` aus, nachdem du eines der beiden Manifeste angefasst hast. Warum es ein Claude-Plugin gibt, aber (noch) keines für Codex, steht in [.agents/adr/0002-ship-as-a-claude-code-plugin.md](./.agents/adr/0002-ship-as-a-claude-code-plugin.md).

Jeder Skill-Eintrag im obersten `README.md` muss den Skill-Namen mit seiner `SKILL.md` verlinken.

Jeder Bucket-Ordner hat ein `README.md`, das jeden Skill des Buckets mit einer einzeiligen Beschreibung auflistet, wobei der Skill-Name auf seine `SKILL.md` verlinkt. Die `README.md`s der ausgelieferten Buckets und das oberste `README.md` gruppieren die Einträge nach **User-invoked** und **Model-invoked**; die `README.md`s der übrigen Buckets (`misc/`, `personal/`) nutzen eine flache Liste.

Skills in `engineering/` und `productivity/` haben außerdem eine menschenlesbare Doku-Seite unter `docs/<bucket>/<skill-name>.md` (der Doku-Baum spiegelt diese beiden Bucket-Ordner unter `skills/`). Wenn du einen Skill in `engineering/` oder `productivity/` hinzufügst, umbenennst oder sein Verhalten änderst, erzeuge oder synchronisiere seine Doku-Seite gemäß [.agents/writing-docs.md](./.agents/writing-docs.md). Skills in `misc/` und `personal/` bekommen **keine** Doku-Seite.

Jede `SKILL.md` ist entweder user-invoked (`disable-model-invocation: true` plus `policy.allow_implicit_invocation: false` in `agents/openai.yaml`, nur vom Menschen erreichbar) oder model-invoked (vom Modell oder vom Nutzer erreichbar). Siehe [.agents/invocation.md](./.agents/invocation.md).

[`ask-matt-de`](./skills/engineering/ask-matt-de/SKILL.md) ist der Router, der jeden nutzererreichbaren Skill und ihre Beziehungen kartiert. Derselbe Auslöser, der eine Doku-Seite neu synchronisiert, gilt auch hier: Wann immer du einen nutzererreichbaren Skill hinzufügst, umbenennst, entfernst oder änderst, wie er in die Abläufe passt, lies die `SKILL.md` von `ask-matt-de` erneut und aktualisiere sie, damit die Karte stimmt — ein neuer Skill, den sie nie erwähnt, oder ein veralteter, auf den sie noch leitet, ist ein Router, der lügt.

Um jeden Skill in die lokalen Skill-Verzeichnisse der Harnesses zu verlinken (`~/.claude/skills`, `~/.agents/skills`), führe `scripts/link-skills.sh` aus. Jeder Eintrag ist ein Symlink in dieses Repo, ein `git pull` hält die installierten Skills also aktuell; führ das Skript nach dem Hinzufügen, Entfernen oder Umbenennen eines Skills erneut aus.
