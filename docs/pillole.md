# Pillole 💊

Ripasso cumulativo: una lezione per ogni domanda dell'Interrogazione, Ciclo per Ciclo. `/interrogazione` aggiunge le nuove in fondo.

## Ciclo 0

1. **Il flag `disable-model-invocation`** decide due cose insieme: chi può avviare la skill (solo l'utente con `/nome`) e quanto contesto occupa (con il flag nemmeno la descrizione è nel contesto). Senza il flag, nome e descrizione sono sempre presenti, ed è così che Claude decide da solo di usarla.
2. **`CLAUDE.md` si carica intero, sempre; una skill no.** In `CLAUDE.md` va ciò che serve *sempre* (e si paga a ogni messaggio), in una skill ciò che serve *a volte*. Una skill generica, inoltre, si riusa in altri progetti.
3. **Richiamo = trovati ÷ esistenti; precisione = segnalazioni giuste ÷ segnalazioni fatte.** Le esche segnalate abbassano la precisione, non il richiamo. La regola per contare doppioni e casi fuori ambito si fissa *prima* di misurare, altrimenti il numero si aggiusta a piacere.
4. **Caricamento progressivo a tre livelli**: (1) nome e descrizione, sempre; (2) corpo dello `SKILL.md`, quando la skill si attiva; (3) file di supporto, solo quando Claude li legge. Le cose lunghe che servono in un solo passo vanno nei file di supporto.
5. **Un numero di efficacia è credibile se**: la verità di riferimento è indipendente e documentata prima; le esche misurano i falsi allarmi; chi viene misurato non vede le risposte (segregazione dei compiti). Se lo strumento legge le risposte, si parla di contaminazione.
6. **Test verdi ≠ conforme.** Un test dimostra solo ciò che afferma. Con un mock provider non si verificano né le API reali né la sicurezza: S01 (bucket senza CMEK) passa tutti i test strutturali.
7. **La descrizione dice *quando usare* la skill, il corpo dice *cosa fare*.** Per far leggere un file di riferimento al momento giusto serve un'istruzione nel passo giusto ("Al passo 2, leggi `controlli.md`"). Un catalogo da consultare è un file di riferimento, non un template.
8. **Istruzione in `CLAUDE.md` = probabilistica; hook = deterministico.** Un vincolo che deve valere sempre va in un hook, un giudizio (per esempio "la sessione è finita") va in un'istruzione.
9. **Per cercare serve richiamo, per bloccare serve precisione.** In preparazione a un audit è meglio qualche falso allarme che una non conformità persa; un hook che blocca per sbaglio viene disattivato dopo tre volte. Mnemonica: richiamo = rete larga, precisione = cecchino.
