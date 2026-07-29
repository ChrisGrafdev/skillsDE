---
name: tdd-de
description: Testgetriebene Entwicklung (Test-Driven Development, TDD). Nutze diesen Skill, wenn Features gebaut oder Bugs test-first behoben werden sollen, wenn „red-green-refactor" oder „Rot-Grün-Refactor" fällt, oder wenn Integrationstests gewünscht sind.
---

# Testgetriebene Entwicklung

TDD ist die Rot-→-Grün-Schleife. Dieser Skill ist die Referenz, die dafür sorgt, dass diese Schleife Tests hervorbringt, die es wert sind, behalten zu werden: was ein guter Test ist, wo Tests hingehören, die Anti-Muster und die Regeln der Schleife. Jeder Abschnitt gilt in jedem Zyklus — zieh sie vor und während der Schleife heran, nicht danach.

Lies beim Erkunden der Codebase `CONTEXT.md` (falls vorhanden), damit Testnamen und Schnittstellen-Vokabular zur Domänensprache des Projekts passen, und respektiere die ADRs in dem Bereich, den du anfasst.

## Was ein guter Test ist

Tests prüfen Verhalten durch öffentliche Schnittstellen, nicht Implementierungsdetails. Der Code darf sich vollständig ändern; die Tests sollen es nicht. Ein guter Test liest sich wie eine Spezifikation — „Nutzer kann mit gültigem Warenkorb auschecken" sagt dir exakt, welche Fähigkeit existiert — und überlebt Refactorings, weil er sich nicht für die innere Struktur interessiert.

Beispiele siehe [tests.md](tests.md), Richtlinien zum Mocken siehe [mocking.md](mocking.md).

## Nähte — wo Tests hingehören

Eine **Naht** (engl. _seam_) ist die öffentliche Grenze, an der du testest: die Schnittstelle, an der du Verhalten beobachtest, ohne hineinzugreifen. Tests leben an Nähten, niemals gegen Interna.

**Teste nur an vorab vereinbarten Nähten.** Bevor du irgendeinen Test schreibst, halte die zu testenden Nähte fest und lass sie dir vom Nutzer bestätigen. An einer unbestätigten Naht wird kein Test geschrieben. Du kannst nicht alles testen — die Nähte vorab zu vereinbaren ist der Weg, damit der Testaufwand auf den kritischen Pfaden und der komplexen Logik landet statt auf jedem Randfall.

Frage: „Was ist die öffentliche Schnittstelle, und welche Nähte sollten wir testen?"

## Anti-Muster

- **An die Implementierung gekoppelt** — mockt interne Mitspieler, testet private Methoden oder prüft über einen Seitenkanal (Datenbankabfrage statt Nutzung der Schnittstelle). Das Erkennungszeichen: Der Test bricht beim Refactoring, obwohl sich das Verhalten nicht geändert hat.
- **Tautologisch** — die Zusicherung berechnet den erwarteten Wert genauso, wie der Code es tut (`expect(add(a, b)).toBe(a + b)`, ein von Hand nach derselben Regel abgeleiteter Snapshot, eine Konstante, die gegen sich selbst geprüft wird). Der Test besteht dann per Konstruktion und kann dem Code nie widersprechen. Erwartete Werte müssen aus einer unabhängigen Quelle der Wahrheit stammen — einem bekannt guten Literal, einem durchgerechneten Beispiel, der Spec.
- **Horizontales Slicing** — erst alle Tests schreiben, dann die ganze Implementierung. Tests am Stück prüfen _vorgestelltes_ Verhalten: Du testest die _Form_ der Dinge statt nutzersichtbares Verhalten, die Tests werden unempfindlich gegen echte Änderungen, und du legst dich auf eine Teststruktur fest, bevor du die Implementierung verstanden hast. Arbeite stattdessen in **vertikalen Slices** — ein Test → eine Implementierung → wiederholen, jeder Test ein **Tracer Bullet**, das auf das reagiert, was der letzte Zyklus gelehrt hat.

## Regeln der Schleife

- **Rot vor Grün.** Schreib zuerst den fehlschlagenden Test, dann nur so viel Code, wie ihn bestehen lässt. Nimm keine künftigen Tests vorweg und füge keine spekulativen Features hinzu.
- **Ein Slice nach dem anderen.** Eine Naht, ein Test, eine minimale Implementierung pro Zyklus.
- **Refactoring ist nicht Teil der Schleife.** Es gehört in die Review-Phase (siehe Skill `code-review-de`), nicht in den Rot-→-Grün-Implementierungszyklus.
