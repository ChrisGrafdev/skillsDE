---
name: improve-codebase-architecture-de
description: Durchsucht eine Codebase nach Gelegenheiten zum Vertiefen, stellt sie als visuellen HTML-Bericht dar und grillt danach die von dir gewählte Gelegenheit durch.
disable-model-invocation: true
---

# Codebase-Architektur verbessern

Bring architektonische Reibung ans Licht und schlage **Gelegenheiten zum Vertiefen** vor — Refactorings, die flache Module in tiefe verwandeln. Ziel sind Testbarkeit und Navigierbarkeit für KI.

Dieser Befehl ist vom Domänenmodell des Projekts _informiert_ und baut auf einem gemeinsamen Entwurfsvokabular auf:

- Führe den Skill `/codebase-design-de` aus für das Architekturvokabular (**Modul**, **Schnittstelle**, **Tiefe**, **Naht**, **Adapter**, **Hebelwirkung**, **Lokalität**) und seine Prinzipien (der Löschtest, „die Schnittstelle ist die Testoberfläche", „ein Adapter = hypothetische Naht, zwei = echte"). Nutze diese Begriffe in jedem Vorschlag exakt — driftet nicht ab in „Komponente", „Service", „API" oder „Grenze".
- Die Domänensprache in `CONTEXT.md` gibt guten Nähten Namen; die ADRs in `docs/adr/` halten Entscheidungen fest, die dieser Befehl nicht neu aufrollen soll.

## Ablauf

### 1. Erkunden

**Grenze ein, bevor du scannst — YAGNI.** Ein Modul zu vertiefen zahlt sich dadurch aus, dass künftige Änderungen daran leichter werden; gewichte deshalb die Teile der Codebase stärker, die sich zuletzt geändert haben. Entscheide *wo* du schaust, bevor du schaust:

- Hat der Nutzer eine Richtung genannt — ein Modul, ein Subsystem, einen Schmerzpunkt —, nimm sie und überspring die Herleitung unten.
- Sonst geh ein gutes Stück der Commit-Historie zurück (`git log --oneline`), um die Hotspots der Codebase zu finden — die Dateien und Bereiche, die immer wieder auftauchen — und lass diese Pfade deine Aufmerksamkeit zuerst ziehen. Sind die Änderungen breit gestreut ohne klaren Hotspot, zieh das Netz weiter.

Lies zuerst das Domänen-Glossar des Projekts (`CONTEXT.md`) und alle ADRs in dem Bereich, den du anfasst.

Nutze dann das Agent-Tool mit `subagent_type=Explore`, um die Codebase abzulaufen. Folge keinen starren Heuristiken — erkunde organisch und notiere, wo du Reibung spürst:

- Wo erfordert das Verständnis eines Konzepts das Hin- und Herspringen zwischen vielen kleinen Modulen?
- Wo sind Module **flach** — die Schnittstelle fast so komplex wie die Implementierung?
- Wo wurden reine Funktionen nur der Testbarkeit wegen extrahiert, während die echten Bugs sich darin verstecken, wie sie aufgerufen werden (keine **Lokalität**)?
- Wo lecken eng gekoppelte Module über ihre Nähte hinweg?
- Welche Teile der Codebase sind ungetestet oder durch ihre aktuelle Schnittstelle schwer zu testen?

Wende auf alles, was du für flach hältst, den **Löschtest** an: Würde das Löschen Komplexität konzentrieren oder sie nur verschieben? Ein „ja, konzentriert" ist das Signal, das du suchst.

### 2. Kandidaten als HTML-Bericht darstellen

Schreibe eine in sich geschlossene HTML-Datei in das temporäre Verzeichnis des Betriebssystems, damit nichts im Repo landet. Löse das Temp-Verzeichnis über `$TMPDIR` auf, mit `/tmp` als Rückfall (bzw. `%TEMP%` unter Windows), und schreibe nach `<tmpdir>/architecture-review-<timestamp>.html`, damit jeder Lauf eine frische Datei bekommt. Öffne sie für den Nutzer — `xdg-open <pfad>` unter Linux, `open <pfad>` unter macOS, `start <pfad>` unter Windows — und nenne ihm den absoluten Pfad.

Der Bericht nutzt **Tailwind über CDN** für Layout und Gestaltung und **Mermaid über CDN** für Diagramme, wo ein Graph/Fluss/Sequenz die Struktur verlässlich vermittelt. Mische Mermaid mit handgebauten CSS-/SVG-Visualisierungen — nimm Mermaid, wenn die Beziehungen graphförmig sind (Aufrufgraphen, Abhängigkeiten, Sequenzen), und handgebaute Divs/SVG, wenn du etwas Redaktionelleres willst (Massendiagramme, Querschnitte, Kollaps-Animationen). Jeder Kandidat bekommt eine **Vorher/Nachher-Visualisierung**. Sei visuell.

Rendere für jeden Kandidaten eine Karte mit:

- **Dateien** — welche Dateien/Module beteiligt sind
- **Problem** — warum die aktuelle Architektur Reibung erzeugt
- **Lösung** — in klarem Deutsch, was sich ändern würde
- **Nutzen** — erklärt in Begriffen von Lokalität und Hebelwirkung, und wie sich die Tests verbessern würden
- **Vorher-/Nachher-Diagramm** — nebeneinander, selbst gezeichnet, das die Flachheit und die Vertiefung veranschaulicht
- **Stärke der Empfehlung** — eines von `Stark`, `Erkundenswert`, `Spekulativ`, dargestellt als Badge

Schließe den Bericht mit einem Abschnitt **Top-Empfehlung** ab: welchen Kandidaten du zuerst angehen würdest und warum.

**Nutze für die Domäne das Vokabular aus `CONTEXT.md` und für die Architektur das Vokabular aus `/codebase-design-de`.** Definiert `CONTEXT.md` „Bestellung", dann sprich vom „Bestellannahme-Modul" — nicht vom „FooBarHandler" und nicht vom „Order-Service".

**ADR-Konflikte**: Widerspricht ein Kandidat einem bestehenden ADR, bring ihn nur zur Sprache, wenn die Reibung echt genug ist, um das ADR neu aufzurollen. Markiere das klar in der Karte (z. B. als Warnhinweis: _„widerspricht ADR-0007 — aber es lohnt sich, das wieder zu öffnen, weil …"_). Liste nicht jedes theoretische Refactoring auf, das ein ADR verbietet.

Siehe [HTML-REPORT.md](HTML-REPORT.md) für das vollständige HTML-Gerüst, Diagrammmuster und Gestaltungshinweise.

Schlage noch KEINE Schnittstellen vor. Frag den Nutzer, nachdem die Datei geschrieben ist: „Welchen dieser Punkte möchtest du erkunden?"

### 3. Grilling-Schleife

Sobald der Nutzer einen Kandidaten gewählt hat, führe den Skill `/grilling-de` aus, um mit ihm den Entscheidungsbaum abzulaufen — Bedingungen, Abhängigkeiten, die Form des vertieften Moduls, was hinter der Naht sitzt, welche Tests überleben.

Seiteneffekte passieren direkt im Fluss, sobald Entscheidungen fest werden — führe den Skill `/domain-modeling-de` aus, um das Domänenmodell dabei aktuell zu halten:

- **Benennst du ein vertieftes Modul nach einem Konzept, das nicht in `CONTEXT.md` steht?** Nimm den Begriff in `CONTEXT.md` auf. Lege die Datei erst bei Bedarf an, falls sie nicht existiert.
- **Schärfst du im Gespräch einen unscharfen Begriff?** Aktualisiere `CONTEXT.md` auf der Stelle.
- **Lehnt der Nutzer den Kandidaten mit einem tragenden Grund ab?** Biete ein ADR an, eingeleitet mit: _„Soll ich das als ADR festhalten, damit künftige Architektur-Reviews es nicht erneut vorschlagen?"_ Biete es nur an, wenn ein künftiger Erkunder diesen Grund tatsächlich bräuchte, um denselben Vorschlag zu vermeiden — lass flüchtige Gründe („lohnt sich gerade nicht") und selbstverständliche weg.
- **Willst du alternative Schnittstellen für das vertiefte Modul erkunden?** Führe den Skill `/codebase-design-de` aus und nutze sein Design-it-twice-Muster mit parallelen Sub-Agenten.
