---
name: migrate-to-shoehorn-de
description: Migriert Testdateien von `as`-Typzusicherungen zu @total-typescript/shoehorn. Nutze diesen Skill, wenn shoehorn erwähnt wird, `as` in Tests ersetzt werden soll oder partielle Testdaten gebraucht werden.
---

# Zu Shoehorn migrieren

## Warum shoehorn?

Mit `shoehorn` kannst du in Tests partielle Daten übergeben und TypeScript trotzdem zufriedenstellen. Es ersetzt `as`-Zusicherungen durch typsichere Alternativen.

**Nur in Testcode.** Nutze shoehorn niemals in Produktionscode.

Probleme mit `as` in Tests:

- Man ist darauf trainiert, es nicht zu benutzen
- Der Zieltyp muss von Hand angegeben werden
- Doppeltes `as` (`as unknown as Type`) für absichtlich falsche Daten

## Installation

```bash
npm i @total-typescript/shoehorn
```

## Migrationsmuster

### Große Objekte mit wenigen benötigten Eigenschaften

Vorher:

```ts
type Request = {
  body: { id: string };
  headers: Record<string, string>;
  cookies: Record<string, string>;
  // ...20 weitere Eigenschaften
};

it("holt Nutzer per id", () => {
  // Nur body.id ist relevant, trotzdem muss der ganze Request gefälscht werden
  getUser({
    body: { id: "123" },
    headers: {},
    cookies: {},
    // ...alle 20 Eigenschaften fälschen
  });
});
```

Nachher:

```ts
import { fromPartial } from "@total-typescript/shoehorn";

it("holt Nutzer per id", () => {
  getUser(
    fromPartial({
      body: { id: "123" },
    }),
  );
});
```

### `as Type` → `fromPartial()`

Vorher:

```ts
getUser({ body: { id: "123" } } as Request);
```

Nachher:

```ts
import { fromPartial } from "@total-typescript/shoehorn";

getUser(fromPartial({ body: { id: "123" } }));
```

### `as unknown as Type` → `fromAny()`

Vorher:

```ts
getUser({ body: { id: 123 } } as unknown as Request); // absichtlich falscher Typ
```

Nachher:

```ts
import { fromAny } from "@total-typescript/shoehorn";

getUser(fromAny({ body: { id: 123 } }));
```

## Wann welches

| Funktion        | Anwendungsfall                                            |
| --------------- | --------------------------------------------------------- |
| `fromPartial()` | Partielle Daten übergeben, die weiterhin typprüfen         |
| `fromAny()`     | Absichtlich falsche Daten übergeben (erhält Autovervollständigung) |
| `fromExact()`   | Vollständiges Objekt erzwingen (später gegen fromPartial tauschen) |

## Arbeitsablauf

1. **Anforderungen sammeln** — den Nutzer fragen:
   - Welche Testdateien haben `as`-Zusicherungen, die Probleme machen?
   - Geht es um große Objekte, bei denen nur einige Eigenschaften zählen?
   - Müssen absichtlich falsche Daten für Fehlertests übergeben werden?

2. **Installieren und migrieren**:
   - [ ] Installieren: `npm i @total-typescript/shoehorn`
   - [ ] Testdateien mit `as`-Zusicherungen finden: `grep -r " as [A-Z]" --include="*.test.ts" --include="*.spec.ts"`
   - [ ] `as Type` durch `fromPartial()` ersetzen
   - [ ] `as unknown as Type` durch `fromAny()` ersetzen
   - [ ] Importe aus `@total-typescript/shoehorn` ergänzen
   - [ ] Typprüfung zur Kontrolle ausführen
