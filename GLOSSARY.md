# Glossario

## Claude
L'AI di Anthropic, usata attraverso le sue varie superfici (Claude Code, API, Agent SDK, claude.ai). Da non confondere con "cloud" inteso come cloud computing.

## Emergere
Distinguersi dalla massa degli utenti di Claude su due assi: **carriera** (un profilo professionale riconoscibile per l'uso avanzato di Claude) e **padronanza** (essere davvero più capaci, misurabile su se stessi). La visibilità pubblica non è un obiettivo in sé: lo è solo come prova al servizio della carriera.
_Da evitare_: "diventare famoso", "fare contenuti".

## Dominio
Il campo di conoscenza professionale in cui Giuseppe è più competente degli altri sviluppatori AI. Gli usi inesplorati di Claude si cercano all'incrocio tra Claude e il Dominio.
Concretamente: sicurezza informatica in due metà, **Governance** (certificazioni e conformità: ISO 27001, NIS2) e **Implementazione** (DevSecOps, sicurezza delle pipeline, Terraform, cloud). Il valore raro sta nel coprire entrambe.

## Governance
La metà del Dominio fatta di standard, controlli, policy, evidenze e audit.

## Implementazione
La metà del Dominio fatta di infrastruttura e pipeline reali: codice Terraform, configurazioni cloud, CI/CD.

## Azienda di laboratorio
**PagaPoco S.p.A.**: una SaaS fintech italiana inventata, di circa 150 dipendenti, che è un soggetto importante per la NIS2 e sta ottenendo la certificazione ISO 27001. Ha le sue Policy, la sua infrastruttura e le sue evidenze, su cui si svolgono tutti gli Esperimenti. È interamente pubblicabile. Nell'azienda reale si porta solo ciò che ha funzionato in laboratorio.
_Da evitare_: "demo", "azienda di test".

## Requisito
Ciò che una norma richiede: un articolo della NIS2, una clausola o un controllo della ISO 27001.

## Controllo
La misura che l'azienda adotta per soddisfare uno o più Requisiti.

## Policy
Il documento di Governance che descrive i Controlli adottati.
_Da evitare_: "policy" per indicare codice (vedi Regola).

## Regola
Il codice che applica automaticamente un Controllo: una regola Kyverno, un check di analisi statica su Terraform, un hook.
_Da evitare_: "policy Kyverno", "policy as code".

## Scostamento
Una differenza tra ciò che la Governance dichiara (policy, controlli) e ciò che l'Implementazione fa davvero.
_Da evitare_: "drift" usato da solo, che in Terraform indica invece la differenza tra lo stato e il cloud.

## Esperimento
Un'unità di lavoro di circa due settimane che prova un uso di Claude non scontato, applicato a un problema reale del Dominio.

## Ciclo
Il periodo di due settimane in cui si svolge un Esperimento. Il percorso dura 13 settimane: un **Ciclo 0** di allestimento (una settimana) e 6 Cicli, con circa 5 ore a settimana.

## Claudit
Il nome del progetto: l'intero percorso di Cicli per emergere con Claude nel Dominio.

## Resoconto
La breve sintesi scritta che chiude ogni Esperimento: cosa si è provato, cosa ha funzionato e cosa no. Comprende un README in inglese nel repo e un articolo per il blog personale o LinkedIn.

## Diario
Il registro delle sessioni di lavoro di un Ciclo, in `docs/cicli/ciclo-N/diario.md`: cosa si è fatto, le decisioni prese, cosa resta aperto e il tempo speso. Lo aggiorna Claude a fine sessione con la skill `/diario`, e Giuseppe lo conferma. È la materia prima del Resoconto e non si pubblica.
_Da evitare_: "log", "changelog" (la storia del codice la tiene già git).

## Interrogazione
La verifica a fine Ciclo in cui Claude fa domande a Giuseppe su ciò che ha imparato e propone, insieme a lui, nuove applicazioni. Serve a misurare la padronanza.
