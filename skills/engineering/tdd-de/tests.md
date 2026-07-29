# Gute und schlechte Tests

## Gute Tests

**Integrationsartig**: Teste durch echte Schnittstellen, nicht durch Mocks interner Teile.

```typescript
// GUT: Testet beobachtbares Verhalten
test("Nutzer kann mit gültigem Warenkorb auschecken", async () => {
  const cart = createCart();
  cart.add(product);
  const result = await checkout(cart, paymentMethod);
  expect(result.status).toBe("confirmed");
});
```

Merkmale:

- Testet Verhalten, das Nutzer/Aufrufer interessiert
- Nutzt ausschließlich die öffentliche API
- Überlebt interne Refactorings
- Beschreibt das WAS, nicht das WIE
- Eine logische Zusicherung pro Test

## Schlechte Tests

**Tests auf Implementierungsdetails**: an die innere Struktur gekoppelt.

```typescript
// SCHLECHT: Testet Implementierungsdetails
test("checkout ruft paymentService.process auf", async () => {
  const mockPayment = jest.mock(paymentService);
  await checkout(cart, payment);
  expect(mockPayment.process).toHaveBeenCalledWith(cart.total);
});
```

Warnzeichen:

- Interne Mitspieler werden gemockt
- Private Methoden werden getestet
- Zusicherungen auf Aufrufzahlen/-reihenfolge
- Test bricht beim Refactoring, ohne dass sich Verhalten geändert hat
- Testname beschreibt das WIE statt das WAS
- Prüfung über externe Wege statt über die Schnittstelle

```typescript
// SCHLECHT: Umgeht die Schnittstelle zur Prüfung
test("createUser speichert in der Datenbank", async () => {
  await createUser({ name: "Alice" });
  const row = await db.query("SELECT * FROM users WHERE name = ?", ["Alice"]);
  expect(row).toBeDefined();
});

// GUT: Prüft durch die Schnittstelle
test("createUser macht den Nutzer abrufbar", async () => {
  const user = await createUser({ name: "Alice" });
  const retrieved = await getUser(user.id);
  expect(retrieved.name).toBe("Alice");
});
```

**Tautologische Tests**: Der erwartete Wert wiederholt die Implementierung, der Test besteht also per Konstruktion.

```typescript
// SCHLECHT: Erwarteter Wert wird so berechnet, wie der Code ihn berechnet
test("calculateTotal summiert Positionen", () => {
  const items = [{ price: 10 }, { price: 5 }];
  const expected = items.reduce((sum, i) => sum + i.price, 0);
  expect(calculateTotal(items)).toBe(expected);
});

// GUT: Erwarteter Wert ist ein unabhängiges, bekanntes Literal
test("calculateTotal summiert Positionen", () => {
  expect(calculateTotal([{ price: 10 }, { price: 5 }])).toBe(15);
});
```
