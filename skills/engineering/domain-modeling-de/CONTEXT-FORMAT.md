# Format von CONTEXT.md

## Aufbau

```md
# {Name des Kontexts}

{Ein bis zwei Sätze dazu, was dieser Kontext ist und warum es ihn gibt.}

## Sprache

**Bestellung**:
{Ein bis zwei Sätze zur Beschreibung des Begriffs}
_Vermeiden_: Kauf, Transaktion

**Rechnung**:
Eine Zahlungsaufforderung, die nach der Lieferung an einen Kunden geht.
_Vermeiden_: Beleg, Zahlungsanfrage

**Kunde**:
Eine Person oder Organisation, die Bestellungen aufgibt.
_Vermeiden_: Klient, Käufer, Konto
```

## Regeln

- **Bezieh Position.** Gibt es mehrere Wörter für dasselbe Konzept, nimm das beste und führe die übrigen unter `_Vermeiden_` auf.
- **Halte Definitionen knapp.** Höchstens ein bis zwei Sätze. Definiere, was etwas IST, nicht was es tut.
- **Nimm nur Begriffe auf, die für den Kontext dieses Projekts spezifisch sind.** Allgemeine Programmierkonzepte (Timeouts, Fehlertypen, Utility-Muster) gehören nicht hinein, auch wenn das Projekt sie ausgiebig nutzt. Frage vor dem Aufnehmen: Ist das ein Konzept, das es nur in diesem Kontext gibt, oder ein allgemeines Programmierkonzept? Nur Ersteres gehört hinein.
- **Gruppiere Begriffe unter Zwischenüberschriften**, wenn sich natürliche Cluster bilden. Gehören alle Begriffe zu einem zusammenhängenden Bereich, reicht eine flache Liste.

## Repos mit einem oder mehreren Kontexten

**Einzelner Kontext (die meisten Repos):** eine `CONTEXT.md` im Wurzelverzeichnis.

**Mehrere Kontexte:** Eine `CONTEXT-MAP.md` im Wurzelverzeichnis listet die Kontexte auf, wo sie liegen und wie sie zueinander stehen:

```md
# Kontext-Map

## Kontexte

- [Ordering](./src/ordering/CONTEXT.md) — nimmt Kundenbestellungen entgegen und verfolgt sie
- [Billing](./src/billing/CONTEXT.md) — erzeugt Rechnungen und wickelt Zahlungen ab
- [Fulfillment](./src/fulfillment/CONTEXT.md) — steuert Kommissionierung und Versand

## Beziehungen

- **Ordering → Fulfillment**: Ordering sendet `OrderPlaced`-Events; Fulfillment konsumiert sie, um die Kommissionierung zu starten
- **Fulfillment → Billing**: Fulfillment sendet `ShipmentDispatched`-Events; Billing konsumiert sie, um Rechnungen zu erzeugen
- **Ordering ↔ Billing**: gemeinsame Typen für `CustomerId` und `Money`
```

Der Skill leitet ab, welche Struktur vorliegt:

- Existiert `CONTEXT-MAP.md`, lies sie, um die Kontexte zu finden
- Existiert nur eine `CONTEXT.md` im Wurzelverzeichnis, ist es ein einzelner Kontext
- Existiert keines von beidem, lege eine `CONTEXT.md` im Wurzelverzeichnis erst an, wenn der erste Begriff geklärt ist

Gibt es mehrere Kontexte, leite ab, auf welchen sich das aktuelle Thema bezieht. Ist das unklar, frag nach.
