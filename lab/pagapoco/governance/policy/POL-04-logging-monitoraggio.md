# POL-04 — Logging e monitoraggio

| Campo | Valore |
|---|---|
| Versione | 1.3 |
| Proprietario | CISO |
| Controlli ISO 27001 | A.8.15, A.8.16 |
| Requisiti NIS2 | art. 21(2)(b), art. 21(2)(f) |

## 1. Scopo

Garantire la tracciabilità degli eventi rilevanti per la sicurezza e la capacità di rilevare e indagare gli incidenti, anche ai fini delle notifiche previste dalla NIS2.

## 3. Regole

3.1. **Centralizzazione.** I Cloud Audit Logs sono instradati in un bucket di log dedicato nel progetto di produzione.

3.2. **Conservazione.** I log di audit sono conservati per **almeno 365 giorni**.

3.3. **Log di rete.** I VPC Flow Logs sono attivi su tutte le subnet.

3.4. **Log dei database.** Le istanze Cloud SQL registrano le connessioni (`log_connections`).

3.5. **Allarmi.** Sono attivi allarmi di Cloud Monitoring, notificati al team di sicurezza, almeno su:
  - modifiche alle policy IAM del progetto;
  - creazione o modifica di regole firewall.
