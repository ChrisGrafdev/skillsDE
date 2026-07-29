# Format des HTML-Berichts

Das Architektur-Review wird als einzelne, in sich geschlossene HTML-Datei im temporären Verzeichnis des Betriebssystems gerendert. Tailwind und Mermaid kommen beide von CDNs. Mermaid erledigt graphförmige Diagramme verlässlich; handgebaute Divs und Inline-SVG erledigen die redaktionelleren Bilder (Massendiagramme, Querschnitte). Mische beides — stütz dich nicht für alles auf Mermaid, sonst sieht es schnell generisch aus.

## Gerüst

```html
<!doctype html>
<html lang="de">
  <head>
    <meta charset="utf-8" />
    <title>Architektur-Review — {{Repo-Name}}</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script type="module">
      import mermaid from "https://cdn.jsdelivr.net/npm/mermaid@11/dist/mermaid.esm.min.mjs";
      mermaid.initialize({ startOnLoad: true, theme: "neutral", securityLevel: "loose" });
    </script>
    <style>
      /* kleine eigene Schicht für das, was Tailwind nicht sauber abdeckt:
         gestrichelte Naht-Linien, handgezeichnet wirkende Pfeilspitzen usw. */
      .seam { stroke-dasharray: 4 4; }
      .leak { stroke: #dc2626; }
      .deep { background: linear-gradient(135deg, #0f172a, #1e293b); }
    </style>
  </head>
  <body class="bg-stone-50 text-slate-900 font-sans">
    <main class="max-w-5xl mx-auto px-6 py-12 space-y-12">
      <header>...</header>
      <section id="candidates" class="space-y-10">...</section>
      <section id="top-recommendation">...</section>
    </main>
  </body>
</html>
```

## Kopfbereich

Repo-Name, Datum und eine kompakte Legende: durchgezogener Kasten = Modul, gestrichelte Linie = Naht, roter Pfeil = Leck, dicker dunkler Kasten = tiefes Modul. Kein einleitender Absatz — direkt zu den Kandidaten.

## Kandidatenkarte

Die Diagramme tragen das Gewicht. Prosa ist sparsam, schlicht und nutzt die Glossarbegriffe (aus dem Skill `/codebase-design-de`) ohne Umschweife.

Jeder Kandidat ist ein `<article>`:

- **Titel** — kurz, benennt die Vertiefung (z. B. „Bestellannahme-Pipeline zusammenlegen").
- **Badge-Zeile** — Stärke der Empfehlung (`Stark` = Smaragd, `Erkundenswert` = Bernstein, `Spekulativ` = Schiefer), dazu ein Tag für die Abhängigkeitskategorie (`in-process`, `lokal ersetzbar`, `ports & adapters`, `mock`).
- **Dateien** — Liste in Festbreitenschrift, `font-mono text-sm`.
- **Vorher-/Nachher-Diagramm** — das Herzstück. Zwei Spalten nebeneinander. Muster siehe unten.
- **Problem** — ein Satz. Was wehtut.
- **Lösung** — ein Satz. Was sich ändert.
- **Gewinne** — Stichpunkte, je höchstens 6 Wörter, z. B. „Tests treffen eine Schnittstelle", „Preislogik leckt nicht mehr", „4 flache Wrapper löschen".
- **ADR-Hinweis** (falls zutreffend) — eine Zeile in einem bernsteinfarbenen Kasten.

Keine Erklärabsätze. Braucht das Diagramm einen Absatz, um verstanden zu werden, zeichne das Diagramm neu.

## Diagrammmuster

Nimm das Muster, das zum Kandidaten passt. Mische sie. Lass nicht jedes Diagramm gleich aussehen — Abwechslung ist Teil des Punkts.

### Mermaid-Graph (das Arbeitspferd für Abhängigkeiten / Aufruffluss)

Nimm ein Mermaid-`flowchart` oder `graph`, wenn die Aussage lautet „X ruft Y ruft Z, und sieh dir dieses Durcheinander an". Pack es in eine Tailwind-gestaltete Karte, damit es nicht hineingeworfen wirkt. Gestalte mit `classDef`, um Leck-Kanten rot und das tiefe Modul dunkel einzufärben. Sequenzdiagramme funktionieren gut für „vorher: 6 Rundreisen; nachher: 1".

```html
<div class="rounded-lg border border-slate-200 bg-white p-4">
  <pre class="mermaid">
    flowchart LR
      A[OrderHandler] --> B[OrderValidator]
      B --> C[OrderRepo]
      C -.leak.-> D[PricingClient]
      classDef leak stroke:#dc2626,stroke-width:2px;
      class C,D leak
  </pre>
</div>
```

### Handgebaute Kästen und Pfeile (wenn Mermaids Layout sich sperrt)

Module als `<div>`s mit Rahmen und Beschriftung. Pfeile als Inline-SVG-`<line>`- oder `<path>`-Elemente, absolut über einem relativen Container positioniert. Greif dazu, wenn das „Nachher"-Diagramm wie ein einzelnes, dick umrandetes tiefes Modul mit ausgegrauten Interna wirken soll — Mermaid rendert das nicht mit dem richtigen Gewicht.

### Querschnitt (gut für schichtweise Flachheit)

Stapel waagerechte Bänder (`h-12 border-l-4`), um die Schichten zu zeigen, die ein Aufruf durchquert. Vorher: 6 dünne Schichten, die nichts tun. Nachher: 1 dickes Band, beschriftet mit der zusammengeführten Verantwortung.

### Massendiagramm (gut für „Schnittstelle so breit wie Implementierung")

Zwei Rechtecke pro Modul — eines für die Oberfläche der Schnittstelle, eines für die Implementierung. Vorher: Das Schnittstellen-Rechteck ist fast so hoch wie das Implementierungs-Rechteck (flach). Nachher: Das Schnittstellen-Rechteck ist niedrig, das Implementierungs-Rechteck hoch (tief).

### Aufrufgraph-Kollaps

Vorher: ein Baum von Funktionsaufrufen als verschachtelte Kästen. Nachher: derselbe Baum, kollabiert in einen Kasten, mit den nun internen Aufrufen blass darin dargestellt.

## Gestaltungshinweise

- Eher redaktionell als Corporate-Dashboard. Großzügiger Weißraum. Serifen für Überschriften optional (`font-serif` passt gut zu Stone/Slate).
- Farbe sparsam: ein Akzent (Smaragd oder Indigo), dazu Rot für Lecks und Bernstein für Warnungen.
- Halte Diagramme bei rund 320 px Höhe, damit Vorher/Nachher bequem nebeneinander passt, ohne zu scrollen.
- Nutze `text-xs uppercase tracking-wider` für Modulbeschriftungen in Diagrammen — sie sollen schematisch wirken, nicht wie UI.
- Die einzigen Skripte sind das Tailwind-CDN und der Mermaid-ESM-Import. Der Bericht ist ansonsten statisch — kein App-Code, keine Interaktivität über Mermaids eigenes Rendering hinaus.

## Abschnitt Top-Empfehlung

Eine größere Karte. Name des Kandidaten, ein Satz zum Warum, Ankerlink auf seine Karte. Mehr nicht.

## Ton

Klares Deutsch, knapp — aber die architektonischen Substantive und Verben kommen direkt aus dem Skill `/codebase-design-de`. Knappheit ist keine Entschuldigung zum Abdriften.

**Nutze exakt:** Modul, Schnittstelle, Implementierung, Tiefe, tief, flach, Naht, Adapter, Hebelwirkung, Lokalität.

**Ersetze niemals durch:** Komponente, Service, Unit (für Modul) · API, Signatur (für Schnittstelle) · Grenze (für Naht) · Schicht, Wrapper (für Modul, wenn Modul gemeint ist).

**Formulierungen, die zum Stil passen:**

- „Das Bestellannahme-Modul ist flach — die Schnittstelle entspricht fast der Implementierung."
- „Die Preisbildung leckt über die Naht."
- „Vertiefen: eine Schnittstelle, eine Stelle zum Testen."
- „Zwei Adapter rechtfertigen die Naht: HTTP in Produktion, In-Memory in Tests."

**Gewinn-Stichpunkte** benennen den Zugewinn in Glossarbegriffen: *„Lokalität: Bugs konzentrieren sich in einem Modul"*, *„Hebelwirkung: eine Schnittstelle, N Aufrufstellen"*, *„Schnittstelle schrumpft; Implementierung nimmt die Wrapper auf"*. Schreib nicht *„leichter zu warten"* oder *„sauberer Code"* — diese Begriffe stehen nicht im Glossar und verdienen ihren Platz nicht.

Kein Herumdrucksen, kein Räuspern, kein „es sei angemerkt, dass …". Könnte ein Satz ein Stichpunkt sein, mach einen Stichpunkt daraus. Könnte ein Stichpunkt wegfallen, lass ihn weg. Steht ein Begriff nicht im Glossar von `/codebase-design-de`, greif zu einem, der drinsteht, bevor du einen neuen erfindest.
