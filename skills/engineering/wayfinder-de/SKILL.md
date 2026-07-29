---
name: wayfinder-de
description: Plant ein riesiges Arbeitspaket — größer, als eine Agenten-Sitzung fassen kann — als gemeinsame Map von Entscheidungs-Tickets im Issue-Tracker und löst sie eines nach dem anderen auf, bis der Weg zum Ziel klar ist.
disable-model-invocation: true
---

Eine lose Idee ist eingetroffen — zu groß für eine Agenten-Sitzung und in Nebel gehüllt: Der Weg von hier zum **Ziel** ist noch nicht sichtbar. Beim Wayfinding geht es darum, diesen Weg zu finden, nicht darum, auf das Ziel loszustürmen. Dieser Skill kartiert den Weg als **gemeinsame Map** im Issue-Tracker des Repos und arbeitet dann ihre **Entscheidungs-Tickets** ab — Fragen, deren Auflösung eine Entscheidung ist, keine auszuführenden Slices eines Baus — eines nach dem anderen, bis die Route klar ist.

Das Ziel ist je Vorhaben verschieden, und es zu benennen ist der erste Akt des Kartierens — es formt jedes Ticket. Es kann eine Spec sein, die übergeben und weiterentwickelt wird, eine Entscheidung, die vor Planungsbeginn festgezurrt werden muss, oder eine Änderung an Ort und Stelle wie die Migration einer Datenstruktur. Die Map ist domänenunabhängig — Engineering-Arbeit, Kursinhalte, was immer zur Form passt.

## Planen, nicht tun

Wayfinder ist standardmäßig **Planung**: Jedes Ticket löst eine Entscheidung auf, und die Map ist fertig, wenn der Weg klar ist — nichts mehr zu entscheiden, bevor jemand hingeht und die Sache tut. Der Drang, die Arbeit einfach zu machen, ist meist das Signal, dass du den Rand der Map erreicht hast und es Zeit zum Übergeben ist. Ein Vorhaben kann das in seinen **Notizen** übersteuern — und damit die Ausführung in die Map hineinholen —, aber ohne das gilt: Erzeuge Entscheidungen, keine Lieferergebnisse.

## Beim Namen nennen

Jede Map und jedes Ticket ist ein Issue und hat damit einen **Namen** — seinen Titel. In allem, was der Mensch liest — der Erzählung, den Bisherigen Entscheidungen der Map —, nenne es bei diesem Namen, nie bei einer nackten ID, Nummer oder einem Slug. Eine Wand aus `#42, #43, #44` ist unlesbar; Namen erfasst man auf einen Blick. ID und URL verschwinden nicht — ein Name umschließt seinen Link —, aber sie fahren *innerhalb* des Namens mit und treten nie an seine Stelle.

## Die Map

Die Map ist ein einzelnes Issue im Issue-Tracker dieses Repos, mit dem Label `wayfinder:map` — das kanonische Artefakt. Ihre Tickets sind Kind-Issues der Map.

Die Map ist ein **Index**, kein Speicher. Sie listet die getroffenen Entscheidungen auf und zeigt auf die Tickets, die deren Details halten; eine Entscheidung lebt an genau einer Stelle — ihrem Ticket —, die Map wiederholt sie also nie, sondern fasst sie an und verlinkt.

**Wo Map, Kind-Tickets, Blockierung und Front-Abfragen physisch liegen, ist Tracker-spezifisch.** Der Issue-Tracker sollte dir bereitgestellt worden sein — führe sonst `/setup-matt-pocock-skills-de` aus. Wie _dieses_ Repo sie ausdrückt, steht im Abschnitt „Wayfinding-Operationen" des Tracker-Dokuments. Wurde kein Tracker bereitgestellt, nimm standardmäßig den lokalen Markdown-Tracker.

### Der Text der Map

Die ganze Map in niedriger Auflösung, einmal pro Sitzung geladen. Offene Tickets sind **nicht** aufgeführt — sie sind offene Kind-Issues und werden per Abfrage gefunden.

```markdown
## Ziel

<wie es aussieht, das Ende dieser Map zu erreichen — die Spec, die Entscheidung oder die Änderung, zu der dieses Vorhaben seinen Weg sucht. Ein bis zwei Zeilen; jede Sitzung richtet sich daran aus, bevor sie ein Ticket wählt.>

## Notizen

<Domäne; Skills, die jede Sitzung heranziehen soll; stehende Präferenzen für dieses Vorhaben>

## Bisherige Entscheidungen

<!-- der Index — eine Zeile pro geschlossenem Ticket: genug, um die Relevanz zu beurteilen, dann den Link aufziehen für das Detail, das im Ticket liegt -->

- [<Titel des geschlossenen Tickets>](Link) — <einzeilige Essenz der Antwort>

## Noch nicht spezifiziert

<!-- siehe „Nebel des Krieges": Nebel im Umfang, den du noch nicht ticketieren kannst; wird aufgewertet, wenn die Front vorrückt -->

## Nicht im Umfang

<!-- siehe „Nicht im Umfang": Arbeit, die jenseits des Ziels liegt; geschlossen, wird nie aufgewertet -->
```

### Tickets

Jedes Ticket ist ein **Kind-Issue** der Map; die Issue-ID des Trackers ist seine Identität. Sein Text ist die Frage, bemessen auf eine Agenten-Sitzung mit 100K Token:

```markdown
## Frage

<die Entscheidung oder Untersuchung, die dieses Ticket auflöst>
```

Jedes Ticket trägt ein Label `wayfinder:<typ>` — eines von `research`, `prototype`, `grilling`, `task` (siehe [Tickettypen](#tickettypen)).

Eine Sitzung **beansprucht** ein Ticket, indem sie es **zuerst**, vor jeder Arbeit, dem Entwickler zuweist, der die Map führt, damit gleichzeitige Sitzungen es überspringen. Diese Zuweisung _ist_ der Anspruch: Ein offenes, nicht zugewiesenes Ticket ist unbeansprucht.

Die Blockierung nutzt die **native** Abhängigkeitsbeziehung des Trackers — wesentlich, weil sie die Front _visuell_ in der Oberfläche des Trackers zeigt, sodass der Mensch sieht, was greifbar ist, ohne die Map zu öffnen. Nur ein Tracker ohne native Blockierung fällt auf eine Konvention im Text zurück. Ein Ticket ist **entblockt**, wenn jedes blockierende Ticket geschlossen ist; die **Front** sind die offenen, unblockierten, unbeanspruchten Kinder — der Rand des Bekannten.

Die Antwort ist nicht Teil des Textes — sie wird bei der Auflösung festgehalten (siehe [Die Map abarbeiten](#die-map-abarbeiten)). Artefakte, die beim Auflösen eines Tickets entstehen, werden vom Issue aus verlinkt, nicht hineinkopiert.

## Tickettypen

Jedes Ticket ist entweder **HITL** — Mensch in der Schleife, bearbeitet *mit* einem Menschen, der für sich selbst spricht — oder **AFK**, allein vom Agenten getrieben. Ein HITL-Ticket löst sich nur durch diesen lebendigen Austausch auf; der Agent tritt nie an die Stelle des Menschen (ein Grilling-Agent, der seine eigenen Fragen beantwortet, hat das gebrochen).

- **Research** (AFK): Dokumentation, Drittanbieter-APIs oder lokale Ressourcen wie Wissensbasen lesen, um eine Tatsache zu Tage zu fördern, auf die eine Entscheidung wartet. Wird von einem `/research-de`-**Subagenten** aufgelöst. Nimm das, wenn Wissen außerhalb des aktuellen Arbeitsverzeichnisses nötig ist.
- **Prototype** (HITL): Die Auflösung der Diskussion erhöhen, indem ein billiges, grobes, konkretes Artefakt entsteht, auf das man reagieren kann — eine Gliederung, ein grober Entwurf, ein Stub oder UI-/Logik-Code über den Skill `/prototype-de`. Verlinkt den Prototyp als Artefakt. Nimm das, wenn „wie soll es aussehen" oder „wie soll es sich verhalten" die Kernfrage ist.
- **Grilling** (HITL): Gespräch über die Skills `/grilling-de` und `/domain-modeling-de`, eine Frage nach der anderen. Der Standardfall.
- **Task** (HITL oder AFK): Handarbeit, die geschehen muss, bevor eine *Entscheidung* getroffen werden kann — nichts zu entscheiden, zu prototypen oder zu recherchieren, aber die Diskussion ist blockiert, bis es erledigt ist. Sich bei einem Dienst anmelden, damit dessen API beurteilt werden kann; Zugänge einrichten; Daten verschieben, damit ihre Form sichtbar wird. Das ist der eine Typ, der *tut* statt entscheidet — und er verdient seinen Platz dadurch, dass er eine Entscheidung entblockt, nicht dadurch, dass er das Ziel liefert. Der Agent treibt ihn allein, wo er kann (AFK); sonst gibt er dem Menschen eine präzise Checkliste (HITL). Aufgelöst, wenn die Arbeit getan ist; die Antwort hält fest, was getan wurde, und alle daraus folgenden Fakten (Ort der Zugangsdaten, neue URLs, Zeilenzahlen), von denen spätere Tickets abhängen.

## Nebel des Krieges

Die Map ist _bewusst_ unvollständig: Kartiere nicht, was du noch nicht sehen kannst. Jenseits der lebenden Tickets liegt der **Nebel des Krieges** — die trübe Sicht auf Entscheidungen und Untersuchungen, von denen du ahnst, dass sie kommen, die du aber noch nicht festnageln kannst, weil sie an noch offenen Fragen hängen. Ein Ticket aufzulösen lichtet den Nebel dahinter und wertet auf, was nun spezifizierbar ist, zu frischen Tickets — eines nach dem anderen, bis der Weg zum Ziel klar ist und keine Tickets mehr übrig sind.

Der Abschnitt **Noch nicht spezifiziert** der Map ist der Ort, an dem diese trübe Sicht notiert wird: die vermutete Frage, der Bereich, den man später wieder aufsuchen muss. Das ist die unentdeckte Front _in Richtung_ Ziel — alles hier liegt im Umfang, es ist nur noch nicht scharf genug zum Ticketieren. Schreib so lose oder so ausführlich, wie die Sicht es zulässt; es dient zugleich als Wegweiser für Mitarbeitende, die lesen, wohin das Vorhaben steuert.

**Nebel oder Ticket?** Der Test ist, ob du die Frage jetzt präzise formulieren kannst — _nicht_, ob du sie jetzt beantworten kannst.

- **Ticket, wenn** die Frage bereits scharf ist — auch wenn sie blockiert ist und du noch nicht handeln kannst.
- **Noch nicht spezifiziert, wenn** du sie noch nicht so scharf formulieren kannst. Zerteile den Nebel nicht vorsorglich in ticketgroße Stücke: Er ist gröber als ein Ticket, und ein Fleck kann zu mehreren Tickets aufgewertet werden — oder zu keinem —, sobald die Front ihn erreicht.

**Noch nicht spezifiziert** schließt aus, was bereits entschieden ist (Bisherige Entscheidungen), was bereits ein lebendes Ticket ist, und was nicht im Umfang liegt (der nächste Abschnitt).

## Nicht im Umfang

Nebel sammelt sich immer nur _in Richtung_ Ziel. Das Ziel fixiert den Umfang, Arbeit jenseits davon liegt also **nicht im Umfang** — sie ist kein Nebel und gehört nicht unter **Noch nicht spezifiziert**. Sie bekommt einen eigenen Abschnitt **Nicht im Umfang** auf der Map: Arbeit, die du bewusst aus _diesem_ Vorhaben ausgeschlossen hast. Nicht die Schärfe bringt sie hierher, sondern der Umfang.

Was nicht im Umfang liegt, wird nie aufgewertet — die Front endet am Ziel —, es kehrt also nur zurück, wenn das Ziel neu gezogen wird, und dann als frisches Vorhaben, nicht als Fortsetzung.

Etwas aus dem Umfang zu nehmen, ist ein Akt der Umfangsbestimmung, kein Schritt auf der Route. Stellt sich bei einem bereits existierenden Ticket heraus, dass es jenseits des Ziels liegt — beim Kartieren falsch einsortiert oder durch eine Auflösung offengelegt —, **schließe es** (ein geschlossenes Ticket ist eindeutig nicht mehr auf der Front) und hinterlasse eine Zeile im Abschnitt **Nicht im Umfang**: die Essenz plus die Begründung, mit Link auf das geschlossene Ticket. Es bleibt aus den **Bisherigen Entscheidungen** heraus, die die tatsächlich gegangene Route festhalten — eine Umfangsgrenze ist kein Schritt darauf.

## Aufruf

Zwei Modi. In beiden gilt: **löse nie mehr als ein Ticket pro Sitzung auf** — mit Ausnahme von Research-Tickets.

### Die Map kartieren

Der Nutzer ruft mit einer losen Idee auf.

1. **Das Ziel benennen.** Führe eine Sitzung mit `/grilling-de` und `/domain-modeling-de` durch, um festzunageln, wohin diese Map ihren Weg sucht — die Spec, die Entscheidung oder die Änderung. Das Ziel fixiert den Umfang und wird deshalb zuerst geklärt.
2. **Die Front kartieren.** Grill erneut, diesmal **in die Breite**: Fächere über den ganzen Raum auf, statt einem einzelnen Strang in die Tiefe zu folgen, und bring die offenen Entscheidungen sowie die jetzt gehbaren ersten Schritte zu Tage. **Fördert das keinen Nebel zutage** — der Weg zum Ziel ist bereits klar, die ganze Reise klein genug für eine Sitzung —, brauchst du keine Map. Halt an und frag den Nutzer, wie er weitermachen möchte.
3. **Die Map anlegen** (Label `wayfinder:map`): Ziel und Notizen ausgefüllt, Bisherige Entscheidungen leer, der Nebel skizziert unter **Noch nicht spezifiziert**.
4. **Die jetzt spezifizierbaren Tickets anlegen** als Kind-Issues der Map — und die blockierenden Kanten dann in einem **zweiten Durchgang** verdrahten (Issues brauchen IDs, bevor sie einander referenzieren können). Das Verdrahten sortiert sie in Front und Blockierte; alles, was du noch nicht spezifizieren kannst, bleibt im Nebel — dem Abschnitt **Noch nicht spezifiziert**.
5. **Die Research-Subagenten starten.** Zieh für jedes gerade angelegte `research`-Ticket einen `/research-de`-Subagenten hoch, der es parallel auflöst und seine Ergebnisse auf einem Wegwerf-Branch `research/<name>` festhält, mit einem Kontextverweis vom Ticket aus.
6. Halt an — Kartieren ist die Arbeit einer Sitzung; sie löst von Hand nichts auf.

### Die Map abarbeiten

Der Nutzer ruft mit einer Map auf (URL oder Nummer). Ein Ticket ist **optional** — ohne eines wählst du die nächste Entscheidung, nicht der Nutzer.

1. Lade die **Map** — die niedrig aufgelöste Sicht, nicht jeden Ticket-Text.
2. Wähle das Ticket. Hat der Nutzer eines genannt, nimm es. Sonst nimm das erste Front-Ticket in der Reihenfolge. **Beanspruche es**: Weise es dir selbst zu, bevor du irgendetwas arbeitest.
3. Löse es auf — **zoome nach Bedarf**: Hol bei Bedarf den vollen Text jedes verwandten oder geschlossenen Tickets; rufe die Skills auf, die der Block `## Notizen` nennt. Im Zweifel nimm `/grilling-de` und `/domain-modeling-de`.
4. Halte die Auflösung fest: Poste die Antwort als **Auflösungs-Kommentar**, **schließe** das Issue und **hänge einen Kontextverweis** an die Bisherigen Entscheidungen der Map.
5. Füge neu aufgetauchte Tickets hinzu (erst anlegen, dann verdrahten); werte allen Nebel auf, den die Antwort spezifizierbar gemacht hat, und räume jeden aufgewerteten Fleck aus **Noch nicht spezifiziert**, damit er nur noch als sein neues Ticket lebt. Zeigt die Antwort, dass ein Ticket — dieses oder ein anderes — jenseits des Ziels liegt, **nimm es aus dem Umfang**, statt es auf der Route aufzulösen. Entwertet die Entscheidung andere Teile der Map, aktualisiere oder lösche jene Tickets.

Der Nutzer darf unblockierte Tickets parallel bearbeiten lassen — rechne also damit, dass andere Sitzungen gleichzeitig am Tracker arbeiten.
