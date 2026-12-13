# Diario — Ciclo 0

Registro delle sessioni di lavoro del Ciclo. Claude lo aggiorna a fine sessione con `/diario` e l'utente lo conferma. È la fonte principale per `/resoconto`.

## 2026-12-08 — Come si creano le skill, revisione di /resoconto e /interrogazione, nuova skill /diario

**Fatto**
- Spiegato come funziona una skill: cartella `.claude/skills/<nome>/`, frontmatter (`name`, `description`, `argument-hint`, `disable-model-invocation`), corpo caricato solo quando si attiva, file di supporto letti al bisogno
- Creati il Diario del Ciclo 0 (`docs/cicli/ciclo-0/diario.md`) e la voce Diario in `GLOSSARY.md`
- Creata la skill `/diario` (`.claude/skills/diario/SKILL.md`), generica e riutilizzabile in altri progetti
- Creato `CLAUDE.md` con Ciclo corrente, percorso del Diario e regole di lavoro
- Rivista `/resoconto` (`SKILL.md`, `template.md`): avvio solo manuale, Diario come fonte principale, ore = somma del Diario, misura del Ciclo presa dal "Fatto quando", domanda finale con 3 punti, tabella Results generica, sezione Next tolta
- Rivista `/interrogazione`: avvio solo manuale, legge il Diario, nuovi tipi di domanda "Fallo adesso" e "Alternative", riscontro in tre parti (giudizio, commento sul ragionamento, pillola 💊), brainstorming con prima le idee dell'utente, sezione Prossimo Ciclo, ripasso cumulativo in `docs/pillole.md`
- Verificato con `/context` che `disable-model-invocation` toglie la skill dal contesto
- Prima prova di `/diario`: ha trovato un caso non previsto (voce con la stessa data già presente), corretto nella skill

**Decisioni**
- Le skill si progettano insieme all'utente: intervista → bozza mostrata prima di salvarla → revisione → prova → commit
- Ogni Ciclo ha un Diario; Claude propone la voce a fine sessione e l'utente conferma; il tempo lo stima Claude e l'utente lo corregge
- Il *come* del Diario sta nella skill `/diario`, il *quando* in `CLAUDE.md`; il Ciclo corrente si scrive in `CLAUDE.md`
- Le skill non citano l'utente per nome; `/diario` resta nel progetto finché non è stata provata
- `/resoconto` e `/interrogazione` partono solo a mano
- Il README del Resoconto è in inglese e in prima persona; il resto del progetto è in italiano
- La misura di ogni Ciclo si definisce nel suo "Fatto quando" in `ROADMAP.md`
- "Cosa rende possibile il prossimo Ciclo" si discute nell'Interrogazione, non nel Resoconto
- Una tecnica diventa `padroneggiata` solo se tutte le sue domande hanno ✅
- `/diario` non cancella mai contenuto esistente: se c'è già una voce con la stessa data la integra o ne aggiunge una nuova

**Aperto**
- Provare `/resoconto 0` e `/interrogazione 0` sul Resoconto di prova del Ciclo 0 (richiesto dal "Fatto quando")
- Dopo la prova, valutare se spostare `/diario` in `~/.claude/skills/`
- Primo commit del repo: non c'è ancora nessun commit

**Tempo**: ~2 h (corretto dall'utente; stima di Claude ~60 min)
