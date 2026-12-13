# POL-08 — Gestione delle modifiche e supply chain del software

| Campo | Valore |
|---|---|
| Versione | 1.2 |
| Proprietario | Head of Platform |
| Controlli ISO 27001 | A.5.21, A.8.8, A.8.25, A.8.32 |
| Requisiti NIS2 | art. 21(2)(d), art. 21(2)(e) |

## 1. Scopo

Garantire che ogni modifica alla produzione sia tracciata, revisionata e riproducibile, e che il software di terze parti sia sotto controllo.

## 3. Regole

3.1. **Revisione.** Ogni modifica al codice applicativo o infrastrutturale passa da una pull request approvata da almeno un revisore diverso dall'autore.

3.2. **Immagini con versione esplicita.** Le immagini dei container indicano un tag di versione esplicito (es. `1.27-alpine`) oppure un digest (`@sha256:…`). Il tag `latest` e le immagini senza tag sono vietati.

3.3. **Infrastruttura come codice.** Le risorse di produzione sono create e modificate solo tramite Terraform o manifest versionati. Le modifiche manuali dalla console sono vietate, salvo in emergenza, e devono essere riportate nel codice entro 48 ore.

3.4. **Vulnerabilità.** Le dipendenze e le immagini sono analizzate in pipeline. Le vulnerabilità critiche bloccano il rilascio.
