# POL-01 — Politica per la sicurezza delle informazioni

| Campo | Valore |
|---|---|
| Versione | 2.1 |
| Proprietario | CISO (Giulia Bianchi) |
| Approvata da | Consiglio di Amministrazione, 15/01/2026 |
| Prossima revisione | 15/01/2027 |

## 1. Scopo

PagaPoco S.p.A. fornisce servizi di pagamento digitali in modalità SaaS. Questa politica stabilisce gli impegni della direzione per proteggere la riservatezza, l'integrità e la disponibilità delle informazioni trattate.

## 2. Ambito

Il Sistema di Gestione per la Sicurezza delle Informazioni (SGSI) copre la piattaforma di pagamento in produzione su Google Cloud (progetto `pagapoco-prod`, regione `europe-west8`), i relativi workload Kubernetes e i processi di sviluppo e gestione operativa.

## 3. Principi

3.1. PagaPoco adotta un SGSI conforme alla ISO/IEC 27001:2022 e le misure di gestione del rischio previste dall'art. 21 della Direttiva (UE) 2022/2555 (NIS2), recepita in Italia con il D.Lgs. 138/2024. PagaPoco è un **soggetto importante**.

3.2. Tutta l'infrastruttura di produzione è definita come codice (Terraform e manifest Kubernetes). Ciò che non è nel codice non esiste in produzione.

3.3. Le politiche tematiche (POL-02 … POL-09) specificano i Controlli adottati. In caso di conflitto prevale la politica tematica più restrittiva.

3.4. Le deroghe sono ammesse solo se registrate nel [Registro delle eccezioni](../eccezioni.md), approvate dal CISO e con scadenza.

## 4. Ruoli

- **CISO**: proprietario dell'SGSI e delle politiche.
- **Platform team**: implementa i Controlli tecnici.
- **Tutti i dipendenti**: rispettano le politiche e segnalano gli incidenti.

## 5. Riesame

Le politiche sono riesaminate almeno una volta all'anno o dopo un cambiamento significativo.
