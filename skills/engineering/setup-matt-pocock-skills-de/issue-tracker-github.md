# Issue-Tracker: GitHub

Issues und PRDs für dieses Repo liegen als GitHub-Issues. Nutze für alle Operationen die `gh`-CLI.

## Konventionen

- **Issue anlegen**: `gh issue create --title "..." --body "..."`. Nutze ein Heredoc für mehrzeilige Texte.
- **Issue lesen**: `gh issue view <nummer> --comments`, Kommentare per `jq` filtern und zusätzlich die Labels holen.
- **Issues auflisten**: `gh issue list --state open --json number,title,body,labels,comments --jq '[.[] | {number, title, body, labels: [.labels[].name], comments: [.comments[].body]}]'` mit passenden `--label`- und `--state`-Filtern.
- **Issue kommentieren**: `gh issue comment <nummer> --body "..."`
- **Labels vergeben / entfernen**: `gh issue edit <nummer> --add-label "..."` / `--remove-label "..."`
- **Schließen**: `gh issue close <nummer> --comment "..."`

Leite das Repo aus `git remote -v` ab — `gh` macht das automatisch, wenn es in einem Klon läuft.

## Pull Requests als Triage-Oberfläche

**PRs als Eingangskanal: nein.** _(Auf `ja` setzen, wenn dieses Repo externe PRs als Feature-Wünsche behandelt; `/triage-de` liest dieses Flag.)_

Steht es auf `ja`, laufen PRs durch dieselben Labels und Zustände wie Issues, über die `gh pr`-Entsprechungen:

- **PR lesen**: `gh pr view <nummer> --comments` und `gh pr diff <nummer>` für den Diff.
- **Externe PRs für die Triage auflisten**: `gh pr list --state open --json number,title,body,labels,author,authorAssociation,comments`, dann nur die mit `authorAssociation` `CONTRIBUTOR`, `FIRST_TIME_CONTRIBUTOR` oder `NONE` behalten (`OWNER`/`MEMBER`/`COLLABORATOR` verwerfen).
- **Kommentieren / labeln / schließen**: `gh pr comment`, `gh pr edit --add-label`/`--remove-label`, `gh pr close`.

GitHub teilt sich einen Nummernraum zwischen Issues und PRs, ein nacktes `#42` kann also beides sein — löse es mit `gh pr view 42` auf und fall auf `gh issue view 42` zurück.

## Wenn ein Skill sagt „im Issue-Tracker veröffentlichen"

Lege ein GitHub-Issue an.

## Wenn ein Skill sagt „das zugehörige Ticket holen"

Führe `gh issue view <nummer> --comments` aus.

## Wayfinding-Operationen

Genutzt von `/wayfinder-de`. Die **Map** ist ein einzelnes Issue mit **Kind**-Issues als Tickets.

- **Map**: ein einzelnes Issue mit dem Label `wayfinder:map`, das den Text mit Notizen / Bisherigen Entscheidungen / Nebel trägt. `gh issue create --label wayfinder:map`.
- **Kind-Ticket**: ein Issue, das als GitHub-Sub-Issue mit der Map verknüpft ist (`gh api` auf den Sub-Issues-Endpunkt). Wo Sub-Issues nicht aktiviert sind, füge das Kind einer Aufgabenliste im Text der Map hinzu und schreib `Part of #<map>` an den Anfang des Kind-Textes. Labels: `wayfinder:<typ>` (`research`/`prototype`/`grilling`/`task`). Sobald es beansprucht ist, wird das Ticket dem federführenden Entwickler zugewiesen.
- **Blockierung**: GitHubs **native Issue-Abhängigkeiten** — die kanonische, in der Oberfläche sichtbare Darstellung. Füge eine Kante hinzu mit `gh api --method POST repos/<owner>/<repo>/issues/<kind>/dependencies/blocked_by -F issue_id=<blocker-db-id>`, wobei `<blocker-db-id>` die numerische **Datenbank-ID** des Blockers ist (`gh api repos/<owner>/<repo>/issues/<n> --jq .id`, _nicht_ die `#nummer` und nicht die `node_id`). GitHub meldet `issue_dependencies_summary.blocked_by` (nur offene Blocker — das lebende Tor). Wo Abhängigkeiten nicht verfügbar sind, fall auf eine Zeile `Blocked by: #<n>, #<n>` am Anfang des Kind-Textes zurück. Ein Ticket ist entblockt, wenn jeder Blocker geschlossen ist.
- **Front-Abfrage**: Liste die offenen Kinder der Map auf (`gh issue list --state open`, beschränkt auf die Sub-Issues / die Aufgabenliste der Map), verwirf alle mit einem offenen Blocker (`issue_dependencies_summary.blocked_by > 0`, oder ein offenes Issue in der Zeile `Blocked by`) oder mit Zuweisung; das erste in Map-Reihenfolge gewinnt.
- **Beanspruchen**: `gh issue edit <n> --add-assignee @me` — der erste Schreibvorgang der Sitzung.
- **Auflösen**: `gh issue comment <n> --body "<antwort>"`, dann `gh issue close <n>`, dann einen Kontextverweis (Gist + Link) an die Bisherigen Entscheidungen der Map anhängen.
