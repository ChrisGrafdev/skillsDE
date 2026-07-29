# Glossar — Großartige Skills bauen

Das Domänenmodell dafür, was einen Skill großartig macht. Ein Skill existiert, um einem stochastischen System Determinismus abzuringen; die Grundtugend ist **Vorhersagbarkeit**, und jeder Begriff unten ist ein Hebel darauf. Das ist die offengelegte Referenz zu [`writing-great-skills-de`](SKILL.md).

Die Begriffe sind nach Achsen gruppiert: **Invocation** (wie ein Skill erreicht wird), **Informationshierarchie** (wie sein Inhalt angeordnet ist), **Steuerung** (wie das Laufzeitverhalten des Agenten geformt wird) und **Zurückschneiden** (wie er schlank gehalten wird). Jeder **Fehlermodus** steht neben dem Hebel, der ihn heilt, gekennzeichnet mit _Fehlermodus_.

**Fett gesetzte Begriffe** in einer Definition sind selbst in diesem Glossar definiert; finde sie über ihre Überschrift.

## Vorhersagbarkeit

Das Maß, in dem ein Skill den Agenten bei jedem Lauf auf dieselbe _Weise_ handeln lässt — derselbe Prozess, nicht dieselbe Ausgabe (ein Brainstorming-Skill soll _vorhersagbar_ divergieren; seine Token variieren, sein Verhalten nicht). Die Grundtugend, der jeder andere Begriff dient — Kosten und Wartbarkeit sind ihre Symptome, nicht ihre Rivalen.

_Vermeiden_: Konsistenz, Verlässlichkeit, Robustheit, Ausgabe-Determinismus

## Invocation

Wie ein Skill erreicht wird — und die zwei Lasten, die du für die Wahl zahlst.

### Model-Invoked

Ein Skill, der sein Feld **Description** behält, sodass der Agent ihn sehen und eigenständig auslösen kann — und der Mensch weiterhin seinen Namen tippen kann; Model-Invocation _schließt_ die Erreichbarkeit durch den Nutzer also immer ein. Es gibt keinen Nur-Modell-Zustand: Eine Description _ergänzt_ stets nur die Auffindbarkeit für den Agenten und nimmt nie die des Menschen. Zahlt für diese Auffindbarkeit eine dauerhafte **Kontextlast** in jedem Zug. Von anderen Skills erreichbar, weil dieselbe Description, die ihn für Agenten auffindbar macht, ihn aufrufbar macht. Ein model-invoked Skill, dessen Inhalt reine **Referenz** ist, ist zugleich ein Zuhause für geteilte Referenz: Ein anderer Skill kann ihn aufrufen, sodass Referenz, die mehrere Skills brauchen, an einer Stelle liegt. Wähle Model-Invocation nur, wenn der Agent den Skill von sich aus erreichen muss; löst er ohnehin nur von Hand aus, streich die Description und zahl keine Kontextlast.

_Vermeiden_: Fähigkeit, Werkzeug, Capability

### User-Invoked

Ein Skill, dem die **Description** entzogen wurde — für den Agenten unsichtbar und nur erreichbar, indem der Mensch seinen Namen tippt (nur-Nutzer, wo **model-invoked** Nutzer-_und_-Agent ist). Tauscht Auffindbarkeit für den Agenten gegen null **Kontextlast**. Weil er keine Description hat, kann ihn nichts außer dem Menschen erreichen: Kein anderer Skill kann ihn auslösen.

_Vermeiden_: Prozedur, Workflow, Befehl

### Description

Der maschinenlesbare Auslöser des Skills und der eine **Kontextzeiger**, den ein **model-invoked** Skill zwingend jederzeit geladen halten muss. Schon seine bloße Anwesenheit _ist_ die Invocation-Achse: Behalte ihn, und der Skill ist model-invoked (und von anderen Skills erreichbar); lösche ihn, und der Skill ist **user-invoked**, erreichbar nur vom Menschen. Die Quelle der **Kontextlast** eines model-invoked Skills.

_Vermeiden_: Frontmatter, Zusammenfassung

### Kontextzeiger

Ein Verweis im Kontext des Agenten, der Material außerhalb des Kontexts benennt und die Bedingung dafür kodiert, es zu erreichen. Die **Description** ist der Kontextzeiger oberster Ebene (Kontextfenster → Skill); Zeiger auf offengelegte Dateien sind dasselbe Objekt eine Ebene tiefer. Seine Formulierung, nicht sein Ziel, entscheidet, _wann_ der Agent zugreift — und _wie zuverlässig_. Ein unverzichtbares Ziel hinter einem schwach formulierten Zeiger ist ein Varianz-Bug: Repariere zuerst die Formulierung und nimm das Material nur dann inline, wenn das Schärfen scheitert.

_Vermeiden_: Link, Verweis, Import

### Kontextlast

Die Kosten, die ein **model-invoked** Skill dem Kontextfenster des Agenten auferlegt — seine stets geladene **Description**, die sowohl Token als auch Aufmerksamkeit verbraucht. Das, was **user-invoked** Skills sich sparen, indem sie keine Description haben, und die Bremse dafür, in mehr model-invoked Skills aufzuteilen.

_Vermeiden_: Token-Kosten, Kontext-Aufblähung

### Kognitive Last

Die Kosten, die ein **user-invoked** Skill dem Menschen auferlegt — was er im Kopf behalten muss: welche Skills existieren und wann man nach welchem greift (der Mensch ist der Index). Das, was **Model-Invocation** durch Auffindbarkeit für den Agenten beseitigt, und die Bremse dafür, in mehr user-invoked Skills aufzuteilen. Keine Kosten, die zu minimieren wären: Sie sind der Preis menschlicher Handlungsmacht und der Grund, warum manche Skills user-invoked bleiben. Zahl sie dort, wo menschliches Urteil zählt; nimm sie dort weg, wo es das nicht tut.

_Vermeiden_: menschlicher Index, Bürde, Overhead

### Router-Skill

Ein **user-invoked** Skill, dessen Aufgabe darin besteht, auf deine anderen user-invoked Skills zu zeigen — jeden zu benennen und zu sagen, wann man danach greift —, damit sich der Mensch einen Skill merken muss statt vieler. Er kann nur hinweisen, nie auslösen: User-invoked Skills haben keine **Description**, also kann nichts außer dem Menschen sie erreichen. Die Kur gegen **kognitive Last**, wenn sich user-invoked Skills vermehren.

_Vermeiden_: Dispatcher, Menü, Registry, Index, Router-Prozedur

### Granularität

Wie fein du Skills unterteilst. Feinere Unterteilung kostet eine der beiden Lasten: mehr **model-invoked** Skills kosten **Kontextlast** (mehr Descriptions drängeln sich im Fenster und konkurrieren um Aufmerksamkeit); mehr **user-invoked** Skills kosten **kognitive Last** (mehr, das der Mensch sich merken und wonach er greifen muss). Zwei Schnitte leiten die Unterteilung. Nach **Invocation**: Spalte einen model-invoked Skill ab, wo du ein eigenes **Leitwort** hast, das ihn auslöst — ein Auslöserwort, das du in deinen Prompts tatsächlich verwendest. Nach **Abfolge**: Teile eine Reihe von **Schritten**, wo die **Nach-Abschluss-Schritte** eines Schritts verborgen werden müssen, denn ihn in einem eigenen Kontext zu isolieren räumt weg, was folgt. Vorsicht in der Gegenrichtung: Abfolgen zusammenzuführen legt die Nach-Abschluss-Schritte jedes Schritts dem offen, was folgt, und lädt zu vorzeitigem Abschluss ein.

_Vermeiden_: Chunking, Modularität

## Informationshierarchie

Wie der Inhalt eines Skills angeordnet ist und wie weit unten auf der Leiter jedes Stück sitzt.

### Informationshierarchie

Der Inhalt eines Skills, geordnet danach, wie unmittelbar der Agent ihn braucht — eine einzelne Leiter, erzeugt durch zwei Schnitte: in der Datei oder hinter einem Zeiger, und Schritt oder Referenz. Die Sprossen:

- **Schritte** — in der Datei, primär
- **Referenz**, in der Datei — sekundär
- **Referenz**, offengelegt — hinter einem **Kontextzeiger**

Ein Skill ohne **Schritte** nutzt nur die unteren beiden Sprossen — oft eine berechtigterweise flache Menge von Gleichrangigen (z. B. jede Regel eines Reviews auf einer Sprosse), was eine gute Anordnung ist und kein Geruch. Die Hierarchie ist unabhängig von der Invocation: Ein Skill kann model- oder user-invoked sein, ob er nun reine Schritte, reine Referenz oder beides ist. Hat ein Skill Schritte, begräbt Referenz in der Datei, die offengelegt werden sollte, diese Schritte und macht das Beachten zum Münzwurf — ein Hebel für Varianz, nicht bloß für Lesbarkeit. Halte die Spitze der Leiter lesbar; schieb hinab, was du hinabschieben kannst.

_Vermeiden_: Struktur, Organisation, Layout

### Schritte

Die geordneten Handlungen, die der Agent ausführt — wenn ein Skill sie hat, die primäre Stufe seines Inhalts und der Teil, der seinen Platz in SKILL.md verdient. Nicht jeder Skill hat Schritte: Ein Skill kann reine Schritte sein (`tdd-de`), reine **Referenz** (ein Review) oder beides, unabhängig von der Invocation. Jeder Schritt endet an einem **Abschlusskriterium**, klar oder vage.

_Vermeiden_: Workflow, Anweisungen, Choreografie

### Referenz

Material, auf das der Agent bei Bedarf zurückgreift — Definitionen, Fakten, Parameter, Beispiele, bedingte Anweisungen. Hat ein Skill **Schritte**, ist sie ihnen nachgeordnet; hat er keine, ist sie der gesamte Inhalt; oder sie lebt ganz außerhalb jedes Skills — siehe **Externe Referenz**. Erreicht über **Kontextzeiger** und der erste Kandidat für **Progressive Disclosure**.

_Vermeiden_: Begleitmaterial, Doku, Hintergrund

### Externe Referenz

**Referenz**, die außerhalb des Skill-Systems lebt — eine schlichte Datei, ohne **Description**, ohne **Schritte**, nicht aufrufbar —, auf die jeder Skill zeigen kann. Das Zuhause für geteilte Referenz, die nicht eigenständig auslösen muss, und das einzige gemeinsame Zuhause, das zwei **user-invoked** Skills nutzen können, da keiner von beiden eine Description hat und deshalb keiner den anderen auslösen kann.

_Vermeiden_: Dokument, Ressource, Wissensbasis

### Progressive Disclosure

**Referenz** die Leiter hinabbewegen — aus SKILL.md heraus und hinter einen **Kontextzeiger** —, damit die Spitze lesbar bleibt. In erster Linie keine Token-Optimierung; es ist der Weg, die **Informationshierarchie** zu schützen. Lizenziert durch **Verzweigung**: Leg offen, was nur manche Zweige brauchen, nimm inline, was jeder Pfad braucht, und schärfe bei unverzichtbarem Material, dessen Zeiger unzuverlässig feuert, zuerst die Formulierung — hol es nur zurück nach inline, wenn das scheitert.

_Vermeiden_: Lazy Loading, Chunking

### Ko-Lokation

Das Material, das ein Agent auf einmal braucht, an einer Stelle halten — Definition, Regeln und Vorbehalte eines Konzepts unter einer einzigen Überschrift, nicht über die Datei verstreut —, damit das Lesen eines Teils seine Nachbarn mitbringt. Das dateiinterne Gegenstück zur **Informationshierarchie**: Die Hierarchie ordnet, _wie weit unten_ ein Stück sitzt; die Ko-Lokation entscheidet, _was daneben sitzt_, sobald es dort ist. Es gibt keine Formel für das richtige Format eines Referenzkörpers; der Test lautet, dass ein Skill sich wie Dokumentation für den Agenten lesen soll, und gruppiertes Material liest sich so, verstreutes nicht. Zu unterscheiden von **Duplikation**: Diese wiederholt eine Bedeutung an zwei Stellen, während Verstreuung eine einzelne Bedeutung über viele Stellen zersplittert.

_Vermeiden_: Gruppierung, Clustering, Kohäsion

### Wildwuchs

_Fehlermodus._ Ein Skill, der schlicht zu lang ist — zu viele Zeilen in SKILL.md —, unabhängig davon, ob sie abgestanden oder wiederholt sind. Selbst ein durchweg lebendiger, durchweg einzigartiger Skill kann wuchern. Es kostet Lesbarkeit (der Agent watet durch mehr, bevor er handeln kann, und die Aufmerksamkeit verdünnt sich über den Überschuss), Wartbarkeit (jede zusätzliche Zeile muss **relevant** gehalten werden) und Token. Die Kur ist die **Informationshierarchie**: **Referenz** hinter **Kontextzeiger** hinabschieben und nach **Zweig** oder Abfolge teilen, damit jeder Pfad nur trägt, was er braucht. Zu unterscheiden von **Sediment** (Länge durch abgestandene Anhäufung) und **Duplikation** (Länge durch wiederholte Bedeutung) — Wildwuchs ist die Länge selbst, ungeachtet ihrer Ursache.

_Vermeiden_: Aufblähung, Länge, Größe, Weitschweifigkeit

## Steuerung

Die Hebel, die das Laufzeitverhalten des Agenten in Richtung **Vorhersagbarkeit** formen.

### Zweig

Eine eigene Art, wie ein Skill aufgerufen werden kann — ein Fall, den der Skill behandelt —, sodass verschiedene Läufe verschiedene Pfade durch ihn nehmen. Ein Skill mit vielen Schritten kann viele Zweige tragen; ein linearer hat keine.

_Vermeiden_: Pfad, Fall, Fork

### Leitwort

Ein kompaktes Konzept — im Englischen auch _leading word_ genannt —, das bereits im Vortraining des Modells lebt und mit dem der Agent denkt, während er den Skill ausführt. Es kodiert ein Verhaltensprinzip in möglichst wenigen Token, indem es Vorannahmen abruft, die das Modell ohnehin hat (z. B. _Lektion_, _Zone der nächsten Entwicklung_, _Nebel des Krieges_, _Tracer Bullets_). Als Token wiederholt, nie als Satz, sammelt es über den Skill hinweg eine verteilte Definition an und verankert eine ganze Verhaltensregion. Ein eigenes zu prägen funktioniert, wenn du es klar definierst, aber ein erfundenes Wort ruft keine Vorannahmen ab — du zahlst in Definitions-Token, was ein vortrainiertes Wort gratis gibt. Greif zuerst zu einem bestehenden Wort.

Ein Leitwort dient der **Vorhersagbarkeit** doppelt. Im Körper verankert es die **Ausführung** — der Agent greift jedes Mal zum selben Verhalten, wenn das Konzept auftaucht, und innerhalb flacher Referenz lenkt es die Aufmerksamkeit auf eine Klasse von Dingen, nach denen zu suchen ist, und ruft so bei jedem Lauf die richtigen Prüfungen ab. In der **Description** verankert es die **Invocation** — und nicht nur innerhalb des Skills: Lebt dasselbe Wort in deinen Prompts, deiner Doku und deiner Codebase, verknüpft der Agent diese gemeinsame Sprache mit dem Skill und löst ihn zuverlässiger aus. Formuliere eine Description mit den Leitwörtern, die du tatsächlich benutzt, wenn du den Skill willst.

_Vermeiden_: Schlüsselwort, Terminus, Motiv

### Abschlusskriterium

Die Bedingung, die dem Agenten sagt, dass eine Arbeitseinheit getan ist — das Ziel, gegen das er urteilt. Zwei Eigenschaften machen es zum Hebel und nicht bloß zu einer Qualität. Seine **Klarheit** (kann der Agent fertig von nicht-fertig unterscheiden?) widersteht dem **vorzeitigen Abschluss** — eine vage Grenze („Verständnis erreicht") lässt den Agenten fertig melden und zum nächsten Schritt abrutschen; diese Achse braucht _Schritte_, um zu greifen, da vorzeitiger Abschluss ein Versagen zwischen Schritten ist. Sein **Anspruch** (wie viel es verlangt) setzt die **Vorarbeit** — „jedes geänderte Modell erfasst" erzwingt gründliche Arbeit, „eine Änderungsliste erzeugen" nicht — und diese Achse ist _nicht_ an Schritte gebunden: Sie kann auch einen Körper flacher Referenz binden, und genau so trägt ein Skill ohne Schritte trotzdem eine Vollständigkeitslatte („jede Regel angewandt"). Die stärksten Kriterien sind sowohl prüfbar als auch erschöpfend.

_Vermeiden_: Fertig-Bedingung, Ausstiegsbedingung, Stoppregel

### Vorarbeit

Die Arbeit, die ein Agent hinter den Kulissen innerhalb eines einzelnen Schritts leistet — Dateien lesen, die Codebase erkunden, Änderungen machen, sich zusammensuchen, was er braucht, statt es an den Nutzer abzuwälzen. Sie lebt unterhalb der Schrittstruktur: nie als eigener Schritt geschrieben, latent in der Formulierung, vom Agenten gesteuert und nicht vom Skill. Das schrittinterne Gegenstück zum schrittübergreifenden Zug der **Nach-Abschluss-Schritte**. Erhöht durch ein **Leitwort** (_umfassend_, _gründlich_) oder ein **Abschlusskriterium**, das erschöpfende Arbeit verlangt — einschließlich der Anspruchs-Achse, angewandt auf flache Referenz, was einen Skill aus flacher Referenz dazu treibt, alle seine Sprossen abzudecken. Wird dünn, wenn dieser Anspruch fehlt oder wenn **vorzeitiger Abschluss** den Schritt abschneidet.

_Vermeiden_: Umfang, Aufwand, Sorgfalt, Abdeckung

### Nach-Abschluss-Schritte

Die **Schritte**, die auf den aktuellen folgen. Sichtbar ziehen sie den Agenten vorwärts in den **vorzeitigen Abschluss** — je mehr er sieht, desto stärker der Zug; die Verteidigung besteht darin, sie zu verbergen, indem die Schrittfolge in zwei geteilt wird.

_Vermeiden_: Horizont, Nebel des Krieges, Vorausschau

### Vorzeitiger Abschluss

_Fehlermodus._ Den aktuellen Schritt beenden, bevor er wirklich getan ist, weil die Aufmerksamkeit des Agenten zum Fertigsein abrutscht statt zur Arbeit. Ein Versagen zwischen Schritten: Es braucht **Schritte**, um aufzutreten — ein Skill ohne Schritte, der früh aufhört, ist kein vorzeitiger Abschluss, sondern dünne **Vorarbeit** unter einem unerfüllten Anspruch. Ein Tauziehen zweier Kräfte: sichtbare **Nach-Abschluss-Schritte** (der Zug nach vorn) und die Klarheit des **Abschlusskriteriums** (der Widerstand — eine scharfe, prüfbare Latte hält; eine vage gibt nach). Unschärfe ist die notwendige Bedingung: Eine scharfe Grenze widersteht dem Zug, ganz gleich wie viele spätere Schritte sichtbar sind — ein Schritt, der nie hetzt, braucht keine Verteidigung. Zwei Hebel halten einen Schritt, der es doch tut, aber greif in dieser Reihenfolge: **schärfe zuerst die Grenze** — das ist lokal und billig. Nur wenn das Kriterium unauflösbar unscharf ist _und_ du die Hast tatsächlich beobachtest, **verbirg die späteren Schritte** — und Verbergen wirkt nur über eine echte Kontextgrenze hinweg (eine user-invoked Übergabe oder ein Subagenten-Auftrag; ein inline model-invoked Aufruf lässt die späteren Schritte im Kontext und räumt nichts weg). Eine Ursache dünner Vorarbeit, aber davon zu unterscheiden: Vorarbeit kann dünn sein, selbst wenn ein Schritt bis zum vollen Abschluss läuft.

_Vermeiden_: vorzeitiger Schluss, die Hast, Hetzen, Abkürzen

### Negation

_Fehlermodus._ Steuern über Verbote — dem Agenten sagen, was er _nicht_ tun soll —, was das verbotene Verhalten in den Kontext zieht und es _verfügbarer_ macht, nicht weniger. _Denk nicht an einen Elefanten_, und es gibt nur noch den Elefanten; _schreib niemals weitschweifige Kommentare_, und Weitschweifigkeit ist das Muster, das der Agent gerade gelesen hat. Die Verneinung ist ein schwacher Zusatz, den das stark aktivierte Konzept überrennt, sodass sich das Verbot halb als Anweisung liest, die Sache zu tun. Sein **Leitwort** ist der _Elefant_: alles, was ein Verbot in den Rahmen hineinbenennt. Kur: Prompte das **Positive** — beschreibe das Zielverhalten („schreib einzeilige Kommentare"), sodass das verbotene nie ausgesprochen wird. Ein Verbot verdient seinen Platz nur als harte Leitplanke für ein Verhalten, das du nicht positiv formulieren kannst; und selbst dann stell das positive Ziel daneben, damit die Aufmerksamkeit auf dem landet, was zu tun ist.

_Vermeiden_: ironischer Rückschlag, Nicht-Prompting, der rosa Elefant

## Zurückschneiden

Einen Skill schlank halten — jedes Mittel gepaart mit dem Versagen, das es heilt.

### Einzige Quelle der Wahrheit

Der Sollzustand, in dem jede Bedeutung an genau einer maßgeblichen Stelle lebt, sodass eine Änderung am Verhalten des Skills eine Änderung an einer Stelle ist. **Duplikation** ist ihre Verletzung.

_Vermeiden_: Zuhause, kanonischer Ort

### Duplikation

_Fehlermodus._ Dieselbe Bedeutung mit mehr als einer **einzigen Quelle der Wahrheit**. Das kostet Pflege (änderst du eine Stelle, musst du die anderen ändern), kostet Token und bläht die Prominenz auf — eine Bedeutung zu wiederholen gewichtet sie auf der Leiter über ihren echten Rang hinaus. Das versehentliche Gegenstück zum **Leitwort**, das die Aufmerksamkeit absichtlich erhöht, indem es ein Token wiederholt, nie die Bedeutung.

_Vermeiden_: Wiederholung, Redundanz

### Relevanz

Ob eine Zeile noch zu dem beiträgt, was der Skill tut — die Linse dafür, was bleibt. Eine Zeile verliert Relevanz entweder dadurch, dass sie nie zur Aufgabe beiträgt (bloße Ausführung, oder ein **Zweig**, der offengelegt werden sollte), oder dadurch, dass sie abgestanden wird: Sie veraltet, während sich das Verhalten oder die Welt ändert, die sie beschreibt. Kürzere Skills lassen sich leichter relevant halten, weil jede Zeile billiger zu prüfen ist. Zu unterscheiden von **No-op**: Relevanz fragt, ob eine Zeile zur Aufgabe beiträgt, nicht, ob sie Verhalten ändert.

_Vermeiden_: tragend, Veraltung, Aktualität

### Sediment

_Fehlermodus._ Schichten alten Inhalts, die sich in einem Skill absetzen und nie geräumt werden, weil Hinzufügen sicher und Entfernen riskant wirkt — sodass abgestandene und irrelevante Zeilen sich anhäufen und du dich hindurchbohren musst, um zu finden, was noch lebendig ist. Das Standardschicksal jedes Skills ohne Schnitt-Disziplin; die langsame Erosion der **Relevanz**, im Gegensatz zur wiederholten Bedeutung der **Duplikation**.

_Vermeiden_: Anlagerung, Aufblähung, Altlast, Fäulnis

### No-Op

_Fehlermodus._ Eine Anweisung, die nichts ändert, weil das Modell es ohnehin standardmäßig tut — du zahlst Last, um dem Agenten zu sagen, was er sowieso täte. Der Test: Ändert eine Zeile das Verhalten gegenüber dem Standard? Eine Zeile kann vollkommen **relevant** und trotzdem ein No-op sein. Dieselben Vorannahmen, die ein **Leitwort** gratis machen, machen ein No-op wertlos.

Ein Leitwort ist eine _Technik_; No-Op ist ein _Urteil_ über eine Zeile — und sie kreuzen sich. Ein Leitwort, das zu schwach ist, um den Standard zu schlagen, ist ein No-op (_sei gründlich_, wo der Agent schon recht gründlich ist), und die Lösung ist ein stärkeres Wort, das das Urteil besteht (_unerbittlich_), keine andere Technik. Der No-Op-Test — ändert es das Verhalten gegenüber dem Standard? — ist damit auch der Maßstab dafür, ob ein Leitwort seine Wiederholungen verdient. Das ist modellrelativ, nicht leserrelativ: Zwei Menschen, die sich streiten, ob eine Zeile ein No-op ist, streiten über den Standard und klären es, indem sie den Skill laufen lassen, nicht durch Debatte.

_Vermeiden_: redundante Anweisung, Selbstverständliches wiederholen, Breittreten
