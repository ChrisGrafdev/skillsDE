# Issue-Tracker: lokales Markdown

Issues und Specs (eine Spec ist dir vielleicht als PRD geläufig) für dieses Repo liegen als Markdown-Dateien in `.scratch/`.

## Konventionen

- Ein Feature pro Verzeichnis: `.scratch/<feature-slug>/`
- Die Spec ist `.scratch/<feature-slug>/spec.md`
- Umsetzungs-Issues liegen als eine Datei pro Ticket unter `.scratch/<feature-slug>/issues/<NN>-<slug>.md`, nummeriert ab `01` — niemals eine einzelne Sammeldatei
- Der Triage-Zustand steht als Zeile `Status:` weit oben in jeder Issue-Datei (die Rollen-Strings siehe `triage-labels.md`)
- Kommentare und Gesprächsverlauf werden unten in der Datei unter einer Überschrift `## Kommentare` angehängt

## Wenn ein Skill sagt „im Issue-Tracker veröffentlichen"

Lege eine neue Datei unter `.scratch/<feature-slug>/` an (und das Verzeichnis, falls nötig).

## Wenn ein Skill sagt „das zugehörige Ticket holen"

Lies die Datei unter dem genannten Pfad. Der Nutzer übergibt normalerweise den Pfad oder die Issue-Nummer direkt.

## Wayfinding-Operationen

Genutzt von `/wayfinder-de`. Die **Map** ist eine Datei mit einer **Kind**-Datei pro Ticket.

- **Map**: `.scratch/<vorhaben>/map.md` — der Text mit Notizen / Bisherigen Entscheidungen / Nebel.
- **Kind-Ticket**: `.scratch/<vorhaben>/issues/NN-<slug>.md`, nummeriert ab `01`, mit der Frage im Text. Eine Zeile `Type:` hält den Tickettyp fest (`research`/`prototype`/`grilling`/`task`); eine Zeile `Status:` hält `claimed`/`resolved` fest.
- **Blockierung**: eine Zeile `Blocked by: NN, NN` weit oben. Ein Ticket ist entblockt, wenn jede dort gelistete Datei `resolved` ist.
- **Front**: Durchsuche `.scratch/<vorhaben>/issues/` nach Dateien, die offen, unblockiert und nicht beansprucht sind; die niedrigste Nummer gewinnt.
- **Beanspruchen**: `Status: claimed` setzen und speichern, bevor irgendeine Arbeit beginnt.
- **Auflösen**: die Antwort unter einer Überschrift `## Antwort` anhängen, `Status: resolved` setzen und dann einen Kontextverweis (Gist + Link) an die Bisherigen Entscheidungen der Map in `map.md` anhängen.
