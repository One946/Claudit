# POL-06 — Sicurezza della rete

| Campo | Valore |
|---|---|
| Versione | 1.3 |
| Proprietario | Head of Platform |
| Controlli ISO 27001 | A.8.20, A.8.22 |
| Requisiti NIS2 | art. 21(2)(e) |

## 1. Scopo

Ridurre la superficie di attacco esposta su internet e segregare i sistemi.

## 3. Regole

3.1. **VPC dedicata.** La produzione usa una VPC in custom mode, con subnet esplicite e Private Google Access abilitato.

3.2. **Niente porte amministrative su internet.** Nessuna regola firewall può consentire traffico in ingresso da `0.0.0.0/0` sulle porte amministrative (22/SSH, 3389/RDP). L'accesso amministrativo avviene **solo tramite Identity-Aware Proxy** (intervallo sorgente `35.235.240.0/20`).

3.3. **Database non esposti.** I database non accettano connessioni da reti pubbliche generiche. Le reti autorizzate, se presenti, sono intervalli specifici e documentati. `0.0.0.0/0` non è mai ammesso.

3.4. **Traffico interno.** Il traffico tra workload è consentito solo all'interno degli intervalli delle subnet di produzione.
