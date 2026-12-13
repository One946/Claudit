---
name: diario
description: Aggiunge al Diario del progetto la voce della sessione di lavoro: cosa si è fatto, le decisioni prese, cosa resta aperto e il tempo stimato. Usala quando l'utente scrive /diario o "aggiorna il diario", oppure a fine sessione dopo che l'utente ha accettato la proposta di aggiornarlo.
---

# Diario

Scrivi nella lingua del progetto e usa i termini del suo glossario, se ne ha uno.

## 1. Trova il Diario

- Il percorso del Diario corrente è indicato nel `CLAUDE.md` del progetto (riga `Diario: <percorso>`).
- Se il `CLAUDE.md` non lo indica, chiedi all'utente dove tenerlo e proponi di aggiungere la riga al `CLAUDE.md`.
- Se il file non esiste, crealo con un titolo e una riga che spiega a cosa serve.

## 2. Prepara la voce (non scrivere ancora)

Ricava i contenuti dalla conversazione e da `git status` e `git log` della sessione:

```markdown
## AAAA-MM-GG — <titolo breve della sessione>

**Fatto**
- cosa è stato prodotto, con i file coinvolti

**Decisioni**
- una scelta per riga

**Aperto**
- domande e lavori in sospeso

**Tempo**: ~N min (stima di Claude)
```

Regole:
- Una decisione va in **Decisioni** solo se l'utente l'ha presa o confermata. Le proposte non confermate vanno in **Aperto**.
- Togli da **Aperto** i punti chiusi in questa sessione, anche quelli presenti nelle voci precedenti.
- Scrivi fatti e non commenti: niente "ottima sessione".
- **Non far mai sparire contenuto esistente.** Se il Diario ha già una voce con la stessa data, chiedi all'utente se integrarla (unendo i punti, senza perderne nessuno) o aggiungerne una nuova. Le voci di altre date non si toccano, salvo togliere da **Aperto** i punti chiusi.

## 3. Mostra e conferma

Mostra la voce all'utente e chiedigli se il tempo stimato è giusto. Scrivi nel file solo dopo la conferma, con le sue correzioni.
