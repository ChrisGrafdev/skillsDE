# Vertiefen

Wie du ein Cluster flacher Module sicher vertiefst, gegeben seine Abhängigkeiten. Setzt das Vokabular aus [SKILL.md](SKILL.md) voraus — **Modul**, **Schnittstelle**, **Naht**, **Adapter**.

## Abhängigkeitskategorien

Wenn du einen Kandidaten zum Vertiefen bewertest, klassifiziere seine Abhängigkeiten. Die Kategorie bestimmt, wie das vertiefte Modul über seine Naht hinweg getestet wird.

### 1. In-Process

Reine Berechnung, Zustand im Speicher, kein I/O. Immer vertiefbar — führe die Module zusammen und teste direkt durch die neue Schnittstelle. Kein Adapter nötig.

### 2. Lokal ersetzbar

Abhängigkeiten, für die es lokale Test-Stellvertreter gibt (PGLite für Postgres, ein In-Memory-Dateisystem). Vertiefbar, sofern der Stellvertreter existiert. Das vertiefte Modul wird mit dem Stellvertreter getestet, der in der Test-Suite läuft. Die Naht ist intern; kein Port an der externen Schnittstelle des Moduls.

### 3. Entfernt, aber eigen (Ports & Adapters)

Eigene Services jenseits einer Netzwerkgrenze (Microservices, interne APIs). Definiere einen **Port** (Schnittstelle) an der Naht. Das tiefe Modul besitzt die Logik; der Transport wird als **Adapter** injiziert. Tests nutzen einen In-Memory-Adapter. Produktion nutzt einen HTTP-/gRPC-/Queue-Adapter.

Form der Empfehlung: *„Definiere einen Port an der Naht, implementiere einen HTTP-Adapter für die Produktion und einen In-Memory-Adapter für Tests, damit die Logik in einem tiefen Modul sitzt, obwohl sie über ein Netzwerk verteilt deployt wird."*

### 4. Echt extern (Mock)

Drittanbieter-Services (Stripe, Twilio usw.), die du nicht kontrollierst. Das vertiefte Modul nimmt die externe Abhängigkeit als injizierten Port entgegen; Tests liefern einen Mock-Adapter.

## Naht-Disziplin

- **Ein Adapter bedeutet eine hypothetische Naht. Zwei Adapter bedeuten eine echte.** Führe keinen Port ein, solange nicht mindestens zwei Adapter gerechtfertigt sind (typischerweise Produktion + Test). Eine Naht mit nur einem Adapter ist bloß Indirektion.
- **Interne vs. externe Nähte.** Ein tiefes Modul kann interne Nähte haben (privat zu seiner Implementierung, genutzt von seinen eigenen Tests) und zusätzlich die externe Naht an seiner Schnittstelle. Lege interne Nähte nicht über die Schnittstelle offen, nur weil Tests sie benutzen.

## Teststrategie: ersetzen, nicht schichten

- Alte Unit-Tests auf flachen Modulen werden zu Ballast, sobald Tests an der Schnittstelle des vertieften Moduls existieren — lösche sie.
- Schreibe neue Tests an der Schnittstelle des vertieften Moduls. Die **Schnittstelle ist die Testoberfläche**.
- Tests prüfen beobachtbare Ergebnisse durch die Schnittstelle, nicht internen Zustand.
- Tests sollen interne Refactorings überleben — sie beschreiben Verhalten, nicht Implementierung. Muss ein Test sich ändern, wenn sich die Implementierung ändert, testet er hinter der Schnittstelle.
