---
name: resoconto
description: Scrive il Resoconto di fine Ciclo del progetto Claudit, un README in inglese in docs/cicli/ciclo-N/README.md con cosa è stato costruito, le misure, le tecniche Claude imparate e cosa ha funzionato e cosa no. Si avvia solo con /resoconto.
argument-hint: "[numero del Ciclo]"
disable-model-invocation: true
---

# Resoconto

Primo passo di chiusura di un Ciclo: **Resoconto** → `/interrogazione` → articolo. Si parla con l'utente in italiano, ma il file si scrive **in inglese** perché è una prova da portfolio.

## 1. Raccogli i fatti (da solo)

Prima di fare domande, ricava dal repo tutto quello che puoi:
- il **Diario** del Ciclo (`docs/cicli/ciclo-N/diario.md`) è la fonte principale: sessioni, decisioni, punti aperti. Le **ore spese** sono la somma dei tempi delle voci.
- `git log` dall'inizio del Ciclo: cosa è stato costruito e dove
- i file dello strumento prodotto: come si usa e quali funzioni di Claude usa
- la **misura del Ciclo**: è scritta nel "Fatto quando" del Ciclo in `ROADMAP.md`. Calcolala o verificala come indicato lì (per esempio il Ciclo 1 rimanda a `eval/scostamenti-noti.md`).

Se il Diario manca o ha voci senza tempo, dillo e chiedi le ore nella domanda del passo 2.

## 2. Chiedi solo ciò che non puoi sapere

Fai una sola domanda con tutti i punti:
1. Ore a settimana che lo strumento fa risparmiare, oppure cosa permette di fare che prima non si poteva
2. La cosa che ha funzionato meglio e quella che ha deluso
3. Se lo strumento verrà usato anche dopo il Ciclo, e per cosa

## 3. Scrivi `docs/cicli/ciclo-N/README.md`

Usa [template.md](template.md). Regole:
- I numeri devono essere veri: se manca una misura scrivi `not measured` e spiega perché. Non stimare per conto dell'utente.
- Il livello di dettaglio è quello di un ingegnere che vuole riprodurre il lavoro: comandi esatti, file, prerequisiti.
- Il lessico di Governance è preciso: Requirement (NIS2), Control (ISO 27001), Policy (documento), Rule (codice che applica un Controllo), Drift = Scostamento.
- Non far emergere niente dell'azienda reale dell'utente.

## 4. Aggiorna `docs/techniques.md`

Aggiungi le tecniche nuove con livello `vista` o `usata`. Il livello `padroneggiata` lo assegna solo `/interrogazione`.

## 5. Chiudi

Mostra le 3 misure principali in una riga e suggerisci `/interrogazione N`.
