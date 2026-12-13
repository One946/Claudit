# Dichiarazione di Applicabilità (SoA)

PagaPoco S.p.A. · ISO/IEC 27001:2022 Annex A · Versione 1.0 del 20/01/2026

Estratto limitato ai Controlli tecnici e organizzativi che riguardano la piattaforma cloud. Gli altri Controlli dell'Annex A sono gestiti in un documento separato, fuori dall'ambito del laboratorio.

| Controllo | Titolo | Applicabile | Stato | Attuazione | Policy |
|---|---|---|---|---|---|
| A.5.1 | Politiche per la sicurezza delle informazioni | Sì | Implementato | Politica generale approvata dal CdA | POL-01 |
| A.5.12 | Classificazione delle informazioni | Sì | Implementato | Tre livelli, label `classification` sulle risorse | POL-09 §2, §3.1 |
| A.5.13 | Etichettatura delle informazioni | Sì | Implementato | Label `classification` su bucket, database e namespace | POL-09 §3.1 |
| A.5.15 | Controllo degli accessi | Sì | Implementato | IAM a minimo privilegio, solo gruppi per gli umani | POL-02 §3.1, §3.2 |
| A.5.18 | Diritti di accesso | Sì | Implementato | Accessi temporanei ≤ 30 giorni, riesame trimestrale | POL-02 §3.3, §3.5 |
| A.5.21 | Gestione della sicurezza nella supply chain ICT | Sì | Implementato | Immagini con versione esplicita, scansione in pipeline | POL-08 §3.2, §3.4 |
| A.5.23 | Sicurezza nell'uso dei servizi cloud | Sì | Implementato | Infrastruttura GCP interamente in Terraform | POL-01 §3.2, POL-08 §3.3 |
| A.8.2 | Diritti di accesso privilegiato | Sì | Implementato | Nessun ruolo primitivo agli individui | POL-02 §3.2 |
| A.8.3 | Limitazione dell'accesso alle informazioni | Sì | Implementato | Public access prevention sui bucket non pubblici | POL-09 §3.3 |
| A.8.5 | Autenticazione sicura | Sì | Implementato | MFA obbligatoria (Google Workspace) | POL-02 §3.6 |
| A.8.6 | Gestione della capacità | Sì | Implementato | Requests e limits su tutti i container | POL-07 §3.4 |
| A.8.8 | Gestione delle vulnerabilità tecniche | Sì | Implementato | Scansione delle immagini in pipeline | POL-08 §3.4 |
| A.8.9 | Gestione della configurazione | Sì | Implementato | Configurazione sicura di base per i container | POL-07 §3.1–3.6 |
| A.8.13 | Backup delle informazioni | Sì | Implementato | Backup giornalieri e PITR sul ledger | POL-05 §3.1, §3.2 |
| A.8.14 | Ridondanza delle strutture di elaborazione | Sì | Implementato | Cloud SQL in alta disponibilità regionale | POL-05 §3.3 |
| A.8.15 | Logging | Sì | Implementato | Audit log centralizzati e conservati 365 giorni | POL-04 §3.1–3.4 |
| A.8.16 | Attività di monitoraggio | Sì | Implementato | Allarmi Cloud Monitoring su modifiche IAM e firewall | POL-04 §3.5 |
| A.8.20 | Sicurezza delle reti | Sì | Implementato | Accesso amministrativo solo via IAP | POL-06 §3.2 |
| A.8.22 | Segregazione delle reti | Sì | Implementato | VPC dedicata, database non esposti | POL-06 §3.1, §3.3 |
| A.8.24 | Uso della crittografia | Sì | Implementato | CMEK con rotazione ≤ 90 giorni, TLS obbligatorio | POL-03 |
| A.8.25 | Ciclo di vita dello sviluppo sicuro | Sì | Implementato | Pull request con revisione obbligatoria | POL-08 §3.1 |
| A.8.32 | Gestione dei cambiamenti | Sì | Implementato | Modifiche solo tramite codice versionato | POL-08 §3.1, §3.3 |
