# POL-03 — Crittografia e gestione delle chiavi

| Campo | Valore |
|---|---|
| Versione | 1.2 |
| Proprietario | CISO |
| Controlli ISO 27001 | A.8.24 |
| Requisiti NIS2 | art. 21(2)(h) |

## 1. Scopo

Proteggere la riservatezza e l'integrità dei dati attraverso la crittografia e una gestione controllata delle chiavi.

## 3. Regole

3.1. **Cifratura a riposo con chiavi gestite.** Tutti i dati classificati **Interno** o **Riservato** (vedi POL-09) sono cifrati a riposo con chiavi gestite dal cliente (CMEK) su Cloud KMS. Vale per bucket Cloud Storage, istanze Cloud SQL e dischi persistenti. Per i dati **Pubblico** la cifratura predefinita di Google è sufficiente.

3.2. **Rotazione.** Le chiavi KMS hanno la rotazione automatica abilitata, con un periodo **non superiore a 90 giorni**.

3.3. **Cifratura in transito.** Tutte le comunicazioni usano TLS 1.2 o superiore. Le connessioni ai database accettano solo traffico cifrato.

3.4. **Custodia.** Le chiavi risiedono nella stessa regione dei dati (`europe-west8`). La distruzione di una chiave richiede l'approvazione del CISO.
