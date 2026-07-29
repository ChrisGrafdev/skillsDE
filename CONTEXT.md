# Matt Pocock Skills (deutsche Fassung)

Eine Sammlung von Agent-Skills (Slash-Befehle und Verhaltensweisen), die von Claude Code geladen werden. Die Skills sind in Buckets einsortiert und werden über eine Konfiguration je Repo genutzt, die `/setup-matt-pocock-skills-de` erzeugt.

## Sprache

**Issue-Tracker**:
Das Werkzeug, das die Issues eines Repos beherbergt — GitHub Issues, Linear, eine lokale Markdown-Konvention unter `.scratch/` oder Ähnliches. Skills wie `to-tickets-de`, `to-spec-de`, `triage-de` und `qa` lesen daraus und schreiben hinein.
_Vermeiden_: Backlog-Manager, Backlog-Backend, Issue-Host

**Issue**:
Eine einzelne verfolgte Arbeitseinheit innerhalb eines **Issue-Trackers** — ein Bug, eine Aufgabe, eine Spec oder ein Slice, erzeugt von `to-tickets-de`.
_Vermeiden_: Ticket (nur verwenden, wenn externe Systeme zitiert werden, die sie Tickets nennen, oder für ein **Entscheidungs-Ticket** — siehe unten)

**Entscheidungs-Ticket**:
Eine `wayfinder-de`-Einheit — ein Kind-**Issue** einer `wayfinder:map`, das eine *Frage* hält, deren Auflösung eine Entscheidung ist und kein auszuführender Slice eines Baus. Der Zusatz **Entscheidung** hält es von einem Umsetzungs-Ticket getrennt; `wayfinder-de` führt den Begriff ein und spricht danach von „Ticket".

**Triage-Rolle**:
Ein kanonisches Zustandsmaschinen-Label, das einem **Issue** während der Triage vergeben wird (z. B. `needs-triage`, `ready-for-afk`). Jede Rolle wird über `docs/agents/triage-labels.md` auf einen echten Label-String im **Issue-Tracker** abgebildet.

## Beziehungen

- Ein **Issue-Tracker** hält viele **Issues**
- Ein **Issue** trägt zu einem Zeitpunkt genau eine **Triage-Rolle**
- Ein **Entscheidungs-Ticket** ist ein **Issue** (ein Kind einer `wayfinder:map`)

## Gemeldete Mehrdeutigkeiten

- „Backlog" wurde früher sowohl für das *Werkzeug*, das Issues beherbergt, als auch für die *Menge der Arbeit* darin verwendet — aufgelöst: Das Werkzeug ist der **Issue-Tracker**; „Backlog" wird nicht mehr als Domänenbegriff genutzt.
- „Backlog-Backend" / „Backlog-Manager" — aufgelöst: zusammengeführt zum **Issue-Tracker**.
