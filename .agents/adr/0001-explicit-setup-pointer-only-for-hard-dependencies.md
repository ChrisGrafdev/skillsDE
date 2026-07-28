# Ausdrücklicher Verweis auf `/setup-matt-pocock-skills-de` nur bei harten Abhängigkeiten

Engineering-Skills hängen von einer Konfiguration je Repo ab (Issue-Tracker, Vokabular der Triage-Labels, Layout der Domänen-Doku), die `/setup-matt-pocock-skills-de` sät. Manche Skills können ohne diese Konfiguration nicht sinnvoll funktionieren — sie müssen in einen bestimmten Issue-Tracker veröffentlichen oder einen bestimmten Label-String vergeben. Andere nutzen sie nur, um ihre Ausgabe zu schärfen (Vokabular, ADR-Bewusstsein), und werden ohne sie lediglich unschärfer.

Wir teilen das in Skills mit **harter** und mit **weicher Abhängigkeit**:

- **Harte Abhängigkeit** (`to-tickets-de`, `to-spec-de`, `triage-de`) — enthalten einen ausdrücklichen Einzeiler: _„… sollte dir bereitgestellt worden sein — führe sonst `/setup-matt-pocock-skills-de` aus."_ Ohne die Zuordnung ist die Ausgabe falsch, nicht bloß unscharf.
- **Weiche Abhängigkeit** (`diagnose`, `tdd-de`, `improve-codebase-architecture-de`) — verweisen nur in vager Prosa auf „das Domänen-Glossar des Projekts" und „die ADRs in dem Bereich, den du anfasst". Fehlt die Doku, funktioniert der Skill trotzdem; die Ausgabe ist nur weniger scharf.

Die Trennung hält Skills mit weicher Abhängigkeit token-leicht und verhindert, dass der Setup-Verweis in Stellen kopiert wird, an denen er nichts trägt.
