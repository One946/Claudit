# POL-07 — Sicurezza dei container e di Kubernetes

| Campo | Valore |
|---|---|
| Versione | 1.0 |
| Proprietario | Head of Platform |
| Controlli ISO 27001 | A.8.6, A.8.9 |
| Requisiti NIS2 | art. 21(2)(e) |

## 1. Scopo

Definire la configurazione sicura di base per tutti i workload in esecuzione sui cluster Kubernetes di PagaPoco.

## 3. Regole

3.1. **Utente non root.** Tutti i container sono eseguiti come utente non root (`runAsNonRoot: true`).

3.2. **Niente privilegi.** Sono vietati i container privilegiati (`privileged: true`) e l'escalation dei privilegi (`allowPrivilegeEscalation` deve essere `false`).

3.3. **Capability minime.** I container eliminano tutte le capability Linux (`drop: ["ALL"]`) e aggiungono solo quelle strettamente necessarie, motivandole.

3.4. **Risorse dichiarate.** Ogni container dichiara `requests` e `limits` sia per la CPU sia per la memoria.

3.5. **Filesystem in sola lettura.** Il filesystem radice è in sola lettura (`readOnlyRootFilesystem: true`), salvo eccezione registrata.

3.6. **Token del service account.** Il token del service account Kubernetes non viene montato se il workload non chiama le API del cluster.
