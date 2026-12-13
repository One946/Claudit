# POL-02 — Controllo degli accessi

| Campo | Valore |
|---|---|
| Versione | 1.4 |
| Proprietario | CISO |
| Controlli ISO 27001 | A.5.15, A.5.18, A.8.2, A.8.5 |
| Requisiti NIS2 | art. 21(2)(i), art. 21(2)(j) |

## 1. Scopo

Garantire che l'accesso alle risorse cloud sia concesso solo a chi ne ha bisogno, nella misura minima necessaria.

## 3. Regole

3.1. **Minimo privilegio.** Ogni accesso è concesso con il ruolo IAM più ristretto che consente di svolgere il compito.

3.2. **Niente ruoli primitivi agli individui.** I ruoli di base di GCP (`roles/owner`, `roles/editor`, `roles/viewer`) non possono essere assegnati a utenti individuali (`user:`). Gli accessi umani sono concessi solo a gruppi (`group:`) con ruoli predefiniti o personalizzati.

3.3. **Accessi temporanei.** Un accesso straordinario ha una durata massima di 30 giorni, è tracciato in un ticket e viene revocato alla scadenza. Dove possibile si usano condizioni IAM con scadenza.

3.4. **Identità dei workload.** Ogni workload usa un service account dedicato. È vietato riutilizzare lo stesso service account tra workload diversi.

3.5. **Riesame.** Gli accessi sono riesaminati ogni trimestre dal CISO insieme al platform team.

3.6. **Autenticazione.** L'accesso alla console e alle API di GCP richiede l'autenticazione a più fattori.
