---
name: codebase-design-de
description: Gemeinsames Vokabular für den Entwurf tiefer Module (deep modules). Nutze diesen Skill, wenn die Schnittstelle eines Moduls entworfen oder verbessert werden soll, wenn Gelegenheiten zum Vertiefen gesucht werden, wenn zu entscheiden ist, wo eine Naht (seam) liegt, wenn Code testbarer oder für KI navigierbarer werden soll, oder wenn ein anderer Skill das Deep-Module-Vokabular braucht.
---

# Codebase Design

Entwirf **tiefe Module**: viel Verhalten hinter einer kleinen Schnittstelle, platziert an einer sauberen Naht, testbar durch genau diese Schnittstelle. Nutze diese Sprache und diese Prinzipien überall dort, wo Code entworfen oder umgebaut wird. Das Ziel: Hebelwirkung für Aufrufer, Lokalität für Maintainer, Testbarkeit für alle.

## Glossar

Nutze diese Begriffe exakt — ersetze sie nicht durch „Komponente", „Service", „API" oder „Grenze". Konsistente Sprache ist der ganze Punkt.

**Modul** — alles, was eine Schnittstelle und eine Implementierung hat. Bewusst maßstabsunabhängig: eine Funktion, eine Klasse, ein Paket oder ein schichtenübergreifender Slice. _Vermeiden_: Unit, Komponente, Service.

**Schnittstelle** — alles, was ein Aufrufer wissen muss, um das Modul korrekt zu benutzen: die Typsignatur, aber auch Invarianten, Reihenfolge-Bedingungen, Fehlermodi, nötige Konfiguration und Performance-Eigenschaften. _Vermeiden_: API, Signatur (zu eng — sie meinen nur die Oberfläche auf Typ-Ebene).

**Implementierung** — was in einem Modul steckt, sein Code-Körper. Zu unterscheiden vom **Adapter**: Eine Sache kann ein kleiner Adapter mit großer Implementierung sein (ein Postgres-Repository) oder ein großer Adapter mit kleiner Implementierung (ein In-Memory-Fake). Greife zu „Adapter", wenn die Naht das Thema ist; sonst zu „Implementierung".

**Tiefe** — Hebelwirkung an der Schnittstelle: wie viel Verhalten ein Aufrufer (oder ein Test) auslösen kann pro Einheit Schnittstelle, die er lernen muss. Ein Modul ist **tief**, wenn viel Verhalten hinter einer kleinen Schnittstelle sitzt, und **flach**, wenn die Schnittstelle fast so komplex ist wie die Implementierung.

**Naht** _(engl. seam, nach Michael Feathers)_ — eine Stelle, an der du Verhalten ändern kannst, ohne an dieser Stelle zu editieren; der *Ort*, an dem die Schnittstelle eines Moduls liegt. Wo die Naht liegt, ist eine eigene Entwurfsentscheidung — getrennt davon, was dahinter kommt. _Vermeiden_: Grenze (überladen durch den Bounded Context aus DDD).

**Adapter** — eine konkrete Sache, die eine Schnittstelle an einer Naht erfüllt. Beschreibt die *Rolle* (welchen Platz sie ausfüllt), nicht die Substanz (was drin steckt).

**Hebelwirkung** — was Aufrufer aus Tiefe gewinnen: mehr Fähigkeit pro Einheit Schnittstelle, die sie lernen. Eine Implementierung zahlt sich über N Aufrufstellen und M Tests aus.

**Lokalität** — was Maintainer aus Tiefe gewinnen: Änderungen, Bugs, Wissen und Verifikation konzentrieren sich an einer Stelle, statt sich über die Aufrufer zu verteilen. Einmal reparieren, überall repariert.

## Tief vs. flach

**Tiefes Modul** = kleine Schnittstelle + viel Implementierung:

```
┌─────────────────────┐
│  Kleine Schnittst.  │  ← Wenige Methoden, einfache Parameter
├─────────────────────┤
│                     │
│ Tiefe Implementier. │  ← Komplexe Logik verborgen
│                     │
└─────────────────────┘
```

**Flaches Modul** = große Schnittstelle + wenig Implementierung (vermeiden):

```
┌─────────────────────────────────┐
│      Große Schnittstelle        │  ← Viele Methoden, komplexe Parameter
├─────────────────────────────────┤
│  Dünne Implementierung          │  ← Reicht nur durch
└─────────────────────────────────┘
```

Frage beim Entwurf einer Schnittstelle:

- Kann ich die Zahl der Methoden reduzieren?
- Kann ich die Parameter vereinfachen?
- Kann ich mehr Komplexität nach innen verbergen?

## Prinzipien

- **Tiefe ist eine Eigenschaft der Schnittstelle, nicht der Implementierung.** Ein tiefes Modul darf intern aus kleinen, mockbaren, austauschbaren Teilen bestehen — die sind nur nicht Teil der Schnittstelle. Ein Modul kann **interne Nähte** haben (privat zu seiner Implementierung, genutzt von seinen eigenen Tests) und zusätzlich die **externe Naht** an seiner Schnittstelle.
- **Der Löschtest.** Stell dir vor, du löschst das Modul. Verschwindet damit Komplexität, war es ein Durchreicher. Taucht die Komplexität bei N Aufrufern wieder auf, hat es sich verdient.
- **Die Schnittstelle ist die Testoberfläche.** Aufrufer und Tests überqueren dieselbe Naht. Wenn du *hinter* der Schnittstelle testen willst, hat das Modul wahrscheinlich die falsche Form.
- **Ein Adapter bedeutet eine hypothetische Naht. Zwei Adapter bedeuten eine echte.** Führe keine Naht ein, solange nicht wirklich etwas über sie hinweg variiert.

## Auf Testbarkeit hin entwerfen

Gute Schnittstellen machen Testen selbstverständlich:

1. **Nimm Abhängigkeiten entgegen, erzeuge sie nicht.**

   ```typescript
   // Testbar
   function processOrder(order, paymentGateway) {}

   // Schwer zu testen
   function processOrder(order) {
     const gateway = new StripeGateway();
   }
   ```

2. **Gib Ergebnisse zurück, statt Seiteneffekte zu erzeugen.**

   ```typescript
   // Testbar
   function calculateDiscount(cart): Discount {}

   // Schwer zu testen
   function applyDiscount(cart): void {
     cart.total -= discount;
   }
   ```

3. **Kleine Oberfläche.** Weniger Methoden = weniger nötige Tests. Weniger Parameter = einfacheres Test-Setup.

## Beziehungen

- Ein **Modul** hat genau eine **Schnittstelle** (die Oberfläche, die es Aufrufern und Tests zeigt).
- **Tiefe** ist eine Eigenschaft eines **Moduls**, gemessen an seiner **Schnittstelle**.
- Eine **Naht** ist der Ort, an dem die **Schnittstelle** eines **Moduls** liegt.
- Ein **Adapter** sitzt an einer **Naht** und erfüllt die **Schnittstelle**.
- **Tiefe** erzeugt **Hebelwirkung** für Aufrufer und **Lokalität** für Maintainer.

## Verworfene Deutungen

- **Tiefe als Verhältnis von Implementierungszeilen zu Schnittstellenzeilen** (Ousterhout): belohnt aufgeblähte Implementierungen. Wir nutzen stattdessen Tiefe-als-Hebelwirkung.
- **„Schnittstelle" als das TypeScript-Schlüsselwort `interface` oder die öffentlichen Methoden einer Klasse**: zu eng — Schnittstelle meint hier jede Tatsache, die ein Aufrufer kennen muss.
- **„Grenze"**: überladen durch den Bounded Context aus DDD. Sag **Naht** oder **Schnittstelle**.

## Tiefer einsteigen

- **Ein Cluster vertiefen, gegeben seine Abhängigkeiten** — siehe [DEEPENING.md](DEEPENING.md): Abhängigkeitskategorien, Naht-Disziplin und Ersetzen-statt-Schichten beim Testen.
- **Alternative Schnittstellen erkunden** — siehe [DESIGN-IT-TWICE.md](DESIGN-IT-TWICE.md): parallele Sub-Agenten aufsetzen, die die Schnittstelle auf mehrere radikal verschiedene Arten entwerfen, und dann nach Tiefe, Lokalität und Naht-Platzierung vergleichen.
