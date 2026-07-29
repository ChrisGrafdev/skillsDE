# ADR-Format

ADRs liegen in `docs/adr/` und werden fortlaufend nummeriert: `0001-slug.md`, `0002-slug.md` usw.

Lege das Verzeichnis `docs/adr/` erst an, wenn das erste ADR gebraucht wird.

## Vorlage

```md
# {Kurztitel der Entscheidung}

{1–3 Sätze: Was ist der Kontext, was haben wir entschieden, und warum.}
```

Mehr nicht. Ein ADR darf ein einzelner Absatz sein. Der Wert liegt darin, festzuhalten, *dass* eine Entscheidung getroffen wurde und *warum* — nicht darin, Abschnitte auszufüllen.

## Optionale Abschnitte

Nimm sie nur auf, wenn sie echten Wert bringen. Die meisten ADRs brauchen sie nicht.

- **Status** im Frontmatter (`proposed | accepted | deprecated | superseded by ADR-NNNN`) — nützlich, wenn Entscheidungen wieder aufgegriffen werden
- **Erwogene Optionen** — nur, wenn die verworfenen Alternativen erinnerungswürdig sind
- **Konsequenzen** — nur, wenn nicht offensichtliche Folgewirkungen benannt werden müssen

## Nummerierung

Durchsuche `docs/adr/` nach der höchsten vorhandenen Nummer und zähle eins hoch.

## Wann ein ADR angeboten wird

Alle drei Punkte müssen zutreffen:

1. **Schwer umkehrbar** — es kostet spürbar, die Entscheidung später zu ändern
2. **Ohne Kontext überraschend** — ein künftiger Leser sieht den Code und fragt sich: „Warum um alles in der Welt haben die das so gemacht?"
3. **Ergebnis einer echten Abwägung** — es gab tatsächlich Alternativen, und ihr habt eine aus bestimmten Gründen gewählt

Ist eine Entscheidung leicht umkehrbar, lass sie weg — ihr werdet sie einfach umkehren. Ist sie nicht überraschend, wird sich niemand wundern. Gab es keine echte Alternative, gibt es nichts festzuhalten außer „wir haben das Naheliegende getan".

### Was sich qualifiziert

- **Architektonische Form.** „Wir nutzen ein Monorepo." „Das Schreibmodell ist Event-sourced, das Lesemodell wird nach Postgres projiziert."
- **Integrationsmuster zwischen Kontexten.** „Ordering und Billing kommunizieren über Domain-Events, nicht über synchrones HTTP."
- **Technologieentscheidungen mit Lock-in.** Datenbank, Message-Bus, Auth-Provider, Deployment-Ziel. Nicht jede Bibliothek — nur die, deren Austausch ein Quartal kosten würde.
- **Grenz- und Umfangsentscheidungen.** „Kundendaten gehören dem Customer-Kontext; andere Kontexte referenzieren sie nur per ID." Die ausdrücklichen Neins sind so wertvoll wie die Jas.
- **Bewusste Abweichungen vom naheliegenden Weg.** „Wir nutzen manuelles SQL statt eines ORM, weil X." Alles, wo ein vernünftiger Leser das Gegenteil annehmen würde. Solche Einträge halten den nächsten Entwickler davon ab, etwas zu „reparieren", das Absicht war.
- **Bedingungen, die im Code nicht sichtbar sind.** „Wir dürfen AWS aus Compliance-Gründen nicht nutzen." „Antwortzeiten müssen wegen des Partner-API-Vertrags unter 200 ms liegen."
- **Verworfene Alternativen, wenn die Ablehnung nicht offensichtlich ist.** Habt ihr GraphQL erwogen und aus feinen Gründen REST gewählt, halte es fest — sonst schlägt in sechs Monaten jemand wieder GraphQL vor.
