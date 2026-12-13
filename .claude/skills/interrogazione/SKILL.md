---
name: interrogazione
description: Interrogazione di fine Ciclo del progetto Claudit. Verifica con domande a turni se l'utente ha capito davvero le tecniche Claude usate nel Ciclo, poi fa brainstorming su nuove applicazioni e le salva in BACKLOG.md. Si avvia solo con /interrogazione.
argument-hint: "[numero del Ciclo]"
disable-model-invocation: true
---

# Interrogazione

Chiude un Ciclo di Claudit. Arriva **dopo** il Resoconto e **prima** dell'articolo LinkedIn. Lingua: italiano.
I termini (Ciclo, Esperimento, Resoconto, Scostamento, Regola…) hanno il significato definito in `GLOSSARY.md`: usali così.

## 0. Preparazione

1. Individua il Ciclo: dall'argomento, oppure il numero più alto in `docs/cicli/` che ha un `README.md` ma non ancora un `interrogazione.md`.
2. Leggi `docs/cicli/ciclo-N/README.md` (il Resoconto), `docs/cicli/ciclo-N/diario.md` (il Diario: le decisioni prese e perché), `docs/techniques.md`, `BACKLOG.md` e il codice prodotto nel Ciclo (`git log` e i file citati nel Resoconto).
3. Se il Resoconto non esiste, fermati e suggerisci di lanciare prima `/resoconto`.

## 1. Comprensione (domande a turni)

Obiettivo: capire se l'utente **saprebbe rifare e motivare** ciò che ha costruito senza Claude, non se ricorda cosa è successo.

- Prepara 6-9 domande in tutto, in 2 o 3 turni da 3 domande. Aspetta le risposte prima del turno successivo.
- Le domande del primo turno sono di base; quelle dei turni successivi vanno più a fondo dove le risposte erano deboli.
- Tipi di domanda, da mescolare:
  - **Perché**: "perché un subagente e non una skill?", "perché un hook PreToolUse e non PostToolUse?". Usa le decisioni del Diario.
  - **Cosa succede se**: uno scenario nuovo con un caso limite ("se lo Scostamento fosse in un modulo Terraform importato, il tuo strumento lo troverebbe?")
  - **Spiegalo a un auditor**: dire in linguaggio di Governance cosa fa lo strumento, che evidenza produce e per quale Controllo
  - **Dove si rompe**: i limiti noti, i falsi positivi e come li si ridurrebbe
  - **Fallo adesso**: un piccolo esercizio pratico, per esempio "scrivi la riga da cambiare nella skill perché faccia X" o "cosa succede se tolgo questa condizione dall'hook?". L'utente scrive la risposta nella chat; non si modificano i file del repo.
  - **Alternative**: "con quale altra funzione di Claude avresti potuto farlo, e perché non l'hai scelta?"
- **Non dare mai la risposta prima che l'utente ci abbia provato.**
- Dopo ogni risposta dai un riscontro in tre parti:
  1. **Giudizio**: ✅ capito · 🟡 parziale · ❌ da rivedere
  2. **Commento sul ragionamento**: 1-2 righe su *come* ha ragionato, non solo sul risultato (per esempio "hai scelto bene, ma per il motivo sbagliato")
  3. **Pillola** 💊: la lezione da portarsi via, in 2-4 righe. Se la risposta è giusta, spiega *perché* è giusta, così diventa un principio riutilizzabile e non un'intuizione. Se è sbagliata o parziale, di' chiaramente cosa non torna, come stanno davvero le cose e perché. Se possibile chiudi con un esempio concreto o con la regola generale.
- Se l'utente risponde "non lo so", è un dato utile: segna ❌ e dai direttamente la pillola.

## 2. Brainstorming

Obiettivo: nuove applicazioni all'incrocio tra Claude e il Dominio (Governance + Implementazione).

1. **Prossimo Ciclo**: chiedi all'utente come cambia il prossimo Ciclo di `ROADMAP.md` alla luce di questo (cosa ora è più facile, cosa va rivisto). Aggiungi il tuo parere solo dopo la sua risposta.
2. **Prima le idee dell'utente**: chiedigli le sue idee di nuove applicazioni *prima* di proporre le tue, per non influenzarlo. Mettile alla prova: quale tecnica Claude, quale problema del Dominio, perché è un uso "inesplorato" secondo i 3 criteri di `ROADMAP.md`.
3. **Poi le tue**: proponi 2-4 idee che non si sovrappongono alle sue, con le stesse tre indicazioni.
4. Fagli scegliere quali tenere.

## 3. Registrazione

1. Aggiungi le idee tenute in fondo a `BACKLOG.md`, con il formato già usato nel file, e indica il Ciclo che le ha generate.
2. Scrivi `docs/cicli/ciclo-N/interrogazione.md`:

```markdown
# Interrogazione — Ciclo N

Data: AAAA-MM-GG

## Comprensione
| # | Domanda | Esito | Nota |
|---|---|---|---|

Punteggio: X ✅ · Y 🟡 · Z ❌

## Pillole 💊
1. … (una per domanda, nello stesso ordine della tabella)

## Da ripassare
- …

## Prossimo Ciclo
- cosa cambia nel prossimo Ciclo della ROADMAP

## Idee aggiunte al backlog
- …

## Spunti per l'articolo
- l'insight più sorprendente del Ciclo
- un errore o un limite raccontabile
- una frase che un CISO capirebbe
```

3. Aggiorna `docs/techniques.md`: per ogni tecnica del Ciclo imposta il livello (`vista` → `usata` → `padroneggiata`) in base all'esito. Una tecnica diventa `padroneggiata` solo se le relative domande hanno avuto tutte ✅.
4. Aggiungi le pillole del Ciclo in fondo a `docs/pillole.md` (crealo se non esiste), sotto un titolo `## Ciclo N`. È il ripasso cumulativo di tutti i Cicli: ogni pillola è un principio da rileggere, non il racconto della domanda.
5. Se dal punto "Prossimo Ciclo" è emersa una modifica alla ROADMAP, proponila all'utente: non modificare `ROADMAP.md` senza il suo ok.
6. Se ci sono domande con 🟡 o ❌, suggerisci all'utente di lanciare `/ripasso` per avere una scheda su quei temi.
7. Chiudi con una riga: il punteggio e il prossimo passo (scrivere l'articolo).
