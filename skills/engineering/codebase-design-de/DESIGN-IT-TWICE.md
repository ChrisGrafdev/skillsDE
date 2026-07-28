# Design It Twice

Wenn alternative Schnittstellen für einen gewählten Vertiefungs-Kandidaten erkundet werden sollen, nutze dieses Muster mit parallelen Sub-Agenten. Basiert auf „Design It Twice" (Ousterhout) — deine erste Idee ist selten die beste.

Nutzt das Vokabular aus [SKILL.md](SKILL.md) — **Modul**, **Schnittstelle**, **Naht**, **Adapter**, **Hebelwirkung**.

## Ablauf

### 1. Den Problemraum aufspannen

Bevor du Sub-Agenten startest, schreibe eine an den Nutzer gerichtete Erklärung des Problemraums für den gewählten Kandidaten:

- Die Bedingungen, die jede neue Schnittstelle erfüllen müsste
- Die Abhängigkeiten, auf die sie sich stützen würde, und in welche Kategorie sie fallen (siehe [DEEPENING.md](DEEPENING.md))
- Eine grobe, illustrierende Code-Skizze, um die Bedingungen zu erden — kein Vorschlag, nur ein Weg, sie konkret zu machen

Zeige das dem Nutzer und gehe dann sofort zu Schritt 2 über. Der Nutzer liest und denkt, während die Sub-Agenten parallel arbeiten.

### 2. Sub-Agenten starten

Starte 3 oder mehr Sub-Agenten parallel über das Agent-Tool. Jeder muss eine **radikal andere** Schnittstelle für das vertiefte Modul liefern.

Gib jedem Sub-Agenten ein eigenes technisches Briefing (Dateipfade, Kopplungsdetails, Abhängigkeitskategorie aus [DEEPENING.md](DEEPENING.md), was hinter der Naht sitzt). Das Briefing ist unabhängig von der nutzergerichteten Problemraum-Erklärung aus Schritt 1. Gib jedem Agenten eine andere Entwurfsvorgabe:

- Agent 1: „Minimiere die Schnittstelle — ziele auf höchstens 1–3 Einstiegspunkte. Maximiere die Hebelwirkung pro Einstiegspunkt."
- Agent 2: „Maximiere Flexibilität — unterstütze viele Anwendungsfälle und Erweiterbarkeit."
- Agent 3: „Optimiere für den häufigsten Aufrufer — mach den Standardfall trivial."
- Agent 4 (falls zutreffend): „Entwirf um Ports & Adapters herum für Abhängigkeiten über die Naht hinweg."

Nimm sowohl das Vokabular aus [SKILL.md](SKILL.md) als auch das aus `CONTEXT.md` ins Briefing auf, damit jeder Sub-Agent die Dinge konsistent mit der Architektursprache und der Domänensprache des Projekts benennt.

Jeder Sub-Agent liefert:

1. Schnittstelle (Typen, Methoden, Parameter — dazu Invarianten, Reihenfolge, Fehlermodi)
2. Nutzungsbeispiel, das zeigt, wie Aufrufer sie verwenden
3. Was die Implementierung hinter der Naht verbirgt
4. Abhängigkeitsstrategie und Adapter (siehe [DEEPENING.md](DEEPENING.md))
5. Abwägungen — wo die Hebelwirkung hoch ist und wo sie dünn wird

### 3. Vorstellen und vergleichen

Stelle die Entwürfe nacheinander vor, damit der Nutzer jeden aufnehmen kann, und vergleiche sie danach in Prosa. Stelle sie gegenüber nach **Tiefe** (Hebelwirkung an der Schnittstelle), **Lokalität** (wo sich Änderung konzentriert) und **Naht-Platzierung**.

Gib nach dem Vergleich deine eigene Empfehlung ab: welcher Entwurf deiner Ansicht nach der stärkste ist und warum. Wenn sich Elemente verschiedener Entwürfe gut kombinieren ließen, schlage einen Hybrid vor. Bezieh Position — der Nutzer will eine klare Einschätzung, keine Speisekarte.
