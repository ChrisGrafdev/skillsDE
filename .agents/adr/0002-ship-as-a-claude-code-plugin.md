# Das Skill-Set als natives Claude-Code-Plugin ausliefern; ein natives Codex-Plugin vertagen

Diese Skills waren immer über [skills.sh](https://skills.sh) installierbar (`npx skills add ChrisGrafdev/skillsDE`), was bearbeitbare Skill-Dateien in das Projekt eines Nutzers kopiert — über Claude Code, Codex und andere Harnesses nach dem Agent-Skills-Standard hinweg. Ein wiederkehrender Wunsch ist eine **Plug-and-play**-Verteilung: das Set als schreibgeschütztes, stets aktuelles Bündel abonnieren, das man nicht bearbeitet, statt als eigenen Fork. Genau das leisten native Plugin-Systeme.

Wir liefern ein natives **Claude-Code-Plugin** aus und **vertagen** vorerst ein natives **Codex-Plugin**. Diese Trennung erzwingt die Art, wie das Plugin-Manifest jedes Ökosystems Skills auswählt — gemessen am Bucket-Layout dieses Repos.

## Die Einschränkung: Buckets vs. Auswahl über einen einzigen Pfad

Skills leben in Bucket-Ordnern unter `skills/` — `engineering/` und `productivity/` werden **ausgeliefert**; `misc/`, `personal/`, `in-progress/` und `deprecated/` **nicht**. Ein Plugin darf nur den ausgelieferten Satz zeigen, und der erstreckt sich über zwei dieser Bucket-Ordner.

- **Claude Code** — `.claude-plugin/plugin.json` nimmt `skills` als **Array expliziter Skill-Verzeichnispfade** entgegen. Wir listen die ausgelieferten Skills einzeln auf, schließen alles andere ohne jede Mehrdeutigkeit aus und ergänzen `.claude-plugin/marketplace.json`, sodass das Repo sein eigener Marketplace mit einem Plugin ist. Durchgängig geprüft: `claude plugin validate . --strict` läuft durch, und `marketplace add` → `install` löst alle ausgelieferten Skills auf.

- **Codex** — `.codex-plugin/plugin.json` nimmt `skills` nur als **einzelnen Pfad-String** entgegen (Arrays werden mit `missing or invalid plugin.json` abgelehnt), und Codex entdeckt `SKILL.md`-Dateien rekursiv darunter. Es gibt keine Möglichkeit, zwei Bucket-Ordner zu nennen oder aus einem Pfad heraus eine Teilmenge zu kuratieren. Zwei Notausgänge wurden getestet und verworfen:
  - Auf `./skills/` zu zeigen würde auch `deprecated/`, `in-progress/`, `personal/` und `misc/` ausliefern — ausgemusterte, in Arbeit befindliche und persönliche Skills, die wir bewusst nicht ausliefern.
  - Ein kuratiertes flaches Verzeichnis aus **Symlinks** in die Buckets überlebt die Installation nicht: Codex kopiert den Plugin-Baum in seinen Cache und **verwirft Symlinks**, sodass die Skills leer ankommen.

Die einzigen robusten Wege, Codex einen einzelnen Pfad mit ausschließlich ausgelieferten Skills zu geben, sind (a) eine **Umstrukturierung**, sodass `skills/` nur ausgelieferte Skills enthält (die übrigen Buckets werden herausgezogen — ein großer Wirkungsradius über `CLAUDE.md`, `scripts/link-skills.sh`, die Bucket-READMEs und den lokalen Entwicklungsablauf, der auf `in-progress/` und `personal/` beruht), oder (b) **duplizierte Kopien** der ausgelieferten Skills in einem flachen Verzeichnis einzuchecken (eine Synchronisationslast und eine zweite Quelle der Wahrheit). Beides sind strukturelle Entscheidungen und nichts, was man in die Auslieferung des Claude-Plugins mit hineinpackt. Das ist sehr wahrscheinlich der ursprüngliche, halb erinnerte Grund, warum früher kein Plugin ausgeliefert wurde: Die Manifestformate konnten eine kuratierte Teilmenge eines Bucket-Repos nicht sauber ausdrücken.

## Entscheidung

- Das **Claude-Code-Plugin** jetzt ausliefern (`.claude-plugin/plugin.json` + `.claude-plugin/marketplace.json`), kuratiert auf den ausgelieferten Satz, als Haupt-Lieferergebnis von v1.2.
- **skills.sh** als universellen Installer behalten — er bedient Codex und andere Harnesses bereits heute, kein Codex-Nutzer bleibt also ohne Installationsweg.
- Das native Codex-Plugin **vertagen**, bis wir zwischen einer Umstrukturierung von `skills/` auf ausschließlich ausgelieferte Skills und einer eingecheckten generierten flachen Kopie entschieden haben. Wieder aufgreifen, sobald Codex entweder ein `skills`-Array bzw. eine Include-Liste unterstützt oder Symlinks bei der Installation erhält.

## Invarianten, die daraus entstehen

- Jeder ausgelieferte Skill hat einen Eintrag im `skills`-Array von `.claude-plugin/plugin.json` (das galt bereits als Regel in `CLAUDE.md`; nun steuert es zusätzlich den Inhalt des Plugins).
- Die `version` in `.claude-plugin/plugin.json` folgt der Version aus `package.json` — beide beim Release gemeinsam hochzählen. Claude entscheidet anhand der Plugin-`version`, wann installierte Nutzer ein Update sehen.

## Nachtrag: Abweichung in der deutschen Fassung

Die Analyse oben beschreibt den Stand des englischen Originals, in dem `skills/` sechs Buckets trug. Die deutsche Fassung hat `in-progress/` und `deprecated/` entfernt: Ihre Skills waren unübersetzt, trugen also keinen `-de`-Suffix und hätten im flachen Skill-Verzeichnis der Harnesses mit den gleichnamigen des Originals kollidiert — was die parallele Installation beider Sets unmöglich gemacht hätte.

Für die Codex-Entscheidung ändert das nichts: `misc/` und `personal/` bleiben nicht ausgelieferte Buckets unter `skills/`, ein einzelner Pfad im Codex-Manifest würde sie also weiterhin mit ausliefern. Die Vertagung steht.

Kleiner geworden ist nur der Wirkungsradius von Weg (a), einer Umstrukturierung auf ausschließlich ausgelieferte Skills: Statt vier nicht ausgelieferter Buckets wären jetzt zwei zu verschieben, und der lokale Entwicklungsablauf hängt nicht mehr an `in-progress/`.
