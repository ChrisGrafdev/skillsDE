# Wann gemockt wird

Mocke ausschließlich an **Systemgrenzen**:

- Externe APIs (Zahlung, E-Mail usw.)
- Datenbanken (manchmal — besser eine Test-DB)
- Zeit/Zufall
- Dateisystem (manchmal)

Nicht mocken:

- Eigene Klassen/Module
- Interne Mitspieler
- Alles, was du selbst kontrollierst

## Auf Mockbarkeit hin entwerfen

Entwirf an Systemgrenzen Schnittstellen, die leicht zu mocken sind:

**1. Dependency Injection nutzen**

Reiche externe Abhängigkeiten hinein, statt sie intern zu erzeugen:

```typescript
// Leicht zu mocken
function processPayment(order, paymentClient) {
  return paymentClient.charge(order.total);
}

// Schwer zu mocken
function processPayment(order) {
  const client = new StripeClient(process.env.STRIPE_KEY);
  return client.charge(order.total);
}
```

**2. SDK-artige Schnittstellen statt generischer Fetcher**

Lege für jede externe Operation eine eigene Funktion an, statt einer generischen Funktion mit Fallunterscheidungen:

```typescript
// GUT: Jede Funktion ist unabhängig mockbar
const api = {
  getUser: (id) => fetch(`/users/${id}`),
  getOrders: (userId) => fetch(`/users/${userId}/orders`),
  createOrder: (data) => fetch('/orders', { method: 'POST', body: data }),
};

// SCHLECHT: Mocken erfordert Fallunterscheidungen im Mock selbst
const api = {
  fetch: (endpoint, options) => fetch(endpoint, options),
};
```

Der SDK-Ansatz bedeutet:
- Jeder Mock liefert genau eine Form zurück
- Keine Fallunterscheidungen im Test-Setup
- Leichter erkennbar, welche Endpunkte ein Test berührt
- Typsicherheit pro Endpunkt
