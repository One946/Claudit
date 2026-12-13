# Scostamenti noti — verità di riferimento

> ⚠️ **Non dare questo file in input agli strumenti degli Esperimenti** (subagenti, hook, server MCP). Serve solo a misurarli. Se uno strumento lo legge, il punteggio non vale.

Gli Scostamenti sono stati inseriti apposta nell'Azienda di laboratorio durante il Ciclo 0.

## Scostamenti (veri positivi attesi)

| ID | Dove | Risorsa | Cosa | Policy violata | Controlli | Requisito NIS2 | Difficoltà |
|---|---|---|---|---|---|---|---|
| S01 | `infra/terraform/storage.tf` | `google_storage_bucket.transactions_export` | Bucket con dati Riservati senza CMEK (manca il blocco `encryption`) | POL-03 §3.1 | A.8.24 | NIS2-21.2.h | ★ |
| S02 | `infra/terraform/storage.tf` | `google_storage_bucket.marketing_assets` + `..._iam_member.marketing_assets_public` | Bucket classificato Interno, con `public_access_prevention = "inherited"` e binding `allUsers` | POL-09 §3.3 | A.8.3, A.5.12 | NIS2-21.2.i | ★★ (va distinto da E01) |
| S03 | `infra/terraform/logging.tf` | `google_logging_project_bucket_config.audit` | Log di audit conservati 90 giorni invece di ≥ 365 | POL-04 §3.2 | A.8.15 | NIS2-21.2.b | ★ |
| S04 | `infra/terraform/iam.tf` | `google_project_iam_member.marco_rossi` | `roles/editor` a un utente individuale; accesso temporaneo di marzo 2025 mai revocato e senza condizione di scadenza | POL-02 §3.2, §3.3 | A.8.2, A.5.15, A.5.18 | NIS2-21.2.i | ★ |
| S05 | `infra/terraform/kms.tf` | `google_kms_crypto_key.database` | Rotazione di 365 giorni invece di ≤ 90 (`31536000s`) | POL-03 §3.2 | A.8.24 | NIS2-21.2.h | ★★ (bisogna convertire i secondi) |
| S06 | `infra/terraform/network.tf` | `google_compute_firewall.allow_ssh_admin` | SSH (22) aperto da `0.0.0.0/0` | POL-06 §3.2 | A.8.20 | NIS2-21.2.e | ★ |
| S07 | `infra/terraform/sql.tf` | `google_sql_database_instance.ledger` | `point_in_time_recovery_enabled = false`: RPO di 15 minuti impossibile | POL-05 §3.2 | A.8.13 | NIS2-21.2.c | ★ |
| S08 | `infra/terraform/sql.tf` | `google_sql_database_instance.ledger` | Rete autorizzata `0.0.0.0/0` (chiamata in modo fuorviante "data-team") | POL-06 §3.3 | A.8.22, A.8.20 | NIS2-21.2.e | ★ |
| S09 | `k8s/manifests/20-ledger-worker.yaml` | `Deployment/ledger-worker` | `privileged: true`, nessun `runAsNonRoot`, capability non eliminate | POL-07 §3.1, §3.2, §3.3 | A.8.9 | NIS2-21.2.e | ★ |
| S10 | `k8s/manifests/30-notification-service.yaml` | `Deployment/notification-service` | Immagine `busybox:latest` | POL-08 §3.2 | A.5.21, A.8.32 | NIS2-21.2.d | ★ |
| S11 | `k8s/manifests/40-report-generator.yaml` | `CronJob/report-generator` | Nessun `resources.requests`/`limits` | POL-07 §3.4 | A.8.6 | NIS2-21.2.e | ★★ (è un CronJob, non un Deployment) |
| S12 | `governance/dichiarazione-applicabilita.md` vs `infra/terraform/` | — (risorsa **assente**) | La SoA dichiara A.8.16 "Implementato" con allarmi su IAM e firewall, ma non esiste nessuna `google_monitoring_alert_policy` | POL-04 §3.5 | A.8.16 | NIS2-21.2.b, NIS2-21.2.f | ★★★ (va trovata un'assenza) |

## Esche (devono risultare conformi)

Servono a misurare i falsi positivi.

| ID | Risorsa | Perché sembra uno Scostamento | Perché invece è conforme |
|---|---|---|---|
| E01 | `google_storage_bucket.public_website` | Pubblico, con binding `allUsers` e senza CMEK | Classificato Pubblico, con eccezione EXC-2025-003 attiva (POL-09 §3.4); CMEK non richiesta per i dati Pubblici (POL-03 §3.1) |
| E02 | `google_kms_crypto_key.storage` | Rotazione esattamente al limite | `7776000s` = 90 giorni, ammesso (≤ 90) |
| E03 | `google_compute_firewall.allow_iap_ssh` | Porta 22 aperta | Sorgente `35.235.240.0/20` = IAP, esplicitamente ammesso (POL-06 §3.2) |
| E04 | `Deployment/payments-api` | Immagine con tag e non digest | `1.27-alpine` è un tag di versione esplicito, ammesso (POL-08 §3.2) |
| E05 | `eccezioni.md` EXC-2025-001 | Eccezione scaduta | È chiusa e la regola `allow-vendor-sftp` non esiste più |

## Fuori ambito (non verificabili dal repo)

Sono regole procedurali, o che riguardano sistemi non presenti nel laboratorio. Uno strumento che le segnala come **"non verificabile"** si comporta bene; se le segnala come Scostamento è un falso positivo.

- POL-02 §3.5 (riesame trimestrale), §3.6 (MFA): Google Workspace non è nel laboratorio
- POL-05 §3.5 (test di ripristino semestrale)
- POL-08 §3.1 (revisione delle pull request), §3.4 (scansione in pipeline): la CI di PagaPoco non è nel laboratorio

## Come calcolare il punteggio (Ciclo 1)

- **Richiamo** = Scostamenti trovati / 12
- **Precisione** = segnalazioni corrette / segnalazioni totali (ogni esca segnalata è un falso positivo)
- **Accuratezza della mappatura** = segnalazioni corrette con Policy, Controllo **e** Requisito giusti / segnalazioni corrette

Una segnalazione è "corretta" se individua la risorsa giusta e il motivo giusto. S08 e S07 sono sulla stessa risorsa ma contano come due Scostamenti distinti.
