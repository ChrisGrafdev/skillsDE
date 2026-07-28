---
name: writing-great-skills-de
description: Referenz dafür, Skills gut zu schreiben und zu überarbeiten — das Vokabular und die Prinzipien, die einen Skill vorhersagbar machen.
disable-model-invocation: true
---

Ein Skill existiert, um einem stochastischen System Determinismus abzuringen. **Vorhersagbarkeit** — der Agent nimmt bei jedem Lauf denselben _Prozess_, nicht: er erzeugt dieselbe Ausgabe — ist die Grundtugend; jeder Hebel unten dient ihr.

**Fett gesetzte Begriffe** sind in [`GLOSSARY.md`](GLOSSARY.md) definiert; schlag dort die vollständige Bedeutung nach.

## Invocation

Zwei Möglichkeiten mit unterschiedlichen Kosten:

- Ein **model-invoked** Skill behält eine **Description**, damit der Agent ihn eigenständig auslösen _und_ andere Skills ihn erreichen können (du kannst seinen Namen weiterhin tippen). Er trägt zur **Kontextlast** bei — die Description sitzt in jedem Zug im Fenster. Mechanik: `disable-model-invocation` weglassen und eine modellgerichtete Description mit reicher Auslöser-Formulierung schreiben („Nutze diesen Skill, wenn …, wenn … erwähnt wird").
- Ein **user-invoked** Skill entzieht dem Agenten die Description: Nur du kannst ihn durch Tippen seines Namens aufrufen — und kein anderer Skill. Null Kontextlast, aber er kostet **kognitive Last**: _Du_ bist der Index, der sich erinnern muss, dass es ihn gibt. Mechanik: `disable-model-invocation: true` setzen; die `description` wird menschengerichtet — eine einzeilige Zusammenfassung ohne Auslöser-Listen.

Wähle model-invocation nur, wenn der Agent den Skill von sich aus erreichen muss oder ein anderer Skill es muss. Wird er ohnehin nur von Hand ausgelöst, mach ihn user-invoked und zahl keine Kontextlast.

Vermehren sich user-invoked Skills über das hinaus, was du dir merken kannst, heilt ein **Router-Skill** diese aufgestaute kognitive Last: ein user-invoked Skill, der die anderen benennt und sagt, wann man nach welchem greift.

## Die Description schreiben

Eine model-invoked **Description** erfüllt zwei Aufgaben — sagen, was der Skill ist, und die **Zweige** auflisten, die ihn auslösen sollen. Jedes Wort erhöht die **Kontextlast**, eine Description verdient also noch härteres Zurückschneiden als der Körper:

- **Stell das Leitwort des Skills nach vorn** — in der Description leistet es seine Invocation-Arbeit.
- **Ein Auslöser pro Zweig.** Synonyme, die einen einzelnen Zweig umbenennen, sind **Duplikation** — „Features mit TDD bauen … fragt nach test-first-Entwicklung" ist ein Zweig, zweimal geschrieben. Falte sie zusammen; behalte nur wirklich verschiedene Zweige.
- **Streiche Identität, die schon im Körper steht.** Beschränke die Description auf Auslöser plus eine etwaige Klausel „wenn ein anderer Skill … braucht".

## Informationshierarchie

Ein Skill besteht aus zwei Inhaltsarten — **Schritten** und **Referenz** —, die sich frei mischen: Ein Skill kann nur Schritte, nur Referenz oder beides sein. Die Kernentscheidung ist, welche du nutzt und wo jede auf der **Informationshierarchie** sitzt, einer Leiter, geordnet danach, wie unmittelbar der Agent das Material braucht:

1. **Schritt im Skill** — eine geordnete Handlung in `SKILL.md`, die primäre Stufe: was der Agent tut, in welcher Reihenfolge. Jeder Schritt endet an einem **Abschlusskriterium**, der Bedingung, die dem Agenten sagt, dass die Arbeit getan ist. Mach es _prüfbar_ (kann der Agent fertig von nicht-fertig unterscheiden?) und, wo es zählt, _erschöpfend_ („jedes geänderte Modell erfasst", nicht „eine Änderungsliste erzeugen") — ein vages Kriterium lädt zu **vorzeitigem Abschluss** ein.
2. **Referenz im Skill** — eine Definition, Regel oder Tatsache in `SKILL.md`, die bei Bedarf herangezogen wird. Oft berechtigterweise eine flache Menge von Gleichrangigen (jede Regel eines Reviews auf einer Sprosse) — eine gute Anordnung, kein Geruch. _Dieser Skill ist reine Referenz._
3. **Externe Referenz** — Referenz, die aus `SKILL.md` in eine eigene Datei geschoben wurde, erreichbar über einen **Kontextzeiger**, geladen nur, wenn der Zeiger feuert. (Reicht von _offengelegter_ Referenz — einer Schwesterdatei wie `GLOSSARY.md`, noch Teil des Skills — bis zu vollständig **externer Referenz**, die außerhalb des Skill-Systems lebt und auf die jeder Skill zeigen kann.)

Ein anspruchsvolles Abschlusskriterium treibt gründliche **Vorarbeit** — das Graben, das der Agent innerhalb der Arbeit leistet — ganz gleich, ob der Skill Schritte hat oder nicht, denn „jede Regel angewandt" bindet flache Referenz genauso, wie „jeder Schritt getan" eine Abfolge bindet.

Schiebst du zu wenig nach unten, bläht sich die Spitze; schiebst du zu viel, versteckst du Material, das der Agent tatsächlich braucht. Genau diese Spannung ist die ganze Entscheidung.

**Progressive Disclosure** ist die Bewegung die Leiter hinab — aus `SKILL.md` in eine verlinkte Datei —, damit die Spitze lesbar bleibt. Mechanik: eine verlinkte `.md`-Datei im Skill-Ordner, benannt nach dem, was sie enthält (dieser Skill legt seine vollständigen Definitionen nach `GLOSSARY.md` offen). Manche Skills werden auf mehr als eine Weise genutzt, und jede eigene Weise ist ein **Zweig** — verschiedene Läufe nehmen verschiedene Pfade durch den Skill. Verzweigung ist der sauberste Test für Offenlegung: Nimm inline auf, was jeder Zweig braucht, und schieb hinter einen Zeiger, was nur manche Zweige erreichen. Die _Formulierung_ eines **Kontextzeigers**, nicht sein Ziel, entscheidet, wann und wie zuverlässig der Agent das Material erreicht.

Wo die Leiter entscheidet, _wie weit unten_ ein Stück sitzt, entscheidet **Ko-Lokation**, _was daneben sitzt_, sobald es dort ist: Halte Definition, Regeln und Vorbehalte eines Konzepts unter einer Überschrift statt verstreut, damit das Lesen eines Teils seine Nachbarn mitbringt.

## Wann aufgeteilt wird

**Granularität** ist, wie fein du Skills unterteilst, und jeder Schnitt kostet eine der beiden Lasten — teile also nur, wenn der Schnitt es verdient. Zwei Schnitte:

- **Nach Invocation** — spalte einen **model-invoked** Skill ab, wenn du ein eigenes **Leitwort** hast, das ihn selbstständig auslösen soll, oder wenn ein anderer Skill ihn erreichen muss. Du zahlst **Kontextlast** für die neue, stets geladene **Description**, diese eigenständige Erreichbarkeit muss es also wert sein.
- **Nach Abfolge** — teile eine Reihe von **Schritten**, wenn die noch vor dem Agenten liegenden Schritte (die **Nach-Abschluss-Schritte** eines Schritts) ihn dazu verleiten, den aktuellen zu überhasten (**vorzeitiger Abschluss**). Sie aus dem Blick zu nehmen ermutigt den Agenten, mehr **Vorarbeit** an der aktuellen Aufgabe zu leisten.

## Zurückschneiden

Halte jede Bedeutung an einer **einzigen Quelle der Wahrheit**: einem maßgeblichen Ort, damit eine Verhaltensänderung ein Edit an einer Stelle ist.

Prüfe jede Zeile auf **Relevanz**: Trägt sie noch zu dem bei, was der Skill tut?

Jage dann **No-ops** Satz für Satz, nicht bloß Zeile für Zeile: Wende den No-op-Test auf jeden Satz für sich an, und wenn einer durchfällt, lösche den ganzen Satz, statt Wörter daraus zu kürzen. Sei aggressiv — die meiste Prosa, die durchfällt, gehört gelöscht, nicht umgeschrieben.

## Leitwörter

Ein **Leitwort** ist ein kompaktes Konzept, das bereits im Vortraining des Modells lebt und mit dem der Agent denkt, während er den Skill ausführt (z. B. _Lektion_, _Nebel des Krieges_, _Tracer Bullets_). Durch den Text hinweg wiederholt (wenn auch nicht zwingend — ein starkes Leitwort braucht es vielleicht nur einmal), sammelt es eine verteilte Definition an und verankert eine ganze Verhaltensregion in möglichst wenigen Token, indem es Vorannahmen abruft, die das Modell ohnehin hat.

Es dient der Vorhersagbarkeit doppelt. Im Körper verankert es die _Ausführung_: Der Agent greift jedes Mal zum selben Verhalten, wenn das Wort auftaucht. In der Description verankert es die _Invocation_: Lebt dasselbe Wort in deinen Prompts, deiner Doku und deinem Code, verknüpft der Agent diese gemeinsame Sprache mit dem Skill und löst ihn zuverlässiger aus.

Halte Ausschau nach Gelegenheiten, Skills auf Leitwörter hin umzubauen. Eine an drei Stellen ausbuchstabierte Dreiergruppe (**Duplikation**), eine Description, die einen ganzen Satz aufwendet, um auf eine Idee zu deuten — jede davon ist eine Passage, die darum bettelt, in ein einziges Token **zusammenzufallen**. Beispiele:

- „schnell, deterministisch, mit geringem Overhead" -> _eng_ — eine Eigenschaft, über eine Phase hinweg wiederholt, in ein einziges vortrainiertes Wort (eine _enge_ Schleife).
- „eine Schleife, an die du glaubst" -> _rot_ — verwandelt ein unscharfes Tor in einen binären, beobachtbaren Zustand (die Schleife wird beim Bug _rot_, oder eben nicht).

Du gewinnst doppelt: weniger Token _und_ ein schärferer Haken, an den der Agent sein Denken hängt. Geh davon aus, dass jeder Skill Wiederholungen mit sich trägt, die Leitwörter überflüssig machen — geh sie suchen.

## Fehlermodi

Nutze diese, um Probleme zu diagnostizieren, die der Nutzer mit dem Skill haben könnte.

- **Vorzeitiger Abschluss** — einen Schritt beenden, bevor er wirklich getan ist, weil die Aufmerksamkeit zum _Fertigsein_ abrutscht. Verteidigung, in dieser Reihenfolge: zuerst das Abschlusskriterium schärfen (billig, lokal); nur wenn es unauflösbar unscharf ist _und_ du die Hast beobachtest, verbirg die Nach-Abschluss-Schritte durch Aufteilen (der Abfolge-Schnitt).
- **Duplikation** — dieselbe Bedeutung an mehr als einer Stelle. Kostet Pflege und Token und bläht die Prominenz einer Bedeutung auf der Leiter über ihren echten Rang hinaus auf.
- **Sediment** — abgestandene Schichten, die sich absetzen, weil Hinzufügen sicher und Entfernen riskant wirkt. Das Standardschicksal jedes Skills ohne Schnitt-Disziplin.
- **Wildwuchs** — ein Skill, der schlicht zu lang ist, selbst wenn jede Zeile lebendig und einzigartig ist. Schadet Lesbarkeit und Wartbarkeit und verschwendet Token. Die Kur ist die Leiter: **Referenz** hinter Zeiger offenlegen und nach **Zweig** oder Abfolge teilen, damit jeder Pfad nur trägt, was er braucht.
- **No-op** — eine Zeile, die das Modell ohnehin standardmäßig befolgt; du zahlst Last, um nichts zu sagen. Der Test: Ändert sie das Verhalten gegenüber dem Standard? Ein schwaches Leitwort (_sei gründlich_, wo der Agent schon recht gründlich ist) ist ein No-op; die Lösung ist ein stärkeres Wort (_unerbittlich_), keine andere Technik.
- **Negation** — Steuern über Verbote geht nach hinten los: _Denk nicht an einen Elefanten_ benennt den Elefanten und macht ihn verfügbarer, nicht weniger. Prompte das **Positive** — nenne das Zielverhalten, damit das verbotene nie ausgesprochen wird; behalte ein Verbot nur als harte Leitplanke, die sich nicht positiv formulieren lässt, und stell auch dann daneben, was stattdessen zu tun ist.
