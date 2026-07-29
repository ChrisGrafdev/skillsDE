# Issue-Tracker: GitLab

Issues und PRDs für dieses Repo liegen als GitLab-Issues. Nutze für alle Operationen die [`glab`](https://gitlab.com/gitlab-org/cli)-CLI.

## Konventionen

- **Issue anlegen**: `glab issue create --title "..." --description "..."`. Nutze ein Heredoc für mehrzeilige Beschreibungen. Mit `--description -` öffnet sich ein Editor.
- **Issue lesen**: `glab issue view <nummer> --comments`. Mit `-F json` für maschinenlesbare Ausgabe.
- **Issues auflisten**: `glab issue list -F json` mit passenden `--label`-Filtern.
- **Issue kommentieren**: `glab issue note <nummer> --message "..."`. GitLab nennt Kommentare „Notes".
- **Labels vergeben / entfernen**: `glab issue update <nummer> --label "..."` / `--unlabel "..."`. Mehrere Labels lassen sich per Komma trennen oder durch Wiederholung des Flags angeben.
- **Schließen**: `glab issue close <nummer>`. `glab issue close` nimmt keinen Schließen-Kommentar entgegen, poste die Erklärung also zuerst mit `glab issue note <nummer> --message "..."` und schließe dann.
- **Merge Requests**: GitLab nennt PRs „Merge Requests". Nutze `glab mr create`, `glab mr view`, `glab mr note` usw. — dieselbe Form wie `gh pr ...`, mit `mr` statt `pr` und `note`/`--message` statt `comment`/`--body`.

Leite das Repo aus `git remote -v` ab — `glab` macht das automatisch, wenn es in einem Klon läuft.

## Merge Requests als Triage-Oberfläche

**MRs als Eingangskanal: nein.** _(Auf `ja` setzen, wenn dieses Repo externe Merge Requests als Feature-Wünsche behandelt; `/triage-de` liest dieses Flag.)_

Steht es auf `ja`, laufen MRs durch dieselben Labels und Zustände wie Issues, über die `glab mr`-Entsprechungen:

- **MR lesen**: `glab mr view <nummer> --comments` und `glab mr diff <nummer>` für den Diff.
- **Externe MRs für die Triage auflisten**: `glab mr list -F json`, dann nur die MRs behalten, deren Autor kein Projektmitglied/-eigentümer ist (der MR eines Beitragenden, nicht die laufende Arbeit eines Maintainers).
- **Kommentieren / labeln / schließen**: `glab mr note`, `glab mr update --label`/`--unlabel`, `glab mr close`.

Anders als GitHub nummeriert GitLab Issues und MRs getrennt, `#42` ist also eindeutig, sobald klar ist, welche Oberfläche der Maintainer meint.

## Wenn ein Skill sagt „im Issue-Tracker veröffentlichen"

Lege ein GitLab-Issue an.

## Wenn ein Skill sagt „das zugehörige Ticket holen"

Führe `glab issue view <nummer> --comments` aus.

## Wayfinding-Operationen

Genutzt von `/wayfinder-de`. Die **Map** ist ein einzelnes Issue mit **Kind**-Issues als Tickets.

- **Map**: ein einzelnes Issue mit dem Label `wayfinder:map`, das den Text mit Notizen / Bisherigen Entscheidungen / Nebel trägt. `glab issue create --label wayfinder:map`. (In GitLab-Stufen mit nativen Epics kann auch ein Epic die Map halten; ein gelabeltes Issue funktioniert überall.)
- **Kind-Ticket**: ein Issue, das `Part of #<map>` am Anfang seiner Beschreibung trägt, dazu die Labels `wayfinder:<typ>` (`research`/`prototype`/`grilling`/`task`). Sobald es beansprucht ist, wird das Ticket dem federführenden Entwickler zugewiesen.
- **Blockierung**: GitLabs **native Blocking-Verknüpfung** — die kanonische, in der Oberfläche sichtbare Darstellung. Füge sie über die Schnellaktion `/blocked_by #<n>` hinzu, gepostet als Note (`glab issue note <kind> --message "/blocked_by #<blocker>"`). Native Blocking-Verknüpfungen sind ein Premium-/Ultimate-Feature; in der kostenlosen Stufe (oder wo nicht verfügbar) fall auf eine Zeile `Blocked by: #<n>, #<n>` am Anfang der Beschreibung zurück. Ein Ticket ist entblockt, wenn jeder Blocker geschlossen ist.
- **Front-Abfrage**: `glab issue list -F json`, beschränkt auf die Kinder der Map, verwirf alle mit einem offenen Blocker — eine native `blocked_by`-Verknüpfung auf ein offenes Issue (`glab api projects/:id/issues/:iid/links`) oder ein offenes Issue in der Zeile `Blocked by` — oder mit Zuweisung; das erste in Map-Reihenfolge gewinnt.
- **Beanspruchen**: `glab issue update <n> --assignee @me` — der erste Schreibvorgang der Sitzung.
- **Auflösen**: `glab issue note <n> --message "<antwort>"`, dann `glab issue close <n>`, dann einen Kontextverweis (Gist + Link) an die Bisherigen Entscheidungen der Map anhängen.
