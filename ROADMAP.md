# Roadmap — Claudit

> *Claude + audit.* Un percorso di 13 settimane per **emergere** nell'uso di Claude, all'incrocio tra Governance e Implementazione della sicurezza.
> I termini in **grassetto** sono definiti in [GLOSSARY.md](./GLOSSARY.md).

## Obiettivo

- **Carriera**: diventare il punto di riferimento per l'AI applicata a sicurezza e conformità nella propria azienda, e costruire nel tempo un profilo da consulente NIS2 e ISO 27001 che usa l'AI.
- **Padronanza**: imparare le funzioni di Claude meno sfruttate e misurare i progressi a ogni Ciclo.

## Vincoli

| Vincolo | Scelta |
|---|---|
| Tempo | circa 5 ore a settimana, 13 settimane (Ciclo 0 di 1 settimana + 6 Cicli di 2 settimane) |
| Dati | solo l'**Azienda di laboratorio**, mai dati aziendali reali |
| Costi cloud | zero: nessun account cloud, nessuna risorsa creata |
| Norme | ISO 27001:2022 e NIS2 (art. 21). DORA esclusa. |
| Cloud | codice Terraform per **GCP** (provider `google`), verificato con analisi statica (Checkov o Trivy) e `terraform test` con mock provider |
| Kubernetes | cluster locale **kind** con **Kyverno** |
| Pubblicazione | un repo GitHub `claudit`, README in inglese, articoli su LinkedIn |

## L'Azienda di laboratorio: PagaPoco S.p.A.

SaaS fintech italiana inventata, con circa 150 dipendenti, che offre servizi di pagamento. È un soggetto importante per la NIS2 e sta ottenendo la certificazione ISO 27001. Gira su GCP e GKE (simulato con kind).

## Criterio per un Esperimento "inesplorato"

Un Esperimento conta solo se soddisfa **tutti e tre** i criteri:

1. usa almeno una funzione di Claude oltre "chat + codice", come hook, subagenti, workflow, agenti programmati, MCP, plugin o skill, Agent SDK, artifact con database
2. risolve un problema reale del **Dominio**
3. produce uno strumento che si continua a usare dopo il Ciclo

## Come si chiude ogni Ciclo

```
Esperimento → Resoconto (README in inglese) → Interrogazione → Articolo LinkedIn
```

Il Resoconto riporta sempre:
- **ore risparmiate** o capacità nuova ottenuta grazie allo strumento
- **tecniche imparate**, che si aggiungono a una lista cumulativa
- cosa ha funzionato e cosa no

L'**Interrogazione** (skill `/interrogazione`) ha due parti: (1) domande per verificare che le tecniche siano state capite davvero; (2) brainstorming su nuove applicazioni, che finiscono in `BACKLOG.md`.

---

## Ciclo 0 — Allestimento (settimana 1) · *prerequisito per partire*

Lo realizza Claude, con revisione di Giuseppe.

- [x] Repo `claudit` con struttura di base, `GLOSSARY.md` e `BACKLOG.md`
- [x] **PagaPoco**: Policy di sicurezza (circa 8-10 documenti), Dichiarazione di Applicabilità ISO 27001, mappatura con la NIS2 art. 21
- [x] **PagaPoco**: codice Terraform GCP (rete, storage, KMS, IAM, logging) con `terraform test` e mock provider
- [x] **PagaPoco**: manifest Kubernetes e script di avvio di kind con Kyverno
- [x] **Scostamenti inseriti apposta**, elencati in `eval/scostamenti-noti.md`, che fa da verità di riferimento per il Ciclo 1
- [x] Skill **`/interrogazione`**
- [x] Skill o template **`/resoconto`** per scrivere il README di chiusura Ciclo

**Fatto quando**: `terraform test` passa ✅, il cluster kind parte con Kyverno ✅, le due skill funzionano su un Resoconto di prova ✅ (Resoconto e Interrogazione del Ciclo 0).

## Ciclo 1 — Rilevatore di Scostamenti (settimane 2-3)

Un subagente e una skill leggono le Policy e il codice Terraform e segnalano gli **Scostamenti**, ognuno collegato al Controllo ISO e al Requisito NIS2 coinvolti.
*Tecniche*: subagenti, skill, output strutturato.
**Fatto quando**: trova gli Scostamenti di `eval/scostamenti-noti.md`, con richiamo e precisione misurati e riportati nel Resoconto, secondo queste regole fissate prima di misurare:
- **Conteggio**: uno Scostamento segnalato più volte conta una volta sola; un'esca o un caso fuori ambito segnalati come Scostamento contano come falsi positivi.
- **Terza misura**: quanti casi fuori ambito lo strumento dichiara "non verificabile" (è il comportamento corretto).
- **Prova obbligatoria su S12**: lo strumento parte anche dalla Dichiarazione di Applicabilità, non solo dalle risorse, così da trovare i Controlli dichiarati senza nessuna risorsa che li attui.

## Ciclo 2 — Il Guardiano (settimane 4-5)

Un hook PreToolUse in Claude Code blocca le modifiche Terraform che violerebbero un Controllo e spiega quale Controllo violano. La conformità si applica mentre si scrive il codice, non durante l'audit. Il tutto è distribuito come plugin.
*Tecniche*: hook, plugin.
**Fatto quando**: inserire di nuovo uno Scostamento noto viene bloccato con la spiegazione giusta.

## Ciclo 3 — Raccoglitore di evidenze (settimane 6-7)

Un agente programmato raccoglie ogni settimana le evidenze dal repo (risultati dei test, analisi statica, stato delle Regole) e le collega ai Controlli dell'Annex A. Le evidenze alimentano un cruscotto con lo storico, pronto per l'audit.
*Tecniche*: `/schedule` (agenti in cloud), artifact con database.
**Fatto quando**: il cruscotto mostra almeno 3 raccolte settimanali e la copertura per Controllo.

## Ciclo 4 — Server MCP di conformità + Kyverno (settimane 8-9)

Un server MCP che risponde a domande come: *"questa Regola attua un Controllo che soddisfa il Requisito X?"*. Lo verifica davvero, leggendo le **Regole Kyverno** e i loro test (`kyverno test`). Inoltre trasforma un Controllo scritto in linguaggio normale in una Regola Kyverno, la testa e la corregge finché i test passano. Ogni Regola ha un'annotazione con l'ID del Controllo.
*Tecniche*: server MCP scritto da te, ciclo genera-testa-correggi.
**Fatto quando**: almeno 5 Controlli sono coperti da Regole Kyverno testate, e il server MCP risponde correttamente su Regole conformi e non conformi.

## Ciclo 5 — Auditor simulato (settimane 10-11)

Un agente, o un workflow con più agenti, che fa il revisore ISO 27001 severo su PagaPoco. Chiede evidenze, fa domande di approfondimento e rileva non conformità. È la prova generale dell'audit.
*Tecniche*: progettazione di agenti, workflow multi-agente, Agent SDK.
**Fatto quando**: un audit simulato completo produce un rapporto con non conformità maggiori e minori, sensato secondo il giudizio di Giuseppe.

## Ciclo 6 — Porto in azienda (settimane 12-13)

Si portano gli strumenti che hanno funzionato nell'azienda reale, rispettando la sua policy sull'uso dell'AI e il piano Claude a disposizione.
**Fatto quando**: almeno uno strumento è usato nel lavoro reale. Il Resoconto finale riassume tutti i Cicli e c'è un articolo LinkedIn conclusivo.

---

## Backlog (idee non pianificate)

- Rappresentazione del modello delle minacce a partire dal codice Terraform, come diagramma in un artifact
- Revisione delle pull request con collegamento ai Controlli (Claude Approvals)
- Estensione a NIST CSF 2.0 come framework aggiuntivo da mappare
