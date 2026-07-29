---
name: domain-modeling-de
description: Baut und schärft das Domänenmodell eines Projekts. Nutze diesen Skill, wenn Domänenbegriffe oder eine Ubiquitous Language festgezurrt werden sollen, wenn eine Architekturentscheidung festzuhalten ist, oder wenn ein anderer Skill das Domänenmodell pflegen muss.
---

# Domain Modeling

Baue und schärfe das Domänenmodell des Projekts aktiv, während du entwirfst. Das ist die *aktive* Disziplin — Begriffe hinterfragen, Randfall-Szenarien erfinden und Glossar wie Entscheidungen in dem Moment aufschreiben, in dem sie sich herauskristallisieren. (Bloß `CONTEXT.md` für Vokabular zu *lesen*, ist nicht dieser Skill — das ist eine Einzeiler-Gewohnheit, die jeder Skill haben kann. Dieser Skill greift, wenn du das Modell veränderst, nicht wenn du es nur konsumierst.)

## Dateistruktur

Die meisten Repos haben einen einzelnen Kontext:

```
/
├── CONTEXT.md
├── docs/
│   └── adr/
│       ├── 0001-event-sourced-orders.md
│       └── 0002-postgres-for-write-model.md
└── src/
```

Existiert im Wurzelverzeichnis eine `CONTEXT-MAP.md`, hat das Repo mehrere Kontexte. Die Map zeigt, wo jeder von ihnen liegt:

```
/
├── CONTEXT-MAP.md
├── docs/
│   └── adr/                          ← systemweite Entscheidungen
├── src/
│   ├── ordering/
│   │   ├── CONTEXT.md
│   │   └── docs/adr/                 ← kontextspezifische Entscheidungen
│   └── billing/
│       ├── CONTEXT.md
│       └── docs/adr/
```

Lege Dateien erst an, wenn du etwas hineinzuschreiben hast. Existiert keine `CONTEXT.md`, erzeuge sie, sobald der erste Begriff geklärt ist. Existiert kein `docs/adr/`, erzeuge es, sobald das erste ADR gebraucht wird.

## Während der Sitzung

### Gegen das Glossar prüfen

Benutzt der Nutzer einen Begriff, der mit der bestehenden Sprache in `CONTEXT.md` kollidiert, sprich es sofort an. „Dein Glossar definiert ‚Stornierung' als X, du scheinst aber Y zu meinen — was gilt?"

### Unscharfe Sprache schärfen

Benutzt der Nutzer vage oder überladene Begriffe, schlage einen präzisen kanonischen Begriff vor. „Du sagst ‚Konto' — meinst du den Kunden oder den Nutzer? Das sind verschiedene Dinge."

### Konkrete Szenarien durchspielen

Wenn Domänenbeziehungen besprochen werden, teste sie mit konkreten Szenarien unter Druck. Erfinde Szenarien, die Randfälle abklopfen und den Nutzer zwingen, die Grenzen zwischen Konzepten präzise zu ziehen.

### Mit dem Code abgleichen

Sagt der Nutzer, wie etwas funktioniert, prüfe, ob der Code das bestätigt. Findest du einen Widerspruch, bring ihn zur Sprache: „Dein Code storniert ganze Bestellungen, du hast aber gerade gesagt, Teilstornierung sei möglich — was stimmt?"

### CONTEXT.md sofort aktualisieren

Ist ein Begriff geklärt, aktualisiere `CONTEXT.md` auf der Stelle. Sammle das nicht an — halte es fest, während es passiert. Nutze das Format aus [CONTEXT-FORMAT.md](./CONTEXT-FORMAT.md).

`CONTEXT.md` soll völlig frei von Implementierungsdetails sein. Behandle `CONTEXT.md` nicht als Spec, als Notizzettel oder als Ablage für Implementierungsentscheidungen. Sie ist ein Glossar und sonst nichts.

### ADRs sparsam anbieten

Biete nur dann an, ein ADR anzulegen, wenn alle drei Punkte zutreffen:

1. **Schwer umkehrbar** — es kostet spürbar, die Entscheidung später zu ändern
2. **Ohne Kontext überraschend** — ein künftiger Leser wird sich fragen: „Warum haben die das so gemacht?"
3. **Ergebnis einer echten Abwägung** — es gab tatsächlich Alternativen, und ihr habt eine aus bestimmten Gründen gewählt

Fehlt einer der drei Punkte, lass das ADR weg. Nutze das Format aus [ADR-FORMAT.md](./ADR-FORMAT.md).
