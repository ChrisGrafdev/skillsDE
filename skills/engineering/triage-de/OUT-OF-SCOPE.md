# Wissensbasis für Abgelehntes

Das Verzeichnis `.out-of-scope/` in einem Repo speichert dauerhafte Aufzeichnungen abgelehnter Feature-Wünsche. Es dient zwei Zwecken:

1. **Institutionelles Gedächtnis** — warum ein Feature abgelehnt wurde, damit die Begründung nicht verloren geht, wenn das Issue geschlossen wird
2. **Entdopplung** — kommt ein neues Issue herein, das zu einer früheren Ablehnung passt, kann der Skill die frühere Entscheidung zur Sprache bringen, statt sie neu aufzurollen

## Verzeichnisstruktur

```
.out-of-scope/
├── dark-mode.md
├── plugin-system.md
└── graphql-api.md
```

Eine Datei pro **Konzept**, nicht pro Issue. Mehrere Issues, die dasselbe wünschen, werden unter einer Datei gruppiert.

## Dateiformat

Die Datei soll in einem entspannten, lesbaren Stil geschrieben sein — eher wie ein kurzes Entwurfsdokument als wie ein Datenbankeintrag. Nutze Absätze, Code-Beispiele und Beispiele, um die Begründung klar und nützlich für jemanden zu machen, der ihr zum ersten Mal begegnet.

```markdown
# Dark Mode

Dieses Projekt unterstützt weder Dark Mode noch nutzerseitige Themes.

## Warum das außerhalb des Umfangs liegt

Die Rendering-Pipeline setzt eine einzelne Farbpalette voraus, definiert in
`ThemeConfig`. Mehrere Themes zu unterstützen würde erfordern:

- einen Theme-Context-Provider, der den gesamten Komponentenbaum umschließt
- theme-bewusste Stilauflösung pro Komponente
- eine Persistenzschicht für Theme-Präferenzen der Nutzer

Das ist eine erhebliche architektonische Änderung, die nicht zum Fokus des
Projekts auf das Verfassen von Inhalten passt. Theming ist eine Sache für
nachgelagerte Nutzer, die die Ausgabe einbetten oder weiterverbreiten.

```ts
// Die aktuelle Schnittstelle ThemeConfig ist nicht für Umschalten zur Laufzeit gedacht:
interface ThemeConfig {
  colors: ColorPalette; // eine Palette, zur Build-Zeit aufgelöst
  fonts: FontStack;
}
```

## Frühere Anfragen

- #42 — "Dark-Mode-Unterstützung ergänzen"
- #87 — "Nacht-Theme für Barrierefreiheit"
- #134 — "Option für dunkles Theme"
```

### Die Datei benennen

Nimm einen kurzen, beschreibenden Namen in Kebab-Case für das Konzept: `dark-mode.md`, `plugin-system.md`, `graphql-api.md`. Der Name soll erkennbar genug sein, dass jemand beim Durchsehen des Verzeichnisses versteht, was abgelehnt wurde, ohne die Datei zu öffnen.

### Die Begründung schreiben

Die Begründung soll substanziell sein — nicht „wir wollen das nicht", sondern warum. Gute Begründungen verweisen auf:

- Projektumfang oder -philosophie („Dieses Projekt konzentriert sich auf X; Theming ist eine nachgelagerte Angelegenheit")
- technische Bedingungen („Das zu unterstützen erforderte Y, was mit unserer Z-Architektur kollidiert")
- strategische Entscheidungen („Wir haben A statt B gewählt, weil …")

Die Begründung soll haltbar sein. Vermeide Verweise auf vorübergehende Umstände („wir haben gerade zu viel zu tun") — das sind keine echten Ablehnungen, sondern Vertagungen.

## Wann `.out-of-scope/` geprüft wird

Während der Triage (Schritt 1: Kontext sammeln) alle Dateien in `.out-of-scope/` lesen. Beim Bewerten eines neuen Issues:

- Prüfen, ob die Anfrage zu einem bestehenden abgelehnten Konzept passt
- Der Abgleich läuft über Konzeptähnlichkeit, nicht über Stichwörter — „Nacht-Theme" passt zu `dark-mode.md`
- Bei einem Treffer den Maintainer darauf hinweisen: „Das ähnelt `.out-of-scope/dark-mode.md` — wir haben das früher abgelehnt, weil [Grund]. Siehst du das immer noch so?"

Der Maintainer kann:

- **Bestätigen** — das neue Issue wird der Liste „Frühere Anfragen" der bestehenden Datei hinzugefügt und dann geschlossen
- **Umdenken** — die Datei in `.out-of-scope/` wird gelöscht oder aktualisiert, und das Issue durchläuft die normale Triage
- **Widersprechen** — die Issues sind verwandt, aber verschieden; weiter mit der normalen Triage

## Wann nach `.out-of-scope/` geschrieben wird

Nur, wenn ein **Enhancement** (kein Bug) als `wontfix` *abgelehnt* wird. Das gilt für Enhancement-PRs genauso wie für Issues — ein abgelehnter PR wird hier festgehalten, damit dieselbe Anfrage nicht als frischer Code zurückkommt.

Schreib hier **nicht** hinein, wenn etwas als `wontfix` geschlossen wird, weil es **bereits umgesetzt** ist. Das ist ein gebautes Feature, kein abgelehntes; es festzuhalten würde die Entdopplungs-Prüfungen mit falschen Ablehnungen vergiften. Stattdessen zeigt der Schließen-Kommentar, wo das Feature bereits liegt.

Der Ablauf:

1. Der Maintainer entscheidet, dass ein Feature-Wunsch außerhalb des Umfangs liegt
2. Prüfen, ob bereits eine passende Datei in `.out-of-scope/` existiert
3. Falls ja: das neue Issue an die Liste „Frühere Anfragen" anhängen
4. Falls nein: eine neue Datei anlegen mit Konzeptname, Entscheidung, Begründung und erster früherer Anfrage
5. Einen Kommentar am Issue posten, der die Entscheidung erklärt und die Datei in `.out-of-scope/` erwähnt
6. Das Issue mit dem Label `wontfix` schließen

## Dateien aktualisieren oder entfernen

Ändert der Maintainer seine Meinung zu einem zuvor abgelehnten Konzept:

- die Datei in `.out-of-scope/` löschen
- Der Skill muss alte Issues nicht wieder öffnen — sie sind historische Aufzeichnungen
- Das neue Issue, das das Umdenken ausgelöst hat, durchläuft die normale Triage
