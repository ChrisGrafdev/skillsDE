---
name: ask-matt-de
description: Frag nach, welcher Skill oder Ablauf zu deiner Lage passt. Ein Router über die Skills in diesem Repo.
disable-model-invocation: true
---

# Ask Matt

Du erinnerst dich nicht an jeden Skill — also frag.

Ein **Ablauf** ist ein Pfad durch die Skills. Die meisten Pfade laufen entlang eines **Hauptablaufs**, und zwei **Auffahrten** münden darauf ein. Alles Übrige steht für sich oder ist eine Vokabularschicht, die darunter läuft.

## Der Hauptablauf: Idee → Ausliefern

Die Route, die die meiste Arbeit nimmt. Du hast eine Idee und willst sie gebaut haben.

1. **`/grill-with-docs-de`** — die Idee per Interview schärfen. Fang hier an, wenn du **eine Codebase hast**: Der Skill ist zustandsbehaftet und behält, was er lernt, in `CONTEXT.md` und ADRs. (Keine Codebase? Nimm `/grill-me-de` — siehe Für sich stehend. Beide führen dasselbe Grundelement `/grilling-de` aus; `grill-with-docs-de` ist das, was eine Papierspur hinterlässt.)
2. **Verzweigung — lässt sich jede Frage im Gespräch klären?** Braucht eine Frage eine lauffähige Antwort (Zustand, Geschäftslogik, eine UI, die man sehen muss), nimm den Umweg über einen Prototyp, in beide Richtungen überbrückt durch **`/handoff-de`** (siehe Sitzungen überbrücken):
   - **`/handoff-de`** hinaus, dann eine frische Sitzung gegen diese Datei öffnen,
   - **`/prototype-de`**, um die Frage mit Wegwerf-Code zu beantworten,
   - **`/handoff-de`** zurück mit dem Gelernten, und aus dem ursprünglichen Ideen-Strang darauf verweisen.
3. **Verzweigung — ist das ein Bau über mehrere Sitzungen?**
   - **Ja** → **`/to-spec-de`** (den Strang in eine Spec verwandeln), dann **`/to-tickets-de`**, um ihn in Tracer-Bullet-Tickets zu zerlegen, von denen jedes seine **blockierenden Kanten** deklariert. Auf einem lokalen Tracker ist das eine Datei pro Ticket unter `.scratch/<feature>/issues/`, von Hand blockerzuerst abgearbeitet; auf einem echten Tracker werden die Kanten zu nativen Blocking-Verknüpfungen, sodass jedes Ticket greifbar ist, dessen Blocker erledigt sind — starte **`/implement-de`** pro Ticket und **leere den Kontext zwischen den Tickets**.
   - **Nein** → **`/implement-de`** direkt hier, im selben Kontextfenster.

   In beiden Fällen baut **`/implement-de`** jedes Issue, indem es intern **`/tdd-de`** treibt — ein Rot-Grün-Slice nach dem anderen — und schließt ab, indem es **`/code-review-de`** ausführt, ein Review des Diffs entlang zweier Achsen (Standards + Spec), bevor committet wird. Greif zu **`/tdd-de`** allein, wenn du nur ein konkretes Verhalten test-first bauen willst, ohne volle Spec, und zu **`/code-review-de`** allein, wann immer du einen Branch oder PR gegen einen festen Punkt prüfen willst.

### Kontext-Hygiene

Halte die Schritte 1–3 in **einem ununterbrochenen Kontextfenster** — nicht komprimieren, nicht leeren, bis `/to-tickets-de` durch ist —, damit Grilling, Spec und Tickets alle auf demselben Denken aufbauen. Jedes `/implement-de` startet danach frisch und arbeitet vom Ticket aus.

Die Grenze dafür ist die **[Smart Zone](https://www.aihero.dev/ai-coding-dictionary/smart-zone)**: das Fenster (~120k Token bei aktuellen Modellen), innerhalb dessen das Modell noch scharf denkt. Nähert sich eine Sitzung ihm vor `/to-tickets-de`, dräng nicht angeschlagen weiter — mach `/handoff-de` und setz in einem frischen Strang fort.

## Auffahrten

Eine Ausgangslage, die Arbeit erzeugt und dann auf den Hauptablauf einmündet.

- **Bugs und Anfragen stapeln sich** → **`/triage-de`**. Der Skill bewegt Issues durch die Triage-Rollen und erzeugt agentenbereite Issues, die **`/implement-de`** später aufgreift.

  Triage ist nur für Issues, **die du nicht selbst erzeugt hast** — Fehlermeldungen, eingehende Feature-Wünsche, alles, was roh hereinkommt. Tickets, die `/to-tickets-de` erzeugt hat, sind bereits agentenbereit — **triagiere sie also nicht**.

- **Etwas ist kaputt** → **`/diagnosing-bugs-de`**. Für die harten Fälle: der Bug, der dem ersten Blick standhält, das sporadische Flackern, die Regression, die sich zwischen zwei bekannt guten Zuständen eingeschlichen hat. Der Skill weigert sich zu theoretisieren, bevor er eine **enge Feedback-Schleife** hat — einen Befehl, der bei *diesem* Bug bereits rot wird — und behebt ihn dann mit einem Regressionstest. Seine Nachbetrachtung übergibt an **`/improve-codebase-architecture-de`**, wenn der eigentliche Befund lautet, dass es keine gute Naht gibt, um den Bug festzunageln.

- **Ein riesiges, nebliges Vorhaben — ein Greenfield-Projekt oder ein großer Feature-Bau, zu groß für eine Sitzung** → **`/wayfinder-de`**, der kognitiv anspruchsvollste Ablauf hier. Wenn der Weg von hier zum Ziel noch nicht sichtbar ist, kartiert er eine **gemeinsame Map** von **Entscheidungs-Tickets** im Issue-Tracker und löst sie eines nach dem anderen auf — er erzeugt **Entscheidungen, keine Lieferergebnisse** —, bis der Nebel zurückgedrängt und der Weg klar ist. Wo **`/grill-with-docs-de`** eine Idee schärft, die du in einer Sitzung halten kannst, ist Wayfinder für die Idee, die du nicht halten kannst — und er ist langsamer und dichter, heb ihn also genau dafür auf, nie für ein sauber umrissenes Feature.

  Ist die Map gelichtet, **übergibt er, er baut nicht**: Münde bei **`/to-spec-de`** auf den Hauptablauf ein, das die verlinkten Entscheidungen der Map zu einem baubaren Plan zusammenfaltet, dann wie üblich `/to-tickets-de` und `/implement-de`. Die Map direkt in `/implement-de` zu schleifen überspringt dieses Zusammenfalten und wirft das verlinkte Detail weg — geh nur dann direkt zu `/implement-de`, wenn sich das Vorhaben als wirklich klein herausgestellt hat.

## Gesundheit der Codebase

Keine Feature-Arbeit — Instandhaltung.

- **`/improve-codebase-architecture-de`** — führ das aus, wann immer du einen freien Moment hast, um die Codebase gut bearbeitbar für Agenten zu halten. Der Skill fördert **Gelegenheiten zum Vertiefen** zutage; eine davon auszuwählen _erzeugt eine Idee_, die du bei `/grill-with-docs-de` in den Hauptablauf tragen kannst. Er ist die Erhebung, die die Kandidaten findet; **`/codebase-design-de`** (unten) ist die Werkbank, auf der du den gewählten entwirfst.

## Vokabular darunter

Zwei model-invoked Referenzen, die *unter* den anderen Skills laufen — jede die einzige Quelle der Wahrheit für ihr Vokabular. Greif direkt zu ihnen, wenn die **Wörter** das Problem sind und nicht der Prozess; oder lass die Skills darüber sie hereinziehen.

- **`/domain-modeling-de`** — die *Domänen*-Sprache des Projekts schärfen: einen unscharfen Begriff hinterfragen, ein überladenes Wort auflösen („Konto", das drei Aufgaben erfüllt), eine schwer umkehrbare Entscheidung als ADR festhalten. Das ist die aktive Disziplin, die `/grill-with-docs-de` antreibt, um `CONTEXT.md` als sauberes Glossar zu halten.
- **`/codebase-design-de`** — das Deep-Module-Vokabular (Modul, Schnittstelle, Tiefe, Naht, Adapter, Hebelwirkung, Lokalität) für den Entwurf der *Form* eines Moduls: viel Verhalten hinter einer kleinen Schnittstelle an einer sauberen Naht. `/tdd-de` und `/improve-codebase-architecture-de` sprechen es beide.

## Sitzungen überbrücken

- **`/handoff-de`** — wenn ein Strang voll ist oder du abzweigen musst (z. B. in eine `/prototype-de`-Sitzung), verdichtet dieser Skill das Gespräch in eine Markdown-Datei. Du machst nicht an Ort und Stelle weiter — du **öffnest eine neue Sitzung und verweist auf diese Datei**, um den Kontext hinüberzutragen. Es ist die Brücke zwischen Kontextfenstern, in beide Richtungen. Nimm es, wenn du eine **frische Sitzung** willst, aber das **laufende Gespräch bewahren** musst.
- **`/compact`** (eingebaut) — bleib im **selben Gespräch** und lass die früheren Züge zusammenfassen. Nimm es an **bewussten Übergängen zwischen Phasen**, wenn dir der wörtliche Verlauf nicht fehlt. Komprimiere nicht mitten in einer Phase — der Agent kann dabei die Orientierung verlieren. `/handoff-de` verzweigt; `/compact` setzt fort.

## Für sich stehend

Ganz abseits des Hauptablaufs.

- **`/grill-me-de`** — dasselbe unerbittliche Interview wie `/grill-with-docs-de`, aber für den Fall, dass du **keine Codebase** hast. Zustandslos: Es speichert nichts lokal und baut keine `CONTEXT.md`. Greif dazu, um jeden Plan oder Entwurf zu schärfen, der nicht in einem Repo lebt.
- **`/prototype-de`** — ein kleines Wegwerf-Programm, das eine Entwurfsfrage beantwortet: Fühlt sich dieses Zustandsmodell richtig an, oder wie sollte diese UI aussehen? Von Tag eins an zum Wegwerfen — behalte die Antwort, lösche den Code. Es ist der Umweg in Schritt 2 des Hauptablaufs, aber greif jederzeit dazu, wenn sich eine Entwurfsfrage auf dem Papier schwer klären lässt.
- **`/research-de`** — delegiere die Lesearbeit an einen **Hintergrund-Agenten**: Er untersucht eine Frage anhand von **Primärquellen** und hinterlässt eine Markdown-Datei mit Quellenangaben im Repo. Arbeite weiter, während er liest. Die Datei, die dabei entsteht, ist etwas, das du bei `/grill-with-docs-de` *in* den Hauptablauf trägst — Recherche speist das Denken, sie ersetzt es nicht.
- **`/resolving-merge-conflicts-de`** — steckst du in einem laufenden git-Merge oder -Rebase fest, arbeitet dieser Skill die Konflikte Hunk für Hunk ab. Er löst nach **Absicht** auf, nicht nach Text: Jede Seite wird zu ihrer Primärquelle zurückverfolgt (Commit, PR, Issue), beide Absichten bleiben erhalten, wo sie vereinbar sind. Er bricht nie mit `--abort` ab, sondern bringt die Operation zu Ende.
- **`/teach-de`** — ein Konzept über mehrere Sitzungen lernen, mit dem aktuellen Verzeichnis als zustandsbehaftetem Arbeitsbereich.
- **`/writing-great-skills-de`** — Referenz dafür, Skills gut zu schreiben und zu überarbeiten.

## Voraussetzung

**`/setup-matt-pocock-skills-de`** — vor deinem ersten Engineering-Ablauf ausführen, um Issue-Tracker, Triage-Labels und Doku-Layout zu konfigurieren, die die anderen Skills voraussetzen. Eigene Issue-Tracker funktionieren ebenfalls.
