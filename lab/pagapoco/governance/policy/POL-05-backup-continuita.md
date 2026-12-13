# POL-05 — Backup e continuità operativa

| Campo | Valore |
|---|---|
| Versione | 1.1 |
| Proprietario | Head of Platform |
| Controlli ISO 27001 | A.8.13, A.8.14 |
| Requisiti NIS2 | art. 21(2)(c) |

## 1. Scopo

Garantire che i dati di pagamento possano essere ripristinati entro gli obiettivi concordati con i clienti.

## 2. Obiettivi

| Sistema | RPO | RTO |
|---|---|---|
| Ledger dei pagamenti (Cloud SQL) | 15 minuti | 4 ore |
| Archivio transazioni (Cloud Storage) | 24 ore | 24 ore |

## 3. Regole

3.1. **Backup giornalieri.** I database di produzione hanno backup automatici giornalieri, conservati per **almeno 30 giorni**.

3.2. **Point-in-time recovery.** I database di produzione hanno il **point-in-time recovery abilitato**, necessario per rispettare l'RPO di 15 minuti.

3.3. **Alta disponibilità.** I database di produzione sono configurati in alta disponibilità regionale.

3.4. **Versioning.** I bucket che contengono dati Riservati di lunga durata hanno il versioning abilitato.

3.5. **Test di ripristino.** Un ripristino completo del ledger è provato ogni sei mesi e documentato.
