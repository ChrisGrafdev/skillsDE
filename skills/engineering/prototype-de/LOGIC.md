# Logik-Prototyp

Eine winzige interaktive Terminal-App, mit der der Nutzer ein Zustandsmodell von Hand steuert. Nimm sie, wenn die Frage **Geschäftslogik, Zustandsübergänge oder Datenform** betrifft — die Art Sache, die auf dem Papier vernünftig aussieht und sich erst falsch anfühlt, wenn man sie durch echte Fälle treibt.

## Wann das die richtige Form ist

- „Ich bin nicht sicher, ob diese Zustandsmaschine den Randfall abdeckt, wenn erst X und dann Y."
- „Erlaubt dieses Datenmodell überhaupt, den Fall abzubilden, dass …"
- „Ich will erfühlen, wie die API aussehen sollte, bevor ich sie schreibe."
- Alles, wo der Nutzer **Tasten drücken und den Zustand sich ändern sehen** will.

Lautet die Frage „wie sollte das aussehen" — falscher Zweig. Nimm [UI.md](UI.md).

## Ablauf

### 1. Die Frage benennen

Bevor du Code schreibst, halte fest, welches Zustandsmodell und welche Frage du prototypst. Ein Absatz, in der README des Prototyps oder als Kommentar am Dateikopf. Ein Logik-Prototyp, der die falsche Frage beantwortet, ist reine Verschwendung — mach die Frage explizit, damit sie später überprüfbar ist, ob der Nutzer nun gerade zusieht oder erst später zurückkommt.

### 2. Die Sprache wählen

Nimm, was das Wirt-Projekt nutzt. Hat das Projekt keine offensichtliche Laufzeitumgebung (z. B. ein reines Doku-Repo), frag nach.

Halte dich an die bestehenden Werkzeug-Konventionen des Projekts — füge nicht nur für den Prototyp einen neuen Paketmanager oder eine neue Laufzeit hinzu.

### 3. Die Logik in einem portablen Modul isolieren

Leg die eigentliche Logik — den Teil, der die Frage beantwortet — hinter eine kleine, reine Schnittstelle, die sich später herausheben und in die echte Codebase einsetzen ließe. Die TUI darum herum ist zum Wegwerfen; das Logikmodul sollte es nicht sein.

Die richtige Form hängt von der Frage ab:

- **Ein reiner Reducer** — `(state, action) => state`. Gut, wenn Aktionen diskrete Ereignisse sind und der Zustand ein einzelner Wert ist.
- **Eine Zustandsmaschine** — explizite Zustände und Übergänge. Gut, wenn „welche Aktionen gerade überhaupt zulässig sind" Teil der Frage ist.
- **Ein kleiner Satz reiner Funktionen** über einem schlichten Datentyp. Gut, wenn es keinen impliziten aktuellen Zustand gibt — nur Transformationen.
- **Eine Klasse oder ein Modul mit klarer Methodenoberfläche**, wenn die Logik wirklich fortlaufenden internen Zustand besitzt.

Wähle die Form, die am besten zur gestellten Frage passt, *nicht* die, die sich am leichtesten an eine TUI klemmen lässt. Halte sie rein: kein I/O, kein Terminal-Code, kein `console.log` zur Ablaufsteuerung. Die TUI importiert sie und ruft hinein; in die andere Richtung fließt nichts.

Genau das macht den Prototyp über seine eigene Lebensdauer hinaus nützlich: Ist die Frage beantwortet, lässt sich der bestätigte Reducer / die Maschine / der Funktionssatz für sich allein in das echte Modul heben.

### 4. Die kleinstmögliche TUI bauen, die den Zustand zeigt

Bau sie als **leichtgewichtige TUI** — leere bei jedem Tick den Bildschirm (`console.clear()` / `print("\033[2J\033[H")` / Äquivalent) und rendere das ganze Bild neu. Der Nutzer soll immer eine stabile Ansicht sehen, keinen stetig wachsenden Scrollback.

Jedes Bild hat zwei Teile, in dieser Reihenfolge:

1. **Aktueller Zustand**, hübsch und diff-freundlich ausgegeben (ein Feld pro Zeile oder formatiertes JSON). Nutze **fett** für Feldnamen oder Abschnittsüberschriften und **gedimmt** für weniger wichtigen Kontext (Zeitstempel, IDs, abgeleitete Werte). Native ANSI-Escape-Codes sind völlig in Ordnung — `\x1b[1m` fett, `\x1b[2m` gedimmt, `\x1b[0m` zurücksetzen. Eine Styling-Bibliothek musst du nicht hinzuziehen, außer sie ist ohnehin im Projekt.
2. **Tastaturkürzel**, unten aufgelistet: `[a] Nutzer anlegen  [d] Nutzer löschen  [t] Uhr ticken  [q] beenden`. Setz die Taste fett und die Beschreibung gedimmt, oder umgekehrt — was sich sauber liest.

Verhalten:

1. **Zustand initialisieren** — ein einzelnes Objekt/Struct im Speicher. Rendere beim Start das erste Bild.
2. **Einen Tastendruck (oder eine Zeile) einlesen**, jeweils einzeln, und an einen Handler geben, der den Zustand verändert.
3. **Nach jeder Aktion das ganze Bild neu rendern** — nicht anhängen, ersetzen.
4. **Schleifen bis zum Beenden.**

Das gesamte Bild soll auf einen Bildschirm passen.

### 5. Mit einem Befehl lauffähig machen

Füge ein Skript zum bestehenden Task-Runner des Projekts hinzu (`package.json`-Skripte, `Makefile`, `justfile`, `pyproject.toml`). Der Nutzer soll `pnpm run <prototyp-name>` oder Äquivalentes ausführen — und sich nie einen Pfad merken müssen.

Hat das Wirt-Projekt keinen Task-Runner, schreib den Befehl einfach oben in die README des Prototyps.

### 6. Übergeben

Gib dem Nutzer den Startbefehl. Er steuert das selbst; die interessanten Momente sind die, in denen er sagt „Moment, das dürfte gar nicht möglich sein" oder „hm, ich hatte angenommen, X wäre anders" — das sind die Bugs in der _Idee_, und genau darum geht es. Will er weitere Aktionen, füge sie hinzu. Prototypen entwickeln sich.

### 7. Antwort und Prototyp festhalten

Sobald der Prototyp seine Frage beantwortet hat, halte die Antwort fest und danach den Prototyp so, wie [SKILL.md](SKILL.md) es beschreibt. Die logikspezifische Zuordnung: Der bestätigte Reducer / die Maschine / der Funktionssatz wandert in das echte Modul (die Entscheidung, aufgenommen); die TUI-Hülle fährt mit auf den Wegwerf-Branch, der den Prototyp als Primärquelle bewahrt.

## Anti-Muster

- **Füge keine Tests hinzu.** Ein Prototyp, der Tests braucht, ist kein Prototyp mehr.
- **Häng ihn nicht an die echte Datenbank.** Nimm einen Speicher im Arbeitsspeicher, außer die Frage betrifft ausdrücklich die Persistenz.
- **Verallgemeinere nicht.** Kein „was, wenn wir später X unterstützen wollen". Der Prototyp beantwortet eine Frage.
- **Verschmier Logik und TUI nicht ineinander.** Referenziert der Reducer / die Zustandsmaschine `console.log`, Eingabeaufforderungen oder Terminal-Escape-Codes, ist er nicht mehr portabel. Halte die TUI als dünne Hülle über einem reinen Modul.
- **Bring die TUI-Hülle nicht in Produktion.** Die Hülle ist darauf optimiert, von Hand aus einem Terminal gesteuert zu werden. Das Logikmodul dahinter ist der behaltenswerte Teil.
