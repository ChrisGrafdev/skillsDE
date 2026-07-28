# UI-Prototyp

Erzeuge **mehrere radikal verschiedene UI-Varianten** auf einer einzigen Route, umschaltbar über eine schwebende Leiste am unteren Rand. Der Nutzer blättert im Browser durch die Varianten, wählt eine aus (oder stiehlt aus jeder ein Stück) und wirft den Rest weg.

Geht es in der Frage eher um Logik/Zustand als um das Aussehen — falscher Zweig. Nimm [LOGIC.md](LOGIC.md).

## Wann das die richtige Form ist

- „Wie sollte diese Seite aussehen?"
- „Ich will ein paar Optionen für dieses Dashboard sehen, bevor ich mich festlege."
- „Probier ein anderes Layout für den Einstellungsbildschirm."
- Immer dann, wenn der Nutzer sonst einen Tag damit zubrächte, zwischen drei vagen Entwürfen in seinem Kopf zu wählen.

## Zwei Unterformen — Unterform A klar bevorzugen

Ein UI-Prototyp lässt sich viel leichter beurteilen, wenn er **am Rest der App anstößt** — echter Header, echte Sidebar, echte Daten, echte Dichte. Eine Wegwerf-Route für sich allein ist ein Vakuum: Isoliert sieht jede Variante gut aus. Nimm Unterform A immer dann, wenn es eine plausible bestehende Seite gibt, die die Varianten beherbergen kann. Greif nur dann zu Unterform B, wenn der Prototyp wirklich kein Zuhause in der Nähe hat.

### Unterform A — Anpassung einer bestehenden Seite (bevorzugt)

Die Route existiert bereits. Varianten werden **auf derselben Route** gerendert, gesteuert über einen URL-Suchparameter `?variant=`. Das bestehende Laden der Daten, die Parameter und die Authentifizierung bleiben alle — nur das Rendering wird getauscht. Das ist der Standard; nimm ihn, sofern nichts konkret dagegen spricht.

Ist der Prototyp für etwas gedacht, das noch keine Seite hat, aber *natürlicherweise in einer leben würde* (ein neuer Abschnitt des Dashboards, eine neue Karte im Einstellungsbildschirm, ein neuer Schritt in einem bestehenden Ablauf) — dann ist das immer noch Unterform A. Häng die Varianten in die Wirtsseite.

### Unterform B — eine neue Seite (letztes Mittel)

Nimm das nur, wenn das Prototypisierte wirklich keine bestehende Seite hat, in der es leben könnte — etwa eine völlig neue Oberfläche auf oberster Ebene oder ein Ablauf, der sich nirgends sinnvoll einbetten lässt.

Lege eine **Wegwerf-Route** an, die der Routing-Konvention folgt, die das Projekt bereits nutzt — erfinde keine neue Struktur auf oberster Ebene. Benenne sie so, dass sie offensichtlich ein Prototyp ist (nimm z. B. das Wort `prototype` in den Pfad oder Dateinamen auf). Dasselbe `?variant=`-Muster.

Prüfe, bevor du dich auf Unterform B festlegst: Gibt es wirklich keine bestehende Seite, in die sich das einbetten ließe? Eine leere Route verdeckt Entwurfsprobleme, die eine gefüllte offenlegen würde.

In beiden Unterformen ist die schwebende Leiste am unteren Rand identisch.

## Ablauf

### 1. Die Frage benennen und N wählen

Standard sind **3 Varianten**. Mehr als 5 sind nicht mehr radikal verschieden, sondern Rauschen — deckle dort.

Halte den Plan in einer Zeile fest, am Ort des Prototyps oder als Kommentar am Dateikopf:

> „Drei Varianten der Einstellungsseite, umschaltbar über `?variant=`, auf der bestehenden Route `/settings`."

Das funktioniert, egal ob der Nutzer gerade da ist, um zu widersprechen, oder nicht.

### 2. Radikal verschiedene Varianten erzeugen

Entwirf jede Variante. Halte jede an:

- den Zweck der Seite und die Daten, auf die sie Zugriff hat.
- die Komponentenbibliothek / das Styling-System des Projekts (TailwindCSS, shadcn, MUI, reines CSS, was auch immer).
- einen klaren exportierten Komponentennamen, z. B. `VariantA`, `VariantB`, `VariantC`.

Varianten müssen sich **strukturell unterscheiden** — anderes Layout, andere Informationshierarchie, andere primäre Handlungsmöglichkeit, nicht bloß andere Farben. Drei leicht abgewandelte Kachelraster sind kein UI-Prototyp, sondern Tapete. Kommen zwei Entwürfe zu ähnlich heraus, mach einen davon neu, mit der ausdrücklichen Vorgabe „kein Kachelraster verwenden".

### 3. Sie zusammenschalten

Lege auf der Route eine einzelne Umschalt-Komponente an:

```tsx
// Pseudocode — an das Framework des Projekts anpassen
const variant = searchParams.get('variant') ?? 'A';
return (
  <>
    {variant === 'A' && <VariantA {...data} />}
    {variant === 'B' && <VariantB {...data} />}
    {variant === 'C' && <VariantC {...data} />}
    <PrototypeSwitcher variants={['A','B','C']} current={variant} />
  </>
);
```

Für Unterform A (bestehende Seite): Lass das gesamte bestehende Laden der Daten oberhalb des Umschalters; nur der gerenderte Teilbaum ändert sich je Variante.

Für Unterform B (neue Seite): Die Wegwerf-Route unter `/prototype/<name>` hängt denselben Umschalter ein.

### 4. Den schwebenden Umschalter bauen

Eine kleine, fest positionierte Leiste unten mittig auf dem Bildschirm mit drei Teilen:

- **Pfeil links** — springt zur vorherigen Variante (mit Umlauf).
- **Varianten-Beschriftung** — zeigt den aktuellen Variantenschlüssel und, falls die Variante einen Namen exportiert, auch diesen. Z. B. `B — Sidebar-Layout`.
- **Pfeil rechts** — springt vorwärts (mit Umlauf).

Verhalten:

- Ein Klick auf einen Pfeil aktualisiert den URL-Suchparameter (nutze den Router des Frameworks — `router.replace` bei Next, `navigate` bei React Router usw.), damit die Variante teilbar und über einen Reload hinweg stabil ist.
- Tastatur: Die Pfeiltasten `←` und `→` springen ebenfalls. Fang die Pfeiltasten nicht ab, wenn ein `<input>`, `<textarea>` oder `[contenteditable]` den Fokus hat.
- Optisch klar von der Seite abgesetzt (z. B. kontrastreiche Pille, dezenter Schatten), damit offensichtlich ist, dass sie nicht Teil des zu bewertenden Entwurfs ist.
- In Produktions-Builds ausgeblendet — sichere sie über `process.env.NODE_ENV !== 'production'` oder eine gleichwertige Prüfung ab, damit ein versehentlich gemergter Prototyp die Leiste nicht an die Nutzer ausliefert.

Leg den Umschalter in eine einzelne geteilte Komponente, damit beide Unterformen ihn wiederverwenden können. Platziere sie dort, wo im Projekt geteilte UI liegt.

### 5. Übergeben

Nenne die URL (und die `?variant=`-Schlüssel). Der Nutzer blättert durch, wenn er dazu kommt. Die interessante Rückmeldung ist meist **„Ich will den Header von B mit der Sidebar von C"** — das ist der Entwurf, den er tatsächlich will.

### 6. Antwort festhalten und aufräumen

Sobald eine Variante gewonnen hat, halte die Antwort fest — welche Variante und warum — und danach den Prototyp so, wie [SKILL.md](SKILL.md) es beschreibt. Überführe die Siegerin in den echten Code und schieb den Rest auf den Wegwerf-Branch, nicht nach main:

- **Unterform A** — die Siegerin in die bestehende Seite überführen; die unterlegenen Varianten und den Umschalter aus main entfernen.
- **Unterform B** — die siegreiche Variante zu einer echten Route befördern; die Wegwerf-Route und den Umschalter aus main entfernen.

Der vollständige Satz an Varianten ist die Primärquelle, landet also auf dem Wegwerf-Branch und nicht im Papierkorb — Variantenkomponenten und Umschalter, die im main-Branch liegen bleiben, verrotten schnell und verwirren den nächsten Leser.

## Anti-Muster

- **Varianten, die sich nur in Farbe oder Text unterscheiden.** Das ist eine Anpassung, kein Prototyp. Echte Varianten sind sich über die Struktur uneins.
- **Zu viel geteilter Code zwischen Varianten.** Ein geteilter `<Header>` ist in Ordnung; ein geteiltes `<Layout>` untergräbt den Zweck. Jede Variante muss das Layout wegwerfen dürfen.
- **Varianten an echte Mutationen hängen.** Nur-lesende Prototypen sind völlig in Ordnung. Muss eine Variante schreiben, häng sie an einen Stub — die Frage lautet „wie sollte das aussehen", nicht „funktioniert das Backend".
- **Den Prototyp direkt in Produktion befördern.** Der Variantencode entstand unter Prototyp-Bedingungen (keine Tests, minimale Fehlerbehandlung). Schreib ihn ordentlich neu, wenn du ihn überführst.
