---
name: prototype-de
description: Baut einen Wegwerf-Prototyp, um eine Entwurfsfrage zu beantworten. Nutze diesen Skill, wenn geprüft werden soll, ob sich ein Zustandsmodell oder eine Logik richtig anfühlt, oder wenn erkundet werden soll, wie eine UI aussehen sollte.
---

# Prototype

Ein Prototyp ist **Wegwerf-Code, der eine Frage beantwortet**. Die Frage bestimmt die Form.

## Wähle einen Zweig

Bestimme, welche Frage beantwortet wird — aus dem Prompt des Nutzers, aus dem umgebenden Code, oder indem du nachfragst, sofern der Nutzer da ist:

- **„Fühlt sich diese Logik / dieses Zustandsmodell richtig an?"** → [LOGIC.md](LOGIC.md). Bau eine winzige interaktive Terminal-App, die die Zustandsmaschine durch Fälle treibt, die sich auf dem Papier schlecht durchdenken lassen.
- **„Wie sollte das aussehen?"** → [UI.md](UI.md). Erzeuge mehrere radikal verschiedene UI-Varianten auf einer einzigen Route, umschaltbar über einen URL-Suchparameter und eine schwebende Leiste am unteren Rand.

Die beiden Zweige erzeugen sehr verschiedene Artefakte — hier falsch abzubiegen verschwendet den ganzen Prototyp. Ist die Frage wirklich mehrdeutig und der Nutzer nicht erreichbar, nimm den Zweig, der besser zum umgebenden Code passt (ein Backend-Modul → Logik; eine Seite oder Komponente → UI), und nenne die Annahme oben im Prototyp.

## Regeln, die für beide gelten

1. **Von Tag eins an zum Wegwerfen — und klar als solcher gekennzeichnet.** Leg den Prototyp-Code nah an die Stelle, an der er tatsächlich gebraucht wird (neben das Modul oder die Seite, für die er prototypt), damit der Kontext offensichtlich ist — benenne ihn aber so, dass ein flüchtiger Leser sieht: Prototyp, nicht Produktion. Halte dich bei Wegwerf-UI-Routen an die Routing-Konvention, die das Projekt bereits nutzt; erfinde keine neue Struktur auf oberster Ebene.
2. **Ein Befehl zum Starten.** Was immer der bestehende Task-Runner des Projekts hergibt — `pnpm <name>`, `python <pfad>`, `bun <pfad>` usw. Der Nutzer muss ihn starten können, ohne nachzudenken.
3. **Standardmäßig keine Persistenz.** Zustand lebt im Speicher. Persistenz ist das, was der Prototyp _prüft_, nicht etwas, worauf er sich stützen sollte. Geht es in der Frage ausdrücklich um eine Datenbank, nimm eine Wegwerf-DB oder eine lokale Datei mit einem klaren Namen wie „PROTOTYP — bitte löschen".
4. **Lass den Feinschliff weg.** Keine Tests, keine Fehlerbehandlung über das hinaus, was den Prototyp _lauffähig_ macht, keine Abstraktionen. Der Punkt ist, schnell etwas zu lernen.
5. **Mach den Zustand sichtbar.** Gib nach jeder Aktion (Logik) bzw. bei jedem Variantenwechsel (UI) den gesamten relevanten Zustand aus oder rendere ihn, damit der Nutzer sieht, was sich geändert hat.
6. **Halte ihn am Ende fest.** Überführe jede bestätigte Entscheidung in den echten Code und sichere dann den Prototyp selbst als **Primärquelle**: Committe ihn auf einen Wegwerf-Branch außerhalb von main und hinterlasse am Implementierungs-Issue einen Verweis auf diesen Branch. Halte auch die Antwort fest — das Urteil und die Frage, die es geklärt hat — im Issue oder in einem Commit. Der main-Branch behält nur die bestätigte Entscheidung.
