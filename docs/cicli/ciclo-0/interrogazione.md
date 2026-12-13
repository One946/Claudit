# Interrogazione — Ciclo 0

Data: 2026-12-13

## Comprensione
| # | Domanda | Esito | Nota |
|---|---|---|---|
| 1 | Perché `/resoconto` e `/interrogazione` hanno `disable-model-invocation` e `/diario` no? | 🟡 | Giusto chi le avvia, mancava l'effetto sul contesto |
| 2 | Perché il *come* del Diario sta nella skill e il *quando* in `CLAUDE.md`? | ❌ | Invertiti i meccanismi di caricamento |
| 3 | Calcola richiamo e precisione su 14 segnalazioni di prova | ❌ | Richiamo e precisione invertiti |
| 4 | Quanto di una skill (300 + 100 righe) entra nel contesto in tre casi? | ❌ | Solo il caso con il flag era giusto |
| 5 | Spiega a un auditor perché fidarsi dell'83% di richiamo | 🟡 | Formula giusta; mancavano indipendenza della verità ed esche |
| 6 | Cosa dimostra e cosa no `terraform test` con mock provider? | 🟡 | Principio giusto ma generico, senza esempio |
| 7 | Dove mettere un catalogo di 200 righe e quale riga scrivere nello `SKILL.md` | 🟡 | Posto giusto (file di supporto); descrizione al posto dell'istruzione |
| 8 | Con quale funzione la proposta del Diario arriverebbe *sempre*? | ❌ | Non lo so (risposta: hook) |
| 9 | Rilevatore A (12/12 + 5 esche) contro B (9/12, 0 esche): misure e uso | ❌ | Misure di nuovo invertite; scelta per l'audit giusta |

Punteggio: 0 ✅ · 4 🟡 · 5 ❌

## Pillole 💊
1. Il flag `disable-model-invocation` decide chi avvia la skill *e* quanto contesto occupa: con il flag nemmeno la descrizione è nel contesto.
2. `CLAUDE.md` si carica intero e sempre; una skill solo con la descrizione finché non si attiva. In `CLAUDE.md` ciò che serve sempre, in una skill ciò che serve a volte.
3. Richiamo = trovati ÷ esistenti; precisione = giuste ÷ segnalate. Le esche colpiscono la precisione. La regola di conteggio si fissa prima di misurare.
4. Caricamento progressivo a tre livelli: descrizione (sempre) → corpo (all'attivazione) → file di supporto (solo se letti).
5. Un numero è credibile se la verità è indipendente e documentata prima, le esche misurano i falsi allarmi e lo strumento non vede le risposte (niente contaminazione).
6. Test verdi ≠ conforme: il mock non verifica API reali né sicurezza; S01 passa tutti i test.
7. La descrizione dice quando usare la skill; per leggere un file al momento giusto serve un'istruzione nel passo giusto. Un catalogo è un file di riferimento, non un template.
8. Istruzione = probabilistica, hook = deterministico: vincoli negli hook, giudizi nelle istruzioni.
9. Per cercare serve richiamo (audit), per bloccare serve precisione (hook del Ciclo 2).

## Da ripassare
- Come si carica il contesto: `CLAUDE.md` contro skill, i tre livelli del caricamento progressivo (D2, D4, D7)
- Richiamo e precisione: definizioni e conteggio (D3, D9). È la misura del Ciclo 1: da rivedere prima di iniziarlo
- Hook: cosa sono e quando preferirli a un'istruzione (D8), base del Ciclo 2

## Prossimo Ciclo
- Il "Fatto quando" del Ciclo 1 in `ROADMAP.md` ora fissa prima di misurare: la regola di conteggio (doppioni una volta, esche e fuori ambito come falsi positivi), una terza misura per i casi "non verificabile" e la prova obbligatoria su S12 partendo dalla Dichiarazione di Applicabilità
- Il catalogo dei Controlli per il Rilevatore va in un file di supporto della skill, letto solo nel passo in cui serve

## Idee aggiunte al backlog
- Sportello conformità per il business (idea dell'utente, estensione del Ciclo 4)
- Compilatore di questionari fornitori
- Cronometro degli incidenti NIS2
- Sentinella delle eccezioni

## Spunti per l'articolo
- L'insight più sorprendente: per misurare un AI di conformità serve prima un'azienda inventata con le risposte note, comprese le esche che *sembrano* Scostamenti ma non lo sono
- Un errore raccontabile: ho invertito richiamo e precisione due volte nella stessa Interrogazione, proprio la misura su cui si gioca il Ciclo 1
- Una frase per un CISO: "Test verdi non vuol dire conforme: il nostro codice passa tutti i test e ha comunque un bucket di dati riservati senza cifratura gestita."
