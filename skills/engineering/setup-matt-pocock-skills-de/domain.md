# Domänen-Doku

Wie die Engineering-Skills die Domänen-Dokumentation dieses Repos nutzen sollen, wenn sie die Codebase erkunden.

## Vor dem Erkunden lesen

- **`CONTEXT.md`** im Wurzelverzeichnis, oder
- **`CONTEXT-MAP.md`** im Wurzelverzeichnis, falls vorhanden — sie zeigt auf eine `CONTEXT.md` pro Kontext. Lies jede, die zum Thema passt.
- **`docs/adr/`** — lies die ADRs, die den Bereich berühren, in dem du gleich arbeitest. In Mehrkontext-Repos prüfe zusätzlich `src/<kontext>/docs/adr/` auf kontextbezogene Entscheidungen.

Existiert eine dieser Dateien nicht, **mach stillschweigend weiter**. Weise nicht auf ihr Fehlen hin; schlag nicht vor, sie vorab anzulegen. Der Skill `/domain-modeling-de` (erreichbar über `/grill-with-docs-de` und `/improve-codebase-architecture-de`) legt sie erst an, wenn tatsächlich Begriffe oder Entscheidungen geklärt werden.

## Dateistruktur

Repo mit Einzelkontext (die meisten Repos):

```
/
├── CONTEXT.md
├── docs/adr/
│   ├── 0001-event-sourced-orders.md
│   └── 0002-postgres-for-write-model.md
└── src/
```

Repo mit mehreren Kontexten (erkennbar an `CONTEXT-MAP.md` im Wurzelverzeichnis):

```
/
├── CONTEXT-MAP.md
├── docs/adr/                          ← systemweite Entscheidungen
└── src/
    ├── ordering/
    │   ├── CONTEXT.md
    │   └── docs/adr/                  ← kontextspezifische Entscheidungen
    └── billing/
        ├── CONTEXT.md
        └── docs/adr/
```

## Das Vokabular des Glossars nutzen

Benennt deine Ausgabe ein Domänenkonzept (in einem Issue-Titel, einem Refactoring-Vorschlag, einer Hypothese, einem Testnamen), nimm den Begriff so, wie `CONTEXT.md` ihn definiert. Drifte nicht zu Synonymen ab, die das Glossar ausdrücklich vermeidet.

Steht das Konzept, das du brauchst, noch nicht im Glossar, ist das ein Signal — entweder erfindest du Sprache, die das Projekt nicht nutzt (überdenke das), oder es gibt eine echte Lücke (notiere sie für `/domain-modeling-de`).

## ADR-Konflikte melden

Widerspricht deine Ausgabe einem bestehenden ADR, sprich es ausdrücklich an, statt es stillschweigend zu übergehen:

> _Widerspricht ADR-0007 (event-sourced orders) — aber es lohnt sich, das wieder zu öffnen, weil …_
