# POL-09 — Classificazione e protezione delle informazioni

| Campo | Valore |
|---|---|
| Versione | 1.1 |
| Proprietario | CISO |
| Controlli ISO 27001 | A.5.12, A.5.13, A.8.3 |
| Requisiti NIS2 | art. 21(2)(i) |

## 1. Scopo

Classificare le informazioni in base al loro valore e alla loro sensibilità, e proteggerle di conseguenza.

## 2. Livelli

| Livello | Esempi |
|---|---|
| **Pubblico** | sito web, comunicati stampa |
| **Interno** | documentazione interna, materiali marketing non pubblicati |
| **Riservato** | transazioni, dati dei clienti, ledger |

## 3. Regole

3.1. **Etichettatura.** Ogni risorsa che contiene dati (bucket, database, namespace) porta la label `classification` con il proprio livello.

3.2. **Livello di default.** In assenza di classificazione, la risorsa è trattata come Riservata.

3.3. **Niente accesso pubblico ai dati non pubblici.** Le risorse con dati **Interno** o **Riservato** non possono essere accessibili pubblicamente. Per Cloud Storage: `public_access_prevention = "enforced"` e nessun binding IAM a `allUsers` o `allAuthenticatedUsers`.

3.4. **Esposizione pubblica.** Solo le risorse classificate **Pubblico** possono essere esposte pubblicamente, e solo con un'eccezione registrata nel [Registro delle eccezioni](../eccezioni.md).
