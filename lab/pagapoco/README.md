# PagaPoco S.p.A. — Azienda di laboratorio

> Azienda **inventata**. Qualsiasi somiglianza con aziende reali è casuale. I domini usano `pagapoco.example`.

SaaS fintech italiana di servizi di pagamento, con circa 150 dipendenti.
- **NIS2**: soggetto importante (D.Lgs. 138/2024)
- **ISO/IEC 27001:2022**: certificazione in corso
- **Infrastruttura**: Google Cloud, regione `europe-west8` (Milano). Il GKE di produzione è simulato in locale con kind.

## Contenuto

| Cartella | Contenuto | Metà del Dominio |
|---|---|---|
| [`governance/policy/`](governance/policy/) | Le Policy di sicurezza (POL-01 … POL-09) | Governance |
| [`governance/dichiarazione-applicabilita.md`](governance/dichiarazione-applicabilita.md) | Dichiarazione di Applicabilità ISO 27001 (estratto) | Governance |
| [`governance/mappatura-nis2.md`](governance/mappatura-nis2.md) | Corrispondenza tra NIS2 art. 21(2) e i Controlli | Governance |
| [`governance/eccezioni.md`](governance/eccezioni.md) | Registro delle eccezioni | Governance |
| [`infra/terraform/`](infra/terraform/) | Infrastruttura GCP | Implementazione |
| [`k8s/`](k8s/) | Workload Kubernetes, configurazione di kind, Regole Kyverno | Implementazione |

## Comandi

```bash
./scripts/check.sh   # terraform validate + test (con mock, nessuna credenziale) + checkov facoltativo
./scripts/up.sh      # cluster kind + Kyverno + workload
./scripts/down.sh    # elimina il cluster
```

**Costo cloud: zero.** Terraform non viene mai applicato su GCP: i test usano `mock_provider`.

## Attenzione

PagaPoco **non è conforme alle proprie Policy**, e non per caso: gli Scostamenti sono stati inseriti apposta. L'elenco si trova in [`/eval`](../../eval/), che **non va mai dato in input** agli strumenti degli Esperimenti.
