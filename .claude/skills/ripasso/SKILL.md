---
name: ripasso
description: Scrive una scheda di ripasso in Markdown sui concetti in cui l'utente si è mostrato debole nella conversazione: cosa aveva detto, come stanno le cose, un esempio, domande di autoverifica con soluzioni nascoste. Si avvia solo con /ripasso.
argument-hint: "[tema facoltativo]"
disable-model-invocation: true
---

# Ripasso

Scrivi nella lingua del progetto e usa i termini del suo glossario, se ne ha uno.
Scopo: un documento che l'utente rilegge da solo, senza Claude, per fissare ciò che oggi non è chiaro.

## 1. Trova la cartella

- È indicata nel `CLAUDE.md` del progetto (riga `Ripasso: <cartella>`).
- Se manca, chiedi all'utente dove tenerla e proponi di aggiungere la riga.
- Il file si chiama `AAAA-MM-GG-<tema-breve>.md`. Se esiste già, chiedi se integrarlo o crearne uno nuovo: non cancellare mai contenuto esistente.

## 2. Individua i punti deboli (da solo)

Rileggi la conversazione e cerca, con la frase esatta dell'utente come prova:
- risposte sbagliate o invertite, anche corrette poi da Claude
- risposte giuste ma generiche, senza esempio o senza il perché
- "non lo so", esitazioni, domande dell'utente che rivelano un dubbio
- lo stesso errore ripetuto: è il segnale più forte, mettilo per primo

Se è stato passato un tema come argomento, limita la scheda a quello.
Se c'è un'Interrogazione, le domande con 🟡 e ❌ sono punti deboli certi.
Non inserire ciò che l'utente ha mostrato di aver capito.

Prima di scrivere, mostra all'utente l'elenco dei temi in una riga ciascuno e chiedi se toglierne o aggiungerne.

## 3. Scrivi la scheda

Per ogni tema, nell'ordine dei punti deboli:

1. **Cosa avevo detto**: la sua idea, in prima persona e senza giudizio
2. **Come stanno le cose**: la spiegazione corretta; una tabella se ci sono più casi da confrontare
3. **Esempio**: preso dal progetto o dalla conversazione, non inventato in astratto
4. **Regola**: una o due righe da ricordare
5. **Mi verifico**: 2-3 domande *nuove* (non quelle già fatte), con le soluzioni in `<details><summary>Soluzioni</summary>…</details>`

In testa: una riga che dice da quale conversazione nasce la scheda.
In fondo: una checklist "Prima di andare avanti" con 2-3 azioni concrete.

Una scheda non supera le 2-3 pagine: se i temi sono troppi, tieni quelli con l'errore più grave o ripetuto e nomina gli altri in fondo.

## 4. Chiudi

Indica il percorso del file e il tema su cui l'utente è più debole.
